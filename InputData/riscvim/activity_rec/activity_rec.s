Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	734000ef          	jal	73c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.accel_sample:

00000018 <accel_sample>:
  18:	00451793          	slli	a5,a0,0x4
  1c:	00a787b3          	add	a5,a5,a0
  20:	05500713          	li	a4,85
  24:	02e7f7b3          	remu	a5,a5,a4
  28:	00f58023          	sb	a5,0(a1)
  2c:	00351793          	slli	a5,a0,0x3
  30:	00a787b3          	add	a5,a5,a0
  34:	00579793          	slli	a5,a5,0x5
  38:	00a787b3          	add	a5,a5,a0
  3c:	02e7f7b3          	remu	a5,a5,a4
  40:	00f580a3          	sb	a5,1(a1)
  44:	000017b7          	lui	a5,0x1
  48:	33178793          	addi	a5,a5,817 # 1331 <__rodata_end+0xba5>
  4c:	02f50533          	mul	a0,a0,a5
  50:	02e57533          	remu	a0,a0,a4
  54:	00a58123          	sb	a0,2(a1)
  58:	00008067          	ret

Disassembly of section .text.acquire_window:

0000005c <acquire_window>:
  5c:	fd010113          	addi	sp,sp,-48 # 5ffd0 <__heap_start+0x1ffd0>
  60:	02112623          	sw	ra,44(sp)
  64:	02812423          	sw	s0,40(sp)
  68:	02912223          	sw	s1,36(sp)
  6c:	03212023          	sw	s2,32(sp)
  70:	01312e23          	sw	s3,28(sp)
  74:	00058993          	mv	s3,a1
  78:	00050413          	mv	s0,a0
  7c:	00950913          	addi	s2,a0,9
  80:	0009a483          	lw	s1,0(s3)
  84:	00c10593          	addi	a1,sp,12
  88:	01049513          	slli	a0,s1,0x10
  8c:	01055513          	srli	a0,a0,0x10
  90:	f89ff0ef          	jal	18 <accel_sample>
  94:	00148493          	addi	s1,s1,1
  98:	0099a023          	sw	s1,0(s3)
  9c:	00c14783          	lbu	a5,12(sp)
  a0:	00f40023          	sb	a5,0(s0)
  a4:	00d14783          	lbu	a5,13(sp)
  a8:	00f400a3          	sb	a5,1(s0)
  ac:	00e14783          	lbu	a5,14(sp)
  b0:	00f40123          	sb	a5,2(s0)
  b4:	00340413          	addi	s0,s0,3
  b8:	fd2414e3          	bne	s0,s2,80 <acquire_window+0x24>
  bc:	02c12083          	lw	ra,44(sp)
  c0:	02812403          	lw	s0,40(sp)
  c4:	02412483          	lw	s1,36(sp)
  c8:	02012903          	lw	s2,32(sp)
  cc:	01c12983          	lw	s3,28(sp)
  d0:	03010113          	addi	sp,sp,48
  d4:	00008067          	ret

Disassembly of section .text.transform:

000000d8 <transform>:
  d8:	ff010113          	addi	sp,sp,-16
  dc:	00112623          	sw	ra,12(sp)
  e0:	00812423          	sw	s0,8(sp)
  e4:	00050413          	mv	s0,a0
  e8:	07400513          	li	a0,116
  ec:	678000ef          	jal	764 <putchar_uart>
  f0:	00040793          	mv	a5,s0
  f4:	00940513          	addi	a0,s0,9
  f8:	00900593          	li	a1,9
  fc:	00a00813          	li	a6,10
 100:	03c0006f          	j	13c <transform+0x64>
 104:	00000693          	li	a3,0
 108:	00d70023          	sb	a3,0(a4)
 10c:	00170603          	lb	a2,1(a4)
 110:	00c826b3          	slt	a3,a6,a2
 114:	40d006b3          	neg	a3,a3
 118:	00d67633          	and	a2,a2,a3
 11c:	00c700a3          	sb	a2,1(a4)
 120:	00270683          	lb	a3,2(a4)
 124:	00d82633          	slt	a2,a6,a3
 128:	40c00633          	neg	a2,a2
 12c:	00c6f6b3          	and	a3,a3,a2
 130:	00d70123          	sb	a3,2(a4)
 134:	00378793          	addi	a5,a5,3
 138:	04a78663          	beq	a5,a0,184 <transform+0xac>
 13c:	00078713          	mv	a4,a5
 140:	00078683          	lb	a3,0(a5)
 144:	fcd5d0e3          	bge	a1,a3,104 <transform+0x2c>
 148:	00178603          	lb	a2,1(a5)
 14c:	02c5d263          	bge	a1,a2,170 <transform+0x98>
 150:	00278883          	lb	a7,2(a5)
 154:	00900613          	li	a2,9
 158:	fd164ee3          	blt	a2,a7,134 <transform+0x5c>
 15c:	00a00613          	li	a2,10
 160:	00d62633          	slt	a2,a2,a3
 164:	40c00633          	neg	a2,a2
 168:	00c6f6b3          	and	a3,a3,a2
 16c:	f9dff06f          	j	108 <transform+0x30>
 170:	00a00893          	li	a7,10
 174:	00000613          	li	a2,0
 178:	fad8c2e3          	blt	a7,a3,11c <transform+0x44>
 17c:	00000693          	li	a3,0
 180:	f89ff06f          	j	108 <transform+0x30>
 184:	00c12083          	lw	ra,12(sp)
 188:	00812403          	lw	s0,8(sp)
 18c:	01010113          	addi	sp,sp,16
 190:	00008067          	ret

Disassembly of section .text.featurize:

00000194 <featurize>:
 194:	00958e13          	addi	t3,a1,9
 198:	00058793          	mv	a5,a1
 19c:	00000813          	li	a6,0
 1a0:	00000893          	li	a7,0
 1a4:	00000713          	li	a4,0
 1a8:	0007c683          	lbu	a3,0(a5)
 1ac:	00e68733          	add	a4,a3,a4
 1b0:	01871713          	slli	a4,a4,0x18
 1b4:	41875713          	srai	a4,a4,0x18
 1b8:	0017c683          	lbu	a3,1(a5)
 1bc:	011688b3          	add	a7,a3,a7
 1c0:	01889893          	slli	a7,a7,0x18
 1c4:	4188d893          	srai	a7,a7,0x18
 1c8:	0027c683          	lbu	a3,2(a5)
 1cc:	01068833          	add	a6,a3,a6
 1d0:	01881813          	slli	a6,a6,0x18
 1d4:	41885813          	srai	a6,a6,0x18
 1d8:	00378793          	addi	a5,a5,3
 1dc:	fdc796e3          	bne	a5,t3,1a8 <featurize+0x14>
 1e0:	40275713          	srai	a4,a4,0x2
 1e4:	4028d893          	srai	a7,a7,0x2
 1e8:	40285813          	srai	a6,a6,0x2
 1ec:	00000693          	li	a3,0
 1f0:	00000613          	li	a2,0
 1f4:	00000793          	li	a5,0
 1f8:	0380006f          	j	230 <featurize+0x9c>
 1fc:	40670333          	sub	t1,a4,t1
 200:	0ff37313          	zext.b	t1,t1
 204:	0440006f          	j	248 <featurize+0xb4>
 208:	40688333          	sub	t1,a7,t1
 20c:	0ff37313          	zext.b	t1,t1
 210:	0580006f          	j	268 <featurize+0xd4>
 214:	40680333          	sub	t1,a6,t1
 218:	0ff37313          	zext.b	t1,t1
 21c:	006686b3          	add	a3,a3,t1
 220:	01869693          	slli	a3,a3,0x18
 224:	4186d693          	srai	a3,a3,0x18
 228:	00358593          	addi	a1,a1,3
 22c:	07c58063          	beq	a1,t3,28c <featurize+0xf8>
 230:	0ff7f793          	zext.b	a5,a5
 234:	00058e93          	mv	t4,a1
 238:	00058303          	lb	t1,0(a1)
 23c:	fc6750e3          	bge	a4,t1,1fc <featurize+0x68>
 240:	40e30333          	sub	t1,t1,a4
 244:	0ff37313          	zext.b	t1,t1
 248:	006787b3          	add	a5,a5,t1
 24c:	01879793          	slli	a5,a5,0x18
 250:	4187d793          	srai	a5,a5,0x18
 254:	0ff67613          	zext.b	a2,a2
 258:	001e8303          	lb	t1,1(t4)
 25c:	fa68d6e3          	bge	a7,t1,208 <featurize+0x74>
 260:	41130333          	sub	t1,t1,a7
 264:	0ff37313          	zext.b	t1,t1
 268:	00660633          	add	a2,a2,t1
 26c:	01861613          	slli	a2,a2,0x18
 270:	41865613          	srai	a2,a2,0x18
 274:	0ff6f693          	zext.b	a3,a3
 278:	002e8303          	lb	t1,2(t4)
 27c:	f8685ce3          	bge	a6,t1,214 <featurize+0x80>
 280:	41030333          	sub	t1,t1,a6
 284:	0ff37313          	zext.b	t1,t1
 288:	f95ff06f          	j	21c <featurize+0x88>
 28c:	4027d793          	srai	a5,a5,0x2
 290:	40265613          	srai	a2,a2,0x2
 294:	4026d693          	srai	a3,a3,0x2
 298:	02e70733          	mul	a4,a4,a4
 29c:	031888b3          	mul	a7,a7,a7
 2a0:	01170733          	add	a4,a4,a7
 2a4:	03080833          	mul	a6,a6,a6
 2a8:	01070733          	add	a4,a4,a6
 2ac:	01071713          	slli	a4,a4,0x10
 2b0:	01075713          	srli	a4,a4,0x10
 2b4:	00e52023          	sw	a4,0(a0)
 2b8:	02f787b3          	mul	a5,a5,a5
 2bc:	02c60633          	mul	a2,a2,a2
 2c0:	00c787b3          	add	a5,a5,a2
 2c4:	02d686b3          	mul	a3,a3,a3
 2c8:	00d787b3          	add	a5,a5,a3
 2cc:	01079793          	slli	a5,a5,0x10
 2d0:	0107d793          	srli	a5,a5,0x10
 2d4:	00f52223          	sw	a5,4(a0)
 2d8:	00008067          	ret

Disassembly of section .text.classify:

000002dc <classify>:
 2dc:	00052683          	lw	a3,0(a0)
 2e0:	00452703          	lw	a4,4(a0)
 2e4:	00058793          	mv	a5,a1
 2e8:	04058593          	addi	a1,a1,64
 2ec:	00000613          	li	a2,0
 2f0:	00000513          	li	a0,0
 2f4:	0280006f          	j	31c <classify+0x40>
 2f8:	00160613          	addi	a2,a2,1
 2fc:	01061613          	slli	a2,a2,0x10
 300:	41065613          	srai	a2,a2,0x10
 304:	06c0006f          	j	370 <classify+0x94>
 308:	00160613          	addi	a2,a2,1
 30c:	01061613          	slli	a2,a2,0x10
 310:	41065613          	srai	a2,a2,0x10
 314:	00878793          	addi	a5,a5,8
 318:	06b78663          	beq	a5,a1,384 <classify+0xa8>
 31c:	00078813          	mv	a6,a5
 320:	0007a883          	lw	a7,0(a5)
 324:	41168eb3          	sub	t4,a3,a7
 328:	0116f463          	bgeu	a3,a7,330 <classify+0x54>
 32c:	40d88eb3          	sub	t4,a7,a3
 330:	00482883          	lw	a7,4(a6)
 334:	41170333          	sub	t1,a4,a7
 338:	01177463          	bgeu	a4,a7,340 <classify+0x64>
 33c:	40e88333          	sub	t1,a7,a4
 340:	04082883          	lw	a7,64(a6)
 344:	41168e33          	sub	t3,a3,a7
 348:	0116f463          	bgeu	a3,a7,350 <classify+0x74>
 34c:	40d88e33          	sub	t3,a7,a3
 350:	04482803          	lw	a6,68(a6)
 354:	410708b3          	sub	a7,a4,a6
 358:	01077463          	bgeu	a4,a6,360 <classify+0x84>
 35c:	40e808b3          	sub	a7,a6,a4
 360:	f9de5ce3          	bge	t3,t4,2f8 <classify+0x1c>
 364:	00150513          	addi	a0,a0,1
 368:	01051513          	slli	a0,a0,0x10
 36c:	41055513          	srai	a0,a0,0x10
 370:	f868dce3          	bge	a7,t1,308 <classify+0x2c>
 374:	00150513          	addi	a0,a0,1
 378:	01051513          	slli	a0,a0,0x10
 37c:	41055513          	srai	a0,a0,0x10
 380:	f95ff06f          	j	314 <classify+0x38>
 384:	00a62533          	slt	a0,a2,a0
 388:	00008067          	ret

