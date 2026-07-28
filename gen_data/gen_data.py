#!/usr/bin/env python3
"""
gen_data.py  –  BSG pipeline automation
Usage:  python3 gen_data.py <ARCH>
Example: python3 gen_data.py riscvi

Runs every test in Tests/<ARCH>/ through the full processing pipeline.
If a step fails for a given test the error is recorded and the script
continues with the next test rather than aborting everything.
"""

import sys
import os
import shutil
import signal
import subprocess
import resource
import time
from datetime import datetime
from pathlib import Path

# ──────────────────────────────────────────────────────────────────────────────
# CONFIGURATION  –  edit these paths / commands to match your project layout
# ──────────────────────────────────────────────────────────────────────────────

# Root of the project (the folder that contains src/, Tests/, etc.)
PROJECT_ROOT = Path("~/Desktop/BSG_Project").expanduser()

# Where per-architecture test directories live
TESTS_ROOT = PROJECT_ROOT / "InputData"

# Where to write logs
LOG_DIR = PROJECT_ROOT / "logs"

# Pipeline definition.
# Each step is a dict with:
#   "name"    – human-readable label used in logs
#   "cwd"     – working directory to run the command in (relative to PROJECT_ROOT or absolute)
#   "cmd"     – list of tokens; use the placeholders below (substituted at runtime):
#                 {arch}      – architecture string  (e.g. "riscvi")
#                 {test}      – test name            (e.g. "rle")
#                 {test_dir}  – full path to Tests/<arch>/<test>/
#                 {elf}       – shorthand for Tests/<arch>/<test>.elf  (adjust if needed)
#
# The steps below mirror the manual workflow you described.  Tweak as needed.
# ──────────────────────────────────────────────────────────────────────────────

PATH_GEN = {
        "name": "path_generation",
        "cwd": PROJECT_ROOT / "src" / "semantic_gen" / "path_generation",
        "cmd": ["python3", "all_paths.py", "{arch}", "{elf}"],
    }
SIM =    {
        "name": "isa_sim",
        "cwd": PROJECT_ROOT / "src" / "semantic_gen" /  "isa_sim",
        "cmd": ["python3", "process.py", "{test}","{ver}" ,"{sim}"],
    }
FLOW_GEN =    {
        "name": "control_flow_mutant",
        "cwd": PROJECT_ROOT / "src" / "semantic_gen" /  "control_flow_mutant",
        "cmd": ["python3", "main.py", "{elf}", "{ver}"],
    }
ASM =    {
        "name": "assembler",
        "cwd": PROJECT_ROOT / "src" / "assembler",
        "cmd": ["bash", "build.sh", "{arch}"],
    }

STATS_GEN =    {
        "name": "elf_disasembler",
        "cwd": PROJECT_ROOT / "src" / "elf_disasembler",
        "cmd": ["python3", "run.py","{elf}" ,"{ver}"],
    }

SYN_GEN =    {
        "name": "syntax_gen",
        "cwd": PROJECT_ROOT / "src" / "syntax_gen",
        "cmd": ["python3", "gen_syntax_paths.py","{elf}" ,"{ver}"],
    }

# ──────────────────────────────────────────────────────────────────────────────


def expand(template: str, **kwargs) -> str:
    """Simple {placeholder} substitution in a command token."""
    return template.format(**kwargs)


def limit_memory(max_mem_mb):
    max_bytes = max_mem_mb * 1024 * 1024
    resource.setrlimit(resource.RLIMIT_AS, (max_bytes, max_bytes))


def clean_log_dir():
    """Remove and recreate LOG_DIR so each run starts with a clean logs folder."""
    if LOG_DIR.exists():
        shutil.rmtree(LOG_DIR)
    LOG_DIR.mkdir(parents=True, exist_ok=True)


def log(log_data: dict, test:str, stage: str):
    print("logging data")
    with open(LOG_DIR / f"{test}.log", 'w') as f:
        f.write(f"Error during data generation: {test} | {stage}\n")
        f.write(f"stdout : {log_data['stdout']}\n")
        f.write(f"stderr : {log_data['stderr']}\n")
        f.write(f"returncode : {log_data['returncode']}\n")

