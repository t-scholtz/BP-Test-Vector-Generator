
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
  38:	7fc000ef          	jal	834 <benchmark_main>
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
 22c:	00c14783          	lbu	a5,12(sp)
 230:	00f40023          	sb	a5,0(s0)
 234:	00d14783          	lbu	a5,13(sp)
 238:	00f400a3          	sb	a5,1(s0)
 23c:	00e14783          	lbu	a5,14(sp)
 240:	00f40123          	sb	a5,2(s0)
 244:	00340413          	addi	s0,s0,3
 248:	fd3414e3          	bne	s0,s3,210 <acquire_window+0x24>
 24c:	02c12083          	lw	ra,44(sp)
 250:	02812403          	lw	s0,40(sp)
 254:	02412483          	lw	s1,36(sp)
 258:	02012903          	lw	s2,32(sp)
 25c:	01c12983          	lw	s3,28(sp)
 260:	03010113          	addi	sp,sp,48
 264:	00008067          	ret

Disassembly of section .text.transform:

00000268 <transform>:
 268:	00950813          	addi	a6,a0,9
 26c:	00900613          	li	a2,9
 270:	00a00593          	li	a1,10
 274:	03c0006f          	j	2b0 <transform+0x48>
 278:	00000713          	li	a4,0
 27c:	00e78023          	sb	a4,0(a5)
 280:	00178683          	lb	a3,1(a5)
 284:	00d5a733          	slt	a4,a1,a3
 288:	40e00733          	neg	a4,a4
 28c:	00e6f6b3          	and	a3,a3,a4
 290:	00d780a3          	sb	a3,1(a5)
 294:	00278703          	lb	a4,2(a5)
 298:	00e5a6b3          	slt	a3,a1,a4
 29c:	40d006b3          	neg	a3,a3
 2a0:	00d77733          	and	a4,a4,a3
 2a4:	00e78123          	sb	a4,2(a5)
 2a8:	00350513          	addi	a0,a0,3
 2ac:	03050c63          	beq	a0,a6,2e4 <transform+0x7c>
 2b0:	00050793          	mv	a5,a0
 2b4:	00050703          	lb	a4,0(a0)
 2b8:	fce650e3          	bge	a2,a4,278 <transform+0x10>
 2bc:	00150683          	lb	a3,1(a0)
 2c0:	02d65463          	bge	a2,a3,2e8 <transform+0x80>
 2c4:	00250883          	lb	a7,2(a0)
 2c8:	00900693          	li	a3,9
 2cc:	fd16cee3          	blt	a3,a7,2a8 <transform+0x40>
 2d0:	00a00693          	li	a3,10
 2d4:	00e6a6b3          	slt	a3,a3,a4
 2d8:	40d006b3          	neg	a3,a3
 2dc:	00d77733          	and	a4,a4,a3
 2e0:	f9dff06f          	j	27c <transform+0x14>
 2e4:	00008067          	ret
 2e8:	00a00893          	li	a7,10
 2ec:	00000693          	li	a3,0
 2f0:	fae8c0e3          	blt	a7,a4,290 <transform+0x28>
 2f4:	00000713          	li	a4,0
 2f8:	f85ff06f          	j	27c <transform+0x14>

Disassembly of section .text.featurize:

