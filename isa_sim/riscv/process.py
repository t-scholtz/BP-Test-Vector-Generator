import os
import sys
import shutil
import subprocess
from pathlib import Path

# Configuration
PATH = "/home/tjscholtz/Desktop/rivet/build"
SIM = "sim/rv32db"
INPUT = "uart_input.bin"
TRACE = "trace.csv"
PROGRAM = "tHold"
BIN = f"programs/bin/{PROGRAM}.bin"
SOURCE = f"programs/{PROGRAM}/{PROGRAM}.s"

# Local to script
INPUT_DIR = "./inputs"
OUTPUT_DIR = "./outputs"

def clean_directory(directory):
    """Remove and recreate a directory."""
    if os.path.exists(directory):
        shutil.rmtree(directory)
    os.makedirs(directory)

def main(program):
    """Run simulations for the specified program.
    Args:
        program: Name of the program to simulate
    """
    # Set up program-specific paths
    BIN = f"programs/bin/{program}.bin"
    SOURCE = f"programs/{program}/{program}.s"
    
    print(f"Running simulations for program: {program}\n")
    # Step 1: Clean output and input directories
    clean_directory(OUTPUT_DIR)
    
    # Step 2: Copy the source file into outputs
    source_path = os.path.join(PATH, SOURCE)
    if os.path.exists(source_path):
        shutil.copy2(source_path, OUTPUT_DIR)
        print(f"  Copied {SOURCE} to {OUTPUT_DIR}")
    else:
        print(f"  Warning: Source file not found at {source_path}")
    
    # Step 3: Process each input file
    
    # Check if input directory exists
    if not os.path.exists(INPUT_DIR):
        print(f"  Error: Input directory '{INPUT_DIR}' does not exist")
        return
    
    # Get all input files
    input_files = [f for f in os.listdir(INPUT_DIR) if os.path.isfile(os.path.join(INPUT_DIR, f))]
    
    if not input_files:
        print(f"  Warning: No input files found in '{INPUT_DIR}'")
        return
    
    print(f"  Found {len(input_files)} input file(s)")
    
    for input_file in input_files:
        print(f"\n  Processing: {input_file}")
        
        # Copy/rename input file to simulator's expected input location
        src_input = os.path.join(INPUT_DIR, input_file)
        dst_input = os.path.join(PATH, INPUT)
        shutil.copy2(src_input, dst_input)
        
        # Run the simulator
        sim_path = os.path.join(PATH, SIM)
        bin_path = os.path.join(PATH, BIN)
        
        try:
            # Change to the build directory to run the simulator
            result = subprocess.run(
                [sim_path, bin_path],
                cwd=PATH,
                capture_output=True,
                text=True,
                timeout=5  # 5 second timeout - MAGIC NUMBER!!!
            )
            
            if result.returncode == 0:
                print(f"    Simulation completed successfully")
            else:
                print(f"    Simulation failed with return code {result.returncode}")
                if result.stderr:
                    print(f"    Error: {result.stderr}")
            
        except subprocess.TimeoutExpired:
            print(f"    Simulation timed out")
        except FileNotFoundError:
            print(f"    Error: Simulator not found at {sim_path}")
            continue
        except Exception as e:
            print(f"    Error running simulator: {e}")
            continue
        
        # Copy the trace file to outputs with a unique name
        trace_src = os.path.join(PATH, TRACE)
        base_name = os.path.splitext(input_file)[0]
        trace_dst = os.path.join(OUTPUT_DIR, f"{base_name}.csv")
        
        if os.path.exists(trace_src):
            shutil.copy2(trace_src, trace_dst)
        else:
            print(f"    Warning: Trace file not found at {trace_src}")
    os.system(f"rm -rf {INPUT_DIR}/*")
    
    print("\nAll processing complete!")

if __name__ == "__main__":
    try:
        if len(sys.argv) < 2:
            print("Usage: python3 process.py <PROGRAM>")
            sys.exit(1)
        program = sys.argv[1]
    except KeyboardInterrupt:
        print("\nTest execution interrupted by user.")
        sys.exit(1)
    except Exception as e:
        print(f"Error during test execution: {e}")
        sys.exit(1)
    
    main(program)