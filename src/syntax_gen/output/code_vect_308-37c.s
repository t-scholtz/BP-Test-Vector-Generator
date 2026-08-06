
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
	.word  0x00160613  # addi  a2, a2, 1
	.word  0x01061613  # slli  a2, a2, 0x10
	.word  0x41065613  # srai  a2, a2, 0x10
	.word  0x00878793  # addi  a5, a5, 8
	beq	x0, ra, _exit
	.word  0x00078813  # mv  a6, a5
	lw  a7, 0(t6)
	.word  0x41168eb3  # sub  t4, a3, a7
	bgeu	x0, ra, _exit
	.word  0x40d88eb3  # sub  t4, a7, a3
	lw  a7, 4(t6)
	.word  0x41170333  # sub  t1, a4, a7
	bgeu	x0, ra, _exit
	.word  0x40e88333  # sub  t1, a7, a4
	lw  a7, 0x40(t6)
	.word  0x41168e33  # sub  t3, a3, a7
	bgeu	x0, ra, _exit
	.word  0x40d88e33  # sub  t3, a7, a3
	lw  a6, 0x44(t6)
	.word  0x410708b3  # sub  a7, a4, a6
	bgeu	x0, ra, _exit
	.word  0x40e808b3  # sub  a7, a6, a4
	bge	x0, ra, _exit
	.word  0x00150513  # addi  a0, a0, 1
	.word  0x01051513  # slli  a0, a0, 0x10
	.word  0x41055513  # srai  a0, a0, 0x10
	bge	x0, ra, _exit
	.word  0x00150513  # addi  a0, a0, 1
	.word  0x01051513  # slli  a0, a0, 0x10
	.word  0x41055513  # srai  a0, a0, 0x10
	j _exit
main:
	mv	a6, a0
	mv	a1, a0
	mv	a5, a0
	mv	a2, a0
	mv	t1, a0
	mv	a3, a0
	mv	a0, a0
	mv	t3, a0
	mv	a4, a0
	mv	t4, a0
	mv	a7, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
