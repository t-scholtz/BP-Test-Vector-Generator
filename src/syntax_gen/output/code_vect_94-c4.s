
.section .text
.globl _start

_start:
	jal	getchar_uart
	j	main
_exit:
	ebreak
	j	_exit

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
L1:
	.word  0xfff50613  # addi  a2, a0, -1
	nop
	.word  0x40b607b3  # sub  a5, a2, a1
	.word  0x01f7d513  # srli  a0, a5, 0x1f
	.word  0x00f50533  # add  a0, a0, a5
	.word  0x40155513  # srai  a0, a0, 1
	.word  0x00b50533  # add  a0, a0, a1
	.word  0x00251793  # slli  a5, a0, 2
	.word  0x00f707b3  # add  a5, a4, a5
	lw  a5, 0(t6)
	nop
	nop
	.word  0x00150593  # addi  a1, a0, 1
	j _exit
main:
	mv	a1, a0
	mv	a4, a0
	mv	a3, a0
	mv	a0, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
