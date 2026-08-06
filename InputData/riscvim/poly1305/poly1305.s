Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	055000ef          	jal	85c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.print_hash:

00000018 <print_hash>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00912223          	sw	s1,4(sp)
  28:	00050413          	mv	s0,a0
  2c:	01050493          	addi	s1,a0,16
  30:	00044503          	lbu	a0,0(s0)
  34:	051000ef          	jal	884 <putchar_uart>
  38:	00140413          	addi	s0,s0,1
  3c:	fe941ae3          	bne	s0,s1,30 <print_hash+0x18>
  40:	00000513          	li	a0,0
  44:	041000ef          	jal	884 <putchar_uart>
  48:	00c12083          	lw	ra,12(sp)
  4c:	00812403          	lw	s0,8(sp)
  50:	00412483          	lw	s1,4(sp)
  54:	01010113          	addi	sp,sp,16
  58:	00008067          	ret

Disassembly of section .text.benchmark_main:

0000005c <benchmark_main>:
  5c:	dd010113          	addi	sp,sp,-560
  60:	22112623          	sw	ra,556(sp)
  64:	22812423          	sw	s0,552(sp)
  68:	22912223          	sw	s1,548(sp)
  6c:	20012823          	sw	zero,528(sp)
  70:	20012a23          	sw	zero,532(sp)
  74:	20012c23          	sw	zero,536(sp)
  78:	20012e23          	sw	zero,540(sp)
  7c:	0f000613          	li	a2,240
  80:	00000593          	li	a1,0
  84:	12010513          	addi	a0,sp,288
  88:	02d000ef          	jal	8b4 <memset>
  8c:	000017b7          	lui	a5,0x1
  90:	8ec78793          	addi	a5,a5,-1812 # 8ec <__rodata_start>
  94:	0007a883          	lw	a7,0(a5)
  98:	0047a803          	lw	a6,4(a5)
  9c:	0087a503          	lw	a0,8(a5)
  a0:	00c7a583          	lw	a1,12(a5)
  a4:	0107a603          	lw	a2,16(a5)
  a8:	0147a683          	lw	a3,20(a5)
  ac:	0187a703          	lw	a4,24(a5)
  b0:	01c7a783          	lw	a5,28(a5)
  b4:	01112023          	sw	a7,0(sp)
  b8:	01012223          	sw	a6,4(sp)
  bc:	00a12423          	sw	a0,8(sp)
  c0:	00b12623          	sw	a1,12(sp)
  c4:	00c12823          	sw	a2,16(sp)
  c8:	00d12a23          	sw	a3,20(sp)
  cc:	00e12c23          	sw	a4,24(sp)
  d0:	00f12e23          	sw	a5,28(sp)
  d4:	02010413          	addi	s0,sp,32
  d8:	12010493          	addi	s1,sp,288
  dc:	79c000ef          	jal	878 <getchar_uart>
  e0:	00a40023          	sb	a0,0(s0)
  e4:	00140413          	addi	s0,s0,1
  e8:	fe941ae3          	bne	s0,s1,dc <benchmark_main+0x80>
  ec:	00010593          	mv	a1,sp
  f0:	12010513          	addi	a0,sp,288
  f4:	408000ef          	jal	4fc <Poly1305_Init>
  f8:	02010513          	addi	a0,sp,32
  fc:	7d4000ef          	jal	8d0 <strlen>
 100:	00050613          	mv	a2,a0
 104:	02010593          	addi	a1,sp,32
 108:	12010513          	addi	a0,sp,288
 10c:	4b8000ef          	jal	5c4 <Poly1305_Update>
 110:	21010593          	addi	a1,sp,528
 114:	12010513          	addi	a0,sp,288
 118:	5a0000ef          	jal	6b8 <Poly1305_Final>
 11c:	21010513          	addi	a0,sp,528
 120:	ef9ff0ef          	jal	18 <print_hash>
 124:	00000513          	li	a0,0
 128:	22c12083          	lw	ra,556(sp)
 12c:	22812403          	lw	s0,552(sp)
 130:	22412483          	lw	s1,548(sp)
 134:	23010113          	addi	sp,sp,560
 138:	00008067          	ret

Disassembly of section .text.U8TOuint32_t:

0000013c <U8TOuint32_t>:
 13c:	00154783          	lbu	a5,1(a0)
 140:	00879793          	slli	a5,a5,0x8
 144:	00254703          	lbu	a4,2(a0)
 148:	01071713          	slli	a4,a4,0x10
 14c:	00e7e7b3          	or	a5,a5,a4
 150:	00054703          	lbu	a4,0(a0)
 154:	00e7e7b3          	or	a5,a5,a4
 158:	00354503          	lbu	a0,3(a0)
 15c:	01851513          	slli	a0,a0,0x18
 160:	00a7e533          	or	a0,a5,a0
 164:	00008067          	ret

Disassembly of section .text.poly1305_blocks:

00000168 <poly1305_blocks>:
 168:	fa010113          	addi	sp,sp,-96
 16c:	04112e23          	sw	ra,92(sp)
 170:	04812c23          	sw	s0,88(sp)
 174:	04912a23          	sw	s1,84(sp)
 178:	05212823          	sw	s2,80(sp)
 17c:	05412423          	sw	s4,72(sp)
 180:	05612023          	sw	s6,64(sp)
 184:	03712e23          	sw	s7,60(sp)
 188:	03812c23          	sw	s8,56(sp)
 18c:	03912a23          	sw	s9,52(sp)
 190:	03a12823          	sw	s10,48(sp)
 194:	03b12623          	sw	s11,44(sp)
 198:	00a12e23          	sw	a0,28(sp)
 19c:	00d12a23          	sw	a3,20(sp)
 1a0:	01452a03          	lw	s4,20(a0)
 1a4:	01852b83          	lw	s7,24(a0)
 1a8:	01c52c83          	lw	s9,28(a0)
 1ac:	02052703          	lw	a4,32(a0)
 1b0:	00e12823          	sw	a4,16(sp)
 1b4:	002bdd13          	srli	s10,s7,0x2
 1b8:	017d0d33          	add	s10,s10,s7
 1bc:	002cdc13          	srli	s8,s9,0x2
 1c0:	019c0c33          	add	s8,s8,s9
 1c4:	00275b13          	srli	s6,a4,0x2
 1c8:	00eb0b33          	add	s6,s6,a4
 1cc:	00052d83          	lw	s11,0(a0)
 1d0:	00452903          	lw	s2,4(a0)
 1d4:	00852483          	lw	s1,8(a0)
 1d8:	00c52403          	lw	s0,12(a0)
 1dc:	01052783          	lw	a5,16(a0)
 1e0:	00f12623          	sw	a5,12(sp)
 1e4:	00f00793          	li	a5,15
 1e8:	2cc7f263          	bgeu	a5,a2,4ac <poly1305_blocks+0x344>
 1ec:	05312623          	sw	s3,76(sp)
 1f0:	05512223          	sw	s5,68(sp)
 1f4:	00058a93          	mv	s5,a1
 1f8:	ff060613          	addi	a2,a2,-16
 1fc:	ff067613          	andi	a2,a2,-16
 200:	01060613          	addi	a2,a2,16
 204:	00c587b3          	add	a5,a1,a2
 208:	00f12c23          	sw	a5,24(sp)
 20c:	000a8513          	mv	a0,s5
 210:	f2dff0ef          	jal	13c <U8TOuint32_t>
 214:	01b509b3          	add	s3,a0,s11
 218:	004a8513          	addi	a0,s5,4
 21c:	f21ff0ef          	jal	13c <U8TOuint32_t>
 220:	01b9bdb3          	sltu	s11,s3,s11
 224:	00ad8533          	add	a0,s11,a0
 228:	01b53db3          	sltu	s11,a0,s11
 22c:	01250933          	add	s2,a0,s2
 230:	00a93533          	sltu	a0,s2,a0
 234:	01b50db3          	add	s11,a0,s11
 238:	008a8513          	addi	a0,s5,8
 23c:	f01ff0ef          	jal	13c <U8TOuint32_t>
 240:	00ad8533          	add	a0,s11,a0
 244:	01b53db3          	sltu	s11,a0,s11
 248:	009504b3          	add	s1,a0,s1
 24c:	00a4b533          	sltu	a0,s1,a0
 250:	01b50db3          	add	s11,a0,s11
 254:	00ca8513          	addi	a0,s5,12
 258:	ee5ff0ef          	jal	13c <U8TOuint32_t>
 25c:	00ad8533          	add	a0,s11,a0
 260:	01b53db3          	sltu	s11,a0,s11
 264:	00850433          	add	s0,a0,s0
 268:	00a43733          	sltu	a4,s0,a0
 26c:	01b70733          	add	a4,a4,s11
 270:	01412783          	lw	a5,20(sp)
 274:	00e78733          	add	a4,a5,a4
 278:	00c12783          	lw	a5,12(sp)
 27c:	00f70733          	add	a4,a4,a5
 280:	033a07b3          	mul	a5,s4,s3
 284:	033a35b3          	mulhu	a1,s4,s3
 288:	032b06b3          	mul	a3,s6,s2
 28c:	032b3533          	mulhu	a0,s6,s2
 290:	00d786b3          	add	a3,a5,a3
 294:	00f6b633          	sltu	a2,a3,a5
 298:	00a587b3          	add	a5,a1,a0
 29c:	00f60633          	add	a2,a2,a5
 2a0:	029c07b3          	mul	a5,s8,s1
 2a4:	029c35b3          	mulhu	a1,s8,s1
 2a8:	00f687b3          	add	a5,a3,a5
 2ac:	00d7b6b3          	sltu	a3,a5,a3
 2b0:	00b60633          	add	a2,a2,a1
 2b4:	00c686b3          	add	a3,a3,a2
 2b8:	028d05b3          	mul	a1,s10,s0
 2bc:	028d3633          	mulhu	a2,s10,s0
 2c0:	00b785b3          	add	a1,a5,a1
 2c4:	00f5b7b3          	sltu	a5,a1,a5
 2c8:	00c686b3          	add	a3,a3,a2
 2cc:	00d787b3          	add	a5,a5,a3
 2d0:	033c8633          	mul	a2,s9,s3
 2d4:	033cb833          	mulhu	a6,s9,s3
 2d8:	032b86b3          	mul	a3,s7,s2
 2dc:	032bb8b3          	mulhu	a7,s7,s2
 2e0:	00d606b3          	add	a3,a2,a3
 2e4:	00c6b533          	sltu	a0,a3,a2
 2e8:	01180633          	add	a2,a6,a7
 2ec:	00c50533          	add	a0,a0,a2
 2f0:	029a0633          	mul	a2,s4,s1
 2f4:	029a3833          	mulhu	a6,s4,s1
 2f8:	00c68633          	add	a2,a3,a2
 2fc:	00d636b3          	sltu	a3,a2,a3
 300:	01050533          	add	a0,a0,a6
 304:	00a686b3          	add	a3,a3,a0
 308:	028b08b3          	mul	a7,s6,s0
 30c:	028b3533          	mulhu	a0,s6,s0
 310:	011608b3          	add	a7,a2,a7
 314:	00c8b633          	sltu	a2,a7,a2
 318:	00a686b3          	add	a3,a3,a0
 31c:	00d60633          	add	a2,a2,a3
 320:	02ec0333          	mul	t1,s8,a4
 324:	00688333          	add	t1,a7,t1
 328:	011338b3          	sltu	a7,t1,a7
 32c:	00c888b3          	add	a7,a7,a2
 330:	01012683          	lw	a3,16(sp)
 334:	03368633          	mul	a2,a3,s3
 338:	0336b833          	mulhu	a6,a3,s3
 33c:	032c86b3          	mul	a3,s9,s2
 340:	032cbe33          	mulhu	t3,s9,s2
 344:	00d606b3          	add	a3,a2,a3
 348:	00c6b533          	sltu	a0,a3,a2
 34c:	01c80633          	add	a2,a6,t3
 350:	00c50533          	add	a0,a0,a2
 354:	029b8633          	mul	a2,s7,s1
 358:	029bb833          	mulhu	a6,s7,s1
 35c:	00c68633          	add	a2,a3,a2
 360:	00d636b3          	sltu	a3,a2,a3
 364:	01050533          	add	a0,a0,a6
 368:	00a686b3          	add	a3,a3,a0
 36c:	028a0533          	mul	a0,s4,s0
 370:	028a3833          	mulhu	a6,s4,s0
 374:	00a60533          	add	a0,a2,a0
 378:	00c53633          	sltu	a2,a0,a2
 37c:	010686b3          	add	a3,a3,a6
 380:	00d60633          	add	a2,a2,a3
 384:	02eb0833          	mul	a6,s6,a4
 388:	01050833          	add	a6,a0,a6
 38c:	00a83533          	sltu	a0,a6,a0
 390:	00c50533          	add	a0,a0,a2
 394:	02ea0633          	mul	a2,s4,a4
 398:	033b8e33          	mul	t3,s7,s3
 39c:	033bb9b3          	mulhu	s3,s7,s3
 3a0:	032a06b3          	mul	a3,s4,s2
 3a4:	032a3933          	mulhu	s2,s4,s2
 3a8:	00de06b3          	add	a3,t3,a3
 3ac:	01c6be33          	sltu	t3,a3,t3
 3b0:	012989b3          	add	s3,s3,s2
 3b4:	013e0eb3          	add	t4,t3,s3
 3b8:	029b0e33          	mul	t3,s6,s1
 3bc:	029b34b3          	mulhu	s1,s6,s1
 3c0:	01c68e33          	add	t3,a3,t3
 3c4:	00de36b3          	sltu	a3,t3,a3
 3c8:	009e8eb3          	add	t4,t4,s1
 3cc:	01d686b3          	add	a3,a3,t4
 3d0:	028c0eb3          	mul	t4,s8,s0
 3d4:	028c3433          	mulhu	s0,s8,s0
 3d8:	01de0eb3          	add	t4,t3,t4
 3dc:	01cebe33          	sltu	t3,t4,t3
 3e0:	008686b3          	add	a3,a3,s0
 3e4:	00de0e33          	add	t3,t3,a3
 3e8:	00fe87b3          	add	a5,t4,a5
 3ec:	01d7beb3          	sltu	t4,a5,t4
 3f0:	01ce8eb3          	add	t4,t4,t3
 3f4:	02ed0733          	mul	a4,s10,a4
 3f8:	00e78733          	add	a4,a5,a4
 3fc:	00f737b3          	sltu	a5,a4,a5
 400:	01d787b3          	add	a5,a5,t4
 404:	00678333          	add	t1,a5,t1
 408:	00f337b3          	sltu	a5,t1,a5
 40c:	011787b3          	add	a5,a5,a7
 410:	01078833          	add	a6,a5,a6
 414:	00f837b3          	sltu	a5,a6,a5
 418:	00a787b3          	add	a5,a5,a0
 41c:	00f60633          	add	a2,a2,a5
 420:	00265793          	srli	a5,a2,0x2
 424:	ffc67693          	andi	a3,a2,-4
 428:	00d787b3          	add	a5,a5,a3
 42c:	00367613          	andi	a2,a2,3
 430:	00f58db3          	add	s11,a1,a5
 434:	01b7c6b3          	xor	a3,a5,s11
 438:	00f5c5b3          	xor	a1,a1,a5
 43c:	00b6e6b3          	or	a3,a3,a1
 440:	01b6c6b3          	xor	a3,a3,s11
 444:	01f6d693          	srli	a3,a3,0x1f
 448:	00d70933          	add	s2,a4,a3
 44c:	0126c7b3          	xor	a5,a3,s2
 450:	00d74733          	xor	a4,a4,a3
 454:	00e7e733          	or	a4,a5,a4
 458:	01274733          	xor	a4,a4,s2
 45c:	01f75713          	srli	a4,a4,0x1f
 460:	00e304b3          	add	s1,t1,a4
 464:	009747b3          	xor	a5,a4,s1
 468:	00e34333          	xor	t1,t1,a4
 46c:	0067e7b3          	or	a5,a5,t1
 470:	0097c7b3          	xor	a5,a5,s1
 474:	01f7d793          	srli	a5,a5,0x1f
 478:	00f80433          	add	s0,a6,a5
 47c:	0087c733          	xor	a4,a5,s0
 480:	00f84833          	xor	a6,a6,a5
 484:	010767b3          	or	a5,a4,a6
 488:	0087c7b3          	xor	a5,a5,s0
 48c:	01f7d793          	srli	a5,a5,0x1f
 490:	00c787b3          	add	a5,a5,a2
 494:	00f12623          	sw	a5,12(sp)
 498:	010a8a93          	addi	s5,s5,16
 49c:	01812783          	lw	a5,24(sp)
 4a0:	d6fa96e3          	bne	s5,a5,20c <poly1305_blocks+0xa4>
 4a4:	04c12983          	lw	s3,76(sp)
 4a8:	04412a83          	lw	s5,68(sp)
 4ac:	01c12783          	lw	a5,28(sp)
 4b0:	01b7a023          	sw	s11,0(a5)
 4b4:	0127a223          	sw	s2,4(a5)
 4b8:	0097a423          	sw	s1,8(a5)
 4bc:	0087a623          	sw	s0,12(a5)
 4c0:	00c12703          	lw	a4,12(sp)
 4c4:	00e7a823          	sw	a4,16(a5)
 4c8:	05c12083          	lw	ra,92(sp)
 4cc:	05812403          	lw	s0,88(sp)
 4d0:	05412483          	lw	s1,84(sp)
 4d4:	05012903          	lw	s2,80(sp)
 4d8:	04812a03          	lw	s4,72(sp)
 4dc:	04012b03          	lw	s6,64(sp)
 4e0:	03c12b83          	lw	s7,60(sp)
 4e4:	03812c03          	lw	s8,56(sp)
 4e8:	03412c83          	lw	s9,52(sp)
 4ec:	03012d03          	lw	s10,48(sp)
 4f0:	02c12d83          	lw	s11,44(sp)
 4f4:	06010113          	addi	sp,sp,96
 4f8:	00008067          	ret

