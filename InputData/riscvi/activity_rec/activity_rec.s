
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/activity_rec/activity_rec.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00030237          	lui	tp,0x30
   8:	028000ef          	jal	30 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.getchar_uart:

00000018 <getchar_uart>:
  18:	400007b7          	lui	a5,0x40000
  1c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  20:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000024 <putchar_uart>:
  24:	400007b7          	lui	a5,0x40000
  28:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  2c:	00008067          	ret

Disassembly of section .text.main:

00000030 <main>:
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <count+0x1ffe8>
  34:	00112623          	sw	ra,12(sp)
  38:	101000ef          	jal	938 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.__mulsi3:

0000004c <__mulsi3>:
  4c:	00050713          	mv	a4,a0
  50:	02000793          	li	a5,32
  54:	00000513          	li	a0,0
  58:	0140006f          	j	6c <__mulsi3+0x20>
  5c:	00171713          	slli	a4,a4,0x1
  60:	0015d593          	srli	a1,a1,0x1
  64:	fff78793          	addi	a5,a5,-1
  68:	00078a63          	beqz	a5,7c <__mulsi3+0x30>
  6c:	0015f693          	andi	a3,a1,1
  70:	fe0686e3          	beqz	a3,5c <__mulsi3+0x10>
  74:	00e50533          	add	a0,a0,a4
  78:	fe5ff06f          	j	5c <__mulsi3+0x10>
  7c:	00008067          	ret

Disassembly of section .text.__udivsi3:

00000080 <__udivsi3>:
  80:	00050713          	mv	a4,a0
  84:	04058263          	beqz	a1,c8 <__udivsi3+0x48>
  88:	02000693          	li	a3,32
  8c:	00000793          	li	a5,0
  90:	00000513          	li	a0,0
  94:	00c0006f          	j	a0 <__udivsi3+0x20>
  98:	fff68693          	addi	a3,a3,-1
  9c:	02068463          	beqz	a3,c4 <__udivsi3+0x44>
  a0:	00179793          	slli	a5,a5,0x1
  a4:	01f75613          	srli	a2,a4,0x1f
  a8:	00f667b3          	or	a5,a2,a5
  ac:	00171713          	slli	a4,a4,0x1
  b0:	00151513          	slli	a0,a0,0x1
  b4:	feb7e2e3          	bltu	a5,a1,98 <__udivsi3+0x18>
  b8:	40b787b3          	sub	a5,a5,a1
  bc:	00156513          	ori	a0,a0,1
  c0:	fd9ff06f          	j	98 <__udivsi3+0x18>
  c4:	00008067          	ret
  c8:	fff00513          	li	a0,-1
  cc:	00008067          	ret

Disassembly of section .text.__umodsi3:

000000d0 <__umodsi3>:
  d0:	00050793          	mv	a5,a0
  d4:	02058c63          	beqz	a1,10c <__umodsi3+0x3c>
  d8:	02000713          	li	a4,32
  dc:	00000513          	li	a0,0
  e0:	00c0006f          	j	ec <__umodsi3+0x1c>
  e4:	fff70713          	addi	a4,a4,-1
  e8:	02070063          	beqz	a4,108 <__umodsi3+0x38>
  ec:	00151513          	slli	a0,a0,0x1
  f0:	01f7d693          	srli	a3,a5,0x1f
  f4:	00a6e533          	or	a0,a3,a0
  f8:	00179793          	slli	a5,a5,0x1
  fc:	feb564e3          	bltu	a0,a1,e4 <__umodsi3+0x14>
 100:	40b50533          	sub	a0,a0,a1
 104:	fe1ff06f          	j	e4 <__umodsi3+0x14>
 108:	00008067          	ret
 10c:	00008067          	ret

Disassembly of section .text.isqrt:

00000110 <isqrt>:
 110:	00800793          	li	a5,8
 114:	000046b7          	lui	a3,0x4
 118:	00000713          	li	a4,0
 11c:	0180006f          	j	134 <isqrt+0x24>
 120:	00175713          	srli	a4,a4,0x1
 124:	0026d693          	srli	a3,a3,0x2
 128:	fff78793          	addi	a5,a5,-1
 12c:	0ff7f793          	zext.b	a5,a5
 130:	00078e63          	beqz	a5,14c <isqrt+0x3c>
 134:	00d70633          	add	a2,a4,a3
 138:	fec564e3          	bltu	a0,a2,120 <isqrt+0x10>
 13c:	40c50533          	sub	a0,a0,a2
 140:	00175713          	srli	a4,a4,0x1
 144:	00d70733          	add	a4,a4,a3
 148:	fddff06f          	j	124 <isqrt+0x14>
 14c:	01071513          	slli	a0,a4,0x10
 150:	01055513          	srli	a0,a0,0x10
 154:	00008067          	ret

