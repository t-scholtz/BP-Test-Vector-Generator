
.section .text

.globl _start
_start:
	lui sp,0x60
	mv sp,sp
	jal 0x13c
	j 0x10

_exit:
	ebreak
	j 0x14

sort_array:
	li a5,1
	bne  x0,x0,0x80 
	addi a6,a0,4
	slli a1,a1,0x2
	add t1,a0,a1
	li a7,0
	li a1,-1
	j 0x54
	addi a4,a4,1
	slli a4,a4,0x2
	add a4,a0,a4
	sw a2,0(a4)
	addi a7,a7,1
	addi a6,a6,4
	j path_cntrl
	lw a2,0(a6)
	mv a4,a7
	mv a5,a6
	bne  x0,x0,0x38 
	lw a3,-4(a5)
	j path_cntrl
	sw a3,0(a5)
	addi a4,a4,-1
	addi a5,a5,-4
	j path_cntrl
	j 0x38
	ret

binary_search:
	mv a4,a0
	beq  x0,x0,0x9c 
	li a0,-1
	ret
	addi a2,a0,-1
	j path_cntrl
	sub a5,a2,a1
	srli a0,a5,0x1f
	add a0,a0,a5
	srai a0,a0,0x1
	add a0,a0,a1
	slli a5,a0,0x2
	add a5,a4,a5
	lw a5,0(a5)
	bne  x0,x0,0x90 
	j path_cntrl
	addi a1,a0,1
	j 0x98
	li a0,-1
	ret

benchmark_main:
	addi sp,sp,-32
	sw ra,28(sp)
	sw s0,24(sp)
	sw s1,20(sp)
	mv s0,sp
	addi s1,sp,16
	jal 0x158
	sw a0,0(s0)
	addi s0,s0,4
	j path_cntrl
	li a1,4
	mv a0,sp
	jal 0x18
	jal 0x158
	mv a3,a0
	li a2,3
	li a1,0
	mv a0,sp
	jal 0x84
	jal 0x164
	li a0,0
	lw ra,28(sp)
	lw s0,24(sp)
	lw s1,20(sp)
	addi sp,sp,32
	ret

main:
	addi sp,sp,-16
	sw ra,12(sp)
	jal 0xd4
	li a0,0
	lw ra,12(sp)
	addi sp,sp,16
	ret

getchar_uart:
	lui a5,0x40000
	lw a0,0(a5)
	ret

putchar_uart:
	lui a5,0x40000
	sw a0,4(a5)
	ret

    
.section .inj, "ax"     # executable, alloc
.global path_cntrl
path_cntrl:
    addi  sp, sp, -16       # allocate stack frame (multiple of 4)
    sw    ra, 12(sp)        # save return address (if needed)
    sw    t1, 8(sp)
    sw    t2, 4(sp)

    la    t1, counter       # t1 <- address of counter
    lw    t0, 0(t1)         # t0 <- counter
    addi  t2, t0, 1         # t0 <- t0 + 1
    sw    t2, 0(t1)         # store updated counter back

    slli  t0, t0, 2         # index * 4 (word size)
    la    t1, jump_table    # base address of table
    add   t1, t1, t0        # t1 <- &jump_table[index]
    lw    t0, 0(t1)         # t0 <- target_address (t0 now holds the jump target)

    lw    t2, 4(sp)
    lw    t1, 8(sp)
    lw    ra, 12(sp)

    addi  sp, sp, 16        # deallocate stack frame
    jalr  x0, 0(t0)

.section .inj_path, "aw"      # make data allocatable, writable (may need exec+write for some setups)
counter:
    .word 0x00000000

jump_table:
	.word 0x000000ec
	.word 0x000000ec
	.word 0x000000ec
	.word 0x000000fc
	.word 0x0000006c
	.word 0x0000007c
	.word 0x00000054
	.word 0x0000006c
	.word 0x00000064
	.word 0x00000038
	.word 0x00000054
	.word 0x0000006c
	.word 0x00000064
	.word 0x0000006c
	.word 0x00000064
	.word 0x0000006c
	.word 0x0000007c
	.word 0x00000080
	.word 0x000000c4
	.word 0x0000009c
	.word 0x000000c4
	.word 0x0000009c
	.word 0x00000094
	.word 0x000000cc
