.section .text
.globl _start

_start:
j 0x5c
nop
nop
nop
_exit:
ebreak
j 0x14
j _exit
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
jal 0x18
