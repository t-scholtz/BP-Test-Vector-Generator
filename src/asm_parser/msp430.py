"""
arch/riscv.py - RISC-V architecture implementation.

Merges the prior RISCV parser class and RISCVArchitecture config class into
a single concrete subclass of ArchBase.
"""

from __future__ import annotations

import re
from typing import Dict, List, Optional, Set

from .base import ArchBase, Line


class MSP430Arch(ArchBase):
    """
    MSP430 architecture — parsing + code-gen in one place.
    """

    # ------------------------------------------------------------------
    # Compiled patterns (class-level, built once)
    # ------------------------------------------------------------------

    #    74:	f0 2b       	jnc	$-30     	;abs 0x56
    _INSN_RE = re.compile(r'^\s*([0-9a-fA-F]+):\s+((?:[0-9a-fA-F]{2}\s+)+)\s*\t+([a-z][a-z0-9._]*)(\s[^;]*)?(;(.*))?')

    #    blank line
    _BLANK_RE = re.compile(r'^\s*([0-9a-fA-F]+):\s+((?:[0-9a-fA-F]{2}\s+)+)\s*')

    # "000000c4 <getchar_uart>:"  or  "c4 <getchar_uart>:"
    _LABEL_RE = re.compile(
        r'^\s*([0-9a-fA-F]+)\s+<([^>]+)>:\s*$'
        )

    # "  40:   08 00  " — address + hex bytes, no mnemonic (data word)
    _DATA_RE = re.compile(
        r'^\s*([0-9a-fA-F]+):\s+'
        r'((?:[0-9a-fA-F]{2}\s)+)'
        r'\s*$'
    )

    # "  40:   .word 0xdeadbeef"  or  "  40:   1c 00   .word ..."
    _DIRECTIVE_RE = re.compile(
        r'^\s*([0-9a-fA-F]+):\s+'
        r'([0-9a-fA-F ]*?)\s*'          # optional hex bytes before directive
        r'(\.(?:[a-z]+))\s*'            # directive like .word .short .byte
        r'(.*?)$',                       # rest
        re.IGNORECASE
    )

    # "Disassembly of section .text.main:"
    _SECTION_RE = re.compile(
        r'^Disassembly of section ([^:]+):\s*$'
    )

    # ------------------------------------------------------------------
    # Identity
    # ------------------------------------------------------------------

    @property
    def name(self) -> str:
        return "msp430"

    @property
    def format_identifiers(self) -> List[str]:
        return  ['msp430', 'elf32-msp430']

    # ------------------------------------------------------------------
    # Register / instruction sets
    # ------------------------------------------------------------------

    @property
    def register_list(self) -> Set[str]:
        return {
            "r0", "r1", "r2", "r3", "r4", "r5", "r6", "r7",
            "r8", "r9", "r10", "r11", "r12", "r13", "r14", "r15",
            "PC", "SP" #Don't think this is ever used       
            }

    @property
    def branch_instructions(self) -> Set[str]:
        return { 'jc', 'jlo', 'jnc', 'jhc', 'jz', 'jeq', 'jnz', 'jne', 'jn', 'jge', 'jl' }
    
    @property
    def jump_instructions(self) -> Set[str]:
        return {'jmp','call'}
    
    @property
    def link_instructions(self) -> Set[str]:
        return {"call"}

    @property
    def return_instructions(self) -> Set[str]:
        return {"ret"}
    
    @property
    def cmp_instructions(self) -> Set[str]:
        return {"cmp"}
    
    @property
    def return_load_store(self) -> Set[str]:
        return {"push","pop"}
    
    def is_cmp(self, line: Line) -> bool:
        """True if *line* is a conditional branch."""
        return line.is_instruction and line.mnemonic in self.cmp_instructions

    # ------------------------------------------------------------------
    # Details
    # ------------------------------------------------------------------
    @property
    def word_size(self) -> int:
        return 2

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
        if not stripped or "#if" in raw[0:4] :
            return None

        # 2. Label  e.g.  "000000c4 <getchar_uart>:"
        m = self._LABEL_RE.match(stripped)
        if m:
            label = m.group(2)
            if '.' in label or '^' in label:
                label = label.replace('^','')
                if '.' in parent_label:
                    label = parent_label.split('.')[0]+ label
                else:
                    label = parent_label+ label
            return Line(
                raw=raw,
                kind="label",
                address=m.group(1).lstrip("0") or "0",
                label=label,
                section= parent_section,
                parent_label=parent_label,
            )
        # 4. Instruction  e.g.  "  3c:  088000ef  jal  c4 <getchar_uart>"
        m = self._INSN_RE.match(raw)
        if m:
            line_num = int(m.group(1), 16)
            encoding = m.group(2).strip().replace('  ',' ').strip()
            mnemonic = m.group(3).replace(' ','').strip()
            operands = m.group(4).replace(' ','').strip().split(',') if m.group(4) else None
            comment = m.group(5)

            target = None
            if comment and '0x' in comment:
                target = int(comment.split('0x')[-1],16)

            for i, op in enumerate(operands):
                op = op.replace('#',"").replace('$',"")
                operands[i] = op

            return Line(
                raw=raw,
                line_num=line_num,
                kind="instruction",
                address=m.group(1),
                encoding=encoding,
                mnemonic=mnemonic,
                operands=operands,
                parent_label=parent_label,
                section= parent_section,
                target= target,
            )

        m = self._BLANK_RE.match(raw)
        if m:
            line_num = int(m.group(1), 16)
            encoding = m.group(2).strip().replace('  ',' ')
            return Line(
                    raw=raw,
                    line_num=line_num,
                    kind="blank",
                    address=m.group(1),
                    encoding=encoding,
                    parent_label=parent_label,
                    section= parent_section,
                )


        
        # 6. section, ege Section .text:
        m = self._SECTION_RE.match(raw)
        if m:
            print("new section found")
            return Line(
                raw=raw,
                kind="section",
                section = m.group(1),
                parent_label=None,
            )

        print("Line is unkown - could not match")
        # 7. Unknown / comment / section header
        return Line(raw=raw, kind="unknown", parent_label=parent_label, section= parent_section,)
    
    def parse_dump(self, text: str) -> List[Line]:
        lines: List[Line] = []
        current_label: Optional[str] = None
        current_section: Optional[str] = None

        for raw in text:
            if "section .stack" in raw: #exit early
                return lines
            parsed = self.parse_line(raw, parent_label=current_label,parent_section =current_section)
            if parsed:
                lines.append(parsed)
                if parsed.is_label:
                    current_label = parsed.label
                if parsed.is_section:
                    current_section = parsed.section
        return lines
    
    def gen_line(self, line:Line) -> str:


        if line.kind == "label":
            return f"{line.label}:"
        if line.kind == "modified":
            ops = ", ".join(line.operands)
            return f"\t{line.mnemonic} {ops}"
        if line.kind == "instruction" or line.kind == "blank":
            bytes= ", ".join(f"0x{x}" for x in line.encoding.split(' '))
            out = f"\t.byte {bytes}"
            return out
        
        if 'section' in line.raw:
            if "text" in line.raw:
                return f".section .text\n.globl _cstart\n"
            return f".section {line.raw.split('section')[1]}"

        if not line.encoding:
            if line.kind == "unknown":
                return line.raw
        
        return f"\t.byte 0x{line.encoding}"

    def get_cmp_id(self, line:Line) -> str:
        '''Returns a string which represents this comparion - used to advoid duplicates'''
        return f"{','.join(line.operands)}"

    # ------------------------------------------------------------------
    # Instruction classification helpers
    # ------------------------------------------------------------------

    def extract_target_address(self, line: Line) -> int:
        """
        Return the numeric target address from a jump/branch Line.
        """
        if line.target:
            return line.target
        return None
    
    def extract_target_label(self, line: Line) -> str:
        """
        Return the target label from a jump/branch Line.

        Returns None for lines that are not jumps or branches.
        """
        if not (self.is_jump(line) or self.is_branch(line) or self.is_return(line)):
            return None
        match = re.search(r"<([^<>]+)>", line.operands[-1][1])
        return match.group(1) if match else None
    
    def get_dst_op(self, line:Line) -> str:
        return line.operands[-1].strip()
    
    def get_src_op(self, line:Line) -> List[str]:
        cleaned_list = []
        for op in line.operands[:-1]:
            if "@" in op:
                op = op.split('@')[-1]
            elif '(' in op:
                op = op.split('(')[-1].split(')')[0]
            cleaned_list.append(op)
        return cleaned_list


    # ------------------------------------------------------------------
    # Code-gen snippets
    # ------------------------------------------------------------------
    #TODO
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
        return "jmp"

    @property
    def setup_start_len(self) -> int:
        return int('4016',16) #TODO

    @property
    def setup_start(self) -> str:
        return """\
.section .text
.globl _start

_start:
    call getchar_uart
    jmp main
_exit:
    jmp	_exit  
"""

		
    @property
    def setup_end(self) -> str:
        return """
    ret
getchar_uart:
    .byte 0x1c, 0x42, 0x02, 0x00  ;#mov	&0x0002,r12	;0x0002
	.byte 0x1d, 0x42, 0x04, 0x00  ;#mov	&0x0004,r13	;0x0004
	.byte 0x30, 0x41 ;# ret	
main:
"""

    @property
    def io_test(self) -> str:
        return """\
TODO IO test
"""

    @property
    def ret_test(self) -> str:
        return """\
TODO ret test
"""

    @property
    def lwsw_test(self) -> str:
        return """\
TODO LWSW test
"""

    @property
    def setup_tramp(self) -> str:
        return """\
TODO setup_tramp
"""

    # ------------------------------------------------------------------

    def set_reg_to_input(self, reg: str) -> str:
        """Emit a move from a0 (getchar result) into *reg*."""
        return f"\t mov r13,{reg}"

    def format_pc_to_mem(self, mem: int) -> str:
        """Take mem like "c4" and format it as a .word directive with proper padding."""
        return "TODO format_pc_to_mem"
    
    def out_jump(self, line:Line, jmp:int, file:str):
        print(f"Gen jump - {line}")
        target = jmp
        j = line.mnemonic
        
        if (target< int('4030',16)):
            print(f"Skip")
            return

        if line.target:
            #do somthing else
            pass

        dis = int(line.operands[-1],16)

        if dis < (target< int('4040',16)):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write(f"{j} L1 #0x{target:x}\n")
            f.write('_exit:\n')
            f.write('jmp _exit\n')
            pc = int('4030',16)
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc == target):
                    f.write("L1:\n")
                    f.write(f"jal L2 #0x{dis:x}\n")
                    f.write("jmp _exit\n")
                    pc+=self.word_size
                    wait_target = False
                elif( pc == dis):
                    f.write("L2:\n")
                    f.write("ret\n")
                    wait_dest = False
                else:
                    f.write('nop\n')
                pc+=self.word_size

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


