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
mv	a2,a0
mv	a6,a0
bne a2,a6, _exit
