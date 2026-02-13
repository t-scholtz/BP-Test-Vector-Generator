import sys
import os
from scripts.analyzer import Analyzer


def main():
    if len(sys.argv) < 3:
        print("Usage: python run.py <input file name> <ARCH>")
        print("Example: python run.py input/Mult msp430")
        sys.exit(1)
    
    os.system("rm -rf output/*")
    input_file = sys.argv[1]
    arch = sys.argv[2]
    
    try:
        analyzer = Analyzer(input_file, arch)
    
        # Print summary
        analyzer.print_summary()
        
        # Print all code blocks
        # analyzer.print_blocks()
        
        # # Print all jumps
        # analyzer.print_jumps()
        
        # # Print all conditionals
        # analyzer.print_conditionals()


        analyzer.generate_vectors()
            
        # Export for processor generatio
    except Exception as e:
        print(f"Fatal error: {e}")
        sys.exit(1)


if __name__ == "__main__":
    main()