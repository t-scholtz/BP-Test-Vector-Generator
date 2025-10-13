
.vectors:
	.word 0x000000a0

benchmark_main:
	addi sp,sp,-32
	sw ra,28(sp)
	sw s0,24(sp)
	addi s0,sp,32
	jal getchar_uart
	sw a0,-20(s0)
	lw a4,-20(s0)
	li a5,99
	bne  x0, x0,benchmark_main+0x30
	li a0,1
	jal putchar_uart
	j benchmark_main+0x3c
	li a0,0
	jal putchar_uart
	nop
	lw ra,28(sp)
	lw s0,24(sp)
	addi sp,sp,32
	ret

_start:
	lui sp,0x7f
	mv sp,sp
	jal main
	j _exit

_exit:
	.word 0x0000000b
	ebreak
	j _exit+0x8

main:
	addi sp,sp,-16 # 7eff0 <__heap_start+0x2fff0>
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
	lw a5,0(a5) # 40000000 <__bram_size+0x3ff81000>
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
	addi a5,a5,4 # 40000004 <__bram_size+0x3ff81004>
	lw a4,-20(s0)
	sw a4,0(a5)
	nop
	lw s0,28(sp)
	addi sp,sp,32
	ret
