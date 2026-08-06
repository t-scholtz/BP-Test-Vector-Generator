Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	574000ef          	jal	57c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.ludcmp:

00000018 <ludcmp>:
  18:	e1010113          	addi	sp,sp,-496 # 5fe10 <a+0x1fd70>
  1c:	1e112623          	sw	ra,492(sp)
  20:	1e812423          	sw	s0,488(sp)
  24:	1e912223          	sw	s1,484(sp)
  28:	1f212023          	sw	s2,480(sp)
  2c:	1d312e23          	sw	s3,476(sp)
  30:	1d412c23          	sw	s4,472(sp)
  34:	1d512a23          	sw	s5,468(sp)
  38:	1d612823          	sw	s6,464(sp)
  3c:	1d712623          	sw	s7,460(sp)
  40:	1d812423          	sw	s8,456(sp)
  44:	1d912223          	sw	s9,452(sp)
  48:	1da12023          	sw	s10,448(sp)
  4c:	00058c13          	mv	s8,a1
  50:	3cb05063          	blez	a1,410 <ludcmp+0x3f8>
  54:	1bb12e23          	sw	s11,444(sp)
  58:	00040bb7          	lui	s7,0x40
  5c:	000407b7          	lui	a5,0x40
  60:	0f078793          	addi	a5,a5,240 # 400f0 <a+0x50>
  64:	00f12423          	sw	a5,8(sp)
  68:	00b12e23          	sw	a1,28(sp)
  6c:	0a0b8b93          	addi	s7,s7,160 # 400a0 <a>
  70:	00012623          	sw	zero,12(sp)
  74:	00100793          	li	a5,1
  78:	00f12c23          	sw	a5,24(sp)
  7c:	00000d13          	li	s10,0
  80:	00040b37          	lui	s6,0x40
  84:	0a0b0b13          	addi	s6,s6,160 # 400a0 <a>
  88:	000407b7          	lui	a5,0x40
  8c:	0a078793          	addi	a5,a5,160 # 400a0 <a>
  90:	05078793          	addi	a5,a5,80
  94:	00f12a23          	sw	a5,20(sp)
  98:	1540006f          	j	1ec <ludcmp+0x1d4>
  9c:	002a9413          	slli	s0,s5,0x2
  a0:	01540433          	add	s0,s0,s5
  a4:	00241413          	slli	s0,s0,0x2
  a8:	01b40433          	add	s0,s0,s11
  ac:	00241413          	slli	s0,s0,0x2
  b0:	008b0433          	add	s0,s6,s0
  b4:	000ba583          	lw	a1,0(s7)
  b8:	00098513          	mv	a0,s3
  bc:	690000ef          	jal	74c <__divsi3>
  c0:	00a42023          	sw	a0,0(s0)
  c4:	00190913          	addi	s2,s2,1
  c8:	01091913          	slli	s2,s2,0x10
  cc:	41095913          	srai	s2,s2,0x10
  d0:	052c4e63          	blt	s8,s2,12c <ludcmp+0x114>
  d4:	00090a93          	mv	s5,s2
  d8:	00291793          	slli	a5,s2,0x2
  dc:	012787b3          	add	a5,a5,s2
  e0:	00279793          	slli	a5,a5,0x2
  e4:	01a787b3          	add	a5,a5,s10
  e8:	00279793          	slli	a5,a5,0x2
  ec:	00fb07b3          	add	a5,s6,a5
  f0:	0007a983          	lw	s3,0(a5)
  f4:	fb9054e3          	blez	s9,9c <ludcmp+0x84>
  f8:	00291493          	slli	s1,s2,0x2
  fc:	012484b3          	add	s1,s1,s2
 100:	00449493          	slli	s1,s1,0x4
 104:	016484b3          	add	s1,s1,s6
 108:	01012403          	lw	s0,16(sp)
 10c:	00042583          	lw	a1,0(s0)
 110:	0004a503          	lw	a0,0(s1)
 114:	4d8000ef          	jal	5ec <__mulsi3>
 118:	40a989b3          	sub	s3,s3,a0
 11c:	00448493          	addi	s1,s1,4
 120:	05040413          	addi	s0,s0,80
 124:	ff7414e3          	bne	s0,s7,10c <ludcmp+0xf4>
 128:	f75ff06f          	j	9c <ludcmp+0x84>
 12c:	01812703          	lw	a4,24(sp)
 130:	00271d93          	slli	s11,a4,0x2
 134:	00ed8db3          	add	s11,s11,a4
 138:	002d9d93          	slli	s11,s11,0x2
 13c:	01b12823          	sw	s11,16(sp)
 140:	000a0a93          	mv	s5,s4
 144:	014d87b3          	add	a5,s11,s4
 148:	00279793          	slli	a5,a5,0x2
 14c:	00fb07b3          	add	a5,s6,a5
 150:	0007a903          	lw	s2,0(a5)
 154:	040cc063          	bltz	s9,194 <ludcmp+0x17c>
 158:	002a1413          	slli	s0,s4,0x2
 15c:	01640433          	add	s0,s0,s6
 160:	00c12783          	lw	a5,12(sp)
 164:	00fa09b3          	add	s3,s4,a5
 168:	00299993          	slli	s3,s3,0x2
 16c:	01412783          	lw	a5,20(sp)
 170:	00f989b3          	add	s3,s3,a5
 174:	00812483          	lw	s1,8(sp)
 178:	00042583          	lw	a1,0(s0)
 17c:	0004a503          	lw	a0,0(s1)
 180:	46c000ef          	jal	5ec <__mulsi3>
 184:	40a90933          	sub	s2,s2,a0
 188:	00448493          	addi	s1,s1,4
 18c:	05040413          	addi	s0,s0,80
 190:	ff3414e3          	bne	s0,s3,178 <ludcmp+0x160>
 194:	01012783          	lw	a5,16(sp)
 198:	01578ab3          	add	s5,a5,s5
 19c:	002a9a93          	slli	s5,s5,0x2
 1a0:	015b0ab3          	add	s5,s6,s5
 1a4:	012aa023          	sw	s2,0(s5)
 1a8:	001a0a13          	addi	s4,s4,1
 1ac:	010a1a13          	slli	s4,s4,0x10
 1b0:	410a5a13          	srai	s4,s4,0x10
 1b4:	f94c56e3          	bge	s8,s4,140 <ludcmp+0x128>
 1b8:	001d0d13          	addi	s10,s10,1
 1bc:	01812783          	lw	a5,24(sp)
 1c0:	00178793          	addi	a5,a5,1
 1c4:	00f12c23          	sw	a5,24(sp)
 1c8:	054b8b93          	addi	s7,s7,84
 1cc:	00812783          	lw	a5,8(sp)
 1d0:	05078793          	addi	a5,a5,80
 1d4:	00f12423          	sw	a5,8(sp)
 1d8:	00c12783          	lw	a5,12(sp)
 1dc:	01478793          	addi	a5,a5,20
 1e0:	00f12623          	sw	a5,12(sp)
 1e4:	01c12783          	lw	a5,28(sp)
 1e8:	02fd0a63          	beq	s10,a5,21c <ludcmp+0x204>
 1ec:	01811a03          	lh	s4,24(sp)
 1f0:	034c4663          	blt	s8,s4,21c <ludcmp+0x204>
 1f4:	002d1793          	slli	a5,s10,0x2
 1f8:	00040737          	lui	a4,0x40
 1fc:	0a070713          	addi	a4,a4,160 # 400a0 <a>
 200:	00e787b3          	add	a5,a5,a4
 204:	00f12823          	sw	a5,16(sp)
 208:	000a0913          	mv	s2,s4
 20c:	000d0d93          	mv	s11,s10
 210:	010d1c93          	slli	s9,s10,0x10
 214:	410cdc93          	srai	s9,s9,0x10
 218:	ebdff06f          	j	d4 <ludcmp+0xbc>
 21c:	000407b7          	lui	a5,0x40
 220:	0507a783          	lw	a5,80(a5) # 40050 <b>
 224:	02f12023          	sw	a5,32(sp)
 228:	00100a13          	li	s4,1
 22c:	00040b37          	lui	s6,0x40
 230:	050b0b13          	addi	s6,s6,80 # 40050 <b>
 234:	00040bb7          	lui	s7,0x40
 238:	0a0b8b93          	addi	s7,s7,160 # 400a0 <a>
 23c:	000a0a93          	mv	s5,s4
 240:	002a1793          	slli	a5,s4,0x2
 244:	00fb07b3          	add	a5,s6,a5
 248:	0007a903          	lw	s2,0(a5)
 24c:	23405a63          	blez	s4,480 <ludcmp+0x468>
 250:	002a1993          	slli	s3,s4,0x2
 254:	014984b3          	add	s1,s3,s4
 258:	00449493          	slli	s1,s1,0x4
 25c:	017484b3          	add	s1,s1,s7
 260:	02010413          	addi	s0,sp,32
 264:	008989b3          	add	s3,s3,s0
 268:	00042583          	lw	a1,0(s0)
 26c:	0004a503          	lw	a0,0(s1)
 270:	37c000ef          	jal	5ec <__mulsi3>
 274:	40a90933          	sub	s2,s2,a0
 278:	00448493          	addi	s1,s1,4
 27c:	00440413          	addi	s0,s0,4
 280:	ff3414e3          	bne	s0,s3,268 <ludcmp+0x250>
 284:	002a9793          	slli	a5,s5,0x2
 288:	19078793          	addi	a5,a5,400
 28c:	02010713          	addi	a4,sp,32
 290:	00e787b3          	add	a5,a5,a4
 294:	e727a823          	sw	s2,-400(a5)
 298:	001a0a13          	addi	s4,s4,1
 29c:	010a1a13          	slli	s4,s4,0x10
 2a0:	410a5a13          	srai	s4,s4,0x10
 2a4:	f94c5ce3          	bge	s8,s4,23c <ludcmp+0x224>
 2a8:	00040437          	lui	s0,0x40
 2ac:	002c1793          	slli	a5,s8,0x2
 2b0:	00040413          	mv	s0,s0
 2b4:	00f40433          	add	s0,s0,a5
 2b8:	19078713          	addi	a4,a5,400
 2bc:	02010693          	addi	a3,sp,32
 2c0:	00d706b3          	add	a3,a4,a3
 2c4:	00040737          	lui	a4,0x40
 2c8:	018787b3          	add	a5,a5,s8
 2cc:	00279793          	slli	a5,a5,0x2
 2d0:	018787b3          	add	a5,a5,s8
 2d4:	00279793          	slli	a5,a5,0x2
 2d8:	0a070713          	addi	a4,a4,160 # 400a0 <a>
 2dc:	00f707b3          	add	a5,a4,a5
 2e0:	0007a583          	lw	a1,0(a5)
 2e4:	e706a503          	lw	a0,-400(a3)
 2e8:	464000ef          	jal	74c <__divsi3>
 2ec:	00a42023          	sw	a0,0(s0) # 40000 <x>
 2f0:	010c1a93          	slli	s5,s8,0x10
 2f4:	010ada93          	srli	s5,s5,0x10
 2f8:	fffa8793          	addi	a5,s5,-1
 2fc:	01079793          	slli	a5,a5,0x10
 300:	4107d793          	srai	a5,a5,0x10
 304:	1bc12d83          	lw	s11,444(sp)
 308:	00078b13          	mv	s6,a5
 30c:	00279c93          	slli	s9,a5,0x2
 310:	020c8713          	addi	a4,s9,32
 314:	00270d33          	add	s10,a4,sp
 318:	00fc8bb3          	add	s7,s9,a5
 31c:	002b9b93          	slli	s7,s7,0x2
 320:	00fb8bb3          	add	s7,s7,a5
 324:	002b9b93          	slli	s7,s7,0x2
 328:	000407b7          	lui	a5,0x40
 32c:	0a078793          	addi	a5,a5,160 # 400a0 <a>
 330:	00fb8bb3          	add	s7,s7,a5
 334:	000407b7          	lui	a5,0x40
 338:	00078793          	mv	a5,a5
 33c:	00fc8cb3          	add	s9,s9,a5
 340:	00040a37          	lui	s4,0x40
 344:	0a0a0a13          	addi	s4,s4,160 # 400a0 <a>
 348:	000409b7          	lui	s3,0x40
 34c:	00098993          	mv	s3,s3
 350:	000d2483          	lw	s1,0(s10)
 354:	010a9413          	slli	s0,s5,0x10
 358:	41045413          	srai	s0,s0,0x10
 35c:	048c4263          	blt	s8,s0,3a0 <ludcmp+0x388>
 360:	002b1913          	slli	s2,s6,0x2
 364:	01690933          	add	s2,s2,s6
 368:	00291913          	slli	s2,s2,0x2
 36c:	008907b3          	add	a5,s2,s0
 370:	00279793          	slli	a5,a5,0x2
 374:	00fa07b3          	add	a5,s4,a5
 378:	00241713          	slli	a4,s0,0x2
 37c:	00e98733          	add	a4,s3,a4
 380:	00072583          	lw	a1,0(a4)
 384:	0007a503          	lw	a0,0(a5) # 40000 <x>
 388:	264000ef          	jal	5ec <__mulsi3>
 38c:	40a484b3          	sub	s1,s1,a0
 390:	00140413          	addi	s0,s0,1
 394:	01041413          	slli	s0,s0,0x10
 398:	41045413          	srai	s0,s0,0x10
 39c:	fc8c58e3          	bge	s8,s0,36c <ludcmp+0x354>
 3a0:	000ba583          	lw	a1,0(s7)
 3a4:	00048513          	mv	a0,s1
 3a8:	3a4000ef          	jal	74c <__divsi3>
 3ac:	00aca023          	sw	a0,0(s9)
 3b0:	fffb0b13          	addi	s6,s6,-1
 3b4:	ffcd0d13          	addi	s10,s10,-4
 3b8:	fffa8a93          	addi	s5,s5,-1
 3bc:	010a9a93          	slli	s5,s5,0x10
 3c0:	010ada93          	srli	s5,s5,0x10
 3c4:	facb8b93          	addi	s7,s7,-84
 3c8:	ffcc8c93          	addi	s9,s9,-4
 3cc:	010b1793          	slli	a5,s6,0x10
 3d0:	f807d0e3          	bgez	a5,350 <ludcmp+0x338>
 3d4:	00000513          	li	a0,0
 3d8:	1ec12083          	lw	ra,492(sp)
 3dc:	1e812403          	lw	s0,488(sp)
 3e0:	1e412483          	lw	s1,484(sp)
 3e4:	1e012903          	lw	s2,480(sp)
 3e8:	1dc12983          	lw	s3,476(sp)
 3ec:	1d812a03          	lw	s4,472(sp)
 3f0:	1d412a83          	lw	s5,468(sp)
 3f4:	1d012b03          	lw	s6,464(sp)
 3f8:	1cc12b83          	lw	s7,460(sp)
 3fc:	1c812c03          	lw	s8,456(sp)
 400:	1c412c83          	lw	s9,452(sp)
 404:	1c012d03          	lw	s10,448(sp)
 408:	1f010113          	addi	sp,sp,496
 40c:	00008067          	ret
 410:	000407b7          	lui	a5,0x40
 414:	0507a783          	lw	a5,80(a5) # 40050 <b>
 418:	02f12023          	sw	a5,32(sp)
 41c:	00040437          	lui	s0,0x40
 420:	00259793          	slli	a5,a1,0x2
 424:	00040413          	mv	s0,s0
 428:	00f40433          	add	s0,s0,a5
 42c:	19078713          	addi	a4,a5,400
 430:	02010693          	addi	a3,sp,32
 434:	00d706b3          	add	a3,a4,a3
 438:	00040737          	lui	a4,0x40
 43c:	00b787b3          	add	a5,a5,a1
 440:	00279793          	slli	a5,a5,0x2
 444:	00b787b3          	add	a5,a5,a1
 448:	00279793          	slli	a5,a5,0x2
 44c:	0a070713          	addi	a4,a4,160 # 400a0 <a>
 450:	00f707b3          	add	a5,a4,a5
 454:	0007a583          	lw	a1,0(a5)
 458:	e706a503          	lw	a0,-400(a3)
 45c:	2f0000ef          	jal	74c <__divsi3>
 460:	00a42023          	sw	a0,0(s0) # 40000 <x>
 464:	010c1a93          	slli	s5,s8,0x10
 468:	010ada93          	srli	s5,s5,0x10
 46c:	fffa8793          	addi	a5,s5,-1
 470:	01079793          	slli	a5,a5,0x10
 474:	4107d793          	srai	a5,a5,0x10
 478:	f407cee3          	bltz	a5,3d4 <ludcmp+0x3bc>
 47c:	e8dff06f          	j	308 <ludcmp+0x2f0>
 480:	002a1793          	slli	a5,s4,0x2
 484:	19078793          	addi	a5,a5,400
 488:	02010713          	addi	a4,sp,32
 48c:	00e787b3          	add	a5,a5,a4
 490:	e727a823          	sw	s2,-400(a5)
 494:	001a0a13          	addi	s4,s4,1
 498:	010a1a13          	slli	s4,s4,0x10
 49c:	410a5a13          	srai	s4,s4,0x10
 4a0:	d9dff06f          	j	23c <ludcmp+0x224>

Disassembly of section .text.benchmark_main:

000004a4 <benchmark_main>:
 4a4:	ff010113          	addi	sp,sp,-16
 4a8:	00112623          	sw	ra,12(sp)
 4ac:	00812423          	sw	s0,8(sp)
 4b0:	00912223          	sw	s1,4(sp)
 4b4:	00040337          	lui	t1,0x40
 4b8:	05030313          	addi	t1,t1,80 # 40050 <b>
 4bc:	000408b7          	lui	a7,0x40
 4c0:	0a088893          	addi	a7,a7,160 # 400a0 <a>
 4c4:	00200e13          	li	t3,2
 4c8:	00000513          	li	a0,0
 4cc:	00000e93          	li	t4,0
 4d0:	00600813          	li	a6,6
 4d4:	0580006f          	j	52c <benchmark_main+0x88>
 4d8:	00169593          	slli	a1,a3,0x1
 4dc:	00b72023          	sw	a1,0(a4)
 4e0:	00072583          	lw	a1,0(a4)
 4e4:	00b60633          	add	a2,a2,a1
 4e8:	00178793          	addi	a5,a5,1
 4ec:	01079793          	slli	a5,a5,0x10
 4f0:	4107d793          	srai	a5,a5,0x10
 4f4:	00470713          	addi	a4,a4,4
 4f8:	00168693          	addi	a3,a3,1
 4fc:	01078863          	beq	a5,a6,50c <benchmark_main+0x68>
 500:	fcf50ce3          	beq	a0,a5,4d8 <benchmark_main+0x34>
 504:	00d72023          	sw	a3,0(a4)
 508:	fd9ff06f          	j	4e0 <benchmark_main+0x3c>
 50c:	00c32023          	sw	a2,0(t1)
 510:	00150513          	addi	a0,a0,1
 514:	01051513          	slli	a0,a0,0x10
 518:	41055513          	srai	a0,a0,0x10
 51c:	00430313          	addi	t1,t1,4
 520:	05088893          	addi	a7,a7,80
 524:	001e0e13          	addi	t3,t3,1
 528:	01050c63          	beq	a0,a6,540 <benchmark_main+0x9c>
 52c:	000e0693          	mv	a3,t3
 530:	00088713          	mv	a4,a7
 534:	00000613          	li	a2,0
 538:	000e8793          	mv	a5,t4
 53c:	fc5ff06f          	j	500 <benchmark_main+0x5c>
 540:	00500593          	li	a1,5
 544:	01400513          	li	a0,20
 548:	ad1ff0ef          	jal	18 <ludcmp>
 54c:	00040437          	lui	s0,0x40
 550:	00040413          	mv	s0,s0
 554:	05440493          	addi	s1,s0,84 # 40054 <b+0x4>
 558:	00042503          	lw	a0,0(s0)
 55c:	03c000ef          	jal	598 <putchar_uart>
 560:	00440413          	addi	s0,s0,4
 564:	fe941ae3          	bne	s0,s1,558 <benchmark_main+0xb4>
 568:	00c12083          	lw	ra,12(sp)
 56c:	00812403          	lw	s0,8(sp)
 570:	00412483          	lw	s1,4(sp)
 574:	01010113          	addi	sp,sp,16
 578:	00008067          	ret

