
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
	mv	t3, a0
	mv	a5, a0
	blt t3,a5, _exit
	j	_exit
	nop
	nop
