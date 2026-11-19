"""
arch_defs/msp430/msp430.py

MSP430 implementation of SyntaxArch.
Stub — out_* methods are not yet implemented.
"""
from __future__ import annotations
from ast import Dict, List
import os
import sys

from arch_defs.base.base import SyntaxArch
from arch_defs.riscv.info import mem_ops
from data_classes.instruction import Instruction



# Safe source addresses for kept @Rn+ operands (see out_code_block): 0x1600 is
# RAM, 0xE9FE is ROM; every bit differs, and both are even for word accesses.
_AUTOINC_BASES = (0x1600, 0xE9FE)

class MSP430SyntaxGen(SyntaxArch):
    """
    MSP430 mutant / test-vector generation.

    Properties and out_* methods mirror the old MSP430Arch code-gen in
    asm_parser(old)/msp430.py and will be ported here incrementally.
    """

    @property
    def name(self) -> str:
        return "msp430"
    
    @property
    def word_size(self) -> int:
        return 2

    @property
    def setup_start_len(self) -> int:
        return int("401e", 16)
    
    @property
    def pc_trace_id(self) -> str:
        """Trace PC counter line name"""
        return "r0"
    
    @property
    def cond_setup(self) -> str:
        return {
            # [Force jump TAKEN, Force jump NOT TAKEN]
            'jeq': ['cmp r3, r3', 'cmp r0, r3'],   # Z=1: r3==r3 always equal       | Z=0: r0!=r3
            'jz':  ['cmp r3, r3', 'cmp r0, r3'],   # Z=1: same as jeq               | Z=0: same as jne
            'jne': ['cmp r0, r3', 'cmp r3, r3'],   # Z=0: r0 != r3                  | Z=1: r3==r3
            'jnz': ['cmp r0, r3', 'cmp r3, r3'],   # Z=0: same as jne               | Z=1: same as jeq
            'jnc': ['BIC #1,SR', 'BIS #1,SR'],   # C=0: r3(0) - r0, no borrow     | C=1: r0 - r3, borrow set
            'jlo': ['BIC #1,SR', 'BIS #1,SR'],   # C=0: same as jnc               | C=1: same as jc
            'jc':  ['BIS #1,SR', 'BIC #1,SR'],   # C=1: r3(0) - r0, borrow set    | C=0: r0(PC) - r3(0), no borrow
            'jhs': ['BIS #1,SR', 'BIC #1,SR'],   # C=1: same as jc                | C=0: same as jnc
            'jn':  ['cmp r0, r3', 'cmp r3, r3'],   # N=1: r0 - r3 sets negative     | N=0: r3==r3, result 0
            'jge': ['cmp r3, r0', 'cmp r0, r3'],   # N=V=0: r3(0)-r0, no overflow   | N^V=1: r0-r3 sets N
            'jl':  ['cmp r0, r3', 'cmp r3, r0'],   # N^V=1: r0-r3 sets N            | N=V=0: r3(0)-r0 clear
        }
    

    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def control_compress(self, cmps: List[int], branches: List[int]) -> List[int]:
        return  cmps

    def compress_trampoline(self, trampoline_list: List[int]) -> List[int]:
        """
        Run-length encode consecutive repeats in the trampoline target list.

        A run of N identical targets in a row (e.g. a loop body branch hit
        repeatedly) is written as [target, N] instead of [target] * N. The
        count word is safely distinguishable from a real target address at
        runtime because it is always < 0x1000 — msp430 program code/data
        always lives above 0x4000 (Harvard memory map), so a jump_table
        word whose top hex digit is 0 can never be a legitimate target and
        is unambiguously a run-length marker instead. path_cntrl's
        dispatcher (see setup_tramp) decodes this on the fly.
        """
        MAX_RUN = 0x0FFF  # keep the marker word's top nibble at 0
        compressed: List[int] = []
        i = 0
        n = len(trampoline_list)
        while i < n:
            target = trampoline_list[i]
            run = 1
            while i + run < n and trampoline_list[i + run] == target:
                run += 1
            i += run
            while run > 0:
                chunk = min(run, MAX_RUN)
                compressed.append(target)
                if chunk > 1:
                    compressed.append(chunk)
                run -= chunk
        return compressed
    
    @property
    def branch_size(self) -> int:
        return 4

    def set_true_branch(self,branch: Instruction ) -> str :
        return f'jmp ${ branch.target - branch.line_num }; Jump target is 0x{branch.target:4x}' 
    
    def set_false_branch(self,branch: Instruction) -> str :
        return 'nop'

    def set_tramp_jump(self):
        # br r8 == mov r8,PC: fixed 1-word encoding regardless of how far
        # path_cntrl ends up from the call site, unlike `jmp path_cntrl`
        # (PC-relative, ranges out and gets relaxed into a longer form).
        # r8 is loaded once by tramp_init, spliced in at the call-to-main
        # site (see Analyzer._patch_main_call / tramp_init_call below).
        return 'br r8'

    def tramp_init_call(self) -> str:
        return 'call #tramp_init'

    @property
    def tramp_init_pad_instrs(self) -> int:
        return 2

    # ------------------------------------------------------------------
    # Gen stubs
    # ------------------------------------------------------------------

    def out_jump(self, addr: int, lookup: Dict[int, Instruction], file:str):
        jump = lookup[addr]
        target = jump.target
        pc = int('401c',16)
        if(target is not None):
            if (target<pc or addr < pc or abs(target - addr) <=self.word_size*3):
                return
            with open(file, "w") as f:
                f.write(".section .text\n.globl _start\n\n")
                f.write("_start:\n")
                f.write("mov	#10752,	r1 ;#Set SP\n")
                f.write(f"mov #L1, r9 ;#0x{target:x}\n")
                f.write(f"br r9\n")
                f.write('_exit:\n')
                f.write('jmp _exit\n')
                wait_target = True
                wait_dest = True
                while ((wait_target or wait_dest)):
                    if( pc == addr):
                        f.write("L1:\n")
                        if (jump.mnemonic == 'call'):
                            f.write(f"call #L2 ;#0x{target:x}\n")
                            pc+=self.word_size
                        else:
                            f.write(f"jmp L2 ;#0x{target:x}\n")
                        f.write("jmp _exit\n")
                        pc+=self.word_size
                        wait_target = False
                    elif( pc == target):
                        f.write("L2:\n")
                        if (jump.mnemonic == 'call'):
                            f.write("ret\n")
                        else:
                            f.write("jmp _exit\n")
                        wait_dest = False
                    else:
                        f.write('nop\n')
                    pc+=self.word_size
                f.write(f"\n\tnop")
                f.write(f"\n\tnop\n")
        else:
            #In this case the jump is registor based and needs to be handled differently
            pc = int('401a',16)
            target = int('aaaa',16)
            
            with open(file, "w") as f:
                f.write(".section .text\n.globl _start\n\n")
                f.write("_start:\n")
                f.write("mov	#0x5123,	r13 ;#Set SP\n")
                for reg in jump.regs_read:
                     f.write("\n" + self.set_reg_to_input(reg))
                f.write("\t\nmov	#10752,	r1 ;#Set SP\n")
                f.write(f"\t{self.inst_to_string(jump)}\n")
                f.write(f"\tnop\n")
                f.write('_exit:\n')
                f.write('\tjmp _exit\n')
                wait_target = True
                while ((wait_target )):
                    if( pc >= target):
                        f.write("L2:\n")
                        f.write("\tret\n")
                        wait_target = False
                    else:
                        f.write('\tnop\n')
                    pc+=self.word_size
                f.write(f"\n\tnop")
                f.write(f"\n\tnop\n")

    def out_branch(self, addr: int, lookup: Dict[int, Instruction], file:str):
        branch = lookup[addr]
        target = branch.target
        pc = int('401e',16)

        if (target<pc or addr < pc or abs(target - addr) <=self.word_size):
            return
        with open(file, "w") as f:
            f.write(".section .text\n.globl _start\n\n")
            f.write("_start:\n")
            f.write("\tmov	#10752,	r1 ;#Set SP\n")
            #false branch
            f.write(f"\t{self.cond_setup[branch.mnemonic][1]}\n")
            f.write(f"\t{branch.mnemonic} _start;#{target:x}\n")
            f.write(f"mov #L1, r9 ;#0x{target:x}\n")
            f.write(f"br r9\n")
            f.write('_exit:\n')
            f.write('\tjmp _exit\n')
            
            wait_target = True
            wait_dest = True
            while ((wait_target or wait_dest)):
                if( pc >= addr -2 and wait_target ):
                    f.write("L1:\n")
                    #set up true cond
                    f.write(f"\t{self.cond_setup[branch.mnemonic][0]}\n")
                    #write jump
                    f.write(f"\t{branch.mnemonic} L2;#{target:x}\n")
                    wait_target = False
                    pc+=self.word_size
                elif( pc >= target and wait_dest):
                    f.write("L2:\n")
                    f.write("\tjmp _exit\n")
                    wait_dest = False
                else:
                    f.write('\tnop\n')
                pc+=self.word_size
            f.write(f"\n\tnop")
            f.write(f"\n\tnop\n")

    def _reg_is_mem_base(self, reg: str, inst: Instruction) -> bool:
        """
        Return True if *reg* is used as the base register of a memory
        operand (e.g. ``0xe(r1)``, ``@r1``, ``@r1+``) rather than holding a
        value directly. Such registers can't be pointed at arbitrary uart
        input without crashing the test case.
        """
        for op in inst.operands:
            if op == f"@{reg}" or op == f"@{reg}+" or op.endswith(f"({reg})"):
                return True
        return False

    def out_cmp(self, addr: int, lookup: Dict[int, Instruction], file:str):
        cmp = lookup[addr]
        with open(file, 'w') as f:
            #write setup
            f.write("""
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    jmp main
    nop
_exit:
    jmp	_exit
    nop
getchar_uart:
    .byte 0x1c, 0x42, 0x02, 0x00  ;#mov	&0x0002,r12	;0x0002
	.byte 0x1d, 0x42, 0x04, 0x00  ;#mov	&0x0004,r13	;0x0004
	.byte 0x30, 0x41 ;# ret
""")
            f.write(f"\nmain:")
            for reg in cmp.regs_read:
                if self._reg_is_mem_base(reg, cmp):
                    f.write(f"\n\tmov #0x10, {reg}")
                else:
                    f.write("\n" + self.set_reg_to_input(reg))
            f.write(f"\n\t{self.inst_to_string(cmp)}\n")

            f.write(f"\tjmp _exit")
            f.write(f"\n\tnop")
            f.write(f"\n\tnop\n")

    def out_code_block(self, block: List[int], lookup: Dict[int, Instruction], file:str):
        ops_to_def = set()
        start_line = block[0]
        pc = int('4023',16)
        

        if start_line < pc: 
            return
        for line in block:
            inst = lookup[line]
            for reg in inst.regs_read:
                if reg not in ('r0','pc','sp','r1','r2','r3'):
                    ops_to_def.add(reg)

        # An @Rn+ source in an instruction that also writes memory used to be
        # swapped for r9 along with the destination, so Rn's increment/write-back
        # logic was never exercised and got pruned. Keep @Rn+ as written: the
        # destination still goes to r9, and Rn is loaded with two safe, readable
        # addresses whose bits are all opposite, so every bit of the path toggles.
        # (An input/X-valued address is not safe: the X spreads into SR and halts
        # the CPU.)
        keep_autoinc = {line for line in block
                        if self._needs_mem_patch(lookup[line])
                        and self._autoinc_src_reg(lookup[line]) not in (None, 'r9')}

        with open(file, 'w') as f:
            #write setup
            f.write('''
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    mov #main, r9
    br r9
_exit:
    jmp	_exit \n''')
            
            while(pc < start_line):
                pc+=self.word_size
                f.write("\n\tnop")
            f.write("\ncodeblock:")

            for i, line in enumerate(block):
                inst = lookup[line]
                if inst.itype == "branch":
                    f.write(f"\n\tnop")
                else:
                    keep = line in keep_autoinc
                    if self._needs_mem_patch(inst):
                        effective = self._patch_mem_to_r9(inst, keep_autoinc_src=keep)
                        # The base register is replaced by r9; read the original
                        # registers first so their register-file read paths stay live.
                        for reg in inst.regs_read:
                            if reg not in ('r0', 'pc', 'r2', 'sr', 'r3', 'cg', 'r9'):
                                f.write(f"\n\tmov\t{reg}, {reg}")
                    else:
                        effective = inst
                    inst_string = self.inst_to_string(effective)
                    autoinc_reg = self._autoinc_src_reg(inst) if keep else None
                    for base in (_AUTOINC_BASES if keep else (None,)):
                        if base is not None:
                            f.write(f"\n\tmov\t#0x{base:04x}, {autoinc_reg}")
                        f.write(f"\n\t{inst_string}")
                        if effective is not inst and self._is_byte_op(inst):
                            # r9 is even, but the real base register may be odd. Repeat the
                            # access one byte up so the high-byte lane logic is exercised.
                            f.write(f"\n\tadd\t#1, r9\n\t{inst_string}\n\tsub\t#1, r9")
            #write return + setup
            f.write(f"\n\tjmp _exit")
            f.write(f"\n\tnop")
            f.write(f"\nmain:\n")
            for operand in ops_to_def:
                f.write(self.set_reg_to_input(operand)+"\n")
            f.write("\t\nmov	#5632,	r9 ")
            f.write(f"\n\tjmp codeblock")
            f.write(f"\n\tnop\n")
            f.write('''
    getchar_uart:
	.byte 0x1c, 0x42, 0x02, 0x00
	.byte 0x1d, 0x42, 0x04, 0x00
	.byte 0x30, 0x41\n''')
            f.write(f"\n\tnop")
            f.write(f"\n\tnop\n")
            
    def out_coverage(self, out_dir: str):
        io_file = os.path.join(out_dir, f"write.s")
        with open(io_file, "w") as f:
            f.write(self.io_test)
        io_file = os.path.join(out_dir, f"mem.s")
        with open(io_file, "w") as f:
            f.write(self.mem_test)
        self.out_start(out_dir)

    @property
    def start_test(self) -> str:
        return """
.section .text
.globl _start

_start:
    mov	#0x5a80,	&0x0120	;#Disable watchdog (WDTCTL = WDTPW|WDTHOLD)
    mov	#10752,	r1	;#Set SP
    nop
    nop
    nop
    nop
_exit:
    jmp	_exit
    nop
    nop
"""

    @property
    def io_test(self) -> str:
        return """
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    call #putchar_uart
    nop
_exit:
    jmp	_exit  
getchar_uart:
	.byte 0x1c, 0x42, 0x02, 0x00
	.byte 0x1d, 0x42, 0x04, 0x00
	.byte 0x30, 0x41
putchar_uart:
	.byte 0x82, 0x4c, 0x06, 0x00
	.byte 0x82, 0x4d, 0x08, 0x00
	.byte 0x30, 0x41	
"""

    @property
    def mem_test(self) -> str:
        return """
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    mov #0x0202 , r1
    push r13
    pop r13
    mov #0x03ffe , r1
    push r13
    pop r13
    mov r13, 0(r1) 
    inc 0(r1)
    mov 0(r1) , r13
    add r13,r1
_exit:
    jmp	_exit  
getchar_uart:
	.byte 0x1c, 0x42, 0x02, 0x00
	.byte 0x1d, 0x42, 0x04, 0x00
	.byte 0x30, 0x41

"""
    def set_reg_to_input(self, reg: str) -> str:
        return f"\tmov r13, {reg}"

    def inst_to_string(self, inst: Instruction) -> str:
        words = []
        comment = f"{inst.mnemonic}  {inst.op_str}".rstrip()
        for i in range(0, inst.size, 2):
            w = int.from_bytes(inst.raw_bytes[i : i + 2], "little")
            words.append(f"0x{w:04x}")
        return f".word  {', '.join(words)}  ; {comment}"
    
    def _is_byte_op(self, inst: Instruction) -> bool:
        """True for a .b form of a format I or format II instruction (B/W bit set)."""
        if len(inst.raw_bytes) < 2:
            return False
        word = int.from_bytes(inst.raw_bytes[0:2], 'little')
        formatted = ((word >> 12) & 0xF) >= 4 or ((word >> 10) & 0x3F) == 0b000100
        return formatted and bool((word >> 6) & 1)

    def _needs_mem_patch(self, inst: Instruction) -> bool:
        """
        Return True if *inst* has a memory operand whose base register should
        be redirected to r9.  Only the register field is checked; constant
        generators and special registers (r0/r2/r3) are excluded.
        """
        if len(inst.raw_bytes) < 2:
            return False

        word = int.from_bytes(inst.raw_bytes[0:2], 'little')
        bits_15_12 = (word >> 12) & 0xF
        bits_15_10 = (word >> 10) & 0x3F

        _CG      = frozenset({2, 3})
        _SPECIAL = frozenset({0, 2, 3})

        # Format II — single-operand
        if bits_15_10 == 0b000100:
            as_  = (word >> 4) & 0x3
            reg  = word & 0xF
            return (
                (as_ == 1 and reg not in _CG) or
                (as_ == 2 and reg not in _CG) or
                (as_ == 3 and reg not in _SPECIAL)
            )

        # Format I — double-operand
        if bits_15_12 in range(4, 16):
            src_reg = (word >> 8) & 0xF
            ad      = (word >> 7) & 0x1
            as_     = (word >> 4) & 0x3
            # as_==3 is auto-increment (@Rn+): the register is both the
            # memory pointer and gets incremented — skip the mem patch.
            src_mem = (
                (as_ == 1 and src_reg not in _CG) or
                (as_ == 2 and src_reg not in _CG)
            )
            dst_mem = (ad == 1)
            return src_mem or dst_mem

        return False

    def _autoinc_src_reg(self, inst: Instruction) -> Optional[str]:
        """
        Register name of an auto-increment source operand (@Rn+), or None.
        r1 (SP, e.g. pop) is excluded: it already points at valid stack memory.
        """
        if len(inst.raw_bytes) < 2:
            return None
        word = int.from_bytes(inst.raw_bytes[0:2], 'little')
        if ((word >> 10) & 0x3F) == 0b000100:      # Format II
            as_, reg = (word >> 4) & 0x3, word & 0xF
        elif ((word >> 12) & 0xF) >= 4:            # Format I
            as_, reg = (word >> 4) & 0x3, (word >> 8) & 0xF
        else:
            return None
        if as_ == 3 and reg not in (0, 1, 2, 3):
            return f"r{reg}"
        return None

    def _patch_mem_to_r9(self, inst: Instruction, keep_autoinc_src: bool = False) -> Instruction:
        """
        Return a copy of *inst* with memory operand *registers* replaced by r9.

        Only the Rsrc / Rdst fields in the base instruction word are changed.
        Addressing-mode bits (As, Ad) and all extension words are preserved
        exactly, so the instruction stays the same length and the original
        offset / immediate values are kept intact.

        Example: ``84 4b 04 00``  (mov r11, 4(r4))
                 → ``89 4b 04 00``  (mov r11, 4(r9))

        Bit layout (Format I word, little-endian):
          15-12  opcode
          11-8   Rsrc
          7      Ad
          6      B/W
          5-4    As
          3-0    Rdst
        """
        if len(inst.raw_bytes) < 2:
            return inst

        word = int.from_bytes(inst.raw_bytes[0:2], 'little')
        bits_15_12 = (word >> 12) & 0xF
        bits_15_10 = (word >> 10) & 0x3F

        _CG      = frozenset({2, 3})
        _SPECIAL = frozenset({0, 2, 3})
        new_word = word

        # ------------------------------------------------------------------
        # Format II — single-operand  (bits 15-10 == 0b000100)
        # ------------------------------------------------------------------
        if bits_15_10 == 0b000100:
            as_  = (word >> 4) & 0x3
            reg  = word & 0xF
            is_mem = (
                (as_ == 1 and reg not in _CG) or
                (as_ == 2 and reg not in _CG) or
                (as_ == 3 and reg not in _SPECIAL)
            )
            if as_ == 3 and keep_autoinc_src:
                is_mem = False  # @Rn+ kept as written (read only)
            if is_mem:
                new_word = (word & 0xFFF0) | 9  # replace operand register → r9

        # ------------------------------------------------------------------
        # Format I — double-operand  (opcode bits 15-12 in 4..15)
        # ------------------------------------------------------------------
        elif bits_15_12 in range(4, 16):
            src_reg = (word >> 8) & 0xF
            ad      = (word >> 7) & 0x1
            as_     = (word >> 4) & 0x3
            src_mem = (
                (as_ == 1 and src_reg not in _CG) or
                (as_ == 2 and src_reg not in _CG) or
                (as_ == 3 and src_reg not in _SPECIAL)
            )
            if as_ == 3 and keep_autoinc_src:
                src_mem = False  # @Rn+ kept as written (read only)
            dst_mem = (ad == 1)

            if src_mem:
                new_word = (new_word & 0xF0FF) | (9 << 8)  # Rsrc → r9
            if dst_mem:
                new_word = (new_word & 0xFFF0) | 9          # Rdst → r9

        if new_word == word:
            return inst  # nothing to patch

        patched = inst.copy()
        # Rebuild: patched base word + all original extension words unchanged
        result = bytearray(new_word.to_bytes(2, 'little'))
        result += inst.raw_bytes[2:]
        patched.raw_bytes = bytes(result)
        patched.size = len(result)
        return patched
    

    @property
    def setup_tramp(self) -> str:
        return """\
.section .inj, "ax"     ; executable, allocatable
.global tramp_init
tramp_init:
    clr.w   &tramp_ptr
    clr.w   &rep_left
    clr.w   &cur_target
    mov.w #path_cntrl, r8       ; r8 <- one-time trampoline-entry pointer (br r8 stays 1 word regardless of distance)
    mov.w #jump_table, &tramp_ptr  ; one-time cursor init -> start of the (possibly compressed) table
    ret

.global path_cntrl
path_cntrl:
    ; jump_table is run-length compressed: a run of N identical targets in
    ; a row is stored as [target, N] instead of N copies of target. N is
    ; always < 0x1000 (top hex digit 0), which can never collide with a
    ; real target address since msp430 program code/data always sits above
    ; 0x4000 -- so peeking the word after a target tells us unambiguously
    ; whether a run-length marker follows it.
    push r4                     ; scratch: state pointer
    push r5                     ; scratch: table cursor / state value
    push r6                     ; scratch: peeked word / remaining count

    mov.w #rep_left, r4         ; r4 <- &rep_left
    mov.w @r4, r5                ; r5 <- rep_left
    tst.w r5
    jnz   repeat_hit

    ; --- fetch a fresh entry from the table ---
    mov.w #tramp_ptr, r4        ; r4 <- &tramp_ptr
    mov.w @r4, r5                ; r5 <- cursor
    mov.w @r5+, r9               ; r9 <- *cursor (target); r5 <- cursor + 2
    mov.w r5, 0(r4)               ; tramp_ptr <- advanced cursor (past this entry)

    mov.w #cur_target, r4
    mov.w r9, 0(r4)               ; cur_target <- target (for any repeats that follow)

    mov.w @r5, r6                 ; r6 <- word right after the target (peek only)
    cmp.w #0x1000, r6
    jhs   dispatch                 ; >=0x1000 -> ordinary address, no marker to consume

    ; run-length marker: r6 = total repeat count for this target, and this
    ; dispatch already accounts for the first use of it.
    dec.w r6
    mov.w #rep_left, r4
    mov.w r6, 0(r4)                ; rep_left <- count - 1
    add.w #2, r5                    ; consume the marker word too
    mov.w #tramp_ptr, r4
    mov.w r5, 0(r4)                 ; tramp_ptr <- cursor past the marker
    jmp   dispatch

repeat_hit:
    dec.w r5
    mov.w r5, 0(r4)               ; rep_left -= 1 (r4 still == &rep_left)
    mov.w #cur_target, r4
    mov.w @r4, r9                  ; r9 <- cur_target

dispatch:
    pop r6                       ; restore r6
    pop r5                       ; restore r5
    pop r4                       ; restore r4
    br r9                        ; jump to target address

jump_table:
"""

    def format_tramp_jump(self, addr:int) -> str:
        return f".word 0x{addr:04x}"

    @property
    def end_tramp(self) -> str:
        return """\
        .word 0xffff  ; sentinel to mark end of table
.section .bss
    .balign 2             ; word accesses must be even on MSP430
tramp_ptr:
    .word 0x0000
rep_left:
    .word 0x0000
cur_target:
    .word 0x0000"""