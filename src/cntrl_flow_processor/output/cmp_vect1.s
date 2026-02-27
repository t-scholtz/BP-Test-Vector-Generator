.section .text
.globl _start

_start:
	jal	getchar_uart
	j	main

_exit:
	ebreak
	j	_exit
	j _exit

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
main:
mv	a6,a0
mv	a4,a0
beq a6,a4, _exit
