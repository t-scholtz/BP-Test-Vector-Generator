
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
	addi sp,sp,-16  5fff0 <__heap_start+0x1fff0>
	sw ra,12(sp)
	sw s0,8(sp)
	jal getchar_uart
	mv s0,a0
	jal getchar_uart
	mv a1,a0
	mv a0,s0
	jal __mulsi3
	jal putchar_uart
	li a0,0
	lw ra,12(sp)
	lw s0,8(sp)
	addi sp,sp,16
	ret

main:
	addi sp,sp,-16
	sw ra,12(sp)
	jal benchmark_main
	li a0,0
	lw ra,12(sp)
	addi sp,sp,16
	ret

getchar_uart:
	lui a5,0x40000
	lw a0,0(a5)  40000000 <IO_BASE>
	ret

putchar_uart:
	lui a5,0x40000
	sw a0,4(a5)  40000004 <IO_BASE+0x4>
	ret

__umulsi3:
	mv a5,a0
	bltu a0,a1,__umulsi3+0x14
	mv a4,a1
	mv a1,a0
	mv a5,a4
	beqz a5,__umulsi3+0x40
	li a0,0
	j __umulsi3+0x2c
	slli a1,a1,0x1
	srli a5,a5,0x1
	beqz a5,__umulsi3+0x3c
	andi a4,a5,1
	beqz a4,__umulsi3+0x20
	add a0,a0,a1
	j __umulsi3+0x20
	ret
	mv a0,a5
	ret

__mulsi3:
	addi sp,sp,-16
	sw ra,12(sp)
	bltz a0,__mulsi3+0x18
	bltz a1,__mulsi3+0x34
	jal __umulsi3
	j __mulsi3+0x28
	neg a0,a0
	bltz a1,__mulsi3+0x40
	jal __umulsi3
	neg a0,a0
	lw ra,12(sp)
	addi sp,sp,16
	ret
	neg a1,a1
	jal __umulsi3
	j __mulsi3+0x24
	neg a1,a1
	jal __umulsi3
	j __mulsi3+0x28

__udiv_umod_si3:
	mv a4,a0
	beqz a1,__udiv_umod_si3+0x3c
	bgeu a1,a0,__udiv_umod_si3+0x80
	bltz a1,__udiv_umod_si3+0x34
	li a5,1
	slli a5,a5,0x1
	slli a1,a1,0x1
	bgeu a1,a4,__udiv_umod_si3+0x24
	bgez a1,__udiv_umod_si3+0x14
	beqz a5,__udiv_umod_si3+0x74
	mv a0,a4
	li a4,0
	j __udiv_umod_si3+0x50
	li a5,1
	j __udiv_umod_si3+0x28
	mv a0,a1
	ret
	srli a5,a5,0x1
	srli a1,a1,0x1
	beqz a5,__udiv_umod_si3+0x68
	bltu a0,a1,__udiv_umod_si3+0x44
	sub a0,a0,a1
	add a4,a4,a5
	srli a5,a5,0x1
	srli a1,a1,0x1
	bnez a0,__udiv_umod_si3+0x4c
	beqz a2,__udiv_umod_si3+0x8c
	mv a0,a4
	ret
	mv a0,a4
	mv a4,a5
	j __udiv_umod_si3+0x68
	beqz a0,__udiv_umod_si3+0x68
	li a5,1
	j __udiv_umod_si3+0x28
	ret

__udivsi3:
	addi sp,sp,-16
	sw ra,12(sp)
	li a2,1
	jal __udiv_umod_si3
	lw ra,12(sp)
	addi sp,sp,16
	ret

__umodsi3:
	addi sp,sp,-16
	sw ra,12(sp)
	li a2,0
	jal __udiv_umod_si3
	lw ra,12(sp)
	addi sp,sp,16
	ret

__div_mod_si3:
	beqz a1,__div_mod_si3+0x7c
	addi sp,sp,-16
	sw ra,12(sp)
	sw s0,8(sp)
	sw s1,4(sp)
	sw s2,0(sp)
	mv s0,a2
	li s1,0
	bltz a0,__div_mod_si3+0x58
	li s2,0
	bltz a1,__div_mod_si3+0x64
	mv a2,s0
	jal __udiv_umod_si3
	beqz s0,__div_mod_si3+0x70
	beq s1,s2,__div_mod_si3+0x40
	neg a0,a0
	lw ra,12(sp)
	lw s0,8(sp)
	lw s1,4(sp)
	lw s2,0(sp)
	addi sp,sp,16
	ret
	neg a0,a0
	li s1,1
	j __div_mod_si3+0x24
	neg a1,a1
	li s2,1
	j __div_mod_si3+0x2c
	beqz s1,__div_mod_si3+0x40
	neg a0,a0
	j __div_mod_si3+0x40
	mv a0,a1
	ret

__divsi3:
	addi sp,sp,-16
	sw ra,12(sp)
	li a2,1
	jal __div_mod_si3
	lw ra,12(sp)
	addi sp,sp,16
	ret

__modsi3:
	addi sp,sp,-16
	sw ra,12(sp)
	li a2,0
	jal __div_mod_si3
	lw ra,12(sp)
	addi sp,sp,16
	ret
