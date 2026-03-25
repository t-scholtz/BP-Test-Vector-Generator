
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
	.word  0x00050693  # mv  a3, a0
	.word  0x00300613  # addi  a2, zero, 3
	.word  0x00000593  # mv  a1, zero
	.word  0x00010513  # mv  a0, sp
	j _exit
main:
	mv	sp, a0
	mv	a0, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
