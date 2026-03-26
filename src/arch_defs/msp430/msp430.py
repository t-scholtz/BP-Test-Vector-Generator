"""
arch_defs/msp430/msp430.py

MSP430 implementation of SyntaxArch.
Stub — out_* methods are not yet implemented.
"""
from __future__ import annotations
from ast import Dict, List

from arch_defs.base.base import SyntaxArch
from arch_defs.riscv.info import mem_ops
from data_classes.instruction import Instruction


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
    
    @property
    def cond_setup(self) -> str:
        return {
            # [Force jump TAKEN, Force jump NOT TAKEN]
            'jeq': ['cmp r3, r3', 'cmp r0, r3'],   # Z=1: r3==r3 always equal       | Z=0: r0!=r3
            'jz':  ['cmp r3, r3', 'cmp r0, r3'],   # Z=1: same as jeq               | Z=0: same as jne
            'jne': ['cmp r0, r3', 'cmp r3, r3'],   # Z=0: r0 != r3                  | Z=1: r3==r3
            'jnz': ['cmp r0, r3', 'cmp r3, r3'],   # Z=0: same as jne               | Z=1: same as jeq
            'jnc': ['BIC #1,SR', 'BIS #1,SR'],   # C=0: r3(0) - r0, no borrow     | C=1: r0 - r3, borrow set
            'jlo': ['BIC #1,SR', 'BIS #1,SR'],   # C=0: same as jnc               | C=1: same as jc
            'jc':  ['BIS #1,SR', 'BIC #1,SR'],   # C=1: r3(0) - r0, borrow set    | C=0: r0(PC) - r3(0), no borrow
            'jhs': ['BIS #1,SR', 'BIC #1,SR'],   # C=1: same as jc                | C=0: same as jnc
            'jn':  ['cmp r0, r3', 'cmp r3, r3'],   # N=1: r0 - r3 sets negative     | N=0: r3==r3, result 0
            'jge': ['cmp r3, r0', 'cmp r0, r3'],   # N=V=0: r3(0)-r0, no overflow   | N^V=1: r0-r3 sets N
            'jl':  ['cmp r0, r3', 'cmp r3, r0'],   # N^V=1: r0-r3 sets N            | N=V=0: r3(0)-r0 clear
        }


    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def out_jump(self, addr: int, lookup: Dict[int, Instruction], file:str):
        jump = lookup[addr]
        target = jump.target
        print(f"out_jump: file {file} addr=0x{addr:x}, target=0x{target:x} | {jump}")
        if (target<26 or addr < 26 or abs(target - addr) <=self.word_size):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write("mov	#10752,	r1 ;#Set SP\n")
            f.write(f"jmp L1 ;#0x{target:x}\n")
            f.write(f"nop\n")
            f.write('_exit:\n')
            f.write('jmp _exit\n')
            pc = int('401a',16)
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc == addr):
                    f.write("L1:\n")
                    f.write(f"call #L2 ;#0x{target:x}\n")
                    f.write("jmp _exit\n")
                    pc+=self.word_size*2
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
        if (target<int('401a',16) or addr < int('401a',16) or abs(target - addr) <=self.word_size):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write("mov	#10752,	r1 ;#Set SP\n")
            #false branch
            f.write(f"{self.cond_setup[branch.mnemonic][1]}\n")
            f.write(f"{branch.mnemonic} _exit;#{target:x}\n")
            f.write(f"jmp L1 ;#0x{addr:x}\n")
            f.write(f"nop\n")
            f.write('_exit:\n')
            f.write('jmp _exit\n')
            
            pc = int('401e',16)
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc >= addr -2 and wait_target ):
                    f.write("L1:\n")
                    #set up true cond
                    f.write(f"{self.cond_setup[branch.mnemonic][0]}\n")
                    #write jump
                    f.write(f"{branch.mnemonic} L2;#{target:x}\n")
                    wait_target = False
                    pc+=self.word_size
                elif( pc >= target and wait_dest):
                    f.write("L2:\n")
                    f.write("jmp _exit\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=self.word_size

    def out_cmp(self, addr: int, lookup: Dict[int, Instruction], file:str):
        cmp = lookup[addr]
        print(f"out_cmp: file {file} addr=0x{addr:x}, {cmp} | {cmp.regs_read}")
        with open(file, 'w') as f:
            #write setup
            f.write("""
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    jmp main
    nop
_exit:
    jmp	_exit  
    nop
getchar_uart:
    .byte 0x1c, 0x42, 0x02, 0x00  ;#mov	&0x0002,r12	;0x0002
	.byte 0x1d, 0x42, 0x04, 0x00  ;#mov	&0x0004,r13	;0x0004
	.byte 0x30, 0x41 ;# ret	
""")
            f.write(f"\nmain:")
            for reg in cmp.regs_read:
                f.write("\n\t" + self.set_reg_to_input(reg))
            f.write(f"\n\tcmp {','.join(cmp.regs_read)}\n")

            f.write(f"\tjmp _exit\n")
            f.write(f"\nop\n")

    def out_code_block(self, block: List[int], lookup: Dict[int, Instruction], file:str):
        ops_to_def = set()
        to_write: List[str] =[]
        start_line = block[0]
        pc = int('401e',16)

        if start_line < pc: 
            return
        
        for line in block:
            inst = lookup[line]
            for reg in inst.regs_read:
                ops_to_def.add(reg)

        with open(file, 'w') as f:
            #write setup
            f.write('''
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    jmp main
    nop
_exit:
    jmp	_exit  
    nop''')
            
            while(pc < start_line):
                pc+=self.word_size
                f.write("\tnop\n")
            f.write("codeblock:\n")
            #Copy code
            for instr in to_write:
                f.write(instr+"\n")

            #write return + setup
            f.write(f"\n\tjmp _exit")
            f.write(f"\n\tnop")
            f.write(f"\n\tmain")
            

            f.write(self.setup_end)
            for operand in ops_to_def:
                f.write(self.set_reg_to_input(operand)+"\n")
            
            f.write(f"\tjmp codeblock\n")
            f.write(f"\nop\n")
            
    def out_coverage(self, out_dir: str):
        io_file = os.path.join(out_dir, f"write.s")
        with open(io_file, "w") as f:
            f.write(self.io_test)
        io_file = os.path.join(out_dir, f"mem.s")
        with open(io_file, "w") as f:
            f.write(self.mem_test)

    def set_reg_to_input(self, reg: str) -> str:
        return f"\tmov r13, {reg}"
