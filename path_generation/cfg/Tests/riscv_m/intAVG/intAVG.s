Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	090000ef          	jal	98 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	00a00793          	li	a5,10
  2c:	fef42223          	sw	a5,-28(s0)
  30:	fe042623          	sw	zero,-20(s0)
  34:	fe042423          	sw	zero,-24(s0)
  38:	0240006f          	j	5c <benchmark_main+0x44>
  3c:	088000ef          	jal	c4 <getchar_uart>
  40:	00050713          	mv	a4,a0
  44:	fec42783          	lw	a5,-20(s0)
  48:	00e787b3          	add	a5,a5,a4
  4c:	fef42623          	sw	a5,-20(s0)
  50:	fe842783          	lw	a5,-24(s0)
  54:	00178793          	addi	a5,a5,1
  58:	fef42423          	sw	a5,-24(s0)
  5c:	fe842703          	lw	a4,-24(s0)
  60:	fe442783          	lw	a5,-28(s0)
  64:	fcf74ce3          	blt	a4,a5,3c <benchmark_main+0x24>
  68:	fec42703          	lw	a4,-20(s0)
  6c:	fe442783          	lw	a5,-28(s0)
  70:	02f747b3          	div	a5,a4,a5
  74:	fef42023          	sw	a5,-32(s0)
  78:	fe042503          	lw	a0,-32(s0)
  7c:	06c000ef          	jal	e8 <putchar_uart>
  80:	00000793          	li	a5,0
  84:	00078513          	mv	a0,a5
  88:	01c12083          	lw	ra,28(sp)
  8c:	01812403          	lw	s0,24(sp)
  90:	02010113          	addi	sp,sp,32
  94:	00008067          	ret

00000098 <main>:
  98:	ff010113          	addi	sp,sp,-16
  9c:	00112623          	sw	ra,12(sp)
  a0:	00812423          	sw	s0,8(sp)
  a4:	01010413          	addi	s0,sp,16
  a8:	f71ff0ef          	jal	18 <benchmark_main>
  ac:	00000793          	li	a5,0
  b0:	00078513          	mv	a0,a5
  b4:	00c12083          	lw	ra,12(sp)
  b8:	00812403          	lw	s0,8(sp)
  bc:	01010113          	addi	sp,sp,16
  c0:	00008067          	ret

000000c4 <getchar_uart>:
  c4:	ff010113          	addi	sp,sp,-16
  c8:	00812623          	sw	s0,12(sp)
  cc:	01010413          	addi	s0,sp,16
  d0:	400007b7          	lui	a5,0x40000
  d4:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  d8:	00078513          	mv	a0,a5
  dc:	00c12403          	lw	s0,12(sp)
  e0:	01010113          	addi	sp,sp,16
  e4:	00008067          	ret

000000e8 <putchar_uart>:
  e8:	fe010113          	addi	sp,sp,-32
  ec:	00812e23          	sw	s0,28(sp)
  f0:	02010413          	addi	s0,sp,32
  f4:	fea42623          	sw	a0,-20(s0)
  f8:	400007b7          	lui	a5,0x40000
  fc:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 100:	fec42703          	lw	a4,-20(s0)
 104:	00e7a023          	sw	a4,0(a5)
 108:	00000013          	nop
 10c:	01c12403          	lw	s0,28(sp)
 110:	02010113          	addi	sp,sp,32
 114:	00008067          	ret

