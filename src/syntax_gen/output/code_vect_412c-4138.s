
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    jmp main
    nop
_exit:
    jmp	_exit  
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
	nop
codeblock:
	.word  0x407e, 0x0013  ; mov.b  #0x13, r14
	.word  0x9d0e  ; cmp  r13, r14
	nop
	.word  0x407c, 0x0014  ; mov.b  #0x14, r12
	.word  0x434d  ; mov.b  #0, r13
	jmp _exit
	nop
main:
	mov r13, r13
	mov r13, r14
	
mov	#5632,	r9 
	jmp codeblock
	nop

    getchar_uart:
	.byte 0x1c, 0x42, 0x02, 0x00
	.byte 0x1d, 0x42, 0x04, 0x00
	.byte 0x30, 0x41

	nop
	nop
