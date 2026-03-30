
.section .text
.globl _start

_start:
	jal	getchar_uart
	j	main

_exit:
	ebreak
	j	_exit
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
main:
	mv	a0, a0
	mv	a1, a0
	bltu a0,a1, _exit
	j	_exit
	nop
	nop
