.section .text
.globl _start

_start:
j L1 #0x7c
nop
_exit:
ebreak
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
