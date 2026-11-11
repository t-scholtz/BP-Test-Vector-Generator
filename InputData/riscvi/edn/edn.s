
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/edn/edn.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00030237          	lui	tp,0x30
   8:	028000ef          	jal	30 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.getchar_uart:

00000018 <getchar_uart>:
  18:	400007b7          	lui	a5,0x40000
  1c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  20:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000024 <putchar_uart>:
  24:	400007b7          	lui	a5,0x40000
  28:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  2c:	00008067          	ret

Disassembly of section .text.main:

00000030 <main>:
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <c+0x1fea8>
  34:	00112623          	sw	ra,12(sp)
  38:	0b9000ef          	jal	8f0 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.__mulsi3:

0000004c <__mulsi3>:
  4c:	00050713          	mv	a4,a0
  50:	02000793          	li	a5,32
  54:	00000513          	li	a0,0
  58:	0140006f          	j	6c <__mulsi3+0x20>
  5c:	00171713          	slli	a4,a4,0x1
  60:	0015d593          	srli	a1,a1,0x1
  64:	fff78793          	addi	a5,a5,-1
  68:	00078a63          	beqz	a5,7c <__mulsi3+0x30>
  6c:	0015f693          	andi	a3,a1,1
  70:	fe0686e3          	beqz	a3,5c <__mulsi3+0x10>
  74:	00e50533          	add	a0,a0,a4
  78:	fe5ff06f          	j	5c <__mulsi3+0x10>
  7c:	00008067          	ret

Disassembly of section .text.vec_mpy1:

00000080 <vec_mpy1>:
  80:	fe010113          	addi	sp,sp,-32
  84:	00112e23          	sw	ra,28(sp)
  88:	00812c23          	sw	s0,24(sp)
  8c:	00912a23          	sw	s1,20(sp)
  90:	01212823          	sw	s2,16(sp)
  94:	01312623          	sw	s3,12(sp)
  98:	00060993          	mv	s3,a2
  9c:	00050413          	mv	s0,a0
  a0:	00058493          	mv	s1,a1
  a4:	02050913          	addi	s2,a0,32
  a8:	00098593          	mv	a1,s3
  ac:	00049503          	lh	a0,0(s1)
  b0:	f9dff0ef          	jal	4c <__mulsi3>
  b4:	40f55513          	srai	a0,a0,0xf
  b8:	00045783          	lhu	a5,0(s0)
  bc:	00f50533          	add	a0,a0,a5
  c0:	00a41023          	sh	a0,0(s0)
  c4:	00240413          	addi	s0,s0,2
  c8:	00248493          	addi	s1,s1,2
  cc:	fd241ee3          	bne	s0,s2,a8 <vec_mpy1+0x28>
  d0:	01c12083          	lw	ra,28(sp)
  d4:	01812403          	lw	s0,24(sp)
  d8:	01412483          	lw	s1,20(sp)
  dc:	01012903          	lw	s2,16(sp)
  e0:	00c12983          	lw	s3,12(sp)
  e4:	02010113          	addi	sp,sp,32
  e8:	00008067          	ret

Disassembly of section .text.mac:

000000ec <mac>:
  ec:	fe010113          	addi	sp,sp,-32
  f0:	00112e23          	sw	ra,28(sp)
  f4:	00812c23          	sw	s0,24(sp)
  f8:	00912a23          	sw	s1,20(sp)
  fc:	01212823          	sw	s2,16(sp)
 100:	01312623          	sw	s3,12(sp)
 104:	01412423          	sw	s4,8(sp)
 108:	01512223          	sw	s5,4(sp)
 10c:	01612023          	sw	s6,0(sp)
 110:	00060993          	mv	s3,a2
 114:	00068b13          	mv	s6,a3
 118:	0006aa03          	lw	s4,0(a3)
 11c:	00058413          	mv	s0,a1
 120:	00050913          	mv	s2,a0
 124:	02058a93          	addi	s5,a1,32
 128:	00041483          	lh	s1,0(s0)
 12c:	00048593          	mv	a1,s1
 130:	00091503          	lh	a0,0(s2)
 134:	f19ff0ef          	jal	4c <__mulsi3>
 138:	00aa0a33          	add	s4,s4,a0
 13c:	00048593          	mv	a1,s1
 140:	00048513          	mv	a0,s1
 144:	f09ff0ef          	jal	4c <__mulsi3>
 148:	00a989b3          	add	s3,s3,a0
 14c:	00240413          	addi	s0,s0,2
 150:	00290913          	addi	s2,s2,2
 154:	fd541ae3          	bne	s0,s5,128 <mac+0x3c>
 158:	014b2023          	sw	s4,0(s6)
 15c:	00098513          	mv	a0,s3
 160:	01c12083          	lw	ra,28(sp)
 164:	01812403          	lw	s0,24(sp)
 168:	01412483          	lw	s1,20(sp)
 16c:	01012903          	lw	s2,16(sp)
 170:	00c12983          	lw	s3,12(sp)
 174:	00812a03          	lw	s4,8(sp)
 178:	00412a83          	lw	s5,4(sp)
 17c:	00012b03          	lw	s6,0(sp)
 180:	02010113          	addi	sp,sp,32
 184:	00008067          	ret