Disassembly of section .text.record_stats:

0000038c <record_stats>:
 38c:	ff010113          	addi	sp,sp,-16
 390:	00112623          	sw	ra,12(sp)
 394:	00812423          	sw	s0,8(sp)
 398:	00050413          	mv	s0,a0
 39c:	00052783          	lw	a5,0(a0)
 3a0:	00178793          	addi	a5,a5,1
 3a4:	00f52023          	sw	a5,0(a0)
 3a8:	04058c63          	beqz	a1,400 <record_stats+0x74>
 3ac:	00100793          	li	a5,1
 3b0:	00f59863          	bne	a1,a5,3c0 <record_stats+0x34>
 3b4:	00452783          	lw	a5,4(a0)
 3b8:	00178793          	addi	a5,a5,1
 3bc:	00f52223          	sw	a5,4(a0)
 3c0:	07300513          	li	a0,115
 3c4:	3a0000ef          	jal	764 <putchar_uart>
 3c8:	00842503          	lw	a0,8(s0)
 3cc:	398000ef          	jal	764 <putchar_uart>
 3d0:	06d00513          	li	a0,109
 3d4:	390000ef          	jal	764 <putchar_uart>
 3d8:	00442503          	lw	a0,4(s0)
 3dc:	388000ef          	jal	764 <putchar_uart>
 3e0:	07400513          	li	a0,116
 3e4:	380000ef          	jal	764 <putchar_uart>
 3e8:	00042503          	lw	a0,0(s0)
 3ec:	378000ef          	jal	764 <putchar_uart>
 3f0:	00c12083          	lw	ra,12(sp)
 3f4:	00812403          	lw	s0,8(sp)
 3f8:	01010113          	addi	sp,sp,16
 3fc:	00008067          	ret
 400:	00852783          	lw	a5,8(a0)
 404:	00178793          	addi	a5,a5,1
 408:	00f52423          	sw	a5,8(a0)
 40c:	fb5ff06f          	j	3c0 <record_stats+0x34>

Disassembly of section .text.print_stats:

00000410 <print_stats>:
 410:	fd010113          	addi	sp,sp,-48
 414:	02112623          	sw	ra,44(sp)
 418:	02812423          	sw	s0,40(sp)
 41c:	02912223          	sw	s1,36(sp)
 420:	03212023          	sw	s2,32(sp)
 424:	01312e23          	sw	s3,28(sp)
 428:	00050493          	mv	s1,a0
 42c:	00852703          	lw	a4,8(a0)
 430:	00052603          	lw	a2,0(a0)
 434:	06400793          	li	a5,100
 438:	02f709b3          	mul	s3,a4,a5
 43c:	02c9d9b3          	divu	s3,s3,a2
 440:	01099993          	slli	s3,s3,0x10
 444:	0109d993          	srli	s3,s3,0x10
 448:	00452683          	lw	a3,4(a0)
 44c:	02f68433          	mul	s0,a3,a5
 450:	02c45433          	divu	s0,s0,a2
 454:	01041413          	slli	s0,s0,0x10
 458:	01045413          	srli	s0,s0,0x10
 45c:	00d70733          	add	a4,a4,a3
 460:	01071913          	slli	s2,a4,0x10
 464:	01095913          	srli	s2,s2,0x10
 468:	07300513          	li	a0,115
 46c:	2f8000ef          	jal	764 <putchar_uart>
 470:	0084a503          	lw	a0,8(s1)
 474:	2f0000ef          	jal	764 <putchar_uart>
 478:	06d00513          	li	a0,109
 47c:	2e8000ef          	jal	764 <putchar_uart>
 480:	0044a503          	lw	a0,4(s1)
 484:	2e0000ef          	jal	764 <putchar_uart>
 488:	07400513          	li	a0,116
 48c:	2d8000ef          	jal	764 <putchar_uart>
 490:	0004a503          	lw	a0,0(s1)
 494:	2d0000ef          	jal	764 <putchar_uart>
 498:	01311723          	sh	s3,14(sp)
 49c:	00811723          	sh	s0,14(sp)
 4a0:	01211723          	sh	s2,14(sp)
 4a4:	00e15783          	lhu	a5,14(sp)
 4a8:	02c12083          	lw	ra,44(sp)
 4ac:	02812403          	lw	s0,40(sp)
 4b0:	02412483          	lw	s1,36(sp)
 4b4:	02012903          	lw	s2,32(sp)
 4b8:	01c12983          	lw	s3,28(sp)
 4bc:	03010113          	addi	sp,sp,48
 4c0:	00008067          	ret

Disassembly of section .text.warmup_sensor:

000004c4 <warmup_sensor>:
 4c4:	00052783          	lw	a5,0(a0)
 4c8:	00378793          	addi	a5,a5,3
 4cc:	00f52023          	sw	a5,0(a0)
 4d0:	00008067          	ret

Disassembly of section .text.train:

000004d4 <train>:
 4d4:	fd010113          	addi	sp,sp,-48
 4d8:	02112623          	sw	ra,44(sp)
 4dc:	02812423          	sw	s0,40(sp)
 4e0:	02912223          	sw	s1,36(sp)
 4e4:	03212023          	sw	s2,32(sp)
 4e8:	00050493          	mv	s1,a0
 4ec:	00058913          	mv	s2,a1
 4f0:	00058513          	mv	a0,a1
 4f4:	fd1ff0ef          	jal	4c4 <warmup_sensor>
 4f8:	00048413          	mv	s0,s1
 4fc:	04048493          	addi	s1,s1,64
 500:	00090593          	mv	a1,s2
 504:	01410513          	addi	a0,sp,20
 508:	b55ff0ef          	jal	5c <acquire_window>
 50c:	01410513          	addi	a0,sp,20
 510:	bc9ff0ef          	jal	d8 <transform>
 514:	01410593          	addi	a1,sp,20
 518:	00c10513          	addi	a0,sp,12
 51c:	c79ff0ef          	jal	194 <featurize>
 520:	00c12783          	lw	a5,12(sp)
 524:	00f42023          	sw	a5,0(s0)
 528:	01012783          	lw	a5,16(sp)
 52c:	00f42223          	sw	a5,4(s0)
 530:	00840413          	addi	s0,s0,8
 534:	fc9416e3          	bne	s0,s1,500 <train+0x2c>
 538:	02c12083          	lw	ra,44(sp)
 53c:	02812403          	lw	s0,40(sp)
 540:	02412483          	lw	s1,36(sp)
 544:	02012903          	lw	s2,32(sp)
 548:	03010113          	addi	sp,sp,48
 54c:	00008067          	ret

Disassembly of section .text.recognize:

