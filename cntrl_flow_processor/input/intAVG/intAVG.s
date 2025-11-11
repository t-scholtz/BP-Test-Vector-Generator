
./build/programs/intAVG/intAVG.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	094000ef          	jal	9c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	00a00793          	li	a5,10
  2c:	fef42223          	sw	a5,-28(s0)
  30:	fe042623          	sw	zero,-20(s0)
  34:	fe042423          	sw	zero,-24(s0)
  38:	0240006f          	j	5c <benchmark_main+0x44>
  3c:	08c000ef          	jal	c8 <getchar_uart>
  40:	00050713          	mv	a4,a0
  44:	fec42783          	lw	a5,-20(s0)
  48:	00e787b3          	add	a5,a5,a4
  4c:	fef42623          	sw	a5,-20(s0)
  50:	fe842783          	lw	a5,-24(s0)
  54:	00178793          	addi	a5,a5,1
  58:	fef42423          	sw	a5,-24(s0)
  5c:	fe842703          	lw	a4,-24(s0)
  60:	fe442783          	lw	a5,-28(s0)
  64:	fcf74ce3          	blt	a4,a5,3c <benchmark_main+0x24>
  68:	fe442583          	lw	a1,-28(s0)
  6c:	fec42503          	lw	a0,-20(s0)
  70:	438000ef          	jal	4a8 <__divsi3>
  74:	00050793          	mv	a5,a0
  78:	fef42023          	sw	a5,-32(s0)
  7c:	fe042503          	lw	a0,-32(s0)
  80:	06c000ef          	jal	ec <putchar_uart>
  84:	00000793          	li	a5,0
  88:	00078513          	mv	a0,a5
  8c:	01c12083          	lw	ra,28(sp)
  90:	01812403          	lw	s0,24(sp)
  94:	02010113          	addi	sp,sp,32
  98:	00008067          	ret

0000009c <main>:
  9c:	ff010113          	addi	sp,sp,-16
  a0:	00112623          	sw	ra,12(sp)
  a4:	00812423          	sw	s0,8(sp)
  a8:	01010413          	addi	s0,sp,16
  ac:	f6dff0ef          	jal	18 <benchmark_main>
  b0:	00000793          	li	a5,0
  b4:	00078513          	mv	a0,a5
  b8:	00c12083          	lw	ra,12(sp)
  bc:	00812403          	lw	s0,8(sp)
  c0:	01010113          	addi	sp,sp,16
  c4:	00008067          	ret

000000c8 <getchar_uart>:
  c8:	ff010113          	addi	sp,sp,-16
  cc:	00812623          	sw	s0,12(sp)
  d0:	01010413          	addi	s0,sp,16
  d4:	400007b7          	lui	a5,0x40000
  d8:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  dc:	00078513          	mv	a0,a5
  e0:	00c12403          	lw	s0,12(sp)
  e4:	01010113          	addi	sp,sp,16
  e8:	00008067          	ret

000000ec <putchar_uart>:
  ec:	fe010113          	addi	sp,sp,-32
  f0:	00812e23          	sw	s0,28(sp)
  f4:	02010413          	addi	s0,sp,32
  f8:	fea42623          	sw	a0,-20(s0)
  fc:	400007b7          	lui	a5,0x40000
 100:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 104:	fec42703          	lw	a4,-20(s0)
 108:	00e7a023          	sw	a4,0(a5)
 10c:	00000013          	nop
 110:	01c12403          	lw	s0,28(sp)
 114:	02010113          	addi	sp,sp,32
 118:	00008067          	ret

0000011c <__umulsi3>:
 11c:	fd010113          	addi	sp,sp,-48
 120:	02812623          	sw	s0,44(sp)
 124:	03010413          	addi	s0,sp,48
 128:	fca42e23          	sw	a0,-36(s0)
 12c:	fcb42c23          	sw	a1,-40(s0)
 130:	fdc42703          	lw	a4,-36(s0)
 134:	fd842783          	lw	a5,-40(s0)
 138:	00f77e63          	bgeu	a4,a5,154 <__umulsi3+0x38>
 13c:	fdc42783          	lw	a5,-36(s0)
 140:	fef42423          	sw	a5,-24(s0)
 144:	fd842783          	lw	a5,-40(s0)
 148:	fcf42e23          	sw	a5,-36(s0)
 14c:	fe842783          	lw	a5,-24(s0)
 150:	fcf42c23          	sw	a5,-40(s0)
 154:	fe042623          	sw	zero,-20(s0)
 158:	0380006f          	j	190 <__umulsi3+0x74>
 15c:	fd842783          	lw	a5,-40(s0)
 160:	0017f793          	andi	a5,a5,1
 164:	00078a63          	beqz	a5,178 <__umulsi3+0x5c>
 168:	fec42703          	lw	a4,-20(s0)
 16c:	fdc42783          	lw	a5,-36(s0)
 170:	00f707b3          	add	a5,a4,a5
 174:	fef42623          	sw	a5,-20(s0)
 178:	fdc42783          	lw	a5,-36(s0)
 17c:	00179793          	slli	a5,a5,0x1
 180:	fcf42e23          	sw	a5,-36(s0)
 184:	fd842783          	lw	a5,-40(s0)
 188:	0017d793          	srli	a5,a5,0x1
 18c:	fcf42c23          	sw	a5,-40(s0)
 190:	fd842783          	lw	a5,-40(s0)
 194:	fc0794e3          	bnez	a5,15c <__umulsi3+0x40>
 198:	fec42783          	lw	a5,-20(s0)
 19c:	00078513          	mv	a0,a5
 1a0:	02c12403          	lw	s0,44(sp)
 1a4:	03010113          	addi	sp,sp,48
 1a8:	00008067          	ret

000001ac <__mulsi3>:
 1ac:	fd010113          	addi	sp,sp,-48
 1b0:	02112623          	sw	ra,44(sp)
 1b4:	02812423          	sw	s0,40(sp)
 1b8:	03010413          	addi	s0,sp,48
 1bc:	fca42e23          	sw	a0,-36(s0)
 1c0:	fcb42c23          	sw	a1,-40(s0)
 1c4:	fdc42783          	lw	a5,-36(s0)
 1c8:	0007de63          	bgez	a5,1e4 <__mulsi3+0x38>
 1cc:	00100793          	li	a5,1
 1d0:	fef42623          	sw	a5,-20(s0)
 1d4:	fdc42783          	lw	a5,-36(s0)
 1d8:	40f007b3          	neg	a5,a5
 1dc:	fcf42e23          	sw	a5,-36(s0)
 1e0:	0080006f          	j	1e8 <__mulsi3+0x3c>
 1e4:	fe042623          	sw	zero,-20(s0)
 1e8:	fd842783          	lw	a5,-40(s0)
 1ec:	0007de63          	bgez	a5,208 <__mulsi3+0x5c>
 1f0:	00100793          	li	a5,1
 1f4:	fef42423          	sw	a5,-24(s0)
 1f8:	fd842783          	lw	a5,-40(s0)
 1fc:	40f007b3          	neg	a5,a5
 200:	fcf42c23          	sw	a5,-40(s0)
 204:	0080006f          	j	20c <__mulsi3+0x60>
 208:	fe042423          	sw	zero,-24(s0)
 20c:	fdc42783          	lw	a5,-36(s0)
 210:	fd842703          	lw	a4,-40(s0)
 214:	00070593          	mv	a1,a4
 218:	00078513          	mv	a0,a5
 21c:	f01ff0ef          	jal	11c <__umulsi3>
 220:	fea42223          	sw	a0,-28(s0)
 224:	fec42703          	lw	a4,-20(s0)
 228:	fe842783          	lw	a5,-24(s0)
 22c:	00f70863          	beq	a4,a5,23c <__mulsi3+0x90>
 230:	fe442783          	lw	a5,-28(s0)
 234:	40f007b3          	neg	a5,a5
 238:	0080006f          	j	240 <__mulsi3+0x94>
 23c:	fe442783          	lw	a5,-28(s0)
 240:	00078513          	mv	a0,a5
 244:	02c12083          	lw	ra,44(sp)
 248:	02812403          	lw	s0,40(sp)
 24c:	03010113          	addi	sp,sp,48
 250:	00008067          	ret

