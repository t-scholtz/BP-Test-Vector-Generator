Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	009000ef          	jal	810 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.accel_sample:

00000018 <accel_sample>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00050793          	mv	a5,a0
  28:	00058413          	mv	s0,a1
  2c:	00451513          	slli	a0,a0,0x4
  30:	00f50533          	add	a0,a0,a5
  34:	05500693          	li	a3,85
  38:	02d57533          	remu	a0,a0,a3
  3c:	00a58023          	sb	a0,0(a1)
  40:	00379713          	slli	a4,a5,0x3
  44:	00f70733          	add	a4,a4,a5
  48:	00571713          	slli	a4,a4,0x5
  4c:	00f70733          	add	a4,a4,a5
  50:	02d77733          	remu	a4,a4,a3
  54:	00e580a3          	sb	a4,1(a1)
  58:	00001737          	lui	a4,0x1
  5c:	33170713          	addi	a4,a4,817 # 1331 <__rodata_end+0xad1>
  60:	02e787b3          	mul	a5,a5,a4
  64:	02d7f7b3          	remu	a5,a5,a3
  68:	00f58123          	sb	a5,2(a1)
  6c:	7cc000ef          	jal	838 <putchar_uart>
  70:	00140503          	lb	a0,1(s0)
  74:	7c4000ef          	jal	838 <putchar_uart>
  78:	00240503          	lb	a0,2(s0)
  7c:	7bc000ef          	jal	838 <putchar_uart>
  80:	00c12083          	lw	ra,12(sp)
  84:	00812403          	lw	s0,8(sp)
  88:	01010113          	addi	sp,sp,16
  8c:	00008067          	ret

Disassembly of section .text.acquire_window:

00000090 <acquire_window>:
  90:	fe010113          	addi	sp,sp,-32
  94:	00112e23          	sw	ra,28(sp)
  98:	00812c23          	sw	s0,24(sp)
  9c:	00912a23          	sw	s1,20(sp)
  a0:	00050413          	mv	s0,a0
  a4:	00058493          	mv	s1,a1
  a8:	00011623          	sh	zero,12(sp)
  ac:	00010723          	sb	zero,14(sp)
  b0:	00650693          	addi	a3,a0,6
  b4:	00050793          	mv	a5,a0
  b8:	00078713          	mv	a4,a5
  bc:	00178793          	addi	a5,a5,1
  c0:	00070023          	sb	zero,0(a4)
  c4:	fed79ae3          	bne	a5,a3,b8 <acquire_window+0x28>
  c8:	00c10593          	addi	a1,sp,12
  cc:	0004d503          	lhu	a0,0(s1)
  d0:	f49ff0ef          	jal	18 <accel_sample>
  d4:	0004a783          	lw	a5,0(s1)
  d8:	00178793          	addi	a5,a5,1
  dc:	00f4a023          	sw	a5,0(s1)
  e0:	00c14783          	lbu	a5,12(sp)
  e4:	00f40023          	sb	a5,0(s0)
  e8:	00d14783          	lbu	a5,13(sp)
  ec:	00f400a3          	sb	a5,1(s0)
  f0:	00e14783          	lbu	a5,14(sp)
  f4:	00f40123          	sb	a5,2(s0)
  f8:	00c10593          	addi	a1,sp,12
  fc:	0004d503          	lhu	a0,0(s1)
 100:	f19ff0ef          	jal	18 <accel_sample>
 104:	0004a783          	lw	a5,0(s1)
 108:	00178793          	addi	a5,a5,1
 10c:	00f4a023          	sw	a5,0(s1)
 110:	00c14783          	lbu	a5,12(sp)
 114:	00f401a3          	sb	a5,3(s0)
 118:	00d14783          	lbu	a5,13(sp)
 11c:	00f40223          	sb	a5,4(s0)
 120:	00e14783          	lbu	a5,14(sp)
 124:	00f402a3          	sb	a5,5(s0)
 128:	01c12083          	lw	ra,28(sp)
 12c:	01812403          	lw	s0,24(sp)
 130:	01412483          	lw	s1,20(sp)
 134:	02010113          	addi	sp,sp,32
 138:	00008067          	ret

