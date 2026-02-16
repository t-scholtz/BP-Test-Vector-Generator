Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	62d000ef          	jal	e34 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <print_hash>:
  18:	fd010113          	addi	sp,sp,-48 # 5ffd0 <__heap_start+0x1ffd0>
  1c:	02112623          	sw	ra,44(sp)
  20:	02812423          	sw	s0,40(sp)
  24:	03010413          	addi	s0,sp,48
  28:	fca42e23          	sw	a0,-36(s0)
  2c:	fe042623          	sw	zero,-20(s0)
  30:	0280006f          	j	58 <print_hash+0x40>
  34:	fec42783          	lw	a5,-20(s0)
  38:	fdc42703          	lw	a4,-36(s0)
  3c:	00f707b3          	add	a5,a4,a5
  40:	0007c783          	lbu	a5,0(a5)
  44:	00078513          	mv	a0,a5
  48:	63d000ef          	jal	e84 <putchar_uart>
  4c:	fec42783          	lw	a5,-20(s0)
  50:	00178793          	addi	a5,a5,1
  54:	fef42623          	sw	a5,-20(s0)
  58:	fec42703          	lw	a4,-20(s0)
  5c:	01f00793          	li	a5,31
  60:	fce7dae3          	bge	a5,a4,34 <print_hash+0x1c>
  64:	00000013          	nop
  68:	00000013          	nop
  6c:	02c12083          	lw	ra,44(sp)
  70:	02812403          	lw	s0,40(sp)
  74:	03010113          	addi	sp,sp,48
  78:	00008067          	ret

0000007c <benchmark_main>:
  7c:	e5010113          	addi	sp,sp,-432
  80:	1a112623          	sw	ra,428(sp)
  84:	1a812423          	sw	s0,424(sp)
  88:	1b010413          	addi	s0,sp,432
  8c:	fe042623          	sw	zero,-20(s0)
  90:	0300006f          	j	c0 <benchmark_main+0x44>
  94:	5cd000ef          	jal	e60 <getchar_uart>
  98:	fea42423          	sw	a0,-24(s0)
  9c:	fe842783          	lw	a5,-24(s0)
  a0:	0ff7f713          	zext.b	a4,a5
  a4:	fec42783          	lw	a5,-20(s0)
  a8:	ff078793          	addi	a5,a5,-16
  ac:	008787b3          	add	a5,a5,s0
  b0:	e6e78423          	sb	a4,-408(a5)
  b4:	fec42783          	lw	a5,-20(s0)
  b8:	00178793          	addi	a5,a5,1
  bc:	fef42623          	sw	a5,-20(s0)
  c0:	fec42703          	lw	a4,-20(s0)
  c4:	0ff00793          	li	a5,255
  c8:	fce7d6e3          	bge	a5,a4,94 <benchmark_main+0x18>
  cc:	f7840793          	addi	a5,s0,-136
  d0:	00078513          	mv	a0,a5
  d4:	14c000ef          	jal	220 <sha256_init>
  d8:	f5840793          	addi	a5,s0,-168
  dc:	00078513          	mv	a0,a5
  e0:	f39ff0ef          	jal	18 <print_hash>
  e4:	e5840713          	addi	a4,s0,-424
  e8:	f7840793          	addi	a5,s0,-136
  ec:	10000613          	li	a2,256
  f0:	00070593          	mv	a1,a4
  f4:	00078513          	mv	a0,a5
  f8:	255000ef          	jal	b4c <sha256_update>
  fc:	f5840793          	addi	a5,s0,-168
 100:	00078513          	mv	a0,a5
 104:	f15ff0ef          	jal	18 <print_hash>
 108:	f5840713          	addi	a4,s0,-168
 10c:	f7840793          	addi	a5,s0,-136
 110:	00070593          	mv	a1,a4
 114:	00078513          	mv	a0,a5
 118:	3a9000ef          	jal	cc0 <sha256_final>
 11c:	f5840793          	addi	a5,s0,-168
 120:	00078513          	mv	a0,a5
 124:	ef5ff0ef          	jal	18 <print_hash>
 128:	00000793          	li	a5,0
 12c:	00078513          	mv	a0,a5
 130:	1ac12083          	lw	ra,428(sp)
 134:	1a812403          	lw	s0,424(sp)
 138:	1b010113          	addi	sp,sp,432
 13c:	00008067          	ret

00000140 <_byteswap64>:
 140:	fd010113          	addi	sp,sp,-48
 144:	02812623          	sw	s0,44(sp)
 148:	03010413          	addi	s0,sp,48
 14c:	fca42c23          	sw	a0,-40(s0)
 150:	fcb42e23          	sw	a1,-36(s0)
 154:	fdc42583          	lw	a1,-36(s0)
 158:	0005d313          	srli	t1,a1,0x0
 15c:	00000393          	li	t2,0
 160:	fe642623          	sw	t1,-20(s0)
 164:	fd842583          	lw	a1,-40(s0)
 168:	feb42423          	sw	a1,-24(s0)
 16c:	fe842583          	lw	a1,-24(s0)
 170:	0085d513          	srli	a0,a1,0x8
 174:	01859593          	slli	a1,a1,0x18
 178:	00a5e5b3          	or	a1,a1,a0
 17c:	ff010537          	lui	a0,0xff010
 180:	f0050513          	addi	a0,a0,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 184:	00a5f533          	and	a0,a1,a0
 188:	fe842583          	lw	a1,-24(s0)
 18c:	00859313          	slli	t1,a1,0x8
 190:	0185d593          	srli	a1,a1,0x18
 194:	0065e5b3          	or	a1,a1,t1
 198:	00ff0337          	lui	t1,0xff0
 19c:	0ff30313          	addi	t1,t1,255 # ff00ff <__bram_size+0xf900ff>
 1a0:	0065f5b3          	and	a1,a1,t1
 1a4:	00b565b3          	or	a1,a0,a1
 1a8:	00058e13          	mv	t3,a1
 1ac:	00000e93          	li	t4,0
 1b0:	000e1793          	slli	a5,t3,0x0
 1b4:	00000713          	li	a4,0
 1b8:	fec42583          	lw	a1,-20(s0)
 1bc:	0085d513          	srli	a0,a1,0x8
 1c0:	01859593          	slli	a1,a1,0x18
 1c4:	00a5e5b3          	or	a1,a1,a0
 1c8:	ff010537          	lui	a0,0xff010
 1cc:	f0050513          	addi	a0,a0,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 1d0:	00a5f533          	and	a0,a1,a0
 1d4:	fec42583          	lw	a1,-20(s0)
 1d8:	00859313          	slli	t1,a1,0x8
 1dc:	0185d593          	srli	a1,a1,0x18
 1e0:	0065e5b3          	or	a1,a1,t1
 1e4:	00ff0337          	lui	t1,0xff0
 1e8:	0ff30313          	addi	t1,t1,255 # ff00ff <__bram_size+0xf900ff>
 1ec:	0065f5b3          	and	a1,a1,t1
 1f0:	00b565b3          	or	a1,a0,a1
 1f4:	00058613          	mv	a2,a1
 1f8:	00000693          	li	a3,0
 1fc:	00c76833          	or	a6,a4,a2
 200:	00d7e8b3          	or	a7,a5,a3
 204:	00080713          	mv	a4,a6
 208:	00088793          	mv	a5,a7
 20c:	00070513          	mv	a0,a4
 210:	00078593          	mv	a1,a5
 214:	02c12403          	lw	s0,44(sp)
 218:	03010113          	addi	sp,sp,48
 21c:	00008067          	ret

