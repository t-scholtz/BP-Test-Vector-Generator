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
    comparison = {
            'total_paths': len(paths),
            'paths': []
        }
        
    for path in paths:
        analysis = analyzer.analyze_path(path)
        comparison['paths'].append(analysis)
        
        if(verbose):
            print(f"\nPath {path.path_id}:")
            print(f"  Constraints:     {analysis['num_constraints']}")
            print(f"  Inputs:          {analysis['num_inputs']}")
            print(f"  Constraint types: {analysis['constraint_types']}")

    return comparison

