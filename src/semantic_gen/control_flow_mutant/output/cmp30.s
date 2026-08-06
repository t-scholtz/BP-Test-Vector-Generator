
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
	mv	a4, a0
	mv	t1, a0
	bge a4,t1, _exit
	j	_exit
	nop
	nop
