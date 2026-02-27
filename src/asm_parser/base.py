"""
base.py - Abtract parser class
"""

from __future__ import annotations

import re
from abc import ABC, abstractmethod
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Pattern, Set


# ---------------------------------------------------------------------------
# Data structures
# ---------------------------------------------------------------------------

@dataclass
class Line:
    """
    Represents one parsed line from an objdump-style assembly listing.

    Attributes
    ----------
    raw       : the original, unmodified text of the line
    line      : line number
    kind      : one of 'instruction' | 'label' | 'directive' | 'data' | 'blank' | 'unknown'
    address   : hex address string (e.g. "3c"), present for instruction/label/directive/data lines
    label     : function/symbol name when the line is a label (e.g. "getchar_uart")
    encoding  : raw hex encoding bytes string (e.g. "088000ef")
    mnemonic  : instruction or directive mnemonic (e.g. "jal", ".word")
    operands  : list of tuples, each item is an operand, with it being description - value, eg (reg, r1) , (value, 0x123)
    parent_label : name of the most-recently-seen label — lets callers group lines into functions
    """
    raw: str
    line_num : int = None
    kind: str = "unknown"
    section: str ="unkown"
    address: Optional[str] = None
    label: Optional[str] = None
    encoding: Optional[str] = None
    mnemonic: Optional[str] = None
    operands: List[str] = field(default_factory=list)
    parent_label: Optional[str] = None
    target:str = ""

    def __repr__(self) -> str:  # pragma: no cover
        if self.kind == "label":
            return f"{self.label}:"
        if self.kind == "instruction":
            ops = ", ".join(self.operands)
            return f"{self.mnemonic} {ops}"
        return f"{self.raw} | {self.kind} | {self.section}"

    # ------------------------------------------------------------------
    # Helpers
    # ------------------------------------------------------------------

    @property
    def is_instruction(self) -> bool:
        return self.kind == "instruction"

    @property
    def is_label(self) -> bool:
        return self.kind == "label"

    @property
    def is_directive(self) -> bool:
        return self.kind == "directive"
    
    @property
    def is_section(self) -> bool:
        return self.kind == "section"

    @property
    def is_blank(self) -> bool:
        return self.kind == "blank"

# ---------------------------------------------------------------------------
# Abstract base
# ---------------------------------------------------------------------------

