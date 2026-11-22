
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/activity_rec/activity_rec.elf:     file format elf32-littleriscv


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
  38:	760000ef          	jal	798 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.isqrt:

0000004c <isqrt>:
  4c:	00800793          	li	a5,8
  50:	000046b7          	lui	a3,0x4
  54:	00000713          	li	a4,0
  58:	0180006f          	j	70 <isqrt+0x24>
  5c:	00175713          	srli	a4,a4,0x1
  60:	0026d693          	srli	a3,a3,0x2
  64:	fff78793          	addi	a5,a5,-1
  68:	0ff7f793          	zext.b	a5,a5
  6c:	00078e63          	beqz	a5,88 <isqrt+0x3c>
  70:	00d70633          	add	a2,a4,a3
  74:	fec564e3          	bltu	a0,a2,5c <isqrt+0x10>
  78:	40c50533          	sub	a0,a0,a2
  7c:	00175713          	srli	a4,a4,0x1
  80:	00d70733          	add	a4,a4,a3
  84:	fddff06f          	j	60 <isqrt+0x14>
  88:	01071513          	slli	a0,a4,0x10
  8c:	01055513          	srli	a0,a0,0x10
  90:	00008067          	ret

Disassembly of section .text.accel_sample:

00000094 <accel_sample>:
  94:	05500713          	li	a4,85
  98:	02e57533          	remu	a0,a0,a4
  9c:	00451793          	slli	a5,a0,0x4
  a0:	00f50533          	add	a0,a0,a5
  a4:	02e57533          	remu	a0,a0,a4
  a8:	00451793          	slli	a5,a0,0x4
  ac:	00f507b3          	add	a5,a0,a5
  b0:	02e7f7b3          	remu	a5,a5,a4
  b4:	00a58023          	sb	a0,0(a1)
  b8:	00f580a3          	sb	a5,1(a1)
  bc:	00479693          	slli	a3,a5,0x4
  c0:	00d787b3          	add	a5,a5,a3
  c4:	02e7f7b3          	remu	a5,a5,a4
  c8:	00f58123          	sb	a5,2(a1)
  cc:	00008067          	ret

Disassembly of section .text.acquire_window:

000000d0 <acquire_window>:
  d0:	fd010113          	addi	sp,sp,-48
  d4:	02112623          	sw	ra,44(sp)
  d8:	02812423          	sw	s0,40(sp)
  dc:	02912223          	sw	s1,36(sp)
  e0:	03212023          	sw	s2,32(sp)
  e4:	01312e23          	sw	s3,28(sp)
  e8:	00050413          	mv	s0,a0
  ec:	00950993          	addi	s3,a0,9
  f0:	00040937          	lui	s2,0x40
  f4:	00492483          	lw	s1,4(s2) # 40004 <seed>
  f8:	00c10593          	addi	a1,sp,12
  fc:	01049513          	slli	a0,s1,0x10
 100:	01055513          	srli	a0,a0,0x10
 104:	f91ff0ef          	jal	94 <accel_sample>
 108:	00148493          	addi	s1,s1,1
 10c:	00992223          	sw	s1,4(s2)
 110:	00c10503          	lb	a0,12(sp)
 114:	f11ff0ef          	jal	24 <putchar_uart>
 118:	00d10503          	lb	a0,13(sp)
 11c:	f09ff0ef          	jal	24 <putchar_uart>
 120:	00e10503          	lb	a0,14(sp)
 124:	f01ff0ef          	jal	24 <putchar_uart>
 128:	00c14783          	lbu	a5,12(sp)
 12c:	00f40023          	sb	a5,0(s0)
 130:	00d14783          	lbu	a5,13(sp)
 134:	00f400a3          	sb	a5,1(s0)
 138:	00e14783          	lbu	a5,14(sp)
 13c:	00f40123          	sb	a5,2(s0)
 140:	00340413          	addi	s0,s0,3
 144:	fb3418e3          	bne	s0,s3,f4 <acquire_window+0x24>
 148:	02c12083          	lw	ra,44(sp)
 14c:	02812403          	lw	s0,40(sp)
 150:	02412483          	lw	s1,36(sp)
 154:	02012903          	lw	s2,32(sp)
 158:	01c12983          	lw	s3,28(sp)
 15c:	03010113          	addi	sp,sp,48
 160:	00008067          	ret

