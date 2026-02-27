"""
RISC-V Trace Analysis Module
Processes disassembly files and trace CSV files for execution analysis
"""
from __future__ import annotations
import sys
import csv
import traceback
from pathlib import Path
from typing import List, Dict, Optional
from asm_parser import ArchBase, Line, RISCVArch, arch_map

class CodePath:
    """Stores a Path taken through the code with branch and coverage analysis"""
    
    def __init__(self, name: str, path: List[int], trace_data: List[Dict], analyzer: TraceAnalyzer):
        self.name = name
        self.path = path
        self.trace_data = trace_data #path taken though code
        self.crit_path : List[int] = []   #critcal conditaion points where it varies per time visted intruction | Get cleaned up later
        self.branch_list: Dict[int, List[bool]] = {}  # PC -> branch taken (True/False)
        self.jump_list: Dict[int, List[int]] = {}  
        self.set_list: Dict[int, int] = {}            # PC -> result value
        self.coverage = {}
        self._extract_coverage_and_branches(analyzer)
    
    def _extract_coverage_and_branches(self, analyzer: TraceAnalyzer):
        """
        Extract coverage map and identify branches/sets taken.
        
        Args:
            analyzer: TraceAnalyzer instance with parsed instructions and parser
        """
        for i in range(len(self.path) - 1):
            current_pc = self.path[i]
            next_pc = self.path[i + 1]
            if  analyzer.intr_look_up[current_pc]:
                # Mark coverage
                self.coverage[current_pc] = True
                instr = analyzer.intr_look_up[current_pc]
    
                if instr.mnemonic in analyzer.arch.branch_instructions:
                    # Branch is taken if next PC is not sequential Assuming branch is word size and not longer
                    branch_taken = (next_pc != current_pc + analyzer.arch.word_size )
                    self.branch_list.setdefault(current_pc, []).append(branch_taken)
                
                if instr.mnemonic in analyzer.arch.jump_instructions:
                    self.jump_list.setdefault(current_pc,[]).append(next_pc)
    
    def __repr__(self):
        start = f"0x{self.path[0]:x}" if self.path else "empty"
        end = f"0x{self.path[-1]:x}" if self.path else "empty"
        coverage_pct = (len(self.coverage) / len(self.path) * 100) if self.path else 0
        return f"CodePath(len={len(self.path)}, coverage={coverage_pct:.1f}%, {start}→{end})"

class TraceAnalyzer:
    """Analyzes RISC-V execution traces against disassembly"""

    def __init__(self, input_dir: str, arch: Optional[str] = None):
        
        self.input_dir = Path(input_dir)
        self.targetfile: Path = None
        self.trace_files: List[Path] = []

        self.find_files()

        self.arch_name = arch.lower()
        self.arch: ArchBase = self._get_architecture(arch)

        #Store each path taken through the code with branch and coverage analysis
        self.paths: List[CodePath] = []
         
        # Parsed components
        self.all_instructions: List[Line] = []
        self.intr_look_up: Dict[int:Line] = {}
        self.jumps: List[int] = []
        self.branches: List[int] = []
        self.cmps: Dict[str:Line] = {}

        self._parse_file()
        self.arch.dump_to_file(self.all_instructions,f"output/{self.targetfile.name}")
        self._split_into_components()
    
    def find_files(self):
        """Find disassembly and trace files in input directory"""
        if not self.input_dir.exists():
            raise FileNotFoundError(f"Input directory not found: {self.input_dir}")
        
        disassembly_files = []
        trace_files = []
        
        for file in self.input_dir.iterdir():
            if file.is_file():
                if file.suffix == '.s':
                    #Should not be multiple .s files
                    self.targetfile = file
                elif file.suffix == '.csv':
                    trace_files.append(file)
        
        if not self.targetfile:
            raise FileNotFoundError(f"No .s disassembly file found in {self.input_dir}")
        if len(disassembly_files) > 1:
            raise ValueError(f"Multiple .s files found. Expected exactly one.")
        if not trace_files:
            raise FileNotFoundError(f"No .csv trace files found in {self.input_dir}")

        self.trace_files = sorted(trace_files)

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
            if line.line_num is not None:
                self.intr_look_up[line.line_num] = line
    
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
        
        for instr in self.all_instructions:
            
            if self.arch.is_jump(instr):
                self.jumps.append(instr.line_num)
            if self.arch.is_branch(instr):
                self.branches.append(instr.line_num)
            if self.arch.is_cmp(instr):
                comparision = f"{instr.mnemonic} {','.join(instr.operands[:-1])}"
                self.cmps[comparision] = instr

    def process_trace_file(self, trace_file: Path) -> Optional[CodePath]:
        """
        Process a single trace CSV file.
        
        Args:
            trace_file: Path to the trace CSV file
            
        Returns:
            CodePath object or None if processing failed
        """
        print(f"\nProcessing: {trace_file.name}")
        
        pc_values = []
        trace_data = []
        
        try:
            with open(trace_file, 'r') as file:
                reader = csv.DictReader(file)
                pc = self.arch.pc_trace_id
                if not reader.fieldnames or pc not in reader.fieldnames:
                    print(f"  ERROR: PC column not found, expected {pc}")
                    return None
                
                for row in reader:
                    try:
                        pc_value = int(row[pc], 16)
                        pc_values.append(pc_value)
                        trace_data.append(row)
                    except ValueError:
                        print(f"  WARNING: Invalid PC value '{row[pc]}'")
                        continue
                
                if not pc_values:
                    print(f"  WARNING: No valid PC values found")
                    return None
                
                path_obj = CodePath(trace_file.name.split('.')[0], pc_values, trace_data,self)
                
                print(f"  Entries: {len(pc_values)}")
                print(f"  Path: 0x{path_obj.path[0]:x} → 0x{path_obj.path[-1]:x}")
                coverage_pct = (len(path_obj.coverage) / len(self.all_instructions) * 100 
                               if self.all_instructions else 0)
                print(f"  Coverage: {len(path_obj.coverage)}/{len(self.all_instructions)} ({coverage_pct:.1f}%)")
                print(f"  Branches: {len(path_obj.branch_list)}")
                print(f"  Reg umps: {len(path_obj.jump_list)}")
                return path_obj
            
        except FileNotFoundError:
            print(f"  ERROR: File not found")
            return None
        except Exception as e:
            print(f"  ERROR: {e}")
            traceback.print_exc()
            return None
        
    def cmp_cov(self):
        """Generate compare/branch code snippets for each branch instruction"""
        # Read the top and bottom templates once, not in every loop
        cond_count = 0
        for branch in self.branches:
            self.__gen_branch(branch, f"branch_vect{cond_count}")
            cond_count+=1
        
        cond_count = 0
        for key,value in self.cmps.items():
            self.__gen_cmp(key, value, f"cmp_vect{cond_count}")
            cond_count+=1
        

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
            print(f"Target {file} {target:x} pc {pc:x} {str(line)}")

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


    def run(self):
        """Main execution flow"""
        #Create compare snippets for each branch instruction
        self.cmp_cov()
        
        # Process traces
        try:
            for trace_file in self.trace_files:
                path_obj = self.process_trace_file(trace_file)
                if path_obj is not None:
                    self.paths.append(path_obj)
            
            print(f"\n{'='*60}")
            print(f"Successfully processed {len(self.paths)} path(s)")
            print(f"{'='*60}\n")
        except Exception as e:
            exc_type, exc_obj, tb = sys.exc_info()
            line_number = tb.tb_lineno
            file_name = tb.tb_frame.f_code.co_filename
            print(f"ERROR in {file_name}, line {line_number}: {e}")
            sys.exit(1)