Disassembly of section .text.transform:

0000013c <transform>:
 13c:	ff010113          	addi	sp,sp,-16
 140:	00112623          	sw	ra,12(sp)
 144:	00812423          	sw	s0,8(sp)
 148:	00050413          	mv	s0,a0
 14c:	07400513          	li	a0,116
 150:	6e8000ef          	jal	838 <putchar_uart>
 154:	00040793          	mv	a5,s0
 158:	00640413          	addi	s0,s0,6
 15c:	00900513          	li	a0,9
 160:	00a00593          	li	a1,10
 164:	03c0006f          	j	1a0 <transform+0x64>
 168:	00000693          	li	a3,0
 16c:	00d70023          	sb	a3,0(a4)
 170:	00170603          	lb	a2,1(a4)
 174:	00c5a6b3          	slt	a3,a1,a2
 178:	40d006b3          	neg	a3,a3
 17c:	00d67633          	and	a2,a2,a3
 180:	00c700a3          	sb	a2,1(a4)
 184:	00270683          	lb	a3,2(a4)
 188:	00d5a633          	slt	a2,a1,a3
 18c:	40c00633          	neg	a2,a2
 190:	00c6f6b3          	and	a3,a3,a2
 194:	00d70123          	sb	a3,2(a4)
 198:	00378793          	addi	a5,a5,3
 19c:	04878663          	beq	a5,s0,1e8 <transform+0xac>
 1a0:	00078713          	mv	a4,a5
 1a4:	00078683          	lb	a3,0(a5)
 1a8:	fcd550e3          	bge	a0,a3,168 <transform+0x2c>
 1ac:	00178603          	lb	a2,1(a5)
 1b0:	02c55263          	bge	a0,a2,1d4 <transform+0x98>
 1b4:	00278803          	lb	a6,2(a5)
 1b8:	00900613          	li	a2,9
 1bc:	fd064ee3          	blt	a2,a6,198 <transform+0x5c>
 1c0:	00a00613          	li	a2,10
 1c4:	00d62633          	slt	a2,a2,a3
 1c8:	40c00633          	neg	a2,a2
 1cc:	00c6f6b3          	and	a3,a3,a2
 1d0:	f9dff06f          	j	16c <transform+0x30>
 1d4:	00a00813          	li	a6,10
 1d8:	00000613          	li	a2,0
 1dc:	fad842e3          	blt	a6,a3,180 <transform+0x44>
 1e0:	00000693          	li	a3,0
 1e4:	f89ff06f          	j	16c <transform+0x30>
 1e8:	00c12083          	lw	ra,12(sp)
 1ec:	00812403          	lw	s0,8(sp)
 1f0:	01010113          	addi	sp,sp,16
 1f4:	00008067          	ret

Disassembly of section .text.featurize:

000001f8 <featurize>:
 1f8:	0005c703          	lbu	a4,0(a1)
 1fc:	0035c783          	lbu	a5,3(a1)
 200:	00f70733          	add	a4,a4,a5
 204:	01871713          	slli	a4,a4,0x18
 208:	41875713          	srai	a4,a4,0x18
 20c:	40275713          	srai	a4,a4,0x2
 210:	0015c883          	lbu	a7,1(a1)
 214:	0045c783          	lbu	a5,4(a1)
 218:	00f888b3          	add	a7,a7,a5
 21c:	01889893          	slli	a7,a7,0x18
 220:	4188d893          	srai	a7,a7,0x18
 224:	4028d893          	srai	a7,a7,0x2
 228:	0025c803          	lbu	a6,2(a1)
 22c:	0055c783          	lbu	a5,5(a1)
 230:	00f80833          	add	a6,a6,a5
 234:	01881813          	slli	a6,a6,0x18
 238:	41885813          	srai	a6,a6,0x18
 23c:	40285813          	srai	a6,a6,0x2
 240:	00058e13          	mv	t3,a1
 244:	00658593          	addi	a1,a1,6
 248:	00000693          	li	a3,0
 24c:	00000613          	li	a2,0
 250:	00000793          	li	a5,0
 254:	0380006f          	j	28c <featurize+0x94>
 258:	40670333          	sub	t1,a4,t1
 25c:	0ff37313          	zext.b	t1,t1
 260:	0440006f          	j	2a4 <featurize+0xac>
 264:	40688333          	sub	t1,a7,t1
 268:	0ff37313          	zext.b	t1,t1
 26c:	0580006f          	j	2c4 <featurize+0xcc>
 270:	40680333          	sub	t1,a6,t1
 274:	0ff37313          	zext.b	t1,t1
 278:	006686b3          	add	a3,a3,t1
 27c:	01869693          	slli	a3,a3,0x18
 280:	4186d693          	srai	a3,a3,0x18
 284:	003e0e13          	addi	t3,t3,3
 288:	07c58063          	beq	a1,t3,2e8 <featurize+0xf0>
 28c:	0ff7f793          	zext.b	a5,a5
 290:	000e0e93          	mv	t4,t3
 294:	000e0303          	lb	t1,0(t3)
 298:	fc6750e3          	bge	a4,t1,258 <featurize+0x60>
 29c:	40e30333          	sub	t1,t1,a4
 2a0:	0ff37313          	zext.b	t1,t1
 2a4:	006787b3          	add	a5,a5,t1
 2a8:	01879793          	slli	a5,a5,0x18
 2ac:	4187d793          	srai	a5,a5,0x18
 2b0:	0ff67613          	zext.b	a2,a2
 2b4:	001e8303          	lb	t1,1(t4)
 2b8:	fa68d6e3          	bge	a7,t1,264 <featurize+0x6c>
 2bc:	41130333          	sub	t1,t1,a7
 2c0:	0ff37313          	zext.b	t1,t1
 2c4:	00660633          	add	a2,a2,t1
 2c8:	01861613          	slli	a2,a2,0x18
 2cc:	41865613          	srai	a2,a2,0x18
 2d0:	0ff6f693          	zext.b	a3,a3
 2d4:	002e8303          	lb	t1,2(t4)
 2d8:	f8685ce3          	bge	a6,t1,270 <featurize+0x78>
 2dc:	41030333          	sub	t1,t1,a6
 2e0:	0ff37313          	zext.b	t1,t1
 2e4:	f95ff06f          	j	278 <featurize+0x80>
 2e8:	4027d793          	srai	a5,a5,0x2
 2ec:	40265613          	srai	a2,a2,0x2
 2f0:	4026d693          	srai	a3,a3,0x2
 2f4:	02e70733          	mul	a4,a4,a4
 2f8:	031888b3          	mul	a7,a7,a7
 2fc:	01170733          	add	a4,a4,a7
 300:	03080833          	mul	a6,a6,a6
 304:	01070733          	add	a4,a4,a6
 308:	01071713          	slli	a4,a4,0x10
 30c:	01075713          	srli	a4,a4,0x10
 310:	00e52023          	sw	a4,0(a0)
 314:	02f787b3          	mul	a5,a5,a5
 318:	02c60633          	mul	a2,a2,a2
 31c:	00c787b3          	add	a5,a5,a2
 320:	02d686b3          	mul	a3,a3,a3
 324:	00d787b3          	add	a5,a5,a3
 328:	01079793          	slli	a5,a5,0x10
 32c:	0107d793          	srli	a5,a5,0x10
 330:	00f52223          	sw	a5,4(a0)
 334:	00008067          	ret

