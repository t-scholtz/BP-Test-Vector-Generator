"""
Minimal MSP430 (standard, non-extended) instruction decoder.

Capstone 5.x dropped MSP430 support, so we implement a hand-written decoder
covering the three instruction formats of the standard MSP430 ISA:

  Format I   — double-operand  (e.g. MOV, ADD, CMP …)
  Format II  — single-operand  (e.g. PUSH, CALL, RRC …)
  Format III — conditional jump (e.g. JMP, JEQ, JNE …)

Reference: MSP430 CPU Architecture, SLAU144K §4.
"""
from __future__ import annotations

from typing import Iterator

from .info import (
    REG_NAMES, _FMT1_OPS, _FMT2_OPS, _FMT3_OPS,
    _NO_BYTE_SUFFIX, _COMPARE_ONLY, Operand, classify_instruction,
)
from data_classes.instruction import Instruction


# ---------------------------------------------------------------------------
# Internal helpers
# ---------------------------------------------------------------------------
def _words(data: bytes, start: int) -> Iterator[int]:
    """Yield little-endian 16-bit words from data[start:]."""
    pos = start
    while pos + 2 <= len(data):
        yield int.from_bytes(data[pos : pos + 2], "little")
        pos += 2


def _decode_src(
    reg: int,
    as_: int,
    word_gen: Iterator[int],
    consumed: list[int],
) -> Operand:
    """
    Decode a source operand, advancing word_gen for extension words.
    Appended to *consumed* so the caller knows the final instruction size.
    """
    rname = REG_NAMES[reg]

    # CG1 (R2 / SR) — constant generator special cases
    if reg == 2:
        if as_ == 0:
            return Operand(Operand.MODE_REG, rname)
        if as_ == 1:                       # absolute mode
            w = next(word_gen); consumed.append(w)
            return Operand(Operand.MODE_ABSOLUTE, value=w)
        if as_ == 2:
            return Operand(Operand.MODE_CONSTANT, value=4)
        return Operand(Operand.MODE_CONSTANT, value=8)

    # CG2 (R3) — constant generator
    if reg == 3:
        return Operand(Operand.MODE_CONSTANT, value={0: 0, 1: 1, 2: 2, 3: -1}[as_])

    # PC (R0) — immediate / symbolic
    if reg == 0:
        if as_ == 0:
            return Operand(Operand.MODE_REG, rname)
        if as_ == 1:                       # symbolic (PC-relative)
            w = next(word_gen); consumed.append(w)
            return Operand(Operand.MODE_SYMBOLIC, value=w)
        if as_ == 2:
            return Operand(Operand.MODE_INDIRECT, rname)
        # as_ == 3 → immediate mode (#N)
        w = next(word_gen); consumed.append(w)
        return Operand(Operand.MODE_IMMEDIATE, value=w)

    # General-purpose registers
    if as_ == 0:
        return Operand(Operand.MODE_REG, rname)
    if as_ == 1:
        w = next(word_gen); consumed.append(w)
        return Operand(Operand.MODE_INDEXED, rname, w)
    if as_ == 2:
        return Operand(Operand.MODE_INDIRECT, rname)
    # as_ == 3: indirect autoincrement — no extension word
    return Operand(Operand.MODE_INC, rname)


def _decode_dst(reg: int, ad: int, word_gen: Iterator[int], consumed: list[int]) -> Operand:
    """Decode a destination operand."""
    rname = REG_NAMES[reg]
    if reg == 2 and ad == 1:               # absolute mode for dst
        w = next(word_gen); consumed.append(w)
        return Operand(Operand.MODE_ABSOLUTE, value=w)
    if reg == 0 and ad == 1:               # symbolic dst
        w = next(word_gen); consumed.append(w)
        return Operand(Operand.MODE_SYMBOLIC, value=w)
    if ad == 0:
        return Operand(Operand.MODE_REG, rname)
    w = next(word_gen); consumed.append(w)
    return Operand(Operand.MODE_INDEXED, rname, w)


def _reg_ops(operand: Operand) -> list[str]:
    """Return register names that are referenced by an operand (if any)."""
    if operand.reg and operand.mode not in (Operand.MODE_CONSTANT, Operand.MODE_IMMEDIATE,
                                             Operand.MODE_ABSOLUTE):
        return [operand.reg]
    return []


# ---------------------------------------------------------------------------
# Main decoder
# ---------------------------------------------------------------------------
def decode(data: bytes, base_addr: int) -> list[Instruction]:
    """
    Decode all MSP430 instructions in *data*, which starts at *base_addr*.

    Unknown / unrecognised words are emitted as a '.word 0xXXXX' placeholder
    and the decoder advances by 2 bytes to stay synchronised.
    """
    instructions: list[Instruction] = []
    offset = 0
    n = len(data)

    while offset + 2 <= n:
        addr = base_addr + offset
        word = int.from_bytes(data[offset : offset + 2], "little")

        bits_15_13 = (word >> 13) & 0x7
        bits_15_12 = (word >> 12) & 0xF
        bits_15_10 = (word >> 10) & 0x3F

        # ----------------------------------------------------------------
        # Pseudo-instruction: RET  (MOV @SP+, PC  ==  0x4130)
        # ----------------------------------------------------------------
        if word == 0x4130:
            instructions.append(Instruction(
                address=f"{addr:x}",
                line_num=addr,
                kind="instruction",
                itype="return",
                mnemonic="ret",
                op_str="",
                size=2,
                raw_bytes=data[offset : offset + 2],
                regs_read=["sp"],
                regs_write=["pc", "sp"],
                operands=[],
            ))
            offset += 2
            continue
        # ----------------------------------------------------------------
        # Pseudo-instruction: BR  (MOV IMMD, PC  ==  0x4030)
        # ----------------------------------------------------------------
        if word == 0x4030:
            instructions.append(Instruction(
                address=f"{addr:x}",
                line_num=addr,
                kind="instruction",
                itype="return",
                mnemonic="br",
                op_str="",
                size=4,
                raw_bytes=data[offset : offset + 4],
                regs_read=[],
                regs_write=["pc"],
                operands=[],
            ))
            offset += 4
            continue

        # ----------------------------------------------------------------
        # Format III — conditional jump  (bits 15-13 == 001)
        # ----------------------------------------------------------------
        if bits_15_13 == 0b001:
            cond = (word >> 10) & 0x7
            raw_offset = word & 0x3FF
            if raw_offset & 0x200:          # sign-extend 10-bit
                raw_offset |= ~0x3FF
            target = (addr + 2 + raw_offset * 2) & 0xFFFF
            mnemonic = _FMT3_OPS.get(cond, f"j?{cond}")
            op = Operand(Operand.MODE_SYMBOLIC, value=target)

            instructions.append(Instruction(
                address=f"{addr:x}",
                line_num=addr,
                kind="instruction",
                itype=classify_instruction(mnemonic),
                mnemonic=mnemonic,
                op_str=str(op),
                size=2,
                raw_bytes=data[offset : offset + 2],
                regs_read=["pc"],
                regs_write=["pc"],
                operands=[str(op)],
                target=target,
            ))
            offset += 2
            continue

        # ----------------------------------------------------------------
        # Format II — single-operand  (bits 15-10 == 0b000100)
        # ----------------------------------------------------------------
        if bits_15_10 == 0b000100:
            op_code = (word >> 7) & 0x7
            bw      = bool((word >> 6) & 1)
            as_     = (word >> 4) & 0x3
            dst_reg = word & 0xF

            base_mnem = _FMT2_OPS.get(op_code, f"f2?{op_code}")
            bw_suffix = ".b" if (bw and base_mnem not in _NO_BYTE_SUFFIX) else ""
            mnemonic = base_mnem + bw_suffix

            if base_mnem == "reti":
                instructions.append(Instruction(
                    address=f"{addr:x}",
                    line_num=addr,
                    kind="instruction",
                    itype="return",
                    mnemonic="reti",
                    op_str="",
                    size=2,
                    raw_bytes=data[offset : offset + 2],
                    regs_read=["sp"],
                    regs_write=["pc", "sr", "sp"],
                    operands=[],
                ))
                offset += 2
                continue

            consumed: list[int] = []
            gen = _words(data, offset + 2)
            try:
                operand = _decode_src(dst_reg, as_, gen, consumed)
            except StopIteration:
                offset += 2
                continue

            size = 2 + len(consumed) * 2
            regs_r = _reg_ops(operand)
            regs_w: list[str] = []
            if base_mnem == "call":
                regs_r += ["sp"]
                regs_w += ["pc", "sp"]
            elif base_mnem == "push":
                regs_r += ["sp"]
                regs_w += ["sp"]
            elif operand.mode == Operand.MODE_REG and operand.reg:
                if base_mnem in ("rrc", "rra", "swpb", "sxt"):
                    regs_w.append(operand.reg)

            call_target = None
            if base_mnem == "call" and operand.mode == Operand.MODE_IMMEDIATE:
                call_target = operand.value
            instructions.append(Instruction(
                address=f"{addr:x}",
                line_num=addr,
                kind="instruction",
                itype=classify_instruction(mnemonic, src_op=operand),
                mnemonic=mnemonic,
                op_str=str(operand),
                size=size,
                raw_bytes=data[offset : offset + size],
                regs_read=list(dict.fromkeys(regs_r)),
                regs_write=list(dict.fromkeys(regs_w)),
                operands=[str(operand)],
                target=call_target,
            ))
            offset += size
            continue

        # ----------------------------------------------------------------
        # Format I — double-operand  (bits 15-12 in 4..15)
        # ----------------------------------------------------------------
        if bits_15_12 in _FMT1_OPS:
            src_reg = (word >> 8) & 0xF
            ad      = (word >> 7) & 0x1
            bw      = bool((word >> 6) & 1)
            as_     = (word >> 4) & 0x3
            dst_reg = word & 0xF

            base_mnem = _FMT1_OPS[bits_15_12]
            mnemonic  = base_mnem + (".b" if bw else "")

            consumed: list[int] = []
            gen = _words(data, offset + 2)
            try:
                src_op = _decode_src(src_reg, as_, gen, consumed)
                dst_op = _decode_dst(dst_reg, ad, gen, consumed)
            except StopIteration:
                offset += 2
                continue

            size = 2 + len(consumed) * 2

            regs_r = _reg_ops(src_op)
            if dst_op.mode in (Operand.MODE_INDEXED, Operand.MODE_ABSOLUTE, Operand.MODE_SYMBOLIC):
                regs_r += _reg_ops(dst_op)
            elif base_mnem in _COMPARE_ONLY:
                regs_r += _reg_ops(dst_op)

            regs_w: list[str] = []
            if base_mnem not in _COMPARE_ONLY:
                if dst_op.mode == Operand.MODE_REG and dst_op.reg:
                    regs_w.append(dst_op.reg)

            op_str = f"{src_op}, {dst_op}"
            instructions.append(Instruction(
                address=f"{addr:x}",
                line_num=addr,
                kind="instruction",
                itype=classify_instruction(mnemonic, src_op=src_op, dst_op=dst_op),
                mnemonic=mnemonic,
                op_str=op_str,
                size=size,
                raw_bytes=data[offset : offset + size],
                regs_read=list(dict.fromkeys(regs_r)),
                regs_write=list(dict.fromkeys(regs_w)),
                operands=[str(src_op), str(dst_op)],
            ))
            offset += size
            continue

        # ----------------------------------------------------------------
        # Unknown — emit placeholder and advance one word
        # ----------------------------------------------------------------
        instructions.append(Instruction(
            address=f"{addr:x}",
            line_num=addr,
            kind="instruction",
            mnemonic=".word",
            op_str=f"0x{word:04x}",
            size=2,
            raw_bytes=data[offset : offset + 2],
        ))
        offset += 2

    return instructions