Disassembly of section .text.fir:

00000188 <fir>:
 188:	fd010113          	addi	sp,sp,-48
 18c:	02112623          	sw	ra,44(sp)
 190:	02812423          	sw	s0,40(sp)
 194:	02912223          	sw	s1,36(sp)
 198:	03212023          	sw	s2,32(sp)
 19c:	01312e23          	sw	s3,28(sp)
 1a0:	01412c23          	sw	s4,24(sp)
 1a4:	01512a23          	sw	s5,20(sp)
 1a8:	01612823          	sw	s6,16(sp)
 1ac:	01712623          	sw	s7,12(sp)
 1b0:	01812423          	sw	s8,8(sp)
 1b4:	00058b93          	mv	s7,a1
 1b8:	00060a93          	mv	s5,a2
 1bc:	00050a13          	mv	s4,a0
 1c0:	00000b13          	li	s6,0
 1c4:	01058993          	addi	s3,a1,16
 1c8:	00800c13          	li	s8,8
 1cc:	000b8413          	mv	s0,s7
 1d0:	000a0493          	mv	s1,s4
 1d4:	00000913          	li	s2,0
 1d8:	00041583          	lh	a1,0(s0)
 1dc:	00049503          	lh	a0,0(s1)
 1e0:	e6dff0ef          	jal	4c <__mulsi3>
 1e4:	00a90933          	add	s2,s2,a0
 1e8:	00248493          	addi	s1,s1,2
 1ec:	00240413          	addi	s0,s0,2
 1f0:	ff3414e3          	bne	s0,s3,1d8 <fir+0x50>
 1f4:	40f95913          	srai	s2,s2,0xf
 1f8:	012aa023          	sw	s2,0(s5)
 1fc:	001b0b13          	addi	s6,s6,1
 200:	004a8a93          	addi	s5,s5,4
 204:	002a0a13          	addi	s4,s4,2
 208:	fd8b12e3          	bne	s6,s8,1cc <fir+0x44>
 20c:	02c12083          	lw	ra,44(sp)
 210:	02812403          	lw	s0,40(sp)
 214:	02412483          	lw	s1,36(sp)
 218:	02012903          	lw	s2,32(sp)
 21c:	01c12983          	lw	s3,28(sp)
 220:	01812a03          	lw	s4,24(sp)
 224:	01412a83          	lw	s5,20(sp)
 228:	01012b03          	lw	s6,16(sp)
 22c:	00c12b83          	lw	s7,12(sp)
 230:	00812c03          	lw	s8,8(sp)
 234:	03010113          	addi	sp,sp,48
 238:	00008067          	ret

Disassembly of section .text.fir_no_red_ld:

0000023c <fir_no_red_ld>:
 23c:	fc010113          	addi	sp,sp,-64
 240:	02112e23          	sw	ra,60(sp)
 244:	02812c23          	sw	s0,56(sp)
 248:	02912a23          	sw	s1,52(sp)
 24c:	03212823          	sw	s2,48(sp)
 250:	03312623          	sw	s3,44(sp)
 254:	03412423          	sw	s4,40(sp)
 258:	03512223          	sw	s5,36(sp)
 25c:	03612023          	sw	s6,32(sp)
 260:	01712e23          	sw	s7,28(sp)
 264:	01812c23          	sw	s8,24(sp)
 268:	01912a23          	sw	s9,20(sp)
 26c:	01a12823          	sw	s10,16(sp)
 270:	01b12623          	sw	s11,12(sp)
 274:	00058d93          	mv	s11,a1
 278:	00050c13          	mv	s8,a0
 27c:	00060b93          	mv	s7,a2
 280:	00000d13          	li	s10,0
 284:	01258c93          	addi	s9,a1,18
 288:	0280006f          	j	2b0 <fir_no_red_ld+0x74>
 28c:	40fad913          	srai	s2,s5,0xf
 290:	012ba023          	sw	s2,0(s7)
 294:	40f4d493          	srai	s1,s1,0xf
 298:	009ba223          	sw	s1,4(s7)
 29c:	002d0d13          	addi	s10,s10,2
 2a0:	004c0c13          	addi	s8,s8,4
 2a4:	008b8b93          	addi	s7,s7,8
 2a8:	01000793          	li	a5,16
 2ac:	06fd0c63          	beq	s10,a5,324 <fir_no_red_ld+0xe8>
 2b0:	000c1b03          	lh	s6,0(s8)
 2b4:	002d8413          	addi	s0,s11,2
 2b8:	000c0993          	mv	s3,s8
 2bc:	00000493          	li	s1,0
 2c0:	00000a93          	li	s5,0
 2c4:	ffe41a03          	lh	s4,-2(s0)
 2c8:	000a0593          	mv	a1,s4
 2cc:	000b0513          	mv	a0,s6
 2d0:	d7dff0ef          	jal	4c <__mulsi3>
 2d4:	01550ab3          	add	s5,a0,s5
 2d8:	00299903          	lh	s2,2(s3)
 2dc:	00090593          	mv	a1,s2
 2e0:	000a0513          	mv	a0,s4
 2e4:	d69ff0ef          	jal	4c <__mulsi3>
 2e8:	00950a33          	add	s4,a0,s1
 2ec:	00499b03          	lh	s6,4(s3)
 2f0:	00041483          	lh	s1,0(s0)
 2f4:	00048593          	mv	a1,s1
 2f8:	00090513          	mv	a0,s2
 2fc:	d51ff0ef          	jal	4c <__mulsi3>
 300:	01550ab3          	add	s5,a0,s5
 304:	00048593          	mv	a1,s1
 308:	000b0513          	mv	a0,s6
 30c:	d41ff0ef          	jal	4c <__mulsi3>
 310:	014504b3          	add	s1,a0,s4
 314:	00498993          	addi	s3,s3,4
 318:	00440413          	addi	s0,s0,4
 31c:	fb9414e3          	bne	s0,s9,2c4 <fir_no_red_ld+0x88>
 320:	f6dff06f          	j	28c <fir_no_red_ld+0x50>
 324:	03c12083          	lw	ra,60(sp)
 328:	03812403          	lw	s0,56(sp)
 32c:	03412483          	lw	s1,52(sp)
 330:	03012903          	lw	s2,48(sp)
 334:	02c12983          	lw	s3,44(sp)
 338:	02812a03          	lw	s4,40(sp)
 33c:	02412a83          	lw	s5,36(sp)
 340:	02012b03          	lw	s6,32(sp)
 344:	01c12b83          	lw	s7,28(sp)
 348:	01812c03          	lw	s8,24(sp)
 34c:	01412c83          	lw	s9,20(sp)
 350:	01012d03          	lw	s10,16(sp)
 354:	00c12d83          	lw	s11,12(sp)
 358:	04010113          	addi	sp,sp,64
 35c:	00008067          	ret