Disassembly of section .text.classify:

00000338 <classify>:
 338:	00052683          	lw	a3,0(a0)
 33c:	00452703          	lw	a4,4(a0)
 340:	00058793          	mv	a5,a1
 344:	02058593          	addi	a1,a1,32
 348:	00000613          	li	a2,0
 34c:	00000513          	li	a0,0
 350:	0280006f          	j	378 <classify+0x40>
 354:	00160613          	addi	a2,a2,1
 358:	01061613          	slli	a2,a2,0x10
 35c:	41065613          	srai	a2,a2,0x10
 360:	06c0006f          	j	3cc <classify+0x94>
 364:	00160613          	addi	a2,a2,1
 368:	01061613          	slli	a2,a2,0x10
 36c:	41065613          	srai	a2,a2,0x10
 370:	00878793          	addi	a5,a5,8
 374:	06b78663          	beq	a5,a1,3e0 <classify+0xa8>
 378:	00078813          	mv	a6,a5
 37c:	0007a883          	lw	a7,0(a5)
 380:	41168eb3          	sub	t4,a3,a7
 384:	0116f463          	bgeu	a3,a7,38c <classify+0x54>
 388:	40d88eb3          	sub	t4,a7,a3
 38c:	00482883          	lw	a7,4(a6)
 390:	41170333          	sub	t1,a4,a7
 394:	01177463          	bgeu	a4,a7,39c <classify+0x64>
 398:	40e88333          	sub	t1,a7,a4
 39c:	02082883          	lw	a7,32(a6)
 3a0:	41168e33          	sub	t3,a3,a7
 3a4:	0116f463          	bgeu	a3,a7,3ac <classify+0x74>
 3a8:	40d88e33          	sub	t3,a7,a3
 3ac:	02482803          	lw	a6,36(a6)
 3b0:	410708b3          	sub	a7,a4,a6
 3b4:	01077463          	bgeu	a4,a6,3bc <classify+0x84>
 3b8:	40e808b3          	sub	a7,a6,a4
 3bc:	f9de5ce3          	bge	t3,t4,354 <classify+0x1c>
 3c0:	00150513          	addi	a0,a0,1
 3c4:	01051513          	slli	a0,a0,0x10
 3c8:	41055513          	srai	a0,a0,0x10
 3cc:	f868dce3          	bge	a7,t1,364 <classify+0x2c>
 3d0:	00150513          	addi	a0,a0,1
 3d4:	01051513          	slli	a0,a0,0x10
 3d8:	41055513          	srai	a0,a0,0x10
 3dc:	f95ff06f          	j	370 <classify+0x38>
 3e0:	00a62533          	slt	a0,a2,a0
 3e4:	00008067          	ret

Disassembly of section .text.record_stats:

000003e8 <record_stats>:
 3e8:	ff010113          	addi	sp,sp,-16
 3ec:	00112623          	sw	ra,12(sp)
 3f0:	00812423          	sw	s0,8(sp)
 3f4:	00050413          	mv	s0,a0
 3f8:	00052783          	lw	a5,0(a0)
 3fc:	00178793          	addi	a5,a5,1
 400:	00f52023          	sw	a5,0(a0)
 404:	04058c63          	beqz	a1,45c <record_stats+0x74>
 408:	00100793          	li	a5,1
 40c:	00f59863          	bne	a1,a5,41c <record_stats+0x34>
 410:	00452783          	lw	a5,4(a0)
 414:	00178793          	addi	a5,a5,1
 418:	00f52223          	sw	a5,4(a0)
 41c:	07300513          	li	a0,115
 420:	418000ef          	jal	838 <putchar_uart>
 424:	00842503          	lw	a0,8(s0)
 428:	410000ef          	jal	838 <putchar_uart>
 42c:	06d00513          	li	a0,109
 430:	408000ef          	jal	838 <putchar_uart>
 434:	00442503          	lw	a0,4(s0)
 438:	400000ef          	jal	838 <putchar_uart>
 43c:	07400513          	li	a0,116
 440:	3f8000ef          	jal	838 <putchar_uart>
 444:	00042503          	lw	a0,0(s0)
 448:	3f0000ef          	jal	838 <putchar_uart>
 44c:	00c12083          	lw	ra,12(sp)
 450:	00812403          	lw	s0,8(sp)
 454:	01010113          	addi	sp,sp,16
 458:	00008067          	ret
 45c:	00852783          	lw	a5,8(a0)
 460:	00178793          	addi	a5,a5,1
 464:	00f52423          	sw	a5,8(a0)
 468:	fb5ff06f          	j	41c <record_stats+0x34>

