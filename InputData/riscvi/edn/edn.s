
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/edn/edn.elf:     file format elf32-littleriscv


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
  2c:	0b9000ef          	jal	8e4 <benchmark_main>
  30:	00000513          	li	a0,0
  34:	00c12083          	lw	ra,12(sp)
  38:	01010113          	addi	sp,sp,16
  3c:	00008067          	ret

Disassembly of section .text.__mulsi3:

00000040 <__mulsi3>:
  40:	00050713          	mv	a4,a0
  44:	02000793          	li	a5,32
  48:	00000513          	li	a0,0
  4c:	0140006f          	j	60 <__mulsi3+0x20>
  50:	00171713          	slli	a4,a4,0x1
  54:	0015d593          	srli	a1,a1,0x1
  58:	fff78793          	addi	a5,a5,-1
  5c:	00078a63          	beqz	a5,70 <__mulsi3+0x30>
  60:	0015f693          	andi	a3,a1,1
  64:	fe0686e3          	beqz	a3,50 <__mulsi3+0x10>
  68:	00e50533          	add	a0,a0,a4
  6c:	fe5ff06f          	j	50 <__mulsi3+0x10>
  70:	00008067          	ret

Disassembly of section .text.vec_mpy1:

00000074 <vec_mpy1>:
  74:	fe010113          	addi	sp,sp,-32
  78:	00112e23          	sw	ra,28(sp)
  7c:	00812c23          	sw	s0,24(sp)
  80:	00912a23          	sw	s1,20(sp)
  84:	01212823          	sw	s2,16(sp)
  88:	01312623          	sw	s3,12(sp)
  8c:	00060993          	mv	s3,a2
  90:	00050413          	mv	s0,a0
  94:	00058493          	mv	s1,a1
  98:	02050913          	addi	s2,a0,32
  9c:	00098593          	mv	a1,s3
  a0:	00049503          	lh	a0,0(s1)
  a4:	f9dff0ef          	jal	40 <__mulsi3>
  a8:	40f55513          	srai	a0,a0,0xf
  ac:	00045783          	lhu	a5,0(s0)
  b0:	00f50533          	add	a0,a0,a5
  b4:	00a41023          	sh	a0,0(s0)
  b8:	00240413          	addi	s0,s0,2
  bc:	00248493          	addi	s1,s1,2
  c0:	fd241ee3          	bne	s0,s2,9c <vec_mpy1+0x28>
  c4:	01c12083          	lw	ra,28(sp)
  c8:	01812403          	lw	s0,24(sp)
  cc:	01412483          	lw	s1,20(sp)
  d0:	01012903          	lw	s2,16(sp)
  d4:	00c12983          	lw	s3,12(sp)
  d8:	02010113          	addi	sp,sp,32
  dc:	00008067          	ret

Disassembly of section .text.mac:

000000e0 <mac>:
  e0:	fe010113          	addi	sp,sp,-32
  e4:	00112e23          	sw	ra,28(sp)
  e8:	00812c23          	sw	s0,24(sp)
  ec:	00912a23          	sw	s1,20(sp)
  f0:	01212823          	sw	s2,16(sp)
  f4:	01312623          	sw	s3,12(sp)
  f8:	01412423          	sw	s4,8(sp)
  fc:	01512223          	sw	s5,4(sp)
 100:	01612023          	sw	s6,0(sp)
 104:	00060993          	mv	s3,a2
 108:	00068b13          	mv	s6,a3
 10c:	0006aa03          	lw	s4,0(a3)
 110:	00058413          	mv	s0,a1
 114:	00050913          	mv	s2,a0
 118:	02058a93          	addi	s5,a1,32
 11c:	00041483          	lh	s1,0(s0)
 120:	00048593          	mv	a1,s1
 124:	00091503          	lh	a0,0(s2)
 128:	f19ff0ef          	jal	40 <__mulsi3>
 12c:	00aa0a33          	add	s4,s4,a0
 130:	00048593          	mv	a1,s1
 134:	00048513          	mv	a0,s1
 138:	f09ff0ef          	jal	40 <__mulsi3>
 13c:	00a989b3          	add	s3,s3,a0
 140:	00240413          	addi	s0,s0,2
 144:	00290913          	addi	s2,s2,2
 148:	fd541ae3          	bne	s0,s5,11c <mac+0x3c>
 14c:	014b2023          	sw	s4,0(s6)
 150:	00098513          	mv	a0,s3
 154:	01c12083          	lw	ra,28(sp)
 158:	01812403          	lw	s0,24(sp)
 15c:	01412483          	lw	s1,20(sp)
 160:	01012903          	lw	s2,16(sp)
 164:	00c12983          	lw	s3,12(sp)
 168:	00812a03          	lw	s4,8(sp)
 16c:	00412a83          	lw	s5,4(sp)
 170:	00012b03          	lw	s6,0(sp)
 174:	02010113          	addi	sp,sp,32
 178:	00008067          	ret

Disassembly of section .text.fir:

0000017c <fir>:
 17c:	fd010113          	addi	sp,sp,-48
 180:	02112623          	sw	ra,44(sp)
 184:	02812423          	sw	s0,40(sp)
 188:	02912223          	sw	s1,36(sp)
 18c:	03212023          	sw	s2,32(sp)
 190:	01312e23          	sw	s3,28(sp)
 194:	01412c23          	sw	s4,24(sp)
 198:	01512a23          	sw	s5,20(sp)
 19c:	01612823          	sw	s6,16(sp)
 1a0:	01712623          	sw	s7,12(sp)
 1a4:	01812423          	sw	s8,8(sp)
 1a8:	00058b93          	mv	s7,a1
 1ac:	00060a93          	mv	s5,a2
 1b0:	00050a13          	mv	s4,a0
 1b4:	00000b13          	li	s6,0
 1b8:	01058993          	addi	s3,a1,16
 1bc:	00800c13          	li	s8,8
 1c0:	000b8413          	mv	s0,s7
 1c4:	000a0493          	mv	s1,s4
 1c8:	00000913          	li	s2,0
 1cc:	00041583          	lh	a1,0(s0)
 1d0:	00049503          	lh	a0,0(s1)
 1d4:	e6dff0ef          	jal	40 <__mulsi3>
 1d8:	00a90933          	add	s2,s2,a0
 1dc:	00248493          	addi	s1,s1,2
 1e0:	00240413          	addi	s0,s0,2
 1e4:	ff3414e3          	bne	s0,s3,1cc <fir+0x50>
 1e8:	40f95913          	srai	s2,s2,0xf
 1ec:	012aa023          	sw	s2,0(s5)
 1f0:	001b0b13          	addi	s6,s6,1
 1f4:	004a8a93          	addi	s5,s5,4
 1f8:	002a0a13          	addi	s4,s4,2
 1fc:	fd8b12e3          	bne	s6,s8,1c0 <fir+0x44>
 200:	02c12083          	lw	ra,44(sp)
 204:	02812403          	lw	s0,40(sp)
 208:	02412483          	lw	s1,36(sp)
 20c:	02012903          	lw	s2,32(sp)
 210:	01c12983          	lw	s3,28(sp)
 214:	01812a03          	lw	s4,24(sp)
 218:	01412a83          	lw	s5,20(sp)
 21c:	01012b03          	lw	s6,16(sp)
 220:	00c12b83          	lw	s7,12(sp)
 224:	00812c03          	lw	s8,8(sp)
 228:	03010113          	addi	sp,sp,48
 22c:	00008067          	ret

Disassembly of section .text.fir_no_red_ld:

00000230 <fir_no_red_ld>:
 230:	fc010113          	addi	sp,sp,-64
 234:	02112e23          	sw	ra,60(sp)
 238:	02812c23          	sw	s0,56(sp)
 23c:	02912a23          	sw	s1,52(sp)
 240:	03212823          	sw	s2,48(sp)
 244:	03312623          	sw	s3,44(sp)
 248:	03412423          	sw	s4,40(sp)
 24c:	03512223          	sw	s5,36(sp)
 250:	03612023          	sw	s6,32(sp)
 254:	01712e23          	sw	s7,28(sp)
 258:	01812c23          	sw	s8,24(sp)
 25c:	01912a23          	sw	s9,20(sp)
 260:	01a12823          	sw	s10,16(sp)
 264:	01b12623          	sw	s11,12(sp)
 268:	00058d93          	mv	s11,a1
 26c:	00050c13          	mv	s8,a0
 270:	00060b93          	mv	s7,a2
 274:	00000d13          	li	s10,0
 278:	01258c93          	addi	s9,a1,18
 27c:	0280006f          	j	2a4 <fir_no_red_ld+0x74>
 280:	40fad913          	srai	s2,s5,0xf
 284:	012ba023          	sw	s2,0(s7)
 288:	40f4d493          	srai	s1,s1,0xf
 28c:	009ba223          	sw	s1,4(s7)
 290:	002d0d13          	addi	s10,s10,2
 294:	004c0c13          	addi	s8,s8,4
 298:	008b8b93          	addi	s7,s7,8
 29c:	01000793          	li	a5,16
 2a0:	06fd0c63          	beq	s10,a5,318 <fir_no_red_ld+0xe8>
 2a4:	000c1b03          	lh	s6,0(s8)
 2a8:	002d8413          	addi	s0,s11,2
 2ac:	000c0993          	mv	s3,s8
 2b0:	00000493          	li	s1,0
 2b4:	00000a93          	li	s5,0
 2b8:	ffe41a03          	lh	s4,-2(s0)
 2bc:	000a0593          	mv	a1,s4
 2c0:	000b0513          	mv	a0,s6
 2c4:	d7dff0ef          	jal	40 <__mulsi3>
 2c8:	01550ab3          	add	s5,a0,s5
 2cc:	00299903          	lh	s2,2(s3)
 2d0:	00090593          	mv	a1,s2
 2d4:	000a0513          	mv	a0,s4
 2d8:	d69ff0ef          	jal	40 <__mulsi3>
 2dc:	00950a33          	add	s4,a0,s1
 2e0:	00499b03          	lh	s6,4(s3)
 2e4:	00041483          	lh	s1,0(s0)
 2e8:	00048593          	mv	a1,s1
 2ec:	00090513          	mv	a0,s2
 2f0:	d51ff0ef          	jal	40 <__mulsi3>
 2f4:	01550ab3          	add	s5,a0,s5
 2f8:	00048593          	mv	a1,s1
 2fc:	000b0513          	mv	a0,s6
 300:	d41ff0ef          	jal	40 <__mulsi3>
 304:	014504b3          	add	s1,a0,s4
 308:	00498993          	addi	s3,s3,4
 30c:	00440413          	addi	s0,s0,4
 310:	fb9414e3          	bne	s0,s9,2b8 <fir_no_red_ld+0x88>
 314:	f6dff06f          	j	280 <fir_no_red_ld+0x50>
 318:	03c12083          	lw	ra,60(sp)
 31c:	03812403          	lw	s0,56(sp)
 320:	03412483          	lw	s1,52(sp)
 324:	03012903          	lw	s2,48(sp)
 328:	02c12983          	lw	s3,44(sp)
 32c:	02812a03          	lw	s4,40(sp)
 330:	02412a83          	lw	s5,36(sp)
 334:	02012b03          	lw	s6,32(sp)
 338:	01c12b83          	lw	s7,28(sp)
 33c:	01812c03          	lw	s8,24(sp)
 340:	01412c83          	lw	s9,20(sp)
 344:	01012d03          	lw	s10,16(sp)
 348:	00c12d83          	lw	s11,12(sp)
 34c:	04010113          	addi	sp,sp,64
 350:	00008067          	ret

