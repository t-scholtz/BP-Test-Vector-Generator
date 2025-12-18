import angr
import claripy
import networkx as nx
import csv
from dataclasses import dataclass
from typing import List, Set
from networkx.drawing.nx_pydot import write_dot

#
# UART Symbolic Input Hook
#
class UARTGetChar(angr.SimProcedure):
    def run(self):
        idx = self.state.globals.get("uart_idx", 0)
        value = claripy.BVS(f"uart_byte_{idx}", 8)  # Changed to 8-bit for byte values
        self.state.globals["uart_idx"] = idx + 1
        return value.zero_extend(24)  # Extend to 32-bit if needed

#
# Data class to store path information
#
@dataclass
class PathInfo:
    path_id: int
    depth: int
    addresses: List[int]
    input_bytes: List[int]
    constraints: List
    constraint_count: int
    is_satisfiable: bool
    
    def get_constraint_summary(self) -> str:
        """Return a human-readable summary of constraints"""
        if not self.constraints:
            return "No constraints"
        # Show first few constraints
        summary = [str(c) for c in self.constraints[:3]]
        if len(self.constraints) > 3:
            summary.append(f"... and {len(self.constraints) - 3} more")
        return "\n    ".join(summary)
    
    def get_all_constraints_str(self) -> str:
        """Return all constraints as a single string"""
        if not self.constraints:
            return ""
        return " | ".join([str(c) for c in self.constraints])

#
# Exit Hook to properly terminate paths
#
class ExitHook(angr.SimProcedure):
    def run(self):
        # Terminate this path cleanly
        self.exit(0)

#
# Load project
#
def load_project(binary_path: str, hook_ebreaks: bool = True) -> angr.Project:
    """Load binary and hook getchar and exit points"""
    proj = angr.Project(binary_path, auto_load_libs=False)
    
    # Hook getchar
    getchar_addr = proj.loader.find_symbol("getchar_uart").rebased_addr
    proj.hook(getchar_addr, UARTGetChar())
    print(f"Hooked getchar_uart at 0x{getchar_addr:x}")
    
    # Try to hook _exit symbol
    try:
        exit_addr = proj.loader.find_symbol("_exit").rebased_addr
        proj.hook(exit_addr, ExitHook())
        print(f"Hooked _exit symbol at 0x{exit_addr:x}")
    except:
        print("Warning: Could not find _exit symbol")
    
    return proj

#
# Create initial state
#
def create_initial_state(proj: angr.Project) -> angr.SimState:
    """Create blank state with symbolic input handling"""
    state = proj.factory.blank_state(
        addr=proj.loader.find_symbol("_start").rebased_addr
    )
    #note - maybe better to replace Zero_Fill with symbolic or something else later on, but this should be good for now
    state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_MEMORY)
    state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_REGISTERS)
    return state

#
# Path filtering - add custom filters here
# Ideally don't need and instead only generate wanted paths, may add filtering later on though
#
def should_keep_path(state: angr.SimState) -> bool:
    # Example: reject paths that use more than 10 input bytes
    # byte_count = state.globals.get("uart_idx", 0)
    # if byte_count > 10:
    #     return False
    
    return True

#
# Extract path information
#
def extract_path_info(state: angr.SimState, path_id: int) -> PathInfo:
    """Extract comprehensive information from a state"""
    # Get address history
    addresses = []
    hist = state.history
    while hist is not None:
        if hist.addr is not None:
            addresses.append(hist.addr)
        hist = hist.parent
    addresses.reverse()  # Chronological order
    
    # Extract input bytes - get concrete values that satisfy constraints
    byte_count = state.globals.get("uart_idx", 0)
    input_bytes = []
    
    for b in range(byte_count):
        sym_name = f"uart_byte_{b}"
        try:
            # Try to find the symbolic variable in state
            sym_vars = [v for v in state.solver.get_variables(sym_name) if v.size() == 8]
            if sym_vars:
                # Get a concrete value that satisfies all constraints
                concrete_val = state.solver.eval(sym_vars[0])
                input_bytes.append(concrete_val)
            else:
                # If variable not found, it might be unconstrained - get any value
                input_bytes.append(0)
        except Exception as e:
            # Fallback: try to evaluate with a fresh symbolic variable
            try:
                test_var = claripy.BVS(sym_name, 8)
                if state.solver.satisfiable(extra_constraints=[test_var == test_var]):
                    concrete_val = state.solver.eval(test_var)
                    input_bytes.append(concrete_val)
                else:
                    input_bytes.append(0)
            except:
                input_bytes.append(0)
    
    # Get constraints
    constraints = list(state.solver.constraints)
    is_sat = state.solver.satisfiable()
    
    return PathInfo(
        path_id=path_id,
        depth=state.history.depth,
        addresses=addresses,
        input_bytes=input_bytes,
        constraints=constraints,
        constraint_count=len(constraints),
        is_satisfiable=is_sat
    )

#
# Generate test case from constraints
#
def generate_test_case(state: angr.SimState) -> List[int]:
    """
    Generate concrete input values that satisfy all constraints
    Returns list of integers (one per input byte)
    """
    try:
        byte_count = state.globals.get("uart_idx", 0)
        test_input = []
        
        for b in range(byte_count):
            sym_name = f"uart_byte_{b}"
            # Find the symbolic variable
            sym_vars = [v for v in state.solver.get_variables(sym_name) if v.size() == 8]
            if sym_vars:
                # Evaluate to get concrete value
                val = state.solver.eval(sym_vars[0])
                test_input.append(val)
            else:
                test_input.append(0)
        
        return test_input
    except Exception as e:
        print(f"  Error generating test case: {e}")
        return None

#
# Write paths to CSV
#
def write_paths_to_csv(paths: List[PathInfo], filename: str = "paths_analysis.csv"):
    """Write all path information to a CSV file"""
    print(f"\nWriting {len(paths)} paths to {filename}...")
    
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        fieldnames = [
            'path_id',
            'depth',
            'input_hex_values'
        ]
        
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
        writer.writeheader()
        
        for path in paths:
            # Format all input values as comma-separated 32-bit hex
            hex_values = ', '.join([f"0x{val:08x}" for val in path.input_bytes])
            
            writer.writerow({
                'path_id': path.path_id,
                'depth': path.depth,
                'input_hex_values': hex_values
            })
    
    print(f"Successfully wrote paths to {filename}")

#
# Main execution
#
def main(binary_path: str = "Tests/while/while.elf", 
         max_steps: int = 2000, 
         csv_filename: str = "paths_analysis.csv",
         exit_addr: int = None):  # Optional: specify exit address manually
    print("=== Angr Path Exploration ===\n")
    
    # Load and setup
    proj = load_project(binary_path, hook_ebreaks=True)
    
    # If exit address provided manually, hook it too
    if exit_addr is not None:
        proj.hook(exit_addr, ExitHook())
        print(f"Manually hooked additional exit at 0x{exit_addr:x}")
    
    state = create_initial_state(proj)
    
    # Static analysis
    cfg = proj.analyses.CFGFast()
    G = cfg.graph
    loops = [scc for scc in nx.strongly_connected_components(G) if len(scc) > 1]
    print(f"Static analysis: Found {len(loops)} loops\n")
    
    # Symbolic execution with exploration technique to handle loops
    print(f"Running symbolic execution (max {max_steps} steps)...")
    simgr = proj.factory.simgr(state)
    
    # Optional: Add LoopSeer to detect infinite loops
    # simgr.use_technique(angr.exploration_techniques.LoopSeer(bound=10))
    
    simgr.run(n=max_steps)
    
    print(f"\nExecution complete:")
    print(f"  Active:       {len(simgr.active)}")
    print(f"  Deadended:    {len(simgr.deadended)}")
    print(f"  Errored:      {len(simgr.errored)}")
    
    # Debug: Show what caused errors
    if simgr.errored:
        print(f"\nError details (first 3):")
        for i, err_state in enumerate(simgr.errored[:3]):
            print(f"  Error {i}: {err_state.error}")
            print(f"    Address: 0x{err_state.addr:x}" if err_state.addr else "    Address: unknown")
    
    # Combine active and deadended states for analysis
    all_states = simgr.deadended + simgr.active
    print(f"\nAnalyzing {len(all_states)} total paths (deadended + active)")
    
    # Build dynamic path graph
    path_graph = nx.DiGraph()
    def add_path_to_graph(state):
        hist = state.history
        while hist is not None:
            addr = hist.addr
            if addr is not None:
                path_graph.add_node(addr)
                if hist.parent is not None and hist.parent.addr is not None:
                    path_graph.add_edge(hist.parent.addr, addr)
            hist = hist.parent
    
    for st in all_states:
        add_path_to_graph(st)
    
    print(f"\nDynamic path graph:")
    print(f"  Nodes: {len(path_graph.nodes())}")
    print(f"  Edges: {len(path_graph.edges())}")
    print(f"\nCreating Graphic:")
    write_dot(path_graph, "dynamic_paths.dot")


    # Process paths with filtering
    print(f"\n=== Analyzing {len(all_states)} paths ===\n")
    kept_paths = []
    filtered_paths = []
    
    for i, st in enumerate(all_states):
        if should_keep_path(st):
            path_info = extract_path_info(st, len(kept_paths))
            kept_paths.append(path_info)
        else:
            filtered_paths.append(i)
    
    print(f"Paths kept: {len(kept_paths)}, filtered: {len(filtered_paths)}\n")
    
    # Display detailed path information (first 5 paths)
    display_count = min(5, len(kept_paths))
    for i, path in enumerate(kept_paths[:display_count]):
        print(f"Path {path.path_id}:")
        print(f"  Depth: {path.depth}")
        print(f"  Input values (dec): {path.input_bytes}")
        print(f"  Input values (hex): {[f'0x{val:08x}' for val in path.input_bytes]}")
        print(f"  Constraints: {path.constraint_count}")
        print(f"  Satisfiable: {path.is_satisfiable}")
        
        if path.constraints:
            print(f"  Sample constraints:")
            for c in path.constraints[:3]:
                print(f"    {c}")
        print()
    
    if len(kept_paths) > display_count:
        print(f"... and {len(kept_paths) - display_count} more paths\n")
    
    # Write all paths to CSV
    if kept_paths:
        write_paths_to_csv(kept_paths, csv_filename)
    else:
        print("No paths to write to CSV")
    
    return kept_paths, path_graph

if __name__ == "__main__":
    paths, graph = main()