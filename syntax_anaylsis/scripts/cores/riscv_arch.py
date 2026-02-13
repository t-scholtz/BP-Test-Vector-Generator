import re
from typing import Optional, List
from .base_arch import BaseArch, Instruction


class RISCV(BaseArch):
    """RISC-V architecture decoder"""
    
    def _init_instruction_sets(self):
        """Initialize RISC-V specific instruction sets"""
        # Unconditional jumps and calls
        self.jump_mnemonics = {
            'jal',   # Jump and link
            'jalr',  # Jump and link register
            'j',     # Pseudo-instruction for unconditional jump
            'jr',    # Pseudo-instruction for jump register
            'call',  # Pseudo-instruction for function call
            'ret'    #return
        }
        
        # Conditional branches
        self.conditional_mnemonics = {
            'beq',   # Branch if equal
            'bne',   # Branch if not equal
            'blt',   # Branch if less than
            'bge',   # Branch if greater or equal
            'bltu',  # Branch if less than (unsigned)
            'bgeu',  # Branch if greater or equal (unsigned)
            'beqz',  # Branch if equal to zero
            'bnez',  # Branch if not equal to zero
            'bgez',  # Branch if greater or equal to zero
            'bltz'   # Branch if less or equal to zero
        }
        
        # Return instructions
        self.return_mnemonics = {
            'ret',   # Return (pseudo-instruction)
            'jr',    # Can be used as return
        }
    
    def parse_instruction(self, line: str) -> Optional[Instruction]:
        """
        Parse a RISC-V assembly line into an Instruction object
        Format: "  address:	encoding          	mnemonic	operands"
        Example: "  3c:	088000ef          	jal	c4 <getchar_uart>"
        """
        # Remove leading/trailing whitespace
        line = line.strip()
        
        # Skip empty lines and label-only lines
        if not line or not ':' in line:
            return None
        
        # Pattern to match RISC-V objdump format
        # Captures: address, encoding, mnemonic, and operands
        pattern = r'^\s*([0-9a-fA-F]+):\s+([0-9a-fA-F]+)\s+(\w+)\s*(.*)$'
        match = re.match(pattern, line)
        
        if not match:
            return None
        
        address = match.group(1)
        encoding = match.group(2)
        mnemonic = match.group(3)
        operands_str = match.group(4).strip()
        clean_line = match.group(3) + " " + match.group(4)
        
        # Parse operands (split by comma and clean up)
        operands = []
        if operands_str:
            # Split by comma but preserve things in angle brackets together
            parts = re.split(r',\s*', operands_str)
            for part in parts:
                if part:
                    operands.append(part.strip())
        
        return Instruction(
            address=address,
            encoding=encoding,
            mnemonic=mnemonic,
            operands=operands,
            line = clean_line,
            raw_line=line
        )
    
    def extract_target_address(self, instruction: Instruction) -> Optional[str]:
        """
        Extract the target address from a jump or branch instruction
        Examples:
        - "c4 <getchar_uart>" -> "c4"
        - "3c <benchmark_main+0x24>" -> "3c"
        - Just a register like "a0" -> None (indirect jump)
        """
        # Look for address in operands
        for operand in instruction.operands:
            # Match hex address (may have label in angle brackets)
            match = re.match(r'^([0-9a-fA-F]+)\s*(?:<.*>)?$', operand)
            if match:
                return match.group(1)
        
        return None
    
    def get_condition_type(self, instruction: Instruction) -> str:
        """Get the condition type from a conditional instruction"""
        condition_map = {
            'beq': 'equal',
            'bne': 'not_equal',
            'blt': 'less_than',
            'bge': 'greater_equal',
            'bltu': 'less_than_unsigned',
            'bgeu': 'greater_equal_unsigned',
            'beqz': 'equal zero',
            'bnez': 'not equal zero',
            'bgez': 'greater equal zero',
            'bltz': 'less equal zero'
        }
        return condition_map.get(instruction.mnemonic, 'unknown')
    
    def get_operand_details(self, instruction: Instruction) -> dict:
        """
        Extract detailed operand information for RISC-V instructions
        This is useful for understanding which registers and values are used
        """
        details = {
            'registers': [],
            'immediates': [],
            'memory_access': None,
            'target_address': None
        }
        
        for operand in instruction.operands:
            # Check for register
            if operand.startswith('x') or operand in ['zero', 'ra', 'sp', 'gp', 'tp', 
                                                        'a0', 'a1', 'a2', 'a3', 'a4', 'a5', 'a6', 'a7',
                                                        's0', 's1', 's2', 's3', 's4', 's5', 's6', 's7', 's8', 's9', 's10', 's11',
                                                        't0', 't1', 't2', 't3', 't4', 't5', 't6']:
                details['registers'].append(operand)
            
            # Check for memory access pattern: offset(register)
            mem_match = re.match(r'^(-?\d+)\((\w+)\)$', operand)
            if mem_match:
                offset = mem_match.group(1)
                base_reg = mem_match.group(2)
                details['memory_access'] = {
                    'offset': offset,
                    'base_register': base_reg
                }
                details['registers'].append(base_reg)
            
            # Check for immediate value (standalone number)
            if re.match(r'^-?\d+$', operand):
                details['immediates'].append(operand)
            
            # Check for target address
            addr_match = re.match(r'^([0-9a-fA-F]+)', operand)
            if addr_match:
                details['target_address'] = addr_match.group(1)
        
        return details
    
    def set_reg_x(self, reg:str) -> str:


        return f"mv\t{reg},a0"

    def get_setup_start(self) -> str:
        return '''
.section .text
.globl _start

_start:
lui	sp,0x60
jal getchar_uart
jal main
j _exit

getchar_uart:
lui	a5,0x40000
lw	a0,0(a5) 
ret

_exit:
ebreak
j	_exit

main:
sw ra, 0(sp)
'''
    def get_setup_end(self) -> str:
        return'''
lui	sp,0x60
lw ra, 0(sp)
ret
'''

    def get_io(self) -> str:
        return'''
.section .text
.globl _start

_start:
jal getchar_uart
jal putchar_uart
nop
j	 _exit

_exit:
ebreak
j	 _exit

getchar_uart:
lui	a5,0x40000
lw	a0,0(a5) 
ret

putchar_uart:
lui	a5,0x40000
sw	a0,4(a5) 
ret

'''

    def get_ret(self) -> str:
        return'''
.section .text
.globl _start

_start:
jal getchar_uart
mv ra, a0
jalr x0, ra, 0
j _exit

_exit:
ebreak
j _exit

getchar_uart:
lui	a5,0x40000
lw	a0,0(a5) 
ret

putchar_uart:
lui	a5,0x40000
sw	a0,4(a5) 
ret

'''


    def get_lwsw(self) -> str:
        return'''
.section .text
.globl _start

_start:
lui	sp,0x60
jal getchar_uart
sw a0, -4(sp)
lw a0, -4(sp)
mv sp, a0
li sp, 0x7fffc
sw a0, 0(sp)
lw a0, 0(sp)
li sp, 0x00000
sw a0, 0(sp)
lw a0, 0(sp)
li a1, 0x60
sw a0, 0(a1)
lw a0, 0(a1)
sw a0, 2047(a1)
lw a0, 2047(a1)
li a1, 0x2000
sw a0, -2048(a1)
lw a0, -2048(a1)
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
j _exit

_exit:
ebreak
j _exit

getchar_uart:
lui	a5,0x40000
lw	a0,0(a5) 
ret

'''