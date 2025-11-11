
./build/programs/Tea8/Tea8.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	360000ef          	jal	368 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <code>:
  18:	fc010113          	addi	sp,sp,-64 # 5ffc0 <__heap_start+0x1ffc0>
  1c:	02812e23          	sw	s0,60(sp)
  20:	04010413          	addi	s0,sp,64
  24:	fca42623          	sw	a0,-52(s0)
  28:	fcb42423          	sw	a1,-56(s0)
  2c:	fcc42783          	lw	a5,-52(s0)
  30:	0007a783          	lw	a5,0(a5)
  34:	fef42623          	sw	a5,-20(s0)
  38:	fcc42783          	lw	a5,-52(s0)
  3c:	0047a783          	lw	a5,4(a5)
  40:	fef42423          	sw	a5,-24(s0)
  44:	fe042223          	sw	zero,-28(s0)
  48:	9e3787b7          	lui	a5,0x9e378
  4c:	9b978793          	addi	a5,a5,-1607 # 9e3779b9 <IO_BASE+0x5e3779b9>
  50:	fcf42e23          	sw	a5,-36(s0)
  54:	fe042023          	sw	zero,-32(s0)
  58:	0bc0006f          	j	114 <code+0xfc>
  5c:	fe442703          	lw	a4,-28(s0)
  60:	fdc42783          	lw	a5,-36(s0)
  64:	00f707b3          	add	a5,a4,a5
  68:	fef42223          	sw	a5,-28(s0)
  6c:	fe842783          	lw	a5,-24(s0)
  70:	00479713          	slli	a4,a5,0x4
  74:	fc842783          	lw	a5,-56(s0)
  78:	0007a783          	lw	a5,0(a5)
  7c:	00f70733          	add	a4,a4,a5
  80:	fe842683          	lw	a3,-24(s0)
  84:	fe442783          	lw	a5,-28(s0)
  88:	00f687b3          	add	a5,a3,a5
  8c:	00f74733          	xor	a4,a4,a5
  90:	fe842783          	lw	a5,-24(s0)
  94:	0057d693          	srli	a3,a5,0x5
  98:	fc842783          	lw	a5,-56(s0)
  9c:	00478793          	addi	a5,a5,4
  a0:	0007a783          	lw	a5,0(a5)
  a4:	00f687b3          	add	a5,a3,a5
  a8:	00f747b3          	xor	a5,a4,a5
  ac:	fec42703          	lw	a4,-20(s0)
  b0:	00f707b3          	add	a5,a4,a5
  b4:	fef42623          	sw	a5,-20(s0)
  b8:	fec42783          	lw	a5,-20(s0)
  bc:	00479713          	slli	a4,a5,0x4
  c0:	fc842783          	lw	a5,-56(s0)
  c4:	00878793          	addi	a5,a5,8
  c8:	0007a783          	lw	a5,0(a5)
  cc:	00f70733          	add	a4,a4,a5
  d0:	fec42683          	lw	a3,-20(s0)
  d4:	fe442783          	lw	a5,-28(s0)
  d8:	00f687b3          	add	a5,a3,a5
  dc:	00f74733          	xor	a4,a4,a5
  e0:	fec42783          	lw	a5,-20(s0)
  e4:	0057d693          	srli	a3,a5,0x5
  e8:	fc842783          	lw	a5,-56(s0)
  ec:	00c78793          	addi	a5,a5,12
  f0:	0007a783          	lw	a5,0(a5)
  f4:	00f687b3          	add	a5,a3,a5
  f8:	00f747b3          	xor	a5,a4,a5
  fc:	fe842703          	lw	a4,-24(s0)
 100:	00f707b3          	add	a5,a4,a5
 104:	fef42423          	sw	a5,-24(s0)
 108:	fe042783          	lw	a5,-32(s0)
 10c:	00178793          	addi	a5,a5,1
 110:	fef42023          	sw	a5,-32(s0)
 114:	fe042703          	lw	a4,-32(s0)
 118:	01f00793          	li	a5,31
 11c:	f4e7d0e3          	bge	a5,a4,5c <code+0x44>
 120:	fcc42783          	lw	a5,-52(s0)
 124:	fec42703          	lw	a4,-20(s0)
 128:	00e7a023          	sw	a4,0(a5)
 12c:	fcc42783          	lw	a5,-52(s0)
 130:	00478793          	addi	a5,a5,4
 134:	fe842703          	lw	a4,-24(s0)
 138:	00e7a023          	sw	a4,0(a5)
 13c:	00000013          	nop
 140:	03c12403          	lw	s0,60(sp)
 144:	04010113          	addi	sp,sp,64
 148:	00008067          	ret