Disassembly of section .text.latsynth:

00000354 <latsynth>:
 354:	fe010113          	addi	sp,sp,-32
 358:	00112e23          	sw	ra,28(sp)
 35c:	00812c23          	sw	s0,24(sp)
 360:	00912a23          	sw	s1,20(sp)
 364:	01212823          	sw	s2,16(sp)
 368:	01312623          	sw	s3,12(sp)
 36c:	01612023          	sw	s6,0(sp)
 370:	00050b13          	mv	s6,a0
 374:	00058913          	mv	s2,a1
 378:	00060993          	mv	s3,a2
 37c:	00068493          	mv	s1,a3
 380:	00161413          	slli	s0,a2,0x1
 384:	ffe40413          	addi	s0,s0,-2
 388:	008507b3          	add	a5,a0,s0
 38c:	00858733          	add	a4,a1,s0
 390:	00071583          	lh	a1,0(a4)
 394:	00079503          	lh	a0,0(a5)
 398:	ca9ff0ef          	jal	40 <__mulsi3>
 39c:	40a484b3          	sub	s1,s1,a0
 3a0:	00100793          	li	a5,1
 3a4:	0737d063          	bge	a5,s3,404 <latsynth+0xb0>
 3a8:	01412423          	sw	s4,8(sp)
 3ac:	01512223          	sw	s5,4(sp)
 3b0:	00240793          	addi	a5,s0,2
 3b4:	00fb0433          	add	s0,s6,a5
 3b8:	00f90933          	add	s2,s2,a5
 3bc:	002b0a93          	addi	s5,s6,2
 3c0:	ffc41983          	lh	s3,-4(s0)
 3c4:	ffc91a03          	lh	s4,-4(s2)
 3c8:	000a0593          	mv	a1,s4
 3cc:	00098513          	mv	a0,s3
 3d0:	c71ff0ef          	jal	40 <__mulsi3>
 3d4:	40a484b3          	sub	s1,s1,a0
 3d8:	000a0593          	mv	a1,s4
 3dc:	4104d513          	srai	a0,s1,0x10
 3e0:	c61ff0ef          	jal	40 <__mulsi3>
 3e4:	41055793          	srai	a5,a0,0x10
 3e8:	013787b3          	add	a5,a5,s3
 3ec:	fef41f23          	sh	a5,-2(s0)
 3f0:	ffe40413          	addi	s0,s0,-2
 3f4:	ffe90913          	addi	s2,s2,-2
 3f8:	fd5414e3          	bne	s0,s5,3c0 <latsynth+0x6c>
 3fc:	00812a03          	lw	s4,8(sp)
 400:	00412a83          	lw	s5,4(sp)
 404:	4104d793          	srai	a5,s1,0x10
 408:	00fb1023          	sh	a5,0(s6)
 40c:	00048513          	mv	a0,s1
 410:	01c12083          	lw	ra,28(sp)
 414:	01812403          	lw	s0,24(sp)
 418:	01412483          	lw	s1,20(sp)
 41c:	01012903          	lw	s2,16(sp)
 420:	00c12983          	lw	s3,12(sp)
 424:	00012b03          	lw	s6,0(sp)
 428:	02010113          	addi	sp,sp,32
 42c:	00008067          	ret

