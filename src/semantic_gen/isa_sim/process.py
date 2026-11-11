import os
import sys
import shutil
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor, as_completed

# Configuration
BUILD_PATH = os.environ.get(
    "RIVET_BUILD",
    os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "..", "rivet", "build")),
)
INPUT_FILENAME = "uart_input.bin"
TRACE_FILENAME = "trace.csv"
SIM_TIMEOUT = 5  # seconds

# Local to script
INPUT_DIR = "./input"
OUTPUT_DIR = "./output"

def clean_directory(directory):
    """Remove and recreate a directory."""
    if os.path.exists(directory):
        shutil.rmtree(directory)
    os.makedirs(directory)

def run_one(input_file, sim_path, bin_path):
    """Run one simulation in an isolated temp dir so parallel runs can't
    clobber each other's trace.csv/ram.bin/dump.txt (the sim reads/writes
    those relative to its cwd).

    Returns the log lines produced for this input file.
    """
    logs = [f"\n  Processing: {input_file}"]
    src_input = os.path.join(INPUT_DIR, input_file)
    base_name = os.path.splitext(input_file)[0]

    work_dir = tempfile.mkdtemp(prefix=f"isa_sim_{base_name}_")
    try:
        dst_input = os.path.join(work_dir, INPUT_FILENAME)
        shutil.copy2(src_input, dst_input)

        try:
            logs.append(f"\tRunning: {sim_path} - {bin_path}")
            result = subprocess.run(
                [sim_path, bin_path],
                cwd=work_dir,
                capture_output=True,
                text=True,
                errors="replace",
                timeout=SIM_TIMEOUT,
            )

            if result.returncode == 0:
                logs.append("\tSimulation completed successfully")
            else:
                logs.append(f"\tSimulation failed with return code {result.returncode}")
                if result.stderr:
                    logs.append(f"    Error: {result.stderr}")

        except subprocess.TimeoutExpired:
            logs.append("    Simulation timed out")
            return logs
        except FileNotFoundError:
            logs.append(f"    Error: Simulator not found at {sim_path}")
            return logs
        except Exception as e:
            logs.append(f"    Error running simulator: {e}")
            return logs

        trace_src = os.path.join(work_dir, TRACE_FILENAME)
        trace_dst = os.path.join(OUTPUT_DIR, f"{base_name}.csv")

        if os.path.exists(trace_src):
            shutil.copy2(trace_src, trace_dst)
            logs.append(f"    Copied trace to: {trace_dst}")
        else:
            logs.append(f"    Warning: Trace file not found at {trace_src}")

        return logs
    finally:
        shutil.rmtree(work_dir, ignore_errors=True)

def main(program, arch, sim, workers=None):
    """Run simulations for the specified program, in parallel across input files.
    Args:
        program: Name of the program to simulate
        arch: Target architecture
        sim: Name of the simulator to use
        workers: Number of parallel workers (defaults to CPU count)
    """

    # Set up program-specific paths
    sim_path = os.path.join(BUILD_PATH, "sim", sim)
    bin_path = os.path.join(BUILD_PATH, "programs", "bin", arch, f"{program}.bin")

    print(f"Running simulations for program: {program}")
    print(f"Using simulator: {sim}\n")

    # Step 1: Clean output directory
    clean_directory(OUTPUT_DIR)

    # Step 2: Process each input file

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

    workers = workers or min(len(input_files), os.cpu_count() or 1)
    print(f"  Running with {workers} parallel worker(s)")

    with ThreadPoolExecutor(max_workers=workers) as executor:
        futures = [
            executor.submit(run_one, input_file, sim_path, bin_path)
            for input_file in input_files
        ]
        for future in as_completed(futures):
            print("\n".join(future.result()))

    # Clean up input directory
    for input_file in os.listdir(INPUT_DIR):
        file_path = os.path.join(INPUT_DIR, input_file)
        try:
            if os.path.isfile(file_path):
                os.unlink(file_path)
        except Exception as e:
            print(f"Error deleting {file_path}: {e}")

    print("\nAll processing complete!")

if __name__ == "__main__":
    try:
        if len(sys.argv) < 4:
            print("Usage: python3 process.py <PROGRAM> <ARCH> <SIM> [WORKERS]")
            print("Example: python3 process.py tHold msp430 msp430db")
            sys.exit(1)

        program = sys.argv[1]
        arch = sys.argv[2]
        sim = sys.argv[3]
        workers = int(sys.argv[4]) if len(sys.argv) > 4 else None

        main(program, arch, sim, workers)

    except KeyboardInterrupt:
        print("\nTest execution interrupted by user.")
        sys.exit(1)
    except Exception as e:
        print(f"Error during test execution: {e}")
        sys.exit(1)
