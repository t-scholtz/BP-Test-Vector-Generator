.section .text
.globl _start

_start:
mov	#10752,	r1 ;#Set SP
jmp L1 ;#0x4058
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
L1:
call #L2 ;#0x4086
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
L2:
ret
