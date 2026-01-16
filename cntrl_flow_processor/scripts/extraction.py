"""
Enhanced Architecture-Agnostic Disassembly Parser
Supports multiple architectures through modular design
"""
import re
from typing import Dict, List, Optional, Tuple
from dataclasses import dataclass, field

# Import architecture definitions
from .cores.base import ArchitectureBase
from .cores.riscv import RISCVArchitecture
from .cores.msp430 import MSP430Architecture


@dataclass
class Instruction:
    """Represents a single instruction or data word"""
    address: int
    hex_code: str
    mnemonic: str
    operands: str
    label: Optional[str] = None
    full_instruction: str = ""
    is_data: bool = False
    dest: str = ""
    
    def __post_init__(self):
        if not self.full_instruction:
            self.full_instruction = f"{self.mnemonic} {self.operands}".strip()
    
    def __repr__(self):
        label_str = f" [{self.label}]" if self.label else ""
        return f"Instruction(0x{self.address:x}{label_str}: {self.mnemonic} {self.operands})"


@dataclass
class Section:
    """Represents a disassembly section"""
    name: str
    start_address: int
    instructions: Dict[int, Instruction] = field(default_factory=dict)
    
    def __repr__(self):
        if not self.instructions:
            return f"Section({self.name}, empty)"
        addrs = list(self.instructions.keys())
        return f"Section({self.name}, 0x{min(addrs):x}-0x{max(addrs):x}, {len(self.instructions)} instructions)"


@dataclass
class DisassemblyFile:
    """Represents complete disassembly file"""
    format_info: str = ""
    architecture: str = ""
    sections: List[Section] = field(default_factory=list)
    all_instructions: Dict[int, Instruction] = field(default_factory=dict)
    label_map: Dict[str, int] = field(default_factory=dict)
    branch_list: Dict[str, List[str]] = field(default_factory=dict)


class ArchitectureRegistry:
    """Registry for available architectures"""
    
    _architectures: Dict[str, ArchitectureBase] = {
        'riscv': RISCVArchitecture(),
        'msp430': MSP430Architecture(),
    }
    
    @classmethod
    def register(cls, arch: ArchitectureBase):
        """Register a new architecture"""
        cls._architectures[arch.name] = arch
    
    @classmethod
    def get(cls, name: str) -> Optional[ArchitectureBase]:
        """Get architecture by name"""
        return cls._architectures.get(name.lower())
    
    @classmethod
    def detect_from_format(cls, format_str: str) -> Optional[ArchitectureBase]:
        """Auto-detect architecture from file format string"""
        format_lower = format_str.lower()
        for arch in cls._architectures.values():
            if any(identifier in format_lower for identifier in arch.format_identifiers):
                return arch
        return None
    
    @classmethod
    def list_available(cls) -> List[str]:
        """List all registered architectures"""
        return list(cls._architectures.keys())


