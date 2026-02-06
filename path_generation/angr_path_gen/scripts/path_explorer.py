import angr
from angr.analyses.loopfinder import Loop
from typing import List, Optional, Dict , Any, Set
from .cores import ArchitectureConfig, PathInfo
import networkx as nx
import subprocess
from .path_graph import PathGraph
import sys
import gc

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
        print(f"Entry point is 0x{entry_addr:08x}")
        
        state = self.proj.factory.blank_state(addr=entry_addr)
        
        # Configure architecture-specific options
        self.arch_config.configure_state_options(state)
        
        # Initialize tracking variables
        state.globals["uart_idx"] = 0
        state.globals["uart_syms"] = []
        
        return state
    
    def explore(self,max_steps: int = 2000, max_active_states: int = 50) -> List[angr.SimState]:
        """Run symbolic execution and return all discovered states"""
        print(f"\n{'='*60}")
        print(f" Path Exploring")
        print(f"{'='*60}")
        self.max_steps = max_steps
        self.max_active_states = max_active_states

        initial_state = self.create_initial_state()
        simgr = self.proj.factory.simgr(initial_state)

        try:
            print("Building control flow graph...")
            cfg = self.proj.analyses.CFGFast()
            total_blocks = len(cfg.graph.nodes())
            print(f"Found {total_blocks} basic blocks\n")
            loop_finder = self.proj.analyses.LoopFinder()
            loops = loop_finder.loops
            print(f"Found {len(loops)} loops\n")
            for loop in loops:
                self.found_loops[loop.entry.addr] = loop 
                print(f"Entry: {loop.entry.addr} | {loop.entry} | {loop.entry_edges} Exit {loop.break_edges} continues {loop.continue_edges} body {loop.body_nodes} graph {loop.graph}  sub-loops {loop.subloops}\n")

        except:
            print("Error with building and analysing CFG")
        
        create_graph(cfg)
        try:
            print("\nStarting exploration\n")
            self.stash_counter = 0
            simgr, step_count = self.step_thru(simgr)
            
            print(f"\nExploration complete after {step_count} steps:")
            print(f"  Active paths:    {len(simgr.active)}")
            print(f"  Deadended paths: {len(simgr.deadended)}")
            print(f"  Loop states:     {len(simgr.stashes.get('loop_states', []))}")
            print(f"  Paused states:   {len(simgr.stashes.get('paused_states', []))}")
            print(f"  Errored paths:   {len(simgr.errored)}")
            
            # Collect all finished states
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
        except Exception as e:
            import traceback
            print("\nError with path exploration and generation")
            traceback.print_exc()  # prints full error + stack trace
            exit(1)

    def step_thru(self, simgr):
        step_count = 0
        # Manual stepping loop with protections
        while step_count < self.max_steps and (simgr.active):
            print(f"\nRun time Log {step_count}")
            print(f"  Active paths:\t\t{len(simgr.active)}")
            print(f"  Deadended paths:\t{len(simgr.deadended)}")
            print(f"  Errored paths:\t{len(simgr.errored)}")
        
            step_count += 1
            
            # Step all active states one instruction
            if simgr.active:
                try:
                    simgr.step()
                except Exception as e:
                    print(f"  ⚠ Error during step: {e}")
                    # Move errored states out and continue
                    continue
            #DFS through any loops found
            self._detect_and_explore_loops(simgr)
        print("End point!!!")
        return simgr, step_count

    def _detect_and_explore_loops(self, simgr: angr.SimulationManager) -> None:
        """Detect when states enter loops and manage them to avoid redundant exploration"""
        simgr.stashes["stash"] = []
        simgr.stashes["bag"] = []
        loop_list: Dict[int: any] = {}
       
        for state in simgr.active[:]:
            loop_entered, loop = self._loop_detected(simgr, state)
            if loop_entered:
                loop_list[loop.entry.addr] = loop
                print("LOOP DETECTED Going deeper")
                # Temporarily stash all other states except the loop-entering state
                simgr.stash(
                    filter_func=lambda s: s is not state,
                    from_stash='active',
                    to_stash="stash"
                )
                print(f"Exploring Loop {loop} with state {state}")
                # Explore the loop with only the loop-entering state in active
                graph = PathGraph()
                self.loop_search(simgr, loop, graph)
                print(f"Returned from {loop} with state\t{len(simgr.active)}")

                if len(simgr.active) > 3:
                    print(f"Compressing states\t\t{len(simgr.active)}")
                    states_to_remove_set = []
                    paths = graph.get_paths()
                    print(f"Paths {paths}")
                    for state in simgr.active:
                        addresses = []
                        hist = state.history
                        while hist is not None:
                            if hist.addr is not None:
                                addresses.append(hist.addr)
                            hist = hist.parent
                        addresses.reverse()
                        id = ''.join(str(x) for x in addresses)
                        if id not in paths:
                            states_to_remove_set.append(state)
                    simgr.stashes['loop'] = [
                        s for s in simgr.active
                        if s not in states_to_remove_set
                    ]  
                    print(f"Compressed to\t\t{len(simgr.active)}")

                for state in simgr.stashes['active']:
                    state.simplify()
                # Move states that completed the loop to bag so that they don't re-run through method
                simgr.stash(
                    filter_func=lambda s: s ,
                    from_stash='active',
                    to_stash="bag"
                )
                #Restore states still being checked
                simgr.unstash(from_stash="stash", to_stash='active')
        #Move all baged stated to active execution
        simgr.unstash(from_stash="bag", to_stash='active')

    def loop_search(self, simgr, loop = None, graph: PathGraph = None ):
        step_count = 0
        exit_addrs = {edge[1].addr for edge in loop.break_edges} if loop else None
        skip = loop.entry.addr if loop else None
        simgr.stashes["loop"] = []

        # Manual stepping loop with protections
        while step_count < self.max_steps and (simgr.active):
            print(f"\nRun time Log {step_count} Searching Loop {loop}")
            print(f"  Active paths:\t\t{len(simgr.active)}")
            print(f"  Deadended paths:\t{len(simgr.deadended)}")
            print(f"  Errored paths:\t{len(simgr.errored)}")
            print(f"  Loop paths Halted:\t{len(simgr.stashes.get("loop", []))}")

            if len(simgr.active) > 40:
                print("Too many active states, dropping like its hot")
                print(f"Depths is {simgr.active[0].history.depth}")
                excess = simgr.active[40:]
                simgr.stashes['dropped'] = []
                simgr.stash(filter_func=lambda s: s in excess, from_stash='active', to_stash='dropped')
                del simgr.stashes['dropped']
                gc.collect()
        
            step_count += 1
            # Step all active states one instruction
            if simgr.active:
                try:
                    simgr.step()
                    for state in simgr.active[:]:
                        if exit_addrs and self._check_loop_exited(state,exit_addrs):
                            addresses = []
                            hist = state.history
                            while hist is not None:
                                if hist.addr is not None:
                                    addresses.append(hist.addr)
                                hist = hist.parent
                            addresses.reverse()
                            graph.add_node(addresses)
                            simgr.stash(
                                filter_func=lambda s: s is state,
                                from_stash='active',
                                to_stash="loop"
                            )

                except Exception as e:
                    print(f"  ⚠ Error during step: {e}")
                    sys.exit()
            if len(simgr.stashes["loop"]) >100:
                print("mid dfs compression")  
                states_to_remove_set = []
                paths = graph.get_paths()
                for state in simgr.stashes["loop"]:
                    addresses = []
                    hist = state.history
                    while hist is not None:
                        if hist.addr is not None:
                            addresses.append(hist.addr)
                        hist = hist.parent
                    addresses.reverse()
                    id = ''.join(str(x) for x in addresses)
                    if id not in paths:
                        states_to_remove_set.append(state)

                simgr.stashes['loop'] = [
                    s for s in simgr.stashes['loop']
                    if s not in states_to_remove_set
                ]  
            self._nested_loop_handle(simgr,skip)
        print(f"exiting High level loop -{len(simgr.stashes.get("loop", []))}")
        simgr.stash(from_stash='loop', to_stash='active')
        return simgr, step_count
    
    def _nested_loop_handle(self, simgr: angr.SimulationManager, skip: int = 0):
        """Detect when states enter loops and manage them to avoid redundant exploration"""
        self.stash_counter+=1
        stash = f"stash_{self.stash_counter}" #stash holds active states being checked if entering loop
        bag = f"bag_{self.stash_counter}" #bag holds states that have left loop
        simgr.stashes[stash] = []
        simgr.stashes[bag] = []
        loop_list: Dict[int: any] = {}
        

        for state in simgr.active[:]:
            if state.addr == skip:
                print("Skipped __________________________________________________")
                continue

            loop_entered, loop = self._loop_detected(simgr, state)
            if loop_entered:
                loop_list[loop.entry.addr] = loop
                print("LOOP DETECTED Going deeper")
                # Temporarily stash all other states except the loop-entering state
                simgr.stash(
                    filter_func=lambda s: s is not state,
                    from_stash='active',
                    to_stash=stash
                )
                print(f"Exploring Loop {loop} with state {state}")
                # Explore the loop with only the loop-entering state in active
                self._nested_loop_search(simgr, loop)
                print(f"Returned from {loop} with state {len(simgr.active)}")
                # Move states that completed the loop to bag so that they don't re-run through method
                simgr.stash(
                    filter_func=lambda s: s ,
                    from_stash='active',
                    to_stash=bag
                )
                #Restore states still being checked
                simgr.unstash(from_stash=stash, to_stash='active')
        #Move all baged stated to active execution
        simgr.unstash(from_stash=bag, to_stash='active')
        self.stash_counter-=1 #Pop stack counter

    def _nested_loop_search(self, simgr, loop = None ):
        step_count = 0
        exit_addrs = {edge[1].addr for edge in loop.break_edges} if loop else None
        skip = loop.entry.addr if loop else None
        loop = f"loop_{self.stash_counter}" #bag holds states that have left loop
        simgr.stashes[loop] = []

        # Manual stepping loop with protections
        while step_count < self.max_steps and (simgr.active):
            print(f"\nRun time Log {step_count} Searching Loop {loop}")
            print(f"  Active paths:\t\t{len(simgr.active)}")
            print(f"  Deadended paths:\t{len(simgr.deadended)}")
            print(f"  Errored paths:\t{len(simgr.errored)}")
            print(f"  Loop paths Halted:\t{len(simgr.stashes.get(loop, []))}")
        
            step_count += 1
            # Step all active states one instruction
            if simgr.active:
                try:
                    simgr.step()
                    for state in simgr.active[:]:
                        if exit_addrs and self._check_loop_exited(state,exit_addrs):
                            print("Stashing state")
                            simgr.stash(
                                filter_func=lambda s: s is state,
                                from_stash='active',
                                to_stash=loop
                            )
                except Exception as e:
                    print(f"  ⚠ Error during step: {e}")
                    sys.exit()
                
            self._nested_loop_handle(simgr,skip)
        simgr.stash(from_stash=loop, to_stash='active')
        return simgr, step_count

    def _loop_detected(self, simgr: angr.SimulationManager, state: angr.SimState) -> tuple[bool,Loop]:
        """Detect if State has entered a loop"""
        addr = state.addr
        flag = addr in self.found_loops
        loop = self.found_loops.get(addr)      
        return flag, loop
    
    def _check_loop_exited(self, state: angr.SimState, loop_addrs) -> bool:
        current_addr = state.addr
        return current_addr in loop_addrs

    def _compress(self, simgr , graph: PathGraph):
        states_to_remove_set = []
        state_under_review = {}
        for state in simgr.active:
            addresses = []
            hist = state.history
            while hist is not None:
                if hist.addr is not None:
                    addresses.append(hist.addr)
                hist = hist.parent
            addresses.reverse()
            id = ''.join(str(x) for x in addresses)
            state_under_review[id] = state
            graph.add_node(addresses)

        graph.visualize_graph()
        paths = graph.get_paths()
        print(f"compressed paths to {paths}")
        for id, state in state_under_review.items():
            if id not in paths:
                states_to_remove_set.append(state)

        simgr.stashes['active'] = [
            s for s in simgr.stashes['active']
            if s not in states_to_remove_set
        ]  
    
def create_graph(cfg):
    try:
        nx.drawing.nx_pydot.write_dot(cfg.graph, "output/cfg.dot")
        subprocess.call(["dot", "-Tpng", "output/cfg.dot", "-o", "output/cfg.png"])
    except:
        print("Error Creating Graph!")

def smallest_repeat(seq):
        n = len(seq)
        for size in range(1, n + 1):
            if n % size != 0:
                continue
            unit = seq[:size]
            if unit * (n // size) == seq:
                return unit
        return seq
