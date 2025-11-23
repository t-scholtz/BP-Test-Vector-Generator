
.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal main
	j _exit

_exit:
	ebreak
	j _exit+0x4

benchmark_main:
	addi sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
	sw s0,28(sp)
	addi s0,sp,32
	sw zero,-24(s0)
	sw zero,-20(s0)
	j benchmark_main+0x54
	lw a5,-20(s0)
	andi a5,a5,1
	bnez a5,benchmark_main+0x38
	lw a4,-24(s0)
	lw a5,-20(s0)
	add a5,a4,a5
	sw a5,-24(s0)
	j benchmark_main+0x48
	lw a4,-24(s0)
	lw a5,-20(s0)
	sub a5,a4,a5
	sw a5,-24(s0)
	lw a5,-20(s0)
	addi a5,a5,1
	sw a5,-20(s0)
	lw a4,-20(s0)
	li a5,9
	bge a5,a4,benchmark_main+0x18
	lw a5,-24(s0)
	mv a0,a5
	lw s0,28(sp)
	addi sp,sp,32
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
