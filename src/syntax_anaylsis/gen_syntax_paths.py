import sys
import os

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, PROJECT_ROOT)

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
        #analyzer.print_summary()
        analyzer.generate_vectors()
            
        # Export for processor generatio
    except Exception as e:
        import traceback
        traceback.print_exc()
        print(f"Fatal error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()