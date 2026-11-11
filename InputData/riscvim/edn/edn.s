
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/edn/edn.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00030237          	lui	tp,0x30
   8:	01c000ef          	jal	24 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.putchar_uart:

00000018 <putchar_uart>:
  18:	400007b7          	lui	a5,0x40000
  1c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  20:	00008067          	ret

Disassembly of section .text.main:

00000024 <main>:
  24:	ff010113          	addi	sp,sp,-16 # 5fff0 <c+0x1fea8>
  28:	00112623          	sw	ra,12(sp)
  2c:	57c000ef          	jal	5a8 <benchmark_main>
  30:	00000513          	li	a0,0
  34:	00c12083          	lw	ra,12(sp)
  38:	01010113          	addi	sp,sp,16
  3c:	00008067          	ret

Disassembly of section .text.vec_mpy1:

00000040 <vec_mpy1>:
  40:	00050713          	mv	a4,a0
  44:	02050513          	addi	a0,a0,32
  48:	00059783          	lh	a5,0(a1)
  4c:	02c787b3          	mul	a5,a5,a2
  50:	40f7d793          	srai	a5,a5,0xf
  54:	00075683          	lhu	a3,0(a4)
  58:	00d787b3          	add	a5,a5,a3
  5c:	00f71023          	sh	a5,0(a4)
  60:	00270713          	addi	a4,a4,2
  64:	00258593          	addi	a1,a1,2
  68:	fea710e3          	bne	a4,a0,48 <vec_mpy1+0x8>
  6c:	00008067          	ret

Disassembly of section .text.mac:

00000070 <mac>:
  70:	00050813          	mv	a6,a0
  74:	00060513          	mv	a0,a2
  78:	0006a603          	lw	a2,0(a3)
  7c:	00058713          	mv	a4,a1
  80:	02058893          	addi	a7,a1,32
  84:	00071783          	lh	a5,0(a4)
  88:	00081583          	lh	a1,0(a6)
  8c:	02f585b3          	mul	a1,a1,a5
  90:	00b60633          	add	a2,a2,a1
  94:	02f787b3          	mul	a5,a5,a5
  98:	00f50533          	add	a0,a0,a5
  9c:	00270713          	addi	a4,a4,2
  a0:	00280813          	addi	a6,a6,2
  a4:	ff1710e3          	bne	a4,a7,84 <mac+0x14>
  a8:	00c6a023          	sw	a2,0(a3)
  ac:	00008067          	ret

Disassembly of section .text.fir:

000000b0 <fir>:
  b0:	00000e13          	li	t3,0
  b4:	01058313          	addi	t1,a1,16
  b8:	00800e93          	li	t4,8
  bc:	00058793          	mv	a5,a1
  c0:	00050693          	mv	a3,a0
  c4:	00000813          	li	a6,0
  c8:	00069703          	lh	a4,0(a3)
  cc:	00079883          	lh	a7,0(a5)
  d0:	03170733          	mul	a4,a4,a7
  d4:	00e80833          	add	a6,a6,a4
  d8:	00268693          	addi	a3,a3,2
  dc:	00278793          	addi	a5,a5,2
  e0:	fe6794e3          	bne	a5,t1,c8 <fir+0x18>
  e4:	40f85813          	srai	a6,a6,0xf
  e8:	01062023          	sw	a6,0(a2)
  ec:	001e0e13          	addi	t3,t3,1
  f0:	00460613          	addi	a2,a2,4
  f4:	00250513          	addi	a0,a0,2
  f8:	fdde12e3          	bne	t3,t4,bc <fir+0xc>
  fc:	00008067          	ret

Disassembly of section .text.fir_no_red_ld:

00000100 <fir_no_red_ld>:
 100:	00000f13          	li	t5,0
 104:	01258e93          	addi	t4,a1,18
 108:	00000293          	li	t0,0
 10c:	01000393          	li	t2,16
 110:	0240006f          	j	134 <fir_no_red_ld+0x34>
 114:	40f85813          	srai	a6,a6,0xf
 118:	01062023          	sw	a6,0(a2)
 11c:	40f6d693          	srai	a3,a3,0xf
 120:	00d62223          	sw	a3,4(a2)
 124:	002f0f13          	addi	t5,t5,2
 128:	00450513          	addi	a0,a0,4
 12c:	00860613          	addi	a2,a2,8
 130:	047f0c63          	beq	t5,t2,188 <fir_no_red_ld+0x88>
 134:	00051703          	lh	a4,0(a0)
 138:	00258793          	addi	a5,a1,2
 13c:	00050e13          	mv	t3,a0
 140:	00028693          	mv	a3,t0
 144:	00028813          	mv	a6,t0
 148:	ffe79883          	lh	a7,-2(a5)
 14c:	03170733          	mul	a4,a4,a7
 150:	01070833          	add	a6,a4,a6
 154:	002e1303          	lh	t1,2(t3)
 158:	026888b3          	mul	a7,a7,t1
 15c:	00d886b3          	add	a3,a7,a3
 160:	004e1703          	lh	a4,4(t3)
 164:	00079883          	lh	a7,0(a5)
 168:	03130333          	mul	t1,t1,a7
 16c:	01030833          	add	a6,t1,a6
 170:	031708b3          	mul	a7,a4,a7
 174:	00d886b3          	add	a3,a7,a3
 178:	004e0e13          	addi	t3,t3,4
 17c:	00478793          	addi	a5,a5,4
 180:	fdd794e3          	bne	a5,t4,148 <fir_no_red_ld+0x48>
 184:	f91ff06f          	j	114 <fir_no_red_ld+0x14>
 188:	00008067          	ret

Disassembly of section .text.latsynth:

0000018c <latsynth>:
 18c:	00050893          	mv	a7,a0
 190:	00161793          	slli	a5,a2,0x1
 194:	ffe78793          	addi	a5,a5,-2
 198:	00f50733          	add	a4,a0,a5
 19c:	00071703          	lh	a4,0(a4)
 1a0:	00f58533          	add	a0,a1,a5
 1a4:	00051503          	lh	a0,0(a0)
 1a8:	02a70733          	mul	a4,a4,a0
 1ac:	40e68533          	sub	a0,a3,a4
 1b0:	00100713          	li	a4,1
 1b4:	04c75263          	bge	a4,a2,1f8 <latsynth+0x6c>
 1b8:	00278793          	addi	a5,a5,2
 1bc:	00f88733          	add	a4,a7,a5
 1c0:	00f585b3          	add	a1,a1,a5
 1c4:	00288813          	addi	a6,a7,2
 1c8:	ffc71683          	lh	a3,-4(a4)
 1cc:	ffc59603          	lh	a2,-4(a1)
 1d0:	02c687b3          	mul	a5,a3,a2
 1d4:	40f50533          	sub	a0,a0,a5
 1d8:	41055793          	srai	a5,a0,0x10
 1dc:	02c787b3          	mul	a5,a5,a2
 1e0:	4107d793          	srai	a5,a5,0x10
 1e4:	00d787b3          	add	a5,a5,a3
 1e8:	fef71f23          	sh	a5,-2(a4)
 1ec:	ffe70713          	addi	a4,a4,-2
 1f0:	ffe58593          	addi	a1,a1,-2
 1f4:	fd071ae3          	bne	a4,a6,1c8 <latsynth+0x3c>
 1f8:	41055793          	srai	a5,a0,0x10
 1fc:	00f89023          	sh	a5,0(a7)
 200:	00008067          	ret

Disassembly of section .text.iir1:

00000204 <iir1>:
 204:	00059703          	lh	a4,0(a1)
 208:	02050313          	addi	t1,a0,32
 20c:	0006a583          	lw	a1,0(a3)
 210:	0046a883          	lw	a7,4(a3)
 214:	00451783          	lh	a5,4(a0)
 218:	02b787b3          	mul	a5,a5,a1
 21c:	00651803          	lh	a6,6(a0)
 220:	03180833          	mul	a6,a6,a7
 224:	010787b3          	add	a5,a5,a6
 228:	40f7d793          	srai	a5,a5,0xf
 22c:	00e787b3          	add	a5,a5,a4
 230:	00051703          	lh	a4,0(a0)
 234:	02b70733          	mul	a4,a4,a1
 238:	00251803          	lh	a6,2(a0)
 23c:	03180833          	mul	a6,a6,a7
 240:	01070733          	add	a4,a4,a6
 244:	40f75713          	srai	a4,a4,0xf
 248:	00f70733          	add	a4,a4,a5
 24c:	00b6a223          	sw	a1,4(a3)
 250:	00f6a023          	sw	a5,0(a3)
 254:	00850513          	addi	a0,a0,8
 258:	00868693          	addi	a3,a3,8
 25c:	faa318e3          	bne	t1,a0,20c <iir1+0x8>
 260:	00e62023          	sw	a4,0(a2)
 264:	00008067          	ret

Disassembly of section .text.jpegdct:

00000268 <jpegdct>:
 268:	f9010113          	addi	sp,sp,-112
 26c:	06812623          	sw	s0,108(sp)
 270:	06912423          	sw	s1,104(sp)
 274:	07212223          	sw	s2,100(sp)
 278:	07312023          	sw	s3,96(sp)
 27c:	05412e23          	sw	s4,92(sp)
 280:	05512c23          	sw	s5,88(sp)
 284:	05612a23          	sw	s6,84(sp)
 288:	05712823          	sw	s7,80(sp)
 28c:	05812623          	sw	s8,76(sp)
 290:	05912423          	sw	s9,72(sp)
 294:	05a12223          	sw	s10,68(sp)
 298:	05b12023          	sw	s11,64(sp)
 29c:	01000a93          	li	s5,16
 2a0:	00200f13          	li	t5,2
 2a4:	ff800d13          	li	s10,-8
 2a8:	ffc00c93          	li	s9,-4
 2ac:	ffe00e93          	li	t4,-2
 2b0:	00400c13          	li	s8,4
 2b4:	00d00e13          	li	t3,13
 2b8:	00800b93          	li	s7,8
 2bc:	00000a13          	li	s4,0
 2c0:	08000993          	li	s3,128
 2c4:	00e00913          	li	s2,14
 2c8:	00010413          	mv	s0,sp
 2cc:	00050793          	mv	a5,a0
 2d0:	00098513          	mv	a0,s3
 2d4:	00078993          	mv	s3,a5
 2d8:	2800006f          	j	558 <jpegdct+0x2f0>
 2dc:	01012603          	lw	a2,16(sp)
 2e0:	01c12703          	lw	a4,28(sp)
 2e4:	00e607b3          	add	a5,a2,a4
 2e8:	40e60633          	sub	a2,a2,a4
 2ec:	01412683          	lw	a3,20(sp)
 2f0:	01812703          	lw	a4,24(sp)
 2f4:	00e68533          	add	a0,a3,a4
 2f8:	40e686b3          	sub	a3,a3,a4
 2fc:	00a78733          	add	a4,a5,a0
 300:	41475733          	sra	a4,a4,s4
 304:	00e89023          	sh	a4,0(a7)
 308:	01788733          	add	a4,a7,s7
 30c:	40a787b3          	sub	a5,a5,a0
 310:	4147d7b3          	sra	a5,a5,s4
 314:	00f71023          	sh	a5,0(a4)
 318:	00c687b3          	add	a5,a3,a2
 31c:	01459703          	lh	a4,20(a1)
 320:	02e787b3          	mul	a5,a5,a4
 324:	01079793          	slli	a5,a5,0x10
 328:	0107d793          	srli	a5,a5,0x10
 32c:	01888533          	add	a0,a7,s8
 330:	01259703          	lh	a4,18(a1)
 334:	02c70733          	mul	a4,a4,a2
 338:	41c75733          	sra	a4,a4,t3
 33c:	00e78733          	add	a4,a5,a4
 340:	00e51023          	sh	a4,0(a0)
 344:	01d30633          	add	a2,t1,t4
 348:	01659703          	lh	a4,22(a1)
 34c:	02d70733          	mul	a4,a4,a3
 350:	41c75733          	sra	a4,a4,t3
 354:	00e787b3          	add	a5,a5,a4
 358:	00f61023          	sh	a5,0(a2)
 35c:	02012783          	lw	a5,32(sp)
 360:	01079713          	slli	a4,a5,0x10
 364:	01075713          	srli	a4,a4,0x10
 368:	02c12903          	lw	s2,44(sp)
 36c:	01091293          	slli	t0,s2,0x10
 370:	0102d293          	srli	t0,t0,0x10
 374:	005706b3          	add	a3,a4,t0
 378:	01069693          	slli	a3,a3,0x10
 37c:	4106d693          	srai	a3,a3,0x10
 380:	00459783          	lh	a5,4(a1)
 384:	02f686b3          	mul	a3,a3,a5
 388:	00d12823          	sw	a3,16(sp)
 38c:	02412503          	lw	a0,36(sp)
 390:	01051793          	slli	a5,a0,0x10
 394:	0107d793          	srli	a5,a5,0x10
 398:	02812803          	lw	a6,40(sp)
 39c:	01081393          	slli	t2,a6,0x10
 3a0:	0103d393          	srli	t2,t2,0x10
 3a4:	007784b3          	add	s1,a5,t2
 3a8:	01049493          	slli	s1,s1,0x10
 3ac:	4104d493          	srai	s1,s1,0x10
 3b0:	00059603          	lh	a2,0(a1)
 3b4:	02c48633          	mul	a2,s1,a2
 3b8:	00c12a23          	sw	a2,20(sp)
 3bc:	02012483          	lw	s1,32(sp)
 3c0:	01048833          	add	a6,s1,a6
 3c4:	00a90533          	add	a0,s2,a0
 3c8:	00a804b3          	add	s1,a6,a0
 3cc:	01049493          	slli	s1,s1,0x10
 3d0:	4104d493          	srai	s1,s1,0x10
 3d4:	01059903          	lh	s2,16(a1)
 3d8:	032484b3          	mul	s1,s1,s2
 3dc:	00259903          	lh	s2,2(a1)
 3e0:	01081813          	slli	a6,a6,0x10
 3e4:	41085813          	srai	a6,a6,0x10
 3e8:	03090933          	mul	s2,s2,a6
 3ec:	00990933          	add	s2,s2,s1
 3f0:	01212c23          	sw	s2,24(sp)
 3f4:	00659803          	lh	a6,6(a1)
 3f8:	01051513          	slli	a0,a0,0x10
 3fc:	41055513          	srai	a0,a0,0x10
 400:	02a80833          	mul	a6,a6,a0
 404:	00980833          	add	a6,a6,s1
 408:	01012e23          	sw	a6,28(sp)
 40c:	01069693          	slli	a3,a3,0x10
 410:	0106d693          	srli	a3,a3,0x10
 414:	01091913          	slli	s2,s2,0x10
 418:	01095913          	srli	s2,s2,0x10
 41c:	0085d503          	lhu	a0,8(a1)
 420:	02a70733          	mul	a4,a4,a0
 424:	00e68733          	add	a4,a3,a4
 428:	00e90733          	add	a4,s2,a4
 42c:	01071713          	slli	a4,a4,0x10
 430:	41075713          	srai	a4,a4,0x10
 434:	41c75733          	sra	a4,a4,t3
 438:	00e31023          	sh	a4,0(t1)
 43c:	01061613          	slli	a2,a2,0x10
 440:	01065613          	srli	a2,a2,0x10
 444:	01081813          	slli	a6,a6,0x10
 448:	01085813          	srli	a6,a6,0x10
 44c:	01930733          	add	a4,t1,s9
 450:	00c5d503          	lhu	a0,12(a1)
 454:	02a787b3          	mul	a5,a5,a0
 458:	00f607b3          	add	a5,a2,a5
 45c:	00f807b3          	add	a5,a6,a5
 460:	01079793          	slli	a5,a5,0x10
 464:	4107d793          	srai	a5,a5,0x10
 468:	41c7d7b3          	sra	a5,a5,t3
 46c:	00f71023          	sh	a5,0(a4)
 470:	01a307b3          	add	a5,t1,s10
 474:	00a5d703          	lhu	a4,10(a1)
 478:	02e383b3          	mul	t2,t2,a4
 47c:	00760633          	add	a2,a2,t2
 480:	00c90933          	add	s2,s2,a2
 484:	01091913          	slli	s2,s2,0x10
 488:	41095913          	srai	s2,s2,0x10
 48c:	41c95933          	sra	s2,s2,t3
 490:	01279023          	sh	s2,0(a5)
 494:	01e887b3          	add	a5,a7,t5
 498:	00e5d703          	lhu	a4,14(a1)
 49c:	02e282b3          	mul	t0,t0,a4
 4a0:	005686b3          	add	a3,a3,t0
 4a4:	00d80833          	add	a6,a6,a3
 4a8:	01081813          	slli	a6,a6,0x10
 4ac:	41085813          	srai	a6,a6,0x10
 4b0:	41c85833          	sra	a6,a6,t3
 4b4:	01079023          	sh	a6,0(a5)
 4b8:	015888b3          	add	a7,a7,s5
 4bc:	fffd8793          	addi	a5,s11,-1
 4c0:	01079d93          	slli	s11,a5,0x10
 4c4:	010ddd93          	srli	s11,s11,0x10
 4c8:	01530333          	add	t1,t1,s5
 4cc:	01079713          	slli	a4,a5,0x10
 4d0:	01075713          	srli	a4,a4,0x10
 4d4:	04070263          	beqz	a4,518 <jpegdct+0x2b0>
 4d8:	00088513          	mv	a0,a7
 4dc:	01010693          	addi	a3,sp,16
 4e0:	00068713          	mv	a4,a3
 4e4:	00030613          	mv	a2,t1
 4e8:	00051783          	lh	a5,0(a0)
 4ec:	00061803          	lh	a6,0(a2)
 4f0:	010782b3          	add	t0,a5,a6
 4f4:	0056a023          	sw	t0,0(a3)
 4f8:	410787b3          	sub	a5,a5,a6
 4fc:	00f72e23          	sw	a5,28(a4)
 500:	01e50533          	add	a0,a0,t5
 504:	01d60633          	add	a2,a2,t4
 508:	00468693          	addi	a3,a3,4
 50c:	ffc70713          	addi	a4,a4,-4
 510:	fc871ce3          	bne	a4,s0,4e8 <jpegdct+0x280>
 514:	dc9ff06f          	j	2dc <jpegdct+0x74>
 518:	00c12503          	lw	a0,12(sp)
 51c:	f8050793          	addi	a5,a0,-128
 520:	00f989b3          	add	s3,s3,a5
 524:	062b0913          	addi	s2,s6,98
 528:	f9050513          	addi	a0,a0,-112
 52c:	003a0a13          	addi	s4,s4,3
 530:	038b8b93          	addi	s7,s7,56
 534:	003e0e13          	addi	t3,t3,3
 538:	01cc0c13          	addi	s8,s8,28
 53c:	ff2e8e93          	addi	t4,t4,-14
 540:	fe4c8c93          	addi	s9,s9,-28
 544:	fc8d0d13          	addi	s10,s10,-56
 548:	00ef0f13          	addi	t5,t5,14
 54c:	ff2a8a93          	addi	s5,s5,-14
 550:	0d200793          	li	a5,210
 554:	00f90e63          	beq	s2,a5,570 <jpegdct+0x308>
 558:	01298333          	add	t1,s3,s2
 55c:	00098893          	mv	a7,s3
 560:	00800d93          	li	s11,8
 564:	00090b13          	mv	s6,s2
 568:	00a12623          	sw	a0,12(sp)
 56c:	f6dff06f          	j	4d8 <jpegdct+0x270>
 570:	06c12403          	lw	s0,108(sp)
 574:	06812483          	lw	s1,104(sp)
 578:	06412903          	lw	s2,100(sp)
 57c:	06012983          	lw	s3,96(sp)
 580:	05c12a03          	lw	s4,92(sp)
 584:	05812a83          	lw	s5,88(sp)
 588:	05412b03          	lw	s6,84(sp)
 58c:	05012b83          	lw	s7,80(sp)
 590:	04c12c03          	lw	s8,76(sp)
 594:	04812c83          	lw	s9,72(sp)
 598:	04412d03          	lw	s10,68(sp)
 59c:	04012d83          	lw	s11,64(sp)
 5a0:	07010113          	addi	sp,sp,112
 5a4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000005a8 <benchmark_main>:
 5a8:	fe010113          	addi	sp,sp,-32
 5ac:	00112e23          	sw	ra,28(sp)
 5b0:	00812c23          	sw	s0,24(sp)
 5b4:	00912a23          	sw	s1,20(sp)
 5b8:	01212823          	sw	s2,16(sp)
 5bc:	01312623          	sw	s3,12(sp)
 5c0:	01412423          	sw	s4,8(sp)
 5c4:	01512223          	sw	s5,4(sp)
 5c8:	01612023          	sw	s6,0(sp)
 5cc:	000406b7          	lui	a3,0x40
 5d0:	0c068413          	addi	s0,a3,192 # 400c0 <a>
 5d4:	00040637          	lui	a2,0x40
 5d8:	04060613          	addi	a2,a2,64 # 40040 <b>
 5dc:	0c068693          	addi	a3,a3,192
 5e0:	00000713          	li	a4,0
 5e4:	76400813          	li	a6,1892
 5e8:	75400513          	li	a0,1876
 5ec:	04000893          	li	a7,64
 5f0:	00777793          	andi	a5,a4,7
 5f4:	00179793          	slli	a5,a5,0x1
 5f8:	00f805b3          	add	a1,a6,a5
 5fc:	0005d583          	lhu	a1,0(a1)
 600:	00b69023          	sh	a1,0(a3)
 604:	00f507b3          	add	a5,a0,a5
 608:	0007d783          	lhu	a5,0(a5)
 60c:	00f61023          	sh	a5,0(a2)
 610:	00170713          	addi	a4,a4,1
 614:	00268693          	addi	a3,a3,2
 618:	00260613          	addi	a2,a2,2
 61c:	fd171ae3          	bne	a4,a7,5f0 <benchmark_main+0x48>
 620:	00300613          	li	a2,3
 624:	00040937          	lui	s2,0x40
 628:	04090593          	addi	a1,s2,64 # 40040 <b>
 62c:	000404b7          	lui	s1,0x40
 630:	0c048513          	addi	a0,s1,192 # 400c0 <a>
 634:	a0dff0ef          	jal	40 <vec_mpy1>
 638:	00040ab7          	lui	s5,0x40
 63c:	000a8693          	mv	a3,s5
 640:	00300613          	li	a2,3
 644:	04090593          	addi	a1,s2,64
 648:	0c048513          	addi	a0,s1,192
 64c:	a25ff0ef          	jal	70 <mac>
 650:	01051993          	slli	s3,a0,0x10
 654:	4109d993          	srai	s3,s3,0x10
 658:	000407b7          	lui	a5,0x40
 65c:	15379423          	sh	s3,328(a5) # 40148 <c>
 660:	000a8613          	mv	a2,s5
 664:	04090593          	addi	a1,s2,64
 668:	0c048513          	addi	a0,s1,192
 66c:	a45ff0ef          	jal	b0 <fir>
 670:	000a8613          	mv	a2,s5
 674:	04090593          	addi	a1,s2,64
 678:	0c048513          	addi	a0,s1,192
 67c:	a85ff0ef          	jal	100 <fir_no_red_ld>
 680:	0000b6b7          	lui	a3,0xb
 684:	aaa68693          	addi	a3,a3,-1366 # aaaa <__rodata_end+0xa336>
 688:	01000613          	li	a2,16
 68c:	04090593          	addi	a1,s2,64
 690:	0c048513          	addi	a0,s1,192
 694:	af9ff0ef          	jal	18c <latsynth>
 698:	00050a13          	mv	s4,a0
 69c:	00040b37          	lui	s6,0x40
 6a0:	14ab2223          	sw	a0,324(s6) # 40144 <d>
 6a4:	000a8693          	mv	a3,s5
 6a8:	00040637          	lui	a2,0x40
 6ac:	02060613          	addi	a2,a2,32 # 40020 <output+0x20>
 6b0:	04090593          	addi	a1,s2,64
 6b4:	0c048513          	addi	a0,s1,192
 6b8:	b4dff0ef          	jal	204 <iir1>
 6bc:	00040ab7          	lui	s5,0x40
 6c0:	154aa023          	sw	s4,320(s5) # 40140 <e>
 6c4:	04090593          	addi	a1,s2,64
 6c8:	0c048513          	addi	a0,s1,192
 6cc:	b9dff0ef          	jal	268 <jpegdct>
 6d0:	00098513          	mv	a0,s3
 6d4:	945ff0ef          	jal	18 <putchar_uart>
 6d8:	144b2503          	lw	a0,324(s6)
 6dc:	93dff0ef          	jal	18 <putchar_uart>
 6e0:	140aa503          	lw	a0,320(s5)
 6e4:	935ff0ef          	jal	18 <putchar_uart>
 6e8:	08040713          	addi	a4,s0,128
 6ec:	00000513          	li	a0,0
 6f0:	00041783          	lh	a5,0(s0)
 6f4:	00f50533          	add	a0,a0,a5
 6f8:	00240413          	addi	s0,s0,2
 6fc:	fee41ae3          	bne	s0,a4,6f0 <benchmark_main+0x148>
 700:	919ff0ef          	jal	18 <putchar_uart>
 704:	000407b7          	lui	a5,0x40
 708:	00078793          	mv	a5,a5
 70c:	04078693          	addi	a3,a5,64 # 40040 <b>
 710:	00000513          	li	a0,0
 714:	0007a703          	lw	a4,0(a5)
 718:	00e50533          	add	a0,a0,a4
 71c:	00478793          	addi	a5,a5,4
 720:	fef69ae3          	bne	a3,a5,714 <benchmark_main+0x16c>
 724:	8f5ff0ef          	jal	18 <putchar_uart>
 728:	00000513          	li	a0,0
 72c:	01c12083          	lw	ra,28(sp)
 730:	01812403          	lw	s0,24(sp)
 734:	01412483          	lw	s1,20(sp)
 738:	01012903          	lw	s2,16(sp)
 73c:	00c12983          	lw	s3,12(sp)
 740:	00812a03          	lw	s4,8(sp)
 744:	00412a83          	lw	s5,4(sp)
 748:	00012b03          	lw	s6,0(sp)
 74c:	02010113          	addi	sp,sp,32
 750:	00008067          	ret
