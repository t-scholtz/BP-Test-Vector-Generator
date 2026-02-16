
.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal getchar_uart
	mv a5, a0
	mv a3, a0
	.word 0xfcd7dae3

	j _exit

_exit:
	ebreak
	j _exit+0x4

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret

