import os
import sys
import traceback
from .analyzer import TraceAnalyzer, CodePath
from .extraction import DisassemblyFile, DisassemblyParser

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

def gen_mutant(filename:str ,path : CodePath, parser: DisassemblyParser  ):
    left_over = set()
    #gen mutant
    with open(filename, 'w') as f:

        #Hardcoded specifications will need to change for hardward
        # f.write('.section .vectors, "ax"\n\t.word _start\n')
        # f.write("\t.word 0\n"*16)
    
        for section in parser.disassembly.sections:
            f.write(f"\n.section {section.name}\n")
            
            for addr in sorted(section.instructions.keys()):
                inst = section.instructions[addr]
                
                # Write label if present
                if inst.label:
                    if "_start" in inst.label:
                            f.write("\n.globl _start")
                    f.write(f"\n{inst.label}:\n")
                
                # Check for Branch overwrite
                if addr in path.branch_list:
                    # if constant - replace
                    if len(path.branch_list[addr]) == 1:
                        if path.branch_list[addr][0]:
                            ##TODO FIX _ EXTACT
                            f.write(f"\t{parser.arch_config.true_branch}{inst.operands.split(',')[-1]}\n")
                        else:
                            f.write(f"\t{parser.arch_config.false_branch}{inst.operands.split(',')[-1]}\n")
                    else:
                        left_over.add(addr)
                        f.write(f"\t{parser.arch_config.tramp_jmp}\n")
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

                # Write instruction or data
                else:
                    f.write(f"\t{inst.full_instruction}\n")
        if len(left_over)>0:
            print(left_over)
            #extract all data for rest of path re-creation
            for line in path.trace_data:
                pc = int(line[parser.arch_config.get_pc_trace_id], 16)
                if pc in left_over:
                    print(pc)
                    print(path.branch_list[pc])
                    if path.branch_list[pc].pop(0):
                        #TODO NEED TO GET RESTURN DEST FOR MSP430 stuff !!
                        print(parser.disassembly.all_instructions[pc])
                        point = int(parser.disassembly.all_instructions[pc].dest, 16)
                    else:
                        point = pc + parser.arch_config.word_size
                    path.crit_path.append(int(point))

            inj_lines = parser.arch_config.get_pathcode
            f.write(inj_lines)
            
            for item in path.crit_path:
                f.write(f"\t.word 0x{item:08x}\n")


def gen_mutants( output_folder: str = "output",analyzer: TraceAnalyzer = None,):
        for path in analyzer.paths:
            filename = path.name + ".s"
            output_filepath = os.path.join(output_folder,filename)
            try:
                clean_branch_list(path)
                gen_mutant(output_filepath,path, analyzer.parser)
            except Exception as e:
                print(f"Error generating mutants: {e}")
                traceback.print_exc()
                sys.exit(1)

            