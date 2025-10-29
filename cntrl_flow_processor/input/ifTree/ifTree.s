
./build/programs/ifTree/ifTree.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	2cc000ef          	jal	2d4 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <helper_branch>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	fea42623          	sw	a0,-20(s0)
  2c:	feb42423          	sw	a1,-24(s0)
  30:	fec42783          	lw	a5,-20(s0)
  34:	04079863          	bnez	a5,84 <helper_branch+0x6c>
  38:	00a00513          	li	a0,10
  3c:	2e8000ef          	jal	324 <putchar_uart>
  40:	fe842783          	lw	a5,-24(s0)
  44:	00079a63          	bnez	a5,58 <helper_branch+0x40>
  48:	00b00513          	li	a0,11
  4c:	2d8000ef          	jal	324 <putchar_uart>
  50:	00000793          	li	a5,0
  54:	07c0006f          	j	d0 <helper_branch+0xb8>
  58:	fe842783          	lw	a5,-24(s0)
  5c:	00f05863          	blez	a5,6c <helper_branch+0x54>
  60:	00000513          	li	a0,0
  64:	2c0000ef          	jal	324 <putchar_uart>
  68:	00c0006f          	j	74 <helper_branch+0x5c>
  6c:	00100513          	li	a0,1
  70:	2b4000ef          	jal	324 <putchar_uart>
  74:	00c00513          	li	a0,12
  78:	2ac000ef          	jal	324 <putchar_uart>
  7c:	00100793          	li	a5,1
  80:	0500006f          	j	d0 <helper_branch+0xb8>
  84:	fec42783          	lw	a5,-20(s0)
  88:	0207d863          	bgez	a5,b8 <helper_branch+0xa0>
  8c:	fe842783          	lw	a5,-24(s0)
  90:	0017f793          	andi	a5,a5,1
  94:	00078a63          	beqz	a5,a8 <helper_branch+0x90>
  98:	00d00513          	li	a0,13
  9c:	288000ef          	jal	324 <putchar_uart>
  a0:	fff00793          	li	a5,-1
  a4:	02c0006f          	j	d0 <helper_branch+0xb8>
  a8:	00e00513          	li	a0,14
  ac:	278000ef          	jal	324 <putchar_uart>
  b0:	ffe00793          	li	a5,-2
  b4:	01c0006f          	j	d0 <helper_branch+0xb8>
  b8:	fec42703          	lw	a4,-20(s0)
  bc:	fe842783          	lw	a5,-24(s0)
  c0:	00e7d663          	bge	a5,a4,cc <helper_branch+0xb4>
  c4:	00200793          	li	a5,2
  c8:	0080006f          	j	d0 <helper_branch+0xb8>
  cc:	00300793          	li	a5,3
  d0:	00078513          	mv	a0,a5
  d4:	01c12083          	lw	ra,28(sp)
  d8:	01812403          	lw	s0,24(sp)
  dc:	02010113          	addi	sp,sp,32
  e0:	00008067          	ret

