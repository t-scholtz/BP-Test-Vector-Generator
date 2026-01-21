"""
Path exploration using symbolic execution
"""
import angr
import csv
from typing import List, Optional
from .cores import ArchitectureConfig, PathInfo, UARTGetChar, ExitHook
import networkx as nx
import subprocess

class PathExplorer:
    """Explores execution paths in a binary using symbolic execution"""
    
    def __init__(self, arch_config: ArchitectureConfig, verbose: bool = True):
        self.arch_config = arch_config
        self.verbose = verbose
        self.proj: Optional[angr.Project] = None
    
    def _log(self, message: str) -> None:
        """Print message if verbose mode is enabled"""
        if self.verbose:
            print(message)
    
    def load_binary(self, binary_path: str) -> None:
        """Load binary and set up hooks"""
        self._log(f"Loading binary: {binary_path}")
        self.proj = angr.Project(binary_path, auto_load_libs=False)
        
        # Hook input function
        try:
            input_addr = self.arch_config.get_input_hook_addr(self.proj)
            self.proj.hook(input_addr, UARTGetChar())
            self._log(f"  ✓ Hooked Input at 0x{input_addr:x}")
        except Exception as e:
            self._log(f"  ⚠ Could not hook input function: {e}")
        
        # Hook exit function
        try:
            exit_addr = self.arch_config.get_exit_hook_addr(self.proj)
            self.proj.hook(exit_addr, ExitHook())
            self._log(f"  ✓ Hooked exit at 0x{exit_addr:x}")
        except Exception as e:
            self._log(f"  ⚠ Could not hook exit function: {e}")
    
    def create_initial_state(self) -> angr.SimState:
        """Create initial state for symbolic execution"""
        if self.proj is None:
            raise RuntimeError("Binary not loaded. Call load_binary() first.")
        
        entry_symbol = self.arch_config.get_entry_symbol()
        entry_addr = self.proj.loader.find_symbol(entry_symbol).rebased_addr
        
        state = self.proj.factory.blank_state(addr=entry_addr)
        
        # Configure architecture-specific options
        self.arch_config.configure_state_options(state)
        
        # Initialize tracking variables
        state.globals["uart_idx"] = 0
        state.globals["uart_syms"] = []
        
        return state
    
    def explore(self, max_steps: int = 2000) -> List[angr.SimState]:
        """Run symbolic execution and return all discovered states"""
        self._log(f"\n{'='*60}")
        self._log(f"Exploring paths (max {max_steps} steps)...")
        self._log(f"{'='*60}")
        
        initial_state = self.create_initial_state()
        simgr = self.proj.factory.simgr(initial_state)

        self._log("Building control flow graph...")
        cfg = self.proj.analyses.CFGFast(
            normalize=True,
            data_references=True,
            resolve_indirect_jumps=True
        )
        total_blocks = len(cfg.graph.nodes())
        self._log(f"Found {total_blocks} basic blocks\n")
        
        # Save CFG visualization
        try:
            nx.drawing.nx_pydot.write_dot(cfg.graph, "cfg.dot")
            subprocess.call(["dot", "-Tpng", "cfg.dot", "-o", "cfg.png"])
        except:
            pass


        simgr.run(n=max_steps)

        
        self._log(f"\nExploration complete:")
        self._log(f"  Active paths:    {len(simgr.active)}")
        self._log(f"  Deadended paths: {len(simgr.deadended)}")
        self._log(f"  Errored paths:   {len(simgr.errored)}")
        
        all_states = simgr.deadended + simgr.active
        self._log(f"  Total paths:     {len(all_states)}")
        if simgr.errored:
            print(f"\nError details (first 3):")
            for i, err_state in enumerate(simgr.errored[:3]):
                print(f"  Error {i}: {err_state.error}")
                print(f"    Address: 0x{err_state.addr:x}" if err_state.addr else "    Address: unknown")
        
        return all_states
    
    def extract_path_info(self, state: angr.SimState, path_id: int) -> PathInfo:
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
                print(f"Solved value {val}")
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
    
    def analyze_paths(self, states: List[angr.SimState]) -> List[PathInfo]:
        """Analyze all states and extract path information"""
        self._log(f"\nAnalyzing {len(states)} paths...")
        
        paths = []
        for i, state in enumerate(states):
            path_info = self.extract_path_info(state, i)
            paths.append(path_info)
        
        return paths
    
    def save_paths_csv(self, paths: List[PathInfo], filename: str = "paths.csv") -> None:
        """Save path information to CSV"""
        self._log(f"\nSaving {len(paths)} paths to {filename}...")
        
        with open(filename, 'w', newline='') as f:
            writer = csv.DictWriter(
                f, 
                fieldnames=['path_id', 'depth', 'num_inputs', 'input_hex', 'input_dec', 'num_addresses']
            )
            writer.writeheader()
            
            for path in paths:
                width = self.arch_config.bit_width//4
                hex_values = ', '.join([f"0x{val:0{width}x}" for val in path.input_bytes])
                dec_values = ', '.join([str(val) for val in path.input_bytes])
                
                writer.writerow({
                    'path_id': path.path_id,
                    'depth': path.depth,
                    'num_inputs': len(path.input_bytes),
                    'input_hex': hex_values,
                    'input_dec': dec_values,
                    'num_addresses': len(path.addresses)
                })
        
        self._log(f"  ✓ Saved to {filename}")
    
    def display_summary(self, paths: List[PathInfo], max_display: int = 5) -> None:
        """Display a summary of discovered paths"""
        self._log(f"\n{'='*60}")
        self._log(f"DISCOVERED PATHS SUMMARY")
        self._log(f"{'='*60}")
        
        display_count = min(max_display, len(paths))
        width = self.arch_config.bit_width //4
        for path in paths[:display_count]:
            self._log(f"\nPath {path.path_id}:")
            self._log(f"  Depth:           {path.depth}")
            self._log(f"  Num Inputs:      {len(path.input_bytes)}")
            self._log(f"  Inputs (hex):    {[f"0x{val:0{width}x}" for val in path.input_bytes]}")
            self._log(f"  Inputs (dec):    {path.input_bytes}")
            self._log(f"  Address count:   {len(path.addresses)}")
        
        if len(paths) > display_count:
            self._log(f"\n... and {len(paths) - display_count} more paths")
        
        self._log(f"\n{'='*60}")
def explore_binary(
    binary_path: str,
    arch_config: ArchitectureConfig,
    max_steps: int = 2000,
    output_csv: str = "paths.csv",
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
    states = explorer.explore(max_steps)
    paths = explorer.analyze_paths(states)
    
    explorer.display_summary(paths)
    explorer.save_paths_csv(paths, output_csv)
    
    return paths