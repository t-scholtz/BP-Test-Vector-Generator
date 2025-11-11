"""
RISC-V Trace Analysis Module
Processes disassembly files and trace CSV files for execution analysis
"""
import sys
import csv
import traceback
from pathlib import Path
from typing import List, Dict, Optional
from .extraction import RISCVDisassemblyParser, Instruction

# Branch and set instruction mnemonics
BRANCH_INSTRUCTIONS = {
    'beq', 'beqz', 'bne', 'bnez', 'blt', 'bltu', 'bltz', 
    'bgt', 'bgtu', 'bgtz', 'ble', 'bleu', 'blez', 'bge', 'bgeu', 'bgez'
}

class CodePath:
    """Stores a Path taken through the code with branch and coverage analysis"""
    
    def __init__(self, name: str, path: List[int], trace_data: List[Dict], 
                 instructions: Dict[int, Instruction] = None):
        self.name = name
        self.path = path
        self.trace_data = trace_data #path taken though code
        self.crit_path : List[int] = []   #critcal conditaion points where it varies per time visted intruction | Get cleaned up later
        self.branch_list: Dict[int, List[bool]] = {}  # PC -> branch taken (True/False)
        self.jump_list: Dict[int, List[int]] = {}  
        self.set_list: Dict[int, int] = {}            # PC -> result value
        self.coverage = {}
        self._extract_coverage_and_branches(instructions)
    
    def _extract_coverage_and_branches(self, instructions: Dict[int, Instruction]):
        """
        Extract coverage map and identify branches/sets taken.
        
        Args:
            instructions: Dictionary mapping PC address to Instruction objects
        """
        if not instructions or len(self.path) < 2:
            return
        
        for i in range(len(self.path) - 1):
            current_pc = self.path[i]
            next_pc = self.path[i + 1]
            
            # Mark coverage
            if current_pc in instructions:
                self.coverage[current_pc] = True
            
            # Check if instruction is a branch
            if current_pc in instructions:
                instr = instructions[current_pc]
                
                if instr.mnemonic in BRANCH_INSTRUCTIONS:
                    # Branch is taken if next PC is not sequential
                    branch_taken = (next_pc != current_pc + 4)
                    self.branch_list.setdefault(current_pc, []).append(branch_taken)
                
                if instr.mnemonic in ['jr', 'jalr']:
                    self.jump_list.setdefault(current_pc,[]).append(next_pc)
    
    def get_trace_row(self, pc: int) -> Optional[Dict]:
        """Get the full trace row for a specific PC"""
        for row in self.trace_data:
            if int(row['PC'], 16) == pc:
                return row
        return None
    
    def __repr__(self):
        start = f"0x{self.path[0]:x}" if self.path else "empty"
        end = f"0x{self.path[-1]:x}" if self.path else "empty"
        coverage_pct = (len(self.coverage) / len(self.path) * 100) if self.path else 0
        return f"CodePath(len={len(self.path)}, coverage={coverage_pct:.1f}%, {start}→{end})"


