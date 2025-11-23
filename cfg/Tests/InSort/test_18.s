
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

insertionSort:
	addi sp,sp,-48 # 5ffd0 <__heap_start+0x1ffd0>
	sw s0,44(sp)
	addi s0,sp,48
	sw a0,-36(s0)
	sw a1,-40(s0)
	li a5,1
	sw a5,-20(s0)
	j insertionSort+0xcc
	lw a5,-20(s0)
	slli a5,a5,0x2
	lw a4,-36(s0)
	add a5,a4,a5
	lw a5,0(a5)
	sw a5,-28(s0)
	lw a5,-20(s0)
	addi a5,a5,-1
	sw a5,-24(s0)
	j insertionSort+0x80
	lw a5,-24(s0)
	slli a5,a5,0x2
	lw a4,-36(s0)
	add a4,a4,a5
	lw a5,-24(s0)
	addi a5,a5,1
	slli a5,a5,0x2
	lw a3,-36(s0)
	add a5,a3,a5
	lw a4,0(a4)
	sw a4,0(a5)
	lw a5,-24(s0)
	addi a5,a5,-1
	sw a5,-24(s0)
	lw a5,-24(s0)
	j path_cntrl
	lw a5,-24(s0)
	slli a5,a5,0x2
	lw a4,-36(s0)
	add a5,a4,a5
	lw a5,0(a5)
	lw a4,-28(s0)
	j path_cntrl
	lw a5,-24(s0)
	addi a5,a5,1
	slli a5,a5,0x2
	lw a4,-36(s0)
	add a5,a4,a5
	lw a4,-28(s0)
	sw a4,0(a5)
	lw a5,-20(s0)
	addi a5,a5,1
	sw a5,-20(s0)
	lw a4,-20(s0)
	lw a5,-40(s0)
	j path_cntrl
	nop
	nop
	lw s0,44(sp)
	addi sp,sp,48
	ret

benchmark_main:
	addi sp,sp,-32
	sw ra,28(sp)
	sw s0,24(sp)
	sw s1,20(sp)
	addi s0,sp,32
	mv t1,sp
	mv s1,t1
	li t1,4
	sw t1,-24(s0)
	lw t1,-24(s0)
	addi t3,t1,-1
	sw t3,-28(s0)
	mv t3,t1
	mv a6,t3
	li a7,0
	srli t3,a6,0x1b
	slli a3,a7,0x5
	or a3,t3,a3
	slli a2,a6,0x5
	mv a3,t1
	mv a0,a3
	li a1,0
	srli a3,a0,0x1b
	slli a5,a1,0x5
	or a5,a3,a5
	slli a4,a0,0x5
	mv a5,t1
	slli a5,a5,0x2
	addi a5,a5,15
	srli a5,a5,0x4
	slli a5,a5,0x4
	sub sp,sp,a5
	mv a5,sp
	addi a5,a5,3
	srli a5,a5,0x2
	slli a5,a5,0x2
	sw a5,-32(s0)
	sw zero,-20(s0)
	j benchmark_main+0xc4
	jal getchar_uart
	mv a3,a0
	lw a4,-32(s0)
	lw a5,-20(s0)
	slli a5,a5,0x2
	add a5,a4,a5
	sw a3,0(a5)
	lw a5,-20(s0)
	addi a5,a5,1
	sw a5,-20(s0)
	lw a4,-20(s0)
	lw a5,-24(s0)
	j path_cntrl
	lw a1,-24(s0)
	lw a0,-32(s0)
	jal insertionSort
	sw zero,-20(s0)
	j benchmark_main+0x10c
	lw a4,-32(s0)
	lw a5,-20(s0)
	slli a5,a5,0x2
	add a5,a4,a5
	lw a5,0(a5)
	mv a0,a5
	jal putchar_uart
	lw a5,-20(s0)
	addi a5,a5,1
	sw a5,-20(s0)
	lw a4,-20(s0)
	lw a5,-24(s0)
	j path_cntrl
	li a5,0
	mv sp,s1
	mv a0,a5
	addi sp,s0,-32
	lw ra,28(sp)
	lw s0,24(sp)
	lw s1,20(sp)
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
	.word 0x000001a0
	.word 0x000001a0
	.word 0x000001a0
	.word 0x000001a0
	.word 0x000001d4
	.word 0x00000038
	.word 0x000000a0
	.word 0x00000060
	.word 0x000000bc
	.word 0x00000038
	.word 0x000000a0
	.word 0x00000060
	.word 0x000000a0
	.word 0x000000bc
	.word 0x00000038
	.word 0x000000a0
	.word 0x00000060
	.word 0x000000a0
	.word 0x00000060
	.word 0x000000a0
	.word 0x00000060
	.word 0x000000bc
	.word 0x000000f0
	.word 0x000001e8
	.word 0x000001e8
	.word 0x000001e8
	.word 0x000001e8
	.word 0x0000021c
