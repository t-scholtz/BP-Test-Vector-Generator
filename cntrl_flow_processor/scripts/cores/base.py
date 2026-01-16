"""
cores/base.py - Base architecture definition {defualt cases are based on RISV}
"""
from abc import ABC, abstractmethod
from typing import Set, Dict, Optional, Pattern, List
import re

class ArchitectureBase(ABC):
    """Base class for architecture-specific configurations"""
    
    @property
    @abstractmethod
    def name(self) -> str:
        """Architecture name"""
        pass

    
    @property
    @abstractmethod
    def register_list(self) -> Set[str]:
        """Set of valid register names"""
        pass
    
    @property
    @abstractmethod
    def branch_instructions(self) -> Set[str]:
        """Set of branch instruction mnemonics"""
        pass
    
    @property
    @abstractmethod
    def jump_instructions(self) -> Set[str]:
        """Set of jump instruction mnemonics"""
        pass
    
    @property
    @abstractmethod
    def format_identifiers(self) -> list[str]:
        """List of strings that identify this arch in 'file format' line"""
        pass

    @property
    @abstractmethod
    def true_branch(self) -> str:
        """returns true barch with desination"""
        pass

    @property
    @abstractmethod
    def false_branch(self) -> str:
        """returns false barch with desination"""
        pass

    @property
    @abstractmethod
    def tramp_jmp(self) -> str:
        """returns jmp to trampoline thing"""
        pass

    @property
    def word_size(size) -> int:
        return 4
    
    @property
    def directive_pattern(self) -> Pattern:
        """Regex pattern for directives (.word, .byte, etc.)"""
        return re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\s+(\.(?:[a-z]+))\s*(.*)')
    
    @property
    def insn_pattern(self) -> Optional[Pattern]:
        """Regex pattern for .insn directives (if architecture uses them)"""
        return re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\s+(\.insn)\s+(\d+),\s*(.*)$')
    
    @property
    def instruction_pattern(self) -> Pattern:
        """Regex pattern for regular instructions"""
        return re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f]+)\s+([a-z][a-z0-9\.]*)\s*(.*)$')

    @property
    def data_only_pattern(self) -> Pattern:
        """Regex pattern for lines with only address and hex bytes (no mnemonic)"""
        return re.compile(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{2}\s)+)\s*')


    @property
    def label_pattern(self) -> Pattern:
        """Regex pattern for labels"""
        return re.compile(r'^([0-9a-f]+)\s+<(.+?)>:$')
    
    @property
    def target_pattern(self) -> Pattern:
        """Regex pattern for extracting target labels from operands"""
        return re.compile(r'<([^>]+)>')
    
    @property
    def get_branch_setup(self) -> str:
        """Setup code for testing branches"""
        return ""
    
    @property
    def get_branch_end(self) -> str:
        """End code for after branch test"""
        return ""
    
    @property
    def get_pathcode(self) -> str:
        """Trampoline code used for forcing branches"""
        return ""
    

    @property
    def get_fileEnd(self) -> str:
        return ""
    
    @property
    def get_pc_trace_id(self) -> str:
        """Trace PC counter line name"""
        return "PC"
    
    def should_convert_to_data(self, section_name: str, mnemonic: str) -> bool:
        """
        Determine if an instruction in a given section should be treated as data.
        Override for architecture-specific logic.
        """
        return "rodata" in section_name
    
    def parse_insn_directive(self, hex_code: str, size: str, operands: str) -> tuple[str, str]:
        """
        Parse .insn directive and return (mnemonic, operands) for assembly.
        Override for architecture-specific handling.
        """
        if size == '2':
            return '.half', f"0x{hex_code}"
        elif size == '4':
            return '.word', f"0x{hex_code}"
        elif size == '8':
            # Default: split into two .word directives
            return '.word', f"0x{hex_code[:7]}\n\t.word 0x{hex_code[9:]}"
        else:
            return '.insn', f"{size}, {operands}"
    
    def process_branch_operands(self, mnemonic: str, operands: str, hex_code: str, 
                                branch_list: Dict[str, list]) -> tuple[str, str]:
        """
        Process branch/jump instruction operands and update branch_list.
        Returns: (processed_operands, destination_string)
        """
        operand_bits = operands.split(",")
        dest = ""
        
        label_match = self.target_pattern.search(operand_bits[-1])
        if label_match:
            dest = operand_bits.pop()
            dest = dest[0:dest.find('<')]
            operand_bits.append(label_match.group(1))
        
        processed_operands = ",".join(operand_bits)
        
        # Add to branch list if needed
        if mnemonic in self.branch_instructions:
            if hex_code not in branch_list:
                if len(operand_bits) > 2:
                    branch_list[hex_code] = [mnemonic, operand_bits[0], operand_bits[1]]
                else:
                    branch_list[hex_code] = [mnemonic, operand_bits[0]]
        return processed_operands, dest
    

    def format_branch_code(self, branch: str, data: List[str]) -> str:
        return ""