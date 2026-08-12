"""
arch_defs/riscv/riscv.py

RISC-V implementation of SyntaxArch.
Stub — out_* methods are not yet implemented.
"""
from __future__ import annotations
from typing import Dict, List
from unicodedata import lookup
import os

from arch_defs.base.base import SyntaxArch
from arch_defs.riscv.info import mem_ops, false_branch
from data_classes.instruction import Instruction


class RISCVSyntaxGen(SyntaxArch):
    """
    RISC-V mutant / test-vector generation.

    Properties and out_* methods mirror the old RISCVArch code-gen in
    asm_parser(old)/riscv.py and will be ported here incrementally.
    """
    @property
    def name(self) -> str:
        return "riscv"

    @property
    def word_size(self) -> int:
        return 4

    @property
    def setup_start_len(self) -> int:
        return 5 * 4   # 5 instructions × 4 bytes
    
    @property
    def pc_trace_id(self) -> str:
        """Trace PC counter line name"""
        return "PC"
    
    @property
    def branch_size(self) -> int:
        return 4

    def compress_cmp(self, cmps: List[int], branches: List[int], lookup: Dict[int, Instruction]) -> List[int]:
        unique_cmps = set()
        for branch in branches:
            regs = f"{lookup[branch].mnemonic}{','.join((lookup[branch].regs_read))}"
            if regs not in unique_cmps:
                unique_cmps.add(regs)
                cmps.append(branch)
        return  cmps
    
    def control_compress(self, cmps: List[int], branches: List[int]  ) -> List[int]:
        return  branches


    def inst_to_string(self, inst: Instruction) -> str:
        comment = f"{inst.mnemonic}  {inst.op_str}".rstrip()
        val = int.from_bytes(inst.raw_bytes, "little")
        return(f".word  0x{val:08x}  # {comment}")
    
    
    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def set_true_branch(self,branch: Instruction) -> str :
        comment = f"{branch.mnemonic}  {branch.op_str}".rstrip()
        return f'j 0x{branch.target:x} #Always True {comment}'
    
    def set_false_branch(self,branch: Instruction ) -> str :
        comment = f"{branch.mnemonic}  {branch.op_str}".rstrip()
        return f'nop #Always false {comment}'

    def set_tramp_jump(self):
        return 'j path_cntrl #Trampoline Jump'

    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def out_jump(self, addr: int, lookup: Dict[int, Instruction], file:str) :
        jump = lookup[addr]
        target = jump.target
        if target is None:
            print(f"Error: Jump has no target - {file} addr=0x{addr:x}, target=None | {jump}")
            exit(1)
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
            
            for reg in branch.regs_read:
                f.write("\n\t" + self.set_reg_to_input(reg))
            f.write(f"\n\t{branch.mnemonic} {','.join(branch.regs_read)}, _exit\n")
            f.write("\tj\t_exit")
            f.write("\n\tnop")
            f.write("\n\tnop\n")

    def out_code_block(self, block: List[int], lookup: Dict[int, Instruction], file:str):
        ops_def = set()
        ops_to_def = set()
        start_line = block[0]
        mem_ops_set = mem_ops()

        if (start_line<20):
            return
        
        for line in block:
            inst = lookup[line]
            for reg in inst.regs_read:
                ops_to_def.add(reg)
           
        with open(file, "w") as f:
            f.write('''
.section .text
.globl _start

_start:
\tjal\tgetchar_uart
\tj\tmain
_exit:
\tebreak
\tj\t_exit
''')        
            pc = 16
            while( pc <start_line):
                f.write("\n\tnop")
                pc += self.word_size
            f.write("\nL1:")
            for line in block:
                inst = lookup[line]
                if inst.mnemonic in mem_ops_set:
                    f.write(f"\n\t{inst.mnemonic}  {inst.op_str.split('(')[0]}{"(t6)"}")
                elif inst.itype == "branch":
                    f.write(f"\n\t{false_branch(inst.mnemonic,'_exit')}")
                else:
                    f.write(f"\n\t{self.inst_to_string(inst)}")
            f.write("\n\tj _exit")
            f.write("\nmain:")
            for reg in ops_to_def:
                f.write("\n\t" + self.set_reg_to_input(reg))
            f.write("\n\tlui	t6,0x50")
            f.write("\n\tj L1")
            f.write('''
getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret\n''')
            
    def out_coverage(self, out_dir: str):
        io_file = os.path.join(out_dir, f"write.s")
        with open(io_file, "w") as f:
            f.write(self.io_test)
        io_file = os.path.join(out_dir, f"mem.s")
        with open(io_file, "w") as f:
            f.write(self.mem_test)
        self.out_start(out_dir)

    @property
    def start_test(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tlui\tsp,0x60
\tnop
_exit:
\tebreak
\tj\t_exit
"""

    @property
    def io_test(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tjal\tgetchar_uart
\tjal\tputchar_uart
\tnop
\tj\t_exit

_exit:
\tebreak
\tj\t_exit

getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret

putchar_uart:
\tlui\ta5,0x40000
\tsw\ta0,4(a5)
\tret\n
"""

    @property
    def mem_test(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tlui\tsp,0x60
\tjal\tgetchar_uart
\tsw\ta0, -4(sp)
\tlw\ta0, -4(sp)
\tmv\tsp, a0
\tli\tsp, 0x7fffc
\tsw\ta0, 0(sp)
\tlw\ta0, 0(sp)
\tli\tsp, 0x00000
\tsw\ta0, 0(sp)
\tlw\ta0, 0(sp)
\tli\ta1, 0x600
\tjal\tgetchar_uart
\tsw\ta0, 2044(a1)
\tlw\ta0, 2044(a1)
\tli\ta1, 0x2000
\tsw\ta0, -2048(a1)
\tlw\ta0, -2048(a1)
\tlui\tsp,0x60
\tli\tra,0x0
\tsw\tra, 0-4(sp)
\tlw\tra, 0-4(sp)
\tjal\tgetchar_uart
\tmv\tra, a0
\tsw\tra, 0-8(sp)
\tlw\tra, 0-8(sp)
\tmv\tsp, a0
\tnop
\tj\t_exit

_exit:
\tebreak
\tj\t_exit

getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret
"""

    def set_reg_to_input(self, reg: str) -> str:
        return f"mv\t{reg}, a0"

    @property
    def setup_tramp(self) -> str:
        return """\
.section .inj, "ax"     # executable, alloc
.global path_cntrl
path_cntrl:
addi  sp, sp, -12       # allocate stack frame (multiple of 4)
    sw    s1, 8(sp)
    sw    s2, 4(sp)

    la    s1, counter       # t1 <- address of counter
    lw    t6, 0(s1)         # t6 <- counter
    addi  s2, t6, 1         # t6 <- t6 + 1
    sw    s2, 0(s1)         # store updated counter back

    add   s2, t6, t6
    add   t6, s2, s2
    la    s1, jump_table    # base address of table
    add   s1, s1, t6        # t1 <- &jump_table[index]
    lw    t6, 0(s1)         # t6 <- target_address (t6 now holds the jump target)

    lw    s2, 4(sp)
    lw    s1, 8(sp)

    addi  sp, sp, 12        # deallocate stack frame
    jalr  x0, 0(t6)

    .section .inj_path, "aw"      # make data allocatable, writable (may need exec+write for some setups)
counter:
    .word 0x00000000

jump_table:
"""
    def format_tramp_jump(self, addr:int) -> str:
        return f".word  0x{addr:08x}"

    @property
    def end_tramp(self) -> str:
        return """"""
