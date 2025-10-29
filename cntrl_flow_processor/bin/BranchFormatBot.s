false:
    mv s0,a0 
    j end
true:
    mv s0,a0 
    j end
end:
	ret

main:
	addi sp,sp,-16
	sw ra,12(sp)
	sw s0,8(sp)
	addi s0,sp,16
	jal benchmark_main
	li a5,0
	mv a0,a5
	lw ra,12(sp)
	lw s0,8(sp)
	addi sp,sp,16
	ret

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

putchar_uart:
	addi sp,sp,-32
	sw s0,28(sp)
	addi s0,sp,32
	sw a0,-20(s0)
	lui a5,0x40000
	addi a5,a5,4 # 40000004 <IO_BASE+0x4>
	lw a4,-20(s0)
	sw a4,0(a5)
	nop
	lw s0,28(sp)
	addi sp,sp,32
	ret