Disassembly of section .text.Poly1305_Init:

000004fc <Poly1305_Init>:
 4fc:	ff010113          	addi	sp,sp,-16
 500:	00112623          	sw	ra,12(sp)
 504:	00812423          	sw	s0,8(sp)
 508:	00912223          	sw	s1,4(sp)
 50c:	01212023          	sw	s2,0(sp)
 510:	00050413          	mv	s0,a0
 514:	00058493          	mv	s1,a1
 518:	01058513          	addi	a0,a1,16
 51c:	c21ff0ef          	jal	13c <U8TOuint32_t>
 520:	0ca42023          	sw	a0,192(s0)
 524:	01448513          	addi	a0,s1,20
 528:	c15ff0ef          	jal	13c <U8TOuint32_t>
 52c:	0ca42223          	sw	a0,196(s0)
 530:	01848513          	addi	a0,s1,24
 534:	c09ff0ef          	jal	13c <U8TOuint32_t>
 538:	0ca42423          	sw	a0,200(s0)
 53c:	01c48513          	addi	a0,s1,28
 540:	bfdff0ef          	jal	13c <U8TOuint32_t>
 544:	0ca42623          	sw	a0,204(s0)
 548:	00042023          	sw	zero,0(s0)
 54c:	00042223          	sw	zero,4(s0)
 550:	00042423          	sw	zero,8(s0)
 554:	00042623          	sw	zero,12(s0)
 558:	00042823          	sw	zero,16(s0)
 55c:	00048513          	mv	a0,s1
 560:	bddff0ef          	jal	13c <U8TOuint32_t>
 564:	00451513          	slli	a0,a0,0x4
 568:	00455513          	srli	a0,a0,0x4
 56c:	00a42a23          	sw	a0,20(s0)
 570:	00448513          	addi	a0,s1,4
 574:	bc9ff0ef          	jal	13c <U8TOuint32_t>
 578:	10000937          	lui	s2,0x10000
 57c:	ffc90913          	addi	s2,s2,-4 # ffffffc <__bram_size+0xff9fffc>
 580:	01257533          	and	a0,a0,s2
 584:	00a42c23          	sw	a0,24(s0)
 588:	00848513          	addi	a0,s1,8
 58c:	bb1ff0ef          	jal	13c <U8TOuint32_t>
 590:	01257533          	and	a0,a0,s2
 594:	00a42e23          	sw	a0,28(s0)
 598:	00c48513          	addi	a0,s1,12
 59c:	ba1ff0ef          	jal	13c <U8TOuint32_t>
 5a0:	01257533          	and	a0,a0,s2
 5a4:	02a42023          	sw	a0,32(s0)
 5a8:	0e042023          	sw	zero,224(s0)
 5ac:	00c12083          	lw	ra,12(sp)
 5b0:	00812403          	lw	s0,8(sp)
 5b4:	00412483          	lw	s1,4(sp)
 5b8:	00012903          	lw	s2,0(sp)
 5bc:	01010113          	addi	sp,sp,16
 5c0:	00008067          	ret

