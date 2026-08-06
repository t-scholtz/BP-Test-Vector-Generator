Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	0cd000ef          	jal	8d4 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.vec_mpy1:

00000018 <vec_mpy1>:
  18:	00050713          	mv	a4,a0
  1c:	06450513          	addi	a0,a0,100
  20:	0005d783          	lhu	a5,0(a1)
  24:	02c787b3          	mul	a5,a5,a2
  28:	40f7d793          	srai	a5,a5,0xf
  2c:	00075683          	lhu	a3,0(a4)
  30:	00d787b3          	add	a5,a5,a3
  34:	00f71023          	sh	a5,0(a4)
  38:	00270713          	addi	a4,a4,2
  3c:	00258593          	addi	a1,a1,2
  40:	fea710e3          	bne	a4,a0,20 <vec_mpy1+0x8>
  44:	00008067          	ret

Disassembly of section .text.mac:

00000048 <mac>:
  48:	00072803          	lw	a6,0(a4)
  4c:	00472303          	lw	t1,4(a4)
  50:	00058893          	mv	a7,a1
  54:	00050e13          	mv	t3,a0
  58:	06458f13          	addi	t5,a1,100
  5c:	0008d503          	lhu	a0,0(a7)
  60:	000e5783          	lhu	a5,0(t3)
  64:	02a787b3          	mul	a5,a5,a0
  68:	41f7d593          	srai	a1,a5,0x1f
  6c:	00f807b3          	add	a5,a6,a5
  70:	0107b833          	sltu	a6,a5,a6
  74:	00b30333          	add	t1,t1,a1
  78:	00680eb3          	add	t4,a6,t1
  7c:	00078813          	mv	a6,a5
  80:	000e8313          	mv	t1,t4
  84:	02a50533          	mul	a0,a0,a0
  88:	41f55593          	srai	a1,a0,0x1f
  8c:	00a60533          	add	a0,a2,a0
  90:	00c53633          	sltu	a2,a0,a2
  94:	00b686b3          	add	a3,a3,a1
  98:	00d605b3          	add	a1,a2,a3
  9c:	00050613          	mv	a2,a0
  a0:	00058693          	mv	a3,a1
  a4:	00288893          	addi	a7,a7,2
  a8:	002e0e13          	addi	t3,t3,2
  ac:	fbe898e3          	bne	a7,t5,5c <mac+0x14>
  b0:	00f72023          	sw	a5,0(a4)
  b4:	01d72223          	sw	t4,4(a4)
  b8:	00008067          	ret

Disassembly of section .text.fir:

000000bc <fir>:
  bc:	00000e93          	li	t4,0
  c0:	01458e13          	addi	t3,a1,20
  c4:	00000f13          	li	t5,0
  c8:	00a00293          	li	t0,10
  cc:	00058813          	mv	a6,a1
  d0:	00050893          	mv	a7,a0
  d4:	000f0713          	mv	a4,t5
  d8:	000f0693          	mv	a3,t5
  dc:	0008d783          	lhu	a5,0(a7)
  e0:	00085303          	lhu	t1,0(a6)
  e4:	026787b3          	mul	a5,a5,t1
  e8:	41f7d313          	srai	t1,a5,0x1f
  ec:	00f707b3          	add	a5,a4,a5
  f0:	00e7b733          	sltu	a4,a5,a4
  f4:	006686b3          	add	a3,a3,t1
  f8:	00d70333          	add	t1,a4,a3
  fc:	00078713          	mv	a4,a5
 100:	00030693          	mv	a3,t1
 104:	00288893          	addi	a7,a7,2
 108:	00280813          	addi	a6,a6,2
 10c:	fdc818e3          	bne	a6,t3,dc <fir+0x20>
 110:	01131713          	slli	a4,t1,0x11
 114:	00f7d793          	srli	a5,a5,0xf
 118:	00e7e7b3          	or	a5,a5,a4
 11c:	00f62023          	sw	a5,0(a2)
 120:	00f35313          	srli	t1,t1,0xf
 124:	00662223          	sw	t1,4(a2)
 128:	001e8e93          	addi	t4,t4,1
 12c:	00860613          	addi	a2,a2,8
 130:	00250513          	addi	a0,a0,2
 134:	f85e9ce3          	bne	t4,t0,cc <fir+0x10>
 138:	00008067          	ret

