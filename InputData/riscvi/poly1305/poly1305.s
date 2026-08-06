Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	1e5000ef          	jal	9ec <main>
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

Disassembly of section .text.print_hash:

00000084 <print_hash>:
  84:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  88:	00112623          	sw	ra,12(sp)
  8c:	00812423          	sw	s0,8(sp)
  90:	00912223          	sw	s1,4(sp)
  94:	00050413          	mv	s0,a0
  98:	01050493          	addi	s1,a0,16
  9c:	00044503          	lbu	a0,0(s0)
  a0:	175000ef          	jal	a14 <putchar_uart>
  a4:	00140413          	addi	s0,s0,1
  a8:	fe941ae3          	bne	s0,s1,9c <print_hash+0x18>
  ac:	00000513          	li	a0,0
  b0:	165000ef          	jal	a14 <putchar_uart>
  b4:	00c12083          	lw	ra,12(sp)
  b8:	00812403          	lw	s0,8(sp)
  bc:	00412483          	lw	s1,4(sp)
  c0:	01010113          	addi	sp,sp,16
  c4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000c8 <benchmark_main>:
  c8:	dd010113          	addi	sp,sp,-560
  cc:	22112623          	sw	ra,556(sp)
  d0:	22812423          	sw	s0,552(sp)
  d4:	22912223          	sw	s1,548(sp)
  d8:	20012823          	sw	zero,528(sp)
  dc:	20012a23          	sw	zero,532(sp)
  e0:	20012c23          	sw	zero,536(sp)
  e4:	20012e23          	sw	zero,540(sp)
  e8:	0f000613          	li	a2,240
  ec:	00000593          	li	a1,0
  f0:	12010513          	addi	a0,sp,288
  f4:	1e5000ef          	jal	ad8 <memset>
  f8:	000017b7          	lui	a5,0x1
  fc:	b1078793          	addi	a5,a5,-1264 # b10 <__rodata_start>
 100:	0007a883          	lw	a7,0(a5)
 104:	0047a803          	lw	a6,4(a5)
 108:	0087a503          	lw	a0,8(a5)
 10c:	00c7a583          	lw	a1,12(a5)
 110:	0107a603          	lw	a2,16(a5)
 114:	0147a683          	lw	a3,20(a5)
 118:	0187a703          	lw	a4,24(a5)
 11c:	01c7a783          	lw	a5,28(a5)
 120:	01112023          	sw	a7,0(sp)
 124:	01012223          	sw	a6,4(sp)
 128:	00a12423          	sw	a0,8(sp)
 12c:	00b12623          	sw	a1,12(sp)
 130:	00c12823          	sw	a2,16(sp)
 134:	00d12a23          	sw	a3,20(sp)
 138:	00e12c23          	sw	a4,24(sp)
 13c:	00f12e23          	sw	a5,28(sp)
 140:	02010413          	addi	s0,sp,32
 144:	12010493          	addi	s1,sp,288
 148:	0c1000ef          	jal	a08 <getchar_uart>
 14c:	00a40023          	sb	a0,0(s0)
 150:	00140413          	addi	s0,s0,1
 154:	fe941ae3          	bne	s0,s1,148 <benchmark_main+0x80>
 158:	00010593          	mv	a1,sp
 15c:	12010513          	addi	a0,sp,288
 160:	52c000ef          	jal	68c <Poly1305_Init>
 164:	02010513          	addi	a0,sp,32
 168:	18d000ef          	jal	af4 <strlen>
 16c:	00050613          	mv	a2,a0
 170:	02010593          	addi	a1,sp,32
 174:	12010513          	addi	a0,sp,288
 178:	5dc000ef          	jal	754 <Poly1305_Update>
 17c:	21010593          	addi	a1,sp,528
 180:	12010513          	addi	a0,sp,288
 184:	6c4000ef          	jal	848 <Poly1305_Final>
 188:	21010513          	addi	a0,sp,528
 18c:	ef9ff0ef          	jal	84 <print_hash>
 190:	00000513          	li	a0,0
 194:	22c12083          	lw	ra,556(sp)
 198:	22812403          	lw	s0,552(sp)
 19c:	22412483          	lw	s1,548(sp)
 1a0:	23010113          	addi	sp,sp,560
 1a4:	00008067          	ret

Disassembly of section .text.U8TOuint32_t:

000001a8 <U8TOuint32_t>:
 1a8:	00154783          	lbu	a5,1(a0)
 1ac:	00879793          	slli	a5,a5,0x8
 1b0:	00254703          	lbu	a4,2(a0)
 1b4:	01071713          	slli	a4,a4,0x10
 1b8:	00e7e7b3          	or	a5,a5,a4
 1bc:	00054703          	lbu	a4,0(a0)
 1c0:	00e7e7b3          	or	a5,a5,a4
 1c4:	00354503          	lbu	a0,3(a0)
 1c8:	01851513          	slli	a0,a0,0x18
 1cc:	00a7e533          	or	a0,a5,a0
 1d0:	00008067          	ret

Disassembly of section .text.poly1305_blocks:

000001d4 <poly1305_blocks>:
 1d4:	f9010113          	addi	sp,sp,-112
 1d8:	06112623          	sw	ra,108(sp)
 1dc:	06812423          	sw	s0,104(sp)
 1e0:	07212023          	sw	s2,96(sp)
 1e4:	05312e23          	sw	s3,92(sp)
 1e8:	05412c23          	sw	s4,88(sp)
 1ec:	05612823          	sw	s6,80(sp)
 1f0:	05712623          	sw	s7,76(sp)
 1f4:	00050993          	mv	s3,a0
 1f8:	02d12023          	sw	a3,32(sp)
 1fc:	01452683          	lw	a3,20(a0)
 200:	01852883          	lw	a7,24(a0)
 204:	01c52e03          	lw	t3,28(a0)
 208:	02052f03          	lw	t5,32(a0)
 20c:	0028de93          	srli	t4,a7,0x2
 210:	011e8eb3          	add	t4,t4,a7
 214:	002e5313          	srli	t1,t3,0x2
 218:	01c30333          	add	t1,t1,t3
 21c:	002f5813          	srli	a6,t5,0x2
 220:	01e80833          	add	a6,a6,t5
 224:	00052403          	lw	s0,0(a0)
 228:	00452903          	lw	s2,4(a0)
 22c:	00852b83          	lw	s7,8(a0)
 230:	00c52b03          	lw	s6,12(a0)
 234:	01052a03          	lw	s4,16(a0)
 238:	00f00793          	li	a5,15
 23c:	40c7fc63          	bgeu	a5,a2,654 <poly1305_blocks+0x480>
 240:	06912223          	sw	s1,100(sp)
 244:	05512a23          	sw	s5,84(sp)
 248:	05812423          	sw	s8,72(sp)
 24c:	05912223          	sw	s9,68(sp)
 250:	05a12023          	sw	s10,64(sp)
 254:	03b12e23          	sw	s11,60(sp)
 258:	00058d13          	mv	s10,a1
 25c:	ff060613          	addi	a2,a2,-16
 260:	ff067613          	andi	a2,a2,-16
 264:	01060613          	addi	a2,a2,16
 268:	00c587b3          	add	a5,a1,a2
 26c:	02f12223          	sw	a5,36(sp)
 270:	00068c93          	mv	s9,a3
 274:	01112223          	sw	a7,4(sp)
 278:	01c12623          	sw	t3,12(sp)
 27c:	03e12423          	sw	t5,40(sp)
 280:	01d12823          	sw	t4,16(sp)
 284:	00612423          	sw	t1,8(sp)
 288:	01012023          	sw	a6,0(sp)
 28c:	02a12623          	sw	a0,44(sp)
 290:	000d0513          	mv	a0,s10
 294:	f15ff0ef          	jal	1a8 <U8TOuint32_t>
 298:	00850c33          	add	s8,a0,s0
 29c:	004d0513          	addi	a0,s10,4
 2a0:	f09ff0ef          	jal	1a8 <U8TOuint32_t>
 2a4:	008c3433          	sltu	s0,s8,s0
 2a8:	00a40533          	add	a0,s0,a0
 2ac:	00853433          	sltu	s0,a0,s0
 2b0:	01250933          	add	s2,a0,s2
 2b4:	00a93533          	sltu	a0,s2,a0
 2b8:	008504b3          	add	s1,a0,s0
 2bc:	008d0513          	addi	a0,s10,8
 2c0:	ee9ff0ef          	jal	1a8 <U8TOuint32_t>
 2c4:	00a48533          	add	a0,s1,a0
 2c8:	009534b3          	sltu	s1,a0,s1
 2cc:	01750bb3          	add	s7,a0,s7
 2d0:	00abb533          	sltu	a0,s7,a0
 2d4:	00950433          	add	s0,a0,s1
 2d8:	00cd0513          	addi	a0,s10,12
 2dc:	ecdff0ef          	jal	1a8 <U8TOuint32_t>
 2e0:	00a40533          	add	a0,s0,a0
 2e4:	00853433          	sltu	s0,a0,s0
 2e8:	01650b33          	add	s6,a0,s6
 2ec:	00ab3533          	sltu	a0,s6,a0
 2f0:	00850533          	add	a0,a0,s0
 2f4:	02012783          	lw	a5,32(sp)
 2f8:	00a78533          	add	a0,a5,a0
 2fc:	01450a33          	add	s4,a0,s4
 300:	000c0613          	mv	a2,s8
 304:	00000693          	li	a3,0
 308:	000c8513          	mv	a0,s9
 30c:	00000593          	li	a1,0
 310:	d09ff0ef          	jal	18 <__muldi3>
 314:	00050493          	mv	s1,a0
 318:	00058993          	mv	s3,a1
 31c:	00090613          	mv	a2,s2
 320:	00000693          	li	a3,0
 324:	00012d83          	lw	s11,0(sp)
 328:	000d8513          	mv	a0,s11
 32c:	00000593          	li	a1,0
 330:	ce9ff0ef          	jal	18 <__muldi3>
 334:	00a48433          	add	s0,s1,a0
 338:	009434b3          	sltu	s1,s0,s1
 33c:	00b989b3          	add	s3,s3,a1
 340:	013484b3          	add	s1,s1,s3
 344:	000b8613          	mv	a2,s7
 348:	00000693          	li	a3,0
 34c:	00812503          	lw	a0,8(sp)
 350:	00000593          	li	a1,0
 354:	cc5ff0ef          	jal	18 <__muldi3>
 358:	00a409b3          	add	s3,s0,a0
 35c:	0089b433          	sltu	s0,s3,s0
 360:	00b484b3          	add	s1,s1,a1
 364:	00940433          	add	s0,s0,s1
 368:	000b0613          	mv	a2,s6
 36c:	00000693          	li	a3,0
 370:	01012503          	lw	a0,16(sp)
 374:	00000593          	li	a1,0
 378:	ca1ff0ef          	jal	18 <__muldi3>
 37c:	00a98ab3          	add	s5,s3,a0
 380:	013ab9b3          	sltu	s3,s5,s3
 384:	00b40433          	add	s0,s0,a1
 388:	008987b3          	add	a5,s3,s0
 38c:	00f12a23          	sw	a5,20(sp)
 390:	000c0613          	mv	a2,s8
 394:	00000693          	li	a3,0
 398:	00c12503          	lw	a0,12(sp)
 39c:	00000593          	li	a1,0
 3a0:	c79ff0ef          	jal	18 <__muldi3>
 3a4:	00050493          	mv	s1,a0
 3a8:	00058993          	mv	s3,a1
 3ac:	00090613          	mv	a2,s2
 3b0:	00000693          	li	a3,0
 3b4:	00412503          	lw	a0,4(sp)
 3b8:	00000593          	li	a1,0
 3bc:	c5dff0ef          	jal	18 <__muldi3>
 3c0:	00a48433          	add	s0,s1,a0
 3c4:	009434b3          	sltu	s1,s0,s1
 3c8:	00b989b3          	add	s3,s3,a1
 3cc:	013484b3          	add	s1,s1,s3
 3d0:	000b8613          	mv	a2,s7
 3d4:	00000693          	li	a3,0
 3d8:	000c8513          	mv	a0,s9
 3dc:	00000593          	li	a1,0
 3e0:	c39ff0ef          	jal	18 <__muldi3>
 3e4:	00a409b3          	add	s3,s0,a0
 3e8:	0089b433          	sltu	s0,s3,s0
 3ec:	00b484b3          	add	s1,s1,a1
 3f0:	00940433          	add	s0,s0,s1
 3f4:	000b0613          	mv	a2,s6
 3f8:	00000693          	li	a3,0
 3fc:	000d8513          	mv	a0,s11
 400:	00000593          	li	a1,0
 404:	c15ff0ef          	jal	18 <__muldi3>
 408:	00a98db3          	add	s11,s3,a0
 40c:	013db9b3          	sltu	s3,s11,s3
 410:	00b40433          	add	s0,s0,a1
 414:	008989b3          	add	s3,s3,s0
 418:	000a0593          	mv	a1,s4
 41c:	00812503          	lw	a0,8(sp)
 420:	648000ef          	jal	a68 <__mulsi3>
 424:	00ad84b3          	add	s1,s11,a0
 428:	01b4bdb3          	sltu	s11,s1,s11
 42c:	013d8733          	add	a4,s11,s3
 430:	00e12c23          	sw	a4,24(sp)
 434:	000c0613          	mv	a2,s8
 438:	00000693          	li	a3,0
 43c:	02812503          	lw	a0,40(sp)
 440:	00000593          	li	a1,0
 444:	bd5ff0ef          	jal	18 <__muldi3>
 448:	00050d93          	mv	s11,a0
 44c:	00058993          	mv	s3,a1
 450:	00090613          	mv	a2,s2
 454:	00000693          	li	a3,0
 458:	00c12503          	lw	a0,12(sp)
 45c:	00000593          	li	a1,0
 460:	bb9ff0ef          	jal	18 <__muldi3>
 464:	00ad8433          	add	s0,s11,a0
 468:	01b43db3          	sltu	s11,s0,s11
 46c:	00b989b3          	add	s3,s3,a1
 470:	013d8db3          	add	s11,s11,s3
 474:	000b8613          	mv	a2,s7
 478:	00000693          	li	a3,0
 47c:	00412503          	lw	a0,4(sp)
 480:	00000593          	li	a1,0
 484:	b95ff0ef          	jal	18 <__muldi3>
 488:	00a409b3          	add	s3,s0,a0
 48c:	0089b433          	sltu	s0,s3,s0
 490:	00bd8db3          	add	s11,s11,a1
 494:	01b40433          	add	s0,s0,s11
 498:	000b0613          	mv	a2,s6
 49c:	00000693          	li	a3,0
 4a0:	000c8513          	mv	a0,s9
 4a4:	00000593          	li	a1,0
 4a8:	b71ff0ef          	jal	18 <__muldi3>
 4ac:	00a98db3          	add	s11,s3,a0
 4b0:	013db9b3          	sltu	s3,s11,s3
 4b4:	00b40433          	add	s0,s0,a1
 4b8:	008989b3          	add	s3,s3,s0
 4bc:	000a0593          	mv	a1,s4
 4c0:	00012503          	lw	a0,0(sp)
 4c4:	5a4000ef          	jal	a68 <__mulsi3>
 4c8:	00ad8433          	add	s0,s11,a0
 4cc:	01b43db3          	sltu	s11,s0,s11
 4d0:	013d8db3          	add	s11,s11,s3
 4d4:	000a0593          	mv	a1,s4
 4d8:	000c8513          	mv	a0,s9
 4dc:	58c000ef          	jal	a68 <__mulsi3>
 4e0:	00a12e23          	sw	a0,28(sp)
 4e4:	000c0613          	mv	a2,s8
 4e8:	00000693          	li	a3,0
 4ec:	00412503          	lw	a0,4(sp)
 4f0:	00000593          	li	a1,0
 4f4:	b25ff0ef          	jal	18 <__muldi3>
 4f8:	00050993          	mv	s3,a0
 4fc:	00058c13          	mv	s8,a1
 500:	00090613          	mv	a2,s2
 504:	00000693          	li	a3,0
 508:	000c8513          	mv	a0,s9
 50c:	00000593          	li	a1,0
 510:	b09ff0ef          	jal	18 <__muldi3>
 514:	00a98933          	add	s2,s3,a0
 518:	013939b3          	sltu	s3,s2,s3
 51c:	00bc0c33          	add	s8,s8,a1
 520:	018989b3          	add	s3,s3,s8
 524:	000b8613          	mv	a2,s7
 528:	00000693          	li	a3,0
 52c:	00012503          	lw	a0,0(sp)
 530:	00000593          	li	a1,0
 534:	ae5ff0ef          	jal	18 <__muldi3>
 538:	00a90bb3          	add	s7,s2,a0
 53c:	012bb933          	sltu	s2,s7,s2
 540:	00b989b3          	add	s3,s3,a1
 544:	01390933          	add	s2,s2,s3
 548:	000b0613          	mv	a2,s6
 54c:	00000693          	li	a3,0
 550:	00812503          	lw	a0,8(sp)
 554:	00000593          	li	a1,0
 558:	ac1ff0ef          	jal	18 <__muldi3>
 55c:	00ab8533          	add	a0,s7,a0
 560:	01753bb3          	sltu	s7,a0,s7
 564:	00b90933          	add	s2,s2,a1
 568:	012b8bb3          	add	s7,s7,s2
 56c:	01412783          	lw	a5,20(sp)
 570:	00f509b3          	add	s3,a0,a5
 574:	00a9b533          	sltu	a0,s3,a0
 578:	01750bb3          	add	s7,a0,s7
 57c:	000a0593          	mv	a1,s4
 580:	01012503          	lw	a0,16(sp)
 584:	4e4000ef          	jal	a68 <__mulsi3>
 588:	00a98533          	add	a0,s3,a0
 58c:	013539b3          	sltu	s3,a0,s3
 590:	017989b3          	add	s3,s3,s7
 594:	009984b3          	add	s1,s3,s1
 598:	0134b9b3          	sltu	s3,s1,s3
 59c:	01812703          	lw	a4,24(sp)
 5a0:	00e989b3          	add	s3,s3,a4
 5a4:	008986b3          	add	a3,s3,s0
 5a8:	0136b9b3          	sltu	s3,a3,s3
 5ac:	01b989b3          	add	s3,s3,s11
 5b0:	01c12783          	lw	a5,28(sp)
 5b4:	01378633          	add	a2,a5,s3
 5b8:	00265713          	srli	a4,a2,0x2
 5bc:	ffc67793          	andi	a5,a2,-4
 5c0:	00f70733          	add	a4,a4,a5
 5c4:	00367613          	andi	a2,a2,3
 5c8:	00ea8433          	add	s0,s5,a4
 5cc:	008747b3          	xor	a5,a4,s0
 5d0:	00eacab3          	xor	s5,s5,a4
 5d4:	0157e7b3          	or	a5,a5,s5
 5d8:	0087c7b3          	xor	a5,a5,s0
 5dc:	01f7d793          	srli	a5,a5,0x1f
 5e0:	00f50933          	add	s2,a0,a5
 5e4:	0127c733          	xor	a4,a5,s2
 5e8:	00f54533          	xor	a0,a0,a5
 5ec:	00a76733          	or	a4,a4,a0
 5f0:	01274733          	xor	a4,a4,s2
 5f4:	01f75713          	srli	a4,a4,0x1f
 5f8:	00e48bb3          	add	s7,s1,a4
 5fc:	017747b3          	xor	a5,a4,s7
 600:	00e4c4b3          	xor	s1,s1,a4
 604:	0097e7b3          	or	a5,a5,s1
 608:	0177c7b3          	xor	a5,a5,s7
 60c:	01f7d793          	srli	a5,a5,0x1f
 610:	00f68b33          	add	s6,a3,a5
 614:	0167ca33          	xor	s4,a5,s6
 618:	00f6c6b3          	xor	a3,a3,a5
 61c:	00da6a33          	or	s4,s4,a3
 620:	016a4a33          	xor	s4,s4,s6
 624:	01fa5a13          	srli	s4,s4,0x1f
 628:	00ca0a33          	add	s4,s4,a2
 62c:	010d0d13          	addi	s10,s10,16
 630:	02412783          	lw	a5,36(sp)
 634:	c4fd1ee3          	bne	s10,a5,290 <poly1305_blocks+0xbc>
 638:	02c12983          	lw	s3,44(sp)
 63c:	06412483          	lw	s1,100(sp)
 640:	05412a83          	lw	s5,84(sp)
 644:	04812c03          	lw	s8,72(sp)
 648:	04412c83          	lw	s9,68(sp)
 64c:	04012d03          	lw	s10,64(sp)
 650:	03c12d83          	lw	s11,60(sp)
 654:	0089a023          	sw	s0,0(s3)
 658:	0129a223          	sw	s2,4(s3)
 65c:	0179a423          	sw	s7,8(s3)
 660:	0169a623          	sw	s6,12(s3)
 664:	0149a823          	sw	s4,16(s3)
 668:	06c12083          	lw	ra,108(sp)
 66c:	06812403          	lw	s0,104(sp)
 670:	06012903          	lw	s2,96(sp)
 674:	05c12983          	lw	s3,92(sp)
 678:	05812a03          	lw	s4,88(sp)
 67c:	05012b03          	lw	s6,80(sp)
 680:	04c12b83          	lw	s7,76(sp)
 684:	07010113          	addi	sp,sp,112
 688:	00008067          	ret

