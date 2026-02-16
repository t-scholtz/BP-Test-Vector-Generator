.section .text
.globl _start

_start:
j 0x1c
nop
_exit:
ebreak
j 14
nop
beq zero,zero,L1
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
L1:
j _exit
