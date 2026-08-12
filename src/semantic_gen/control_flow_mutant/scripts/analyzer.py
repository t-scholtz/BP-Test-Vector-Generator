"""
Analyzer for ELF binaries.

Loads an ELF, disassembles it, then partitions instructions into four groups:

  jumps       — itype == "jump"   (unconditional jumps + calls)
  branches    — itype == "branch" (conditional branches)
  cmps        — itype == "cmp"    (flag-setting compares, MSP430 only)
  code_blocks — sequential runs of instructions between control-flow boundaries

Each group is stored as a list of instruction addresses.
A lookup dict maps addr -> Instruction for O(1) access.

Gen methods delegate to self.arch_gen (a SyntaxArch subclass) once implemented.
"""
from __future__ import annotations

import csv
import sys
import os
from pathlib import Path
from typing import Dict, List, Optional, Set

# ---------------------------------------------------------------------------
# Path bootstrap — resolve imports from src/ and src/elf_disasembler/
# ---------------------------------------------------------------------------
_SCRIPTS_DIR = os.path.dirname(os.path.abspath(__file__))    # control_flow_mutant/scripts/
_MODULE_DIR  = os.path.dirname(_SCRIPTS_DIR)                  # control_flow_mutant/
_SRC_DIR     = os.path.dirname(os.path.dirname(_MODULE_DIR))  # src/
_ELF_DIS_DIR = os.path.join(_SRC_DIR, "elf_disasembler")

for _p in (_SRC_DIR, _ELF_DIS_DIR):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from elf_disasembler.elf_loader import load_elf
from elf_disasembler.disassembler import disassemble
from elf_disasembler.writer import _sanitize_label
from data_classes.instruction import Instruction
from arch_defs.base.base import SyntaxArch, get_syntax_arch


# ---------------------------------------------------------------------------
# Mnemonics that save a return address (call-like jumps).
# The instruction after these is an entrance point for code-block detection.
# ---------------------------------------------------------------------------
_LINK_MNEMS: Dict[str, set] = {
    "riscvi":  {"jal", "jalr", "call"},
    "riscvim": {"jal", "jalr", "call"},
    "msp430":  {"call"},
}


class Code_Path:
    """
    Stores a path through the code and records branch behaviour.

    branch_list: addr -> list[bool]
        True  = branch was taken (next PC ≠ PC + word_size)
        False = branch fell through
    """

    def __init__(self, file: Path, analyzer: "Analyzer"):
        self.name = file.stem
        self.path: List[int] = []
        self.branch_list: Dict[int, List[bool]] = {}

        self._load_csv(file, analyzer)
        self._extract_branches(analyzer)

    def _load_csv(self, file: Path, analyzer: "Analyzer") -> None:
        pc_col = analyzer.arch_gen.pc_trace_id
        with open(file, "r") as f:
            reader = csv.DictReader(f)
            if not reader.fieldnames or pc_col not in reader.fieldnames:
                raise ValueError(
                    f"PC column '{pc_col}' not found in {file.name}. "
                    f"Available columns: {reader.fieldnames}"
                )
            for row in reader:
                try:
                    self.path.append(int(row[pc_col], 16))
                except ValueError:
                    print(f"  WARNING: Invalid PC value '{row[pc_col]}'")

        if not self.path:
            raise ValueError(f"No valid PC values found in {file.name}")

    def _extract_branches(self, analyzer: "Analyzer") -> None:
        branch_set = set(analyzer.branches)
        # Iterate all but the last step so path[i+1] is always valid
        for i, pc in enumerate(self.path[:-1]):
            if pc in branch_set:
                next_pc = self.path[i + 1]
                taken = next_pc != pc + analyzer.arch_gen.word_size
                self.branch_list.setdefault(pc, []).append(taken)

    def __repr__(self) -> str:
        start = f"0x{self.path[0]:x}" if self.path else "empty"
        end   = f"0x{self.path[-1]:x}" if self.path else "empty"
        return (
            f"Code_Path({self.name}, steps={len(self.path)}, "
            f"branch_sites={len(self.branch_list)}, {start}→{end})"
        )