00000220 <sha256_init>:
 220:	fe010113          	addi	sp,sp,-32
 224:	00812e23          	sw	s0,28(sp)
 228:	02010413          	addi	s0,sp,32
 22c:	fea42623          	sw	a0,-20(s0)
 230:	fec42783          	lw	a5,-20(s0)
 234:	00000693          	li	a3,0
 238:	00000713          	li	a4,0
 23c:	00d7a023          	sw	a3,0(a5)
 240:	00e7a223          	sw	a4,4(a5)
 244:	fec42783          	lw	a5,-20(s0)
 248:	6a09e737          	lui	a4,0x6a09e
 24c:	66770713          	addi	a4,a4,1639 # 6a09e667 <IO_BASE+0x2a09e667>
 250:	00e7a423          	sw	a4,8(a5)
 254:	fec42783          	lw	a5,-20(s0)
 258:	bb67b737          	lui	a4,0xbb67b
 25c:	e8570713          	addi	a4,a4,-379 # bb67ae85 <IO_BASE+0x7b67ae85>
 260:	00e7a623          	sw	a4,12(a5)
 264:	fec42783          	lw	a5,-20(s0)
 268:	3c6ef737          	lui	a4,0x3c6ef
 26c:	37270713          	addi	a4,a4,882 # 3c6ef372 <__bram_size+0x3c68f372>
 270:	00e7a823          	sw	a4,16(a5)
 274:	fec42783          	lw	a5,-20(s0)
 278:	a54ff737          	lui	a4,0xa54ff
 27c:	53a70713          	addi	a4,a4,1338 # a54ff53a <IO_BASE+0x654ff53a>
 280:	00e7aa23          	sw	a4,20(a5)
 284:	fec42783          	lw	a5,-20(s0)
 288:	510e5737          	lui	a4,0x510e5
 28c:	27f70713          	addi	a4,a4,639 # 510e527f <IO_BASE+0x110e527f>
 290:	00e7ac23          	sw	a4,24(a5)
 294:	fec42783          	lw	a5,-20(s0)
 298:	9b057737          	lui	a4,0x9b057
 29c:	88c70713          	addi	a4,a4,-1908 # 9b05688c <IO_BASE+0x5b05688c>
 2a0:	00e7ae23          	sw	a4,28(a5)
 2a4:	fec42783          	lw	a5,-20(s0)
 2a8:	1f83e737          	lui	a4,0x1f83e
 2ac:	9ab70713          	addi	a4,a4,-1621 # 1f83d9ab <__bram_size+0x1f7dd9ab>
 2b0:	02e7a023          	sw	a4,32(a5)
 2b4:	fec42783          	lw	a5,-20(s0)
 2b8:	5be0d737          	lui	a4,0x5be0d
 2bc:	d1970713          	addi	a4,a4,-743 # 5be0cd19 <IO_BASE+0x1be0cd19>
 2c0:	02e7a223          	sw	a4,36(a5)
 2c4:	fec42783          	lw	a5,-20(s0)
 2c8:	0207a423          	sw	zero,40(a5)
 2cc:	00000013          	nop
 2d0:	01c12403          	lw	s0,28(sp)
 2d4:	02010113          	addi	sp,sp,32
 2d8:	00008067          	ret

000002dc <burnStack>:
 2dc:	f6010113          	addi	sp,sp,-160
 2e0:	08112e23          	sw	ra,156(sp)
 2e4:	08812c23          	sw	s0,152(sp)
 2e8:	0a010413          	addi	s0,sp,160
 2ec:	f6a42623          	sw	a0,-148(s0)
 2f0:	f7040793          	addi	a5,s0,-144
 2f4:	08000613          	li	a2,128
 2f8:	00000593          	li	a1,0
 2fc:	00078513          	mv	a0,a5
 300:	3d9000ef          	jal	ed8 <memset>
 304:	f6c42783          	lw	a5,-148(s0)
 308:	f8078793          	addi	a5,a5,-128
 30c:	f6f42623          	sw	a5,-148(s0)
 310:	f6c42783          	lw	a5,-148(s0)
 314:	00f05663          	blez	a5,320 <burnStack+0x44>
 318:	f6c42503          	lw	a0,-148(s0)
 31c:	fc1ff0ef          	jal	2dc <burnStack>
 320:	00000013          	nop
 324:	09c12083          	lw	ra,156(sp)
 328:	09812403          	lw	s0,152(sp)
 32c:	0a010113          	addi	sp,sp,160
 330:	00008067          	ret

