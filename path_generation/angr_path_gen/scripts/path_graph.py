from typing import List, Tuple, Dict, Optional, Set
import subprocess
import networkx as nx
from pathlib import Path


class PathGraph:
    """
    A custom graph implementation where nodes are lists of integers.
    Edges connect lists that differ by exactly one element.
    """
    
    def __init__(self):
        """Initialize an empty graph."""
        self.nodes: Dict[str, Tuple[int, ...]] = {}  # node_id -> tuple of ints
        self.graph = nx.Graph()
    
    def add_node(self, node_data: List[int]) -> bool:
        """
        Add a node to the graph if it doesn't already exist.
        Also checks for and creates edges to existing nodes that differ by one element.
        
        Args:
            node_data: List of integers representing the node
            
        Returns:
            True if node was added, False if it already existed
        """
        node_id = ''.join(str(x) for x in node_data)
        
        if node_id in self.nodes:
            return False
        
        # Convert to tuple for storage
        node_tuple = tuple(node_data)
        
        # Add the node to both data structures
        self.nodes[node_id] = node_tuple
        self.graph.add_node(node_id)
        
        # Check for edges with existing nodes
        for existing_id, existing_tuple in self.nodes.items():
            if existing_id != node_id and self._differs_by_one(node_tuple, existing_tuple):
                self.graph.add_edge(node_id, existing_id)
        
        return True
    
    def _differs_by_one(self, list1: Tuple[int, ...], list2: Tuple[int, ...]) -> bool:
        """
        Check if two lists differ by exactly one contiguous gap.
        A gap can be:
        - One or more missing elements (e.g., [a,b,c,d] matches [a,d])
        - One element changed (e.g., [a,b,c] matches [a,x,c])
        
        Args:
            list1: First tuple of integers
            list2: Second tuple of integers
            
        Returns:
            True if they differ by exactly one contiguous gap/change, False otherwise
        """
        len1, len2 = len(list1), len(list2)
        
        # Case 1: Different lengths - one has a contiguous gap
        if len1 != len2:
            shorter, longer = (list1, list2) if len1 < len2 else (list2, list1)
            
            # Try removing contiguous subsequences from longer to match shorter
            for start in range(len(longer)):
                for end in range(start + 1, len(longer) + 1):
                    # Remove elements from start to end (exclusive)
                    truncated = longer[:start] + longer[end:]
                    if truncated == shorter:
                        return True
            return False
        
        # Case 2: Same length - check if they differ in exactly one contiguous segment
        else:
            # Find the first position where they differ
            first_diff = None
            for i in range(len1):
                if list1[i] != list2[i]:
                    first_diff = i
                    break
            
            # If no differences, they're identical (not a valid match)
            if first_diff is None:
                return False
            
            # Find the last position where they differ
            last_diff = None
            for i in range(len1 - 1, -1, -1):
                if list1[i] != list2[i]:
                    last_diff = i
                    break
            
            # Check if all differences are in one contiguous segment
            # This means: prefix matches, middle differs, suffix matches
            # Valid if there's exactly one contiguous segment of differences
            
            # For same length, we consider it valid if there's ONE contiguous
            # block of differences (even if that block is length 1)
            return True  # Any contiguous difference segment counts
    
    def get_paths(self) -> List[str]:
        """
        Find all connected components in the graph.
        For each component, returns the outlier nodes (longest and shortest).
        
        Returns:
            Set of outlier nodes (node_ids)
        """
        if not self.nodes:
            return set()
        
        # Get all connected components
        components = list(nx.connected_components(self.graph))
        
        outliers = set()
        
        for component in components:
            if len(component) == 0:
                continue
            
            # Find longest and shortest nodes in this component
            longest_id = None
            shortest_id = None
            max_length = -1
            min_length = float('inf')
            
            for node_id in component:
                node_tuple = self.nodes[node_id]
                node_length = len(node_tuple)
                
                if node_length > max_length:
                    max_length = node_length
                    longest_id = node_id
                
                if node_length < min_length:
                    min_length = node_length
                    shortest_id = node_id
            
            # Add outliers (avoid duplicates if longest == shortest)
            if longest_id:
                outliers.add(longest_id)
            if shortest_id and shortest_id != longest_id:
                outliers.add(shortest_id)
        
        return outliers
    
    def get_component_info(self) -> List[Dict[str, any]]:
        """
        Get detailed information about each connected component.
        
        Returns:
            List of dictionaries containing component information
        """
        if not self.nodes:
            return []
        
        components = list(nx.connected_components(self.graph))
        component_info = []
        
        for idx, component in enumerate(components):
            nodes_in_component = list(component)
            
            # Find longest and shortest
            longest_id = max(nodes_in_component, key=lambda nid: len(self.nodes[nid]))
            shortest_id = min(nodes_in_component, key=lambda nid: len(self.nodes[nid]))
            
            component_info.append({
                'component_id': idx,
                'size': len(component),
                'nodes': nodes_in_component,
                'longest_node_id': longest_id,
                'longest_node': list(self.nodes[longest_id]),
                'shortest_node_id': shortest_id,
                'shortest_node': list(self.nodes[shortest_id])
            })
        
        return component_info

    
    def visualize_graph(self, output_dir: str = "output"):
        """
        Visualize the graph using Graphviz via dot command.
        
        Args:
            graph: NetworkX graph to visualize
            output_dir: Directory to save output files
        """
        # Create output directory if it doesn't exist
        Path(output_dir).mkdir(parents=True, exist_ok=True)
        
        dot_file = f"{output_dir}/Compress.dot"
        png_file = f"{output_dir}/compress.png"
        
        # Write graph to dot file
        nx.drawing.nx_pydot.write_dot(self.graph, dot_file)
        
        # Convert dot to png using Graphviz
        subprocess.call(["dot", "-Tpng", dot_file, "-o", png_file])
        
        print(f"Graph saved to {png_file}")