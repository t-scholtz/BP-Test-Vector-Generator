import sys
import os

_SYNTAX_DIR  = os.path.dirname(os.path.abspath(__file__))  # syntax_gen/
_SRC_DIR     = os.path.dirname(_SYNTAX_DIR)                 # src/
_SCRIPTS_DIR = os.path.join(_SYNTAX_DIR, "scripts")

for _p in (_SRC_DIR, _SCRIPTS_DIR):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from scripts.analyzer import Analyzer


def main():
    os.system('rm -rf output/*')

    if len(sys.argv) < 2:
        print("Usage: python3 main.py <elf_file> [arch]")
        print("  elf_file : path to the ELF binary to analyse")
        print("  arch     : optional override — riscvi | riscvim | msp430")
        print("             (auto-detected from ELF header if omitted)")
        sys.exit(1)

    elf_file = sys.argv[1]
    arch     = sys.argv[2] if len(sys.argv) > 2 else None

    try:
        analyzer = Analyzer(elf_file, arch)
        analyzer.load_paths()
        analyzer.generate_vectors()

    except Exception as e:
        import traceback
        traceback.print_exc()
        print(f"Fatal error: {e}")
        sys.exit(1)


if __name__ == "__main__":
    main()
