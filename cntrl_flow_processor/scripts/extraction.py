"""
Enhanced RISC-V Disassembly Extraction Script
Parses objdump output with full support for labels, sections, and metadata
"""
import re
from typing import Dict, List, Optional, Tuple
from dataclasses import dataclass, field

# Branch and set instruction mnemonics
BRANCH_INSTRUCTIONS = {
    'beq', 'beqz', 'bne', 'bnez', 'blt', 'bltu', 'bltz', 
    'bgt', 'bgtu', 'bgtz', 'ble', 'bleu', 'blez', 'bge', 'bgeu', 'bgez'
}

REG_LIST = {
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

JUMP_INSTRUCTIONS = {
     'j', 'jal', 'jr', 'jalr', 'ret'
}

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
    sections: List[Section] = field(default_factory=list)
    all_instructions: Dict[int, Instruction] = field(default_factory=dict)
    label_map: Dict[str, int] = field(default_factory=dict)
    branch_list: Dict[str, List[str]] = field(default_factory=dict)



class RISCVDisassemblyParser:
    """Parser for RISC-V objdump disassembly output"""
    
    # Regex patterns
    INST_PATTERN = re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f]+)\s+([a-z][a-z0-9\.]*)\s*(.*)$')
    LABEL_PATTERN = re.compile(r'^([0-9a-f]+)\s+<(.+?)>:$')
    SECTION_PATTERN = re.compile(r'Disassembly of section (.+?):')
    FORMAT_PATTERN = re.compile(r'file format (.+?)$')
    DIRECTIVE_PATTERN = re.compile(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\s+(\.(?:[a-z]+))\s*(.*)')
    TARGET_PATTERN = re.compile(r'<([^>]+)>')
    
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
                if(section_match == ".comment"):
                    print("breaking early")
                    break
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
            insn_match = re.match(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\s+(\.insn)\s+(\d+),\s*(.*)$', line)
            if insn_match:
                address_str, hex_code, mnemonic, size, operands = insn_match.groups()
                
                # For .insn 2, we'll represent as .half but mark for potential merging
                # These often come in pairs to form 32-bit values
                if size == '2':
                    asm_mnemonic = '.half'
                    asm_operands = f"0x{hex_code}"
                elif size == '4':
                    asm_mnemonic = '.word'
                    asm_operands = f"0x{hex_code}"
                # This part is a bit scuff - TODO update this to be better/change to work on binary instead of .s
                elif size == '8':
                    asm_mnemonic = '.word'
                    asm_operands = f"0x{hex_code[:7]}\n\t.word 0x{hex_code[9:]}"
                else:
                    # Keep original format
                    print("****************")  
                    asm_mnemonic = mnemonic
                    asm_operands = f"{size}, {operands}"
                
                return Instruction(
                    address=int(address_str, 16),
                    hex_code=hex_code,
                    mnemonic=asm_mnemonic,
                    operands=asm_operands,
                    full_instruction=f"{asm_mnemonic} {asm_operands}",
                    is_data=True
                )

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
            dest = ""
            if mnemonic in BRANCH_INSTRUCTIONS or mnemonic in JUMP_INSTRUCTIONS:
                operand_bits = operands.split(",")
                label_match = self.TARGET_PATTERN.search(operand_bits[-1])
                if label_match:
                    dest = operand_bits.pop()
                    dest = dest[0:dest.find('<')]
                    operand_bits.append(label_match.group(1))
                operands = ",".join(operand_bits)
                # if branch type add list 
                if mnemonic in BRANCH_INSTRUCTIONS:
                    if len(operand_bits) >2 :
                        if hex_code not in self.disassembly.branch_list:
                            items = [mnemonic,operand_bits[0],operand_bits[1]]
                            self.disassembly.branch_list[hex_code] = items
                    else:
                        if hex_code not in self.disassembly.branch_list:
                            items = [mnemonic,operand_bits[0]]
                            self.disassembly.branch_list[hex_code] = items

            return Instruction(
                address=int(address_str, 16),
                hex_code=hex_code,
                mnemonic=mnemonic,
                operands=operands,
                is_data=False,
                dest=dest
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

  Disassembly of section .rodata:

00000354 <__rodata_start-0x28>:
	...

0000037c <__rodata_start>:
 37c:	0224                	.insn	2, 0x0224
 37e:	0000                	.insn	2, 0x
 380:	0230                	.insn	2, 0x0230
 382:	0000                	.insn	2, 0x
 384:	023c                	.insn	2, 0x023c
 386:	0000                	.insn	2, 0x
 388:	0248                	.insn	2, 0x0248
 38a:	0000                	.insn	2, 0x
 38c:	0254                	.insn	2, 0x0254
 38e:	0000                	.insn	2, 0x
 390:	0260                	.insn	2, 0x0260
	...

00000394 <MMIO_IN>:
 394:	0000                	.insn	2, 0x
 396:	4000                	.insn	2, 0x4000

00000398 <MMIO_OUT>:
 398:	0004                	.insn	2, 0x0004
 39a:	4000                	.insn	2, 0x4000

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

if __name__ == "__main__":
    main()