000000e4 <benchmark_main>:
  e4:	fe010113          	addi	sp,sp,-32
  e8:	00112e23          	sw	ra,28(sp)
  ec:	00812c23          	sw	s0,24(sp)
  f0:	02010413          	addi	s0,sp,32
  f4:	20c000ef          	jal	300 <getchar_uart>
  f8:	fea42623          	sw	a0,-20(s0)
  fc:	204000ef          	jal	300 <getchar_uart>
 100:	fea42423          	sw	a0,-24(s0)
 104:	fec42703          	lw	a4,-20(s0)
 108:	fe842783          	lw	a5,-24(s0)
 10c:	00f71863          	bne	a4,a5,11c <benchmark_main+0x38>
 110:	00100513          	li	a0,1
 114:	210000ef          	jal	324 <putchar_uart>
 118:	00c0006f          	j	124 <benchmark_main+0x40>
 11c:	00200513          	li	a0,2
 120:	204000ef          	jal	324 <putchar_uart>
 124:	fec42783          	lw	a5,-20(s0)
 128:	00079663          	bnez	a5,134 <benchmark_main+0x50>
 12c:	00300513          	li	a0,3
 130:	1f4000ef          	jal	324 <putchar_uart>
 134:	fec42783          	lw	a5,-20(s0)
 138:	0007d863          	bgez	a5,148 <benchmark_main+0x64>
 13c:	00400513          	li	a0,4
 140:	1e4000ef          	jal	324 <putchar_uart>
 144:	0140006f          	j	158 <benchmark_main+0x74>
 148:	fec42783          	lw	a5,-20(s0)
 14c:	00f05663          	blez	a5,158 <benchmark_main+0x74>
 150:	00500513          	li	a0,5
 154:	1d0000ef          	jal	324 <putchar_uart>
 158:	fec42703          	lw	a4,-20(s0)
 15c:	06300793          	li	a5,99
 160:	00e7d863          	bge	a5,a4,170 <benchmark_main+0x8c>
 164:	00600513          	li	a0,6
 168:	1bc000ef          	jal	324 <putchar_uart>
 16c:	00c0006f          	j	178 <benchmark_main+0x94>
 170:	00700513          	li	a0,7
 174:	1b0000ef          	jal	324 <putchar_uart>
 178:	fe842703          	lw	a4,-24(s0)
 17c:	06300793          	li	a5,99
 180:	00e7d863          	bge	a5,a4,190 <benchmark_main+0xac>
 184:	00800513          	li	a0,8
 188:	19c000ef          	jal	324 <putchar_uart>
 18c:	00c0006f          	j	198 <benchmark_main+0xb4>
 190:	00900513          	li	a0,9
 194:	190000ef          	jal	324 <putchar_uart>
 198:	fec42703          	lw	a4,-20(s0)
 19c:	fe842783          	lw	a5,-24(s0)
 1a0:	02e7d263          	bge	a5,a4,1c4 <benchmark_main+0xe0>
 1a4:	fec42703          	lw	a4,-20(s0)
 1a8:	fe842783          	lw	a5,-24(s0)
 1ac:	40f70733          	sub	a4,a4,a5
 1b0:	06400793          	li	a5,100
 1b4:	00e7d863          	bge	a5,a4,1c4 <benchmark_main+0xe0>
 1b8:	01400513          	li	a0,20
 1bc:	168000ef          	jal	324 <putchar_uart>
 1c0:	0380006f          	j	1f8 <benchmark_main+0x114>
 1c4:	fe842703          	lw	a4,-24(s0)
 1c8:	fec42783          	lw	a5,-20(s0)
 1cc:	02e7d263          	bge	a5,a4,1f0 <benchmark_main+0x10c>
 1d0:	fe842703          	lw	a4,-24(s0)
 1d4:	fec42783          	lw	a5,-20(s0)
 1d8:	40f70733          	sub	a4,a4,a5
 1dc:	06400793          	li	a5,100
 1e0:	00e7d863          	bge	a5,a4,1f0 <benchmark_main+0x10c>
 1e4:	01500513          	li	a0,21
 1e8:	13c000ef          	jal	324 <putchar_uart>
 1ec:	00c0006f          	j	1f8 <benchmark_main+0x114>
 1f0:	01600513          	li	a0,22
 1f4:	130000ef          	jal	324 <putchar_uart>
 1f8:	fec42703          	lw	a4,-20(s0)
 1fc:	fe842783          	lw	a5,-24(s0)
 200:	00f747b3          	xor	a5,a4,a5
 204:	0077f793          	andi	a5,a5,7
 208:	00500713          	li	a4,5
 20c:	06f76063          	bltu	a4,a5,26c <benchmark_main+0x188>
 210:	00279713          	slli	a4,a5,0x2
 214:	35400793          	li	a5,852
 218:	00f707b3          	add	a5,a4,a5
 21c:	0007a783          	lw	a5,0(a5)
 220:	00078067          	jr	a5
 224:	01e00513          	li	a0,30
 228:	0fc000ef          	jal	324 <putchar_uart>
 22c:	04c0006f          	j	278 <benchmark_main+0x194>
 230:	01f00513          	li	a0,31
 234:	0f0000ef          	jal	324 <putchar_uart>
 238:	0400006f          	j	278 <benchmark_main+0x194>
 23c:	02000513          	li	a0,32
 240:	0e4000ef          	jal	324 <putchar_uart>
 244:	0340006f          	j	278 <benchmark_main+0x194>
 248:	02100513          	li	a0,33
 24c:	0d8000ef          	jal	324 <putchar_uart>
 250:	0280006f          	j	278 <benchmark_main+0x194>
 254:	02200513          	li	a0,34
 258:	0cc000ef          	jal	324 <putchar_uart>
 25c:	01c0006f          	j	278 <benchmark_main+0x194>
 260:	02300513          	li	a0,35
 264:	0c0000ef          	jal	324 <putchar_uart>
 268:	0100006f          	j	278 <benchmark_main+0x194>
 26c:	02400513          	li	a0,36
 270:	0b4000ef          	jal	324 <putchar_uart>
 274:	00000013          	nop
 278:	fe842583          	lw	a1,-24(s0)
 27c:	fec42503          	lw	a0,-20(s0)
 280:	d99ff0ef          	jal	18 <helper_branch>
 284:	fea42223          	sw	a0,-28(s0)
 288:	fe442783          	lw	a5,-28(s0)
 28c:	00079863          	bnez	a5,29c <benchmark_main+0x1b8>
 290:	06400513          	li	a0,100
 294:	090000ef          	jal	324 <putchar_uart>
 298:	0200006f          	j	2b8 <benchmark_main+0x1d4>
 29c:	fe442783          	lw	a5,-28(s0)
 2a0:	0007d863          	bgez	a5,2b0 <benchmark_main+0x1cc>
 2a4:	06500513          	li	a0,101
 2a8:	07c000ef          	jal	324 <putchar_uart>
 2ac:	00c0006f          	j	2b8 <benchmark_main+0x1d4>
 2b0:	06600513          	li	a0,102
 2b4:	070000ef          	jal	324 <putchar_uart>
 2b8:	0c800513          	li	a0,200
 2bc:	068000ef          	jal	324 <putchar_uart>
 2c0:	00000013          	nop
 2c4:	01c12083          	lw	ra,28(sp)
 2c8:	01812403          	lw	s0,24(sp)
 2cc:	02010113          	addi	sp,sp,32
 2d0:	00008067          	ret

