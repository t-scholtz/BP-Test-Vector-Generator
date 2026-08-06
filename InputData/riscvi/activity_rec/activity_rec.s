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
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <count+0x1ffee>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00912223          	sw	s1,4(sp)
  28:	01212023          	sw	s2,0(sp)
  2c:	00050493          	mv	s1,a0
  30:	00058913          	mv	s2,a1
  34:	00451513          	slli	a0,a0,0x4
  38:	05500593          	li	a1,85
  3c:	00950533          	add	a0,a0,s1
  40:	145000ef          	jal	984 <__umodsi3>
  44:	00a90023          	sb	a0,0(s2)
  48:	00349413          	slli	s0,s1,0x3
  4c:	00940433          	add	s0,s0,s1
  50:	00541413          	slli	s0,s0,0x5
  54:	00940433          	add	s0,s0,s1
  58:	05500593          	li	a1,85
  5c:	00040513          	mv	a0,s0
  60:	125000ef          	jal	984 <__umodsi3>
  64:	00a900a3          	sb	a0,1(s2)
  68:	00441513          	slli	a0,s0,0x4
  6c:	05500593          	li	a1,85
  70:	00a40533          	add	a0,s0,a0
  74:	111000ef          	jal	984 <__umodsi3>
  78:	00a90123          	sb	a0,2(s2)
  7c:	00c12083          	lw	ra,12(sp)
  80:	00812403          	lw	s0,8(sp)
  84:	00412483          	lw	s1,4(sp)
  88:	00012903          	lw	s2,0(sp)
  8c:	01010113          	addi	sp,sp,16
  90:	00008067          	ret

Disassembly of section .text.acquire_window:

00000094 <acquire_window>:
  94:	fd010113          	addi	sp,sp,-48
  98:	02112623          	sw	ra,44(sp)
  9c:	02812423          	sw	s0,40(sp)
  a0:	02912223          	sw	s1,36(sp)
  a4:	03212023          	sw	s2,32(sp)
  a8:	01312e23          	sw	s3,28(sp)
  ac:	00050413          	mv	s0,a0
  b0:	00950993          	addi	s3,a0,9
  b4:	00001937          	lui	s2,0x1
  b8:	9bc92483          	lw	s1,-1604(s2) # 9bc <seed>
  bc:	00c10593          	addi	a1,sp,12
  c0:	01049513          	slli	a0,s1,0x10
  c4:	01055513          	srli	a0,a0,0x10
  c8:	f51ff0ef          	jal	18 <accel_sample>
  cc:	00148493          	addi	s1,s1,1
  d0:	9a992e23          	sw	s1,-1604(s2)
  d4:	00c14783          	lbu	a5,12(sp)
  d8:	00f40023          	sb	a5,0(s0)
  dc:	00d14783          	lbu	a5,13(sp)
  e0:	00f400a3          	sb	a5,1(s0)
  e4:	00e14783          	lbu	a5,14(sp)
  e8:	00f40123          	sb	a5,2(s0)
  ec:	00340413          	addi	s0,s0,3
  f0:	fd3414e3          	bne	s0,s3,b8 <acquire_window+0x24>
  f4:	02c12083          	lw	ra,44(sp)
  f8:	02812403          	lw	s0,40(sp)
  fc:	02412483          	lw	s1,36(sp)
 100:	02012903          	lw	s2,32(sp)
 104:	01c12983          	lw	s3,28(sp)
 108:	03010113          	addi	sp,sp,48
 10c:	00008067          	ret

Disassembly of section .text.transform:

00000110 <transform>:
 110:	ff010113          	addi	sp,sp,-16
 114:	00112623          	sw	ra,12(sp)
 118:	00812423          	sw	s0,8(sp)
 11c:	00050413          	mv	s0,a0
 120:	07400513          	li	a0,116
 124:	714000ef          	jal	838 <putchar_uart>
 128:	00040793          	mv	a5,s0
 12c:	00940513          	addi	a0,s0,9
 130:	00900593          	li	a1,9
 134:	00a00813          	li	a6,10
 138:	03c0006f          	j	174 <transform+0x64>
 13c:	00000693          	li	a3,0
 140:	00d70023          	sb	a3,0(a4)
 144:	00170603          	lb	a2,1(a4)
 148:	00c826b3          	slt	a3,a6,a2
 14c:	40d006b3          	neg	a3,a3
 150:	00d67633          	and	a2,a2,a3
 154:	00c700a3          	sb	a2,1(a4)
 158:	00270683          	lb	a3,2(a4)
 15c:	00d82633          	slt	a2,a6,a3
 160:	40c00633          	neg	a2,a2
 164:	00c6f6b3          	and	a3,a3,a2
 168:	00d70123          	sb	a3,2(a4)
 16c:	00378793          	addi	a5,a5,3
 170:	04a78663          	beq	a5,a0,1bc <transform+0xac>
 174:	00078713          	mv	a4,a5
 178:	00078683          	lb	a3,0(a5)
 17c:	fcd5d0e3          	bge	a1,a3,13c <transform+0x2c>
 180:	00178603          	lb	a2,1(a5)
 184:	02c5d263          	bge	a1,a2,1a8 <transform+0x98>
 188:	00278883          	lb	a7,2(a5)
 18c:	00900613          	li	a2,9
 190:	fd164ee3          	blt	a2,a7,16c <transform+0x5c>
 194:	00a00613          	li	a2,10
 198:	00d62633          	slt	a2,a2,a3
 19c:	40c00633          	neg	a2,a2
 1a0:	00c6f6b3          	and	a3,a3,a2
 1a4:	f9dff06f          	j	140 <transform+0x30>
 1a8:	00a00893          	li	a7,10
 1ac:	00000613          	li	a2,0
 1b0:	fad8c2e3          	blt	a7,a3,154 <transform+0x44>
 1b4:	00000693          	li	a3,0
 1b8:	f89ff06f          	j	140 <transform+0x30>
 1bc:	00c12083          	lw	ra,12(sp)
 1c0:	00812403          	lw	s0,8(sp)
 1c4:	01010113          	addi	sp,sp,16
 1c8:	00008067          	ret

Disassembly of section .text.featurize:

000001cc <featurize>:
 1cc:	fe010113          	addi	sp,sp,-32
 1d0:	00112e23          	sw	ra,28(sp)
 1d4:	00812c23          	sw	s0,24(sp)
 1d8:	00912a23          	sw	s1,20(sp)
 1dc:	01212823          	sw	s2,16(sp)
 1e0:	01312623          	sw	s3,12(sp)
 1e4:	01412423          	sw	s4,8(sp)
 1e8:	01512223          	sw	s5,4(sp)
 1ec:	01612023          	sw	s6,0(sp)
 1f0:	00050913          	mv	s2,a0
 1f4:	00958813          	addi	a6,a1,9
 1f8:	00058793          	mv	a5,a1
 1fc:	00000413          	li	s0,0
 200:	00000493          	li	s1,0
 204:	00000513          	li	a0,0
 208:	0007c703          	lbu	a4,0(a5)
 20c:	00a70533          	add	a0,a4,a0
 210:	01851513          	slli	a0,a0,0x18
 214:	41855513          	srai	a0,a0,0x18
 218:	0017c703          	lbu	a4,1(a5)
 21c:	009704b3          	add	s1,a4,s1
 220:	01849493          	slli	s1,s1,0x18
 224:	4184d493          	srai	s1,s1,0x18
 228:	0027c703          	lbu	a4,2(a5)
 22c:	00870433          	add	s0,a4,s0
 230:	01841413          	slli	s0,s0,0x18
 234:	41845413          	srai	s0,s0,0x18
 238:	00378793          	addi	a5,a5,3
 23c:	fd0796e3          	bne	a5,a6,208 <featurize+0x3c>
 240:	40255513          	srai	a0,a0,0x2
 244:	4024d493          	srai	s1,s1,0x2
 248:	40245413          	srai	s0,s0,0x2
 24c:	00000713          	li	a4,0
 250:	00000693          	li	a3,0
 254:	00000613          	li	a2,0
 258:	0380006f          	j	290 <featurize+0xc4>
 25c:	40f507b3          	sub	a5,a0,a5
 260:	0ff7f793          	zext.b	a5,a5
 264:	0440006f          	j	2a8 <featurize+0xdc>
 268:	40f487b3          	sub	a5,s1,a5
 26c:	0ff7f793          	zext.b	a5,a5
 270:	0580006f          	j	2c8 <featurize+0xfc>
 274:	40f407b3          	sub	a5,s0,a5
 278:	0ff7f793          	zext.b	a5,a5
 27c:	00f70733          	add	a4,a4,a5
 280:	01871713          	slli	a4,a4,0x18
 284:	41875713          	srai	a4,a4,0x18
 288:	00358593          	addi	a1,a1,3
 28c:	07058063          	beq	a1,a6,2ec <featurize+0x120>
 290:	0ff67613          	zext.b	a2,a2
 294:	00058893          	mv	a7,a1
 298:	00058783          	lb	a5,0(a1)
 29c:	fcf550e3          	bge	a0,a5,25c <featurize+0x90>
 2a0:	40a787b3          	sub	a5,a5,a0
 2a4:	0ff7f793          	zext.b	a5,a5
 2a8:	00f60633          	add	a2,a2,a5
 2ac:	01861613          	slli	a2,a2,0x18
 2b0:	41865613          	srai	a2,a2,0x18
 2b4:	0ff6f693          	zext.b	a3,a3
 2b8:	00188783          	lb	a5,1(a7)
 2bc:	faf4d6e3          	bge	s1,a5,268 <featurize+0x9c>
 2c0:	409787b3          	sub	a5,a5,s1
 2c4:	0ff7f793          	zext.b	a5,a5
 2c8:	00f686b3          	add	a3,a3,a5
 2cc:	01869693          	slli	a3,a3,0x18
 2d0:	4186d693          	srai	a3,a3,0x18
 2d4:	0ff77713          	zext.b	a4,a4
 2d8:	00288783          	lb	a5,2(a7)
 2dc:	f8f45ce3          	bge	s0,a5,274 <featurize+0xa8>
 2e0:	408787b3          	sub	a5,a5,s0
 2e4:	0ff7f793          	zext.b	a5,a5
 2e8:	f95ff06f          	j	27c <featurize+0xb0>
 2ec:	40265a93          	srai	s5,a2,0x2
 2f0:	4026da13          	srai	s4,a3,0x2
 2f4:	40275993          	srai	s3,a4,0x2
 2f8:	00050593          	mv	a1,a0
 2fc:	590000ef          	jal	88c <__mulsi3>
 300:	00050b13          	mv	s6,a0
 304:	00048593          	mv	a1,s1
 308:	00048513          	mv	a0,s1
 30c:	580000ef          	jal	88c <__mulsi3>
 310:	00ab04b3          	add	s1,s6,a0
 314:	00040593          	mv	a1,s0
 318:	00040513          	mv	a0,s0
 31c:	570000ef          	jal	88c <__mulsi3>
 320:	00a484b3          	add	s1,s1,a0
 324:	01049493          	slli	s1,s1,0x10
 328:	0104d493          	srli	s1,s1,0x10
 32c:	00992023          	sw	s1,0(s2)
 330:	000a8593          	mv	a1,s5
 334:	000a8513          	mv	a0,s5
 338:	554000ef          	jal	88c <__mulsi3>
 33c:	00050413          	mv	s0,a0
 340:	000a0593          	mv	a1,s4
 344:	000a0513          	mv	a0,s4
 348:	544000ef          	jal	88c <__mulsi3>
 34c:	00a40433          	add	s0,s0,a0
 350:	00098593          	mv	a1,s3
 354:	00098513          	mv	a0,s3
 358:	534000ef          	jal	88c <__mulsi3>
 35c:	00a40433          	add	s0,s0,a0
 360:	01041413          	slli	s0,s0,0x10
 364:	01045413          	srli	s0,s0,0x10
 368:	00892223          	sw	s0,4(s2)
 36c:	01c12083          	lw	ra,28(sp)
 370:	01812403          	lw	s0,24(sp)
 374:	01412483          	lw	s1,20(sp)
 378:	01012903          	lw	s2,16(sp)
 37c:	00c12983          	lw	s3,12(sp)
 380:	00812a03          	lw	s4,8(sp)
 384:	00412a83          	lw	s5,4(sp)
 388:	00012b03          	lw	s6,0(sp)
 38c:	02010113          	addi	sp,sp,32
 390:	00008067          	ret

Disassembly of section .text.classify:

00000394 <classify>:
 394:	00052683          	lw	a3,0(a0)
 398:	00452703          	lw	a4,4(a0)
 39c:	00058793          	mv	a5,a1
 3a0:	04058593          	addi	a1,a1,64
 3a4:	00000613          	li	a2,0
 3a8:	00000513          	li	a0,0
 3ac:	0280006f          	j	3d4 <classify+0x40>
 3b0:	00160613          	addi	a2,a2,1
 3b4:	01061613          	slli	a2,a2,0x10
 3b8:	41065613          	srai	a2,a2,0x10
 3bc:	06c0006f          	j	428 <classify+0x94>
 3c0:	00160613          	addi	a2,a2,1
 3c4:	01061613          	slli	a2,a2,0x10
 3c8:	41065613          	srai	a2,a2,0x10
 3cc:	00878793          	addi	a5,a5,8
 3d0:	06b78663          	beq	a5,a1,43c <classify+0xa8>
 3d4:	00078813          	mv	a6,a5
 3d8:	0007a883          	lw	a7,0(a5)
 3dc:	41168eb3          	sub	t4,a3,a7
 3e0:	0116f463          	bgeu	a3,a7,3e8 <classify+0x54>
 3e4:	40d88eb3          	sub	t4,a7,a3
 3e8:	00482883          	lw	a7,4(a6)
 3ec:	41170333          	sub	t1,a4,a7
 3f0:	01177463          	bgeu	a4,a7,3f8 <classify+0x64>
 3f4:	40e88333          	sub	t1,a7,a4
 3f8:	04082883          	lw	a7,64(a6)
 3fc:	41168e33          	sub	t3,a3,a7
 400:	0116f463          	bgeu	a3,a7,408 <classify+0x74>
 404:	40d88e33          	sub	t3,a7,a3
 408:	04482803          	lw	a6,68(a6)
 40c:	410708b3          	sub	a7,a4,a6
 410:	01077463          	bgeu	a4,a6,418 <classify+0x84>
 414:	40e808b3          	sub	a7,a6,a4
 418:	f9de5ce3          	bge	t3,t4,3b0 <classify+0x1c>
 41c:	00150513          	addi	a0,a0,1
 420:	01051513          	slli	a0,a0,0x10
 424:	41055513          	srai	a0,a0,0x10
 428:	f868dce3          	bge	a7,t1,3c0 <classify+0x2c>
 42c:	00150513          	addi	a0,a0,1
 430:	01051513          	slli	a0,a0,0x10
 434:	41055513          	srai	a0,a0,0x10
 438:	f95ff06f          	j	3cc <classify+0x38>
 43c:	00a62533          	slt	a0,a2,a0
 440:	00008067          	ret

Disassembly of section .text.record_stats:

00000444 <record_stats>:
 444:	ff010113          	addi	sp,sp,-16
 448:	00112623          	sw	ra,12(sp)
 44c:	00812423          	sw	s0,8(sp)
 450:	00050413          	mv	s0,a0
 454:	00052783          	lw	a5,0(a0)
 458:	00178793          	addi	a5,a5,1
 45c:	00f52023          	sw	a5,0(a0)
 460:	04058c63          	beqz	a1,4b8 <record_stats+0x74>
 464:	00100793          	li	a5,1
 468:	00f59863          	bne	a1,a5,478 <record_stats+0x34>
 46c:	00452783          	lw	a5,4(a0)
 470:	00178793          	addi	a5,a5,1
 474:	00f52223          	sw	a5,4(a0)
 478:	07300513          	li	a0,115
 47c:	3bc000ef          	jal	838 <putchar_uart>
 480:	00842503          	lw	a0,8(s0)
 484:	3b4000ef          	jal	838 <putchar_uart>
 488:	06d00513          	li	a0,109
 48c:	3ac000ef          	jal	838 <putchar_uart>
 490:	00442503          	lw	a0,4(s0)
 494:	3a4000ef          	jal	838 <putchar_uart>
 498:	07400513          	li	a0,116
 49c:	39c000ef          	jal	838 <putchar_uart>
 4a0:	00042503          	lw	a0,0(s0)
 4a4:	394000ef          	jal	838 <putchar_uart>
 4a8:	00c12083          	lw	ra,12(sp)
 4ac:	00812403          	lw	s0,8(sp)
 4b0:	01010113          	addi	sp,sp,16
 4b4:	00008067          	ret
 4b8:	00852783          	lw	a5,8(a0)
 4bc:	00178793          	addi	a5,a5,1
 4c0:	00f52423          	sw	a5,8(a0)
 4c4:	fb5ff06f          	j	478 <record_stats+0x34>

Disassembly of section .text.print_stats:

000004c8 <print_stats>:
 4c8:	fd010113          	addi	sp,sp,-48
 4cc:	02112623          	sw	ra,44(sp)
 4d0:	02812423          	sw	s0,40(sp)
 4d4:	02912223          	sw	s1,36(sp)
 4d8:	03212023          	sw	s2,32(sp)
 4dc:	01312e23          	sw	s3,28(sp)
 4e0:	01412c23          	sw	s4,24(sp)
 4e4:	00050493          	mv	s1,a0
 4e8:	00852403          	lw	s0,8(a0)
 4ec:	00052983          	lw	s3,0(a0)
 4f0:	00141513          	slli	a0,s0,0x1
 4f4:	00850533          	add	a0,a0,s0
 4f8:	00351513          	slli	a0,a0,0x3
 4fc:	00850533          	add	a0,a0,s0
 500:	00098593          	mv	a1,s3
 504:	00251513          	slli	a0,a0,0x2
 508:	460000ef          	jal	968 <__udivsi3>
 50c:	01051a13          	slli	s4,a0,0x10
 510:	010a5a13          	srli	s4,s4,0x10
 514:	0044a903          	lw	s2,4(s1)
 518:	00191513          	slli	a0,s2,0x1
 51c:	01250533          	add	a0,a0,s2
 520:	00351513          	slli	a0,a0,0x3
 524:	01250533          	add	a0,a0,s2
 528:	00098593          	mv	a1,s3
 52c:	00251513          	slli	a0,a0,0x2
 530:	438000ef          	jal	968 <__udivsi3>
 534:	01051993          	slli	s3,a0,0x10
 538:	0109d993          	srli	s3,s3,0x10
 53c:	01240433          	add	s0,s0,s2
 540:	01041413          	slli	s0,s0,0x10
 544:	01045413          	srli	s0,s0,0x10
 548:	07300513          	li	a0,115
 54c:	2ec000ef          	jal	838 <putchar_uart>
 550:	0084a503          	lw	a0,8(s1)
 554:	2e4000ef          	jal	838 <putchar_uart>
 558:	06d00513          	li	a0,109
 55c:	2dc000ef          	jal	838 <putchar_uart>
 560:	0044a503          	lw	a0,4(s1)
 564:	2d4000ef          	jal	838 <putchar_uart>
 568:	07400513          	li	a0,116
 56c:	2cc000ef          	jal	838 <putchar_uart>
 570:	0004a503          	lw	a0,0(s1)
 574:	2c4000ef          	jal	838 <putchar_uart>
 578:	01411723          	sh	s4,14(sp)
 57c:	01311723          	sh	s3,14(sp)
 580:	00811723          	sh	s0,14(sp)
 584:	00e15783          	lhu	a5,14(sp)
 588:	02c12083          	lw	ra,44(sp)
 58c:	02812403          	lw	s0,40(sp)
 590:	02412483          	lw	s1,36(sp)
 594:	02012903          	lw	s2,32(sp)
 598:	01c12983          	lw	s3,28(sp)
 59c:	01812a03          	lw	s4,24(sp)
 5a0:	03010113          	addi	sp,sp,48
 5a4:	00008067          	ret

Disassembly of section .text.warmup_sensor:

000005a8 <warmup_sensor>:
 5a8:	00001737          	lui	a4,0x1
 5ac:	9bc72783          	lw	a5,-1604(a4) # 9bc <seed>
 5b0:	00378793          	addi	a5,a5,3
 5b4:	9af72e23          	sw	a5,-1604(a4)
 5b8:	00008067          	ret

Disassembly of section .text.train:

000005bc <train>:
 5bc:	fd010113          	addi	sp,sp,-48
 5c0:	02112623          	sw	ra,44(sp)
 5c4:	02812423          	sw	s0,40(sp)
 5c8:	02912223          	sw	s1,36(sp)
 5cc:	00050493          	mv	s1,a0
 5d0:	fd9ff0ef          	jal	5a8 <warmup_sensor>
 5d4:	00048413          	mv	s0,s1
 5d8:	04048493          	addi	s1,s1,64
 5dc:	01410513          	addi	a0,sp,20
 5e0:	ab5ff0ef          	jal	94 <acquire_window>
 5e4:	01410513          	addi	a0,sp,20
 5e8:	b29ff0ef          	jal	110 <transform>
 5ec:	01410593          	addi	a1,sp,20
 5f0:	00c10513          	addi	a0,sp,12
 5f4:	bd9ff0ef          	jal	1cc <featurize>
 5f8:	00c12783          	lw	a5,12(sp)
 5fc:	00f42023          	sw	a5,0(s0)
 600:	01012783          	lw	a5,16(sp)
 604:	00f42223          	sw	a5,4(s0)
 608:	00840413          	addi	s0,s0,8
 60c:	fc9418e3          	bne	s0,s1,5dc <train+0x20>
 610:	02c12083          	lw	ra,44(sp)
 614:	02812403          	lw	s0,40(sp)
 618:	02412483          	lw	s1,36(sp)
 61c:	03010113          	addi	sp,sp,48
 620:	00008067          	ret

Disassembly of section .text.recognize:

00000624 <recognize>:
 624:	fd010113          	addi	sp,sp,-48
 628:	02112623          	sw	ra,44(sp)
 62c:	02812423          	sw	s0,40(sp)
 630:	02912223          	sw	s1,36(sp)
 634:	00050493          	mv	s1,a0
 638:	00012a23          	sw	zero,20(sp)
 63c:	00012e23          	sw	zero,28(sp)
 640:	00012c23          	sw	zero,24(sp)
 644:	04000413          	li	s0,64
 648:	00810513          	addi	a0,sp,8
 64c:	a49ff0ef          	jal	94 <acquire_window>
 650:	00810513          	addi	a0,sp,8
 654:	abdff0ef          	jal	110 <transform>
 658:	00810593          	addi	a1,sp,8
 65c:	00010513          	mv	a0,sp
 660:	b6dff0ef          	jal	1cc <featurize>
 664:	00048593          	mv	a1,s1
 668:	00010513          	mv	a0,sp
 66c:	d29ff0ef          	jal	394 <classify>
 670:	00050593          	mv	a1,a0
 674:	01410513          	addi	a0,sp,20
 678:	dcdff0ef          	jal	444 <record_stats>
 67c:	fff40793          	addi	a5,s0,-1
 680:	01079413          	slli	s0,a5,0x10
 684:	01045413          	srli	s0,s0,0x10
 688:	01079713          	slli	a4,a5,0x10
 68c:	01075713          	srli	a4,a4,0x10
 690:	fa071ce3          	bnez	a4,648 <recognize+0x24>
 694:	01410513          	addi	a0,sp,20
 698:	e31ff0ef          	jal	4c8 <print_stats>
 69c:	02c12083          	lw	ra,44(sp)
 6a0:	02812403          	lw	s0,40(sp)
 6a4:	02412483          	lw	s1,36(sp)
 6a8:	03010113          	addi	sp,sp,48
 6ac:	00008067          	ret

Disassembly of section .text.select_mode:

000006b0 <select_mode>:
 6b0:	00040737          	lui	a4,0x40
 6b4:	00275783          	lhu	a5,2(a4) # 40002 <count>
 6b8:	00178793          	addi	a5,a5,1
 6bc:	01079793          	slli	a5,a5,0x10
 6c0:	0107d793          	srli	a5,a5,0x10
 6c4:	00f71123          	sh	a5,2(a4)
 6c8:	02078c63          	beqz	a5,700 <select_mode+0x50>
 6cc:	00200713          	li	a4,2
 6d0:	02f77063          	bgeu	a4,a5,6f0 <select_mode+0x40>
 6d4:	00400713          	li	a4,4
 6d8:	04f77063          	bgeu	a4,a5,718 <select_mode+0x68>
 6dc:	000407b7          	lui	a5,0x40
 6e0:	00100713          	li	a4,1
 6e4:	00e78023          	sb	a4,0(a5) # 40000 <done>
 6e8:	00000513          	li	a0,0
 6ec:	00008067          	ret
 6f0:	00200793          	li	a5,2
 6f4:	0100006f          	j	704 <select_mode+0x54>
 6f8:	00300793          	li	a5,3
 6fc:	0140006f          	j	710 <select_mode+0x60>
 700:	00100793          	li	a5,1
 704:	00054703          	lbu	a4,0(a0)
 708:	fef708e3          	beq	a4,a5,6f8 <select_mode+0x48>
 70c:	00f50023          	sb	a5,0(a0)
 710:	00078513          	mv	a0,a5
 714:	00008067          	ret
 718:	00000793          	li	a5,0
 71c:	ff1ff06f          	j	70c <select_mode+0x5c>

Disassembly of section .text.benchmark_main:

00000720 <benchmark_main>:
 720:	f6010113          	addi	sp,sp,-160
 724:	08112e23          	sw	ra,156(sp)
 728:	08812c23          	sw	s0,152(sp)
 72c:	08912a23          	sw	s1,148(sp)
 730:	09212823          	sw	s2,144(sp)
 734:	0f8000ef          	jal	82c <getchar_uart>
 738:	41f55793          	srai	a5,a0,0x1f
 73c:	01e7d793          	srli	a5,a5,0x1e
 740:	00f50533          	add	a0,a0,a5
 744:	00357513          	andi	a0,a0,3
 748:	40f50533          	sub	a0,a0,a5
 74c:	08a107a3          	sb	a0,143(sp)
 750:	08000613          	li	a2,128
 754:	00000593          	li	a1,0
 758:	00c10513          	addi	a0,sp,12
 75c:	244000ef          	jal	9a0 <memset>
 760:	000407b7          	lui	a5,0x40
 764:	00079123          	sh	zero,2(a5) # 40002 <count>
 768:	000017b7          	lui	a5,0x1
 76c:	00100713          	li	a4,1
 770:	9ae7ae23          	sw	a4,-1604(a5) # 9bc <seed>
 774:	000407b7          	lui	a5,0x40
 778:	00078023          	sb	zero,0(a5) # 40000 <done>
 77c:	00078413          	mv	s0,a5
 780:	00100493          	li	s1,1
 784:	00200913          	li	s2,2
 788:	01c0006f          	j	7a4 <benchmark_main+0x84>
 78c:	00090513          	mv	a0,s2
 790:	0a8000ef          	jal	838 <putchar_uart>
 794:	00c10513          	addi	a0,sp,12
 798:	e25ff0ef          	jal	5bc <train>
 79c:	00044783          	lbu	a5,0(s0)
 7a0:	04079a63          	bnez	a5,7f4 <benchmark_main+0xd4>
 7a4:	08f10513          	addi	a0,sp,143
 7a8:	f09ff0ef          	jal	6b0 <select_mode>
 7ac:	00044783          	lbu	a5,0(s0)
 7b0:	04079263          	bnez	a5,7f4 <benchmark_main+0xd4>
 7b4:	00950c63          	beq	a0,s1,7cc <benchmark_main+0xac>
 7b8:	fd250ae3          	beq	a0,s2,78c <benchmark_main+0x6c>
 7bc:	02050263          	beqz	a0,7e0 <benchmark_main+0xc0>
 7c0:	00300513          	li	a0,3
 7c4:	074000ef          	jal	838 <putchar_uart>
 7c8:	fd5ff06f          	j	79c <benchmark_main+0x7c>
 7cc:	00048513          	mv	a0,s1
 7d0:	068000ef          	jal	838 <putchar_uart>
 7d4:	04c10513          	addi	a0,sp,76
 7d8:	de5ff0ef          	jal	5bc <train>
 7dc:	fc1ff06f          	j	79c <benchmark_main+0x7c>
 7e0:	00000513          	li	a0,0
 7e4:	054000ef          	jal	838 <putchar_uart>
 7e8:	00c10513          	addi	a0,sp,12
 7ec:	e39ff0ef          	jal	624 <recognize>
 7f0:	fadff06f          	j	79c <benchmark_main+0x7c>
 7f4:	00000513          	li	a0,0
 7f8:	09c12083          	lw	ra,156(sp)
 7fc:	09812403          	lw	s0,152(sp)
 800:	09412483          	lw	s1,148(sp)
 804:	09012903          	lw	s2,144(sp)
 808:	0a010113          	addi	sp,sp,160
 80c:	00008067          	ret

Disassembly of section .text.main:

00000810 <main>:
 810:	ff010113          	addi	sp,sp,-16
 814:	00112623          	sw	ra,12(sp)
 818:	f09ff0ef          	jal	720 <benchmark_main>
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

Disassembly of section .text.__umulsi3:

00000844 <__umulsi3>:
 844:	00050793          	mv	a5,a0
 848:	00b56863          	bltu	a0,a1,858 <__umulsi3+0x14>
 84c:	00058713          	mv	a4,a1
 850:	00050593          	mv	a1,a0
 854:	00070793          	mv	a5,a4
 858:	02078663          	beqz	a5,884 <__umulsi3+0x40>
 85c:	00000513          	li	a0,0
 860:	0100006f          	j	870 <__umulsi3+0x2c>
 864:	00159593          	slli	a1,a1,0x1
 868:	0017d793          	srli	a5,a5,0x1
 86c:	00078a63          	beqz	a5,880 <__umulsi3+0x3c>
 870:	0017f713          	andi	a4,a5,1
 874:	fe0708e3          	beqz	a4,864 <__umulsi3+0x20>
 878:	00b50533          	add	a0,a0,a1
 87c:	fe9ff06f          	j	864 <__umulsi3+0x20>
 880:	00008067          	ret
 884:	00078513          	mv	a0,a5
 888:	00008067          	ret

Disassembly of section .text.__mulsi3:

0000088c <__mulsi3>:
 88c:	ff010113          	addi	sp,sp,-16
 890:	00112623          	sw	ra,12(sp)
 894:	00054863          	bltz	a0,8a4 <__mulsi3+0x18>
 898:	0205c463          	bltz	a1,8c0 <__mulsi3+0x34>
 89c:	fa9ff0ef          	jal	844 <__umulsi3>
 8a0:	0140006f          	j	8b4 <__mulsi3+0x28>
 8a4:	40a00533          	neg	a0,a0
 8a8:	0205c263          	bltz	a1,8cc <__mulsi3+0x40>
 8ac:	f99ff0ef          	jal	844 <__umulsi3>
 8b0:	40a00533          	neg	a0,a0
 8b4:	00c12083          	lw	ra,12(sp)
 8b8:	01010113          	addi	sp,sp,16
 8bc:	00008067          	ret
 8c0:	40b005b3          	neg	a1,a1
 8c4:	f81ff0ef          	jal	844 <__umulsi3>
 8c8:	fe9ff06f          	j	8b0 <__mulsi3+0x24>
 8cc:	40b005b3          	neg	a1,a1
 8d0:	f75ff0ef          	jal	844 <__umulsi3>
 8d4:	fe1ff06f          	j	8b4 <__mulsi3+0x28>

