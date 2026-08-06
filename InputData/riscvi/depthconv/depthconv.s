Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	0e9000ef          	jal	8f0 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <__muldi3>:
  18:	00050893          	mv	a7,a0
  1c:	00050813          	mv	a6,a0
  20:	00060313          	mv	t1,a2
  24:	00000713          	li	a4,0
  28:	00000793          	li	a5,0
  2c:	00000513          	li	a0,0
  30:	00137e93          	andi	t4,t1,1
  34:	00171e13          	slli	t3,a4,0x1
  38:	000e8a63          	beqz	t4,4c <__muldi3+0x34>
  3c:	00a80533          	add	a0,a6,a0
  40:	00e787b3          	add	a5,a5,a4
  44:	01053733          	sltu	a4,a0,a6
  48:	00f707b3          	add	a5,a4,a5
  4c:	01f85713          	srli	a4,a6,0x1f
  50:	00135313          	srli	t1,t1,0x1
  54:	00ee6733          	or	a4,t3,a4
  58:	00181813          	slli	a6,a6,0x1
  5c:	fc031ae3          	bnez	t1,30 <__muldi3+0x18>
  60:	00059c63          	bnez	a1,78 <__muldi3+0x60>
  64:	00078593          	mv	a1,a5
  68:	00068663          	beqz	a3,74 <__muldi3+0x5c>
  6c:	031686b3          	mul	a3,a3,a7
  70:	00b685b3          	add	a1,a3,a1
  74:	00008067          	ret
  78:	02c585b3          	mul	a1,a1,a2
  7c:	00f585b3          	add	a1,a1,a5
  80:	fe9ff06f          	j	68 <__muldi3+0x50>

Disassembly of section .text.DepthwiseConvPerChannel:

00000084 <DepthwiseConvPerChannel>:
  84:	f3010113          	addi	sp,sp,-208 # 5ff30 <__heap_start+0x1ff30>
  88:	0c112623          	sw	ra,204(sp)
  8c:	0c812423          	sw	s0,200(sp)
  90:	0c912223          	sw	s1,196(sp)
  94:	0d212023          	sw	s2,192(sp)
  98:	0b312e23          	sw	s3,188(sp)
  9c:	0b412c23          	sw	s4,184(sp)
  a0:	0b512a23          	sw	s5,180(sp)
  a4:	0b612823          	sw	s6,176(sp)
  a8:	0b712623          	sw	s7,172(sp)
  ac:	0b812423          	sw	s8,168(sp)
  b0:	0b912223          	sw	s9,164(sp)
  b4:	0ba12023          	sw	s10,160(sp)
  b8:	09b12e23          	sw	s11,156(sp)
  bc:	04b12c23          	sw	a1,88(sp)
  c0:	04c12e23          	sw	a2,92(sp)
  c4:	00068d13          	mv	s10,a3
  c8:	06e12023          	sw	a4,96(sp)
  cc:	00f12223          	sw	a5,4(sp)
  d0:	05012a23          	sw	a6,84(sp)
  d4:	0d412e83          	lw	t4,212(sp)
  d8:	00a51903          	lh	s2,10(a0)
  dc:	00c51983          	lh	s3,12(a0)
  e0:	00e51c03          	lh	s8,14(a0)
  e4:	01051783          	lh	a5,16(a0)
  e8:	00f12823          	sw	a5,16(sp)
  ec:	00251a03          	lh	s4,2(a0)
  f0:	00451403          	lh	s0,4(a0)
  f4:	01251483          	lh	s1,18(a0)
  f8:	01452783          	lw	a5,20(a0)
  fc:	00f12e23          	sw	a5,28(sp)
 100:	01c52783          	lw	a5,28(a0)
 104:	04f12023          	sw	a5,64(sp)
 108:	02852783          	lw	a5,40(a0)
 10c:	04f12223          	sw	a5,68(sp)
 110:	02c52783          	lw	a5,44(a0)
 114:	04f12423          	sw	a5,72(sp)
 118:	0006a783          	lw	a5,0(a3)
 11c:	000eac83          	lw	s9,0(t4)
 120:	0197d463          	bge	a5,s9,128 <DepthwiseConvPerChannel+0xa4>
 124:	00078c93          	mv	s9,a5
 128:	004d2a83          	lw	s5,4(s10)
 12c:	008d2b03          	lw	s6,8(s10)
 130:	00cd2583          	lw	a1,12(s10)
 134:	00412783          	lw	a5,4(sp)
 138:	0047a703          	lw	a4,4(a5)
 13c:	00e12423          	sw	a4,8(sp)
 140:	0087ad83          	lw	s11,8(a5)
 144:	004ea783          	lw	a5,4(t4)
 148:	008eab83          	lw	s7,8(t4)
 14c:	00012a23          	sw	zero,20(sp)
 150:	43905e63          	blez	s9,58c <DepthwiseConvPerChannel+0x508>
 154:	000b8313          	mv	t1,s7
 158:	000d8b93          	mv	s7,s11
 15c:	000a8d93          	mv	s11,s5
 160:	000a0a93          	mv	s5,s4
 164:	00098a13          	mv	s4,s3
 168:	00090993          	mv	s3,s2
 16c:	00048913          	mv	s2,s1
 170:	000c0493          	mv	s1,s8
 174:	000d0c13          	mv	s8,s10
 178:	000b0d13          	mv	s10,s6
 17c:	000c8b13          	mv	s6,s9
 180:	00058c93          	mv	s9,a1
 184:	000e8293          	mv	t0,t4
 188:	3c40006f          	j	54c <DepthwiseConvPerChannel+0x4c8>
 18c:	00198993          	addi	s3,s3,1
 190:	008484b3          	add	s1,s1,s0
 194:	09390463          	beq	s2,s3,21c <DepthwiseConvPerChannel+0x198>
 198:	009ae7b3          	or	a5,s5,s1
 19c:	fe07c8e3          	bltz	a5,18c <DepthwiseConvPerChannel+0x108>
 1a0:	ff84d6e3          	bge	s1,s8,18c <DepthwiseConvPerChannel+0x108>
 1a4:	ffab54e3          	bge	s6,s10,18c <DepthwiseConvPerChannel+0x108>
 1a8:	004da583          	lw	a1,4(s11)
 1ac:	01412503          	lw	a0,20(sp)
 1b0:	7b0000ef          	jal	960 <__mulsi3>
 1b4:	008da583          	lw	a1,8(s11)
 1b8:	01650533          	add	a0,a0,s6
 1bc:	7a4000ef          	jal	960 <__mulsi3>
 1c0:	00cda583          	lw	a1,12(s11)
 1c4:	00950533          	add	a0,a0,s1
 1c8:	798000ef          	jal	960 <__mulsi3>
 1cc:	02012783          	lw	a5,32(sp)
 1d0:	00a78533          	add	a0,a5,a0
 1d4:	00050a03          	lb	s4,0(a0)
 1d8:	01c12783          	lw	a5,28(sp)
 1dc:	00fa0a33          	add	s4,s4,a5
 1e0:	00412783          	lw	a5,4(sp)
 1e4:	0087a583          	lw	a1,8(a5)
 1e8:	000b8513          	mv	a0,s7
 1ec:	774000ef          	jal	960 <__mulsi3>
 1f0:	00412783          	lw	a5,4(sp)
 1f4:	00c7a583          	lw	a1,12(a5)
 1f8:	01350533          	add	a0,a0,s3
 1fc:	764000ef          	jal	960 <__mulsi3>
 200:	01812783          	lw	a5,24(sp)
 204:	00a78533          	add	a0,a5,a0
 208:	00050583          	lb	a1,0(a0)
 20c:	000a0513          	mv	a0,s4
 210:	750000ef          	jal	960 <__mulsi3>
 214:	00ac8cb3          	add	s9,s9,a0
 218:	f75ff06f          	j	18c <DepthwiseConvPerChannel+0x108>
 21c:	001b8b93          	addi	s7,s7,1
 220:	01012783          	lw	a5,16(sp)
 224:	00fa8ab3          	add	s5,s5,a5
 228:	00812783          	lw	a5,8(sp)
 22c:	02fb8063          	beq	s7,a5,24c <DepthwiseConvPerChannel+0x1c8>
 230:	000a8b13          	mv	s6,s5
 234:	00c12483          	lw	s1,12(sp)
 238:	00000993          	li	s3,0
 23c:	f5204ee3          	bgtz	s2,198 <DepthwiseConvPerChannel+0x114>
 240:	fddff06f          	j	21c <DepthwiseConvPerChannel+0x198>
 244:	00000c93          	li	s9,0
 248:	00c0006f          	j	254 <DepthwiseConvPerChannel+0x1d0>
 24c:	02c12b03          	lw	s6,44(sp)
 250:	03012a83          	lw	s5,48(sp)
 254:	0d012783          	lw	a5,208(sp)
 258:	00078c63          	beqz	a5,270 <DepthwiseConvPerChannel+0x1ec>
 25c:	002a9793          	slli	a5,s5,0x2
 260:	0d012703          	lw	a4,208(sp)
 264:	00f707b3          	add	a5,a4,a5
 268:	0007a783          	lw	a5,0(a5)
 26c:	00fc8cb3          	add	s9,s9,a5
 270:	02412783          	lw	a5,36(sp)
 274:	0007aa03          	lw	s4,0(a5)
 278:	01e00793          	li	a5,30
 27c:	414784b3          	sub	s1,a5,s4
 280:	fe048993          	addi	s3,s1,-32
 284:	1009c263          	bltz	s3,388 <DepthwiseConvPerChannel+0x304>
 288:	00100793          	li	a5,1
 28c:	013799b3          	sll	s3,a5,s3
 290:	00000493          	li	s1,0
 294:	000b2503          	lw	a0,0(s6)
 298:	000c8613          	mv	a2,s9
 29c:	41fcd693          	srai	a3,s9,0x1f
 2a0:	41f55593          	srai	a1,a0,0x1f
 2a4:	d75ff0ef          	jal	18 <__muldi3>
 2a8:	00a487b3          	add	a5,s1,a0
 2ac:	0097b4b3          	sltu	s1,a5,s1
 2b0:	00b989b3          	add	s3,s3,a1
 2b4:	013484b3          	add	s1,s1,s3
 2b8:	01f00713          	li	a4,31
 2bc:	41470a33          	sub	s4,a4,s4
 2c0:	fe0a0713          	addi	a4,s4,-32
 2c4:	0c074a63          	bltz	a4,398 <DepthwiseConvPerChannel+0x314>
 2c8:	40e4d7b3          	sra	a5,s1,a4
 2cc:	04012703          	lw	a4,64(sp)
 2d0:	00f707b3          	add	a5,a4,a5
 2d4:	04412703          	lw	a4,68(sp)
 2d8:	00070493          	mv	s1,a4
 2dc:	00f75463          	bge	a4,a5,2e4 <DepthwiseConvPerChannel+0x260>
 2e0:	00078493          	mv	s1,a5
 2e4:	03c12983          	lw	s3,60(sp)
 2e8:	0049a583          	lw	a1,4(s3)
 2ec:	01412503          	lw	a0,20(sp)
 2f0:	670000ef          	jal	960 <__mulsi3>
 2f4:	0089a583          	lw	a1,8(s3)
 2f8:	03412783          	lw	a5,52(sp)
 2fc:	00f50533          	add	a0,a0,a5
 300:	660000ef          	jal	960 <__mulsi3>
 304:	00c9a583          	lw	a1,12(s3)
 308:	03812783          	lw	a5,56(sp)
 30c:	00f50533          	add	a0,a0,a5
 310:	650000ef          	jal	960 <__mulsi3>
 314:	0d812783          	lw	a5,216(sp)
 318:	02812703          	lw	a4,40(sp)
 31c:	00e787b3          	add	a5,a5,a4
 320:	00a787b3          	add	a5,a5,a0
 324:	04812683          	lw	a3,72(sp)
 328:	00068713          	mv	a4,a3
 32c:	00d4d463          	bge	s1,a3,334 <DepthwiseConvPerChannel+0x2b0>
 330:	00048713          	mv	a4,s1
 334:	00e78023          	sb	a4,0(a5)
 338:	004b0b13          	addi	s6,s6,4
 33c:	02412783          	lw	a5,36(sp)
 340:	00478793          	addi	a5,a5,4
 344:	02f12223          	sw	a5,36(sp)
 348:	001a8a93          	addi	s5,s5,1
 34c:	04c12783          	lw	a5,76(sp)
 350:	06fa8263          	beq	s5,a5,3b4 <DepthwiseConvPerChannel+0x330>
 354:	03512423          	sw	s5,40(sp)
 358:	00812703          	lw	a4,8(sp)
 35c:	eee054e3          	blez	a4,244 <DepthwiseConvPerChannel+0x1c0>
 360:	05012a03          	lw	s4,80(sp)
 364:	00000b93          	li	s7,0
 368:	00000c93          	li	s9,0
 36c:	05412703          	lw	a4,84(sp)
 370:	015707b3          	add	a5,a4,s5
 374:	00f12c23          	sw	a5,24(sp)
 378:	03612623          	sw	s6,44(sp)
 37c:	03512823          	sw	s5,48(sp)
 380:	000a0a93          	mv	s5,s4
 384:	eadff06f          	j	230 <DepthwiseConvPerChannel+0x1ac>
 388:	00000993          	li	s3,0
 38c:	00100793          	li	a5,1
 390:	009794b3          	sll	s1,a5,s1
 394:	f01ff06f          	j	294 <DepthwiseConvPerChannel+0x210>
 398:	00149493          	slli	s1,s1,0x1
 39c:	01f00713          	li	a4,31
 3a0:	41470733          	sub	a4,a4,s4
 3a4:	00e49733          	sll	a4,s1,a4
 3a8:	0147d7b3          	srl	a5,a5,s4
 3ac:	00f767b3          	or	a5,a4,a5
 3b0:	f1dff06f          	j	2cc <DepthwiseConvPerChannel+0x248>
 3b4:	08012b83          	lw	s7,128(sp)
 3b8:	08412c83          	lw	s9,132(sp)
 3bc:	03412e03          	lw	t3,52(sp)
 3c0:	03812683          	lw	a3,56(sp)
 3c4:	08812a83          	lw	s5,136(sp)
 3c8:	08c12783          	lw	a5,140(sp)
 3cc:	05012303          	lw	t1,80(sp)
 3d0:	03c12283          	lw	t0,60(sp)
 3d4:	001a8a93          	addi	s5,s5,1
 3d8:	017787b3          	add	a5,a5,s7
 3dc:	075c8063          	beq	s9,s5,43c <DepthwiseConvPerChannel+0x3b8>
 3e0:	ff705ae3          	blez	s7,3d4 <DepthwiseConvPerChannel+0x350>
 3e4:	00279513          	slli	a0,a5,0x2
 3e8:	05812703          	lw	a4,88(sp)
 3ec:	00a704b3          	add	s1,a4,a0
 3f0:	05c12703          	lw	a4,92(sp)
 3f4:	00a70733          	add	a4,a4,a0
 3f8:	02e12223          	sw	a4,36(sp)
 3fc:	06012703          	lw	a4,96(sp)
 400:	01570733          	add	a4,a4,s5
 404:	02e12023          	sw	a4,32(sp)
 408:	00fb8733          	add	a4,s7,a5
 40c:	04e12623          	sw	a4,76(sp)
 410:	09712023          	sw	s7,128(sp)
 414:	09912223          	sw	s9,132(sp)
 418:	03c12a23          	sw	t3,52(sp)
 41c:	02d12c23          	sw	a3,56(sp)
 420:	09512423          	sw	s5,136(sp)
 424:	00048b13          	mv	s6,s1
 428:	00078a93          	mv	s5,a5
 42c:	08f12623          	sw	a5,140(sp)
 430:	04612823          	sw	t1,80(sp)
 434:	02512e23          	sw	t0,60(sp)
 438:	f1dff06f          	j	354 <DepthwiseConvPerChannel+0x2d0>
 43c:	07812503          	lw	a0,120(sp)
 440:	000b8993          	mv	s3,s7
 444:	000c8813          	mv	a6,s9
 448:	07c12783          	lw	a5,124(sp)
 44c:	00c12703          	lw	a4,12(sp)
 450:	000d8b93          	mv	s7,s11
 454:	00168693          	addi	a3,a3,1
 458:	00a70733          	add	a4,a4,a0
 45c:	02f68a63          	beq	a3,a5,490 <DepthwiseConvPerChannel+0x40c>
 460:	ff005ae3          	blez	a6,454 <DepthwiseConvPerChannel+0x3d0>
 464:	00000613          	li	a2,0
 468:	00000d93          	li	s11,0
 46c:	06a12c23          	sw	a0,120(sp)
 470:	00080c93          	mv	s9,a6
 474:	000d8a93          	mv	s5,s11
 478:	06f12e23          	sw	a5,124(sp)
 47c:	00060793          	mv	a5,a2
 480:	00e12623          	sw	a4,12(sp)
 484:	000b8d93          	mv	s11,s7
 488:	00098b93          	mv	s7,s3
 48c:	f55ff06f          	j	3e0 <DepthwiseConvPerChannel+0x35c>
 490:	00040a93          	mv	s5,s0
 494:	00050413          	mv	s0,a0
 498:	000d0d93          	mv	s11,s10
 49c:	06c12d03          	lw	s10,108(sp)
 4a0:	000e0613          	mv	a2,t3
 4a4:	07412b03          	lw	s6,116(sp)
 4a8:	00078513          	mv	a0,a5
 4ac:	07012783          	lw	a5,112(sp)
 4b0:	00090c93          	mv	s9,s2
 4b4:	00098913          	mv	s2,s3
 4b8:	00030893          	mv	a7,t1
 4bc:	00080313          	mv	t1,a6
 4c0:	00160613          	addi	a2,a2,1
 4c4:	01a888b3          	add	a7,a7,s10
 4c8:	05660263          	beq	a2,s6,50c <DepthwiseConvPerChannel+0x488>
 4cc:	fea05ae3          	blez	a0,4c0 <DepthwiseConvPerChannel+0x43c>
 4d0:	40f00733          	neg	a4,a5
 4d4:	00000693          	li	a3,0
 4d8:	07a12623          	sw	s10,108(sp)
 4dc:	06f12823          	sw	a5,112(sp)
 4e0:	00090993          	mv	s3,s2
 4e4:	000d8d13          	mv	s10,s11
 4e8:	00030813          	mv	a6,t1
 4ec:	00060e13          	mv	t3,a2
 4f0:	07612a23          	sw	s6,116(sp)
 4f4:	00050793          	mv	a5,a0
 4f8:	00040513          	mv	a0,s0
 4fc:	000a8413          	mv	s0,s5
 500:	000c8913          	mv	s2,s9
 504:	00088313          	mv	t1,a7
 508:	f59ff06f          	j	460 <DepthwiseConvPerChannel+0x3dc>
 50c:	00040993          	mv	s3,s0
 510:	000d0a13          	mv	s4,s10
 514:	000a8493          	mv	s1,s5
 518:	00078a93          	mv	s5,a5
 51c:	06412403          	lw	s0,100(sp)
 520:	000c0d13          	mv	s10,s8
 524:	000b0793          	mv	a5,s6
 528:	06812b03          	lw	s6,104(sp)
 52c:	000b8c13          	mv	s8,s7
 530:	000c8b93          	mv	s7,s9
 534:	00030c93          	mv	s9,t1
 538:	00050313          	mv	t1,a0
 53c:	01412703          	lw	a4,20(sp)
 540:	00170713          	addi	a4,a4,1
 544:	00e12a23          	sw	a4,20(sp)
 548:	04eb0263          	beq	s6,a4,58c <DepthwiseConvPerChannel+0x508>
 54c:	fef058e3          	blez	a5,53c <DepthwiseConvPerChannel+0x4b8>
 550:	408008b3          	neg	a7,s0
 554:	00000613          	li	a2,0
 558:	06812223          	sw	s0,100(sp)
 55c:	00098413          	mv	s0,s3
 560:	07612423          	sw	s6,104(sp)
 564:	00078b13          	mv	s6,a5
 568:	000a8793          	mv	a5,s5
 56c:	00048a93          	mv	s5,s1
 570:	00030513          	mv	a0,t1
 574:	000c8313          	mv	t1,s9
 578:	000b8c93          	mv	s9,s7
 57c:	000c0b93          	mv	s7,s8
 580:	000d0c13          	mv	s8,s10
 584:	000a0d13          	mv	s10,s4
 588:	f45ff06f          	j	4cc <DepthwiseConvPerChannel+0x448>
 58c:	0cc12083          	lw	ra,204(sp)
 590:	0c812403          	lw	s0,200(sp)
 594:	0c412483          	lw	s1,196(sp)
 598:	0c012903          	lw	s2,192(sp)
 59c:	0bc12983          	lw	s3,188(sp)
 5a0:	0b812a03          	lw	s4,184(sp)
 5a4:	0b412a83          	lw	s5,180(sp)
 5a8:	0b012b03          	lw	s6,176(sp)
 5ac:	0ac12b83          	lw	s7,172(sp)
 5b0:	0a812c03          	lw	s8,168(sp)
 5b4:	0a412c83          	lw	s9,164(sp)
 5b8:	0a012d03          	lw	s10,160(sp)
 5bc:	09c12d83          	lw	s11,156(sp)
 5c0:	0d010113          	addi	sp,sp,208
 5c4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000005c8 <benchmark_main>:
 5c8:	c7010113          	addi	sp,sp,-912
 5cc:	38112623          	sw	ra,908(sp)
 5d0:	38812423          	sw	s0,904(sp)
 5d4:	38912223          	sw	s1,900(sp)
 5d8:	04000613          	li	a2,64
 5dc:	00000593          	li	a1,0
 5e0:	34010513          	addi	a0,sp,832
 5e4:	3c8000ef          	jal	9ac <memset>
 5e8:	00100793          	li	a5,1
 5ec:	34f11523          	sh	a5,842(sp)
 5f0:	34f11623          	sh	a5,844(sp)
 5f4:	34f11723          	sh	a5,846(sp)
 5f8:	34f11823          	sh	a5,848(sp)
 5fc:	34f11923          	sh	a5,850(sp)
 600:	08000793          	li	a5,128
 604:	34f12a23          	sw	a5,852(sp)
 608:	f8000793          	li	a5,-128
 60c:	36f12423          	sw	a5,872(sp)
 610:	07f00793          	li	a5,127
 614:	36f12623          	sw	a5,876(sp)
 618:	000017b7          	lui	a5,0x1
 61c:	9c878793          	addi	a5,a5,-1592 # 9c8 <__rodata_start>
 620:	2c010713          	addi	a4,sp,704
 624:	08078813          	addi	a6,a5,128
 628:	0007a503          	lw	a0,0(a5)
 62c:	0047a583          	lw	a1,4(a5)
 630:	0087a603          	lw	a2,8(a5)
 634:	00c7a683          	lw	a3,12(a5)
 638:	00a72023          	sw	a0,0(a4)
 63c:	00b72223          	sw	a1,4(a4)
 640:	00c72423          	sw	a2,8(a4)
 644:	00d72623          	sw	a3,12(a4)
 648:	01078793          	addi	a5,a5,16
 64c:	01070713          	addi	a4,a4,16
 650:	fd079ce3          	bne	a5,a6,628 <benchmark_main+0x60>
 654:	000016b7          	lui	a3,0x1
 658:	9c868693          	addi	a3,a3,-1592 # 9c8 <__rodata_start>
 65c:	08068793          	addi	a5,a3,128
 660:	24010713          	addi	a4,sp,576
 664:	10068693          	addi	a3,a3,256
 668:	0007a803          	lw	a6,0(a5)
 66c:	0047a503          	lw	a0,4(a5)
 670:	0087a583          	lw	a1,8(a5)
 674:	00c7a603          	lw	a2,12(a5)
 678:	01072023          	sw	a6,0(a4)
 67c:	00a72223          	sw	a0,4(a4)
 680:	00b72423          	sw	a1,8(a4)
 684:	00c72623          	sw	a2,12(a4)
 688:	01078793          	addi	a5,a5,16
 68c:	01070713          	addi	a4,a4,16
 690:	fcd79ce3          	bne	a5,a3,668 <benchmark_main+0xa0>
 694:	000017b7          	lui	a5,0x1
 698:	9c878793          	addi	a5,a5,-1592 # 9c8 <__rodata_start>
 69c:	1007a883          	lw	a7,256(a5)
 6a0:	1047a803          	lw	a6,260(a5)
 6a4:	1087a503          	lw	a0,264(a5)
 6a8:	10c7a583          	lw	a1,268(a5)
 6ac:	1107a603          	lw	a2,272(a5)
 6b0:	1147a683          	lw	a3,276(a5)
 6b4:	1187a703          	lw	a4,280(a5)
 6b8:	23112223          	sw	a7,548(sp)
 6bc:	23012423          	sw	a6,552(sp)
 6c0:	22a12623          	sw	a0,556(sp)
 6c4:	22b12823          	sw	a1,560(sp)
 6c8:	22c12a23          	sw	a2,564(sp)
 6cc:	22d12c23          	sw	a3,568(sp)
 6d0:	22e12e23          	sw	a4,572(sp)
 6d4:	11c7a883          	lw	a7,284(a5)
 6d8:	1207a803          	lw	a6,288(a5)
 6dc:	1247a503          	lw	a0,292(a5)
 6e0:	1287a583          	lw	a1,296(a5)
 6e4:	12c7a603          	lw	a2,300(a5)
 6e8:	1307a683          	lw	a3,304(a5)
 6ec:	1347a703          	lw	a4,308(a5)
 6f0:	21112423          	sw	a7,520(sp)
 6f4:	21012623          	sw	a6,524(sp)
 6f8:	20a12823          	sw	a0,528(sp)
 6fc:	20b12a23          	sw	a1,532(sp)
 700:	20c12c23          	sw	a2,536(sp)
 704:	20d12e23          	sw	a3,540(sp)
 708:	22e12023          	sw	a4,544(sp)
 70c:	1387a883          	lw	a7,312(a5)
 710:	13c7a803          	lw	a6,316(a5)
 714:	1407a503          	lw	a0,320(a5)
 718:	1447a583          	lw	a1,324(a5)
 71c:	1487a603          	lw	a2,328(a5)
 720:	14c7a683          	lw	a3,332(a5)
 724:	1507a703          	lw	a4,336(a5)
 728:	1f112623          	sw	a7,492(sp)
 72c:	1f012823          	sw	a6,496(sp)
 730:	1ea12a23          	sw	a0,500(sp)
 734:	1eb12c23          	sw	a1,504(sp)
 738:	1ec12e23          	sw	a2,508(sp)
 73c:	20d12023          	sw	a3,512(sp)
 740:	20e12223          	sw	a4,516(sp)
 744:	1547a883          	lw	a7,340(a5)
 748:	1587a803          	lw	a6,344(a5)
 74c:	15c7a503          	lw	a0,348(a5)
 750:	1607a583          	lw	a1,352(a5)
 754:	1647a603          	lw	a2,356(a5)
 758:	1687a683          	lw	a3,360(a5)
 75c:	16c7a703          	lw	a4,364(a5)
 760:	1d112823          	sw	a7,464(sp)
 764:	1d012a23          	sw	a6,468(sp)
 768:	1ca12c23          	sw	a0,472(sp)
 76c:	1cb12e23          	sw	a1,476(sp)
 770:	1ec12023          	sw	a2,480(sp)
 774:	1ed12223          	sw	a3,484(sp)
 778:	1ee12423          	sw	a4,488(sp)
 77c:	17078713          	addi	a4,a5,368
 780:	15010693          	addi	a3,sp,336
 784:	1f078793          	addi	a5,a5,496
 788:	00072803          	lw	a6,0(a4)
 78c:	00472503          	lw	a0,4(a4)
 790:	00872583          	lw	a1,8(a4)
 794:	00c72603          	lw	a2,12(a4)
 798:	0106a023          	sw	a6,0(a3)
 79c:	00a6a223          	sw	a0,4(a3)
 7a0:	00b6a423          	sw	a1,8(a3)
 7a4:	00c6a623          	sw	a2,12(a3)
 7a8:	01070713          	addi	a4,a4,16
 7ac:	01068693          	addi	a3,a3,16
 7b0:	fcf71ce3          	bne	a4,a5,788 <benchmark_main+0x1c0>
 7b4:	000017b7          	lui	a5,0x1
 7b8:	bb878793          	addi	a5,a5,-1096 # bb8 <__rodata_start+0x1f0>
 7bc:	0d010713          	addi	a4,sp,208
 7c0:	08078813          	addi	a6,a5,128
 7c4:	0007a503          	lw	a0,0(a5)
 7c8:	0047a583          	lw	a1,4(a5)
 7cc:	0087a603          	lw	a2,8(a5)
 7d0:	00c7a683          	lw	a3,12(a5)
 7d4:	00a72023          	sw	a0,0(a4)
 7d8:	00b72223          	sw	a1,4(a4)
 7dc:	00c72423          	sw	a2,8(a4)
 7e0:	00d72623          	sw	a3,12(a4)
 7e4:	01078793          	addi	a5,a5,16
 7e8:	01070713          	addi	a4,a4,16
 7ec:	fd079ce3          	bne	a5,a6,7c4 <benchmark_main+0x1fc>
 7f0:	05010493          	addi	s1,sp,80
 7f4:	08000613          	li	a2,128
 7f8:	00000593          	li	a1,0
 7fc:	00048513          	mv	a0,s1
 800:	1ac000ef          	jal	9ac <memset>
 804:	02012823          	sw	zero,48(sp)
 808:	02012a23          	sw	zero,52(sp)
 80c:	02012c23          	sw	zero,56(sp)
 810:	02012e23          	sw	zero,60(sp)
 814:	04012023          	sw	zero,64(sp)
 818:	04012223          	sw	zero,68(sp)
 81c:	04012423          	sw	zero,72(sp)
 820:	04012623          	sw	zero,76(sp)
 824:	000017b7          	lui	a5,0x1
 828:	c3c78793          	addi	a5,a5,-964 # c3c <__rodata_start+0x274>
 82c:	0007a883          	lw	a7,0(a5)
 830:	0047a803          	lw	a6,4(a5)
 834:	0087a503          	lw	a0,8(a5)
 838:	00c7a583          	lw	a1,12(a5)
 83c:	0107a603          	lw	a2,16(a5)
 840:	0147a683          	lw	a3,20(a5)
 844:	0187a703          	lw	a4,24(a5)
 848:	01c7a783          	lw	a5,28(a5)
 84c:	01112823          	sw	a7,16(sp)
 850:	01012a23          	sw	a6,20(sp)
 854:	00a12c23          	sw	a0,24(sp)
 858:	00b12e23          	sw	a1,28(sp)
 85c:	02c12023          	sw	a2,32(sp)
 860:	02d12223          	sw	a3,36(sp)
 864:	02e12423          	sw	a4,40(sp)
 868:	02f12623          	sw	a5,44(sp)
 86c:	03010413          	addi	s0,sp,48
 870:	00812423          	sw	s0,8(sp)
 874:	1d010793          	addi	a5,sp,464
 878:	00f12223          	sw	a5,4(sp)
 87c:	00912023          	sw	s1,0(sp)
 880:	1ec10893          	addi	a7,sp,492
 884:	0d010813          	addi	a6,sp,208
 888:	20810793          	addi	a5,sp,520
 88c:	15010713          	addi	a4,sp,336
 890:	22410693          	addi	a3,sp,548
 894:	24010613          	addi	a2,sp,576
 898:	2c010593          	addi	a1,sp,704
 89c:	34010513          	addi	a0,sp,832
 8a0:	fe4ff0ef          	jal	84 <DepthwiseConvPerChannel>
 8a4:	01010793          	addi	a5,sp,16
 8a8:	00040713          	mv	a4,s0
 8ac:	00040593          	mv	a1,s0
 8b0:	00078603          	lb	a2,0(a5)
 8b4:	00070683          	lb	a3,0(a4)
 8b8:	00d61e63          	bne	a2,a3,8d4 <benchmark_main+0x30c>
 8bc:	00178793          	addi	a5,a5,1
 8c0:	00170713          	addi	a4,a4,1
 8c4:	feb796e3          	bne	a5,a1,8b0 <benchmark_main+0x2e8>
 8c8:	00100513          	li	a0,1
 8cc:	040000ef          	jal	90c <putchar_uart>
 8d0:	00c0006f          	j	8dc <benchmark_main+0x314>
 8d4:	00000513          	li	a0,0
 8d8:	034000ef          	jal	90c <putchar_uart>
 8dc:	38c12083          	lw	ra,908(sp)
 8e0:	38812403          	lw	s0,904(sp)
 8e4:	38412483          	lw	s1,900(sp)
 8e8:	39010113          	addi	sp,sp,912
 8ec:	00008067          	ret

