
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
codeblock:
	.word  0x4d0f  ; mov  r13, r15
	.word  0x4c0d  ; mov  r12, r13
	.word  0x4f0c  ; mov  r15, r12
	.word  0x930f  ; cmp  #0, r15
	nop
	.word  0x930f  ; cmp  #0, r15
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x930c  ; cmp  #0, r12
	nop
	.word  0x407c, 0x0009  ; mov.b  #0x9, r12
	.word  0x9d0c  ; cmp  r13, r12
	nop
	.word  0x407c, 0x000a  ; mov.b  #0xa, r12
	.word  0x434d  ; mov.b  #0, r13
	jmp _exit
	nop
main:
	mov r13, r12
	mov r13, r13
	mov r13, r15
	
mov	#5632,	r9 
	jmp codeblock
	nop

    getchar_uart:
	.byte 0x1c, 0x42, 0x02, 0x00
	.byte 0x1d, 0x42, 0x04, 0x00
	.byte 0x30, 0x41

	nop
	nop
