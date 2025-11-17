
./build/programs/Mult/Mult.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	064000ef          	jal	6c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	070000ef          	jal	98 <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	068000ef          	jal	98 <getchar_uart>
  34:	fea42423          	sw	a0,-24(s0)
  38:	fe842583          	lw	a1,-24(s0)
  3c:	fec42503          	lw	a0,-20(s0)
  40:	13c000ef          	jal	17c <__mulsi3>
  44:	00050793          	mv	a5,a0
  48:	fef42223          	sw	a5,-28(s0)
  4c:	fe442503          	lw	a0,-28(s0)
  50:	06c000ef          	jal	bc <putchar_uart>
  54:	00000793          	li	a5,0
  58:	00078513          	mv	a0,a5
  5c:	01c12083          	lw	ra,28(sp)
  60:	01812403          	lw	s0,24(sp)
  64:	02010113          	addi	sp,sp,32
  68:	00008067          	ret

0000006c <main>:
  6c:	ff010113          	addi	sp,sp,-16
  70:	00112623          	sw	ra,12(sp)
  74:	00812423          	sw	s0,8(sp)
  78:	01010413          	addi	s0,sp,16
  7c:	f9dff0ef          	jal	18 <benchmark_main>
  80:	00000793          	li	a5,0
  84:	00078513          	mv	a0,a5
  88:	00c12083          	lw	ra,12(sp)
  8c:	00812403          	lw	s0,8(sp)
  90:	01010113          	addi	sp,sp,16
  94:	00008067          	ret

00000098 <getchar_uart>:
  98:	ff010113          	addi	sp,sp,-16
  9c:	00812623          	sw	s0,12(sp)
  a0:	01010413          	addi	s0,sp,16
  a4:	400007b7          	lui	a5,0x40000
  a8:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  ac:	00078513          	mv	a0,a5
  b0:	00c12403          	lw	s0,12(sp)
  b4:	01010113          	addi	sp,sp,16
  b8:	00008067          	ret

000000bc <putchar_uart>:
  bc:	fe010113          	addi	sp,sp,-32
  c0:	00812e23          	sw	s0,28(sp)
  c4:	02010413          	addi	s0,sp,32
  c8:	fea42623          	sw	a0,-20(s0)
  cc:	400007b7          	lui	a5,0x40000
  d0:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
  d4:	fec42703          	lw	a4,-20(s0)
  d8:	00e7a023          	sw	a4,0(a5)
  dc:	00000013          	nop
  e0:	01c12403          	lw	s0,28(sp)
  e4:	02010113          	addi	sp,sp,32
  e8:	00008067          	ret

000000ec <__umulsi3>:
  ec:	fd010113          	addi	sp,sp,-48
  f0:	02812623          	sw	s0,44(sp)
  f4:	03010413          	addi	s0,sp,48
  f8:	fca42e23          	sw	a0,-36(s0)
  fc:	fcb42c23          	sw	a1,-40(s0)
 100:	fdc42703          	lw	a4,-36(s0)
 104:	fd842783          	lw	a5,-40(s0)
 108:	00f77e63          	bgeu	a4,a5,124 <__umulsi3+0x38>
 10c:	fdc42783          	lw	a5,-36(s0)
 110:	fef42423          	sw	a5,-24(s0)
 114:	fd842783          	lw	a5,-40(s0)
 118:	fcf42e23          	sw	a5,-36(s0)
 11c:	fe842783          	lw	a5,-24(s0)
 120:	fcf42c23          	sw	a5,-40(s0)
 124:	fe042623          	sw	zero,-20(s0)
 128:	0380006f          	j	160 <__umulsi3+0x74>
 12c:	fd842783          	lw	a5,-40(s0)
 130:	0017f793          	andi	a5,a5,1
 134:	00078a63          	beqz	a5,148 <__umulsi3+0x5c>
 138:	fec42703          	lw	a4,-20(s0)
 13c:	fdc42783          	lw	a5,-36(s0)
 140:	00f707b3          	add	a5,a4,a5
 144:	fef42623          	sw	a5,-20(s0)
 148:	fdc42783          	lw	a5,-36(s0)
 14c:	00179793          	slli	a5,a5,0x1
 150:	fcf42e23          	sw	a5,-36(s0)
 154:	fd842783          	lw	a5,-40(s0)
 158:	0017d793          	srli	a5,a5,0x1
 15c:	fcf42c23          	sw	a5,-40(s0)
 160:	fd842783          	lw	a5,-40(s0)
 164:	fc0794e3          	bnez	a5,12c <__umulsi3+0x40>
 168:	fec42783          	lw	a5,-20(s0)
 16c:	00078513          	mv	a0,a5
 170:	02c12403          	lw	s0,44(sp)
 174:	03010113          	addi	sp,sp,48
 178:	00008067          	ret