Disassembly of section .text.transform:

00000164 <transform>:
 164:	fe010113          	addi	sp,sp,-32
 168:	00112e23          	sw	ra,28(sp)
 16c:	00812c23          	sw	s0,24(sp)
 170:	00912a23          	sw	s1,20(sp)
 174:	01212823          	sw	s2,16(sp)
 178:	01312623          	sw	s3,12(sp)
 17c:	01412423          	sw	s4,8(sp)
 180:	00050913          	mv	s2,a0
 184:	05400513          	li	a0,84
 188:	e9dff0ef          	jal	24 <putchar_uart>
 18c:	00090493          	mv	s1,s2
 190:	00990913          	addi	s2,s2,9
 194:	00900a13          	li	s4,9
 198:	00a00993          	li	s3,10
 19c:	0680006f          	j	204 <transform+0xa0>
 1a0:	05400513          	li	a0,84
 1a4:	e81ff0ef          	jal	24 <putchar_uart>
 1a8:	00040503          	lb	a0,0(s0)
 1ac:	e79ff0ef          	jal	24 <putchar_uart>
 1b0:	00140503          	lb	a0,1(s0)
 1b4:	e71ff0ef          	jal	24 <putchar_uart>
 1b8:	00240503          	lb	a0,2(s0)
 1bc:	e69ff0ef          	jal	24 <putchar_uart>
 1c0:	00040783          	lb	a5,0(s0)
 1c4:	00f9a733          	slt	a4,s3,a5
 1c8:	40e00733          	neg	a4,a4
 1cc:	00e7f7b3          	and	a5,a5,a4
 1d0:	00f40023          	sb	a5,0(s0)
 1d4:	00140783          	lb	a5,1(s0)
 1d8:	00f9a733          	slt	a4,s3,a5
 1dc:	40e00733          	neg	a4,a4
 1e0:	00e7f7b3          	and	a5,a5,a4
 1e4:	00f400a3          	sb	a5,1(s0)
 1e8:	00240783          	lb	a5,2(s0)
 1ec:	00f9a733          	slt	a4,s3,a5
 1f0:	40e00733          	neg	a4,a4
 1f4:	00e7f7b3          	and	a5,a5,a4
 1f8:	00f40123          	sb	a5,2(s0)
 1fc:	00348493          	addi	s1,s1,3
 200:	03248263          	beq	s1,s2,224 <transform+0xc0>
 204:	00048413          	mv	s0,s1
 208:	00048783          	lb	a5,0(s1)
 20c:	f8fa5ae3          	bge	s4,a5,1a0 <transform+0x3c>
 210:	00148783          	lb	a5,1(s1)
 214:	f8fa56e3          	bge	s4,a5,1a0 <transform+0x3c>
 218:	00248783          	lb	a5,2(s1)
 21c:	fefa40e3          	blt	s4,a5,1fc <transform+0x98>
 220:	f81ff06f          	j	1a0 <transform+0x3c>
 224:	01c12083          	lw	ra,28(sp)
 228:	01812403          	lw	s0,24(sp)
 22c:	01412483          	lw	s1,20(sp)
 230:	01012903          	lw	s2,16(sp)
 234:	00c12983          	lw	s3,12(sp)
 238:	00812a03          	lw	s4,8(sp)
 23c:	02010113          	addi	sp,sp,32
 240:	00008067          	ret

Disassembly of section .text.featurize:

00000244 <featurize>:
 244:	ff010113          	addi	sp,sp,-16
 248:	00112623          	sw	ra,12(sp)
 24c:	00812423          	sw	s0,8(sp)
 250:	00912223          	sw	s1,4(sp)
 254:	01212023          	sw	s2,0(sp)
 258:	00050493          	mv	s1,a0
 25c:	00958313          	addi	t1,a1,9
 260:	00058793          	mv	a5,a1
 264:	00000693          	li	a3,0
 268:	00000613          	li	a2,0
 26c:	00000713          	li	a4,0
 270:	0007c503          	lbu	a0,0(a5)
 274:	00e50733          	add	a4,a0,a4
 278:	01871713          	slli	a4,a4,0x18
 27c:	41875713          	srai	a4,a4,0x18
 280:	0017c503          	lbu	a0,1(a5)
 284:	00c50633          	add	a2,a0,a2
 288:	01861613          	slli	a2,a2,0x18
 28c:	41865613          	srai	a2,a2,0x18
 290:	0027c503          	lbu	a0,2(a5)
 294:	00d506b3          	add	a3,a0,a3
 298:	01869693          	slli	a3,a3,0x18
 29c:	4186d693          	srai	a3,a3,0x18
 2a0:	00378793          	addi	a5,a5,3
 2a4:	fc6796e3          	bne	a5,t1,270 <featurize+0x2c>
 2a8:	40275713          	srai	a4,a4,0x2
 2ac:	40265613          	srai	a2,a2,0x2
 2b0:	4026d693          	srai	a3,a3,0x2
 2b4:	00000513          	li	a0,0
 2b8:	00000813          	li	a6,0
 2bc:	00000793          	li	a5,0
 2c0:	0380006f          	j	2f8 <featurize+0xb4>
 2c4:	411708b3          	sub	a7,a4,a7
 2c8:	0ff8f893          	zext.b	a7,a7
 2cc:	0440006f          	j	310 <featurize+0xcc>
 2d0:	411608b3          	sub	a7,a2,a7
 2d4:	0ff8f893          	zext.b	a7,a7
 2d8:	0580006f          	j	330 <featurize+0xec>
 2dc:	411688b3          	sub	a7,a3,a7
 2e0:	0ff8f893          	zext.b	a7,a7
 2e4:	01150533          	add	a0,a0,a7
 2e8:	01851513          	slli	a0,a0,0x18
 2ec:	41855513          	srai	a0,a0,0x18
 2f0:	00358593          	addi	a1,a1,3
 2f4:	06658063          	beq	a1,t1,354 <featurize+0x110>
 2f8:	0ff7f793          	zext.b	a5,a5
 2fc:	00058e13          	mv	t3,a1
 300:	00058883          	lb	a7,0(a1)
 304:	fd1750e3          	bge	a4,a7,2c4 <featurize+0x80>
 308:	40e888b3          	sub	a7,a7,a4
 30c:	0ff8f893          	zext.b	a7,a7
 310:	011787b3          	add	a5,a5,a7
 314:	01879793          	slli	a5,a5,0x18
 318:	4187d793          	srai	a5,a5,0x18
 31c:	0ff87813          	zext.b	a6,a6
 320:	001e0883          	lb	a7,1(t3)
 324:	fb1656e3          	bge	a2,a7,2d0 <featurize+0x8c>
 328:	40c888b3          	sub	a7,a7,a2
 32c:	0ff8f893          	zext.b	a7,a7
 330:	01180833          	add	a6,a6,a7
 334:	01881813          	slli	a6,a6,0x18
 338:	41885813          	srai	a6,a6,0x18
 33c:	0ff57513          	zext.b	a0,a0
 340:	002e0883          	lb	a7,2(t3)
 344:	f916dce3          	bge	a3,a7,2dc <featurize+0x98>
 348:	40d888b3          	sub	a7,a7,a3
 34c:	0ff8f893          	zext.b	a7,a7
 350:	f95ff06f          	j	2e4 <featurize+0xa0>
 354:	4027d793          	srai	a5,a5,0x2
 358:	40285813          	srai	a6,a6,0x2
 35c:	40255513          	srai	a0,a0,0x2
 360:	02f787b3          	mul	a5,a5,a5
 364:	03080833          	mul	a6,a6,a6
 368:	01078433          	add	s0,a5,a6
 36c:	02a50533          	mul	a0,a0,a0
 370:	00a40433          	add	s0,s0,a0
 374:	01041413          	slli	s0,s0,0x10
 378:	01045413          	srli	s0,s0,0x10
 37c:	02e70533          	mul	a0,a4,a4
 380:	02c60633          	mul	a2,a2,a2
 384:	00c50533          	add	a0,a0,a2
 388:	02d686b3          	mul	a3,a3,a3
 38c:	00d50533          	add	a0,a0,a3
 390:	01051513          	slli	a0,a0,0x10
 394:	01055513          	srli	a0,a0,0x10
 398:	cb5ff0ef          	jal	4c <isqrt>
 39c:	00050913          	mv	s2,a0
 3a0:	00a4a023          	sw	a0,0(s1)
 3a4:	00040513          	mv	a0,s0
 3a8:	ca5ff0ef          	jal	4c <isqrt>
 3ac:	00a4a223          	sw	a0,4(s1)
 3b0:	00090513          	mv	a0,s2
 3b4:	c71ff0ef          	jal	24 <putchar_uart>
 3b8:	0044a503          	lw	a0,4(s1)
 3bc:	c69ff0ef          	jal	24 <putchar_uart>
 3c0:	00c12083          	lw	ra,12(sp)
 3c4:	00812403          	lw	s0,8(sp)
 3c8:	00412483          	lw	s1,4(sp)
 3cc:	00012903          	lw	s2,0(sp)
 3d0:	01010113          	addi	sp,sp,16
 3d4:	00008067          	ret

