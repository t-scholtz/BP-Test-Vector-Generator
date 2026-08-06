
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
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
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
	.word  0x00050493  # mv  s1, a0
	lw  a4, 8(t6)
	lw  a2, 0(t6)
	.word  0x06400793  # addi  a5, zero, 0x64
	.word  0x02f709b3  # mul  s3, a4, a5
	.word  0x02c9d9b3  # divu  s3, s3, a2
	.word  0x01099993  # slli  s3, s3, 0x10
	.word  0x0109d993  # srli  s3, s3, 0x10
	lw  a3, 4(t6)
	.word  0x02f68433  # mul  s0, a3, a5
	.word  0x02c45433  # divu  s0, s0, a2
	.word  0x01041413  # slli  s0, s0, 0x10
	.word  0x01045413  # srli  s0, s0, 0x10
	.word  0x00d70733  # add  a4, a4, a3
	.word  0x01071913  # slli  s2, a4, 0x10
	.word  0x01095913  # srli  s2, s2, 0x10
	.word  0x07300513  # addi  a0, zero, 0x73
	j _exit
main:
	mv	s2, a0
	mv	a5, a0
	mv	ra, a0
	mv	s3, a0
	mv	a2, a0
	mv	s1, a0
	mv	a0, a0
	mv	a3, a0
	mv	sp, a0
	mv	a4, a0
	mv	s0, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
