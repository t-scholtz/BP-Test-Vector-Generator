Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	208000ef          	jal	210 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	214000ef          	jal	23c <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	20c000ef          	jal	23c <getchar_uart>
  34:	fea42423          	sw	a0,-24(s0)
  38:	fec42703          	lw	a4,-20(s0)
  3c:	fe842783          	lw	a5,-24(s0)
  40:	00f707b3          	add	a5,a4,a5
  44:	00078513          	mv	a0,a5
  48:	218000ef          	jal	260 <putchar_uart>
  4c:	fec42703          	lw	a4,-20(s0)
  50:	fe842783          	lw	a5,-24(s0)
  54:	40f707b3          	sub	a5,a4,a5
  58:	00078513          	mv	a0,a5
  5c:	204000ef          	jal	260 <putchar_uart>
  60:	fe842583          	lw	a1,-24(s0)
  64:	fec42503          	lw	a0,-20(s0)
  68:	2b8000ef          	jal	320 <__mulsi3>
  6c:	00050793          	mv	a5,a0
  70:	00078513          	mv	a0,a5
  74:	1ec000ef          	jal	260 <putchar_uart>
  78:	fe842583          	lw	a1,-24(s0)
  7c:	fec42503          	lw	a0,-20(s0)
  80:	59c000ef          	jal	61c <__divsi3>
  84:	00050793          	mv	a5,a0
  88:	00078513          	mv	a0,a5
  8c:	1d4000ef          	jal	260 <putchar_uart>
  90:	fec42783          	lw	a5,-20(s0)
  94:	fe842583          	lw	a1,-24(s0)
  98:	00078513          	mv	a0,a5
  9c:	5c0000ef          	jal	65c <__modsi3>
  a0:	00050793          	mv	a5,a0
  a4:	00078513          	mv	a0,a5
  a8:	1b8000ef          	jal	260 <putchar_uart>
  ac:	fec42703          	lw	a4,-20(s0)
  b0:	fe842783          	lw	a5,-24(s0)
  b4:	00f777b3          	and	a5,a4,a5
  b8:	00078513          	mv	a0,a5
  bc:	1a4000ef          	jal	260 <putchar_uart>
  c0:	fec42703          	lw	a4,-20(s0)
  c4:	fe842783          	lw	a5,-24(s0)
  c8:	00f767b3          	or	a5,a4,a5
  cc:	00078513          	mv	a0,a5
  d0:	190000ef          	jal	260 <putchar_uart>
  d4:	fec42703          	lw	a4,-20(s0)
  d8:	fe842783          	lw	a5,-24(s0)
  dc:	00f747b3          	xor	a5,a4,a5
  e0:	00078513          	mv	a0,a5
  e4:	17c000ef          	jal	260 <putchar_uart>
  e8:	fec42783          	lw	a5,-20(s0)
  ec:	fff7c793          	not	a5,a5
  f0:	00078513          	mv	a0,a5
  f4:	16c000ef          	jal	260 <putchar_uart>
  f8:	fe842783          	lw	a5,-24(s0)
  fc:	fff7c793          	not	a5,a5
 100:	00078513          	mv	a0,a5
 104:	15c000ef          	jal	260 <putchar_uart>
 108:	fec42783          	lw	a5,-20(s0)
 10c:	00279793          	slli	a5,a5,0x2
 110:	00078513          	mv	a0,a5
 114:	14c000ef          	jal	260 <putchar_uart>
 118:	fe842783          	lw	a5,-24(s0)
 11c:	4027d793          	srai	a5,a5,0x2
 120:	00078513          	mv	a0,a5
 124:	13c000ef          	jal	260 <putchar_uart>
 128:	fec42783          	lw	a5,-20(s0)
 12c:	40f007b3          	neg	a5,a5
 130:	00078513          	mv	a0,a5
 134:	12c000ef          	jal	260 <putchar_uart>
 138:	fe842503          	lw	a0,-24(s0)
 13c:	124000ef          	jal	260 <putchar_uart>
 140:	fec42783          	lw	a5,-20(s0)
 144:	fef42223          	sw	a5,-28(s0)
 148:	fe442703          	lw	a4,-28(s0)
 14c:	fe842783          	lw	a5,-24(s0)
 150:	00f707b3          	add	a5,a4,a5
 154:	fef42223          	sw	a5,-28(s0)
 158:	fe442503          	lw	a0,-28(s0)
 15c:	104000ef          	jal	260 <putchar_uart>
 160:	fe442783          	lw	a5,-28(s0)
 164:	fff78793          	addi	a5,a5,-1
 168:	fef42223          	sw	a5,-28(s0)
 16c:	fe442503          	lw	a0,-28(s0)
 170:	0f0000ef          	jal	260 <putchar_uart>
 174:	fe442783          	lw	a5,-28(s0)
 178:	00179793          	slli	a5,a5,0x1
 17c:	fef42223          	sw	a5,-28(s0)
 180:	fe442503          	lw	a0,-28(s0)
 184:	0dc000ef          	jal	260 <putchar_uart>
 188:	fe442783          	lw	a5,-28(s0)
 18c:	4017d793          	srai	a5,a5,0x1
 190:	fef42223          	sw	a5,-28(s0)
 194:	fe442503          	lw	a0,-28(s0)
 198:	0c8000ef          	jal	260 <putchar_uart>
 19c:	fec42783          	lw	a5,-20(s0)
 1a0:	00078a63          	beqz	a5,1b4 <benchmark_main+0x19c>
 1a4:	fe842783          	lw	a5,-24(s0)
 1a8:	00078663          	beqz	a5,1b4 <benchmark_main+0x19c>
 1ac:	00100793          	li	a5,1
 1b0:	0080006f          	j	1b8 <benchmark_main+0x1a0>
 1b4:	00000793          	li	a5,0
 1b8:	00078513          	mv	a0,a5
 1bc:	0a4000ef          	jal	260 <putchar_uart>
 1c0:	fec42783          	lw	a5,-20(s0)
 1c4:	00079663          	bnez	a5,1d0 <benchmark_main+0x1b8>
 1c8:	fe842783          	lw	a5,-24(s0)
 1cc:	00078663          	beqz	a5,1d8 <benchmark_main+0x1c0>
 1d0:	00100793          	li	a5,1
 1d4:	0080006f          	j	1dc <benchmark_main+0x1c4>
 1d8:	00000793          	li	a5,0
 1dc:	00078513          	mv	a0,a5
 1e0:	080000ef          	jal	260 <putchar_uart>
 1e4:	fec42783          	lw	a5,-20(s0)
 1e8:	0017b793          	seqz	a5,a5
 1ec:	0ff7f793          	zext.b	a5,a5
 1f0:	00078513          	mv	a0,a5
 1f4:	06c000ef          	jal	260 <putchar_uart>
 1f8:	00000793          	li	a5,0
 1fc:	00078513          	mv	a0,a5
 200:	01c12083          	lw	ra,28(sp)
 204:	01812403          	lw	s0,24(sp)
 208:	02010113          	addi	sp,sp,32
 20c:	00008067          	ret

00000210 <main>:
 210:	ff010113          	addi	sp,sp,-16
 214:	00112623          	sw	ra,12(sp)
 218:	00812423          	sw	s0,8(sp)
 21c:	01010413          	addi	s0,sp,16
 220:	df9ff0ef          	jal	18 <benchmark_main>
 224:	00000793          	li	a5,0
 228:	00078513          	mv	a0,a5
 22c:	00c12083          	lw	ra,12(sp)
 230:	00812403          	lw	s0,8(sp)
 234:	01010113          	addi	sp,sp,16
 238:	00008067          	ret

0000023c <getchar_uart>:
 23c:	ff010113          	addi	sp,sp,-16
 240:	00812623          	sw	s0,12(sp)
 244:	01010413          	addi	s0,sp,16
 248:	400007b7          	lui	a5,0x40000
 24c:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 250:	00078513          	mv	a0,a5
 254:	00c12403          	lw	s0,12(sp)
 258:	01010113          	addi	sp,sp,16
 25c:	00008067          	ret

00000260 <putchar_uart>:
 260:	fe010113          	addi	sp,sp,-32
 264:	00812e23          	sw	s0,28(sp)
 268:	02010413          	addi	s0,sp,32
 26c:	fea42623          	sw	a0,-20(s0)
 270:	400007b7          	lui	a5,0x40000
 274:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 278:	fec42703          	lw	a4,-20(s0)
 27c:	00e7a023          	sw	a4,0(a5)
 280:	00000013          	nop
 284:	01c12403          	lw	s0,28(sp)
 288:	02010113          	addi	sp,sp,32
 28c:	00008067          	ret