Disassembly of section .text.classify:

000003d8 <classify>:
 3d8:	ff010113          	addi	sp,sp,-16
 3dc:	00112623          	sw	ra,12(sp)
 3e0:	00812423          	sw	s0,8(sp)
 3e4:	00052603          	lw	a2,0(a0)
 3e8:	00452683          	lw	a3,4(a0)
 3ec:	00058713          	mv	a4,a1
 3f0:	01858593          	addi	a1,a1,24
 3f4:	00000513          	li	a0,0
 3f8:	00000793          	li	a5,0
 3fc:	0280006f          	j	424 <classify+0x4c>
 400:	00150513          	addi	a0,a0,1
 404:	01051513          	slli	a0,a0,0x10
 408:	41055513          	srai	a0,a0,0x10
 40c:	06c0006f          	j	478 <classify+0xa0>
 410:	00150513          	addi	a0,a0,1
 414:	01051513          	slli	a0,a0,0x10
 418:	41055513          	srai	a0,a0,0x10
 41c:	00870713          	addi	a4,a4,8
 420:	06b70663          	beq	a4,a1,48c <classify+0xb4>
 424:	00070813          	mv	a6,a4
 428:	00072883          	lw	a7,0(a4)
 42c:	41160eb3          	sub	t4,a2,a7
 430:	01167463          	bgeu	a2,a7,438 <classify+0x60>
 434:	40c88eb3          	sub	t4,a7,a2
 438:	00482883          	lw	a7,4(a6)
 43c:	41168333          	sub	t1,a3,a7
 440:	0116f463          	bgeu	a3,a7,448 <classify+0x70>
 444:	40d88333          	sub	t1,a7,a3
 448:	01882883          	lw	a7,24(a6)
 44c:	41160e33          	sub	t3,a2,a7
 450:	01167463          	bgeu	a2,a7,458 <classify+0x80>
 454:	40c88e33          	sub	t3,a7,a2
 458:	01c82803          	lw	a6,28(a6)
 45c:	410688b3          	sub	a7,a3,a6
 460:	0106f463          	bgeu	a3,a6,468 <classify+0x90>
 464:	40d808b3          	sub	a7,a6,a3
 468:	f9de5ce3          	bge	t3,t4,400 <classify+0x28>
 46c:	00178793          	addi	a5,a5,1
 470:	01079793          	slli	a5,a5,0x10
 474:	4107d793          	srai	a5,a5,0x10
 478:	f868dce3          	bge	a7,t1,410 <classify+0x38>
 47c:	00178793          	addi	a5,a5,1
 480:	01079793          	slli	a5,a5,0x10
 484:	4107d793          	srai	a5,a5,0x10
 488:	f95ff06f          	j	41c <classify+0x44>
 48c:	00f52433          	slt	s0,a0,a5
 490:	00040513          	mv	a0,s0
 494:	b91ff0ef          	jal	24 <putchar_uart>
 498:	00040513          	mv	a0,s0
 49c:	00c12083          	lw	ra,12(sp)
 4a0:	00812403          	lw	s0,8(sp)
 4a4:	01010113          	addi	sp,sp,16
 4a8:	00008067          	ret