000002fc <featurize>:
 2fc:	fe010113          	addi	sp,sp,-32
 300:	00112e23          	sw	ra,28(sp)
 304:	00812c23          	sw	s0,24(sp)
 308:	00912a23          	sw	s1,20(sp)
 30c:	01212823          	sw	s2,16(sp)
 310:	01312623          	sw	s3,12(sp)
 314:	01412423          	sw	s4,8(sp)
 318:	01512223          	sw	s5,4(sp)
 31c:	01612023          	sw	s6,0(sp)
 320:	00050a93          	mv	s5,a0
 324:	00958613          	addi	a2,a1,9
 328:	00058793          	mv	a5,a1
 32c:	00000413          	li	s0,0
 330:	00000493          	li	s1,0
 334:	00000913          	li	s2,0
 338:	0007c703          	lbu	a4,0(a5)
 33c:	01270933          	add	s2,a4,s2
 340:	01891913          	slli	s2,s2,0x18
 344:	41895913          	srai	s2,s2,0x18
 348:	0017c703          	lbu	a4,1(a5)
 34c:	009704b3          	add	s1,a4,s1
 350:	01849493          	slli	s1,s1,0x18
 354:	4184d493          	srai	s1,s1,0x18
 358:	0027c703          	lbu	a4,2(a5)
 35c:	00870433          	add	s0,a4,s0
 360:	01841413          	slli	s0,s0,0x18
 364:	41845413          	srai	s0,s0,0x18
 368:	00378793          	addi	a5,a5,3
 36c:	fcc796e3          	bne	a5,a2,338 <featurize+0x3c>
 370:	40295913          	srai	s2,s2,0x2
 374:	4024d493          	srai	s1,s1,0x2
 378:	40245413          	srai	s0,s0,0x2
 37c:	00000793          	li	a5,0
 380:	00000713          	li	a4,0
 384:	00000513          	li	a0,0
 388:	0380006f          	j	3c0 <featurize+0xc4>
 38c:	40d906b3          	sub	a3,s2,a3
 390:	0ff6f693          	zext.b	a3,a3
 394:	0440006f          	j	3d8 <featurize+0xdc>
 398:	40d486b3          	sub	a3,s1,a3
 39c:	0ff6f693          	zext.b	a3,a3
 3a0:	0580006f          	j	3f8 <featurize+0xfc>
 3a4:	40d406b3          	sub	a3,s0,a3
 3a8:	0ff6f693          	zext.b	a3,a3
 3ac:	00d787b3          	add	a5,a5,a3
 3b0:	01879793          	slli	a5,a5,0x18
 3b4:	4187d793          	srai	a5,a5,0x18
 3b8:	00358593          	addi	a1,a1,3
 3bc:	06c58063          	beq	a1,a2,41c <featurize+0x120>
 3c0:	0ff57513          	zext.b	a0,a0
 3c4:	00058813          	mv	a6,a1
 3c8:	00058683          	lb	a3,0(a1)
 3cc:	fcd950e3          	bge	s2,a3,38c <featurize+0x90>
 3d0:	412686b3          	sub	a3,a3,s2
 3d4:	0ff6f693          	zext.b	a3,a3
 3d8:	00d50533          	add	a0,a0,a3
 3dc:	01851513          	slli	a0,a0,0x18
 3e0:	41855513          	srai	a0,a0,0x18
 3e4:	0ff77713          	zext.b	a4,a4
 3e8:	00180683          	lb	a3,1(a6)
 3ec:	fad4d6e3          	bge	s1,a3,398 <featurize+0x9c>
 3f0:	409686b3          	sub	a3,a3,s1
 3f4:	0ff6f693          	zext.b	a3,a3
 3f8:	00d70733          	add	a4,a4,a3
 3fc:	01871713          	slli	a4,a4,0x18
 400:	41875713          	srai	a4,a4,0x18
 404:	0ff7f793          	zext.b	a5,a5
 408:	00280683          	lb	a3,2(a6)
 40c:	f8d45ce3          	bge	s0,a3,3a4 <featurize+0xa8>
 410:	408686b3          	sub	a3,a3,s0
 414:	0ff6f693          	zext.b	a3,a3
 418:	f95ff06f          	j	3ac <featurize+0xb0>
 41c:	40255513          	srai	a0,a0,0x2
 420:	40275a13          	srai	s4,a4,0x2
 424:	4027d993          	srai	s3,a5,0x2
 428:	00050593          	mv	a1,a0
 42c:	c21ff0ef          	jal	4c <__mulsi3>
 430:	00050b13          	mv	s6,a0
 434:	000a0593          	mv	a1,s4
 438:	000a0513          	mv	a0,s4
 43c:	c11ff0ef          	jal	4c <__mulsi3>
 440:	00ab0b33          	add	s6,s6,a0
 444:	00098593          	mv	a1,s3
 448:	00098513          	mv	a0,s3
 44c:	c01ff0ef          	jal	4c <__mulsi3>
 450:	00ab09b3          	add	s3,s6,a0
 454:	01099993          	slli	s3,s3,0x10
 458:	0109d993          	srli	s3,s3,0x10
 45c:	00090593          	mv	a1,s2
 460:	00090513          	mv	a0,s2
 464:	be9ff0ef          	jal	4c <__mulsi3>
 468:	00050913          	mv	s2,a0
 46c:	00048593          	mv	a1,s1
 470:	00048513          	mv	a0,s1
 474:	bd9ff0ef          	jal	4c <__mulsi3>
 478:	00a90933          	add	s2,s2,a0
 47c:	00040593          	mv	a1,s0
 480:	00040513          	mv	a0,s0
 484:	bc9ff0ef          	jal	4c <__mulsi3>
 488:	00a90533          	add	a0,s2,a0
 48c:	01051513          	slli	a0,a0,0x10
 490:	01055513          	srli	a0,a0,0x10
 494:	c7dff0ef          	jal	110 <isqrt>
 498:	00aaa023          	sw	a0,0(s5)
 49c:	00098513          	mv	a0,s3
 4a0:	c71ff0ef          	jal	110 <isqrt>
 4a4:	00aaa223          	sw	a0,4(s5)
 4a8:	01c12083          	lw	ra,28(sp)
 4ac:	01812403          	lw	s0,24(sp)
 4b0:	01412483          	lw	s1,20(sp)
 4b4:	01012903          	lw	s2,16(sp)
 4b8:	00c12983          	lw	s3,12(sp)
 4bc:	00812a03          	lw	s4,8(sp)
 4c0:	00412a83          	lw	s5,4(sp)
 4c4:	00012b03          	lw	s6,0(sp)
 4c8:	02010113          	addi	sp,sp,32
 4cc:	00008067          	ret

