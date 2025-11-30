import angr
import claripy
import networkx as nx
from dataclasses import dataclass
from typing import List, Set

#
# UART Symbolic Input Hook
#
class UARTGetChar(angr.SimProcedure):
    def run(self):
        idx = self.state.globals.get("uart_idx", 0)
        value = claripy.BVS(f"uart_value_{idx}", 32)  # Symbolic 32-bit value
        self.state.globals["uart_idx"] = idx + 1
        return value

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

#
# Load project
#
def load_project(binary_path: str) -> angr.Project:
    """Load binary and hook getchar"""
    proj = angr.Project(binary_path, auto_load_libs=False)
    getchar_addr = proj.loader.find_symbol("getchar_uart").rebased_addr
    proj.hook(getchar_addr, UARTGetChar())
    return proj

#
# Create initial state
#
def create_initial_state(proj: angr.Project) -> angr.SimState:
    """Create blank state with symbolic input handling"""
    state = proj.factory.blank_state(
        addr=proj.loader.find_symbol("_start").rebased_addr
    )
    state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_MEMORY)
    state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_REGISTERS)
    return state

#
# Path filtering - add custom filters here
#
def should_keep_path(state: angr.SimState) -> bool:
    """
    Filter paths based on properties.
    Modify this to implement your specific path selection criteria.
    """
    # Example: only keep paths with at least N constraints
    # if len(state.solver.constraints) < 5:
    #     return False
    
    # Example: reject paths that use more than 10 input bytes
    byte_count = state.globals.get("uart_idx", 0)
    if byte_count > 10:
        return False
    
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
    
    # Extract input bytes
    byte_count = state.globals.get("uart_idx", 0)
    input_bytes = []
    for b in range(byte_count):
        name = f"uart_byte_{b}"
        try:
            # Create fresh symbolic variable to query the state
            sym = claripy.BVS(name, 8)
            val = state.solver.eval(sym, 1)[0]  # Get one solution
            input_bytes.append(val)
        except:
            input_bytes.append(None)
    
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
def generate_test_case(state: angr.SimState) -> bytes:
    """
    Generate concrete input bytes that satisfy all constraints
    """
    try:
        byte_count = state.globals.get("uart_idx", 0)
        test_input = []
        
        for b in range(byte_count):
            name = f"uart_byte_{b}"
            # Query solver for this specific byte
            solutions = state.solver.eval(name, 1)
            test_input.append(solutions[0])
        
        return bytes(test_input)
    except Exception as e:
        print(f"  Error generating test case: {e}")
        return None

#
# Main execution
#
def main(binary_path: str = "Tests/InSort/orignal.elf", max_steps: int = 2000):
    print("=== Angr Path Exploration ===\n")
    
    # Load and setup
    proj = load_project(binary_path)
    state = create_initial_state(proj)
    
    # Static analysis
    cfg = proj.analyses.CFGFast()
    G = cfg.graph
    loops = [scc for scc in nx.strongly_connected_components(G) if len(scc) > 1]
    print(f"Static analysis: Found {len(loops)} loops\n")
    
    # Symbolic execution
    print(f"Running symbolic execution (max {max_steps} steps)...")
    simgr = proj.factory.simgr(state)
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
    
    for st in simgr.deadended:
        add_path_to_graph(st)
    
    print(f"\nDynamic path graph:")
    print(f"  Nodes: {len(path_graph.nodes())}")
    print(f"  Edges: {len(path_graph.edges())}")
    
    # Process paths with filtering
    print(f"\n=== Analyzing {len(simgr.deadended)} paths ===\n")
    kept_paths = []
    filtered_paths = []
    
    for i, st in enumerate(simgr.deadended):
        if should_keep_path(st):
            path_info = extract_path_info(st, len(kept_paths))
            kept_paths.append(path_info)
        else:
            filtered_paths.append(i)
    
    print(f"Paths kept: {len(kept_paths)}, filtered: {len(filtered_paths)}\n")
    
    # Display detailed path information
    for path in kept_paths:
        print(f"Path {path.path_id}:")
        print(f"  Depth: {path.depth}, Addresses traversed: {len(path.addresses)}")
        print(f"  Input bytes: {path.input_bytes}")
        print(f"  Constraints: {path.constraint_count}")
        print(f"  Satisfiable: {path.is_satisfiable}")
        
        if path.constraints:
            print(f"  Sample constraints:")
            for c in path.constraints[:3]:
                print(f"    {c}")
        
        # Generate and show test case
        test_input = generate_test_case(path.addresses[0] if path.addresses else None)
        if test_input:
            print(f"  Test case: {test_input.hex()}")
        print()
    
    return kept_paths, path_graph

if __name__ == "__main__":
    paths, graph = main()