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
    instructions = copy.deepcopy(analyzer.all_instructions)
    local_lookup = {line.line_num: line for line in instructions if line.line_num is not None}
        # Check for Branch overwrite
    for addr in path.branch_list:
        inst = local_lookup[addr]
        # if constant - replace
        if len(path.branch_list[addr]) == 1:
            if path.branch_list[addr][0]:
                analyzer.arch.set_true_branch(inst)
            else:
                analyzer.arch.set_false_branch(inst)
        else:
            left_over.add(addr)
    for tramp in left_over:
        analyzer.arch.set_tramp_jump(local_lookup[tramp])

        # TODO - Check for jump overwrite - case of Jump register eg JR

    # Write instructions to file
    analyzer.arch.dump_to_file( instructions, filename)
    #If there are any left over branches that we couldn't resolve, we need to create trampolines for them
    tramp_list = []
    flag = False
    for pc in path.path:
        if flag:
            flag = False
            tramp_list.append(pc)
        if pc in left_over:
            flag=True #save next value - jump to record
        
    #append traompolines to end of file
    with open(filename, 'a') as f:
        f.write(analyzer.arch.setup_tramp)
        for line in tramp_list:
            f.write(f"\t{analyzer.arch.format_pc_to_mem(line)}\n")
        f.write(analyzer.arch.end_tramp)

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

            