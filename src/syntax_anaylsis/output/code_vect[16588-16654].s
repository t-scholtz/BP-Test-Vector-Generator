.section .text
.globl _start

_start:
    call getchar_uart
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
codeblock:
	.byte 0x21, 0x83
	.byte 0x91, 0x41, 0x02, 0x00
nop
nop
nop
nop
nop
nop
nop
	.byte 0x21, 0x82
	.byte 0x81, 0x4c, 0x02, 0x00
	.byte 0x08, 0x4d
	.byte 0x09, 0x4e
	.byte 0x81, 0x4f, 0x14, 0x00
	.byte 0x91, 0x41, 0x18, 0x00
	.byte 0x1a, 0x41, 0x1a, 0x00
	.byte 0x1c, 0x41, 0x16, 0x00
nop
nop
nop
nop
nop
nop
	.byte 0x3c, 0x43
	.byte 0x3d, 0x43

    ret
getchar_uart:
    .byte 0x1c, 0x42, 0x02, 0x00  ;#mov	&0x0002,r12	;0x0002
	.byte 0x1d, 0x42, 0x04, 0x00  ;#mov	&0x0004,r13	;0x0004
	.byte 0x30, 0x41 ;# ret	
main:
	 mov r13,r12
	 mov r13,r13
	 mov r13,r15
	 mov r13,r14
	jmp codeblock
