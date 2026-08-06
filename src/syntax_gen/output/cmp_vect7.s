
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
	mv	t5, a0
	mv	s3, a0
	beq t5,s3, _exit
	j	_exit
	nop
	nop
