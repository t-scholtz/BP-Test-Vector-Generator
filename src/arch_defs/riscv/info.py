# ---------------------------------------------------------------------------
# RISC-V register classification helpers
# ---------------------------------------------------------------------------
# Mnemonics where ALL register operands are sources (no register destination)
_RISCV_ALL_SRC: frozenset[str] = frozenset({
    # Stores
    "sb", "sh", "sw", "sd",
    # Branches
    "beq", "bne", "blt", "bge", "bltu", "bgeu",
    "beqz", "bnez", "blez", "bgez", "bltz", "bgtz",
    "bgt", "ble", "bgtu", "bleu",
    # Jumps with no link register (pure control-flow)
    "jr",
    # Comparison-only (result goes to flags, not a register in the listing)
})

# Mnemonics with no useful register operands to track
_RISCV_NO_REGS: frozenset[str] = frozenset({
    "nop", "fence", "fence.i", "ecall", "ebreak",
})


def _riscv_regs_from_operands(
    mnemonic: str, operands: list, reg_name_fn
) -> tuple[list[str], list[str]]:
    """
    Derive (regs_read, regs_write) from the Capstone operand list for a
    single RISC-V instruction.

    Convention for most instructions:
      operand[0] = destination register (written)
      operand[1..] = source registers (read)

    Exceptions handled:
      - Stores / branches / jr : all register operands are sources
      - ret / j / call / tail  : implicit PC manipulation, no listed regs
    """
    mnem = mnemonic.lower()

    if mnem in _RISCV_NO_REGS:
        return [], []

    reg_ops: list[str] = []
    for op in operands:
        if op.type == capstone.CS_OP_REG:
            name = reg_name_fn(op.reg)
            if name and name != "zero":   # zero is architecturally constant
                reg_ops.append(name)

    if not reg_ops:
        return [], []

    if mnem in _RISCV_ALL_SRC:
        return reg_ops, []

    # Default: first register is destination, rest are sources
    dst = [reg_ops[0]]
    src = reg_ops[1:]
    return src, dst


