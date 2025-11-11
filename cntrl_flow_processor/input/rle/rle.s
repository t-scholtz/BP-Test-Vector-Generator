
./build/programs/rle/rle.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	3b8000ef          	jal	3c0 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <rle_encode_block>:
  18:	fc010113          	addi	sp,sp,-64 # 5ffc0 <__heap_start+0x1ffc0>
  1c:	02812e23          	sw	s0,60(sp)
  20:	04010413          	addi	s0,sp,64
  24:	fca42623          	sw	a0,-52(s0)
  28:	fcb42423          	sw	a1,-56(s0)
  2c:	fe042623          	sw	zero,-20(s0)
  30:	fe042423          	sw	zero,-24(s0)
  34:	fff00793          	li	a5,-1
  38:	fef42223          	sw	a5,-28(s0)
  3c:	fe0401a3          	sb	zero,-29(s0)
  40:	1380006f          	j	178 <rle_encode_block+0x160>
  44:	fec42783          	lw	a5,-20(s0)
  48:	00178713          	addi	a4,a5,1
  4c:	fee42623          	sw	a4,-20(s0)
  50:	00279793          	slli	a5,a5,0x2
  54:	fcc42703          	lw	a4,-52(s0)
  58:	00f707b3          	add	a5,a4,a5
  5c:	0007a783          	lw	a5,0(a5)
  60:	fcf42e23          	sw	a5,-36(s0)
  64:	fe842783          	lw	a5,-24(s0)
  68:	00178713          	addi	a4,a5,1
  6c:	fee42423          	sw	a4,-24(s0)
  70:	00279793          	slli	a5,a5,0x2
  74:	fc842703          	lw	a4,-56(s0)
  78:	00f707b3          	add	a5,a4,a5
  7c:	fdc42703          	lw	a4,-36(s0)
  80:	00e7a023          	sw	a4,0(a5)
  84:	fdc42703          	lw	a4,-36(s0)
  88:	fe442783          	lw	a5,-28(s0)
  8c:	0ef71263          	bne	a4,a5,170 <rle_encode_block+0x158>
  90:	fe0401a3          	sb	zero,-29(s0)
  94:	0280006f          	j	bc <rle_encode_block+0xa4>
  98:	fe344783          	lbu	a5,-29(s0)
  9c:	00178793          	addi	a5,a5,1
  a0:	fef401a3          	sb	a5,-29(s0)
  a4:	fec42783          	lw	a5,-20(s0)
  a8:	00178793          	addi	a5,a5,1
  ac:	fef42623          	sw	a5,-20(s0)
  b0:	fe344703          	lbu	a4,-29(s0)
  b4:	0ff00793          	li	a5,255
  b8:	02f70863          	beq	a4,a5,e8 <rle_encode_block+0xd0>
  bc:	fec42703          	lw	a4,-20(s0)
  c0:	00300793          	li	a5,3
  c4:	02e7c463          	blt	a5,a4,ec <rle_encode_block+0xd4>
  c8:	fec42783          	lw	a5,-20(s0)
  cc:	00279793          	slli	a5,a5,0x2
  d0:	fcc42703          	lw	a4,-52(s0)
  d4:	00f707b3          	add	a5,a4,a5
  d8:	0007a783          	lw	a5,0(a5)
  dc:	fe442703          	lw	a4,-28(s0)
  e0:	faf70ce3          	beq	a4,a5,98 <rle_encode_block+0x80>
  e4:	0080006f          	j	ec <rle_encode_block+0xd4>
  e8:	00000013          	nop
  ec:	fe842783          	lw	a5,-24(s0)
  f0:	00178713          	addi	a4,a5,1
  f4:	fee42423          	sw	a4,-24(s0)
  f8:	00279793          	slli	a5,a5,0x2
  fc:	fc842703          	lw	a4,-56(s0)
 100:	00f707b3          	add	a5,a4,a5
 104:	fe344703          	lbu	a4,-29(s0)
 108:	00e7a023          	sw	a4,0(a5)
 10c:	fec42703          	lw	a4,-20(s0)
 110:	00300793          	li	a5,3
 114:	04e7c863          	blt	a5,a4,164 <rle_encode_block+0x14c>
 118:	fec42783          	lw	a5,-20(s0)
 11c:	00178713          	addi	a4,a5,1
 120:	fee42623          	sw	a4,-20(s0)
 124:	00279793          	slli	a5,a5,0x2
 128:	fcc42703          	lw	a4,-52(s0)
 12c:	00f707b3          	add	a5,a4,a5
 130:	0007a783          	lw	a5,0(a5)
 134:	fcf42e23          	sw	a5,-36(s0)
 138:	fe842783          	lw	a5,-24(s0)
 13c:	00178713          	addi	a4,a5,1
 140:	fee42423          	sw	a4,-24(s0)
 144:	00279793          	slli	a5,a5,0x2
 148:	fc842703          	lw	a4,-56(s0)
 14c:	00f707b3          	add	a5,a4,a5
 150:	fdc42703          	lw	a4,-36(s0)
 154:	00e7a023          	sw	a4,0(a5)
 158:	fdc42783          	lw	a5,-36(s0)
 15c:	fef42223          	sw	a5,-28(s0)
 160:	0180006f          	j	178 <rle_encode_block+0x160>
 164:	fff00793          	li	a5,-1
 168:	fef42223          	sw	a5,-28(s0)
 16c:	00c0006f          	j	178 <rle_encode_block+0x160>
 170:	fdc42783          	lw	a5,-36(s0)
 174:	fef42223          	sw	a5,-28(s0)
 178:	fec42703          	lw	a4,-20(s0)
 17c:	00300793          	li	a5,3
 180:	ece7d2e3          	bge	a5,a4,44 <rle_encode_block+0x2c>
 184:	fe842783          	lw	a5,-24(s0)
 188:	00078513          	mv	a0,a5
 18c:	03c12403          	lw	s0,60(sp)
 190:	04010113          	addi	sp,sp,64
 194:	00008067          	ret

00000198 <rle_decode_block>:
 198:	fc010113          	addi	sp,sp,-64
 19c:	02812e23          	sw	s0,60(sp)
 1a0:	04010413          	addi	s0,sp,64
 1a4:	fca42623          	sw	a0,-52(s0)
 1a8:	fcb42423          	sw	a1,-56(s0)
 1ac:	fcc42223          	sw	a2,-60(s0)
 1b0:	fe042623          	sw	zero,-20(s0)
 1b4:	fe042423          	sw	zero,-24(s0)
 1b8:	fff00793          	li	a5,-1
 1bc:	fef42223          	sw	a5,-28(s0)
 1c0:	0d40006f          	j	294 <rle_decode_block+0xfc>
 1c4:	fec42783          	lw	a5,-20(s0)
 1c8:	00178713          	addi	a4,a5,1
 1cc:	fee42623          	sw	a4,-20(s0)
 1d0:	00279793          	slli	a5,a5,0x2
 1d4:	fcc42703          	lw	a4,-52(s0)
 1d8:	00f707b3          	add	a5,a4,a5
 1dc:	0007a783          	lw	a5,0(a5)
 1e0:	fcf42e23          	sw	a5,-36(s0)
 1e4:	fe842783          	lw	a5,-24(s0)
 1e8:	00178713          	addi	a4,a5,1
 1ec:	fee42423          	sw	a4,-24(s0)
 1f0:	00279793          	slli	a5,a5,0x2
 1f4:	fc442703          	lw	a4,-60(s0)
 1f8:	00f707b3          	add	a5,a4,a5
 1fc:	fdc42703          	lw	a4,-36(s0)
 200:	00e7a023          	sw	a4,0(a5)
 204:	fdc42703          	lw	a4,-36(s0)
 208:	fe442783          	lw	a5,-28(s0)
 20c:	08f71063          	bne	a4,a5,28c <rle_decode_block+0xf4>
 210:	fec42703          	lw	a4,-20(s0)
 214:	fc842783          	lw	a5,-56(s0)
 218:	06f75a63          	bge	a4,a5,28c <rle_decode_block+0xf4>
 21c:	fec42783          	lw	a5,-20(s0)
 220:	00178713          	addi	a4,a5,1
 224:	fee42623          	sw	a4,-20(s0)
 228:	00279793          	slli	a5,a5,0x2
 22c:	fcc42703          	lw	a4,-52(s0)
 230:	00f707b3          	add	a5,a4,a5
 234:	0007a783          	lw	a5,0(a5)
 238:	fef42023          	sw	a5,-32(s0)
 23c:	0300006f          	j	26c <rle_decode_block+0xd4>
 240:	fe842783          	lw	a5,-24(s0)
 244:	00178713          	addi	a4,a5,1
 248:	fee42423          	sw	a4,-24(s0)
 24c:	00279793          	slli	a5,a5,0x2
 250:	fc442703          	lw	a4,-60(s0)
 254:	00f707b3          	add	a5,a4,a5
 258:	fdc42703          	lw	a4,-36(s0)
 25c:	00e7a023          	sw	a4,0(a5)
 260:	fe042783          	lw	a5,-32(s0)
 264:	fff78793          	addi	a5,a5,-1
 268:	fef42023          	sw	a5,-32(s0)
 26c:	fe042783          	lw	a5,-32(s0)
 270:	00f05863          	blez	a5,280 <rle_decode_block+0xe8>
 274:	fe842703          	lw	a4,-24(s0)
 278:	00300793          	li	a5,3
 27c:	fce7d2e3          	bge	a5,a4,240 <rle_decode_block+0xa8>
 280:	fff00793          	li	a5,-1
 284:	fef42223          	sw	a5,-28(s0)
 288:	00c0006f          	j	294 <rle_decode_block+0xfc>
 28c:	fdc42783          	lw	a5,-36(s0)
 290:	fef42223          	sw	a5,-28(s0)
 294:	fec42703          	lw	a4,-20(s0)
 298:	fc842783          	lw	a5,-56(s0)
 29c:	f2f744e3          	blt	a4,a5,1c4 <rle_decode_block+0x2c>
 2a0:	fe842783          	lw	a5,-24(s0)
 2a4:	00078513          	mv	a0,a5
 2a8:	03c12403          	lw	s0,60(sp)
 2ac:	04010113          	addi	sp,sp,64
 2b0:	00008067          	ret

000002b4 <benchmark_main>:
 2b4:	f9010113          	addi	sp,sp,-112
 2b8:	06112623          	sw	ra,108(sp)
 2bc:	06812423          	sw	s0,104(sp)
 2c0:	07010413          	addi	s0,sp,112
 2c4:	fe042623          	sw	zero,-20(s0)
 2c8:	02c0006f          	j	2f4 <benchmark_main+0x40>
 2cc:	120000ef          	jal	3ec <getchar_uart>
 2d0:	00050713          	mv	a4,a0
 2d4:	fec42783          	lw	a5,-20(s0)
 2d8:	00279793          	slli	a5,a5,0x2
 2dc:	ff078793          	addi	a5,a5,-16
 2e0:	008787b3          	add	a5,a5,s0
 2e4:	fce7ae23          	sw	a4,-36(a5)
 2e8:	fec42783          	lw	a5,-20(s0)
 2ec:	00178793          	addi	a5,a5,1
 2f0:	fef42623          	sw	a5,-20(s0)
 2f4:	fec42703          	lw	a4,-20(s0)
 2f8:	00300793          	li	a5,3
 2fc:	fce7d8e3          	bge	a5,a4,2cc <benchmark_main+0x18>
 300:	fac40713          	addi	a4,s0,-84
 304:	fcc40793          	addi	a5,s0,-52
 308:	00070593          	mv	a1,a4
 30c:	00078513          	mv	a0,a5
 310:	d09ff0ef          	jal	18 <rle_encode_block>
 314:	fea42023          	sw	a0,-32(s0)
 318:	fe042423          	sw	zero,-24(s0)
 31c:	02c0006f          	j	348 <benchmark_main+0x94>
 320:	fe842783          	lw	a5,-24(s0)
 324:	00279793          	slli	a5,a5,0x2
 328:	ff078793          	addi	a5,a5,-16
 32c:	008787b3          	add	a5,a5,s0
 330:	fbc7a783          	lw	a5,-68(a5)
 334:	00078513          	mv	a0,a5
 338:	0d8000ef          	jal	410 <putchar_uart>
 33c:	fe842783          	lw	a5,-24(s0)
 340:	00178793          	addi	a5,a5,1
 344:	fef42423          	sw	a5,-24(s0)
 348:	fe842703          	lw	a4,-24(s0)
 34c:	fe042783          	lw	a5,-32(s0)
 350:	fcf748e3          	blt	a4,a5,320 <benchmark_main+0x6c>
 354:	f9c40713          	addi	a4,s0,-100
 358:	fac40793          	addi	a5,s0,-84
 35c:	00070613          	mv	a2,a4
 360:	fe042583          	lw	a1,-32(s0)
 364:	00078513          	mv	a0,a5
 368:	e31ff0ef          	jal	198 <rle_decode_block>
 36c:	fca42e23          	sw	a0,-36(s0)
 370:	fe042223          	sw	zero,-28(s0)
 374:	02c0006f          	j	3a0 <benchmark_main+0xec>
 378:	fe442783          	lw	a5,-28(s0)
 37c:	00279793          	slli	a5,a5,0x2
 380:	ff078793          	addi	a5,a5,-16
 384:	008787b3          	add	a5,a5,s0
 388:	fac7a783          	lw	a5,-84(a5)
 38c:	00078513          	mv	a0,a5
 390:	080000ef          	jal	410 <putchar_uart>
 394:	fe442783          	lw	a5,-28(s0)
 398:	00178793          	addi	a5,a5,1
 39c:	fef42223          	sw	a5,-28(s0)
 3a0:	fe442703          	lw	a4,-28(s0)
 3a4:	fdc42783          	lw	a5,-36(s0)
 3a8:	fcf748e3          	blt	a4,a5,378 <benchmark_main+0xc4>
 3ac:	00000013          	nop
 3b0:	06c12083          	lw	ra,108(sp)
 3b4:	06812403          	lw	s0,104(sp)
 3b8:	07010113          	addi	sp,sp,112
 3bc:	00008067          	ret

000003c0 <main>:
 3c0:	ff010113          	addi	sp,sp,-16
 3c4:	00112623          	sw	ra,12(sp)
 3c8:	00812423          	sw	s0,8(sp)
 3cc:	01010413          	addi	s0,sp,16
 3d0:	ee5ff0ef          	jal	2b4 <benchmark_main>
 3d4:	00000793          	li	a5,0
 3d8:	00078513          	mv	a0,a5
 3dc:	00c12083          	lw	ra,12(sp)
 3e0:	00812403          	lw	s0,8(sp)
 3e4:	01010113          	addi	sp,sp,16
 3e8:	00008067          	ret

000003ec <getchar_uart>:
 3ec:	ff010113          	addi	sp,sp,-16
 3f0:	00812623          	sw	s0,12(sp)
 3f4:	01010413          	addi	s0,sp,16
 3f8:	400007b7          	lui	a5,0x40000
 3fc:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 400:	00078513          	mv	a0,a5
 404:	00c12403          	lw	s0,12(sp)
 408:	01010113          	addi	sp,sp,16
 40c:	00008067          	ret

00000410 <putchar_uart>:
 410:	fe010113          	addi	sp,sp,-32
 414:	00812e23          	sw	s0,28(sp)
 418:	02010413          	addi	s0,sp,32
 41c:	fea42623          	sw	a0,-20(s0)
 420:	400007b7          	lui	a5,0x40000
 424:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 428:	fec42703          	lw	a4,-20(s0)
 42c:	00e7a023          	sw	a4,0(a5)
 430:	00000013          	nop
 434:	01c12403          	lw	s0,28(sp)
 438:	02010113          	addi	sp,sp,32
 43c:	00008067          	ret