0000017c <__mulsi3>:
 17c:	fd010113          	addi	sp,sp,-48
 180:	02112623          	sw	ra,44(sp)
 184:	02812423          	sw	s0,40(sp)
 188:	03010413          	addi	s0,sp,48
 18c:	fca42e23          	sw	a0,-36(s0)
 190:	fcb42c23          	sw	a1,-40(s0)
 194:	fdc42783          	lw	a5,-36(s0)
 198:	0007de63          	bgez	a5,1b4 <__mulsi3+0x38>
 19c:	00100793          	li	a5,1
 1a0:	fef42623          	sw	a5,-20(s0)
 1a4:	fdc42783          	lw	a5,-36(s0)
 1a8:	40f007b3          	neg	a5,a5
 1ac:	fcf42e23          	sw	a5,-36(s0)
 1b0:	0080006f          	j	1b8 <__mulsi3+0x3c>
 1b4:	fe042623          	sw	zero,-20(s0)
 1b8:	fd842783          	lw	a5,-40(s0)
 1bc:	0007de63          	bgez	a5,1d8 <__mulsi3+0x5c>
 1c0:	00100793          	li	a5,1
 1c4:	fef42423          	sw	a5,-24(s0)
 1c8:	fd842783          	lw	a5,-40(s0)
 1cc:	40f007b3          	neg	a5,a5
 1d0:	fcf42c23          	sw	a5,-40(s0)
 1d4:	0080006f          	j	1dc <__mulsi3+0x60>
 1d8:	fe042423          	sw	zero,-24(s0)
 1dc:	fdc42783          	lw	a5,-36(s0)
 1e0:	fd842703          	lw	a4,-40(s0)
 1e4:	00070593          	mv	a1,a4
 1e8:	00078513          	mv	a0,a5
 1ec:	f01ff0ef          	jal	ec <__umulsi3>
 1f0:	fea42223          	sw	a0,-28(s0)
 1f4:	fec42703          	lw	a4,-20(s0)
 1f8:	fe842783          	lw	a5,-24(s0)
 1fc:	00f70863          	beq	a4,a5,20c <__mulsi3+0x90>
 200:	fe442783          	lw	a5,-28(s0)
 204:	40f007b3          	neg	a5,a5
 208:	0080006f          	j	210 <__mulsi3+0x94>
 20c:	fe442783          	lw	a5,-28(s0)
 210:	00078513          	mv	a0,a5
 214:	02c12083          	lw	ra,44(sp)
 218:	02812403          	lw	s0,40(sp)
 21c:	03010113          	addi	sp,sp,48
 220:	00008067          	ret

00000224 <__udiv_umod_si3>:
 224:	fd010113          	addi	sp,sp,-48
 228:	02812623          	sw	s0,44(sp)
 22c:	03010413          	addi	s0,sp,48
 230:	fca42e23          	sw	a0,-36(s0)
 234:	fcb42c23          	sw	a1,-40(s0)
 238:	fcc42a23          	sw	a2,-44(s0)
 23c:	fd842783          	lw	a5,-40(s0)
 240:	00079663          	bnez	a5,24c <__udiv_umod_si3+0x28>
 244:	00000793          	li	a5,0
 248:	0ac0006f          	j	2f4 <__udiv_umod_si3+0xd0>
 24c:	00100793          	li	a5,1
 250:	fef42423          	sw	a5,-24(s0)
 254:	01c0006f          	j	270 <__udiv_umod_si3+0x4c>
 258:	fe842783          	lw	a5,-24(s0)
 25c:	00179793          	slli	a5,a5,0x1
 260:	fef42423          	sw	a5,-24(s0)
 264:	fd842783          	lw	a5,-40(s0)
 268:	00179793          	slli	a5,a5,0x1
 26c:	fcf42c23          	sw	a5,-40(s0)
 270:	fd842703          	lw	a4,-40(s0)
 274:	fdc42783          	lw	a5,-36(s0)
 278:	00f77663          	bgeu	a4,a5,284 <__udiv_umod_si3+0x60>
 27c:	fd842783          	lw	a5,-40(s0)
 280:	fc07dce3          	bgez	a5,258 <__udiv_umod_si3+0x34>
 284:	fe042623          	sw	zero,-20(s0)
 288:	0480006f          	j	2d0 <__udiv_umod_si3+0xac>
 28c:	fd842703          	lw	a4,-40(s0)
 290:	fdc42783          	lw	a5,-36(s0)
 294:	02e7e263          	bltu	a5,a4,2b8 <__udiv_umod_si3+0x94>
 298:	fdc42703          	lw	a4,-36(s0)
 29c:	fd842783          	lw	a5,-40(s0)
 2a0:	40f707b3          	sub	a5,a4,a5
 2a4:	fcf42e23          	sw	a5,-36(s0)
 2a8:	fec42703          	lw	a4,-20(s0)
 2ac:	fe842783          	lw	a5,-24(s0)
 2b0:	00f707b3          	add	a5,a4,a5
 2b4:	fef42623          	sw	a5,-20(s0)
 2b8:	fe842783          	lw	a5,-24(s0)
 2bc:	0017d793          	srli	a5,a5,0x1
 2c0:	fef42423          	sw	a5,-24(s0)
 2c4:	fd842783          	lw	a5,-40(s0)
 2c8:	0017d793          	srli	a5,a5,0x1
 2cc:	fcf42c23          	sw	a5,-40(s0)
 2d0:	fdc42783          	lw	a5,-36(s0)
 2d4:	00078663          	beqz	a5,2e0 <__udiv_umod_si3+0xbc>
 2d8:	fe842783          	lw	a5,-24(s0)
 2dc:	fa0798e3          	bnez	a5,28c <__udiv_umod_si3+0x68>
 2e0:	fd442783          	lw	a5,-44(s0)
 2e4:	00078663          	beqz	a5,2f0 <__udiv_umod_si3+0xcc>
 2e8:	fec42783          	lw	a5,-20(s0)
 2ec:	0080006f          	j	2f4 <__udiv_umod_si3+0xd0>
 2f0:	fdc42783          	lw	a5,-36(s0)
 2f4:	00078513          	mv	a0,a5
 2f8:	02c12403          	lw	s0,44(sp)
 2fc:	03010113          	addi	sp,sp,48
 300:	00008067          	ret

