
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/lzfx_comp/lzfx_comp.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <htab+0x1fff0>
  34:	00112623          	sw	ra,12(sp)
  38:	3a8000ef          	jal	3e0 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.memset:

0000004c <memset>:
  4c:	00060c63          	beqz	a2,64 <memset+0x18>
  50:	00c50633          	add	a2,a0,a2
  54:	00050793          	mv	a5,a0
  58:	00178793          	addi	a5,a5,1
  5c:	feb78fa3          	sb	a1,-1(a5)
  60:	fef61ce3          	bne	a2,a5,58 <memset+0xc>
  64:	00008067          	ret

Disassembly of section .text.lzfx_compress:

00000068 <lzfx_compress>:
  68:	fe010113          	addi	sp,sp,-32
  6c:	00112e23          	sw	ra,28(sp)
  70:	00812c23          	sw	s0,24(sp)
  74:	00b50433          	add	s0,a0,a1
  78:	2c068e63          	beqz	a3,354 <lzfx_compress+0x2ec>
  7c:	00912a23          	sw	s1,20(sp)
  80:	01212823          	sw	s2,16(sp)
  84:	01312623          	sw	s3,12(sp)
  88:	01412423          	sw	s4,8(sp)
  8c:	00050913          	mv	s2,a0
  90:	00060993          	mv	s3,a2
  94:	00068a13          	mv	s4,a3
  98:	0006a483          	lw	s1,0(a3)
  9c:	009604b3          	add	s1,a2,s1
  a0:	2a050e63          	beqz	a0,35c <lzfx_compress+0x2f4>
  a4:	2c060863          	beqz	a2,374 <lzfx_compress+0x30c>
  a8:	00001637          	lui	a2,0x1
  ac:	80060613          	addi	a2,a2,-2048 # 800 <__rodata_end+0x344>
  b0:	00000593          	li	a1,0
  b4:	00040537          	lui	a0,0x40
  b8:	00050513          	mv	a0,a0
  bc:	f91ff0ef          	jal	4c <memset>
  c0:	00198513          	addi	a0,s3,1
  c4:	00094683          	lbu	a3,0(s2)
  c8:	00869693          	slli	a3,a3,0x8
  cc:	00194783          	lbu	a5,1(s2)
  d0:	00f6e6b3          	or	a3,a3,a5
  d4:	00290793          	addi	a5,s2,2
  d8:	1e87f663          	bgeu	a5,s0,2c4 <lzfx_compress+0x25c>
  dc:	00090713          	mv	a4,s2
  e0:	00000813          	li	a6,0
  e4:	000408b7          	lui	a7,0x40
  e8:	00088893          	mv	a7,a7
  ec:	02000313          	li	t1,32
  f0:	00002e37          	lui	t3,0x2
  f4:	0e80006f          	j	1dc <lzfx_compress+0x174>
  f8:	00078813          	mv	a6,a5
  fc:	ffe80793          	addi	a5,a6,-2
 100:	00600693          	li	a3,6
 104:	02f6f663          	bgeu	a3,a5,130 <lzfx_compress+0xc8>
 108:	0085d693          	srli	a3,a1,0x8
 10c:	fe068693          	addi	a3,a3,-32
 110:	00de8023          	sb	a3,0(t4)
 114:	ff978793          	addi	a5,a5,-7
 118:	00fe80a3          	sb	a5,1(t4)
 11c:	003e8513          	addi	a0,t4,3
 120:	00be8123          	sb	a1,2(t4)
 124:	0240006f          	j	148 <lzfx_compress+0xe0>
 128:	00300813          	li	a6,3
 12c:	00100793          	li	a5,1
 130:	0085d693          	srli	a3,a1,0x8
 134:	00579793          	slli	a5,a5,0x5
 138:	00f687b3          	add	a5,a3,a5
 13c:	00fe8023          	sb	a5,0(t4)
 140:	002e8513          	addi	a0,t4,2
 144:	00be80a3          	sb	a1,1(t4)
 148:	00150513          	addi	a0,a0,1 # 40001 <htab+0x1>
 14c:	fff80613          	addi	a2,a6,-1
 150:	00c70633          	add	a2,a4,a2
 154:	00360793          	addi	a5,a2,3
 158:	0487f663          	bgeu	a5,s0,1a4 <lzfx_compress+0x13c>
 15c:	00064783          	lbu	a5,0(a2)
 160:	00879793          	slli	a5,a5,0x8
 164:	00164683          	lbu	a3,1(a2)
 168:	00d7e7b3          	or	a5,a5,a3
 16c:	00879793          	slli	a5,a5,0x8
 170:	00264683          	lbu	a3,2(a2)
 174:	00f6e6b3          	or	a3,a3,a5
 178:	000405b7          	lui	a1,0x40
 17c:	00f7d793          	srli	a5,a5,0xf
 180:	40d787b3          	sub	a5,a5,a3
 184:	1ff7f793          	andi	a5,a5,511
 188:	00279793          	slli	a5,a5,0x2
 18c:	00058593          	mv	a1,a1
 190:	00f587b3          	add	a5,a1,a5
 194:	00c7a023          	sw	a2,0(a5)
 198:	01070733          	add	a4,a4,a6
 19c:	00000813          	li	a6,0
 1a0:	0340006f          	j	1d4 <lzfx_compress+0x16c>
 1a4:	01070733          	add	a4,a4,a6
 1a8:	00000813          	li	a6,0
 1ac:	1200006f          	j	2cc <lzfx_compress+0x264>
 1b0:	1e957a63          	bgeu	a0,s1,3a4 <lzfx_compress+0x33c>
 1b4:	00180813          	addi	a6,a6,1
 1b8:	00170613          	addi	a2,a4,1
 1bc:	00150593          	addi	a1,a0,1
 1c0:	00074703          	lbu	a4,0(a4)
 1c4:	00e50023          	sb	a4,0(a0)
 1c8:	0e680263          	beq	a6,t1,2ac <lzfx_compress+0x244>
 1cc:	00058513          	mv	a0,a1
 1d0:	00060713          	mv	a4,a2
 1d4:	00270613          	addi	a2,a4,2
 1d8:	0e867a63          	bgeu	a2,s0,2cc <lzfx_compress+0x264>
 1dc:	00869793          	slli	a5,a3,0x8
 1e0:	00274683          	lbu	a3,2(a4)
 1e4:	00f6e6b3          	or	a3,a3,a5
 1e8:	00f7d793          	srli	a5,a5,0xf
 1ec:	40d787b3          	sub	a5,a5,a3
 1f0:	1ff7f793          	andi	a5,a5,511
 1f4:	00279793          	slli	a5,a5,0x2
 1f8:	011787b3          	add	a5,a5,a7
 1fc:	0007a603          	lw	a2,0(a5)
 200:	00e7a023          	sw	a4,0(a5)
 204:	fae676e3          	bgeu	a2,a4,1b0 <lzfx_compress+0x148>
 208:	40c705b3          	sub	a1,a4,a2
 20c:	fff58593          	addi	a1,a1,-1 # 3ffff <__rodata_end+0x3fb43>
 210:	fbc5f0e3          	bgeu	a1,t3,1b0 <lzfx_compress+0x148>
 214:	00470793          	addi	a5,a4,4
 218:	f887fce3          	bgeu	a5,s0,1b0 <lzfx_compress+0x148>
 21c:	f8c97ae3          	bgeu	s2,a2,1b0 <lzfx_compress+0x148>
 220:	00064e83          	lbu	t4,0(a2)
 224:	00074783          	lbu	a5,0(a4)
 228:	f8fe94e3          	bne	t4,a5,1b0 <lzfx_compress+0x148>
 22c:	00164e83          	lbu	t4,1(a2)
 230:	00174783          	lbu	a5,1(a4)
 234:	f6fe9ee3          	bne	t4,a5,1b0 <lzfx_compress+0x148>
 238:	00264e83          	lbu	t4,2(a2)
 23c:	00274783          	lbu	a5,2(a4)
 240:	f6fe98e3          	bne	t4,a5,1b0 <lzfx_compress+0x148>
 244:	40e406b3          	sub	a3,s0,a4
 248:	10a00793          	li	a5,266
 24c:	00d7d463          	bge	a5,a3,254 <lzfx_compress+0x1ec>
 250:	10a00693          	li	a3,266
 254:	ffe68f13          	addi	t5,a3,-2
 258:	010037b3          	snez	a5,a6
 25c:	00378793          	addi	a5,a5,3
 260:	00f507b3          	add	a5,a0,a5
 264:	1297f463          	bgeu	a5,s1,38c <lzfx_compress+0x324>
 268:	fff84793          	not	a5,a6
 26c:	00f507b3          	add	a5,a0,a5
 270:	fff80e93          	addi	t4,a6,-1
 274:	01d78023          	sb	t4,0(a5)
 278:	00183793          	seqz	a5,a6
 27c:	40f50eb3          	sub	t4,a0,a5
 280:	00300793          	li	a5,3
 284:	ebe7f2e3          	bgeu	a5,t5,128 <lzfx_compress+0xc0>
 288:	000f0813          	mv	a6,t5
 28c:	00f60533          	add	a0,a2,a5
 290:	00f706b3          	add	a3,a4,a5
 294:	00054503          	lbu	a0,0(a0)
 298:	0006c683          	lbu	a3,0(a3)
 29c:	e4d51ee3          	bne	a0,a3,f8 <lzfx_compress+0x90>
 2a0:	00178793          	addi	a5,a5,1
 2a4:	fef814e3          	bne	a6,a5,28c <lzfx_compress+0x224>
 2a8:	e55ff06f          	j	fc <lzfx_compress+0x94>
 2ac:	01f00793          	li	a5,31
 2b0:	fef50023          	sb	a5,-32(a0)
 2b4:	00250513          	addi	a0,a0,2
 2b8:	00060713          	mv	a4,a2
 2bc:	00000813          	li	a6,0
 2c0:	f15ff06f          	j	1d4 <lzfx_compress+0x16c>
 2c4:	00090713          	mv	a4,s2
 2c8:	00000813          	li	a6,0
 2cc:	00350793          	addi	a5,a0,3
 2d0:	0ef4ec63          	bltu	s1,a5,3c8 <lzfx_compress+0x360>
 2d4:	06877c63          	bgeu	a4,s0,34c <lzfx_compress+0x2e4>
 2d8:	02000613          	li	a2,32
 2dc:	0080006f          	j	2e4 <lzfx_compress+0x27c>
 2e0:	00068513          	mv	a0,a3
 2e4:	00180813          	addi	a6,a6,1
 2e8:	00170713          	addi	a4,a4,1
 2ec:	00150693          	addi	a3,a0,1
 2f0:	fff74783          	lbu	a5,-1(a4)
 2f4:	00f50023          	sb	a5,0(a0)
 2f8:	04c80063          	beq	a6,a2,338 <lzfx_compress+0x2d0>
 2fc:	fee412e3          	bne	s0,a4,2e0 <lzfx_compress+0x278>
 300:	fff84793          	not	a5,a6
 304:	00f687b3          	add	a5,a3,a5
 308:	fff80713          	addi	a4,a6,-1
 30c:	00e78023          	sb	a4,0(a5)
 310:	00183793          	seqz	a5,a6
 314:	40f686b3          	sub	a3,a3,a5
 318:	413686b3          	sub	a3,a3,s3
 31c:	00da2023          	sw	a3,0(s4)
 320:	00000513          	li	a0,0
 324:	01412483          	lw	s1,20(sp)
 328:	01012903          	lw	s2,16(sp)
 32c:	00c12983          	lw	s3,12(sp)
 330:	00812a03          	lw	s4,8(sp)
 334:	0840006f          	j	3b8 <lzfx_compress+0x350>
 338:	01f00793          	li	a5,31
 33c:	fef50023          	sb	a5,-32(a0)
 340:	00250693          	addi	a3,a0,2
 344:	00000813          	li	a6,0
 348:	fb5ff06f          	j	2fc <lzfx_compress+0x294>
 34c:	00050693          	mv	a3,a0
 350:	fb1ff06f          	j	300 <lzfx_compress+0x298>
 354:	ffd00513          	li	a0,-3
 358:	0600006f          	j	3b8 <lzfx_compress+0x350>
 35c:	ffd00513          	li	a0,-3
 360:	01412483          	lw	s1,20(sp)
 364:	01012903          	lw	s2,16(sp)
 368:	00c12983          	lw	s3,12(sp)
 36c:	00812a03          	lw	s4,8(sp)
 370:	0480006f          	j	3b8 <lzfx_compress+0x350>
 374:	ffd00513          	li	a0,-3
 378:	01412483          	lw	s1,20(sp)
 37c:	01012903          	lw	s2,16(sp)
 380:	00c12983          	lw	s3,12(sp)
 384:	00812a03          	lw	s4,8(sp)
 388:	0300006f          	j	3b8 <lzfx_compress+0x350>
 38c:	fff00513          	li	a0,-1
 390:	01412483          	lw	s1,20(sp)
 394:	01012903          	lw	s2,16(sp)
 398:	00c12983          	lw	s3,12(sp)
 39c:	00812a03          	lw	s4,8(sp)
 3a0:	0180006f          	j	3b8 <lzfx_compress+0x350>
 3a4:	fff00513          	li	a0,-1
 3a8:	01412483          	lw	s1,20(sp)
 3ac:	01012903          	lw	s2,16(sp)
 3b0:	00c12983          	lw	s3,12(sp)
 3b4:	00812a03          	lw	s4,8(sp)
 3b8:	01c12083          	lw	ra,28(sp)
 3bc:	01812403          	lw	s0,24(sp)
 3c0:	02010113          	addi	sp,sp,32
 3c4:	00008067          	ret
 3c8:	fff00513          	li	a0,-1
 3cc:	01412483          	lw	s1,20(sp)
 3d0:	01012903          	lw	s2,16(sp)
 3d4:	00c12983          	lw	s3,12(sp)
 3d8:	00812a03          	lw	s4,8(sp)
 3dc:	fddff06f          	j	3b8 <lzfx_compress+0x350>

