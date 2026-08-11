
.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    call #getchar_uart
    mov #0x0202 , r1
    push r13
    pop r13
    mov #0x03ffe , r1
    push r13
    pop r13
    mov r13, 0(r1) 
    inc 0(r1)
    mov 0(r1) , r13
    add r13,r1
_exit:
    jmp	_exit  
getchar_uart:
	.byte 0x1c, 0x42, 0x02, 0x00
	.byte 0x1d, 0x42, 0x04, 0x00
	.byte 0x30, 0x41

