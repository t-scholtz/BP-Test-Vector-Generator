
.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal getchar_uart
	mv a7, a0
	.word 0xfc08cce3

	j _exit

_exit:
	ebreak
	j _exit+0x4

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret

