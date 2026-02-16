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
mv	a1,a0
mv	a0,a0
mv	a4,a0
mv	a3,a0
	j codeblock
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
codeblock:
.word fff50613
nop
.word 40b607b3
.word 01f7d513
.word 00f50533
.word 40155513
.word 00b50533
.word 00251793
.word 00f707b3
nop
nop
nop
.word 00150593
	j _exit
