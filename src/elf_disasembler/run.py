import sys
import os
from elf_loader import load_elf
from disassembler import disassemble


PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, PROJECT_ROOT)

from scripts.analyzer import Analyzer

def main():
    if len(sys.argv) < 3:
        print("Usage: pythone run.py <input file name> <ARCH>(optional)")
        print("Example: pythone run.py input/Mult/asm.elf msp430")
        sys.exit(1)
    
    os.system("rm -rf output/*")
    input_file = sys.argv[1]
    arch = sys.argv[2] if(sys.argv[2]) else None 

    try:
        elf_info = load_elf(input_file, arch)
        instructions = disassemble(elf_info)
            
        # Export for processor generatio
    except Exception as e:
        import traceback
        traceback.print_exc()
        print(f"Fatal error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()