0000014c <decode>:
 14c:	fc010113          	addi	sp,sp,-64
 150:	02812e23          	sw	s0,60(sp)
 154:	04010413          	addi	s0,sp,64
 158:	fca42623          	sw	a0,-52(s0)
 15c:	fcb42423          	sw	a1,-56(s0)
 160:	fcc42783          	lw	a5,-52(s0)
 164:	0007a783          	lw	a5,0(a5)
 168:	fef42623          	sw	a5,-20(s0)
 16c:	fcc42783          	lw	a5,-52(s0)
 170:	0047a783          	lw	a5,4(a5)
 174:	fef42423          	sw	a5,-24(s0)
 178:	c6ef37b7          	lui	a5,0xc6ef3
 17c:	72078793          	addi	a5,a5,1824 # c6ef3720 <IO_BASE+0x86ef3720>
 180:	fef42223          	sw	a5,-28(s0)
 184:	9e3787b7          	lui	a5,0x9e378
 188:	9b978793          	addi	a5,a5,-1607 # 9e3779b9 <IO_BASE+0x5e3779b9>
 18c:	fcf42e23          	sw	a5,-36(s0)
 190:	fe042023          	sw	zero,-32(s0)
 194:	0bc0006f          	j	250 <decode+0x104>
 198:	fec42783          	lw	a5,-20(s0)
 19c:	00479713          	slli	a4,a5,0x4
 1a0:	fc842783          	lw	a5,-56(s0)
 1a4:	00878793          	addi	a5,a5,8
 1a8:	0007a783          	lw	a5,0(a5)
 1ac:	00f70733          	add	a4,a4,a5
 1b0:	fec42683          	lw	a3,-20(s0)
 1b4:	fe442783          	lw	a5,-28(s0)
 1b8:	00f687b3          	add	a5,a3,a5
 1bc:	00f74733          	xor	a4,a4,a5
 1c0:	fec42783          	lw	a5,-20(s0)
 1c4:	0057d693          	srli	a3,a5,0x5
 1c8:	fc842783          	lw	a5,-56(s0)
 1cc:	00c78793          	addi	a5,a5,12
 1d0:	0007a783          	lw	a5,0(a5)
 1d4:	00f687b3          	add	a5,a3,a5
 1d8:	00f747b3          	xor	a5,a4,a5
 1dc:	fe842703          	lw	a4,-24(s0)
 1e0:	40f707b3          	sub	a5,a4,a5
 1e4:	fef42423          	sw	a5,-24(s0)
 1e8:	fe842783          	lw	a5,-24(s0)
 1ec:	00479713          	slli	a4,a5,0x4
 1f0:	fc842783          	lw	a5,-56(s0)
 1f4:	0007a783          	lw	a5,0(a5)
 1f8:	00f70733          	add	a4,a4,a5
 1fc:	fe842683          	lw	a3,-24(s0)
 200:	fe442783          	lw	a5,-28(s0)
 204:	00f687b3          	add	a5,a3,a5
 208:	00f74733          	xor	a4,a4,a5
 20c:	fe842783          	lw	a5,-24(s0)
 210:	0057d693          	srli	a3,a5,0x5
 214:	fc842783          	lw	a5,-56(s0)
 218:	00478793          	addi	a5,a5,4
 21c:	0007a783          	lw	a5,0(a5)
 220:	00f687b3          	add	a5,a3,a5
 224:	00f747b3          	xor	a5,a4,a5
 228:	fec42703          	lw	a4,-20(s0)
 22c:	40f707b3          	sub	a5,a4,a5
 230:	fef42623          	sw	a5,-20(s0)
 234:	fe442703          	lw	a4,-28(s0)
 238:	fdc42783          	lw	a5,-36(s0)
 23c:	40f707b3          	sub	a5,a4,a5
 240:	fef42223          	sw	a5,-28(s0)
 244:	fe042783          	lw	a5,-32(s0)
 248:	00178793          	addi	a5,a5,1
 24c:	fef42023          	sw	a5,-32(s0)
 250:	fe042703          	lw	a4,-32(s0)
 254:	01f00793          	li	a5,31
 258:	f4e7d0e3          	bge	a5,a4,198 <decode+0x4c>
 25c:	fcc42783          	lw	a5,-52(s0)
 260:	fec42703          	lw	a4,-20(s0)
 264:	00e7a023          	sw	a4,0(a5)
 268:	fcc42783          	lw	a5,-52(s0)
 26c:	00478793          	addi	a5,a5,4
 270:	fe842703          	lw	a4,-24(s0)
 274:	00e7a023          	sw	a4,0(a5)
 278:	00000013          	nop
 27c:	03c12403          	lw	s0,60(sp)
 280:	04010113          	addi	sp,sp,64
 284:	00008067          	ret

