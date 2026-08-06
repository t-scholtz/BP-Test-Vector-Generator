Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	6e4000ef          	jal	6ec <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <__muldi3>:
  18:	00050893          	mv	a7,a0
  1c:	00050813          	mv	a6,a0
  20:	00060313          	mv	t1,a2
  24:	00000713          	li	a4,0
  28:	00000793          	li	a5,0
  2c:	00000513          	li	a0,0
  30:	00137e93          	andi	t4,t1,1
  34:	00171e13          	slli	t3,a4,0x1
  38:	000e8a63          	beqz	t4,4c <__muldi3+0x34>
  3c:	00a80533          	add	a0,a6,a0
  40:	00e787b3          	add	a5,a5,a4
  44:	01053733          	sltu	a4,a0,a6
  48:	00f707b3          	add	a5,a4,a5
  4c:	01f85713          	srli	a4,a6,0x1f
  50:	00135313          	srli	t1,t1,0x1
  54:	00ee6733          	or	a4,t3,a4
  58:	00181813          	slli	a6,a6,0x1
  5c:	fc031ae3          	bnez	t1,30 <__muldi3+0x18>
  60:	00059c63          	bnez	a1,78 <__muldi3+0x60>
  64:	00078593          	mv	a1,a5
  68:	00068663          	beqz	a3,74 <__muldi3+0x5c>
  6c:	031686b3          	mul	a3,a3,a7
  70:	00b685b3          	add	a1,a3,a1
  74:	00008067          	ret
  78:	02c585b3          	mul	a1,a1,a2
  7c:	00f585b3          	add	a1,a1,a5
  80:	fe9ff06f          	j	68 <__muldi3+0x50>

Disassembly of section .text.mulul64:

00000084 <mulul64>:
  84:	fd010113          	addi	sp,sp,-48 # 5ffd0 <__heap_start+0x1ffd0>
  88:	02112623          	sw	ra,44(sp)
  8c:	02812423          	sw	s0,40(sp)
  90:	02912223          	sw	s1,36(sp)
  94:	03212023          	sw	s2,32(sp)
  98:	01312e23          	sw	s3,28(sp)
  9c:	01412c23          	sw	s4,24(sp)
  a0:	01512a23          	sw	s5,20(sp)
  a4:	01612823          	sw	s6,16(sp)
  a8:	01712623          	sw	s7,12(sp)
  ac:	00050493          	mv	s1,a0
  b0:	00058a13          	mv	s4,a1
  b4:	00060993          	mv	s3,a2
  b8:	00068a93          	mv	s5,a3
  bc:	00070913          	mv	s2,a4
  c0:	00078b13          	mv	s6,a5
  c4:	00000693          	li	a3,0
  c8:	00000593          	li	a1,0
  cc:	f4dff0ef          	jal	18 <__muldi3>
  d0:	00050b93          	mv	s7,a0
  d4:	00058413          	mv	s0,a1
  d8:	00098613          	mv	a2,s3
  dc:	00000693          	li	a3,0
  e0:	000a0513          	mv	a0,s4
  e4:	00000593          	li	a1,0
  e8:	f31ff0ef          	jal	18 <__muldi3>
  ec:	00850433          	add	s0,a0,s0
  f0:	00a437b3          	sltu	a5,s0,a0
  f4:	00b789b3          	add	s3,a5,a1
  f8:	000a8613          	mv	a2,s5
  fc:	00000693          	li	a3,0
 100:	00048513          	mv	a0,s1
 104:	00000593          	li	a1,0
 108:	f11ff0ef          	jal	18 <__muldi3>
 10c:	00850433          	add	s0,a0,s0
 110:	00a434b3          	sltu	s1,s0,a0
 114:	00b484b3          	add	s1,s1,a1
 118:	017b2023          	sw	s7,0(s6)
 11c:	008b2223          	sw	s0,4(s6)
 120:	000a8613          	mv	a2,s5
 124:	00000693          	li	a3,0
 128:	000a0513          	mv	a0,s4
 12c:	00000593          	li	a1,0
 130:	ee9ff0ef          	jal	18 <__muldi3>
 134:	013507b3          	add	a5,a0,s3
 138:	00a7b533          	sltu	a0,a5,a0
 13c:	00b50533          	add	a0,a0,a1
 140:	009784b3          	add	s1,a5,s1
 144:	00f4b7b3          	sltu	a5,s1,a5
 148:	00a787b3          	add	a5,a5,a0
 14c:	00992023          	sw	s1,0(s2)
 150:	00f92223          	sw	a5,4(s2)
 154:	02c12083          	lw	ra,44(sp)
 158:	02812403          	lw	s0,40(sp)
 15c:	02412483          	lw	s1,36(sp)
 160:	02012903          	lw	s2,32(sp)
 164:	01c12983          	lw	s3,28(sp)
 168:	01812a03          	lw	s4,24(sp)
 16c:	01412a83          	lw	s5,20(sp)
 170:	01012b03          	lw	s6,16(sp)
 174:	00c12b83          	lw	s7,12(sp)
 178:	03010113          	addi	sp,sp,48
 17c:	00008067          	ret

