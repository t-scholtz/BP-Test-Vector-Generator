.section .text
.globl _start

_start:
j 0xb0
nop
_exit:
ebreak
j 14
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
nop
nop
beq zero,zero,L1