000002d4 <main>:
 2d4:	ff010113          	addi	sp,sp,-16
 2d8:	00112623          	sw	ra,12(sp)
 2dc:	00812423          	sw	s0,8(sp)
 2e0:	01010413          	addi	s0,sp,16
 2e4:	e01ff0ef          	jal	e4 <benchmark_main>
 2e8:	00000793          	li	a5,0
 2ec:	00078513          	mv	a0,a5
 2f0:	00c12083          	lw	ra,12(sp)
 2f4:	00812403          	lw	s0,8(sp)
 2f8:	01010113          	addi	sp,sp,16
 2fc:	00008067          	ret

00000300 <getchar_uart>:
 300:	ff010113          	addi	sp,sp,-16
 304:	00812623          	sw	s0,12(sp)
 308:	01010413          	addi	s0,sp,16
 30c:	400007b7          	lui	a5,0x40000
 310:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 314:	00078513          	mv	a0,a5
 318:	00c12403          	lw	s0,12(sp)
 31c:	01010113          	addi	sp,sp,16
 320:	00008067          	ret

00000324 <putchar_uart>:
 324:	fe010113          	addi	sp,sp,-32
 328:	00812e23          	sw	s0,28(sp)
 32c:	02010413          	addi	s0,sp,32
 330:	fea42623          	sw	a0,-20(s0)
 334:	400007b7          	lui	a5,0x40000
 338:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 33c:	fec42703          	lw	a4,-20(s0)
 340:	00e7a023          	sw	a4,0(a5)
 344:	00000013          	nop
 348:	01c12403          	lw	s0,28(sp)
 34c:	02010113          	addi	sp,sp,32
 350:	00008067          	ret

Disassembly of section .rodata:

00000354 <__rodata_start>:
 354:	0224                	.insn	2, 0x0224
 356:	0000                	.insn	2, 0x
 358:	0230                	.insn	2, 0x0230
 35a:	0000                	.insn	2, 0x
 35c:	023c                	.insn	2, 0x023c
 35e:	0000                	.insn	2, 0x
 360:	0248                	.insn	2, 0x0248
 362:	0000                	.insn	2, 0x
 364:	0254                	.insn	2, 0x0254
 366:	0000                	.insn	2, 0x
 368:	0260                	.insn	2, 0x0260
	...