Disassembly of section .text.Poly1305_Init:

0000068c <Poly1305_Init>:
 68c:	ff010113          	addi	sp,sp,-16
 690:	00112623          	sw	ra,12(sp)
 694:	00812423          	sw	s0,8(sp)
 698:	00912223          	sw	s1,4(sp)
 69c:	01212023          	sw	s2,0(sp)
 6a0:	00050413          	mv	s0,a0
 6a4:	00058493          	mv	s1,a1
 6a8:	01058513          	addi	a0,a1,16
 6ac:	afdff0ef          	jal	1a8 <U8TOuint32_t>
 6b0:	0ca42023          	sw	a0,192(s0)
 6b4:	01448513          	addi	a0,s1,20
 6b8:	af1ff0ef          	jal	1a8 <U8TOuint32_t>
 6bc:	0ca42223          	sw	a0,196(s0)
 6c0:	01848513          	addi	a0,s1,24
 6c4:	ae5ff0ef          	jal	1a8 <U8TOuint32_t>
 6c8:	0ca42423          	sw	a0,200(s0)
 6cc:	01c48513          	addi	a0,s1,28
 6d0:	ad9ff0ef          	jal	1a8 <U8TOuint32_t>
 6d4:	0ca42623          	sw	a0,204(s0)
 6d8:	00042023          	sw	zero,0(s0)
 6dc:	00042223          	sw	zero,4(s0)
 6e0:	00042423          	sw	zero,8(s0)
 6e4:	00042623          	sw	zero,12(s0)
 6e8:	00042823          	sw	zero,16(s0)
 6ec:	00048513          	mv	a0,s1
 6f0:	ab9ff0ef          	jal	1a8 <U8TOuint32_t>
 6f4:	00451513          	slli	a0,a0,0x4
 6f8:	00455513          	srli	a0,a0,0x4
 6fc:	00a42a23          	sw	a0,20(s0)
 700:	00448513          	addi	a0,s1,4
 704:	aa5ff0ef          	jal	1a8 <U8TOuint32_t>
 708:	10000937          	lui	s2,0x10000
 70c:	ffc90913          	addi	s2,s2,-4 # ffffffc <__bram_size+0xff9fffc>
 710:	01257533          	and	a0,a0,s2
 714:	00a42c23          	sw	a0,24(s0)
 718:	00848513          	addi	a0,s1,8
 71c:	a8dff0ef          	jal	1a8 <U8TOuint32_t>
 720:	01257533          	and	a0,a0,s2
 724:	00a42e23          	sw	a0,28(s0)
 728:	00c48513          	addi	a0,s1,12
 72c:	a7dff0ef          	jal	1a8 <U8TOuint32_t>
 730:	01257533          	and	a0,a0,s2
 734:	02a42023          	sw	a0,32(s0)
 738:	0e042023          	sw	zero,224(s0)
 73c:	00c12083          	lw	ra,12(sp)
 740:	00812403          	lw	s0,8(sp)
 744:	00412483          	lw	s1,4(sp)
 748:	00012903          	lw	s2,0(sp)
 74c:	01010113          	addi	sp,sp,16
 750:	00008067          	ret

