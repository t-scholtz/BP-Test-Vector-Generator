Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	0bc000ef          	jal	c4 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	0c8000ef          	jal	f0 <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	0c0000ef          	jal	f0 <getchar_uart>
  34:	fea42423          	sw	a0,-24(s0)
  38:	fec42703          	lw	a4,-20(s0)
  3c:	40000793          	li	a5,1024
  40:	00e7d863          	bge	a5,a4,50 <benchmark_main+0x38>
  44:	40000793          	li	a5,1024
  48:	fef42623          	sw	a5,-20(s0)
  4c:	0180006f          	j	64 <benchmark_main+0x4c>
  50:	fec42703          	lw	a4,-20(s0)
  54:	c0000793          	li	a5,-1024
  58:	00f75663          	bge	a4,a5,64 <benchmark_main+0x4c>
  5c:	c0000793          	li	a5,-1024
  60:	fef42623          	sw	a5,-20(s0)
  64:	fe842703          	lw	a4,-24(s0)
  68:	40000793          	li	a5,1024
  6c:	00e7d863          	bge	a5,a4,7c <benchmark_main+0x64>
  70:	40000793          	li	a5,1024
  74:	fef42623          	sw	a5,-20(s0)
  78:	0180006f          	j	90 <benchmark_main+0x78>
  7c:	fe842703          	lw	a4,-24(s0)
  80:	c0000793          	li	a5,-1024
  84:	00f75663          	bge	a4,a5,90 <benchmark_main+0x78>
  88:	c0000793          	li	a5,-1024
  8c:	fef42423          	sw	a5,-24(s0)
  90:	fe842583          	lw	a1,-24(s0)
  94:	fec42503          	lw	a0,-20(s0)
  98:	13c000ef          	jal	1d4 <__mulsi3>
  9c:	00050793          	mv	a5,a0
  a0:	fef42223          	sw	a5,-28(s0)
  a4:	fe442503          	lw	a0,-28(s0)
  a8:	06c000ef          	jal	114 <putchar_uart>
  ac:	00000793          	li	a5,0
  b0:	00078513          	mv	a0,a5
  b4:	01c12083          	lw	ra,28(sp)
  b8:	01812403          	lw	s0,24(sp)
  bc:	02010113          	addi	sp,sp,32
  c0:	00008067          	ret

000000c4 <main>:
  c4:	ff010113          	addi	sp,sp,-16
  c8:	00112623          	sw	ra,12(sp)
  cc:	00812423          	sw	s0,8(sp)
  d0:	01010413          	addi	s0,sp,16
  d4:	f45ff0ef          	jal	18 <benchmark_main>
  d8:	00000793          	li	a5,0
  dc:	00078513          	mv	a0,a5
  e0:	00c12083          	lw	ra,12(sp)
  e4:	00812403          	lw	s0,8(sp)
  e8:	01010113          	addi	sp,sp,16
  ec:	00008067          	ret

000000f0 <getchar_uart>:
  f0:	ff010113          	addi	sp,sp,-16
  f4:	00812623          	sw	s0,12(sp)
  f8:	01010413          	addi	s0,sp,16
  fc:	400007b7          	lui	a5,0x40000
 100:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 104:	00078513          	mv	a0,a5
 108:	00c12403          	lw	s0,12(sp)
 10c:	01010113          	addi	sp,sp,16
 110:	00008067          	ret

00000114 <putchar_uart>:
 114:	fe010113          	addi	sp,sp,-32
 118:	00812e23          	sw	s0,28(sp)
 11c:	02010413          	addi	s0,sp,32
 120:	fea42623          	sw	a0,-20(s0)
 124:	400007b7          	lui	a5,0x40000
 128:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 12c:	fec42703          	lw	a4,-20(s0)
 130:	00e7a023          	sw	a4,0(a5)
 134:	00000013          	nop
 138:	01c12403          	lw	s0,28(sp)
 13c:	02010113          	addi	sp,sp,32
 140:	00008067          	ret

00000144 <__umulsi3>:
 144:	fd010113          	addi	sp,sp,-48
 148:	02812623          	sw	s0,44(sp)
 14c:	03010413          	addi	s0,sp,48
 150:	fca42e23          	sw	a0,-36(s0)
 154:	fcb42c23          	sw	a1,-40(s0)
 158:	fdc42703          	lw	a4,-36(s0)
 15c:	fd842783          	lw	a5,-40(s0)
 160:	00f77e63          	bgeu	a4,a5,17c <0x17C>
 164:	fdc42783          	lw	a5,-36(s0)
 168:	fef42423          	sw	a5,-24(s0)
 16c:	fd842783          	lw	a5,-40(s0)
 170:	fcf42e23          	sw	a5,-36(s0)
 174:	fe842783          	lw	a5,-24(s0)
 178:	fcf42c23          	sw	a5,-40(s0)
 17c:	fe042623          	sw	zero,-20(s0)
 180:	0380006f          	j	1b8 <0x1B8>
 184:	fd842783          	lw	a5,-40(s0)
 188:	0017f793          	andi	a5,a5,1
 18c:	00078a63          	beqz	a5,1a0 <0x1A0>
 190:	fec42703          	lw	a4,-20(s0)
 194:	fdc42783          	lw	a5,-36(s0)
 198:	00f707b3          	add	a5,a4,a5
 19c:	fef42623          	sw	a5,-20(s0)
 1a0:	fdc42783          	lw	a5,-36(s0)
 1a4:	00179793          	slli	a5,a5,0x1
 1a8:	fcf42e23          	sw	a5,-36(s0)
 1ac:	fd842783          	lw	a5,-40(s0)
 1b0:	0017d793          	srli	a5,a5,0x1
 1b4:	fcf42c23          	sw	a5,-40(s0)
 1b8:	fd842783          	lw	a5,-40(s0)
 1bc:	fc0794e3          	bnez	a5,184 <0x184>
 1c0:	fec42783          	lw	a5,-20(s0)
 1c4:	00078513          	mv	a0,a5
 1c8:	02c12403          	lw	s0,44(sp)
 1cc:	03010113          	addi	sp,sp,48
 1d0:	00008067          	ret

000001d4 <__mulsi3>:
 1d4:	fd010113          	addi	sp,sp,-48
 1d8:	02112623          	sw	ra,44(sp)
 1dc:	02812423          	sw	s0,40(sp)
 1e0:	03010413          	addi	s0,sp,48
 1e4:	fca42e23          	sw	a0,-36(s0)
 1e8:	fcb42c23          	sw	a1,-40(s0)
 1ec:	fdc42783          	lw	a5,-36(s0)
 1f0:	0007de63          	bgez	a5,20c <__mulsi3+0x38>
 1f4:	00100793          	li	a5,1
 1f8:	fef42623          	sw	a5,-20(s0)
 1fc:	fdc42783          	lw	a5,-36(s0)
 200:	40f007b3          	neg	a5,a5
 204:	fcf42e23          	sw	a5,-36(s0)
 208:	0080006f          	j	210 <__mulsi3+0x3c>
 20c:	fe042623          	sw	zero,-20(s0)
 210:	fd842783          	lw	a5,-40(s0)
 214:	0007de63          	bgez	a5,230 <__mulsi3+0x5c>
 218:	00100793          	li	a5,1
 21c:	fef42423          	sw	a5,-24(s0)
 220:	fd842783          	lw	a5,-40(s0)
 224:	40f007b3          	neg	a5,a5
 228:	fcf42c23          	sw	a5,-40(s0)
 22c:	0080006f          	j	234 <__mulsi3+0x60>
 230:	fe042423          	sw	zero,-24(s0)
 234:	fdc42783          	lw	a5,-36(s0)
 238:	fd842703          	lw	a4,-40(s0)
 23c:	00070593          	mv	a1,a4
 240:	00078513          	mv	a0,a5
 244:	f01ff0ef          	jal	144 <__umulsi3>
 248:	fea42223          	sw	a0,-28(s0)
 24c:	fec42703          	lw	a4,-20(s0)
 250:	fe842783          	lw	a5,-24(s0)
 254:	00f70863          	beq	a4,a5,264 <__mulsi3+0x90>
 258:	fe442783          	lw	a5,-28(s0)
 25c:	40f007b3          	neg	a5,a5
 260:	0080006f          	j	268 <__mulsi3+0x94>
 264:	fe442783          	lw	a5,-28(s0)
 268:	00078513          	mv	a0,a5
 26c:	02c12083          	lw	ra,44(sp)
 270:	02812403          	lw	s0,40(sp)
 274:	03010113          	addi	sp,sp,48
 278:	00008067          	ret

0000027c <__udiv_umod_si3>:
 27c:	fd010113          	addi	sp,sp,-48
 280:	02812623          	sw	s0,44(sp)
 284:	03010413          	addi	s0,sp,48
 288:	fca42e23          	sw	a0,-36(s0)
 28c:	fcb42c23          	sw	a1,-40(s0)
 290:	fcc42a23          	sw	a2,-44(s0)
 294:	fd842783          	lw	a5,-40(s0)
 298:	00079663          	bnez	a5,2a4 <__udiv_umod_si3+0x28>
 29c:	00000793          	li	a5,0
 2a0:	0ac0006f          	j	34c <__udiv_umod_si3+0xd0>
 2a4:	00100793          	li	a5,1
 2a8:	fef42423          	sw	a5,-24(s0)
 2ac:	01c0006f          	j	2c8 <__udiv_umod_si3+0x4c>
 2b0:	fe842783          	lw	a5,-24(s0)
 2b4:	00179793          	slli	a5,a5,0x1
 2b8:	fef42423          	sw	a5,-24(s0)
 2bc:	fd842783          	lw	a5,-40(s0)
 2c0:	00179793          	slli	a5,a5,0x1
 2c4:	fcf42c23          	sw	a5,-40(s0)
 2c8:	fd842703          	lw	a4,-40(s0)
 2cc:	fdc42783          	lw	a5,-36(s0)
 2d0:	00f77663          	bgeu	a4,a5,2dc <__udiv_umod_si3+0x60>
 2d4:	fd842783          	lw	a5,-40(s0)
 2d8:	fc07dce3          	bgez	a5,2b0 <__udiv_umod_si3+0x34>
 2dc:	fe042623          	sw	zero,-20(s0)
 2e0:	0480006f          	j	328 <__udiv_umod_si3+0xac>
 2e4:	fd842703          	lw	a4,-40(s0)
 2e8:	fdc42783          	lw	a5,-36(s0)
 2ec:	02e7e263          	bltu	a5,a4,310 <__udiv_umod_si3+0x94>
 2f0:	fdc42703          	lw	a4,-36(s0)
 2f4:	fd842783          	lw	a5,-40(s0)
 2f8:	40f707b3          	sub	a5,a4,a5
 2fc:	fcf42e23          	sw	a5,-36(s0)
 300:	fec42703          	lw	a4,-20(s0)
 304:	fe842783          	lw	a5,-24(s0)
 308:	00f707b3          	add	a5,a4,a5
 30c:	fef42623          	sw	a5,-20(s0)
 310:	fe842783          	lw	a5,-24(s0)
 314:	0017d793          	srli	a5,a5,0x1
 318:	fef42423          	sw	a5,-24(s0)
 31c:	fd842783          	lw	a5,-40(s0)
 320:	0017d793          	srli	a5,a5,0x1
 324:	fcf42c23          	sw	a5,-40(s0)
 328:	fdc42783          	lw	a5,-36(s0)
 32c:	00078663          	beqz	a5,338 <__udiv_umod_si3+0xbc>
 330:	fe842783          	lw	a5,-24(s0)
 334:	fa0798e3          	bnez	a5,2e4 <__udiv_umod_si3+0x68>
 338:	fd442783          	lw	a5,-44(s0)
 33c:	00078663          	beqz	a5,348 <__udiv_umod_si3+0xcc>
 340:	fec42783          	lw	a5,-20(s0)
 344:	0080006f          	j	34c <__udiv_umod_si3+0xd0>
 348:	fdc42783          	lw	a5,-36(s0)
 34c:	00078513          	mv	a0,a5
 350:	02c12403          	lw	s0,44(sp)
 354:	03010113          	addi	sp,sp,48
 358:	00008067          	ret

0000035c <__udivsi3>:
 35c:	fe010113          	addi	sp,sp,-32
 360:	00112e23          	sw	ra,28(sp)
 364:	00812c23          	sw	s0,24(sp)
 368:	02010413          	addi	s0,sp,32
 36c:	fea42623          	sw	a0,-20(s0)
 370:	feb42423          	sw	a1,-24(s0)
 374:	fec42783          	lw	a5,-20(s0)
 378:	fe842703          	lw	a4,-24(s0)
 37c:	00100613          	li	a2,1
 380:	00070593          	mv	a1,a4
 384:	00078513          	mv	a0,a5
 388:	ef5ff0ef          	jal	27c <__udiv_umod_si3>
 38c:	00050793          	mv	a5,a0
 390:	00078513          	mv	a0,a5
 394:	01c12083          	lw	ra,28(sp)
 398:	01812403          	lw	s0,24(sp)
 39c:	02010113          	addi	sp,sp,32
 3a0:	00008067          	ret

000003a4 <__umodsi3>:
 3a4:	fe010113          	addi	sp,sp,-32
 3a8:	00112e23          	sw	ra,28(sp)
 3ac:	00812c23          	sw	s0,24(sp)
 3b0:	02010413          	addi	s0,sp,32
 3b4:	fea42623          	sw	a0,-20(s0)
 3b8:	feb42423          	sw	a1,-24(s0)
 3bc:	fec42783          	lw	a5,-20(s0)
 3c0:	fe842703          	lw	a4,-24(s0)
 3c4:	00000613          	li	a2,0
 3c8:	00070593          	mv	a1,a4
 3cc:	00078513          	mv	a0,a5
 3d0:	eadff0ef          	jal	27c <__udiv_umod_si3>
 3d4:	00050793          	mv	a5,a0
 3d8:	00078513          	mv	a0,a5
 3dc:	01c12083          	lw	ra,28(sp)
 3e0:	01812403          	lw	s0,24(sp)
 3e4:	02010113          	addi	sp,sp,32
 3e8:	00008067          	ret

000003ec <__div_mod_si3>:
 3ec:	fd010113          	addi	sp,sp,-48
 3f0:	02112623          	sw	ra,44(sp)
 3f4:	02812423          	sw	s0,40(sp)
 3f8:	03010413          	addi	s0,sp,48
 3fc:	fca42e23          	sw	a0,-36(s0)
 400:	fcb42c23          	sw	a1,-40(s0)
 404:	fcc42a23          	sw	a2,-44(s0)
 408:	fd842783          	lw	a5,-40(s0)
 40c:	00079663          	bnez	a5,418 <__div_mod_si3+0x2c>
 410:	00000793          	li	a5,0
 414:	0a80006f          	j	4bc <__div_mod_si3+0xd0>
 418:	fdc42783          	lw	a5,-36(s0)
 41c:	0007de63          	bgez	a5,438 <__div_mod_si3+0x4c>
 420:	00100793          	li	a5,1
 424:	fef42623          	sw	a5,-20(s0)
 428:	fdc42783          	lw	a5,-36(s0)
 42c:	40f007b3          	neg	a5,a5
 430:	fcf42e23          	sw	a5,-36(s0)
 434:	0080006f          	j	43c <__div_mod_si3+0x50>
 438:	fe042623          	sw	zero,-20(s0)
 43c:	fd842783          	lw	a5,-40(s0)
 440:	0007de63          	bgez	a5,45c <__div_mod_si3+0x70>
 444:	00100793          	li	a5,1
 448:	fef42423          	sw	a5,-24(s0)
 44c:	fd842783          	lw	a5,-40(s0)
 450:	40f007b3          	neg	a5,a5
 454:	fcf42c23          	sw	a5,-40(s0)
 458:	0080006f          	j	460 <__div_mod_si3+0x74>
 45c:	fe042423          	sw	zero,-24(s0)
 460:	fdc42783          	lw	a5,-36(s0)
 464:	fd842703          	lw	a4,-40(s0)
 468:	fd442603          	lw	a2,-44(s0)
 46c:	00070593          	mv	a1,a4
 470:	00078513          	mv	a0,a5
 474:	e09ff0ef          	jal	27c <__udiv_umod_si3>
 478:	fea42223          	sw	a0,-28(s0)
 47c:	fd442783          	lw	a5,-44(s0)
 480:	02078263          	beqz	a5,4a4 <__div_mod_si3+0xb8>
 484:	fec42703          	lw	a4,-20(s0)
 488:	fe842783          	lw	a5,-24(s0)
 48c:	00f70863          	beq	a4,a5,49c <__div_mod_si3+0xb0>
 490:	fe442783          	lw	a5,-28(s0)
 494:	40f007b3          	neg	a5,a5
 498:	0240006f          	j	4bc <__div_mod_si3+0xd0>
 49c:	fe442783          	lw	a5,-28(s0)
 4a0:	01c0006f          	j	4bc <__div_mod_si3+0xd0>
 4a4:	fec42783          	lw	a5,-20(s0)
 4a8:	00078863          	beqz	a5,4b8 <__div_mod_si3+0xcc>
 4ac:	fe442783          	lw	a5,-28(s0)
 4b0:	40f007b3          	neg	a5,a5
 4b4:	0080006f          	j	4bc <__div_mod_si3+0xd0>
 4b8:	fe442783          	lw	a5,-28(s0)
 4bc:	00078513          	mv	a0,a5
 4c0:	02c12083          	lw	ra,44(sp)
 4c4:	02812403          	lw	s0,40(sp)
 4c8:	03010113          	addi	sp,sp,48
 4cc:	00008067          	ret

000004d0 <__divsi3>:
 4d0:	fe010113          	addi	sp,sp,-32
 4d4:	00112e23          	sw	ra,28(sp)
 4d8:	00812c23          	sw	s0,24(sp)
 4dc:	02010413          	addi	s0,sp,32
 4e0:	fea42623          	sw	a0,-20(s0)
 4e4:	feb42423          	sw	a1,-24(s0)
 4e8:	00100613          	li	a2,1
 4ec:	fe842583          	lw	a1,-24(s0)
 4f0:	fec42503          	lw	a0,-20(s0)
 4f4:	ef9ff0ef          	jal	3ec <__div_mod_si3>
 4f8:	00050793          	mv	a5,a0
 4fc:	00078513          	mv	a0,a5
 500:	01c12083          	lw	ra,28(sp)
 504:	01812403          	lw	s0,24(sp)
 508:	02010113          	addi	sp,sp,32
 50c:	00008067          	ret

00000510 <__modsi3>:
 510:	fe010113          	addi	sp,sp,-32
 514:	00112e23          	sw	ra,28(sp)
 518:	00812c23          	sw	s0,24(sp)
 51c:	02010413          	addi	s0,sp,32
 520:	fea42623          	sw	a0,-20(s0)
 524:	feb42423          	sw	a1,-24(s0)
 528:	00000613          	li	a2,0
 52c:	fe842583          	lw	a1,-24(s0)
 530:	fec42503          	lw	a0,-20(s0)
 534:	eb9ff0ef          	jal	3ec <__div_mod_si3>
 538:	00050793          	mv	a5,a0
 53c:	00078513          	mv	a0,a5
 540:	01c12083          	lw	ra,28(sp)
 544:	01812403          	lw	s0,24(sp)
 548:	02010113          	addi	sp,sp,32
 54c:	00008067          	ret

