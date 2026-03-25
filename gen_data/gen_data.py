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
import subprocess
import resource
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
        "cwd": PROJECT_ROOT / "src" / "path_generation",
        "cmd": ["python3", "all_paths.py", "{arch}", "{elf}"],
    }
SIM =    {
        "name": "isa_sim",
        "cwd": PROJECT_ROOT / "src" / "isa_sim",
        "cmd": ["python3", "process.py", "{test}","{arch}" ,"{sim}"],
    }
FLOW_GEN =    {
        "name": "cntrl_flow_processor",
        "cwd": PROJECT_ROOT / "src" / "cntrl_flow_processor",
        "cmd": ["python3", "main.py", "input/", "{arch}"],
    }
ASM =    {
        "name": "assembler",
        "cwd": PROJECT_ROOT / "src" / "assembler",
        "cmd": ["bash", "build.sh", "{arch}"],
    }

SYN_GEN =    {
        "name": "syntax_anaylsis",
        "cwd": PROJECT_ROOT / "src" / "syntax_anaylsis",
        "cmd": ["python3", "gen_syntax_paths.py","{asm}" ,"{arch}"],
    }

# ──────────────────────────────────────────────────────────────────────────────


def expand(template: str, **kwargs) -> str:
    """Simple {placeholder} substitution in a command token."""
    return template.format(**kwargs)


# ──────────────────────────────────────────────────────────────────────────────
# Analysis report
# ──────────────────────────────────────────────────────────────────────────────

def write_analysis_report(elf_path: str, output_path: str, arch: str) -> None:
    """
    Generate an ISA/control-flow analysis report for *elf_path* and write it
    to *output_path* as plain text.

    Uses the Elf-ISA-Analyser for disassembly and frequency analysis, and the
    asm_parser for control-flow classification (branches, jumps, calls, cmps).
    Silently skips if the ELF does not exist or capstone/pyelftools are absent.
    """
    if not Path(elf_path).exists():
        print(f"  [analysis] ELF not found, skipping report: {elf_path}")
        return

    # ── Add Elf-ISA-Analyser to the search path ───────────────────────────
    _src = Path(__file__).resolve().parent.parent   # …/src
    _elf_isa = str(_src / "Elf-ISA-Analyser")
    if _elf_isa not in sys.path:
        sys.path.insert(0, _elf_isa)
    if str(_src) not in sys.path:
        sys.path.insert(0, str(_src))

    try:
        from elf_loader import load_elf
        from disassembler import disassemble
        from analyser import analyse
        from asm_parser import arch_map
    except ImportError as e:
        print(f"  [analysis] Skipping report (missing dependency: {e})")
        return

    try:
        elf_info   = load_elf(elf_path)
        insns      = disassemble(elf_info)
        result     = analyse(insns, elf_info.arch)
    except Exception as e:
        print(f"  [analysis] Disassembly/analysis failed: {e}")
        return

    freq = result.frequency
    regs = result.registers

    # ── Control-flow counts via asm_parser ────────────────────────────────
    arch_obj = arch_map.get(arch.lower()) or arch_map.get("riscvim")
    arch_inst = arch_obj()
    n_branch = sum(1 for i in insns if i.mnemonic in arch_inst.branch_instructions)
    n_jump   = sum(1 for i in insns if i.mnemonic in arch_inst.jump_instructions)
    n_link   = sum(1 for i in insns if i.mnemonic in arch_inst.link_instructions)
    n_cmp    = sum(1 for i in insns if i.mnemonic in arch_inst.cmp_instructions
                   and i.mnemonic not in arch_inst.branch_instructions)

    SEP  = "=" * 62
    sep2 = "-" * 40

    def _pct(v: float) -> str:
        return f"{v:6.2f}%"

    lines = [
        SEP,
        f"  BSG Analysis Report",
        f"  Application : {Path(elf_path).stem}",
        f"  Architecture: {elf_info.arch}  ({elf_info.bits}-bit,"
        f" {'LE' if elf_info.little_endian else 'BE'})",
        f"  ELF         : {elf_path}",
        f"  Generated   : {datetime.now().strftime('%Y-%m-%d %H:%M')}",
        SEP,
        "",
        "ISA COVERAGE",
        sep2,
        f"  Total instructions        : {freq.total_instructions:,}",
        f"  Unique instances          : {freq.unique_instances:,}",
        f"  Canonical ISA size        : {freq.canonical_isa_size}",
        f"  Canonical mnemonics used  : {freq.canonical_mnemonics_used}"
        f" / {freq.canonical_isa_size}",
        f"  ISA coverage              : {_pct(freq.isa_coverage_pct)}",
        "",
    ]

    if freq.unused_canonical:
        lines.append(f"  Unused canonical mnemonics ({len(freq.unused_canonical)}):")
        chunk: list[str] = []
        for m in sorted(freq.unused_canonical):
            chunk.append(f"{m:<10}")
            if len(chunk) == 6:
                lines.append("    " + "  ".join(chunk))
                chunk = []
        if chunk:
            lines.append("    " + "  ".join(chunk))
        lines.append("")

    lines += [
        "MNEMONIC FREQUENCY  (top 25)",
        sep2,
        f"  {'Mnemonic':<14} {'Count':>8}  {'% Total':>8}  Type",
    ]
    for e in freq.entries[:25]:
        tag = "canonical" if e.is_canonical else ("pseudo" if e.is_pseudo else "other")
        lines.append(f"  {e.mnemonic:<14} {e.count:>8,}  {_pct(e.pct_total):>9}  {tag}")
    lines.append("")

    lines += [
        "REGISTER USAGE  (top 15)",
        sep2,
        f"  Total reads : {regs.total_reg_reads:,}",
        f"  Total writes: {regs.total_reg_writes:,}",
        "",
        f"  {'Register':<8} {'Reads':>8}  {'Writes':>8}  {'Total':>8}",
    ]
    total_ops = regs.total_reg_reads + regs.total_reg_writes
    for e in regs.entries[:15]:
        pct = (e.total / total_ops * 100) if total_ops else 0.0
        lines.append(
            f"  {e.name:<8} {e.reads:>8,}  {e.writes:>8,}  {e.total:>8,}"
            f"  ({pct:.1f}%)"
        )
    lines.append("")

    lines += [
        "CONTROL FLOW SUMMARY",
        sep2,
        f"  Conditional branches : {n_branch}",
        f"  Unconditional jumps  : {n_jump}",
        f"  Calls (link)         : {n_link}",
        f"  Compare instructions : {n_cmp}",
        "",
        SEP,
    ]

    Path(output_path).parent.mkdir(parents=True, exist_ok=True)
    Path(output_path).write_text("\n".join(lines) + "\n")
    print(f"  Analysis report → {output_path}")

