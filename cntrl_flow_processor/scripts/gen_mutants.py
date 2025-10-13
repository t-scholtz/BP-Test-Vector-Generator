import os
import sys
import traceback
from .analyzer import TraceAnalyzer, CodePath
from .extraction import DisassemblyFile


def clean_branch_list(path: CodePath):
    for pc, branch in path.branch_list.items():
        if len(branch) > 1:
            if all(branch):
                path.branch_list[pc] = [True]
            elif not any(branch):
                path.branch_list[pc] = [False]

def gen_mutant(filename:str ,path : CodePath, disassembly: DisassemblyFile):
    #gen mutant
            with open(filename, 'w') as f:
                
                for section in disassembly.sections:
                    #f.write(f"\n{section.name}:\n")
                    
                    for addr in sorted(section.instructions.keys()):
                        inst = section.instructions[addr]
                        
                        # Write label if present
                        if inst.label:
                            f.write(f"\n{inst.label}:\n")
                        
                        # Check for Branch overwrite
                        if addr in path.branch_list:
                            # if constant - replace
                            if len(path.branch_list[addr]) == 1:
                                if path.branch_list[addr][0]:
                                    ##TODO FIX _ EXTACT
                                    f.write(f"\tbeq  x0,x0,{inst.operands.split(',')[-1]}\n")
                                else:
                                    f.write(f"\tbne  x0,x0,{inst.operands.split(',')[-1]}\n")
                            else:
                                print("PROBLEM!!")
                                print(f"{addr} - {path.branch_list[addr]}")
                        # Write instruction or data
                        else:
                           f.write(f"\t{inst.full_instruction}\n")

def gen_mutants( output_folder: str = "output",analyzer: TraceAnalyzer = None):
        for path in analyzer.paths:
            filename = path.name + ".s"
            output_filepath = os.path.join(output_folder,filename)
            try:
                clean_branch_list(path)
                gen_mutant(output_filepath,path, analyzer.parser.disassembly)
            except Exception as e:
                print(f"Error generating mutants: {e}")
                traceback.print_exc()
                sys.exit(1)

            