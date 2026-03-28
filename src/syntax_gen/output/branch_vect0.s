.section .text
.globl _start

_start:
	mov	#10752,	r1 ;#Set SP
	cmp r3, r3
	jne _start;#4094
	jmp L1 ;#0x402a
	nop
_exit:
	jmp _exit
	nop
	nop
	nop
	nop
	nop
L1:
	cmp r0, r3
	jne L2;#4094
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