Disassembly of section .text.iir1:

00000430 <iir1>:
 430:	fd010113          	addi	sp,sp,-48
 434:	02112623          	sw	ra,44(sp)
 438:	02812423          	sw	s0,40(sp)
 43c:	02912223          	sw	s1,36(sp)
 440:	03212023          	sw	s2,32(sp)
 444:	01312e23          	sw	s3,28(sp)
 448:	01412c23          	sw	s4,24(sp)
 44c:	01512a23          	sw	s5,20(sp)
 450:	01612823          	sw	s6,16(sp)
 454:	01712623          	sw	s7,12(sp)
 458:	00050913          	mv	s2,a0
 45c:	00060b13          	mv	s6,a2
 460:	00068993          	mv	s3,a3
 464:	00059483          	lh	s1,0(a1)
 468:	02050a93          	addi	s5,a0,32
 46c:	0009aa03          	lw	s4,0(s3)
 470:	0049ab83          	lw	s7,4(s3)
 474:	000a0593          	mv	a1,s4
 478:	00491503          	lh	a0,4(s2)
 47c:	bc5ff0ef          	jal	40 <__mulsi3>
 480:	00050413          	mv	s0,a0
 484:	000b8593          	mv	a1,s7
 488:	00691503          	lh	a0,6(s2)
 48c:	bb5ff0ef          	jal	40 <__mulsi3>
 490:	00a40433          	add	s0,s0,a0
 494:	40f45413          	srai	s0,s0,0xf
 498:	00940433          	add	s0,s0,s1
 49c:	000a0593          	mv	a1,s4
 4a0:	00091503          	lh	a0,0(s2)
 4a4:	b9dff0ef          	jal	40 <__mulsi3>
 4a8:	00050493          	mv	s1,a0
 4ac:	000b8593          	mv	a1,s7
 4b0:	00291503          	lh	a0,2(s2)
 4b4:	b8dff0ef          	jal	40 <__mulsi3>
 4b8:	00a484b3          	add	s1,s1,a0
 4bc:	40f4d493          	srai	s1,s1,0xf
 4c0:	008484b3          	add	s1,s1,s0
 4c4:	0149a223          	sw	s4,4(s3)
 4c8:	0089a023          	sw	s0,0(s3)
 4cc:	00890913          	addi	s2,s2,8
 4d0:	00898993          	addi	s3,s3,8
 4d4:	f92a9ce3          	bne	s5,s2,46c <iir1+0x3c>
 4d8:	009b2023          	sw	s1,0(s6)
 4dc:	02c12083          	lw	ra,44(sp)
 4e0:	02812403          	lw	s0,40(sp)
 4e4:	02412483          	lw	s1,36(sp)
 4e8:	02012903          	lw	s2,32(sp)
 4ec:	01c12983          	lw	s3,28(sp)
 4f0:	01812a03          	lw	s4,24(sp)
 4f4:	01412a83          	lw	s5,20(sp)
 4f8:	01012b03          	lw	s6,16(sp)
 4fc:	00c12b83          	lw	s7,12(sp)
 500:	03010113          	addi	sp,sp,48
 504:	00008067          	ret

Disassembly of section .text.jpegdct:

00000508 <jpegdct>:
 508:	f5010113          	addi	sp,sp,-176
 50c:	0a112623          	sw	ra,172(sp)
 510:	0a812423          	sw	s0,168(sp)
 514:	0a912223          	sw	s1,164(sp)
 518:	0b212023          	sw	s2,160(sp)
 51c:	09312e23          	sw	s3,156(sp)
 520:	09412c23          	sw	s4,152(sp)
 524:	09512a23          	sw	s5,148(sp)
 528:	09612823          	sw	s6,144(sp)
 52c:	09712623          	sw	s7,140(sp)
 530:	09812423          	sw	s8,136(sp)
 534:	09912223          	sw	s9,132(sp)
 538:	09a12023          	sw	s10,128(sp)
 53c:	07b12e23          	sw	s11,124(sp)
 540:	00050413          	mv	s0,a0
 544:	00058a93          	mv	s5,a1
 548:	01000793          	li	a5,16
 54c:	02f12023          	sw	a5,32(sp)
 550:	00200d93          	li	s11,2
 554:	ff800e93          	li	t4,-8
 558:	ffc00e13          	li	t3,-4
 55c:	ffe00b13          	li	s6,-2
 560:	00400313          	li	t1,4
 564:	00d00d13          	li	s10,13
 568:	00800893          	li	a7,8
 56c:	00012e23          	sw	zero,28(sp)
 570:	08000b93          	li	s7,128
 574:	00e00993          	li	s3,14
 578:	000b8493          	mv	s1,s7
 57c:	000d8c93          	mv	s9,s11
 580:	000b0d93          	mv	s11,s6
 584:	2f40006f          	j	878 <jpegdct+0x370>
 588:	04012903          	lw	s2,64(sp)
 58c:	04c12703          	lw	a4,76(sp)
 590:	00e907b3          	add	a5,s2,a4
 594:	40e90933          	sub	s2,s2,a4
 598:	04412483          	lw	s1,68(sp)
 59c:	04812703          	lw	a4,72(sp)
 5a0:	00e486b3          	add	a3,s1,a4
 5a4:	40e484b3          	sub	s1,s1,a4
 5a8:	00d78733          	add	a4,a5,a3
 5ac:	01c12603          	lw	a2,28(sp)
 5b0:	40c75733          	sra	a4,a4,a2
 5b4:	00eb9023          	sh	a4,0(s7)
 5b8:	02412703          	lw	a4,36(sp)
 5bc:	00eb8733          	add	a4,s7,a4
 5c0:	40d787b3          	sub	a5,a5,a3
 5c4:	40c7d7b3          	sra	a5,a5,a2
 5c8:	00f71023          	sh	a5,0(a4)
 5cc:	01248533          	add	a0,s1,s2
 5d0:	014a9583          	lh	a1,20(s5)
 5d4:	01051513          	slli	a0,a0,0x10
 5d8:	41055513          	srai	a0,a0,0x10
 5dc:	a65ff0ef          	jal	40 <__mulsi3>
 5e0:	01051413          	slli	s0,a0,0x10
 5e4:	01045413          	srli	s0,s0,0x10
 5e8:	02812783          	lw	a5,40(sp)
 5ec:	00fb89b3          	add	s3,s7,a5
 5f0:	00090593          	mv	a1,s2
 5f4:	012a9503          	lh	a0,18(s5)
 5f8:	a49ff0ef          	jal	40 <__mulsi3>
 5fc:	41a55533          	sra	a0,a0,s10
 600:	00a40533          	add	a0,s0,a0
 604:	00a99023          	sh	a0,0(s3)
 608:	01ba0933          	add	s2,s4,s11
 60c:	00048593          	mv	a1,s1
 610:	016a9503          	lh	a0,22(s5)
 614:	a2dff0ef          	jal	40 <__mulsi3>
 618:	41a55533          	sra	a0,a0,s10
 61c:	00a40433          	add	s0,s0,a0
 620:	00891023          	sh	s0,0(s2)
 624:	05012483          	lw	s1,80(sp)
 628:	01049993          	slli	s3,s1,0x10
 62c:	0109d993          	srli	s3,s3,0x10
 630:	05c12403          	lw	s0,92(sp)
 634:	01041793          	slli	a5,s0,0x10
 638:	0107d793          	srli	a5,a5,0x10
 63c:	00f12623          	sw	a5,12(sp)
 640:	00f98533          	add	a0,s3,a5
 644:	004a9583          	lh	a1,4(s5)
 648:	01051513          	slli	a0,a0,0x10
 64c:	41055513          	srai	a0,a0,0x10
 650:	9f1ff0ef          	jal	40 <__mulsi3>
 654:	00a12a23          	sw	a0,20(sp)
 658:	04a12023          	sw	a0,64(sp)
 65c:	05412b03          	lw	s6,84(sp)
 660:	010b1913          	slli	s2,s6,0x10
 664:	01095913          	srli	s2,s2,0x10
 668:	05812c03          	lw	s8,88(sp)
 66c:	010c1693          	slli	a3,s8,0x10
 670:	0106d693          	srli	a3,a3,0x10
 674:	00d12823          	sw	a3,16(sp)
 678:	00d90533          	add	a0,s2,a3
 67c:	000a9583          	lh	a1,0(s5)
 680:	01051513          	slli	a0,a0,0x10
 684:	41055513          	srai	a0,a0,0x10
 688:	9b9ff0ef          	jal	40 <__mulsi3>
 68c:	00a12c23          	sw	a0,24(sp)
 690:	04a12223          	sw	a0,68(sp)
 694:	018484b3          	add	s1,s1,s8
 698:	01640433          	add	s0,s0,s6
 69c:	00848533          	add	a0,s1,s0
 6a0:	010a9583          	lh	a1,16(s5)
 6a4:	01051513          	slli	a0,a0,0x10
 6a8:	41055513          	srai	a0,a0,0x10
 6ac:	995ff0ef          	jal	40 <__mulsi3>
 6b0:	00050b13          	mv	s6,a0
 6b4:	01049593          	slli	a1,s1,0x10
 6b8:	4105d593          	srai	a1,a1,0x10
 6bc:	002a9503          	lh	a0,2(s5)
 6c0:	981ff0ef          	jal	40 <__mulsi3>
 6c4:	016504b3          	add	s1,a0,s6
 6c8:	04912423          	sw	s1,72(sp)
 6cc:	01041593          	slli	a1,s0,0x10
 6d0:	4105d593          	srai	a1,a1,0x10
 6d4:	006a9503          	lh	a0,6(s5)
 6d8:	969ff0ef          	jal	40 <__mulsi3>
 6dc:	01650433          	add	s0,a0,s6
 6e0:	04812623          	sw	s0,76(sp)
 6e4:	01415b03          	lhu	s6,20(sp)
 6e8:	01049493          	slli	s1,s1,0x10
 6ec:	0104d493          	srli	s1,s1,0x10
 6f0:	008ad583          	lhu	a1,8(s5)
 6f4:	00098513          	mv	a0,s3
 6f8:	949ff0ef          	jal	40 <__mulsi3>
 6fc:	00ab07b3          	add	a5,s6,a0
 700:	00f487b3          	add	a5,s1,a5
 704:	01079793          	slli	a5,a5,0x10
 708:	4107d793          	srai	a5,a5,0x10
 70c:	41a7d7b3          	sra	a5,a5,s10
 710:	00fa1023          	sh	a5,0(s4)
 714:	01815983          	lhu	s3,24(sp)
 718:	01041413          	slli	s0,s0,0x10
 71c:	01045413          	srli	s0,s0,0x10
 720:	02c12703          	lw	a4,44(sp)
 724:	00ea0c33          	add	s8,s4,a4
 728:	00cad583          	lhu	a1,12(s5)
 72c:	00090513          	mv	a0,s2
 730:	911ff0ef          	jal	40 <__mulsi3>
 734:	00a987b3          	add	a5,s3,a0
 738:	00f407b3          	add	a5,s0,a5
 73c:	01079793          	slli	a5,a5,0x10
 740:	4107d793          	srai	a5,a5,0x10
 744:	41a7d7b3          	sra	a5,a5,s10
 748:	00fc1023          	sh	a5,0(s8)
 74c:	03012703          	lw	a4,48(sp)
 750:	00ea0933          	add	s2,s4,a4
 754:	00aad583          	lhu	a1,10(s5)
 758:	01012503          	lw	a0,16(sp)
 75c:	8e5ff0ef          	jal	40 <__mulsi3>
 760:	00a989b3          	add	s3,s3,a0
 764:	013484b3          	add	s1,s1,s3
 768:	01049493          	slli	s1,s1,0x10
 76c:	4104d493          	srai	s1,s1,0x10
 770:	41a4d4b3          	sra	s1,s1,s10
 774:	00991023          	sh	s1,0(s2)
 778:	019b84b3          	add	s1,s7,s9
 77c:	00ead583          	lhu	a1,14(s5)
 780:	00c12503          	lw	a0,12(sp)
 784:	8bdff0ef          	jal	40 <__mulsi3>
 788:	00ab0b33          	add	s6,s6,a0
 78c:	01640433          	add	s0,s0,s6
 790:	01041413          	slli	s0,s0,0x10
 794:	41045413          	srai	s0,s0,0x10
 798:	41a45433          	sra	s0,s0,s10
 79c:	00849023          	sh	s0,0(s1)
 7a0:	02012703          	lw	a4,32(sp)
 7a4:	00eb8bb3          	add	s7,s7,a4
 7a8:	00812783          	lw	a5,8(sp)
 7ac:	fff78793          	addi	a5,a5,-1
 7b0:	01079693          	slli	a3,a5,0x10
 7b4:	0106d693          	srli	a3,a3,0x10
 7b8:	00d12423          	sw	a3,8(sp)
 7bc:	00ea0a33          	add	s4,s4,a4
 7c0:	01079713          	slli	a4,a5,0x10
 7c4:	01075713          	srli	a4,a4,0x10
 7c8:	04070463          	beqz	a4,810 <jpegdct+0x308>
 7cc:	000b8593          	mv	a1,s7
 7d0:	04010693          	addi	a3,sp,64
 7d4:	00068713          	mv	a4,a3
 7d8:	000a0613          	mv	a2,s4
 7dc:	00059783          	lh	a5,0(a1)
 7e0:	00061503          	lh	a0,0(a2)
 7e4:	00a78833          	add	a6,a5,a0
 7e8:	0106a023          	sw	a6,0(a3)
 7ec:	40a787b3          	sub	a5,a5,a0
 7f0:	00f72e23          	sw	a5,28(a4)
 7f4:	019585b3          	add	a1,a1,s9
 7f8:	01b60633          	add	a2,a2,s11
 7fc:	00468693          	addi	a3,a3,4
 800:	ffc70713          	addi	a4,a4,-4
 804:	03010793          	addi	a5,sp,48
 808:	fcf71ae3          	bne	a4,a5,7dc <jpegdct+0x2d4>
 80c:	d7dff06f          	j	588 <jpegdct+0x80>
 810:	03412983          	lw	s3,52(sp)
 814:	03812483          	lw	s1,56(sp)
 818:	02412883          	lw	a7,36(sp)
 81c:	02812303          	lw	t1,40(sp)
 820:	02c12e03          	lw	t3,44(sp)
 824:	03012e83          	lw	t4,48(sp)
 828:	03c12403          	lw	s0,60(sp)
 82c:	f8048793          	addi	a5,s1,-128
 830:	00f40433          	add	s0,s0,a5
 834:	06298993          	addi	s3,s3,98
 838:	f9048493          	addi	s1,s1,-112
 83c:	01c12783          	lw	a5,28(sp)
 840:	00378793          	addi	a5,a5,3
 844:	00f12e23          	sw	a5,28(sp)
 848:	03888893          	addi	a7,a7,56
 84c:	003d0d13          	addi	s10,s10,3
 850:	01c30313          	addi	t1,t1,28
 854:	ff2d8d93          	addi	s11,s11,-14
 858:	fe4e0e13          	addi	t3,t3,-28
 85c:	fc8e8e93          	addi	t4,t4,-56
 860:	00ec8c93          	addi	s9,s9,14
 864:	02012783          	lw	a5,32(sp)
 868:	ff278793          	addi	a5,a5,-14
 86c:	02f12023          	sw	a5,32(sp)
 870:	0d200793          	li	a5,210
 874:	02f98a63          	beq	s3,a5,8a8 <jpegdct+0x3a0>
 878:	01340a33          	add	s4,s0,s3
 87c:	00040b93          	mv	s7,s0
 880:	00800793          	li	a5,8
 884:	00f12423          	sw	a5,8(sp)
 888:	03312a23          	sw	s3,52(sp)
 88c:	02912c23          	sw	s1,56(sp)
 890:	03112223          	sw	a7,36(sp)
 894:	02612423          	sw	t1,40(sp)
 898:	03c12623          	sw	t3,44(sp)
 89c:	03d12823          	sw	t4,48(sp)
 8a0:	02812e23          	sw	s0,60(sp)
 8a4:	f29ff06f          	j	7cc <jpegdct+0x2c4>
 8a8:	0ac12083          	lw	ra,172(sp)
 8ac:	0a812403          	lw	s0,168(sp)
 8b0:	0a412483          	lw	s1,164(sp)
 8b4:	0a012903          	lw	s2,160(sp)
 8b8:	09c12983          	lw	s3,156(sp)
 8bc:	09812a03          	lw	s4,152(sp)
 8c0:	09412a83          	lw	s5,148(sp)
 8c4:	09012b03          	lw	s6,144(sp)
 8c8:	08c12b83          	lw	s7,140(sp)
 8cc:	08812c03          	lw	s8,136(sp)
 8d0:	08412c83          	lw	s9,132(sp)
 8d4:	08012d03          	lw	s10,128(sp)
 8d8:	07c12d83          	lw	s11,124(sp)
 8dc:	0b010113          	addi	sp,sp,176
 8e0:	00008067          	ret

