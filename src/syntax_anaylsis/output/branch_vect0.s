.section .text
.globl _start

_start:
mov	#10752,	r1 ;#Set SP
jmp L1 ;#0x4042
_exit:
jmp _exit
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
cmp r0, r3
jge L1;#405a
cmp r3, r0
jge L2;#405a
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
jmp _exit