Disassembly of section .text.record_stats:

000004ac <record_stats>:
 4ac:	00052783          	lw	a5,0(a0)
 4b0:	00178793          	addi	a5,a5,1
 4b4:	00f52023          	sw	a5,0(a0)
 4b8:	00058e63          	beqz	a1,4d4 <record_stats+0x28>
 4bc:	00100793          	li	a5,1
 4c0:	02f59063          	bne	a1,a5,4e0 <record_stats+0x34>
 4c4:	00452783          	lw	a5,4(a0)
 4c8:	00178793          	addi	a5,a5,1
 4cc:	00f52223          	sw	a5,4(a0)
 4d0:	00008067          	ret
 4d4:	00852783          	lw	a5,8(a0)
 4d8:	00178793          	addi	a5,a5,1
 4dc:	00f52423          	sw	a5,8(a0)
 4e0:	00008067          	ret

Disassembly of section .text.print_stats:

000004e4 <print_stats>:
 4e4:	fd010113          	addi	sp,sp,-48
 4e8:	02112623          	sw	ra,44(sp)
 4ec:	02812423          	sw	s0,40(sp)
 4f0:	02912223          	sw	s1,36(sp)
 4f4:	03212023          	sw	s2,32(sp)
 4f8:	01312e23          	sw	s3,28(sp)
 4fc:	01412c23          	sw	s4,24(sp)
 500:	01512a23          	sw	s5,20(sp)
 504:	01612823          	sw	s6,16(sp)
 508:	00050493          	mv	s1,a0
 50c:	00852503          	lw	a0,8(a0)
 510:	0004a783          	lw	a5,0(s1)
 514:	06400913          	li	s2,100
 518:	03250a33          	mul	s4,a0,s2
 51c:	02fa5a33          	divu	s4,s4,a5
 520:	010a1a93          	slli	s5,s4,0x10
 524:	010ada93          	srli	s5,s5,0x10
 528:	0044a403          	lw	s0,4(s1)
 52c:	03240933          	mul	s2,s0,s2
 530:	02f95933          	divu	s2,s2,a5
 534:	01091b13          	slli	s6,s2,0x10
 538:	010b5b13          	srli	s6,s6,0x10
 53c:	00850433          	add	s0,a0,s0
 540:	01041413          	slli	s0,s0,0x10
 544:	01045413          	srli	s0,s0,0x10
 548:	addff0ef          	jal	24 <putchar_uart>
 54c:	000109b7          	lui	s3,0x10
 550:	fff98993          	addi	s3,s3,-1 # ffff <__rodata_end+0xf767>
 554:	013a7533          	and	a0,s4,s3
 558:	acdff0ef          	jal	24 <putchar_uart>
 55c:	0044a503          	lw	a0,4(s1)
 560:	ac5ff0ef          	jal	24 <putchar_uart>
 564:	01397533          	and	a0,s2,s3
 568:	abdff0ef          	jal	24 <putchar_uart>
 56c:	0004a503          	lw	a0,0(s1)
 570:	ab5ff0ef          	jal	24 <putchar_uart>
 574:	00040513          	mv	a0,s0
 578:	aadff0ef          	jal	24 <putchar_uart>
 57c:	01511723          	sh	s5,14(sp)
 580:	01611723          	sh	s6,14(sp)
 584:	00811723          	sh	s0,14(sp)
 588:	00e15783          	lhu	a5,14(sp)
 58c:	02c12083          	lw	ra,44(sp)
 590:	02812403          	lw	s0,40(sp)
 594:	02412483          	lw	s1,36(sp)
 598:	02012903          	lw	s2,32(sp)
 59c:	01c12983          	lw	s3,28(sp)
 5a0:	01812a03          	lw	s4,24(sp)
 5a4:	01412a83          	lw	s5,20(sp)
 5a8:	01012b03          	lw	s6,16(sp)
 5ac:	03010113          	addi	sp,sp,48
 5b0:	00008067          	ret