Disassembly of section .text.accel_sample:

00000158 <accel_sample>:
 158:	ff010113          	addi	sp,sp,-16
 15c:	00112623          	sw	ra,12(sp)
 160:	00812423          	sw	s0,8(sp)
 164:	00912223          	sw	s1,4(sp)
 168:	00058413          	mv	s0,a1
 16c:	05500593          	li	a1,85
 170:	f61ff0ef          	jal	d0 <__umodsi3>
 174:	00451793          	slli	a5,a0,0x4
 178:	00a78533          	add	a0,a5,a0
 17c:	05500593          	li	a1,85
 180:	01051513          	slli	a0,a0,0x10
 184:	01055513          	srli	a0,a0,0x10
 188:	f49ff0ef          	jal	d0 <__umodsi3>
 18c:	01051493          	slli	s1,a0,0x10
 190:	0104d493          	srli	s1,s1,0x10
 194:	00449513          	slli	a0,s1,0x4
 198:	00a48533          	add	a0,s1,a0
 19c:	05500593          	li	a1,85
 1a0:	01051513          	slli	a0,a0,0x10
 1a4:	01055513          	srli	a0,a0,0x10
 1a8:	f29ff0ef          	jal	d0 <__umodsi3>
 1ac:	01051513          	slli	a0,a0,0x10
 1b0:	01055513          	srli	a0,a0,0x10
 1b4:	00940023          	sb	s1,0(s0)
 1b8:	00a400a3          	sb	a0,1(s0)
 1bc:	00451793          	slli	a5,a0,0x4
 1c0:	00f50533          	add	a0,a0,a5
 1c4:	05500593          	li	a1,85
 1c8:	01051513          	slli	a0,a0,0x10
 1cc:	01055513          	srli	a0,a0,0x10
 1d0:	f01ff0ef          	jal	d0 <__umodsi3>
 1d4:	00a40123          	sb	a0,2(s0)
 1d8:	00c12083          	lw	ra,12(sp)
 1dc:	00812403          	lw	s0,8(sp)
 1e0:	00412483          	lw	s1,4(sp)
 1e4:	01010113          	addi	sp,sp,16
 1e8:	00008067          	ret

Disassembly of section .text.acquire_window:

000001ec <acquire_window>:
 1ec:	fd010113          	addi	sp,sp,-48
 1f0:	02112623          	sw	ra,44(sp)
 1f4:	02812423          	sw	s0,40(sp)
 1f8:	02912223          	sw	s1,36(sp)
 1fc:	03212023          	sw	s2,32(sp)
 200:	01312e23          	sw	s3,28(sp)
 204:	00050413          	mv	s0,a0
 208:	00950993          	addi	s3,a0,9
 20c:	00040937          	lui	s2,0x40
 210:	00492483          	lw	s1,4(s2) # 40004 <seed>
 214:	00c10593          	addi	a1,sp,12
 218:	01049513          	slli	a0,s1,0x10
 21c:	01055513          	srli	a0,a0,0x10
 220:	f39ff0ef          	jal	158 <accel_sample>
 224:	00148493          	addi	s1,s1,1
 228:	00992223          	sw	s1,4(s2)
 22c:	00c10503          	lb	a0,12(sp)
 230:	df5ff0ef          	jal	24 <putchar_uart>
 234:	00d10503          	lb	a0,13(sp)
 238:	dedff0ef          	jal	24 <putchar_uart>
 23c:	00e10503          	lb	a0,14(sp)
 240:	de5ff0ef          	jal	24 <putchar_uart>
 244:	00c14783          	lbu	a5,12(sp)
 248:	00f40023          	sb	a5,0(s0)
 24c:	00d14783          	lbu	a5,13(sp)
 250:	00f400a3          	sb	a5,1(s0)
 254:	00e14783          	lbu	a5,14(sp)
 258:	00f40123          	sb	a5,2(s0)
 25c:	00340413          	addi	s0,s0,3
 260:	fb3418e3          	bne	s0,s3,210 <acquire_window+0x24>
 264:	02c12083          	lw	ra,44(sp)
 268:	02812403          	lw	s0,40(sp)
 26c:	02412483          	lw	s1,36(sp)
 270:	02012903          	lw	s2,32(sp)
 274:	01c12983          	lw	s3,28(sp)
 278:	03010113          	addi	sp,sp,48
 27c:	00008067          	ret

Disassembly of section .text.transform:

00000280 <transform>:
 280:	fe010113          	addi	sp,sp,-32
 284:	00112e23          	sw	ra,28(sp)
 288:	00812c23          	sw	s0,24(sp)
 28c:	00912a23          	sw	s1,20(sp)
 290:	01212823          	sw	s2,16(sp)
 294:	01312623          	sw	s3,12(sp)
 298:	01412423          	sw	s4,8(sp)
 29c:	00050913          	mv	s2,a0
 2a0:	05400513          	li	a0,84
 2a4:	d81ff0ef          	jal	24 <putchar_uart>
 2a8:	00090493          	mv	s1,s2
 2ac:	00990913          	addi	s2,s2,9
 2b0:	00900a13          	li	s4,9
 2b4:	00a00993          	li	s3,10
 2b8:	0680006f          	j	320 <transform+0xa0>
 2bc:	05400513          	li	a0,84
 2c0:	d65ff0ef          	jal	24 <putchar_uart>
 2c4:	00040503          	lb	a0,0(s0)
 2c8:	d5dff0ef          	jal	24 <putchar_uart>
 2cc:	00140503          	lb	a0,1(s0)
 2d0:	d55ff0ef          	jal	24 <putchar_uart>
 2d4:	00240503          	lb	a0,2(s0)
 2d8:	d4dff0ef          	jal	24 <putchar_uart>
 2dc:	00040783          	lb	a5,0(s0)
 2e0:	00f9a733          	slt	a4,s3,a5
 2e4:	40e00733          	neg	a4,a4
 2e8:	00e7f7b3          	and	a5,a5,a4
 2ec:	00f40023          	sb	a5,0(s0)
 2f0:	00140783          	lb	a5,1(s0)
 2f4:	00f9a733          	slt	a4,s3,a5
 2f8:	40e00733          	neg	a4,a4
 2fc:	00e7f7b3          	and	a5,a5,a4
 300:	00f400a3          	sb	a5,1(s0)
 304:	00240783          	lb	a5,2(s0)
 308:	00f9a733          	slt	a4,s3,a5
 30c:	40e00733          	neg	a4,a4
 310:	00e7f7b3          	and	a5,a5,a4
 314:	00f40123          	sb	a5,2(s0)
 318:	00348493          	addi	s1,s1,3
 31c:	03248263          	beq	s1,s2,340 <transform+0xc0>
 320:	00048413          	mv	s0,s1
 324:	00048783          	lb	a5,0(s1)
 328:	f8fa5ae3          	bge	s4,a5,2bc <transform+0x3c>
 32c:	00148783          	lb	a5,1(s1)
 330:	f8fa56e3          	bge	s4,a5,2bc <transform+0x3c>
 334:	00248783          	lb	a5,2(s1)
 338:	fefa40e3          	blt	s4,a5,318 <transform+0x98>
 33c:	f81ff06f          	j	2bc <transform+0x3c>
 340:	01c12083          	lw	ra,28(sp)
 344:	01812403          	lw	s0,24(sp)
 348:	01412483          	lw	s1,20(sp)
 34c:	01012903          	lw	s2,16(sp)
 350:	00c12983          	lw	s3,12(sp)
 354:	00812a03          	lw	s4,8(sp)
 358:	02010113          	addi	sp,sp,32
 35c:	00008067          	ret

Disassembly of section .text.featurize:

00000360 <featurize>:
 360:	fe010113          	addi	sp,sp,-32
 364:	00112e23          	sw	ra,28(sp)
 368:	00812c23          	sw	s0,24(sp)
 36c:	00912a23          	sw	s1,20(sp)
 370:	01212823          	sw	s2,16(sp)
 374:	01312623          	sw	s3,12(sp)
 378:	01412423          	sw	s4,8(sp)
 37c:	01512223          	sw	s5,4(sp)
 380:	01612023          	sw	s6,0(sp)
 384:	00050a93          	mv	s5,a0
 388:	00958613          	addi	a2,a1,9
 38c:	00058793          	mv	a5,a1
 390:	00000413          	li	s0,0
 394:	00000493          	li	s1,0
 398:	00000913          	li	s2,0
 39c:	0007c703          	lbu	a4,0(a5)
 3a0:	01270933          	add	s2,a4,s2
 3a4:	01891913          	slli	s2,s2,0x18
 3a8:	41895913          	srai	s2,s2,0x18
 3ac:	0017c703          	lbu	a4,1(a5)
 3b0:	009704b3          	add	s1,a4,s1
 3b4:	01849493          	slli	s1,s1,0x18
 3b8:	4184d493          	srai	s1,s1,0x18
 3bc:	0027c703          	lbu	a4,2(a5)
 3c0:	00870433          	add	s0,a4,s0
 3c4:	01841413          	slli	s0,s0,0x18
 3c8:	41845413          	srai	s0,s0,0x18
 3cc:	00378793          	addi	a5,a5,3
 3d0:	fcc796e3          	bne	a5,a2,39c <featurize+0x3c>
 3d4:	40295913          	srai	s2,s2,0x2
 3d8:	4024d493          	srai	s1,s1,0x2
 3dc:	40245413          	srai	s0,s0,0x2
 3e0:	00000793          	li	a5,0
 3e4:	00000713          	li	a4,0
 3e8:	00000513          	li	a0,0
 3ec:	0380006f          	j	424 <featurize+0xc4>
 3f0:	40d906b3          	sub	a3,s2,a3
 3f4:	0ff6f693          	zext.b	a3,a3
 3f8:	0440006f          	j	43c <featurize+0xdc>
 3fc:	40d486b3          	sub	a3,s1,a3
 400:	0ff6f693          	zext.b	a3,a3
 404:	0580006f          	j	45c <featurize+0xfc>
 408:	40d406b3          	sub	a3,s0,a3
 40c:	0ff6f693          	zext.b	a3,a3
 410:	00d787b3          	add	a5,a5,a3
 414:	01879793          	slli	a5,a5,0x18
 418:	4187d793          	srai	a5,a5,0x18
 41c:	00358593          	addi	a1,a1,3
 420:	06c58063          	beq	a1,a2,480 <featurize+0x120>
 424:	0ff57513          	zext.b	a0,a0
 428:	00058813          	mv	a6,a1
 42c:	00058683          	lb	a3,0(a1)
 430:	fcd950e3          	bge	s2,a3,3f0 <featurize+0x90>
 434:	412686b3          	sub	a3,a3,s2
 438:	0ff6f693          	zext.b	a3,a3
 43c:	00d50533          	add	a0,a0,a3
 440:	01851513          	slli	a0,a0,0x18
 444:	41855513          	srai	a0,a0,0x18
 448:	0ff77713          	zext.b	a4,a4
 44c:	00180683          	lb	a3,1(a6)
 450:	fad4d6e3          	bge	s1,a3,3fc <featurize+0x9c>
 454:	409686b3          	sub	a3,a3,s1
 458:	0ff6f693          	zext.b	a3,a3
 45c:	00d70733          	add	a4,a4,a3
 460:	01871713          	slli	a4,a4,0x18
 464:	41875713          	srai	a4,a4,0x18
 468:	0ff7f793          	zext.b	a5,a5
 46c:	00280683          	lb	a3,2(a6)
 470:	f8d45ce3          	bge	s0,a3,408 <featurize+0xa8>
 474:	408686b3          	sub	a3,a3,s0
 478:	0ff6f693          	zext.b	a3,a3
 47c:	f95ff06f          	j	410 <featurize+0xb0>
 480:	40255513          	srai	a0,a0,0x2
 484:	40275a13          	srai	s4,a4,0x2
 488:	4027d993          	srai	s3,a5,0x2
 48c:	00050593          	mv	a1,a0
 490:	bbdff0ef          	jal	4c <__mulsi3>
 494:	00050b13          	mv	s6,a0
 498:	000a0593          	mv	a1,s4
 49c:	000a0513          	mv	a0,s4
 4a0:	badff0ef          	jal	4c <__mulsi3>
 4a4:	00ab0b33          	add	s6,s6,a0
 4a8:	00098593          	mv	a1,s3
 4ac:	00098513          	mv	a0,s3
 4b0:	b9dff0ef          	jal	4c <__mulsi3>
 4b4:	00ab09b3          	add	s3,s6,a0
 4b8:	01099993          	slli	s3,s3,0x10
 4bc:	0109d993          	srli	s3,s3,0x10
 4c0:	00090593          	mv	a1,s2
 4c4:	00090513          	mv	a0,s2
 4c8:	b85ff0ef          	jal	4c <__mulsi3>
 4cc:	00050913          	mv	s2,a0
 4d0:	00048593          	mv	a1,s1
 4d4:	00048513          	mv	a0,s1
 4d8:	b75ff0ef          	jal	4c <__mulsi3>
 4dc:	00a90933          	add	s2,s2,a0
 4e0:	00040593          	mv	a1,s0
 4e4:	00040513          	mv	a0,s0
 4e8:	b65ff0ef          	jal	4c <__mulsi3>
 4ec:	00a90533          	add	a0,s2,a0
 4f0:	01051513          	slli	a0,a0,0x10
 4f4:	01055513          	srli	a0,a0,0x10
 4f8:	c19ff0ef          	jal	110 <isqrt>
 4fc:	00050413          	mv	s0,a0
 500:	00aaa023          	sw	a0,0(s5)
 504:	00098513          	mv	a0,s3
 508:	c09ff0ef          	jal	110 <isqrt>
 50c:	00aaa223          	sw	a0,4(s5)
 510:	00040513          	mv	a0,s0
 514:	b11ff0ef          	jal	24 <putchar_uart>
 518:	004aa503          	lw	a0,4(s5)
 51c:	b09ff0ef          	jal	24 <putchar_uart>
 520:	01c12083          	lw	ra,28(sp)
 524:	01812403          	lw	s0,24(sp)
 528:	01412483          	lw	s1,20(sp)
 52c:	01012903          	lw	s2,16(sp)
 530:	00c12983          	lw	s3,12(sp)
 534:	00812a03          	lw	s4,8(sp)
 538:	00412a83          	lw	s5,4(sp)
 53c:	00012b03          	lw	s6,0(sp)
 540:	02010113          	addi	sp,sp,32
 544:	00008067          	ret

