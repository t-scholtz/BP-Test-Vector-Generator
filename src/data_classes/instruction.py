from __future__ import annotations
from dataclasses import dataclass, field
from typing import List, Optional


@dataclass
class Instruction:
    """
    Represents a parsed instruction.

    Attributes
    ----------
    raw          : raw bytes of instruction
    len          : number of bytes long instruction is
    line_num     : instruction address as an integer
    address      : hex address string (e.g. "3c")
    kind         : 'ALU | Jump | Branch | Cmp'
    mem_effect   : boolean - does the instruction make a change to or load from memory
    section      : ELF section name (e.g. ".text", ".rodata")
    label        : function/symbol name when the line is a label (e.g. "getchar_uart")
    mnemonic     : instruction or directive mnemonic (e.g. "jal", ".word")
    operands     : list of operand strings (e.g. ["a0", "0xc4"])
    parent_label : name of the most-recently-seen label
    target       : Target address
    offset       : Offset for when instruction doesn't have target
    op_str       : full operand string from Capstone (e.g. "a0, a1, 0xc4")
    regs_read    : register names read by the instruction
    regs_write   : register names written by the instruction
    """
    raw: str = ""
    line_num: int = None
    kind: str = "unknown"
    itype: str = "other"
    section: str = "unknown"
    address: Optional[str] = None
    label: Optional[str] = None
    encoding: Optional[str] = None
    mnemonic: Optional[str] = None
    operands: List[str] = field(default_factory=list)
    parent_label: Optional[str] = None
    target: int = None
    op_str: str = ""
    regs_read: List[str] = field(default_factory=list)
    regs_write: List[str] = field(default_factory=list)
    size: int = 0
    raw_bytes: bytes = b""

    def __repr__(self) -> str:
        if self.kind == "label":
            return f"{self.label}:"
        if self.kind == "instruction":
            ops = ", ".join(self.operands)
            return f"{self.mnemonic} {ops}"
        return f"{self.raw} | {self.kind} | {self.section}"

    def copy(self) -> "Instruction":
        return Instruction(
            raw=self.raw,
            line_num=self.line_num,
            kind=self.kind,
            itype=self.itype,
            section=self.section,
            address=self.address,
            label=self.label,
            encoding=self.encoding,
            mnemonic=self.mnemonic,
            operands=[op for op in self.operands],
            parent_label=self.parent_label,
            target=self.target,
            op_str=self.op_str,
            regs_read=list(self.regs_read),
            regs_write=list(self.regs_write),
            size=self.size,
            raw_bytes=self.raw_bytes,
        )
