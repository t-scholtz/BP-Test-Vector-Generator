.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    jmp main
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
codeblock:
	.byte 0x04, 0x4d
	.byte 0x2b, 0x4d
	.byte 0x1a, 0x4d, 0x02, 0x00
nop
nop
	.byte 0x84, 0x4b, 0x04, 0x00
	.byte 0x84, 0x4a, 0x06, 0x00
	.byte 0x3e, 0x53
	.byte 0x3f, 0x63
	.byte 0x3d, 0x50, 0xfc, 0xff
nop
nop
	.byte 0x0a, 0x4f
nop
nop

    jmp	_exit 
getchar_uart:
    .byte 0x1c, 0x42, 0x02, 0x00  ;#mov	&0x0002,r12	;0x0002
	.byte 0x1d, 0x42, 0x04, 0x00  ;#mov	&0x0004,r13	;0x0004
	.byte 0x30, 0x41 ;# ret	
main:
	mov r13,r13
	jmp codeblock
