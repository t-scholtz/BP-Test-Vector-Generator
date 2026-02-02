Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	0b4000ef          	jal	bc <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	0c0000ef          	jal	e8 <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	0b8000ef          	jal	e8 <getchar_uart>
  34:	fea42423          	sw	a0,-24(s0)
  38:	fec42703          	lw	a4,-20(s0)
  3c:	00a00793          	li	a5,10
  40:	00e7d663          	bge	a5,a4,4c <benchmark_main+0x34>
  44:	00a00793          	li	a5,10
  48:	fef42623          	sw	a5,-20(s0)
  4c:	fec42703          	lw	a4,-20(s0)
  50:	ff600793          	li	a5,-10
  54:	00f75663          	bge	a4,a5,60 <benchmark_main+0x48>
  58:	ff600793          	li	a5,-10
  5c:	fef42623          	sw	a5,-20(s0)
  60:	fe842703          	lw	a4,-24(s0)
  64:	00a00793          	li	a5,10
  68:	00e7d663          	bge	a5,a4,74 <benchmark_main+0x5c>
  6c:	00a00793          	li	a5,10
  70:	fef42423          	sw	a5,-24(s0)
  74:	fe842703          	lw	a4,-24(s0)
  78:	ff600793          	li	a5,-10
  7c:	00f75663          	bge	a4,a5,88 <benchmark_main+0x70>
  80:	ff600793          	li	a5,-10
  84:	fef42423          	sw	a5,-24(s0)
  88:	fe842583          	lw	a1,-24(s0)
  8c:	fec42503          	lw	a0,-20(s0)
  90:	13c000ef          	jal	1cc <__mulsi3>
  94:	00050793          	mv	a5,a0
  98:	fef42223          	sw	a5,-28(s0)
  9c:	fe442503          	lw	a0,-28(s0)
  a0:	06c000ef          	jal	10c <putchar_uart>
  a4:	00000793          	li	a5,0
  a8:	00078513          	mv	a0,a5
  ac:	01c12083          	lw	ra,28(sp)
  b0:	01812403          	lw	s0,24(sp)
  b4:	02010113          	addi	sp,sp,32
  b8:	00008067          	ret

000000bc <main>:
  bc:	ff010113          	addi	sp,sp,-16
  c0:	00112623          	sw	ra,12(sp)
  c4:	00812423          	sw	s0,8(sp)
  c8:	01010413          	addi	s0,sp,16
  cc:	f4dff0ef          	jal	18 <benchmark_main>
  d0:	00000793          	li	a5,0
  d4:	00078513          	mv	a0,a5
  d8:	00c12083          	lw	ra,12(sp)
  dc:	00812403          	lw	s0,8(sp)
  e0:	01010113          	addi	sp,sp,16
  e4:	00008067          	ret

000000e8 <getchar_uart>:
  e8:	ff010113          	addi	sp,sp,-16
  ec:	00812623          	sw	s0,12(sp)
  f0:	01010413          	addi	s0,sp,16
  f4:	400007b7          	lui	a5,0x40000
  f8:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  fc:	00078513          	mv	a0,a5
 100:	00c12403          	lw	s0,12(sp)
 104:	01010113          	addi	sp,sp,16
 108:	00008067          	ret

0000010c <putchar_uart>:
 10c:	fe010113          	addi	sp,sp,-32
 110:	00812e23          	sw	s0,28(sp)
 114:	02010413          	addi	s0,sp,32
 118:	fea42623          	sw	a0,-20(s0)
 11c:	400007b7          	lui	a5,0x40000
 120:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 124:	fec42703          	lw	a4,-20(s0)
 128:	00e7a023          	sw	a4,0(a5)
 12c:	00000013          	nop
 130:	01c12403          	lw	s0,28(sp)
 134:	02010113          	addi	sp,sp,32
 138:	00008067          	ret

