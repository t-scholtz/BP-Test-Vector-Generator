#!/usr/bin/env python3
"""Generate syntactic and semantic test vectors for each target ELF.

Usage:
    gen_data.py ARCH VER [SIM] [--targets NAME ...] [--mode both|syn|sem]
                [--jobs N] [--sem-timeout SECONDS] [--mem-limit-mb MB]

Example:
    gen_data.py riscv riscvim rv32db --targets Mult Div --jobs 4

ARCH is the assembler flow (riscv or msp430). VER names the directory under
InputData/ (riscvi, riscvim, msp430). SIM defaults to rv32db (msp430db for MSP430).

Each target runs in a private copy of src/, because the pipeline stages talk to
each other through fixed input/ and output/ directories. That makes targets safe
to run in parallel.

A target's results land in gen_data/output/VER/TARGET/{source,syn,path}. The
semantic flow is allowed to fail: path explosion on a complex target is expected,
so it is recorded as "syn-only" in the report rather than treated as an error.
"""
import argparse
import csv
import os
import resource
import shutil
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from pathlib import Path

PROJECT_ROOT = Path(os.environ.get("BSG_ROOT", Path(__file__).resolve().parents[1]))
TESTS_ROOT = PROJECT_ROOT / "InputData"
LOG_DIR = PROJECT_ROOT / "logs"
OUTPUT_ROOT = PROJECT_ROOT / "gen_data" / "output"
# Stages run from a temporary copy of src/, so this has to be passed in explicitly.
RIVET_BUILD = Path(os.environ.get("RIVET_BUILD", PROJECT_ROOT.parent / "rivet" / "build"))
PY = sys.executable

# Stages, relative to a target's private src/ copy.
STATS_GEN = {"name": "elf_disasembler", "cwd": "elf_disasembler", "cmd": [PY, "run.py", "{elf}", "{ver}"]}
ASM = {"name": "assembler", "cwd": "assembler", "cmd": ["bash", "build.sh", "{arch}"]}
SYN_GEN = {"name": "syntax_gen", "cwd": "syntax_gen", "cmd": [PY, "gen_syntax_paths.py", "{elf}", "{ver}"]}
PATH_GEN = {"name": "path_generation", "cwd": "semantic_gen/path_generation", "cmd": [PY, "all_paths.py", "{arch}", "{elf}"]}
SIM = {"name": "isa_sim", "cwd": "semantic_gen/isa_sim", "cmd": [PY, "process.py", "{test}", "{ver}", "{sim}"]}
FLOW_GEN = {"name": "control_flow_mutant", "cwd": "semantic_gen/control_flow_mutant", "cmd": [PY, "main.py", "{elf}", "{ver}"]}

# Directories the stages expect to exist in a fresh copy.
WORK_DIRS = [
    "assembler/input", "assembler/output", "elf_disasembler/output", "syntax_gen/output",
    "semantic_gen/path_generation/output", "semantic_gen/isa_sim/input", "semantic_gen/isa_sim/output",
    "semantic_gen/control_flow_mutant/input", "semantic_gen/control_flow_mutant/output",
]


def limit_memory(max_mem_mb):
    max_bytes = max_mem_mb * 1024 * 1024
    resource.setrlimit(resource.RLIMIT_AS, (max_bytes, max_bytes))


def fresh_dir(path):
    if path.exists():
        shutil.rmtree(path)
    path.mkdir(parents=True)


def copy_contents(src, dst):
    """Copy everything directly inside src into dst, creating dst if needed."""
    dst.mkdir(parents=True, exist_ok=True)
    for item in src.iterdir():
        if item.is_dir():
            shutil.copytree(item, dst / item.name, dirs_exist_ok=True)
        else:
            shutil.copy2(item, dst / item.name)


def move_contents(src, dst):
    copy_contents(src, dst)
    fresh_dir(src)