00000288 <benchmark_main>:
 288:	fd010113          	addi	sp,sp,-48
 28c:	02112623          	sw	ra,44(sp)
 290:	02812423          	sw	s0,40(sp)
 294:	03010413          	addi	s0,sp,48
 298:	3e800793          	li	a5,1000
 29c:	0007a603          	lw	a2,0(a5)
 2a0:	0047a683          	lw	a3,4(a5)
 2a4:	0087a703          	lw	a4,8(a5)
 2a8:	00c7a783          	lw	a5,12(a5)
 2ac:	fcc42c23          	sw	a2,-40(s0)
 2b0:	fcd42e23          	sw	a3,-36(s0)
 2b4:	fee42023          	sw	a4,-32(s0)
 2b8:	fef42223          	sw	a5,-28(s0)
 2bc:	00200793          	li	a5,2
 2c0:	fef42423          	sw	a5,-24(s0)
 2c4:	fe042623          	sw	zero,-20(s0)
 2c8:	0800006f          	j	348 <benchmark_main+0xc0>
 2cc:	0c8000ef          	jal	394 <getchar_uart>
 2d0:	00050793          	mv	a5,a0
 2d4:	fcf42823          	sw	a5,-48(s0)
 2d8:	0bc000ef          	jal	394 <getchar_uart>
 2dc:	00050793          	mv	a5,a0
 2e0:	fcf42a23          	sw	a5,-44(s0)
 2e4:	fd840713          	addi	a4,s0,-40
 2e8:	fd040793          	addi	a5,s0,-48
 2ec:	00070593          	mv	a1,a4
 2f0:	00078513          	mv	a0,a5
 2f4:	d25ff0ef          	jal	18 <code>
 2f8:	fd042783          	lw	a5,-48(s0)
 2fc:	00078513          	mv	a0,a5
 300:	0b8000ef          	jal	3b8 <putchar_uart>
 304:	fd442783          	lw	a5,-44(s0)
 308:	00078513          	mv	a0,a5
 30c:	0ac000ef          	jal	3b8 <putchar_uart>
 310:	fd840713          	addi	a4,s0,-40
 314:	fd040793          	addi	a5,s0,-48
 318:	00070593          	mv	a1,a4
 31c:	00078513          	mv	a0,a5
 320:	e2dff0ef          	jal	14c <decode>
 324:	fd042783          	lw	a5,-48(s0)
 328:	00078513          	mv	a0,a5
 32c:	08c000ef          	jal	3b8 <putchar_uart>
 330:	fd442783          	lw	a5,-44(s0)
 334:	00078513          	mv	a0,a5
 338:	080000ef          	jal	3b8 <putchar_uart>
 33c:	fec42783          	lw	a5,-20(s0)
 340:	00178793          	addi	a5,a5,1
 344:	fef42623          	sw	a5,-20(s0)
 348:	fec42703          	lw	a4,-20(s0)
 34c:	fe842783          	lw	a5,-24(s0)
 350:	f6f74ee3          	blt	a4,a5,2cc <benchmark_main+0x44>
 354:	00000013          	nop
 358:	02c12083          	lw	ra,44(sp)
 35c:	02812403          	lw	s0,40(sp)
 360:	03010113          	addi	sp,sp,48
 364:	00008067          	ret

00000368 <main>:
 368:	ff010113          	addi	sp,sp,-16
 36c:	00112623          	sw	ra,12(sp)
 370:	00812423          	sw	s0,8(sp)
 374:	01010413          	addi	s0,sp,16
 378:	f11ff0ef          	jal	288 <benchmark_main>
 37c:	00000793          	li	a5,0
 380:	00078513          	mv	a0,a5
 384:	00c12083          	lw	ra,12(sp)
 388:	00812403          	lw	s0,8(sp)
 38c:	01010113          	addi	sp,sp,16
 390:	00008067          	ret

00000394 <getchar_uart>:
 394:	ff010113          	addi	sp,sp,-16
 398:	00812623          	sw	s0,12(sp)
 39c:	01010413          	addi	s0,sp,16
 3a0:	400007b7          	lui	a5,0x40000
 3a4:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 3a8:	00078513          	mv	a0,a5
 3ac:	00c12403          	lw	s0,12(sp)
 3b0:	01010113          	addi	sp,sp,16
 3b4:	00008067          	ret

000003b8 <putchar_uart>:
 3b8:	fe010113          	addi	sp,sp,-32
 3bc:	00812e23          	sw	s0,28(sp)
 3c0:	02010413          	addi	s0,sp,32
 3c4:	fea42623          	sw	a0,-20(s0)
 3c8:	400007b7          	lui	a5,0x40000
 3cc:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 3d0:	fec42703          	lw	a4,-20(s0)
 3d4:	00e7a023          	sw	a4,0(a5)
 3d8:	00000013          	nop
 3dc:	01c12403          	lw	s0,28(sp)
 3e0:	02010113          	addi	sp,sp,32
 3e4:	00008067          	ret

Disassembly of section .rodata:

000003e8 <__rodata_start>:
 3e8:	0000007b          	.insn	4, 0x007b
 3ec:	01c8                	.insn	2, 0x01c8
 3ee:	0000                	.insn	2, 0x
 3f0:	0315                	.insn	2, 0x0315
 3f2:	0000                	.insn	2, 0x
 3f4:	000003f3          	.insn	4, 0x03f3
