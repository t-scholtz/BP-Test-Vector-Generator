import angr
from angr.analyses.loopfinder import Loop
from typing import List, Optional, Dict
from .cores import ArchitectureConfig, PathInfo
import networkx as nx
import subprocess
import sys

class PathExplorer:
    """Explores execution paths in a binary using symbolic execution"""
    
    def __init__(self, arch_config: ArchitectureConfig, verbose: bool = True):
        self.arch_config = arch_config
        self.verbose = verbose
        self.proj: Optional[angr.Project] = None
        self.found_loops: Dict[int , any] = {}
    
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

    def explore(self,max_steps) -> List[angr.SimState]:
        """Run symbolic execution and return all discovered states"""
        print(f"\n{'='*60}")
        print(f" Path Exploring")
        print(f"{'='*60}")
        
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
            simgr, step_count = self.find_paths(simgr, max_steps)
            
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
    

    def find_paths(self, simgr, max_steps: int = 2000, max_active_states: int = 50):

        print("\nStarting exploration\n")
        simgr.stashes['stash'] = []  # To hold Whilst exploring a loop
        simgr.stashes['loop'] = []  # States that have exited the loop and should be paused
        simgr.stashes['bag'] = []  # generated states that we don't want to add to the pot just yet
        simgr.stashes['paused_states'] = []  # States paused to prevent explosion
        step_count = 0

        # Manual stepping loop with protections
        while step_count < max_steps and (simgr.active or simgr.stashes['loop_states'] or simgr.stashes['paused_states']):

            print(f"\nRun time Log {step_count}")
            print(f"  Active paths:    {len(simgr.active)}")
            print(f"  Deadended paths: {len(simgr.deadended)}")
            print(f"  Loop states:     {len(simgr.stashes.get('loop_states', []))}")
            print(f"  Paused states:   {len(simgr.stashes.get('paused_states', []))}")
            print(f"  Errored paths:   {len(simgr.errored)}")
        
            step_count += 1

            # PROTECTION 2: If too many active states, pause excess states (don't prune!)
            if len(simgr.active) > max_active_states:
                print(f"  ⚠ Too many active states ({len(simgr.active)}), pausing excess...")
                # Move excess states to paused_states (we'll resume them later if needed)
                excess_count = len(simgr.active) - max_active_states
                simgr.stashes['paused_states'].extend(simgr.active[-excess_count:])
                simgr.active = simgr.active[:-excess_count]
                print(f"    Paused {excess_count} states (will resume later)")
            
            # Step all active states one instruction
            if simgr.active:
                try:
                    simgr.step()
                except Exception as e:
                    print(f"  ⚠ Error during step: {e}")
                    # Move errored states out and continue
                    continue
            
            self._detect_and_explore_loops(simgr)
            
            # If no active states but we have loop states, try to activate some
            if not simgr.active and simgr.stashes['loop_states']:
                # Move some loop states back to active
                states_to_activate = min(5, len(simgr.stashes['loop_states']))
                simgr.active.extend(simgr.stashes['loop_states'][:states_to_activate])
                simgr.stashes['loop_states'] = simgr.stashes['loop_states'][states_to_activate:]
            
            # If no active and no loop states, activate paused states
            if not simgr.active and not simgr.stashes['loop_states'] and simgr.stashes['paused_states']:
                states_to_activate = min(10, len(simgr.stashes['paused_states']))
                simgr.active.extend(simgr.stashes['paused_states'][:states_to_activate])
                simgr.stashes['paused_states'] = simgr.stashes['paused_states'][states_to_activate:]
                print(f"  Resuming {states_to_activate} paused states")

        return simgr, step_count

    def _detect_and_explore_loops(self, simgr: angr.SimulationManager) -> None:
        """Detect when states enter loops and manage them to avoid redundant exploration"""
        for state in simgr.active[:]:
            loop_entered, loop = self._loop_detected(simgr, state)
            if loop_entered:
                # Temporarily stash all other states except the loop-entering state
                simgr.stash(
                    filter_func=lambda s: s is not state,
                    from_stash='active',
                    to_stash='stash'
                )
                print(f"Exploring Loop {loop} with state {state}")
                # Explore the loop with only the loop-entering state in active
                self._explore_loop(simgr, loop)
                # Move states that completed the loop to bag so that they don't re-run through method
                simgr.stash(
                    filter_func=lambda s: s ,
                    from_stash='active',
                    to_stash='bag'
                )
                #Restore states still being checked
                simgr.unstash(from_stash='stash', to_stash='active')
        #Move all baged stated to active execution
        simgr.unstash(from_stash='bag', to_stash='active')

    def _loop_detected(self, simgr: angr.SimulationManager, state: angr.SimState) -> tuple[bool,Loop]:
        """Detect if State has entered a loop"""
        addr = state.addr
        flag = addr in self.found_loops
        loop = self.found_loops.get(addr)      
        return flag, loop
    
    def _explore_loop(self, simgr: angr.SimulationManager, loop: Loop):
        print("="*60)
        exit_addrs = {edge[1].addr for edge in loop.break_edges}
        while simgr.active:
            try:
                simgr.step()
                for state in simgr.active[:]:
                    if self._check_loop_exited(state,exit_addrs):
                        print(f"State Left loop - {state}")
                        simgr.stash(
                            filter_func=lambda s: s is state,
                            from_stash='active',
                            to_stash='loop'
                        )
            except Exception as e:
                print(f"  ⚠ Error during loop exploration at: {e}")
                sys.exit() 
        print("Loop exploration complete")
        self._compress_loop_states(simgr, loop)
        simgr.stash(from_stash='loop', to_stash='active')
        print(f"FINIAL LOOP RESULTS {simgr.active}")
        print("Errored:", [simgr.errored])
        print("Unsat:", [simgr.unsat])
        print("Unconstrained:", [simgr.pruned])
        print("deadended:", [simgr.deadended])
        print("="*60)

    def _compress_loop_states(self, simgr: angr.SimulationManager, loop: Loop) -> None:
        """
        Compress loop stash in multiple steps:
        1. Group by pre-loop path
        2. Sub-group by symbolic variables
        3. Within each sub-group, check for subsumption
        """
        loop_stash = simgr.stashes.get('loop', [])
        start = loop.entry.addr
        
        if len(loop_stash) <= 3:
            print(f"  Loop stash has {len(loop_stash)} states - no compression needed")
            return
        
        print(f"  Compressing loop stash: {len(loop_stash)} states")
        states_to_remove=[]
        states_to_remove_set = []
        #State data = pre_path, varibles, state, loop_histroy
        to_sort = []
        for state in loop_stash:
            addresses = []
            hist = state.history
            while hist is not None:
                if hist.addr is not None:
                    addresses.append(hist.addr)
                hist = hist.parent
            try:
                loop_entry_idx = len(addresses) - 1 - addresses.index(start)
            except ValueError:
                print("ERROR WITH HISTORY ANALYSYS, could not find start of loop")
                sys.exit()
            addresses.reverse()
            pre_loop = addresses[:loop_entry_idx+1]
            post_loop = addresses[loop_entry_idx+1:]

            symbolic_vars = set()
            for constraint in state.solver.constraints:
                symbolic_vars.update(str(v) for v in constraint.variables)
            
            var_key = tuple(sorted(symbolic_vars))

            state_data = (pre_loop, var_key, state, post_loop)
            to_sort.append(state_data)

        #Compression is expensive if nothing is compressed, but it extensive to maximise ability to remove redundant states
        for i in range(len(to_sort)):
            if i in states_to_remove:
                continue
            pre_path_i, varibles_i, state_i, loop_histroy_i= to_sort[i]
            seq_i = smallest_repeat(loop_histroy_i)
            for j in range(i + 1, len(to_sort)):
                if j in states_to_remove:
                    continue
                pre_path_j, varibles_j, state_j, loop_histroy_j= to_sort[j]
                seq_j = smallest_repeat(loop_histroy_j)
                
                print(f"\nComparing\t{state_i} | {seq_i} | {state_i.solver.constraints} | {loop_histroy_i} ")
                print(f"To\t\t{state_j} | {seq_j} | {state_j.solver.constraints} | {loop_histroy_j} ")

                if seq_i != seq_j:
                    continue
                print("Seq Match")
                if not registers_equivalent(state_i, state_j):
                    continue
                print("Reg Match")
                if  not memory_equivalent(state_i, state_j):
                    continue
                print("Mem Match")
                
                if len(loop_histroy_i)>len(loop_histroy_j):
                    states_to_remove.append(j)
                    states_to_remove_set.append(state_j)
                else:
                    states_to_remove.append(i)
                    states_to_remove_set.append(state_i)
                    break

        original_len = len(simgr.stashes['loop'])

        simgr.stashes['loop'] = [
            s for s in simgr.stashes['loop']
            if s not in states_to_remove_set
        ]
        print(f"Removed {original_len - len(simgr.stashes['loop'])} loop states {states_to_remove_set}")

        #Clean up before returning back to execution
        for state in simgr.stashes['loop']:
            print(f"{state.solver.constraints}")
            state.simplify()
            print(f"{state.solver.constraints}")

        print("Simplify Done")

    #TODO - Make checks more complex as the need arrises
    def _check_loop_exited(self, state: angr.SimState, loop_addrs) -> bool:
        current_addr = state.addr
        return current_addr in loop_addrs

    def _check_inside_loop(self,  state: angr.SimState, loop_addrs) -> bool:
        current_addr = state.addr
        return current_addr in loop_addrs
    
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

def registers_equivalent(s1,s2) -> bool:
    # Get all register names for the architecture
    registers = s1.arch.register_names.values()
    for reg in registers:
        # Access register values
        val1 = getattr(s1.regs, reg)
        val2 = getattr(s2.regs, reg)
        # Check if values agree - ignore symbolic cases - angr will handle this later on better
        if val1.symbolic or val2.symbolic:
            print(f"Skipp reg {val1} / {val2}")
            continue

        if not s1.solver.is_true(val1 == val2):
            print(f"NO MATCH - {s1} reg differ to {s2}| {val1} != {val2}")
            return False
    return True

def memory_equivalent(s1,s2) -> bool:
    # TODO - Decide is we want to do this |  is there a way to ignore symbolic values in memory|   more thouroughly explore which memory regoins we explore and can about
    # mem1 = s1.memory.load(s1.regs.sp, 100)
    # mem2 = s2.memory.load(s2.regs.sp, 100)
    # # Compare
    # if not s1.solver.eval(mem1 == mem2):
    #     print(f"NO MATCH - {s1} Memory differ to {s2}| {mem1} != {mem2}")
    #     return False
    return True
