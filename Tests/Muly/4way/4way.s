Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	07c000ef          	jal	84 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	07c000ef          	jal	a0 <getchar_uart>
  28:	00050413          	mv	s0,a0
  2c:	074000ef          	jal	a0 <getchar_uart>
  30:	07a00793          	li	a5,122
  34:	0287d863          	bge	a5,s0,64 <benchmark_main+0x4c>
  38:	ebf00793          	li	a5,-321
  3c:	00f55e63          	bge	a0,a5,58 <benchmark_main+0x40>
  40:	00100513          	li	a0,1
  44:	068000ef          	jal	ac <putchar_uart>
  48:	00c12083          	lw	ra,12(sp)
  4c:	00812403          	lw	s0,8(sp)
  50:	01010113          	addi	sp,sp,16
  54:	00008067          	ret
  58:	00200513          	li	a0,2
  5c:	050000ef          	jal	ac <putchar_uart>
  60:	fe9ff06f          	j	48 <benchmark_main+0x30>
  64:	ebf00793          	li	a5,-321
  68:	00f55863          	bge	a0,a5,78 <benchmark_main+0x60>
  6c:	00300513          	li	a0,3
  70:	03c000ef          	jal	ac <putchar_uart>
  74:	fd5ff06f          	j	48 <benchmark_main+0x30>
  78:	00400513          	li	a0,4
  7c:	030000ef          	jal	ac <putchar_uart>
  80:	fc9ff06f          	j	48 <benchmark_main+0x30>

00000084 <main>:
  84:	ff010113          	addi	sp,sp,-16
  88:	00112623          	sw	ra,12(sp)
  8c:	f8dff0ef          	jal	18 <benchmark_main>
  90:	00000513          	li	a0,0
  94:	00c12083          	lw	ra,12(sp)
  98:	01010113          	addi	sp,sp,16
  9c:	00008067          	ret

000000a0 <getchar_uart>:
  a0:	400007b7          	lui	a5,0x40000
  a4:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  a8:	00008067          	ret

000000ac <putchar_uart>:
  ac:	400007b7          	lui	a5,0x40000
  b0:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  b4:	00008067          	ret

