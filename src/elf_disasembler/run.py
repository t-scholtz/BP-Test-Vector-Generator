import sys
import os

# Set up paths so src/ and src/elf_disasembler/ are importable
_ELF_DIR = os.path.dirname(os.path.abspath(__file__))   # src/elf_disasembler/
_SRC_DIR = os.path.dirname(_ELF_DIR)                    # src/
if _SRC_DIR not in sys.path:
    sys.path.insert(0, _SRC_DIR)
if _ELF_DIR not in sys.path:
    sys.path.insert(0, _ELF_DIR)

from elf_loader import load_elf
from disassembler import disassemble, dump_disassembly
from writer import write_asm
from stats import compute_coverage, write_stats


def main():
    if len(sys.argv) < 2:
        print("Usage: python run.py <elf_file> [arch] [output_dir]")
        print("  arch options : riscvi, riscvim, msp430  (auto-detected if omitted)")
        print("  output_dir   : defaults to output/ in the current directory")
        sys.exit(1)

    input_file = sys.argv[1]
    arch       = sys.argv[2] if len(sys.argv) > 2 else None
    out_dir    = sys.argv[3] if len(sys.argv) > 3 else os.path.join(os.getcwd(), "src/elf_disasembler/output")

    os.makedirs(out_dir, exist_ok=True)

    try:
        elf_info = load_elf(input_file, arch)
        print(f"Loaded : {input_file}")
        print(f"  arch={elf_info.arch}  bits={elf_info.bits}")
        print(f"  code sections  : {[s.name for s in elf_info.sections]}")
        print(f"  data sections  : {[s.name for s in elf_info.data_sections]}")
        print(f"  symbols        : {len(elf_info.symbols)}")

        instructions = disassemble(elf_info)
        print(f"  instructions   : {len(instructions)}")

        # --- Output 1: compilable .s file ---
        asm_path = os.path.join(out_dir, "asm.s")
        write_asm(instructions, elf_info, asm_path)
        print(f"\nWrote: {asm_path}")

        # --- Output 2: ISA coverage data.txt ---
        coverage  = compute_coverage(instructions, elf_info.arch)
        data_path = os.path.join(out_dir, "data.txt")
        write_stats(coverage, input_file, data_path)
        print(f"Wrote: {data_path}")

        # Print coverage summary to stdout
        print(
            f"\nISA coverage: {len(coverage['canonical_used'])}"
            f" / {coverage['canonical_size']}"
            f" canonical instructions  ({coverage['coverage_pct']:.1f}%)"
        )

    except Exception as e:
        import traceback
        traceback.print_exc()
        print(f"\nFatal error: {e}")
        sys.exit(1)


if __name__ == "__main__":
    main()
