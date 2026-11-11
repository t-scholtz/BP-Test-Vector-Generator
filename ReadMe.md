# BSG_Project: test-vector generation

Takes a target ELF and produces the test programs that BespokeGenerator simulates.

| Path | Purpose |
|---|---|
| `InputData/<isa>/<target>/` | Target ELFs, created by `recast.py build` |
| `gen_data/gen_data.py` | Runs the whole pipeline over the targets |
| `src/elf_disasembler/` | Extracts instructions and code statistics |
| `src/syntax_gen/` | Syntactic approach: one test program per instruction category |
| `src/semantic_gen/` | Semantic approach: angr path enumeration, ISA simulation, path-constrained variants |
| `src/arch_defs/` | ISA-specific code generation, including the trampoline |
| `src/assembler/` | Assembles generated programs into hex for the testbench |

Normally this is driven from the repository root with `recast.py vectors`. To
run it directly:

```bash
python3 gen_data/gen_data.py riscv riscvim --mode both --jobs 4 --targets Mult Div
```

Each target runs in a private copy of `src/`, so targets are safe to run in
parallel. Output goes to `gen_data/output/<isa>/<target>/`:

- `source/` the original program
- `syn/` syntactic test vectors
- `path/` semantic test vectors, when path enumeration finished

Reports and per-target logs go to `logs/`. A target whose semantic stage fails is
reported as `syn-only`; this is expected for targets with large path spaces.