Disassembly of section .text.Poly1305_Update:

000005c4 <Poly1305_Update>:
 5c4:	fe010113          	addi	sp,sp,-32
 5c8:	00112e23          	sw	ra,28(sp)
 5cc:	00812c23          	sw	s0,24(sp)
 5d0:	00912a23          	sw	s1,20(sp)
 5d4:	01212823          	sw	s2,16(sp)
 5d8:	01312623          	sw	s3,12(sp)
 5dc:	00050913          	mv	s2,a0
 5e0:	00058993          	mv	s3,a1
 5e4:	00060413          	mv	s0,a2
 5e8:	0e052483          	lw	s1,224(a0)
 5ec:	04048863          	beqz	s1,63c <Poly1305_Update+0x78>
 5f0:	01412423          	sw	s4,8(sp)
 5f4:	01000a13          	li	s4,16
 5f8:	409a0a33          	sub	s4,s4,s1
 5fc:	07466a63          	bltu	a2,s4,670 <Poly1305_Update+0xac>
 600:	01512223          	sw	s5,4(sp)
 604:	0d050a93          	addi	s5,a0,208
 608:	000a0613          	mv	a2,s4
 60c:	009a8533          	add	a0,s5,s1
 610:	280000ef          	jal	890 <memcpy>
 614:	00100693          	li	a3,1
 618:	01000613          	li	a2,16
 61c:	000a8593          	mv	a1,s5
 620:	00090513          	mv	a0,s2
 624:	b45ff0ef          	jal	168 <poly1305_blocks>
 628:	014989b3          	add	s3,s3,s4
 62c:	ff040413          	addi	s0,s0,-16
 630:	00848433          	add	s0,s1,s0
 634:	00812a03          	lw	s4,8(sp)
 638:	00412a83          	lw	s5,4(sp)
 63c:	00f47493          	andi	s1,s0,15
 640:	ff047413          	andi	s0,s0,-16
 644:	00f00793          	li	a5,15
 648:	0487e063          	bltu	a5,s0,688 <Poly1305_Update+0xc4>
 64c:	04049c63          	bnez	s1,6a4 <Poly1305_Update+0xe0>
 650:	0e992023          	sw	s1,224(s2)
 654:	01c12083          	lw	ra,28(sp)
 658:	01812403          	lw	s0,24(sp)
 65c:	01412483          	lw	s1,20(sp)
 660:	01012903          	lw	s2,16(sp)
 664:	00c12983          	lw	s3,12(sp)
 668:	02010113          	addi	sp,sp,32
 66c:	00008067          	ret
 670:	0d050513          	addi	a0,a0,208
 674:	00950533          	add	a0,a0,s1
 678:	218000ef          	jal	890 <memcpy>
 67c:	008484b3          	add	s1,s1,s0
 680:	00812a03          	lw	s4,8(sp)
 684:	fcdff06f          	j	650 <Poly1305_Update+0x8c>
 688:	00100693          	li	a3,1
 68c:	00040613          	mv	a2,s0
 690:	00098593          	mv	a1,s3
 694:	00090513          	mv	a0,s2
 698:	ad1ff0ef          	jal	168 <poly1305_blocks>
 69c:	008989b3          	add	s3,s3,s0
 6a0:	fadff06f          	j	64c <Poly1305_Update+0x88>
 6a4:	00048613          	mv	a2,s1
 6a8:	00098593          	mv	a1,s3
 6ac:	0d090513          	addi	a0,s2,208
 6b0:	1e0000ef          	jal	890 <memcpy>
 6b4:	f9dff06f          	j	650 <Poly1305_Update+0x8c>