00000304 <__udivsi3>:
 304:	fe010113          	addi	sp,sp,-32
 308:	00112e23          	sw	ra,28(sp)
 30c:	00812c23          	sw	s0,24(sp)
 310:	02010413          	addi	s0,sp,32
 314:	fea42623          	sw	a0,-20(s0)
 318:	feb42423          	sw	a1,-24(s0)
 31c:	fec42783          	lw	a5,-20(s0)
 320:	fe842703          	lw	a4,-24(s0)
 324:	00100613          	li	a2,1
 328:	00070593          	mv	a1,a4
 32c:	00078513          	mv	a0,a5
 330:	ef5ff0ef          	jal	224 <__udiv_umod_si3>
 334:	00050793          	mv	a5,a0
 338:	00078513          	mv	a0,a5
 33c:	01c12083          	lw	ra,28(sp)
 340:	01812403          	lw	s0,24(sp)
 344:	02010113          	addi	sp,sp,32
 348:	00008067          	ret

0000034c <__umodsi3>:
 34c:	fe010113          	addi	sp,sp,-32
 350:	00112e23          	sw	ra,28(sp)
 354:	00812c23          	sw	s0,24(sp)
 358:	02010413          	addi	s0,sp,32
 35c:	fea42623          	sw	a0,-20(s0)
 360:	feb42423          	sw	a1,-24(s0)
 364:	fec42783          	lw	a5,-20(s0)
 368:	fe842703          	lw	a4,-24(s0)
 36c:	00000613          	li	a2,0
 370:	00070593          	mv	a1,a4
 374:	00078513          	mv	a0,a5
 378:	eadff0ef          	jal	224 <__udiv_umod_si3>
 37c:	00050793          	mv	a5,a0
 380:	00078513          	mv	a0,a5
 384:	01c12083          	lw	ra,28(sp)
 388:	01812403          	lw	s0,24(sp)
 38c:	02010113          	addi	sp,sp,32
 390:	00008067          	ret

