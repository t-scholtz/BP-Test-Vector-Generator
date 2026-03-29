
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
	mv	s1, a0
	mv	s2, a0
	bne s1,s2, _exit
	j	_exit
	nop
	nop
