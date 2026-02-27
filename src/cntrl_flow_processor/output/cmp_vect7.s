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
mv	a7,a0
mv	a1,a0
blt a7,a1, _exit