00000394 <__div_mod_si3>:
 394:	fd010113          	addi	sp,sp,-48
 398:	02112623          	sw	ra,44(sp)
 39c:	02812423          	sw	s0,40(sp)
 3a0:	03010413          	addi	s0,sp,48
 3a4:	fca42e23          	sw	a0,-36(s0)
 3a8:	fcb42c23          	sw	a1,-40(s0)
 3ac:	fcc42a23          	sw	a2,-44(s0)
 3b0:	fd842783          	lw	a5,-40(s0)
 3b4:	00079663          	bnez	a5,3c0 <__div_mod_si3+0x2c>
 3b8:	00000793          	li	a5,0
 3bc:	0a80006f          	j	464 <__div_mod_si3+0xd0>
 3c0:	fdc42783          	lw	a5,-36(s0)
 3c4:	0007de63          	bgez	a5,3e0 <__div_mod_si3+0x4c>
 3c8:	00100793          	li	a5,1
 3cc:	fef42623          	sw	a5,-20(s0)
 3d0:	fdc42783          	lw	a5,-36(s0)
 3d4:	40f007b3          	neg	a5,a5
 3d8:	fcf42e23          	sw	a5,-36(s0)
 3dc:	0080006f          	j	3e4 <__div_mod_si3+0x50>
 3e0:	fe042623          	sw	zero,-20(s0)
 3e4:	fd842783          	lw	a5,-40(s0)
 3e8:	0007de63          	bgez	a5,404 <__div_mod_si3+0x70>
 3ec:	00100793          	li	a5,1
 3f0:	fef42423          	sw	a5,-24(s0)
 3f4:	fd842783          	lw	a5,-40(s0)
 3f8:	40f007b3          	neg	a5,a5
 3fc:	fcf42c23          	sw	a5,-40(s0)
 400:	0080006f          	j	408 <__div_mod_si3+0x74>
 404:	fe042423          	sw	zero,-24(s0)
 408:	fdc42783          	lw	a5,-36(s0)
 40c:	fd842703          	lw	a4,-40(s0)
 410:	fd442603          	lw	a2,-44(s0)
 414:	00070593          	mv	a1,a4
 418:	00078513          	mv	a0,a5
 41c:	e09ff0ef          	jal	224 <__udiv_umod_si3>
 420:	fea42223          	sw	a0,-28(s0)
 424:	fd442783          	lw	a5,-44(s0)
 428:	02078263          	beqz	a5,44c <__div_mod_si3+0xb8>
 42c:	fec42703          	lw	a4,-20(s0)
 430:	fe842783          	lw	a5,-24(s0)
 434:	00f70863          	beq	a4,a5,444 <__div_mod_si3+0xb0>
 438:	fe442783          	lw	a5,-28(s0)
 43c:	40f007b3          	neg	a5,a5
 440:	0240006f          	j	464 <__div_mod_si3+0xd0>
 444:	fe442783          	lw	a5,-28(s0)
 448:	01c0006f          	j	464 <__div_mod_si3+0xd0>
 44c:	fec42783          	lw	a5,-20(s0)
 450:	00078863          	beqz	a5,460 <__div_mod_si3+0xcc>
 454:	fe442783          	lw	a5,-28(s0)
 458:	40f007b3          	neg	a5,a5
 45c:	0080006f          	j	464 <__div_mod_si3+0xd0>
 460:	fe442783          	lw	a5,-28(s0)
 464:	00078513          	mv	a0,a5
 468:	02c12083          	lw	ra,44(sp)
 46c:	02812403          	lw	s0,40(sp)
 470:	03010113          	addi	sp,sp,48
 474:	00008067          	ret

00000478 <__divsi3>:
 478:	fe010113          	addi	sp,sp,-32
 47c:	00112e23          	sw	ra,28(sp)
 480:	00812c23          	sw	s0,24(sp)
 484:	02010413          	addi	s0,sp,32
 488:	fea42623          	sw	a0,-20(s0)
 48c:	feb42423          	sw	a1,-24(s0)
 490:	00100613          	li	a2,1
 494:	fe842583          	lw	a1,-24(s0)
 498:	fec42503          	lw	a0,-20(s0)
 49c:	ef9ff0ef          	jal	394 <__div_mod_si3>
 4a0:	00050793          	mv	a5,a0
 4a4:	00078513          	mv	a0,a5
 4a8:	01c12083          	lw	ra,28(sp)
 4ac:	01812403          	lw	s0,24(sp)
 4b0:	02010113          	addi	sp,sp,32
 4b4:	00008067          	ret

000004b8 <__modsi3>:
 4b8:	fe010113          	addi	sp,sp,-32
 4bc:	00112e23          	sw	ra,28(sp)
 4c0:	00812c23          	sw	s0,24(sp)
 4c4:	02010413          	addi	s0,sp,32
 4c8:	fea42623          	sw	a0,-20(s0)
 4cc:	feb42423          	sw	a1,-24(s0)
 4d0:	00000613          	li	a2,0
 4d4:	fe842583          	lw	a1,-24(s0)
 4d8:	fec42503          	lw	a0,-20(s0)
 4dc:	eb9ff0ef          	jal	394 <__div_mod_si3>
 4e0:	00050793          	mv	a5,a0
 4e4:	00078513          	mv	a0,a5
 4e8:	01c12083          	lw	ra,28(sp)
 4ec:	01812403          	lw	s0,24(sp)
 4f0:	02010113          	addi	sp,sp,32
 4f4:	00008067          	ret
