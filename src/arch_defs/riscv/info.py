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

_RISCV_SHIFT: frozenset[str] = frozenset({
   "sra", "srl", "sll"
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

def shift_ops()-> frozenset[str]:
    """Return commone shift intructions used"""
    return _RISCV_SHIFT

# ---------------------------------------------------------------------------
# Guaranteed-false branch lookup
# Assumptions: ra > 0 always (never zero, never negative), x0 == 0 always.
# Values are partial instructions (no label); append ", <label>" to use.
# None means the condition cannot be made false using only x0 and ra.
# ---------------------------------------------------------------------------
_BRANCH_FALSE_TEMPLATE: dict[str, str | None] = {
    # Real two-register branches
    "beq":  "beq\tx0, ra",    # 0 != ra  → not taken
    "bne":  "bne\tx0, x0",   # 0 == 0   → not taken
    "blt":  "blt\tra, x0",   # ra > 0, not < 0 → not taken (signed)
    "bge":  "bge\tx0, ra",   # 0 < ra   → not taken (signed)
    "bltu": "bltu\tx0, x0",  # 0 not < 0 → not taken (unsigned)
    "bgeu": "bgeu\tx0, ra",  # 0 < ra unsigned → not taken
    # Pseudo two-register branches
    "bgt":  "bgt\tx0, ra",   # 0 > ra?  No → not taken
    "ble":  "ble\tra, x0",   # ra <= 0? No → not taken
    "bgtu": "bgtu\tx0, ra",  # 0 > ra unsigned? No → not taken
    "bleu": "bleu\tra, x0",  # ra <= 0 unsigned? No → not taken
    # Pseudo single-register branches (compare rs against 0)
    "beqz": "beqz\tra",      # ra == 0? No → not taken
    "bnez": "bnez\tx0",      # x0 != 0? No → not taken
    "bltz": "bltz\tx0",      # 0 < 0?  No → not taken
    "bgtz": "bgtz\tx0",      # 0 > 0?  No → not taken
    "blez": "blez\tra",      # ra <= 0? No → not taken
    "bgez": "lui\tt6, 0xffff\n\tbgez\tt6",             # needs rs < 0; impossible with x0/ra only
}


def false_branch(mnemonic: str, label: str = "_exit") -> str | None:
    """
    Return a single-line RISC-V branch instruction guaranteed not to be taken,
    using x0 (always zero) and ra (always positive, never zero/negative).
    Returns None if the branch cannot be made guaranteed-false with x0/ra.
    """
    template = _BRANCH_FALSE_TEMPLATE.get(mnemonic.lower())
    if template is None:
        return None
    return f"{template}, {label}"