00000290 <__umulsi3>:
 290:	fd010113          	addi	sp,sp,-48
 294:	02812623          	sw	s0,44(sp)
 298:	03010413          	addi	s0,sp,48
 29c:	fca42e23          	sw	a0,-36(s0)
 2a0:	fcb42c23          	sw	a1,-40(s0)
 2a4:	fdc42703          	lw	a4,-36(s0)
 2a8:	fd842783          	lw	a5,-40(s0)
 2ac:	00f77e63          	bgeu	a4,a5,2c8 <__umulsi3+0x38>
 2b0:	fdc42783          	lw	a5,-36(s0)
 2b4:	fef42423          	sw	a5,-24(s0)
 2b8:	fd842783          	lw	a5,-40(s0)
 2bc:	fcf42e23          	sw	a5,-36(s0)
 2c0:	fe842783          	lw	a5,-24(s0)
 2c4:	fcf42c23          	sw	a5,-40(s0)
 2c8:	fe042623          	sw	zero,-20(s0)
 2cc:	0380006f          	j	304 <__umulsi3+0x74>
 2d0:	fd842783          	lw	a5,-40(s0)
 2d4:	0017f793          	andi	a5,a5,1
 2d8:	00078a63          	beqz	a5,2ec <__umulsi3+0x5c>
 2dc:	fec42703          	lw	a4,-20(s0)
 2e0:	fdc42783          	lw	a5,-36(s0)
 2e4:	00f707b3          	add	a5,a4,a5
 2e8:	fef42623          	sw	a5,-20(s0)
 2ec:	fdc42783          	lw	a5,-36(s0)
 2f0:	00179793          	slli	a5,a5,0x1
 2f4:	fcf42e23          	sw	a5,-36(s0)
 2f8:	fd842783          	lw	a5,-40(s0)
 2fc:	0017d793          	srli	a5,a5,0x1
 300:	fcf42c23          	sw	a5,-40(s0)
 304:	fd842783          	lw	a5,-40(s0)
 308:	fc0794e3          	bnez	a5,2d0 <__umulsi3+0x40>
 30c:	fec42783          	lw	a5,-20(s0)
 310:	00078513          	mv	a0,a5
 314:	02c12403          	lw	s0,44(sp)
 318:	03010113          	addi	sp,sp,48
 31c:	00008067          	ret

00000320 <__mulsi3>:
 320:	fd010113          	addi	sp,sp,-48
 324:	02112623          	sw	ra,44(sp)
 328:	02812423          	sw	s0,40(sp)
 32c:	03010413          	addi	s0,sp,48
 330:	fca42e23          	sw	a0,-36(s0)
 334:	fcb42c23          	sw	a1,-40(s0)
 338:	fdc42783          	lw	a5,-36(s0)
 33c:	0007de63          	bgez	a5,358 <__mulsi3+0x38>
 340:	00100793          	li	a5,1
 344:	fef42623          	sw	a5,-20(s0)
 348:	fdc42783          	lw	a5,-36(s0)
 34c:	40f007b3          	neg	a5,a5
 350:	fcf42e23          	sw	a5,-36(s0)
 354:	0080006f          	j	35c <__mulsi3+0x3c>
 358:	fe042623          	sw	zero,-20(s0)
 35c:	fd842783          	lw	a5,-40(s0)
 360:	0007de63          	bgez	a5,37c <__mulsi3+0x5c>
 364:	00100793          	li	a5,1
 368:	fef42423          	sw	a5,-24(s0)
 36c:	fd842783          	lw	a5,-40(s0)
 370:	40f007b3          	neg	a5,a5
 374:	fcf42c23          	sw	a5,-40(s0)
 378:	0080006f          	j	380 <__mulsi3+0x60>
 37c:	fe042423          	sw	zero,-24(s0)
 380:	fdc42783          	lw	a5,-36(s0)
 384:	fd842703          	lw	a4,-40(s0)
 388:	00070593          	mv	a1,a4
 38c:	00078513          	mv	a0,a5
 390:	f01ff0ef          	jal	290 <__umulsi3>
 394:	fea42223          	sw	a0,-28(s0)
 398:	fec42703          	lw	a4,-20(s0)
 39c:	fe842783          	lw	a5,-24(s0)
 3a0:	00f70863          	beq	a4,a5,3b0 <__mulsi3+0x90>
 3a4:	fe442783          	lw	a5,-28(s0)
 3a8:	40f007b3          	neg	a5,a5
 3ac:	0080006f          	j	3b4 <__mulsi3+0x94>
 3b0:	fe442783          	lw	a5,-28(s0)
 3b4:	00078513          	mv	a0,a5
 3b8:	02c12083          	lw	ra,44(sp)
 3bc:	02812403          	lw	s0,40(sp)
 3c0:	03010113          	addi	sp,sp,48
 3c4:	00008067          	ret

000003c8 <__udiv_umod_si3>:
 3c8:	fd010113          	addi	sp,sp,-48
 3cc:	02812623          	sw	s0,44(sp)
 3d0:	03010413          	addi	s0,sp,48
 3d4:	fca42e23          	sw	a0,-36(s0)
 3d8:	fcb42c23          	sw	a1,-40(s0)
 3dc:	fcc42a23          	sw	a2,-44(s0)
 3e0:	fd842783          	lw	a5,-40(s0)
 3e4:	00079663          	bnez	a5,3f0 <__udiv_umod_si3+0x28>
 3e8:	00000793          	li	a5,0
 3ec:	0ac0006f          	j	498 <__udiv_umod_si3+0xd0>
 3f0:	00100793          	li	a5,1
 3f4:	fef42423          	sw	a5,-24(s0)
 3f8:	01c0006f          	j	414 <__udiv_umod_si3+0x4c>
 3fc:	fe842783          	lw	a5,-24(s0)
 400:	00179793          	slli	a5,a5,0x1
 404:	fef42423          	sw	a5,-24(s0)
 408:	fd842783          	lw	a5,-40(s0)
 40c:	00179793          	slli	a5,a5,0x1
 410:	fcf42c23          	sw	a5,-40(s0)
 414:	fd842703          	lw	a4,-40(s0)
 418:	fdc42783          	lw	a5,-36(s0)
 41c:	00f77663          	bgeu	a4,a5,428 <__udiv_umod_si3+0x60>
 420:	fd842783          	lw	a5,-40(s0)
 424:	fc07dce3          	bgez	a5,3fc <__udiv_umod_si3+0x34>
 428:	fe042623          	sw	zero,-20(s0)
 42c:	0480006f          	j	474 <__udiv_umod_si3+0xac>
 430:	fd842703          	lw	a4,-40(s0)
 434:	fdc42783          	lw	a5,-36(s0)
 438:	02e7e263          	bltu	a5,a4,45c <__udiv_umod_si3+0x94>
 43c:	fdc42703          	lw	a4,-36(s0)
 440:	fd842783          	lw	a5,-40(s0)
 444:	40f707b3          	sub	a5,a4,a5
 448:	fcf42e23          	sw	a5,-36(s0)
 44c:	fec42703          	lw	a4,-20(s0)
 450:	fe842783          	lw	a5,-24(s0)
 454:	00f707b3          	add	a5,a4,a5
 458:	fef42623          	sw	a5,-20(s0)
 45c:	fe842783          	lw	a5,-24(s0)
 460:	0017d793          	srli	a5,a5,0x1
 464:	fef42423          	sw	a5,-24(s0)
 468:	fd842783          	lw	a5,-40(s0)
 46c:	0017d793          	srli	a5,a5,0x1
 470:	fcf42c23          	sw	a5,-40(s0)
 474:	fdc42783          	lw	a5,-36(s0)
 478:	00078663          	beqz	a5,484 <__udiv_umod_si3+0xbc>
 47c:	fe842783          	lw	a5,-24(s0)
 480:	fa0798e3          	bnez	a5,430 <__udiv_umod_si3+0x68>
 484:	fd442783          	lw	a5,-44(s0)
 488:	00078663          	beqz	a5,494 <__udiv_umod_si3+0xcc>
 48c:	fec42783          	lw	a5,-20(s0)
 490:	0080006f          	j	498 <__udiv_umod_si3+0xd0>
 494:	fdc42783          	lw	a5,-36(s0)
 498:	00078513          	mv	a0,a5
 49c:	02c12403          	lw	s0,44(sp)
 4a0:	03010113          	addi	sp,sp,48
 4a4:	00008067          	ret

000004a8 <__udivsi3>:
 4a8:	fe010113          	addi	sp,sp,-32
 4ac:	00112e23          	sw	ra,28(sp)
 4b0:	00812c23          	sw	s0,24(sp)
 4b4:	02010413          	addi	s0,sp,32
 4b8:	fea42623          	sw	a0,-20(s0)
 4bc:	feb42423          	sw	a1,-24(s0)
 4c0:	fec42783          	lw	a5,-20(s0)
 4c4:	fe842703          	lw	a4,-24(s0)
 4c8:	00100613          	li	a2,1
 4cc:	00070593          	mv	a1,a4
 4d0:	00078513          	mv	a0,a5
 4d4:	ef5ff0ef          	jal	3c8 <__udiv_umod_si3>
 4d8:	00050793          	mv	a5,a0
 4dc:	00078513          	mv	a0,a5
 4e0:	01c12083          	lw	ra,28(sp)
 4e4:	01812403          	lw	s0,24(sp)
 4e8:	02010113          	addi	sp,sp,32
 4ec:	00008067          	ret

000004f0 <__umodsi3>:
 4f0:	fe010113          	addi	sp,sp,-32
 4f4:	00112e23          	sw	ra,28(sp)
 4f8:	00812c23          	sw	s0,24(sp)
 4fc:	02010413          	addi	s0,sp,32
 500:	fea42623          	sw	a0,-20(s0)
 504:	feb42423          	sw	a1,-24(s0)
 508:	fec42783          	lw	a5,-20(s0)
 50c:	fe842703          	lw	a4,-24(s0)
 510:	00000613          	li	a2,0
 514:	00070593          	mv	a1,a4
 518:	00078513          	mv	a0,a5
 51c:	eadff0ef          	jal	3c8 <__udiv_umod_si3>
 520:	00050793          	mv	a5,a0
 524:	00078513          	mv	a0,a5
 528:	01c12083          	lw	ra,28(sp)
 52c:	01812403          	lw	s0,24(sp)
 530:	02010113          	addi	sp,sp,32
 534:	00008067          	ret

