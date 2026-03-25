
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
L1:
	.word  0x00170713  # addi  a4, a4, 1
	.word  0x00271713  # slli  a4, a4, 2
	.word  0x00e50733  # add  a4, a0, a4
	sw  a2, 0(t6)
	.word  0x00188893  # addi  a7, a7, 1
	.word  0x00480813  # addi  a6, a6, 4
	nop
	lw  a2, 0(t6)
	.word  0x00088713  # mv  a4, a7
	.word  0x00080793  # mv  a5, a6
	nop
	lw  a3, -4(t6)
	nop
	sw  a3, 0(t6)
	.word  0xfff70713  # addi  a4, a4, -1
	.word  0xffc78793  # addi  a5, a5, -4
	nop
	j _exit
main:
	mv	a1, a0
	mv	t1, a0
	mv	a2, a0
	mv	a0, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