Disassembly of section .text.classify:

000004d0 <classify>:
 4d0:	00052683          	lw	a3,0(a0)
 4d4:	00452703          	lw	a4,4(a0)
 4d8:	00058793          	mv	a5,a1
 4dc:	02058593          	addi	a1,a1,32
 4e0:	00000613          	li	a2,0
 4e4:	00000513          	li	a0,0
 4e8:	0280006f          	j	510 <classify+0x40>
 4ec:	00160613          	addi	a2,a2,1
 4f0:	01061613          	slli	a2,a2,0x10
 4f4:	41065613          	srai	a2,a2,0x10
 4f8:	06c0006f          	j	564 <classify+0x94>
 4fc:	00160613          	addi	a2,a2,1
 500:	01061613          	slli	a2,a2,0x10
 504:	41065613          	srai	a2,a2,0x10
 508:	00878793          	addi	a5,a5,8
 50c:	06b78663          	beq	a5,a1,578 <classify+0xa8>
 510:	00078813          	mv	a6,a5
 514:	0007a883          	lw	a7,0(a5)
 518:	41168eb3          	sub	t4,a3,a7
 51c:	0116f463          	bgeu	a3,a7,524 <classify+0x54>
 520:	40d88eb3          	sub	t4,a7,a3
 524:	00482883          	lw	a7,4(a6)
 528:	41170333          	sub	t1,a4,a7
 52c:	01177463          	bgeu	a4,a7,534 <classify+0x64>
 530:	40e88333          	sub	t1,a7,a4
 534:	02082883          	lw	a7,32(a6)
 538:	41168e33          	sub	t3,a3,a7
 53c:	0116f463          	bgeu	a3,a7,544 <classify+0x74>
 540:	40d88e33          	sub	t3,a7,a3
 544:	02482803          	lw	a6,36(a6)
 548:	410708b3          	sub	a7,a4,a6
 54c:	01077463          	bgeu	a4,a6,554 <classify+0x84>
 550:	40e808b3          	sub	a7,a6,a4
 554:	f9de5ce3          	bge	t3,t4,4ec <classify+0x1c>
 558:	00150513          	addi	a0,a0,1
 55c:	01051513          	slli	a0,a0,0x10
 560:	41055513          	srai	a0,a0,0x10
 564:	f868dce3          	bge	a7,t1,4fc <classify+0x2c>
 568:	00150513          	addi	a0,a0,1
 56c:	01051513          	slli	a0,a0,0x10
 570:	41055513          	srai	a0,a0,0x10
 574:	f95ff06f          	j	508 <classify+0x38>
 578:	00a62533          	slt	a0,a2,a0
 57c:	00008067          	ret

Disassembly of section .text.record_stats:

00000580 <record_stats>:
 580:	00052783          	lw	a5,0(a0)
 584:	00178793          	addi	a5,a5,1
 588:	00f52023          	sw	a5,0(a0)
 58c:	00058e63          	beqz	a1,5a8 <record_stats+0x28>
 590:	00100793          	li	a5,1
 594:	02f59063          	bne	a1,a5,5b4 <record_stats+0x34>
 598:	00452783          	lw	a5,4(a0)
 59c:	00178793          	addi	a5,a5,1
 5a0:	00f52223          	sw	a5,4(a0)
 5a4:	00008067          	ret
 5a8:	00852783          	lw	a5,8(a0)
 5ac:	00178793          	addi	a5,a5,1
 5b0:	00f52423          	sw	a5,8(a0)
 5b4:	00008067          	ret

Disassembly of section .text.print_stats:

000005b8 <print_stats>:
 5b8:	fd010113          	addi	sp,sp,-48
 5bc:	02112623          	sw	ra,44(sp)
 5c0:	02812423          	sw	s0,40(sp)
 5c4:	02912223          	sw	s1,36(sp)
 5c8:	03212023          	sw	s2,32(sp)
 5cc:	01312e23          	sw	s3,28(sp)
 5d0:	01412c23          	sw	s4,24(sp)
 5d4:	01512a23          	sw	s5,20(sp)
 5d8:	01612823          	sw	s6,16(sp)
 5dc:	00050493          	mv	s1,a0
 5e0:	00852903          	lw	s2,8(a0)
 5e4:	00052983          	lw	s3,0(a0)
 5e8:	00191513          	slli	a0,s2,0x1
 5ec:	01250533          	add	a0,a0,s2
 5f0:	00351513          	slli	a0,a0,0x3
 5f4:	01250533          	add	a0,a0,s2
 5f8:	00098593          	mv	a1,s3
 5fc:	00251513          	slli	a0,a0,0x2
 600:	a81ff0ef          	jal	80 <__udivsi3>
 604:	00050a13          	mv	s4,a0
 608:	01051a93          	slli	s5,a0,0x10
 60c:	010ada93          	srli	s5,s5,0x10
 610:	0044a403          	lw	s0,4(s1)
 614:	00141793          	slli	a5,s0,0x1
 618:	008787b3          	add	a5,a5,s0
 61c:	00379793          	slli	a5,a5,0x3
 620:	008787b3          	add	a5,a5,s0
 624:	00098593          	mv	a1,s3
 628:	00279513          	slli	a0,a5,0x2
 62c:	a55ff0ef          	jal	80 <__udivsi3>
 630:	00050993          	mv	s3,a0
 634:	01051b13          	slli	s6,a0,0x10
 638:	010b5b13          	srli	s6,s6,0x10
 63c:	00890433          	add	s0,s2,s0
 640:	01041413          	slli	s0,s0,0x10
 644:	01045413          	srli	s0,s0,0x10
 648:	00090513          	mv	a0,s2
 64c:	9d9ff0ef          	jal	24 <putchar_uart>
 650:	00010937          	lui	s2,0x10
 654:	fff90913          	addi	s2,s2,-1 # ffff <__rodata_end+0xf727>
 658:	012a7533          	and	a0,s4,s2
 65c:	9c9ff0ef          	jal	24 <putchar_uart>
 660:	0044a503          	lw	a0,4(s1)
 664:	9c1ff0ef          	jal	24 <putchar_uart>
 668:	0129f533          	and	a0,s3,s2
 66c:	9b9ff0ef          	jal	24 <putchar_uart>
 670:	0004a503          	lw	a0,0(s1)
 674:	9b1ff0ef          	jal	24 <putchar_uart>
 678:	00040513          	mv	a0,s0
 67c:	9a9ff0ef          	jal	24 <putchar_uart>
 680:	01511723          	sh	s5,14(sp)
 684:	01611723          	sh	s6,14(sp)
 688:	00811723          	sh	s0,14(sp)
 68c:	00e15783          	lhu	a5,14(sp)
 690:	02c12083          	lw	ra,44(sp)
 694:	02812403          	lw	s0,40(sp)
 698:	02412483          	lw	s1,36(sp)
 69c:	02012903          	lw	s2,32(sp)
 6a0:	01c12983          	lw	s3,28(sp)
 6a4:	01812a03          	lw	s4,24(sp)
 6a8:	01412a83          	lw	s5,20(sp)
 6ac:	01012b03          	lw	s6,16(sp)
 6b0:	03010113          	addi	sp,sp,48
 6b4:	00008067          	ret

