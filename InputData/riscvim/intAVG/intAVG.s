Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	05c000ef          	jal	64 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00912223          	sw	s1,4(sp)
  28:	00a00413          	li	s0,10
  2c:	00000493          	li	s1,0
  30:	050000ef          	jal	80 <getchar_uart>
  34:	00a484b3          	add	s1,s1,a0
  38:	fff40413          	addi	s0,s0,-1
  3c:	fe041ae3          	bnez	s0,30 <benchmark_main+0x18>
  40:	00a00513          	li	a0,10
  44:	02a4c533          	div	a0,s1,a0
  48:	044000ef          	jal	8c <putchar_uart>
  4c:	00000513          	li	a0,0
  50:	00c12083          	lw	ra,12(sp)
  54:	00812403          	lw	s0,8(sp)
  58:	00412483          	lw	s1,4(sp)
  5c:	01010113          	addi	sp,sp,16
  60:	00008067          	ret

Disassembly of section .text.main:

00000064 <main>:
  64:	ff010113          	addi	sp,sp,-16
  68:	00112623          	sw	ra,12(sp)
  6c:	fadff0ef          	jal	18 <benchmark_main>
  70:	00000513          	li	a0,0
  74:	00c12083          	lw	ra,12(sp)
  78:	01010113          	addi	sp,sp,16
  7c:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000080 <getchar_uart>:
  80:	400007b7          	lui	a5,0x40000
  84:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  88:	00008067          	ret

Disassembly of section .text.putchar_uart:

0000008c <putchar_uart>:
  8c:	400007b7          	lui	a5,0x40000
  90:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  94:	00008067          	ret

