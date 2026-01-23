Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	1f8000ef          	jal	200 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	204000ef          	jal	22c <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	1fc000ef          	jal	22c <getchar_uart>
  34:	fea42423          	sw	a0,-24(s0)
  38:	fec42703          	lw	a4,-20(s0)
  3c:	fe842783          	lw	a5,-24(s0)
  40:	00f707b3          	add	a5,a4,a5
  44:	00078513          	mv	a0,a5
  48:	208000ef          	jal	250 <putchar_uart>
  4c:	fec42703          	lw	a4,-20(s0)
  50:	fe842783          	lw	a5,-24(s0)
  54:	40f707b3          	sub	a5,a4,a5
  58:	00078513          	mv	a0,a5
  5c:	1f4000ef          	jal	250 <putchar_uart>
  60:	fec42703          	lw	a4,-20(s0)
  64:	fe842783          	lw	a5,-24(s0)
  68:	02f707b3          	mul	a5,a4,a5
  6c:	00078513          	mv	a0,a5
  70:	1e0000ef          	jal	250 <putchar_uart>
  74:	fec42703          	lw	a4,-20(s0)
  78:	fe842783          	lw	a5,-24(s0)
  7c:	02f747b3          	div	a5,a4,a5
  80:	00078513          	mv	a0,a5
  84:	1cc000ef          	jal	250 <putchar_uart>
  88:	fec42703          	lw	a4,-20(s0)
  8c:	fe842783          	lw	a5,-24(s0)
  90:	02f767b3          	rem	a5,a4,a5
  94:	00078513          	mv	a0,a5
  98:	1b8000ef          	jal	250 <putchar_uart>
  9c:	fec42703          	lw	a4,-20(s0)
  a0:	fe842783          	lw	a5,-24(s0)
  a4:	00f777b3          	and	a5,a4,a5
  a8:	00078513          	mv	a0,a5
  ac:	1a4000ef          	jal	250 <putchar_uart>
  b0:	fec42703          	lw	a4,-20(s0)
  b4:	fe842783          	lw	a5,-24(s0)
  b8:	00f767b3          	or	a5,a4,a5
  bc:	00078513          	mv	a0,a5
  c0:	190000ef          	jal	250 <putchar_uart>
  c4:	fec42703          	lw	a4,-20(s0)
  c8:	fe842783          	lw	a5,-24(s0)
  cc:	00f747b3          	xor	a5,a4,a5
  d0:	00078513          	mv	a0,a5
  d4:	17c000ef          	jal	250 <putchar_uart>
  d8:	fec42783          	lw	a5,-20(s0)
  dc:	fff7c793          	not	a5,a5
  e0:	00078513          	mv	a0,a5
  e4:	16c000ef          	jal	250 <putchar_uart>
  e8:	fe842783          	lw	a5,-24(s0)
  ec:	fff7c793          	not	a5,a5
  f0:	00078513          	mv	a0,a5
  f4:	15c000ef          	jal	250 <putchar_uart>
  f8:	fec42783          	lw	a5,-20(s0)
  fc:	00279793          	slli	a5,a5,0x2
 100:	00078513          	mv	a0,a5
 104:	14c000ef          	jal	250 <putchar_uart>
 108:	fe842783          	lw	a5,-24(s0)
 10c:	4027d793          	srai	a5,a5,0x2
 110:	00078513          	mv	a0,a5
 114:	13c000ef          	jal	250 <putchar_uart>
 118:	fec42783          	lw	a5,-20(s0)
 11c:	40f007b3          	neg	a5,a5
 120:	00078513          	mv	a0,a5
 124:	12c000ef          	jal	250 <putchar_uart>
 128:	fe842503          	lw	a0,-24(s0)
 12c:	124000ef          	jal	250 <putchar_uart>
 130:	fec42783          	lw	a5,-20(s0)
 134:	fef42223          	sw	a5,-28(s0)
 138:	fe442703          	lw	a4,-28(s0)
 13c:	fe842783          	lw	a5,-24(s0)
 140:	00f707b3          	add	a5,a4,a5
 144:	fef42223          	sw	a5,-28(s0)
 148:	fe442503          	lw	a0,-28(s0)
 14c:	104000ef          	jal	250 <putchar_uart>
 150:	fe442783          	lw	a5,-28(s0)
 154:	fff78793          	addi	a5,a5,-1
 158:	fef42223          	sw	a5,-28(s0)
 15c:	fe442503          	lw	a0,-28(s0)
 160:	0f0000ef          	jal	250 <putchar_uart>
 164:	fe442783          	lw	a5,-28(s0)
 168:	00179793          	slli	a5,a5,0x1
 16c:	fef42223          	sw	a5,-28(s0)
 170:	fe442503          	lw	a0,-28(s0)
 174:	0dc000ef          	jal	250 <putchar_uart>
 178:	fe442783          	lw	a5,-28(s0)
 17c:	4017d793          	srai	a5,a5,0x1
 180:	fef42223          	sw	a5,-28(s0)
 184:	fe442503          	lw	a0,-28(s0)
 188:	0c8000ef          	jal	250 <putchar_uart>
 18c:	fec42783          	lw	a5,-20(s0)
 190:	00078a63          	beqz	a5,1a4 <benchmark_main+0x18c>
 194:	fe842783          	lw	a5,-24(s0)
 198:	00078663          	beqz	a5,1a4 <benchmark_main+0x18c>
 19c:	00100793          	li	a5,1
 1a0:	0080006f          	j	1a8 <benchmark_main+0x190>
 1a4:	00000793          	li	a5,0
 1a8:	00078513          	mv	a0,a5
 1ac:	0a4000ef          	jal	250 <putchar_uart>
 1b0:	fec42783          	lw	a5,-20(s0)
 1b4:	00079663          	bnez	a5,1c0 <benchmark_main+0x1a8>
 1b8:	fe842783          	lw	a5,-24(s0)
 1bc:	00078663          	beqz	a5,1c8 <benchmark_main+0x1b0>
 1c0:	00100793          	li	a5,1
 1c4:	0080006f          	j	1cc <benchmark_main+0x1b4>
 1c8:	00000793          	li	a5,0
 1cc:	00078513          	mv	a0,a5
 1d0:	080000ef          	jal	250 <putchar_uart>
 1d4:	fec42783          	lw	a5,-20(s0)
 1d8:	0017b793          	seqz	a5,a5
 1dc:	0ff7f793          	zext.b	a5,a5
 1e0:	00078513          	mv	a0,a5
 1e4:	06c000ef          	jal	250 <putchar_uart>
 1e8:	00000793          	li	a5,0
 1ec:	00078513          	mv	a0,a5
 1f0:	01c12083          	lw	ra,28(sp)
 1f4:	01812403          	lw	s0,24(sp)
 1f8:	02010113          	addi	sp,sp,32
 1fc:	00008067          	ret