Disassembly of section .text.__udiv_umod_si3:

000008d8 <__udiv_umod_si3>:
 8d8:	00050713          	mv	a4,a0
 8dc:	02058c63          	beqz	a1,914 <__udiv_umod_si3+0x3c>
 8e0:	06a5fc63          	bgeu	a1,a0,958 <__udiv_umod_si3+0x80>
 8e4:	0205c463          	bltz	a1,90c <__udiv_umod_si3+0x34>
 8e8:	00100793          	li	a5,1
 8ec:	00179793          	slli	a5,a5,0x1
 8f0:	00159593          	slli	a1,a1,0x1
 8f4:	00e5f463          	bgeu	a1,a4,8fc <__udiv_umod_si3+0x24>
 8f8:	fe05dae3          	bgez	a1,8ec <__udiv_umod_si3+0x14>
 8fc:	04078863          	beqz	a5,94c <__udiv_umod_si3+0x74>
 900:	00070513          	mv	a0,a4
 904:	00000713          	li	a4,0
 908:	0200006f          	j	928 <__udiv_umod_si3+0x50>
 90c:	00100793          	li	a5,1
 910:	ff1ff06f          	j	900 <__udiv_umod_si3+0x28>
 914:	00058513          	mv	a0,a1
 918:	00008067          	ret
 91c:	0017d793          	srli	a5,a5,0x1
 920:	0015d593          	srli	a1,a1,0x1
 924:	00078e63          	beqz	a5,940 <__udiv_umod_si3+0x68>
 928:	feb56ae3          	bltu	a0,a1,91c <__udiv_umod_si3+0x44>
 92c:	40b50533          	sub	a0,a0,a1
 930:	00f70733          	add	a4,a4,a5
 934:	0017d793          	srli	a5,a5,0x1
 938:	0015d593          	srli	a1,a1,0x1
 93c:	fe0514e3          	bnez	a0,924 <__udiv_umod_si3+0x4c>
 940:	02060263          	beqz	a2,964 <__udiv_umod_si3+0x8c>
 944:	00070513          	mv	a0,a4
 948:	00008067          	ret
 94c:	00070513          	mv	a0,a4
 950:	00078713          	mv	a4,a5
 954:	fedff06f          	j	940 <__udiv_umod_si3+0x68>
 958:	fe0504e3          	beqz	a0,940 <__udiv_umod_si3+0x68>
 95c:	00100793          	li	a5,1
 960:	fa1ff06f          	j	900 <__udiv_umod_si3+0x28>
 964:	00008067          	ret

Disassembly of section .text.__udivsi3:

00000968 <__udivsi3>:
 968:	ff010113          	addi	sp,sp,-16
 96c:	00112623          	sw	ra,12(sp)
 970:	00100613          	li	a2,1
 974:	f65ff0ef          	jal	8d8 <__udiv_umod_si3>
 978:	00c12083          	lw	ra,12(sp)
 97c:	01010113          	addi	sp,sp,16
 980:	00008067          	ret

Disassembly of section .text.__umodsi3:

00000984 <__umodsi3>:
 984:	ff010113          	addi	sp,sp,-16
 988:	00112623          	sw	ra,12(sp)
 98c:	00000613          	li	a2,0
 990:	f49ff0ef          	jal	8d8 <__udiv_umod_si3>
 994:	00c12083          	lw	ra,12(sp)
 998:	01010113          	addi	sp,sp,16
 99c:	00008067          	ret

Disassembly of section .text.memset:

000009a0 <memset>:
 9a0:	00050313          	mv	t1,a0
 9a4:	00060a63          	beqz	a2,9b8 <memset+0x18>
 9a8:	00b30023          	sb	a1,0(t1)
 9ac:	fff60613          	addi	a2,a2,-1
 9b0:	00130313          	addi	t1,t1,1
 9b4:	fe061ae3          	bnez	a2,9a8 <memset+0x8>
 9b8:	00008067          	ret