00000334 <SHA256Guts>:
 334:	e9010113          	addi	sp,sp,-368
 338:	16812623          	sw	s0,364(sp)
 33c:	17010413          	addi	s0,sp,368
 340:	e8a42e23          	sw	a0,-356(s0)
 344:	e8b42c23          	sw	a1,-360(s0)
 348:	eac40793          	addi	a5,s0,-340
 34c:	fef42623          	sw	a5,-20(s0)
 350:	00f00793          	li	a5,15
 354:	faf42a23          	sw	a5,-76(s0)
 358:	0700006f          	j	3c8 <SHA256Guts+0x94>
 35c:	e9842783          	lw	a5,-360(s0)
 360:	0007a783          	lw	a5,0(a5)
 364:	0087d713          	srli	a4,a5,0x8
 368:	01879793          	slli	a5,a5,0x18
 36c:	00e7e7b3          	or	a5,a5,a4
 370:	ff010737          	lui	a4,0xff010
 374:	f0070713          	addi	a4,a4,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 378:	00e7f6b3          	and	a3,a5,a4
 37c:	e9842783          	lw	a5,-360(s0)
 380:	0007a783          	lw	a5,0(a5)
 384:	00879713          	slli	a4,a5,0x8
 388:	0187d793          	srli	a5,a5,0x18
 38c:	00e7e7b3          	or	a5,a5,a4
 390:	00ff0737          	lui	a4,0xff0
 394:	0ff70713          	addi	a4,a4,255 # ff00ff <__bram_size+0xf900ff>
 398:	00e7f733          	and	a4,a5,a4
 39c:	fec42783          	lw	a5,-20(s0)
 3a0:	00478613          	addi	a2,a5,4
 3a4:	fec42623          	sw	a2,-20(s0)
 3a8:	00e6e733          	or	a4,a3,a4
 3ac:	00e7a023          	sw	a4,0(a5)
 3b0:	e9842783          	lw	a5,-360(s0)
 3b4:	00478793          	addi	a5,a5,4
 3b8:	e8f42c23          	sw	a5,-360(s0)
 3bc:	fb442783          	lw	a5,-76(s0)
 3c0:	fff78793          	addi	a5,a5,-1
 3c4:	faf42a23          	sw	a5,-76(s0)
 3c8:	fb442783          	lw	a5,-76(s0)
 3cc:	f807d8e3          	bgez	a5,35c <SHA256Guts+0x28>
 3d0:	eac40793          	addi	a5,s0,-340
 3d4:	fcf42e23          	sw	a5,-36(s0)
 3d8:	eac40793          	addi	a5,s0,-340
 3dc:	00478793          	addi	a5,a5,4
 3e0:	fef42023          	sw	a5,-32(s0)
 3e4:	eac40793          	addi	a5,s0,-340
 3e8:	02478793          	addi	a5,a5,36
 3ec:	fef42223          	sw	a5,-28(s0)
 3f0:	eac40793          	addi	a5,s0,-340
 3f4:	03878793          	addi	a5,a5,56
 3f8:	fef42423          	sw	a5,-24(s0)
 3fc:	02f00793          	li	a5,47
 400:	faf42a23          	sw	a5,-76(s0)
 404:	0dc0006f          	j	4e0 <SHA256Guts+0x1ac>
 408:	fe842783          	lw	a5,-24(s0)
 40c:	0007a783          	lw	a5,0(a5)
 410:	00f79693          	slli	a3,a5,0xf
 414:	0117d713          	srli	a4,a5,0x11
 418:	00d76733          	or	a4,a4,a3
 41c:	fe842783          	lw	a5,-24(s0)
 420:	0007a783          	lw	a5,0(a5)
 424:	00d79693          	slli	a3,a5,0xd
 428:	0137d793          	srli	a5,a5,0x13
 42c:	00d7e7b3          	or	a5,a5,a3
 430:	00f74733          	xor	a4,a4,a5
 434:	fe842783          	lw	a5,-24(s0)
 438:	0007a783          	lw	a5,0(a5)
 43c:	00a7d793          	srli	a5,a5,0xa
 440:	00f74733          	xor	a4,a4,a5
 444:	fe442783          	lw	a5,-28(s0)
 448:	00478693          	addi	a3,a5,4
 44c:	fed42223          	sw	a3,-28(s0)
 450:	0007a783          	lw	a5,0(a5)
 454:	00f706b3          	add	a3,a4,a5
 458:	fe042783          	lw	a5,-32(s0)
 45c:	0007a783          	lw	a5,0(a5)
 460:	0077d613          	srli	a2,a5,0x7
 464:	01979713          	slli	a4,a5,0x19
 468:	00c76733          	or	a4,a4,a2
 46c:	fe042783          	lw	a5,-32(s0)
 470:	0007a783          	lw	a5,0(a5)
 474:	00e79613          	slli	a2,a5,0xe
 478:	0127d793          	srli	a5,a5,0x12
 47c:	00c7e7b3          	or	a5,a5,a2
 480:	00f74733          	xor	a4,a4,a5
 484:	fe042783          	lw	a5,-32(s0)
 488:	0007a783          	lw	a5,0(a5)
 48c:	0037d793          	srli	a5,a5,0x3
 490:	00f747b3          	xor	a5,a4,a5
 494:	00f686b3          	add	a3,a3,a5
 498:	fdc42783          	lw	a5,-36(s0)
 49c:	00478713          	addi	a4,a5,4
 4a0:	fce42e23          	sw	a4,-36(s0)
 4a4:	0007a703          	lw	a4,0(a5)
 4a8:	fec42783          	lw	a5,-20(s0)
 4ac:	00478613          	addi	a2,a5,4
 4b0:	fec42623          	sw	a2,-20(s0)
 4b4:	00e68733          	add	a4,a3,a4
 4b8:	00e7a023          	sw	a4,0(a5)
 4bc:	fe842783          	lw	a5,-24(s0)
 4c0:	00478793          	addi	a5,a5,4
 4c4:	fef42423          	sw	a5,-24(s0)
 4c8:	fe042783          	lw	a5,-32(s0)
 4cc:	00478793          	addi	a5,a5,4
 4d0:	fef42023          	sw	a5,-32(s0)
 4d4:	fb442783          	lw	a5,-76(s0)
 4d8:	fff78793          	addi	a5,a5,-1
 4dc:	faf42a23          	sw	a5,-76(s0)
 4e0:	fb442783          	lw	a5,-76(s0)
 4e4:	f207d2e3          	bgez	a5,408 <SHA256Guts+0xd4>
 4e8:	e9c42783          	lw	a5,-356(s0)
 4ec:	0087a783          	lw	a5,8(a5)
 4f0:	fcf42c23          	sw	a5,-40(s0)
 4f4:	e9c42783          	lw	a5,-356(s0)
 4f8:	00c7a783          	lw	a5,12(a5)
 4fc:	fcf42a23          	sw	a5,-44(s0)
 500:	e9c42783          	lw	a5,-356(s0)
 504:	0107a783          	lw	a5,16(a5)
 508:	fcf42823          	sw	a5,-48(s0)
 50c:	e9c42783          	lw	a5,-356(s0)
 510:	0147a783          	lw	a5,20(a5)
 514:	fcf42623          	sw	a5,-52(s0)
 518:	e9c42783          	lw	a5,-356(s0)
 51c:	0187a783          	lw	a5,24(a5)
 520:	fcf42423          	sw	a5,-56(s0)
 524:	e9c42783          	lw	a5,-356(s0)
 528:	01c7a783          	lw	a5,28(a5)
 52c:	fcf42223          	sw	a5,-60(s0)
 530:	e9c42783          	lw	a5,-356(s0)
 534:	0207a783          	lw	a5,32(a5)
 538:	fcf42023          	sw	a5,-64(s0)
 53c:	e9c42783          	lw	a5,-356(s0)
 540:	0247a783          	lw	a5,36(a5)
 544:	faf42e23          	sw	a5,-68(s0)
 548:	000017b7          	lui	a5,0x1
 54c:	ef478793          	addi	a5,a5,-268 # ef4 <K>
 550:	faf42c23          	sw	a5,-72(s0)
 554:	eac40793          	addi	a5,s0,-340
 558:	fef42623          	sw	a5,-20(s0)
 55c:	00f00793          	li	a5,15
 560:	faf42a23          	sw	a5,-76(s0)
 564:	5100006f          	j	a74 <SHA256Guts+0x740>
 568:	fc842783          	lw	a5,-56(s0)
 56c:	0067d693          	srli	a3,a5,0x6
 570:	01a79713          	slli	a4,a5,0x1a
 574:	00d76733          	or	a4,a4,a3
 578:	fc842783          	lw	a5,-56(s0)
 57c:	00b7d693          	srli	a3,a5,0xb
 580:	01579793          	slli	a5,a5,0x15
 584:	00d7e7b3          	or	a5,a5,a3
 588:	00f74733          	xor	a4,a4,a5
 58c:	fc842783          	lw	a5,-56(s0)
 590:	00779693          	slli	a3,a5,0x7
 594:	0197d793          	srli	a5,a5,0x19
 598:	00d7e7b3          	or	a5,a5,a3
 59c:	00f74733          	xor	a4,a4,a5
 5a0:	fbc42783          	lw	a5,-68(s0)
 5a4:	00f70733          	add	a4,a4,a5
 5a8:	fc442683          	lw	a3,-60(s0)
 5ac:	fc042783          	lw	a5,-64(s0)
 5b0:	00f6c6b3          	xor	a3,a3,a5
 5b4:	fc842783          	lw	a5,-56(s0)
 5b8:	00f6f6b3          	and	a3,a3,a5
 5bc:	fc042783          	lw	a5,-64(s0)
 5c0:	00f6c7b3          	xor	a5,a3,a5
 5c4:	00f70733          	add	a4,a4,a5
 5c8:	fb842783          	lw	a5,-72(s0)
 5cc:	00478693          	addi	a3,a5,4
 5d0:	fad42c23          	sw	a3,-72(s0)
 5d4:	0007a783          	lw	a5,0(a5)
 5d8:	00f70733          	add	a4,a4,a5
 5dc:	fec42783          	lw	a5,-20(s0)
 5e0:	00478693          	addi	a3,a5,4
 5e4:	fed42623          	sw	a3,-20(s0)
 5e8:	0007a783          	lw	a5,0(a5)
 5ec:	00f707b3          	add	a5,a4,a5
 5f0:	faf42823          	sw	a5,-80(s0)
 5f4:	fd842783          	lw	a5,-40(s0)
 5f8:	0027d693          	srli	a3,a5,0x2
 5fc:	01e79713          	slli	a4,a5,0x1e
 600:	00d76733          	or	a4,a4,a3
 604:	fd842783          	lw	a5,-40(s0)
 608:	00d7d693          	srli	a3,a5,0xd
 60c:	01379793          	slli	a5,a5,0x13
 610:	00d7e7b3          	or	a5,a5,a3
 614:	00f74733          	xor	a4,a4,a5
 618:	fd842783          	lw	a5,-40(s0)
 61c:	00a79693          	slli	a3,a5,0xa
 620:	0167d793          	srli	a5,a5,0x16
 624:	00d7e7b3          	or	a5,a5,a3
 628:	00f74733          	xor	a4,a4,a5
 62c:	fd442683          	lw	a3,-44(s0)
 630:	fd042783          	lw	a5,-48(s0)
 634:	00f6e6b3          	or	a3,a3,a5
 638:	fd842783          	lw	a5,-40(s0)
 63c:	00f6f6b3          	and	a3,a3,a5
 640:	fd442603          	lw	a2,-44(s0)
 644:	fd042783          	lw	a5,-48(s0)
 648:	00f677b3          	and	a5,a2,a5
 64c:	00f6e7b3          	or	a5,a3,a5
 650:	00f707b3          	add	a5,a4,a5
 654:	faf42623          	sw	a5,-84(s0)
 658:	fc042783          	lw	a5,-64(s0)
 65c:	faf42e23          	sw	a5,-68(s0)
 660:	fc442783          	lw	a5,-60(s0)
 664:	fcf42023          	sw	a5,-64(s0)
 668:	fc842783          	lw	a5,-56(s0)
 66c:	fcf42223          	sw	a5,-60(s0)
 670:	fcc42703          	lw	a4,-52(s0)
 674:	fb042783          	lw	a5,-80(s0)
 678:	00f707b3          	add	a5,a4,a5
 67c:	fcf42423          	sw	a5,-56(s0)
 680:	fd042783          	lw	a5,-48(s0)
 684:	fcf42623          	sw	a5,-52(s0)
 688:	fd442783          	lw	a5,-44(s0)
 68c:	fcf42823          	sw	a5,-48(s0)
 690:	fd842783          	lw	a5,-40(s0)
 694:	fcf42a23          	sw	a5,-44(s0)
 698:	fb042703          	lw	a4,-80(s0)
 69c:	fac42783          	lw	a5,-84(s0)
 6a0:	00f707b3          	add	a5,a4,a5
 6a4:	fcf42c23          	sw	a5,-40(s0)
 6a8:	fc842783          	lw	a5,-56(s0)
 6ac:	0067d693          	srli	a3,a5,0x6
 6b0:	01a79713          	slli	a4,a5,0x1a
 6b4:	00d76733          	or	a4,a4,a3
 6b8:	fc842783          	lw	a5,-56(s0)
 6bc:	00b7d693          	srli	a3,a5,0xb
 6c0:	01579793          	slli	a5,a5,0x15
 6c4:	00d7e7b3          	or	a5,a5,a3
 6c8:	00f74733          	xor	a4,a4,a5
 6cc:	fc842783          	lw	a5,-56(s0)
 6d0:	00779693          	slli	a3,a5,0x7
 6d4:	0197d793          	srli	a5,a5,0x19
 6d8:	00d7e7b3          	or	a5,a5,a3
 6dc:	00f74733          	xor	a4,a4,a5
 6e0:	fbc42783          	lw	a5,-68(s0)
 6e4:	00f70733          	add	a4,a4,a5
 6e8:	fc442683          	lw	a3,-60(s0)
 6ec:	fc042783          	lw	a5,-64(s0)
 6f0:	00f6c6b3          	xor	a3,a3,a5
 6f4:	fc842783          	lw	a5,-56(s0)
 6f8:	00f6f6b3          	and	a3,a3,a5
 6fc:	fc042783          	lw	a5,-64(s0)
 700:	00f6c7b3          	xor	a5,a3,a5
 704:	00f70733          	add	a4,a4,a5
 708:	fb842783          	lw	a5,-72(s0)
 70c:	00478693          	addi	a3,a5,4
 710:	fad42c23          	sw	a3,-72(s0)
 714:	0007a783          	lw	a5,0(a5)
 718:	00f70733          	add	a4,a4,a5
 71c:	fec42783          	lw	a5,-20(s0)
 720:	00478693          	addi	a3,a5,4
 724:	fed42623          	sw	a3,-20(s0)
 728:	0007a783          	lw	a5,0(a5)
 72c:	00f707b3          	add	a5,a4,a5
 730:	faf42823          	sw	a5,-80(s0)
 734:	fd842783          	lw	a5,-40(s0)
 738:	0027d693          	srli	a3,a5,0x2
 73c:	01e79713          	slli	a4,a5,0x1e
 740:	00d76733          	or	a4,a4,a3
 744:	fd842783          	lw	a5,-40(s0)
 748:	00d7d693          	srli	a3,a5,0xd
 74c:	01379793          	slli	a5,a5,0x13
 750:	00d7e7b3          	or	a5,a5,a3
 754:	00f74733          	xor	a4,a4,a5
 758:	fd842783          	lw	a5,-40(s0)
 75c:	00a79693          	slli	a3,a5,0xa
 760:	0167d793          	srli	a5,a5,0x16
 764:	00d7e7b3          	or	a5,a5,a3
 768:	00f74733          	xor	a4,a4,a5
 76c:	fd442683          	lw	a3,-44(s0)
 770:	fd042783          	lw	a5,-48(s0)
 774:	00f6e6b3          	or	a3,a3,a5
 778:	fd842783          	lw	a5,-40(s0)
 77c:	00f6f6b3          	and	a3,a3,a5
 780:	fd442603          	lw	a2,-44(s0)
 784:	fd042783          	lw	a5,-48(s0)
 788:	00f677b3          	and	a5,a2,a5
 78c:	00f6e7b3          	or	a5,a3,a5
 790:	00f707b3          	add	a5,a4,a5
 794:	faf42623          	sw	a5,-84(s0)
 798:	fc042783          	lw	a5,-64(s0)
 79c:	faf42e23          	sw	a5,-68(s0)
 7a0:	fc442783          	lw	a5,-60(s0)
 7a4:	fcf42023          	sw	a5,-64(s0)
 7a8:	fc842783          	lw	a5,-56(s0)
 7ac:	fcf42223          	sw	a5,-60(s0)
 7b0:	fcc42703          	lw	a4,-52(s0)
 7b4:	fb042783          	lw	a5,-80(s0)
 7b8:	00f707b3          	add	a5,a4,a5
 7bc:	fcf42423          	sw	a5,-56(s0)
 7c0:	fd042783          	lw	a5,-48(s0)
 7c4:	fcf42623          	sw	a5,-52(s0)
 7c8:	fd442783          	lw	a5,-44(s0)
 7cc:	fcf42823          	sw	a5,-48(s0)
 7d0:	fd842783          	lw	a5,-40(s0)
 7d4:	fcf42a23          	sw	a5,-44(s0)
 7d8:	fb042703          	lw	a4,-80(s0)
 7dc:	fac42783          	lw	a5,-84(s0)
 7e0:	00f707b3          	add	a5,a4,a5
 7e4:	fcf42c23          	sw	a5,-40(s0)
 7e8:	fc842783          	lw	a5,-56(s0)
 7ec:	0067d693          	srli	a3,a5,0x6
 7f0:	01a79713          	slli	a4,a5,0x1a
 7f4:	00d76733          	or	a4,a4,a3
 7f8:	fc842783          	lw	a5,-56(s0)
 7fc:	00b7d693          	srli	a3,a5,0xb
 800:	01579793          	slli	a5,a5,0x15
 804:	00d7e7b3          	or	a5,a5,a3
 808:	00f74733          	xor	a4,a4,a5
 80c:	fc842783          	lw	a5,-56(s0)
 810:	00779693          	slli	a3,a5,0x7
 814:	0197d793          	srli	a5,a5,0x19
 818:	00d7e7b3          	or	a5,a5,a3
 81c:	00f74733          	xor	a4,a4,a5
 820:	fbc42783          	lw	a5,-68(s0)
 824:	00f70733          	add	a4,a4,a5
 828:	fc442683          	lw	a3,-60(s0)
 82c:	fc042783          	lw	a5,-64(s0)
 830:	00f6c6b3          	xor	a3,a3,a5
 834:	fc842783          	lw	a5,-56(s0)
 838:	00f6f6b3          	and	a3,a3,a5
 83c:	fc042783          	lw	a5,-64(s0)
 840:	00f6c7b3          	xor	a5,a3,a5
 844:	00f70733          	add	a4,a4,a5
 848:	fb842783          	lw	a5,-72(s0)
 84c:	00478693          	addi	a3,a5,4
 850:	fad42c23          	sw	a3,-72(s0)
 854:	0007a783          	lw	a5,0(a5)
 858:	00f70733          	add	a4,a4,a5
 85c:	fec42783          	lw	a5,-20(s0)
 860:	00478693          	addi	a3,a5,4
 864:	fed42623          	sw	a3,-20(s0)
 868:	0007a783          	lw	a5,0(a5)
 86c:	00f707b3          	add	a5,a4,a5
 870:	faf42823          	sw	a5,-80(s0)
 874:	fd842783          	lw	a5,-40(s0)
 878:	0027d693          	srli	a3,a5,0x2
 87c:	01e79713          	slli	a4,a5,0x1e
 880:	00d76733          	or	a4,a4,a3
 884:	fd842783          	lw	a5,-40(s0)
 888:	00d7d693          	srli	a3,a5,0xd
 88c:	01379793          	slli	a5,a5,0x13
 890:	00d7e7b3          	or	a5,a5,a3
 894:	00f74733          	xor	a4,a4,a5
 898:	fd842783          	lw	a5,-40(s0)
 89c:	00a79693          	slli	a3,a5,0xa
 8a0:	0167d793          	srli	a5,a5,0x16
 8a4:	00d7e7b3          	or	a5,a5,a3
 8a8:	00f74733          	xor	a4,a4,a5
 8ac:	fd442683          	lw	a3,-44(s0)
 8b0:	fd042783          	lw	a5,-48(s0)
 8b4:	00f6e6b3          	or	a3,a3,a5
 8b8:	fd842783          	lw	a5,-40(s0)
 8bc:	00f6f6b3          	and	a3,a3,a5
 8c0:	fd442603          	lw	a2,-44(s0)
 8c4:	fd042783          	lw	a5,-48(s0)
 8c8:	00f677b3          	and	a5,a2,a5
 8cc:	00f6e7b3          	or	a5,a3,a5
 8d0:	00f707b3          	add	a5,a4,a5
 8d4:	faf42623          	sw	a5,-84(s0)
 8d8:	fc042783          	lw	a5,-64(s0)
 8dc:	faf42e23          	sw	a5,-68(s0)
 8e0:	fc442783          	lw	a5,-60(s0)
 8e4:	fcf42023          	sw	a5,-64(s0)
 8e8:	fc842783          	lw	a5,-56(s0)
 8ec:	fcf42223          	sw	a5,-60(s0)
 8f0:	fcc42703          	lw	a4,-52(s0)
 8f4:	fb042783          	lw	a5,-80(s0)
 8f8:	00f707b3          	add	a5,a4,a5
 8fc:	fcf42423          	sw	a5,-56(s0)
 900:	fd042783          	lw	a5,-48(s0)
 904:	fcf42623          	sw	a5,-52(s0)
 908:	fd442783          	lw	a5,-44(s0)
 90c:	fcf42823          	sw	a5,-48(s0)
 910:	fd842783          	lw	a5,-40(s0)
 914:	fcf42a23          	sw	a5,-44(s0)
 918:	fb042703          	lw	a4,-80(s0)
 91c:	fac42783          	lw	a5,-84(s0)
 920:	00f707b3          	add	a5,a4,a5
 924:	fcf42c23          	sw	a5,-40(s0)
 928:	fc842783          	lw	a5,-56(s0)
 92c:	0067d693          	srli	a3,a5,0x6
 930:	01a79713          	slli	a4,a5,0x1a
 934:	00d76733          	or	a4,a4,a3
 938:	fc842783          	lw	a5,-56(s0)
 93c:	00b7d693          	srli	a3,a5,0xb
 940:	01579793          	slli	a5,a5,0x15
 944:	00d7e7b3          	or	a5,a5,a3
 948:	00f74733          	xor	a4,a4,a5
 94c:	fc842783          	lw	a5,-56(s0)
 950:	00779693          	slli	a3,a5,0x7
 954:	0197d793          	srli	a5,a5,0x19
 958:	00d7e7b3          	or	a5,a5,a3
 95c:	00f74733          	xor	a4,a4,a5
 960:	fbc42783          	lw	a5,-68(s0)
 964:	00f70733          	add	a4,a4,a5
 968:	fc442683          	lw	a3,-60(s0)
 96c:	fc042783          	lw	a5,-64(s0)
 970:	00f6c6b3          	xor	a3,a3,a5
 974:	fc842783          	lw	a5,-56(s0)
 978:	00f6f6b3          	and	a3,a3,a5
 97c:	fc042783          	lw	a5,-64(s0)
 980:	00f6c7b3          	xor	a5,a3,a5
 984:	00f70733          	add	a4,a4,a5
 988:	fb842783          	lw	a5,-72(s0)
 98c:	00478693          	addi	a3,a5,4
 990:	fad42c23          	sw	a3,-72(s0)
 994:	0007a783          	lw	a5,0(a5)
 998:	00f70733          	add	a4,a4,a5
 99c:	fec42783          	lw	a5,-20(s0)
 9a0:	00478693          	addi	a3,a5,4
 9a4:	fed42623          	sw	a3,-20(s0)
 9a8:	0007a783          	lw	a5,0(a5)
 9ac:	00f707b3          	add	a5,a4,a5
 9b0:	faf42823          	sw	a5,-80(s0)
 9b4:	fd842783          	lw	a5,-40(s0)
 9b8:	0027d693          	srli	a3,a5,0x2
 9bc:	01e79713          	slli	a4,a5,0x1e
 9c0:	00d76733          	or	a4,a4,a3
 9c4:	fd842783          	lw	a5,-40(s0)
 9c8:	00d7d693          	srli	a3,a5,0xd
 9cc:	01379793          	slli	a5,a5,0x13
 9d0:	00d7e7b3          	or	a5,a5,a3
 9d4:	00f74733          	xor	a4,a4,a5
 9d8:	fd842783          	lw	a5,-40(s0)
 9dc:	00a79693          	slli	a3,a5,0xa
 9e0:	0167d793          	srli	a5,a5,0x16
 9e4:	00d7e7b3          	or	a5,a5,a3
 9e8:	00f74733          	xor	a4,a4,a5
 9ec:	fd442683          	lw	a3,-44(s0)
 9f0:	fd042783          	lw	a5,-48(s0)
 9f4:	00f6e6b3          	or	a3,a3,a5
 9f8:	fd842783          	lw	a5,-40(s0)
 9fc:	00f6f6b3          	and	a3,a3,a5
 a00:	fd442603          	lw	a2,-44(s0)
 a04:	fd042783          	lw	a5,-48(s0)
 a08:	00f677b3          	and	a5,a2,a5
 a0c:	00f6e7b3          	or	a5,a3,a5
 a10:	00f707b3          	add	a5,a4,a5
 a14:	faf42623          	sw	a5,-84(s0)
 a18:	fc042783          	lw	a5,-64(s0)
 a1c:	faf42e23          	sw	a5,-68(s0)
 a20:	fc442783          	lw	a5,-60(s0)
 a24:	fcf42023          	sw	a5,-64(s0)
 a28:	fc842783          	lw	a5,-56(s0)
 a2c:	fcf42223          	sw	a5,-60(s0)
 a30:	fcc42703          	lw	a4,-52(s0)
 a34:	fb042783          	lw	a5,-80(s0)
 a38:	00f707b3          	add	a5,a4,a5
 a3c:	fcf42423          	sw	a5,-56(s0)
 a40:	fd042783          	lw	a5,-48(s0)
 a44:	fcf42623          	sw	a5,-52(s0)
 a48:	fd442783          	lw	a5,-44(s0)
 a4c:	fcf42823          	sw	a5,-48(s0)
 a50:	fd842783          	lw	a5,-40(s0)
 a54:	fcf42a23          	sw	a5,-44(s0)
 a58:	fb042703          	lw	a4,-80(s0)
 a5c:	fac42783          	lw	a5,-84(s0)
 a60:	00f707b3          	add	a5,a4,a5
 a64:	fcf42c23          	sw	a5,-40(s0)
 a68:	fb442783          	lw	a5,-76(s0)
 a6c:	fff78793          	addi	a5,a5,-1
 a70:	faf42a23          	sw	a5,-76(s0)
 a74:	fb442783          	lw	a5,-76(s0)
 a78:	ae07d8e3          	bgez	a5,568 <SHA256Guts+0x234>
 a7c:	e9c42783          	lw	a5,-356(s0)
 a80:	0087a703          	lw	a4,8(a5)
 a84:	fd842783          	lw	a5,-40(s0)
 a88:	00f70733          	add	a4,a4,a5
 a8c:	e9c42783          	lw	a5,-356(s0)
 a90:	00e7a423          	sw	a4,8(a5)
 a94:	e9c42783          	lw	a5,-356(s0)
 a98:	00c7a703          	lw	a4,12(a5)
 a9c:	fd442783          	lw	a5,-44(s0)
 aa0:	00f70733          	add	a4,a4,a5
 aa4:	e9c42783          	lw	a5,-356(s0)
 aa8:	00e7a623          	sw	a4,12(a5)
 aac:	e9c42783          	lw	a5,-356(s0)
 ab0:	0107a703          	lw	a4,16(a5)
 ab4:	fd042783          	lw	a5,-48(s0)
 ab8:	00f70733          	add	a4,a4,a5
 abc:	e9c42783          	lw	a5,-356(s0)
 ac0:	00e7a823          	sw	a4,16(a5)
 ac4:	e9c42783          	lw	a5,-356(s0)
 ac8:	0147a703          	lw	a4,20(a5)
 acc:	fcc42783          	lw	a5,-52(s0)
 ad0:	00f70733          	add	a4,a4,a5
 ad4:	e9c42783          	lw	a5,-356(s0)
 ad8:	00e7aa23          	sw	a4,20(a5)
 adc:	e9c42783          	lw	a5,-356(s0)
 ae0:	0187a703          	lw	a4,24(a5)
 ae4:	fc842783          	lw	a5,-56(s0)
 ae8:	00f70733          	add	a4,a4,a5
 aec:	e9c42783          	lw	a5,-356(s0)
 af0:	00e7ac23          	sw	a4,24(a5)
 af4:	e9c42783          	lw	a5,-356(s0)
 af8:	01c7a703          	lw	a4,28(a5)
 afc:	fc442783          	lw	a5,-60(s0)
 b00:	00f70733          	add	a4,a4,a5
 b04:	e9c42783          	lw	a5,-356(s0)
 b08:	00e7ae23          	sw	a4,28(a5)
 b0c:	e9c42783          	lw	a5,-356(s0)
 b10:	0207a703          	lw	a4,32(a5)
 b14:	fc042783          	lw	a5,-64(s0)
 b18:	00f70733          	add	a4,a4,a5
 b1c:	e9c42783          	lw	a5,-356(s0)
 b20:	02e7a023          	sw	a4,32(a5)
 b24:	e9c42783          	lw	a5,-356(s0)
 b28:	0247a703          	lw	a4,36(a5)
 b2c:	fbc42783          	lw	a5,-68(s0)
 b30:	00f70733          	add	a4,a4,a5
 b34:	e9c42783          	lw	a5,-356(s0)
 b38:	02e7a223          	sw	a4,36(a5)
 b3c:	00000013          	nop
 b40:	16c12403          	lw	s0,364(sp)
 b44:	17010113          	addi	sp,sp,368
 b48:	00008067          	ret