Disassembly of section .text.Poly1305_Update:

00000754 <Poly1305_Update>:
 754:	fe010113          	addi	sp,sp,-32
 758:	00112e23          	sw	ra,28(sp)
 75c:	00812c23          	sw	s0,24(sp)
 760:	00912a23          	sw	s1,20(sp)
 764:	01212823          	sw	s2,16(sp)
 768:	01312623          	sw	s3,12(sp)
 76c:	00050913          	mv	s2,a0
 770:	00058993          	mv	s3,a1
 774:	00060413          	mv	s0,a2
 778:	0e052483          	lw	s1,224(a0)
 77c:	04048863          	beqz	s1,7cc <Poly1305_Update+0x78>
 780:	01412423          	sw	s4,8(sp)
 784:	01000a13          	li	s4,16
 788:	409a0a33          	sub	s4,s4,s1
 78c:	07466a63          	bltu	a2,s4,800 <Poly1305_Update+0xac>
 790:	01512223          	sw	s5,4(sp)
 794:	0d050a93          	addi	s5,a0,208
 798:	000a0613          	mv	a2,s4
 79c:	009a8533          	add	a0,s5,s1
 7a0:	314000ef          	jal	ab4 <memcpy>
 7a4:	00100693          	li	a3,1
 7a8:	01000613          	li	a2,16
 7ac:	000a8593          	mv	a1,s5
 7b0:	00090513          	mv	a0,s2
 7b4:	a21ff0ef          	jal	1d4 <poly1305_blocks>
 7b8:	014989b3          	add	s3,s3,s4
 7bc:	ff040413          	addi	s0,s0,-16
 7c0:	00848433          	add	s0,s1,s0
 7c4:	00812a03          	lw	s4,8(sp)
 7c8:	00412a83          	lw	s5,4(sp)
 7cc:	00f47493          	andi	s1,s0,15
 7d0:	ff047413          	andi	s0,s0,-16
 7d4:	00f00793          	li	a5,15
 7d8:	0487e063          	bltu	a5,s0,818 <Poly1305_Update+0xc4>
 7dc:	04049c63          	bnez	s1,834 <Poly1305_Update+0xe0>
 7e0:	0e992023          	sw	s1,224(s2)
 7e4:	01c12083          	lw	ra,28(sp)
 7e8:	01812403          	lw	s0,24(sp)
 7ec:	01412483          	lw	s1,20(sp)
 7f0:	01012903          	lw	s2,16(sp)
 7f4:	00c12983          	lw	s3,12(sp)
 7f8:	02010113          	addi	sp,sp,32
 7fc:	00008067          	ret
 800:	0d050513          	addi	a0,a0,208
 804:	00950533          	add	a0,a0,s1
 808:	2ac000ef          	jal	ab4 <memcpy>
 80c:	008484b3          	add	s1,s1,s0
 810:	00812a03          	lw	s4,8(sp)
 814:	fcdff06f          	j	7e0 <Poly1305_Update+0x8c>
 818:	00100693          	li	a3,1
 81c:	00040613          	mv	a2,s0
 820:	00098593          	mv	a1,s3
 824:	00090513          	mv	a0,s2
 828:	9adff0ef          	jal	1d4 <poly1305_blocks>
 82c:	008989b3          	add	s3,s3,s0
 830:	fadff06f          	j	7dc <Poly1305_Update+0x88>
 834:	00048613          	mv	a2,s1
 838:	00098593          	mv	a1,s3
 83c:	0d090513          	addi	a0,s2,208
 840:	274000ef          	jal	ab4 <memcpy>
 844:	f9dff06f          	j	7e0 <Poly1305_Update+0x8c>

