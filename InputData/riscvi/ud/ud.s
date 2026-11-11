
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/ud/ud.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <chkerr+0x1ff30>
  34:	00112623          	sw	ra,12(sp)
  38:	0c0000ef          	jal	f8 <benchmark_main>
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

Disassembly of section .text.__divsi3:

00000080 <__divsi3>:
  80:	06058863          	beqz	a1,f0 <__divsi3+0x70>
  84:	41f55793          	srai	a5,a0,0x1f
  88:	00a7c6b3          	xor	a3,a5,a0
  8c:	40f686b3          	sub	a3,a3,a5
  90:	41f5d793          	srai	a5,a1,0x1f
  94:	00b7c8b3          	xor	a7,a5,a1
  98:	40f888b3          	sub	a7,a7,a5
  9c:	02000613          	li	a2,32
  a0:	00000793          	li	a5,0
  a4:	00000713          	li	a4,0
  a8:	00c0006f          	j	b4 <__divsi3+0x34>
  ac:	fff60613          	addi	a2,a2,-1
  b0:	02060463          	beqz	a2,d8 <__divsi3+0x58>
  b4:	00179793          	slli	a5,a5,0x1
  b8:	01f6d813          	srli	a6,a3,0x1f
  bc:	00f867b3          	or	a5,a6,a5
  c0:	00169693          	slli	a3,a3,0x1
  c4:	00171713          	slli	a4,a4,0x1
  c8:	ff17e2e3          	bltu	a5,a7,ac <__divsi3+0x2c>
  cc:	411787b3          	sub	a5,a5,a7
  d0:	00176713          	ori	a4,a4,1
  d4:	fd9ff06f          	j	ac <__divsi3+0x2c>
  d8:	00a5c5b3          	xor	a1,a1,a0
  dc:	0005c663          	bltz	a1,e8 <__divsi3+0x68>
  e0:	00070513          	mv	a0,a4
  e4:	00008067          	ret
  e8:	40e00733          	neg	a4,a4
  ec:	ff5ff06f          	j	e0 <__divsi3+0x60>
  f0:	fff00513          	li	a0,-1
  f4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000f8 <benchmark_main>:
  f8:	f8010113          	addi	sp,sp,-128
  fc:	06112e23          	sw	ra,124(sp)
 100:	06812c23          	sw	s0,120(sp)
 104:	06912a23          	sw	s1,116(sp)
 108:	07212823          	sw	s2,112(sp)
 10c:	07312623          	sw	s3,108(sp)
 110:	07412423          	sw	s4,104(sp)
 114:	07512223          	sw	s5,100(sp)
 118:	07612023          	sw	s6,96(sp)
 11c:	05712e23          	sw	s7,92(sp)
 120:	05812c23          	sw	s8,88(sp)
 124:	05912a23          	sw	s9,84(sp)
 128:	05a12823          	sw	s10,80(sp)
 12c:	05b12623          	sw	s11,76(sp)
 130:	00040c37          	lui	s8,0x40
 134:	018c0c13          	addi	s8,s8,24 # 40018 <b>
 138:	00040bb7          	lui	s7,0x40
 13c:	030b8413          	addi	s0,s7,48 # 40030 <a>
 140:	030b8b93          	addi	s7,s7,48
 144:	00000a13          	li	s4,0
 148:	00600a93          	li	s5,6
 14c:	0500006f          	j	19c <benchmark_main+0xa4>
 150:	00179793          	slli	a5,a5,0x1
 154:	00f92023          	sw	a5,0(s2)
 158:	00092783          	lw	a5,0(s2)
 15c:	00f989b3          	add	s3,s3,a5
 160:	00148493          	addi	s1,s1,1
 164:	00490913          	addi	s2,s2,4
 168:	03548063          	beq	s1,s5,188 <benchmark_main+0x90>
 16c:	eadff0ef          	jal	18 <getchar_uart>
 170:	009b07b3          	add	a5,s6,s1
 174:	00357513          	andi	a0,a0,3
 178:	00a787b3          	add	a5,a5,a0
 17c:	fc9a0ae3          	beq	s4,s1,150 <benchmark_main+0x58>
 180:	00f92023          	sw	a5,0(s2)
 184:	fd5ff06f          	j	158 <benchmark_main+0x60>
 188:	001a0a13          	addi	s4,s4,1
 18c:	013c2023          	sw	s3,0(s8)
 190:	004c0c13          	addi	s8,s8,4
 194:	018b8b93          	addi	s7,s7,24
 198:	015a0c63          	beq	s4,s5,1b0 <benchmark_main+0xb8>
 19c:	000b8913          	mv	s2,s7
 1a0:	00000493          	li	s1,0
 1a4:	00000993          	li	s3,0
 1a8:	002a0b13          	addi	s6,s4,2
 1ac:	fc1ff06f          	j	16c <benchmark_main+0x74>
 1b0:	000407b7          	lui	a5,0x40
 1b4:	04878713          	addi	a4,a5,72 # 40048 <a+0x18>
 1b8:	00e12a23          	sw	a4,20(sp)
 1bc:	09040c13          	addi	s8,s0,144
 1c0:	01812e23          	sw	s8,28(sp)
 1c4:	00e12423          	sw	a4,8(sp)
 1c8:	00040b93          	mv	s7,s0
 1cc:	04878793          	addi	a5,a5,72
 1d0:	00f12823          	sw	a5,16(sp)
 1d4:	00000d13          	li	s10,0
 1d8:	00012c23          	sw	zero,24(sp)
 1dc:	01840793          	addi	a5,s0,24
 1e0:	00f12623          	sw	a5,12(sp)
 1e4:	0d80006f          	j	2bc <benchmark_main+0x1c4>
 1e8:	000ba583          	lw	a1,0(s7)
 1ec:	00090513          	mv	a0,s2
 1f0:	e91ff0ef          	jal	80 <__divsi3>
 1f4:	00aaa023          	sw	a0,0(s5)
 1f8:	01898993          	addi	s3,s3,24
 1fc:	03898c63          	beq	s3,s8,234 <benchmark_main+0x13c>
 200:	00098a93          	mv	s5,s3
 204:	0009a903          	lw	s2,0(s3)
 208:	ffa050e3          	blez	s10,1e8 <benchmark_main+0xf0>
 20c:	013b04b3          	add	s1,s6,s3
 210:	f70c0413          	addi	s0,s8,-144
 214:	00042583          	lw	a1,0(s0)
 218:	0004a503          	lw	a0,0(s1)
 21c:	e31ff0ef          	jal	4c <__mulsi3>
 220:	40a90933          	sub	s2,s2,a0
 224:	00448493          	addi	s1,s1,4
 228:	01840413          	addi	s0,s0,24
 22c:	ff7414e3          	bne	s0,s7,214 <benchmark_main+0x11c>
 230:	fb9ff06f          	j	1e8 <benchmark_main+0xf0>
 234:	f74c0b13          	addi	s6,s8,-140
 238:	01012a83          	lw	s5,16(sp)
 23c:	000a8c93          	mv	s9,s5
 240:	004aa983          	lw	s3,4(s5)
 244:	020dca63          	bltz	s11,278 <benchmark_main+0x180>
 248:	000b0913          	mv	s2,s6
 24c:	00812483          	lw	s1,8(sp)
 250:	00000413          	li	s0,0
 254:	00092583          	lw	a1,0(s2)
 258:	0004a503          	lw	a0,0(s1)
 25c:	df1ff0ef          	jal	4c <__mulsi3>
 260:	40a989b3          	sub	s3,s3,a0
 264:	00040793          	mv	a5,s0
 268:	00140413          	addi	s0,s0,1
 26c:	00448493          	addi	s1,s1,4
 270:	01890913          	addi	s2,s2,24
 274:	fefa10e3          	bne	s4,a5,254 <benchmark_main+0x15c>
 278:	013ca223          	sw	s3,4(s9)
 27c:	004a8a93          	addi	s5,s5,4
 280:	004b0b13          	addi	s6,s6,4
 284:	00c12783          	lw	a5,12(sp)
 288:	fafb1ae3          	bne	s6,a5,23c <benchmark_main+0x144>
 28c:	001d0d13          	addi	s10,s10,1
 290:	01012783          	lw	a5,16(sp)
 294:	01c78793          	addi	a5,a5,28
 298:	00f12823          	sw	a5,16(sp)
 29c:	01cb8b93          	addi	s7,s7,28
 2a0:	004c0c13          	addi	s8,s8,4
 2a4:	00812783          	lw	a5,8(sp)
 2a8:	01878793          	addi	a5,a5,24
 2ac:	00f12423          	sw	a5,8(sp)
 2b0:	01812783          	lw	a5,24(sp)
 2b4:	00500713          	li	a4,5
 2b8:	02e78463          	beq	a5,a4,2e0 <benchmark_main+0x1e8>
 2bc:	01812783          	lw	a5,24(sp)
 2c0:	00078a13          	mv	s4,a5
 2c4:	00178793          	addi	a5,a5,1
 2c8:	00f12c23          	sw	a5,24(sp)
 2cc:	01012983          	lw	s3,16(sp)
 2d0:	000d0d93          	mv	s11,s10
 2d4:	01c12783          	lw	a5,28(sp)
 2d8:	41878b33          	sub	s6,a5,s8
 2dc:	f25ff06f          	j	200 <benchmark_main+0x108>
 2e0:	000407b7          	lui	a5,0x40
 2e4:	0187a783          	lw	a5,24(a5) # 40018 <b>
 2e8:	02f12423          	sw	a5,40(sp)
 2ec:	00040ab7          	lui	s5,0x40
 2f0:	01ca8a93          	addi	s5,s5,28 # 4001c <b+0x4>
 2f4:	02c10993          	addi	s3,sp,44
 2f8:	00100a13          	li	s4,1
 2fc:	00600b13          	li	s6,6
 300:	000aa903          	lw	s2,0(s5)
 304:	17405463          	blez	s4,46c <benchmark_main+0x374>
 308:	02810413          	addi	s0,sp,40
 30c:	01412483          	lw	s1,20(sp)
 310:	00042583          	lw	a1,0(s0)
 314:	0004a503          	lw	a0,0(s1)
 318:	d35ff0ef          	jal	4c <__mulsi3>
 31c:	40a90933          	sub	s2,s2,a0
 320:	00448493          	addi	s1,s1,4
 324:	00440413          	addi	s0,s0,4
 328:	ff3414e3          	bne	s0,s3,310 <benchmark_main+0x218>
 32c:	0129a023          	sw	s2,0(s3)
 330:	001a0a13          	addi	s4,s4,1
 334:	004a8a93          	addi	s5,s5,4
 338:	00498993          	addi	s3,s3,4
 33c:	01412783          	lw	a5,20(sp)
 340:	01878793          	addi	a5,a5,24
 344:	00f12a23          	sw	a5,20(sp)
 348:	fb6a1ce3          	bne	s4,s6,300 <benchmark_main+0x208>
 34c:	00040437          	lui	s0,0x40
 350:	000407b7          	lui	a5,0x40
 354:	0bc7a583          	lw	a1,188(a5) # 400bc <a+0x8c>
 358:	03c12503          	lw	a0,60(sp)
 35c:	d25ff0ef          	jal	80 <__divsi3>
 360:	00040413          	mv	s0,s0
 364:	00a42a23          	sw	a0,20(s0) # 40014 <x+0x14>
 368:	03810b93          	addi	s7,sp,56
 36c:	00040ab7          	lui	s5,0x40
 370:	0a0a8a93          	addi	s5,s5,160 # 400a0 <a+0x70>
 374:	00040a37          	lui	s4,0x40
 378:	010a0a13          	addi	s4,s4,16 # 40010 <x+0x10>
 37c:	00500b13          	li	s6,5
 380:	00500c13          	li	s8,5
 384:	000409b7          	lui	s3,0x40
 388:	01498993          	addi	s3,s3,20 # 40014 <x+0x14>
 38c:	000ba903          	lw	s2,0(s7)
 390:	0b6c4c63          	blt	s8,s6,448 <benchmark_main+0x350>
 394:	000a0413          	mv	s0,s4
 398:	000a8493          	mv	s1,s5
 39c:	00442583          	lw	a1,4(s0)
 3a0:	0044a503          	lw	a0,4(s1)
 3a4:	ca9ff0ef          	jal	4c <__mulsi3>
 3a8:	40a90933          	sub	s2,s2,a0
 3ac:	00448493          	addi	s1,s1,4
 3b0:	00440413          	addi	s0,s0,4
 3b4:	fe8994e3          	bne	s3,s0,39c <benchmark_main+0x2a4>
 3b8:	000aa583          	lw	a1,0(s5)
 3bc:	00090513          	mv	a0,s2
 3c0:	cc1ff0ef          	jal	80 <__divsi3>
 3c4:	00aa2023          	sw	a0,0(s4)
 3c8:	fffb0b13          	addi	s6,s6,-1
 3cc:	ffcb8b93          	addi	s7,s7,-4
 3d0:	fe4a8a93          	addi	s5,s5,-28
 3d4:	ffca0a13          	addi	s4,s4,-4
 3d8:	fa0b1ae3          	bnez	s6,38c <benchmark_main+0x294>
 3dc:	000407b7          	lui	a5,0x40
 3e0:	0c07a023          	sw	zero,192(a5) # 400c0 <chkerr>
 3e4:	0c07a503          	lw	a0,192(a5)
 3e8:	c3dff0ef          	jal	24 <putchar_uart>
 3ec:	00040437          	lui	s0,0x40
 3f0:	00040413          	mv	s0,s0
 3f4:	01840493          	addi	s1,s0,24 # 40018 <b>
 3f8:	00042503          	lw	a0,0(s0)
 3fc:	c29ff0ef          	jal	24 <putchar_uart>
 400:	00440413          	addi	s0,s0,4
 404:	fe849ae3          	bne	s1,s0,3f8 <benchmark_main+0x300>
 408:	00000513          	li	a0,0
 40c:	07c12083          	lw	ra,124(sp)
 410:	07812403          	lw	s0,120(sp)
 414:	07412483          	lw	s1,116(sp)
 418:	07012903          	lw	s2,112(sp)
 41c:	06c12983          	lw	s3,108(sp)
 420:	06812a03          	lw	s4,104(sp)
 424:	06412a83          	lw	s5,100(sp)
 428:	06012b03          	lw	s6,96(sp)
 42c:	05c12b83          	lw	s7,92(sp)
 430:	05812c03          	lw	s8,88(sp)
 434:	05412c83          	lw	s9,84(sp)
 438:	05012d03          	lw	s10,80(sp)
 43c:	04c12d83          	lw	s11,76(sp)
 440:	08010113          	addi	sp,sp,128
 444:	00008067          	ret
 448:	000aa583          	lw	a1,0(s5)
 44c:	00090513          	mv	a0,s2
 450:	c31ff0ef          	jal	80 <__divsi3>
 454:	00aa2023          	sw	a0,0(s4)
 458:	fffb0b13          	addi	s6,s6,-1
 45c:	ffcb8b93          	addi	s7,s7,-4
 460:	fe4a8a93          	addi	s5,s5,-28
 464:	ffca0a13          	addi	s4,s4,-4
 468:	f25ff06f          	j	38c <benchmark_main+0x294>
 46c:	0129a023          	sw	s2,0(s3)
 470:	001a0a13          	addi	s4,s4,1
 474:	004a8a93          	addi	s5,s5,4
 478:	00498993          	addi	s3,s3,4
 47c:	01412783          	lw	a5,20(sp)
 480:	01878793          	addi	a5,a5,24
 484:	00f12a23          	sw	a5,20(sp)
 488:	e79ff06f          	j	300 <benchmark_main+0x208>