00000b4c <sha256_update>:
 b4c:	fd010113          	addi	sp,sp,-48
 b50:	02112623          	sw	ra,44(sp)
 b54:	02812423          	sw	s0,40(sp)
 b58:	03212223          	sw	s2,36(sp)
 b5c:	03312023          	sw	s3,32(sp)
 b60:	03010413          	addi	s0,sp,48
 b64:	fca42e23          	sw	a0,-36(s0)
 b68:	fcb42c23          	sw	a1,-40(s0)
 b6c:	fcc42a23          	sw	a2,-44(s0)
 b70:	fd842783          	lw	a5,-40(s0)
 b74:	fef42623          	sw	a5,-20(s0)
 b78:	fe042223          	sw	zero,-28(s0)
 b7c:	1100006f          	j	c8c <sha256_update+0x140>
 b80:	fdc42783          	lw	a5,-36(s0)
 b84:	0287a783          	lw	a5,40(a5)
 b88:	04000713          	li	a4,64
 b8c:	40f707b3          	sub	a5,a4,a5
 b90:	fef42023          	sw	a5,-32(s0)
 b94:	fe042783          	lw	a5,-32(s0)
 b98:	fef42423          	sw	a5,-24(s0)
 b9c:	fe842703          	lw	a4,-24(s0)
 ba0:	fd442783          	lw	a5,-44(s0)
 ba4:	00e7f663          	bgeu	a5,a4,bb0 <sha256_update+0x64>
 ba8:	fd442783          	lw	a5,-44(s0)
 bac:	fef42423          	sw	a5,-24(s0)
 bb0:	fdc42783          	lw	a5,-36(s0)
 bb4:	0287a783          	lw	a5,40(a5)
 bb8:	02078793          	addi	a5,a5,32
 bbc:	fdc42703          	lw	a4,-36(s0)
 bc0:	00f707b3          	add	a5,a4,a5
 bc4:	00c78793          	addi	a5,a5,12
 bc8:	fe842603          	lw	a2,-24(s0)
 bcc:	fec42583          	lw	a1,-20(s0)
 bd0:	00078513          	mv	a0,a5
 bd4:	2e0000ef          	jal	eb4 <memcpy>
 bd8:	fdc42783          	lw	a5,-36(s0)
 bdc:	0007a703          	lw	a4,0(a5)
 be0:	0047a783          	lw	a5,4(a5)
 be4:	fe842683          	lw	a3,-24(s0)
 be8:	00369693          	slli	a3,a3,0x3
 bec:	00068913          	mv	s2,a3
 bf0:	00000993          	li	s3,0
 bf4:	01270633          	add	a2,a4,s2
 bf8:	00060593          	mv	a1,a2
 bfc:	00e5b5b3          	sltu	a1,a1,a4
 c00:	013786b3          	add	a3,a5,s3
 c04:	00d587b3          	add	a5,a1,a3
 c08:	00078693          	mv	a3,a5
 c0c:	00060713          	mv	a4,a2
 c10:	00068793          	mv	a5,a3
 c14:	fdc42683          	lw	a3,-36(s0)
 c18:	00e6a023          	sw	a4,0(a3)
 c1c:	00f6a223          	sw	a5,4(a3)
 c20:	fdc42783          	lw	a5,-36(s0)
 c24:	0287a703          	lw	a4,40(a5)
 c28:	fe842783          	lw	a5,-24(s0)
 c2c:	00f70733          	add	a4,a4,a5
 c30:	fdc42783          	lw	a5,-36(s0)
 c34:	02e7a423          	sw	a4,40(a5)
 c38:	fec42703          	lw	a4,-20(s0)
 c3c:	fe842783          	lw	a5,-24(s0)
 c40:	00f707b3          	add	a5,a4,a5
 c44:	fef42623          	sw	a5,-20(s0)
 c48:	fd442703          	lw	a4,-44(s0)
 c4c:	fe842783          	lw	a5,-24(s0)
 c50:	40f707b3          	sub	a5,a4,a5
 c54:	fcf42a23          	sw	a5,-44(s0)
 c58:	fdc42783          	lw	a5,-36(s0)
 c5c:	0287a703          	lw	a4,40(a5)
 c60:	04000793          	li	a5,64
 c64:	02f71463          	bne	a4,a5,c8c <sha256_update+0x140>
 c68:	fdc42783          	lw	a5,-36(s0)
 c6c:	02c78793          	addi	a5,a5,44
 c70:	00078593          	mv	a1,a5
 c74:	fdc42503          	lw	a0,-36(s0)
 c78:	ebcff0ef          	jal	334 <SHA256Guts>
 c7c:	00100793          	li	a5,1
 c80:	fef42223          	sw	a5,-28(s0)
 c84:	fdc42783          	lw	a5,-36(s0)
 c88:	0207a423          	sw	zero,40(a5)
 c8c:	fd442783          	lw	a5,-44(s0)
 c90:	ee0798e3          	bnez	a5,b80 <sha256_update+0x34>
 c94:	fe442783          	lw	a5,-28(s0)
 c98:	00078663          	beqz	a5,ca4 <sha256_update+0x158>
 c9c:	14400513          	li	a0,324
 ca0:	e3cff0ef          	jal	2dc <burnStack>
 ca4:	00000013          	nop
 ca8:	02c12083          	lw	ra,44(sp)
 cac:	02812403          	lw	s0,40(sp)
 cb0:	02412903          	lw	s2,36(sp)
 cb4:	02012983          	lw	s3,32(sp)
 cb8:	03010113          	addi	sp,sp,48
 cbc:	00008067          	ret

