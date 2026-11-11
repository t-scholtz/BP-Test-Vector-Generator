
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/matmult-int/matmult-int.elf:     file format elf32-littleriscv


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
  38:	038000ef          	jal	70 <benchmark_main>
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

Disassembly of section .text.benchmark_main:

00000070 <benchmark_main>:
  70:	fe010113          	addi	sp,sp,-32
  74:	00112e23          	sw	ra,28(sp)
  78:	00812c23          	sw	s0,24(sp)
  7c:	00912a23          	sw	s1,20(sp)
  80:	01212823          	sw	s2,16(sp)
  84:	01312623          	sw	s3,12(sp)
  88:	01412423          	sw	s4,8(sp)
  8c:	f8dff0ef          	jal	18 <getchar_uart>
  90:	0ff57793          	zext.b	a5,a0
  94:	00040837          	lui	a6,0x40
  98:	19080813          	addi	a6,a6,400 # 40190 <ArrayA_ref>
  9c:	06480893          	addi	a7,a6,100
  a0:	000025b7          	lui	a1,0x2
  a4:	f9f58593          	addi	a1,a1,-97 # 1f9f <__rodata_end+0x1d53>
  a8:	00500513          	li	a0,5
  ac:	00c0006f          	j	b8 <benchmark_main+0x48>
  b0:	01480813          	addi	a6,a6,20
  b4:	03180c63          	beq	a6,a7,ec <benchmark_main+0x7c>
  b8:	00080613          	mv	a2,a6
  bc:	00000693          	li	a3,0
  c0:	00579713          	slli	a4,a5,0x5
  c4:	00f70733          	add	a4,a4,a5
  c8:	00271713          	slli	a4,a4,0x2
  cc:	00f707b3          	add	a5,a4,a5
  d0:	05178793          	addi	a5,a5,81
  d4:	02b7e7b3          	rem	a5,a5,a1
  d8:	00f62023          	sw	a5,0(a2)
  dc:	00168693          	addi	a3,a3,1
  e0:	00460613          	addi	a2,a2,4
  e4:	fca69ee3          	bne	a3,a0,c0 <benchmark_main+0x50>
  e8:	fc9ff06f          	j	b0 <benchmark_main+0x40>
  ec:	00040737          	lui	a4,0x40
  f0:	1ef72823          	sw	a5,496(a4) # 401f0 <ArrayA_ref+0x60>
  f4:	00040837          	lui	a6,0x40
  f8:	0c880813          	addi	a6,a6,200 # 400c8 <ArrayB_ref>
  fc:	06480893          	addi	a7,a6,100
 100:	000025b7          	lui	a1,0x2
 104:	f9f58593          	addi	a1,a1,-97 # 1f9f <__rodata_end+0x1d53>
 108:	00500513          	li	a0,5
 10c:	00080613          	mv	a2,a6
 110:	00000693          	li	a3,0
 114:	00579713          	slli	a4,a5,0x5
 118:	00f70733          	add	a4,a4,a5
 11c:	00271713          	slli	a4,a4,0x2
 120:	00f707b3          	add	a5,a4,a5
 124:	05178793          	addi	a5,a5,81
 128:	02b7e7b3          	rem	a5,a5,a1
 12c:	00f62023          	sw	a5,0(a2)
 130:	00168693          	addi	a3,a3,1
 134:	00460613          	addi	a2,a2,4
 138:	fca69ee3          	bne	a3,a0,114 <benchmark_main+0xa4>
 13c:	01480813          	addi	a6,a6,20
 140:	fd1816e3          	bne	a6,a7,10c <benchmark_main+0x9c>
 144:	00040737          	lui	a4,0x40
 148:	1ef72a23          	sw	a5,500(a4) # 401f4 <Seed>
 14c:	000404b7          	lui	s1,0x40
 150:	0c848713          	addi	a4,s1,200 # 400c8 <ArrayB_ref>
 154:	06f72023          	sw	a5,96(a4)
 158:	06400613          	li	a2,100
 15c:	000405b7          	lui	a1,0x40
 160:	19058593          	addi	a1,a1,400 # 40190 <ArrayA_ref>
 164:	00040437          	lui	s0,0x40
 168:	12c40513          	addi	a0,s0,300 # 4012c <ArrayA>
 16c:	ee1ff0ef          	jal	4c <memcpy>
 170:	06400613          	li	a2,100
 174:	0c848593          	addi	a1,s1,200
 178:	00040537          	lui	a0,0x40
 17c:	06450513          	addi	a0,a0,100 # 40064 <ArrayB>
 180:	ecdff0ef          	jal	4c <memcpy>
 184:	12c40313          	addi	t1,s0,300
 188:	00040eb7          	lui	t4,0x40
 18c:	000e8913          	mv	s2,t4
 190:	06430293          	addi	t0,t1,100
 194:	000e8e93          	mv	t4,t4
 198:	00040f37          	lui	t5,0x40
 19c:	064f0f13          	addi	t5,t5,100 # 40064 <ArrayB>
 1a0:	078f0e13          	addi	t3,t5,120
 1a4:	0100006f          	j	1b4 <benchmark_main+0x144>
 1a8:	01430313          	addi	t1,t1,20
 1ac:	014e8e93          	addi	t4,t4,20 # 40014 <ResultArray+0x14>
 1b0:	04530663          	beq	t1,t0,1fc <benchmark_main+0x18c>
 1b4:	064f0513          	addi	a0,t5,100
 1b8:	000e8813          	mv	a6,t4
 1bc:	00080893          	mv	a7,a6
 1c0:	f9c50793          	addi	a5,a0,-100
 1c4:	00030693          	mv	a3,t1
 1c8:	00000613          	li	a2,0
 1cc:	0006a703          	lw	a4,0(a3)
 1d0:	0007a583          	lw	a1,0(a5)
 1d4:	02b70733          	mul	a4,a4,a1
 1d8:	00e60633          	add	a2,a2,a4
 1dc:	00468693          	addi	a3,a3,4
 1e0:	01478793          	addi	a5,a5,20
 1e4:	fea794e3          	bne	a5,a0,1cc <benchmark_main+0x15c>
 1e8:	00c8a023          	sw	a2,0(a7)
 1ec:	00480813          	addi	a6,a6,4
 1f0:	00450513          	addi	a0,a0,4
 1f4:	fdc514e3          	bne	a0,t3,1bc <benchmark_main+0x14c>
 1f8:	fb1ff06f          	j	1a8 <benchmark_main+0x138>
 1fc:	06490a13          	addi	s4,s2,100
 200:	00500993          	li	s3,5
 204:	00090493          	mv	s1,s2
 208:	00000413          	li	s0,0
 20c:	0004a503          	lw	a0,0(s1)
 210:	e15ff0ef          	jal	24 <putchar_uart>
 214:	00140413          	addi	s0,s0,1
 218:	00448493          	addi	s1,s1,4
 21c:	ff3418e3          	bne	s0,s3,20c <benchmark_main+0x19c>
 220:	01490913          	addi	s2,s2,20
 224:	ff4910e3          	bne	s2,s4,204 <benchmark_main+0x194>
 228:	00000513          	li	a0,0
 22c:	01c12083          	lw	ra,28(sp)
 230:	01812403          	lw	s0,24(sp)
 234:	01412483          	lw	s1,20(sp)
 238:	01012903          	lw	s2,16(sp)
 23c:	00c12983          	lw	s3,12(sp)
 240:	00812a03          	lw	s4,8(sp)
 244:	02010113          	addi	sp,sp,32
 248:	00008067          	ret
