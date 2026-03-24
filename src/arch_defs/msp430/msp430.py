"""
arch_defs/msp430/msp430.py

MSP430 implementation of SyntaxArch.
Stub — out_* methods are not yet implemented.
"""
from __future__ import annotations

from arch_defs.base.base import SyntaxArch


class MSP430SyntaxGen(SyntaxArch):
    """
    MSP430 mutant / test-vector generation.

    Properties and out_* methods mirror the old MSP430Arch code-gen in
    asm_parser(old)/msp430.py and will be ported here incrementally.
    """

    @property
    def word_size(self) -> int:
        return 2

    @property
    def setup_start_len(self) -> int:
        return int("401c", 16)


    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def out_jump(addr: int, lookup: Dict[int, Instruction],  file:str) -> str :
        pass

    def out_branch(self, insn, lookup: dict, end_addr: int, out_dir: str, name: str) -> None:
        # TODO: port from asm_parser(old)/msp430.py MSP430Arch.out_branch
        pass

    def out_cmp(self, insn, lookup: dict, end_addr: int, out_dir: str, name: str) -> None:
        # TODO: port from asm_parser(old)/msp430.py MSP430Arch.out_cmp
        pass

    def out_code_block(self, block: list, lookup: dict, end_addr: int, out_dir: str, name: str) -> None:
        # TODO: port from asm_parser(old)/msp430.py MSP430Arch.out_code_block
        pass

    def set_reg_to_input(self, reg: str) -> str:
        # TODO: return f"\tmov r13, {reg}"
        return ""