Disassembly of section .text.latsynth:

00000360 <latsynth>:
 360:	fe010113          	addi	sp,sp,-32
 364:	00112e23          	sw	ra,28(sp)
 368:	00812c23          	sw	s0,24(sp)
 36c:	00912a23          	sw	s1,20(sp)
 370:	01212823          	sw	s2,16(sp)
 374:	01312623          	sw	s3,12(sp)
 378:	01612023          	sw	s6,0(sp)
 37c:	00050b13          	mv	s6,a0
 380:	00058913          	mv	s2,a1
 384:	00060993          	mv	s3,a2
 388:	00068493          	mv	s1,a3
 38c:	00161413          	slli	s0,a2,0x1
 390:	ffe40413          	addi	s0,s0,-2
 394:	008507b3          	add	a5,a0,s0
 398:	00858733          	add	a4,a1,s0
 39c:	00071583          	lh	a1,0(a4)
 3a0:	00079503          	lh	a0,0(a5)
 3a4:	ca9ff0ef          	jal	4c <__mulsi3>
 3a8:	40a484b3          	sub	s1,s1,a0
 3ac:	00100793          	li	a5,1
 3b0:	0737d063          	bge	a5,s3,410 <latsynth+0xb0>
 3b4:	01412423          	sw	s4,8(sp)
 3b8:	01512223          	sw	s5,4(sp)
 3bc:	00240793          	addi	a5,s0,2
 3c0:	00fb0433          	add	s0,s6,a5
 3c4:	00f90933          	add	s2,s2,a5
 3c8:	002b0a93          	addi	s5,s6,2
 3cc:	ffc41983          	lh	s3,-4(s0)
 3d0:	ffc91a03          	lh	s4,-4(s2)
 3d4:	000a0593          	mv	a1,s4
 3d8:	00098513          	mv	a0,s3
 3dc:	c71ff0ef          	jal	4c <__mulsi3>
 3e0:	40a484b3          	sub	s1,s1,a0
 3e4:	000a0593          	mv	a1,s4
 3e8:	4104d513          	srai	a0,s1,0x10
 3ec:	c61ff0ef          	jal	4c <__mulsi3>
 3f0:	41055793          	srai	a5,a0,0x10
 3f4:	013787b3          	add	a5,a5,s3
 3f8:	fef41f23          	sh	a5,-2(s0)
 3fc:	ffe40413          	addi	s0,s0,-2
 400:	ffe90913          	addi	s2,s2,-2
 404:	fd5414e3          	bne	s0,s5,3cc <latsynth+0x6c>
 408:	00812a03          	lw	s4,8(sp)
 40c:	00412a83          	lw	s5,4(sp)
 410:	4104d793          	srai	a5,s1,0x10
 414:	00fb1023          	sh	a5,0(s6)
 418:	00048513          	mv	a0,s1
 41c:	01c12083          	lw	ra,28(sp)
 420:	01812403          	lw	s0,24(sp)
 424:	01412483          	lw	s1,20(sp)
 428:	01012903          	lw	s2,16(sp)
 42c:	00c12983          	lw	s3,12(sp)
 430:	00012b03          	lw	s6,0(sp)
 434:	02010113          	addi	sp,sp,32
 438:	00008067          	ret

