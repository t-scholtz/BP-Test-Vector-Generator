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
	jal getchar_uart