00000cc0 <sha256_final>:
 cc0:	fd010113          	addi	sp,sp,-48
 cc4:	02112623          	sw	ra,44(sp)
 cc8:	02812423          	sw	s0,40(sp)
 ccc:	03010413          	addi	s0,sp,48
 cd0:	fca42e23          	sw	a0,-36(s0)
 cd4:	fcb42c23          	sw	a1,-40(s0)
 cd8:	fdc42783          	lw	a5,-36(s0)
 cdc:	0287a783          	lw	a5,40(a5)
 ce0:	07800713          	li	a4,120
 ce4:	40f707b3          	sub	a5,a4,a5
 ce8:	fef42623          	sw	a5,-20(s0)
 cec:	fec42703          	lw	a4,-20(s0)
 cf0:	04000793          	li	a5,64
 cf4:	00e7f863          	bgeu	a5,a4,d04 <sha256_final+0x44>
 cf8:	fec42783          	lw	a5,-20(s0)
 cfc:	fc078793          	addi	a5,a5,-64
 d00:	fef42623          	sw	a5,-20(s0)
 d04:	fdc42783          	lw	a5,-36(s0)
 d08:	0007a703          	lw	a4,0(a5)
 d0c:	0047a783          	lw	a5,4(a5)
 d10:	00070513          	mv	a0,a4
 d14:	00078593          	mv	a1,a5
 d18:	c28ff0ef          	jal	140 <_byteswap64>
 d1c:	00050713          	mv	a4,a0
 d20:	00058793          	mv	a5,a1
 d24:	fee42023          	sw	a4,-32(s0)
 d28:	fef42223          	sw	a5,-28(s0)
 d2c:	fec42603          	lw	a2,-20(s0)
 d30:	000017b7          	lui	a5,0x1
 d34:	ff478593          	addi	a1,a5,-12 # ff4 <padding>
 d38:	fdc42503          	lw	a0,-36(s0)
 d3c:	e11ff0ef          	jal	b4c <sha256_update>
 d40:	fe040793          	addi	a5,s0,-32
 d44:	00800613          	li	a2,8
 d48:	00078593          	mv	a1,a5
 d4c:	fdc42503          	lw	a0,-36(s0)
 d50:	dfdff0ef          	jal	b4c <sha256_update>
 d54:	fd842783          	lw	a5,-40(s0)
 d58:	0c078463          	beqz	a5,e20 <sha256_final+0x160>
 d5c:	fe042423          	sw	zero,-24(s0)
 d60:	0b40006f          	j	e14 <sha256_final+0x154>
 d64:	fdc42703          	lw	a4,-36(s0)
 d68:	fe842783          	lw	a5,-24(s0)
 d6c:	00279793          	slli	a5,a5,0x2
 d70:	00f707b3          	add	a5,a4,a5
 d74:	0087a783          	lw	a5,8(a5)
 d78:	0187d793          	srli	a5,a5,0x18
 d7c:	0ff7f713          	zext.b	a4,a5
 d80:	fd842783          	lw	a5,-40(s0)
 d84:	00e78023          	sb	a4,0(a5)
 d88:	fdc42703          	lw	a4,-36(s0)
 d8c:	fe842783          	lw	a5,-24(s0)
 d90:	00279793          	slli	a5,a5,0x2
 d94:	00f707b3          	add	a5,a4,a5
 d98:	0087a783          	lw	a5,8(a5)
 d9c:	0107d713          	srli	a4,a5,0x10
 da0:	fd842783          	lw	a5,-40(s0)
 da4:	00178793          	addi	a5,a5,1
 da8:	0ff77713          	zext.b	a4,a4
 dac:	00e78023          	sb	a4,0(a5)
 db0:	fdc42703          	lw	a4,-36(s0)
 db4:	fe842783          	lw	a5,-24(s0)
 db8:	00279793          	slli	a5,a5,0x2
 dbc:	00f707b3          	add	a5,a4,a5
 dc0:	0087a783          	lw	a5,8(a5)
 dc4:	0087d713          	srli	a4,a5,0x8
 dc8:	fd842783          	lw	a5,-40(s0)
 dcc:	00278793          	addi	a5,a5,2
 dd0:	0ff77713          	zext.b	a4,a4
 dd4:	00e78023          	sb	a4,0(a5)
 dd8:	fdc42703          	lw	a4,-36(s0)
 ddc:	fe842783          	lw	a5,-24(s0)
 de0:	00279793          	slli	a5,a5,0x2
 de4:	00f707b3          	add	a5,a4,a5
 de8:	0087a703          	lw	a4,8(a5)
 dec:	fd842783          	lw	a5,-40(s0)
 df0:	00378793          	addi	a5,a5,3
 df4:	0ff77713          	zext.b	a4,a4
 df8:	00e78023          	sb	a4,0(a5)
 dfc:	fd842783          	lw	a5,-40(s0)
 e00:	00478793          	addi	a5,a5,4
 e04:	fcf42c23          	sw	a5,-40(s0)
 e08:	fe842783          	lw	a5,-24(s0)
 e0c:	00178793          	addi	a5,a5,1
 e10:	fef42423          	sw	a5,-24(s0)
 e14:	fe842703          	lw	a4,-24(s0)
 e18:	00700793          	li	a5,7
 e1c:	f4e7d4e3          	bge	a5,a4,d64 <sha256_final+0xa4>
 e20:	00000013          	nop
 e24:	02c12083          	lw	ra,44(sp)
 e28:	02812403          	lw	s0,40(sp)
 e2c:	03010113          	addi	sp,sp,48
 e30:	00008067          	ret