Disassembly of section .text.Poly1305_Final:

00000848 <Poly1305_Final>:
 848:	ff010113          	addi	sp,sp,-16
 84c:	00112623          	sw	ra,12(sp)
 850:	00812423          	sw	s0,8(sp)
 854:	00912223          	sw	s1,4(sp)
 858:	00050493          	mv	s1,a0
 85c:	00058413          	mv	s0,a1
 860:	0e052783          	lw	a5,224(a0)
 864:	04078463          	beqz	a5,8ac <Poly1305_Final+0x64>
 868:	00f50733          	add	a4,a0,a5
 86c:	00100693          	li	a3,1
 870:	0cd70823          	sb	a3,208(a4)
 874:	00178713          	addi	a4,a5,1
 878:	00f00693          	li	a3,15
 87c:	00e6ee63          	bltu	a3,a4,898 <Poly1305_Final+0x50>
 880:	0d178793          	addi	a5,a5,209
 884:	00f507b3          	add	a5,a0,a5
 888:	0e050713          	addi	a4,a0,224
 88c:	00078023          	sb	zero,0(a5)
 890:	00178793          	addi	a5,a5,1
 894:	fee79ce3          	bne	a5,a4,88c <Poly1305_Final+0x44>
 898:	00000693          	li	a3,0
 89c:	01000613          	li	a2,16
 8a0:	0d048593          	addi	a1,s1,208
 8a4:	00048513          	mv	a0,s1
 8a8:	92dff0ef          	jal	1d4 <poly1305_blocks>
 8ac:	0004ae03          	lw	t3,0(s1)
 8b0:	0044a303          	lw	t1,4(s1)
 8b4:	0084a503          	lw	a0,8(s1)
 8b8:	00c4a883          	lw	a7,12(s1)
 8bc:	005e0713          	addi	a4,t3,5
 8c0:	01c73633          	sltu	a2,a4,t3
 8c4:	00c30633          	add	a2,t1,a2
 8c8:	006635b3          	sltu	a1,a2,t1
 8cc:	00b505b3          	add	a1,a0,a1
 8d0:	00a5b6b3          	sltu	a3,a1,a0
 8d4:	00d886b3          	add	a3,a7,a3
 8d8:	0116b833          	sltu	a6,a3,a7
 8dc:	0104a783          	lw	a5,16(s1)
 8e0:	010787b3          	add	a5,a5,a6
 8e4:	0027d793          	srli	a5,a5,0x2
 8e8:	40f00833          	neg	a6,a5
 8ec:	fff78793          	addi	a5,a5,-1
 8f0:	00fe7e33          	and	t3,t3,a5
 8f4:	01077733          	and	a4,a4,a6
 8f8:	01c76733          	or	a4,a4,t3
 8fc:	00f37e33          	and	t3,t1,a5
 900:	00f57333          	and	t1,a0,a5
 904:	00f8f8b3          	and	a7,a7,a5
 908:	0c04a503          	lw	a0,192(s1)
 90c:	00a70533          	add	a0,a4,a0
 910:	00e53733          	sltu	a4,a0,a4
 914:	01067633          	and	a2,a2,a6
 918:	01c66633          	or	a2,a2,t3
 91c:	0c44a783          	lw	a5,196(s1)
 920:	00f607b3          	add	a5,a2,a5
 924:	00c7b633          	sltu	a2,a5,a2
 928:	00e78733          	add	a4,a5,a4
 92c:	00f737b3          	sltu	a5,a4,a5
 930:	00c787b3          	add	a5,a5,a2
 934:	0105f5b3          	and	a1,a1,a6
 938:	0065e5b3          	or	a1,a1,t1
 93c:	0c84a603          	lw	a2,200(s1)
 940:	00c58633          	add	a2,a1,a2
 944:	00b635b3          	sltu	a1,a2,a1
 948:	00f607b3          	add	a5,a2,a5
 94c:	00c7b633          	sltu	a2,a5,a2
 950:	00b60633          	add	a2,a2,a1
 954:	0106f6b3          	and	a3,a3,a6
 958:	0116e6b3          	or	a3,a3,a7
 95c:	0cc4a583          	lw	a1,204(s1)
 960:	00b686b3          	add	a3,a3,a1
 964:	00c686b3          	add	a3,a3,a2
 968:	00a40023          	sb	a0,0(s0)
 96c:	00855613          	srli	a2,a0,0x8
 970:	00c400a3          	sb	a2,1(s0)
 974:	01055613          	srli	a2,a0,0x10
 978:	00c40123          	sb	a2,2(s0)
 97c:	01855513          	srli	a0,a0,0x18
 980:	00a401a3          	sb	a0,3(s0)
 984:	00e40223          	sb	a4,4(s0)
 988:	00875613          	srli	a2,a4,0x8
 98c:	00c402a3          	sb	a2,5(s0)
 990:	01075613          	srli	a2,a4,0x10
 994:	00c40323          	sb	a2,6(s0)
 998:	01875713          	srli	a4,a4,0x18
 99c:	00e403a3          	sb	a4,7(s0)
 9a0:	00f40423          	sb	a5,8(s0)
 9a4:	0087d713          	srli	a4,a5,0x8
 9a8:	00e404a3          	sb	a4,9(s0)
 9ac:	0107d713          	srli	a4,a5,0x10
 9b0:	00e40523          	sb	a4,10(s0)
 9b4:	0187d793          	srli	a5,a5,0x18
 9b8:	00f405a3          	sb	a5,11(s0)
 9bc:	00d40623          	sb	a3,12(s0)
 9c0:	0086d793          	srli	a5,a3,0x8
 9c4:	00f406a3          	sb	a5,13(s0)
 9c8:	0106d793          	srli	a5,a3,0x10
 9cc:	00f40723          	sb	a5,14(s0)
 9d0:	0186d693          	srli	a3,a3,0x18
 9d4:	00d407a3          	sb	a3,15(s0)
 9d8:	00c12083          	lw	ra,12(sp)
 9dc:	00812403          	lw	s0,8(sp)
 9e0:	00412483          	lw	s1,4(sp)
 9e4:	01010113          	addi	sp,sp,16
 9e8:	00008067          	ret

