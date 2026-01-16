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
        return "jmp path_cntrl"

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
        return re.compile(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s)+)\s*([\t][a-z0-9\.]*)\s*(.*)$')
    
    @property
    def get_pc_trace_id(self) -> str:
        """Trace PC counter line name"""
        return "r0"

    @property
    def data_only_pattern(self) -> Pattern:
        """Regex pattern for lines with only address and hex bytes (no mnemonic)"""
        return re.compile(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s)+)\s*$')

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
.section .inj, "ax"     ; executable, allocatable
.global path_cntrl
path_cntrl:
    push r4                 ; save r4 (t1 equivalent)
    push r5                 ; save r5 (t2 equivalent)
    mov.w #counter, r4      ; r4 <- address of counter
    mov.w @r4, r6           ; r6 <- load counter value
    mov.w r6, r5            ; copy value of r6 to r5
    add.w #1, r6            ; r6 <- r6 + 1
    mov.w r6, 0(r4)         ; store updated counter back
    rla.w r5                ; shift left by 1 (index * 2 for 16-bit addresses)
    mov.w #jump_table, r4   ; r4 <- base address of jump_table
    add.w r5, r4            ; r4 <- &jump_table[index]
    mov.w @r4, r6           ; r6 <- target_address
    pop r5                  ; restore r5
    pop r4                  ; restore r4
    br r6                   ; jump to target address

jump_table:
"""

    @property
    def get_fileEnd(self) -> str:
        return """
.section .bss
counter:
    .word 0x0000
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

        # edge_case = {"mov", "add", "sub", "mova", "mov.b", "add.b", "cmp.b", "cmp", "call", "and.b"}

        # return "rodata" in section_name or mnemonic in edge_case
        return not mnemonic in { 'jc', 'jlo', 'jnc', 'jhc', 'jz', 'jeq', 'jnz', 'jne', 'jn', 'jge', 'jl', 'jmp' }
    
    def process_branch_operands(self, mnemonic: str, operands: str, hex_code: str, 
                                branch_list: Dict[str, list]) -> tuple[str, str]:
        """
        Process branch/jump instruction operands and update branch_list.
        Returns: (processed_operands, destination_string)
        """
        operand_bits, dest = (operands.split(";"))
        processed_operands = operand_bits.strip()

        match = re.search(r'0x[0-9a-fA-F]+', dest)
        if match:
            dest = match.group().replace("0x", "")
        else:
            print(f"Could not find destination in operand: {dest}")
        # Add to branch list if needed
        if mnemonic in self.branch_instructions:
            if hex_code not in branch_list:
                if len(operand_bits) > 2:
                    branch_list[hex_code] = [mnemonic, operand_bits[0], operand_bits[1]]
                else:
                    branch_list[hex_code] = [mnemonic, operand_bits[0]]
        return processed_operands, dest