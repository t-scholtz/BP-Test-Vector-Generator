Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	3f4000ef          	jal	3fc <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	ee010113          	addi	sp,sp,-288 # 5fee0 <htab+0x1eb58>
  1c:	10112e23          	sw	ra,284(sp)
  20:	10812c23          	sw	s0,280(sp)
  24:	10912a23          	sw	s1,276(sp)
  28:	000017b7          	lui	a5,0x1
  2c:	38878793          	addi	a5,a5,904 # 1388 <__rodata_end+0xf3c>
  30:	10f12623          	sw	a5,268(sp)
  34:	00c10413          	addi	s0,sp,12
  38:	10c10493          	addi	s1,sp,268
  3c:	3dc000ef          	jal	418 <getchar_uart>
  40:	00a40023          	sb	a0,0(s0)
  44:	00140413          	addi	s0,s0,1
  48:	fe941ae3          	bne	s0,s1,3c <benchmark_main+0x24>
  4c:	10c10693          	addi	a3,sp,268
  50:	00040637          	lui	a2,0x40
  54:	00060613          	mv	a2,a2
  58:	10000593          	li	a1,256
  5c:	00c10513          	addi	a0,sp,12
  60:	024000ef          	jal	84 <lzfx_compress>
  64:	10c12503          	lw	a0,268(sp)
  68:	3bc000ef          	jal	424 <putchar_uart>
  6c:	00000513          	li	a0,0
  70:	11c12083          	lw	ra,284(sp)
  74:	11812403          	lw	s0,280(sp)
  78:	11412483          	lw	s1,276(sp)
  7c:	12010113          	addi	sp,sp,288
  80:	00008067          	ret

Disassembly of section .text.lzfx_compress:

00000084 <lzfx_compress>:
  84:	fe010113          	addi	sp,sp,-32
  88:	00112e23          	sw	ra,28(sp)
  8c:	00812c23          	sw	s0,24(sp)
  90:	00b50433          	add	s0,a0,a1
  94:	2c068e63          	beqz	a3,370 <lzfx_compress+0x2ec>
  98:	00912a23          	sw	s1,20(sp)
  9c:	01212823          	sw	s2,16(sp)
  a0:	01312623          	sw	s3,12(sp)
  a4:	01412423          	sw	s4,8(sp)
  a8:	00050913          	mv	s2,a0
  ac:	00060993          	mv	s3,a2
  b0:	00068a13          	mv	s4,a3
  b4:	0006a483          	lw	s1,0(a3)
  b8:	009604b3          	add	s1,a2,s1
  bc:	2a050e63          	beqz	a0,378 <lzfx_compress+0x2f4>
  c0:	2c060863          	beqz	a2,390 <lzfx_compress+0x30c>
  c4:	00001637          	lui	a2,0x1
  c8:	80060613          	addi	a2,a2,-2048 # 800 <__rodata_end+0x3b4>
  cc:	00000593          	li	a1,0
  d0:	00041537          	lui	a0,0x41
  d4:	38850513          	addi	a0,a0,904 # 41388 <htab>
  d8:	358000ef          	jal	430 <memset>
  dc:	00198513          	addi	a0,s3,1
  e0:	00094683          	lbu	a3,0(s2)
  e4:	00869693          	slli	a3,a3,0x8
  e8:	00194783          	lbu	a5,1(s2)
  ec:	00f6e6b3          	or	a3,a3,a5
  f0:	00290793          	addi	a5,s2,2
  f4:	1e87f663          	bgeu	a5,s0,2e0 <lzfx_compress+0x25c>
  f8:	00090713          	mv	a4,s2
  fc:	00000813          	li	a6,0
 100:	000418b7          	lui	a7,0x41
 104:	38888893          	addi	a7,a7,904 # 41388 <htab>
 108:	02000313          	li	t1,32
 10c:	00002e37          	lui	t3,0x2
 110:	0e80006f          	j	1f8 <lzfx_compress+0x174>
 114:	00078813          	mv	a6,a5
 118:	ffe80793          	addi	a5,a6,-2
 11c:	00600693          	li	a3,6
 120:	02f6f663          	bgeu	a3,a5,14c <lzfx_compress+0xc8>
 124:	0085d693          	srli	a3,a1,0x8
 128:	fe068693          	addi	a3,a3,-32
 12c:	00de8023          	sb	a3,0(t4)
 130:	ff978793          	addi	a5,a5,-7
 134:	00fe80a3          	sb	a5,1(t4)
 138:	003e8513          	addi	a0,t4,3
 13c:	00be8123          	sb	a1,2(t4)
 140:	0240006f          	j	164 <lzfx_compress+0xe0>
 144:	00300813          	li	a6,3
 148:	00100793          	li	a5,1
 14c:	0085d693          	srli	a3,a1,0x8
 150:	00579793          	slli	a5,a5,0x5
 154:	00f687b3          	add	a5,a3,a5
 158:	00fe8023          	sb	a5,0(t4)
 15c:	002e8513          	addi	a0,t4,2
 160:	00be80a3          	sb	a1,1(t4)
 164:	00150513          	addi	a0,a0,1
 168:	fff80613          	addi	a2,a6,-1
 16c:	00c70633          	add	a2,a4,a2
 170:	00360793          	addi	a5,a2,3
 174:	0487f663          	bgeu	a5,s0,1c0 <lzfx_compress+0x13c>
 178:	00064783          	lbu	a5,0(a2)
 17c:	00879793          	slli	a5,a5,0x8
 180:	00164683          	lbu	a3,1(a2)
 184:	00d7e7b3          	or	a5,a5,a3
 188:	00879793          	slli	a5,a5,0x8
 18c:	00264683          	lbu	a3,2(a2)
 190:	00f6e6b3          	or	a3,a3,a5
 194:	000415b7          	lui	a1,0x41
 198:	00f7d793          	srli	a5,a5,0xf
 19c:	40d787b3          	sub	a5,a5,a3
 1a0:	1ff7f793          	andi	a5,a5,511
 1a4:	00279793          	slli	a5,a5,0x2
 1a8:	38858593          	addi	a1,a1,904 # 41388 <htab>
 1ac:	00f587b3          	add	a5,a1,a5
 1b0:	00c7a023          	sw	a2,0(a5)
 1b4:	01070733          	add	a4,a4,a6
 1b8:	00000813          	li	a6,0
 1bc:	0340006f          	j	1f0 <lzfx_compress+0x16c>
 1c0:	01070733          	add	a4,a4,a6
 1c4:	00000813          	li	a6,0
 1c8:	1200006f          	j	2e8 <lzfx_compress+0x264>
 1cc:	1e957a63          	bgeu	a0,s1,3c0 <lzfx_compress+0x33c>
 1d0:	00180813          	addi	a6,a6,1
 1d4:	00170613          	addi	a2,a4,1
 1d8:	00150593          	addi	a1,a0,1
 1dc:	00074703          	lbu	a4,0(a4)
 1e0:	00e50023          	sb	a4,0(a0)
 1e4:	0e680263          	beq	a6,t1,2c8 <lzfx_compress+0x244>
 1e8:	00058513          	mv	a0,a1
 1ec:	00060713          	mv	a4,a2
 1f0:	00270613          	addi	a2,a4,2
 1f4:	0e867a63          	bgeu	a2,s0,2e8 <lzfx_compress+0x264>
 1f8:	00869793          	slli	a5,a3,0x8
 1fc:	00274683          	lbu	a3,2(a4)
 200:	00f6e6b3          	or	a3,a3,a5
 204:	00f7d793          	srli	a5,a5,0xf
 208:	40d787b3          	sub	a5,a5,a3
 20c:	1ff7f793          	andi	a5,a5,511
 210:	00279793          	slli	a5,a5,0x2
 214:	011787b3          	add	a5,a5,a7
 218:	0007a603          	lw	a2,0(a5)
 21c:	00e7a023          	sw	a4,0(a5)
 220:	fae676e3          	bgeu	a2,a4,1cc <lzfx_compress+0x148>
 224:	40c705b3          	sub	a1,a4,a2
 228:	fff58593          	addi	a1,a1,-1
 22c:	fbc5f0e3          	bgeu	a1,t3,1cc <lzfx_compress+0x148>
 230:	00470793          	addi	a5,a4,4
 234:	f887fce3          	bgeu	a5,s0,1cc <lzfx_compress+0x148>
 238:	f8c97ae3          	bgeu	s2,a2,1cc <lzfx_compress+0x148>
 23c:	00064e83          	lbu	t4,0(a2)
 240:	00074783          	lbu	a5,0(a4)
 244:	f8fe94e3          	bne	t4,a5,1cc <lzfx_compress+0x148>
 248:	00164e83          	lbu	t4,1(a2)
 24c:	00174783          	lbu	a5,1(a4)
 250:	f6fe9ee3          	bne	t4,a5,1cc <lzfx_compress+0x148>
 254:	00264e83          	lbu	t4,2(a2)
 258:	00274783          	lbu	a5,2(a4)
 25c:	f6fe98e3          	bne	t4,a5,1cc <lzfx_compress+0x148>
 260:	40e406b3          	sub	a3,s0,a4
 264:	10a00793          	li	a5,266
 268:	00d7d463          	bge	a5,a3,270 <lzfx_compress+0x1ec>
 26c:	10a00693          	li	a3,266
 270:	ffe68f13          	addi	t5,a3,-2
 274:	010037b3          	snez	a5,a6
 278:	00378793          	addi	a5,a5,3
 27c:	00f507b3          	add	a5,a0,a5
 280:	1297f463          	bgeu	a5,s1,3a8 <lzfx_compress+0x324>
 284:	fff84793          	not	a5,a6
 288:	00f507b3          	add	a5,a0,a5
 28c:	fff80e93          	addi	t4,a6,-1
 290:	01d78023          	sb	t4,0(a5)
 294:	00183793          	seqz	a5,a6
 298:	40f50eb3          	sub	t4,a0,a5
 29c:	00300793          	li	a5,3
 2a0:	ebe7f2e3          	bgeu	a5,t5,144 <lzfx_compress+0xc0>
 2a4:	000f0813          	mv	a6,t5
 2a8:	00f60533          	add	a0,a2,a5
 2ac:	00f706b3          	add	a3,a4,a5
 2b0:	00054503          	lbu	a0,0(a0)
 2b4:	0006c683          	lbu	a3,0(a3)
 2b8:	e4d51ee3          	bne	a0,a3,114 <lzfx_compress+0x90>
 2bc:	00178793          	addi	a5,a5,1
 2c0:	fef814e3          	bne	a6,a5,2a8 <lzfx_compress+0x224>
 2c4:	e55ff06f          	j	118 <lzfx_compress+0x94>
 2c8:	01f00793          	li	a5,31
 2cc:	fef50023          	sb	a5,-32(a0)
 2d0:	00250513          	addi	a0,a0,2
 2d4:	00060713          	mv	a4,a2
 2d8:	00000813          	li	a6,0
 2dc:	f15ff06f          	j	1f0 <lzfx_compress+0x16c>
 2e0:	00090713          	mv	a4,s2
 2e4:	00000813          	li	a6,0
 2e8:	00350793          	addi	a5,a0,3
 2ec:	0ef4ec63          	bltu	s1,a5,3e4 <lzfx_compress+0x360>
 2f0:	06877c63          	bgeu	a4,s0,368 <lzfx_compress+0x2e4>
 2f4:	02000613          	li	a2,32
 2f8:	0080006f          	j	300 <lzfx_compress+0x27c>
 2fc:	00068513          	mv	a0,a3
 300:	00180813          	addi	a6,a6,1
 304:	00170713          	addi	a4,a4,1
 308:	00150693          	addi	a3,a0,1
 30c:	fff74783          	lbu	a5,-1(a4)
 310:	00f50023          	sb	a5,0(a0)
 314:	04c80063          	beq	a6,a2,354 <lzfx_compress+0x2d0>
 318:	fee412e3          	bne	s0,a4,2fc <lzfx_compress+0x278>
 31c:	fff84793          	not	a5,a6
 320:	00f687b3          	add	a5,a3,a5
 324:	fff80713          	addi	a4,a6,-1
 328:	00e78023          	sb	a4,0(a5)
 32c:	00183793          	seqz	a5,a6
 330:	40f686b3          	sub	a3,a3,a5
 334:	413686b3          	sub	a3,a3,s3
 338:	00da2023          	sw	a3,0(s4)
 33c:	00000513          	li	a0,0
 340:	01412483          	lw	s1,20(sp)
 344:	01012903          	lw	s2,16(sp)
 348:	00c12983          	lw	s3,12(sp)
 34c:	00812a03          	lw	s4,8(sp)
 350:	0840006f          	j	3d4 <lzfx_compress+0x350>
 354:	01f00793          	li	a5,31
 358:	fef50023          	sb	a5,-32(a0)
 35c:	00250693          	addi	a3,a0,2
 360:	00000813          	li	a6,0
 364:	fb5ff06f          	j	318 <lzfx_compress+0x294>
 368:	00050693          	mv	a3,a0
 36c:	fb1ff06f          	j	31c <lzfx_compress+0x298>
 370:	ffd00513          	li	a0,-3
 374:	0600006f          	j	3d4 <lzfx_compress+0x350>
 378:	ffd00513          	li	a0,-3
 37c:	01412483          	lw	s1,20(sp)
 380:	01012903          	lw	s2,16(sp)
 384:	00c12983          	lw	s3,12(sp)
 388:	00812a03          	lw	s4,8(sp)
 38c:	0480006f          	j	3d4 <lzfx_compress+0x350>
 390:	ffd00513          	li	a0,-3
 394:	01412483          	lw	s1,20(sp)
 398:	01012903          	lw	s2,16(sp)
 39c:	00c12983          	lw	s3,12(sp)
 3a0:	00812a03          	lw	s4,8(sp)
 3a4:	0300006f          	j	3d4 <lzfx_compress+0x350>
 3a8:	fff00513          	li	a0,-1
 3ac:	01412483          	lw	s1,20(sp)
 3b0:	01012903          	lw	s2,16(sp)
 3b4:	00c12983          	lw	s3,12(sp)
 3b8:	00812a03          	lw	s4,8(sp)
 3bc:	0180006f          	j	3d4 <lzfx_compress+0x350>
 3c0:	fff00513          	li	a0,-1
 3c4:	01412483          	lw	s1,20(sp)
 3c8:	01012903          	lw	s2,16(sp)
 3cc:	00c12983          	lw	s3,12(sp)
 3d0:	00812a03          	lw	s4,8(sp)
 3d4:	01c12083          	lw	ra,28(sp)
 3d8:	01812403          	lw	s0,24(sp)
 3dc:	02010113          	addi	sp,sp,32
 3e0:	00008067          	ret
 3e4:	fff00513          	li	a0,-1
 3e8:	01412483          	lw	s1,20(sp)
 3ec:	01012903          	lw	s2,16(sp)
 3f0:	00c12983          	lw	s3,12(sp)
 3f4:	00812a03          	lw	s4,8(sp)
 3f8:	fddff06f          	j	3d4 <lzfx_compress+0x350>

Disassembly of section .text.main:

000003fc <main>:
 3fc:	ff010113          	addi	sp,sp,-16
 400:	00112623          	sw	ra,12(sp)
 404:	c15ff0ef          	jal	18 <benchmark_main>
 408:	00000513          	li	a0,0
 40c:	00c12083          	lw	ra,12(sp)
 410:	01010113          	addi	sp,sp,16
 414:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000418 <getchar_uart>:
 418:	400007b7          	lui	a5,0x40000
 41c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 420:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000424 <putchar_uart>:
 424:	400007b7          	lui	a5,0x40000
 428:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 42c:	00008067          	ret

Disassembly of section .text.memset:

00000430 <memset>:
 430:	00050313          	mv	t1,a0
 434:	00060a63          	beqz	a2,448 <memset+0x18>
 438:	00b30023          	sb	a1,0(t1)
 43c:	fff60613          	addi	a2,a2,-1
 440:	00130313          	addi	t1,t1,1
 444:	fe061ae3          	bnez	a2,438 <memset+0x8>
 448:	00008067          	ret

