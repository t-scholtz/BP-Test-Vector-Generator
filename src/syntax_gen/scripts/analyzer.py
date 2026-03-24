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

import sys
import os
from typing import Dict, List, Optional, Set

# ---------------------------------------------------------------------------
# Path bootstrap — resolve imports from src/ and src/elf_disasembler/
# ---------------------------------------------------------------------------
_SCRIPTS_DIR = os.path.dirname(os.path.abspath(__file__))    # syntax_gen/scripts/
_SYNTAX_DIR  = os.path.dirname(_SCRIPTS_DIR)                  # syntax_gen/
_SRC_DIR     = os.path.dirname(_SYNTAX_DIR)                   # src/
_ELF_DIS_DIR = os.path.join(_SRC_DIR, "elf_disasembler")

for _p in (_SRC_DIR, _ELF_DIS_DIR):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from elf_loader import load_elf
from disassembler import disassemble
from data_classes.instruction import Instruction
from arch_defs.base.base import SyntaxArch, get_syntax_arch


# ---------------------------------------------------------------------------
# Known "link" mnemonics — jumps that save a return address (calls)
# The instruction immediately after a link is also an entrance point.
# ---------------------------------------------------------------------------
_LINK_MNEMS: Dict[str, Set[str]] = {
    "riscvi":  {"jal", "call"},
    "riscvim": {"jal", "call"},
    "msp430":  {"call"},
}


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

    def _extract_target(self, insn: Instruction) -> Optional[int]:
        """
        Try to extract a direct branch/jump target from the instruction's
        operands.  Returns None for indirect / register-only targets.

        Both RISC-V (Capstone) and MSP430 (our decoder) encode direct targets
        as a '0x…' hex string in the last matching operand.
        MSP430 absolute addresses are prefixed with '&'; strip that first.
        """
        for op in reversed(insn.operands):
            op = op.strip().lstrip("&")
            if op.startswith(("0x", "0X")):
                try:
                    return int(op, 16)
                except ValueError:
                    continue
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
        """
        if not self.instructions:
            print("ERROR: no instructions after disassembly.")
            sys.exit(1)

        entrances: Set[int] = set()

        # --- Pass 1 ---
        for insn in self.instructions:
            itype = insn.itype

            if itype == "jump":
                self.jumps.append(insn.line_num)
                target = self._extract_target(insn)
                if target is not None and target in self.lookup:
                    entrances.add(target)
                # Calls: fall-through (return site) is also an entrance
                if self._is_link(insn):
                    nxt = self._next_addr(insn.line_num)
                    if nxt is not None:
                        entrances.add(nxt)

            elif itype == "branch":
                self.branches.append(insn.line_num)
                target = self._extract_target(insn)
                if target is not None and target in self.lookup:
                    entrances.add(target)
                # Fall-through path is also an entrance
                nxt = self._next_addr(insn.line_num)
                if nxt is not None:
                    entrances.add(nxt)

            elif itype == "cmp":
                self.cmps.append(insn.line_num)

        # --- Pass 2: code blocks ---
        for start in sorted(entrances):
            if start not in self.lookup:
                continue
            block: List[int] = []
            for addr in self.addrs[self.addrs.index(start):]:
                insn = self.lookup[addr]
                if insn.itype in ("jump", "return", "branch"):
                    break
                block.append(addr)
            if block:
                self.code_blocks.append(block)

        print(f"  Jumps: {len(self.jumps)}"
              f"  |  Branches: {len(self.branches)}"
              f"  |  Cmps: {len(self.cmps)}"
              f"  |  Code blocks: {len(self.code_blocks)}")

    # ------------------------------------------------------------------
    # Gen dispatch
    # ------------------------------------------------------------------

    def generate_vectors(self) -> None:
        """Generate all mutant test vectors."""
        print("\nGen jumps")
        for i, addr in enumerate(self.jumps):
            self._gen_jump(addr, f"jump_vect{i}")

        print("Gen code blocks")
        for block in self.code_blocks:
            self._gen_code_block(block, f"code_vect[{block[0]}-{block[-1]}]")

        print("Gen branches")
        for i, addr in enumerate(self.branches):
            self._gen_branch(addr, f"branch_vect{i}")

        print("Gen cmps")
        for i, addr in enumerate(self.cmps):
            self._gen_cmp(addr, f"cmp_vect{i}")

    # ------------------------------------------------------------------
    # Gen methods — delegate to arch_gen
    # ------------------------------------------------------------------

    def _gen_jump(self, addr: int, name: str) -> None:
        self.arch_gen.out_jump(addr, self.lookup, name)
        

    def _gen_branch(self, addr: int, name: str) -> None:
        self.arch_gen.out_branch(
            self.lookup[addr], self.lookup, self.end_addr, _SYNTAX_DIR, name
        )

    def _gen_cmp(self, addr: int, name: str) -> None:
        self.arch_gen.out_cmp(
            self.lookup[addr], self.lookup, self.end_addr, _SYNTAX_DIR, name
        )

    def _gen_code_block(self, block: List[int], name: str) -> None:
        self.arch_gen.out_code_block(
            block, self.lookup, self.end_addr, _SYNTAX_DIR, name
        )