class TraceAnalyzer:
    """Analyzes RISC-V execution traces against disassembly"""
    
    def __init__(self, input_dir: str):
        self.input_dir = Path(input_dir)
        self.parser = RISCVDisassemblyParser()
        self.instructions: Dict[int, Instruction] = {}
        self.disassembly_file: Optional[Path] = None
        self.trace_files: List[Path] = []
        self.paths: List[CodePath] = []
    
    def find_files(self) -> tuple[Path, List[Path]]:
        """Find disassembly and trace files in input directory"""
        if not self.input_dir.exists():
            raise FileNotFoundError(f"Input directory not found: {self.input_dir}")
        
        disassembly_files = []
        trace_files = []
        
        for file in self.input_dir.iterdir():
            if file.is_file():
                if file.suffix == '.s':
                    disassembly_files.append(file)
                elif file.suffix == '.csv':
                    trace_files.append(file)
        
        if not disassembly_files:
            raise FileNotFoundError(f"No .s disassembly file found in {self.input_dir}")
        if len(disassembly_files) > 1:
            raise ValueError(f"Multiple .s files found. Expected exactly one.")
        if not trace_files:
            raise FileNotFoundError(f"No .csv trace files found in {self.input_dir}")
        
        self.disassembly_file = disassembly_files[0]
        self.trace_files = sorted(trace_files)
        
        return self.disassembly_file, self.trace_files
    
    def load_disassembly(self):
        """Parse the disassembly file and store instructions"""
        print(f"Loading disassembly: {self.disassembly_file.name}")
        self.parser.disassembly = self.parser.parse_file(str(self.disassembly_file))
        self.instructions = self.parser.disassembly.all_instructions
        print(f"  Loaded {len(self.instructions)} instructions")
        
        if self.instructions:
            addresses = self.parser.get_address_list()
            print(f"  Range: 0x{addresses[0]:x} - 0x{addresses[-1]:x}")
    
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
                
                if not reader.fieldnames or 'PC' not in reader.fieldnames:
                    print(f"  ERROR: 'PC' column not found")
                    return None
                
                for row in reader:
                    try:
                        pc_value = int(row['PC'], 16)
                        pc_values.append(pc_value)
                        trace_data.append(row)
                    except ValueError:
                        print(f"  WARNING: Invalid PC value '{row['PC']}'")
                        continue
                
                if not pc_values:
                    print(f"  WARNING: No valid PC values found")
                    return None
                
                path_obj = CodePath(trace_file.name.split('.')[0], pc_values, 
                                   trace_data, self.instructions)
                
                print(f"  Entries: {len(pc_values)}")
                print(f"  Path: 0x{path_obj.path[0]:x} → 0x{path_obj.path[-1]:x}")
                coverage_pct = (len(path_obj.coverage) / len(self.instructions) * 100 
                               if self.instructions else 0)
                print(f"  Coverage: {len(path_obj.coverage)}/{len(self.instructions)} ({coverage_pct:.1f}%)")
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
        
    def dumb_branches(self):
        """Output a list of unique branch types in assembly"""
        # Read the top and bottom templates once, not in every loop
        with open("bin/BranchFormatTop.s") as f:
            top_lines = f.read()
        with open("bin/BranchFormatBot.s") as f:
            bot_lines = f.read()

        if not top_lines.strip():
            raise ValueError("Error: 'bin/BranchFormatTop.s' is empty.")
        if not bot_lines.strip():
            raise ValueError("Error: 'bin/BranchFormatBot.s' is empty.")

        # Loop through all branches
        for branch, data in self.parser.disassembly.branch_list.items():
            name = f"branch_{branch.strip()}"
            with open(f"output/{name}.s", "w") as f:
                # Write the top template
                f.write(top_lines)
                # Insert your custom assembly instructions
                f.write(f"\tmv {data[1]}, a0\n")
                #check if there is a second reg or not
                if len(data)> 2:
                    f.write(f"\tmv {data[2]}, a0\n")
                f.write(f"\t.word 0x{branch}\n")
                # Write the bottom template
                f.write(bot_lines)
        
    def run(self):
        """Main execution flow"""
        # Step 1: Find files
        try:
            self.find_files()
            print(f"Found disassembly: {self.disassembly_file.name}")
            print(f"Found {len(self.trace_files)} trace file(s):")
            for tf in self.trace_files:
                print(f"  - {tf.name}")
        except (FileNotFoundError, ValueError) as e:
            print(f"ERROR: {e}")
            traceback.print_exc()
            sys.exit(1)
        
        # Step 2: Load disassembly
        try:
            self.load_disassembly()
            self.dumb_branches()
        except Exception as e:
            exc_type, exc_obj, tb = sys.exc_info()
            line_number = tb.tb_lineno
            file_name = tb.tb_frame.f_code.co_filename
            print(f"ERROR in {file_name}, line {line_number}: {e}")
            sys.exit(1)
        
        # Step 3: Process traces

        # Step 3a - Create a path which is just a copy/unmoddified version the orginal code
        path_obj = CodePath("orignal", [], [], self.instructions)
        if path_obj is not None:
            self.paths.append(path_obj)

        # Step 3b - for each trace create a path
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