Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	060000ef          	jal	68 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	06c000ef          	jal	94 <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	064000ef          	jal	94 <getchar_uart>
  34:	fea42423          	sw	a0,-24(s0)
  38:	fec42703          	lw	a4,-20(s0)
  3c:	fe842783          	lw	a5,-24(s0)
  40:	02f707b3          	mul	a5,a4,a5
  44:	fef42223          	sw	a5,-28(s0)
  48:	fe442503          	lw	a0,-28(s0)
  4c:	06c000ef          	jal	b8 <putchar_uart>
  50:	00000793          	li	a5,0
  54:	00078513          	mv	a0,a5
  58:	01c12083          	lw	ra,28(sp)
  5c:	01812403          	lw	s0,24(sp)
  60:	02010113          	addi	sp,sp,32
  64:	00008067          	ret

00000068 <main>:
  68:	ff010113          	addi	sp,sp,-16
  6c:	00112623          	sw	ra,12(sp)
  70:	00812423          	sw	s0,8(sp)
  74:	01010413          	addi	s0,sp,16
  78:	fa1ff0ef          	jal	18 <benchmark_main>
  7c:	00000793          	li	a5,0
  80:	00078513          	mv	a0,a5
  84:	00c12083          	lw	ra,12(sp)
  88:	00812403          	lw	s0,8(sp)
  8c:	01010113          	addi	sp,sp,16
  90:	00008067          	ret

00000094 <getchar_uart>:
  94:	ff010113          	addi	sp,sp,-16
  98:	00812623          	sw	s0,12(sp)
  9c:	01010413          	addi	s0,sp,16
  a0:	400007b7          	lui	a5,0x40000
  a4:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  a8:	00078513          	mv	a0,a5
  ac:	00c12403          	lw	s0,12(sp)
  b0:	01010113          	addi	sp,sp,16
  b4:	00008067          	ret

000000b8 <putchar_uart>:
  b8:	fe010113          	addi	sp,sp,-32
  bc:	00812e23          	sw	s0,28(sp)
  c0:	02010413          	addi	s0,sp,32
  c4:	fea42623          	sw	a0,-20(s0)
  c8:	400007b7          	lui	a5,0x40000
  cc:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
  d0:	fec42703          	lw	a4,-20(s0)
  d4:	00e7a023          	sw	a4,0(a5)
  d8:	00000013          	nop
  dc:	01c12403          	lw	s0,28(sp)
  e0:	02010113          	addi	sp,sp,32
  e4:	00008067          	ret

