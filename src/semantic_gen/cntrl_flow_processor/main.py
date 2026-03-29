"""
Main entry point for RISC-V Trace Analysis
Orchestrates the analysis workflow
"""
import sys
import os


PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, PROJECT_ROOT)
# Add project root to Python path
sys.path.insert(0, PROJECT_ROOT)

from scripts.analyzer import TraceAnalyzer
from scripts.gen_mutants import gen_mutants

def main():
    if len(sys.argv) < 3:
        print("Usage: python main.py <input_elf> <ARCH>")
        print("Example: python main.py input/tHold/tHold.elf msp430")
        sys.exit(1)
    
    os.system("rm -rf output/*")
    os.system("mkdir -p output/")
    input_elf = sys.argv[1]
    arch = sys.argv[2]

    try:
        analyzer = TraceAnalyzer(input_elf, arch)
        analyzer.run()
        gen_mutants(analyzer=analyzer)
    except Exception as e:
        print(f"Fatal error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()