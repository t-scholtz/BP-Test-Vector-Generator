"""
Path exploration using symbolic execution
"""
import angr
import csv
from typing import List, Optional, Set, Tuple, Dict
import subprocess
from .cores import ArchitectureConfig, PathInfo, UARTGetChar, ExitHook
import networkx as nx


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
    
    # def explore(self, max_steps: int = 2000) -> List[angr.SimState]:
    #     """Run symbolic execution and return all discovered states"""
    #     self._log(f"\n{'='*60}")
    #     self._log(f"Exploring paths (max {max_steps} steps)...")
    #     self._log(f"{'='*60}")
        
    #     initial_state = self.create_initial_state()
    #     simgr = self.proj.factory.simgr(initial_state)
    #     simgr.run(n=max_steps)
        
    #     self._log(f"\nExploration complete:")
    #     self._log(f"  Active paths:    {len(simgr.active)}")
    #     self._log(f"  Deadended paths: {len(simgr.deadended)}")
    #     self._log(f"  Errored paths:   {len(simgr.errored)}")
        
    #     all_states = simgr.deadended + simgr.active
    #     self._log(f"  Total paths:     {len(all_states)}")

    #     if simgr.errored:
    #         print(f"\nError details (first 3):")
    #         for i, err_state in enumerate(simgr.errored[:3]):
    #             print(f"  Error {i}: {err_state.error}")
    #             print(f"    Address: 0x{err_state.addr:x}" if err_state.addr else "    Address: unknown")

        
    #     return all_states

    def _extract_constraint_extremes(self, state: angr.SimState) -> Dict[str, Tuple[int, int]]:
        """
        Extract extreme values from symbolic constraints.
        Returns dict mapping symbolic variable names to (min, max) concrete values.
        """
        extremes = {}
        
        try:
            # Get all symbolic variables in constraints
            solver = state.solver
            
            # Find all symbolic variables used in constraints
            symbolic_vars = set()
            for constraint in solver.constraints:
                symbolic_vars.update(constraint.variables)
            
            # For each symbolic variable, find min and max possible values
            for var_name in symbolic_vars:
                try:
                    # Get the BVS object
                    var = state.solver.get_variables(var_name)
                    if var:
                        var_obj = list(var)[0][1]
                        
                        # Try to get min and max values
                        # Use reasonable bounds to avoid solver timeout
                        min_val = solver.min(var_obj, extra_constraints=[var_obj < 2**16])
                        max_val = solver.max(var_obj, extra_constraints=[var_obj < 2**16])
                        
                        extremes[var_name] = (min_val, max_val)
                except:
                    # If solver times out or fails, skip this variable
                    continue
                    
        except Exception as e:
            # If anything goes wrong, return empty dict
            pass
        
        return extremes
    
    def _compute_constraint_metrics(self, states: List[angr.SimState]) -> Tuple[int, int, int]:
        """
        Compute aggregate constraint metrics across all states.
        Returns (total_constraints, max_constraint_depth, max_extreme_value)
        """
        total_constraints = 0
        max_depth = 0
        max_extreme = 0
        
        for state in states:
            try:
                # Count constraints
                num_constraints = len(state.solver.constraints)
                total_constraints += num_constraints
                max_depth = max(max_depth, num_constraints)
                
                # Get extreme values
                extremes = self._extract_constraint_extremes(state)
                for var_name, (min_val, max_val) in extremes.items():
                    # Track the maximum extreme value found
                    max_extreme = max(max_extreme, max_val)
                    
            except:
                print(f"Error getting contraints: {state}")
                continue
        
        return total_constraints, max_depth, max_extreme
    
    def _compute_loop_iterations(self, state: angr.SimState) -> dict:
        """
        Estimate loop iterations by analyzing symbolic constraints.
        Returns dict mapping loop addresses to iteration counts.
        """
        loop_info = {}
        
        # Track how many times we've seen each address in history
        addr_counts = {}
        hist = state.history
        depth = 0
        max_depth = 1000
        
        while hist and depth < max_depth:
            if hist.addr is not None:
                addr = hist.addr
                addr_counts[addr] = addr_counts.get(addr, 0) + 1
            hist = hist.parent
            depth += 1
        
        # Addresses visited multiple times are likely in loops
        for addr, count in addr_counts.items():
            if count > 1:
                loop_info[addr] = count
        
        return loop_info
    
    def _should_merge_states(self, state1: angr.SimState, state2: angr.SimState) -> Tuple[bool, angr.SimState]:
        """
        Determine if two states should be merged.
        Returns (should_merge, preferred_state)
        
        Merging strategy:
        - States at same program location with similar path constraints
        - Prefer state with MORE extreme constraints (higher loop counts, larger values)
        """
        # Must be at same instruction
        if state1.addr != state2.addr:
            return False, None
        
        # Calculate loop iterations for both
        loops1 = self._compute_loop_iterations(state1)
        loops2 = self._compute_loop_iterations(state2)
        
        # If one has clearly explored loops more, keep that one
        total_iters1 = sum(loops1.values())
        total_iters2 = sum(loops2.values())
        
        # Only merge if loop exploration is similar
        if abs(total_iters1 - total_iters2) <= 2:
            # Prefer the one with more iterations (more extreme)
            preferred = state1 if total_iters1 >= total_iters2 else state2
            return True, preferred
        
        return False, None
    
    def _merge_similar_states(self, states: List[angr.SimState], max_keep: int = 50) -> List[angr.SimState]:
        """
        Merge similar states to prevent explosion while keeping extreme cases.
        
        Strategy:
        1. Group states by program counter
        2. Within each group, keep extreme cases (min/max loop iterations)
        3. Merge similar middle cases
        """
        if len(states) <= max_keep:
            return states
        
        self._log(f"  Merging {len(states)} states...")
        
        # Group by address
        addr_groups = {}
        for state in states:
            addr = state.addr
            if addr not in addr_groups:
                addr_groups[addr] = []
            addr_groups[addr].append(state)
        
        kept_states = []
        
        for addr, group in addr_groups.items():
            if len(group) <= 3:
                # Keep all if small group
                kept_states.extend(group)
                continue
            
            # Calculate loop iterations for each state
            state_metrics = []
            for state in group:
                loops = self._compute_loop_iterations(state)
                total_iters = sum(loops.values())
                max_single_loop = max(loops.values()) if loops else 0
                
                # Also consider constraint complexity
                num_constraints = len(state.solver.constraints)
                
                state_metrics.append((state, total_iters, max_single_loop, num_constraints))
            
            # Sort by total iterations, then by constraint count
            state_metrics.sort(key=lambda x: (x[1], x[3]))
            
            # Keep extremes: minimum, maximum, and a few in between
            keep_count = min(5, len(state_metrics))
            
            # Always keep min and max
            kept_states.append(state_metrics[0][0])  # Min iterations
            kept_states.append(state_metrics[-1][0])  # Max iterations
            
            # Keep some middle diversity
            if keep_count > 2:
                step = len(state_metrics) // (keep_count - 1)
                for i in range(1, keep_count - 1):
                    idx = min(i * step, len(state_metrics) - 2)
                    kept_states.append(state_metrics[idx][0])
        
        self._log(f"  Merged to {len(kept_states)} states")
        return kept_states
    
    def _get_coverage(self, states: List[angr.SimState]) -> Set[int]:
        """Get all addresses covered by a list of states"""
        covered = set()
        for state in states:
            hist = state.history
            depth = 0
            max_depth = 1000
            while hist and depth < max_depth:
                if hist.addr is not None:
                    covered.add(hist.addr)
                hist = hist.parent
                depth += 1
        return covered
    
    def explore(self, 
                max_steps: int = 10000,
                coverage_target: float = 95.0,
                merge_threshold: int = 50,
                keep_states: int = 30,
                coverage_stall_threshold: int = 100,
                constraint_stall_threshold: int = 200) -> List[angr.SimState]:
        """
        Run symbolic execution with intelligent state merging.
        
        Args:
            max_steps: Maximum execution steps
            coverage_target: Target code coverage percentage
            merge_threshold: Merge states when count exceeds this
            keep_states: Number of states to keep after merging
            coverage_stall_threshold: Stop if coverage stalls for this many steps
            constraint_stall_threshold: Stop if BOTH coverage AND constraints stall
        
        Returns:
            List of discovered states representing extreme paths
        """
        self._log(f"\n{'='*60}")
        self._log(f"Starting path exploration with state merging")
        self._log(f"Target coverage: {coverage_target}%")
        self._log(f"Max steps: {max_steps}")
        self._log(f"Merge when active > {merge_threshold}, keep {keep_states}")
        self._log(f"Coverage stall threshold: {coverage_stall_threshold}")
        self._log(f"Constraint stall threshold: {constraint_stall_threshold}")
        self._log(f"{'='*60}\n")
        
        # Create initial state and simulation manager
        initial_state = self.create_initial_state()
        simgr = self.proj.factory.simgr(initial_state)
        
        # Build CFG for coverage tracking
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
        
        # Exploration state
        total_steps = 0
        covered_addrs = set()
        last_coverage = 0.0
        coverage_stall_counter = 0
        
        # Constraint tracking
        last_constraint_metrics = (0, 0, 0)  # (total, max_depth, max_extreme)
        constraint_stall_counter = 0
        
        while total_steps < max_steps:
            if not simgr.active:
                self._log(f"No active states remaining at step {total_steps}")
                break
            
            # Execute one step
            simgr.step()
            total_steps += 1
            
            # Update coverage
            all_states = simgr.active + simgr.deadended
            covered_addrs = self._get_coverage(all_states)
            coverage = (len(covered_addrs) / total_blocks * 100) if total_blocks > 0 else 0
            
            # Update constraint metrics
            constraint_metrics = self._compute_constraint_metrics(simgr.active)
            total_constraints, max_constraint_depth, max_extreme_value = constraint_metrics
            
            # Log progress every 50 steps
            if total_steps % 10 == 0:
                self._log(f"Step {total_steps:5d} | Coverage: {coverage:6.2f}% ({len(covered_addrs)}/{total_blocks}) | "
                         f"Active: {len(simgr.active):4d} | Dead: {len(simgr.deadended):4d}")
                self._log(f"             | Constraints: {total_constraints:5d} total, "
                         f"{max_constraint_depth:3d} max depth, {max_extreme_value:6d} max value | "
                         f"Stall: cov={coverage_stall_counter:3d}, con={constraint_stall_counter:3d}")
            
            # Check coverage improvement
            coverage_improving = abs(coverage - last_coverage) >= 0.01
            if coverage_improving:
                coverage_stall_counter = 0
                last_coverage = coverage
            else:
                coverage_stall_counter += 1
            
            # Check constraint improvement
            # Consider constraints improving if any metric increased significantly
            constraint_improving = (
                constraint_metrics[0] > last_constraint_metrics[0] + 5 or  # More total constraints
                constraint_metrics[1] > last_constraint_metrics[1] or      # Deeper constraint depth
                constraint_metrics[2] > last_constraint_metrics[2]         # Higher extreme values
            )
            
            if constraint_improving:
                constraint_stall_counter = 0
                last_constraint_metrics = constraint_metrics
            else:
                constraint_stall_counter += 1
            
            # Stop conditions
            if coverage >= coverage_target:
                self._log(f"\n✓ Reached target coverage: {coverage:.2f}%")
                break
            
            # Only stop if BOTH coverage and constraints have stalled
            # This allows exploration to continue for extreme constraint values
            # even when coverage isn't improving
            if coverage_stall_counter >= coverage_stall_threshold and \
               constraint_stall_counter >= constraint_stall_threshold:
                self._log(f"\n⚠ Both coverage AND constraints stalled:")
                self._log(f"   Coverage stalled at {coverage:.2f}% for {coverage_stall_counter} steps")
                self._log(f"   Constraints stalled for {constraint_stall_counter} steps")
                self._log(f"   Final constraint metrics: {total_constraints} constraints, "
                         f"max depth {max_constraint_depth}, max value {max_extreme_value}")
                break
            
            # If only coverage stalled but constraints still improving, keep going
            if coverage_stall_counter >= coverage_stall_threshold and \
               constraint_stall_counter < constraint_stall_threshold:
                if total_steps % 50 == 0:
                    self._log(f"   ℹ Coverage stalled but constraints still evolving - continuing exploration")
            
            # State merging to prevent explosion
            if len(simgr.active) > merge_threshold:
                self._log(f"\n⚡ State explosion detected: {len(simgr.active)} active states")
                simgr.active = self._merge_similar_states(simgr.active, keep_states)
                self._log(f"   Continued with {len(simgr.active)} states\n")
        
        # Final summary
        self._log(f"\n{'='*60}")
        self._log(f"Exploration Complete")
        self._log(f"{'='*60}")
        self._log(f"Total steps:      {total_steps}")
        self._log(f"Final coverage:   {coverage:.2f}% ({len(covered_addrs)}/{total_blocks} blocks)")
        self._log(f"Active paths:     {len(simgr.active)}")
        self._log(f"Deadended paths:  {len(simgr.deadended)}")
        self._log(f"Errored paths:    {len(simgr.errored)}")
        self._log(f"Final constraints: {total_constraints} total, depth {max_constraint_depth}, "
                 f"max value {max_extreme_value}")
        self._log(f"{'='*60}\n")
        
        # Log errors if any
        if simgr.errored:
            self._log("Errors encountered:")
            for i, err_state in enumerate(simgr.errored[:5]):
                self._log(f"  {i+1}. {err_state.error}")
        
        # Return all discovered states
        all_states = simgr.deadended + simgr.active
        self._log(f"Returning {len(all_states)} unique paths\n")
        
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
                hex_values = ', '.join([f"0x{val:08x}" for val in path.input_bytes])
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
            self._log(f"  Inputs (hex):    {[f"0x{val:08x}" for val in path.input_bytes]}")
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
