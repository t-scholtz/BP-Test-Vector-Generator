Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	600000ef          	jal	608 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.mulul64:

00000018 <mulul64>:
  18:	02c50333          	mul	t1,a0,a2
  1c:	02c538b3          	mulhu	a7,a0,a2
  20:	02c58833          	mul	a6,a1,a2
  24:	02c5b633          	mulhu	a2,a1,a2
  28:	011808b3          	add	a7,a6,a7
  2c:	0108b833          	sltu	a6,a7,a6
  30:	00c80833          	add	a6,a6,a2
  34:	02d50633          	mul	a2,a0,a3
  38:	02d53533          	mulhu	a0,a0,a3
  3c:	011608b3          	add	a7,a2,a7
  40:	00c8b633          	sltu	a2,a7,a2
  44:	00a60633          	add	a2,a2,a0
  48:	0067a023          	sw	t1,0(a5)
  4c:	0117a223          	sw	a7,4(a5)
  50:	02d58533          	mul	a0,a1,a3
  54:	02d5b5b3          	mulhu	a1,a1,a3
  58:	010507b3          	add	a5,a0,a6
  5c:	00a7b533          	sltu	a0,a5,a0
  60:	00b50533          	add	a0,a0,a1
  64:	00c786b3          	add	a3,a5,a2
  68:	00f6b7b3          	sltu	a5,a3,a5
  6c:	00a787b3          	add	a5,a5,a0
  70:	00d72023          	sw	a3,0(a4)
  74:	00f72223          	sw	a5,4(a4)
  78:	00008067          	ret

Disassembly of section .text.modul64:

0000007c <modul64>:
  7c:	00000e13          	li	t3,0
  80:	04000e93          	li	t4,64
  84:	0300006f          	j	b4 <modul64+0x38>
  88:	40e50833          	sub	a6,a0,a4
  8c:	010538b3          	sltu	a7,a0,a6
  90:	40f585b3          	sub	a1,a1,a5
  94:	00080513          	mv	a0,a6
  98:	411585b3          	sub	a1,a1,a7
  9c:	00160813          	addi	a6,a2,1
  a0:	00c838b3          	sltu	a7,a6,a2
  a4:	00080613          	mv	a2,a6
  a8:	00d886b3          	add	a3,a7,a3
  ac:	001e0e13          	addi	t3,t3,1
  b0:	05de0663          	beq	t3,t4,fc <modul64+0x80>
  b4:	41f5d813          	srai	a6,a1,0x1f
  b8:	01f55313          	srli	t1,a0,0x1f
  bc:	00159893          	slli	a7,a1,0x1
  c0:	011368b3          	or	a7,t1,a7
  c4:	00151513          	slli	a0,a0,0x1
  c8:	01f6d593          	srli	a1,a3,0x1f
  cc:	00a5e533          	or	a0,a1,a0
  d0:	00088593          	mv	a1,a7
  d4:	01f65313          	srli	t1,a2,0x1f
  d8:	00169693          	slli	a3,a3,0x1
  dc:	00d366b3          	or	a3,t1,a3
  e0:	00161613          	slli	a2,a2,0x1
  e4:	00a86333          	or	t1,a6,a0
  e8:	01186833          	or	a6,a6,a7
  ec:	fcf860e3          	bltu	a6,a5,ac <modul64+0x30>
  f0:	f9079ce3          	bne	a5,a6,88 <modul64+0xc>
  f4:	fae36ce3          	bltu	t1,a4,ac <modul64+0x30>
  f8:	f91ff06f          	j	88 <modul64+0xc>
  fc:	00008067          	ret

Disassembly of section .text.montmul:

00000100 <montmul>:
 100:	fc010113          	addi	sp,sp,-64 # 5ffc0 <__heap_start+0x1ffc0>
 104:	02112e23          	sw	ra,60(sp)
 108:	02812c23          	sw	s0,56(sp)
 10c:	02912a23          	sw	s1,52(sp)
 110:	03212823          	sw	s2,48(sp)
 114:	03312623          	sw	s3,44(sp)
 118:	03412423          	sw	s4,40(sp)
 11c:	03512223          	sw	s5,36(sp)
 120:	00070493          	mv	s1,a4
 124:	00078413          	mv	s0,a5
 128:	00080a13          	mv	s4,a6
 12c:	00088a93          	mv	s5,a7
 130:	01010793          	addi	a5,sp,16
 134:	01810713          	addi	a4,sp,24
 138:	ee1ff0ef          	jal	18 <mulul64>
 13c:	01012903          	lw	s2,16(sp)
 140:	01412983          	lw	s3,20(sp)
 144:	034985b3          	mul	a1,s3,s4
 148:	032a8ab3          	mul	s5,s5,s2
 14c:	015585b3          	add	a1,a1,s5
 150:	03493833          	mulhu	a6,s2,s4
 154:	00010793          	mv	a5,sp
 158:	00810713          	addi	a4,sp,8
 15c:	00048613          	mv	a2,s1
 160:	00040693          	mv	a3,s0
 164:	03490533          	mul	a0,s2,s4
 168:	010585b3          	add	a1,a1,a6
 16c:	eadff0ef          	jal	18 <mulul64>
 170:	00012783          	lw	a5,0(sp)
 174:	00f907b3          	add	a5,s2,a5
 178:	0127b6b3          	sltu	a3,a5,s2
 17c:	00412603          	lw	a2,4(sp)
 180:	00c98633          	add	a2,s3,a2
 184:	00078713          	mv	a4,a5
 188:	00c686b3          	add	a3,a3,a2
 18c:	01812303          	lw	t1,24(sp)
 190:	01c12603          	lw	a2,28(sp)
 194:	00812783          	lw	a5,8(sp)
 198:	00f307b3          	add	a5,t1,a5
 19c:	0067b533          	sltu	a0,a5,t1
 1a0:	00c12583          	lw	a1,12(sp)
 1a4:	00b605b3          	add	a1,a2,a1
 1a8:	00b50533          	add	a0,a0,a1
 1ac:	0136ea63          	bltu	a3,s3,1c0 <montmul+0xc0>
 1b0:	00078593          	mv	a1,a5
 1b4:	00050893          	mv	a7,a0
 1b8:	00d99a63          	bne	s3,a3,1cc <montmul+0xcc>
 1bc:	01277863          	bgeu	a4,s2,1cc <montmul+0xcc>
 1c0:	00178593          	addi	a1,a5,1
 1c4:	00f5b7b3          	sltu	a5,a1,a5
 1c8:	00a788b3          	add	a7,a5,a0
 1cc:	00b34833          	xor	a6,t1,a1
 1d0:	011647b3          	xor	a5,a2,a7
 1d4:	00f86833          	or	a6,a6,a5
 1d8:	00183813          	seqz	a6,a6
 1dc:	00100793          	li	a5,1
 1e0:	0136e663          	bltu	a3,s3,1ec <montmul+0xec>
 1e4:	08d98063          	beq	s3,a3,264 <montmul+0x164>
 1e8:	00000793          	li	a5,0
 1ec:	00f87833          	and	a6,a6,a5
 1f0:	00100793          	li	a5,1
 1f4:	00c8e663          	bltu	a7,a2,200 <montmul+0x100>
 1f8:	07160a63          	beq	a2,a7,26c <montmul+0x16c>
 1fc:	00000793          	li	a5,0
 200:	00100713          	li	a4,1
 204:	0088e663          	bltu	a7,s0,210 <montmul+0x110>
 208:	01141663          	bne	s0,a7,214 <montmul+0x114>
 20c:	0095f463          	bgeu	a1,s1,214 <montmul+0x114>
 210:	00000713          	li	a4,0
 214:	00e7e7b3          	or	a5,a5,a4
 218:	00f86833          	or	a6,a6,a5
 21c:	0ff87813          	zext.b	a6,a6
 220:	41000533          	neg	a0,a6
 224:	00050813          	mv	a6,a0
 228:	00957533          	and	a0,a0,s1
 22c:	008877b3          	and	a5,a6,s0
 230:	40a58533          	sub	a0,a1,a0
 234:	00a5b5b3          	sltu	a1,a1,a0
 238:	40f888b3          	sub	a7,a7,a5
 23c:	40b885b3          	sub	a1,a7,a1
 240:	03c12083          	lw	ra,60(sp)
 244:	03812403          	lw	s0,56(sp)
 248:	03412483          	lw	s1,52(sp)
 24c:	03012903          	lw	s2,48(sp)
 250:	02c12983          	lw	s3,44(sp)
 254:	02812a03          	lw	s4,40(sp)
 258:	02412a83          	lw	s5,36(sp)
 25c:	04010113          	addi	sp,sp,64
 260:	00008067          	ret
 264:	f92764e3          	bltu	a4,s2,1ec <montmul+0xec>
 268:	f81ff06f          	j	1e8 <montmul+0xe8>
 26c:	f865eae3          	bltu	a1,t1,200 <montmul+0x100>
 270:	f8dff06f          	j	1fc <montmul+0xfc>

Disassembly of section .text.xbinGCD:

00000274 <xbinGCD>:
 274:	ff010113          	addi	sp,sp,-16
 278:	01212223          	sw	s2,4(sp)
 27c:	01312023          	sw	s3,0(sp)
 280:	00b56833          	or	a6,a0,a1
 284:	0e080c63          	beqz	a6,37c <xbinGCD+0x108>
 288:	00812623          	sw	s0,12(sp)
 28c:	00912423          	sw	s1,8(sp)
 290:	00050e13          	mv	t3,a0
 294:	00058413          	mv	s0,a1
 298:	00000913          	li	s2,0
 29c:	00000993          	li	s3,0
 2a0:	00100813          	li	a6,1
 2a4:	00000893          	li	a7,0
 2a8:	0640006f          	j	30c <xbinGCD+0x98>
 2ac:	01064f33          	xor	t5,a2,a6
 2b0:	0116c2b3          	xor	t0,a3,a7
 2b4:	01f29493          	slli	s1,t0,0x1f
 2b8:	001f5f13          	srli	t5,t5,0x1
 2bc:	01e4ef33          	or	t5,s1,t5
 2c0:	0012d293          	srli	t0,t0,0x1
 2c4:	010674b3          	and	s1,a2,a6
 2c8:	0116f833          	and	a6,a3,a7
 2cc:	009f04b3          	add	s1,t5,s1
 2d0:	01e4bf33          	sltu	t5,s1,t5
 2d4:	010282b3          	add	t0,t0,a6
 2d8:	00048813          	mv	a6,s1
 2dc:	005f08b3          	add	a7,t5,t0
 2e0:	01f99f13          	slli	t5,s3,0x1f
 2e4:	00195313          	srli	t1,s2,0x1
 2e8:	006f6333          	or	t1,t5,t1
 2ec:	0019d293          	srli	t0,s3,0x1
 2f0:	00a304b3          	add	s1,t1,a0
 2f4:	0064bf33          	sltu	t5,s1,t1
 2f8:	00b282b3          	add	t0,t0,a1
 2fc:	00048913          	mv	s2,s1
 300:	005f09b3          	add	s3,t5,t0
 304:	01de6eb3          	or	t4,t3,t4
 308:	040e8663          	beqz	t4,354 <xbinGCD+0xe0>
 30c:	01f41f13          	slli	t5,s0,0x1f
 310:	001e5e13          	srli	t3,t3,0x1
 314:	00145e93          	srli	t4,s0,0x1
 318:	01cf6e33          	or	t3,t5,t3
 31c:	000e8413          	mv	s0,t4
 320:	00187f13          	andi	t5,a6,1
 324:	f80f14e3          	bnez	t5,2ac <xbinGCD+0x38>
 328:	01f89493          	slli	s1,a7,0x1f
 32c:	00185293          	srli	t0,a6,0x1
 330:	0018df13          	srli	t5,a7,0x1
 334:	0054e833          	or	a6,s1,t0
 338:	000f0893          	mv	a7,t5
 33c:	01f99493          	slli	s1,s3,0x1f
 340:	00195293          	srli	t0,s2,0x1
 344:	0019df13          	srli	t5,s3,0x1
 348:	0054e933          	or	s2,s1,t0
 34c:	000f0993          	mv	s3,t5
 350:	fb5ff06f          	j	304 <xbinGCD+0x90>
 354:	00c12403          	lw	s0,12(sp)
 358:	00812483          	lw	s1,8(sp)
 35c:	01072023          	sw	a6,0(a4)
 360:	01172223          	sw	a7,4(a4)
 364:	0127a023          	sw	s2,0(a5)
 368:	0137a223          	sw	s3,4(a5)
 36c:	00412903          	lw	s2,4(sp)
 370:	00012983          	lw	s3,0(sp)
 374:	01010113          	addi	sp,sp,16
 378:	00008067          	ret
 37c:	00050913          	mv	s2,a0
 380:	00058993          	mv	s3,a1
 384:	00100813          	li	a6,1
 388:	00000893          	li	a7,0
 38c:	fd1ff06f          	j	35c <xbinGCD+0xe8>

Disassembly of section .text.benchmark_main:

00000390 <benchmark_main>:
 390:	fa010113          	addi	sp,sp,-96
 394:	04112e23          	sw	ra,92(sp)
 398:	04812c23          	sw	s0,88(sp)
 39c:	04912a23          	sw	s1,84(sp)
 3a0:	05212823          	sw	s2,80(sp)
 3a4:	05312623          	sw	s3,76(sp)
 3a8:	05412423          	sw	s4,72(sp)
 3ac:	05512223          	sw	s5,68(sp)
 3b0:	05612023          	sw	s6,64(sp)
 3b4:	03712e23          	sw	s7,60(sp)
 3b8:	03812c23          	sw	s8,56(sp)
 3bc:	63002a03          	lw	s4,1584(zero) # 630 <__rodata_end>
 3c0:	63402a83          	lw	s5,1588(zero) # 634 <__rodata_end+0x4>
 3c4:	63802b03          	lw	s6,1592(zero) # 638 <__rodata_end+0x8>
 3c8:	63c02b83          	lw	s7,1596(zero) # 63c <__rodata_end+0xc>
 3cc:	02010793          	addi	a5,sp,32
 3d0:	02810713          	addi	a4,sp,40
 3d4:	000a0613          	mv	a2,s4
 3d8:	000a8693          	mv	a3,s5
 3dc:	000b0513          	mv	a0,s6
 3e0:	000b8593          	mv	a1,s7
 3e4:	c35ff0ef          	jal	18 <mulul64>
 3e8:	64002403          	lw	s0,1600(zero) # 640 <__rodata_end+0x10>
 3ec:	64402483          	lw	s1,1604(zero) # 644 <__rodata_end+0x14>
 3f0:	00040713          	mv	a4,s0
 3f4:	00048793          	mv	a5,s1
 3f8:	02012603          	lw	a2,32(sp)
 3fc:	02412683          	lw	a3,36(sp)
 400:	02812503          	lw	a0,40(sp)
 404:	02c12583          	lw	a1,44(sp)
 408:	c75ff0ef          	jal	7c <modul64>
 40c:	00050613          	mv	a2,a0
 410:	00058693          	mv	a3,a1
 414:	02010793          	addi	a5,sp,32
 418:	02810713          	addi	a4,sp,40
 41c:	bfdff0ef          	jal	18 <mulul64>
 420:	00040713          	mv	a4,s0
 424:	00048793          	mv	a5,s1
 428:	02012603          	lw	a2,32(sp)
 42c:	02412683          	lw	a3,36(sp)
 430:	02812503          	lw	a0,40(sp)
 434:	02c12583          	lw	a1,44(sp)
 438:	c45ff0ef          	jal	7c <modul64>
 43c:	00050613          	mv	a2,a0
 440:	00058693          	mv	a3,a1
 444:	02010793          	addi	a5,sp,32
 448:	02810713          	addi	a4,sp,40
 44c:	bcdff0ef          	jal	18 <mulul64>
 450:	00040713          	mv	a4,s0
 454:	00048793          	mv	a5,s1
 458:	02012603          	lw	a2,32(sp)
 45c:	02412683          	lw	a3,36(sp)
 460:	02812503          	lw	a0,40(sp)
 464:	02c12583          	lw	a1,44(sp)
 468:	c15ff0ef          	jal	7c <modul64>
 46c:	00050993          	mv	s3,a0
 470:	00058c13          	mv	s8,a1
 474:	00010793          	mv	a5,sp
 478:	00810713          	addi	a4,sp,8
 47c:	00040613          	mv	a2,s0
 480:	00048693          	mv	a3,s1
 484:	00000513          	li	a0,0
 488:	800005b7          	lui	a1,0x80000
 48c:	de9ff0ef          	jal	274 <xbinGCD>
 490:	00812703          	lw	a4,8(sp)
 494:	00c12783          	lw	a5,12(sp)
 498:	00012503          	lw	a0,0(sp)
 49c:	00412583          	lw	a1,4(sp)
 4a0:	392906b7          	lui	a3,0x39290
 4a4:	89f68693          	addi	a3,a3,-1889 # 3928f89f <__bram_size+0x3922f89f>
 4a8:	02d587b3          	mul	a5,a1,a3
 4ac:	fae85637          	lui	a2,0xfae85
 4b0:	92760613          	addi	a2,a2,-1753 # fae84927 <IO_BASE+0xbae84927>
 4b4:	02c50633          	mul	a2,a0,a2
 4b8:	00c787b3          	add	a5,a5,a2
 4bc:	02d50633          	mul	a2,a0,a3
 4c0:	02d53733          	mulhu	a4,a0,a3
 4c4:	00e787b3          	add	a5,a5,a4
 4c8:	40c00933          	neg	s2,a2
 4cc:	00c03633          	snez	a2,a2
 4d0:	40f007b3          	neg	a5,a5
 4d4:	40c787b3          	sub	a5,a5,a2
 4d8:	00194913          	xori	s2,s2,1
 4dc:	00f96933          	or	s2,s2,a5
 4e0:	01203933          	snez	s2,s2
 4e4:	00090513          	mv	a0,s2
 4e8:	13c000ef          	jal	624 <putchar_uart>
 4ec:	00040713          	mv	a4,s0
 4f0:	00048793          	mv	a5,s1
 4f4:	00000613          	li	a2,0
 4f8:	00000693          	li	a3,0
 4fc:	000b0513          	mv	a0,s6
 500:	000b8593          	mv	a1,s7
 504:	b79ff0ef          	jal	7c <modul64>
 508:	00050b93          	mv	s7,a0
 50c:	00058b13          	mv	s6,a1
 510:	00040713          	mv	a4,s0
 514:	00048793          	mv	a5,s1
 518:	00000613          	li	a2,0
 51c:	00000693          	li	a3,0
 520:	000a0513          	mv	a0,s4
 524:	000a8593          	mv	a1,s5
 528:	b55ff0ef          	jal	7c <modul64>
 52c:	00050613          	mv	a2,a0
 530:	00058693          	mv	a3,a1
 534:	00012803          	lw	a6,0(sp)
 538:	00412883          	lw	a7,4(sp)
 53c:	00040713          	mv	a4,s0
 540:	00048793          	mv	a5,s1
 544:	000b8513          	mv	a0,s7
 548:	000b0593          	mv	a1,s6
 54c:	bb5ff0ef          	jal	100 <montmul>
 550:	00050613          	mv	a2,a0
 554:	00058693          	mv	a3,a1
 558:	00012803          	lw	a6,0(sp)
 55c:	00412883          	lw	a7,4(sp)
 560:	00040713          	mv	a4,s0
 564:	00048793          	mv	a5,s1
 568:	b99ff0ef          	jal	100 <montmul>
 56c:	00050613          	mv	a2,a0
 570:	00058693          	mv	a3,a1
 574:	00012803          	lw	a6,0(sp)
 578:	00412883          	lw	a7,4(sp)
 57c:	00040713          	mv	a4,s0
 580:	00048793          	mv	a5,s1
 584:	b7dff0ef          	jal	100 <montmul>
 588:	00812603          	lw	a2,8(sp)
 58c:	00c12683          	lw	a3,12(sp)
 590:	01010793          	addi	a5,sp,16
 594:	01810713          	addi	a4,sp,24
 598:	a81ff0ef          	jal	18 <mulul64>
 59c:	00040713          	mv	a4,s0
 5a0:	00048793          	mv	a5,s1
 5a4:	01012603          	lw	a2,16(sp)
 5a8:	01412683          	lw	a3,20(sp)
 5ac:	01812503          	lw	a0,24(sp)
 5b0:	01c12583          	lw	a1,28(sp)
 5b4:	ac9ff0ef          	jal	7c <modul64>
 5b8:	04a98463          	beq	s3,a0,600 <benchmark_main+0x270>
 5bc:	00190913          	addi	s2,s2,1
 5c0:	00090513          	mv	a0,s2
 5c4:	060000ef          	jal	624 <putchar_uart>
 5c8:	00000513          	li	a0,0
 5cc:	058000ef          	jal	624 <putchar_uart>
 5d0:	05c12083          	lw	ra,92(sp)
 5d4:	05812403          	lw	s0,88(sp)
 5d8:	05412483          	lw	s1,84(sp)
 5dc:	05012903          	lw	s2,80(sp)
 5e0:	04c12983          	lw	s3,76(sp)
 5e4:	04812a03          	lw	s4,72(sp)
 5e8:	04412a83          	lw	s5,68(sp)
 5ec:	04012b03          	lw	s6,64(sp)
 5f0:	03c12b83          	lw	s7,60(sp)
 5f4:	03812c03          	lw	s8,56(sp)
 5f8:	06010113          	addi	sp,sp,96
 5fc:	00008067          	ret
 600:	fabc1ee3          	bne	s8,a1,5bc <benchmark_main+0x22c>
 604:	fbdff06f          	j	5c0 <benchmark_main+0x230>

Disassembly of section .text.main:

00000608 <main>:
 608:	ff010113          	addi	sp,sp,-16
 60c:	00112623          	sw	ra,12(sp)
 610:	d81ff0ef          	jal	390 <benchmark_main>
 614:	00000513          	li	a0,0
 618:	00c12083          	lw	ra,12(sp)
 61c:	01010113          	addi	sp,sp,16
 620:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000624 <putchar_uart>:
 624:	400007b7          	lui	a5,0x40000
 628:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 62c:	00008067          	ret