00000e34 <main>:
 e34:	ff010113          	addi	sp,sp,-16
 e38:	00112623          	sw	ra,12(sp)
 e3c:	00812423          	sw	s0,8(sp)
 e40:	01010413          	addi	s0,sp,16
 e44:	a38ff0ef          	jal	7c <benchmark_main>
 e48:	00000793          	li	a5,0
 e4c:	00078513          	mv	a0,a5
 e50:	00c12083          	lw	ra,12(sp)
 e54:	00812403          	lw	s0,8(sp)
 e58:	01010113          	addi	sp,sp,16
 e5c:	00008067          	ret

00000e60 <getchar_uart>:
 e60:	ff010113          	addi	sp,sp,-16
 e64:	00812623          	sw	s0,12(sp)
 e68:	01010413          	addi	s0,sp,16
 e6c:	400007b7          	lui	a5,0x40000
 e70:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 e74:	00078513          	mv	a0,a5
 e78:	00c12403          	lw	s0,12(sp)
 e7c:	01010113          	addi	sp,sp,16
 e80:	00008067          	ret

00000e84 <putchar_uart>:
 e84:	fe010113          	addi	sp,sp,-32
 e88:	00812e23          	sw	s0,28(sp)
 e8c:	02010413          	addi	s0,sp,32
 e90:	fea42623          	sw	a0,-20(s0)
 e94:	400007b7          	lui	a5,0x40000
 e98:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 e9c:	fec42703          	lw	a4,-20(s0)
 ea0:	00e7a023          	sw	a4,0(a5)
 ea4:	00000013          	nop
 ea8:	01c12403          	lw	s0,28(sp)
 eac:	02010113          	addi	sp,sp,32
 eb0:	00008067          	ret

