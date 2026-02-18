.section .text
.globl _start

_start:
j L1 #0x34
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
L1:
jal L2 #0x54
j _exit
nop
nop
nop
nop
nop
nop
L2:
ret
