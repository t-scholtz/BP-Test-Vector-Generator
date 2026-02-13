.section .text
.globl _start

_start:
j 0x3c
nop
nop
nop
_exit:
ebreak
j 0x14
nop
nop
nop
nop
nop
nop
nop
nop
nop
jal 0x7c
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
j _exit
