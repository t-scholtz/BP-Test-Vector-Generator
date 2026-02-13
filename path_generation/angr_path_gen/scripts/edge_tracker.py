from collections import defaultdict

class EdgeTracker:
    """
    Tracks edge coverage during symbolic execution with loop awareness
    """
    def __init__(self, reachable_edges, all_blocks, loops):
        """
        Initialize edge tracker
        
        Args:
            reachable_edges: set of (src_addr, dst_addr) tuples for edges
            all_blocks: list of CFGNode objects from cfg.graph.nodes()
            loops: list of Loop objects from LoopFinder
        """
        # Edge coverage tracking
        self.edge_coverage = {}  # edge -> hit count
        self.edge_lookup = defaultdict(list)  #addr -> edge
        for edge in reachable_edges:
            self.edge_coverage[edge] = 0
            self.edge_lookup[edge[0]].append(edge)

        # Build block lookup: addr -> CFGNode
        # This maps every address in a block to its CFGNode
        self.addr_to_block = {}
        for block in all_blocks:
            for addr in range(block.addr, block.addr + block.size):
                self.addr_to_block[addr] = block
        
        # Build adjacency list: block -> [(successor_block, edge)]
        # This allows fast edge marking when we know current block
        self.block_edges = {}  # CFGNode -> list of (successor_node, edge_tuple)
        for edge in reachable_edges:
            src_addr, dst_addr = edge
            
            # Find source block
            if src_addr in self.addr_to_block:
                src_block = self.addr_to_block[src_addr]
                
                if src_block not in self.block_edges:
                    self.block_edges[src_block] = []
                
                # Find destination block (if it exists)
                dst_block = self.addr_to_block.get(dst_addr, None)
                self.block_edges[src_block].append((dst_block, edge))
        
        # Loop tracking
        self.loops = {}  # loop_entry_addr -> Loop object
        self.loop_to_edges = {}  # loop_entry_addr -> set of edges in that loop
        print("Building loop tracking...")
        for loop in loops:
            loop_addr = loop.entry.addr
            self.loops[loop_addr] = loop
            self.loop_to_edges[loop_addr] = set()
            
            for body_node in loop.body_nodes:
                if body_node.addr in self.edge_lookup:
                    edges = self.edge_lookup[body_node.addr]
                    for edge in edges:
                        self.loop_to_edges[loop_addr].add(edge)
            
            print(f"  Loop @ {hex(loop_addr)}:")
            print(f"    Entry edges: {len(loop.entry_edges)}")
            print(f"    Exit edges: {len(loop.break_edges)}")
            print(f"    Back edges: {len(loop.continue_edges)}")
            print(f"    Total edges in loop: {len(self.loop_to_edges[loop_addr])}")
            print(f"    Body nodes: {len(loop.body_nodes)}")
            print(f"    Sub-loops: {len(loop.subloops)}")
        
        print(f"EdgeTracker initialized:")
        print(f"  Tracking {len(self.edge_coverage)} edges")
        print(f"  Mapped {len(self.addr_to_block)} addresses to blocks")
        print(f"  Built adjacency for {len(self.block_edges)} blocks")
        print(f"  Tracking {len(self.loops)} loops\n")


    def copy(self):
        """
        Create a deep copy of this EdgeTracker
        
        Returns:
            New EdgeTracker instance with copied state
        """
        import copy
        
        # Create new instance without calling __init__
        new_tracker = EdgeTracker.__new__(EdgeTracker)
        
        # Deep copy all mutable data structures
        new_tracker.edge_coverage = self.edge_coverage.copy()
        new_tracker.addr_to_block = self.addr_to_block.copy()  # Shallow OK (blocks are immutable references)
        new_tracker.block_edges = copy.deepcopy(self.block_edges)
        
        # Loop tracking - deep copy
        new_tracker.loops = self.loops.copy()  # Loop objects are references (shared is OK)
        new_tracker.loop_to_edges = self.loop_to_edges.copy()
        
        return new_tracker

    def mark_block(self, block):
        """
        Mark all outgoing edges from a block as covered
        
        Args:
            block: A block node object form cfg
        """
        # Get all outgoing edges from this block
        if not block:
            print(f"Invalide block passed {block}")
            return
        edges = self.find_edges_in_range(block.addr, block.addr+block.size)
        for addr in edges:
            edge = self.edge_lookup[addr]
            self.edge_coverage[edge]+=1
        

    #TODO OPT ALGO - this will get called a lot would be better to make it faster
    def find_edges_in_range(self, start_addr, end_addr):
        """
        Return list edges start addresses in given range 
        
        Args:
            start_addr: start of range inclusive
            end_addr: end of range inclusive
        """
        edge_list = []
        for addr in range(start_addr, end_addr+1,2): # can make faster if step in word sizes but then need to pass in step accoordingly - looking at even is still 2x speed up than all numbers
            if addr in self.edge_lookup:
                for edge in self.edge_lookup[addr]:
                    edge_list.append(edge)
        return edge_list
    
    def get_loop_coverage(self,loop):
        """Return the percentages of edges that have been coveredge so far in loop
            way cfg graphs works should also included the sub-graph data as part of it

            Args:
            loop: Takes in loop
            """
        entry_addr = loop.entry.addr
        edges = self.loop_to_edges[entry_addr]
        size = len(edges)
        if size == 0:
            return 1 #if no edges then all edges have been hit
        covered = 0
        for edge in edges:
            if edge in self.edge_coverage and self.edge_coverage[edge]>0:
                covered+=1
        return covered/size
    
    def get_coverage_percentage(self):
        """Calculate percentage of edges covered"""
        covered = sum(1 for count in self.edge_coverage.values() if count > 0)
        total = len(self.edge_coverage)
        return (covered / total) if total > 0 else 0
    
    def get_coverage_stats(self):
        """Get detailed coverage statistics"""
        total = len(self.edge_coverage)
        covered = sum(1 for count in self.edge_coverage.values() if count > 0)
        total_hits = sum(self.edge_coverage.values())
        
        # Loop statistics
        loop_stats = {}
        for loop_addr in self.loops:
            loop_stats[loop_addr] = {
                'total_edges': len(self.loop_to_edges[loop_addr]),
                'covered_edges': sum(1 for edge in self.loop_to_edges[loop_addr] 
                                    if self.edge_coverage.get(edge, 0) > 0),
                'coverage_percentage': self.get_loop_coverage_percentage(loop_addr),
                'times_entered': self.loop_coverage[loop_addr]
            }
        
        return {
            'total_edges': total,
            'covered_edges': covered,
            'uncovered_edges': total - covered,
            'coverage_percentage': (covered / total * 100) if total > 0 else 0,
            'total_hits': total_hits,
            'avg_hits_per_edge': total_hits / total if total > 0 else 0,
            'total_loops': len(self.loops),
            'loop_stats': loop_stats
        }
    
    def print_coverage_summary(self):
        """Print coverage summary including loop information"""
        stats = self.get_coverage_stats()
        
        print(f"\n=== Edge Coverage Summary ===")
        print(f"Total edges:      {stats['total_edges']}")
        print(f"Covered edges:    {stats['covered_edges']}")
        print(f"Uncovered edges:  {stats['uncovered_edges']}")
        print(f"Coverage:         {stats['coverage_percentage']:.2f}%")
        print(f"Total hits:       {stats['total_hits']}")
        print(f"Avg hits/edge:    {stats['avg_hits_per_edge']:.2f}")
        
        if stats['total_loops'] > 0:
            print(f"\n=== Loop Coverage ===")
            print(f"Total loops:      {stats['total_loops']}")
            
            for loop_addr, loop_stat in stats['loop_stats'].items():
                print(f"\n  Loop @ {hex(loop_addr)}:")
                print(f"    Edges: {loop_stat['covered_edges']}/{loop_stat['total_edges']}")
                print(f"    Coverage: {loop_stat['coverage_percentage']:.2f}%")
                print(f"    Entered: {loop_stat['times_entered']} times")
        
        print()