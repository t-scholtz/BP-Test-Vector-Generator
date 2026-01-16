"""
Main CLI entry point for symbolic execution framework
Simple interface: specify architecture and binary, get paths with constraints
"""

# =========================
# MUST BE FIRST (before angr imports)
# =========================
import sys
import logging
import faulthandler

# Flush output immediately (important for crashes)
sys.stdout.reconfigure(line_buffering=True)
sys.stderr.reconfigure(line_buffering=True)

# Dump Python crashes & segfaults
faulthandler.enable(all_threads=True)

# # Logging setup
# logging.basicConfig(
#     level=logging.DEBUG,
#     format="%(asctime)s [%(levelname)s] %(name)s: %(message)s",
# )

# # Enable deep angr logging
# for name in [
#     "angr",
#     "angr.calling_conventions",
#     "angr.sim_procedure",
#     "angr.engines.procedure",
#     "angr.engines.hook",
# ]:
#     logging.getLogger(name).setLevel(logging.DEBUG)

# =========================
# Normal imports AFTER logging
# =========================
from pathlib import Path
from scripts import explore_binary, get_architecture, ARCHITECTURES


def main():

    # -------------------------
    # Argument parsing
    # -------------------------
    if len(sys.argv) < 3:
        print("Usage: python run.py <arch> <binary> [output.csv] [max_steps]")
        print()
        print("Supported architectures:")
        for arch_name in ARCHITECTURES.keys():
            arch_config = get_architecture(arch_name)
            print(f"  - {arch_name:10s} ({arch_config.name})")
        return 1

    arch_name = sys.argv[1]
    binary_path = sys.argv[2]
    output_csv = sys.argv[3] if len(sys.argv) > 3 else "paths.csv"
    max_steps = int(sys.argv[4]) if len(sys.argv) > 4 else 2000

    # -------------------------
    # Architecture config
    # -------------------------
    try:
        arch_config = get_architecture(arch_name)
    except ValueError as e:
        print(f"Error: {e}")
        return 1

    if not Path(binary_path).exists():
        print(f"Error: Binary file not found: {binary_path}")
        return 1

    # -------------------------
    # Banner
    # -------------------------
    print(f"{'='*60}")
    print(f"Symbolic Execution - {arch_config.name}")
    print(f"{'='*60}")
    print(f"Binary:       {binary_path}")
    print(f"Output CSV:   {output_csv}")
    print(f"Max Steps:    {max_steps}")
    print()

    # -------------------------
    # Exploration (WITH CRASH TRACE)
    # -------------------------
    import traceback

    try:
        paths = explore_binary(
            binary_path=binary_path,
            arch_config=arch_config,
            max_steps=max_steps,
            output_csv=output_csv,
            verbose=True
        )
    except Exception:
        print("\n🔥 EXCEPTION DURING SYMBOLIC EXECUTION 🔥")
        traceback.print_exc()
        raise

    # -------------------------
    # Save constraints
    # -------------------------
    from scripts.analyze import ConstraintAnalyzer
    analyzer = ConstraintAnalyzer(verbose=True)
    pkl_file = output_csv.replace('.csv', '.pkl')
    analyzer.save_paths(paths, pkl_file)

    # -------------------------
    # Summary
    # -------------------------
    print(f"\n{'='*60}")
    print("COMPLETE")
    print(f"{'='*60}")
    print(f"Found {len(paths)} unique paths")
    print(f"Output files:")
    print(f"  - {output_csv}")
    print(f"  - {pkl_file}")
    print()

    return 0


if __name__ == "__main__":
    sys.exit(main())
