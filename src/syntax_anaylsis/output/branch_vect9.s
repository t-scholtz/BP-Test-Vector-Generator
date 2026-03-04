.section .text
.globl _start

_start:
mov	#10752,	r1 ;#Set SP
jmp L1 ;#0x40c2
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
L1:
cmp r3, r3
jnz L1;#409e
cmp r0, r3
jnz L2;#409e