Disassembly of section .text.main:

0000057c <main>:
 57c:	ff010113          	addi	sp,sp,-16
 580:	00112623          	sw	ra,12(sp)
 584:	f21ff0ef          	jal	4a4 <benchmark_main>
 588:	00000513          	li	a0,0
 58c:	00c12083          	lw	ra,12(sp)
 590:	01010113          	addi	sp,sp,16
 594:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000598 <putchar_uart>:
 598:	400007b7          	lui	a5,0x40000
 59c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 5a0:	00008067          	ret

Disassembly of section .text.__umulsi3:

000005a4 <__umulsi3>:
 5a4:	00050793          	mv	a5,a0
 5a8:	00b56863          	bltu	a0,a1,5b8 <__umulsi3+0x14>
 5ac:	00058713          	mv	a4,a1
 5b0:	00050593          	mv	a1,a0
 5b4:	00070793          	mv	a5,a4
 5b8:	02078663          	beqz	a5,5e4 <__umulsi3+0x40>
 5bc:	00000513          	li	a0,0
 5c0:	0100006f          	j	5d0 <__umulsi3+0x2c>
 5c4:	00159593          	slli	a1,a1,0x1
 5c8:	0017d793          	srli	a5,a5,0x1
 5cc:	00078a63          	beqz	a5,5e0 <__umulsi3+0x3c>
 5d0:	0017f713          	andi	a4,a5,1
 5d4:	fe0708e3          	beqz	a4,5c4 <__umulsi3+0x20>
 5d8:	00b50533          	add	a0,a0,a1
 5dc:	fe9ff06f          	j	5c4 <__umulsi3+0x20>
 5e0:	00008067          	ret
 5e4:	00078513          	mv	a0,a5
 5e8:	00008067          	ret

