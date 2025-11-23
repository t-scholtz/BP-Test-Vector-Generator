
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
	j path_cntrl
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
	j path_cntrl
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
	.word 0x00000030
	.word 0x0000003c
	.word 0x00000030
	.word 0x00000050
	.word 0x00000030
	.word 0x0000003c
	.word 0x00000030
	.word 0x00000050
	.word 0x00000030
	.word 0x0000003c
	.word 0x00000030
	.word 0x00000050
	.word 0x00000030
	.word 0x0000003c
	.word 0x00000030
	.word 0x00000050
	.word 0x00000030
	.word 0x0000003c
	.word 0x00000030
	.word 0x00000050
	.word 0x00000078
