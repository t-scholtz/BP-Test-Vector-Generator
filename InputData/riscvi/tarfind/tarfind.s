Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	2ac000ef          	jal	2b4 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	fd010113          	addi	sp,sp,-48 # 5ffd0 <seed+0x1f5b8>
  1c:	02112623          	sw	ra,44(sp)
  20:	02812423          	sw	s0,40(sp)
  24:	02912223          	sw	s1,36(sp)
  28:	03212023          	sw	s2,32(sp)
  2c:	01312e23          	sw	s3,28(sp)
  30:	01412c23          	sw	s4,24(sp)
  34:	01512a23          	sw	s5,20(sp)
  38:	01612823          	sw	s6,16(sp)
  3c:	01712623          	sw	s7,12(sp)
  40:	000015b7          	lui	a1,0x1
  44:	a0c58593          	addi	a1,a1,-1524 # a0c <__rodata_end+0x5c8>
  48:	00040537          	lui	a0,0x40
  4c:	00050513          	mv	a0,a0
  50:	1d0000ef          	jal	220 <init_heap_beebs>
  54:	00001537          	lui	a0,0x1
  58:	a0a50513          	addi	a0,a0,-1526 # a0a <__rodata_end+0x5c6>
  5c:	1ec000ef          	jal	248 <malloc_beebs>
  60:	00050913          	mv	s2,a0
  64:	00050993          	mv	s3,a0
  68:	00000a13          	li	s4,0
  6c:	03000a93          	li	s5,48
  70:	00a00b93          	li	s7,10
  74:	01c0006f          	j	90 <benchmark_main+0x78>
  78:	075b0e23          	sb	s5,124(s6)
  7c:	001a0a13          	addi	s4,s4,1
  80:	010a1a13          	slli	s4,s4,0x10
  84:	010a5a13          	srli	s4,s4,0x10
  88:	10198993          	addi	s3,s3,257
  8c:	057a0e63          	beq	s4,s7,e8 <benchmark_main+0xd0>
  90:	00098b13          	mv	s6,s3
  94:	10100613          	li	a2,257
  98:	00000593          	li	a1,0
  9c:	00098513          	mv	a0,s3
  a0:	388000ef          	jal	428 <memset>
  a4:	09598e23          	sb	s5,156(s3)
  a8:	00598493          	addi	s1,s3,5
  ac:	05e00593          	li	a1,94
  b0:	000a0513          	mv	a0,s4
  b4:	2b8000ef          	jal	36c <__umodsi3>
  b8:	01051513          	slli	a0,a0,0x10
  bc:	01055513          	srli	a0,a0,0x10
  c0:	00a484b3          	add	s1,s1,a0
  c4:	00098413          	mv	s0,s3
  c8:	0f8000ef          	jal	1c0 <rand_beebs>
  cc:	01a00593          	li	a1,26
  d0:	33c000ef          	jal	40c <__modsi3>
  d4:	04150513          	addi	a0,a0,65
  d8:	00a40023          	sb	a0,0(s0)
  dc:	00140413          	addi	s0,s0,1
  e0:	fe9414e3          	bne	s0,s1,c8 <benchmark_main+0xb0>
  e4:	f95ff06f          	j	78 <benchmark_main+0x60>
  e8:	00500493          	li	s1,5
  ec:	00000993          	li	s3,0
  f0:	00001437          	lui	s0,0x1
  f4:	a0a40413          	addi	s0,s0,-1526 # a0a <__rodata_end+0x5c6>
  f8:	00890433          	add	s0,s2,s0
  fc:	0600006f          	j	15c <benchmark_main+0x144>
 100:	00074783          	lbu	a5,0(a4)
 104:	02078e63          	beqz	a5,140 <benchmark_main+0x128>
 108:	10158593          	addi	a1,a1,257
 10c:	04858263          	beq	a1,s0,150 <benchmark_main+0x138>
 110:	00058613          	mv	a2,a1
 114:	0005c783          	lbu	a5,0(a1)
 118:	00050713          	mv	a4,a0
 11c:	fe0782e3          	beqz	a5,100 <benchmark_main+0xe8>
 120:	00074683          	lbu	a3,0(a4)
 124:	fe0682e3          	beqz	a3,108 <benchmark_main+0xf0>
 128:	fef690e3          	bne	a3,a5,108 <benchmark_main+0xf0>
 12c:	00160613          	addi	a2,a2,1
 130:	00170713          	addi	a4,a4,1
 134:	00064783          	lbu	a5,0(a2)
 138:	fe0794e3          	bnez	a5,120 <benchmark_main+0x108>
 13c:	fc5ff06f          	j	100 <benchmark_main+0xe8>
 140:	00198993          	addi	s3,s3,1
 144:	0ff9f993          	zext.b	s3,s3
 148:	00098513          	mv	a0,s3
 14c:	184000ef          	jal	2d0 <putchar_uart>
 150:	00148493          	addi	s1,s1,1
 154:	00a00793          	li	a5,10
 158:	02f48263          	beq	s1,a5,17c <benchmark_main+0x164>
 15c:	00a00593          	li	a1,10
 160:	00048513          	mv	a0,s1
 164:	2a8000ef          	jal	40c <__modsi3>
 168:	00851793          	slli	a5,a0,0x8
 16c:	00a787b3          	add	a5,a5,a0
 170:	00f90533          	add	a0,s2,a5
 174:	00090593          	mv	a1,s2
 178:	f99ff06f          	j	110 <benchmark_main+0xf8>
 17c:	00090513          	mv	a0,s2
 180:	130000ef          	jal	2b0 <free_beebs>
 184:	ffb98513          	addi	a0,s3,-5
 188:	00153513          	seqz	a0,a0
 18c:	03050513          	addi	a0,a0,48
 190:	140000ef          	jal	2d0 <putchar_uart>
 194:	02c12083          	lw	ra,44(sp)
 198:	02812403          	lw	s0,40(sp)
 19c:	02412483          	lw	s1,36(sp)
 1a0:	02012903          	lw	s2,32(sp)
 1a4:	01c12983          	lw	s3,28(sp)
 1a8:	01812a03          	lw	s4,24(sp)
 1ac:	01412a83          	lw	s5,20(sp)
 1b0:	01012b03          	lw	s6,16(sp)
 1b4:	00c12b83          	lw	s7,12(sp)
 1b8:	03010113          	addi	sp,sp,48
 1bc:	00008067          	ret

Disassembly of section .text.rand_beebs:

000001c0 <rand_beebs>:
 1c0:	000416b7          	lui	a3,0x41
 1c4:	a186a703          	lw	a4,-1512(a3) # 40a18 <seed>
 1c8:	00871793          	slli	a5,a4,0x8
 1cc:	40e787b3          	sub	a5,a5,a4
 1d0:	00379793          	slli	a5,a5,0x3
 1d4:	00e787b3          	add	a5,a5,a4
 1d8:	00779793          	slli	a5,a5,0x7
 1dc:	00e787b3          	add	a5,a5,a4
 1e0:	00379793          	slli	a5,a5,0x3
 1e4:	40e787b3          	sub	a5,a5,a4
 1e8:	00579613          	slli	a2,a5,0x5
 1ec:	00c78533          	add	a0,a5,a2
 1f0:	00251513          	slli	a0,a0,0x2
 1f4:	40e50533          	sub	a0,a0,a4
 1f8:	00251513          	slli	a0,a0,0x2
 1fc:	00e50533          	add	a0,a0,a4
 200:	000037b7          	lui	a5,0x3
 204:	03978793          	addi	a5,a5,57 # 3039 <__rodata_end+0x2bf5>
 208:	00f50533          	add	a0,a0,a5
 20c:	00151513          	slli	a0,a0,0x1
 210:	00155513          	srli	a0,a0,0x1
 214:	a0a6ac23          	sw	a0,-1512(a3)
 218:	01055513          	srli	a0,a0,0x10
 21c:	00008067          	ret

Disassembly of section .text.init_heap_beebs:

00000220 <init_heap_beebs>:
 220:	000417b7          	lui	a5,0x41
 224:	a007ac23          	sw	zero,-1512(a5) # 40a18 <seed>
 228:	000417b7          	lui	a5,0x41
 22c:	a007a623          	sw	zero,-1524(a5) # 40a0c <heap_requested>
 230:	000417b7          	lui	a5,0x41
 234:	a0a7aa23          	sw	a0,-1516(a5) # 40a14 <heap_ptr>
 238:	00b50533          	add	a0,a0,a1
 23c:	000417b7          	lui	a5,0x41
 240:	a0a7a823          	sw	a0,-1520(a5) # 40a10 <heap_end>
 244:	00008067          	ret