def run_step(step: dict, subs: dict, timeout: int = 500, max_mem_mb: int = 24000) -> dict:
    """
    Run one pipeline step.  Returns a result dict:
        { "ok": bool, "stdout": str, "stderr": str, "returncode": int }
    The child process is limited to max_mem_mb MB of virtual address space;
    if it exceeds that limit the OS kills it and the step is logged as failed.
    """
    cwd = Path(expand(str(step["cwd"]), **subs))
    cmd = [expand(tok, **subs) for tok in step["cmd"]]

    print(f"running {cmd} , {cwd}")

    if not cwd.exists():
        data_log = {
            "stdout": "",
            "stderr": f"Working directory does not exist: {cwd}",
            "returncode": -1,
        }
        log(data_log , subs["test"], cwd)
        return False

    try:
        result = subprocess.run(
            cmd,
            cwd=cwd,
            timeout=timeout,
            preexec_fn=lambda: limit_memory(max_mem_mb),
        )

        if result.returncode == 0:
            return True
        else:
            # Negative returncode on Linux means the process was killed by that signal
            killed_by_signal = result.returncode < 0
            oom_killed = killed_by_signal and abs(result.returncode) == signal.SIGKILL
            if oom_killed:
                stderr_msg = f"Process exceeded memory limit ({max_mem_mb} MB) and was killed"
            else:
                stderr_msg = f"Process failed with return code {result.returncode}"
            print(stderr_msg)
            data_log = {
                "stdout": "",
                "stderr": stderr_msg,
                "returncode": result.returncode,
            }
            log(data_log , subs["test"], cwd)
            return False
    except subprocess.TimeoutExpired:
        data_log = {
                "stdout": "Timeout",
                "stderr": f"Step timed out after {timeout}s",
                "returncode": -1,
            }
        log(data_log , subs["test"], cwd)
        return False
    except MemoryError:
        data_log = {
                "stdout": "",
                "stderr": f"Process exceeded memory limit ({max_mem_mb} MB)",
                "returncode": -1,
            }
        log(data_log , subs["test"], cwd)
        return False
    except Exception as exc:
        data_log = {
                "stdout": "",
                "stderr": str(exc),
                "returncode": -1,
            }
        log(data_log , subs["test"], cwd)
        return False

def timed_run(step: dict, subs: dict, timings: dict, key: str, **kwargs) -> bool:
    """
    Run a pipeline step like run_step(), recording only the step's own
    processing time (subprocess duration) into timings[key] - excludes
    any file copy/move/mkdir bookkeeping done around the call site.
    """
    start = time.perf_counter()
    ok = run_step(step, subs, **kwargs)
    timings[key] = time.perf_counter() - start
    return ok


def build_report_row(test: str, timings: dict, status: str) -> dict:
    syntax_time = (
        timings.get("elf_disasembler", 0.0)
        + timings.get("assembler_source", 0.0)
        + timings.get("syntax_gen", 0.0)
        + timings.get("assembler_syn", 0.0)
    )
    symbolic_time = (
        timings.get("path_generation", 0.0)
        + timings.get("isa_sim", 0.0)
        + timings.get("control_flow_mutant", 0.0)
        + timings.get("assembler_path", 0.0)
    )
    return {
        "test": test,
        "syntax_time": syntax_time,
        "symbolic_time": symbolic_time,
        "total_time": syntax_time + symbolic_time,
        "status": status,
    }


def write_timing_report(arch: str, report_rows: list):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")
    report_path = LOG_DIR / f"timing_report_{arch}_{ts}.log"

    with open(report_path, "w") as f:
        f.write(f"{'='*70}\n")
        f.write(f"BSG Pipeline timing report  |  arch={arch}\n")
        f.write(f"{'='*70}\n")
        f.write(f"{'test':<20}{'syntax_s':>12}{'symbolic_s':>12}{'total_s':>12}{'status':>10}\n")

        total_syntax = total_symbolic = 0.0
        for row in report_rows:
            f.write(
                f"{row['test']:<20}"
                f"{row['syntax_time']:>12.3f}"
                f"{row['symbolic_time']:>12.3f}"
                f"{row['total_time']:>12.3f}"
                f"{row['status']:>10}\n"
            )
            total_syntax += row["syntax_time"]
            total_symbolic += row["symbolic_time"]

        n = len(report_rows) or 1
        f.write(f"{'-'*66}\n")
        f.write(f"{'TOTAL':<20}{total_syntax:>12.3f}{total_symbolic:>12.3f}{total_syntax+total_symbolic:>12.3f}\n")
        f.write(f"{'AVERAGE':<20}{total_syntax/n:>12.3f}{total_symbolic/n:>12.3f}{(total_syntax+total_symbolic)/n:>12.3f}\n")

    print(f"[INFO] Timing report written to {report_path}")


