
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
L1:
	.word  0x00100793  # addi  a5, zero, 1
	nop
	.word  0x00450813  # addi  a6, a0, 4
	.word  0x00259593  # slli  a1, a1, 2
	.word  0x00b50333  # add  t1, a0, a1
	.word  0x00000893  # mv  a7, zero
	.word  0xfff00593  # addi  a1, zero, -1
	j _exit
main:
	mv	a1, a0
	mv	a0, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