Disassembly of section .text.malloc_beebs:

00000248 <malloc_beebs>:
 248:	00050793          	mv	a5,a0
 24c:	04050a63          	beqz	a0,2a0 <malloc_beebs+0x58>
 250:	00041737          	lui	a4,0x41
 254:	a1472503          	lw	a0,-1516(a4) # 40a14 <heap_ptr>
 258:	00f50733          	add	a4,a0,a5
 25c:	000416b7          	lui	a3,0x41
 260:	a0c6a683          	lw	a3,-1524(a3) # 40a0c <heap_requested>
 264:	00d787b3          	add	a5,a5,a3
 268:	00377613          	andi	a2,a4,3
 26c:	00060a63          	beqz	a2,280 <malloc_beebs+0x38>
 270:	00400693          	li	a3,4
 274:	40c686b3          	sub	a3,a3,a2
 278:	00d70733          	add	a4,a4,a3
 27c:	00d787b3          	add	a5,a5,a3
 280:	000416b7          	lui	a3,0x41
 284:	a0f6a623          	sw	a5,-1524(a3) # 40a0c <heap_requested>
 288:	000417b7          	lui	a5,0x41
 28c:	a107a783          	lw	a5,-1520(a5) # 40a10 <heap_end>
 290:	00e7ec63          	bltu	a5,a4,2a8 <malloc_beebs+0x60>
 294:	000417b7          	lui	a5,0x41
 298:	a0e7aa23          	sw	a4,-1516(a5) # 40a14 <heap_ptr>
 29c:	00008067          	ret
 2a0:	00000513          	li	a0,0
 2a4:	00008067          	ret
 2a8:	00000513          	li	a0,0
 2ac:	00008067          	ret

Disassembly of section .text.free_beebs:

000002b0 <free_beebs>:
 2b0:	00008067          	ret

Disassembly of section .text.main:

000002b4 <main>:
 2b4:	ff010113          	addi	sp,sp,-16
 2b8:	00112623          	sw	ra,12(sp)
 2bc:	d5dff0ef          	jal	18 <benchmark_main>
 2c0:	00000513          	li	a0,0
 2c4:	00c12083          	lw	ra,12(sp)
 2c8:	01010113          	addi	sp,sp,16
 2cc:	00008067          	ret

Disassembly of section .text.putchar_uart:

000002d0 <putchar_uart>:
 2d0:	400007b7          	lui	a5,0x40000
 2d4:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 2d8:	00008067          	ret

Disassembly of section .text.__udiv_umod_si3:

000002dc <__udiv_umod_si3>:
 2dc:	00050713          	mv	a4,a0
 2e0:	02058c63          	beqz	a1,318 <__udiv_umod_si3+0x3c>
 2e4:	06a5fc63          	bgeu	a1,a0,35c <__udiv_umod_si3+0x80>
 2e8:	0205c463          	bltz	a1,310 <__udiv_umod_si3+0x34>
 2ec:	00100793          	li	a5,1
 2f0:	00179793          	slli	a5,a5,0x1
 2f4:	00159593          	slli	a1,a1,0x1
 2f8:	00e5f463          	bgeu	a1,a4,300 <__udiv_umod_si3+0x24>
 2fc:	fe05dae3          	bgez	a1,2f0 <__udiv_umod_si3+0x14>
 300:	04078863          	beqz	a5,350 <__udiv_umod_si3+0x74>
 304:	00070513          	mv	a0,a4
 308:	00000713          	li	a4,0
 30c:	0200006f          	j	32c <__udiv_umod_si3+0x50>
 310:	00100793          	li	a5,1
 314:	ff1ff06f          	j	304 <__udiv_umod_si3+0x28>
 318:	00058513          	mv	a0,a1
 31c:	00008067          	ret
 320:	0017d793          	srli	a5,a5,0x1
 324:	0015d593          	srli	a1,a1,0x1
 328:	00078e63          	beqz	a5,344 <__udiv_umod_si3+0x68>
 32c:	feb56ae3          	bltu	a0,a1,320 <__udiv_umod_si3+0x44>
 330:	40b50533          	sub	a0,a0,a1
 334:	00f70733          	add	a4,a4,a5
 338:	0017d793          	srli	a5,a5,0x1
 33c:	0015d593          	srli	a1,a1,0x1
 340:	fe0514e3          	bnez	a0,328 <__udiv_umod_si3+0x4c>
 344:	02060263          	beqz	a2,368 <__udiv_umod_si3+0x8c>
 348:	00070513          	mv	a0,a4
 34c:	00008067          	ret
 350:	00070513          	mv	a0,a4
 354:	00078713          	mv	a4,a5
 358:	fedff06f          	j	344 <__udiv_umod_si3+0x68>
 35c:	fe0504e3          	beqz	a0,344 <__udiv_umod_si3+0x68>
 360:	00100793          	li	a5,1
 364:	fa1ff06f          	j	304 <__udiv_umod_si3+0x28>
 368:	00008067          	ret