Disassembly of section .text.iir1:

0000043c <iir1>:
 43c:	fd010113          	addi	sp,sp,-48
 440:	02112623          	sw	ra,44(sp)
 444:	02812423          	sw	s0,40(sp)
 448:	02912223          	sw	s1,36(sp)
 44c:	03212023          	sw	s2,32(sp)
 450:	01312e23          	sw	s3,28(sp)
 454:	01412c23          	sw	s4,24(sp)
 458:	01512a23          	sw	s5,20(sp)
 45c:	01612823          	sw	s6,16(sp)
 460:	01712623          	sw	s7,12(sp)
 464:	00050913          	mv	s2,a0
 468:	00060b13          	mv	s6,a2
 46c:	00068993          	mv	s3,a3
 470:	00059483          	lh	s1,0(a1)
 474:	02050a93          	addi	s5,a0,32
 478:	0009aa03          	lw	s4,0(s3)
 47c:	0049ab83          	lw	s7,4(s3)
 480:	000a0593          	mv	a1,s4
 484:	00491503          	lh	a0,4(s2)
 488:	bc5ff0ef          	jal	4c <__mulsi3>
 48c:	00050413          	mv	s0,a0
 490:	000b8593          	mv	a1,s7
 494:	00691503          	lh	a0,6(s2)
 498:	bb5ff0ef          	jal	4c <__mulsi3>
 49c:	00a40433          	add	s0,s0,a0
 4a0:	40f45413          	srai	s0,s0,0xf
 4a4:	00940433          	add	s0,s0,s1
 4a8:	000a0593          	mv	a1,s4
 4ac:	00091503          	lh	a0,0(s2)
 4b0:	b9dff0ef          	jal	4c <__mulsi3>
 4b4:	00050493          	mv	s1,a0
 4b8:	000b8593          	mv	a1,s7
 4bc:	00291503          	lh	a0,2(s2)
 4c0:	b8dff0ef          	jal	4c <__mulsi3>
 4c4:	00a484b3          	add	s1,s1,a0
 4c8:	40f4d493          	srai	s1,s1,0xf
 4cc:	008484b3          	add	s1,s1,s0
 4d0:	0149a223          	sw	s4,4(s3)
 4d4:	0089a023          	sw	s0,0(s3)
 4d8:	00890913          	addi	s2,s2,8
 4dc:	00898993          	addi	s3,s3,8
 4e0:	f92a9ce3          	bne	s5,s2,478 <iir1+0x3c>
 4e4:	009b2023          	sw	s1,0(s6)
 4e8:	02c12083          	lw	ra,44(sp)
 4ec:	02812403          	lw	s0,40(sp)
 4f0:	02412483          	lw	s1,36(sp)
 4f4:	02012903          	lw	s2,32(sp)
 4f8:	01c12983          	lw	s3,28(sp)
 4fc:	01812a03          	lw	s4,24(sp)
 500:	01412a83          	lw	s5,20(sp)
 504:	01012b03          	lw	s6,16(sp)
 508:	00c12b83          	lw	s7,12(sp)
 50c:	03010113          	addi	sp,sp,48
 510:	00008067          	ret

Disassembly of section .text.jpegdct:

00000514 <jpegdct>:
 514:	f5010113          	addi	sp,sp,-176
 518:	0a112623          	sw	ra,172(sp)
 51c:	0a812423          	sw	s0,168(sp)
 520:	0a912223          	sw	s1,164(sp)
 524:	0b212023          	sw	s2,160(sp)
 528:	09312e23          	sw	s3,156(sp)
 52c:	09412c23          	sw	s4,152(sp)
 530:	09512a23          	sw	s5,148(sp)
 534:	09612823          	sw	s6,144(sp)
 538:	09712623          	sw	s7,140(sp)
 53c:	09812423          	sw	s8,136(sp)
 540:	09912223          	sw	s9,132(sp)
 544:	09a12023          	sw	s10,128(sp)
 548:	07b12e23          	sw	s11,124(sp)
 54c:	00050413          	mv	s0,a0
 550:	00058a93          	mv	s5,a1
 554:	01000793          	li	a5,16
 558:	02f12023          	sw	a5,32(sp)
 55c:	00200d93          	li	s11,2
 560:	ff800e93          	li	t4,-8
 564:	ffc00e13          	li	t3,-4
 568:	ffe00b13          	li	s6,-2
 56c:	00400313          	li	t1,4
 570:	00d00d13          	li	s10,13
 574:	00800893          	li	a7,8
 578:	00012e23          	sw	zero,28(sp)
 57c:	08000b93          	li	s7,128
 580:	00e00993          	li	s3,14
 584:	000b8493          	mv	s1,s7
 588:	000d8c93          	mv	s9,s11
 58c:	000b0d93          	mv	s11,s6
 590:	2f40006f          	j	884 <jpegdct+0x370>
 594:	04012903          	lw	s2,64(sp)
 598:	04c12703          	lw	a4,76(sp)
 59c:	00e907b3          	add	a5,s2,a4
 5a0:	40e90933          	sub	s2,s2,a4
 5a4:	04412483          	lw	s1,68(sp)
 5a8:	04812703          	lw	a4,72(sp)
 5ac:	00e486b3          	add	a3,s1,a4
 5b0:	40e484b3          	sub	s1,s1,a4
 5b4:	00d78733          	add	a4,a5,a3
 5b8:	01c12603          	lw	a2,28(sp)
 5bc:	40c75733          	sra	a4,a4,a2
 5c0:	00eb9023          	sh	a4,0(s7)
 5c4:	02412703          	lw	a4,36(sp)
 5c8:	00eb8733          	add	a4,s7,a4
 5cc:	40d787b3          	sub	a5,a5,a3
 5d0:	40c7d7b3          	sra	a5,a5,a2
 5d4:	00f71023          	sh	a5,0(a4)
 5d8:	01248533          	add	a0,s1,s2
 5dc:	014a9583          	lh	a1,20(s5)
 5e0:	01051513          	slli	a0,a0,0x10
 5e4:	41055513          	srai	a0,a0,0x10
 5e8:	a65ff0ef          	jal	4c <__mulsi3>
 5ec:	01051413          	slli	s0,a0,0x10
 5f0:	01045413          	srli	s0,s0,0x10
 5f4:	02812783          	lw	a5,40(sp)
 5f8:	00fb89b3          	add	s3,s7,a5
 5fc:	00090593          	mv	a1,s2
 600:	012a9503          	lh	a0,18(s5)
 604:	a49ff0ef          	jal	4c <__mulsi3>
 608:	41a55533          	sra	a0,a0,s10
 60c:	00a40533          	add	a0,s0,a0
 610:	00a99023          	sh	a0,0(s3)
 614:	01ba0933          	add	s2,s4,s11
 618:	00048593          	mv	a1,s1
 61c:	016a9503          	lh	a0,22(s5)
 620:	a2dff0ef          	jal	4c <__mulsi3>
 624:	41a55533          	sra	a0,a0,s10
 628:	00a40433          	add	s0,s0,a0
 62c:	00891023          	sh	s0,0(s2)
 630:	05012483          	lw	s1,80(sp)
 634:	01049993          	slli	s3,s1,0x10
 638:	0109d993          	srli	s3,s3,0x10
 63c:	05c12403          	lw	s0,92(sp)
 640:	01041793          	slli	a5,s0,0x10
 644:	0107d793          	srli	a5,a5,0x10
 648:	00f12623          	sw	a5,12(sp)
 64c:	00f98533          	add	a0,s3,a5
 650:	004a9583          	lh	a1,4(s5)
 654:	01051513          	slli	a0,a0,0x10
 658:	41055513          	srai	a0,a0,0x10
 65c:	9f1ff0ef          	jal	4c <__mulsi3>
 660:	00a12a23          	sw	a0,20(sp)
 664:	04a12023          	sw	a0,64(sp)
 668:	05412b03          	lw	s6,84(sp)
 66c:	010b1913          	slli	s2,s6,0x10
 670:	01095913          	srli	s2,s2,0x10
 674:	05812c03          	lw	s8,88(sp)
 678:	010c1693          	slli	a3,s8,0x10
 67c:	0106d693          	srli	a3,a3,0x10
 680:	00d12823          	sw	a3,16(sp)
 684:	00d90533          	add	a0,s2,a3
 688:	000a9583          	lh	a1,0(s5)
 68c:	01051513          	slli	a0,a0,0x10
 690:	41055513          	srai	a0,a0,0x10
 694:	9b9ff0ef          	jal	4c <__mulsi3>
 698:	00a12c23          	sw	a0,24(sp)
 69c:	04a12223          	sw	a0,68(sp)
 6a0:	018484b3          	add	s1,s1,s8
 6a4:	01640433          	add	s0,s0,s6
 6a8:	00848533          	add	a0,s1,s0
 6ac:	010a9583          	lh	a1,16(s5)
 6b0:	01051513          	slli	a0,a0,0x10
 6b4:	41055513          	srai	a0,a0,0x10
 6b8:	995ff0ef          	jal	4c <__mulsi3>
 6bc:	00050b13          	mv	s6,a0
 6c0:	01049593          	slli	a1,s1,0x10
 6c4:	4105d593          	srai	a1,a1,0x10
 6c8:	002a9503          	lh	a0,2(s5)
 6cc:	981ff0ef          	jal	4c <__mulsi3>
 6d0:	016504b3          	add	s1,a0,s6
 6d4:	04912423          	sw	s1,72(sp)
 6d8:	01041593          	slli	a1,s0,0x10
 6dc:	4105d593          	srai	a1,a1,0x10
 6e0:	006a9503          	lh	a0,6(s5)
 6e4:	969ff0ef          	jal	4c <__mulsi3>
 6e8:	01650433          	add	s0,a0,s6
 6ec:	04812623          	sw	s0,76(sp)
 6f0:	01415b03          	lhu	s6,20(sp)
 6f4:	01049493          	slli	s1,s1,0x10
 6f8:	0104d493          	srli	s1,s1,0x10
 6fc:	008ad583          	lhu	a1,8(s5)
 700:	00098513          	mv	a0,s3
 704:	949ff0ef          	jal	4c <__mulsi3>
 708:	00ab07b3          	add	a5,s6,a0
 70c:	00f487b3          	add	a5,s1,a5
 710:	01079793          	slli	a5,a5,0x10
 714:	4107d793          	srai	a5,a5,0x10
 718:	41a7d7b3          	sra	a5,a5,s10
 71c:	00fa1023          	sh	a5,0(s4)
 720:	01815983          	lhu	s3,24(sp)
 724:	01041413          	slli	s0,s0,0x10
 728:	01045413          	srli	s0,s0,0x10
 72c:	02c12703          	lw	a4,44(sp)
 730:	00ea0c33          	add	s8,s4,a4
 734:	00cad583          	lhu	a1,12(s5)
 738:	00090513          	mv	a0,s2
 73c:	911ff0ef          	jal	4c <__mulsi3>
 740:	00a987b3          	add	a5,s3,a0
 744:	00f407b3          	add	a5,s0,a5
 748:	01079793          	slli	a5,a5,0x10
 74c:	4107d793          	srai	a5,a5,0x10
 750:	41a7d7b3          	sra	a5,a5,s10
 754:	00fc1023          	sh	a5,0(s8)
 758:	03012703          	lw	a4,48(sp)
 75c:	00ea0933          	add	s2,s4,a4
 760:	00aad583          	lhu	a1,10(s5)
 764:	01012503          	lw	a0,16(sp)
 768:	8e5ff0ef          	jal	4c <__mulsi3>
 76c:	00a989b3          	add	s3,s3,a0
 770:	013484b3          	add	s1,s1,s3
 774:	01049493          	slli	s1,s1,0x10
 778:	4104d493          	srai	s1,s1,0x10
 77c:	41a4d4b3          	sra	s1,s1,s10
 780:	00991023          	sh	s1,0(s2)
 784:	019b84b3          	add	s1,s7,s9
 788:	00ead583          	lhu	a1,14(s5)
 78c:	00c12503          	lw	a0,12(sp)
 790:	8bdff0ef          	jal	4c <__mulsi3>
 794:	00ab0b33          	add	s6,s6,a0
 798:	01640433          	add	s0,s0,s6
 79c:	01041413          	slli	s0,s0,0x10
 7a0:	41045413          	srai	s0,s0,0x10
 7a4:	41a45433          	sra	s0,s0,s10
 7a8:	00849023          	sh	s0,0(s1)
 7ac:	02012703          	lw	a4,32(sp)
 7b0:	00eb8bb3          	add	s7,s7,a4
 7b4:	00812783          	lw	a5,8(sp)
 7b8:	fff78793          	addi	a5,a5,-1
 7bc:	01079693          	slli	a3,a5,0x10
 7c0:	0106d693          	srli	a3,a3,0x10
 7c4:	00d12423          	sw	a3,8(sp)
 7c8:	00ea0a33          	add	s4,s4,a4
 7cc:	01079713          	slli	a4,a5,0x10
 7d0:	01075713          	srli	a4,a4,0x10
 7d4:	04070463          	beqz	a4,81c <jpegdct+0x308>
 7d8:	000b8593          	mv	a1,s7
 7dc:	04010693          	addi	a3,sp,64
 7e0:	00068713          	mv	a4,a3
 7e4:	000a0613          	mv	a2,s4
 7e8:	00059783          	lh	a5,0(a1)
 7ec:	00061503          	lh	a0,0(a2)
 7f0:	00a78833          	add	a6,a5,a0
 7f4:	0106a023          	sw	a6,0(a3)
 7f8:	40a787b3          	sub	a5,a5,a0
 7fc:	00f72e23          	sw	a5,28(a4)
 800:	019585b3          	add	a1,a1,s9
 804:	01b60633          	add	a2,a2,s11
 808:	00468693          	addi	a3,a3,4
 80c:	ffc70713          	addi	a4,a4,-4
 810:	03010793          	addi	a5,sp,48
 814:	fcf71ae3          	bne	a4,a5,7e8 <jpegdct+0x2d4>
 818:	d7dff06f          	j	594 <jpegdct+0x80>
 81c:	03412983          	lw	s3,52(sp)
 820:	03812483          	lw	s1,56(sp)
 824:	02412883          	lw	a7,36(sp)
 828:	02812303          	lw	t1,40(sp)
 82c:	02c12e03          	lw	t3,44(sp)
 830:	03012e83          	lw	t4,48(sp)
 834:	03c12403          	lw	s0,60(sp)
 838:	f8048793          	addi	a5,s1,-128
 83c:	00f40433          	add	s0,s0,a5
 840:	06298993          	addi	s3,s3,98
 844:	f9048493          	addi	s1,s1,-112
 848:	01c12783          	lw	a5,28(sp)
 84c:	00378793          	addi	a5,a5,3
 850:	00f12e23          	sw	a5,28(sp)
 854:	03888893          	addi	a7,a7,56
 858:	003d0d13          	addi	s10,s10,3
 85c:	01c30313          	addi	t1,t1,28
 860:	ff2d8d93          	addi	s11,s11,-14
 864:	fe4e0e13          	addi	t3,t3,-28
 868:	fc8e8e93          	addi	t4,t4,-56
 86c:	00ec8c93          	addi	s9,s9,14
 870:	02012783          	lw	a5,32(sp)
 874:	ff278793          	addi	a5,a5,-14
 878:	02f12023          	sw	a5,32(sp)
 87c:	0d200793          	li	a5,210
 880:	02f98a63          	beq	s3,a5,8b4 <jpegdct+0x3a0>
 884:	01340a33          	add	s4,s0,s3
 888:	00040b93          	mv	s7,s0
 88c:	00800793          	li	a5,8
 890:	00f12423          	sw	a5,8(sp)
 894:	03312a23          	sw	s3,52(sp)
 898:	02912c23          	sw	s1,56(sp)
 89c:	03112223          	sw	a7,36(sp)
 8a0:	02612423          	sw	t1,40(sp)
 8a4:	03c12623          	sw	t3,44(sp)
 8a8:	03d12823          	sw	t4,48(sp)
 8ac:	02812e23          	sw	s0,60(sp)
 8b0:	f29ff06f          	j	7d8 <jpegdct+0x2c4>
 8b4:	0ac12083          	lw	ra,172(sp)
 8b8:	0a812403          	lw	s0,168(sp)
 8bc:	0a412483          	lw	s1,164(sp)
 8c0:	0a012903          	lw	s2,160(sp)
 8c4:	09c12983          	lw	s3,156(sp)
 8c8:	09812a03          	lw	s4,152(sp)
 8cc:	09412a83          	lw	s5,148(sp)
 8d0:	09012b03          	lw	s6,144(sp)
 8d4:	08c12b83          	lw	s7,140(sp)
 8d8:	08812c03          	lw	s8,136(sp)
 8dc:	08412c83          	lw	s9,132(sp)
 8e0:	08012d03          	lw	s10,128(sp)
 8e4:	07c12d83          	lw	s11,124(sp)
 8e8:	0b010113          	addi	sp,sp,176
 8ec:	00008067          	ret

