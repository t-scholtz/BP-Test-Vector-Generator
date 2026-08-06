"""
Path exploration using symbolic execution
"""
import csv
import gc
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


    # Eval'ing above populates z3's native solver + model cache, which is
    # the bulk of a state's memory footprint and lives outside Python's GC.
    # Release it now that we've concretized the inputs - the constraint
    # ASTs themselves survive downsize() and are still returned below.
    state.downsize()

    return PathInfo(
        path_id=path_id,
        depth=0,
        input_bytes=input_bytes,
        addresses=None,
        constraints=None,
    )

def analyze_paths(states: List[angr.SimState]) -> List[PathInfo]:
    """Analyze all states and extract path information"""
    print(f"\nAnalyzing {len(states)} paths...")

    num_states = len(states)
    paths = []
    for i in range(num_states):
        state = states[i]
        path_info = extract_path_info(state, i)
        paths.append(path_info)

        # Drop the only remaining reference to this state so it (symbolic
        # memory, history chain, solver caches) can be freed before moving
        # on, rather than staying resident until the whole list is done.
        states[i] = None
        del state

        if (i + 1) % 25 == 0:
            gc.collect()

    gc.collect()
    return paths

def setup(
    binary_path: str,
    arch_config: ArchitectureConfig,
    search_type:str = "all",
    max_steps: int = 2000000,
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
    else:
        print(f"Invalid search type - {search_type}")
        return None

    paths = analyze_paths(states)

    output_paths(paths)
    return len(paths)