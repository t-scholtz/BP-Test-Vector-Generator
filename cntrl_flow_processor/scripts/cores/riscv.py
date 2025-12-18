"""
cores/riscv.py - RISC-V architecture configuration
"""
from .base import ArchitectureBase
from typing import Set, Dict, Optional, Pattern, List

# This class EXTENDS (inherits from) ArchitectureBase
# It must implement all @abstractmethod properties from the base class
class RISCVArchitecture(ArchitectureBase):
    
    @property
    def name(self) -> str:
        return "riscv"
    
    @property
    def true_branch(self) -> str:
        """returns true barch with desination"""
        return "beq  x0,x0,"

    @property
    def false_branch(self) -> str:
        """returns false barch with desination"""
        return "bne  x0,x0,"

    @property
    def tramp_jmp(self) -> str:
        """returns jmp to trampoline thing"""
        return "j path_cntrl"
    
    @property
    def register_list(self) -> set:
        return {
            "x0",  "x1",  "x2",  "x3",  "x4",  "x5",  "x6",  "x7",
            "x8",  "x9",  "x10", "x11", "x12", "x13", "x14", "x15",
            "x16", "x17", "x18", "x19", "x20", "x21", "x22", "x23",
            "x24", "x25", "x26", "x27", "x28", "x29", "x30", "x31",
            "zero", "ra", "sp", "gp", "tp",
            "t0", "t1", "t2", "s0", "s1",
            "a0", "a1", "a2", "a3", "a4", "a5", "a6", "a7",
            "s2", "s3", "s4", "s5", "s6", "s7", "s8", "s9", "s10", "s11",
            "t3", "t4", "t5", "t6"
        }
    
    @property
    def branch_instructions(self) -> set:
        return {
            'beq', 'beqz', 'bne', 'bnez', 'blt', 'bltu', 'bltz', 
            'bgt', 'bgtu', 'bgtz', 'ble', 'bleu', 'blez', 'bge', 'bgeu', 'bgez'
        }
    
    @property
    def jump_instructions(self) -> set:
        return {'j', 'jal', 'jr', 'jalr', 'ret'}
    
    @property
    def format_identifiers(self) -> list:
        return ['riscv', 'elf32-littleriscv', 'elf64-littleriscv', 'elf32-bigriscv']
    
    @property
    def get_branch_setup(self) -> str:
        """Setup code for testing branches"""
        return """
.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal getchar_uart
"""
    
    @property
    def get_branch_end(self) -> str:
        """End code for after branch test"""
        return """
	j _exit

_exit:
	ebreak
	j _exit+0x4

getchar_uart:
	addi sp,sp,-16
	sw s0,12(sp)
	addi s0,sp,16
	lui a5,0x40000
	lw a5,0(a5) # 40000000 <IO_BASE>
	mv a0,a5
	lw s0,12(sp)
	addi sp,sp,16
	ret
"""
    
    @property
    def get_pathcode(self) -> str:
        """Trampoline code used for forcing branches"""
        return """
    
.section .inj, "ax"     # executable, alloc
.global path_cntrl
path_cntrl:
    addi  sp, sp, -16       # allocate stack frame (multiple of 4)
    sw    ra, 12(sp)        # save return address (if needed)
    sw    t1, 8(sp)
    sw    t2, 4(sp)

    la    t1, counter       # t1 <- address of counter
    lw    t0, 0(t1)         # t0 <- counter
    addi  t2, t0, 1         # t0 <- t0 + 1
    sw    t2, 0(t1)         # store updated counter back

    slli  t0, t0, 2         # index * 4 (word size)
    la    t1, jump_table    # base address of table
    add   t1, t1, t0        # t1 <- &jump_table[index]
    lw    t0, 0(t1)         # t0 <- target_address (t0 now holds the jump target)

    lw    t2, 4(sp)
    lw    t1, 8(sp)
    lw    ra, 12(sp)

    addi  sp, sp, 16        # deallocate stack frame
    jalr  x0, 0(t0)

.section .inj_path, "aw"      # make data allocatable, writable (may need exec+write for some setups)
counter:
    .word 0x00000000

jump_table:
"""

    def format_branch_code(self, branch: str, data: List[str]) -> str:
        out = f"\tmv {data[1]}, a0\n"
        if len(data)> 2:
            out += f"\tmv {data[2]}, a0\n"
        out +=f"\t.word 0x{branch}\n"
        return out