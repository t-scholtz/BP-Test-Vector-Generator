"""
arch/riscv.py - RISC-V architecture implementation.

Merges the prior RISCV parser class and RISCVArchitecture config class into
a single concrete subclass of ArchBase.
"""

from __future__ import annotations

import re
from typing import Dict, List, Optional, Set

from .base import ArchBase, Line


class RISCVArch(ArchBase):
    """
    RISC-V architecture — parsing + code-gen in one place.

    Supports objdump listings produced by riscv32/riscv64 binutils.
    Handles both 32-bit (standard) and 16-bit (compressed, 'C' extension)
    encodings as they appear in objdump output.
    """

    # ------------------------------------------------------------------
    # Compiled patterns (class-level, built once)
    # ------------------------------------------------------------------

    # "  3c:   088000ef          jal   c4 <getchar_uart>"
    _INSN_RE = re.compile(
        r'^\s*([0-9a-fA-F]+):\s+([0-9a-fA-F]+)\s+([a-z][a-z0-9._]*)\s*(.*)$'
    )

    # "000000c4 <getchar_uart>:"  or  "c4 <getchar_uart>:"
    _LABEL_RE = re.compile(
        r'^\s*([0-9a-fA-F]+)\s+<([^>]+)>:\s*$'
    )

    # "  40:   08 00             " — address + hex bytes, no mnemonic
    _DATA_RE = re.compile(
        r'^\s*([0-9a-fA-F]+):\s+((?:[0-9a-fA-F]{2}\s)+)\s*$'
    )

    # "  40:   .word 0xdeadbeef"
    _DIRECTIVE_RE = re.compile(
        r'^\s*([0-9a-fA-F]+):\s+([0-9a-fA-F ]+)\s+(\.(?:[a-z]+))\s*(.*)$'
    )

    # "Disassembly of section .rodata:" or "Disassembly of section .text.memcpy:"
    _SECTION_RE = re.compile(
        r'^Disassembly of section ([^:]+):\s*$'
    )

    # ------------------------------------------------------------------
    # Identity
    # ------------------------------------------------------------------

    @property
    def name(self) -> str:
        return "riscv"

    @property
    def format_identifiers(self) -> List[str]:
        return [
            "riscv",
            "elf32-littleriscv",
            "elf64-littleriscv",
            "elf32-bigriscv",
        ]

    # ------------------------------------------------------------------
    # Register / instruction sets
    # ------------------------------------------------------------------

    @property
    def register_list(self) -> Set[str]:
        return {
            # numeric names
            "x0",  "x1",  "x2",  "x3",  "x4",  "x5",  "x6",  "x7",
            "x8",  "x9",  "x10", "x11", "x12", "x13", "x14", "x15",
            "x16", "x17", "x18", "x19", "x20", "x21", "x22", "x23",
            "x24", "x25", "x26", "x27", "x28", "x29", "x30", "x31",
            # ABI names
            "zero", "ra", "sp", "gp", "tp",
            "t0", "t1", "t2",
            "s0", "s1",
            "a0", "a1", "a2", "a3", "a4", "a5", "a6", "a7",
            "s2", "s3", "s4", "s5", "s6", "s7", "s8", "s9", "s10", "s11",
            "t3", "t4", "t5", "t6",
            # fp register ABI names
            "fp",
        }

    @property
    def branch_instructions(self) -> Set[str]:
        return {
            "beq", "beqz",
            "bne", "bnez",
            "blt", "bltu", "bltz",
            "bgt", "bgtu", "bgtz",
            "ble", "bleu", "blez",
            "bge", "bgeu", "bgez",
        }

    @property
    def cmp_instructions(self) -> Set[str]:
        return {"beq", "beqz",
            "bne", "bnez",
            "blt", "bltu", "bltz",
            "bgt", "bgtu", "bgtz",
            "ble", "bleu", "blez",
            "bge", "bgeu", "bgez",}
    

    @property
    def jump_instructions(self) -> Set[str]:
        return {"j", "jal", "jr", "jalr", "call"}
    
    @property
    def link_instructions(self) -> Set[str]:
        return { "jal", "jalr", "call"}

    @property
    def return_instructions(self) -> Set[str]:
        return {"ret", "jr"}
    
    @property
    def return_load_store(self) -> Set[str]:
        return {"lw","lh","lhu","lb","lbu" ,"sw", "sh","sb"}

    # ------------------------------------------------------------------
    # Details
    # ------------------------------------------------------------------
    @property
    def word_size(self) -> int:
        return 4

    # ------------------------------------------------------------------
    # Parsing
    # ------------------------------------------------------------------

    def parse_line(self, raw: str, parent_label: Optional[str] = None, parent_section: Optional[str] = None) -> Line:
        """
        Parse one raw objdump text line into a Line object.

        Classification priority:
          1. blank
          2. label
          3. directive  (.word, .half, .byte …)
          4. instruction
          5. data-only  (address + hex bytes, no mnemonic)
          6. section
          7. unknown
        """
        stripped = raw.strip()

        # 1. Blank
        if not stripped or "#if" in raw[0:4] or "..." in stripped :
            return None

        # 2. Label  e.g.  "000000c4 <getchar_uart>:"
        m = self._LABEL_RE.match(stripped)
        if m:
            return Line(
                raw=raw,
                kind="label",
                address=m.group(1).lstrip("0") or "0",
                label=m.group(2),
                section= parent_section,
                parent_label=parent_label,
            )
        

        # 3. Directive  e.g.  "  40:  08 00  .word 0x..."
        m = self._DIRECTIVE_RE.match(raw)
        if m:
            line = int(raw.split(":")[0],16)
            operands = _split_operands(m.group(4))
            return Line(
                raw=raw,
                line_num=line,
                kind="directive",
                address=m.group(1),
                encoding=m.group(2).strip(),
                mnemonic=m.group(3),
                operands=operands,
                section= parent_section,
                parent_label=parent_label,
            )

        # 4. Instruction  e.g.  "  3c:  088000ef  jal  c4 <getchar_uart>"
        m = self._INSN_RE.match(raw)
        if m:
            line_num = int(raw.split(":")[0], 16)
            mnemonic = m.group(3)
            operands = _split_operands(m.group(4))

            is_branch_or_jump = (
                mnemonic in self.branch_instructions
                or mnemonic in self.jump_instructions
                or mnemonic in self.return_instructions
            )
            label=None
            for i, op in enumerate(operands):
                # Strip label annotations: "70 <getchar_uart>" -> "70"
                if "<" in op:
                    op,label = op.split("<")
                    op=op.strip()
                    label = label.split(">")[0].strip()
                # Strip inline comments: "addr # comment" -> "addr"
                if "#" in op:
                    op = op.split("#")[0].strip()
                operands[i] = op

            # Only prefix the target address with 0x for jumps/branches.
            # Leave offsets like 12(sp), -16, immediates etc. untouched.
            if is_branch_or_jump and operands:
                last = operands[-1]
                if last not in self.register_list and not last.startswith("0x"):
                    operands[-1] = f"0x{last}"

            return Line(
                raw=raw,
                line_num=line_num,
                kind="instruction",
                address=m.group(1),
                encoding=m.group(2),
                mnemonic=mnemonic,
                operands=operands,
                parent_label=parent_label,
                section= parent_section,
                target= label,
            )

        # 5. Data-only  e.g.  "  40:  08 00  "
        m = self._DATA_RE.match(raw)
        if m:
            line = int(raw.split(":")[0],16)
            return Line(
                raw=raw,
                line_num=line,
                kind="data",
                address=m.group(1),
                encoding=m.group(2).strip(),
                section= parent_section,
                parent_label=parent_label,
            )
        
        # 6. section, ege Section .text:
        m = self._SECTION_RE.match(raw)
        if m:
            return Line(
                raw=raw,
                kind="section",
                section = m.group(1),
                parent_label=None,
            )

        # 7. Unknown / comment / section header
        return Line(raw=raw, kind="unknown", parent_label=parent_label, section= parent_section,)
    
    def gen_line(self, line:Line) -> str:


        if line.kind == "label":
            return f"{line.label}:"
        if line.kind == "modified":
            ops = ", ".join(line.operands)
            return f"\t{line.mnemonic} {ops}"
        if line.kind == "instruction":
            return f"\t.word 0x{line.encoding}"
        
        if 'section' in line.raw:
            if "text" in line.raw:
                return f".section .text\n.globl _start\n"
            return f".section {line.raw.split('section')[1]}"

        if not line.encoding:
            if line.kind == "unknown":
                return line.raw

        #Otherwise assume raw data
        if(len(line.encoding) == 8):
            return f"\t.word 0x{line.encoding}"
        if(len(line.encoding) == 4):
            return f"\t.half 0x{line.encoding}"
        if(len(line.encoding) >8 ):
            return f"\t.word 0x{line.encoding.split(' ')[0]}\n\t.word 0x{line.encoding.split(' ')[1]}"

        return f"\t.word 0x{line.encoding}"

    def get_cmp_id(self, line:Line) -> str:
        '''Returns a string which represents this comparion - used to advoid duplicates'''
        return f"{line.mnemonic} {','.join(line.operands[:-1])}"

    # ------------------------------------------------------------------
    # Instruction classification helpers
    # ------------------------------------------------------------------

    def extract_target_address(self, line: Line) -> int:
        """
        Return the numeric target address from a jump/branch Line.

        Handles forms like:
          ``c4 <getchar_uart>``   -> "c4"
          ``3c <main+0x24>``      -> "3c"
          ``a0``                  -> None   (register-indirect)

        Returns None for lines that are not jumps or branches.

        In RISC-V assembly the branch/jump target is always the *last* operand,
        so we check from the end to avoid misidentifying register names like
        ``a0`` as hex addresses on earlier operands.
        """

        print(f"Called extract_target_address for {line}")

        if not (self.is_jump(line) or self.is_branch(line) or self.is_return(line)):
            return None
        return int(line.operands[-1],16)
    
    def extract_target_label(self, line: Line) -> Optional[str]:
        """
        Return the target label from a jump/branch Line (e.g. "getchar_uart"),
        or None if no label annotation is present or the line is not a jump/branch.
        """
        if not (self.is_jump(line) or self.is_branch(line) or self.is_return(line)):
            return None
        if line.target:
            return line.target if isinstance(line.target, str) else None
        # Fallback: search the raw text for <label> annotations
        match = re.search(r"<([^<>]+)>", line.raw)
        return match.group(1) if match else None


    # ------------------------------------------------------------------
    # Code-gen snippets
    # ------------------------------------------------------------------
    
    def set_true_branch(self,line: Line) :
        line.mnemonic = 'beq'
        line.operands = ['x0', 'x0', line.target]
        line.kind = "modified"
    
    def set_false_branch(self,line: Line) :
        line.mnemonic = 'bne'
        line.operands = ['x0', 'x0',line.target]
        line.kind = "modified"

    def set_tramp_jump(self,line: Line) :
        line.mnemonic = 'j'
        line.operands = ['path_cntrl']
        line.kind = "modified"
    # ------------------------------------------------------------------
    @property
    def jmp(self) -> int:
        return "j"
    
    @property
    def setup_start_len(self) -> int:
        return 5*4

    @property
    def setup_start(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tjal\tgetchar_uart
\tj\tmain

_exit:
\tebreak
\tj\t_exit
"""

    @property
    def setup_end(self) -> str:
        return """\
\tj _exit

getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret
main:
"""

    @property
    def io_test(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tjal\tgetchar_uart
\tjal\tputchar_uart
\tnop
\tj\t_exit

_exit:
\tebreak
\tj\t_exit

getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret

putchar_uart:
\tlui\ta5,0x40000
\tsw\ta0,4(a5)
\tret
"""

    @property
    def ret_test(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tjal\tgetchar_uart
\tmv\tra, a0
\tjalr\tx0, ra, 0
\tj\t_exit

_exit:
\tebreak
\tj\t_exit

getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret
"""

    @property
    def lwsw_test(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tlui\tsp,0x60
\tjal\tgetchar_uart
\tsw\ta0, -4(sp)
\tlw\ta0, -4(sp)
\tsh\ta0, -4(sp)
\tlh\ta0, -4(sp)
\tsb\ta0, -4(sp)
\tlb\ta0, -4(sp)
\tjal\tgetchar_uart
\tmv\tsp, a0
\tli\tsp, 0x7fffc
\tsw\ta0, 0(sp)
\tlw\ta0, 0(sp)
\tsh\ta0, 0(sp)
\tlh\ta0, 0(sp)
\tsb\ta0, 0(sp)
\tlb\ta0, 0(sp)
\tli\tsp, 0x00000
\tjal\tgetchar_uart
\tsw\ta0, 0(sp)
\tlw\ta0, 0(sp)
\tsh\ta0, 0(sp)
\tlh\ta0, 0(sp)
\tsb\ta0, 0(sp)
\tlb\ta0, 0(sp)
\tli\ta1, 0x600
\tsw\ta0, 0(a1)
\tlw\ta0, 0(a1)
\tsh\ta0, 0(a1)
\tlh\ta0, 0(a1)
\tsb\ta0, 0(a1)
\tlb\ta0, 0(a1)
\tjal\tgetchar_uart
\tsw\ta0, 2044(a1)
\tlw\ta0, 2044(a1)
\tli\ta1, 0x2000
\tsw\ta0, -2048(a1)
\tlw\ta0, -2048(a1)
\tli\tsp, 0x0000
\tlui\tsp,0x60
\tli\tra,0x0
\tsw\tra, 0-4(sp)
\tlw\tra, 0-4(sp)
\tjal\tgetchar_uart
\tmv\tra, a0
\tsw\tra, 0-8(sp)
\tlw\tra, 0-8(sp)
\tmv\tsp, a0
\tnop
\tj\t_exit

_exit:
\tebreak
\tj\t_exit

getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret
"""

    @property
    def setup_tramp(self) -> str:
        return """\
.section .inj, "ax"     # executable, alloc
.global path_cntrl
path_cntrl:
addi  sp, sp, -12       # allocate stack frame (multiple of 4)
    sw    s1, 8(sp)
    sw    s2, 4(sp)

    la    s1, counter       # t1 <- address of counter
    lw    t6, 0(s1)         # t6 <- counter
    addi  s2, t6, 1         # t6 <- t6 + 1
    sw    s2, 0(s1)         # store updated counter back

    add   s2, t6, t6
    add   t6, s2, s2
    la    s1, jump_table    # base address of table
    add   s1, s1, t6        # t1 <- &jump_table[index]
    lw    t6, 0(s1)         # t6 <- target_address (t6 now holds the jump target)

    lw    s2, 4(sp)
    lw    s1, 8(sp)

    addi  sp, sp, 12        # deallocate stack frame
    jalr  x0, 0(t6)

    .section .inj_path, "aw"      # make data allocatable, writable (may need exec+write for some setups)
counter:
    .word 0x00000000

jump_table:
"""

    # ------------------------------------------------------------------

    def set_reg_to_input(self, reg: str) -> str:
        """Emit a move from a0 (getchar result) into *reg*."""
        return f"mv\t{reg},a0"

    def format_pc_to_mem(self, mem: int) -> str:
        """Take mem like "c4" and format it as a .word directive with proper padding."""
        return f".word 0x{mem:08x}"
    

    def out_jump(self, line:Line, jmp:int, file:str):
        target = jmp
        j = line.mnemonic
        dis = int(line.operands[-1],16)
        if (target<20 or dis < 24):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write(f"{j} L1 #0x{target:x}\n")
            f.write('_exit:\n')
            f.write('ebreak\n')
            f.write('j 0x14\n')
            pc = 12
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc == target):
                    f.write("L1:\n")
                    f.write(f"jal L2 #0x{dis:x}\n")
                    f.write("j _exit\n")
                    pc+=self.word_size
                    wait_target = False
                elif( pc == dis):
                    f.write("L2:\n")
                    f.write("ret\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=self.word_size

    def out_code_block(self, block:List[int] ,file:str,intr_look_up:Dict[int:Line], end_line):
        ops_def = set()
        ops_to_def = set()
        to_write: List[str] =[]
        start_line = block[0]

        if start_line < self.setup_start_len: #magic number for setup code lenght
            return
        for instr in block:
            line: Line = intr_look_up[instr]
            #change lw,sw, and branches to NOP (maybe better if force all branches to false?)
            if line.mnemonic in self.return_load_store or line.mnemonic in self.branch_instructions or line.mnemonic in self.cmp_instructions:
                to_write.append('nop')
            else:
          
                to_write.append(self.gen_line(line))
                if line.operands:
                    dest = self.get_dst_op(line)
                    #look at operands in instruction, check if we have seen it before, it not we need to define it
                    if line.operands and dest in self.register_list:
                        if dest not in ops_to_def: #if reg is assigned value doesn't need to be def
                            if dest not in self.get_src_op(line):   #unless it is dependant on self, eg add r1,r1,r1 but not add r1 ,r2,r3
                                ops_def.add(dest)
                            else:
                                ops_to_def.add(dest)
                    
                    for op in self.get_src_op(line):
                        if op in self.register_list:
                            if op not in ops_def:
                                ops_to_def.add(op)

        with open(f"output/{file}.s", 'w') as f:
            #write setup
            f.write(self.setup_start)
            line_count = self.setup_start_len
            
            line_count+=self.word_size
            while(line_count < start_line and line_count <= end_line):
                line_count+=self.word_size
                f.write("\tnop\n")
            f.write("codeblock:\n")
            #Copy code
            for instr in to_write:
                f.write(instr+"\n")

            #write return + setup
            f.write(self.setup_end)
            for operand in ops_to_def:
                f.write(self.set_reg_to_input(operand)+"\n")
                line_count+=self.word_size
            f.write(f"\t{self.jmp} codeblock\n") 

    def out_branch(self, line:Line, target:int, file:str):
        dis = int(line.operands[-1],16)
        if (target<20 or dis < 20):
            return
        with open(file, "w") as f:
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
                pc+=self.word_size
    
    def out_cmp(self, branch:str, line: Line, outfile: str ):
         with open(outfile, 'w') as f:
            #write setup
            f.write(self.setup_start)
            #set operand x
            f.write(self.setup_end)
            if line is not None:
                for operand in line.operands[:-1]:
                    f.write(self.set_reg_to_input(operand)+"\n")
                f.write(f"\t{branch}, _exit\n")
            else:
                if 'z' in branch:
                    f.write(f"\t{branch} a0,  _exit\n")
                else:
                    f.write(f"\t{branch} a0, a0,  _exit\n")

    # ------------------------------------------------------------------
    # Elf-ISA-Analyser ELF-based instruction conversion
    # ------------------------------------------------------------------

    def _insn_to_line(self, insn, section_name: str, parent_label) -> "Line":
        """
        RISC-V-specific Instruction → Line conversion.

        Encoding is formatted as the 32-bit instruction word (little-endian
        assembly into a single hex string), matching classic objdump output.
        Branch/jump target operands are normalised to '0x<hex>' strings so
        extract_target_address() can parse them with int(..., 16).
        """
        from .base import Line as _Line
        # Build encoding: reassemble raw bytes as a little-endian word
        if insn.raw_bytes:
            word = int.from_bytes(insn.raw_bytes, 'little')
            encoding = f"{word:0{insn.size * 2}x}"
        else:
            encoding = ""

        operands = [op.strip() for op in insn.op_str.split(',') if op.strip()] if insn.op_str else []

        mnemonic = insn.mnemonic
        target = ""
        is_branch_or_jump = (
            mnemonic in self.branch_instructions
            or mnemonic in self.jump_instructions
            or mnemonic in self.return_instructions
        )

        if is_branch_or_jump and operands:
            last = operands[-1]
            if last not in self.register_list:
                try:
                    val = int(last, 0)   # handles "0x1c" or plain decimal
                    operands[-1] = f"0x{val:x}"
                    target = operands[-1]
                except ValueError:
                    pass

        return _Line(
            raw=f"  {insn.address:x}:\t{encoding}\t{mnemonic}\t{insn.op_str}",
            line_num=insn.address,
            kind="instruction",
            section=section_name,
            address=f"{insn.address:x}",
            encoding=encoding,
            mnemonic=mnemonic,
            operands=operands,
            parent_label=parent_label,
            target=target,
            op_str=insn.op_str,
            regs_read=list(insn.regs_read),
            regs_write=list(insn.regs_write),
            size=insn.size,
            raw_bytes=insn.raw_bytes,
        )

# ---------------------------------------------------------------------------
# Module-level helpers
# ---------------------------------------------------------------------------

def _split_operands(operands_str: str) -> List[str]:
    """
    Split a raw operand string by commas, keeping angle-bracket tokens intact.
    E.g. "a0,c4 <getchar_uart>" -> ["a0", "c4 <getchar_uart>"]
    """
    if not operands_str:
        return []
    parts = re.split(r',\s*', operands_str.strip())
    return [p.strip() for p in parts if p.strip()]