Disassembly of section .text.__mulsi3:

000005ec <__mulsi3>:
 5ec:	ff010113          	addi	sp,sp,-16
 5f0:	00112623          	sw	ra,12(sp)
 5f4:	00054863          	bltz	a0,604 <__mulsi3+0x18>
 5f8:	0205c463          	bltz	a1,620 <__mulsi3+0x34>
 5fc:	fa9ff0ef          	jal	5a4 <__umulsi3>
 600:	0140006f          	j	614 <__mulsi3+0x28>
 604:	40a00533          	neg	a0,a0
 608:	0205c263          	bltz	a1,62c <__mulsi3+0x40>
 60c:	f99ff0ef          	jal	5a4 <__umulsi3>
 610:	40a00533          	neg	a0,a0
 614:	00c12083          	lw	ra,12(sp)
 618:	01010113          	addi	sp,sp,16
 61c:	00008067          	ret
 620:	40b005b3          	neg	a1,a1
 624:	f81ff0ef          	jal	5a4 <__umulsi3>
 628:	fe9ff06f          	j	610 <__mulsi3+0x24>
 62c:	40b005b3          	neg	a1,a1
 630:	f75ff0ef          	jal	5a4 <__umulsi3>
 634:	fe1ff06f          	j	614 <__mulsi3+0x28>