Disassembly of section .text.main:

000008f0 <main>:
 8f0:	ff010113          	addi	sp,sp,-16
 8f4:	00112623          	sw	ra,12(sp)
 8f8:	cd1ff0ef          	jal	5c8 <benchmark_main>
 8fc:	00000513          	li	a0,0
 900:	00c12083          	lw	ra,12(sp)
 904:	01010113          	addi	sp,sp,16
 908:	00008067          	ret

Disassembly of section .text.putchar_uart:

0000090c <putchar_uart>:
 90c:	400007b7          	lui	a5,0x40000
 910:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 914:	00008067          	ret

Disassembly of section .text.__umulsi3:

00000918 <__umulsi3>:
 918:	00050793          	mv	a5,a0
 91c:	00b56863          	bltu	a0,a1,92c <__umulsi3+0x14>
 920:	00058713          	mv	a4,a1
 924:	00050593          	mv	a1,a0
 928:	00070793          	mv	a5,a4
 92c:	02078663          	beqz	a5,958 <__umulsi3+0x40>
 930:	00000513          	li	a0,0
 934:	0100006f          	j	944 <__umulsi3+0x2c>
 938:	00159593          	slli	a1,a1,0x1
 93c:	0017d793          	srli	a5,a5,0x1
 940:	00078a63          	beqz	a5,954 <__umulsi3+0x3c>
 944:	0017f713          	andi	a4,a5,1
 948:	fe0708e3          	beqz	a4,938 <__umulsi3+0x20>
 94c:	00b50533          	add	a0,a0,a1
 950:	fe9ff06f          	j	938 <__umulsi3+0x20>
 954:	00008067          	ret
 958:	00078513          	mv	a0,a5
 95c:	00008067          	ret

