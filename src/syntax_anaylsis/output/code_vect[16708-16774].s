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
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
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
	.byte 0x0d, 0x43
	.byte 0x04, 0x4c
	.byte 0x04, 0x56
	.byte 0x05, 0x4d
	.byte 0x05, 0x67
	.byte 0x0e, 0x44
	.byte 0x0f, 0x45
	.byte 0x0f, 0x11
	.byte 0x0e, 0x10
	.byte 0x0c, 0x4e
	.byte 0x0c, 0x58
	.byte 0x0d, 0x4f
	.byte 0x0d, 0x69
	.byte 0x0e, 0x4c
	.byte 0x0e, 0x5e
	.byte 0x0e, 0x5e
	.byte 0x1e, 0x51, 0x02, 0x00
	.byte 0x2f, 0x4e
	.byte 0x1e, 0x4e, 0x02, 0x00
nop
nop
nop
nop
nop
nop
nop
nop
	.byte 0x3c, 0x53
	.byte 0x81, 0x4c, 0x14, 0x00
	.byte 0x3d, 0x63
	.byte 0x81, 0x4d, 0x16, 0x00

    jmp	_exit 
getchar_uart:
    .byte 0x1c, 0x42, 0x02, 0x00  ;#mov	&0x0002,r12	;0x0002
	.byte 0x1d, 0x42, 0x04, 0x00  ;#mov	&0x0004,r13	;0x0004
	.byte 0x30, 0x41 ;# ret	
main:
	mov r13,r7
	mov r13,r9
	mov r13,r12
	mov r13,r6
	mov r13,r8
	jmp codeblock