Disassembly of section .text.Poly1305_Final:

000006b8 <Poly1305_Final>:
 6b8:	ff010113          	addi	sp,sp,-16
 6bc:	00112623          	sw	ra,12(sp)
 6c0:	00812423          	sw	s0,8(sp)
 6c4:	00912223          	sw	s1,4(sp)
 6c8:	00050493          	mv	s1,a0
 6cc:	00058413          	mv	s0,a1
 6d0:	0e052783          	lw	a5,224(a0)
 6d4:	04078463          	beqz	a5,71c <Poly1305_Final+0x64>
 6d8:	00f50733          	add	a4,a0,a5
 6dc:	00100693          	li	a3,1
 6e0:	0cd70823          	sb	a3,208(a4)
 6e4:	00178713          	addi	a4,a5,1
 6e8:	00f00693          	li	a3,15
 6ec:	00e6ee63          	bltu	a3,a4,708 <Poly1305_Final+0x50>
 6f0:	0d178793          	addi	a5,a5,209
 6f4:	00f507b3          	add	a5,a0,a5
 6f8:	0e050713          	addi	a4,a0,224
 6fc:	00078023          	sb	zero,0(a5)
 700:	00178793          	addi	a5,a5,1
 704:	fee79ce3          	bne	a5,a4,6fc <Poly1305_Final+0x44>
 708:	00000693          	li	a3,0
 70c:	01000613          	li	a2,16
 710:	0d048593          	addi	a1,s1,208
 714:	00048513          	mv	a0,s1
 718:	a51ff0ef          	jal	168 <poly1305_blocks>
 71c:	0004ae03          	lw	t3,0(s1)
 720:	0044a303          	lw	t1,4(s1)
 724:	0084a503          	lw	a0,8(s1)
 728:	00c4a883          	lw	a7,12(s1)
 72c:	005e0713          	addi	a4,t3,5
 730:	01c73633          	sltu	a2,a4,t3
 734:	00c30633          	add	a2,t1,a2
 738:	006635b3          	sltu	a1,a2,t1
 73c:	00b505b3          	add	a1,a0,a1
 740:	00a5b6b3          	sltu	a3,a1,a0
 744:	00d886b3          	add	a3,a7,a3
 748:	0116b833          	sltu	a6,a3,a7
 74c:	0104a783          	lw	a5,16(s1)
 750:	010787b3          	add	a5,a5,a6
 754:	0027d793          	srli	a5,a5,0x2
 758:	40f00833          	neg	a6,a5
 75c:	fff78793          	addi	a5,a5,-1
 760:	00fe7e33          	and	t3,t3,a5
 764:	01077733          	and	a4,a4,a6
 768:	01c76733          	or	a4,a4,t3
 76c:	00f37e33          	and	t3,t1,a5
 770:	00f57333          	and	t1,a0,a5
 774:	00f8f8b3          	and	a7,a7,a5
 778:	0c04a503          	lw	a0,192(s1)
 77c:	00a70533          	add	a0,a4,a0
 780:	00e53733          	sltu	a4,a0,a4
 784:	01067633          	and	a2,a2,a6
 788:	01c66633          	or	a2,a2,t3
 78c:	0c44a783          	lw	a5,196(s1)
 790:	00f607b3          	add	a5,a2,a5
 794:	00c7b633          	sltu	a2,a5,a2
 798:	00e78733          	add	a4,a5,a4
 79c:	00f737b3          	sltu	a5,a4,a5
 7a0:	00c787b3          	add	a5,a5,a2
 7a4:	0105f5b3          	and	a1,a1,a6
 7a8:	0065e5b3          	or	a1,a1,t1
 7ac:	0c84a603          	lw	a2,200(s1)
 7b0:	00c58633          	add	a2,a1,a2
 7b4:	00b635b3          	sltu	a1,a2,a1
 7b8:	00f607b3          	add	a5,a2,a5
 7bc:	00c7b633          	sltu	a2,a5,a2
 7c0:	00b60633          	add	a2,a2,a1
 7c4:	0106f6b3          	and	a3,a3,a6
 7c8:	0116e6b3          	or	a3,a3,a7
 7cc:	0cc4a583          	lw	a1,204(s1)
 7d0:	00b686b3          	add	a3,a3,a1
 7d4:	00c686b3          	add	a3,a3,a2
 7d8:	00a40023          	sb	a0,0(s0)
 7dc:	00855613          	srli	a2,a0,0x8
 7e0:	00c400a3          	sb	a2,1(s0)
 7e4:	01055613          	srli	a2,a0,0x10
 7e8:	00c40123          	sb	a2,2(s0)
 7ec:	01855513          	srli	a0,a0,0x18
 7f0:	00a401a3          	sb	a0,3(s0)
 7f4:	00e40223          	sb	a4,4(s0)
 7f8:	00875613          	srli	a2,a4,0x8
 7fc:	00c402a3          	sb	a2,5(s0)
 800:	01075613          	srli	a2,a4,0x10
 804:	00c40323          	sb	a2,6(s0)
 808:	01875713          	srli	a4,a4,0x18
 80c:	00e403a3          	sb	a4,7(s0)
 810:	00f40423          	sb	a5,8(s0)
 814:	0087d713          	srli	a4,a5,0x8
 818:	00e404a3          	sb	a4,9(s0)
 81c:	0107d713          	srli	a4,a5,0x10
 820:	00e40523          	sb	a4,10(s0)
 824:	0187d793          	srli	a5,a5,0x18
 828:	00f405a3          	sb	a5,11(s0)
 82c:	00d40623          	sb	a3,12(s0)
 830:	0086d793          	srli	a5,a3,0x8
 834:	00f406a3          	sb	a5,13(s0)
 838:	0106d793          	srli	a5,a3,0x10
 83c:	00f40723          	sb	a5,14(s0)
 840:	0186d693          	srli	a3,a3,0x18
 844:	00d407a3          	sb	a3,15(s0)
 848:	00c12083          	lw	ra,12(sp)
 84c:	00812403          	lw	s0,8(sp)
 850:	00412483          	lw	s1,4(sp)
 854:	01010113          	addi	sp,sp,16
 858:	00008067          	ret