Disassembly of section .text.__mulsi3:

00000960 <__mulsi3>:
 960:	ff010113          	addi	sp,sp,-16
 964:	00112623          	sw	ra,12(sp)
 968:	00054863          	bltz	a0,978 <__mulsi3+0x18>
 96c:	0205c463          	bltz	a1,994 <__mulsi3+0x34>
 970:	fa9ff0ef          	jal	918 <__umulsi3>
 974:	0140006f          	j	988 <__mulsi3+0x28>
 978:	40a00533          	neg	a0,a0
 97c:	0205c263          	bltz	a1,9a0 <__mulsi3+0x40>
 980:	f99ff0ef          	jal	918 <__umulsi3>
 984:	40a00533          	neg	a0,a0
 988:	00c12083          	lw	ra,12(sp)
 98c:	01010113          	addi	sp,sp,16
 990:	00008067          	ret
 994:	40b005b3          	neg	a1,a1
 998:	f81ff0ef          	jal	918 <__umulsi3>
 99c:	fe9ff06f          	j	984 <__mulsi3+0x24>
 9a0:	40b005b3          	neg	a1,a1
 9a4:	f75ff0ef          	jal	918 <__umulsi3>
 9a8:	fe1ff06f          	j	988 <__mulsi3+0x28>

Disassembly of section .text.memset:

000009ac <memset>:
 9ac:	00050313          	mv	t1,a0
 9b0:	00060a63          	beqz	a2,9c4 <memset+0x18>
 9b4:	00b30023          	sb	a1,0(t1)
 9b8:	fff60613          	addi	a2,a2,-1
 9bc:	00130313          	addi	t1,t1,1
 9c0:	fe061ae3          	bnez	a2,9b4 <memset+0x8>
 9c4:	00008067          	ret

Disassembly of section .rodata:

000009c8 <__rodata_start>:
 9c8:	4ab6                	.insn	2, 0x4ab6
 9ca:	4ab644b7          	lui	s1,0x4ab64
 9ce:	4ab644b7          	lui	s1,0x4ab64
 9d2:	4ab644b7          	lui	s1,0x4ab64
 9d6:	4ab644b7          	lui	s1,0x4ab64
 9da:	4ab644b7          	lui	s1,0x4ab64
 9de:	4ab644b7          	lui	s1,0x4ab64
 9e2:	4ab644b7          	lui	s1,0x4ab64
 9e6:	4ab644b7          	lui	s1,0x4ab64
 9ea:	4ab644b7          	lui	s1,0x4ab64
 9ee:	4ab644b7          	lui	s1,0x4ab64
 9f2:	4ab644b7          	lui	s1,0x4ab64
 9f6:	4ab644b7          	lui	s1,0x4ab64
 9fa:	4ab644b7          	lui	s1,0x4ab64
 9fe:	4ab644b7          	lui	s1,0x4ab64
 a02:	4ab644b7          	lui	s1,0x4ab64
 a06:	4ab644b7          	lui	s1,0x4ab64
 a0a:	4ab644b7          	lui	s1,0x4ab64
 a0e:	4ab644b7          	lui	s1,0x4ab64
 a12:	4ab644b7          	lui	s1,0x4ab64
 a16:	4ab644b7          	lui	s1,0x4ab64
 a1a:	4ab644b7          	lui	s1,0x4ab64
 a1e:	4ab644b7          	lui	s1,0x4ab64
 a22:	4ab644b7          	lui	s1,0x4ab64
 a26:	4ab644b7          	lui	s1,0x4ab64
 a2a:	4ab644b7          	lui	s1,0x4ab64
 a2e:	4ab644b7          	lui	s1,0x4ab64
 a32:	4ab644b7          	lui	s1,0x4ab64
 a36:	4ab644b7          	lui	s1,0x4ab64
 a3a:	4ab644b7          	lui	s1,0x4ab64
 a3e:	4ab644b7          	lui	s1,0x4ab64
 a42:	4ab644b7          	lui	s1,0x4ab64
 a46:	fff844b7          	lui	s1,0xfff84
 a4a:	ffff                	.insn	2, 0xffff
 a4c:	fff8                	.insn	2, 0xfff8
 a4e:	ffff                	.insn	2, 0xffff
 a50:	fff8                	.insn	2, 0xfff8
 a52:	ffff                	.insn	2, 0xffff
 a54:	fff8                	.insn	2, 0xfff8
 a56:	ffff                	.insn	2, 0xffff
 a58:	fff8                	.insn	2, 0xfff8
 a5a:	ffff                	.insn	2, 0xffff
 a5c:	fff8                	.insn	2, 0xfff8
 a5e:	ffff                	.insn	2, 0xffff
 a60:	fff8                	.insn	2, 0xfff8
 a62:	ffff                	.insn	2, 0xffff
 a64:	fff8                	.insn	2, 0xfff8
 a66:	ffff                	.insn	2, 0xffff
 a68:	fff8                	.insn	2, 0xfff8
 a6a:	ffff                	.insn	2, 0xffff
 a6c:	fff8                	.insn	2, 0xfff8
 a6e:	ffff                	.insn	2, 0xffff
 a70:	fff8                	.insn	2, 0xfff8
 a72:	ffff                	.insn	2, 0xffff
 a74:	fff8                	.insn	2, 0xfff8
 a76:	ffff                	.insn	2, 0xffff
 a78:	fff8                	.insn	2, 0xfff8
 a7a:	ffff                	.insn	2, 0xffff
 a7c:	fff8                	.insn	2, 0xfff8
 a7e:	ffff                	.insn	2, 0xffff
 a80:	fff8                	.insn	2, 0xfff8
 a82:	ffff                	.insn	2, 0xffff
 a84:	fff8                	.insn	2, 0xfff8
 a86:	ffff                	.insn	2, 0xffff
 a88:	fff8                	.insn	2, 0xfff8
 a8a:	ffff                	.insn	2, 0xffff
 a8c:	fff8                	.insn	2, 0xfff8
 a8e:	ffff                	.insn	2, 0xffff
 a90:	fff8                	.insn	2, 0xfff8
 a92:	ffff                	.insn	2, 0xffff
 a94:	fff8                	.insn	2, 0xfff8
 a96:	ffff                	.insn	2, 0xffff
 a98:	fff8                	.insn	2, 0xfff8
 a9a:	ffff                	.insn	2, 0xffff
 a9c:	fff8                	.insn	2, 0xfff8
 a9e:	ffff                	.insn	2, 0xffff
 aa0:	fff8                	.insn	2, 0xfff8
 aa2:	ffff                	.insn	2, 0xffff
 aa4:	fff8                	.insn	2, 0xfff8
 aa6:	ffff                	.insn	2, 0xffff
 aa8:	fff8                	.insn	2, 0xfff8
 aaa:	ffff                	.insn	2, 0xffff
 aac:	fff8                	.insn	2, 0xfff8
 aae:	ffff                	.insn	2, 0xffff
 ab0:	fff8                	.insn	2, 0xfff8
 ab2:	ffff                	.insn	2, 0xffff
 ab4:	fff8                	.insn	2, 0xfff8
 ab6:	ffff                	.insn	2, 0xffff
 ab8:	fff8                	.insn	2, 0xfff8
 aba:	ffff                	.insn	2, 0xffff
 abc:	fff8                	.insn	2, 0xfff8
 abe:	ffff                	.insn	2, 0xffff
 ac0:	fff8                	.insn	2, 0xfff8
 ac2:	ffff                	.insn	2, 0xffff
 ac4:	fff8                	.insn	2, 0xfff8
 ac6:	ffff                	.insn	2, 0xffff
 ac8:	0001                	.insn	2, 0x0001
 aca:	0000                	.insn	2, 0x
 acc:	0004                	.insn	2, 0x0004
 ace:	0000                	.insn	2, 0x
 ad0:	0001                	.insn	2, 0x0001
 ad2:	0000                	.insn	2, 0x
 ad4:	0020                	.insn	2, 0x0020
	...
 ade:	0000                	.insn	2, 0x
 ae0:	0004                	.insn	2, 0x0004
 ae2:	0000                	.insn	2, 0x
 ae4:	0001                	.insn	2, 0x0001
 ae6:	0000                	.insn	2, 0x
 ae8:	0004                	.insn	2, 0x0004
 aea:	0000                	.insn	2, 0x
 aec:	0001                	.insn	2, 0x0001
 aee:	0000                	.insn	2, 0x
 af0:	0020                	.insn	2, 0x0020
 af2:	0000                	.insn	2, 0x
 af4:	0000                	.insn	2, 0x
 af6:	0000                	.insn	2, 0x
 af8:	0001                	.insn	2, 0x0001
 afa:	0000                	.insn	2, 0x
 afc:	0004                	.insn	2, 0x0004
 afe:	0000                	.insn	2, 0x
 b00:	0020                	.insn	2, 0x0020
	...
 b16:	0000                	.insn	2, 0x
 b18:	0001                	.insn	2, 0x0001
 b1a:	0000                	.insn	2, 0x
 b1c:	0001                	.insn	2, 0x0001
 b1e:	0000                	.insn	2, 0x
 b20:	0001                	.insn	2, 0x0001
 b22:	0000                	.insn	2, 0x
 b24:	0001                	.insn	2, 0x0001
 b26:	0000                	.insn	2, 0x
 b28:	0020                	.insn	2, 0x0020
 b2a:	0000                	.insn	2, 0x
 b2c:	0001                	.insn	2, 0x0001
 b2e:	0000                	.insn	2, 0x
 b30:	0004                	.insn	2, 0x0004
 b32:	0000                	.insn	2, 0x
 b34:	0004                	.insn	2, 0x0004
 b36:	0000                	.insn	2, 0x
 b38:	393c                	.insn	2, 0x393c
 b3a:	443e                	.insn	2, 0x443e
 b3c:	2238                	.insn	2, 0x2238
 b3e:	2a22                	.insn	2, 0x2a22
 b40:	1a1c393f 19071824 	.insn	8, 0x190718241a1c393f
 b48:	001f 231d 0b01      	.insn	6, 0x0b01231d001f
 b4e:	1e01                	.insn	2, 0x1e01
 b50:	130c121b          	.insn	4, 0x130c121b
 b54:	0809                	.insn	2, 0x0809
 b56:	fdfe                	.insn	2, 0xfdfe
 b58:	3f3c3d3b          	.insn	4, 0x3f3c3d3b
 b5c:	1e34                	.insn	2, 0x1e34
 b5e:	2c1e                	.insn	2, 0x2c1e
 b60:	1618393f 1bf7171d 	.insn	8, 0x1bf7171d1618393f
 b68:	221c0c23          	sb	ra,568(s8)
 b6c:	12fe                	.insn	2, 0x12fe
 b6e:	1c0a                	.insn	2, 0x1c0a
 b70:	1a19                	.insn	2, 0x1a19
 b72:	0d18                	.insn	2, 0x0d18
 b74:	0f06                	.insn	2, 0x0f06
 b76:	fbfc                	.insn	2, 0xfbfc
 b78:	3931                	.insn	2, 0x3931
 b7a:	3b3d                	.insn	2, 0x3b3d
 b7c:	252a                	.insn	2, 0x252a
 b7e:	2d26                	.insn	2, 0x2d26
 b80:	353e                	.insn	2, 0x353e
 b82:	19221113          	.insn	4, 0x19221113
 b86:	082720f7          	.insn	4, 0x082720f7
 b8a:	231d                	.insn	2, 0x231d
 b8c:	1900                	.insn	2, 0x1900
 b8e:	1a11                	.insn	2, 0x1a11
 b90:	1b18                	.insn	2, 0x1b18
 b92:	0818                	.insn	2, 0x0818
 b94:	1709                	.insn	2, 0x1709
 b96:	fdf8                	.insn	2, 0xfdf8
 b98:	3c41                	.insn	2, 0x3c41
 b9a:	3736                	.insn	2, 0x3736
 b9c:	1b29                	.insn	2, 0x1b29
 b9e:	2e36261b          	.insn	4, 0x2e36261b
 ba2:	1612                	.insn	2, 0x1612
 ba4:	1e26                	.insn	2, 0x1e26
 ba6:	1d00                	.insn	2, 0x1d00
 ba8:	0a25                	.insn	2, 0x0a25
 baa:	231e                	.insn	2, 0x231e
 bac:	2404                	.insn	2, 0x2404
 bae:	161f211b          	.insn	4, 0x161f211b
 bb2:	0911                	.insn	2, 0x0911
 bb4:	01fe2313          	slti	t1,t3,31
 bb8:	ba2bc5cf          	.insn	4, 0xba2bc5cf
 bbc:	2fe5                	.insn	2, 0x2fe5
 bbe:	5c01                	.insn	2, 0x5c01
 bc0:	29cd                	.insn	2, 0x29cd
 bc2:	cd2e                	.insn	2, 0xcd2e
 bc4:	2cd6                	.insn	2, 0x2cd6
 bc6:	3fc53437          	lui	s0,0x3fc53
 bca:	c444                	.insn	2, 0xc444
 bcc:	303c38b7          	lui	a7,0x303c3
 bd0:	364c                	.insn	2, 0x364c
 bd2:	a93fd2bf ef834b3d 	.insn	8, 0xef834b3da93fd2bf
 bda:	ee9e                	.insn	2, 0xee9e
 bdc:	2ae03de3          	.insn	4, 0x2ae03de3
 be0:	c927cfb3          	.insn	4, 0xc927cfb3
 be4:	2bf5                	.insn	2, 0x2bf5
 be6:	47ee                	.insn	2, 0x47ee
 be8:	7ffd                	.insn	2, 0x7ffd
 bea:	f0bdba27          	.insn	4, 0xf0bdba27
 bee:	37c1                	.insn	2, 0x37c1
 bf0:	25d4                	.insn	2, 0x25d4
 bf2:	e026                	.insn	2, 0xe026
 bf4:	25e9                	.insn	2, 0x25e9
 bf6:	2d1f 3452 cac7      	.insn	6, 0xcac734522d1f
 bfc:	ad32                	.insn	2, 0xad32
 bfe:	3f3a                	.insn	2, 0x3f3a
 c00:	b2a6                	.insn	2, 0xb2a6
 c02:	06a0                	.insn	2, 0x06a0
 c04:	49f9                	.insn	2, 0x49f9
 c06:	3cc914f3          	csrrw	s1,pmpaddr28,s2
 c0a:	d63d                	.insn	2, 0xd63d
 c0c:	34c6                	.insn	2, 0x34c6
 c0e:	2b28                	.insn	2, 0x2b28
 c10:	2928                	.insn	2, 0x2928
 c12:	ccd6                	.insn	2, 0xccd6
 c14:	ce28                	.insn	2, 0xce28
 c16:	192a                	.insn	2, 0x192a
 c18:	e1d5                	.insn	2, 0xe1d5
 c1a:	0e36                	.insn	2, 0x0e36
 c1c:	be3e                	.insn	2, 0xbe3e
 c1e:	d1d2                	.insn	2, 0xd1d2
 c20:	652e                	.insn	2, 0x652e
 c22:	c25e                	.insn	2, 0xc25e
 c24:	e3c2                	.insn	2, 0xe3c2
 c26:	25ce                	.insn	2, 0x25ce
 c28:	291e                	.insn	2, 0x291e
 c2a:	c932d3cf          	.insn	4, 0xc932d3cf
 c2e:	262e                	.insn	2, 0x262e
 c30:	daf5                	.insn	2, 0xdaf5
 c32:	0d2a                	.insn	2, 0x0d2a
 c34:	aa40                	.insn	2, 0xaa40
 c36:	bbe0                	.insn	2, 0xbbe0
 c38:	0000                	.insn	2, 0x
 c3a:	0000                	.insn	2, 0x
 c3c:	eac9                	.insn	2, 0xeac9
 c3e:	cce9                	.insn	2, 0xcce9
 c40:	f212                	.insn	2, 0xf212
 c42:	04ba36fb          	.insn	4, 0x04ba36fb
 c46:	29d6cd1b          	.insn	4, 0x29d6cd1b
 c4a:	3bfa                	.insn	2, 0x3bfa
 c4c:	53e2                	.insn	2, 0x53e2
 c4e:	09d9b627          	.insn	4, 0x09d9b627
 c52:	3d19                	.insn	2, 0x3d19
 c54:	1e14                	.insn	2, 0x1e14
 c56:	ddf8                	.insn	2, 0xddf8
 c58:	131ac52b          	.insn	4, 0x131ac52b
	...

