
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
	.word  0x00148493  # addi  s1, s1, 1
	sw  s1, 0(t6)
	lbu  a5, 0xc(t6)
	sb  a5, 0(t6)
	lbu  a5, 0xd(t6)
	sb  a5, 1(t6)
	lbu  a5, 0xe(t6)
	sb  a5, 2(t6)
	.word  0x00340413  # addi  s0, s0, 3
	bne	x0, x0, _exit
	lw  ra, 0x2c(t6)
	lw  s0, 0x28(t6)
	lw  s1, 0x24(t6)
	lw  s2, 0x20(t6)
	lw  s3, 0x1c(t6)
	.word  0x03010113  # addi  sp, sp, 0x30
	j _exit
main:
	mv	s2, a0
	mv	a5, a0
	mv	s1, a0
	mv	sp, a0
	mv	s0, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
