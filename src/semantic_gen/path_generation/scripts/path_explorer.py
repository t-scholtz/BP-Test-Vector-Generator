import angr
from typing import List, Optional, Dict
from .cores import ArchitectureConfig
from .edge_tracker import EdgeTracker

class PathExplorer:
    """Explores execution paths in a binary using symbolic execution"""
    def __init__(self, arch_config: ArchitectureConfig, verbose: bool = True):
        self.arch_config = arch_config
        self.verbose = verbose
        self.proj: Optional[angr.Project] = None
        self.found_loops: Dict[int , any] = {}
        self.stash_counter: int =0
        self.running_stash: List[str] = []
        self.max_steps: int = 2000
        self.max_active_states: int = 50
        self.entry_addr = 0
        self.edge_tracker: EdgeTracker = None

    def _log(self, message: str) -> None:
        """Print message if verbose mode is enabled"""
        if self.verbose:
            print(message)
    
    def load_binary(self, binary_path: str) -> None:
        """Load binary and set up hooks"""
        print(f"Loading binary: {binary_path}")
        self.proj = angr.Project(binary_path, auto_load_libs=False)
        self.proj.loader._rebase_granularity = self.arch_config.bit_width //8

        # Hook input function
        try:
            input_addr = self.arch_config.get_input_hook_addr(self.proj)
            self.proj.hook(input_addr, self.arch_config.get_input_hook())
            print(f"  ✓ Hooked Input at 0x{input_addr:x}")
        except Exception as e:
            print(f"  ⚠ Could not hook input function: {e}")
        
        # Hook exit function
        try:
            exit_addr = self.arch_config.get_exit_hook_addr(self.proj)
            self.proj.hook(exit_addr, self.arch_config.get_exit_hook())
            print(f"  ✓ Hooked exit at 0x{exit_addr:x}")
        except Exception as e:
            print(f"  ⚠ Could not hook exit function: {e}")
    
    def create_initial_state(self) -> angr.SimState:
        """Create initial state for symbolic execution"""
        if self.proj is None:
            raise RuntimeError("Binary not loaded. Call load_binary() first.")
        
        entry_symbol = self.arch_config.get_entry_symbol()
        entry_addr = self.proj.loader.find_symbol(entry_symbol).rebased_addr
        self.entry_addr = entry_addr
        print(f"Entry point is 0x{entry_addr:08x}")
        
        state = self.proj.factory.blank_state(addr=entry_addr)
        
        # Configure architecture-specific options
        self.arch_config.configure_state_options(state)
        
        # Initialize tracking variables
        state.globals["uart_idx"] = 0
        state.globals["uart_syms"] = []
        
        return state
    
    def all_path(self,max_steps: int = 200000) -> List[angr.SimState]:
        print(f"\n{'='*60}")
        print(f" Path Exploring")
        print(f"{'='*60}")
        self.max_steps = max_steps
        initial_state = self.create_initial_state()
        simgr = self.proj.factory.simgr(initial_state)
        
        # Run symbolic execution
        print(f"\nRunning symbolic execution (max {max_steps} steps)...")
        simgr.run(n=max_steps)
        print(f"\nExecution complete:")
        print(f"  Active:    {len(simgr.active)}")
        print(f"  Deadended: {len(simgr.deadended)}")
        print(f"  Errored:   {len(simgr.errored)}")
        
        # Collect all paths
        all_states = (simgr.deadended + simgr.active + 
                        simgr.stashes.get('loop_states', []) + 
                        simgr.stashes.get('paused_states', []))
        print(f"  Total paths:     {len(all_states)}")
        
        if simgr.errored:
            print(f"\nError details (first 3):")
            for i, err_state in enumerate(simgr.errored[:3]):
                print(f"  Error {i}: {err_state.error}")
                print(f"    Address: 0x{err_state.addr:x}" if err_state.addr else "    Address: unknown")
        
        return all_states