def main():
    if len(sys.argv) < 3:
        print("Usage:   python3 gen_data.py <ARCH> <TEST_DIR/VER> <ISA_Sim>")
        print("Example: python3 gen_data.py riscv riscvi rv32db")
        sys.exit(1)

    arch = sys.argv[1]
    test_dir = sys.argv[2]
    ver = test_dir
    sim = sys.argv[3] if len(sys.argv) > 3 else "rv32db" #msp430db
    test_root = TESTS_ROOT / test_dir   

    # ── Validate test directory ───────────────────────────────────────────────
    if not test_root.exists():
        print(f"[ERROR] Test directory not found: {test_root}")
        sys.exit(1)

    tests = sorted([d.name for d in test_root.iterdir() if d.is_dir()])
    if not tests:
        print(f"[WARN]  No subdirectories found in {test_root}")
        sys.exit(0)

    os.system(f"rm -rf {PROJECT_ROOT}/gen_data/output/*")
    clean_log_dir()
    
    # ── Summary counters ──────────────────────────────────────────────────────
    total = len(tests)
    passed = 0          # all steps succeeded
    partial = 0         # some steps failed
    report_rows = []    # per-test timing report rows

    print(f"{'='*70}")
    print(f"BSG Pipeline  |  arch={arch}  |  {total} tests")
    print(f"{'='*70}")

    for test in tests:
        test_dir = test_root / test
        subs = {
            "arch": arch,
            "ver": ver,
            "test": test,
            "test_dir": str(test_dir),
            "elf": str(test_dir / f"{test}.elf"),
            "asm": str(test_dir / f"{test}.s"),
            "sim": sim
        }

        print(f"running test {test}")

        timings = {}
        status = "partial"

        #Gen stats and extract core code
        if not timed_run(STATS_GEN, subs, timings, "elf_disasembler"):
            print(f"Crash {test} - syntax")
            sys.exit()
            continue


        os.system(f"mkdir -p {PROJECT_ROOT}/gen_data/output/{test}/source")
        os.system(f"cp {PROJECT_ROOT}/src/elf_disasembler/output/data.txt {PROJECT_ROOT}/gen_data/output/{test}/data.txt")
        os.system(f"rm -rf {PROJECT_ROOT}/src/assembler/input/*")
        os.system(f"cp {PROJECT_ROOT}/src/elf_disasembler/output/asm.s {PROJECT_ROOT}/src/assembler/input/asm.s")

        if not timed_run(ASM, subs, timings, "assembler_source"):
            print(f"Crash {test} -assembler")
            sys.exit()
            continue

        os.system(f"mv {PROJECT_ROOT}/src/assembler/output/asm.hex {PROJECT_ROOT}/gen_data/output/{test}/source/{test}.hex")

        #Use syntax gen
        if not timed_run(SYN_GEN, subs, timings, "syntax_gen"):
            print(f"Crash {test} - syntax")
            sys.exit()
            continue

        os.system(f"rm -rf {PROJECT_ROOT}/src/assembler/input/*")
        os.system(f"cp -r {PROJECT_ROOT}/src/syntax_gen/output/* {PROJECT_ROOT}/src/assembler/input/")

        if not timed_run(ASM, subs, timings, "assembler_syn"):
            print(f"Crash {test} -assembler")
            sys.exit()
            continue

        os.system(f"mkdir -p {PROJECT_ROOT}/gen_data/output/{test}/syn")

        os.system(f"mv {PROJECT_ROOT}/src/assembler/output/* {PROJECT_ROOT}/gen_data/output/{test}/syn/")
        partial += 1

        #Use symbolic/path gen
        if not timed_run(PATH_GEN, subs, timings, "path_generation"):
            print(f"Crash {test} - path gen")
            report_rows.append(build_report_row(test, timings, status))
            continue

        os.system(f"cp -r {PROJECT_ROOT}/src/semantic_gen/path_generation/output/* {PROJECT_ROOT}/src/semantic_gen/isa_sim/input/")

        if not timed_run(SIM, subs, timings, "isa_sim"):
            print(f"Crash {test} - ISA sim")
            sys.exit()
            continue

        os.system(f"rm -rf {PROJECT_ROOT}/src/semantic_gen/control_flow_mutant/input/*")
        os.system(f"cp -r {PROJECT_ROOT}/src/semantic_gen/isa_sim/output/* {PROJECT_ROOT}/src/semantic_gen/control_flow_mutant/input/")

        if not timed_run(FLOW_GEN, subs, timings, "control_flow_mutant"):
            print(f"Crash {test} - Control Flow Processor sim")
            sys.exit()
            continue

        os.system(f"rm -rf {PROJECT_ROOT}/src/assembler/input/*")
        os.system(f"cp -r {PROJECT_ROOT}/src/semantic_gen/control_flow_mutant/output/* {PROJECT_ROOT}/src/assembler/input/")

        if not timed_run(ASM, subs, timings, "assembler_path"):
            print(f"Crash {test} -assembler")
            sys.exit()
            continue

        os.system(f"mkdir -p {PROJECT_ROOT}/gen_data/output/{test}/path")
        os.system(f"mv {PROJECT_ROOT}/src/assembler/output/* {PROJECT_ROOT}/gen_data/output/{test}/path/")

        passed += 1
        status = "passed"
        report_rows.append(build_report_row(test, timings, status))

    # ── Final summary ─────────────────────────────────────────────────────────
    print(f"\n{'='*70}")
    print(f"SUMMARY  |  arch={arch}")
    print(f"  Total : {total}")
    print(f"  Full: {passed}")
    print(f"  Partial: {partial}")
    print(f"  Failed: {total - partial}")

    write_timing_report(arch, report_rows)


if __name__ == "__main__":
    main()