class DisassemblyParser:
    """Architecture-agnostic disassembly parser"""
    
    # Common patterns
    SECTION_PATTERN = re.compile(r'Disassembly of section (.+?):')
    FORMAT_PATTERN = re.compile(r'file format (.+?)$')
    
    def __init__(self, arch: Optional[str] = None):
        """
        Initialize parser with optional architecture specification.
        If arch is None, will attempt auto-detection.
        """
        self.disassembly = DisassemblyFile()
        self.specified_arch = arch
        self.arch_config: Optional[ArchitectureBase] = None
        
        if arch:
            self.arch_config = ArchitectureRegistry.get(arch)
            if not self.arch_config:
                available = ArchitectureRegistry.list_available()
                raise ValueError(f"Unknown architecture '{arch}'. Available: {available}")
    
    def parse_file(self, filepath: str) -> DisassemblyFile:
        """Parse a disassembly file"""
        with open(filepath, 'r') as f:
            return self.parse_content(f.read())
    
    def parse_content(self, content: str) -> DisassemblyFile:
        """Parse disassembly content string"""
        current_section: Optional[Section] = None
        pending_label: Optional[Tuple[int, str]] = None
        
        for line in content.split('\n'):
            # Extract format info and detect architecture
            if 'file format' in line:
                match = self.FORMAT_PATTERN.search(line)
                if match:
                    self.disassembly.format_info = match.group(1)
                    
                    # Auto-detect architecture if not specified
                    if not self.arch_config:
                        self.arch_config = ArchitectureRegistry.detect_from_format(
                            self.disassembly.format_info
                        )
                        if not self.arch_config:
                            print(f"Warning: Could not auto-detect architecture from format: {self.disassembly.format_info}")
                            continue
                    
                    self.disassembly.architecture = self.arch_config.name
                    
                    # Verify format matches if architecture was specified
                    if self.specified_arch:
                        if not any(id in self.disassembly.format_info.lower() 
                                 for id in self.arch_config.format_identifiers):
                            print(f"Warning: Format '{self.disassembly.format_info}' may not match "
                                  f"specified architecture '{self.specified_arch}'")
                continue
            
            # Require architecture to be detected before parsing instructions
            if not self.arch_config:
                continue
            
            # Check for section headers
            section_match = self.SECTION_PATTERN.search(line)
            if section_match:
                current_section = Section(name=section_match.group(1), start_address=0)
                self.disassembly.sections.append(current_section)
                continue
            
            # Check for labels
            label_match = self.arch_config.label_pattern.match(line.strip())
            if label_match:

                #Hardcoded exceptions, not ideal but work
                if ('L0^A' in line):
                    continue
                addr_str, label = label_match.groups()
                addr = int(addr_str, 16)
                pending_label = (addr, label)
                self.disassembly.label_map[label] = addr
                continue
            
            # Parse instruction or data
            inst = self._parse_line(line, current_section)
            if inst:
                # Attach pending label if address matches
                if pending_label and pending_label[0] == inst.address:
                    inst.label = pending_label[1]
                    pending_label = None

                # Add to global instruction map
                self.disassembly.all_instructions[inst.address] = inst
                
                # Add to current section
                if current_section:
                    if not current_section.instructions:
                        current_section.start_address = inst.address
                    current_section.instructions[inst.address] = inst

        return self.disassembly
    
    def _parse_line(self, line: str, current_section: Optional[Section]) -> Optional[Instruction]:
        """Parse a single instruction or data line"""
        # Try .insn directives first (architecture-specific)
        if self.arch_config.insn_pattern:
            insn_match = self.arch_config.insn_pattern.match(line)
            if insn_match:
                address_str, hex_code, mnemonic, size, operands = insn_match.groups()
                
                # Use architecture-specific parsing
                asm_mnemonic, asm_operands = self.arch_config.parse_insn_directive(
                    hex_code, size, operands
                )
                
                return Instruction(
                    address=int(address_str, 16),
                    hex_code=hex_code,
                    mnemonic=asm_mnemonic,
                    operands=asm_operands,
                    full_instruction=f"{asm_mnemonic} {asm_operands}",
                    is_data=True
                )
        
        # Try general directives (.word, .byte, etc.)
        match = self.arch_config.directive_pattern.match(line)
        if match:
            address_str, hex_code, mnemonic, operands = match.groups()
            mnemonic = mnemonic.strip()

            return Instruction(
                address=int(address_str, 16),
                hex_code=hex_code,
                mnemonic=mnemonic,
                operands=operands.strip(),
                is_data=True
            )
        
        # Try regular instructions
        # TODO - May need to fix this, not sure if # is good or bad overall - Keep in mind, 
        match = self.arch_config.instruction_pattern.match(line.replace("#",""))
        if match:
            address_str, hex_code, mnemonic, operands = match.groups()
            mnemonic = mnemonic.strip()
            dest = ""

            #TODO - edge case msp340 make better
            if  "ff 3f" in hex_code :
                hex_code = "ff 3f"
                mnemonic = "jmp"
                operands = "."
                return Instruction(
                    address=int(address_str, 16),
                    hex_code=hex_code,
                    mnemonic=mnemonic,
                    operands=operands,
                    full_instruction=f"{mnemonic} {operands}",
                    is_data=True
                )
            
            # Check if this should be converted to data based on section
            if current_section and self.arch_config.should_convert_to_data(
                current_section.name, mnemonic):
                
                asm_mnemonic =  '.word' if self.arch_config.word_size == 4 else '.byte'
                asm_operands = ", ".join(f"0x{val}" for val in hex_code.split())
                return Instruction(
                    address=int(address_str, 16),
                    hex_code=hex_code,
                    mnemonic=asm_mnemonic,
                    operands=asm_operands,
                    full_instruction=f"{asm_mnemonic} {asm_operands}",
                    is_data=True
                )
            
            # Process branch/jump instructions
            if (mnemonic in self.arch_config.branch_instructions or mnemonic in self.arch_config.jump_instructions):
                operands, dest = self.arch_config.process_branch_operands(
                    mnemonic, operands, hex_code, self.disassembly.branch_list
                )

            print(f"Parsed instruction at 0x{address_str}: {mnemonic} {operands} (dest: {dest})")
            
            return Instruction(
                address=int(address_str, 16),
                hex_code=hex_code,
                mnemonic=mnemonic,
                operands=operands,
                is_data=False,
                dest=dest
            )
        
        #TODO CLEAN UP THIS CASE BETTER
        #Edge cse ofr msp430 - just data no intruction
        match = self.arch_config.data_only_pattern.match(line)
        if match:
            address_str, hex_code = match.groups()
            asm_mnemonic =  '.word' if self.arch_config.word_size == 4 else '.byte'
            asm_operands = ", ".join(f"0x{val}" for val in hex_code.split())
            return Instruction(
                address=int(address_str, 16),
                hex_code=hex_code,
                mnemonic=asm_mnemonic,
                operands=asm_operands,
                full_instruction=f"{asm_mnemonic} {asm_operands}",
                is_data=True
            )

        return None
    
    def get_instruction_at(self, address: int) -> Optional[Instruction]:
        """Get instruction at specific address (PC value lookup)"""
        return self.disassembly.all_instructions.get(address)
    
    def get_label_address(self, label: str) -> Optional[int]:
        """Get address of a label"""
        return self.disassembly.label_map.get(label)
    
    def get_address_list(self) -> List[int]:
        """Get sorted list of all instruction addresses"""
        return sorted(self.disassembly.all_instructions.keys())
    
    def get_section(self, name: str) -> Optional[Section]:
        """Get section by name"""
        return next((s for s in self.disassembly.sections if s.name == name), None)
    
    def print_summary(self):
        """Print summary of parsed disassembly"""
        print(f"Architecture: {self.disassembly.architecture}")
        print(f"File format: {self.disassembly.format_info}")
        print(f"Total instructions: {len(self.disassembly.all_instructions)}")
        print(f"Total sections: {len(self.disassembly.sections)}")
        print(f"Total labels: {len(self.disassembly.label_map)}")
        
        print("\nSections:")
        for section in self.disassembly.sections:
            if section.instructions:
                addrs = sorted(section.instructions.keys())
                print(f"  {section.name}: 0x{addrs[0]:x}-0x{addrs[-1]:x} ({len(section.instructions)} instructions)")
        
        print("\nLabels:")
        for label, addr in sorted(self.disassembly.label_map.items(), key=lambda x: x[1])[:10]:
            print(f"  0x{addr:x}: {label}")
        
        print("\nFirst 10 instructions:")
        for addr in self.get_address_list()[:10]:
            inst = self.disassembly.all_instructions[addr]
            label_str = f" [{inst.label}]" if inst.label else ""
            print(f"  0x{addr:08x}{label_str}: {inst.hex_code:8s} {inst.full_instruction}")


