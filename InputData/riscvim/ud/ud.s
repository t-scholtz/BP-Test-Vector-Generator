Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	4cc000ef          	jal	4d4 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.ludcmp:

00000018 <ludcmp>:
  18:	e5010113          	addi	sp,sp,-432 # 5fe50 <a+0x1fdb0>
  1c:	00058e13          	mv	t3,a1
  20:	34b05c63          	blez	a1,378 <ludcmp+0x360>
  24:	1a812623          	sw	s0,428(sp)
  28:	1a912423          	sw	s1,424(sp)
  2c:	1b212223          	sw	s2,420(sp)
  30:	1b312023          	sw	s3,416(sp)
  34:	19412e23          	sw	s4,412(sp)
  38:	19512c23          	sw	s5,408(sp)
  3c:	19612a23          	sw	s6,404(sp)
  40:	00040337          	lui	t1,0x40
  44:	0a030913          	addi	s2,t1,160 # 400a0 <a>
  48:	000402b7          	lui	t0,0x40
  4c:	0f028293          	addi	t0,t0,240 # 400f0 <a+0x50>
  50:	00058993          	mv	s3,a1
  54:	0a030313          	addi	t1,t1,160
  58:	00000393          	li	t2,0
  5c:	00100493          	li	s1,1
  60:	00000f13          	li	t5,0
  64:	000408b7          	lui	a7,0x40
  68:	0a088893          	addi	a7,a7,160 # 400a0 <a>
  6c:	05090413          	addi	s0,s2,80
  70:	1240006f          	j	194 <ludcmp+0x17c>
  74:	002a9793          	slli	a5,s5,0x2
  78:	015787b3          	add	a5,a5,s5
  7c:	00279793          	slli	a5,a5,0x2
  80:	00a787b3          	add	a5,a5,a0
  84:	00279793          	slli	a5,a5,0x2
  88:	00f887b3          	add	a5,a7,a5
  8c:	00032703          	lw	a4,0(t1)
  90:	02e64633          	div	a2,a2,a4
  94:	00c7a023          	sw	a2,0(a5)
  98:	00158593          	addi	a1,a1,1
  9c:	01059593          	slli	a1,a1,0x10
  a0:	4105d593          	srai	a1,a1,0x10
  a4:	04be4e63          	blt	t3,a1,100 <ludcmp+0xe8>
  a8:	00058a93          	mv	s5,a1
  ac:	00259793          	slli	a5,a1,0x2
  b0:	00b787b3          	add	a5,a5,a1
  b4:	00279793          	slli	a5,a5,0x2
  b8:	01e787b3          	add	a5,a5,t5
  bc:	00279793          	slli	a5,a5,0x2
  c0:	00f887b3          	add	a5,a7,a5
  c4:	0007a603          	lw	a2,0(a5)
  c8:	fbd056e3          	blez	t4,74 <ludcmp+0x5c>
  cc:	00259693          	slli	a3,a1,0x2
  d0:	00b686b3          	add	a3,a3,a1
  d4:	00469693          	slli	a3,a3,0x4
  d8:	011686b3          	add	a3,a3,a7
  dc:	000a0793          	mv	a5,s4
  e0:	0006a703          	lw	a4,0(a3)
  e4:	0007ab03          	lw	s6,0(a5)
  e8:	03670733          	mul	a4,a4,s6
  ec:	40e60633          	sub	a2,a2,a4
  f0:	00468693          	addi	a3,a3,4
  f4:	05078793          	addi	a5,a5,80
  f8:	fe6794e3          	bne	a5,t1,e0 <ludcmp+0xc8>
  fc:	f79ff06f          	j	74 <ludcmp+0x5c>
 100:	00249a93          	slli	s5,s1,0x2
 104:	009a8ab3          	add	s5,s5,s1
 108:	002a9a93          	slli	s5,s5,0x2
 10c:	000a8a13          	mv	s4,s5
 110:	00080b13          	mv	s6,a6
 114:	010a87b3          	add	a5,s5,a6
 118:	00279793          	slli	a5,a5,0x2
 11c:	00f887b3          	add	a5,a7,a5
 120:	0007a603          	lw	a2,0(a5)
 124:	020ecc63          	bltz	t4,15c <ludcmp+0x144>
 128:	00281793          	slli	a5,a6,0x2
 12c:	011787b3          	add	a5,a5,a7
 130:	00780533          	add	a0,a6,t2
 134:	00251513          	slli	a0,a0,0x2
 138:	00850533          	add	a0,a0,s0
 13c:	00028693          	mv	a3,t0
 140:	0006a703          	lw	a4,0(a3)
 144:	0007a583          	lw	a1,0(a5)
 148:	02b70733          	mul	a4,a4,a1
 14c:	40e60633          	sub	a2,a2,a4
 150:	00468693          	addi	a3,a3,4
 154:	05078793          	addi	a5,a5,80
 158:	fea794e3          	bne	a5,a0,140 <ludcmp+0x128>
 15c:	016a07b3          	add	a5,s4,s6
 160:	00279793          	slli	a5,a5,0x2
 164:	00f887b3          	add	a5,a7,a5
 168:	00c7a023          	sw	a2,0(a5)
 16c:	00180813          	addi	a6,a6,1
 170:	01081813          	slli	a6,a6,0x10
 174:	41085813          	srai	a6,a6,0x10
 178:	f90e5ce3          	bge	t3,a6,110 <ludcmp+0xf8>
 17c:	001f0f13          	addi	t5,t5,1
 180:	00148493          	addi	s1,s1,1
 184:	05430313          	addi	t1,t1,84
 188:	05028293          	addi	t0,t0,80
 18c:	01438393          	addi	t2,t2,20
 190:	033f0663          	beq	t5,s3,1bc <ludcmp+0x1a4>
 194:	01049813          	slli	a6,s1,0x10
 198:	41085813          	srai	a6,a6,0x10
 19c:	030e4063          	blt	t3,a6,1bc <ludcmp+0x1a4>
 1a0:	002f1a13          	slli	s4,t5,0x2
 1a4:	012a0a33          	add	s4,s4,s2
 1a8:	00080593          	mv	a1,a6
 1ac:	000f0513          	mv	a0,t5
 1b0:	010f1e93          	slli	t4,t5,0x10
 1b4:	410ede93          	srai	t4,t4,0x10
 1b8:	ef1ff06f          	j	a8 <ludcmp+0x90>
 1bc:	000407b7          	lui	a5,0x40
 1c0:	0507a783          	lw	a5,80(a5) # 40050 <b>
 1c4:	00f12023          	sw	a5,0(sp)
 1c8:	00100813          	li	a6,1
 1cc:	00040337          	lui	t1,0x40
 1d0:	05030313          	addi	t1,t1,80 # 40050 <b>
 1d4:	00040eb7          	lui	t4,0x40
 1d8:	0a0e8e93          	addi	t4,t4,160 # 400a0 <a>
 1dc:	00080893          	mv	a7,a6
 1e0:	00281793          	slli	a5,a6,0x2
 1e4:	00f307b3          	add	a5,t1,a5
 1e8:	0007a603          	lw	a2,0(a5)
 1ec:	1f005863          	blez	a6,3dc <ludcmp+0x3c4>
 1f0:	00281513          	slli	a0,a6,0x2
 1f4:	010506b3          	add	a3,a0,a6
 1f8:	00469693          	slli	a3,a3,0x4
 1fc:	01d686b3          	add	a3,a3,t4
 200:	00010793          	mv	a5,sp
 204:	00f50533          	add	a0,a0,a5
 208:	0006a703          	lw	a4,0(a3)
 20c:	0007a583          	lw	a1,0(a5)
 210:	02b70733          	mul	a4,a4,a1
 214:	40e60633          	sub	a2,a2,a4
 218:	00468693          	addi	a3,a3,4
 21c:	00478793          	addi	a5,a5,4
 220:	fea794e3          	bne	a5,a0,208 <ludcmp+0x1f0>
 224:	00289793          	slli	a5,a7,0x2
 228:	19078793          	addi	a5,a5,400
 22c:	002787b3          	add	a5,a5,sp
 230:	e6c7a823          	sw	a2,-400(a5)
 234:	00180813          	addi	a6,a6,1
 238:	01081813          	slli	a6,a6,0x10
 23c:	41085813          	srai	a6,a6,0x10
 240:	f90e5ee3          	bge	t3,a6,1dc <ludcmp+0x1c4>
 244:	00040737          	lui	a4,0x40
 248:	002e1793          	slli	a5,t3,0x2
 24c:	00070713          	mv	a4,a4
 250:	00f70733          	add	a4,a4,a5
 254:	19078793          	addi	a5,a5,400
 258:	002787b3          	add	a5,a5,sp
 25c:	000406b7          	lui	a3,0x40
 260:	05400613          	li	a2,84
 264:	02ce0633          	mul	a2,t3,a2
 268:	0a068693          	addi	a3,a3,160 # 400a0 <a>
 26c:	00c686b3          	add	a3,a3,a2
 270:	e707a783          	lw	a5,-400(a5)
 274:	0006a683          	lw	a3,0(a3)
 278:	02d7c7b3          	div	a5,a5,a3
 27c:	00f72023          	sw	a5,0(a4) # 40000 <x>
 280:	010e1893          	slli	a7,t3,0x10
 284:	0108d893          	srli	a7,a7,0x10
 288:	fff88793          	addi	a5,a7,-1
 28c:	01079793          	slli	a5,a5,0x10
 290:	4107d793          	srai	a5,a5,0x10
 294:	1ac12403          	lw	s0,428(sp)
 298:	1a812483          	lw	s1,424(sp)
 29c:	1a412903          	lw	s2,420(sp)
 2a0:	1a012983          	lw	s3,416(sp)
 2a4:	19c12a03          	lw	s4,412(sp)
 2a8:	19812a83          	lw	s5,408(sp)
 2ac:	19412b03          	lw	s6,404(sp)
 2b0:	00078313          	mv	t1,a5
 2b4:	00279f13          	slli	t5,a5,0x2
 2b8:	01e102b3          	add	t0,sp,t5
 2bc:	05400713          	li	a4,84
 2c0:	02e787b3          	mul	a5,a5,a4
 2c4:	00040737          	lui	a4,0x40
 2c8:	0a070713          	addi	a4,a4,160 # 400a0 <a>
 2cc:	00e78eb3          	add	t4,a5,a4
 2d0:	000407b7          	lui	a5,0x40
 2d4:	00078793          	mv	a5,a5
 2d8:	00ff0f33          	add	t5,t5,a5
 2dc:	00040837          	lui	a6,0x40
 2e0:	0a080813          	addi	a6,a6,160 # 400a0 <a>
 2e4:	00040537          	lui	a0,0x40
 2e8:	00050513          	mv	a0,a0
 2ec:	0002a603          	lw	a2,0(t0)
 2f0:	01089793          	slli	a5,a7,0x10
 2f4:	4107d793          	srai	a5,a5,0x10
 2f8:	04fe4263          	blt	t3,a5,33c <ludcmp+0x324>
 2fc:	00231593          	slli	a1,t1,0x2
 300:	006585b3          	add	a1,a1,t1
 304:	00259593          	slli	a1,a1,0x2
 308:	00f58733          	add	a4,a1,a5
 30c:	00271713          	slli	a4,a4,0x2
 310:	00e80733          	add	a4,a6,a4
 314:	00279693          	slli	a3,a5,0x2
 318:	00d506b3          	add	a3,a0,a3
 31c:	00072703          	lw	a4,0(a4)
 320:	0006a683          	lw	a3,0(a3)
 324:	02d70733          	mul	a4,a4,a3
 328:	40e60633          	sub	a2,a2,a4
 32c:	00178793          	addi	a5,a5,1 # 40001 <x+0x1>
 330:	01079793          	slli	a5,a5,0x10
 334:	4107d793          	srai	a5,a5,0x10
 338:	fcfe58e3          	bge	t3,a5,308 <ludcmp+0x2f0>
 33c:	000ea783          	lw	a5,0(t4)
 340:	02f64633          	div	a2,a2,a5
 344:	00cf2023          	sw	a2,0(t5)
 348:	fff30313          	addi	t1,t1,-1
 34c:	ffc28293          	addi	t0,t0,-4
 350:	fff88893          	addi	a7,a7,-1
 354:	01089893          	slli	a7,a7,0x10
 358:	0108d893          	srli	a7,a7,0x10
 35c:	face8e93          	addi	t4,t4,-84
 360:	ffcf0f13          	addi	t5,t5,-4
 364:	01031793          	slli	a5,t1,0x10
 368:	f807d2e3          	bgez	a5,2ec <ludcmp+0x2d4>
 36c:	00000513          	li	a0,0
 370:	1b010113          	addi	sp,sp,432
 374:	00008067          	ret
 378:	000407b7          	lui	a5,0x40
 37c:	0507a783          	lw	a5,80(a5) # 40050 <b>
 380:	00f12023          	sw	a5,0(sp)
 384:	00040737          	lui	a4,0x40
 388:	00259793          	slli	a5,a1,0x2
 38c:	00070713          	mv	a4,a4
 390:	00f70733          	add	a4,a4,a5
 394:	19078793          	addi	a5,a5,400
 398:	002787b3          	add	a5,a5,sp
 39c:	000406b7          	lui	a3,0x40
 3a0:	05400613          	li	a2,84
 3a4:	02c58633          	mul	a2,a1,a2
 3a8:	0a068693          	addi	a3,a3,160 # 400a0 <a>
 3ac:	00c686b3          	add	a3,a3,a2
 3b0:	e707a783          	lw	a5,-400(a5)
 3b4:	0006a683          	lw	a3,0(a3)
 3b8:	02d7c7b3          	div	a5,a5,a3
 3bc:	00f72023          	sw	a5,0(a4) # 40000 <x>
 3c0:	01059893          	slli	a7,a1,0x10
 3c4:	0108d893          	srli	a7,a7,0x10
 3c8:	fff88793          	addi	a5,a7,-1
 3cc:	01079793          	slli	a5,a5,0x10
 3d0:	4107d793          	srai	a5,a5,0x10
 3d4:	f807cce3          	bltz	a5,36c <ludcmp+0x354>
 3d8:	ed9ff06f          	j	2b0 <ludcmp+0x298>
 3dc:	00281793          	slli	a5,a6,0x2
 3e0:	19078793          	addi	a5,a5,400
 3e4:	002787b3          	add	a5,a5,sp
 3e8:	e6c7a823          	sw	a2,-400(a5)
 3ec:	00180813          	addi	a6,a6,1
 3f0:	01081813          	slli	a6,a6,0x10
 3f4:	41085813          	srai	a6,a6,0x10
 3f8:	de5ff06f          	j	1dc <ludcmp+0x1c4>

