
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
mv	a2,a0
mv	sp,a0
mv	ra,a0
addi sp,sp,-16
li a2,1

lui	sp,0x60
lw ra, 0(sp)
ret
