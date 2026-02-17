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
	mv	s0,a0
	mv	s1,a0
	.word 0xfe941ae3 #bne_s0,s1,0xec
	j _exit
