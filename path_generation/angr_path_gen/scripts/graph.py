import subprocess
from pathlib import Path
from typing import List, Tuple, Dict
import networkx as nx
import hashlib

def build_graph(list_of_lists: List[List[int]]) -> Tuple[nx.Graph, Dict[str, Tuple[int, ...]]]:
    """
    Creates a graph where nodes are lists and edges connect lists that differ by exactly one element.
    
    Args:
        list_of_lists: A list of lists of integers
        
    Returns:
        A tuple of (NetworkX Graph object, conversion table mapping node names to original lists)
    """
    # Convert lists to tuples so they can be used as node identifiers
    nodes = [tuple(lst) for lst in list_of_lists]
    
    # Create conversion table
    conversion_table = {}
    
    # Initialize NetworkX graph
    G = nx.Graph()
    
    # Add all nodes with hashed names
    for idx, node in enumerate(nodes):
        # Create a readable hash-based name
        node_name = create_node_name(node, idx)
        conversion_table[node_name] = node
        
        # Add node - the node_name itself will be used as the label
        G.add_node(node_name)
    
    # Create reverse lookup for adding edges
    node_to_name = {v: k for k, v in conversion_table.items()}
    
    # Compare each pair of nodes and add edges
    for i in range(len(nodes)):
        for j in range(i + 1, len(nodes)):
            if differs_by_one(nodes[i], nodes[j]):
                name_i = node_to_name[nodes[i]]
                name_j = node_to_name[nodes[j]]
                G.add_edge(name_i, name_j)
    
    return G, conversion_table


def create_node_name(node: Tuple[int, ...], index: int) -> str:
    """
    Create a readable node name using hash.
    
    Args:
        node: Tuple of integers
        index: Index in the original list (for uniqueness)
        
    Returns:
        A string node name
    """
    # Create a hash of the node
    node_str = str(node)
    hash_obj = hashlib.md5(node_str.encode())
    hash_short = hash_obj.hexdigest()[:8]  # Use first 8 characters
    
    # Combine with index for readability
    return f"node_{index}_{hash_short}"


def differs_by_one(list1: Tuple[int, ...], list2: Tuple[int, ...]) -> bool:
    """
    Check if two lists differ by exactly one element.
    This means one list has exactly one more or one fewer element than the other,
    or they have the same length but differ in exactly one position.
    """
    len1, len2 = len(list1), len(list2)
    
    # Case 1: One list has exactly one more element
    if abs(len1 - len2) == 1:
        shorter, longer = (list1, list2) if len1 < len2 else (list2, list1)
        # Check if we can remove one element from longer to get shorter
        for i in range(len(longer)):
            if longer[:i] + longer[i+1:] == shorter:
                return True
        return False
    
    # Case 2: Same length, differ in exactly one position
    elif len1 == len2:
        differences = sum(1 for a, b in zip(list1, list2) if a != b)
        return differences == 1
    
    # Different lengths by more than 1
    return False


def analyze_connected_components(graph: nx.Graph, 
                                 conversion_table: Dict[str, Tuple[int, ...]]) -> List[Dict]:
    """
    Analyze each connected component (subgraph) and extract min/max lengths.
    
    Args:
        graph: NetworkX graph
        conversion_table: Dictionary mapping node names to original tuples
        
    Returns:
        List of dictionaries containing component statistics
    """
    components_info = []
    
    # Get all connected components
    connected_components = list(nx.connected_components(graph))
    
    for idx, component in enumerate(connected_components):
        # Get lengths of all nodes in this component
        lengths = [len(conversion_table[node]) for node in component]
        
        component_info = {
            'component_id': idx,
            'num_nodes': len(component),
            'min_length': min(lengths),
            'max_length': max(lengths),
            'nodes': sorted(list(component))
        }
        
        components_info.append(component_info)
    
    return components_info


def print_component_analysis(components_info: List[Dict], 
                             conversion_table: Dict[str, Tuple[int, ...]]):
    """
    Print analysis of connected components.
    
    Args:
        components_info: List of component statistics
        conversion_table: Dictionary mapping node names to original tuples
    """
    print("\n" + "="*70)
    print("CONNECTED COMPONENTS ANALYSIS")
    print("="*70)
    
    for comp_info in components_info:
        print(f"\nComponent {comp_info['component_id']}:")
        print(f"  Number of nodes: {comp_info['num_nodes']}")
        print(f"  Min length: {comp_info['min_length']}")
        print(f"  Max length: {comp_info['max_length']}")
        print(f"  Length range: [{comp_info['min_length']}, {comp_info['max_length']}]")
        print(f"  Nodes:")
        for node in comp_info['nodes']:
            original_list = list(conversion_table[node])
            print(f"    {node}: {original_list} (length {len(original_list)})")
    
    print("="*70 + "\n")


