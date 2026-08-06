Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	1a0000ef          	jal	1a8 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.code:

00000018 <code>:
  18:	00052683          	lw	a3,0(a0)
  1c:	00452703          	lw	a4,4(a0)
  20:	0005af03          	lw	t5,0(a1)
  24:	0045ae83          	lw	t4,4(a1)
  28:	0085ae03          	lw	t3,8(a1)
  2c:	00c5a303          	lw	t1,12(a1)
  30:	00000613          	li	a2,0
  34:	9e3788b7          	lui	a7,0x9e378
  38:	9b988893          	addi	a7,a7,-1607 # 9e3779b9 <IO_BASE+0x5e3779b9>
  3c:	c6ef3837          	lui	a6,0xc6ef3
  40:	72080813          	addi	a6,a6,1824 # c6ef3720 <IO_BASE+0x86ef3720>
  44:	01160633          	add	a2,a2,a7
  48:	00471793          	slli	a5,a4,0x4
  4c:	01e787b3          	add	a5,a5,t5
  50:	00575593          	srli	a1,a4,0x5
  54:	01d585b3          	add	a1,a1,t4
  58:	00b7c7b3          	xor	a5,a5,a1
  5c:	00e605b3          	add	a1,a2,a4
  60:	00b7c7b3          	xor	a5,a5,a1
  64:	00f686b3          	add	a3,a3,a5
  68:	00469793          	slli	a5,a3,0x4
  6c:	01c787b3          	add	a5,a5,t3
  70:	0056d593          	srli	a1,a3,0x5
  74:	006585b3          	add	a1,a1,t1
  78:	00b7c7b3          	xor	a5,a5,a1
  7c:	00d605b3          	add	a1,a2,a3
  80:	00b7c7b3          	xor	a5,a5,a1
  84:	00f70733          	add	a4,a4,a5
  88:	fb061ee3          	bne	a2,a6,44 <code+0x2c>
  8c:	00d52023          	sw	a3,0(a0)
  90:	00e52223          	sw	a4,4(a0)
  94:	00008067          	ret

Disassembly of section .text.decode:

00000098 <decode>:
  98:	00052603          	lw	a2,0(a0)
  9c:	00452683          	lw	a3,4(a0)
  a0:	0085ae83          	lw	t4,8(a1)
  a4:	00c5ae03          	lw	t3,12(a1)
  a8:	0005a303          	lw	t1,0(a1)
  ac:	0045a883          	lw	a7,4(a1)
  b0:	c6ef3737          	lui	a4,0xc6ef3
  b4:	72070713          	addi	a4,a4,1824 # c6ef3720 <IO_BASE+0x86ef3720>
  b8:	61c88837          	lui	a6,0x61c88
  bc:	64780813          	addi	a6,a6,1607 # 61c88647 <IO_BASE+0x21c88647>
  c0:	00461793          	slli	a5,a2,0x4
  c4:	01d787b3          	add	a5,a5,t4
  c8:	00565593          	srli	a1,a2,0x5
  cc:	01c585b3          	add	a1,a1,t3
  d0:	00b7c7b3          	xor	a5,a5,a1
  d4:	00e605b3          	add	a1,a2,a4
  d8:	00b7c7b3          	xor	a5,a5,a1
  dc:	40f686b3          	sub	a3,a3,a5
  e0:	00469793          	slli	a5,a3,0x4
  e4:	006787b3          	add	a5,a5,t1
  e8:	0056d593          	srli	a1,a3,0x5
  ec:	011585b3          	add	a1,a1,a7
  f0:	00b7c7b3          	xor	a5,a5,a1
  f4:	00e685b3          	add	a1,a3,a4
  f8:	00b7c7b3          	xor	a5,a5,a1
  fc:	40f60633          	sub	a2,a2,a5
 100:	01070733          	add	a4,a4,a6
 104:	fa071ee3          	bnez	a4,c0 <decode+0x28>
 108:	00c52023          	sw	a2,0(a0)
 10c:	00d52223          	sw	a3,4(a0)
 110:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000114 <benchmark_main>:
 114:	fd010113          	addi	sp,sp,-48 # 5ffd0 <__heap_start+0x1ffd0>
 118:	02112623          	sw	ra,44(sp)
 11c:	02812423          	sw	s0,40(sp)
 120:	1dc00793          	li	a5,476
 124:	0007a603          	lw	a2,0(a5)
 128:	0047a683          	lw	a3,4(a5)
 12c:	0087a703          	lw	a4,8(a5)
 130:	00c7a783          	lw	a5,12(a5)
 134:	00c12823          	sw	a2,16(sp)
 138:	00d12a23          	sw	a3,20(sp)
 13c:	00e12c23          	sw	a4,24(sp)
 140:	00f12e23          	sw	a5,28(sp)
 144:	00200413          	li	s0,2
 148:	07c000ef          	jal	1c4 <getchar_uart>
 14c:	00a12423          	sw	a0,8(sp)
 150:	074000ef          	jal	1c4 <getchar_uart>
 154:	00a12623          	sw	a0,12(sp)
 158:	01010593          	addi	a1,sp,16
 15c:	00810513          	addi	a0,sp,8
 160:	eb9ff0ef          	jal	18 <code>
 164:	00812503          	lw	a0,8(sp)
 168:	068000ef          	jal	1d0 <putchar_uart>
 16c:	00c12503          	lw	a0,12(sp)
 170:	060000ef          	jal	1d0 <putchar_uart>
 174:	01010593          	addi	a1,sp,16
 178:	00810513          	addi	a0,sp,8
 17c:	f1dff0ef          	jal	98 <decode>
 180:	00812503          	lw	a0,8(sp)
 184:	04c000ef          	jal	1d0 <putchar_uart>
 188:	00c12503          	lw	a0,12(sp)
 18c:	044000ef          	jal	1d0 <putchar_uart>
 190:	fff40413          	addi	s0,s0,-1
 194:	fa041ae3          	bnez	s0,148 <benchmark_main+0x34>
 198:	02c12083          	lw	ra,44(sp)
 19c:	02812403          	lw	s0,40(sp)
 1a0:	03010113          	addi	sp,sp,48
 1a4:	00008067          	ret

Disassembly of section .text.main:

000001a8 <main>:
 1a8:	ff010113          	addi	sp,sp,-16
 1ac:	00112623          	sw	ra,12(sp)
 1b0:	f65ff0ef          	jal	114 <benchmark_main>
 1b4:	00000513          	li	a0,0
 1b8:	00c12083          	lw	ra,12(sp)
 1bc:	01010113          	addi	sp,sp,16
 1c0:	00008067          	ret

Disassembly of section .text.getchar_uart:

000001c4 <getchar_uart>:
 1c4:	400007b7          	lui	a5,0x40000
 1c8:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 1cc:	00008067          	ret

Disassembly of section .text.putchar_uart:

000001d0 <putchar_uart>:
 1d0:	400007b7          	lui	a5,0x40000
 1d4:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 1d8:	00008067          	ret

Disassembly of section .rodata:

000001dc <__rodata_start>:
 1dc:	0000007b          	.insn	4, 0x007b
 1e0:	01c8                	.insn	2, 0x01c8
 1e2:	0000                	.insn	2, 0x
 1e4:	0315                	.insn	2, 0x0315
 1e6:	0000                	.insn	2, 0x
 1e8:	000003f3          	.insn	4, 0x03f3