Disassembly of section .text.classify:

00000548 <classify>:
 548:	ff010113          	addi	sp,sp,-16
 54c:	00112623          	sw	ra,12(sp)
 550:	00812423          	sw	s0,8(sp)
 554:	00052603          	lw	a2,0(a0)
 558:	00452683          	lw	a3,4(a0)
 55c:	00058713          	mv	a4,a1
 560:	01858593          	addi	a1,a1,24
 564:	00000513          	li	a0,0
 568:	00000793          	li	a5,0
 56c:	0280006f          	j	594 <classify+0x4c>
 570:	00150513          	addi	a0,a0,1
 574:	01051513          	slli	a0,a0,0x10
 578:	41055513          	srai	a0,a0,0x10
 57c:	06c0006f          	j	5e8 <classify+0xa0>
 580:	00150513          	addi	a0,a0,1
 584:	01051513          	slli	a0,a0,0x10
 588:	41055513          	srai	a0,a0,0x10
 58c:	00870713          	addi	a4,a4,8
 590:	06b70663          	beq	a4,a1,5fc <classify+0xb4>
 594:	00070813          	mv	a6,a4
 598:	00072883          	lw	a7,0(a4)
 59c:	41160eb3          	sub	t4,a2,a7
 5a0:	01167463          	bgeu	a2,a7,5a8 <classify+0x60>
 5a4:	40c88eb3          	sub	t4,a7,a2
 5a8:	00482883          	lw	a7,4(a6)
 5ac:	41168333          	sub	t1,a3,a7
 5b0:	0116f463          	bgeu	a3,a7,5b8 <classify+0x70>
 5b4:	40d88333          	sub	t1,a7,a3
 5b8:	01882883          	lw	a7,24(a6)
 5bc:	41160e33          	sub	t3,a2,a7
 5c0:	01167463          	bgeu	a2,a7,5c8 <classify+0x80>
 5c4:	40c88e33          	sub	t3,a7,a2
 5c8:	01c82803          	lw	a6,28(a6)
 5cc:	410688b3          	sub	a7,a3,a6
 5d0:	0106f463          	bgeu	a3,a6,5d8 <classify+0x90>
 5d4:	40d808b3          	sub	a7,a6,a3
 5d8:	f9de5ce3          	bge	t3,t4,570 <classify+0x28>
 5dc:	00178793          	addi	a5,a5,1
 5e0:	01079793          	slli	a5,a5,0x10
 5e4:	4107d793          	srai	a5,a5,0x10
 5e8:	f868dce3          	bge	a7,t1,580 <classify+0x38>
 5ec:	00178793          	addi	a5,a5,1
 5f0:	01079793          	slli	a5,a5,0x10
 5f4:	4107d793          	srai	a5,a5,0x10
 5f8:	f95ff06f          	j	58c <classify+0x44>
 5fc:	00f52433          	slt	s0,a0,a5
 600:	00040513          	mv	a0,s0
 604:	a21ff0ef          	jal	24 <putchar_uart>
 608:	00040513          	mv	a0,s0
 60c:	00c12083          	lw	ra,12(sp)
 610:	00812403          	lw	s0,8(sp)
 614:	01010113          	addi	sp,sp,16
 618:	00008067          	ret

Disassembly of section .text.record_stats:

0000061c <record_stats>:
 61c:	00052783          	lw	a5,0(a0)
 620:	00178793          	addi	a5,a5,1
 624:	00f52023          	sw	a5,0(a0)
 628:	00058e63          	beqz	a1,644 <record_stats+0x28>
 62c:	00100793          	li	a5,1
 630:	02f59063          	bne	a1,a5,650 <record_stats+0x34>
 634:	00452783          	lw	a5,4(a0)
 638:	00178793          	addi	a5,a5,1
 63c:	00f52223          	sw	a5,4(a0)
 640:	00008067          	ret
 644:	00852783          	lw	a5,8(a0)
 648:	00178793          	addi	a5,a5,1
 64c:	00f52423          	sw	a5,8(a0)
 650:	00008067          	ret

Disassembly of section .text.print_stats:

00000654 <print_stats>:
 654:	fd010113          	addi	sp,sp,-48
 658:	02112623          	sw	ra,44(sp)
 65c:	02812423          	sw	s0,40(sp)
 660:	02912223          	sw	s1,36(sp)
 664:	03212023          	sw	s2,32(sp)
 668:	01312e23          	sw	s3,28(sp)
 66c:	01412c23          	sw	s4,24(sp)
 670:	01512a23          	sw	s5,20(sp)
 674:	01612823          	sw	s6,16(sp)
 678:	00050493          	mv	s1,a0
 67c:	00852903          	lw	s2,8(a0)
 680:	00052983          	lw	s3,0(a0)
 684:	00191513          	slli	a0,s2,0x1
 688:	01250533          	add	a0,a0,s2
 68c:	00351513          	slli	a0,a0,0x3
 690:	01250533          	add	a0,a0,s2
 694:	00098593          	mv	a1,s3
 698:	00251513          	slli	a0,a0,0x2
 69c:	9e5ff0ef          	jal	80 <__udivsi3>
 6a0:	00050a13          	mv	s4,a0
 6a4:	01051a93          	slli	s5,a0,0x10
 6a8:	010ada93          	srli	s5,s5,0x10
 6ac:	0044a403          	lw	s0,4(s1)
 6b0:	00141793          	slli	a5,s0,0x1
 6b4:	008787b3          	add	a5,a5,s0
 6b8:	00379793          	slli	a5,a5,0x3
 6bc:	008787b3          	add	a5,a5,s0
 6c0:	00098593          	mv	a1,s3
 6c4:	00279513          	slli	a0,a5,0x2
 6c8:	9b9ff0ef          	jal	80 <__udivsi3>
 6cc:	00050993          	mv	s3,a0
 6d0:	01051b13          	slli	s6,a0,0x10
 6d4:	010b5b13          	srli	s6,s6,0x10
 6d8:	00890433          	add	s0,s2,s0
 6dc:	01041413          	slli	s0,s0,0x10
 6e0:	01045413          	srli	s0,s0,0x10
 6e4:	00090513          	mv	a0,s2
 6e8:	93dff0ef          	jal	24 <putchar_uart>
 6ec:	00010937          	lui	s2,0x10
 6f0:	fff90913          	addi	s2,s2,-1 # ffff <__rodata_end+0xf5c7>
 6f4:	012a7533          	and	a0,s4,s2
 6f8:	92dff0ef          	jal	24 <putchar_uart>
 6fc:	0044a503          	lw	a0,4(s1)
 700:	925ff0ef          	jal	24 <putchar_uart>
 704:	0129f533          	and	a0,s3,s2
 708:	91dff0ef          	jal	24 <putchar_uart>
 70c:	0004a503          	lw	a0,0(s1)
 710:	915ff0ef          	jal	24 <putchar_uart>
 714:	00040513          	mv	a0,s0
 718:	90dff0ef          	jal	24 <putchar_uart>
 71c:	01511723          	sh	s5,14(sp)
 720:	01611723          	sh	s6,14(sp)
 724:	00811723          	sh	s0,14(sp)
 728:	00e15783          	lhu	a5,14(sp)
 72c:	02c12083          	lw	ra,44(sp)
 730:	02812403          	lw	s0,40(sp)
 734:	02412483          	lw	s1,36(sp)
 738:	02012903          	lw	s2,32(sp)
 73c:	01c12983          	lw	s3,28(sp)
 740:	01812a03          	lw	s4,24(sp)
 744:	01412a83          	lw	s5,20(sp)
 748:	01012b03          	lw	s6,16(sp)
 74c:	03010113          	addi	sp,sp,48
 750:	00008067          	ret

Disassembly of section .text.warmup_sensor:

00000754 <warmup_sensor>:
 754:	ff010113          	addi	sp,sp,-16
 758:	00112623          	sw	ra,12(sp)
 75c:	05700513          	li	a0,87
 760:	8c5ff0ef          	jal	24 <putchar_uart>
 764:	00040737          	lui	a4,0x40
 768:	00472783          	lw	a5,4(a4) # 40004 <seed>
 76c:	00278793          	addi	a5,a5,2
 770:	00f72223          	sw	a5,4(a4)
 774:	00c12083          	lw	ra,12(sp)
 778:	01010113          	addi	sp,sp,16
 77c:	00008067          	ret

Disassembly of section .text.train:

00000780 <train>:
 780:	fd010113          	addi	sp,sp,-48
 784:	02112623          	sw	ra,44(sp)
 788:	02812423          	sw	s0,40(sp)
 78c:	02912223          	sw	s1,36(sp)
 790:	00050493          	mv	s1,a0
 794:	fc1ff0ef          	jal	754 <warmup_sensor>
 798:	00048413          	mv	s0,s1
 79c:	01848493          	addi	s1,s1,24
 7a0:	01410513          	addi	a0,sp,20
 7a4:	a49ff0ef          	jal	1ec <acquire_window>
 7a8:	01410513          	addi	a0,sp,20
 7ac:	ad5ff0ef          	jal	280 <transform>
 7b0:	01410593          	addi	a1,sp,20
 7b4:	00c10513          	addi	a0,sp,12
 7b8:	ba9ff0ef          	jal	360 <featurize>
 7bc:	00c12783          	lw	a5,12(sp)
 7c0:	00f42023          	sw	a5,0(s0)
 7c4:	01012783          	lw	a5,16(sp)
 7c8:	00f42223          	sw	a5,4(s0)
 7cc:	00840413          	addi	s0,s0,8
 7d0:	fc9418e3          	bne	s0,s1,7a0 <train+0x20>
 7d4:	00c12503          	lw	a0,12(sp)
 7d8:	84dff0ef          	jal	24 <putchar_uart>
 7dc:	01012503          	lw	a0,16(sp)
 7e0:	845ff0ef          	jal	24 <putchar_uart>
 7e4:	02c12083          	lw	ra,44(sp)
 7e8:	02812403          	lw	s0,40(sp)
 7ec:	02412483          	lw	s1,36(sp)
 7f0:	03010113          	addi	sp,sp,48
 7f4:	00008067          	ret

Disassembly of section .text.recognize:

000007f8 <recognize>:
 7f8:	fd010113          	addi	sp,sp,-48
 7fc:	02112623          	sw	ra,44(sp)
 800:	02812423          	sw	s0,40(sp)
 804:	02912223          	sw	s1,36(sp)
 808:	00050493          	mv	s1,a0
 80c:	00012a23          	sw	zero,20(sp)
 810:	00012e23          	sw	zero,28(sp)
 814:	00012c23          	sw	zero,24(sp)
 818:	00400413          	li	s0,4
 81c:	00810513          	addi	a0,sp,8
 820:	9cdff0ef          	jal	1ec <acquire_window>
 824:	00810513          	addi	a0,sp,8
 828:	a59ff0ef          	jal	280 <transform>
 82c:	00810593          	addi	a1,sp,8
 830:	00010513          	mv	a0,sp
 834:	b2dff0ef          	jal	360 <featurize>
 838:	00048593          	mv	a1,s1
 83c:	00010513          	mv	a0,sp
 840:	d09ff0ef          	jal	548 <classify>
 844:	00050593          	mv	a1,a0
 848:	01410513          	addi	a0,sp,20
 84c:	dd1ff0ef          	jal	61c <record_stats>
 850:	fff40793          	addi	a5,s0,-1
 854:	01079413          	slli	s0,a5,0x10
 858:	01045413          	srli	s0,s0,0x10
 85c:	01079713          	slli	a4,a5,0x10
 860:	01075713          	srli	a4,a4,0x10
 864:	fa071ce3          	bnez	a4,81c <recognize+0x24>
 868:	01410513          	addi	a0,sp,20
 86c:	de9ff0ef          	jal	654 <print_stats>
 870:	02c12083          	lw	ra,44(sp)
 874:	02812403          	lw	s0,40(sp)
 878:	02412483          	lw	s1,36(sp)
 87c:	03010113          	addi	sp,sp,48
 880:	00008067          	ret

Disassembly of section .text.select_mode:

00000884 <select_mode>:
 884:	ff010113          	addi	sp,sp,-16
 888:	00112623          	sw	ra,12(sp)
 88c:	00812423          	sw	s0,8(sp)
 890:	00912223          	sw	s1,4(sp)
 894:	00050493          	mv	s1,a0
 898:	00040437          	lui	s0,0x40
 89c:	00845783          	lhu	a5,8(s0) # 40008 <count>
 8a0:	00178793          	addi	a5,a5,1
 8a4:	01079513          	slli	a0,a5,0x10
 8a8:	01055513          	srli	a0,a0,0x10
 8ac:	00a41423          	sh	a0,8(s0)
 8b0:	f74ff0ef          	jal	24 <putchar_uart>
 8b4:	00845403          	lhu	s0,8(s0)
 8b8:	00200793          	li	a5,2
 8bc:	0287fa63          	bgeu	a5,s0,8f0 <select_mode+0x6c>
 8c0:	00600793          	li	a5,6
 8c4:	0087e863          	bltu	a5,s0,8d4 <select_mode+0x50>
 8c8:	00543413          	sltiu	s0,s0,5
 8cc:	00141413          	slli	s0,s0,0x1
 8d0:	0240006f          	j	8f4 <select_mode+0x70>
 8d4:	04400513          	li	a0,68
 8d8:	f4cff0ef          	jal	24 <putchar_uart>
 8dc:	000407b7          	lui	a5,0x40
 8e0:	00100713          	li	a4,1
 8e4:	00e78023          	sb	a4,0(a5) # 40000 <done>
 8e8:	00000513          	li	a0,0
 8ec:	0280006f          	j	914 <select_mode+0x90>
 8f0:	00100413          	li	s0,1
 8f4:	fff40793          	addi	a5,s0,-1
 8f8:	0ff7f793          	zext.b	a5,a5
 8fc:	00100713          	li	a4,1
 900:	02f77463          	bgeu	a4,a5,928 <select_mode+0xa4>
 904:	00848023          	sb	s0,0(s1)
 908:	00040513          	mv	a0,s0
 90c:	f18ff0ef          	jal	24 <putchar_uart>
 910:	00040513          	mv	a0,s0
 914:	00c12083          	lw	ra,12(sp)
 918:	00812403          	lw	s0,8(sp)
 91c:	00412483          	lw	s1,4(sp)
 920:	01010113          	addi	sp,sp,16
 924:	00008067          	ret
 928:	0004c783          	lbu	a5,0(s1)
 92c:	fc879ce3          	bne	a5,s0,904 <select_mode+0x80>
 930:	00300413          	li	s0,3
 934:	fd5ff06f          	j	908 <select_mode+0x84>

