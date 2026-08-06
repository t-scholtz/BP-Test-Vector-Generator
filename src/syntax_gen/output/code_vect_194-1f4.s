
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
	.word  0x00958e13  # addi  t3, a1, 9
	.word  0x00058793  # mv  a5, a1
	.word  0x00000813  # mv  a6, zero
	.word  0x00000893  # mv  a7, zero
	.word  0x00000713  # mv  a4, zero
	lbu  a3, 0(t6)
	.word  0x00e68733  # add  a4, a3, a4
	.word  0x01871713  # slli  a4, a4, 0x18
	.word  0x41875713  # srai  a4, a4, 0x18
	lbu  a3, 1(t6)
	.word  0x011688b3  # add  a7, a3, a7
	.word  0x01889893  # slli  a7, a7, 0x18
	.word  0x4188d893  # srai  a7, a7, 0x18
	lbu  a3, 2(t6)
	.word  0x01068833  # add  a6, a3, a6
	.word  0x01881813  # slli  a6, a6, 0x18
	.word  0x41885813  # srai  a6, a6, 0x18
	.word  0x00378793  # addi  a5, a5, 3
	bne	x0, x0, _exit
	.word  0x40275713  # srai  a4, a4, 2
	.word  0x4028d893  # srai  a7, a7, 2
	.word  0x40285813  # srai  a6, a6, 2
	.word  0x00000693  # mv  a3, zero
	.word  0x00000613  # mv  a2, zero
	.word  0x00000793  # mv  a5, zero
	j _exit
main:
	mv	a6, a0
	mv	a1, a0
	mv	a5, a0
	mv	a3, a0
	mv	t3, a0
	mv	a4, a0
	mv	a7, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