00000200 <main>:
 200:	ff010113          	addi	sp,sp,-16
 204:	00112623          	sw	ra,12(sp)
 208:	00812423          	sw	s0,8(sp)
 20c:	01010413          	addi	s0,sp,16
 210:	e09ff0ef          	jal	18 <benchmark_main>
 214:	00000793          	li	a5,0
 218:	00078513          	mv	a0,a5
 21c:	00c12083          	lw	ra,12(sp)
 220:	00812403          	lw	s0,8(sp)
 224:	01010113          	addi	sp,sp,16
 228:	00008067          	ret

0000022c <getchar_uart>:
 22c:	ff010113          	addi	sp,sp,-16
 230:	00812623          	sw	s0,12(sp)
 234:	01010413          	addi	s0,sp,16
 238:	400007b7          	lui	a5,0x40000
 23c:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 240:	00078513          	mv	a0,a5
 244:	00c12403          	lw	s0,12(sp)
 248:	01010113          	addi	sp,sp,16
 24c:	00008067          	ret

00000250 <putchar_uart>:
 250:	fe010113          	addi	sp,sp,-32
 254:	00812e23          	sw	s0,28(sp)
 258:	02010413          	addi	s0,sp,32
 25c:	fea42623          	sw	a0,-20(s0)
 260:	400007b7          	lui	a5,0x40000
 264:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 268:	fec42703          	lw	a4,-20(s0)
 26c:	00e7a023          	sw	a4,0(a5)
 270:	00000013          	nop
 274:	01c12403          	lw	s0,28(sp)
 278:	02010113          	addi	sp,sp,32
 27c:	00008067          	ret

