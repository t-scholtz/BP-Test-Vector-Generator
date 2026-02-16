
.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal getchar_uart
	mv a6, a0
	mv t1, a0
	.word 0x02680863

	j _exit

_exit:
	ebreak
	j _exit+0x4

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret

