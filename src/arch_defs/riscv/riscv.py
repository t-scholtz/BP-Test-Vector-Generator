"""
arch_defs/riscv/riscv.py

RISC-V implementation of SyntaxArch.
Stub — out_* methods are not yet implemented.
"""
from __future__ import annotations
from typing import Dict, List
from unicodedata import lookup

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
    
    def compress_cmp(self, cmps: List[int], branches: List[int], lookup: Dict[int, Instruction]) -> List[int]:
        unique_cmps = set()
        for branch in branches:
            regs = ','.join((lookup[branch].regs_read))
            if regs not in unique_cmps:
                unique_cmps.add(regs)
                cmps.append(branch)
        return  cmps

    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def out_jump(self, addr: int, lookup: Dict[int, Instruction], file:str) :
        jump = lookup[addr]
        target = jump.target
        print(f"out_jump: file {file} addr=0x{addr:x}, target=0x{target:x} | {jump}")
        if (target<20 or addr < 20 or abs(target - addr) <=self.word_size):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write(f"{jump.mnemonic} L1 #0x{addr:x}\n")
            f.write('nop\n')
            f.write('_exit:\n')
            f.write('ebreak\n')
            f.write('j _exit\n')
            pc = 16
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
  
    def out_branch(self, addr: int, lookup: Dict[int, Instruction], file:str):
        branch = lookup[addr]
        target = branch.target
        print(f"out_branch: file {file} addr=0x{addr:x}, target=0x{target:x} | {branch}")
        if (target<20 or addr < 20 or abs(target - addr) <=self.word_size):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write(f'j L1 #0x{target:x}\n')
            f.write('nop\n')
            f.write('_exit:\n')
            f.write('ebreak\n')
            f.write('j _exit\n')
            pc = 16
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc == addr):
                    f.write(f"L1:\n")
                    f.write(f"beq zero,zero,L2\n")
                    wait_target = False
                elif( pc == target):
                    f.write("L2:\n")
                    f.write("j _exit\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=self.word_size

#todo from here
    def out_cmp(self, addr: int, lookup: Dict[int, Instruction], file:str):
        with open(file, 'w') as f:
            #write setup
            f.write('''
.section .text
.globl _start

_start:
\tjal\tgetchar_uart
\tj\tmain

_exit:
\tebreak
\tj\t_exit
getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret
main:''')
            branch = lookup[addr]
            print(f"out_jump: file {file} addr=0x{addr:x}, {branch} | {branch.regs_read}")
 
            for reg in branch.regs_read:
                f.write("\n\t" + self.set_reg_to_input(reg))
            f.write(f"\n\t{branch.mnemonic} {','.join(branch.regs_read)} _exit\n")

    def out_code_block(self, block: List[int], lookup: Dict[int, Instruction], file:str):
        ops_def = set()
        ops_to_def = set()
        to_write: List[str] =[]
        start_line = block[0]

        if (start_line<20):
            return
        
        for line in block:
            inst = lookup[line]
            if inst.regs_written and inst.regs_written not in ops_def:
                ops_def.add(inst.regs_written)
                
            for reg in inst.regs_read:
                if reg not in ops_def:
                    ops_to_def.add(reg)
                    ops_def.add(reg)
           
        with open(file, "w") as f:

    def set_reg_to_input(self, reg: str) -> str:
        return f"mv\t{reg}, a0"

