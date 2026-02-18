.section .text
.globl _start

_start:
j L1 #0x7c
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
nop
nop
L2:
ret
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
jal L2 #0x38
j _exit
