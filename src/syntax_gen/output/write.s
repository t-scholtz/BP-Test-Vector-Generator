.section .text
.globl _start

_start:
	jal	getchar_uart
	jal	putchar_uart
	nop
	j	_exit

_exit:
	ebreak
	j	_exit

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret

putchar_uart:
	lui	a5,0x40000
	sw	a0,4(a5)
	ret

