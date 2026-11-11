
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/tarfind/tarfind.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <search_off+0x1fe88>
  34:	00112623          	sw	ra,12(sp)
  38:	310000ef          	jal	348 <benchmark_main>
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

Disassembly of section .text.__modsi3:

00000068 <__modsi3>:
  68:	04058a63          	beqz	a1,bc <__modsi3+0x54>
  6c:	41f55793          	srai	a5,a0,0x1f
  70:	00a7c733          	xor	a4,a5,a0
  74:	40f70733          	sub	a4,a4,a5
  78:	41f5d793          	srai	a5,a1,0x1f
  7c:	00b7c5b3          	xor	a1,a5,a1
  80:	40f585b3          	sub	a1,a1,a5
  84:	02000693          	li	a3,32
  88:	00000793          	li	a5,0
  8c:	00c0006f          	j	98 <__modsi3+0x30>
  90:	fff68693          	addi	a3,a3,-1
  94:	02068063          	beqz	a3,b4 <__modsi3+0x4c>
  98:	00179793          	slli	a5,a5,0x1
  9c:	01f75613          	srli	a2,a4,0x1f
  a0:	00f667b3          	or	a5,a2,a5
  a4:	00171713          	slli	a4,a4,0x1
  a8:	feb7e4e3          	bltu	a5,a1,90 <__modsi3+0x28>
  ac:	40b787b3          	sub	a5,a5,a1
  b0:	fe1ff06f          	j	90 <__modsi3+0x28>
  b4:	00054663          	bltz	a0,c0 <__modsi3+0x58>
  b8:	00078513          	mv	a0,a5
  bc:	00008067          	ret
  c0:	40f007b3          	neg	a5,a5
  c4:	ff5ff06f          	j	b8 <__modsi3+0x50>

Disassembly of section .text.benchmark_body:

000000c8 <benchmark_body>:
  c8:	fb010113          	addi	sp,sp,-80
  cc:	04112623          	sw	ra,76(sp)
  d0:	04812423          	sw	s0,72(sp)
  d4:	04912223          	sw	s1,68(sp)
  d8:	05212023          	sw	s2,64(sp)
  dc:	03312e23          	sw	s3,60(sp)
  e0:	03412c23          	sw	s4,56(sp)
  e4:	03512a23          	sw	s5,52(sp)
  e8:	03612823          	sw	s6,48(sp)
  ec:	03712623          	sw	s7,44(sp)
  f0:	03812423          	sw	s8,40(sp)
  f4:	03912223          	sw	s9,36(sp)
  f8:	03a12023          	sw	s10,32(sp)
  fc:	01b12e23          	sw	s11,28(sp)
 100:	00200793          	li	a5,2
 104:	00f12423          	sw	a5,8(sp)
 108:	000407b7          	lui	a5,0x40
 10c:	15878793          	addi	a5,a5,344 # 40158 <heap_requested>
 110:	00f12623          	sw	a5,12(sp)
 114:	00040db7          	lui	s11,0x40
 118:	000407b7          	lui	a5,0x40
 11c:	00078793          	mv	a5,a5
 120:	15678c13          	addi	s8,a5,342 # 40156 <heap_u+0x156>
 124:	1c00006f          	j	2e4 <benchmark_body+0x21c>
 128:	00074783          	lbu	a5,0(a4)
 12c:	02078e63          	beqz	a5,168 <benchmark_body+0xa0>
 130:	03958593          	addi	a1,a1,57
 134:	03858c63          	beq	a1,s8,16c <benchmark_body+0xa4>
 138:	00058613          	mv	a2,a1
 13c:	0005c783          	lbu	a5,0(a1)
 140:	00050713          	mv	a4,a0
 144:	fe0782e3          	beqz	a5,128 <benchmark_body+0x60>
 148:	00074683          	lbu	a3,0(a4)
 14c:	fe0682e3          	beqz	a3,130 <benchmark_body+0x68>
 150:	fef690e3          	bne	a3,a5,130 <benchmark_body+0x68>
 154:	00160613          	addi	a2,a2,1
 158:	00170713          	addi	a4,a4,1
 15c:	00064783          	lbu	a5,0(a2)
 160:	fe0794e3          	bnez	a5,148 <benchmark_body+0x80>
 164:	fc5ff06f          	j	128 <benchmark_body+0x60>
 168:	00190913          	addi	s2,s2,1
 16c:	00140413          	addi	s0,s0,1
 170:	02940a63          	beq	s0,s1,1a4 <benchmark_body+0xdc>
 174:	00600593          	li	a1,6
 178:	00040513          	mv	a0,s0
 17c:	eedff0ef          	jal	68 <__modsi3>
 180:	00351793          	slli	a5,a0,0x3
 184:	40a787b3          	sub	a5,a5,a0
 188:	00379793          	slli	a5,a5,0x3
 18c:	00a78533          	add	a0,a5,a0
 190:	000407b7          	lui	a5,0x40
 194:	00078713          	mv	a4,a5
 198:	00e50533          	add	a0,a0,a4
 19c:	00078593          	mv	a1,a5
 1a0:	f99ff06f          	j	138 <benchmark_body+0x70>
 1a4:	00412783          	lw	a5,4(sp)
 1a8:	fff78793          	addi	a5,a5,-1 # 3ffff <__rodata_end+0x3fc5b>
 1ac:	00f12223          	sw	a5,4(sp)
 1b0:	12078263          	beqz	a5,2d4 <benchmark_body+0x20c>
 1b4:	000407b7          	lui	a5,0x40
 1b8:	00c12703          	lw	a4,12(sp)
 1bc:	14e7ae23          	sw	a4,348(a5) # 4015c <heap_end>
 1c0:	000407b7          	lui	a5,0x40
 1c4:	15800693          	li	a3,344
 1c8:	14d7ac23          	sw	a3,344(a5) # 40158 <heap_requested>
 1cc:	000407b7          	lui	a5,0x40
 1d0:	16e7a023          	sw	a4,352(a5) # 40160 <heap_ptr>
 1d4:	000407b7          	lui	a5,0x40
 1d8:	00078b13          	mv	s6,a5
 1dc:	00000b93          	li	s7,0
 1e0:	03000d13          	li	s10,48
 1e4:	00003ab7          	lui	s5,0x3
 1e8:	039a8a93          	addi	s5,s5,57 # 3039 <__rodata_end+0x2c95>
 1ec:	80000a37          	lui	s4,0x80000
 1f0:	fffa0a13          	addi	s4,s4,-1 # 7fffffff <IO_BASE+0x3fffffff>
 1f4:	000b0c93          	mv	s9,s6
 1f8:	03900613          	li	a2,57
 1fc:	00000593          	li	a1,0
 200:	000b0513          	mv	a0,s6
 204:	e49ff0ef          	jal	4c <memset>
 208:	41fbd793          	srai	a5,s7,0x1f
 20c:	01d7d793          	srli	a5,a5,0x1d
 210:	00fb89b3          	add	s3,s7,a5
 214:	0079f993          	andi	s3,s3,7
 218:	40f989b3          	sub	s3,s3,a5
 21c:	03ab0823          	sb	s10,48(s6)
 220:	ffc00793          	li	a5,-4
 224:	0cf9c663          	blt	s3,a5,2f0 <benchmark_body+0x228>
 228:	164da403          	lw	s0,356(s11) # 40164 <seed>
 22c:	005b0913          	addi	s2,s6,5
 230:	01390933          	add	s2,s2,s3
 234:	000b0493          	mv	s1,s6
 238:	00841793          	slli	a5,s0,0x8
 23c:	408787b3          	sub	a5,a5,s0
 240:	00379793          	slli	a5,a5,0x3
 244:	008787b3          	add	a5,a5,s0
 248:	00779793          	slli	a5,a5,0x7
 24c:	008787b3          	add	a5,a5,s0
 250:	00379793          	slli	a5,a5,0x3
 254:	408787b3          	sub	a5,a5,s0
 258:	00579713          	slli	a4,a5,0x5
 25c:	00e787b3          	add	a5,a5,a4
 260:	00279793          	slli	a5,a5,0x2
 264:	408787b3          	sub	a5,a5,s0
 268:	00279793          	slli	a5,a5,0x2
 26c:	008787b3          	add	a5,a5,s0
 270:	015787b3          	add	a5,a5,s5
 274:	0147f433          	and	s0,a5,s4
 278:	01a00593          	li	a1,26
 27c:	01045513          	srli	a0,s0,0x10
 280:	de9ff0ef          	jal	68 <__modsi3>
 284:	04150513          	addi	a0,a0,65
 288:	0ff57513          	zext.b	a0,a0
 28c:	00a48023          	sb	a0,0(s1)
 290:	00148493          	addi	s1,s1,1
 294:	fb2492e3          	bne	s1,s2,238 <benchmark_body+0x170>
 298:	168da223          	sw	s0,356(s11)
 29c:	013c89b3          	add	s3,s9,s3
 2a0:	00a98223          	sb	a0,4(s3)
 2a4:	01ac8e23          	sb	s10,28(s9)
 2a8:	001b8b93          	addi	s7,s7,1
 2ac:	039b0b13          	addi	s6,s6,57
 2b0:	00600793          	li	a5,6
 2b4:	f4fb90e3          	bne	s7,a5,1f4 <benchmark_body+0x12c>
 2b8:	000407b7          	lui	a5,0x40
 2bc:	1687a483          	lw	s1,360(a5) # 40168 <search_off>
 2c0:	0034f493          	andi	s1,s1,3
 2c4:	00348413          	addi	s0,s1,3
 2c8:	00848493          	addi	s1,s1,8
 2cc:	00000913          	li	s2,0
 2d0:	ea5ff06f          	j	174 <benchmark_body+0xac>
 2d4:	00812783          	lw	a5,8(sp)
 2d8:	fff78793          	addi	a5,a5,-1
 2dc:	00f12423          	sw	a5,8(sp)
 2e0:	02078263          	beqz	a5,304 <benchmark_body+0x23c>
 2e4:	00200793          	li	a5,2
 2e8:	00f12223          	sw	a5,4(sp)
 2ec:	ec9ff06f          	j	1b4 <benchmark_body+0xec>
 2f0:	03000793          	li	a5,48
 2f4:	00fb0e23          	sb	a5,28(s6)
 2f8:	001b8b93          	addi	s7,s7,1
 2fc:	039b0b13          	addi	s6,s6,57
 300:	ef5ff06f          	j	1f4 <benchmark_body+0x12c>
 304:	ffb90513          	addi	a0,s2,-5
 308:	00153513          	seqz	a0,a0
 30c:	04c12083          	lw	ra,76(sp)
 310:	04812403          	lw	s0,72(sp)
 314:	04412483          	lw	s1,68(sp)
 318:	04012903          	lw	s2,64(sp)
 31c:	03c12983          	lw	s3,60(sp)
 320:	03812a03          	lw	s4,56(sp)
 324:	03412a83          	lw	s5,52(sp)
 328:	03012b03          	lw	s6,48(sp)
 32c:	02c12b83          	lw	s7,44(sp)
 330:	02812c03          	lw	s8,40(sp)
 334:	02412c83          	lw	s9,36(sp)
 338:	02012d03          	lw	s10,32(sp)
 33c:	01c12d83          	lw	s11,28(sp)
 340:	05010113          	addi	sp,sp,80
 344:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000348 <benchmark_main>:
 348:	ff010113          	addi	sp,sp,-16
 34c:	00112623          	sw	ra,12(sp)
 350:	00812423          	sw	s0,8(sp)
 354:	cc5ff0ef          	jal	18 <getchar_uart>
 358:	01151513          	slli	a0,a0,0x11
 35c:	01155513          	srli	a0,a0,0x11
 360:	000407b7          	lui	a5,0x40
 364:	16a7a223          	sw	a0,356(a5) # 40164 <seed>
 368:	cb1ff0ef          	jal	18 <getchar_uart>
 36c:	00357513          	andi	a0,a0,3
 370:	000407b7          	lui	a5,0x40
 374:	16a7a423          	sw	a0,360(a5) # 40168 <search_off>
 378:	d51ff0ef          	jal	c8 <benchmark_body>
 37c:	00050413          	mv	s0,a0
 380:	00500513          	li	a0,5
 384:	ca1ff0ef          	jal	24 <putchar_uart>
 388:	00040513          	mv	a0,s0
 38c:	c99ff0ef          	jal	24 <putchar_uart>
 390:	00000513          	li	a0,0
 394:	00c12083          	lw	ra,12(sp)
 398:	00812403          	lw	s0,8(sp)
 39c:	01010113          	addi	sp,sp,16
 3a0:	00008067          	ret