Disassembly of section .text.memcpy:

00000eb4 <memcpy>:
#ifdef _MACHINE_RISCV_MEMCPY_ASM_
.section .text.memcpy
.global memcpy
.type	memcpy, @function
memcpy:
  mv t1, a0
 eb4:	00050313          	mv	t1,a0
  beqz a2, 2f
 eb8:	00060e63          	beqz	a2,ed4 <memcpy+0x20>

1:
  lb t2, 0(a1)
 ebc:	00058383          	lb	t2,0(a1)
  sb t2, 0(t1)
 ec0:	00730023          	sb	t2,0(t1)
  add   a2, a2, -1
 ec4:	fff60613          	addi	a2,a2,-1
  add   t1, t1, 1
 ec8:	00130313          	addi	t1,t1,1
  add   a1, a1, 1
 ecc:	00158593          	addi	a1,a1,1
  bnez a2, 1b
 ed0:	fe0616e3          	bnez	a2,ebc <memcpy+0x8>

2:
  ret
 ed4:	00008067          	ret

Disassembly of section .text.memset:

00000ed8 <memset>:
.section .text.memset
.global memset
.type	memset, @function
memset:
#if defined(__PREFER_SIZE_OVER_SPEED) || defined(__OPTIMIZE_SIZE__)
  mv t1, a0
 ed8:	00050313          	mv	t1,a0
  beqz a2, 2f
 edc:	00060a63          	beqz	a2,ef0 <memset+0x18>