00000254 <__udiv_umod_si3>:
 254:	fd010113          	addi	sp,sp,-48
 258:	02812623          	sw	s0,44(sp)
 25c:	03010413          	addi	s0,sp,48
 260:	fca42e23          	sw	a0,-36(s0)
 264:	fcb42c23          	sw	a1,-40(s0)
 268:	fcc42a23          	sw	a2,-44(s0)
 26c:	fd842783          	lw	a5,-40(s0)
 270:	00079663          	bnez	a5,27c <__udiv_umod_si3+0x28>
 274:	00000793          	li	a5,0
 278:	0ac0006f          	j	324 <__udiv_umod_si3+0xd0>
 27c:	00100793          	li	a5,1
 280:	fef42423          	sw	a5,-24(s0)
 284:	01c0006f          	j	2a0 <__udiv_umod_si3+0x4c>
 288:	fe842783          	lw	a5,-24(s0)
 28c:	00179793          	slli	a5,a5,0x1
 290:	fef42423          	sw	a5,-24(s0)
 294:	fd842783          	lw	a5,-40(s0)
 298:	00179793          	slli	a5,a5,0x1
 29c:	fcf42c23          	sw	a5,-40(s0)
 2a0:	fd842703          	lw	a4,-40(s0)
 2a4:	fdc42783          	lw	a5,-36(s0)
 2a8:	00f77663          	bgeu	a4,a5,2b4 <__udiv_umod_si3+0x60>
 2ac:	fd842783          	lw	a5,-40(s0)
 2b0:	fc07dce3          	bgez	a5,288 <__udiv_umod_si3+0x34>
 2b4:	fe042623          	sw	zero,-20(s0)
 2b8:	0480006f          	j	300 <__udiv_umod_si3+0xac>
 2bc:	fd842703          	lw	a4,-40(s0)
 2c0:	fdc42783          	lw	a5,-36(s0)
 2c4:	02e7e263          	bltu	a5,a4,2e8 <__udiv_umod_si3+0x94>
 2c8:	fdc42703          	lw	a4,-36(s0)
 2cc:	fd842783          	lw	a5,-40(s0)
 2d0:	40f707b3          	sub	a5,a4,a5
 2d4:	fcf42e23          	sw	a5,-36(s0)
 2d8:	fec42703          	lw	a4,-20(s0)
 2dc:	fe842783          	lw	a5,-24(s0)
 2e0:	00f707b3          	add	a5,a4,a5
 2e4:	fef42623          	sw	a5,-20(s0)
 2e8:	fe842783          	lw	a5,-24(s0)
 2ec:	0017d793          	srli	a5,a5,0x1
 2f0:	fef42423          	sw	a5,-24(s0)
 2f4:	fd842783          	lw	a5,-40(s0)
 2f8:	0017d793          	srli	a5,a5,0x1
 2fc:	fcf42c23          	sw	a5,-40(s0)
 300:	fdc42783          	lw	a5,-36(s0)
 304:	00078663          	beqz	a5,310 <__udiv_umod_si3+0xbc>
 308:	fe842783          	lw	a5,-24(s0)
 30c:	fa0798e3          	bnez	a5,2bc <__udiv_umod_si3+0x68>
 310:	fd442783          	lw	a5,-44(s0)
 314:	00078663          	beqz	a5,320 <__udiv_umod_si3+0xcc>
 318:	fec42783          	lw	a5,-20(s0)
 31c:	0080006f          	j	324 <__udiv_umod_si3+0xd0>
 320:	fdc42783          	lw	a5,-36(s0)
 324:	00078513          	mv	a0,a5
 328:	02c12403          	lw	s0,44(sp)
 32c:	03010113          	addi	sp,sp,48
 330:	00008067          	ret

