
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
getchar_uart:
    .byte 0x1c, 0x42, 0x02, 0x00  ;#mov	&0x0002,r12	;0x0002
	.byte 0x1d, 0x42, 0x04, 0x00  ;#mov	&0x0004,r13	;0x0004
	.byte 0x30, 0x41 ;# ret

main:
	mov r13, r4
	mov #0x10, r1
	.word  0x9481, 0x0002  ; cmp  r4, 0x2(r1)
	jmp _exit
	nop
	nop