class ArchBase(ABC):
    """
    Abstract base class every architecture must subclass.

    Responsibilities
    ----------------
    1. Parsing  — turn raw objdump text into a list of Line objects.
    2. Querying — ask questions about individual Lines (is_jump? target address? etc.).
    3. Writing/Code gen - write bytes,
    """

    # ------------------------------------------------------------------
    # Identity
    # ------------------------------------------------------------------

    @property
    @abstractmethod
    def name(self) -> str:
        """Human-readable architecture name, e.g. 'riscv' or 'msp430'."""

    @property
    @abstractmethod
    def format_identifiers(self) -> List[str]:
        """
        Strings that identify this architecture in an objdump 'file format' line.
        Example: ['riscv', 'elf32-littleriscv', 'elf64-littleriscv']
        """

    # ------------------------------------------------------------------
    # Register / instruction sets
    # ------------------------------------------------------------------

    @property
    @abstractmethod
    def register_list(self) -> Set[str]:
        """Complete set of valid register names (ABI names + xN names)."""

    @property
    @abstractmethod
    def branch_instructions(self) -> Set[str]:
        """Set of conditional-branch mnemonic strings."""

    @property
    @abstractmethod
    def jump_instructions(self) -> Set[str]:
        """Set of unconditional-jump / call mnemonic strings."""

    @property
    def link_instructions(self) -> Set[str]:
        """Set of intructions which link / expect to return to at some point"""


    # ------------------------------------------------------------------
    # Parsing — must be implemented per architecture
    # ------------------------------------------------------------------

    @abstractmethod
    def parse_line(self, raw: str, parent_label: Optional[str] = None, parent_section: Optional[str] = None) -> Line:
        """
        Parse a single raw text line from an objdump listing into a Line object.

        Implementations should handle at minimum:
          * blank lines
          * label lines   e.g.  ``000000c4 <getchar_uart>:``
          * instruction lines  e.g.  ``  3c: 088000ef   jal   c4 <getchar_uart>``
          * directive lines    e.g.  ``  40: .word 0xdeadbeef``
          * data-only lines   (address + hex bytes, no mnemonic)
        """

    @abstractmethod
    def gen_line(self, line:Line) -> str:
        """
        Returns plain text version of intruction that can be compiled
        """

    def parse_dump(self, text: str) -> List[Line]:
        """
        Parse an entire objdump listing and return an ordered list of Lines.

        Tracks the current label so every instruction line carries a
        `parent_label` indicating which function it belongs to.

        This default implementation is generic and should work for most
        architectures that implement `parse_line` correctly.
        """
        lines: List[Line] = []
        current_label: Optional[str] = None
        current_section: Optional[str] = None

        for raw in text:
            print(f"Parseing: {raw}")
            parsed = self.parse_line(raw, parent_label=current_label,parent_section =current_section)
            print(str(parsed))
            if parsed:
                lines.append(parsed)
                if parsed.is_label:
                    current_label = parsed.label
                if parsed.is_section:
                    current_section = parsed.section
        return lines
    
    def dump_to_file(self, lines: List[Line],file:str = "output/asm.s",) :
        """
        Covnert a list of Lines into the raw text code - formatted to be compilable
        """
        with open(file, 'w') as f:
            for line in lines:
                f.write(self.gen_line(line)+'\n')

    def get_cmp_id(self, line:Line) -> str:
        '''Returns a string which represents this comparion - used to advoid duplicates'''
        return f"{line.mnemonic} {','.join(line.operands[:-1])}"

    # ------------------------------------------------------------------
    # Instruction classification helpers
    # ------------------------------------------------------------------

    def is_jump(self, line: Line) -> bool:
        """True if *line* is an unconditional jump or call."""
        return line.is_instruction and line.mnemonic in self.jump_instructions
    
    def is_link(self, line: Line) -> bool:
        """True if *line* leaves a link / expects to be returned to"""
        return line.is_instruction and line.mnemonic in self.link_instructions

    def is_branch(self, line: Line) -> bool:
        """True if *line* is a conditional branch."""
        return line.is_instruction and line.mnemonic in self.branch_instructions
    
    #for some archs there is both cmp and branch - TODO implement
    def is_cmp(self, line: Line) -> bool:
        """True if *line* is a conditional branch."""
        return line.is_instruction and line.mnemonic in self.branch_instructions

    def is_return(self, line: Line) -> bool:
        """
        True if *line* is a return instruction.
        Default: delegates to subclass via `return_instructions` property.
        Override if needed.
        """
        return line.is_instruction and line.mnemonic in self.return_instructions
    
    def get_dst_op(self, line:Line) -> str:
        return line.operands[0]
    
    def get_src_op(self, line:Line) -> List[str]:
        return line.operands[1:]

    @abstractmethod
    def extract_target_address(self, line: Line) -> Optional[str]:
        """
        Return the target address (hex string) for a jump or branch Line,
        or None for indirect / register-based jumps.
        """

    @abstractmethod
    def extract_target_label(self, line: Line) -> Optional[str]:
        """
        Return the target label for a jump or branch Line,
        or None for indirect / register-based jumps.
        """

    # ------------------------------------------------------------------
    # Code-gen snippets (test harness / instrumentation)
    # ------------------------------------------------------------------

    @abstractmethod
    def set_true_branch(self,line: Line) :
        """Assembly snippet for an unconditionally-taken branch (with destination placeholder)."""

    @abstractmethod
    def set_false_branch(self,line: Line) :
        """Assembly snippet for a never-taken branch (with destination placeholder)."""
    
    @abstractmethod
    def set_tramp_jump(self,line: Line) -> str:
        """Jump instruction that redirects to the path-control trampoline."""

    @property
    @abstractmethod
    def setup_start(self) -> str:
        """Prologue assembly inserted before the code under test."""

    @property
    @abstractmethod
    def setup_end(self) -> str:
        """Epilogue assembly inserted after the code under test."""

    @property
    @abstractmethod
    def io_test(self) -> str:
        """Standalone assembly program that exercises UART I/O."""

    @property
    @abstractmethod
    def ret_test(self) -> str:
        """Standalone assembly program that exercises indirect return."""

    @property
    @abstractmethod
    def lwsw_test(self) -> str:
        """Standalone assembly program that exercises load/store instructions."""

    @property
    def branch_setup(self) -> str:
        """Setup prologue for branch-testing harness. Override as needed."""
        return ""

    @property
    def branch_end(self) -> str:
        """Teardown epilogue for branch-testing harness. Override as needed."""
        return ""

    @property
    def path_control_code(self) -> str:
        """Trampoline section used to force specific branch paths. Override as needed."""
        return ""

    @property
    def file_end(self) -> str:
        """Any assembly appended at the very end of a generated file. Override as needed."""
        return ""

    # ------------------------------------------------------------------
    # Misc helpers
    # ------------------------------------------------------------------

    @property
    def word_size(self) -> int:
        """Native word size in bytes. Default 4."""
        return 4

    @property
    def pc_trace_id(self) -> str:
        """Trace PC counter line name"""
        return "PC"

    @abstractmethod
    def set_reg_to_input(self, reg: str) -> str:
        """
        Return an assembly snippet that copies the 'input' value (typically a0
        from a preceding getchar call) into *reg*.
        """

    def format_branch_code(self, branch_hex: str, data: List[str]) -> str:
        """
        Emit the re-assembled bytes for a patched branch instruction.
        *data* is architecture-specific metadata (register names, etc.).
        Default implementation returns an empty string; override per arch.
        """
        return ""

    def should_convert_to_data(self, section_name: str, mnemonic: str) -> bool:
        """
        Return True if an instruction in *section_name* should be emitted as
        a raw data word instead of an instruction mnemonic.
        Default: treat anything in '.rodata' as data.
        """
        return "rodata" in section_name