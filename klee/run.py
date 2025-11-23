#!/usr/bin/env python3
import os
import subprocess
from pathlib import Path

def run(cmd, **kwargs):
    """Run a shell command and exit if it fails."""
    return subprocess.run(cmd, shell=True, check=True, **kwargs)

def main():
    # Step 1: Rebuild
    run("make clean")
    run("make build")

    # Step 2: Ensure klee-data exists
    os.makedirs("klee-data", exist_ok=True)

    # Step 3: Get list of .ktest files
    ktest_dir = Path("klee-last")
    ktest_files = sorted(ktest_dir.glob("test*.ktest"))

    if not ktest_files:
        print("No test*.ktest files found in klee-last/")
        return

    # Step 4: Process each .ktest file
    for count, fpath in enumerate(ktest_files):
        print(f"Processing {fpath}")

        # Run ktest-tool and capture output
        result = subprocess.run(
            ["ktest-tool", str(fpath)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            check=True
        )

        hex_lines = []

        # Extract int lines and convert to hex
        for line in result.stdout.splitlines():
            if "int :" in line:
                try:
                    parts = line.split("int :", 1)
                    int_str = parts[1].strip()
                    int_value = int(int_str)

                    if int_value < 0:
                        int_value &= 0xFFFFFFFF #hard limit to 32bit hex - may want to change depending on target

                    hex_value = f"{int_value:08x}"
                    hex_lines.append(hex_value)

                except Exception as e:
                    print(f"Warning: could not parse line '{line}': {e}")

        # Write results to klee-data/test_X.txt
        output_file = Path("klee-data") / f"test_{count}.txt"
        with open(output_file, "w") as out:
            out.write("\n".join(hex_lines))


if __name__ == "__main__":
    main()
