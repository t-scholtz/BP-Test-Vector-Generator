.section .text
.globl _start

_start:
	lui	sp,0x60
	jal	getchar_uart
	sw	a0, -4(sp)
	lw	a0, -4(sp)
	mv	sp, a0
	li	sp, 0x7fffc
	sw	a0, 0(sp)
	lw	a0, 0(sp)
	li	sp, 0x00000
	sw	a0, 0(sp)
	lw	a0, 0(sp)
	li	a1, 0x600
	jal	getchar_uart
	sw	a0, 2044(a1)
	lw	a0, 2044(a1)
	li	a1, 0x2000
	sw	a0, -2048(a1)
	lw	a0, -2048(a1)
	lui	sp,0x60
	li	ra,0x0
	sw	ra, 0-4(sp)
	lw	ra, 0-4(sp)
	jal	getchar_uart
	mv	ra, a0
	sw	ra, 0-8(sp)
	lw	ra, 0-8(sp)
	mv	sp, a0
	nop
	j	_exit

_exit:
	ebreak
	j	_exit

getchar_uart:
	lui	a5,0x40000
	lw	a0,0(a5)
	ret
