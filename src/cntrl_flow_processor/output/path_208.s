.section .text
.globl _start

_start:
	.word 0x00060137
	.word 0x00010113
	.word 0x134000ef
	.word 0x0040006f
_exit:
	.word 0x00100073
	.word 0x0000006f
sort_array:
	.word 0x00100793
	.word 0x06b7d263
	.word 0x00450813
	.word 0x00259593
	.word 0x00b50333
	.word 0x00000893
	.word 0xfff00593
	.word 0x0200006f
	.word 0x00170713
	.word 0x00271713
	.word 0x00e50733
	.word 0x00c72023
	.word 0x00188893
	.word 0x00480813
	.word 0x02680863
	.word 0x00082603
	.word 0x00088713
	.word 0x00080793
	.word 0xfc08cce3
	.word 0xffc7a683
	.word 0xfcd658e3
	.word 0x00d7a023
	.word 0xfff70713
	.word 0xffc78793
	.word 0xfeb716e3
	.word 0xfbdff06f
	.word 0x00008067
binary_search:
	.word 0x00050713
	.word 0x00b65a63
	.word 0xfff00513
	.word 0x00008067
	.word 0xfff50613
	.word 0x02b64a63
	.word 0x40b607b3
	.word 0x01f7d513
	.word 0x00f50533
	.word 0x40155513
	.word 0x00b50533
	.word 0x00251793
	.word 0x00f707b3
	.word 0x0007a783
	.word 0xfcd78ae3
	.word 0xfcd7dae3
	.word 0x00150593
	.word 0xfd1ff06f
	.word 0xfff00513
	.word 0x00008067
benchmark_main:
	.word 0xfe010113
	.word 0x00112e23
	.word 0x00812c23
	.word 0x00912a23
	.word 0x00010413
	.word 0x01010493
	.word 0x06c000ef
	.word 0x00a42023
	.word 0x00440413
	.word 0xfe941ae3
	.word 0x00400593
	.word 0x00010513
	.word 0xf15ff0ef
	.word 0x050000ef
	.word 0x00050693
	.word 0x00300613
	.word 0x00000593
	.word 0x00010513
	.word 0xf69ff0ef
	.word 0x044000ef
	.word 0x00000513
	.word 0x01c12083
	.word 0x01812403
	.word 0x01412483
	.word 0x02010113
	.word 0x00008067
main:
	.word 0xff010113
	.word 0x00112623
	.word 0xf91ff0ef
	.word 0x00000513
	.word 0x00c12083
	.word 0x01010113
	.word 0x00008067
getchar_uart:
	.word 0x400007b7
	.word 0x0007a503
	.word 0x00008067
putchar_uart:
	.word 0x400007b7
	.word 0x00a7a223
	.word 0x00008067
.section .inj, "ax"     # executable, alloc
.global path_cntrl
path_cntrl:
addi  sp, sp, -12       # allocate stack frame (multiple of 4)
    sw    t1, 8(sp)
    sw    t2, 4(sp)

    la    t1, counter       # t1 <- address of counter
    lw    t6, 0(t1)         # t6 <- counter
    addi  t2, t6, 1         # t6 <- t6 + 1
    sw    t2, 0(t1)         # store updated counter back

    slli  t6, t6, 2         # index * 4 (word size)
    la    t1, jump_table    # base address of table
    add   t1, t1, t6        # t1 <- &jump_table[index]
    lw    t6, 0(t1)         # t6 <- target_address (t6 now holds the jump target)

    lw    t2, 4(sp)
    lw    t1, 8(sp)

    addi  sp, sp, 12        # deallocate stack frame
    jalr  x0, 0(t6)

    .section .inj_path, "aw"      # make data allocatable, writable (may need exec+write for some setups)
counter:
    .word 0x00000000

jump_table:
	.word 0x000000f8
	.word 0x000000f8
	.word 0x000000f8
	.word 0x000000f8
	.word 0x00000068
	.word 0x00000078
	.word 0x00000050
	.word 0x00000068
	.word 0x00000078
	.word 0x00000068
	.word 0x00000050
	.word 0x00000068
	.word 0x00000078
	.word 0x00000068
	.word 0x00000078
	.word 0x00000068
	.word 0x00000078
	.word 0x00000050
	.word 0x000000c0
	.word 0x00000098
	.word 0x000000c0
	.word 0x00000098
	.word 0x000000c0
	.word 0x00000098
