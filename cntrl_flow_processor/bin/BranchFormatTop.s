.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal getchar_uart