Disassembly of section .text.fir_no_red_ld:

0000013c <fir_no_red_ld>:
 13c:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
 140:	00812e23          	sw	s0,28(sp)
 144:	00912c23          	sw	s1,24(sp)
 148:	01212a23          	sw	s2,20(sp)
 14c:	01312823          	sw	s3,16(sp)
 150:	01412623          	sw	s4,12(sp)
 154:	01512423          	sw	s5,8(sp)
 158:	00450e93          	addi	t4,a0,4
 15c:	02450293          	addi	t0,a0,36
 160:	02058e13          	addi	t3,a1,32
 164:	00000f13          	li	t5,0
 168:	ffced403          	lhu	s0,-4(t4)
 16c:	00058813          	mv	a6,a1
 170:	000e8893          	mv	a7,t4
 174:	000f0393          	mv	t2,t5
 178:	000f0493          	mv	s1,t5
 17c:	000f0993          	mv	s3,t5
 180:	000f0913          	mv	s2,t5
 184:	00085783          	lhu	a5,0(a6)
 188:	02f40533          	mul	a0,s0,a5
 18c:	41f55a13          	srai	s4,a0,0x1f
 190:	ffe8da83          	lhu	s5,-2(a7)
 194:	0008d403          	lhu	s0,0(a7)
 198:	00285703          	lhu	a4,2(a6)
 19c:	02ea86b3          	mul	a3,s5,a4
 1a0:	41f6d313          	srai	t1,a3,0x1f
 1a4:	013689b3          	add	s3,a3,s3
 1a8:	00d9b6b3          	sltu	a3,s3,a3
 1ac:	01230333          	add	t1,t1,s2
 1b0:	006686b3          	add	a3,a3,t1
 1b4:	01350333          	add	t1,a0,s3
 1b8:	00a33533          	sltu	a0,t1,a0
 1bc:	00da06b3          	add	a3,s4,a3
 1c0:	00d50533          	add	a0,a0,a3
 1c4:	00030993          	mv	s3,t1
 1c8:	00050913          	mv	s2,a0
 1cc:	035787b3          	mul	a5,a5,s5
 1d0:	41f7d693          	srai	a3,a5,0x1f
 1d4:	02e40733          	mul	a4,s0,a4
 1d8:	41f75a13          	srai	s4,a4,0x1f
 1dc:	00e78733          	add	a4,a5,a4
 1e0:	00f737b3          	sltu	a5,a4,a5
 1e4:	014686b3          	add	a3,a3,s4
 1e8:	00d787b3          	add	a5,a5,a3
 1ec:	00e38733          	add	a4,t2,a4
 1f0:	007736b3          	sltu	a3,a4,t2
 1f4:	00f487b3          	add	a5,s1,a5
 1f8:	00f687b3          	add	a5,a3,a5
 1fc:	00070393          	mv	t2,a4
 200:	00078493          	mv	s1,a5
 204:	00480813          	addi	a6,a6,4
 208:	00488893          	addi	a7,a7,4
 20c:	f7c81ce3          	bne	a6,t3,184 <fir_no_red_ld+0x48>
 210:	01151693          	slli	a3,a0,0x11
 214:	00f35313          	srli	t1,t1,0xf
 218:	00d36333          	or	t1,t1,a3
 21c:	00662023          	sw	t1,0(a2)
 220:	00f55513          	srli	a0,a0,0xf
 224:	00a62223          	sw	a0,4(a2)
 228:	01179693          	slli	a3,a5,0x11
 22c:	00f75713          	srli	a4,a4,0xf
 230:	00d76733          	or	a4,a4,a3
 234:	00e62423          	sw	a4,8(a2)
 238:	00f7d793          	srli	a5,a5,0xf
 23c:	00f62623          	sw	a5,12(a2)
 240:	01060613          	addi	a2,a2,16
 244:	004e8e93          	addi	t4,t4,4
 248:	f25e90e3          	bne	t4,t0,168 <fir_no_red_ld+0x2c>
 24c:	01c12403          	lw	s0,28(sp)
 250:	01812483          	lw	s1,24(sp)
 254:	01412903          	lw	s2,20(sp)
 258:	01012983          	lw	s3,16(sp)
 25c:	00c12a03          	lw	s4,12(sp)
 260:	00812a83          	lw	s5,8(sp)
 264:	02010113          	addi	sp,sp,32
 268:	00008067          	ret

