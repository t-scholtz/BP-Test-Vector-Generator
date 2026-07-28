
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
L1:
	.word  0x06300793  # addi  a5, zero, 0x63
	bltu	x0, x0, _exit
	.word  0x05900793  # addi  a5, zero, 0x59
	bltu	x0, x0, _exit
	.word  0x04f00793  # addi  a5, zero, 0x4f
	bltu	x0, x0, _exit
	.word  0x04500793  # addi  a5, zero, 0x45
	bltu	x0, x0, _exit
	.word  0x03b00793  # addi  a5, zero, 0x3b
	bltu	x0, x0, _exit
	.word  0x03100793  # addi  a5, zero, 0x31
	bltu	x0, x0, _exit
	.word  0x02700793  # addi  a5, zero, 0x27
	bltu	x0, x0, _exit
	.word  0x01d00793  # addi  a5, zero, 0x1d
	bltu	x0, x0, _exit
	.word  0x01300793  # addi  a5, zero, 0x13
	bltu	x0, x0, _exit
	.word  0x00900793  # addi  a5, zero, 9
	bgeu	x0, ra, _exit
	.word  0x00a00513  # addi  a0, zero, 0xa
	j _exit
main:
	mv	a0, a0
	mv	a5, a0
	lui	t6,0x50
	j L1
getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