Disassembly of section .text.benchmark_main:

000008f0 <benchmark_main>:
 8f0:	fe010113          	addi	sp,sp,-32
 8f4:	00112e23          	sw	ra,28(sp)
 8f8:	00812c23          	sw	s0,24(sp)
 8fc:	00912a23          	sw	s1,20(sp)
 900:	01212823          	sw	s2,16(sp)
 904:	01312623          	sw	s3,12(sp)
 908:	01412423          	sw	s4,8(sp)
 90c:	01512223          	sw	s5,4(sp)
 910:	01612023          	sw	s6,0(sp)
 914:	f04ff0ef          	jal	18 <getchar_uart>
 918:	0ff57993          	zext.b	s3,a0
 91c:	efcff0ef          	jal	18 <getchar_uart>
 920:	0ff57913          	zext.b	s2,a0
 924:	ef4ff0ef          	jal	18 <getchar_uart>
 928:	0ff57493          	zext.b	s1,a0
 92c:	eecff0ef          	jal	18 <getchar_uart>
 930:	0ff57313          	zext.b	t1,a0
 934:	000406b7          	lui	a3,0x40
 938:	0c068413          	addi	s0,a3,192 # 400c0 <a>
 93c:	00040637          	lui	a2,0x40
 940:	04060613          	addi	a2,a2,64 # 40040 <b>
 944:	0c068693          	addi	a3,a3,192
 948:	00000713          	li	a4,0
 94c:	00001837          	lui	a6,0x1
 950:	aec80813          	addi	a6,a6,-1300 # aec <pat_a>
 954:	00001537          	lui	a0,0x1
 958:	adc50513          	addi	a0,a0,-1316 # adc <pat_b>
 95c:	04000893          	li	a7,64
 960:	00777793          	andi	a5,a4,7
 964:	00179793          	slli	a5,a5,0x1
 968:	00f805b3          	add	a1,a6,a5
 96c:	0005d583          	lhu	a1,0(a1)
 970:	00b69023          	sh	a1,0(a3)
 974:	00f507b3          	add	a5,a0,a5
 978:	0007d783          	lhu	a5,0(a5)
 97c:	00f61023          	sh	a5,0(a2)
 980:	00170713          	addi	a4,a4,1
 984:	00268693          	addi	a3,a3,2
 988:	00260613          	addi	a2,a2,2
 98c:	fd171ae3          	bne	a4,a7,960 <benchmark_main+0x70>
 990:	00040a37          	lui	s4,0x40
 994:	0c0a0793          	addi	a5,s4,192 # 400c0 <a>
 998:	01379023          	sh	s3,0(a5)
 99c:	01279123          	sh	s2,2(a5)
 9a0:	00040937          	lui	s2,0x40
 9a4:	04090793          	addi	a5,s2,64 # 40040 <b>
 9a8:	00979023          	sh	s1,0(a5)
 9ac:	00679123          	sh	t1,2(a5)
 9b0:	00300613          	li	a2,3
 9b4:	04090593          	addi	a1,s2,64
 9b8:	0c0a0513          	addi	a0,s4,192
 9bc:	ec4ff0ef          	jal	80 <vec_mpy1>
 9c0:	00040ab7          	lui	s5,0x40
 9c4:	000a8693          	mv	a3,s5
 9c8:	00300613          	li	a2,3
 9cc:	04090593          	addi	a1,s2,64
 9d0:	0c0a0513          	addi	a0,s4,192
 9d4:	f18ff0ef          	jal	ec <mac>
 9d8:	01051493          	slli	s1,a0,0x10
 9dc:	4104d493          	srai	s1,s1,0x10
 9e0:	000407b7          	lui	a5,0x40
 9e4:	14979423          	sh	s1,328(a5) # 40148 <c>
 9e8:	000a8613          	mv	a2,s5
 9ec:	04090593          	addi	a1,s2,64
 9f0:	0c0a0513          	addi	a0,s4,192
 9f4:	f94ff0ef          	jal	188 <fir>
 9f8:	000a8613          	mv	a2,s5
 9fc:	04090593          	addi	a1,s2,64
 a00:	0c0a0513          	addi	a0,s4,192
 a04:	839ff0ef          	jal	23c <fir_no_red_ld>
 a08:	0000b6b7          	lui	a3,0xb
 a0c:	aaa68693          	addi	a3,a3,-1366 # aaaa <__rodata_end+0x9fae>
 a10:	01000613          	li	a2,16
 a14:	04090593          	addi	a1,s2,64
 a18:	0c0a0513          	addi	a0,s4,192
 a1c:	945ff0ef          	jal	360 <latsynth>
 a20:	00050993          	mv	s3,a0
 a24:	00040b37          	lui	s6,0x40
 a28:	14ab2223          	sw	a0,324(s6) # 40144 <d>
 a2c:	000a8693          	mv	a3,s5
 a30:	00040637          	lui	a2,0x40
 a34:	02060613          	addi	a2,a2,32 # 40020 <output+0x20>
 a38:	04090593          	addi	a1,s2,64
 a3c:	0c0a0513          	addi	a0,s4,192
 a40:	9fdff0ef          	jal	43c <iir1>
 a44:	00040ab7          	lui	s5,0x40
 a48:	153aa023          	sw	s3,320(s5) # 40140 <e>
 a4c:	04090593          	addi	a1,s2,64
 a50:	0c0a0513          	addi	a0,s4,192
 a54:	ac1ff0ef          	jal	514 <jpegdct>
 a58:	00048513          	mv	a0,s1
 a5c:	dc8ff0ef          	jal	24 <putchar_uart>
 a60:	144b2503          	lw	a0,324(s6)
 a64:	dc0ff0ef          	jal	24 <putchar_uart>
 a68:	140aa503          	lw	a0,320(s5)
 a6c:	db8ff0ef          	jal	24 <putchar_uart>
 a70:	08040713          	addi	a4,s0,128
 a74:	00000513          	li	a0,0
 a78:	00041783          	lh	a5,0(s0)
 a7c:	00f50533          	add	a0,a0,a5
 a80:	00240413          	addi	s0,s0,2
 a84:	fee41ae3          	bne	s0,a4,a78 <benchmark_main+0x188>
 a88:	d9cff0ef          	jal	24 <putchar_uart>
 a8c:	000407b7          	lui	a5,0x40
 a90:	00078793          	mv	a5,a5
 a94:	04078693          	addi	a3,a5,64 # 40040 <b>
 a98:	00000513          	li	a0,0
 a9c:	0007a703          	lw	a4,0(a5)
 aa0:	00e50533          	add	a0,a0,a4
 aa4:	00478793          	addi	a5,a5,4
 aa8:	fef69ae3          	bne	a3,a5,a9c <benchmark_main+0x1ac>
 aac:	d78ff0ef          	jal	24 <putchar_uart>
 ab0:	00000513          	li	a0,0
 ab4:	01c12083          	lw	ra,28(sp)
 ab8:	01812403          	lw	s0,24(sp)
 abc:	01412483          	lw	s1,20(sp)
 ac0:	01012903          	lw	s2,16(sp)
 ac4:	00c12983          	lw	s3,12(sp)
 ac8:	00812a03          	lw	s4,8(sp)
 acc:	00412a83          	lw	s5,4(sp)
 ad0:	00012b03          	lw	s6,0(sp)
 ad4:	02010113          	addi	sp,sp,32
 ad8:	00008067          	ret