Disassembly of section .text.__udiv_umod_si3:

00000638 <__udiv_umod_si3>:
 638:	00050713          	mv	a4,a0
 63c:	02058c63          	beqz	a1,674 <__udiv_umod_si3+0x3c>
 640:	06a5fc63          	bgeu	a1,a0,6b8 <__udiv_umod_si3+0x80>
 644:	0205c463          	bltz	a1,66c <__udiv_umod_si3+0x34>
 648:	00100793          	li	a5,1
 64c:	00179793          	slli	a5,a5,0x1
 650:	00159593          	slli	a1,a1,0x1
 654:	00e5f463          	bgeu	a1,a4,65c <__udiv_umod_si3+0x24>
 658:	fe05dae3          	bgez	a1,64c <__udiv_umod_si3+0x14>
 65c:	04078863          	beqz	a5,6ac <__udiv_umod_si3+0x74>
 660:	00070513          	mv	a0,a4
 664:	00000713          	li	a4,0
 668:	0200006f          	j	688 <__udiv_umod_si3+0x50>
 66c:	00100793          	li	a5,1
 670:	ff1ff06f          	j	660 <__udiv_umod_si3+0x28>
 674:	00058513          	mv	a0,a1
 678:	00008067          	ret
 67c:	0017d793          	srli	a5,a5,0x1
 680:	0015d593          	srli	a1,a1,0x1
 684:	00078e63          	beqz	a5,6a0 <__udiv_umod_si3+0x68>
 688:	feb56ae3          	bltu	a0,a1,67c <__udiv_umod_si3+0x44>
 68c:	40b50533          	sub	a0,a0,a1
 690:	00f70733          	add	a4,a4,a5
 694:	0017d793          	srli	a5,a5,0x1
 698:	0015d593          	srli	a1,a1,0x1
 69c:	fe0514e3          	bnez	a0,684 <__udiv_umod_si3+0x4c>
 6a0:	02060263          	beqz	a2,6c4 <__udiv_umod_si3+0x8c>
 6a4:	00070513          	mv	a0,a4
 6a8:	00008067          	ret
 6ac:	00070513          	mv	a0,a4
 6b0:	00078713          	mv	a4,a5
 6b4:	fedff06f          	j	6a0 <__udiv_umod_si3+0x68>
 6b8:	fe0504e3          	beqz	a0,6a0 <__udiv_umod_si3+0x68>
 6bc:	00100793          	li	a5,1
 6c0:	fa1ff06f          	j	660 <__udiv_umod_si3+0x28>
 6c4:	00008067          	ret

