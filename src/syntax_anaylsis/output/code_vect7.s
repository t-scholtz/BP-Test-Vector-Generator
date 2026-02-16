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
mv	a6,a0
mv	a7,a0
	j codeblock
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
codeblock:
nop
.word 00088713
.word 00080793
nop
nop
nop
nop
.word fff70713
.word ffc78793
nop
	j _exit