Disassembly of section .text.main:

0000085c <main>:
 85c:	ff010113          	addi	sp,sp,-16
 860:	00112623          	sw	ra,12(sp)
 864:	ff8ff0ef          	jal	5c <benchmark_main>
 868:	00000513          	li	a0,0
 86c:	00c12083          	lw	ra,12(sp)
 870:	01010113          	addi	sp,sp,16
 874:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000878 <getchar_uart>:
 878:	400007b7          	lui	a5,0x40000
 87c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 880:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000884 <putchar_uart>:
 884:	400007b7          	lui	a5,0x40000
 888:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 88c:	00008067          	ret

Disassembly of section .text.memcpy:

00000890 <memcpy>:
 890:	00050313          	mv	t1,a0
 894:	00060e63          	beqz	a2,8b0 <memcpy+0x20>
 898:	00058383          	lb	t2,0(a1)
 89c:	00730023          	sb	t2,0(t1)
 8a0:	fff60613          	addi	a2,a2,-1
 8a4:	00130313          	addi	t1,t1,1
 8a8:	00158593          	addi	a1,a1,1
 8ac:	fe0616e3          	bnez	a2,898 <memcpy+0x8>
 8b0:	00008067          	ret

Disassembly of section .text.memset:

000008b4 <memset>:
 8b4:	00050313          	mv	t1,a0
 8b8:	00060a63          	beqz	a2,8cc <memset+0x18>
 8bc:	00b30023          	sb	a1,0(t1)
 8c0:	fff60613          	addi	a2,a2,-1
 8c4:	00130313          	addi	t1,t1,1
 8c8:	fe061ae3          	bnez	a2,8bc <memset+0x8>
 8cc:	00008067          	ret

Disassembly of section .text.strlen:

000008d0 <strlen>:
 8d0:	00050793          	mv	a5,a0
 8d4:	0007c703          	lbu	a4,0(a5)
 8d8:	00178793          	addi	a5,a5,1
 8dc:	fe071ce3          	bnez	a4,8d4 <strlen+0x4>
 8e0:	40a78533          	sub	a0,a5,a0
 8e4:	fff50513          	addi	a0,a0,-1
 8e8:	00008067          	ret

Disassembly of section .rodata:

000008ec <__rodata_start>:
 8ec:	d685                	.insn	2, 0xd685
 8ee:	78be                	.insn	2, 0x78be
 8f0:	336d5557          	.insn	4, 0x336d5557
 8f4:	447f fe52 d542 a806 	.insn	18, 0xbf4afdb20dfb8a800301a806d542fe52447f
 8fc:	0301 8a80 0dfb fdb2 
 904:	bf4a 
 906:	aff6                	.insn	2, 0xaff6
 908:	4941                	.insn	2, 0x4941
 90a:	1bf5                	.insn	2, 0x1bf5
	...