Disassembly of section .text.benchmark_main:

000003e0 <benchmark_main>:
 3e0:	ee010113          	addi	sp,sp,-288
 3e4:	10112e23          	sw	ra,284(sp)
 3e8:	10812c23          	sw	s0,280(sp)
 3ec:	10912a23          	sw	s1,276(sp)
 3f0:	0c800413          	li	s0,200
 3f4:	00812223          	sw	s0,4(sp)
 3f8:	0c800613          	li	a2,200
 3fc:	00000593          	li	a1,0
 400:	00810513          	addi	a0,sp,8
 404:	c49ff0ef          	jal	4c <memset>
 408:	00812223          	sw	s0,4(sp)
 40c:	04000613          	li	a2,64
 410:	00000593          	li	a1,0
 414:	0d010513          	addi	a0,sp,208
 418:	c35ff0ef          	jal	4c <memset>
 41c:	0d010413          	addi	s0,sp,208
 420:	11010493          	addi	s1,sp,272
 424:	bf5ff0ef          	jal	18 <getchar_uart>
 428:	00a40023          	sb	a0,0(s0)
 42c:	00140413          	addi	s0,s0,1
 430:	fe941ae3          	bne	s0,s1,424 <benchmark_main+0x44>
 434:	00410693          	addi	a3,sp,4
 438:	00810613          	addi	a2,sp,8
 43c:	04000593          	li	a1,64
 440:	0d010513          	addi	a0,sp,208
 444:	c25ff0ef          	jal	68 <lzfx_compress>
 448:	04051863          	bnez	a0,498 <benchmark_main+0xb8>
 44c:	11212823          	sw	s2,272(sp)
 450:	00412703          	lw	a4,4(sp)
 454:	00810793          	addi	a5,sp,8
 458:	0d010913          	addi	s2,sp,208
 45c:	00078413          	mv	s0,a5
 460:	00100493          	li	s1,1
 464:	40f484b3          	sub	s1,s1,a5
 468:	02070463          	beqz	a4,490 <benchmark_main+0xb0>
 46c:	00044503          	lbu	a0,0(s0)
 470:	bb5ff0ef          	jal	24 <putchar_uart>
 474:	008487b3          	add	a5,s1,s0
 478:	00412703          	lw	a4,4(sp)
 47c:	02e7f263          	bgeu	a5,a4,4a0 <benchmark_main+0xc0>
 480:	00140413          	addi	s0,s0,1
 484:	ff2414e3          	bne	s0,s2,46c <benchmark_main+0x8c>
 488:	11012903          	lw	s2,272(sp)
 48c:	0180006f          	j	4a4 <benchmark_main+0xc4>
 490:	11012903          	lw	s2,272(sp)
 494:	0100006f          	j	4a4 <benchmark_main+0xc4>
 498:	b8dff0ef          	jal	24 <putchar_uart>
 49c:	0080006f          	j	4a4 <benchmark_main+0xc4>
 4a0:	11012903          	lw	s2,272(sp)
 4a4:	00000513          	li	a0,0
 4a8:	11c12083          	lw	ra,284(sp)
 4ac:	11812403          	lw	s0,280(sp)
 4b0:	11412483          	lw	s1,276(sp)
 4b4:	12010113          	addi	sp,sp,288
 4b8:	00008067          	ret