Disassembly of section .text.main:

000009ec <main>:
 9ec:	ff010113          	addi	sp,sp,-16
 9f0:	00112623          	sw	ra,12(sp)
 9f4:	ed4ff0ef          	jal	c8 <benchmark_main>
 9f8:	00000513          	li	a0,0
 9fc:	00c12083          	lw	ra,12(sp)
 a00:	01010113          	addi	sp,sp,16
 a04:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000a08 <getchar_uart>:
 a08:	400007b7          	lui	a5,0x40000
 a0c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 a10:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000a14 <putchar_uart>:
 a14:	400007b7          	lui	a5,0x40000
 a18:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 a1c:	00008067          	ret

Disassembly of section .text.__umulsi3:

00000a20 <__umulsi3>:
 a20:	00050793          	mv	a5,a0
 a24:	00b56863          	bltu	a0,a1,a34 <__umulsi3+0x14>
 a28:	00058713          	mv	a4,a1
 a2c:	00050593          	mv	a1,a0
 a30:	00070793          	mv	a5,a4
 a34:	02078663          	beqz	a5,a60 <__umulsi3+0x40>
 a38:	00000513          	li	a0,0
 a3c:	0100006f          	j	a4c <__umulsi3+0x2c>
 a40:	00159593          	slli	a1,a1,0x1
 a44:	0017d793          	srli	a5,a5,0x1
 a48:	00078a63          	beqz	a5,a5c <__umulsi3+0x3c>
 a4c:	0017f713          	andi	a4,a5,1
 a50:	fe0708e3          	beqz	a4,a40 <__umulsi3+0x20>
 a54:	00b50533          	add	a0,a0,a1
 a58:	fe9ff06f          	j	a40 <__umulsi3+0x20>
 a5c:	00008067          	ret
 a60:	00078513          	mv	a0,a5
 a64:	00008067          	ret

