
./build/programs/4way/4way.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	094000ef          	jal	9c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	0a0000ef          	jal	c8 <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	098000ef          	jal	c8 <getchar_uart>
  34:	fea42423          	sw	a0,-24(s0)
  38:	fec42703          	lw	a4,-20(s0)
  3c:	07a00793          	li	a5,122
  40:	02e7d463          	bge	a5,a4,68 <benchmark_main+0x50>
  44:	fe842703          	lw	a4,-24(s0)
  48:	ebf00793          	li	a5,-321
  4c:	00f75863          	bge	a4,a5,5c <benchmark_main+0x44>
  50:	00100513          	li	a0,1
  54:	098000ef          	jal	ec <putchar_uart>
  58:	0340006f          	j	8c <benchmark_main+0x74>
  5c:	00200513          	li	a0,2
  60:	08c000ef          	jal	ec <putchar_uart>
  64:	0280006f          	j	8c <benchmark_main+0x74>
  68:	fe842703          	lw	a4,-24(s0)
  6c:	ebf00793          	li	a5,-321
  70:	00f75863          	bge	a4,a5,80 <benchmark_main+0x68>
  74:	00300513          	li	a0,3
  78:	074000ef          	jal	ec <putchar_uart>
  7c:	0100006f          	j	8c <benchmark_main+0x74>
  80:	00400513          	li	a0,4
  84:	068000ef          	jal	ec <putchar_uart>
  88:	00000013          	nop
  8c:	01c12083          	lw	ra,28(sp)
  90:	01812403          	lw	s0,24(sp)
  94:	02010113          	addi	sp,sp,32
  98:	00008067          	ret

0000009c <main>:
  9c:	ff010113          	addi	sp,sp,-16
  a0:	00112623          	sw	ra,12(sp)
  a4:	00812423          	sw	s0,8(sp)
  a8:	01010413          	addi	s0,sp,16
  ac:	f6dff0ef          	jal	18 <benchmark_main>
  b0:	00000793          	li	a5,0
  b4:	00078513          	mv	a0,a5
  b8:	00c12083          	lw	ra,12(sp)
  bc:	00812403          	lw	s0,8(sp)
  c0:	01010113          	addi	sp,sp,16
  c4:	00008067          	ret

000000c8 <getchar_uart>:
  c8:	ff010113          	addi	sp,sp,-16
  cc:	00812623          	sw	s0,12(sp)
  d0:	01010413          	addi	s0,sp,16
  d4:	400007b7          	lui	a5,0x40000
  d8:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  dc:	00078513          	mv	a0,a5
  e0:	00c12403          	lw	s0,12(sp)
  e4:	01010113          	addi	sp,sp,16
  e8:	00008067          	ret

000000ec <putchar_uart>:
  ec:	fe010113          	addi	sp,sp,-32
  f0:	00812e23          	sw	s0,28(sp)
  f4:	02010413          	addi	s0,sp,32
  f8:	fea42623          	sw	a0,-20(s0)
  fc:	400007b7          	lui	a5,0x40000
 100:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 104:	fec42703          	lw	a4,-20(s0)
 108:	00e7a023          	sw	a4,0(a5)
 10c:	00000013          	nop
 110:	01c12403          	lw	s0,28(sp)
 114:	02010113          	addi	sp,sp,32
 118:	00008067          	ret