def main():
    """Example usage with both architectures"""
    
    # Example 1: Auto-detect architecture
    print("=== MSP430 Example (Auto-detect) ===")
    msp430_input = """
./build/programs/tHold/tHold.elf:     file format elf32-msp430

Disassembly of section .init:

00004030 <_start>:
    4030:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00

00004034 <.Loc.60.1>:
    4034:	01 3c       	jmp	$+4      	;abs 0x4038

00004036 <.Loc.61.1>:
    4036:	30 41       	ret			


    Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	17 3c       	jmp	$+48     	;abs 0x4030

00004002 <_fin>:
    4002:	36 40 ad de 	mov	#-8531,	r6	;#0xdead
    4006:	03 43       	nop			

00004008 <_fin_loop>:
    4008:	ff 3f       	jmp	$+0      	;abs 0x4008

Disassembly of section __reset_vector:

0000fffe <__reset_vector>:
    fffe:	00 40       	interrupt service routine at 0x4000

"""
    
    parser = DisassemblyParser(arch="msp430")
    parser.parse_content(msp430_input)
    parser.print_summary()
    
    print("\n" + "="*60 + "\n")
    
    # Example 2: Explicitly specify RISC-V
    print("=== RISC-V Example (Explicit) ===")
    riscv_input = """
./test.elf:     file format elf32-littleriscv

Disassembly of section .text:

00010000 <_start>:
   10000:	00000093          	li	ra,0
   10004:	00100113          	li	sp,1
   10008:	00208193          	addi	gp,ra,2
   1000c:	0030c463          	blt	ra,gp,10014 <target>

00010014 <target>:
   10014:	00000013          	nop
"""
    
    parser = DisassemblyParser(arch='riscv')
    parser.parse_content(riscv_input)
    parser.print_summary()
    
    print("\n" + "="*60 + "\n")
    print(f"Available architectures: {ArchitectureRegistry.list_available()}")


if __name__ == "__main__":
    main()