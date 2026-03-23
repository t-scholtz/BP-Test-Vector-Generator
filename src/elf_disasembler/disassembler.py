"""
Disassembler dispatch layer.

RISC-V (riscvi / riscvim) → Capstone CS_ARCH_RISCV
MSP430                    → custom msp430_decoder

Both backends return a list of Instruction objects with a common interface:
    .address    int         virtual address
    .mnemonic   str         lowercase mnemonic  (may include .b suffix for MSP430)
    .op_str     str         operand string  (for assembly output)
    .size       int         instruction size in bytes
    .raw_bytes  bytes       raw encoding
    .regs_read  list[str]   registers read by the instruction
    .regs_write list[str]   registers written by the instruction
    .operands   list        architecture-specific operand objects
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Union

import capstone
import capstone.riscv

from elf_loader import ElfInfo, ElfSection

from data_classes.instruction import Instruction

import arch_defs.msp430.decoder  as msp430_decoder


# ---------------------------------------------------------------------------
# RISC-V via Capstone
# ---------------------------------------------------------------------------
def _capstone_mode(arch: str, bits: int) -> tuple[int, int]:
    if arch in ("riscvi", "riscvim"):
        mode = capstone.CS_MODE_RISCV32 if bits == 32 else capstone.CS_MODE_RISCV64
        return capstone.CS_ARCH_RISCV, mode
    raise ValueError(f"_capstone_mode: unexpected arch {arch!r}")


def _disasm_riscv(sections: list[ElfSection], arch: str, bits: int) -> list[Instruction]:
    cs_arch, cs_mode = _capstone_mode(arch, bits)
    md = capstone.Cs(cs_arch, cs_mode)
    md.detail = True

    instructions: list[Instruction] = []
    for section in sections:
        for insn in md.disasm(section.data, section.vaddr):
            regs_read, regs_write = _riscv_regs_from_operands(
                insn.mnemonic, list(insn.operands), insn.reg_name
            )
            instructions.append(Instruction(
                address=insn.address,
                mnemonic=insn.mnemonic.lower(),
                op_str=insn.op_str,
                size=insn.size,
                raw_bytes=bytes(insn.bytes),
                regs_read=regs_read,
                regs_write=regs_write,
                operands=list(insn.operands),
            ))

    instructions.sort(key=lambda i: i.address)
    return instructions


# ---------------------------------------------------------------------------
# MSP430 via custom decoder
# ---------------------------------------------------------------------------
def _disasm_msp430(sections: list[ElfSection]) -> list[msp430_decoder.Instruction]:
    instructions: list[msp430_decoder.Instruction] = []
    for section in sections:
        instructions.extend(msp430_decoder.decode(section.data, section.vaddr))
    instructions.sort(key=lambda i: i.address)
    return instructions


# ---------------------------------------------------------------------------
# Public API
# ---------------------------------------------------------------------------
def disassemble(elf_info: ElfInfo = None) -> list[AnyInstruction]:
    """
    Disassemble all executable sections in *elf_info* and return a sorted
    list of instructions.
    """
    arch = elf_info.arch
    if arch in ("riscvi", "riscvim"):
        return _disasm_riscv(elf_info.sections, arch, elf_info.bits)
    if arch == "msp430":
        return _disasm_msp430(elf_info.sections)
    raise ValueError(f"Unsupported architecture: {arch!r}")


def dump_disassembly(
    instructions: list[AnyInstruction],
    symbols: dict[int, str] | None = None,
    file=None,
) -> None:
    """
    Print a formatted disassembly listing to *file* (defaults to stdout).

    Format per line:
        0x<addr>:  <raw bytes>  <mnemonic>  <op_str>

    Symbol labels from the ELF are printed above the instruction they mark.

    Parameters
    ----------
    instructions:
        Sorted output of disassemble().
    symbols:
        Optional address → name map from ElfInfo.symbols.  When provided,
        a label line is emitted before each instruction whose address has an
        entry.
    file:
        Output stream.  Defaults to sys.stdout.
    """
    import sys
    out = file or sys.stdout
    sym = symbols or {}

    # Determine raw-bytes column width from the widest instruction in the list
    max_bytes = max((i.size for i in instructions), default=4)
    bytes_col = max_bytes * 2 + max_bytes - 1   # "xx xx xx xx" style

    for insn in instructions:
        # Symbol label
        if insn.address in sym:
            print(f"\n{sym[insn.address]}:", file=out)

        raw_hex = " ".join(f"{b:02x}" for b in insn.raw_bytes)
        asm = f"{insn.mnemonic}  {insn.op_str}".rstrip()
        print(f"  0x{insn.address:08x}:  {raw_hex:<{bytes_col}}  {asm}", file=out)