00000550 <recognize>:
 550:	fd010113          	addi	sp,sp,-48
 554:	02112623          	sw	ra,44(sp)
 558:	02812423          	sw	s0,40(sp)
 55c:	02912223          	sw	s1,36(sp)
 560:	03212023          	sw	s2,32(sp)
 564:	00050913          	mv	s2,a0
 568:	00058493          	mv	s1,a1
 56c:	00012a23          	sw	zero,20(sp)
 570:	00012e23          	sw	zero,28(sp)
 574:	00012c23          	sw	zero,24(sp)
 578:	02000413          	li	s0,32
 57c:	00048593          	mv	a1,s1
 580:	00810513          	addi	a0,sp,8
 584:	ad9ff0ef          	jal	5c <acquire_window>
 588:	00810513          	addi	a0,sp,8
 58c:	b4dff0ef          	jal	d8 <transform>
 590:	00810593          	addi	a1,sp,8
 594:	00010513          	mv	a0,sp
 598:	bfdff0ef          	jal	194 <featurize>
 59c:	00090593          	mv	a1,s2
 5a0:	00010513          	mv	a0,sp
 5a4:	d39ff0ef          	jal	2dc <classify>
 5a8:	00050593          	mv	a1,a0
 5ac:	01410513          	addi	a0,sp,20
 5b0:	dddff0ef          	jal	38c <record_stats>
 5b4:	fff40793          	addi	a5,s0,-1
 5b8:	01079413          	slli	s0,a5,0x10
 5bc:	01045413          	srli	s0,s0,0x10
 5c0:	01079713          	slli	a4,a5,0x10
 5c4:	01075713          	srli	a4,a4,0x10
 5c8:	fa071ae3          	bnez	a4,57c <recognize+0x2c>
 5cc:	01410513          	addi	a0,sp,20
 5d0:	e41ff0ef          	jal	410 <print_stats>
 5d4:	02c12083          	lw	ra,44(sp)
 5d8:	02812403          	lw	s0,40(sp)
 5dc:	02412483          	lw	s1,36(sp)
 5e0:	02012903          	lw	s2,32(sp)
 5e4:	03010113          	addi	sp,sp,48
 5e8:	00008067          	ret

Disassembly of section .text.select_mode:

000005ec <select_mode>:
 5ec:	0005d783          	lhu	a5,0(a1)
 5f0:	00178793          	addi	a5,a5,1
 5f4:	01079793          	slli	a5,a5,0x10
 5f8:	0107d793          	srli	a5,a5,0x10
 5fc:	00f59023          	sh	a5,0(a1)
 600:	02078a63          	beqz	a5,634 <select_mode+0x48>
 604:	00200713          	li	a4,2
 608:	00f77e63          	bgeu	a4,a5,624 <select_mode+0x38>
 60c:	00400713          	li	a4,4
 610:	02f77e63          	bgeu	a4,a5,64c <select_mode+0x60>
 614:	00100793          	li	a5,1
 618:	00f60023          	sb	a5,0(a2)
 61c:	00000513          	li	a0,0
 620:	00008067          	ret
 624:	00200793          	li	a5,2
 628:	0100006f          	j	638 <select_mode+0x4c>
 62c:	00300793          	li	a5,3
 630:	0140006f          	j	644 <select_mode+0x58>
 634:	00100793          	li	a5,1
 638:	00054703          	lbu	a4,0(a0)
 63c:	fef708e3          	beq	a4,a5,62c <select_mode+0x40>
 640:	00f50023          	sb	a5,0(a0)
 644:	00078513          	mv	a0,a5
 648:	00008067          	ret
 64c:	00000793          	li	a5,0
 650:	ff1ff06f          	j	640 <select_mode+0x54>

Disassembly of section .text.benchmark_main:

00000654 <benchmark_main>:
 654:	f6010113          	addi	sp,sp,-160
 658:	08112e23          	sw	ra,156(sp)
 65c:	0fc000ef          	jal	758 <getchar_uart>
 660:	41f55793          	srai	a5,a0,0x1f
 664:	01e7d793          	srli	a5,a5,0x1e
 668:	00f50533          	add	a0,a0,a5
 66c:	00357513          	andi	a0,a0,3
 670:	40f50533          	sub	a0,a0,a5
 674:	08a107a3          	sb	a0,143(sp)
 678:	08000613          	li	a2,128
 67c:	00000593          	li	a1,0
 680:	00c10513          	addi	a0,sp,12
 684:	0ec000ef          	jal	770 <memset>
 688:	00011523          	sh	zero,10(sp)
 68c:	00100793          	li	a5,1
 690:	00f12223          	sw	a5,4(sp)
 694:	00314783          	lbu	a5,3(sp)
 698:	08079a63          	bnez	a5,72c <benchmark_main+0xd8>
 69c:	08812c23          	sw	s0,152(sp)
 6a0:	08912a23          	sw	s1,148(sp)
 6a4:	00100413          	li	s0,1
 6a8:	00200493          	li	s1,2
 6ac:	0180006f          	j	6c4 <benchmark_main+0x70>
 6b0:	00048513          	mv	a0,s1
 6b4:	0b0000ef          	jal	764 <putchar_uart>
 6b8:	00410593          	addi	a1,sp,4
 6bc:	00c10513          	addi	a0,sp,12
 6c0:	e15ff0ef          	jal	4d4 <train>
 6c4:	00310613          	addi	a2,sp,3
 6c8:	00a10593          	addi	a1,sp,10
 6cc:	08f10513          	addi	a0,sp,143
 6d0:	f1dff0ef          	jal	5ec <select_mode>
 6d4:	00314783          	lbu	a5,3(sp)
 6d8:	04079663          	bnez	a5,724 <benchmark_main+0xd0>
 6dc:	00850c63          	beq	a0,s0,6f4 <benchmark_main+0xa0>
 6e0:	fc9508e3          	beq	a0,s1,6b0 <benchmark_main+0x5c>
 6e4:	02050463          	beqz	a0,70c <benchmark_main+0xb8>
 6e8:	00300513          	li	a0,3
 6ec:	078000ef          	jal	764 <putchar_uart>
 6f0:	fd5ff06f          	j	6c4 <benchmark_main+0x70>
 6f4:	00040513          	mv	a0,s0
 6f8:	06c000ef          	jal	764 <putchar_uart>
 6fc:	00410593          	addi	a1,sp,4
 700:	04c10513          	addi	a0,sp,76
 704:	dd1ff0ef          	jal	4d4 <train>
 708:	fbdff06f          	j	6c4 <benchmark_main+0x70>
 70c:	00000513          	li	a0,0
 710:	054000ef          	jal	764 <putchar_uart>
 714:	00410593          	addi	a1,sp,4
 718:	00c10513          	addi	a0,sp,12
 71c:	e35ff0ef          	jal	550 <recognize>
 720:	fa5ff06f          	j	6c4 <benchmark_main+0x70>
 724:	09812403          	lw	s0,152(sp)
 728:	09412483          	lw	s1,148(sp)
 72c:	00000513          	li	a0,0
 730:	09c12083          	lw	ra,156(sp)
 734:	0a010113          	addi	sp,sp,160
 738:	00008067          	ret

Disassembly of section .text.main:

0000073c <main>:
 73c:	ff010113          	addi	sp,sp,-16
 740:	00112623          	sw	ra,12(sp)
 744:	f11ff0ef          	jal	654 <benchmark_main>
 748:	00000513          	li	a0,0
 74c:	00c12083          	lw	ra,12(sp)
 750:	01010113          	addi	sp,sp,16
 754:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000758 <getchar_uart>:
 758:	400007b7          	lui	a5,0x40000
 75c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 760:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000764 <putchar_uart>:
 764:	400007b7          	lui	a5,0x40000
 768:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 76c:	00008067          	ret

Disassembly of section .text.memset:

00000770 <memset>:
 770:	00050313          	mv	t1,a0
 774:	00060a63          	beqz	a2,788 <memset+0x18>
 778:	00b30023          	sb	a1,0(t1)
 77c:	fff60613          	addi	a2,a2,-1
 780:	00130313          	addi	t1,t1,1
 784:	fe061ae3          	bnez	a2,778 <memset+0x8>
 788:	00008067          	ret