Disassembly of section .text.warmup_sensor:

000005b4 <warmup_sensor>:
 5b4:	ff010113          	addi	sp,sp,-16
 5b8:	00112623          	sw	ra,12(sp)
 5bc:	05700513          	li	a0,87
 5c0:	a65ff0ef          	jal	24 <putchar_uart>
 5c4:	00040737          	lui	a4,0x40
 5c8:	00472783          	lw	a5,4(a4) # 40004 <seed>
 5cc:	00278793          	addi	a5,a5,2
 5d0:	00f72223          	sw	a5,4(a4)
 5d4:	00c12083          	lw	ra,12(sp)
 5d8:	01010113          	addi	sp,sp,16
 5dc:	00008067          	ret

Disassembly of section .text.train:

000005e0 <train>:
 5e0:	fd010113          	addi	sp,sp,-48
 5e4:	02112623          	sw	ra,44(sp)
 5e8:	02812423          	sw	s0,40(sp)
 5ec:	02912223          	sw	s1,36(sp)
 5f0:	00050493          	mv	s1,a0
 5f4:	fc1ff0ef          	jal	5b4 <warmup_sensor>
 5f8:	00048413          	mv	s0,s1
 5fc:	01848493          	addi	s1,s1,24
 600:	01410513          	addi	a0,sp,20
 604:	acdff0ef          	jal	d0 <acquire_window>
 608:	01410513          	addi	a0,sp,20
 60c:	b59ff0ef          	jal	164 <transform>
 610:	01410593          	addi	a1,sp,20
 614:	00c10513          	addi	a0,sp,12
 618:	c2dff0ef          	jal	244 <featurize>
 61c:	00c12783          	lw	a5,12(sp)
 620:	00f42023          	sw	a5,0(s0)
 624:	01012783          	lw	a5,16(sp)
 628:	00f42223          	sw	a5,4(s0)
 62c:	00840413          	addi	s0,s0,8
 630:	fc9418e3          	bne	s0,s1,600 <train+0x20>
 634:	00c12503          	lw	a0,12(sp)
 638:	9edff0ef          	jal	24 <putchar_uart>
 63c:	01012503          	lw	a0,16(sp)
 640:	9e5ff0ef          	jal	24 <putchar_uart>
 644:	02c12083          	lw	ra,44(sp)
 648:	02812403          	lw	s0,40(sp)
 64c:	02412483          	lw	s1,36(sp)
 650:	03010113          	addi	sp,sp,48
 654:	00008067          	ret

Disassembly of section .text.recognize:

00000658 <recognize>:
 658:	fd010113          	addi	sp,sp,-48
 65c:	02112623          	sw	ra,44(sp)
 660:	02812423          	sw	s0,40(sp)
 664:	02912223          	sw	s1,36(sp)
 668:	00050493          	mv	s1,a0
 66c:	00012a23          	sw	zero,20(sp)
 670:	00012e23          	sw	zero,28(sp)
 674:	00012c23          	sw	zero,24(sp)
 678:	00400413          	li	s0,4
 67c:	00810513          	addi	a0,sp,8
 680:	a51ff0ef          	jal	d0 <acquire_window>
 684:	00810513          	addi	a0,sp,8
 688:	addff0ef          	jal	164 <transform>
 68c:	00810593          	addi	a1,sp,8
 690:	00010513          	mv	a0,sp
 694:	bb1ff0ef          	jal	244 <featurize>
 698:	00048593          	mv	a1,s1
 69c:	00010513          	mv	a0,sp
 6a0:	d39ff0ef          	jal	3d8 <classify>
 6a4:	00050593          	mv	a1,a0
 6a8:	01410513          	addi	a0,sp,20
 6ac:	e01ff0ef          	jal	4ac <record_stats>
 6b0:	fff40793          	addi	a5,s0,-1
 6b4:	01079413          	slli	s0,a5,0x10
 6b8:	01045413          	srli	s0,s0,0x10
 6bc:	01079713          	slli	a4,a5,0x10
 6c0:	01075713          	srli	a4,a4,0x10
 6c4:	fa071ce3          	bnez	a4,67c <recognize+0x24>
 6c8:	01410513          	addi	a0,sp,20
 6cc:	e19ff0ef          	jal	4e4 <print_stats>
 6d0:	02c12083          	lw	ra,44(sp)
 6d4:	02812403          	lw	s0,40(sp)
 6d8:	02412483          	lw	s1,36(sp)
 6dc:	03010113          	addi	sp,sp,48
 6e0:	00008067          	ret

Disassembly of section .text.select_mode:

000006e4 <select_mode>:
 6e4:	ff010113          	addi	sp,sp,-16
 6e8:	00112623          	sw	ra,12(sp)
 6ec:	00812423          	sw	s0,8(sp)
 6f0:	00912223          	sw	s1,4(sp)
 6f4:	00050493          	mv	s1,a0
 6f8:	00040437          	lui	s0,0x40
 6fc:	00845783          	lhu	a5,8(s0) # 40008 <count>
 700:	00178793          	addi	a5,a5,1
 704:	01079513          	slli	a0,a5,0x10
 708:	01055513          	srli	a0,a0,0x10
 70c:	00a41423          	sh	a0,8(s0)
 710:	915ff0ef          	jal	24 <putchar_uart>
 714:	00845403          	lhu	s0,8(s0)
 718:	00200793          	li	a5,2
 71c:	0287fa63          	bgeu	a5,s0,750 <select_mode+0x6c>
 720:	00600793          	li	a5,6
 724:	0087e863          	bltu	a5,s0,734 <select_mode+0x50>
 728:	00543413          	sltiu	s0,s0,5
 72c:	00141413          	slli	s0,s0,0x1
 730:	0240006f          	j	754 <select_mode+0x70>
 734:	04400513          	li	a0,68
 738:	8edff0ef          	jal	24 <putchar_uart>
 73c:	000407b7          	lui	a5,0x40
 740:	00100713          	li	a4,1
 744:	00e78023          	sb	a4,0(a5) # 40000 <done>
 748:	00000513          	li	a0,0
 74c:	0280006f          	j	774 <select_mode+0x90>
 750:	00100413          	li	s0,1
 754:	fff40793          	addi	a5,s0,-1
 758:	0ff7f793          	zext.b	a5,a5
 75c:	00100713          	li	a4,1
 760:	02f77463          	bgeu	a4,a5,788 <select_mode+0xa4>
 764:	00848023          	sb	s0,0(s1)
 768:	00040513          	mv	a0,s0
 76c:	8b9ff0ef          	jal	24 <putchar_uart>
 770:	00040513          	mv	a0,s0
 774:	00c12083          	lw	ra,12(sp)
 778:	00812403          	lw	s0,8(sp)
 77c:	00412483          	lw	s1,4(sp)
 780:	01010113          	addi	sp,sp,16
 784:	00008067          	ret
 788:	0004c783          	lbu	a5,0(s1)
 78c:	fc879ce3          	bne	a5,s0,764 <select_mode+0x80>
 790:	00300413          	li	s0,3
 794:	fd5ff06f          	j	768 <select_mode+0x84>