class Analyzer:
    """
    Partition a disassembled ELF into jumps, branches, cmps, and code blocks
    in preparation for mutant test-vector generation.
    """

    def __init__(self, elf_path: str, arch: Optional[str] = None):
        """
        Parameters
        ----------
        elf_path : path to the ELF binary to analyse
        arch     : optional arch override ('riscvi', 'riscvim', 'msp430');
                   if omitted the ELF header is used for auto-detection
        """
        self.elf_path      = elf_path
        self.arch_override = arch.lower() if arch else None

        # Populated by _load()
        self.instructions: List[Instruction] = []
        self.lookup:       Dict[int, Instruction] = {}   # addr -> Instruction
        self.addrs:        List[int] = []                # sorted instruction addresses
        self.end_addr:     int = 0
        self.arch:         str = ""                      # resolved arch string
        self.symbols:      Dict[int, str] = {}           # addr -> symbol name

        # Populated by _classify()
        self.jumps:       List[int] = []
        self.branches:    List[int] = []
        self.cmps:        List[int] = []
        self.code_blocks: List[List[int]] = []

        # Code paths loaded from CSV traces
        self.paths: List[Code_Path] = []

        # CSV input directory defaults to the same folder as the ELF
        self.input_dir: Path = Path("./input")
        self.output_dir: Path = Path("./output")

        # Arch-specific code-gen object (set after _load resolves self.arch)
        self.arch_gen: SyntaxArch

        self._load()
        self.arch_gen = get_syntax_arch(self.arch)
        self._classify()

    # ------------------------------------------------------------------
    # Loading
    # ------------------------------------------------------------------

    def _load(self) -> None:
        """Load the ELF and disassemble into Instruction objects."""
        elf_info = load_elf(self.elf_path, self.arch_override)
        self.arch    = elf_info.arch
        self.symbols = elf_info.symbols
        self.elf_info = elf_info

        self.instructions = disassemble(elf_info)

        for insn in self.instructions:
            self.lookup[insn.line_num] = insn

        self.addrs    = sorted(self.lookup)
        self.end_addr = self.addrs[-1] if self.addrs else 0

        print(f"  Loaded        : {self.elf_path}")
        print(f"  arch={self.arch}  bits={elf_info.bits}  instructions={len(self.instructions)}")

    # ------------------------------------------------------------------
    # Classification helpers
    # ------------------------------------------------------------------

    def _next_addr(self, addr: int) -> Optional[int]:
        """Return the address of the instruction immediately after *addr*."""
        try:
            idx = self.addrs.index(addr)
            return self.addrs[idx + 1]
        except (ValueError, IndexError):
            return None

    def _is_link(self, insn: Instruction) -> bool:
        """True if this jump saves a return address (call-like instruction)."""
        return insn.itype == "jump" and insn.mnemonic in _LINK_MNEMS.get(self.arch, set())

    # ------------------------------------------------------------------
    # Classification
    # ------------------------------------------------------------------

    def _classify(self) -> None:
        """
        Pass 1 — walk every instruction and:
          * record jumps / branches / cmps by address
          * collect entrance points (targets of jumps/branches + fall-throughs)

        Pass 2 — for each entrance, extract the sequential code block that
          follows until the next control-flow instruction (jump, branch, return).

        Pass 3 — compress redundant cmps via the arch-specific method.
        """
        if not self.instructions:
            print("ERROR: no instructions after disassembly.")
            sys.exit(1)

        entrances: Set[int] = set()

        for insn in self.instructions:
            itype = insn.itype

            if itype == "jump":
                self.jumps.append(insn.line_num)
                target = insn.target
                if target is not None and target in self.lookup:
                    entrances.add(target)
                # Calls: fall-through (return site) is also an entrance
                if self._is_link(insn):
                    nxt = self._next_addr(insn.line_num)
                    if nxt is not None:
                        entrances.add(nxt)

            elif itype == "branch":
                self.branches.append(insn.line_num)
                target = insn.target
                if target is not None and target in self.lookup:
                    entrances.add(target)

            elif itype == "cmp":
                self.cmps.append(insn.line_num)

        print(
            f"  |  Branches: {len(self.branches)}"
            f"  |  Cmps: {len(self.cmps)}"
        )

    # ------------------------------------------------------------------
    # Load and process path trace CSVs
    # ------------------------------------------------------------------

    def load_paths(self) -> None:
        """Find and load all .csv trace files from the input directory."""
        if not self.input_dir.exists():
            raise FileNotFoundError(f"Input directory not found: {self.input_dir}")

        trace_files = sorted(
            f for f in self.input_dir.iterdir()
            if f.is_file() and f.suffix == ".csv"
        )

        if not trace_files:
            raise FileNotFoundError(f"No .csv trace files found in {self.input_dir}")

        print(f"\nLoading {len(trace_files)} trace file(s) from {self.input_dir}")
        for file in trace_files:
            try:
                self.paths.append(Code_Path(file, self))
            except (ValueError, OSError) as exc:
                print(f"  WARNING: Skipping {file.name}: {exc}")

    # ------------------------------------------------------------------
    # Gen dispatch
    # ------------------------------------------------------------------

    def generate_vectors(self) -> None:
        out = self.output_dir
        os.makedirs(out, exist_ok=True)

        # Always emit a minimal boot-only vector, even if there are no trace
        # paths to build mutants from — guarantees a working start.hex.
        self.arch_gen.out_start(out)

        if not self.paths:
            print("No paths loaded — nothing to generate.")
            return

        align_dir = "2" if self.arch != "msp430" else "1"

        # if len(self.paths) == 1:
        #     # We just pass along the core file and don't need to do anything else
        #     print("Single Path Mode - ignoring branch coverage cases")
        #     seen_labels: Set[str] = set()
        #     with open(os.path.join(out, f"single_path.s"), "w") as f:
        #         f.write("# Generated by BSG ELF Disassembler (mutant)\n")
        #         f.write(f"# Arch: {self.arch}\n")
        #         # --- Code sections: emit header, labels, and (mutated) instructions ---
        #         for sec in self.elf_info.sections:
        #             f.write(f"\n    .section {sec.name},\"ax\",@progbits\n")
        #             f.write(f"    .align {align_dir}\n\n")

        #             sec_insns = [
        #                 i for i in self.instructions
        #                 if sec.vaddr <= i.line_num < sec.vaddr + sec.size
        #             ]

        #             for inst in sec_insns:
        #                 addr = inst.line_num

        #                 # Emit symbol label if present at this address
        #                 if addr in self.elf_info.symbols:
        #                     clean_name = _sanitize_label(self.elf_info.symbols[addr])
        #                     if clean_name is not None and clean_name not in seen_labels:
        #                         seen_labels.add(clean_name)
        #                         if addr in self.elf_info.global_syms:
        #                             f.write(f"    .globl {clean_name}\n")
        #                         f.write(f"{clean_name}:\n")

        #                 f.write(f"    {self.arch_gen.inst_to_string(inst)}\n")

        #         # --- Data sections: .rodata, .data, .bss ---
        #         for sec in self.elf_info.data_sections:
        #             is_bss = not sec.data and sec.size > 0
        #             if is_bss:
        #                 f.write(f"\n    .section {sec.name},\"aw\",@nobits\n")
        #                 f.write(f"    .zero {sec.size}\n")
        #             else:
        #                 write_flag = "" if "rodata" in sec.name else "w"
        #                 f.write(f"\n    .section {sec.name},\"a{write_flag}\",@progbits\n")
        #                 data = sec.data
        #                 for i in range(0, len(data), 16):
        #                     chunk = data[i : i + 16]
        #                     byte_str = ", ".join(f"0x{b:02x}" for b in chunk)
        #                     f.write(f"    .byte {byte_str}\n")
        #     return

        # All unique branch addresses seen across every path
        all_branches: List[int] = sorted({
            pc for path in self.paths for pc in path.branch_list
        })

        # --- Consensus check (multi-path only) ---
        # A branch is trimmed if it shows the same constant outcome in ALL paths
        # that visit it — it's not input-dependent so no mutation is needed.
        branches_trimmed: Set[int] = set()
        # if len(self.paths) > 1:
        #     for pc in all_branches:
        #         consensus = None
        #         for path in self.paths:
        #             outcomes = path.branch_list.get(pc)
        #             if outcomes is None:
        #                 continue  # not visited in this path
        #             if all(outcomes):
        #                 val: Optional[bool] = True
        #             elif not any(outcomes):
        #                 val = False
        #             else:
        #                 consensus = None  # varies within a path — no agreement
        #                 break
        #             if consensus is None:
        #                 consensus = val
        #             elif consensus != val:
        #                 consensus = None  # paths disagree — not constant
        #                 break
        #         if consensus is not None:
        #             branches_trimmed.add(pc)

        if branches_trimmed:
            print(f"  Consensus trim: {len(branches_trimmed)} branch(es) constant across all paths")

        # --- Compress each path's branch list ---
        # Reduce repeated identical outcomes to a single value
        for path in self.paths:
            for pc, outcomes in path.branch_list.items():
                if all(outcomes):
                    path.branch_list[pc] = [True]
                elif not any(outcomes):
                    path.branch_list[pc] = [False]

        # --- Generate one mutant file per path ---
        word_fmt = "0x{:04x}" if self.arch == "msp430" else "0x{:08x}"

        branches_to_setup  = list(set(all_branches) - branches_trimmed)

        print(f"All branches in code {all_branches}")
        print(f"Consensus branches left in {branches_trimmed}")
        print(f"Traing data {branches_to_setup}")

        # Address of the `main` symbol, if any — used to splice the one-time
        # tramp_init call into the boot boilerplate's `call #main` site
        # (same for every mutant, since boot.s/_start is identical across
        # binaries, so this is computed once outside the mutant loop).
        main_addr = next(
            (addr for addr, sym_name in self.elf_info.symbols.items() if sym_name == "main"),
            None,
        )

        for mutant_num, path in enumerate(self.paths):
            # Build the ordered jump-table by replaying the trace.
            # Only variable branches (len > 1 after compression) feed the table.
            # Each visit appends the actual next-PC so the table order matches
            # the execution order from the trace.
            #
            # Example: branch A = [T,F,T], branch B = [F,T], trace A,A,B,A,B
            #   → table = [A_target, A_fall, B_fall, A_target, B_target]
            trampoline_list: List[int] = []
            for i, pc in enumerate(path.path[:-1]):
                outcomes = path.branch_list.get(pc)
                if outcomes is not None and len(outcomes) > 1 and pc not in branches_trimmed:
                    trampoline_list.append(path.path[i + 1])

            trampoline_list = self.arch_gen.compress_trampoline(trampoline_list)

            left_over: Set[int] = set()
            seen_labels: Set[str] = set()
            with open(os.path.join(out, f"path{mutant_num}.s"), "w") as f:
                f.write("# Generated by BSG ELF Disassembler (mutant)\n")
                f.write(f"# Arch: {self.arch}\n")

                # --- Code sections: emit header, labels, and (mutated) instructions ---
                for sec in self.elf_info.sections:
                    f.write(f"\n    .section {sec.name},\"ax\",@progbits\n")
                    f.write(f"    .align {align_dir}\n\n")

                    sec_insns = [
                        i for i in self.instructions
                        if sec.vaddr <= i.line_num < sec.vaddr + sec.size
                    ]

                    skip_remaining = 0
                    for inst in sec_insns:
                        addr = inst.line_num

                        # Emit symbol label if present at this address
                        if addr in self.elf_info.symbols:
                            clean_name = _sanitize_label(self.elf_info.symbols[addr])
                            if clean_name is not None and clean_name not in seen_labels:
                                seen_labels.add(clean_name)
                                if addr in self.elf_info.global_syms:
                                    f.write(f"    .globl {clean_name}\n")
                                f.write(f"{clean_name}:\n")

                        # Instructions consumed to make room for the
                        # tramp_init call spliced in below (must be the same
                        # combined byte size as tramp_init_call(), e.g. two
                        # nops on msp430, or later addresses would shift).
                        if skip_remaining > 0:
                            skip_remaining -= 1
                            continue

                        tramp_init_call = self.arch_gen.tramp_init_call()
                        if (
                            main_addr is not None
                            and tramp_init_call
                            and self._is_link(inst)
                            and inst.target == main_addr
                        ):
                            f.write("    " + tramp_init_call + "\n")
                            f.write(f"    {self.arch_gen.inst_to_string(inst)}\n")
                            skip_remaining = self.arch_gen.tramp_init_pad_instrs
                            continue

                        if addr in path.branch_list and addr not in branches_trimmed:
                            outcomes = path.branch_list[addr]
                            if len(outcomes) == 1:
                                if outcomes[0]:
                                    f.write("    " + self.arch_gen.set_true_branch(inst) + "\n")
                                else:
                                    f.write("    " + self.arch_gen.set_false_branch(inst) + "\n")
                            else:
                                left_over.add(addr)
                                f.write("    " + self.arch_gen.set_tramp_jump() + "\n")
                        else:
                            f.write(f"    {self.arch_gen.inst_to_string(inst)}\n")

                # --- Data sections: .rodata, .data, .bss ---
                for sec in self.elf_info.data_sections:
                    is_bss = not sec.data and sec.size > 0
                    if is_bss:
                        f.write(f"\n    .section {sec.name},\"aw\",@nobits\n")
                        f.write(f"    .zero {sec.size}\n")
                    else:
                        write_flag = "" if "rodata" in sec.name else "w"
                        f.write(f"\n    .section {sec.name},\"a{write_flag}\",@progbits\n")
                        data = sec.data
                        for i in range(0, len(data), 16):
                            chunk = data[i : i + 16]
                            byte_str = ", ".join(f"0x{b:02x}" for b in chunk)
                            f.write(f"    .byte {byte_str}\n")

                # setup_tramp emits the path_cntrl dispatcher, counter, and
                # the jump_table: label — our .word entries fill the table.
                f.write("\n" + self.arch_gen.setup_tramp)
                for dest in trampoline_list:
                    f.write(f"\n    .word {word_fmt.format(dest)}")
                f.write("\n" + self.arch_gen.end_tramp)

        # --- Generate one branch vector file per unique branch address ---
        print("Gen branches")
        for i, addr in enumerate(branches_to_setup):
            self.arch_gen.out_branch(addr, self.lookup, os.path.join(out, f"branch_vect{i}.s"))

        if(self.arch_gen.name == 'riscv'):
            print("Gen cmps")
            for i, addr in enumerate(branches_to_setup):
                self.arch_gen.out_cmp(addr, self.lookup, os.path.join(out, f"cmp{i}.s"))

