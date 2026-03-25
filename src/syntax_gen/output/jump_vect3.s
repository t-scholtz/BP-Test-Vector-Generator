.section .text
.globl _start

_start:
j L1 #0x34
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
