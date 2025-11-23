import angr
import monkeyhex  # optional, pretty hex print


proj = angr.Project("orignal.elf", auto_load_libs=False)
print(proj.arch)

cfg = proj.analyses.CFGFast()

print("Nodes:", len(cfg.graph.nodes()))
print("Edges:", len(cfg.graph.edges()))


cfg2 = proj.analyses.CFGEmulated()
print("Nodes:", len(cfg2.graph.nodes()))
print("Edges:", len(cfg2.graph.edges()))
