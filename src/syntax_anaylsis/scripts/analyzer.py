from typing import List, Dict, Tuple, Optional
import sys
from asm_parser import ArchBase, Line, RISCVArch, arch_map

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
        self.targetfile = targetfile
        self.arch_name = arch.lower()
        self.arch: ArchBase = self._get_architecture(arch)
        
        # Parsed components
        self.all_instructions: List[Line] = []
        self.intr_look_up: Dict[int:Line] = {}
        self.line_nums:List = None
        self.code_blocks: List[List[int]] = []
        self.jumps: List[int] = []
        self.branches: List[int] = []
        self.cmps: Dict[str:Line] = {}
        self.links: List[int] = []
        
        # Parse the file
        self._parse_file()
        self.arch.dump_to_file(self.all_instructions)
        self._split_into_components()
    
    def _get_architecture(self, arch: str) -> ArchBase:
        """Get the appropriate architecture decoder"""
        arch_class =  arch_map.get(arch.lower())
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
        
        self.all_instructions = self.arch.parse_dump(lines)
        for line in self.all_instructions:
            if line.section and "rodata" in line.section:
                break
            if  line.line_num:
                self.intr_look_up[line.line_num] = line

        self.line_nums = sorted(self.intr_look_up.keys())
    
    def _next_line(self, current_line_num) ->int:
        '''pass in a line number and get the next line number in intr_look_up'''
        index = self.line_nums.index( current_line_num)
        return self.line_nums[index + 1]
        
    def _split_into_components(self):
        """
        Split instructions into three groups:
        1. Code blocks (sequential instructions where there is an entrance + exit )
        2. Jumps (unconditional jumps and calls)
        3. Conditionals (conditional branches)
        """
        if not self.all_instructions:
            print("No intructions present - Praser failed or blank input")
            sys.exit()
        
        # First pass: identify jumps and conditionals and entract points
        control_flow_addresses = set()
        entrances = set() #location of all points where exectution could jump to
        
        for instr in self.all_instructions:
            if instr.section and "rodata" in instr.section:
                break
            if self.arch.is_jump(instr) or self.arch.is_branch(instr) or self.arch.is_link(instr):
                control_flow_addresses.add(instr.line_num)
                entrances.add(self.arch.extract_target_address(instr))
            if self.arch.is_link(instr):
                self.links.append(instr.line_num)
                entrances.add(self._next_line( instr.line_num))
            if self.arch.is_jump(instr):
                self.jumps.append(instr.line_num)
            if self.arch.is_branch(instr):
                self.branches.append(instr.line_num)
            if self.arch.is_cmp(instr):
                comparision = self.arch.get_cmp_id(instr)
                self.cmps[comparision] = instr

        # Second pass: create code blocks
        # A block ends when we hit a return or jump
        for start in entrances:
            first_inst = self.intr_look_up[start]
            start_index = self.all_instructions.index(first_inst)
            code_block:List[int] = []
            for instr in self.all_instructions[start_index:]:
                if self.arch.is_return(instr) or self.arch.is_jump(instr):
                    if len(code_block)>0:
                        self.code_blocks.append(code_block)
                    break
                if instr.is_instruction:
                    code_block.append(instr.line_num)
        print(f"Jump list {self.jumps}")
        print(f"Branch list {self.branches}")
        print(f"Cmp list {self.cmps}")
        print(f"CodeBlock list {self.code_blocks}")
        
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
    
    
    def generate_vectors(self):
        code_count = 0
        for block in self.code_blocks:
            self.__gen_code_block(block,f"code_vect[{block[0]}-{block[-1]}]")
            code_count+=1

        jump_count = 0
        for jump in self.jumps:
            if self.intr_look_up[jump].mnemonic not in self.arch.return_instructions:
                self.__gen_jump(jump, f"jump_vect{jump_count}")
                jump_count+=1

        sys.exit()

        cond_count = 0
        for branch in self.branches:
            self.__gen_branch(branch, f"branch_vect{cond_count}")
            cond_count+=1
        
        cond_count = 0
        for key,value in self.cmps.items():
            self.__gen_cmp(key, value, f"cmp_vect{cond_count}")
            cond_count+=1

        self.__gen_coverage()

    def __gen_code_block(self, block:List[int] ,file:str):
        
        ops_def = set()
        ops_to_def = set()
        to_write: List[str] =[]
        start_line = block[0]

        if start_line < self.arch.setup_start_len: #magic number for setup code lenght
            return
        for instr in block:
            line: Line = self.intr_look_up[instr]
            #change lw,sw, and branches to NOP (maybe better if force all branches to false?)
            if line.mnemonic in self.arch.return_load_store or line.mnemonic in self.arch.branch_instructions or line.mnemonic in self.arch.cmp_instructions:
                to_write.append('nop')
            else:
                
                to_write.append(self.arch.gen_line(line))
                dest = self.arch.get_dst_op(line)
                #look at operands in instruction, check if we have seen it before, it not we need to define it
                if line.operands and dest in self.arch.register_list:
                    if dest not in ops_to_def: #if reg is assigned value doesn't need to be def
                        if dest not in self.arch.get_src_op(line):   #unless it is dependant on self, eg add r1,r1,r1 but not add r1 ,r2,r3
                            ops_def.add(dest)
                
                for op in line.operands:
                    if op in self.arch.register_list:
                        if op not in ops_def:
                            ops_to_def.add(op)

        with open(f"output/{file}.s", 'w') as f:
            #write setup
            f.write(self.arch.setup_start)
            line_count = self.arch.setup_start_len
            
            line_count+=self.arch.word_size
            while(line_count < start_line):
                line_count+=self.arch.word_size
                f.write("\tnop\n")
            f.write("codeblock:\n")
            #Copy code
            for instr in to_write:
                f.write(instr+"\n")

            #write return + setup
            f.write(self.arch.setup_end)
            for operand in ops_to_def:
                f.write(self.arch.set_reg_to_input(operand)+"\n")
                line_count+=self.arch.word_size
            f.write(f"\t{self.arch.jmp} codeblock\n") 


    def __gen_branch(self, branch:int, file: str):
        outfile = f"output/{file}.s"
        target = branch
        line = self.intr_look_up[branch]
        dis = int(line.operands[-1],16)

        if (target<20 or dis < 20):
            return

        with open(outfile, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write(f'j 0x{target:x}\n')
            f.write('nop\n')
            f.write('_exit:\n')
            f.write('ebreak\n')
            f.write('j 14\n')

            pc = 16
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc == target):
                    f.write(f"beq zero,zero,L1\n")
                    wait_target = False
                elif( pc == dis):
                    f.write("L1:\n")
                    f.write("j _exit\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=self.arch.word_size

    def __gen_cmp(self, branch:str, line: Line, file: str):
        outfile = f"output/{file}.s"

        with open(outfile, 'w') as f:
            #write setup
            f.write(self.arch.setup_start)
            #set operand x
            f.write(self.arch.setup_end)
            for operand in line.operands[:-1]:
                f.write(self.arch.set_reg_to_input(operand)+"\n")
            f.write(f"{branch}, _exit\n")


    def __gen_jump(self, jmp:int, file: str):
        outfile = f"output/{file}.s"
        line = self.intr_look_up[jmp]
        self.arch.out_jump(line, jmp, outfile)

    def __gen_coverage(self):
        with open("output/write.s", "w") as f:
            f.write(self.arch.io_test)
        # with open("output/ret.s", "w") as f:
        #     f.write(self.arch.ret_test)
        with open("output/lwsw.s", "w") as f:
            f.write(self.arch.lwsw_test)
            
   