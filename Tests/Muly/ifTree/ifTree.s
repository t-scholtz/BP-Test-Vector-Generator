Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	248000ef          	jal	250 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <helper_branch>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00058413          	mv	s0,a1
  28:	02050263          	beqz	a0,4c <helper_branch+0x34>
  2c:	06054263          	bltz	a0,90 <helper_branch+0x78>
  30:	00a5a533          	slt	a0,a1,a0
  34:	00153513          	seqz	a0,a0
  38:	00250513          	addi	a0,a0,2
  3c:	00c12083          	lw	ra,12(sp)
  40:	00812403          	lw	s0,8(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret
  4c:	00a00513          	li	a0,10
  50:	228000ef          	jal	278 <putchar_uart>
  54:	02040063          	beqz	s0,74 <helper_branch+0x5c>
  58:	02805663          	blez	s0,84 <helper_branch+0x6c>
  5c:	00000513          	li	a0,0
  60:	218000ef          	jal	278 <putchar_uart>
  64:	00c00513          	li	a0,12
  68:	210000ef          	jal	278 <putchar_uart>
  6c:	00100513          	li	a0,1
  70:	fcdff06f          	j	3c <helper_branch+0x24>
  74:	00b00513          	li	a0,11
  78:	200000ef          	jal	278 <putchar_uart>
  7c:	00040513          	mv	a0,s0
  80:	fbdff06f          	j	3c <helper_branch+0x24>
  84:	00100513          	li	a0,1
  88:	1f0000ef          	jal	278 <putchar_uart>
  8c:	fd9ff06f          	j	64 <helper_branch+0x4c>
  90:	0015f413          	andi	s0,a1,1
  94:	00040a63          	beqz	s0,a8 <helper_branch+0x90>
  98:	00d00513          	li	a0,13
  9c:	1dc000ef          	jal	278 <putchar_uart>
  a0:	fff00513          	li	a0,-1
  a4:	f99ff06f          	j	3c <helper_branch+0x24>
  a8:	00e00513          	li	a0,14
  ac:	1cc000ef          	jal	278 <putchar_uart>
  b0:	ffe00513          	li	a0,-2
  b4:	f89ff06f          	j	3c <helper_branch+0x24>

000000b8 <benchmark_main>:
  b8:	ff010113          	addi	sp,sp,-16
  bc:	00112623          	sw	ra,12(sp)
  c0:	00812423          	sw	s0,8(sp)
  c4:	00912223          	sw	s1,4(sp)
  c8:	1a4000ef          	jal	26c <getchar_uart>
  cc:	00050413          	mv	s0,a0
  d0:	19c000ef          	jal	26c <getchar_uart>
  d4:	00050493          	mv	s1,a0
  d8:	02a40063          	beq	s0,a0,f8 <benchmark_main+0x40>
  dc:	00200513          	li	a0,2
  e0:	198000ef          	jal	278 <putchar_uart>
  e4:	02040063          	beqz	s0,104 <benchmark_main+0x4c>
  e8:	04045c63          	bgez	s0,140 <benchmark_main+0x88>
  ec:	00400513          	li	a0,4
  f0:	188000ef          	jal	278 <putchar_uart>
  f4:	0180006f          	j	10c <benchmark_main+0x54>
  f8:	00100513          	li	a0,1
  fc:	17c000ef          	jal	278 <putchar_uart>
 100:	fe5ff06f          	j	e4 <benchmark_main+0x2c>
 104:	00300513          	li	a0,3
 108:	170000ef          	jal	278 <putchar_uart>
 10c:	00700513          	li	a0,7
 110:	168000ef          	jal	278 <putchar_uart>
 114:	06300793          	li	a5,99
 118:	0497d263          	bge	a5,s1,15c <benchmark_main+0xa4>
 11c:	00800513          	li	a0,8
 120:	158000ef          	jal	278 <putchar_uart>
 124:	0484d263          	bge	s1,s0,168 <benchmark_main+0xb0>
 128:	409407b3          	sub	a5,s0,s1
 12c:	06400713          	li	a4,100
 130:	04f75463          	bge	a4,a5,178 <benchmark_main+0xc0>
 134:	01400513          	li	a0,20
 138:	140000ef          	jal	278 <putchar_uart>
 13c:	0440006f          	j	180 <benchmark_main+0xc8>
 140:	00500513          	li	a0,5
 144:	134000ef          	jal	278 <putchar_uart>
 148:	06300793          	li	a5,99
 14c:	fc87d0e3          	bge	a5,s0,10c <benchmark_main+0x54>
 150:	00600513          	li	a0,6
 154:	124000ef          	jal	278 <putchar_uart>
 158:	fbdff06f          	j	114 <benchmark_main+0x5c>
 15c:	00900513          	li	a0,9
 160:	118000ef          	jal	278 <putchar_uart>
 164:	fc1ff06f          	j	124 <benchmark_main+0x6c>
 168:	00945863          	bge	s0,s1,178 <benchmark_main+0xc0>
 16c:	408487b3          	sub	a5,s1,s0
 170:	06400713          	li	a4,100
 174:	02f74863          	blt	a4,a5,1a4 <benchmark_main+0xec>
 178:	01600513          	li	a0,22
 17c:	0fc000ef          	jal	278 <putchar_uart>
 180:	009447b3          	xor	a5,s0,s1
 184:	0077f793          	andi	a5,a5,7
 188:	00500713          	li	a4,5
 18c:	0af76063          	bltu	a4,a5,22c <benchmark_main+0x174>
 190:	00279793          	slli	a5,a5,0x2
 194:	28400713          	li	a4,644
 198:	00e787b3          	add	a5,a5,a4
 19c:	0007a783          	lw	a5,0(a5)
 1a0:	00078067          	jr	a5
 1a4:	01500513          	li	a0,21
 1a8:	0d0000ef          	jal	278 <putchar_uart>
 1ac:	fd5ff06f          	j	180 <benchmark_main+0xc8>
 1b0:	01e00513          	li	a0,30
 1b4:	0c4000ef          	jal	278 <putchar_uart>
 1b8:	00048593          	mv	a1,s1
 1bc:	00040513          	mv	a0,s0
 1c0:	e59ff0ef          	jal	18 <helper_branch>
 1c4:	06050a63          	beqz	a0,238 <benchmark_main+0x180>
 1c8:	06054e63          	bltz	a0,244 <benchmark_main+0x18c>
 1cc:	06600513          	li	a0,102
 1d0:	0a8000ef          	jal	278 <putchar_uart>
 1d4:	0c800513          	li	a0,200
 1d8:	0a0000ef          	jal	278 <putchar_uart>
 1dc:	00c12083          	lw	ra,12(sp)
 1e0:	00812403          	lw	s0,8(sp)
 1e4:	00412483          	lw	s1,4(sp)
 1e8:	01010113          	addi	sp,sp,16
 1ec:	00008067          	ret
 1f0:	01f00513          	li	a0,31
 1f4:	084000ef          	jal	278 <putchar_uart>
 1f8:	fc1ff06f          	j	1b8 <benchmark_main+0x100>
 1fc:	02000513          	li	a0,32
 200:	078000ef          	jal	278 <putchar_uart>
 204:	fb5ff06f          	j	1b8 <benchmark_main+0x100>
 208:	02100513          	li	a0,33
 20c:	06c000ef          	jal	278 <putchar_uart>
 210:	fa9ff06f          	j	1b8 <benchmark_main+0x100>
 214:	02200513          	li	a0,34
 218:	060000ef          	jal	278 <putchar_uart>
 21c:	f9dff06f          	j	1b8 <benchmark_main+0x100>
 220:	02300513          	li	a0,35
 224:	054000ef          	jal	278 <putchar_uart>
 228:	f91ff06f          	j	1b8 <benchmark_main+0x100>
 22c:	02400513          	li	a0,36
 230:	048000ef          	jal	278 <putchar_uart>
 234:	f85ff06f          	j	1b8 <benchmark_main+0x100>
 238:	06400513          	li	a0,100
 23c:	03c000ef          	jal	278 <putchar_uart>
 240:	f95ff06f          	j	1d4 <benchmark_main+0x11c>
 244:	06500513          	li	a0,101
 248:	030000ef          	jal	278 <putchar_uart>
 24c:	f89ff06f          	j	1d4 <benchmark_main+0x11c>

00000250 <main>:
 250:	ff010113          	addi	sp,sp,-16
 254:	00112623          	sw	ra,12(sp)
 258:	e61ff0ef          	jal	b8 <benchmark_main>
 25c:	00000513          	li	a0,0
 260:	00c12083          	lw	ra,12(sp)
 264:	01010113          	addi	sp,sp,16
 268:	00008067          	ret

0000026c <getchar_uart>:
 26c:	400007b7          	lui	a5,0x40000
 270:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 274:	00008067          	ret

00000278 <putchar_uart>:
 278:	400007b7          	lui	a5,0x40000
 27c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 280:	00008067          	ret

Disassembly of section .rodata:

00000284 <__rodata_start>:
 284:	01b0                	.insn	2, 0x01b0
 286:	0000                	.insn	2, 0x
 288:	01f0                	.insn	2, 0x01f0
 28a:	0000                	.insn	2, 0x
 28c:	01fc                	.insn	2, 0x01fc
 28e:	0000                	.insn	2, 0x
 290:	0208                	.insn	2, 0x0208
 292:	0000                	.insn	2, 0x
 294:	0214                	.insn	2, 0x0214
 296:	0000                	.insn	2, 0x
 298:	0220                	.insn	2, 0x0220
	...