00000538 <__div_mod_si3>:
 538:	fd010113          	addi	sp,sp,-48
 53c:	02112623          	sw	ra,44(sp)
 540:	02812423          	sw	s0,40(sp)
 544:	03010413          	addi	s0,sp,48
 548:	fca42e23          	sw	a0,-36(s0)
 54c:	fcb42c23          	sw	a1,-40(s0)
 550:	fcc42a23          	sw	a2,-44(s0)
 554:	fd842783          	lw	a5,-40(s0)
 558:	00079663          	bnez	a5,564 <__div_mod_si3+0x2c>
 55c:	00000793          	li	a5,0
 560:	0a80006f          	j	608 <__div_mod_si3+0xd0>
 564:	fdc42783          	lw	a5,-36(s0)
 568:	0007de63          	bgez	a5,584 <__div_mod_si3+0x4c>
 56c:	00100793          	li	a5,1
 570:	fef42623          	sw	a5,-20(s0)
 574:	fdc42783          	lw	a5,-36(s0)
 578:	40f007b3          	neg	a5,a5
 57c:	fcf42e23          	sw	a5,-36(s0)
 580:	0080006f          	j	588 <__div_mod_si3+0x50>
 584:	fe042623          	sw	zero,-20(s0)
 588:	fd842783          	lw	a5,-40(s0)
 58c:	0007de63          	bgez	a5,5a8 <__div_mod_si3+0x70>
 590:	00100793          	li	a5,1
 594:	fef42423          	sw	a5,-24(s0)
 598:	fd842783          	lw	a5,-40(s0)
 59c:	40f007b3          	neg	a5,a5
 5a0:	fcf42c23          	sw	a5,-40(s0)
 5a4:	0080006f          	j	5ac <__div_mod_si3+0x74>
 5a8:	fe042423          	sw	zero,-24(s0)
 5ac:	fdc42783          	lw	a5,-36(s0)
 5b0:	fd842703          	lw	a4,-40(s0)
 5b4:	fd442603          	lw	a2,-44(s0)
 5b8:	00070593          	mv	a1,a4
 5bc:	00078513          	mv	a0,a5
 5c0:	e09ff0ef          	jal	3c8 <__udiv_umod_si3>
 5c4:	fea42223          	sw	a0,-28(s0)
 5c8:	fd442783          	lw	a5,-44(s0)
 5cc:	02078263          	beqz	a5,5f0 <__div_mod_si3+0xb8>
 5d0:	fec42703          	lw	a4,-20(s0)
 5d4:	fe842783          	lw	a5,-24(s0)
 5d8:	00f70863          	beq	a4,a5,5e8 <__div_mod_si3+0xb0>
 5dc:	fe442783          	lw	a5,-28(s0)
 5e0:	40f007b3          	neg	a5,a5
 5e4:	0240006f          	j	608 <__div_mod_si3+0xd0>
 5e8:	fe442783          	lw	a5,-28(s0)
 5ec:	01c0006f          	j	608 <__div_mod_si3+0xd0>
 5f0:	fec42783          	lw	a5,-20(s0)
 5f4:	00078863          	beqz	a5,604 <__div_mod_si3+0xcc>
 5f8:	fe442783          	lw	a5,-28(s0)
 5fc:	40f007b3          	neg	a5,a5
 600:	0080006f          	j	608 <__div_mod_si3+0xd0>
 604:	fe442783          	lw	a5,-28(s0)
 608:	00078513          	mv	a0,a5
 60c:	02c12083          	lw	ra,44(sp)
 610:	02812403          	lw	s0,40(sp)
 614:	03010113          	addi	sp,sp,48
 618:	00008067          	ret

0000061c <__divsi3>:
 61c:	fe010113          	addi	sp,sp,-32
 620:	00112e23          	sw	ra,28(sp)
 624:	00812c23          	sw	s0,24(sp)
 628:	02010413          	addi	s0,sp,32
 62c:	fea42623          	sw	a0,-20(s0)
 630:	feb42423          	sw	a1,-24(s0)
 634:	00100613          	li	a2,1
 638:	fe842583          	lw	a1,-24(s0)
 63c:	fec42503          	lw	a0,-20(s0)
 640:	ef9ff0ef          	jal	538 <__div_mod_si3>
 644:	00050793          	mv	a5,a0
 648:	00078513          	mv	a0,a5
 64c:	01c12083          	lw	ra,28(sp)
 650:	01812403          	lw	s0,24(sp)
 654:	02010113          	addi	sp,sp,32
 658:	00008067          	ret

0000065c <__modsi3>:
 65c:	fe010113          	addi	sp,sp,-32
 660:	00112e23          	sw	ra,28(sp)
 664:	00812c23          	sw	s0,24(sp)
 668:	02010413          	addi	s0,sp,32
 66c:	fea42623          	sw	a0,-20(s0)
 670:	feb42423          	sw	a1,-24(s0)
 674:	00000613          	li	a2,0
 678:	fe842583          	lw	a1,-24(s0)
 67c:	fec42503          	lw	a0,-20(s0)
 680:	eb9ff0ef          	jal	538 <__div_mod_si3>
 684:	00050793          	mv	a5,a0
 688:	00078513          	mv	a0,a5
 68c:	01c12083          	lw	ra,28(sp)
 690:	01812403          	lw	s0,24(sp)
 694:	02010113          	addi	sp,sp,32
 698:	00008067          	ret

