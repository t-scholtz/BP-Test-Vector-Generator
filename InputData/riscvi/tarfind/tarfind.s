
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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <search_off+0x1ff34>
  34:	00112623          	sw	ra,12(sp)
  38:	2d8000ef          	jal	310 <benchmark_main>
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
  c8:	fc010113          	addi	sp,sp,-64
  cc:	02112e23          	sw	ra,60(sp)
  d0:	02812c23          	sw	s0,56(sp)
  d4:	02912a23          	sw	s1,52(sp)
  d8:	03212823          	sw	s2,48(sp)
  dc:	03312623          	sw	s3,44(sp)
  e0:	03412423          	sw	s4,40(sp)
  e4:	03512223          	sw	s5,36(sp)
  e8:	03612023          	sw	s6,32(sp)
  ec:	01712e23          	sw	s7,28(sp)
  f0:	01812c23          	sw	s8,24(sp)
  f4:	01912a23          	sw	s9,20(sp)
  f8:	01a12823          	sw	s10,16(sp)
  fc:	01b12623          	sw	s11,12(sp)
 100:	000407b7          	lui	a5,0x40
 104:	0ac78793          	addi	a5,a5,172 # 400ac <heap_requested>
 108:	00040737          	lui	a4,0x40
 10c:	0af72823          	sw	a5,176(a4) # 400b0 <heap_end>
 110:	00040737          	lui	a4,0x40
 114:	0ac00693          	li	a3,172
 118:	0ad72623          	sw	a3,172(a4) # 400ac <heap_requested>
 11c:	00040737          	lui	a4,0x40
 120:	0af72a23          	sw	a5,180(a4) # 400b4 <heap_ptr>
 124:	00040b37          	lui	s6,0x40
 128:	000b0b13          	mv	s6,s6
 12c:	00000b93          	li	s7,0
 130:	03000c93          	li	s9,48
 134:	ffc00d93          	li	s11,-4
 138:	00040d37          	lui	s10,0x40
 13c:	00003ab7          	lui	s5,0x3
 140:	039a8a93          	addi	s5,s5,57 # 3039 <__rodata_end+0x2ccd>
 144:	80000a37          	lui	s4,0x80000
 148:	fffa0a13          	addi	s4,s4,-1 # 7fffffff <IO_BASE+0x3fffffff>
 14c:	000b0c13          	mv	s8,s6
 150:	03900613          	li	a2,57
 154:	00000593          	li	a1,0
 158:	000b0513          	mv	a0,s6
 15c:	ef1ff0ef          	jal	4c <memset>
 160:	41fbd793          	srai	a5,s7,0x1f
 164:	01d7d793          	srli	a5,a5,0x1d
 168:	00fb89b3          	add	s3,s7,a5
 16c:	0079f993          	andi	s3,s3,7
 170:	40f989b3          	sub	s3,s3,a5
 174:	039b0823          	sb	s9,48(s6) # 40030 <heap_u+0x30>
 178:	15b9c063          	blt	s3,s11,2b8 <benchmark_body+0x1f0>
 17c:	0b8d2403          	lw	s0,184(s10) # 400b8 <seed>
 180:	005b0913          	addi	s2,s6,5
 184:	01390933          	add	s2,s2,s3
 188:	000b0493          	mv	s1,s6
 18c:	00841793          	slli	a5,s0,0x8
 190:	408787b3          	sub	a5,a5,s0
 194:	00379793          	slli	a5,a5,0x3
 198:	008787b3          	add	a5,a5,s0
 19c:	00779793          	slli	a5,a5,0x7
 1a0:	008787b3          	add	a5,a5,s0
 1a4:	00379793          	slli	a5,a5,0x3
 1a8:	408787b3          	sub	a5,a5,s0
 1ac:	00579713          	slli	a4,a5,0x5
 1b0:	00e787b3          	add	a5,a5,a4
 1b4:	00279793          	slli	a5,a5,0x2
 1b8:	408787b3          	sub	a5,a5,s0
 1bc:	00279793          	slli	a5,a5,0x2
 1c0:	008787b3          	add	a5,a5,s0
 1c4:	015787b3          	add	a5,a5,s5
 1c8:	0147f433          	and	s0,a5,s4
 1cc:	01a00593          	li	a1,26
 1d0:	01045513          	srli	a0,s0,0x10
 1d4:	e95ff0ef          	jal	68 <__modsi3>
 1d8:	04150513          	addi	a0,a0,65
 1dc:	0ff57513          	zext.b	a0,a0
 1e0:	00a48023          	sb	a0,0(s1)
 1e4:	00148493          	addi	s1,s1,1
 1e8:	fb2492e3          	bne	s1,s2,18c <benchmark_body+0xc4>
 1ec:	0a8d2c23          	sw	s0,184(s10)
 1f0:	013c09b3          	add	s3,s8,s3
 1f4:	00a98223          	sb	a0,4(s3)
 1f8:	019c0e23          	sb	s9,28(s8)
 1fc:	001b8b93          	addi	s7,s7,1
 200:	00300793          	li	a5,3
 204:	00fb8663          	beq	s7,a5,210 <benchmark_body+0x148>
 208:	039b0b13          	addi	s6,s6,57
 20c:	f41ff06f          	j	14c <benchmark_body+0x84>
 210:	000407b7          	lui	a5,0x40
 214:	0bc7a903          	lw	s2,188(a5) # 400bc <search_off>
 218:	00397913          	andi	s2,s2,3
 21c:	00190413          	addi	s0,s2,1
 220:	00490913          	addi	s2,s2,4
 224:	00000993          	li	s3,0
 228:	00040a37          	lui	s4,0x40
 22c:	000a0a13          	mv	s4,s4
 230:	000407b7          	lui	a5,0x40
 234:	00078793          	mv	a5,a5
 238:	0ab78493          	addi	s1,a5,171 # 400ab <heap_u+0xab>
 23c:	0500006f          	j	28c <benchmark_body+0x1c4>
 240:	00074783          	lbu	a5,0(a4)
 244:	02078e63          	beqz	a5,280 <benchmark_body+0x1b8>
 248:	03958593          	addi	a1,a1,57
 24c:	02958c63          	beq	a1,s1,284 <benchmark_body+0x1bc>
 250:	00058613          	mv	a2,a1
 254:	0005c783          	lbu	a5,0(a1)
 258:	00050713          	mv	a4,a0
 25c:	fe0782e3          	beqz	a5,240 <benchmark_body+0x178>
 260:	00074683          	lbu	a3,0(a4)
 264:	fe0682e3          	beqz	a3,248 <benchmark_body+0x180>
 268:	fef690e3          	bne	a3,a5,248 <benchmark_body+0x180>
 26c:	00160613          	addi	a2,a2,1
 270:	00170713          	addi	a4,a4,1
 274:	00064783          	lbu	a5,0(a2)
 278:	fe0794e3          	bnez	a5,260 <benchmark_body+0x198>
 27c:	fc5ff06f          	j	240 <benchmark_body+0x178>
 280:	00198993          	addi	s3,s3,1
 284:	00140413          	addi	s0,s0,1
 288:	05240263          	beq	s0,s2,2cc <benchmark_body+0x204>
 28c:	00300593          	li	a1,3
 290:	00040513          	mv	a0,s0
 294:	dd5ff0ef          	jal	68 <__modsi3>
 298:	00351793          	slli	a5,a0,0x3
 29c:	40a787b3          	sub	a5,a5,a0
 2a0:	00379793          	slli	a5,a5,0x3
 2a4:	00a78533          	add	a0,a5,a0
 2a8:	01450533          	add	a0,a0,s4
 2ac:	000407b7          	lui	a5,0x40
 2b0:	00078593          	mv	a1,a5
 2b4:	f9dff06f          	j	250 <benchmark_body+0x188>
 2b8:	03000793          	li	a5,48
 2bc:	00fb0e23          	sb	a5,28(s6)
 2c0:	001b8b93          	addi	s7,s7,1
 2c4:	039b0b13          	addi	s6,s6,57
 2c8:	e85ff06f          	j	14c <benchmark_body+0x84>
 2cc:	ffd98513          	addi	a0,s3,-3
 2d0:	00153513          	seqz	a0,a0
 2d4:	03c12083          	lw	ra,60(sp)
 2d8:	03812403          	lw	s0,56(sp)
 2dc:	03412483          	lw	s1,52(sp)
 2e0:	03012903          	lw	s2,48(sp)
 2e4:	02c12983          	lw	s3,44(sp)
 2e8:	02812a03          	lw	s4,40(sp)
 2ec:	02412a83          	lw	s5,36(sp)
 2f0:	02012b03          	lw	s6,32(sp)
 2f4:	01c12b83          	lw	s7,28(sp)
 2f8:	01812c03          	lw	s8,24(sp)
 2fc:	01412c83          	lw	s9,20(sp)
 300:	01012d03          	lw	s10,16(sp)
 304:	00c12d83          	lw	s11,12(sp)
 308:	04010113          	addi	sp,sp,64
 30c:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000310 <benchmark_main>:
 310:	ff010113          	addi	sp,sp,-16
 314:	00112623          	sw	ra,12(sp)
 318:	00812423          	sw	s0,8(sp)
 31c:	cfdff0ef          	jal	18 <getchar_uart>
 320:	01151513          	slli	a0,a0,0x11
 324:	01155513          	srli	a0,a0,0x11
 328:	000407b7          	lui	a5,0x40
 32c:	0aa7ac23          	sw	a0,184(a5) # 400b8 <seed>
 330:	ce9ff0ef          	jal	18 <getchar_uart>
 334:	00357513          	andi	a0,a0,3
 338:	000407b7          	lui	a5,0x40
 33c:	0aa7ae23          	sw	a0,188(a5) # 400bc <search_off>
 340:	d89ff0ef          	jal	c8 <benchmark_body>
 344:	00050413          	mv	s0,a0
 348:	00300513          	li	a0,3
 34c:	cd9ff0ef          	jal	24 <putchar_uart>
 350:	00040513          	mv	a0,s0
 354:	cd1ff0ef          	jal	24 <putchar_uart>
 358:	00000513          	li	a0,0
 35c:	00c12083          	lw	ra,12(sp)
 360:	00812403          	lw	s0,8(sp)
 364:	01010113          	addi	sp,sp,16
 368:	00008067          	ret