0000013c <__umulsi3>:
 13c:	fd010113          	addi	sp,sp,-48
 140:	02812623          	sw	s0,44(sp)
 144:	03010413          	addi	s0,sp,48
 148:	fca42e23          	sw	a0,-36(s0)
 14c:	fcb42c23          	sw	a1,-40(s0)
 150:	fdc42703          	lw	a4,-36(s0)
 154:	fd842783          	lw	a5,-40(s0)
 158:	00f77e63          	bgeu	a4,a5,174 <__umulsi3+0x38>
 15c:	fdc42783          	lw	a5,-36(s0)
 160:	fef42423          	sw	a5,-24(s0)
 164:	fd842783          	lw	a5,-40(s0)
 168:	fcf42e23          	sw	a5,-36(s0)
 16c:	fe842783          	lw	a5,-24(s0)
 170:	fcf42c23          	sw	a5,-40(s0)
 174:	fe042623          	sw	zero,-20(s0)
 178:	0380006f          	j	1b0 <__umulsi3+0x74>
 17c:	fd842783          	lw	a5,-40(s0)
 180:	0017f793          	andi	a5,a5,1
 184:	00078a63          	beqz	a5,198 <__umulsi3+0x5c>
 188:	fec42703          	lw	a4,-20(s0)
 18c:	fdc42783          	lw	a5,-36(s0)
 190:	00f707b3          	add	a5,a4,a5
 194:	fef42623          	sw	a5,-20(s0)
 198:	fdc42783          	lw	a5,-36(s0)
 19c:	00179793          	slli	a5,a5,0x1
 1a0:	fcf42e23          	sw	a5,-36(s0)
 1a4:	fd842783          	lw	a5,-40(s0)
 1a8:	0017d793          	srli	a5,a5,0x1
 1ac:	fcf42c23          	sw	a5,-40(s0)
 1b0:	fd842783          	lw	a5,-40(s0)
 1b4:	fc0794e3          	bnez	a5,17c <__umulsi3+0x40>
 1b8:	fec42783          	lw	a5,-20(s0)
 1bc:	00078513          	mv	a0,a5
 1c0:	02c12403          	lw	s0,44(sp)
 1c4:	03010113          	addi	sp,sp,48
 1c8:	00008067          	ret

000001cc <__mulsi3>:
 1cc:	fd010113          	addi	sp,sp,-48
 1d0:	02112623          	sw	ra,44(sp)
 1d4:	02812423          	sw	s0,40(sp)
 1d8:	03010413          	addi	s0,sp,48
 1dc:	fca42e23          	sw	a0,-36(s0)
 1e0:	fcb42c23          	sw	a1,-40(s0)
 1e4:	fdc42783          	lw	a5,-36(s0)
 1e8:	0007de63          	bgez	a5,204 <__mulsi3+0x38>
 1ec:	00100793          	li	a5,1
 1f0:	fef42623          	sw	a5,-20(s0)
 1f4:	fdc42783          	lw	a5,-36(s0)
 1f8:	40f007b3          	neg	a5,a5
 1fc:	fcf42e23          	sw	a5,-36(s0)
 200:	0080006f          	j	208 <__mulsi3+0x3c>
 204:	fe042623          	sw	zero,-20(s0)
 208:	fd842783          	lw	a5,-40(s0)
 20c:	0007de63          	bgez	a5,228 <__mulsi3+0x5c>
 210:	00100793          	li	a5,1
 214:	fef42423          	sw	a5,-24(s0)
 218:	fd842783          	lw	a5,-40(s0)
 21c:	40f007b3          	neg	a5,a5
 220:	fcf42c23          	sw	a5,-40(s0)
 224:	0080006f          	j	22c <__mulsi3+0x60>
 228:	fe042423          	sw	zero,-24(s0)
 22c:	fdc42783          	lw	a5,-36(s0)
 230:	fd842703          	lw	a4,-40(s0)
 234:	00070593          	mv	a1,a4
 238:	00078513          	mv	a0,a5
 23c:	f01ff0ef          	jal	13c <__umulsi3>
 240:	fea42223          	sw	a0,-28(s0)
 244:	fec42703          	lw	a4,-20(s0)
 248:	fe842783          	lw	a5,-24(s0)
 24c:	00f70863          	beq	a4,a5,25c <__mulsi3+0x90>
 250:	fe442783          	lw	a5,-28(s0)
 254:	40f007b3          	neg	a5,a5
 258:	0080006f          	j	260 <__mulsi3+0x94>
 25c:	fe442783          	lw	a5,-28(s0)
 260:	00078513          	mv	a0,a5
 264:	02c12083          	lw	ra,44(sp)
 268:	02812403          	lw	s0,40(sp)
 26c:	03010113          	addi	sp,sp,48
 270:	00008067          	ret