def save_component_analysis(components_info: List[Dict],
                            conversion_table: Dict[str, Tuple[int, ...]],
                            output_dir: str = "output"):
    """
    Save component analysis to a text file.
    
    Args:
        components_info: List of component statistics
        conversion_table: Dictionary mapping node names to original tuples
        output_dir: Directory to save the file
    """
    Path(output_dir).mkdir(parents=True, exist_ok=True)
    
    analysis_file = f"{output_dir}/component_analysis.txt"
    
    with open(analysis_file, 'w') as f:
        f.write("="*70 + "\n")
        f.write("CONNECTED COMPONENTS ANALYSIS\n")
        f.write("="*70 + "\n")
        
        for comp_info in components_info:
            f.write(f"\nComponent {comp_info['component_id']}:\n")
            f.write(f"  Number of nodes: {comp_info['num_nodes']}\n")
            f.write(f"  Min length: {comp_info['min_length']}\n")
            f.write(f"  Max length: {comp_info['max_length']}\n")
            f.write(f"  Length range: [{comp_info['min_length']}, {comp_info['max_length']}]\n")
            f.write(f"  Nodes:\n")
            for node in comp_info['nodes']:
                original_list = list(conversion_table[node])
                f.write(f"    {node}: {original_list} (length {len(original_list)})\n")
        
        f.write("="*70 + "\n")
    
    print(f"Component analysis saved to {analysis_file}")


def print_conversion_table(conversion_table: Dict[str, Tuple[int, ...]]):
    """
    Print the conversion table in a readable format.
    
    Args:
        conversion_table: Dictionary mapping node names to original tuples
    """
    print("\n" + "="*60)
    print("CONVERSION TABLE")
    print("="*60)
    print(f"{'Node Name':<30} {'Original List':<30}")
    print("-"*60)
    for node_name, original_tuple in sorted(conversion_table.items()):
        print(f"{node_name:<30} {str(list(original_tuple)):<30}")
    print("="*60 + "\n")


def save_conversion_table(conversion_table: Dict[str, Tuple[int, ...]], 
                         output_dir: str = "output"):
    """
    Save the conversion table to a text file.
    
    Args:
        conversion_table: Dictionary mapping node names to original tuples
        output_dir: Directory to save the file
    """
    Path(output_dir).mkdir(parents=True, exist_ok=True)
    
    table_file = f"{output_dir}/conversion_table.txt"
    
    with open(table_file, 'w') as f:
        f.write("="*60 + "\n")
        f.write("CONVERSION TABLE\n")
        f.write("="*60 + "\n")
        f.write(f"{'Node Name':<30} {'Original List':<30}\n")
        f.write("-"*60 + "\n")
        for node_name, original_tuple in sorted(conversion_table.items()):
            f.write(f"{node_name:<30} {str(list(original_tuple)):<30}\n")
        f.write("="*60 + "\n")
    
    print(f"Conversion table saved to {table_file}")


def visualize_graph(graph: nx.Graph, output_dir: str = "output"):
    """
    Visualize the graph using Graphviz via dot command.
    
    Args:
        graph: NetworkX graph to visualize
        output_dir: Directory to save output files
    """
    # Create output directory if it doesn't exist
    Path(output_dir).mkdir(parents=True, exist_ok=True)
    
    dot_file = f"{output_dir}/cfg.dot"
    png_file = f"{output_dir}/cfg.png"
    
    # Write graph to dot file
    nx.drawing.nx_pydot.write_dot(graph, dot_file)
    
    # Convert dot to png using Graphviz
    subprocess.call(["dot", "-Tpng", dot_file, "-o", png_file])
    
    print(f"Graph saved to {png_file}")


# Example usage
if __name__ == "__main__":
    # Example with multiple disconnected components
    lists = [
[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 188, 56, 152, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 188, 56, 152, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
, [0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 160, 96, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 96, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
, [0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 96, 160, 96, 160, 96, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
, [0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 96, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 96, 160, 96, 160, 96, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 188, 56, 152, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 188, 56, 152, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 188, 56, 152, 160, 96, 160, 96, 160, 96, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 96, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
, [0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 188, 56, 152, 160, 96, 160, 96, 160, 96, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 96, 160, 96, 160, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
,[0, 576, 260, 456, 416, 620, 420, 416, 620, 420, 416, 620, 420, 416, 620, 420, 468, 24, 228, 56, 152, 160, 96, 188, 56, 152, 160, 96, 160, 96, 188, 56, 152, 160, 96, 160, 96, 160, 96, 188, 240, 480, 528, 488, 656, 516, 488, 656, 516, 488, 656, 516, 488, 656, 516, 540, 596, 12, 16]
]
    
    graph, conversion_table = build_graph(lists)
    
    print("Graph statistics:")
    print(f"Number of nodes: {graph.number_of_nodes()}")
    print(f"Number of edges: {graph.number_of_edges()}")
    print(f"Number of connected components: {nx.number_connected_components(graph)}")
    
    # Analyze connected components
    components_info = analyze_connected_components(graph, conversion_table)
    print_component_analysis(components_info, conversion_table)
    save_component_analysis(components_info, conversion_table)
    
    # Print conversion table
    print_conversion_table(conversion_table)
    
    print("\nEdges:")
    for edge in graph.edges():
        node1_list = list(conversion_table[edge[0]])
        node2_list = list(conversion_table[edge[1]])
        print(f"  {edge[0]} ({node1_list}) -- {edge[1]} ({node2_list})")
    
    # Save conversion table to file
    save_conversion_table(conversion_table)
    
    # Visualize the graph
    visualize_graph(graph)