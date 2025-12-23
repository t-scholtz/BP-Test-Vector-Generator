
.section .init

.globl _start
.section .text,"ax"
_start:
    mov.b	#2,	r12	
    mov	2(r12),	r13	
    mov	@r12,	r12	
    cmp r12,r13
	.byte 0x02, 0x24  /* Branch intruction to be run */

_exit_loop:
    jmp     _exit_loop          /* Infinite loop */		