00000274 <__udiv_umod_si3>:
 274:	fd010113          	addi	sp,sp,-48
 278:	02812623          	sw	s0,44(sp)
 27c:	03010413          	addi	s0,sp,48
 280:	fca42e23          	sw	a0,-36(s0)
 284:	fcb42c23          	sw	a1,-40(s0)
 288:	fcc42a23          	sw	a2,-44(s0)
 28c:	fd842783          	lw	a5,-40(s0)
 290:	00079663          	bnez	a5,29c <__udiv_umod_si3+0x28>
 294:	00000793          	li	a5,0
 298:	0ac0006f          	j	344 <__udiv_umod_si3+0xd0>
 29c:	00100793          	li	a5,1
 2a0:	fef42423          	sw	a5,-24(s0)
 2a4:	01c0006f          	j	2c0 <__udiv_umod_si3+0x4c>
 2a8:	fe842783          	lw	a5,-24(s0)
 2ac:	00179793          	slli	a5,a5,0x1
 2b0:	fef42423          	sw	a5,-24(s0)
 2b4:	fd842783          	lw	a5,-40(s0)
 2b8:	00179793          	slli	a5,a5,0x1
 2bc:	fcf42c23          	sw	a5,-40(s0)
 2c0:	fd842703          	lw	a4,-40(s0)
 2c4:	fdc42783          	lw	a5,-36(s0)
 2c8:	00f77663          	bgeu	a4,a5,2d4 <__udiv_umod_si3+0x60>
 2cc:	fd842783          	lw	a5,-40(s0)
 2d0:	fc07dce3          	bgez	a5,2a8 <__udiv_umod_si3+0x34>
 2d4:	fe042623          	sw	zero,-20(s0)
 2d8:	0480006f          	j	320 <__udiv_umod_si3+0xac>
 2dc:	fd842703          	lw	a4,-40(s0)
 2e0:	fdc42783          	lw	a5,-36(s0)
 2e4:	02e7e263          	bltu	a5,a4,308 <__udiv_umod_si3+0x94>
 2e8:	fdc42703          	lw	a4,-36(s0)
 2ec:	fd842783          	lw	a5,-40(s0)
 2f0:	40f707b3          	sub	a5,a4,a5
 2f4:	fcf42e23          	sw	a5,-36(s0)
 2f8:	fec42703          	lw	a4,-20(s0)
 2fc:	fe842783          	lw	a5,-24(s0)
 300:	00f707b3          	add	a5,a4,a5
 304:	fef42623          	sw	a5,-20(s0)
 308:	fe842783          	lw	a5,-24(s0)
 30c:	0017d793          	srli	a5,a5,0x1
 310:	fef42423          	sw	a5,-24(s0)
 314:	fd842783          	lw	a5,-40(s0)
 318:	0017d793          	srli	a5,a5,0x1
 31c:	fcf42c23          	sw	a5,-40(s0)
 320:	fdc42783          	lw	a5,-36(s0)
 324:	00078663          	beqz	a5,330 <__udiv_umod_si3+0xbc>
 328:	fe842783          	lw	a5,-24(s0)
 32c:	fa0798e3          	bnez	a5,2dc <__udiv_umod_si3+0x68>
 330:	fd442783          	lw	a5,-44(s0)
 334:	00078663          	beqz	a5,340 <__udiv_umod_si3+0xcc>
 338:	fec42783          	lw	a5,-20(s0)
 33c:	0080006f          	j	344 <__udiv_umod_si3+0xd0>
 340:	fdc42783          	lw	a5,-36(s0)
 344:	00078513          	mv	a0,a5
 348:	02c12403          	lw	s0,44(sp)
 34c:	03010113          	addi	sp,sp,48
 350:	00008067          	ret

