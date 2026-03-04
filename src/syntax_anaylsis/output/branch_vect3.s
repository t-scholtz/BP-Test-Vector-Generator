.section .text
.globl _start

_start:
mov	#10752,	r1 ;#Set SP
jmp L1 ;#0x4068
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
L1:
cmp r3, r3
jnz L1;#406e
cmp r0, r3
jnz L2;#406e
nop
nop
L2:
jmp _exit
