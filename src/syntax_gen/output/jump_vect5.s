.section .text
.globl _start

_start:
j L1 #0xc8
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
L1:
jal L2 #0x98
j _exit