00000334 <__udivsi3>:
 334:	fe010113          	addi	sp,sp,-32
 338:	00112e23          	sw	ra,28(sp)
 33c:	00812c23          	sw	s0,24(sp)
 340:	02010413          	addi	s0,sp,32
 344:	fea42623          	sw	a0,-20(s0)
 348:	feb42423          	sw	a1,-24(s0)
 34c:	fec42783          	lw	a5,-20(s0)
 350:	fe842703          	lw	a4,-24(s0)
 354:	00100613          	li	a2,1
 358:	00070593          	mv	a1,a4
 35c:	00078513          	mv	a0,a5
 360:	ef5ff0ef          	jal	254 <__udiv_umod_si3>
 364:	00050793          	mv	a5,a0
 368:	00078513          	mv	a0,a5
 36c:	01c12083          	lw	ra,28(sp)
 370:	01812403          	lw	s0,24(sp)
 374:	02010113          	addi	sp,sp,32
 378:	00008067          	ret

0000037c <__umodsi3>:
 37c:	fe010113          	addi	sp,sp,-32
 380:	00112e23          	sw	ra,28(sp)
 384:	00812c23          	sw	s0,24(sp)
 388:	02010413          	addi	s0,sp,32
 38c:	fea42623          	sw	a0,-20(s0)
 390:	feb42423          	sw	a1,-24(s0)
 394:	fec42783          	lw	a5,-20(s0)
 398:	fe842703          	lw	a4,-24(s0)
 39c:	00000613          	li	a2,0
 3a0:	00070593          	mv	a1,a4
 3a4:	00078513          	mv	a0,a5
 3a8:	eadff0ef          	jal	254 <__udiv_umod_si3>
 3ac:	00050793          	mv	a5,a0
 3b0:	00078513          	mv	a0,a5
 3b4:	01c12083          	lw	ra,28(sp)
 3b8:	01812403          	lw	s0,24(sp)
 3bc:	02010113          	addi	sp,sp,32
 3c0:	00008067          	ret