Disassembly of section .text.__mulsi3:

00000a68 <__mulsi3>:
 a68:	ff010113          	addi	sp,sp,-16
 a6c:	00112623          	sw	ra,12(sp)
 a70:	00054863          	bltz	a0,a80 <__mulsi3+0x18>
 a74:	0205c463          	bltz	a1,a9c <__mulsi3+0x34>
 a78:	fa9ff0ef          	jal	a20 <__umulsi3>
 a7c:	0140006f          	j	a90 <__mulsi3+0x28>
 a80:	40a00533          	neg	a0,a0
 a84:	0205c263          	bltz	a1,aa8 <__mulsi3+0x40>
 a88:	f99ff0ef          	jal	a20 <__umulsi3>
 a8c:	40a00533          	neg	a0,a0
 a90:	00c12083          	lw	ra,12(sp)
 a94:	01010113          	addi	sp,sp,16
 a98:	00008067          	ret
 a9c:	40b005b3          	neg	a1,a1
 aa0:	f81ff0ef          	jal	a20 <__umulsi3>
 aa4:	fe9ff06f          	j	a8c <__mulsi3+0x24>
 aa8:	40b005b3          	neg	a1,a1
 aac:	f75ff0ef          	jal	a20 <__umulsi3>
 ab0:	fe1ff06f          	j	a90 <__mulsi3+0x28>

