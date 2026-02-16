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
mv	a2,a0
mv	a1,a0
bge a2,a1, _exit
	j _exit
