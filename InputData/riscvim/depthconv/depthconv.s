Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	7a4000ef          	jal	7ac <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.DepthwiseConvPerChannel:

00000018 <DepthwiseConvPerChannel>:
  18:	f7010113          	addi	sp,sp,-144 # 5ff70 <__heap_start+0x1ff70>
  1c:	08912423          	sw	s1,136(sp)
  20:	09212223          	sw	s2,132(sp)
  24:	09312023          	sw	s3,128(sp)
  28:	07412e23          	sw	s4,124(sp)
  2c:	07512c23          	sw	s5,120(sp)
  30:	07612a23          	sw	s6,116(sp)
  34:	07712823          	sw	s7,112(sp)
  38:	07812623          	sw	s8,108(sp)
  3c:	07912423          	sw	s9,104(sp)
  40:	07a12223          	sw	s10,100(sp)
  44:	07b12023          	sw	s11,96(sp)
  48:	00050893          	mv	a7,a0
  4c:	00058d93          	mv	s11,a1
  50:	00060d13          	mv	s10,a2
  54:	00068b93          	mv	s7,a3
  58:	00070b13          	mv	s6,a4
  5c:	00078c13          	mv	s8,a5
  60:	03012223          	sw	a6,36(sp)
  64:	09412a83          	lw	s5,148(sp)
  68:	00a51283          	lh	t0,10(a0)
  6c:	00c51f03          	lh	t5,12(a0)
  70:	00e51503          	lh	a0,14(a0)
  74:	01089903          	lh	s2,16(a7)
  78:	00289e83          	lh	t4,2(a7)
  7c:	00489683          	lh	a3,4(a7)
  80:	01289603          	lh	a2,18(a7)
  84:	0148aa03          	lw	s4,20(a7)
  88:	01c8a783          	lw	a5,28(a7)
  8c:	00f12c23          	sw	a5,24(sp)
  90:	0288a783          	lw	a5,40(a7)
  94:	00f12e23          	sw	a5,28(sp)
  98:	02c8a783          	lw	a5,44(a7)
  9c:	02f12023          	sw	a5,32(sp)
  a0:	000ba703          	lw	a4,0(s7)
  a4:	000aa783          	lw	a5,0(s5)
  a8:	00f75463          	bge	a4,a5,b0 <DepthwiseConvPerChannel+0x98>
  ac:	00070793          	mv	a5,a4
  b0:	004bac83          	lw	s9,4(s7)
  b4:	008ba883          	lw	a7,8(s7)
  b8:	00cbae03          	lw	t3,12(s7)
  bc:	004c2483          	lw	s1,4(s8)
  c0:	008c2583          	lw	a1,8(s8)
  c4:	004aa703          	lw	a4,4(s5)
  c8:	008aa303          	lw	t1,8(s5)
  cc:	00000993          	li	s3,0
  d0:	38f05663          	blez	a5,45c <DepthwiseConvPerChannel+0x444>
  d4:	00028393          	mv	t2,t0
  d8:	000f0293          	mv	t0,t5
  dc:	000e8f13          	mv	t5,t4
  e0:	000b0e93          	mv	t4,s6
  e4:	00098b13          	mv	s6,s3
  e8:	09512a23          	sw	s5,148(sp)
  ec:	00090a93          	mv	s5,s2
  f0:	000a0913          	mv	s2,s4
  f4:	00048a13          	mv	s4,s1
  f8:	09412483          	lw	s1,148(sp)
  fc:	3400006f          	j	43c <DepthwiseConvPerChannel+0x424>
 100:	00170713          	addi	a4,a4,1
 104:	00a787b3          	add	a5,a5,a0
 108:	06e58463          	beq	a1,a4,170 <DepthwiseConvPerChannel+0x158>
 10c:	00f6e333          	or	t1,a3,a5
 110:	fe0348e3          	bltz	t1,100 <DepthwiseConvPerChannel+0xe8>
 114:	ff17d6e3          	bge	a5,a7,100 <DepthwiseConvPerChannel+0xe8>
 118:	ff93d4e3          	bge	t2,s9,100 <DepthwiseConvPerChannel+0xe8>
 11c:	004ba303          	lw	t1,4(s7)
 120:	026b0333          	mul	t1,s6,t1
 124:	00730333          	add	t1,t1,t2
 128:	008ba603          	lw	a2,8(s7)
 12c:	02c30333          	mul	t1,t1,a2
 130:	00f30333          	add	t1,t1,a5
 134:	00cbaa03          	lw	s4,12(s7)
 138:	03430333          	mul	t1,t1,s4
 13c:	00628333          	add	t1,t0,t1
 140:	00030a03          	lb	s4,0(t1)
 144:	01aa0a33          	add	s4,s4,s10
 148:	008c2303          	lw	t1,8(s8)
 14c:	026f0333          	mul	t1,t5,t1
 150:	00e30333          	add	t1,t1,a4
 154:	00cc2603          	lw	a2,12(s8)
 158:	02c30333          	mul	t1,t1,a2
 15c:	00648333          	add	t1,s1,t1
 160:	00030303          	lb	t1,0(t1)
 164:	026a0a33          	mul	s4,s4,t1
 168:	01440433          	add	s0,s0,s4
 16c:	f95ff06f          	j	100 <DepthwiseConvPerChannel+0xe8>
 170:	00012603          	lw	a2,0(sp)
 174:	001f0f13          	addi	t5,t5,1
 178:	015686b3          	add	a3,a3,s5
 17c:	00412783          	lw	a5,4(sp)
 180:	02ff0263          	beq	t5,a5,1a4 <DepthwiseConvPerChannel+0x18c>
 184:	00068393          	mv	t2,a3
 188:	00098793          	mv	a5,s3
 18c:	00000713          	li	a4,0
 190:	feb052e3          	blez	a1,174 <DepthwiseConvPerChannel+0x15c>
 194:	00c12023          	sw	a2,0(sp)
 198:	f75ff06f          	j	10c <DepthwiseConvPerChannel+0xf4>
 19c:	00000413          	li	s0,0
 1a0:	0100006f          	j	1b0 <DepthwiseConvPerChannel+0x198>
 1a4:	00812783          	lw	a5,8(sp)
 1a8:	000e0313          	mv	t1,t3
 1ac:	000d8393          	mv	t2,s11
 1b0:	000e8a63          	beqz	t4,1c4 <DepthwiseConvPerChannel+0x1ac>
 1b4:	00281713          	slli	a4,a6,0x2
 1b8:	00ee8733          	add	a4,t4,a4
 1bc:	00072703          	lw	a4,0(a4)
 1c0:	00e40433          	add	s0,s0,a4
 1c4:	00032d83          	lw	s11,0(t1)
 1c8:	01e00713          	li	a4,30
 1cc:	41b70f33          	sub	t5,a4,s11
 1d0:	fe0f0713          	addi	a4,t5,-32
 1d4:	0e074c63          	bltz	a4,2cc <DepthwiseConvPerChannel+0x2b4>
 1d8:	00100693          	li	a3,1
 1dc:	00e69733          	sll	a4,a3,a4
 1e0:	00000f13          	li	t5,0
 1e4:	0003ae03          	lw	t3,0(t2)
 1e8:	41fe5693          	srai	a3,t3,0x1f
 1ec:	41f45493          	srai	s1,s0,0x1f
 1f0:	028686b3          	mul	a3,a3,s0
 1f4:	03c484b3          	mul	s1,s1,t3
 1f8:	009684b3          	add	s1,a3,s1
 1fc:	028e06b3          	mul	a3,t3,s0
 200:	028e3e33          	mulhu	t3,t3,s0
 204:	01c48e33          	add	t3,s1,t3
 208:	00df06b3          	add	a3,t5,a3
 20c:	01e6bf33          	sltu	t5,a3,t5
 210:	01c70733          	add	a4,a4,t3
 214:	00ef0733          	add	a4,t5,a4
 218:	01f00e13          	li	t3,31
 21c:	41be0db3          	sub	s11,t3,s11
 220:	fe0d8e13          	addi	t3,s11,-32
 224:	0a0e4c63          	bltz	t3,2dc <DepthwiseConvPerChannel+0x2c4>
 228:	41c756b3          	sra	a3,a4,t3
 22c:	01812703          	lw	a4,24(sp)
 230:	00d70733          	add	a4,a4,a3
 234:	01c12e03          	lw	t3,28(sp)
 238:	000e0693          	mv	a3,t3
 23c:	00ee5463          	bge	t3,a4,244 <DepthwiseConvPerChannel+0x22c>
 240:	00070693          	mv	a3,a4
 244:	00492703          	lw	a4,4(s2)
 248:	02eb0733          	mul	a4,s6,a4
 24c:	00c12e03          	lw	t3,12(sp)
 250:	01c70733          	add	a4,a4,t3
 254:	00892e03          	lw	t3,8(s2)
 258:	03c70733          	mul	a4,a4,t3
 25c:	01012e03          	lw	t3,16(sp)
 260:	01c70733          	add	a4,a4,t3
 264:	00c92e03          	lw	t3,12(s2)
 268:	03c70e33          	mul	t3,a4,t3
 26c:	09812703          	lw	a4,152(sp)
 270:	00f707b3          	add	a5,a4,a5
 274:	01c787b3          	add	a5,a5,t3
 278:	02012e03          	lw	t3,32(sp)
 27c:	000e0713          	mv	a4,t3
 280:	01c6d463          	bge	a3,t3,288 <DepthwiseConvPerChannel+0x270>
 284:	00068713          	mv	a4,a3
 288:	00e78023          	sb	a4,0(a5)
 28c:	00438393          	addi	t2,t2,4
 290:	00430313          	addi	t1,t1,4
 294:	00180813          	addi	a6,a6,1
 298:	06c80063          	beq	a6,a2,2f8 <DepthwiseConvPerChannel+0x2e0>
 29c:	00080793          	mv	a5,a6
 2a0:	00412703          	lw	a4,4(sp)
 2a4:	eee05ce3          	blez	a4,19c <DepthwiseConvPerChannel+0x184>
 2a8:	01412683          	lw	a3,20(sp)
 2ac:	00000f13          	li	t5,0
 2b0:	00000413          	li	s0,0
 2b4:	02412703          	lw	a4,36(sp)
 2b8:	010704b3          	add	s1,a4,a6
 2bc:	01012423          	sw	a6,8(sp)
 2c0:	00030e13          	mv	t3,t1
 2c4:	00038d93          	mv	s11,t2
 2c8:	ebdff06f          	j	184 <DepthwiseConvPerChannel+0x16c>
 2cc:	00000713          	li	a4,0
 2d0:	00100693          	li	a3,1
 2d4:	01e69f33          	sll	t5,a3,t5
 2d8:	f0dff06f          	j	1e4 <DepthwiseConvPerChannel+0x1cc>
 2dc:	00171713          	slli	a4,a4,0x1
 2e0:	01f00e13          	li	t3,31
 2e4:	41be0e33          	sub	t3,t3,s11
 2e8:	01c71733          	sll	a4,a4,t3
 2ec:	01b6d6b3          	srl	a3,a3,s11
 2f0:	00d766b3          	or	a3,a4,a3
 2f4:	f39ff06f          	j	22c <DepthwiseConvPerChannel+0x214>
 2f8:	04412683          	lw	a3,68(sp)
 2fc:	04812403          	lw	s0,72(sp)
 300:	04c12703          	lw	a4,76(sp)
 304:	00412a03          	lw	s4,4(sp)
 308:	05012f03          	lw	t5,80(sp)
 30c:	05412d83          	lw	s11,84(sp)
 310:	05812e03          	lw	t3,88(sp)
 314:	05c12e83          	lw	t4,92(sp)
 318:	00170713          	addi	a4,a4,1
 31c:	00df0f33          	add	t5,t5,a3
 320:	04e40463          	beq	s0,a4,368 <DepthwiseConvPerChannel+0x350>
 324:	fed05ae3          	blez	a3,318 <DepthwiseConvPerChannel+0x300>
 328:	002f1313          	slli	t1,t5,0x2
 32c:	006d83b3          	add	t2,s11,t1
 330:	006e0333          	add	t1,t3,t1
 334:	000f0813          	mv	a6,t5
 338:	00ee82b3          	add	t0,t4,a4
 33c:	01e68633          	add	a2,a3,t5
 340:	04d12223          	sw	a3,68(sp)
 344:	04812423          	sw	s0,72(sp)
 348:	04e12623          	sw	a4,76(sp)
 34c:	01412223          	sw	s4,4(sp)
 350:	05e12823          	sw	t5,80(sp)
 354:	05b12a23          	sw	s11,84(sp)
 358:	05c12c23          	sw	t3,88(sp)
 35c:	05d12e23          	sw	t4,92(sp)
 360:	09012e83          	lw	t4,144(sp)
 364:	f39ff06f          	j	29c <DepthwiseConvPerChannel+0x284>
 368:	03c12383          	lw	t2,60(sp)
 36c:	00068713          	mv	a4,a3
 370:	04012303          	lw	t1,64(sp)
 374:	000e0693          	mv	a3,t3
 378:	00040e13          	mv	t3,s0
 37c:	01012783          	lw	a5,16(sp)
 380:	00178793          	addi	a5,a5,1
 384:	00f12823          	sw	a5,16(sp)
 388:	007989b3          	add	s3,s3,t2
 38c:	02678663          	beq	a5,t1,3b8 <DepthwiseConvPerChannel+0x3a0>
 390:	ffc056e3          	blez	t3,37c <DepthwiseConvPerChannel+0x364>
 394:	00000f13          	li	t5,0
 398:	00000493          	li	s1,0
 39c:	02712e23          	sw	t2,60(sp)
 3a0:	000e0413          	mv	s0,t3
 3a4:	04612023          	sw	t1,64(sp)
 3a8:	00068e13          	mv	t3,a3
 3ac:	00070693          	mv	a3,a4
 3b0:	00048713          	mv	a4,s1
 3b4:	f71ff06f          	j	324 <DepthwiseConvPerChannel+0x30c>
 3b8:	02c12283          	lw	t0,44(sp)
 3bc:	03012f03          	lw	t5,48(sp)
 3c0:	00070613          	mv	a2,a4
 3c4:	000d0993          	mv	s3,s10
 3c8:	03412783          	lw	a5,52(sp)
 3cc:	03812703          	lw	a4,56(sp)
 3d0:	00068d13          	mv	s10,a3
 3d4:	08c12403          	lw	s0,140(sp)
 3d8:	00c12683          	lw	a3,12(sp)
 3dc:	00168693          	addi	a3,a3,1
 3e0:	00d12623          	sw	a3,12(sp)
 3e4:	01412803          	lw	a6,20(sp)
 3e8:	00580833          	add	a6,a6,t0
 3ec:	01012a23          	sw	a6,20(sp)
 3f0:	02e68c63          	beq	a3,a4,428 <DepthwiseConvPerChannel+0x410>
 3f4:	fe6052e3          	blez	t1,3d8 <DepthwiseConvPerChannel+0x3c0>
 3f8:	08812623          	sw	s0,140(sp)
 3fc:	41e00433          	neg	s0,t5
 400:	00012823          	sw	zero,16(sp)
 404:	02512623          	sw	t0,44(sp)
 408:	03e12823          	sw	t5,48(sp)
 40c:	02f12a23          	sw	a5,52(sp)
 410:	02e12c23          	sw	a4,56(sp)
 414:	00060713          	mv	a4,a2
 418:	000d0693          	mv	a3,s10
 41c:	00098d13          	mv	s10,s3
 420:	00040993          	mv	s3,s0
 424:	f6dff06f          	j	390 <DepthwiseConvPerChannel+0x378>
 428:	02812683          	lw	a3,40(sp)
 42c:	00090493          	mv	s1,s2
 430:	00098913          	mv	s2,s3
 434:	001b0b13          	addi	s6,s6,1
 438:	03678263          	beq	a5,s6,45c <DepthwiseConvPerChannel+0x444>
 43c:	fee05ce3          	blez	a4,434 <DepthwiseConvPerChannel+0x41c>
 440:	40d00833          	neg	a6,a3
 444:	01012a23          	sw	a6,20(sp)
 448:	00012623          	sw	zero,12(sp)
 44c:	02d12423          	sw	a3,40(sp)
 450:	00090993          	mv	s3,s2
 454:	00048913          	mv	s2,s1
 458:	f9dff06f          	j	3f4 <DepthwiseConvPerChannel+0x3dc>
 45c:	08812483          	lw	s1,136(sp)
 460:	08412903          	lw	s2,132(sp)
 464:	08012983          	lw	s3,128(sp)
 468:	07c12a03          	lw	s4,124(sp)
 46c:	07812a83          	lw	s5,120(sp)
 470:	07412b03          	lw	s6,116(sp)
 474:	07012b83          	lw	s7,112(sp)
 478:	06c12c03          	lw	s8,108(sp)
 47c:	06812c83          	lw	s9,104(sp)
 480:	06412d03          	lw	s10,100(sp)
 484:	06012d83          	lw	s11,96(sp)
 488:	09010113          	addi	sp,sp,144
 48c:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000490 <benchmark_main>:
 490:	c7010113          	addi	sp,sp,-912
 494:	38112623          	sw	ra,908(sp)
 498:	38812423          	sw	s0,904(sp)
 49c:	38912223          	sw	s1,900(sp)
 4a0:	04000613          	li	a2,64
 4a4:	00000593          	li	a1,0
 4a8:	34010513          	addi	a0,sp,832
 4ac:	328000ef          	jal	7d4 <memset>
 4b0:	00100793          	li	a5,1
 4b4:	34f11523          	sh	a5,842(sp)
 4b8:	34f11623          	sh	a5,844(sp)
 4bc:	34f11723          	sh	a5,846(sp)
 4c0:	34f11823          	sh	a5,848(sp)
 4c4:	34f11923          	sh	a5,850(sp)
 4c8:	08000793          	li	a5,128
 4cc:	34f12a23          	sw	a5,852(sp)
 4d0:	f8000793          	li	a5,-128
 4d4:	36f12423          	sw	a5,872(sp)
 4d8:	07f00793          	li	a5,127
 4dc:	36f12623          	sw	a5,876(sp)
 4e0:	7f000793          	li	a5,2032
 4e4:	2c010713          	addi	a4,sp,704
 4e8:	08078813          	addi	a6,a5,128
 4ec:	0007a503          	lw	a0,0(a5)
 4f0:	0047a583          	lw	a1,4(a5)
 4f4:	0087a603          	lw	a2,8(a5)
 4f8:	00c7a683          	lw	a3,12(a5)
 4fc:	00a72023          	sw	a0,0(a4)
 500:	00b72223          	sw	a1,4(a4)
 504:	00c72423          	sw	a2,8(a4)
 508:	00d72623          	sw	a3,12(a4)
 50c:	01078793          	addi	a5,a5,16
 510:	01070713          	addi	a4,a4,16
 514:	fd079ce3          	bne	a5,a6,4ec <benchmark_main+0x5c>
 518:	7f000693          	li	a3,2032
 51c:	08068793          	addi	a5,a3,128
 520:	24010713          	addi	a4,sp,576
 524:	10068693          	addi	a3,a3,256
 528:	0007a803          	lw	a6,0(a5)
 52c:	0047a503          	lw	a0,4(a5)
 530:	0087a583          	lw	a1,8(a5)
 534:	00c7a603          	lw	a2,12(a5)
 538:	01072023          	sw	a6,0(a4)
 53c:	00a72223          	sw	a0,4(a4)
 540:	00b72423          	sw	a1,8(a4)
 544:	00c72623          	sw	a2,12(a4)
 548:	01078793          	addi	a5,a5,16
 54c:	01070713          	addi	a4,a4,16
 550:	fcd79ce3          	bne	a5,a3,528 <benchmark_main+0x98>
 554:	7f000793          	li	a5,2032
 558:	1007a883          	lw	a7,256(a5)
 55c:	1047a803          	lw	a6,260(a5)
 560:	1087a503          	lw	a0,264(a5)
 564:	10c7a583          	lw	a1,268(a5)
 568:	1107a603          	lw	a2,272(a5)
 56c:	1147a683          	lw	a3,276(a5)
 570:	1187a703          	lw	a4,280(a5)
 574:	23112223          	sw	a7,548(sp)
 578:	23012423          	sw	a6,552(sp)
 57c:	22a12623          	sw	a0,556(sp)
 580:	22b12823          	sw	a1,560(sp)
 584:	22c12a23          	sw	a2,564(sp)
 588:	22d12c23          	sw	a3,568(sp)
 58c:	22e12e23          	sw	a4,572(sp)
 590:	11c7a883          	lw	a7,284(a5)
 594:	1207a803          	lw	a6,288(a5)
 598:	1247a503          	lw	a0,292(a5)
 59c:	1287a583          	lw	a1,296(a5)
 5a0:	12c7a603          	lw	a2,300(a5)
 5a4:	1307a683          	lw	a3,304(a5)
 5a8:	1347a703          	lw	a4,308(a5)
 5ac:	21112423          	sw	a7,520(sp)
 5b0:	21012623          	sw	a6,524(sp)
 5b4:	20a12823          	sw	a0,528(sp)
 5b8:	20b12a23          	sw	a1,532(sp)
 5bc:	20c12c23          	sw	a2,536(sp)
 5c0:	20d12e23          	sw	a3,540(sp)
 5c4:	22e12023          	sw	a4,544(sp)
 5c8:	1387a883          	lw	a7,312(a5)
 5cc:	13c7a803          	lw	a6,316(a5)
 5d0:	1407a503          	lw	a0,320(a5)
 5d4:	1447a583          	lw	a1,324(a5)
 5d8:	1487a603          	lw	a2,328(a5)
 5dc:	14c7a683          	lw	a3,332(a5)
 5e0:	1507a703          	lw	a4,336(a5)
 5e4:	1f112623          	sw	a7,492(sp)
 5e8:	1f012823          	sw	a6,496(sp)
 5ec:	1ea12a23          	sw	a0,500(sp)
 5f0:	1eb12c23          	sw	a1,504(sp)
 5f4:	1ec12e23          	sw	a2,508(sp)
 5f8:	20d12023          	sw	a3,512(sp)
 5fc:	20e12223          	sw	a4,516(sp)
 600:	1547a883          	lw	a7,340(a5)
 604:	1587a803          	lw	a6,344(a5)
 608:	15c7a503          	lw	a0,348(a5)
 60c:	1607a583          	lw	a1,352(a5)
 610:	1647a603          	lw	a2,356(a5)
 614:	1687a683          	lw	a3,360(a5)
 618:	16c7a703          	lw	a4,364(a5)
 61c:	1d112823          	sw	a7,464(sp)
 620:	1d012a23          	sw	a6,468(sp)
 624:	1ca12c23          	sw	a0,472(sp)
 628:	1cb12e23          	sw	a1,476(sp)
 62c:	1ec12023          	sw	a2,480(sp)
 630:	1ed12223          	sw	a3,484(sp)
 634:	1ee12423          	sw	a4,488(sp)
 638:	17078713          	addi	a4,a5,368
 63c:	15010693          	addi	a3,sp,336
 640:	1f078793          	addi	a5,a5,496
 644:	00072803          	lw	a6,0(a4)
 648:	00472503          	lw	a0,4(a4)
 64c:	00872583          	lw	a1,8(a4)
 650:	00c72603          	lw	a2,12(a4)
 654:	0106a023          	sw	a6,0(a3)
 658:	00a6a223          	sw	a0,4(a3)
 65c:	00b6a423          	sw	a1,8(a3)
 660:	00c6a623          	sw	a2,12(a3)
 664:	01070713          	addi	a4,a4,16
 668:	01068693          	addi	a3,a3,16
 66c:	fcf71ce3          	bne	a4,a5,644 <benchmark_main+0x1b4>
 670:	000017b7          	lui	a5,0x1
 674:	9e078793          	addi	a5,a5,-1568 # 9e0 <__rodata_start+0x1f0>
 678:	0d010713          	addi	a4,sp,208
 67c:	08078813          	addi	a6,a5,128
 680:	0007a503          	lw	a0,0(a5)
 684:	0047a583          	lw	a1,4(a5)
 688:	0087a603          	lw	a2,8(a5)
 68c:	00c7a683          	lw	a3,12(a5)
 690:	00a72023          	sw	a0,0(a4)
 694:	00b72223          	sw	a1,4(a4)
 698:	00c72423          	sw	a2,8(a4)
 69c:	00d72623          	sw	a3,12(a4)
 6a0:	01078793          	addi	a5,a5,16
 6a4:	01070713          	addi	a4,a4,16
 6a8:	fd079ce3          	bne	a5,a6,680 <benchmark_main+0x1f0>
 6ac:	05010493          	addi	s1,sp,80
 6b0:	08000613          	li	a2,128
 6b4:	00000593          	li	a1,0
 6b8:	00048513          	mv	a0,s1
 6bc:	118000ef          	jal	7d4 <memset>
 6c0:	02012823          	sw	zero,48(sp)
 6c4:	02012a23          	sw	zero,52(sp)
 6c8:	02012c23          	sw	zero,56(sp)
 6cc:	02012e23          	sw	zero,60(sp)
 6d0:	04012023          	sw	zero,64(sp)
 6d4:	04012223          	sw	zero,68(sp)
 6d8:	04012423          	sw	zero,72(sp)
 6dc:	04012623          	sw	zero,76(sp)
 6e0:	000017b7          	lui	a5,0x1
 6e4:	a6478793          	addi	a5,a5,-1436 # a64 <__rodata_start+0x274>
 6e8:	0007a883          	lw	a7,0(a5)
 6ec:	0047a803          	lw	a6,4(a5)
 6f0:	0087a503          	lw	a0,8(a5)
 6f4:	00c7a583          	lw	a1,12(a5)
 6f8:	0107a603          	lw	a2,16(a5)
 6fc:	0147a683          	lw	a3,20(a5)
 700:	0187a703          	lw	a4,24(a5)
 704:	01c7a783          	lw	a5,28(a5)
 708:	01112823          	sw	a7,16(sp)
 70c:	01012a23          	sw	a6,20(sp)
 710:	00a12c23          	sw	a0,24(sp)
 714:	00b12e23          	sw	a1,28(sp)
 718:	02c12023          	sw	a2,32(sp)
 71c:	02d12223          	sw	a3,36(sp)
 720:	02e12423          	sw	a4,40(sp)
 724:	02f12623          	sw	a5,44(sp)
 728:	03010413          	addi	s0,sp,48
 72c:	00812423          	sw	s0,8(sp)
 730:	1d010793          	addi	a5,sp,464
 734:	00f12223          	sw	a5,4(sp)
 738:	00912023          	sw	s1,0(sp)
 73c:	1ec10893          	addi	a7,sp,492
 740:	0d010813          	addi	a6,sp,208
 744:	20810793          	addi	a5,sp,520
 748:	15010713          	addi	a4,sp,336
 74c:	22410693          	addi	a3,sp,548
 750:	24010613          	addi	a2,sp,576
 754:	2c010593          	addi	a1,sp,704
 758:	34010513          	addi	a0,sp,832
 75c:	8bdff0ef          	jal	18 <DepthwiseConvPerChannel>
 760:	01010793          	addi	a5,sp,16
 764:	00040713          	mv	a4,s0
 768:	00040593          	mv	a1,s0
 76c:	00078603          	lb	a2,0(a5)
 770:	00070683          	lb	a3,0(a4)
 774:	00d61e63          	bne	a2,a3,790 <benchmark_main+0x300>
 778:	00178793          	addi	a5,a5,1
 77c:	00170713          	addi	a4,a4,1
 780:	feb796e3          	bne	a5,a1,76c <benchmark_main+0x2dc>
 784:	00100513          	li	a0,1
 788:	040000ef          	jal	7c8 <putchar_uart>
 78c:	00c0006f          	j	798 <benchmark_main+0x308>
 790:	00000513          	li	a0,0
 794:	034000ef          	jal	7c8 <putchar_uart>
 798:	38c12083          	lw	ra,908(sp)
 79c:	38812403          	lw	s0,904(sp)
 7a0:	38412483          	lw	s1,900(sp)
 7a4:	39010113          	addi	sp,sp,912
 7a8:	00008067          	ret