Disassembly of section .text.benchmark_main:

00000798 <benchmark_main>:
 798:	fb010113          	addi	sp,sp,-80
 79c:	04112623          	sw	ra,76(sp)
 7a0:	04812423          	sw	s0,72(sp)
 7a4:	04912223          	sw	s1,68(sp)
 7a8:	05212023          	sw	s2,64(sp)
 7ac:	86dff0ef          	jal	18 <getchar_uart>
 7b0:	00357513          	andi	a0,a0,3
 7b4:	02a10fa3          	sb	a0,63(sp)
 7b8:	00012623          	sw	zero,12(sp)
 7bc:	00012823          	sw	zero,16(sp)
 7c0:	00012a23          	sw	zero,20(sp)
 7c4:	00012c23          	sw	zero,24(sp)
 7c8:	00012e23          	sw	zero,28(sp)
 7cc:	02012023          	sw	zero,32(sp)
 7d0:	02012223          	sw	zero,36(sp)
 7d4:	02012423          	sw	zero,40(sp)
 7d8:	02012623          	sw	zero,44(sp)
 7dc:	02012823          	sw	zero,48(sp)
 7e0:	02012a23          	sw	zero,52(sp)
 7e4:	02012c23          	sw	zero,56(sp)
 7e8:	000407b7          	lui	a5,0x40
 7ec:	00079423          	sh	zero,8(a5) # 40008 <count>
 7f0:	000407b7          	lui	a5,0x40
 7f4:	00100713          	li	a4,1
 7f8:	00e7a223          	sw	a4,4(a5) # 40004 <seed>
 7fc:	000407b7          	lui	a5,0x40
 800:	00078023          	sb	zero,0(a5) # 40000 <done>
 804:	00078413          	mv	s0,a5
 808:	00100493          	li	s1,1
 80c:	00200913          	li	s2,2
 810:	01c0006f          	j	82c <benchmark_main+0x94>
 814:	05300513          	li	a0,83
 818:	80dff0ef          	jal	24 <putchar_uart>
 81c:	00c10513          	addi	a0,sp,12
 820:	dc1ff0ef          	jal	5e0 <train>
 824:	00044783          	lbu	a5,0(s0)
 828:	04079a63          	bnez	a5,87c <benchmark_main+0xe4>
 82c:	03f10513          	addi	a0,sp,63
 830:	eb5ff0ef          	jal	6e4 <select_mode>
 834:	00044783          	lbu	a5,0(s0)
 838:	04079263          	bnez	a5,87c <benchmark_main+0xe4>
 83c:	00950c63          	beq	a0,s1,854 <benchmark_main+0xbc>
 840:	fd250ae3          	beq	a0,s2,814 <benchmark_main+0x7c>
 844:	02050263          	beqz	a0,868 <benchmark_main+0xd0>
 848:	04900513          	li	a0,73
 84c:	fd8ff0ef          	jal	24 <putchar_uart>
 850:	fd5ff06f          	j	824 <benchmark_main+0x8c>
 854:	04d00513          	li	a0,77
 858:	fccff0ef          	jal	24 <putchar_uart>
 85c:	02410513          	addi	a0,sp,36
 860:	d81ff0ef          	jal	5e0 <train>
 864:	fc1ff06f          	j	824 <benchmark_main+0x8c>
 868:	05200513          	li	a0,82
 86c:	fb8ff0ef          	jal	24 <putchar_uart>
 870:	00c10513          	addi	a0,sp,12
 874:	de5ff0ef          	jal	658 <recognize>
 878:	fadff06f          	j	824 <benchmark_main+0x8c>
 87c:	00000513          	li	a0,0
 880:	04c12083          	lw	ra,76(sp)
 884:	04812403          	lw	s0,72(sp)
 888:	04412483          	lw	s1,68(sp)
 88c:	04012903          	lw	s2,64(sp)
 890:	05010113          	addi	sp,sp,80
 894:	00008067          	ret
