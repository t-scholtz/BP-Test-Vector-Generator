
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
mv	a1,a0
mv	a5,a0
li a5,1
slli a5,a5,0x1
slli a1,a1,0x1

lui	sp,0x60
lw ra, 0(sp)
ret
