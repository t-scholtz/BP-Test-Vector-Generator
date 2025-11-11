	j _exit

_exit:
	ebreak
	j _exit+0x4

getchar_uart:
	addi sp,sp,-16
	sw s0,12(sp)
	addi s0,sp,16
	lui a5,0x40000
	lw a5,0(a5) # 40000000 <IO_BASE>
	mv a0,a5
	lw s0,12(sp)
	addi sp,sp,16
	ret

