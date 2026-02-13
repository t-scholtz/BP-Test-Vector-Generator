from typing import List, Dict, Tuple, Optional
from .cores import BaseArch, RISCV, Instruction, CodeBlock, Jump, Conditional
from elftools.elf.elffile import ELFFile
from keystone import *
import shutil


class Analyzer:
    """
    Analyzer for assembly object dumps.
    Parses assembly and extracts it into blocks, jumps, and conditionals
    for bespoke processor generation.
    """
    
    def __init__(self, targetfile: str, arch: str):
        """
        Initialize the Analyzer
        
        Args:
            targetfile: Path to the assembly dump file
            arch: Architecture type ('riscv', etc.)
        """
        self.targetfile = f"{targetfile}.s"
        self.targetelf = f"{targetfile}.elf"
        self.arch_name = arch.lower()
        self.arch: BaseArch = self._get_architecture(arch)
        
        # Parsed components
        self.all_instructions: List[Instruction] = []
        self.code_blocks: List[CodeBlock] = []
        self.jumps: List[Jump] = []
        self.conditionals: List[Conditional] = []
        
        # Parse the file
        self._parse_file()
        self._split_into_components()
    
    def _get_architecture(self, arch: str) -> BaseArch:
        """Get the appropriate architecture decoder"""
        arch_map = {
            'riscv': RISCV,
        }
        
        arch_class = arch_map.get(arch.lower())
        if not arch_class:
            raise ValueError(f"Unsupported architecture: {arch}. Supported: {list(arch_map.keys())}")
        
        return arch_class()
    
    def _parse_file(self):
        """Parse the assembly dump file into instructions"""
        try:
            with open(self.targetfile, 'r') as f:
                lines = f.readlines()
        except FileNotFoundError:
            raise FileNotFoundError(f"Target file not found: {self.targetfile}")
        
        for line in lines:
            instruction = self.arch.parse_instruction(line)
            if instruction:
                self.all_instructions.append(instruction)
    
    def _split_into_components(self):
        """
        Split instructions into three groups:
        1. Code blocks (sequential instructions)
        2. Jumps (unconditional jumps and calls)
        3. Conditionals (conditional branches)
        """
        if not self.all_instructions:
            return
        
        # First pass: identify jumps and conditionals
        control_flow_addresses = set()
        
        for instr in self.all_instructions:
            if self.arch.is_jump(instr):
                target = self.arch.extract_target_address(instr)
                jump = Jump(
                    address=instr.address,
                    instruction=instr,
                    target_address=target,
                    jump_type=self.arch.get_jump_type(instr)
                )
                self.jumps.append(jump)
                control_flow_addresses.add(instr.address)
            
            elif self.arch.is_conditional(instr):
                target = self.arch.extract_target_address(instr)
                conditional = Conditional(
                    address=instr.address,
                    instruction=instr,
                    target_address=target,
                    condition_type=self.arch.get_condition_type(instr)
                )
                self.conditionals.append(conditional)
                control_flow_addresses.add(instr.address)
        
        # Second pass: create code blocks
        # A block ends when we hit a control flow instruction
        current_block_instrs = []
        start_address = None
        
        for instr in self.all_instructions:
            # Start a new block if we don't have one
            if start_address is None:
                start_address = instr.address
            
            # Add instruction to current block
            if instr.address not in control_flow_addresses:
                current_block_instrs.append(instr)
            else:
                # This is a control flow instruction
                # Save the current block if it has instructions
                if current_block_instrs:
                    block = CodeBlock(
                        start_address=start_address,
                        end_address=current_block_instrs[-1].address,
                        instructions=current_block_instrs
                    )
                    self.code_blocks.append(block)
                
                # Reset for next block
                current_block_instrs = []
                start_address = None
        
        # Don't forget the last block if it exists
        if current_block_instrs:
            block = CodeBlock(
                start_address=start_address,
                end_address=current_block_instrs[-1].address,
                instructions=current_block_instrs
            )
            self.code_blocks.append(block)
    
    def get_summary(self) -> Dict:
        """Get a summary of the analysis"""
        return {
            'total_instructions': len(self.all_instructions),
            'num_blocks': len(self.code_blocks),
            'num_jumps': len(self.jumps),
            'num_conditionals': len(self.conditionals),
            'architecture': self.arch_name
        }
    
    def print_summary(self):
        """Print a summary of the analysis"""
        summary = self.get_summary()
        print(f"\n{'='*60}")
        print(f"Assembly Analysis Summary")
        print(f"{'='*60}")
        print(f"Architecture: {summary['architecture']}")
        print(f"Total Instructions: {summary['total_instructions']}")
        print(f"Code Blocks: {summary['num_blocks']}")
        print(f"Jumps: {summary['num_jumps']}")
        print(f"Conditionals: {summary['num_conditionals']}")
        print(f"{'='*60}\n")
    
    def print_blocks(self, max_blocks: int = None):
        """Print code blocks"""
        print(f"\n{'='*60}")
        print(f"Code Blocks ({len(self.code_blocks)} total)")
        print(f"{'='*60}")
        
        for i, block in enumerate(self.code_blocks[:max_blocks] if max_blocks else self.code_blocks):
            print(f"\nBlock {i+1}: [{block.start_address} - {block.end_address}]")
            for instr in block.instructions:
                print(f"  {instr.raw_line}")
    
    def print_jumps(self):
        """Print all jumps"""
        print(f"\n{'='*60}")
        print(f"Jumps ({len(self.jumps)} total)")
        print(f"{'='*60}")
        
        for jump in self.jumps:
            print(f"\n{jump.jump_type.upper()}: {jump.address} -> {jump.target_address}")
            print(f"  {jump.instruction.raw_line}")
    
    def print_conditionals(self):
        """Print all conditionals"""
        print(f"\n{'='*60}")
        print(f"Conditionals ({len(self.conditionals)} total)")
        print(f"{'='*60}")
        
        for cond in self.conditionals:
            print(f"\n{cond.condition_type.upper()}: {cond.address} -> {cond.target_address}")
            print(f"  {cond.instruction.raw_line}")

    
    def generate_vectors(self):
        code_count = 0
        for block in self.code_blocks:
            self.__gen_code_block(block,f"code_vect{code_count}")
            code_count+=1

        jump_count = 0
        for jump in self.jumps:
            if jump.jump_type != "return":
                self.__gen_jump(jump, f"jump_vect{jump_count}")
                jump_count+=1

        cond_count = 0
        cmps = set()
        for branch in self.conditionals:
            self.__gen_branch(branch, f"branch_vect{cond_count}")
            cmps.add(' '.join(branch.instruction.line.split(',')[0:-1]))
            cond_count+=1
        
        cond_count = 0
        for cond in cmps:
            args = cond.split(' ')[1:]
            cond = cond.split(' ')[0] + ' ' + ",".join(args)
            self.__gen_cmp(cond, args, f"cmp_vect{cond_count}")
            cond_count+=1

        self.__gen_coverage()

    def __gen_code_block(self, block:CodeBlock ,file:str):
        
        operands_to_def = set()
        for instr in block.instructions:
            details = self.arch.get_operand_details(instr)
            for reg in details['registers']:
                operands_to_def.add(reg)

        with open(f"output/{file}.s", 'w') as f:
            #write setup
            f.write(self.arch.get_setup_start())
            #set operands to x for testing
            for operand in operands_to_def:
                f.write(self.arch.set_reg_x(operand)+"\n")

            #Copy code
            for instr in block.instructions:
                if 'lw' not in instr.mnemonic  and 'sw' not in instr.mnemonic:
                    f.write(instr.line+"\n")
            #write return
            f.write(self.arch.get_setup_end())

    def __gen_branch(self, branch:Conditional, file: str):
        outfile = f"output/{file}.s"
        target = int(branch.instruction.address, 16)
        dest   = int(branch.instruction.operands[-1].split(' ')[0], 16)

        if (target<24 or dest < 24):
            return

        with open(outfile, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write("li a2,0\n")
            f.write(f'j 0x{target:x}\n')
            f.write('nop\n')
            f.write('nop\n')
            f.write('_exit:\n')
            f.write('ebreak\n')
            f.write('j 14\n')

            pc = 24
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest) and pc < 700):
                if( pc == target):
                    f.write(f"beq a2,a2,L1\n")
                    wait_target = False
                elif( pc == dest):
                    f.write("L1:\n")
                    f.write("j _exit\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=4

    def __gen_cmp(self, branch:str, args, file: str):
        outfile = f"output/{file}.s"

        with open(outfile, 'w') as f:
            #write setup
            f.write(self.arch.get_setup_start())
            #set operand x
            for operand in args:
                f.write(self.arch.set_reg_x(operand)+"\n")
            f.write(f"{branch}, 0\n")
            f.write(self.arch.get_setup_end())


    def __gen_jump(self, jmp:Jump, file: str):

        outfile = f"output/{file}.s"

        target = int(jmp.instruction.address, 16)
        dest   = int(jmp.instruction.operands[0].split(' ')[0], 16)

        inst = jmp.instruction.line.split('<')[0]
        j = inst.split(' ')[0]
        dis =inst.split(' ')[1]

        if (target<24 or dest < 24):
            return

        with open(outfile, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write(f"j 0x{target:x}\n")
            f.write('nop\n')
            f.write('nop\n')
            f.write('nop\n')
            f.write('_exit:\n')
            f.write('ebreak\n')
            f.write('j 0x14\n')

            pc = 24
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest) and pc < 700):
                if( pc == target):
                    f.write(f"{j} 0x{dis}\n")
                    wait_target = False
                elif( pc == dest):
                    f.write("j _exit\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=4

    def __gen_coverage(self):
        with open("output/write.s", "w") as f:
            f.write(self.arch.get_io())
        with open("output/ret.s", "w") as f:
            f.write(self.arch.get_ret())
        with open("output/lwsw.s", "w") as f:
            f.write(self.arch.get_lwsw())
            
    def export_for_processor_generation(self) -> Dict:
        """
        Export the analysis in a format suitable for bespoke processor generation.
        This includes all instruction details needed for gate-level simulation.
        """
        export_data = {
            'architecture': self.arch_name,
            'blocks': [],
            'jumps': [],
            'conditionals': []
        }
        
        # Export blocks with full instruction details
        for block in self.code_blocks:
            block_data = {
                'start_address': block.start_address,
                'end_address': block.end_address,
                'instructions': []
            }
            for instr in block.instructions:
                instr_data = {
                    'address': instr.address,
                    'encoding': instr.encoding,
                    'mnemonic': instr.mnemonic,
                    'operands': instr.operands,
                    'raw_line': instr.raw_line
                }
                # Add architecture-specific operand details
                if hasattr(self.arch, 'get_operand_details'):
                    instr_data['operand_details'] = self.arch.get_operand_details(instr)
                
                block_data['instructions'].append(instr_data)
            export_data['blocks'].append(block_data)
        
        # Export jumps
        for jump in self.jumps:
            jump_data = {
                'address': jump.address,
                'target_address': jump.target_address,
                'jump_type': jump.jump_type,
                'instruction': {
                    'address': jump.instruction.address,
                    'encoding': jump.instruction.encoding,
                    'mnemonic': jump.instruction.mnemonic,
                    'operands': jump.instruction.operands,
                }
            }
            if hasattr(self.arch, 'get_operand_details'):
                jump_data['instruction']['operand_details'] = self.arch.get_operand_details(jump.instruction)
            export_data['jumps'].append(jump_data)
        
        # Export conditionals
        for cond in self.conditionals:
            cond_data = {
                'address': cond.address,
                'target_address': cond.target_address,
                'condition_type': cond.condition_type,
                'instruction': {
                    'address': cond.instruction.address,
                    'encoding': cond.instruction.encoding,
                    'mnemonic': cond.instruction.mnemonic,
                    'operands': cond.instruction.operands,
                }
            }
            if hasattr(self.arch, 'get_operand_details'):
                cond_data['instruction']['operand_details'] = self.arch.get_operand_details(cond.instruction)
            export_data['conditionals'].append(cond_data)
        
        return export_data