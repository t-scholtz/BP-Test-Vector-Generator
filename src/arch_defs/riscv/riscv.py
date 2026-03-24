"""
arch_defs/riscv/riscv.py

RISC-V implementation of SyntaxArch.
Stub — out_* methods are not yet implemented.
"""
from __future__ import annotations

from arch_defs.base.base import SyntaxArch
from data_classes.instruction import Instruction


class RISCVSyntaxGen(SyntaxArch):
    """
    RISC-V mutant / test-vector generation.

    Properties and out_* methods mirror the old RISCVArch code-gen in
    asm_parser(old)/riscv.py and will be ported here incrementally.
    """

    @property
    def word_size(self) -> int:
        return 4

    @property
    def setup_start_len(self) -> int:
        return 5 * 4   # 5 instructions × 4 bytes

    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def out_jump(self, addr: int, lookup: Dict[int, Instruction], file:str) -> str :
        jump = lookup[addr]
        target = jump.target
        if (target<20 or addr < 20):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write(f"{jump.mnemonic} L1 #0x{addr:x}\n")
            f.write('_exit:\n')
            f.write('ebreak\n')
            f.write('j 0x14\n')
            pc = 12
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc == addr):
                    f.write("L1:\n")
                    f.write(f"jal L2 #0x{target:x}\n")
                    f.write("j _exit\n")
                    pc+=self.word_size
                    wait_target = False
                elif( pc == target):
                    f.write("L2:\n")
                    f.write("ret\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=self.word_size
        pass

    def out_branch(self, insn, lookup: dict, end_addr: int, out_dir: str, name: str) -> None:
        # TODO: port from asm_parser(old)/riscv.py RISCVArch.out_branch
        pass

    def out_cmp(self, insn, lookup: dict, end_addr: int, out_dir: str, name: str) -> None:
        # TODO: RISC-V branches encode the compare; cmp == branch here
        pass

    def out_code_block(self, block: list, lookup: dict, end_addr: int, out_dir: str, name: str) -> None:
        # TODO: port from asm_parser(old)/riscv.py RISCVArch.out_code_block
        pass

    def set_reg_to_input(self, reg: str) -> str:
        # TODO: return f"mv\t{reg}, a0"
        return ""

