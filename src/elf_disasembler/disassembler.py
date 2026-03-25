"""
Disassembler dispatch layer.

RISC-V (riscvi / riscvim) → Capstone CS_ARCH_RISCV
MSP430                    → custom msp430 decoder

Both backends return a list of Instruction objects with a common interface:
    .address    int         virtual address (stored in line_num)
    .mnemonic   str         lowercase mnemonic
    .op_str     str         operand string
    .size       int         instruction size in bytes
    .raw_bytes  bytes       raw encoding
    .regs_read  list[str]   registers read by the instruction
    .regs_write list[str]   registers written by the instruction
    .operands   list[str]   operand strings
"""
from __future__ import annotations

import capstone

from elf_loader import ElfInfo, ElfSection
from data_classes.instruction import Instruction
from arch_defs.riscv.info import _riscv_regs_from_operands, classify_mnemonic as _riscv_classify
import arch_defs.msp430.decoder as msp430_decoder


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
            capstone_ops = list(insn.operands)
            regs_read, regs_write = _riscv_regs_from_operands(
                insn.mnemonic, capstone_ops, insn.reg_name
            )
            operands = [op.strip() for op in insn.op_str.split(',') if op.strip()] if insn.op_str else []
            encoding = " ".join(f"{b:02x}" for b in insn.bytes)
            mnem = insn.mnemonic.lower()
            itype = _riscv_classify(mnem)
            target = None
            if itype in ("branch", "jump") and mnem not in ("jalr", "jr", "ret"):
                for op in capstone_ops:
                    if op.type == capstone.CS_OP_IMM:
                        target = insn.address + op.imm
                        break
            instructions.append(Instruction(
                line_num=insn.address,
                address=f"{insn.address:x}",
                kind="instruction",
                itype=itype,
                mnemonic=mnem,
                op_str=insn.op_str,
                operands=operands,
                size=insn.size,
                raw_bytes=bytes(insn.bytes),
                encoding=encoding,
                regs_read=regs_read,
                regs_write=regs_write,
                target=target,
            ))

    instructions.sort(key=lambda i: i.line_num)
    return instructions


# ---------------------------------------------------------------------------
# MSP430 via custom decoder
# ---------------------------------------------------------------------------
def _disasm_msp430(sections: list[ElfSection]) -> list[Instruction]:
    instructions: list[Instruction] = []
    for section in sections:
        instructions.extend(msp430_decoder.decode(section.data, section.vaddr))
    instructions.sort(key=lambda i: i.line_num)
    return instructions


# ---------------------------------------------------------------------------
# Public API
# ---------------------------------------------------------------------------
def disassemble(elf_info: ElfInfo) -> list[Instruction]:
    """
    Disassemble all executable sections in *elf_info* and return a sorted
    list of Instruction objects.
    """
    arch = elf_info.arch
    if arch in ("riscvi", "riscvim"):
        return _disasm_riscv(elf_info.sections, arch, elf_info.bits)
    if arch == "msp430":
        return _disasm_msp430(elf_info.sections)
    raise ValueError(f"Unsupported architecture: {arch!r}")


def dump_disassembly(
    instructions: list[Instruction],
    symbols: dict[int, str] | None = None,
    file=None,
) -> None:
    """
    Print a formatted disassembly listing to *file* (defaults to stdout).

    Symbol labels are printed above the instruction they mark.
    """
    import sys
    out = file or sys.stdout
    sym = symbols or {}

    max_bytes = max((i.size for i in instructions), default=4)
    bytes_col = max_bytes * 2 + max_bytes - 1   # "xx xx xx xx" style

    for insn in instructions:
        addr = insn.line_num
        if addr in sym:
            print(f"\n{sym[addr]}:", file=out)

        raw_hex = " ".join(f"{b:02x}" for b in insn.raw_bytes)
        asm = f"{insn.mnemonic}  {insn.op_str}".rstrip()
        print(f"  0x{addr:08x}:  {raw_hex:<{bytes_col}}  {asm}", file=out)
