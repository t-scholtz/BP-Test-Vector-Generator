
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
L1:
	.word  0xfe010113  # addi  sp, sp, -0x20
	sw  ra, 0x1c(t6)
	sw  s0, 0x18(t6)
	sw  s1, 0x14(t6)
	.word  0x00010413  # mv  s0, sp
	.word  0x01010493  # addi  s1, sp, 0x10
	j _exit
main:
	mv	s1, a0
	mv	s0, a0
	mv	ra, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