Disassembly of section .text.modul64:

00000180 <modul64>:
 180:	00000e13          	li	t3,0
 184:	04000e93          	li	t4,64
 188:	0300006f          	j	1b8 <modul64+0x38>
 18c:	40e50833          	sub	a6,a0,a4
 190:	010538b3          	sltu	a7,a0,a6
 194:	40f585b3          	sub	a1,a1,a5
 198:	00080513          	mv	a0,a6
 19c:	411585b3          	sub	a1,a1,a7
 1a0:	00160813          	addi	a6,a2,1
 1a4:	00c838b3          	sltu	a7,a6,a2
 1a8:	00080613          	mv	a2,a6
 1ac:	00d886b3          	add	a3,a7,a3
 1b0:	001e0e13          	addi	t3,t3,1
 1b4:	05de0663          	beq	t3,t4,200 <modul64+0x80>
 1b8:	41f5d813          	srai	a6,a1,0x1f
 1bc:	01f55313          	srli	t1,a0,0x1f
 1c0:	00159893          	slli	a7,a1,0x1
 1c4:	011368b3          	or	a7,t1,a7
 1c8:	00151513          	slli	a0,a0,0x1
 1cc:	01f6d593          	srli	a1,a3,0x1f
 1d0:	00a5e533          	or	a0,a1,a0
 1d4:	00088593          	mv	a1,a7
 1d8:	01f65313          	srli	t1,a2,0x1f
 1dc:	00169693          	slli	a3,a3,0x1
 1e0:	00d366b3          	or	a3,t1,a3
 1e4:	00161613          	slli	a2,a2,0x1
 1e8:	00a86333          	or	t1,a6,a0
 1ec:	01186833          	or	a6,a6,a7
 1f0:	fcf860e3          	bltu	a6,a5,1b0 <modul64+0x30>
 1f4:	f9079ce3          	bne	a5,a6,18c <modul64+0xc>
 1f8:	fae36ce3          	bltu	t1,a4,1b0 <modul64+0x30>
 1fc:	f91ff06f          	j	18c <modul64+0xc>
 200:	00008067          	ret

Disassembly of section .text.montmul:

00000204 <montmul>:
 204:	fc010113          	addi	sp,sp,-64
 208:	02112e23          	sw	ra,60(sp)
 20c:	02812c23          	sw	s0,56(sp)
 210:	02912a23          	sw	s1,52(sp)
 214:	03212823          	sw	s2,48(sp)
 218:	03312623          	sw	s3,44(sp)
 21c:	03412423          	sw	s4,40(sp)
 220:	03512223          	sw	s5,36(sp)
 224:	00070493          	mv	s1,a4
 228:	00078413          	mv	s0,a5
 22c:	00080a93          	mv	s5,a6
 230:	00088a13          	mv	s4,a7
 234:	01010793          	addi	a5,sp,16
 238:	01810713          	addi	a4,sp,24
 23c:	e49ff0ef          	jal	84 <mulul64>
 240:	01012983          	lw	s3,16(sp)
 244:	01412903          	lw	s2,20(sp)
 248:	000a8613          	mv	a2,s5
 24c:	000a0693          	mv	a3,s4
 250:	00098513          	mv	a0,s3
 254:	00090593          	mv	a1,s2
 258:	dc1ff0ef          	jal	18 <__muldi3>
 25c:	00010793          	mv	a5,sp
 260:	00810713          	addi	a4,sp,8
 264:	00048613          	mv	a2,s1
 268:	00040693          	mv	a3,s0
 26c:	e19ff0ef          	jal	84 <mulul64>
 270:	00012783          	lw	a5,0(sp)
 274:	00f987b3          	add	a5,s3,a5
 278:	0137b6b3          	sltu	a3,a5,s3
 27c:	00412603          	lw	a2,4(sp)
 280:	00c90633          	add	a2,s2,a2
 284:	00078713          	mv	a4,a5
 288:	00c686b3          	add	a3,a3,a2
 28c:	01812303          	lw	t1,24(sp)
 290:	01c12603          	lw	a2,28(sp)
 294:	00812783          	lw	a5,8(sp)
 298:	00f307b3          	add	a5,t1,a5
 29c:	0067b533          	sltu	a0,a5,t1
 2a0:	00c12583          	lw	a1,12(sp)
 2a4:	00b605b3          	add	a1,a2,a1
 2a8:	00b50533          	add	a0,a0,a1
 2ac:	0126ea63          	bltu	a3,s2,2c0 <montmul+0xbc>
 2b0:	00078593          	mv	a1,a5
 2b4:	00050893          	mv	a7,a0
 2b8:	00d91a63          	bne	s2,a3,2cc <montmul+0xc8>
 2bc:	01377863          	bgeu	a4,s3,2cc <montmul+0xc8>
 2c0:	00178593          	addi	a1,a5,1
 2c4:	00f5b7b3          	sltu	a5,a1,a5
 2c8:	00a788b3          	add	a7,a5,a0
 2cc:	00b34833          	xor	a6,t1,a1
 2d0:	011647b3          	xor	a5,a2,a7
 2d4:	00f86833          	or	a6,a6,a5
 2d8:	00183813          	seqz	a6,a6
 2dc:	00100793          	li	a5,1
 2e0:	0126e663          	bltu	a3,s2,2ec <montmul+0xe8>
 2e4:	08d90063          	beq	s2,a3,364 <montmul+0x160>
 2e8:	00000793          	li	a5,0
 2ec:	00f87833          	and	a6,a6,a5
 2f0:	00100793          	li	a5,1
 2f4:	00c8e663          	bltu	a7,a2,300 <montmul+0xfc>
 2f8:	07160a63          	beq	a2,a7,36c <montmul+0x168>
 2fc:	00000793          	li	a5,0
 300:	00100713          	li	a4,1
 304:	0088e663          	bltu	a7,s0,310 <montmul+0x10c>
 308:	01141663          	bne	s0,a7,314 <montmul+0x110>
 30c:	0095f463          	bgeu	a1,s1,314 <montmul+0x110>
 310:	00000713          	li	a4,0
 314:	00e7e7b3          	or	a5,a5,a4
 318:	00f86833          	or	a6,a6,a5
 31c:	0ff87813          	zext.b	a6,a6
 320:	41000533          	neg	a0,a6
 324:	00050813          	mv	a6,a0
 328:	00957533          	and	a0,a0,s1
 32c:	008877b3          	and	a5,a6,s0
 330:	40a58533          	sub	a0,a1,a0
 334:	00a5b5b3          	sltu	a1,a1,a0
 338:	40f888b3          	sub	a7,a7,a5
 33c:	40b885b3          	sub	a1,a7,a1
 340:	03c12083          	lw	ra,60(sp)
 344:	03812403          	lw	s0,56(sp)
 348:	03412483          	lw	s1,52(sp)
 34c:	03012903          	lw	s2,48(sp)
 350:	02c12983          	lw	s3,44(sp)
 354:	02812a03          	lw	s4,40(sp)
 358:	02412a83          	lw	s5,36(sp)
 35c:	04010113          	addi	sp,sp,64
 360:	00008067          	ret
 364:	f93764e3          	bltu	a4,s3,2ec <montmul+0xe8>
 368:	f81ff06f          	j	2e8 <montmul+0xe4>
 36c:	f865eae3          	bltu	a1,t1,300 <montmul+0xfc>
 370:	f8dff06f          	j	2fc <montmul+0xf8>

Disassembly of section .text.xbinGCD:

00000374 <xbinGCD>:
 374:	ff010113          	addi	sp,sp,-16
 378:	01212223          	sw	s2,4(sp)
 37c:	01312023          	sw	s3,0(sp)
 380:	00b56833          	or	a6,a0,a1
 384:	0e080c63          	beqz	a6,47c <xbinGCD+0x108>
 388:	00812623          	sw	s0,12(sp)
 38c:	00912423          	sw	s1,8(sp)
 390:	00050e13          	mv	t3,a0
 394:	00058413          	mv	s0,a1
 398:	00000913          	li	s2,0
 39c:	00000993          	li	s3,0
 3a0:	00100813          	li	a6,1
 3a4:	00000893          	li	a7,0
 3a8:	0640006f          	j	40c <xbinGCD+0x98>
 3ac:	01064f33          	xor	t5,a2,a6
 3b0:	0116c2b3          	xor	t0,a3,a7
 3b4:	01f29493          	slli	s1,t0,0x1f
 3b8:	001f5f13          	srli	t5,t5,0x1
 3bc:	01e4ef33          	or	t5,s1,t5
 3c0:	0012d293          	srli	t0,t0,0x1
 3c4:	010674b3          	and	s1,a2,a6
 3c8:	0116f833          	and	a6,a3,a7
 3cc:	009f04b3          	add	s1,t5,s1
 3d0:	01e4bf33          	sltu	t5,s1,t5
 3d4:	010282b3          	add	t0,t0,a6
 3d8:	00048813          	mv	a6,s1
 3dc:	005f08b3          	add	a7,t5,t0
 3e0:	01f99f13          	slli	t5,s3,0x1f
 3e4:	00195313          	srli	t1,s2,0x1
 3e8:	006f6333          	or	t1,t5,t1
 3ec:	0019d293          	srli	t0,s3,0x1
 3f0:	00a304b3          	add	s1,t1,a0
 3f4:	0064bf33          	sltu	t5,s1,t1
 3f8:	00b282b3          	add	t0,t0,a1
 3fc:	00048913          	mv	s2,s1
 400:	005f09b3          	add	s3,t5,t0
 404:	01de6eb3          	or	t4,t3,t4
 408:	040e8663          	beqz	t4,454 <xbinGCD+0xe0>
 40c:	01f41f13          	slli	t5,s0,0x1f
 410:	001e5e13          	srli	t3,t3,0x1
 414:	00145e93          	srli	t4,s0,0x1
 418:	01cf6e33          	or	t3,t5,t3
 41c:	000e8413          	mv	s0,t4
 420:	00187f13          	andi	t5,a6,1
 424:	f80f14e3          	bnez	t5,3ac <xbinGCD+0x38>
 428:	01f89493          	slli	s1,a7,0x1f
 42c:	00185293          	srli	t0,a6,0x1
 430:	0018df13          	srli	t5,a7,0x1
 434:	0054e833          	or	a6,s1,t0
 438:	000f0893          	mv	a7,t5
 43c:	01f99493          	slli	s1,s3,0x1f
 440:	00195293          	srli	t0,s2,0x1
 444:	0019df13          	srli	t5,s3,0x1
 448:	0054e933          	or	s2,s1,t0
 44c:	000f0993          	mv	s3,t5
 450:	fb5ff06f          	j	404 <xbinGCD+0x90>
 454:	00c12403          	lw	s0,12(sp)
 458:	00812483          	lw	s1,8(sp)
 45c:	01072023          	sw	a6,0(a4)
 460:	01172223          	sw	a7,4(a4)
 464:	0127a023          	sw	s2,0(a5)
 468:	0137a223          	sw	s3,4(a5)
 46c:	00412903          	lw	s2,4(sp)
 470:	00012983          	lw	s3,0(sp)
 474:	01010113          	addi	sp,sp,16
 478:	00008067          	ret
 47c:	00050913          	mv	s2,a0
 480:	00058993          	mv	s3,a1
 484:	00100813          	li	a6,1
 488:	00000893          	li	a7,0
 48c:	fd1ff06f          	j	45c <xbinGCD+0xe8>

Disassembly of section .text.benchmark_main:

00000490 <benchmark_main>:
 490:	fa010113          	addi	sp,sp,-96
 494:	04112e23          	sw	ra,92(sp)
 498:	04812c23          	sw	s0,88(sp)
 49c:	04912a23          	sw	s1,84(sp)
 4a0:	05212823          	sw	s2,80(sp)
 4a4:	05312623          	sw	s3,76(sp)
 4a8:	05412423          	sw	s4,72(sp)
 4ac:	05512223          	sw	s5,68(sp)
 4b0:	05612023          	sw	s6,64(sp)
 4b4:	03712e23          	sw	s7,60(sp)
 4b8:	03812c23          	sw	s8,56(sp)
 4bc:	71802a03          	lw	s4,1816(zero) # 718 <__rodata_end+0x4>
 4c0:	71c02a83          	lw	s5,1820(zero) # 71c <__rodata_end+0x8>
 4c4:	72002b03          	lw	s6,1824(zero) # 720 <__rodata_end+0xc>
 4c8:	72402b83          	lw	s7,1828(zero) # 724 <__rodata_end+0x10>
 4cc:	02010793          	addi	a5,sp,32
 4d0:	02810713          	addi	a4,sp,40
 4d4:	000a0613          	mv	a2,s4
 4d8:	000a8693          	mv	a3,s5
 4dc:	000b0513          	mv	a0,s6
 4e0:	000b8593          	mv	a1,s7
 4e4:	ba1ff0ef          	jal	84 <mulul64>
 4e8:	72802403          	lw	s0,1832(zero) # 728 <__rodata_end+0x14>
 4ec:	72c02483          	lw	s1,1836(zero) # 72c <__rodata_end+0x18>
 4f0:	00040713          	mv	a4,s0
 4f4:	00048793          	mv	a5,s1
 4f8:	02012603          	lw	a2,32(sp)
 4fc:	02412683          	lw	a3,36(sp)
 500:	02812503          	lw	a0,40(sp)
 504:	02c12583          	lw	a1,44(sp)
 508:	c79ff0ef          	jal	180 <modul64>
 50c:	00050613          	mv	a2,a0
 510:	00058693          	mv	a3,a1
 514:	02010793          	addi	a5,sp,32
 518:	02810713          	addi	a4,sp,40
 51c:	b69ff0ef          	jal	84 <mulul64>
 520:	00040713          	mv	a4,s0
 524:	00048793          	mv	a5,s1
 528:	02012603          	lw	a2,32(sp)
 52c:	02412683          	lw	a3,36(sp)
 530:	02812503          	lw	a0,40(sp)
 534:	02c12583          	lw	a1,44(sp)
 538:	c49ff0ef          	jal	180 <modul64>
 53c:	00050613          	mv	a2,a0
 540:	00058693          	mv	a3,a1
 544:	02010793          	addi	a5,sp,32
 548:	02810713          	addi	a4,sp,40
 54c:	b39ff0ef          	jal	84 <mulul64>
 550:	00040713          	mv	a4,s0
 554:	00048793          	mv	a5,s1
 558:	02012603          	lw	a2,32(sp)
 55c:	02412683          	lw	a3,36(sp)
 560:	02812503          	lw	a0,40(sp)
 564:	02c12583          	lw	a1,44(sp)
 568:	c19ff0ef          	jal	180 <modul64>
 56c:	00050993          	mv	s3,a0
 570:	00058c13          	mv	s8,a1
 574:	00010793          	mv	a5,sp
 578:	00810713          	addi	a4,sp,8
 57c:	00040613          	mv	a2,s0
 580:	00048693          	mv	a3,s1
 584:	00000513          	li	a0,0
 588:	800005b7          	lui	a1,0x80000
 58c:	de9ff0ef          	jal	374 <xbinGCD>
 590:	00812703          	lw	a4,8(sp)
 594:	00c12783          	lw	a5,12(sp)
 598:	00012503          	lw	a0,0(sp)
 59c:	00412583          	lw	a1,4(sp)
 5a0:	00040613          	mv	a2,s0
 5a4:	00048693          	mv	a3,s1
 5a8:	a71ff0ef          	jal	18 <__muldi3>
 5ac:	40a00933          	neg	s2,a0
 5b0:	00a03533          	snez	a0,a0
 5b4:	40b005b3          	neg	a1,a1
 5b8:	40a585b3          	sub	a1,a1,a0
 5bc:	00194913          	xori	s2,s2,1
 5c0:	00b96933          	or	s2,s2,a1
 5c4:	01203933          	snez	s2,s2
 5c8:	00090513          	mv	a0,s2
 5cc:	13c000ef          	jal	708 <putchar_uart>
 5d0:	00040713          	mv	a4,s0
 5d4:	00048793          	mv	a5,s1
 5d8:	00000613          	li	a2,0
 5dc:	00000693          	li	a3,0
 5e0:	000b0513          	mv	a0,s6
 5e4:	000b8593          	mv	a1,s7
 5e8:	b99ff0ef          	jal	180 <modul64>
 5ec:	00050b93          	mv	s7,a0
 5f0:	00058b13          	mv	s6,a1
 5f4:	00040713          	mv	a4,s0
 5f8:	00048793          	mv	a5,s1
 5fc:	00000613          	li	a2,0
 600:	00000693          	li	a3,0
 604:	000a0513          	mv	a0,s4
 608:	000a8593          	mv	a1,s5
 60c:	b75ff0ef          	jal	180 <modul64>
 610:	00050613          	mv	a2,a0
 614:	00058693          	mv	a3,a1
 618:	00012803          	lw	a6,0(sp)
 61c:	00412883          	lw	a7,4(sp)
 620:	00040713          	mv	a4,s0
 624:	00048793          	mv	a5,s1
 628:	000b8513          	mv	a0,s7
 62c:	000b0593          	mv	a1,s6
 630:	bd5ff0ef          	jal	204 <montmul>
 634:	00050613          	mv	a2,a0
 638:	00058693          	mv	a3,a1
 63c:	00012803          	lw	a6,0(sp)
 640:	00412883          	lw	a7,4(sp)
 644:	00040713          	mv	a4,s0
 648:	00048793          	mv	a5,s1
 64c:	bb9ff0ef          	jal	204 <montmul>
 650:	00050613          	mv	a2,a0
 654:	00058693          	mv	a3,a1
 658:	00012803          	lw	a6,0(sp)
 65c:	00412883          	lw	a7,4(sp)
 660:	00040713          	mv	a4,s0
 664:	00048793          	mv	a5,s1
 668:	b9dff0ef          	jal	204 <montmul>
 66c:	00812603          	lw	a2,8(sp)
 670:	00c12683          	lw	a3,12(sp)
 674:	01010793          	addi	a5,sp,16
 678:	01810713          	addi	a4,sp,24
 67c:	a09ff0ef          	jal	84 <mulul64>
 680:	00040713          	mv	a4,s0
 684:	00048793          	mv	a5,s1
 688:	01012603          	lw	a2,16(sp)
 68c:	01412683          	lw	a3,20(sp)
 690:	01812503          	lw	a0,24(sp)
 694:	01c12583          	lw	a1,28(sp)
 698:	ae9ff0ef          	jal	180 <modul64>
 69c:	04a98463          	beq	s3,a0,6e4 <benchmark_main+0x254>
 6a0:	00190913          	addi	s2,s2,1
 6a4:	00090513          	mv	a0,s2
 6a8:	060000ef          	jal	708 <putchar_uart>
 6ac:	00000513          	li	a0,0
 6b0:	058000ef          	jal	708 <putchar_uart>
 6b4:	05c12083          	lw	ra,92(sp)
 6b8:	05812403          	lw	s0,88(sp)
 6bc:	05412483          	lw	s1,84(sp)
 6c0:	05012903          	lw	s2,80(sp)
 6c4:	04c12983          	lw	s3,76(sp)
 6c8:	04812a03          	lw	s4,72(sp)
 6cc:	04412a83          	lw	s5,68(sp)
 6d0:	04012b03          	lw	s6,64(sp)
 6d4:	03c12b83          	lw	s7,60(sp)
 6d8:	03812c03          	lw	s8,56(sp)
 6dc:	06010113          	addi	sp,sp,96
 6e0:	00008067          	ret
 6e4:	fabc1ee3          	bne	s8,a1,6a0 <benchmark_main+0x210>
 6e8:	fbdff06f          	j	6a4 <benchmark_main+0x214>

Disassembly of section .text.main:

000006ec <main>:
 6ec:	ff010113          	addi	sp,sp,-16
 6f0:	00112623          	sw	ra,12(sp)
 6f4:	d9dff0ef          	jal	490 <benchmark_main>
 6f8:	00000513          	li	a0,0
 6fc:	00c12083          	lw	ra,12(sp)
 700:	01010113          	addi	sp,sp,16
 704:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000708 <putchar_uart>:
 708:	400007b7          	lui	a5,0x40000
 70c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 710:	00008067          	ret