class TargetRun:
    """One target's trip through the pipeline, inside a private src/ copy."""

    def __init__(self, test, subs, args, work):
        self.test = test
        self.subs = subs
        self.args = args
        self.src = work / "src"
        self.out = OUTPUT_ROOT / subs["ver"] / test
        self.timings = {}
        self.errors = []
        self.log = open(LOG_DIR / f"{subs['ver']}_{test}.log", "w")

    def step(self, step, key, timeout):
        """Run one stage. Returns True on success and records why on failure."""
        cmd = [tok.format(**self.subs) for tok in step["cmd"]]
        self.log.write(f"\n=== {key}: {' '.join(cmd)}\n")
        self.log.flush()
        start = time.perf_counter()
        try:
            result = subprocess.run(
                cmd, cwd=self.src / step["cwd"], timeout=timeout, stdout=self.log,
                stderr=subprocess.STDOUT, env=dict(os.environ, RIVET_BUILD=str(RIVET_BUILD)),
                preexec_fn=lambda: limit_memory(self.args.mem_limit_mb),
            )
            ok, reason = result.returncode == 0, f"exit code {result.returncode}"
        except subprocess.TimeoutExpired:
            ok, reason = False, f"timed out after {timeout}s"
        self.timings[key] = time.perf_counter() - start
        if not ok:
            self.errors.append(f"{key}: {reason}")
            self.log.write(f"\n!!! {key} failed: {reason}\n")
        return ok

    def assemble(self, key, dest):
        """Assemble whatever is in assembler/input and move the hex into dest."""
        if not self.step(ASM, key, self.args.step_timeout):
            return False
        move_contents(self.src / "assembler/output", dest)
        return True

    def stage_input(self, from_dir):
        fresh_dir(self.src / "assembler/input")
        copy_contents(self.src / from_dir, self.src / "assembler/input")

    def syntactic(self):
        t = self.args.step_timeout
        if not self.step(STATS_GEN, "elf_disasembler", t):
            return False
        shutil.copy2(self.src / "elf_disasembler/output/data.txt", self.out / "data.txt")
        fresh_dir(self.src / "assembler/input")
        shutil.copy2(self.src / "elf_disasembler/output/asm.s", self.src / "assembler/input/asm.s")
        if not self.step(ASM, "assembler_source", t):
            return False
        (self.out / "source").mkdir(parents=True, exist_ok=True)
        shutil.move(str(self.src / "assembler/output/asm.hex"), self.out / "source" / f"{self.test}.hex")
        if self.args.mode == "sem":
            return True
        if not self.step(SYN_GEN, "syntax_gen", t):
            return False
        self.stage_input("syntax_gen/output")
        return self.assemble("assembler_syn", self.out / "syn")

    def semantic(self):
        t = self.args.step_timeout
        if not self.step(PATH_GEN, "path_generation", self.args.sem_timeout):
            return False
        sim_input = self.src / "semantic_gen/isa_sim/input"
        fresh_dir(sim_input)
        copy_contents(self.src / "semantic_gen/path_generation/output", sim_input)
        if not self.step(SIM, "isa_sim", t):
            return False
        flow_input = self.src / "semantic_gen/control_flow_mutant/input"
        fresh_dir(flow_input)
        copy_contents(self.src / "semantic_gen/isa_sim/output", flow_input)
        if not self.step(FLOW_GEN, "control_flow_mutant", t):
            return False
        self.stage_input("semantic_gen/control_flow_mutant/output")
        return self.assemble("assembler_path", self.out / "path")

    def run(self):
        # Replace only what this mode regenerates, so a syntactic-only run keeps
        # the semantic vectors and vice versa.
        self.out.mkdir(parents=True, exist_ok=True)
        stale = {"both": ["source", "syn", "path", "data.txt"], "syn": ["source", "syn", "data.txt"],
                 "sem": ["source", "path", "data.txt"]}[self.args.mode]
        for name in stale:
            target = self.out / name
            if target.is_dir():
                shutil.rmtree(target)
            elif target.exists():
                target.unlink()
        syn_ok = self.syntactic()
        sem_ok = False
        if syn_ok and self.args.mode != "syn":
            sem_ok = self.semantic()
        self.log.close()
        if not syn_ok:
            status = "failed"
        elif self.args.mode == "syn":
            status = "syn-only"
        else:
            status = "passed" if sem_ok else "syn-only"
        return self.row(status)

    def row(self, status):
        t = self.timings
        syn = sum(t.get(k, 0.0) for k in ("elf_disasembler", "assembler_source", "syntax_gen", "assembler_syn"))
        sem = sum(t.get(k, 0.0) for k in ("path_generation", "isa_sim", "control_flow_mutant", "assembler_path"))
        return {"test": self.test, "syntax_time": round(syn, 3), "symbolic_time": round(sem, 3),
                "total_time": round(syn + sem, 3), "status": status, "note": "; ".join(self.errors)}


