
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/Tea8/Tea8.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  34:	00112623          	sw	ra,12(sp)
  38:	110000ef          	jal	148 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.code:

0000004c <code>:
  4c:	00052683          	lw	a3,0(a0)
  50:	00452703          	lw	a4,4(a0)
  54:	0005af03          	lw	t5,0(a1)
  58:	0045ae83          	lw	t4,4(a1)
  5c:	0085ae03          	lw	t3,8(a1)
  60:	00c5a303          	lw	t1,12(a1)
  64:	00000613          	li	a2,0
  68:	9e3788b7          	lui	a7,0x9e378
  6c:	9b988893          	addi	a7,a7,-1607 # 9e3779b9 <IO_BASE+0x5e3779b9>
  70:	c6ef3837          	lui	a6,0xc6ef3
  74:	72080813          	addi	a6,a6,1824 # c6ef3720 <IO_BASE+0x86ef3720>
  78:	01160633          	add	a2,a2,a7
  7c:	00471793          	slli	a5,a4,0x4
  80:	01e787b3          	add	a5,a5,t5
  84:	00575593          	srli	a1,a4,0x5
  88:	01d585b3          	add	a1,a1,t4
  8c:	00b7c7b3          	xor	a5,a5,a1
  90:	00e605b3          	add	a1,a2,a4
  94:	00b7c7b3          	xor	a5,a5,a1
  98:	00f686b3          	add	a3,a3,a5
  9c:	00469793          	slli	a5,a3,0x4
  a0:	01c787b3          	add	a5,a5,t3
  a4:	0056d593          	srli	a1,a3,0x5
  a8:	006585b3          	add	a1,a1,t1
  ac:	00b7c7b3          	xor	a5,a5,a1
  b0:	00d605b3          	add	a1,a2,a3
  b4:	00b7c7b3          	xor	a5,a5,a1
  b8:	00f70733          	add	a4,a4,a5
  bc:	fb061ee3          	bne	a2,a6,78 <code+0x2c>
  c0:	00d52023          	sw	a3,0(a0)
  c4:	00e52223          	sw	a4,4(a0)
  c8:	00008067          	ret

Disassembly of section .text.decode:

000000cc <decode>:
  cc:	00052603          	lw	a2,0(a0)
  d0:	00452683          	lw	a3,4(a0)
  d4:	0085ae83          	lw	t4,8(a1)
  d8:	00c5ae03          	lw	t3,12(a1)
  dc:	0005a303          	lw	t1,0(a1)
  e0:	0045a883          	lw	a7,4(a1)
  e4:	c6ef3737          	lui	a4,0xc6ef3
  e8:	72070713          	addi	a4,a4,1824 # c6ef3720 <IO_BASE+0x86ef3720>
  ec:	61c88837          	lui	a6,0x61c88
  f0:	64780813          	addi	a6,a6,1607 # 61c88647 <IO_BASE+0x21c88647>
  f4:	00461793          	slli	a5,a2,0x4
  f8:	01d787b3          	add	a5,a5,t4
  fc:	00565593          	srli	a1,a2,0x5
 100:	01c585b3          	add	a1,a1,t3
 104:	00b7c7b3          	xor	a5,a5,a1
 108:	00e605b3          	add	a1,a2,a4
 10c:	00b7c7b3          	xor	a5,a5,a1
 110:	40f686b3          	sub	a3,a3,a5
 114:	00469793          	slli	a5,a3,0x4
 118:	006787b3          	add	a5,a5,t1
 11c:	0056d593          	srli	a1,a3,0x5
 120:	011585b3          	add	a1,a1,a7
 124:	00b7c7b3          	xor	a5,a5,a1
 128:	00e685b3          	add	a1,a3,a4
 12c:	00b7c7b3          	xor	a5,a5,a1
 130:	40f60633          	sub	a2,a2,a5
 134:	01070733          	add	a4,a4,a6
 138:	fa071ee3          	bnez	a4,f4 <decode+0x28>
 13c:	00c52023          	sw	a2,0(a0)
 140:	00d52223          	sw	a3,4(a0)
 144:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000148 <benchmark_main>:
 148:	fd010113          	addi	sp,sp,-48
 14c:	02112623          	sw	ra,44(sp)
 150:	02812423          	sw	s0,40(sp)
 154:	1dc00793          	li	a5,476
 158:	0007a603          	lw	a2,0(a5)
 15c:	0047a683          	lw	a3,4(a5)
 160:	0087a703          	lw	a4,8(a5)
 164:	00c7a783          	lw	a5,12(a5)
 168:	00c12823          	sw	a2,16(sp)
 16c:	00d12a23          	sw	a3,20(sp)
 170:	00e12c23          	sw	a4,24(sp)
 174:	00f12e23          	sw	a5,28(sp)
 178:	00200413          	li	s0,2
 17c:	e9dff0ef          	jal	18 <getchar_uart>
 180:	00a12423          	sw	a0,8(sp)
 184:	e95ff0ef          	jal	18 <getchar_uart>
 188:	00a12623          	sw	a0,12(sp)
 18c:	01010593          	addi	a1,sp,16
 190:	00810513          	addi	a0,sp,8
 194:	eb9ff0ef          	jal	4c <code>
 198:	00812503          	lw	a0,8(sp)
 19c:	e89ff0ef          	jal	24 <putchar_uart>
 1a0:	00c12503          	lw	a0,12(sp)
 1a4:	e81ff0ef          	jal	24 <putchar_uart>
 1a8:	01010593          	addi	a1,sp,16
 1ac:	00810513          	addi	a0,sp,8
 1b0:	f1dff0ef          	jal	cc <decode>
 1b4:	00812503          	lw	a0,8(sp)
 1b8:	e6dff0ef          	jal	24 <putchar_uart>
 1bc:	00c12503          	lw	a0,12(sp)
 1c0:	e65ff0ef          	jal	24 <putchar_uart>
 1c4:	fff40413          	addi	s0,s0,-1
 1c8:	fa041ae3          	bnez	s0,17c <benchmark_main+0x34>
 1cc:	02c12083          	lw	ra,44(sp)
 1d0:	02812403          	lw	s0,40(sp)
 1d4:	03010113          	addi	sp,sp,48
 1d8:	00008067          	ret