00000354 <__udivsi3>:
 354:	fe010113          	addi	sp,sp,-32
 358:	00112e23          	sw	ra,28(sp)
 35c:	00812c23          	sw	s0,24(sp)
 360:	02010413          	addi	s0,sp,32
 364:	fea42623          	sw	a0,-20(s0)
 368:	feb42423          	sw	a1,-24(s0)
 36c:	fec42783          	lw	a5,-20(s0)
 370:	fe842703          	lw	a4,-24(s0)
 374:	00100613          	li	a2,1
 378:	00070593          	mv	a1,a4
 37c:	00078513          	mv	a0,a5
 380:	ef5ff0ef          	jal	274 <__udiv_umod_si3>
 384:	00050793          	mv	a5,a0
 388:	00078513          	mv	a0,a5
 38c:	01c12083          	lw	ra,28(sp)
 390:	01812403          	lw	s0,24(sp)
 394:	02010113          	addi	sp,sp,32
 398:	00008067          	ret

0000039c <__umodsi3>:
 39c:	fe010113          	addi	sp,sp,-32
 3a0:	00112e23          	sw	ra,28(sp)
 3a4:	00812c23          	sw	s0,24(sp)
 3a8:	02010413          	addi	s0,sp,32
 3ac:	fea42623          	sw	a0,-20(s0)
 3b0:	feb42423          	sw	a1,-24(s0)
 3b4:	fec42783          	lw	a5,-20(s0)
 3b8:	fe842703          	lw	a4,-24(s0)
 3bc:	00000613          	li	a2,0
 3c0:	00070593          	mv	a1,a4
 3c4:	00078513          	mv	a0,a5
 3c8:	eadff0ef          	jal	274 <__udiv_umod_si3>
 3cc:	00050793          	mv	a5,a0
 3d0:	00078513          	mv	a0,a5
 3d4:	01c12083          	lw	ra,28(sp)
 3d8:	01812403          	lw	s0,24(sp)
 3dc:	02010113          	addi	sp,sp,32
 3e0:	00008067          	ret

