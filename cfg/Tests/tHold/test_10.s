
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
	sw ra,28(sp)
	sw s0,24(sp)
	addi s0,sp,32
	jal getchar_uart
	sw a0,-20(s0)
	lw a4,-20(s0)
	li a5,99
	beq  x0,x0,benchmark_main+0x30
	li a0,100
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,99
	beq  x0,x0,benchmark_main+0x48
	li a0,100
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,89
	beq  x0,x0,benchmark_main+0x60
	li a0,90
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,79
	beq  x0,x0,benchmark_main+0x78
	li a0,80
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,69
	beq  x0,x0,benchmark_main+0x90
	li a0,70
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,59
	beq  x0,x0,benchmark_main+0xa8
	li a0,60
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,49
	beq  x0,x0,benchmark_main+0xc0
	li a0,50
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,39
	beq  x0,x0,benchmark_main+0xd8
	li a0,40
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,29
	beq  x0,x0,benchmark_main+0xf0
	li a0,30
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,19
	beq  x0,x0,benchmark_main+0x108
	li a0,20
	jal putchar_uart
	j benchmark_main+0x12c
	lw a4,-20(s0)
	li a5,9
	beq  x0,x0,benchmark_main+0x120
	li a0,10
	jal putchar_uart
	j benchmark_main+0x12c
	li a0,0
	jal putchar_uart
	nop
	lw ra,28(sp)
	lw s0,24(sp)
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
