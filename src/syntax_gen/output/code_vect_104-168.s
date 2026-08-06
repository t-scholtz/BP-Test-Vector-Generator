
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
L1:
	.word  0x00000693  # mv  a3, zero
	sb  a3, 0(t6)
	lb  a2, 1(t6)
	.word  0x00c826b3  # slt  a3, a6, a2
	.word  0x40d006b3  # neg  a3, a3
	.word  0x00d67633  # and  a2, a2, a3
	sb  a2, 1(t6)
	lb  a3, 2(t6)
	.word  0x00d82633  # slt  a2, a6, a3
	.word  0x40c00633  # neg  a2, a2
	.word  0x00c6f6b3  # and  a3, a3, a2
	sb  a3, 2(t6)
	.word  0x00378793  # addi  a5, a5, 3
	beq	x0, ra, _exit
	.word  0x00078713  # mv  a4, a5
	lb  a3, 0(t6)
	bge	x0, ra, _exit
	lb  a2, 1(t6)
	bge	x0, ra, _exit
	lb  a7, 2(t6)
	.word  0x00900613  # addi  a2, zero, 9
	blt	ra, x0, _exit
	.word  0x00a00613  # addi  a2, zero, 0xa
	.word  0x00d62633  # slt  a2, a2, a3
	.word  0x40c00633  # neg  a2, a2
	.word  0x00c6f6b3  # and  a3, a3, a2
	j _exit
main:
	mv	a6, a0
	mv	a1, a0
	mv	a5, a0
	mv	a2, a0
	mv	a3, a0
	mv	a0, a0
	mv	a7, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