Disassembly of section .text.benchmark_main:

000008e4 <benchmark_main>:
 8e4:	fe010113          	addi	sp,sp,-32
 8e8:	00112e23          	sw	ra,28(sp)
 8ec:	00812c23          	sw	s0,24(sp)
 8f0:	00912a23          	sw	s1,20(sp)
 8f4:	01212823          	sw	s2,16(sp)
 8f8:	01312623          	sw	s3,12(sp)
 8fc:	01412423          	sw	s4,8(sp)
 900:	01512223          	sw	s5,4(sp)
 904:	01612023          	sw	s6,0(sp)
 908:	000406b7          	lui	a3,0x40
 90c:	0c068413          	addi	s0,a3,192 # 400c0 <a>
 910:	00040637          	lui	a2,0x40
 914:	04060613          	addi	a2,a2,64 # 40040 <b>
 918:	0c068693          	addi	a3,a3,192
 91c:	00000713          	li	a4,0
 920:	00001837          	lui	a6,0x1
 924:	aa880813          	addi	a6,a6,-1368 # aa8 <pat_a>
 928:	00001537          	lui	a0,0x1
 92c:	a9850513          	addi	a0,a0,-1384 # a98 <pat_b>
 930:	04000893          	li	a7,64
 934:	00777793          	andi	a5,a4,7
 938:	00179793          	slli	a5,a5,0x1
 93c:	00f805b3          	add	a1,a6,a5
 940:	0005d583          	lhu	a1,0(a1)
 944:	00b69023          	sh	a1,0(a3)
 948:	00f507b3          	add	a5,a0,a5
 94c:	0007d783          	lhu	a5,0(a5)
 950:	00f61023          	sh	a5,0(a2)
 954:	00170713          	addi	a4,a4,1
 958:	00268693          	addi	a3,a3,2
 95c:	00260613          	addi	a2,a2,2
 960:	fd171ae3          	bne	a4,a7,934 <benchmark_main+0x50>
 964:	00300613          	li	a2,3
 968:	00040937          	lui	s2,0x40
 96c:	04090593          	addi	a1,s2,64 # 40040 <b>
 970:	000404b7          	lui	s1,0x40
 974:	0c048513          	addi	a0,s1,192 # 400c0 <a>
 978:	efcff0ef          	jal	74 <vec_mpy1>
 97c:	00040ab7          	lui	s5,0x40
 980:	000a8693          	mv	a3,s5
 984:	00300613          	li	a2,3
 988:	04090593          	addi	a1,s2,64
 98c:	0c048513          	addi	a0,s1,192
 990:	f50ff0ef          	jal	e0 <mac>
 994:	01051993          	slli	s3,a0,0x10
 998:	4109d993          	srai	s3,s3,0x10
 99c:	000407b7          	lui	a5,0x40
 9a0:	15379423          	sh	s3,328(a5) # 40148 <c>
 9a4:	000a8613          	mv	a2,s5
 9a8:	04090593          	addi	a1,s2,64
 9ac:	0c048513          	addi	a0,s1,192
 9b0:	fccff0ef          	jal	17c <fir>
 9b4:	000a8613          	mv	a2,s5
 9b8:	04090593          	addi	a1,s2,64
 9bc:	0c048513          	addi	a0,s1,192
 9c0:	871ff0ef          	jal	230 <fir_no_red_ld>
 9c4:	0000b6b7          	lui	a3,0xb
 9c8:	aaa68693          	addi	a3,a3,-1366 # aaaa <__rodata_end+0x9ff2>
 9cc:	01000613          	li	a2,16
 9d0:	04090593          	addi	a1,s2,64
 9d4:	0c048513          	addi	a0,s1,192
 9d8:	97dff0ef          	jal	354 <latsynth>
 9dc:	00050a13          	mv	s4,a0
 9e0:	00040b37          	lui	s6,0x40
 9e4:	14ab2223          	sw	a0,324(s6) # 40144 <d>
 9e8:	000a8693          	mv	a3,s5
 9ec:	00040637          	lui	a2,0x40
 9f0:	02060613          	addi	a2,a2,32 # 40020 <output+0x20>
 9f4:	04090593          	addi	a1,s2,64
 9f8:	0c048513          	addi	a0,s1,192
 9fc:	a35ff0ef          	jal	430 <iir1>
 a00:	00040ab7          	lui	s5,0x40
 a04:	154aa023          	sw	s4,320(s5) # 40140 <e>
 a08:	04090593          	addi	a1,s2,64
 a0c:	0c048513          	addi	a0,s1,192
 a10:	af9ff0ef          	jal	508 <jpegdct>
 a14:	00098513          	mv	a0,s3
 a18:	e00ff0ef          	jal	18 <putchar_uart>
 a1c:	144b2503          	lw	a0,324(s6)
 a20:	df8ff0ef          	jal	18 <putchar_uart>
 a24:	140aa503          	lw	a0,320(s5)
 a28:	df0ff0ef          	jal	18 <putchar_uart>
 a2c:	08040713          	addi	a4,s0,128
 a30:	00000513          	li	a0,0
 a34:	00041783          	lh	a5,0(s0)
 a38:	00f50533          	add	a0,a0,a5
 a3c:	00240413          	addi	s0,s0,2
 a40:	fee41ae3          	bne	s0,a4,a34 <benchmark_main+0x150>
 a44:	dd4ff0ef          	jal	18 <putchar_uart>
 a48:	000407b7          	lui	a5,0x40
 a4c:	00078793          	mv	a5,a5
 a50:	04078693          	addi	a3,a5,64 # 40040 <b>
 a54:	00000513          	li	a0,0
 a58:	0007a703          	lw	a4,0(a5)
 a5c:	00e50533          	add	a0,a0,a4
 a60:	00478793          	addi	a5,a5,4
 a64:	fef69ae3          	bne	a3,a5,a58 <benchmark_main+0x174>
 a68:	db0ff0ef          	jal	18 <putchar_uart>
 a6c:	00000513          	li	a0,0
 a70:	01c12083          	lw	ra,28(sp)
 a74:	01812403          	lw	s0,24(sp)
 a78:	01412483          	lw	s1,20(sp)
 a7c:	01012903          	lw	s2,16(sp)
 a80:	00c12983          	lw	s3,12(sp)
 a84:	00812a03          	lw	s4,8(sp)
 a88:	00412a83          	lw	s5,4(sp)
 a8c:	00012b03          	lw	s6,0(sp)
 a90:	02010113          	addi	sp,sp,32
 a94:	00008067          	ret
