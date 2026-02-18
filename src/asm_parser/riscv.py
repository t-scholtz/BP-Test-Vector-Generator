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
    def jump_instructions(self) -> Set[str]:
        return {"j", "jal", "jr", "jalr", "call"}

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

    def parse_line(self, raw: str, parent_label: Optional[str] = None) -> Line:
        """
        Parse one raw objdump text line into a Line object.

        Classification priority:
          1. blank
          2. label
          3. directive  (.word, .half, .byte …)
          4. instruction
          5. data-only  (address + hex bytes, no mnemonic)
          6. unknown
        """
        stripped = raw.strip()

        # 1. Blank
        if not stripped:
            return None

        # 2. Label  e.g.  "000000c4 <getchar_uart>:"
        m = self._LABEL_RE.match(stripped)
        if m:
            return Line(
                raw=raw,
                kind="label",
                address=m.group(1).lstrip("0") or "0",
                label=m.group(2),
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
                parent_label=parent_label,
            )

        # 6. Unknown / comment / section header
        return Line(raw=raw, kind="unknown", parent_label=parent_label)
    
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
        return f"TODO - {line.raw}"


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
        if not (self.is_jump(line) or self.is_branch(line) or self.is_return(line)):
            return None
        return int(line.operands[-1],16)
    
    def extract_target_label(self, line: Line) -> str:
        """
        Return the target label from a jump/branch Line.

        Returns None for lines that are not jumps or branches.
        """
        if not (self.is_jump(line) or self.is_branch(line) or self.is_return(line)):
            return None
        match = re.search(r"<([^<>]+)>", line.operands[-1][1])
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
    def setup_start_len(self) -> int:
        return 9*4

    @property
    def setup_start(self) -> str:
        return """\
.section .text
.globl _start

_start:
\tlui\tsp,0x60
\tjal\tgetchar_uart
\tj\tmain
\tj\t_exit

getchar_uart:
\tlui\ta5,0x40000
\tlw\ta0,0(a5)
\tret

_exit:
\tebreak
\tj\t_exit

main:
"""

    @property
    def setup_end(self) -> str:
        return """\
\tj _exit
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
\tmv\tsp, a0
\tli\tsp, 0x7fffc
\tsw\ta0, 0(sp)
\tlw\ta0, 0(sp)
\tli\tsp, 0x00000
\tsw\ta0, 0(sp)
\tlw\ta0, 0(sp)
\tli\ta1, 0x600
\tsw\ta0, 0(a1)
\tlw\ta0, 0(a1)
\tsw\ta0, 2044(a1)
\tlw\ta0, 2044(a1)
\tli\ta1, 0x2000
\tsw\ta0, -2048(a1)
\tlw\ta0, -2048(a1)
\tli\tsp, 0x00000
\tli\tra,0x0
\tsw\tra, 0(sp)
\tlw\tra, 0(sp)
\tjal\tgetchar_uart
\tmv\tra, a0
\tsw\tra, 0(sp)
\tlw\tra, 0(sp)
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
    sw    t1, 8(sp)
    sw    t2, 4(sp)

    la    t1, counter       # t1 <- address of counter
    lw    t6, 0(t1)         # t6 <- counter
    addi  t2, t6, 1         # t6 <- t6 + 1
    sw    t2, 0(t1)         # store updated counter back

    slli  t6, t6, 2         # index * 4 (word size)
    la    t1, jump_table    # base address of table
    add   t1, t1, t6        # t1 <- &jump_table[index]
    lw    t6, 0(t1)         # t6 <- target_address (t6 now holds the jump target)

    lw    t2, 4(sp)
    lw    t1, 8(sp)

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