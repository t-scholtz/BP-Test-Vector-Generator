.section .text
.globl _start

_start:
	lui	sp,0x60
	jal	getchar_uart
	j	main
	j	_exit

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret

_exit:
	ebreak
	j	_exit

main:
	mv	a5,a0
	mv	a1,a0
	.word 0x06b7d263 #bge_a5,a1,0x80
	j _exit
