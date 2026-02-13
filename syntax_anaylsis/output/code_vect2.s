
.section .text
.globl _start

_start:
lui	sp,0x60
jal getchar_uart
jal main
j _exit

getchar_uart:
lui	a5,0x40000
lw	a0,0(a5) 
ret

_exit:
ebreak
j	_exit

main:
sw ra, 0(sp)
mv	sp,a0
mv	ra,a0
mv	s0,a0
addi sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>

lui	sp,0x60
lw ra, 0(sp)
ret
