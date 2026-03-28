.section .text
.globl _start

_start:
	.word 0x00060137
	.word 0x00010113
	.word 0x0f8000ef
	.word 0x0040006f
_exit:
	.word 0x00100073
	.word 0x0000006f
.section .text
.globl _start

benchmark_main:
	.word 0xff010113
	.word 0x00112623
	.word 0x0fc000ef
	.word 0x06300793
	bne x0, x0, benchmark_main+0x68
	.word 0x05900793
	bne x0, x0, benchmark_main+0x7c
	.word 0x04f00793
	bne x0, x0, benchmark_main+0x88
	.word 0x04500793
	bne x0, x0, benchmark_main+0x94
	.word 0x03b00793
	bne x0, x0, benchmark_main+0xa0
	.word 0x03100793
	bne x0, x0, benchmark_main+0xac
	.word 0x02700793
	bne x0, x0, benchmark_main+0xb8
	.word 0x01d00793
	bne x0, x0, benchmark_main+0xc4
	.word 0x01300793
	bne x0, x0, benchmark_main+0xd0
	.word 0x00900793
	beq x0, x0, benchmark_main+0xdc
	.word 0x00a00513
	.word 0x0b0000ef
	.word 0x00c0006f
	.word 0x06400513
	.word 0x0a4000ef
	.word 0x00c12083
	.word 0x01010113
	.word 0x00008067
	.word 0x05a00513
	.word 0x090000ef
	.word 0xfedff06f
	.word 0x05000513
	.word 0x084000ef
	.word 0xfe1ff06f
	.word 0x04600513
	.word 0x078000ef
	.word 0xfd5ff06f
	.word 0x03c00513
	.word 0x06c000ef
	.word 0xfc9ff06f
	.word 0x03200513
	.word 0x060000ef
	.word 0xfbdff06f
	.word 0x02800513
	.word 0x054000ef
	.word 0xfb1ff06f
	.word 0x01e00513
	.word 0x048000ef
	.word 0xfa5ff06f
	.word 0x01400513
	.word 0x03c000ef
	.word 0xf99ff06f
	.word 0x00000513
	.word 0x030000ef
	.word 0xf8dff06f
.section .text
.globl _start

main:
	.word 0xff010113
	.word 0x00112623
	.word 0xf11ff0ef
	.word 0x00000513
	.word 0x00c12083
	.word 0x01010113
	.word 0x00008067
.section .text
.globl _start

getchar_uart:
	.word 0x400007b7
	.word 0x0007a503
	.word 0x00008067
.section .text
.globl _start

putchar_uart:
	.word 0x400007b7
	.word 0x00a7a223
	.word 0x00008067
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