def run_target(test, subs, args):
    ignore = shutil.ignore_patterns("venv", ".venv", "__pycache__", "*.pyc", "bin", "*.csv", "*.vcd")
    with tempfile.TemporaryDirectory(prefix=f"bsg_{test}_") as tmp:
        work = Path(tmp)
        shutil.copytree(PROJECT_ROOT / "src", work / "src", ignore=ignore)
        for rel in WORK_DIRS:
            fresh_dir(work / "src" / rel)
        return TargetRun(test, subs, args, work).run()


def write_report(arch, ver, rows):
    ts = datetime.now().strftime("%Y%m%d_%H%M%S")
    path = LOG_DIR / f"report_{arch}_{ver}_{ts}.csv"
    with open(path, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=["test", "syntax_time", "symbolic_time", "total_time", "status", "note"])
        writer.writeheader()
        writer.writerows(rows)
    return path


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("arch", choices=["riscv", "msp430"])
    ap.add_argument("ver")
    ap.add_argument("sim", nargs="?", help="ISA simulator (default rv32db, or msp430db for msp430)")
    ap.add_argument("--targets", nargs="+")
    ap.add_argument("--mode", choices=["both", "syn", "sem"], default="both")
    ap.add_argument("--jobs", type=int, default=4)
    ap.add_argument("--step-timeout", type=int, default=600, help="seconds for each non-symbolic stage")
    ap.add_argument("--sem-timeout", type=int, default=500, help="seconds allowed for symbolic path enumeration")
    ap.add_argument("--mem-limit-mb", type=int, default=14000, help="address-space limit for each stage")
    args = ap.parse_args()

    sim = args.sim or ("msp430db" if args.arch == "msp430" else "rv32db")
    test_root = TESTS_ROOT / args.ver
    if not test_root.is_dir():
        sys.exit(f"[ERROR] Test directory not found: {test_root}")
    tests = sorted(d.name for d in test_root.iterdir() if d.is_dir())
    if args.targets:
        unknown = sorted(set(args.targets) - set(tests))
        if unknown:
            sys.exit(f"[ERROR] Unknown targets for {args.ver}: {' '.join(unknown)}")
        tests = [t for t in tests if t in args.targets]

    LOG_DIR.mkdir(parents=True, exist_ok=True)
    print(f"BSG pipeline | arch={args.arch} ver={args.ver} mode={args.mode} jobs={args.jobs} | {len(tests)} targets")

    def job(test):
        subs = {"arch": args.arch, "ver": args.ver, "test": test, "sim": sim,
                "elf": str(test_root / test / f"{test}.elf")}
        row = run_target(test, subs, args)
        print(f"  {row['status']:8s} {test:13s} syn={row['syntax_time']:>9.1f}s "
              f"sem={row['symbolic_time']:>9.1f}s {row['note']}", flush=True)
        return row

    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        rows = list(pool.map(job, tests))

    path = write_report(args.arch, args.ver, rows)
    counts = {s: sum(r["status"] == s for r in rows) for s in ("passed", "syn-only", "failed")}
    print(f"\nSummary: {counts['passed']} full, {counts['syn-only']} syntactic only, {counts['failed']} failed")
    print(f"Report: {path}")
    return 1 if counts["failed"] else 0


if __name__ == "__main__":
    sys.exit(main())