Disassembly of section .text.latsynth:

0000026c <latsynth>:
 26c:	00050e13          	mv	t3,a0
 270:	00058813          	mv	a6,a1
 274:	fff60893          	addi	a7,a2,-1
 278:	00189893          	slli	a7,a7,0x1
 27c:	011505b3          	add	a1,a0,a7
 280:	0005d503          	lhu	a0,0(a1)
 284:	011808b3          	add	a7,a6,a7
 288:	0008d583          	lhu	a1,0(a7)
 28c:	02b50533          	mul	a0,a0,a1
 290:	41f55593          	srai	a1,a0,0x1f
 294:	40a70533          	sub	a0,a4,a0
 298:	00a73733          	sltu	a4,a4,a0
 29c:	40b785b3          	sub	a1,a5,a1
 2a0:	40e585b3          	sub	a1,a1,a4
 2a4:	ffe60793          	addi	a5,a2,-2
 2a8:	00c7b733          	sltu	a4,a5,a2
 2ac:	fff68693          	addi	a3,a3,-1
 2b0:	00d70733          	add	a4,a4,a3
 2b4:	06074863          	bltz	a4,324 <latsynth+0xb8>
 2b8:	00179793          	slli	a5,a5,0x1
 2bc:	00fe06b3          	add	a3,t3,a5
 2c0:	00f80833          	add	a6,a6,a5
 2c4:	002e0313          	addi	t1,t3,2
 2c8:	00161613          	slli	a2,a2,0x1
 2cc:	40c30333          	sub	t1,t1,a2
 2d0:	00f30333          	add	t1,t1,a5
 2d4:	0006d603          	lhu	a2,0(a3)
 2d8:	00085883          	lhu	a7,0(a6)
 2dc:	031607b3          	mul	a5,a2,a7
 2e0:	41f7d713          	srai	a4,a5,0x1f
 2e4:	40f507b3          	sub	a5,a0,a5
 2e8:	00f53533          	sltu	a0,a0,a5
 2ec:	40e58733          	sub	a4,a1,a4
 2f0:	40a70733          	sub	a4,a4,a0
 2f4:	00078513          	mv	a0,a5
 2f8:	00070593          	mv	a1,a4
 2fc:	01071713          	slli	a4,a4,0x10
 300:	0107d793          	srli	a5,a5,0x10
 304:	00f767b3          	or	a5,a4,a5
 308:	031787b3          	mul	a5,a5,a7
 30c:	0107d793          	srli	a5,a5,0x10
 310:	00c787b3          	add	a5,a5,a2
 314:	00f69123          	sh	a5,2(a3)
 318:	ffe68693          	addi	a3,a3,-2
 31c:	ffe80813          	addi	a6,a6,-2
 320:	fa669ae3          	bne	a3,t1,2d4 <latsynth+0x68>
 324:	01055793          	srli	a5,a0,0x10
 328:	00fe1023          	sh	a5,0(t3)
 32c:	00008067          	ret

Disassembly of section .text.iir1:

00000330 <iir1>:
 330:	ff010113          	addi	sp,sp,-16
 334:	00812623          	sw	s0,12(sp)
 338:	0005d283          	lhu	t0,0(a1)
 33c:	00000f13          	li	t5,0
 340:	08050313          	addi	t1,a0,128
 344:	0006a803          	lw	a6,0(a3)
 348:	0046a883          	lw	a7,4(a3)
 34c:	0086a383          	lw	t2,8(a3)
 350:	00c6ae03          	lw	t3,12(a3)
 354:	00455703          	lhu	a4,4(a0)
 358:	02e885b3          	mul	a1,a7,a4
 35c:	030707b3          	mul	a5,a4,a6
 360:	03073733          	mulhu	a4,a4,a6
 364:	00e585b3          	add	a1,a1,a4
 368:	00655e83          	lhu	t4,6(a0)
 36c:	03de0433          	mul	s0,t3,t4
 370:	027e8733          	mul	a4,t4,t2
 374:	027ebeb3          	mulhu	t4,t4,t2
 378:	01d40eb3          	add	t4,s0,t4
 37c:	00e78733          	add	a4,a5,a4
 380:	00f737b3          	sltu	a5,a4,a5
 384:	01d585b3          	add	a1,a1,t4
 388:	00b787b3          	add	a5,a5,a1
 38c:	01179593          	slli	a1,a5,0x11
 390:	00f75713          	srli	a4,a4,0xf
 394:	00e5e733          	or	a4,a1,a4
 398:	00f7d793          	srli	a5,a5,0xf
 39c:	00570eb3          	add	t4,a4,t0
 3a0:	00eeb733          	sltu	a4,t4,a4
 3a4:	01e787b3          	add	a5,a5,t5
 3a8:	00f705b3          	add	a1,a4,a5
 3ac:	00055783          	lhu	a5,0(a0)
 3b0:	02f88f33          	mul	t5,a7,a5
 3b4:	03078733          	mul	a4,a5,a6
 3b8:	0307b7b3          	mulhu	a5,a5,a6
 3bc:	00ff0f33          	add	t5,t5,a5
 3c0:	00255283          	lhu	t0,2(a0)
 3c4:	025e0e33          	mul	t3,t3,t0
 3c8:	027287b3          	mul	a5,t0,t2
 3cc:	0272b2b3          	mulhu	t0,t0,t2
 3d0:	005e0e33          	add	t3,t3,t0
 3d4:	00f707b3          	add	a5,a4,a5
 3d8:	00e7b733          	sltu	a4,a5,a4
 3dc:	01cf0e33          	add	t3,t5,t3
 3e0:	01c70733          	add	a4,a4,t3
 3e4:	01171e13          	slli	t3,a4,0x11
 3e8:	00f7d793          	srli	a5,a5,0xf
 3ec:	00fe67b3          	or	a5,t3,a5
 3f0:	00f75713          	srli	a4,a4,0xf
 3f4:	01d78e33          	add	t3,a5,t4
 3f8:	00fe37b3          	sltu	a5,t3,a5
 3fc:	00b70733          	add	a4,a4,a1
 400:	00e787b3          	add	a5,a5,a4
 404:	000e0293          	mv	t0,t3
 408:	00078f13          	mv	t5,a5
 40c:	0106a423          	sw	a6,8(a3)
 410:	0116a623          	sw	a7,12(a3)
 414:	01d6a023          	sw	t4,0(a3)
 418:	00b6a223          	sw	a1,4(a3)
 41c:	00850513          	addi	a0,a0,8
 420:	01068693          	addi	a3,a3,16
 424:	f2a310e3          	bne	t1,a0,344 <iir1+0x14>
 428:	01c62023          	sw	t3,0(a2)
 42c:	00f62223          	sw	a5,4(a2)
 430:	00c12403          	lw	s0,12(sp)
 434:	01010113          	addi	sp,sp,16
 438:	00008067          	ret

Disassembly of section .text.jpegdct:

0000043c <jpegdct>:
 43c:	f9010113          	addi	sp,sp,-112
 440:	06812623          	sw	s0,108(sp)
 444:	06912423          	sw	s1,104(sp)
 448:	07212223          	sw	s2,100(sp)
 44c:	07312023          	sw	s3,96(sp)
 450:	05412e23          	sw	s4,92(sp)
 454:	05512c23          	sw	s5,88(sp)
 458:	05612a23          	sw	s6,84(sp)
 45c:	05712823          	sw	s7,80(sp)
 460:	05812623          	sw	s8,76(sp)
 464:	05912423          	sw	s9,72(sp)
 468:	05a12223          	sw	s10,68(sp)
 46c:	05b12023          	sw	s11,64(sp)
 470:	00200f13          	li	t5,2
 474:	ff800d13          	li	s10,-8
 478:	ffc00c93          	li	s9,-4
 47c:	ffe00e93          	li	t4,-2
 480:	00400c13          	li	s8,4
 484:	00d00e13          	li	t3,13
 488:	00800d93          	li	s11,8
 48c:	00000a13          	li	s4,0
 490:	00e00493          	li	s1,14
 494:	00800993          	li	s3,8
 498:	00010413          	mv	s0,sp
 49c:	00010ab7          	lui	s5,0x10
 4a0:	fffa8a93          	addi	s5,s5,-1 # ffff <__rodata_end+0xf6db>
 4a4:	00010637          	lui	a2,0x10
 4a8:	ffa60613          	addi	a2,a2,-6 # fffa <__rodata_end+0xf6d6>
 4ac:	00050913          	mv	s2,a0
 4b0:	00c12623          	sw	a2,12(sp)
 4b4:	28c0006f          	j	740 <jpegdct+0x304>
 4b8:	01012503          	lw	a0,16(sp)
 4bc:	01c12703          	lw	a4,28(sp)
 4c0:	00e507b3          	add	a5,a0,a4
 4c4:	40e50533          	sub	a0,a0,a4
 4c8:	01412683          	lw	a3,20(sp)
 4cc:	01812703          	lw	a4,24(sp)
 4d0:	00e68633          	add	a2,a3,a4
 4d4:	40e686b3          	sub	a3,a3,a4
 4d8:	00c78733          	add	a4,a5,a2
 4dc:	01475733          	srl	a4,a4,s4
 4e0:	00e89023          	sh	a4,0(a7)
 4e4:	01b88733          	add	a4,a7,s11
 4e8:	40c787b3          	sub	a5,a5,a2
 4ec:	0147d7b3          	srl	a5,a5,s4
 4f0:	00f71023          	sh	a5,0(a4)
 4f4:	00a687b3          	add	a5,a3,a0
 4f8:	0145d703          	lhu	a4,20(a1)
 4fc:	02e787b3          	mul	a5,a5,a4
 500:	01079793          	slli	a5,a5,0x10
 504:	0107d793          	srli	a5,a5,0x10
 508:	01888633          	add	a2,a7,s8
 50c:	0125d703          	lhu	a4,18(a1)
 510:	02a70733          	mul	a4,a4,a0
 514:	01c75733          	srl	a4,a4,t3
 518:	00e78733          	add	a4,a5,a4
 51c:	00e61023          	sh	a4,0(a2)
 520:	01d30633          	add	a2,t1,t4
 524:	0165d703          	lhu	a4,22(a1)
 528:	02d70733          	mul	a4,a4,a3
 52c:	01c75733          	srl	a4,a4,t3
 530:	00e787b3          	add	a5,a5,a4
 534:	00f61023          	sh	a5,0(a2)
 538:	02012783          	lw	a5,32(sp)
 53c:	01079613          	slli	a2,a5,0x10
 540:	01065613          	srli	a2,a2,0x10
 544:	02c12903          	lw	s2,44(sp)
 548:	01091293          	slli	t0,s2,0x10
 54c:	0102d293          	srli	t0,t0,0x10
 550:	00560533          	add	a0,a2,t0
 554:	01051513          	slli	a0,a0,0x10
 558:	01055513          	srli	a0,a0,0x10
 55c:	0045d783          	lhu	a5,4(a1)
 560:	02f50533          	mul	a0,a0,a5
 564:	00a12823          	sw	a0,16(sp)
 568:	02412783          	lw	a5,36(sp)
 56c:	01079693          	slli	a3,a5,0x10
 570:	0106d693          	srli	a3,a3,0x10
 574:	02812703          	lw	a4,40(sp)
 578:	01071393          	slli	t2,a4,0x10
 57c:	0103d393          	srli	t2,t2,0x10
 580:	007684b3          	add	s1,a3,t2
 584:	01049493          	slli	s1,s1,0x10
 588:	0104d493          	srli	s1,s1,0x10
 58c:	0005d803          	lhu	a6,0(a1)
 590:	03048833          	mul	a6,s1,a6
 594:	01012a23          	sw	a6,20(sp)
 598:	02012483          	lw	s1,32(sp)
 59c:	00e48733          	add	a4,s1,a4
 5a0:	00f907b3          	add	a5,s2,a5
 5a4:	00f704b3          	add	s1,a4,a5
 5a8:	01049493          	slli	s1,s1,0x10
 5ac:	0104d493          	srli	s1,s1,0x10
 5b0:	0105d903          	lhu	s2,16(a1)
 5b4:	032484b3          	mul	s1,s1,s2
 5b8:	01577733          	and	a4,a4,s5
 5bc:	0025d903          	lhu	s2,2(a1)
 5c0:	03270733          	mul	a4,a4,s2
 5c4:	00970733          	add	a4,a4,s1
 5c8:	00e12c23          	sw	a4,24(sp)
 5cc:	0157f7b3          	and	a5,a5,s5
 5d0:	0065d903          	lhu	s2,6(a1)
 5d4:	032787b3          	mul	a5,a5,s2
 5d8:	009787b3          	add	a5,a5,s1
 5dc:	00f12e23          	sw	a5,28(sp)
 5e0:	01051513          	slli	a0,a0,0x10
 5e4:	01055513          	srli	a0,a0,0x10
 5e8:	01071713          	slli	a4,a4,0x10
 5ec:	01075713          	srli	a4,a4,0x10
 5f0:	0085d483          	lhu	s1,8(a1)
 5f4:	02960633          	mul	a2,a2,s1
 5f8:	00c50633          	add	a2,a0,a2
 5fc:	00c70633          	add	a2,a4,a2
 600:	01061613          	slli	a2,a2,0x10
 604:	01065613          	srli	a2,a2,0x10
 608:	41c65633          	sra	a2,a2,t3
 60c:	00c31023          	sh	a2,0(t1)
 610:	01081813          	slli	a6,a6,0x10
 614:	01085813          	srli	a6,a6,0x10
 618:	01079793          	slli	a5,a5,0x10
 61c:	0107d793          	srli	a5,a5,0x10
 620:	01930633          	add	a2,t1,s9
 624:	00c5d483          	lhu	s1,12(a1)
 628:	029686b3          	mul	a3,a3,s1
 62c:	00d806b3          	add	a3,a6,a3
 630:	00d786b3          	add	a3,a5,a3
 634:	01069693          	slli	a3,a3,0x10
 638:	0106d693          	srli	a3,a3,0x10
 63c:	41c6d6b3          	sra	a3,a3,t3
 640:	00d61023          	sh	a3,0(a2)
 644:	01a306b3          	add	a3,t1,s10
 648:	00a5d603          	lhu	a2,10(a1)
 64c:	02c383b3          	mul	t2,t2,a2
 650:	00780833          	add	a6,a6,t2
 654:	01070733          	add	a4,a4,a6
 658:	01071713          	slli	a4,a4,0x10
 65c:	01075713          	srli	a4,a4,0x10
 660:	41c75733          	sra	a4,a4,t3
 664:	00e69023          	sh	a4,0(a3)
 668:	01e88733          	add	a4,a7,t5
 66c:	00e5d683          	lhu	a3,14(a1)
 670:	02d282b3          	mul	t0,t0,a3
 674:	00550533          	add	a0,a0,t0
 678:	00a787b3          	add	a5,a5,a0
 67c:	01079793          	slli	a5,a5,0x10
 680:	0107d793          	srli	a5,a5,0x10
 684:	41c7d7b3          	sra	a5,a5,t3
 688:	00f71023          	sh	a5,0(a4)
 68c:	017888b3          	add	a7,a7,s7
 690:	fffb0793          	addi	a5,s6,-1
 694:	01079b13          	slli	s6,a5,0x10
 698:	010b5b13          	srli	s6,s6,0x10
 69c:	01730333          	add	t1,t1,s7
 6a0:	01079713          	slli	a4,a5,0x10
 6a4:	01075713          	srli	a4,a4,0x10
 6a8:	04070263          	beqz	a4,6ec <jpegdct+0x2b0>
 6ac:	00088513          	mv	a0,a7
 6b0:	01010693          	addi	a3,sp,16
 6b4:	00068713          	mv	a4,a3
 6b8:	00030613          	mv	a2,t1
 6bc:	00055783          	lhu	a5,0(a0)
 6c0:	00065803          	lhu	a6,0(a2)
 6c4:	010782b3          	add	t0,a5,a6
 6c8:	0056a023          	sw	t0,0(a3)
 6cc:	410787b3          	sub	a5,a5,a6
 6d0:	00f72e23          	sw	a5,28(a4)
 6d4:	01e50533          	add	a0,a0,t5
 6d8:	01d60633          	add	a2,a2,t4
 6dc:	00468693          	addi	a3,a3,4
 6e0:	ffc70713          	addi	a4,a4,-4
 6e4:	fc871ce3          	bne	a4,s0,6bc <jpegdct+0x280>
 6e8:	dd1ff06f          	j	4b8 <jpegdct+0x7c>
 6ec:	00098693          	mv	a3,s3
 6f0:	00012983          	lw	s3,0(sp)
 6f4:	00412483          	lw	s1,4(sp)
 6f8:	00812903          	lw	s2,8(sp)
 6fc:	ff998793          	addi	a5,s3,-7
 700:	01079993          	slli	s3,a5,0x10
 704:	0109d993          	srli	s3,s3,0x10
 708:	00469793          	slli	a5,a3,0x4
 70c:	f8078793          	addi	a5,a5,-128
 710:	00f90933          	add	s2,s2,a5
 714:	06248493          	addi	s1,s1,98
 718:	003a0a13          	addi	s4,s4,3
 71c:	038d8d93          	addi	s11,s11,56
 720:	003e0e13          	addi	t3,t3,3
 724:	01cc0c13          	addi	s8,s8,28
 728:	ff2e8e93          	addi	t4,t4,-14
 72c:	fe4c8c93          	addi	s9,s9,-28
 730:	fc8d0d13          	addi	s10,s10,-56
 734:	00ef0f13          	addi	t5,t5,14
 738:	00c12783          	lw	a5,12(sp)
 73c:	02f98263          	beq	s3,a5,760 <jpegdct+0x324>
 740:	00199b93          	slli	s7,s3,0x1
 744:	00990333          	add	t1,s2,s1
 748:	00090893          	mv	a7,s2
 74c:	00800b13          	li	s6,8
 750:	01312023          	sw	s3,0(sp)
 754:	00912223          	sw	s1,4(sp)
 758:	01212423          	sw	s2,8(sp)
 75c:	f51ff06f          	j	6ac <jpegdct+0x270>
 760:	06c12403          	lw	s0,108(sp)
 764:	06812483          	lw	s1,104(sp)
 768:	06412903          	lw	s2,100(sp)
 76c:	06012983          	lw	s3,96(sp)
 770:	05c12a03          	lw	s4,92(sp)
 774:	05812a83          	lw	s5,88(sp)
 778:	05412b03          	lw	s6,84(sp)
 77c:	05012b83          	lw	s7,80(sp)
 780:	04c12c03          	lw	s8,76(sp)
 784:	04812c83          	lw	s9,72(sp)
 788:	04412d03          	lw	s10,68(sp)
 78c:	04012d83          	lw	s11,64(sp)
 790:	07010113          	addi	sp,sp,112
 794:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000798 <benchmark_main>:
 798:	d8010113          	addi	sp,sp,-640
 79c:	26112e23          	sw	ra,636(sp)
 7a0:	26812c23          	sw	s0,632(sp)
 7a4:	26912a23          	sw	s1,628(sp)
 7a8:	27212823          	sw	s2,624(sp)
 7ac:	16800613          	li	a2,360
 7b0:	00000593          	li	a1,0
 7b4:	00810513          	addi	a0,sp,8
 7b8:	150000ef          	jal	908 <memset>
 7bc:	1f010413          	addi	s0,sp,496
 7c0:	17010493          	addi	s1,sp,368
 7c4:	27010913          	addi	s2,sp,624
 7c8:	128000ef          	jal	8f0 <getchar_uart>
 7cc:	00a41023          	sh	a0,0(s0)
 7d0:	120000ef          	jal	8f0 <getchar_uart>
 7d4:	00a49023          	sh	a0,0(s1)
 7d8:	00240413          	addi	s0,s0,2
 7dc:	00248493          	addi	s1,s1,2
 7e0:	fe8914e3          	bne	s2,s0,7c8 <benchmark_main+0x30>
 7e4:	00300613          	li	a2,3
 7e8:	17010593          	addi	a1,sp,368
 7ec:	1f010513          	addi	a0,sp,496
 7f0:	829ff0ef          	jal	18 <vec_mpy1>
 7f4:	00810713          	addi	a4,sp,8
 7f8:	00300613          	li	a2,3
 7fc:	00000693          	li	a3,0
 800:	17010593          	addi	a1,sp,368
 804:	1f010513          	addi	a0,sp,496
 808:	841ff0ef          	jal	48 <mac>
 80c:	01051513          	slli	a0,a0,0x10
 810:	01055513          	srli	a0,a0,0x10
 814:	0e8000ef          	jal	8fc <putchar_uart>
 818:	00000513          	li	a0,0
 81c:	0e0000ef          	jal	8fc <putchar_uart>
 820:	00810613          	addi	a2,sp,8
 824:	17010593          	addi	a1,sp,368
 828:	1f010513          	addi	a0,sp,496
 82c:	891ff0ef          	jal	bc <fir>
 830:	00810613          	addi	a2,sp,8
 834:	17010593          	addi	a1,sp,368
 838:	1f010513          	addi	a0,sp,496
 83c:	901ff0ef          	jal	13c <fir_no_red_ld>
 840:	0000b737          	lui	a4,0xb
 844:	aaa70713          	addi	a4,a4,-1366 # aaaa <__rodata_end+0xa186>
 848:	00000793          	li	a5,0
 84c:	01400613          	li	a2,20
 850:	00000693          	li	a3,0
 854:	17010593          	addi	a1,sp,368
 858:	1f010513          	addi	a0,sp,496
 85c:	a11ff0ef          	jal	26c <latsynth>
 860:	00050413          	mv	s0,a0
 864:	098000ef          	jal	8fc <putchar_uart>
 868:	00000513          	li	a0,0
 86c:	090000ef          	jal	8fc <putchar_uart>
 870:	00810693          	addi	a3,sp,8
 874:	14810613          	addi	a2,sp,328
 878:	17010593          	addi	a1,sp,368
 87c:	1f010513          	addi	a0,sp,496
 880:	ab1ff0ef          	jal	330 <iir1>
 884:	00040513          	mv	a0,s0
 888:	074000ef          	jal	8fc <putchar_uart>
 88c:	00000513          	li	a0,0
 890:	06c000ef          	jal	8fc <putchar_uart>
 894:	17010593          	addi	a1,sp,368
 898:	1f010513          	addi	a0,sp,496
 89c:	ba1ff0ef          	jal	43c <jpegdct>
 8a0:	00810413          	addi	s0,sp,8
 8a4:	17010493          	addi	s1,sp,368
 8a8:	00042503          	lw	a0,0(s0)
 8ac:	050000ef          	jal	8fc <putchar_uart>
 8b0:	00840413          	addi	s0,s0,8
 8b4:	fe941ae3          	bne	s0,s1,8a8 <benchmark_main+0x110>
 8b8:	00000513          	li	a0,0
 8bc:	27c12083          	lw	ra,636(sp)
 8c0:	27812403          	lw	s0,632(sp)
 8c4:	27412483          	lw	s1,628(sp)
 8c8:	27012903          	lw	s2,624(sp)
 8cc:	28010113          	addi	sp,sp,640
 8d0:	00008067          	ret

Disassembly of section .text.main:

000008d4 <main>:
 8d4:	ff010113          	addi	sp,sp,-16
 8d8:	00112623          	sw	ra,12(sp)
 8dc:	ebdff0ef          	jal	798 <benchmark_main>
 8e0:	00000513          	li	a0,0
 8e4:	00c12083          	lw	ra,12(sp)
 8e8:	01010113          	addi	sp,sp,16
 8ec:	00008067          	ret

Disassembly of section .text.getchar_uart:

000008f0 <getchar_uart>:
 8f0:	400007b7          	lui	a5,0x40000
 8f4:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 8f8:	00008067          	ret

Disassembly of section .text.putchar_uart:

000008fc <putchar_uart>:
 8fc:	400007b7          	lui	a5,0x40000
 900:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 904:	00008067          	ret

Disassembly of section .text.memset:

00000908 <memset>:
 908:	00050313          	mv	t1,a0
 90c:	00060a63          	beqz	a2,920 <memset+0x18>
 910:	00b30023          	sb	a1,0(t1)
 914:	fff60613          	addi	a2,a2,-1
 918:	00130313          	addi	t1,t1,1
 91c:	fe061ae3          	bnez	a2,910 <memset+0x8>
 920:	00008067          	ret