Disassembly of section .text.warmup_sensor:

000006b8 <warmup_sensor>:
 6b8:	00040737          	lui	a4,0x40
 6bc:	00472783          	lw	a5,4(a4) # 40004 <seed>
 6c0:	00378793          	addi	a5,a5,3
 6c4:	00f72223          	sw	a5,4(a4)
 6c8:	00008067          	ret

Disassembly of section .text.train:

000006cc <train>:
 6cc:	fd010113          	addi	sp,sp,-48
 6d0:	02112623          	sw	ra,44(sp)
 6d4:	02812423          	sw	s0,40(sp)
 6d8:	02912223          	sw	s1,36(sp)
 6dc:	00050493          	mv	s1,a0
 6e0:	fd9ff0ef          	jal	6b8 <warmup_sensor>
 6e4:	00048413          	mv	s0,s1
 6e8:	02048493          	addi	s1,s1,32
 6ec:	01410513          	addi	a0,sp,20
 6f0:	afdff0ef          	jal	1ec <acquire_window>
 6f4:	01410513          	addi	a0,sp,20
 6f8:	b71ff0ef          	jal	268 <transform>
 6fc:	01410593          	addi	a1,sp,20
 700:	00c10513          	addi	a0,sp,12
 704:	bf9ff0ef          	jal	2fc <featurize>
 708:	00c12783          	lw	a5,12(sp)
 70c:	00f42023          	sw	a5,0(s0)
 710:	01012783          	lw	a5,16(sp)
 714:	00f42223          	sw	a5,4(s0)
 718:	00840413          	addi	s0,s0,8
 71c:	fc9418e3          	bne	s0,s1,6ec <train+0x20>
 720:	02c12083          	lw	ra,44(sp)
 724:	02812403          	lw	s0,40(sp)
 728:	02412483          	lw	s1,36(sp)
 72c:	03010113          	addi	sp,sp,48
 730:	00008067          	ret

Disassembly of section .text.recognize:

00000734 <recognize>:
 734:	fd010113          	addi	sp,sp,-48
 738:	02112623          	sw	ra,44(sp)
 73c:	02812423          	sw	s0,40(sp)
 740:	02912223          	sw	s1,36(sp)
 744:	00050493          	mv	s1,a0
 748:	00012a23          	sw	zero,20(sp)
 74c:	00012e23          	sw	zero,28(sp)
 750:	00012c23          	sw	zero,24(sp)
 754:	00400413          	li	s0,4
 758:	00810513          	addi	a0,sp,8
 75c:	a91ff0ef          	jal	1ec <acquire_window>
 760:	00810513          	addi	a0,sp,8
 764:	b05ff0ef          	jal	268 <transform>
 768:	00810593          	addi	a1,sp,8
 76c:	00010513          	mv	a0,sp
 770:	b8dff0ef          	jal	2fc <featurize>
 774:	00048593          	mv	a1,s1
 778:	00010513          	mv	a0,sp
 77c:	d55ff0ef          	jal	4d0 <classify>
 780:	00050593          	mv	a1,a0
 784:	01410513          	addi	a0,sp,20
 788:	df9ff0ef          	jal	580 <record_stats>
 78c:	fff40793          	addi	a5,s0,-1
 790:	01079413          	slli	s0,a5,0x10
 794:	01045413          	srli	s0,s0,0x10
 798:	01079713          	slli	a4,a5,0x10
 79c:	01075713          	srli	a4,a4,0x10
 7a0:	fa071ce3          	bnez	a4,758 <recognize+0x24>
 7a4:	01410513          	addi	a0,sp,20
 7a8:	e11ff0ef          	jal	5b8 <print_stats>
 7ac:	02c12083          	lw	ra,44(sp)
 7b0:	02812403          	lw	s0,40(sp)
 7b4:	02412483          	lw	s1,36(sp)
 7b8:	03010113          	addi	sp,sp,48
 7bc:	00008067          	ret

Disassembly of section .text.select_mode:

000007c0 <select_mode>:
 7c0:	00040737          	lui	a4,0x40
 7c4:	00875783          	lhu	a5,8(a4) # 40008 <count>
 7c8:	00178793          	addi	a5,a5,1
 7cc:	01079793          	slli	a5,a5,0x10
 7d0:	0107d793          	srli	a5,a5,0x10
 7d4:	00f71423          	sh	a5,8(a4)
 7d8:	00200713          	li	a4,2
 7dc:	02f77c63          	bgeu	a4,a5,814 <select_mode+0x54>
 7e0:	00400713          	li	a4,4
 7e4:	02f77063          	bgeu	a4,a5,804 <select_mode+0x44>
 7e8:	00600713          	li	a4,6
 7ec:	04f77063          	bgeu	a4,a5,82c <select_mode+0x6c>
 7f0:	000407b7          	lui	a5,0x40
 7f4:	00100713          	li	a4,1
 7f8:	00e78023          	sb	a4,0(a5) # 40000 <done>
 7fc:	00000513          	li	a0,0
 800:	00008067          	ret
 804:	00200793          	li	a5,2
 808:	0100006f          	j	818 <select_mode+0x58>
 80c:	00300793          	li	a5,3
 810:	0140006f          	j	824 <select_mode+0x64>
 814:	00100793          	li	a5,1
 818:	00054703          	lbu	a4,0(a0)
 81c:	fef708e3          	beq	a4,a5,80c <select_mode+0x4c>
 820:	00f50023          	sb	a5,0(a0)
 824:	00078513          	mv	a0,a5
 828:	00008067          	ret
 82c:	00000793          	li	a5,0
 830:	ff1ff06f          	j	820 <select_mode+0x60>

Disassembly of section .text.benchmark_main:

00000834 <benchmark_main>:
 834:	fa010113          	addi	sp,sp,-96
 838:	04112e23          	sw	ra,92(sp)
 83c:	04812c23          	sw	s0,88(sp)
 840:	04912a23          	sw	s1,84(sp)
 844:	00300793          	li	a5,3
 848:	04f107a3          	sb	a5,79(sp)
 84c:	000407b7          	lui	a5,0x40
 850:	00079423          	sh	zero,8(a5) # 40008 <count>
 854:	fc4ff0ef          	jal	18 <getchar_uart>
 858:	0ff57513          	zext.b	a0,a0
 85c:	000407b7          	lui	a5,0x40
 860:	00a7a223          	sw	a0,4(a5) # 40004 <seed>
 864:	000407b7          	lui	a5,0x40
 868:	00078023          	sb	zero,0(a5) # 40000 <done>
 86c:	00078413          	mv	s0,a5
 870:	00100493          	li	s1,1
 874:	00c0006f          	j	880 <benchmark_main+0x4c>
 878:	00c10513          	addi	a0,sp,12
 87c:	e51ff0ef          	jal	6cc <train>
 880:	00044783          	lbu	a5,0(s0)
 884:	02079e63          	bnez	a5,8c0 <benchmark_main+0x8c>
 888:	04f10513          	addi	a0,sp,79
 88c:	f35ff0ef          	jal	7c0 <select_mode>
 890:	00044783          	lbu	a5,0(s0)
 894:	02079663          	bnez	a5,8c0 <benchmark_main+0x8c>
 898:	00950e63          	beq	a0,s1,8b4 <benchmark_main+0x80>
 89c:	00200793          	li	a5,2
 8a0:	fcf50ce3          	beq	a0,a5,878 <benchmark_main+0x44>
 8a4:	fc051ee3          	bnez	a0,880 <benchmark_main+0x4c>
 8a8:	00c10513          	addi	a0,sp,12
 8ac:	e89ff0ef          	jal	734 <recognize>
 8b0:	fd1ff06f          	j	880 <benchmark_main+0x4c>
 8b4:	02c10513          	addi	a0,sp,44
 8b8:	e15ff0ef          	jal	6cc <train>
 8bc:	fc5ff06f          	j	880 <benchmark_main+0x4c>
 8c0:	00000513          	li	a0,0
 8c4:	05c12083          	lw	ra,92(sp)
 8c8:	05812403          	lw	s0,88(sp)
 8cc:	05412483          	lw	s1,84(sp)
 8d0:	06010113          	addi	sp,sp,96
 8d4:	00008067          	ret
