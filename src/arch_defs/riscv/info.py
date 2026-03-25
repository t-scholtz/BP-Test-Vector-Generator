import capstone

# ---------------------------------------------------------------------------
# RISC-V register classification helpers
# ---------------------------------------------------------------------------
_RISCV_ALL_SRC: frozenset[str] = frozenset({
    # Stores
    "sb", "sh", "sw", "sd",
    # Branches
    "beq", "bne", "blt", "bge", "bltu", "bgeu",
    "beqz", "bnez", "blez", "bgez", "bltz", "bgtz",
    "bgt", "ble", "bgtu", "bleu",
    # Pure control-flow jumps (no link)
    "jr",
})

_RISCV_NO_REGS: frozenset[str] = frozenset({
    "nop", "fence", "fence.i", "ecall", "ebreak",
})


def _riscv_regs_from_operands(
    mnemonic: str, operands: list, reg_name_fn
) -> tuple[list[str], list[str]]:
    """
    Derive (regs_read, regs_write) from the Capstone operand list.
    Convention: operand[0] = destination (written), operand[1..] = sources (read).
    Exceptions: stores, branches, jr — all operands are sources.
    """
    mnem = mnemonic.lower()
    if mnem in _RISCV_NO_REGS:
        return [], []

    reg_ops: list[str] = []
    for op in operands:
        if op.type == capstone.CS_OP_REG:
            name = reg_name_fn(op.reg)
            if name and name != "zero":
                reg_ops.append(name)

    if not reg_ops:
        return [], []
    if mnem in _RISCV_ALL_SRC:
        return reg_ops, []

    dst = [reg_ops[0]]
    src = reg_ops[1:]
    return src, dst


# ---------------------------------------------------------------------------
# Canonical instruction sets (for ISA coverage analysis)
# ---------------------------------------------------------------------------

# RV32I base ISA — real encoded instructions (not pseudos)
RV32I_CANONICAL: frozenset[str] = frozenset({
    "lui", "auipc",
    "jal", "jalr",
    "beq", "bne", "blt", "bge", "bltu", "bgeu",
    "lb", "lh", "lw", "lbu", "lhu",
    "sb", "sh", "sw",
    "addi", "slti", "sltiu", "xori", "ori", "andi",
    "slli", "srli", "srai",
    "add", "sub", "sll", "slt", "sltu", "xor", "srl", "sra", "or", "and",
    "fence", "ecall", "ebreak",
})

# RV32M multiply/divide extension
RV32M_CANONICAL: frozenset[str] = frozenset({
    "mul", "mulh", "mulhsu", "mulhu",
    "div", "divu", "rem", "remu",
})

# Common pseudo-instructions emitted by Capstone
RV32_PSEUDO: frozenset[str] = frozenset({
    "nop", "mv", "not", "neg",
    "seqz", "snez", "sltz", "sgtz",
    "beqz", "bnez", "blez", "bgez", "bltz", "bgtz",
    "bgt", "ble", "bgtu", "bleu",
    "j", "jr", "ret", "call", "tail",
    "li", "la",
})

# ---------------------------------------------------------------------------
# Instruction type classification
# ---------------------------------------------------------------------------


_RISCV_JUMP: frozenset[str] = frozenset({
   # Base ISA
   "jal", "jalr",
   # Pseudos (call, tail are jal/jalr aliases; j/jr are unconditional)
   "j", "jr", "call", "tail",
})


_RISCV_RETURN: frozenset[str] = frozenset({"ret"})


_RISCV_BRANCH: frozenset[str] = frozenset({
   "beq", "bne", "blt", "bge", "bltu", "bgeu",
   "beqz", "bnez", "blez", "bgez", "bltz", "bgtz",
   "bgt", "ble", "bgtu", "bleu",
})


# RISC-V branches encode the compare, so there is no separate cmp category.
_RISCV_MEMORY: frozenset[str] = frozenset({
   # Loads
   "lb", "lh", "lw", "lbu", "lhu",
   # Stores
   "sb", "sh", "sw",
   # RV64 extensions
   "ld", "sd", "lwu",
})


_RISCV_OTHER: frozenset[str] = frozenset({
   "nop", "fence", "fence.i", "ecall", "ebreak",
})


def classify_mnemonic(mnemonic: str) -> str:
   """
   Classify a RISC-V mnemonic into one of:
     'jump', 'return', 'branch', 'memory', 'arithmetic', 'other'


   RISC-V branch instructions encode the comparison, so there is no
   separate 'cmp' category — branches are just 'branch'.
   """
   mnem = mnemonic.lower()
   if mnem in _RISCV_JUMP:
       return "jump"
   if mnem in _RISCV_RETURN:
       return "return"
   if mnem in _RISCV_BRANCH:
       return "branch"
   if mnem in _RISCV_MEMORY:
       return "memory"
   if mnem in _RISCV_OTHER:
       return "other"
   return "arithmetic"


def canonical_set(arch: str) -> frozenset[str]:
    """Return the set of canonical (non-pseudo) instruction mnemonics for *arch*."""
    if arch == "riscvi":
        return RV32I_CANONICAL
    # riscvim — includes multiply extension
    return RV32I_CANONICAL | RV32M_CANONICAL


def pseudo_set() -> frozenset[str]:
    """Return the set of known RISC-V pseudo-instruction mnemonics."""
    return RV32_PSEUDO

def mem_ops() -> frozenset[str]:
    """Return the set of known RISC-V memory related intructions"""
    return _RISCV_MEMORY