def limit_memory(max_mem_mb):
    max_bytes = max_mem_mb * 1024 * 1024
    resource.setrlimit(resource.RLIMIT_AS, (max_bytes, max_bytes))


def log(log_data: dict, test:str, stage: str):
    print("logging data")
    with open(f"{PROJECT_ROOT}/Logs/{test}.log", 'w') as f:
        f.write(f"Error during data generation: {test} | {stage}\n")
        f.write(f"stdout : {log_data["stdout"]}\n")
        f.write(f"stderr : {log_data["stderr"]}\n")
        f.write(f"returncode : {log_data["returncode"]}\n")

def run_step(step: dict, subs: dict, timeout: int = 500) -> dict:
    """
    Run one pipeline step.  Returns a result dict:
        { "ok": bool, "stdout": str, "stderr": str, "returncode": int }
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
        )

        if result.returncode == 0:
            return True
        else:
            print(f"Process failed with code {result.returncode}")
            data_log = {
                "stdout": "Timeout",
                "stderr": f"Step timed out after {timeout}s",
                "returncode": -1,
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
    except Exception as exc:
        data_log = {
                "stdout": "",
                "stderr": str(exc),
                "returncode": -1,
            }
        log(data_log , subs["test"], cwd)
        return False

def main():
    if len(sys.argv) < 3:
        print("Usage:   python3 gen_data.py <ARCH> <TEST_DIR> <ISA_Sim>")
        print("Example: python3 gen_data.py riscv riscvi rv32db")
        sys.exit(1)

    arch = sys.argv[1]
    test_dir = sys.argv[2]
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

    os.system(f"rm -rf {PROJECT_ROOT}/src/gen_data/output/*")
    
    # ── Summary counters ──────────────────────────────────────────────────────
    total = len(tests)
    passed = 0          # all steps succeeded
    partial = 0         # some steps failed

    print(f"{'='*70}")
    print(f"BSG Pipeline  |  arch={arch}  |  {total} tests")
    print(f"{'='*70}")

    for test in tests:
        test_dir = test_root / test
        subs = {
            "arch": arch,
            "test": test,
            "test_dir": str(test_dir),
            "elf": str(test_dir / f"{test}.elf"),
            "asm": str(test_dir / f"{test}.s"),
            "sim": sim
        }

        print(f"running test {test}")
        
        #Use syntax gen
        if not run_step( SYN_GEN, subs) : 
            print(f"Crash {test} - syntax")
            sys.exit()
            continue
        
        os.system(f"rm -rf {PROJECT_ROOT}/src/assembler/input/*")
        os.system(f"cp -r {PROJECT_ROOT}/src/syntax_anaylsis/output/* {PROJECT_ROOT}/src/assembler/input/")

        if not run_step( ASM, subs) : 
            print(f"Crash {test} -assembler")
            sys.exit()
            continue

        os.system(f"mkdir -p {PROJECT_ROOT}/src/gen_data/output/{test}/syn")
        os.system(f"mkdir -p {PROJECT_ROOT}/src/gen_data/output/{test}/source")
        os.system(f"mv {PROJECT_ROOT}/src/assembler/output/asm.hex {PROJECT_ROOT}/src/gen_data/output/{test}/source/{test}.hex")
        os.system(f"mv {PROJECT_ROOT}/src/assembler/output/* {PROJECT_ROOT}/src/gen_data/output/{test}/syn/")
        partial += 1

        # ── ISA analysis report ───────────────────────────────────────────
        write_analysis_report(
            elf_path=subs["elf"],
            output_path=str(PROJECT_ROOT / "src" / "gen_data" / "output" / test / "analysis.txt"),
            arch=arch,
        )

        #Use syntax gen
        if not run_step( PATH_GEN, subs) : 
            print(f"Crash {test} - path gen")
            continue
        
        os.system(f"cp -r {PROJECT_ROOT}/src/path_generation/output/* {PROJECT_ROOT}/src/isa_sim/input/")

        if not run_step( SIM, subs) : 
            print(f"Crash {test} - ISA sim")
            sys.exit()
            continue

        os.system(f"rm -rf {PROJECT_ROOT}/src/cntrl_flow_processor/input/*")
        os.system(f"cp -r {PROJECT_ROOT}/src/isa_sim/output/* {PROJECT_ROOT}/src/cntrl_flow_processor/input/")
        # Copy the ELF so cntrl_flow_processor can use the Elf-ISA-Analyser backend
        os.system(f"cp {subs['elf']} {PROJECT_ROOT}/src/cntrl_flow_processor/input/")

        if not run_step( FLOW_GEN, subs) : 
            print(f"Crash {test} - Control Flow Processor sim")
            sys.exit()
            continue

        os.system(f"rm -rf {PROJECT_ROOT}/src/assembler/input/*")
        os.system(f"cp -r {PROJECT_ROOT}/src/cntrl_flow_processor/output/* {PROJECT_ROOT}/src/assembler/input/")

        if not run_step( ASM, subs) : 
            print(f"Crash {test} -assembler")
            sys.exit()
            continue

        os.system(f"mkdir -p {PROJECT_ROOT}/src/gen_data/output/{test}/path")
        os.system(f"mv {PROJECT_ROOT}/src/assembler/output/* {PROJECT_ROOT}/src/gen_data/output/{test}/path/")

        passed += 1

    # ── Final summary ─────────────────────────────────────────────────────────
    print(f"\n{'='*70}")
    print(f"SUMMARY  |  arch={arch}")
    print(f"  Total : {total}")
    print(f"  Full: {passed}")
    print(f"  Partial: {partial}")
    print(f"  Failed: {total - partial}")


if __name__ == "__main__":
    main()