Disassembly of section .text.benchmark_main:

00000938 <benchmark_main>:
 938:	fb010113          	addi	sp,sp,-80
 93c:	04112623          	sw	ra,76(sp)
 940:	04812423          	sw	s0,72(sp)
 944:	04912223          	sw	s1,68(sp)
 948:	05212023          	sw	s2,64(sp)
 94c:	eccff0ef          	jal	18 <getchar_uart>
 950:	00357513          	andi	a0,a0,3
 954:	02a10fa3          	sb	a0,63(sp)
 958:	00012623          	sw	zero,12(sp)
 95c:	00012823          	sw	zero,16(sp)
 960:	00012a23          	sw	zero,20(sp)
 964:	00012c23          	sw	zero,24(sp)
 968:	00012e23          	sw	zero,28(sp)
 96c:	02012023          	sw	zero,32(sp)
 970:	02012223          	sw	zero,36(sp)
 974:	02012423          	sw	zero,40(sp)
 978:	02012623          	sw	zero,44(sp)
 97c:	02012823          	sw	zero,48(sp)
 980:	02012a23          	sw	zero,52(sp)
 984:	02012c23          	sw	zero,56(sp)
 988:	000407b7          	lui	a5,0x40
 98c:	00079423          	sh	zero,8(a5) # 40008 <count>
 990:	000407b7          	lui	a5,0x40
 994:	00100713          	li	a4,1
 998:	00e7a223          	sw	a4,4(a5) # 40004 <seed>
 99c:	000407b7          	lui	a5,0x40
 9a0:	00078023          	sb	zero,0(a5) # 40000 <done>
 9a4:	00078413          	mv	s0,a5
 9a8:	00100493          	li	s1,1
 9ac:	00200913          	li	s2,2
 9b0:	01c0006f          	j	9cc <benchmark_main+0x94>
 9b4:	05300513          	li	a0,83
 9b8:	e6cff0ef          	jal	24 <putchar_uart>
 9bc:	00c10513          	addi	a0,sp,12
 9c0:	dc1ff0ef          	jal	780 <train>
 9c4:	00044783          	lbu	a5,0(s0)
 9c8:	04079a63          	bnez	a5,a1c <benchmark_main+0xe4>
 9cc:	03f10513          	addi	a0,sp,63
 9d0:	eb5ff0ef          	jal	884 <select_mode>
 9d4:	00044783          	lbu	a5,0(s0)
 9d8:	04079263          	bnez	a5,a1c <benchmark_main+0xe4>
 9dc:	00950c63          	beq	a0,s1,9f4 <benchmark_main+0xbc>
 9e0:	fd250ae3          	beq	a0,s2,9b4 <benchmark_main+0x7c>
 9e4:	02050263          	beqz	a0,a08 <benchmark_main+0xd0>
 9e8:	04900513          	li	a0,73
 9ec:	e38ff0ef          	jal	24 <putchar_uart>
 9f0:	fd5ff06f          	j	9c4 <benchmark_main+0x8c>
 9f4:	04d00513          	li	a0,77
 9f8:	e2cff0ef          	jal	24 <putchar_uart>
 9fc:	02410513          	addi	a0,sp,36
 a00:	d81ff0ef          	jal	780 <train>
 a04:	fc1ff06f          	j	9c4 <benchmark_main+0x8c>
 a08:	05200513          	li	a0,82
 a0c:	e18ff0ef          	jal	24 <putchar_uart>
 a10:	00c10513          	addi	a0,sp,12
 a14:	de5ff0ef          	jal	7f8 <recognize>
 a18:	fadff06f          	j	9c4 <benchmark_main+0x8c>
 a1c:	00000513          	li	a0,0
 a20:	04c12083          	lw	ra,76(sp)
 a24:	04812403          	lw	s0,72(sp)
 a28:	04412483          	lw	s1,68(sp)
 a2c:	04012903          	lw	s2,64(sp)
 a30:	05010113          	addi	sp,sp,80
 a34:	00008067          	ret