000003e4 <__div_mod_si3>:
 3e4:	fd010113          	addi	sp,sp,-48
 3e8:	02112623          	sw	ra,44(sp)
 3ec:	02812423          	sw	s0,40(sp)
 3f0:	03010413          	addi	s0,sp,48
 3f4:	fca42e23          	sw	a0,-36(s0)
 3f8:	fcb42c23          	sw	a1,-40(s0)
 3fc:	fcc42a23          	sw	a2,-44(s0)
 400:	fd842783          	lw	a5,-40(s0)
 404:	00079663          	bnez	a5,410 <__div_mod_si3+0x2c>
 408:	00000793          	li	a5,0
 40c:	0a80006f          	j	4b4 <__div_mod_si3+0xd0>
 410:	fdc42783          	lw	a5,-36(s0)
 414:	0007de63          	bgez	a5,430 <__div_mod_si3+0x4c>
 418:	00100793          	li	a5,1
 41c:	fef42623          	sw	a5,-20(s0)
 420:	fdc42783          	lw	a5,-36(s0)
 424:	40f007b3          	neg	a5,a5
 428:	fcf42e23          	sw	a5,-36(s0)
 42c:	0080006f          	j	434 <__div_mod_si3+0x50>
 430:	fe042623          	sw	zero,-20(s0)
 434:	fd842783          	lw	a5,-40(s0)
 438:	0007de63          	bgez	a5,454 <__div_mod_si3+0x70>
 43c:	00100793          	li	a5,1
 440:	fef42423          	sw	a5,-24(s0)
 444:	fd842783          	lw	a5,-40(s0)
 448:	40f007b3          	neg	a5,a5
 44c:	fcf42c23          	sw	a5,-40(s0)
 450:	0080006f          	j	458 <__div_mod_si3+0x74>
 454:	fe042423          	sw	zero,-24(s0)
 458:	fdc42783          	lw	a5,-36(s0)
 45c:	fd842703          	lw	a4,-40(s0)
 460:	fd442603          	lw	a2,-44(s0)
 464:	00070593          	mv	a1,a4
 468:	00078513          	mv	a0,a5
 46c:	e09ff0ef          	jal	274 <__udiv_umod_si3>
 470:	fea42223          	sw	a0,-28(s0)
 474:	fd442783          	lw	a5,-44(s0)
 478:	02078263          	beqz	a5,49c <__div_mod_si3+0xb8>
 47c:	fec42703          	lw	a4,-20(s0)
 480:	fe842783          	lw	a5,-24(s0)
 484:	00f70863          	beq	a4,a5,494 <__div_mod_si3+0xb0>
 488:	fe442783          	lw	a5,-28(s0)
 48c:	40f007b3          	neg	a5,a5
 490:	0240006f          	j	4b4 <__div_mod_si3+0xd0>
 494:	fe442783          	lw	a5,-28(s0)
 498:	01c0006f          	j	4b4 <__div_mod_si3+0xd0>
 49c:	fec42783          	lw	a5,-20(s0)
 4a0:	00078863          	beqz	a5,4b0 <__div_mod_si3+0xcc>
 4a4:	fe442783          	lw	a5,-28(s0)
 4a8:	40f007b3          	neg	a5,a5
 4ac:	0080006f          	j	4b4 <__div_mod_si3+0xd0>
 4b0:	fe442783          	lw	a5,-28(s0)
 4b4:	00078513          	mv	a0,a5
 4b8:	02c12083          	lw	ra,44(sp)
 4bc:	02812403          	lw	s0,40(sp)
 4c0:	03010113          	addi	sp,sp,48
 4c4:	00008067          	ret

000004c8 <__divsi3>:
 4c8:	fe010113          	addi	sp,sp,-32
 4cc:	00112e23          	sw	ra,28(sp)
 4d0:	00812c23          	sw	s0,24(sp)
 4d4:	02010413          	addi	s0,sp,32
 4d8:	fea42623          	sw	a0,-20(s0)
 4dc:	feb42423          	sw	a1,-24(s0)
 4e0:	00100613          	li	a2,1
 4e4:	fe842583          	lw	a1,-24(s0)
 4e8:	fec42503          	lw	a0,-20(s0)
 4ec:	ef9ff0ef          	jal	3e4 <__div_mod_si3>
 4f0:	00050793          	mv	a5,a0
 4f4:	00078513          	mv	a0,a5
 4f8:	01c12083          	lw	ra,28(sp)
 4fc:	01812403          	lw	s0,24(sp)
 500:	02010113          	addi	sp,sp,32
 504:	00008067          	ret

00000508 <__modsi3>:
 508:	fe010113          	addi	sp,sp,-32
 50c:	00112e23          	sw	ra,28(sp)
 510:	00812c23          	sw	s0,24(sp)
 514:	02010413          	addi	s0,sp,32
 518:	fea42623          	sw	a0,-20(s0)
 51c:	feb42423          	sw	a1,-24(s0)
 520:	00000613          	li	a2,0
 524:	fe842583          	lw	a1,-24(s0)
 528:	fec42503          	lw	a0,-20(s0)
 52c:	eb9ff0ef          	jal	3e4 <__div_mod_si3>
 530:	00050793          	mv	a5,a0
 534:	00078513          	mv	a0,a5
 538:	01c12083          	lw	ra,28(sp)
 53c:	01812403          	lw	s0,24(sp)
 540:	02010113          	addi	sp,sp,32
 544:	00008067          	ret