Disassembly of section .text.memcpy:

00000ab4 <memcpy>:
 ab4:	00050313          	mv	t1,a0
 ab8:	00060e63          	beqz	a2,ad4 <memcpy+0x20>
 abc:	00058383          	lb	t2,0(a1)
 ac0:	00730023          	sb	t2,0(t1)
 ac4:	fff60613          	addi	a2,a2,-1
 ac8:	00130313          	addi	t1,t1,1
 acc:	00158593          	addi	a1,a1,1
 ad0:	fe0616e3          	bnez	a2,abc <memcpy+0x8>
 ad4:	00008067          	ret

Disassembly of section .text.memset:

00000ad8 <memset>:
 ad8:	00050313          	mv	t1,a0
 adc:	00060a63          	beqz	a2,af0 <memset+0x18>
 ae0:	00b30023          	sb	a1,0(t1)
 ae4:	fff60613          	addi	a2,a2,-1
 ae8:	00130313          	addi	t1,t1,1
 aec:	fe061ae3          	bnez	a2,ae0 <memset+0x8>
 af0:	00008067          	ret

Disassembly of section .text.strlen:

00000af4 <strlen>:
 af4:	00050793          	mv	a5,a0
 af8:	0007c703          	lbu	a4,0(a5)
 afc:	00178793          	addi	a5,a5,1
 b00:	fe071ce3          	bnez	a4,af8 <strlen+0x4>
 b04:	40a78533          	sub	a0,a5,a0
 b08:	fff50513          	addi	a0,a0,-1
 b0c:	00008067          	ret

Disassembly of section .rodata:

00000b10 <__rodata_start>:
 b10:	d685                	.insn	2, 0xd685
 b12:	78be                	.insn	2, 0x78be
 b14:	336d5557          	.insn	4, 0x336d5557
 b18:	447f fe52 d542 a806 	.insn	18, 0xbf4afdb20dfb8a800301a806d542fe52447f
 b20:	0301 8a80 0dfb fdb2 
 b28:	bf4a 
 b2a:	aff6                	.insn	2, 0xaff6
 b2c:	4941                	.insn	2, 0x4941
 b2e:	1bf5                	.insn	2, 0x1bf5
	...

