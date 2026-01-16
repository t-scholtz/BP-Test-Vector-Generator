import angr
import claripy
import csv
import sys
from dataclasses import dataclass
from typing import List
from angr.simos import SimOS, register_simos
from angr.calling_conventions import SimCC, register_default_cc, SimRegArg, SimStackArg, SimTypeInt

class SimCCMSP430(SimCC):
    """MSP430 calling convention"""
    ARG_REGS = ['r12', 'r13', 'r14', 'r15']
    RETURN_ADDR = SimStackArg(0, 2)
    
    def __init__(self, arch):
        super().__init__(arch)
        # Set return value location after we have arch
        self.RETURN_VAL = SimRegArg('r12', 2)
    
    @property
    def return_val(self):
        """Return the location where the return value is stored"""
        return SimRegArg('r12', 2)

class SimMSP430(SimOS):
    """MSP430 bare-metal environment"""
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, name="MSP430", **kwargs)
    
    def configure_project(self):
        """Configure the project for MSP430 bare-metal"""
        # Don't call super().configure_project()!
        self.default_cc = SimCCMSP430(self.arch)
    
    def state_blank(self, **kwargs):
        """Create a blank state for MSP430"""
        state = super().state_blank(**kwargs)
        return state


# Register calling convention and SimOS
register_default_cc('MSP430', SimCCMSP430)
register_simos('Standalone App', SimMSP430)
register_simos('UNIX - System V', SimMSP430)
register_simos('none', SimMSP430)

@dataclass
class PathInfo:
    path_id: int
    depth: int
    input_bytes: List[int]
    addresses: List[int]




class UARTGetChar(angr.SimProcedure):
    def run(self):
        idx = self.state.globals["uart_idx"]
        sym = claripy.BVS(f"uart_input_{idx}", 16)
        
        self.state.add_constraints(sym >= 0)
        self.state.add_constraints(sym <= 0x7fff)
        
        self.state.globals["uart_syms"].append(sym)
        self.state.globals["uart_idx"] += 1
        
        # Ensure we return a 16-bit value
        return sym


class ExitHook(angr.SimProcedure):
    """Hook to cleanly terminate paths"""
    NO_RET = True
    def run(self):
        self.exit(0)


def load_project(binary_path: str) -> angr.Project:
    """Load binary and set up hooks"""
    proj = angr.Project(binary_path, auto_load_libs=False)
    
    # Hook getchar
    getchar_addr = proj.loader.find_symbol("getchar_uart").rebased_addr
    proj.hook(getchar_addr, UARTGetChar())
    print(f"Hooked getchar_uart at 0x{getchar_addr:x}")
    
    # Hook exit
    try:
        exit_addr = proj.loader.find_symbol("_exit").rebased_addr
        proj.hook(exit_addr, ExitHook())
        print(f"Hooked _exit at 0x{exit_addr:x}")
    except:
        print("Warning: Could not find _exit symbol")
    
    return proj


def create_initial_state(proj: angr.Project) -> angr.SimState:
    """Create initial state with symbolic execution setup"""
    state = proj.factory.blank_state(
        addr=proj.loader.find_symbol("_cstart").rebased_addr
    )
    
    state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_MEMORY)
    state.options.add(angr.sim_options.ZERO_FILL_UNCONSTRAINED_REGISTERS)
    
    # Initialize tracking variables
    state.globals["uart_idx"] = 0
    state.globals["uart_syms"] = []
    
    return state


def extract_path_info(state: angr.SimState, path_id: int) -> PathInfo:
    """Extract path information and generate concrete inputs"""
    # Get address history
    addresses = []
    hist = state.history
    while hist is not None:
        if hist.addr is not None:
            addresses.append(hist.addr)
        hist = hist.parent
    addresses.reverse()
    
    # Generate concrete input values that satisfy constraints
    input_bytes = []
    for sym in state.globals.get("uart_syms", []):
        val = state.solver.eval(sym, cast_to=int)
        input_bytes.append(val)
    
    return PathInfo(
        path_id=path_id,
        depth=state.history.depth,
        input_bytes=input_bytes,
        addresses=addresses
    )


def write_paths_to_csv(paths: List[PathInfo], filename: str = "paths.csv"):
    """Write path information and inputs to CSV"""
    print(f"\nWriting {len(paths)} paths to {filename}...")
    
    with open(filename, 'w', newline='') as f:
        writer = csv.DictWriter(f, fieldnames=['path_id', 'depth', 'input_hex', 'input_dec'])
        writer.writeheader()
        
        for path in paths:
            hex_values = ', '.join([f"0x{val:08x}" for val in path.input_bytes])
            dec_values = ', '.join([str(val) for val in path.input_bytes])
            
            writer.writerow({
                'path_id': path.path_id,
                'depth': path.depth,
                'input_hex': hex_values,
                'input_dec': dec_values
            })
    
    print(f"Successfully wrote paths to {filename}")


def explore_paths(binary_path: str, 
                  max_steps: int = 2000,
                  csv_filename: str = "paths.csv") -> List[PathInfo]:
    """
    Main function: Explore all paths in binary and generate inputs for each
    
    Args:
        binary_path: Path to the binary to analyze
        max_steps: Maximum execution steps
        csv_filename: Output CSV filename
        
    Returns:
        List of PathInfo objects containing path details and inputs
    """
    print("=== Angr Path Exploration ===\n")
    
    # Load project and create initial state
    proj = load_project(binary_path)
    state = create_initial_state(proj)
    
    # Run symbolic execution
    print(f"\nRunning symbolic execution (max {max_steps} steps)...")
    simgr = proj.factory.simgr(state)
    simgr.run(n=max_steps)
    
    print(f"\nExecution complete:")
    print(f"  Active:    {len(simgr.active)}")
    print(f"  Deadended: {len(simgr.deadended)}")
    print(f"  Errored:   {len(simgr.errored)}")
    
    # Collect all paths
    all_states = simgr.deadended + simgr.active
    print(f"\nAnalyzing {len(all_states)} paths...")
    
    # Extract path information
    paths = []
    for i, st in enumerate(all_states):
        path_info = extract_path_info(st, i)
        paths.append(path_info)
    
    # Display sample paths
    print(f"\n=== Found {len(paths)} paths ===\n")
    display_count = min(5, len(paths))
    
    for path in paths[:display_count]:
        print(f"Path {path.path_id}:")
        print(f"  Depth: {path.depth}")
        print(f"  Inputs (hex): {[f'0x{val:08x}' for val in path.input_bytes]}")
        print(f"  Inputs (dec): {path.input_bytes}")
        print()
    
    if len(paths) > display_count:
        print(f"... and {len(paths) - display_count} more paths\n")
    
    # Write to CSV
    if paths:
        write_paths_to_csv(paths, csv_filename)
    
    return paths



if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python run.py <path_to_binary> [csv_filename]")
        sys.exit(1)

    binary_path = sys.argv[1]
    csv_filename = sys.argv[2] if len(sys.argv) > 2 else "paths.csv"

    paths = explore_paths(
        binary_path=binary_path,
        max_steps=2000,
        csv_filename=csv_filename
    )