000003c4 <__div_mod_si3>:
 3c4:	fd010113          	addi	sp,sp,-48
 3c8:	02112623          	sw	ra,44(sp)
 3cc:	02812423          	sw	s0,40(sp)
 3d0:	03010413          	addi	s0,sp,48
 3d4:	fca42e23          	sw	a0,-36(s0)
 3d8:	fcb42c23          	sw	a1,-40(s0)
 3dc:	fcc42a23          	sw	a2,-44(s0)
 3e0:	fd842783          	lw	a5,-40(s0)
 3e4:	00079663          	bnez	a5,3f0 <__div_mod_si3+0x2c>
 3e8:	00000793          	li	a5,0
 3ec:	0a80006f          	j	494 <__div_mod_si3+0xd0>
 3f0:	fdc42783          	lw	a5,-36(s0)
 3f4:	0007de63          	bgez	a5,410 <__div_mod_si3+0x4c>
 3f8:	00100793          	li	a5,1
 3fc:	fef42623          	sw	a5,-20(s0)
 400:	fdc42783          	lw	a5,-36(s0)
 404:	40f007b3          	neg	a5,a5
 408:	fcf42e23          	sw	a5,-36(s0)
 40c:	0080006f          	j	414 <__div_mod_si3+0x50>
 410:	fe042623          	sw	zero,-20(s0)
 414:	fd842783          	lw	a5,-40(s0)
 418:	0007de63          	bgez	a5,434 <__div_mod_si3+0x70>
 41c:	00100793          	li	a5,1
 420:	fef42423          	sw	a5,-24(s0)
 424:	fd842783          	lw	a5,-40(s0)
 428:	40f007b3          	neg	a5,a5
 42c:	fcf42c23          	sw	a5,-40(s0)
 430:	0080006f          	j	438 <__div_mod_si3+0x74>
 434:	fe042423          	sw	zero,-24(s0)
 438:	fdc42783          	lw	a5,-36(s0)
 43c:	fd842703          	lw	a4,-40(s0)
 440:	fd442603          	lw	a2,-44(s0)
 444:	00070593          	mv	a1,a4
 448:	00078513          	mv	a0,a5
 44c:	e09ff0ef          	jal	254 <__udiv_umod_si3>
 450:	fea42223          	sw	a0,-28(s0)
 454:	fd442783          	lw	a5,-44(s0)
 458:	02078263          	beqz	a5,47c <__div_mod_si3+0xb8>
 45c:	fec42703          	lw	a4,-20(s0)
 460:	fe842783          	lw	a5,-24(s0)
 464:	00f70863          	beq	a4,a5,474 <__div_mod_si3+0xb0>
 468:	fe442783          	lw	a5,-28(s0)
 46c:	40f007b3          	neg	a5,a5
 470:	0240006f          	j	494 <__div_mod_si3+0xd0>
 474:	fe442783          	lw	a5,-28(s0)
 478:	01c0006f          	j	494 <__div_mod_si3+0xd0>
 47c:	fec42783          	lw	a5,-20(s0)
 480:	00078863          	beqz	a5,490 <__div_mod_si3+0xcc>
 484:	fe442783          	lw	a5,-28(s0)
 488:	40f007b3          	neg	a5,a5
 48c:	0080006f          	j	494 <__div_mod_si3+0xd0>
 490:	fe442783          	lw	a5,-28(s0)
 494:	00078513          	mv	a0,a5
 498:	02c12083          	lw	ra,44(sp)
 49c:	02812403          	lw	s0,40(sp)
 4a0:	03010113          	addi	sp,sp,48
 4a4:	00008067          	ret

000004a8 <__divsi3>:
 4a8:	fe010113          	addi	sp,sp,-32
 4ac:	00112e23          	sw	ra,28(sp)
 4b0:	00812c23          	sw	s0,24(sp)
 4b4:	02010413          	addi	s0,sp,32
 4b8:	fea42623          	sw	a0,-20(s0)
 4bc:	feb42423          	sw	a1,-24(s0)
 4c0:	00100613          	li	a2,1
 4c4:	fe842583          	lw	a1,-24(s0)
 4c8:	fec42503          	lw	a0,-20(s0)
 4cc:	ef9ff0ef          	jal	3c4 <__div_mod_si3>
 4d0:	00050793          	mv	a5,a0
 4d4:	00078513          	mv	a0,a5
 4d8:	01c12083          	lw	ra,28(sp)
 4dc:	01812403          	lw	s0,24(sp)
 4e0:	02010113          	addi	sp,sp,32
 4e4:	00008067          	ret

000004e8 <__modsi3>:
 4e8:	fe010113          	addi	sp,sp,-32
 4ec:	00112e23          	sw	ra,28(sp)
 4f0:	00812c23          	sw	s0,24(sp)
 4f4:	02010413          	addi	s0,sp,32
 4f8:	fea42623          	sw	a0,-20(s0)
 4fc:	feb42423          	sw	a1,-24(s0)
 500:	00000613          	li	a2,0
 504:	fe842583          	lw	a1,-24(s0)
 508:	fec42503          	lw	a0,-20(s0)
 50c:	eb9ff0ef          	jal	3c4 <__div_mod_si3>
 510:	00050793          	mv	a5,a0
 514:	00078513          	mv	a0,a5
 518:	01c12083          	lw	ra,28(sp)
 51c:	01812403          	lw	s0,24(sp)
 520:	02010113          	addi	sp,sp,32
 524:	00008067          	ret
