.section .text
.globl _start

_start:
    mov	#10752,	r1 ;#Set SP
    ;Periph Range 0x00 - 0x200
    mov #0x0000 , r4
    mov @r4 ,r4
    mov #0x01fe , r4
    mov @r4,r4
    ;Dmem Range 0x200 - 0x4000
    mov #0x0202 , r4
    mov @r4 ,r4
    mov #0x03ffe , r4
    mov @r4,r4
    ;PMem Range  0x4000 - 0xFFFF
    mov #0x4000 , r4
    mov @r4 ,r4
    mov #0xffff , r4
    mov @r4,r4
    ;push pop
    push r4
    push r4
    pop r4
    pop r4
    call #getchar_uart
    mov r12 r1
    push r13
    pop r13
    jmp _exit
_exit:
    jmp	_exit  
getchar_uart:
	.byte 0x1c, 0x42, 0x02, 0x00
	.byte 0x1d, 0x42, 0x04, 0x00
	.byte 0x30, 0x41