Disassembly of section .text.benchmark_main:

000003fc <benchmark_main>:
 3fc:	ff010113          	addi	sp,sp,-16
 400:	00112623          	sw	ra,12(sp)
 404:	00812423          	sw	s0,8(sp)
 408:	00912223          	sw	s1,4(sp)
 40c:	00040337          	lui	t1,0x40
 410:	05030313          	addi	t1,t1,80 # 40050 <b>
 414:	000408b7          	lui	a7,0x40
 418:	0a088893          	addi	a7,a7,160 # 400a0 <a>
 41c:	00200e13          	li	t3,2
 420:	00000513          	li	a0,0
 424:	00000e93          	li	t4,0
 428:	00600813          	li	a6,6
 42c:	0580006f          	j	484 <benchmark_main+0x88>
 430:	00169593          	slli	a1,a3,0x1
 434:	00b72023          	sw	a1,0(a4)
 438:	00072583          	lw	a1,0(a4)
 43c:	00b60633          	add	a2,a2,a1
 440:	00178793          	addi	a5,a5,1
 444:	01079793          	slli	a5,a5,0x10
 448:	4107d793          	srai	a5,a5,0x10
 44c:	00470713          	addi	a4,a4,4
 450:	00168693          	addi	a3,a3,1
 454:	01078863          	beq	a5,a6,464 <benchmark_main+0x68>
 458:	fcf50ce3          	beq	a0,a5,430 <benchmark_main+0x34>
 45c:	00d72023          	sw	a3,0(a4)
 460:	fd9ff06f          	j	438 <benchmark_main+0x3c>
 464:	00c32023          	sw	a2,0(t1)
 468:	00150513          	addi	a0,a0,1 # 40001 <x+0x1>
 46c:	01051513          	slli	a0,a0,0x10
 470:	41055513          	srai	a0,a0,0x10
 474:	00430313          	addi	t1,t1,4
 478:	05088893          	addi	a7,a7,80
 47c:	001e0e13          	addi	t3,t3,1
 480:	01050c63          	beq	a0,a6,498 <benchmark_main+0x9c>
 484:	000e0693          	mv	a3,t3
 488:	00088713          	mv	a4,a7
 48c:	00000613          	li	a2,0
 490:	000e8793          	mv	a5,t4
 494:	fc5ff06f          	j	458 <benchmark_main+0x5c>
 498:	00500593          	li	a1,5
 49c:	01400513          	li	a0,20
 4a0:	b79ff0ef          	jal	18 <ludcmp>
 4a4:	00040437          	lui	s0,0x40
 4a8:	00040413          	mv	s0,s0
 4ac:	05440493          	addi	s1,s0,84 # 40054 <b+0x4>
 4b0:	00042503          	lw	a0,0(s0)
 4b4:	03c000ef          	jal	4f0 <putchar_uart>
 4b8:	00440413          	addi	s0,s0,4
 4bc:	fe941ae3          	bne	s0,s1,4b0 <benchmark_main+0xb4>
 4c0:	00c12083          	lw	ra,12(sp)
 4c4:	00812403          	lw	s0,8(sp)
 4c8:	00412483          	lw	s1,4(sp)
 4cc:	01010113          	addi	sp,sp,16
 4d0:	00008067          	ret

Disassembly of section .text.main:

000004d4 <main>:
 4d4:	ff010113          	addi	sp,sp,-16
 4d8:	00112623          	sw	ra,12(sp)
 4dc:	f21ff0ef          	jal	3fc <benchmark_main>
 4e0:	00000513          	li	a0,0
 4e4:	00c12083          	lw	ra,12(sp)
 4e8:	01010113          	addi	sp,sp,16
 4ec:	00008067          	ret

Disassembly of section .text.putchar_uart:

000004f0 <putchar_uart>:
 4f0:	400007b7          	lui	a5,0x40000
 4f4:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 4f8:	00008067          	ret

