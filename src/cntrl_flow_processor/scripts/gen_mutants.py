from html import parser
import os
import sys
import traceback
import copy
from .analyzer import TraceAnalyzer, CodePath
from asm_parser import ArchBase, Line, RISCVArch, arch_map


def clean_branch_list(path: CodePath):
    '''Clean branch list and jump list'''
    for pc, branch in path.branch_list.items():
        if len(branch) > 1:
            if all(branch):
                path.branch_list[pc] = [True]
            elif not any(branch):
                path.branch_list[pc] = [False]
    for pc, jmp in path.jump_list.items():
        if len(jmp) > 1:
            first_val = jmp[0]
            # Check if all elements are equal to the first one
            if all(val == first_val for val in jmp):
                path.jump_list[pc] = [first_val]

def gen_mutant(filename:str ,path : CodePath, analyzer: TraceAnalyzer  ):
    left_over = set()
    #gen mutant
    #Hardcoded specifications will need to change for hardward
    # f.write('.section .vectors, "ax"\n\t.word _start\n')
    # f.write("\t.word 0\n"*16)

    instructions = copy.deepcopy(analyzer.all_instructions)
    local_lookup = {line.address: line for line in instructions}

    for addr in sorted(analyzer.intr_look_up.keys()):
        inst = analyzer.intr_look_up[addr]
        
        # Check for Branch overwrite
        for addr in path.branch_list:
            # if constant - replace
            if len(path.branch_list[addr]) == 1:
                if path.branch_list[addr][0]:
                    analyzer.arch.set_true_branch(local_lookup[addr])
                else:
                    analyzer.arch.set_false_branch(local_lookup[addr])
            else:
                left_over.add(addr)
                analyzer.arch.set_tramp_jump(local_lookup[addr])
        # Check for Reg Jmp overwrite TODO Laer
        # elif addr in path.jump_list:
        #     if len(path.jump_list[addr]) == 1:
        #         if 'jr' == inst.mnemonic:
        #             f.write(f"\tj {path.jump_list[addr][0]} #replaced with const jmp\n") # DOTO double check this
        #         elif 'jalr' == inst.mnemonic:
        #             f.write(f"\tjal {inst.operands[0]}, {path.jump_list[addr][0]} #replaced with const jmp\n") # TODO double check this
        #         else:
        #             print("PROBLEM _ NEND TP HANDLE ")
        #             f.write(f"\t{inst.full_instruction}\n")
        #     else:
        #         print("PROBLEM!!")
        #         print(f"{addr} - {path.jump_list[addr]}")

    # Write instructions to file
    analyzer.arch.dump_to_file( instructions, filename)
    #If there are any left over branches that we couldn't resolve, we need to create trampolines for them
    tramp = []
    for line in path.trace_data:
        if line in left_over:
            tramp.append(line)
    #append traompolines to end of file
    with open(filename, 'a') as f:
        f.write(analyzer.arch.gen_tramp_jmp)
        
        


def gen_mutants( output_folder: str = "output",analyzer: TraceAnalyzer = None,):
        for path in analyzer.paths:
            filename = path.name + ".s"
            output_filepath = os.path.join(output_folder,filename)
            try:
                clean_branch_list(path)
                gen_mutant(output_filepath,path, analyzer)
            except Exception as e:
                print(f"Error generating mutants: {e}")
                traceback.print_exc()
                sys.exit(1)

            