1:
  sb a1, 0(t1)
 ee0:	00b30023          	sb	a1,0(t1)
  add   a2, a2, -1
 ee4:	fff60613          	addi	a2,a2,-1
  add   t1, t1, 1
 ee8:	00130313          	addi	t1,t1,1
  bnez a2, 1b
 eec:	fe061ae3          	bnez	a2,ee0 <memset+0x8>

2:
  ret
 ef0:	00008067          	ret

Disassembly of section .rodata:

00000ef4 <K>:
     ef4:	2f98                	.insn	2, 0x2f98
     ef6:	428a                	.insn	2, 0x428a
     ef8:	4491                	.insn	2, 0x4491
     efa:	fbcf7137          	lui	sp,0xfbcf7
     efe:	b5c0                	.insn	2, 0xb5c0
     f00:	dba5                	.insn	2, 0xdba5
     f02:	e9b5                	.insn	2, 0xe9b5
     f04:	3956c25b          	.insn	4, 0x3956c25b
     f08:	11f1                	.insn	2, 0x11f1
     f0a:	59f1                	.insn	2, 0x59f1
     f0c:	82a4                	.insn	2, 0x82a4
     f0e:	5ed5923f aa98ab1c 	.insn	8, 0xaa98ab1c5ed5923f
     f16:	5b01d807          	.insn	4, 0x5b01d807
     f1a:	85be1283          	lh	t0,-1957(t3)
     f1e:	2431                	.insn	2, 0x2431
     f20:	550c7dc3          	.insn	4, 0x550c7dc3
     f24:	5d74                	.insn	2, 0x5d74
     f26:	72be                	.insn	2, 0x72be
     f28:	b1fe                	.insn	2, 0xb1fe
     f2a:	80de                	.insn	2, 0x80de
     f2c:	9bdc06a7          	.insn	4, 0x9bdc06a7
     f30:	f174                	.insn	2, 0xf174
     f32:	69c1c19b          	.insn	4, 0x69c1c19b
     f36:	4786e49b          	.insn	4, 0x4786e49b
     f3a:	efbe                	.insn	2, 0xefbe
     f3c:	9dc6                	.insn	2, 0x9dc6
     f3e:	0fc1                	.insn	2, 0x0fc1
     f40:	a1cc                	.insn	2, 0xa1cc
     f42:	240c                	.insn	2, 0x240c
     f44:	2de92c6f          	jal	s8,93222 <__bram_size+0x33222>
     f48:	84aa                	.insn	2, 0x84aa
     f4a:	4a74                	.insn	2, 0x4a74
     f4c:	a9dc                	.insn	2, 0xa9dc
     f4e:	5cb0                	.insn	2, 0x5cb0
     f50:	88da                	.insn	2, 0x88da
     f52:	76f9                	.insn	2, 0x76f9
     f54:	5152                	.insn	2, 0x5152
     f56:	983e                	.insn	2, 0x983e
     f58:	c66d                	.insn	2, 0xc66d
     f5a:	a831                	.insn	2, 0xa831
     f5c:	27c8                	.insn	2, 0x27c8
     f5e:	7fc7b003          	.insn	4, 0x7fc7b003
     f62:	bf59                	.insn	2, 0xbf59
     f64:	c6e00bf3          	.insn	4, 0xc6e00bf3
     f68:	d5a79147          	.insn	4, 0xd5a79147
     f6c:	6351                	.insn	2, 0x6351
     f6e:	06ca                	.insn	2, 0x06ca
     f70:	14292967          	.insn	4, 0x14292967
     f74:	0a85                	.insn	2, 0x0a85
     f76:	213827b7          	lui	a5,0x21382
     f7a:	6dfc2e1b          	.insn	4, 0x6dfc2e1b
     f7e:	4d2c                	.insn	2, 0x4d2c
     f80:	53380d13          	addi	s10,a6,1331
     f84:	7354                	.insn	2, 0x7354
     f86:	650a                	.insn	2, 0x650a
     f88:	766a0abb          	.insn	4, 0x766a0abb
     f8c:	c92e                	.insn	2, 0xc92e
     f8e:	81c2                	.insn	2, 0x81c2
     f90:	2c85                	.insn	2, 0x2c85
     f92:	9272                	.insn	2, 0x9272
     f94:	e8a1                	.insn	2, 0xe8a1
     f96:	664ba2bf 8b70a81a 	.insn	8, 0x8b70a81a664ba2bf
     f9e:	51a3c24b          	.insn	4, 0x51a3c24b
     fa2:	c76c                	.insn	2, 0xc76c
     fa4:	e819                	.insn	2, 0xe819
     fa6:	d192                	.insn	2, 0xd192
     fa8:	0624                	.insn	2, 0x0624
     faa:	d699                	.insn	2, 0xd699
     fac:	3585                	.insn	2, 0x3585
     fae:	f40e                	.insn	2, 0xf40e
     fb0:	a070                	.insn	2, 0xa070
     fb2:	106a                	.insn	2, 0x106a
     fb4:	c116                	.insn	2, 0xc116
     fb6:	19a4                	.insn	2, 0x19a4
     fb8:	6c08                	.insn	2, 0x6c08
     fba:	774c1e37          	lui	t3,0x774c1
     fbe:	2748                	.insn	2, 0x2748
     fc0:	bcb5                	.insn	2, 0xbcb5
     fc2:	34b0                	.insn	2, 0x34b0
     fc4:	391c0cb3          	.insn	4, 0x391c0cb3
     fc8:	aa4a                	.insn	2, 0xaa4a
     fca:	4ed8                	.insn	2, 0x4ed8
     fcc:	5b9cca4f          	.insn	4, 0x5b9cca4f
     fd0:	682e6ff3          	csrrsi	t6,0x682,28
     fd4:	82ee                	.insn	2, 0x82ee
     fd6:	636f748f          	.insn	4, 0x636f748f
     fda:	78a5                	.insn	2, 0x78a5
     fdc:	7814                	.insn	2, 0x7814
     fde:	84c8                	.insn	2, 0x84c8
     fe0:	0208                	.insn	2, 0x0208
     fe2:	fffa8cc7          	.insn	4, 0xfffa8cc7
     fe6:	90be                	.insn	2, 0x90be
     fe8:	a4506ceb          	.insn	4, 0xa4506ceb
     fec:	bef9a3f7          	.insn	4, 0xbef9a3f7
     ff0:	78f2                	.insn	2, 0x78f2
     ff2:	c671                	.insn	2, 0xc671

00000ff4 <padding>:
     ff4:	0080                	.insn	2, 0x0080
	...