Disassembly of section .text.__div_mod_si3:

000006c8 <__div_mod_si3>:
 6c8:	06058e63          	beqz	a1,744 <__div_mod_si3+0x7c>
 6cc:	ff010113          	addi	sp,sp,-16
 6d0:	00112623          	sw	ra,12(sp)
 6d4:	00812423          	sw	s0,8(sp)
 6d8:	00912223          	sw	s1,4(sp)
 6dc:	01212023          	sw	s2,0(sp)
 6e0:	00060413          	mv	s0,a2
 6e4:	00000493          	li	s1,0
 6e8:	02054c63          	bltz	a0,720 <__div_mod_si3+0x58>
 6ec:	00000913          	li	s2,0
 6f0:	0205ce63          	bltz	a1,72c <__div_mod_si3+0x64>
 6f4:	00040613          	mv	a2,s0
 6f8:	f41ff0ef          	jal	638 <__udiv_umod_si3>
 6fc:	02040e63          	beqz	s0,738 <__div_mod_si3+0x70>
 700:	01248463          	beq	s1,s2,708 <__div_mod_si3+0x40>
 704:	40a00533          	neg	a0,a0
 708:	00c12083          	lw	ra,12(sp)
 70c:	00812403          	lw	s0,8(sp)
 710:	00412483          	lw	s1,4(sp)
 714:	00012903          	lw	s2,0(sp)
 718:	01010113          	addi	sp,sp,16
 71c:	00008067          	ret
 720:	40a00533          	neg	a0,a0
 724:	00100493          	li	s1,1
 728:	fc5ff06f          	j	6ec <__div_mod_si3+0x24>
 72c:	40b005b3          	neg	a1,a1
 730:	00100913          	li	s2,1
 734:	fc1ff06f          	j	6f4 <__div_mod_si3+0x2c>
 738:	fc0488e3          	beqz	s1,708 <__div_mod_si3+0x40>
 73c:	40a00533          	neg	a0,a0
 740:	fc9ff06f          	j	708 <__div_mod_si3+0x40>
 744:	00058513          	mv	a0,a1
 748:	00008067          	ret

Disassembly of section .text.__divsi3:

0000074c <__divsi3>:
 74c:	ff010113          	addi	sp,sp,-16
 750:	00112623          	sw	ra,12(sp)
 754:	00100613          	li	a2,1
 758:	f71ff0ef          	jal	6c8 <__div_mod_si3>
 75c:	00c12083          	lw	ra,12(sp)
 760:	01010113          	addi	sp,sp,16
 764:	00008067          	ret

