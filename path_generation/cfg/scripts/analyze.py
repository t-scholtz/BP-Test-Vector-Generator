"""
Constraint analysis and visualization
"""
import angr
import pickle
from typing import List, Optional
from pathlib import Path
from .cores import PathInfo, ArchitectureConfig


class ConstraintAnalyzer:
    """Analyzes and visualizes path constraints"""
    
    def __init__(self, verbose: bool = True):
        self.verbose = verbose
    
    def _log(self, message: str) -> None:
        """Print message if verbose mode is enabled"""
        if self.verbose:
            print(message)
    
    def analyze_path(self, path: PathInfo) -> dict:
        """Analyze constraints for a single path"""
        analysis = {
            'path_id': path.path_id,
            'num_constraints': len(path.constraints) if path.constraints else 0,
            'num_inputs': len(path.input_bytes),
            'constraint_types': {}
        }
        
        if path.constraints:
            # Categorize constraints
            for constraint in path.constraints:
                constraint_str = str(constraint)
                
                if 'uart_input' in constraint_str:
                    analysis['constraint_types']['input'] = \
                        analysis['constraint_types'].get('input', 0) + 1
                elif any(op in constraint_str for op in ['==', '!=', '<', '>', '<=', '>=']):
                    analysis['constraint_types']['comparison'] = \
                        analysis['constraint_types'].get('comparison', 0) + 1
                else:
                    analysis['constraint_types']['other'] = \
                        analysis['constraint_types'].get('other', 0) + 1
        
        return analysis
    
    def compare_paths(self, paths: List[PathInfo]) -> dict:
        """Compare constraints across multiple paths"""
        self._log(f"\n{'='*60}")
        self._log(f"CONSTRAINT ANALYSIS")
        self._log(f"{'='*60}")
        
        comparison = {
            'total_paths': len(paths),
            'paths': []
        }
        
        for path in paths:
            analysis = self.analyze_path(path)
            comparison['paths'].append(analysis)
            
            self._log(f"\nPath {path.path_id}:")
            self._log(f"  Constraints:     {analysis['num_constraints']}")
            self._log(f"  Inputs:          {analysis['num_inputs']}")
            self._log(f"  Constraint types: {analysis['constraint_types']}")
        
        return comparison
    
    def visualize_path(self, path: PathInfo, max_addresses: int = 20) -> None:
        """Visualize a single path's execution"""
        self._log(f"\n{'='*60}")
        self._log(f"PATH {path.path_id} VISUALIZATION")
        self._log(f"{'='*60}")
        
        self._log(f"\nInputs: {path.input_bytes}")
        self._log(f"Depth:  {path.depth}")
        
        self._log(f"\nExecution trace (first {max_addresses} addresses):")
        for i, addr in enumerate(path.addresses[:max_addresses]):
            self._log(f"  [{i:3d}] 0x{addr:08x}")
        
        if len(path.addresses) > max_addresses:
            self._log(f"  ... and {len(path.addresses) - max_addresses} more addresses")
    
    def generate_replay_script(
        self, 
        path: PathInfo, 
        binary_path: str,
        output_file: str = "replay.py"
    ) -> None:
        """Generate a script to replay this specific path"""
        script = f'''#!/usr/bin/env python3
"""
Auto-generated replay script for path {path.path_id}
Binary: {binary_path}
"""

# Input values to replay this path:
inputs = {path.input_bytes}

print(f"Replaying path {path.path_id}")
print(f"Using inputs: {{inputs}}")

# TODO: Add your replay logic here
# This could involve:
# 1. Loading the binary with concrete values
# 2. Running with the specific inputs
# 3. Verifying the path is taken
'''
        
        with open(output_file, 'w') as f:
            f.write(script)
        
        self._log(f"\n✓ Generated replay script: {output_file}")
    
    def save_paths(self, paths: List[PathInfo], filename: str = "paths.pkl") -> None:
        """Save paths to pickle file for later analysis"""
        # Remove state objects before pickling (they're not serializable)
        paths_to_save = []
        for path in paths:
            path_copy = PathInfo(
                path_id=path.path_id,
                depth=path.depth,
                input_bytes=path.input_bytes,
                addresses=path.addresses,
                constraints=path.constraints,
                state=None  # Don't pickle the state
            )
            paths_to_save.append(path_copy)
        
        with open(filename, 'wb') as f:
            pickle.dump(paths_to_save, f)
        
        self._log(f"\n✓ Saved {len(paths)} paths to {filename}")
    
    @staticmethod
    def load_paths(filename: str = "paths.pkl") -> List[PathInfo]:
        """Load paths from pickle file"""
        with open(filename, 'rb') as f:
            return pickle.load(f)


def analyze_paths(
    paths: List[PathInfo],
    binary_path: Optional[str] = None,
    generate_replays: bool = False,
    visualize: bool = True,
    verbose: bool = True
) -> dict:
    """
    Main entry point for path analysis
    
    Args:
        paths: List of paths to analyze
        binary_path: Optional binary path for replay scripts
        generate_replays: Generate replay scripts for each path
        visualize: Show visualization of paths
        verbose: Enable verbose output
    
    Returns:
        Dictionary with analysis results
    """
    analyzer = ConstraintAnalyzer(verbose=verbose)
    
    # Analyze constraints
    comparison = analyzer.compare_paths(paths)
    
    # Visualize interesting paths
    if visualize and paths:
        # Show first and last paths
        analyzer.visualize_path(paths[0])
        if len(paths) > 1:
            analyzer.visualize_path(paths[-1])
    
    # Generate replay scripts
    if generate_replays and binary_path:
        for path in paths[:5]:  # Only first 5 to avoid clutter
            output_file = f"replay_path_{path.path_id}.py"
            analyzer.generate_replay_script(path, binary_path, output_file)
    
    return comparison

