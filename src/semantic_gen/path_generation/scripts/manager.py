"""
Path exploration using symbolic execution
"""
import csv
from typing import List, Optional
from .cores import ArchitectureConfig, PathInfo
from .path_explorer import PathExplorer
import angr
    
def output_paths(paths: List[PathInfo],) -> None:
    """Save path information to CSV"""
    for index, path in enumerate(paths):
    
        with open(f"output/path_{index}.txt", 'w', newline='') as f:
            for val  in path.input_bytes:
                f.write(f"{val:08x}\n")

def display_summary(paths: List[PathInfo], max_display: int = 20) -> None:
    """Display a summary of discovered paths"""
    print(f"\n{'='*60}")
    print(f"DISCOVERED PATHS SUMMARY")
    print(f"{'='*60}")
    
    display_count = min(max_display, len(paths))
    
    for path in paths[:display_count]:
        print(f"\nPath {path.path_id}:")
        print(f"  Depth:           {path.depth}")
        print(f"  Num Inputs:      {len(path.input_bytes)}")
        print(f"  Inputs (hex):    {[f"0x{val:08x}" for val in path.input_bytes]}")
        print(f"  Inputs (dec):    {path.input_bytes}")
        print(f"  Address count:   {len(path.addresses)}")
        print(f"  Constraints:     {path.constraints}")
        print(f"  History:         {path.addresses}")
    
    if len(paths) > display_count:
        print(f"\n... and {len(paths) - display_count} more paths")
    
    print(f"\n{'='*60}")

def extract_path_info(state: angr.SimState, path_id: int) -> PathInfo:
    """Extract path information from a state"""
    # Get address history
    addresses = []
    hist = state.history
    while hist is not None:
        if hist.addr is not None:
            addresses.append(hist.addr)
        hist = hist.parent
    addresses.reverse()

    # Generate concrete input values
    input_bytes = []
    for sym in state.globals.get("uart_syms", []):
        try:
            val = state.solver.eval(sym, cast_to=int)
        except angr.errors.SimSolverError:
            print("Could not solve constraints - replacing 0")
            val = 0
        input_bytes.append(val)
    return PathInfo(
        path_id=path_id,
        depth=state.history.depth,
        input_bytes=input_bytes,
        addresses=addresses,
        constraints=state.solver.constraints,
        state=state  # Store for later constraint analysis
    )

def analyze_paths(states: List[angr.SimState]) -> List[PathInfo]:
    """Analyze all states and extract path information"""
    print(f"\nAnalyzing {len(states)} paths...")

    paths = []
    for i, state in enumerate(states):
        path_info = extract_path_info(state, i)
        paths.append(path_info)

    return paths

def setup(
    binary_path: str,
    arch_config: ArchitectureConfig,
    search_type:str = "all",
    max_steps: int = 2000,
    verbose: bool = True
) -> List[PathInfo]:
    """
    Main entry point for path exploration
    
    Args:
        binary_path: Path to binary to analyze
        arch_config: Architecture configuration
        max_steps: Maximum symbolic execution steps
        output_csv: Output CSV filename
        verbose: Enable verbose output
    
    Returns:
        List of discovered paths
    """
    explorer = PathExplorer(arch_config, verbose=verbose)
    explorer.load_binary(binary_path)

    if (search_type == 'all'):
        states = explorer.all_path(max_steps)
    elif( search_type == 'edge'):
        states = explorer.explore(max_steps)
    else:
        print(f"Invalid search type - {search_type}")
        return None
    
    paths = analyze_paths(states)

    width = explorer.arch_config.bit_width //4
    display_summary(paths,25)
    output_paths(paths)
    return paths