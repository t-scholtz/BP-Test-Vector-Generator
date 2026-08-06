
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
L1:
	.word  0x40680333  # sub  t1, a6, t1
	.word  0x0ff37313  # andi  t1, t1, 0xff
	.word  0x006686b3  # add  a3, a3, t1
	.word  0x01869693  # slli  a3, a3, 0x18
	.word  0x4186d693  # srai  a3, a3, 0x18
	.word  0x00358593  # addi  a1, a1, 3
	beq	x0, ra, _exit
	.word  0x0ff7f793  # andi  a5, a5, 0xff
	.word  0x00058e93  # mv  t4, a1
	lb  t1, 0(t6)
	bge	x0, ra, _exit
	.word  0x40e30333  # sub  t1, t1, a4
	.word  0x0ff37313  # andi  t1, t1, 0xff
	.word  0x006787b3  # add  a5, a5, t1
	.word  0x01879793  # slli  a5, a5, 0x18
	.word  0x4187d793  # srai  a5, a5, 0x18
	.word  0x0ff67613  # andi  a2, a2, 0xff
	lb  t1, 1(t6)
	bge	x0, ra, _exit
	.word  0x41130333  # sub  t1, t1, a7
	.word  0x0ff37313  # andi  t1, t1, 0xff
	.word  0x00660633  # add  a2, a2, t1
	.word  0x01861613  # slli  a2, a2, 0x18
	.word  0x41865613  # srai  a2, a2, 0x18
	.word  0x0ff6f693  # andi  a3, a3, 0xff
	lb  t1, 2(t6)
	bge	x0, ra, _exit
	.word  0x41030333  # sub  t1, t1, a6
	.word  0x0ff37313  # andi  t1, t1, 0xff
	j _exit
main:
	mv	a6, a0
	mv	a1, a0
	mv	a5, a0
	mv	a2, a0
	mv	t1, a0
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
