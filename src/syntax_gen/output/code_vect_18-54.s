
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
	.word  0x00451793  # slli  a5, a0, 4
	.word  0x00a787b3  # add  a5, a5, a0
	.word  0x05500713  # addi  a4, zero, 0x55
	.word  0x02e7f7b3  # remu  a5, a5, a4
	sb  a5, 0(t6)
	.word  0x00351793  # slli  a5, a0, 3
	.word  0x00a787b3  # add  a5, a5, a0
	.word  0x00579793  # slli  a5, a5, 5
	.word  0x00a787b3  # add  a5, a5, a0
	.word  0x02e7f7b3  # remu  a5, a5, a4
	sb  a5, 1(t6)
	.word  0x000017b7  # lui  a5, 1
	.word  0x33178793  # addi  a5, a5, 0x331
	.word  0x02f50533  # mul  a0, a0, a5
	.word  0x02e57533  # remu  a0, a0, a4
	sb  a0, 2(t6)
	j _exit
main:
	mv	a0, a0
	mv	a5, a0
	mv	a4, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
