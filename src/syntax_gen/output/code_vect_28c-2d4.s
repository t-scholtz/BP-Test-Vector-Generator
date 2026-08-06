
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
L1:
	.word  0x4027d793  # srai  a5, a5, 2
	.word  0x40265613  # srai  a2, a2, 2
	.word  0x4026d693  # srai  a3, a3, 2
	.word  0x02e70733  # mul  a4, a4, a4
	.word  0x031888b3  # mul  a7, a7, a7
	.word  0x01170733  # add  a4, a4, a7
	.word  0x03080833  # mul  a6, a6, a6
	.word  0x01070733  # add  a4, a4, a6
	.word  0x01071713  # slli  a4, a4, 0x10
	.word  0x01075713  # srli  a4, a4, 0x10
	sw  a4, 0(t6)
	.word  0x02f787b3  # mul  a5, a5, a5
	.word  0x02c60633  # mul  a2, a2, a2
	.word  0x00c787b3  # add  a5, a5, a2
	.word  0x02d686b3  # mul  a3, a3, a3
	.word  0x00d787b3  # add  a5, a5, a3
	.word  0x01079793  # slli  a5, a5, 0x10
	.word  0x0107d793  # srli  a5, a5, 0x10
	sw  a5, 4(t6)
	j _exit
main:
	mv	a6, a0
	mv	a2, a0
	mv	a5, a0
	mv	a3, a0
	mv	a4, a0
	mv	a7, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
