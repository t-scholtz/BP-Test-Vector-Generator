

.section .resetvec,"ax"
.word 0x4000

.section .rstjmp,"ax"
.global rst
    jmp _start

.section .text,"ax"
_start:
    mov #getchar_uart, r9
    call r9	
    cmp r12,r13
	.byte 0x0a, 0x20  /* Branch intruction to be run */

_exit_loop:
    jmp     _exit_loop          /* Infinite loop */

getchar_uart:
    mov.b	#2,	r12	
    mov	2(r12),	r13	
    mov	@r12,	r12	
    ret			
