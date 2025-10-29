"""
Main entry point for RISC-V Trace Analysis
Orchestrates the analysis workflow
"""
import sys
import os
from scripts.analyzer import TraceAnalyzer
from scripts.gen_mutants import gen_mutants


def main():
    if len(sys.argv) < 2:
        print("Usage: python main.py <input_directory>")
        print("Example: python main.py input/tHold/")
        sys.exit(1)
    
    os.system("rm -rf output/*")
    input_dir = sys.argv[1]
    
    try:
        analyzer = TraceAnalyzer(input_dir)
        analyzer.run()
        gen_mutants(analyzer=analyzer)
    except Exception as e:
        print(f"Fatal error: {e}")
        sys.exit(1)


if __name__ == "__main__":
    main()