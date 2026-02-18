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
mv	a0,a0
mv	a1,a0
	j codeblock
	nop
codeblock:
	.word 0x00450813
	.word 0x00259593
	.word 0x00b50333

	j _exit