Disassembly of section .text.print_stats:

0000046c <print_stats>:
 46c:	fd010113          	addi	sp,sp,-48
 470:	02112623          	sw	ra,44(sp)
 474:	02812423          	sw	s0,40(sp)
 478:	02912223          	sw	s1,36(sp)
 47c:	03212023          	sw	s2,32(sp)
 480:	01312e23          	sw	s3,28(sp)
 484:	00050493          	mv	s1,a0
 488:	00011723          	sh	zero,14(sp)
 48c:	00852703          	lw	a4,8(a0)
 490:	00052603          	lw	a2,0(a0)
 494:	06400793          	li	a5,100
 498:	02f709b3          	mul	s3,a4,a5
 49c:	02c9d9b3          	divu	s3,s3,a2
 4a0:	01099993          	slli	s3,s3,0x10
 4a4:	0109d993          	srli	s3,s3,0x10
 4a8:	00452683          	lw	a3,4(a0)
 4ac:	02f68433          	mul	s0,a3,a5
 4b0:	02c45433          	divu	s0,s0,a2
 4b4:	01041413          	slli	s0,s0,0x10
 4b8:	01045413          	srli	s0,s0,0x10
 4bc:	00d70733          	add	a4,a4,a3
 4c0:	01071913          	slli	s2,a4,0x10
 4c4:	01095913          	srli	s2,s2,0x10
 4c8:	07300513          	li	a0,115
 4cc:	36c000ef          	jal	838 <putchar_uart>
 4d0:	0084a503          	lw	a0,8(s1)
 4d4:	364000ef          	jal	838 <putchar_uart>
 4d8:	06d00513          	li	a0,109
 4dc:	35c000ef          	jal	838 <putchar_uart>
 4e0:	0044a503          	lw	a0,4(s1)
 4e4:	354000ef          	jal	838 <putchar_uart>
 4e8:	07400513          	li	a0,116
 4ec:	34c000ef          	jal	838 <putchar_uart>
 4f0:	0004a503          	lw	a0,0(s1)
 4f4:	344000ef          	jal	838 <putchar_uart>
 4f8:	01311723          	sh	s3,14(sp)
 4fc:	00811723          	sh	s0,14(sp)
 500:	01211723          	sh	s2,14(sp)
 504:	00e15783          	lhu	a5,14(sp)
 508:	02c12083          	lw	ra,44(sp)
 50c:	02812403          	lw	s0,40(sp)
 510:	02412483          	lw	s1,36(sp)
 514:	02012903          	lw	s2,32(sp)
 518:	01c12983          	lw	s3,28(sp)
 51c:	03010113          	addi	sp,sp,48
 520:	00008067          	ret

Disassembly of section .text.warmup_sensor:

00000524 <warmup_sensor>:
 524:	fe010113          	addi	sp,sp,-32
 528:	00112e23          	sw	ra,28(sp)
 52c:	00812c23          	sw	s0,24(sp)
 530:	00050413          	mv	s0,a0
 534:	00011623          	sh	zero,12(sp)
 538:	00010723          	sb	zero,14(sp)
 53c:	00c10593          	addi	a1,sp,12
 540:	00055503          	lhu	a0,0(a0)
 544:	ad5ff0ef          	jal	18 <accel_sample>
 548:	00042783          	lw	a5,0(s0)
 54c:	00178793          	addi	a5,a5,1
 550:	00f42023          	sw	a5,0(s0)
 554:	01c12083          	lw	ra,28(sp)
 558:	01812403          	lw	s0,24(sp)
 55c:	02010113          	addi	sp,sp,32
 560:	00008067          	ret

Disassembly of section .text.train:

00000564 <train>:
 564:	fe010113          	addi	sp,sp,-32
 568:	00112e23          	sw	ra,28(sp)
 56c:	00812c23          	sw	s0,24(sp)
 570:	00912a23          	sw	s1,20(sp)
 574:	01212823          	sw	s2,16(sp)
 578:	00050493          	mv	s1,a0
 57c:	00058913          	mv	s2,a1
 580:	00810793          	addi	a5,sp,8
 584:	00e10693          	addi	a3,sp,14
 588:	00078713          	mv	a4,a5
 58c:	00178793          	addi	a5,a5,1
 590:	00070023          	sb	zero,0(a4)
 594:	fed79ae3          	bne	a5,a3,588 <train+0x24>
 598:	00090513          	mv	a0,s2
 59c:	f89ff0ef          	jal	524 <warmup_sensor>
 5a0:	00048413          	mv	s0,s1
 5a4:	02048493          	addi	s1,s1,32
 5a8:	00090593          	mv	a1,s2
 5ac:	00810513          	addi	a0,sp,8
 5b0:	ae1ff0ef          	jal	90 <acquire_window>
 5b4:	00810513          	addi	a0,sp,8
 5b8:	b85ff0ef          	jal	13c <transform>
 5bc:	00810593          	addi	a1,sp,8
 5c0:	00010513          	mv	a0,sp
 5c4:	c35ff0ef          	jal	1f8 <featurize>
 5c8:	00012783          	lw	a5,0(sp)
 5cc:	00f42023          	sw	a5,0(s0)
 5d0:	00412783          	lw	a5,4(sp)
 5d4:	00f42223          	sw	a5,4(s0)
 5d8:	00840413          	addi	s0,s0,8
 5dc:	fc9416e3          	bne	s0,s1,5a8 <train+0x44>
 5e0:	01c12083          	lw	ra,28(sp)
 5e4:	01812403          	lw	s0,24(sp)
 5e8:	01412483          	lw	s1,20(sp)
 5ec:	01012903          	lw	s2,16(sp)
 5f0:	02010113          	addi	sp,sp,32
 5f4:	00008067          	ret

Disassembly of section .text.recognize:

000005f8 <recognize>:
 5f8:	fd010113          	addi	sp,sp,-48
 5fc:	02112623          	sw	ra,44(sp)
 600:	02812423          	sw	s0,40(sp)
 604:	02912223          	sw	s1,36(sp)
 608:	03212023          	sw	s2,32(sp)
 60c:	00050493          	mv	s1,a0
 610:	00058913          	mv	s2,a1
 614:	00012a23          	sw	zero,20(sp)
 618:	00012c23          	sw	zero,24(sp)
 61c:	00012e23          	sw	zero,28(sp)
 620:	00c10793          	addi	a5,sp,12
 624:	01210693          	addi	a3,sp,18
 628:	00078713          	mv	a4,a5
 62c:	00178793          	addi	a5,a5,1
 630:	00070023          	sb	zero,0(a4)
 634:	fed79ae3          	bne	a5,a3,628 <recognize+0x30>
 638:	13c00413          	li	s0,316
 63c:	00090593          	mv	a1,s2
 640:	00c10513          	addi	a0,sp,12
 644:	a4dff0ef          	jal	90 <acquire_window>
 648:	00c10513          	addi	a0,sp,12
 64c:	af1ff0ef          	jal	13c <transform>
 650:	00c10593          	addi	a1,sp,12
 654:	00410513          	addi	a0,sp,4
 658:	ba1ff0ef          	jal	1f8 <featurize>
 65c:	00048593          	mv	a1,s1
 660:	00410513          	addi	a0,sp,4
 664:	cd5ff0ef          	jal	338 <classify>
 668:	00050593          	mv	a1,a0
 66c:	01410513          	addi	a0,sp,20
 670:	d79ff0ef          	jal	3e8 <record_stats>
 674:	fff40793          	addi	a5,s0,-1
 678:	01079413          	slli	s0,a5,0x10
 67c:	01045413          	srli	s0,s0,0x10
 680:	01079713          	slli	a4,a5,0x10
 684:	01075713          	srli	a4,a4,0x10
 688:	fa071ae3          	bnez	a4,63c <recognize+0x44>
 68c:	01410513          	addi	a0,sp,20
 690:	dddff0ef          	jal	46c <print_stats>
 694:	02c12083          	lw	ra,44(sp)
 698:	02812403          	lw	s0,40(sp)
 69c:	02412483          	lw	s1,36(sp)
 6a0:	02012903          	lw	s2,32(sp)
 6a4:	03010113          	addi	sp,sp,48
 6a8:	00008067          	ret

Disassembly of section .text.select_mode:

000006ac <select_mode>:
 6ac:	0005d783          	lhu	a5,0(a1)
 6b0:	00178793          	addi	a5,a5,1
 6b4:	01079793          	slli	a5,a5,0x10
 6b8:	0107d793          	srli	a5,a5,0x10
 6bc:	00f59023          	sh	a5,0(a1)
 6c0:	02078e63          	beqz	a5,6fc <select_mode+0x50>
 6c4:	00200713          	li	a4,2
 6c8:	00f77a63          	bgeu	a4,a5,6dc <select_mode+0x30>
 6cc:	00400713          	li	a4,4
 6d0:	00f76a63          	bltu	a4,a5,6e4 <select_mode+0x38>
 6d4:	00000793          	li	a5,0
 6d8:	0300006f          	j	708 <select_mode+0x5c>
 6dc:	00200793          	li	a5,2
 6e0:	0200006f          	j	700 <select_mode+0x54>
 6e4:	00100793          	li	a5,1
 6e8:	00f60023          	sb	a5,0(a2)
 6ec:	00300513          	li	a0,3
 6f0:	00008067          	ret
 6f4:	00300793          	li	a5,3
 6f8:	0140006f          	j	70c <select_mode+0x60>
 6fc:	00100793          	li	a5,1
 700:	00054703          	lbu	a4,0(a0)
 704:	fef708e3          	beq	a4,a5,6f4 <select_mode+0x48>
 708:	00f50023          	sb	a5,0(a0)
 70c:	00078513          	mv	a0,a5
 710:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000714 <benchmark_main>:
 714:	fa010113          	addi	sp,sp,-96
 718:	04112e23          	sw	ra,92(sp)
 71c:	04812c23          	sw	s0,88(sp)
 720:	04912a23          	sw	s1,84(sp)
 724:	108000ef          	jal	82c <getchar_uart>
 728:	41f55793          	srai	a5,a0,0x1f
 72c:	01e7d793          	srli	a5,a5,0x1e
 730:	00f50533          	add	a0,a0,a5
 734:	00357513          	andi	a0,a0,3
 738:	40f50533          	sub	a0,a0,a5
 73c:	04a107a3          	sb	a0,79(sp)
 740:	04000613          	li	a2,64
 744:	00000593          	li	a1,0
 748:	00c10513          	addi	a0,sp,12
 74c:	0f8000ef          	jal	844 <memset>
 750:	00011523          	sh	zero,10(sp)
 754:	00100793          	li	a5,1
 758:	00f12223          	sw	a5,4(sp)
 75c:	000101a3          	sb	zero,3(sp)
 760:	00c10793          	addi	a5,sp,12
 764:	04c10693          	addi	a3,sp,76
 768:	00078713          	mv	a4,a5
 76c:	00178793          	addi	a5,a5,1
 770:	00070023          	sb	zero,0(a4)
 774:	fed79ae3          	bne	a5,a3,768 <benchmark_main+0x54>
 778:	00100413          	li	s0,1
 77c:	00200493          	li	s1,2
 780:	0180006f          	j	798 <benchmark_main+0x84>
 784:	00048513          	mv	a0,s1
 788:	0b0000ef          	jal	838 <putchar_uart>
 78c:	00410593          	addi	a1,sp,4
 790:	00c10513          	addi	a0,sp,12
 794:	dd1ff0ef          	jal	564 <train>
 798:	00310613          	addi	a2,sp,3
 79c:	00a10593          	addi	a1,sp,10
 7a0:	04f10513          	addi	a0,sp,79
 7a4:	f09ff0ef          	jal	6ac <select_mode>
 7a8:	00314783          	lbu	a5,3(sp)
 7ac:	04079663          	bnez	a5,7f8 <benchmark_main+0xe4>
 7b0:	00850c63          	beq	a0,s0,7c8 <benchmark_main+0xb4>
 7b4:	fc9508e3          	beq	a0,s1,784 <benchmark_main+0x70>
 7b8:	02050463          	beqz	a0,7e0 <benchmark_main+0xcc>
 7bc:	00300513          	li	a0,3
 7c0:	078000ef          	jal	838 <putchar_uart>
 7c4:	fd5ff06f          	j	798 <benchmark_main+0x84>
 7c8:	00040513          	mv	a0,s0
 7cc:	06c000ef          	jal	838 <putchar_uart>
 7d0:	00410593          	addi	a1,sp,4
 7d4:	02c10513          	addi	a0,sp,44
 7d8:	d8dff0ef          	jal	564 <train>
 7dc:	fbdff06f          	j	798 <benchmark_main+0x84>
 7e0:	00000513          	li	a0,0
 7e4:	054000ef          	jal	838 <putchar_uart>
 7e8:	00410593          	addi	a1,sp,4
 7ec:	00c10513          	addi	a0,sp,12
 7f0:	e09ff0ef          	jal	5f8 <recognize>
 7f4:	fa5ff06f          	j	798 <benchmark_main+0x84>
 7f8:	00000513          	li	a0,0
 7fc:	05c12083          	lw	ra,92(sp)
 800:	05812403          	lw	s0,88(sp)
 804:	05412483          	lw	s1,84(sp)
 808:	06010113          	addi	sp,sp,96
 80c:	00008067          	ret

Disassembly of section .text.main:

00000810 <main>:
 810:	ff010113          	addi	sp,sp,-16
 814:	00112623          	sw	ra,12(sp)
 818:	efdff0ef          	jal	714 <benchmark_main>
 81c:	00000513          	li	a0,0
 820:	00c12083          	lw	ra,12(sp)
 824:	01010113          	addi	sp,sp,16
 828:	00008067          	ret

Disassembly of section .text.getchar_uart:

0000082c <getchar_uart>:
 82c:	400007b7          	lui	a5,0x40000
 830:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 834:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000838 <putchar_uart>:
 838:	400007b7          	lui	a5,0x40000
 83c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 840:	00008067          	ret

Disassembly of section .text.memset:

00000844 <memset>:
 844:	00050313          	mv	t1,a0
 848:	00060a63          	beqz	a2,85c <memset+0x18>
 84c:	00b30023          	sb	a1,0(t1)
 850:	fff60613          	addi	a2,a2,-1
 854:	00130313          	addi	t1,t1,1
 858:	fe061ae3          	bnez	a2,84c <memset+0x8>
 85c:	00008067          	ret

