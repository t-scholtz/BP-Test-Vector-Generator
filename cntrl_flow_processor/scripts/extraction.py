"""
Enhanced RISC-V Disassembly Extraction Script
Parses objdump output with full support for labels, sections, and metadata
"""
import re
from typing import Dict, List, Optional, Tuple
from dataclasses import dataclass, field


@dataclass
class Instruction:
    """Represents a single RISC-V instruction or data word"""
    address: int
    hex_code: str
    mnemonic: str
    operands: str
    label: Optional[str] = None
    full_instruction: str = ""
    is_data: bool = False
    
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
    sections: List[Section] = field(default_factory=list)
    all_instructions: Dict[int, Instruction] = field(default_factory=dict)
    label_map: Dict[str, int] = field(default_factory=dict)


class RISCVDisassemblyParser:
    """Parser for RISC-V objdump disassembly output"""
    
    # Regex patterns
    INST_PATTERN = re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f]+)\s+([a-z][a-z0-9\.]*)\s*(.*)$')
    LABEL_PATTERN = re.compile(r'^([0-9a-f]+)\s+<(.+?)>:$')
    SECTION_PATTERN = re.compile(r'Disassembly of section (.+?):')
    FORMAT_PATTERN = re.compile(r'file format (.+?)$')
    DIRECTIVE_PATTERN = re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f]+)\s+(\.(?:[a-z]+))\s*(.*)')
    
    def __init__(self):
        self.disassembly = DisassemblyFile()
    
    def parse_file(self, filepath: str) -> DisassemblyFile:
        """Parse a disassembly file"""
        with open(filepath, 'r') as f:
            return self.parse_content(f.read())
    
    def parse_content(self, content: str) -> DisassemblyFile:
        """Parse disassembly content string"""
        self.disassembly = DisassemblyFile()
        current_section: Optional[Section] = None
        pending_label: Optional[Tuple[int, str]] = None
        
        for line in content.split('\n'):
            # Extract format info
            if 'file format' in line:
                match = self.FORMAT_PATTERN.search(line)
                if match:
                    self.disassembly.format_info = match.group(1)
                continue
            
            # Check for section headers
            section_match = self.SECTION_PATTERN.search(line)
            if section_match:
                current_section = Section(name=section_match.group(1), start_address=0)
                self.disassembly.sections.append(current_section)
                continue
            
            # Check for labels
            label_match = self.LABEL_PATTERN.match(line.strip())
            if label_match:
                addr_str, label = label_match.groups()
                addr = int(addr_str, 16)
                pending_label = (addr, label)
                self.disassembly.label_map[label] = addr
                continue
            
            # Parse instruction or data
            inst = self._parse_line(line)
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
    
    def _parse_line(self, line: str) -> Optional[Instruction]:
        """Parse a single instruction or data line"""
        # Try directives first (.word, .byte, etc.)
        match = self.DIRECTIVE_PATTERN.match(line)
        if match:
            address_str, hex_code, mnemonic, operands = match.groups()
            return Instruction(
                address=int(address_str, 16),
                hex_code=hex_code,
                mnemonic=mnemonic,
                operands=operands.strip(),
                is_data=True
            )
        
        # Try regular instructions
        match = self.INST_PATTERN.match(line)
        if match:
            address_str, hex_code, mnemonic, operands = match.groups()
            return Instruction(
                address=int(address_str, 16),
                hex_code=hex_code,
                mnemonic=mnemonic,
                operands=operands.strip(),
                is_data=False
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
    
    def recreate_disassembly(self, output_filepath: str, original_format: str = ""):
        """Recreate the disassembly file"""
        with open(output_filepath, 'w') as f:
            fmt = original_format or self.disassembly.format_info
            if fmt:
                f.write(f"file format {fmt}\n")
            
            for section in self.disassembly.sections:
                f.write(f"\nDisassembly of section {section.name}:\n")
                
                for addr in sorted(section.instructions.keys()):
                    inst = section.instructions[addr]
                    
                    # Write label if present
                    if inst.label:
                        f.write(f"{addr:08x} <{inst.label}>:\n")
                    
                    # Write instruction or data
                    if inst.is_data:
                        f.write(f"   {addr:x}:\t{inst.hex_code:<12}{inst.mnemonic}\t{inst.operands}\n")
                    else:
                        f.write(f"  {addr:x}:\t{inst.hex_code:<12}{inst.full_instruction}\n")
    
    def print_summary(self):
        """Print summary of parsed disassembly"""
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
        for label, addr in sorted(self.disassembly.label_map.items(), key=lambda x: x[1]):
            print(f"  0x{addr:x}: {label}")
        
        print("\nFirst 10 instructions:")
        for addr in self.get_address_list()[:10]:
            inst = self.disassembly.all_instructions[addr]
            label_str = f" [{inst.label}]" if inst.label else ""
            print(f"  0x{addr:08x}{label_str}: {inst.hex_code:8s} {inst.full_instruction}")


def main():
    """Example usage"""
    example_input = """./build/programs/tHold/tHold.elf:     file format elf32-littleriscv
Disassembly of section .vectors:
00000000 <.vectors>:
   0:	000000a0          	.word	0x000000a0

Disassembly of section .text:
00000054 <benchmark_main>:
  54:	fe010113          	addi	sp,sp,-32
  58:	00112e23          	sw	ra,28(sp)
  5c:	00812c23          	sw	s0,24(sp)
  60:	02010413          	addi	s0,sp,32
  64:	084000ef          	jal	e8 <getchar_uart>
  68:	fea42623          	sw	a0,-20(s0)
  6c:	fec42703          	lw	a4,-20(s0)
  70:	06300793          	li	a5,99
  74:	00e7d863          	bge	a5,a4,84 <benchmark_main+0x30>
  78:	00100513          	li	a0,1
  7c:	090000ef          	jal	10c <putchar_uart>
  80:	0100006f          	j	90 <benchmark_main+0x3c>
  84:	00000513          	li	a0,0
  88:	084000ef          	jal	10c <putchar_uart>

000000e8 <getchar_uart>:
  e8:	00000513          	li	a0,0
  ec:	00008067          	ret
"""
    
    parser = RISCVDisassemblyParser()
    parser.parse_content(example_input)
    
    parser.print_summary()
    
    print("\n\nExample 1: Looking up instruction at PC 0x74:")
    inst = parser.get_instruction_at(0x74)
    if inst:
        print(f"  Address: 0x{inst.address:x}")
        print(f"  Label: {inst.label}")
        print(f"  Mnemonic: {inst.mnemonic}")
        print(f"  Operands: {inst.operands}")
        print(f"  Hex: {inst.hex_code}")
    
    print("\nExample 2: Looking up label 'benchmark_main':")
    addr = parser.get_label_address('benchmark_main')
    if addr is not None:
        print(f"  Address: 0x{addr:x}")
        inst = parser.get_instruction_at(addr)
        if inst:
            print(f"  Instruction: {inst.full_instruction}")
    
    print("\nExample 3: Accessing .text section:")
    text_section = parser.get_section('.text')
    if text_section:
        print(f"  {text_section}")
        print(f"  Instructions: {len(text_section.instructions)}")
    
    print("\nExample 4: Recreating disassembly to file:")
    parser.recreate_disassembly("reconstructed.txt")
    print("  Written to reconstructed.txt")


if __name__ == "__main__":
    main()