"""
cores/msp430.py - msp430 base architecture configuration
"""
from .base import ArchitectureBase
import re
from typing import Set, Dict, Optional, Pattern, List
# This class EXTENDS (inherits from) ArchitectureBase
# It must implement all @abstractmethod properties from the base class
class MSP430Architecture(ArchitectureBase):
    
    @property
    def name(self) -> str:
        return "msp430"
    
    @property
    def true_branch(self) -> str:
        """returns true barch with desination"""
        return "jmp "

    @property
    def false_branch(self) -> str:
        """returns false barch with desination"""
        return "nop #"

    @property
    def tramp_jmp(self) -> str:
        """returns jmp to trampoline thing"""
        return "TODO NOT WORK RN!!"

    @property
    def word_size(size) -> int:
        return 2
    
    @property
    def register_list(self) -> set:
        return {
            "r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7",
            "r8", "r9", "r10", "r11", "r12", "r13", "r14", "r15",
            "PC", "SP" #Don't think this is ever used       
            }
    
    @property
    def branch_instructions(self) -> set:
        return { 'jc', 'jlo', 'jnc', 'jhc', 'jz', 'jeq', 'jnz', 'jne', 'jn', 'jge', 'jl' }
    
    @property
    def jump_instructions(self) -> set:
        return {'jmp'}
    
    @property
    def format_identifiers(self) -> list:
        return ['msp430', 'elf32-msp430']
    
    @property
    def label_pattern(self) -> Pattern:
        """Regex pattern for labels"""
        return re.compile(r'^([0-9a-f]+)\s+<(?!\.L)(.+?)>:$')
    
    @property
    def insn_pattern(self):
        return None
    
    @property
    def instruction_pattern(self) -> Pattern:
        """Regex pattern for regular instructions"""
        return re.compile(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s)+)\s*([a-z][a-z0-9\.]*)\s*(.*)$')
    
    @property
    def get_pc_trace_id(self) -> str:
        """Trace PC counter line name"""
        return "r0"

    @property
    def get_branch_setup(self) -> str:
        """Setup code for testing branches"""
        return """
.section .init

.globl _start
.section .text,"ax"
_start:
    mov.b	#2,	r12	
    mov	2(r12),	r13	
    mov	@r12,	r12	
    cmp r12,r13
"""
    
    @property
    def get_branch_end(self) -> str:
        """End code for after branch test"""
        return """
_exit_loop:
    jmp     _exit_loop          /* Infinite loop */		
"""
    
    @property
    def get_pathcode(self) -> str:
        """Trampoline code used for forcing branches"""
        return """
        TO DO DOES NOTE WORK :(
    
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
        bytes= ", ".join(f"0x{x}" for x in branch.split())
        out = f"\t.byte {bytes}  /* Branch intruction to be run */\n"
        return out
    

    def should_convert_to_data(self, section_name: str, mnemonic: str) -> bool:
        """
        Determine if an instruction in a given section should be treated as data.
        Override for architecture-specific logic.
        """

        edge_case = {"mov", "add", "sub", "mova"}

        return "rodata" in section_name or mnemonic in edge_case