Disassembly of section .text.main:

000007ac <main>:
 7ac:	ff010113          	addi	sp,sp,-16
 7b0:	00112623          	sw	ra,12(sp)
 7b4:	cddff0ef          	jal	490 <benchmark_main>
 7b8:	00000513          	li	a0,0
 7bc:	00c12083          	lw	ra,12(sp)
 7c0:	01010113          	addi	sp,sp,16
 7c4:	00008067          	ret

Disassembly of section .text.putchar_uart:

000007c8 <putchar_uart>:
 7c8:	400007b7          	lui	a5,0x40000
 7cc:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 7d0:	00008067          	ret

Disassembly of section .text.memset:

000007d4 <memset>:
 7d4:	00050313          	mv	t1,a0
 7d8:	00060a63          	beqz	a2,7ec <memset+0x18>
 7dc:	00b30023          	sb	a1,0(t1)
 7e0:	fff60613          	addi	a2,a2,-1
 7e4:	00130313          	addi	t1,t1,1
 7e8:	fe061ae3          	bnez	a2,7dc <memset+0x8>
 7ec:	00008067          	ret

Disassembly of section .rodata:

000007f0 <__rodata_start>:
 7f0:	4ab6                	.insn	2, 0x4ab6
 7f2:	4ab644b7          	lui	s1,0x4ab64
 7f6:	4ab644b7          	lui	s1,0x4ab64
 7fa:	4ab644b7          	lui	s1,0x4ab64
 7fe:	4ab644b7          	lui	s1,0x4ab64
 802:	4ab644b7          	lui	s1,0x4ab64
 806:	4ab644b7          	lui	s1,0x4ab64
 80a:	4ab644b7          	lui	s1,0x4ab64
 80e:	4ab644b7          	lui	s1,0x4ab64
 812:	4ab644b7          	lui	s1,0x4ab64
 816:	4ab644b7          	lui	s1,0x4ab64
 81a:	4ab644b7          	lui	s1,0x4ab64
 81e:	4ab644b7          	lui	s1,0x4ab64
 822:	4ab644b7          	lui	s1,0x4ab64
 826:	4ab644b7          	lui	s1,0x4ab64
 82a:	4ab644b7          	lui	s1,0x4ab64
 82e:	4ab644b7          	lui	s1,0x4ab64
 832:	4ab644b7          	lui	s1,0x4ab64
 836:	4ab644b7          	lui	s1,0x4ab64
 83a:	4ab644b7          	lui	s1,0x4ab64
 83e:	4ab644b7          	lui	s1,0x4ab64
 842:	4ab644b7          	lui	s1,0x4ab64
 846:	4ab644b7          	lui	s1,0x4ab64
 84a:	4ab644b7          	lui	s1,0x4ab64
 84e:	4ab644b7          	lui	s1,0x4ab64
 852:	4ab644b7          	lui	s1,0x4ab64
 856:	4ab644b7          	lui	s1,0x4ab64
 85a:	4ab644b7          	lui	s1,0x4ab64
 85e:	4ab644b7          	lui	s1,0x4ab64
 862:	4ab644b7          	lui	s1,0x4ab64
 866:	4ab644b7          	lui	s1,0x4ab64
 86a:	4ab644b7          	lui	s1,0x4ab64
 86e:	fff844b7          	lui	s1,0xfff84
 872:	ffff                	.insn	2, 0xffff
 874:	fff8                	.insn	2, 0xfff8
 876:	ffff                	.insn	2, 0xffff
 878:	fff8                	.insn	2, 0xfff8
 87a:	ffff                	.insn	2, 0xffff
 87c:	fff8                	.insn	2, 0xfff8
 87e:	ffff                	.insn	2, 0xffff
 880:	fff8                	.insn	2, 0xfff8
 882:	ffff                	.insn	2, 0xffff
 884:	fff8                	.insn	2, 0xfff8
 886:	ffff                	.insn	2, 0xffff
 888:	fff8                	.insn	2, 0xfff8
 88a:	ffff                	.insn	2, 0xffff
 88c:	fff8                	.insn	2, 0xfff8
 88e:	ffff                	.insn	2, 0xffff
 890:	fff8                	.insn	2, 0xfff8
 892:	ffff                	.insn	2, 0xffff
 894:	fff8                	.insn	2, 0xfff8
 896:	ffff                	.insn	2, 0xffff
 898:	fff8                	.insn	2, 0xfff8
 89a:	ffff                	.insn	2, 0xffff
 89c:	fff8                	.insn	2, 0xfff8
 89e:	ffff                	.insn	2, 0xffff
 8a0:	fff8                	.insn	2, 0xfff8
 8a2:	ffff                	.insn	2, 0xffff
 8a4:	fff8                	.insn	2, 0xfff8
 8a6:	ffff                	.insn	2, 0xffff
 8a8:	fff8                	.insn	2, 0xfff8
 8aa:	ffff                	.insn	2, 0xffff
 8ac:	fff8                	.insn	2, 0xfff8
 8ae:	ffff                	.insn	2, 0xffff
 8b0:	fff8                	.insn	2, 0xfff8
 8b2:	ffff                	.insn	2, 0xffff
 8b4:	fff8                	.insn	2, 0xfff8
 8b6:	ffff                	.insn	2, 0xffff
 8b8:	fff8                	.insn	2, 0xfff8
 8ba:	ffff                	.insn	2, 0xffff
 8bc:	fff8                	.insn	2, 0xfff8
 8be:	ffff                	.insn	2, 0xffff
 8c0:	fff8                	.insn	2, 0xfff8
 8c2:	ffff                	.insn	2, 0xffff
 8c4:	fff8                	.insn	2, 0xfff8
 8c6:	ffff                	.insn	2, 0xffff
 8c8:	fff8                	.insn	2, 0xfff8
 8ca:	ffff                	.insn	2, 0xffff
 8cc:	fff8                	.insn	2, 0xfff8
 8ce:	ffff                	.insn	2, 0xffff
 8d0:	fff8                	.insn	2, 0xfff8
 8d2:	ffff                	.insn	2, 0xffff
 8d4:	fff8                	.insn	2, 0xfff8
 8d6:	ffff                	.insn	2, 0xffff
 8d8:	fff8                	.insn	2, 0xfff8
 8da:	ffff                	.insn	2, 0xffff
 8dc:	fff8                	.insn	2, 0xfff8
 8de:	ffff                	.insn	2, 0xffff
 8e0:	fff8                	.insn	2, 0xfff8
 8e2:	ffff                	.insn	2, 0xffff
 8e4:	fff8                	.insn	2, 0xfff8
 8e6:	ffff                	.insn	2, 0xffff
 8e8:	fff8                	.insn	2, 0xfff8
 8ea:	ffff                	.insn	2, 0xffff
 8ec:	fff8                	.insn	2, 0xfff8
 8ee:	ffff                	.insn	2, 0xffff
 8f0:	0001                	.insn	2, 0x0001
 8f2:	0000                	.insn	2, 0x
 8f4:	0004                	.insn	2, 0x0004
 8f6:	0000                	.insn	2, 0x
 8f8:	0001                	.insn	2, 0x0001
 8fa:	0000                	.insn	2, 0x
 8fc:	0020                	.insn	2, 0x0020
	...
 906:	0000                	.insn	2, 0x
 908:	0004                	.insn	2, 0x0004
 90a:	0000                	.insn	2, 0x
 90c:	0001                	.insn	2, 0x0001
 90e:	0000                	.insn	2, 0x
 910:	0004                	.insn	2, 0x0004
 912:	0000                	.insn	2, 0x
 914:	0001                	.insn	2, 0x0001
 916:	0000                	.insn	2, 0x
 918:	0020                	.insn	2, 0x0020
 91a:	0000                	.insn	2, 0x
 91c:	0000                	.insn	2, 0x
 91e:	0000                	.insn	2, 0x
 920:	0001                	.insn	2, 0x0001
 922:	0000                	.insn	2, 0x
 924:	0004                	.insn	2, 0x0004
 926:	0000                	.insn	2, 0x
 928:	0020                	.insn	2, 0x0020
	...
 93e:	0000                	.insn	2, 0x
 940:	0001                	.insn	2, 0x0001
 942:	0000                	.insn	2, 0x
 944:	0001                	.insn	2, 0x0001
 946:	0000                	.insn	2, 0x
 948:	0001                	.insn	2, 0x0001
 94a:	0000                	.insn	2, 0x
 94c:	0001                	.insn	2, 0x0001
 94e:	0000                	.insn	2, 0x
 950:	0020                	.insn	2, 0x0020
 952:	0000                	.insn	2, 0x
 954:	0001                	.insn	2, 0x0001
 956:	0000                	.insn	2, 0x
 958:	0004                	.insn	2, 0x0004
 95a:	0000                	.insn	2, 0x
 95c:	0004                	.insn	2, 0x0004
 95e:	0000                	.insn	2, 0x
 960:	393c                	.insn	2, 0x393c
 962:	443e                	.insn	2, 0x443e
 964:	2238                	.insn	2, 0x2238
 966:	2a22                	.insn	2, 0x2a22
 968:	1a1c393f 19071824 	.insn	8, 0x190718241a1c393f
 970:	001f 231d 0b01      	.insn	6, 0x0b01231d001f
 976:	1e01                	.insn	2, 0x1e01
 978:	130c121b          	.insn	4, 0x130c121b
 97c:	0809                	.insn	2, 0x0809
 97e:	fdfe                	.insn	2, 0xfdfe
 980:	3f3c3d3b          	.insn	4, 0x3f3c3d3b
 984:	1e34                	.insn	2, 0x1e34
 986:	2c1e                	.insn	2, 0x2c1e
 988:	1618393f 1bf7171d 	.insn	8, 0x1bf7171d1618393f
 990:	221c0c23          	sb	ra,568(s8)
 994:	12fe                	.insn	2, 0x12fe
 996:	1c0a                	.insn	2, 0x1c0a
 998:	1a19                	.insn	2, 0x1a19
 99a:	0d18                	.insn	2, 0x0d18
 99c:	0f06                	.insn	2, 0x0f06
 99e:	fbfc                	.insn	2, 0xfbfc
 9a0:	3931                	.insn	2, 0x3931
 9a2:	3b3d                	.insn	2, 0x3b3d
 9a4:	252a                	.insn	2, 0x252a
 9a6:	2d26                	.insn	2, 0x2d26
 9a8:	353e                	.insn	2, 0x353e
 9aa:	19221113          	.insn	4, 0x19221113
 9ae:	082720f7          	.insn	4, 0x082720f7
 9b2:	231d                	.insn	2, 0x231d
 9b4:	1900                	.insn	2, 0x1900
 9b6:	1a11                	.insn	2, 0x1a11
 9b8:	1b18                	.insn	2, 0x1b18
 9ba:	0818                	.insn	2, 0x0818
 9bc:	1709                	.insn	2, 0x1709
 9be:	fdf8                	.insn	2, 0xfdf8
 9c0:	3c41                	.insn	2, 0x3c41
 9c2:	3736                	.insn	2, 0x3736
 9c4:	1b29                	.insn	2, 0x1b29
 9c6:	2e36261b          	.insn	4, 0x2e36261b
 9ca:	1612                	.insn	2, 0x1612
 9cc:	1e26                	.insn	2, 0x1e26
 9ce:	1d00                	.insn	2, 0x1d00
 9d0:	0a25                	.insn	2, 0x0a25
 9d2:	231e                	.insn	2, 0x231e
 9d4:	2404                	.insn	2, 0x2404
 9d6:	161f211b          	.insn	4, 0x161f211b
 9da:	0911                	.insn	2, 0x0911
 9dc:	01fe2313          	slti	t1,t3,31
 9e0:	ba2bc5cf          	.insn	4, 0xba2bc5cf
 9e4:	2fe5                	.insn	2, 0x2fe5
 9e6:	5c01                	.insn	2, 0x5c01
 9e8:	29cd                	.insn	2, 0x29cd
 9ea:	cd2e                	.insn	2, 0xcd2e
 9ec:	2cd6                	.insn	2, 0x2cd6
 9ee:	3fc53437          	lui	s0,0x3fc53
 9f2:	c444                	.insn	2, 0xc444
 9f4:	303c38b7          	lui	a7,0x303c3
 9f8:	364c                	.insn	2, 0x364c
 9fa:	a93fd2bf ef834b3d 	.insn	8, 0xef834b3da93fd2bf
 a02:	ee9e                	.insn	2, 0xee9e
 a04:	2ae03de3          	.insn	4, 0x2ae03de3
 a08:	c927cfb3          	.insn	4, 0xc927cfb3
 a0c:	2bf5                	.insn	2, 0x2bf5
 a0e:	47ee                	.insn	2, 0x47ee
 a10:	7ffd                	.insn	2, 0x7ffd
 a12:	f0bdba27          	.insn	4, 0xf0bdba27
 a16:	37c1                	.insn	2, 0x37c1
 a18:	25d4                	.insn	2, 0x25d4
 a1a:	e026                	.insn	2, 0xe026
 a1c:	25e9                	.insn	2, 0x25e9
 a1e:	2d1f 3452 cac7      	.insn	6, 0xcac734522d1f
 a24:	ad32                	.insn	2, 0xad32
 a26:	3f3a                	.insn	2, 0x3f3a
 a28:	b2a6                	.insn	2, 0xb2a6
 a2a:	06a0                	.insn	2, 0x06a0
 a2c:	49f9                	.insn	2, 0x49f9
 a2e:	3cc914f3          	csrrw	s1,pmpaddr28,s2
 a32:	d63d                	.insn	2, 0xd63d
 a34:	34c6                	.insn	2, 0x34c6
 a36:	2b28                	.insn	2, 0x2b28
 a38:	2928                	.insn	2, 0x2928
 a3a:	ccd6                	.insn	2, 0xccd6
 a3c:	ce28                	.insn	2, 0xce28
 a3e:	192a                	.insn	2, 0x192a
 a40:	e1d5                	.insn	2, 0xe1d5
 a42:	0e36                	.insn	2, 0x0e36
 a44:	be3e                	.insn	2, 0xbe3e
 a46:	d1d2                	.insn	2, 0xd1d2
 a48:	652e                	.insn	2, 0x652e
 a4a:	c25e                	.insn	2, 0xc25e
 a4c:	e3c2                	.insn	2, 0xe3c2
 a4e:	25ce                	.insn	2, 0x25ce
 a50:	291e                	.insn	2, 0x291e
 a52:	c932d3cf          	.insn	4, 0xc932d3cf
 a56:	262e                	.insn	2, 0x262e
 a58:	daf5                	.insn	2, 0xdaf5
 a5a:	0d2a                	.insn	2, 0x0d2a
 a5c:	aa40                	.insn	2, 0xaa40
 a5e:	bbe0                	.insn	2, 0xbbe0
 a60:	0000                	.insn	2, 0x
 a62:	0000                	.insn	2, 0x
 a64:	eac9                	.insn	2, 0xeac9
 a66:	cce9                	.insn	2, 0xcce9
 a68:	f212                	.insn	2, 0xf212
 a6a:	04ba36fb          	.insn	4, 0x04ba36fb
 a6e:	29d6cd1b          	.insn	4, 0x29d6cd1b
 a72:	3bfa                	.insn	2, 0x3bfa
 a74:	53e2                	.insn	2, 0x53e2
 a76:	09d9b627          	.insn	4, 0x09d9b627
 a7a:	3d19                	.insn	2, 0x3d19
 a7c:	1e14                	.insn	2, 0x1e14
 a7e:	ddf8                	.insn	2, 0xddf8
 a80:	131ac52b          	.insn	4, 0x131ac52b
	...

