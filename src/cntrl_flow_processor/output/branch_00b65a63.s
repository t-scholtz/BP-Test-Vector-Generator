
.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal getchar_uart
	mv a2, a0
	mv a1, a0
	.word 0x00b65a63

	j _exit

_exit:
	ebreak
	j _exit+0x4

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret

