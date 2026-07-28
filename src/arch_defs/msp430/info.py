from __future__ import annotations
from dataclasses import dataclass
from typing import Optional

# ---------------------------------------------------------------------------
# Register names
# ---------------------------------------------------------------------------
REG_NAMES = [
    #"pc", "sp", "sr", "cg",  # r0-r3 (special)
    "r0", "r1", "r2", "r3",  # (general-purpose aliases)
    "r4", "r5", "r6", "r7", "r8", "r9",
    "r10", "r11", "r12", "r13", "r14", "r15",
]

# ---------------------------------------------------------------------------
# Opcode tables
# ---------------------------------------------------------------------------
# Format I: bits 15-12 → mnemonic  (values 4..15)
_FMT1_OPS: dict[int, str] = {
    0x4: "mov",  0x5: "add",  0x6: "addc", 0x7: "subc",
    0x8: "sub",  0x9: "cmp",  0xa: "dadd", 0xb: "bit",
    0xc: "bic",  0xd: "bis",  0xe: "xor",  0xf: "and",
}

# Format II: bits 9-7, triggered when bits 15-10 == 0b000100
_FMT2_OPS: dict[int, str] = {
    0: "rrc", 1: "swpb", 2: "rra", 3: "sxt",
    4: "push", 5: "call", 6: "reti",
}

# Format III: bits 12-10 → mnemonic, triggered when bits 15-13 == 0b001
_FMT3_OPS: dict[int, str] = {
    0: "jne", 1: "jeq", 2: "jnc", 3: "jc",
    4: "jn",  5: "jge", 6: "jl",  7: "jmp",
}

# Instructions that do *not* use the .b suffix even when BW=1
_NO_BYTE_SUFFIX = frozenset({"swpb", "sxt", "call", "reti"})

# Instructions that modify SR flags but don't write their destination reg
_COMPARE_ONLY = frozenset({"cmp", "bit"})


# ---------------------------------------------------------------------------
# Operand representation
# ---------------------------------------------------------------------------
@dataclass
class Operand:
    """A decoded MSP430 source or destination operand."""
    mode: str       # see MODE_* constants below
    reg: Optional[str] = None
    value: Optional[int] = None  # immediate / offset / absolute address / constant

    # mode constants
    MODE_REG        = "reg"          # Rn
    MODE_INDEXED    = "indexed"      # X(Rn)
    MODE_INDIRECT   = "indirect"     # @Rn
    MODE_INC        = "indirect_inc" # @Rn+
    MODE_IMMEDIATE  = "immediate"    # #N
    MODE_SYMBOLIC   = "symbolic"     # ADDR  (PC-relative)
    MODE_ABSOLUTE   = "absolute"     # &ADDR
    MODE_CONSTANT   = "constant"     # constant generator

    def __str__(self) -> str:
        if self.mode == self.MODE_REG:
            return self.reg or "?"
        if self.mode == self.MODE_INDEXED:
            return f"0x{self.value:x}({self.reg})"
        if self.mode == self.MODE_INDIRECT:
            return f"@{self.reg}"
        if self.mode == self.MODE_INC:
            return f"@{self.reg}+"
        if self.mode == self.MODE_IMMEDIATE:
            v = self.value if self.value is not None else 0
            return f"#0x{v:x}" if v >= 0 else f"#-0x{-v:x}"
        if self.mode == self.MODE_SYMBOLIC:
            return f"0x{self.value:04x}"
        if self.mode == self.MODE_ABSOLUTE:
            return f"&0x{self.value:04x}"
        if self.mode == self.MODE_CONSTANT:
            return f"#{self.value}"
        return "?"


# ---------------------------------------------------------------------------
# Instruction type classification
# ---------------------------------------------------------------------------

# Modes that imply an explicit memory access
_MEMORY_MODES: frozenset[str] = frozenset({
    Operand.MODE_INDEXED,
    Operand.MODE_INDIRECT,
    Operand.MODE_INC,
    Operand.MODE_SYMBOLIC,
    Operand.MODE_ABSOLUTE,
})

_JUMP_MNEMS: frozenset[str] = frozenset({"call", "jmp", "br"})
_BRANCH_MNEMS: frozenset[str] = frozenset({"jne", "jeq", "jnc", "jc", "jn", "jge", "jl"})
# cmp / bit set flags only; .b variants included
_CMP_MNEMS: frozenset[str] = frozenset({"cmp", "cmp.b", "bit", "bit.b"})


def classify_instruction(
    mnemonic: str,
    src_op: Optional[Operand] = None,
    dst_op: Optional[Operand] = None,
) -> str:
    """
    Classify an MSP430 instruction into one of:
      'jump', 'return', 'branch', 'cmp', 'memory', 'arithmetic'

    Priority (highest first):
      1. return  — reti
      2. jump    — call, jmp
      3. branch  — conditional jumps
      4. cmp     — cmp / bit (flag-setting only, no writeback)
      5. memory  — any instruction where src or dst uses a memory-addressing
                   mode (indexed, indirect, indirect_inc, symbolic, absolute)
      6. arithmetic — everything else
    """
    mnem = mnemonic.lower()
    if mnem == "reti" or mnem == "ret":
        return "return"
    if mnem in _JUMP_MNEMS:
        return "jump"
    if mnem in _BRANCH_MNEMS:
        return "branch"
    if mnem in _CMP_MNEMS:
        return "cmp"
    if src_op is not None and src_op.mode in _MEMORY_MODES:
        return "memory"
    if dst_op is not None and dst_op.mode in _MEMORY_MODES:
        return "memory"
    return "arithmetic"


# ---------------------------------------------------------------------------
# Canonical instruction set (for ISA coverage analysis)
# ---------------------------------------------------------------------------

def canonical_set() -> frozenset[str]:
    """
    Return all canonical MSP430 mnemonic strings, including .b variants.
    Derived from the opcode tables so it stays in sync automatically.
    """
    base = set(_FMT1_OPS.values()) | set(_FMT2_OPS.values()) | set(_FMT3_OPS.values())
    with_byte = {f"{m}.b" for m in base if m not in _NO_BYTE_SUFFIX}
    return frozenset(base | with_byte)
