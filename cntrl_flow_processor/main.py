"""
Main RISC-V Trace Analysis Script
Processes disassembly files and trace CSV files for execution analysis
"""
import sys
import csv
from pathlib import Path
from typing import List, Dict, Tuple, Optional

from scripts.extraction import RISCVDisassemblyParser, Instruction


# Branch and set instruction mnemonics
BRANCH_INSTRUCTIONS = {
    'beq', 'beqz', 'bne', 'bnez', 'blt', 'bltu', 'bltz', 
    'bgt', 'bgtu', 'bgtz', 'ble', 'bleu', 'blez', 'bge', 'bgeu', 'bgez'
}

#SET_INSTRUCTIONS = {'slt', 'slti', 'sltu', 'sltiu', 'seqz', 'snez', 'sltz', 'sgtz'}


class CodePath:
    """Stores a Path taken through the code with branch and coverage analysis"""
    
    def __init__(self,name: str,path: List[int], trace_data: List[Dict], instructions: Dict[int, Instruction] = None):
        self.name = name
        self.path = path
        self.trace_data = trace_data
        self.branch_list: Dict[int, List[bool]] = {}  # PC -> branch taken (True/False)
        self.set_list: Dict[int, int] = {}      # PC -> result value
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

                # if instr.mnemonic in SET_INSTRUCTIONS:
                #     # TODO: Extract result register value from trace_data
                #     # For now, mark that we encountered a set instruction
                #     self.set_list[current_pc] = 0
    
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
    
    def find_files(self) -> Tuple[Path, List[Path]]:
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
        self.instructions = self.parser.parse_file(str(self.disassembly_file))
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
                
                path_obj = CodePath(trace_file.name.split('.')[0], pc_values, trace_data, self.instructions)
                
                print(f"  Entries: {len(pc_values)}")
                print(f"  Path: 0x{path_obj.path[0]:x} → 0x{path_obj.path[-1]:x}")
                print(f"  Coverage: {len(path_obj.coverage)}/{len(self.instructions)} ({len(path_obj.coverage)/len(self.instructions)*100:.1f}%)")
                print(f"  Branches: {len(path_obj.branch_list)}")

                return path_obj
            
        except FileNotFoundError:
            print(f"  ERROR: File not found")
            return None
        except Exception as e:
            print(f"  ERROR: {e}")
            print(e)
            return None
    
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
            sys.exit(1)
        
        # Step 2: Load disassembly
        try:
            self.load_disassembly()
        except Exception as e:
            print(f"ERROR: {e}")
            sys.exit(1)
        
        # Step 3: Process traces
        try:
            for trace_file in self.trace_files:
                path_obj = self.process_trace_file(trace_file)
                if path_obj is not None:
                    self.paths.append(path_obj)
            
            print(f"\n{'='*60}")
            print(f"Successfully processed {len(self.paths)} path(s)")
            print(f"{'='*60}\n")
        except Exception as e:
            print(f"ERROR: {e}")
            sys.exit(1)

    def gen_tests(self):
        OUTPUT_DIR = "output"
        #clean out output dir
        for path in self.paths:
            with open(f"{OUTPUT_DIR}/{path.name}.s",'w') as f:
                for line in self.instructions:
                    f.write(f"{line} - {self.instructions.get(line)}\n")


def main():
    if len(sys.argv) < 2:
        print("Usage: python main.py <input_directory>")
        print("Example: python main.py input/tHold/")
        sys.exit(1)
    
    analyzer = TraceAnalyzer(sys.argv[1])
    analyzer.run()
    analyzer.gen_tests()

    #Create new test programs using path data

    #Maybe do a coverage check or somthing?


if __name__ == "__main__":
    main()