Disassembly of section .text.__umodsi3:

0000036c <__umodsi3>:
 36c:	ff010113          	addi	sp,sp,-16
 370:	00112623          	sw	ra,12(sp)
 374:	00000613          	li	a2,0
 378:	f65ff0ef          	jal	2dc <__udiv_umod_si3>
 37c:	00c12083          	lw	ra,12(sp)
 380:	01010113          	addi	sp,sp,16
 384:	00008067          	ret

Disassembly of section .text.__div_mod_si3:

00000388 <__div_mod_si3>:
 388:	06058e63          	beqz	a1,404 <__div_mod_si3+0x7c>
 38c:	ff010113          	addi	sp,sp,-16
 390:	00112623          	sw	ra,12(sp)
 394:	00812423          	sw	s0,8(sp)
 398:	00912223          	sw	s1,4(sp)
 39c:	01212023          	sw	s2,0(sp)
 3a0:	00060413          	mv	s0,a2
 3a4:	00000493          	li	s1,0
 3a8:	02054c63          	bltz	a0,3e0 <__div_mod_si3+0x58>
 3ac:	00000913          	li	s2,0
 3b0:	0205ce63          	bltz	a1,3ec <__div_mod_si3+0x64>
 3b4:	00040613          	mv	a2,s0
 3b8:	f25ff0ef          	jal	2dc <__udiv_umod_si3>
 3bc:	02040e63          	beqz	s0,3f8 <__div_mod_si3+0x70>
 3c0:	01248463          	beq	s1,s2,3c8 <__div_mod_si3+0x40>
 3c4:	40a00533          	neg	a0,a0
 3c8:	00c12083          	lw	ra,12(sp)
 3cc:	00812403          	lw	s0,8(sp)
 3d0:	00412483          	lw	s1,4(sp)
 3d4:	00012903          	lw	s2,0(sp)
 3d8:	01010113          	addi	sp,sp,16
 3dc:	00008067          	ret
 3e0:	40a00533          	neg	a0,a0
 3e4:	00100493          	li	s1,1
 3e8:	fc5ff06f          	j	3ac <__div_mod_si3+0x24>
 3ec:	40b005b3          	neg	a1,a1
 3f0:	00100913          	li	s2,1
 3f4:	fc1ff06f          	j	3b4 <__div_mod_si3+0x2c>
 3f8:	fc0488e3          	beqz	s1,3c8 <__div_mod_si3+0x40>
 3fc:	40a00533          	neg	a0,a0
 400:	fc9ff06f          	j	3c8 <__div_mod_si3+0x40>
 404:	00058513          	mv	a0,a1
 408:	00008067          	ret

Disassembly of section .text.__modsi3:

0000040c <__modsi3>:
 40c:	ff010113          	addi	sp,sp,-16
 410:	00112623          	sw	ra,12(sp)
 414:	00000613          	li	a2,0
 418:	f71ff0ef          	jal	388 <__div_mod_si3>
 41c:	00c12083          	lw	ra,12(sp)
 420:	01010113          	addi	sp,sp,16
 424:	00008067          	ret

Disassembly of section .text.memset:

00000428 <memset>:
 428:	00050313          	mv	t1,a0
 42c:	00060a63          	beqz	a2,440 <memset+0x18>
 430:	00b30023          	sb	a1,0(t1)
 434:	fff60613          	addi	a2,a2,-1
 438:	00130313          	addi	t1,t1,1
 43c:	fe061ae3          	bnez	a2,430 <memset+0x8>
 440:	00008067          	ret

