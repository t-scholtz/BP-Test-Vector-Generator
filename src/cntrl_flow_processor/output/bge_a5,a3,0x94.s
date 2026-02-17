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
	mv	a3,a0
	.word 0xfcd7dae3 #bge_a5,a3,0x94
	j _exit
