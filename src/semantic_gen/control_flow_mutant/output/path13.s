
	.word  0x00060137  # lui  sp, 0x60
	.word  0x00010113  # mv  sp, sp
	.word  0x0e4000ef  # jal  0xe4
	.word  0x0040006f  # j  4
	.word  0x00100073  # ebreak
	.word  0x0000006f  # j  0
	.word  0x00100793  # addi  a5, zero, 1
	.word  0x06b7d263  # bge  a5, a1, 0x64
	.word  0x00450813  # addi  a6, a0, 4
	.word  0x00259593  # slli  a1, a1, 2
	.word  0x00b50333  # add  t1, a0, a1
	.word  0x00000893  # mv  a7, zero
	.word  0xfff00593  # addi  a1, zero, -1
	.word  0x0200006f  # j  0x20
	.word  0x00170713  # addi  a4, a4, 1
	.word  0x00271713  # slli  a4, a4, 2
	.word  0x00e50733  # add  a4, a0, a4
	.word  0x00c72023  # sw  a2, 0(a4)
	.word  0x00188893  # addi  a7, a7, 1
	.word  0x00480813  # addi  a6, a6, 4
	j path_cntrl #Trampoline Jump
	.word  0x00082603  # lw  a2, 0(a6)
	.word  0x00088713  # mv  a4, a7
	.word  0x00080793  # mv  a5, a6
	.word  0xfc08cce3  # bltz  a7, -0x28
	.word  0xffc7a683  # lw  a3, -4(a5)
	j path_cntrl #Trampoline Jump
	.word  0x00d7a023  # sw  a3, 0(a5)
	.word  0xfff70713  # addi  a4, a4, -1
	.word  0xffc78793  # addi  a5, a5, -4
	j path_cntrl #Trampoline Jump
	.word  0xfbdff06f  # j  -0x44
	.word  0x00008067  # ret
	.word  0xfe010113  # addi  sp, sp, -0x20
	.word  0x00112e23  # sw  ra, 0x1c(sp)
	.word  0x00812c23  # sw  s0, 0x18(sp)
	.word  0x00912a23  # sw  s1, 0x14(sp)
	.word  0x01212823  # sw  s2, 0x10(sp)
	.word  0x00010413  # mv  s0, sp
	.word  0x01010913  # addi  s2, sp, 0x10
	.word  0x00040493  # mv  s1, s0
	.word  0x064000ef  # jal  0x64
	.word  0x00a4a023  # sw  a0, 0(s1)
	.word  0x00448493  # addi  s1, s1, 4
	j path_cntrl #Trampoline Jump
	.word  0x00400593  # addi  a1, zero, 4
	.word  0x00010513  # mv  a0, sp
	.word  0xf5dff0ef  # jal  -0xa4
	.word  0x00042503  # lw  a0, 0(s0)
	.word  0x050000ef  # jal  0x50
	.word  0x00440413  # addi  s0, s0, 4
	j path_cntrl #Trampoline Jump
	.word  0x00000513  # mv  a0, zero
	.word  0x01c12083  # lw  ra, 0x1c(sp)
	.word  0x01812403  # lw  s0, 0x18(sp)
	.word  0x01412483  # lw  s1, 0x14(sp)
	.word  0x01012903  # lw  s2, 0x10(sp)
	.word  0x02010113  # addi  sp, sp, 0x20
	.word  0x00008067  # ret
	.word  0xff010113  # addi  sp, sp, -0x10
	.word  0x00112623  # sw  ra, 0xc(sp)
	.word  0xf91ff0ef  # jal  -0x70
	.word  0x00000513  # mv  a0, zero
	.word  0x00c12083  # lw  ra, 0xc(sp)
	.word  0x01010113  # addi  sp, sp, 0x10
	.word  0x00008067  # ret
	.word  0x400007b7  # lui  a5, 0x40000
	.word  0x0007a503  # lw  a0, 0(a5)
	.word  0x00008067  # ret
	.word  0x400007b7  # lui  a5, 0x40000
	.word  0x00a7a223  # sw  a0, 4(a5)
	.word  0x00008067  # ret
.section .inj, "ax"     # executable, alloc
.global path_cntrl
path_cntrl:
addi  sp, sp, -12       # allocate stack frame (multiple of 4)
    sw    s1, 8(sp)
    sw    s2, 4(sp)

    la    s1, counter       # t1 <- address of counter
    lw    t6, 0(s1)         # t6 <- counter
    addi  s2, t6, 1         # t6 <- t6 + 1
    sw    s2, 0(s1)         # store updated counter back

    add   s2, t6, t6
    add   t6, s2, s2
    la    s1, jump_table    # base address of table
    add   s1, s1, t6        # t1 <- &jump_table[index]
    lw    t6, 0(s1)         # t6 <- target_address (t6 now holds the jump target)

    lw    s2, 4(sp)
    lw    s1, 8(sp)

    addi  sp, sp, 12        # deallocate stack frame
    jalr  x0, 0(t6)

    .section .inj_path, "aw"      # make data allocatable, writable (may need exec+write for some setups)
counter:
    .word 0x00000000

jump_table:

	.word 0x000000a4
	.word 0x000000a4
	.word 0x000000a4
	.word 0x000000b4
	.word 0x00000038
	.word 0x00000054
	.word 0x0000006c
	.word 0x00000064
	.word 0x0000006c
	.word 0x0000007c
	.word 0x00000054
	.word 0x0000006c
	.word 0x00000064
	.word 0x0000006c
	.word 0x00000064
	.word 0x0000006c
	.word 0x0000007c
	.word 0x00000080
	.word 0x000000c0
	.word 0x000000c0
	.word 0x000000c0
	.word 0x000000d0
