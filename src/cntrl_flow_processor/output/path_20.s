.section .text
.globl _start

_start:
	.word 0x00060137
	.word 0x00010113
	.word 0x278000ef
	.word 0x0040006f
_exit:
	.word 0x00100073
	.word 0x0000006f
rle_encode_block:
	.word 0x00050f13
	.word 0xfff00813
	.word 0x00000513
	.word 0x00000793
	.word 0x00300313
	.word 0x00279613
	.word 0x00cf0633
	.word 0x00251693
	.word 0x00d586b3
	j path_cntrl
	.word 0x00178793
	.word 0x00062703
	.word 0x00150893
	.word 0x00e6a023
	.word 0x00460613
	.word 0x00468693
	j path_cntrl
	.word 0x00070813
	.word 0x00088513
	.word 0xfd9ff06f
	.word 0x00279693
	.word 0x00df06b3
	.word 0x00000713
	.word 0x00400e13
	.word 0x0ff00e93
	j path_cntrl
	.word 0x0006a603
	beq x0, x0, rle_encode_block+0xb0
	.word 0x00170713
	.word 0x0ff77713
	.word 0x00178793
	.word 0x00468693
	.word 0xffd712e3
	.word 0x00250613
	.word 0x00289893
	.word 0x011588b3
	.word 0x0ff00713
	.word 0x00e8a023
	.word 0x00300713
	.word 0x02f75263
	.word 0x00060513
	.word 0xfff00813
	.word 0xf6dff06f
	.word 0x00008067
	.word 0x00250613
	.word 0x00289693
	.word 0x00d586b3
	.word 0x00e6a023
	.word 0x00279713
	.word 0x00ef0733
	.word 0x00072803
	.word 0x00350513
	.word 0x00261713
	.word 0x00e58733
	.word 0x01072023
	.word 0x00178793
	.word 0xf35ff06f
	.word 0x00250613
	.word 0x00289893
	.word 0x011588b3
	.word 0x00e8a023
	.word 0xfadff06f
rle_decode_block:
	.word 0x00050e13
	bne x0, x0, rle_decode_block+0xc0
	.word 0xfff00313
	.word 0x00000793
	.word 0x00000693
	.word 0x0700006f
	beq x0, x0, rle_decode_block+0x20
	.word 0x00008067
	.word 0x00268693
	.word 0x010e0833
	.word 0x00482883
	beq x0, x0, rle_decode_block+0x64
	.word 0x00300813
	.word 0x02a84e63
	.word 0x00078813
	.word 0x011507b3
	.word 0x00400893
	.word 0x00150513
	.word 0x00e82223
	.word 0x02f50863
	.word 0x00480813
	.word 0xff1518e3
	.word 0x00050793
	.word 0xfff00313
	.word 0x0200006f
	.word 0x00050793
	.word 0xfff00313
	.word 0x0140006f
	.word 0x00050793
	.word 0xfff00313
	.word 0x0080006f
	.word 0xfff00313
	j path_cntrl
	.word 0x00168893
	.word 0x00269813
	.word 0x010e0733
	.word 0x00072703
	.word 0x00178513
	.word 0x00279793
	.word 0x00f607b3
	.word 0x00e7a023
	j path_cntrl
	.word 0x00070313
	.word 0x00050793
	.word 0x00088693
	.word 0xfcdff06f
	.word 0x00078513
	.word 0x00008067
	.word 0x00000513
	.word 0x00008067
benchmark_main:
	.word 0xfb010113
	.word 0x04112623
	.word 0x04812423
	.word 0x04912223
	.word 0x05212023
	.word 0x03010413
	.word 0x04010493
	.word 0x0a8000ef
	.word 0x00a42023
	.word 0x00440413
	j path_cntrl
	.word 0x01010593
	.word 0x03010513
	.word 0xe0dff0ef
	.word 0x00050913
	bne x0, x0, benchmark_main+0x5c
	.word 0x01010493
	.word 0x00000413
	.word 0x0004a503
	.word 0x084000ef
	.word 0x00140413
	.word 0x00448493
	j path_cntrl
	.word 0x00010613
	.word 0x00090593
	.word 0x01010513
	.word 0xed1ff0ef
	.word 0x00050913
	bne x0, x0, benchmark_main+0x90
	.word 0x00010493
	.word 0x00000413
	.word 0x0004a503
	.word 0x050000ef
	.word 0x00140413
	.word 0x00448493
	j path_cntrl
	.word 0x04c12083
	.word 0x04812403
	.word 0x04412483
	.word 0x04012903
	.word 0x05010113
	.word 0x00008067
main:
	.word 0xff010113
	.word 0x00112623
	.word 0xf51ff0ef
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
	.word 0x000001f4
	.word 0x000001f4
	.word 0x000001f4
	.word 0x00000204
	.word 0x00000040
	.word 0x00000068
	.word 0x00000080
	.word 0x00000040
	.word 0x0000005c
	.word 0x00000040
	.word 0x00000068
	.word 0x000000fc
	.word 0x000000c4
	.word 0x00000220
	.word 0x00000220
	.word 0x00000220
	.word 0x00000220
	.word 0x00000220
	.word 0x00000234
	.word 0x00000128
	.word 0x00000194
	.word 0x000001b8
	.word 0x00000194
	.word 0x000001b8
	.word 0x00000194
	.word 0x00000128
	.word 0x000001c8
	.word 0x00000254
	.word 0x00000254
	.word 0x00000254
	.word 0x00000268
