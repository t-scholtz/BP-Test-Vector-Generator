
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
L1:
	.word  0xfd010113  # addi  sp, sp, -0x30
	sw  ra, 0x2c(t6)
	sw  s0, 0x28(t6)
	sw  s1, 0x24(t6)
	sw  s2, 0x20(t6)
	sw  s3, 0x1c(t6)
	.word  0x00058993  # mv  s3, a1
	.word  0x00050413  # mv  s0, a0
	.word  0x00950913  # addi  s2, a0, 9
	lw  s1, 0(t6)
	.word  0x00c10593  # addi  a1, sp, 0xc
	.word  0x01049513  # slli  a0, s1, 0x10
	.word  0x01055513  # srli  a0, a0, 0x10
	j _exit
main:
	mv	s2, a0
	mv	a1, a0
	mv	ra, a0
	mv	s3, a0
	mv	s1, a0
	mv	a0, a0
	mv	sp, a0
	mv	s0, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
