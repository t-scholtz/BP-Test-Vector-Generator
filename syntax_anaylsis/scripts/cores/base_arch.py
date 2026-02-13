from abc import ABC, abstractmethod
from typing import Dict, List, Tuple, Optional
from dataclasses import dataclass


@dataclass
class Instruction:
    """Represents a single assembly instruction with all its components"""
    address: str
    encoding: str
    mnemonic: str
    operands: List[str]
    line: str
    raw_line: str
    
    def __repr__(self):
        return f"Instruction({self.address}: {self.mnemonic} {', '.join(self.operands)})"


@dataclass
class CodeBlock:
    """Represents a sequential block of instructions"""
    start_address: str
    end_address: str
    instructions: List[Instruction]
    
    def __repr__(self):
        return f"Block[{self.start_address}-{self.end_address}] ({len(self.instructions)} instr)"


@dataclass
class Jump:
    """Represents a jump/call instruction"""
    address: str
    instruction: Instruction
    target_address: Optional[str]
    jump_type: str  # 'call', 'jump', 'return', etc.
    
    def __repr__(self):
        return f"Jump({self.address}: {self.instruction.mnemonic} -> {self.target_address})"


@dataclass
class Conditional:
    """Represents a conditional branch instruction"""
    address: str
    instruction: Instruction
    target_address: Optional[str]
    condition_type: str  # 'eq', 'lt', 'gt', etc.
    
    def __repr__(self):
        return f"Conditional({self.address}: {self.instruction.mnemonic} -> {self.target_address})"


class BaseArch(ABC):
    """Abstract base class for architecture-specific decoders"""
    
    def __init__(self):
        self.jump_mnemonics = set()
        self.conditional_mnemonics = set()
        self.return_mnemonics = set()
        self._init_instruction_sets()
    
    @abstractmethod
    def _init_instruction_sets(self):
        """Initialize architecture-specific instruction sets"""
        pass
    
    @abstractmethod
    def parse_instruction(self, line: str) -> Optional[Instruction]:
        """Parse a single line of assembly into an Instruction object"""
        pass
    
    @abstractmethod
    def extract_target_address(self, instruction: Instruction) -> Optional[str]:
        """Extract the target address from a jump or branch instruction"""
        pass
    
    @abstractmethod
    def get_condition_type(self, instruction: Instruction) -> str:
        """Get the condition type from a conditional instruction"""
        pass

    @abstractmethod
    def set_reg_x(reg:str) -> str:
        "Sets a regisor to all X - relies on being inbetween get setup start and end points"
        pass

    @abstractmethod
    def get_setup_start() -> str:
        "Returns list of instructions which setup execution to mirror execution"
        pass

    @abstractmethod
    def get_setup_end() -> str:
        "Returns list of instructions which setup execution to mirror execution"
        pass

    @abstractmethod
    def get_io() -> str:
        "Returns program to test IO"
        pass
    
    def is_jump(self, instruction: Instruction) -> bool:
        """Check if instruction is a jump/call"""
        return instruction.mnemonic in self.jump_mnemonics
    
    def is_conditional(self, instruction: Instruction) -> bool:
        """Check if instruction is a conditional branch"""
        return instruction.mnemonic in self.conditional_mnemonics
    
    def is_return(self, instruction: Instruction) -> bool:
        """Check if instruction is a return"""
        return instruction.mnemonic in self.return_mnemonics
    
    def get_jump_type(self, instruction: Instruction) -> str:
        """Determine the type of jump"""
        if self.is_return(instruction):
            return 'return'
        elif 'call' in instruction.mnemonic or 'jal' in instruction.mnemonic:
            return 'call'
        else:
            return 'jump'