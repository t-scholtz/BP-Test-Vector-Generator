
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/matmult-int/matmult-int.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <Seed+0x1fdfc>
  34:	00112623          	sw	ra,12(sp)
  38:	0cc000ef          	jal	104 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.memcpy:

0000004c <memcpy>:
  4c:	02060063          	beqz	a2,6c <memcpy+0x20>
  50:	00c50633          	add	a2,a0,a2
  54:	00050793          	mv	a5,a0
  58:	00158593          	addi	a1,a1,1
  5c:	00178793          	addi	a5,a5,1
  60:	fff5c703          	lbu	a4,-1(a1)
  64:	fee78fa3          	sb	a4,-1(a5)
  68:	fef618e3          	bne	a2,a5,58 <memcpy+0xc>
  6c:	00008067          	ret

Disassembly of section .text.__mulsi3:

00000070 <__mulsi3>:
  70:	00050713          	mv	a4,a0
  74:	02000793          	li	a5,32
  78:	00000513          	li	a0,0
  7c:	0140006f          	j	90 <__mulsi3+0x20>
  80:	00171713          	slli	a4,a4,0x1
  84:	0015d593          	srli	a1,a1,0x1
  88:	fff78793          	addi	a5,a5,-1
  8c:	00078a63          	beqz	a5,a0 <__mulsi3+0x30>
  90:	0015f693          	andi	a3,a1,1
  94:	fe0686e3          	beqz	a3,80 <__mulsi3+0x10>
  98:	00e50533          	add	a0,a0,a4
  9c:	fe5ff06f          	j	80 <__mulsi3+0x10>
  a0:	00008067          	ret

Disassembly of section .text.__modsi3:

000000a4 <__modsi3>:
  a4:	04058a63          	beqz	a1,f8 <__modsi3+0x54>
  a8:	41f55793          	srai	a5,a0,0x1f
  ac:	00a7c733          	xor	a4,a5,a0
  b0:	40f70733          	sub	a4,a4,a5
  b4:	41f5d793          	srai	a5,a1,0x1f
  b8:	00b7c5b3          	xor	a1,a5,a1
  bc:	40f585b3          	sub	a1,a1,a5
  c0:	02000693          	li	a3,32
  c4:	00000793          	li	a5,0
  c8:	00c0006f          	j	d4 <__modsi3+0x30>
  cc:	fff68693          	addi	a3,a3,-1
  d0:	02068063          	beqz	a3,f0 <__modsi3+0x4c>
  d4:	00179793          	slli	a5,a5,0x1
  d8:	01f75613          	srli	a2,a4,0x1f
  dc:	00f667b3          	or	a5,a2,a5
  e0:	00171713          	slli	a4,a4,0x1
  e4:	feb7e4e3          	bltu	a5,a1,cc <__modsi3+0x28>
  e8:	40b787b3          	sub	a5,a5,a1
  ec:	fe1ff06f          	j	cc <__modsi3+0x28>
  f0:	00054663          	bltz	a0,fc <__modsi3+0x58>
  f4:	00078513          	mv	a0,a5
  f8:	00008067          	ret
  fc:	40f007b3          	neg	a5,a5
 100:	ff5ff06f          	j	f4 <__modsi3+0x50>

Disassembly of section .text.benchmark_main:

00000104 <benchmark_main>:
 104:	fc010113          	addi	sp,sp,-64
 108:	02112e23          	sw	ra,60(sp)
 10c:	02812c23          	sw	s0,56(sp)
 110:	02912a23          	sw	s1,52(sp)
 114:	03212823          	sw	s2,48(sp)
 118:	03312623          	sw	s3,44(sp)
 11c:	03412423          	sw	s4,40(sp)
 120:	03512223          	sw	s5,36(sp)
 124:	03612023          	sw	s6,32(sp)
 128:	01712e23          	sw	s7,28(sp)
 12c:	01812c23          	sw	s8,24(sp)
 130:	01912a23          	sw	s9,20(sp)
 134:	01a12823          	sw	s10,16(sp)
 138:	01b12623          	sw	s11,12(sp)
 13c:	eddff0ef          	jal	18 <getchar_uart>
 140:	0ff57513          	zext.b	a0,a0
 144:	00040a37          	lui	s4,0x40
 148:	190a0a13          	addi	s4,s4,400 # 40190 <ArrayA_ref>
 14c:	064a0a93          	addi	s5,s4,100
 150:	00002937          	lui	s2,0x2
 154:	f9f90913          	addi	s2,s2,-97 # 1f9f <__rodata_end+0x1c7f>
 158:	00500993          	li	s3,5
 15c:	00c0006f          	j	168 <benchmark_main+0x64>
 160:	014a0a13          	addi	s4,s4,20
 164:	035a0e63          	beq	s4,s5,1a0 <benchmark_main+0x9c>
 168:	000a0493          	mv	s1,s4
 16c:	00000413          	li	s0,0
 170:	00551793          	slli	a5,a0,0x5
 174:	00a787b3          	add	a5,a5,a0
 178:	00279793          	slli	a5,a5,0x2
 17c:	00a78533          	add	a0,a5,a0
 180:	00090593          	mv	a1,s2
 184:	05150513          	addi	a0,a0,81
 188:	f1dff0ef          	jal	a4 <__modsi3>
 18c:	00a4a023          	sw	a0,0(s1)
 190:	00140413          	addi	s0,s0,1
 194:	00448493          	addi	s1,s1,4
 198:	fd341ce3          	bne	s0,s3,170 <benchmark_main+0x6c>
 19c:	fc5ff06f          	j	160 <benchmark_main+0x5c>
 1a0:	000407b7          	lui	a5,0x40
 1a4:	1ea7a823          	sw	a0,496(a5) # 401f0 <ArrayA_ref+0x60>
 1a8:	00040a37          	lui	s4,0x40
 1ac:	0c8a0a13          	addi	s4,s4,200 # 400c8 <ArrayB_ref>
 1b0:	064a0a93          	addi	s5,s4,100
 1b4:	00002937          	lui	s2,0x2
 1b8:	f9f90913          	addi	s2,s2,-97 # 1f9f <__rodata_end+0x1c7f>
 1bc:	00500993          	li	s3,5
 1c0:	000a0493          	mv	s1,s4
 1c4:	00000413          	li	s0,0
 1c8:	00551793          	slli	a5,a0,0x5
 1cc:	00a787b3          	add	a5,a5,a0
 1d0:	00279793          	slli	a5,a5,0x2
 1d4:	00a78533          	add	a0,a5,a0
 1d8:	00090593          	mv	a1,s2
 1dc:	05150513          	addi	a0,a0,81
 1e0:	ec5ff0ef          	jal	a4 <__modsi3>
 1e4:	00a4a023          	sw	a0,0(s1)
 1e8:	00140413          	addi	s0,s0,1
 1ec:	00448493          	addi	s1,s1,4
 1f0:	fd341ce3          	bne	s0,s3,1c8 <benchmark_main+0xc4>
 1f4:	014a0a13          	addi	s4,s4,20
 1f8:	fd5a14e3          	bne	s4,s5,1c0 <benchmark_main+0xbc>
 1fc:	000407b7          	lui	a5,0x40
 200:	1ea7aa23          	sw	a0,500(a5) # 401f4 <Seed>
 204:	00040437          	lui	s0,0x40
 208:	0c840793          	addi	a5,s0,200 # 400c8 <ArrayB_ref>
 20c:	06a7a023          	sw	a0,96(a5)
 210:	06400613          	li	a2,100
 214:	000405b7          	lui	a1,0x40
 218:	19058593          	addi	a1,a1,400 # 40190 <ArrayA_ref>
 21c:	00040b37          	lui	s6,0x40
 220:	12cb0513          	addi	a0,s6,300 # 4012c <ArrayA>
 224:	e29ff0ef          	jal	4c <memcpy>
 228:	06400613          	li	a2,100
 22c:	0c840593          	addi	a1,s0,200
 230:	00040537          	lui	a0,0x40
 234:	06450513          	addi	a0,a0,100 # 40064 <ArrayB>
 238:	e15ff0ef          	jal	4c <memcpy>
 23c:	12cb0b13          	addi	s6,s6,300
 240:	00040cb7          	lui	s9,0x40
 244:	000c8c13          	mv	s8,s9
 248:	064b0d93          	addi	s11,s6,100
 24c:	000c8c93          	mv	s9,s9
 250:	00040d37          	lui	s10,0x40
 254:	064d0d13          	addi	s10,s10,100 # 40064 <ArrayB>
 258:	078d0b93          	addi	s7,s10,120
 25c:	0100006f          	j	26c <benchmark_main+0x168>
 260:	014b0b13          	addi	s6,s6,20
 264:	014c8c93          	addi	s9,s9,20 # 40014 <ResultArray+0x14>
 268:	05bb0663          	beq	s6,s11,2b4 <benchmark_main+0x1b0>
 26c:	064d0993          	addi	s3,s10,100
 270:	000c8a13          	mv	s4,s9
 274:	000a0a93          	mv	s5,s4
 278:	f9c98413          	addi	s0,s3,-100
 27c:	000b0493          	mv	s1,s6
 280:	00000913          	li	s2,0
 284:	00042583          	lw	a1,0(s0)
 288:	0004a503          	lw	a0,0(s1)
 28c:	de5ff0ef          	jal	70 <__mulsi3>
 290:	00a90933          	add	s2,s2,a0
 294:	00448493          	addi	s1,s1,4
 298:	01440413          	addi	s0,s0,20
 29c:	ff3414e3          	bne	s0,s3,284 <benchmark_main+0x180>
 2a0:	012aa023          	sw	s2,0(s5)
 2a4:	004a0a13          	addi	s4,s4,4
 2a8:	00498993          	addi	s3,s3,4
 2ac:	fd7994e3          	bne	s3,s7,274 <benchmark_main+0x170>
 2b0:	fb1ff06f          	j	260 <benchmark_main+0x15c>
 2b4:	064c0993          	addi	s3,s8,100
 2b8:	00500913          	li	s2,5
 2bc:	000c0493          	mv	s1,s8
 2c0:	00000413          	li	s0,0
 2c4:	0004a503          	lw	a0,0(s1)
 2c8:	d5dff0ef          	jal	24 <putchar_uart>
 2cc:	00140413          	addi	s0,s0,1
 2d0:	00448493          	addi	s1,s1,4
 2d4:	ff2418e3          	bne	s0,s2,2c4 <benchmark_main+0x1c0>
 2d8:	014c0c13          	addi	s8,s8,20
 2dc:	ff3c10e3          	bne	s8,s3,2bc <benchmark_main+0x1b8>
 2e0:	00000513          	li	a0,0
 2e4:	03c12083          	lw	ra,60(sp)
 2e8:	03812403          	lw	s0,56(sp)
 2ec:	03412483          	lw	s1,52(sp)
 2f0:	03012903          	lw	s2,48(sp)
 2f4:	02c12983          	lw	s3,44(sp)
 2f8:	02812a03          	lw	s4,40(sp)
 2fc:	02412a83          	lw	s5,36(sp)
 300:	02012b03          	lw	s6,32(sp)
 304:	01c12b83          	lw	s7,28(sp)
 308:	01812c03          	lw	s8,24(sp)
 30c:	01412c83          	lw	s9,20(sp)
 310:	01012d03          	lw	s10,16(sp)
 314:	00c12d83          	lw	s11,12(sp)
 318:	04010113          	addi	sp,sp,64
 31c:	00008067          	ret
