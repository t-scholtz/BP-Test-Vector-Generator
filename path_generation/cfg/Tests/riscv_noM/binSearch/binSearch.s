Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	2f0000ef          	jal	2f8 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <sort_array>:
  18:	fd010113          	addi	sp,sp,-48 # 5ffd0 <__heap_start+0x1ffd0>
  1c:	02812623          	sw	s0,44(sp)
  20:	03010413          	addi	s0,sp,48
  24:	fca42e23          	sw	a0,-36(s0)
  28:	fcb42c23          	sw	a1,-40(s0)
  2c:	00100793          	li	a5,1
  30:	fef42623          	sw	a5,-20(s0)
  34:	0b00006f          	j	e4 <sort_array+0xcc>
  38:	fec42783          	lw	a5,-20(s0)
  3c:	00279793          	slli	a5,a5,0x2
  40:	fdc42703          	lw	a4,-36(s0)
  44:	00f707b3          	add	a5,a4,a5
  48:	0007a783          	lw	a5,0(a5)
  4c:	fef42223          	sw	a5,-28(s0)
  50:	fec42783          	lw	a5,-20(s0)
  54:	fff78793          	addi	a5,a5,-1
  58:	fef42423          	sw	a5,-24(s0)
  5c:	03c0006f          	j	98 <sort_array+0x80>
  60:	fe842783          	lw	a5,-24(s0)
  64:	00279793          	slli	a5,a5,0x2
  68:	fdc42703          	lw	a4,-36(s0)
  6c:	00f70733          	add	a4,a4,a5
  70:	fe842783          	lw	a5,-24(s0)
  74:	00178793          	addi	a5,a5,1
  78:	00279793          	slli	a5,a5,0x2
  7c:	fdc42683          	lw	a3,-36(s0)
  80:	00f687b3          	add	a5,a3,a5
  84:	00072703          	lw	a4,0(a4)
  88:	00e7a023          	sw	a4,0(a5)
  8c:	fe842783          	lw	a5,-24(s0)
  90:	fff78793          	addi	a5,a5,-1
  94:	fef42423          	sw	a5,-24(s0)
  98:	fe842783          	lw	a5,-24(s0)
  9c:	0207c063          	bltz	a5,bc <sort_array+0xa4>
  a0:	fe842783          	lw	a5,-24(s0)
  a4:	00279793          	slli	a5,a5,0x2
  a8:	fdc42703          	lw	a4,-36(s0)
  ac:	00f707b3          	add	a5,a4,a5
  b0:	0007a783          	lw	a5,0(a5)
  b4:	fe442703          	lw	a4,-28(s0)
  b8:	faf744e3          	blt	a4,a5,60 <sort_array+0x48>
  bc:	fe842783          	lw	a5,-24(s0)
  c0:	00178793          	addi	a5,a5,1
  c4:	00279793          	slli	a5,a5,0x2
  c8:	fdc42703          	lw	a4,-36(s0)
  cc:	00f707b3          	add	a5,a4,a5
  d0:	fe442703          	lw	a4,-28(s0)
  d4:	00e7a023          	sw	a4,0(a5)
  d8:	fec42783          	lw	a5,-20(s0)
  dc:	00178793          	addi	a5,a5,1
  e0:	fef42623          	sw	a5,-20(s0)
  e4:	fec42703          	lw	a4,-20(s0)
  e8:	fd842783          	lw	a5,-40(s0)
  ec:	f4f746e3          	blt	a4,a5,38 <sort_array+0x20>
  f0:	00000013          	nop
  f4:	00000013          	nop
  f8:	02c12403          	lw	s0,44(sp)
  fc:	03010113          	addi	sp,sp,48
 100:	00008067          	ret

00000104 <binary_search>:
 104:	fd010113          	addi	sp,sp,-48
 108:	02812623          	sw	s0,44(sp)
 10c:	03010413          	addi	s0,sp,48
 110:	fca42e23          	sw	a0,-36(s0)
 114:	fcb42c23          	sw	a1,-40(s0)
 118:	fcc42a23          	sw	a2,-44(s0)
 11c:	fcd42823          	sw	a3,-48(s0)
 120:	0880006f          	j	1a8 <binary_search+0xa4>
 124:	fd442703          	lw	a4,-44(s0)
 128:	fd842783          	lw	a5,-40(s0)
 12c:	40f707b3          	sub	a5,a4,a5
 130:	01f7d713          	srli	a4,a5,0x1f
 134:	00f707b3          	add	a5,a4,a5
 138:	4017d793          	srai	a5,a5,0x1
 13c:	00078713          	mv	a4,a5
 140:	fd842783          	lw	a5,-40(s0)
 144:	00e787b3          	add	a5,a5,a4
 148:	fef42623          	sw	a5,-20(s0)
 14c:	fec42783          	lw	a5,-20(s0)
 150:	00279793          	slli	a5,a5,0x2
 154:	fdc42703          	lw	a4,-36(s0)
 158:	00f707b3          	add	a5,a4,a5
 15c:	0007a783          	lw	a5,0(a5)
 160:	fd042703          	lw	a4,-48(s0)
 164:	00f71663          	bne	a4,a5,170 <binary_search+0x6c>
 168:	fec42783          	lw	a5,-20(s0)
 16c:	04c0006f          	j	1b8 <binary_search+0xb4>
 170:	fec42783          	lw	a5,-20(s0)
 174:	00279793          	slli	a5,a5,0x2
 178:	fdc42703          	lw	a4,-36(s0)
 17c:	00f707b3          	add	a5,a4,a5
 180:	0007a783          	lw	a5,0(a5)
 184:	fd042703          	lw	a4,-48(s0)
 188:	00e7da63          	bge	a5,a4,19c <binary_search+0x98>
 18c:	fec42783          	lw	a5,-20(s0)
 190:	00178793          	addi	a5,a5,1
 194:	fcf42c23          	sw	a5,-40(s0)
 198:	0100006f          	j	1a8 <binary_search+0xa4>
 19c:	fec42783          	lw	a5,-20(s0)
 1a0:	fff78793          	addi	a5,a5,-1
 1a4:	fcf42a23          	sw	a5,-44(s0)
 1a8:	fd842703          	lw	a4,-40(s0)
 1ac:	fd442783          	lw	a5,-44(s0)
 1b0:	f6e7dae3          	bge	a5,a4,124 <binary_search+0x20>
 1b4:	fff00793          	li	a5,-1
 1b8:	00078513          	mv	a0,a5
 1bc:	02c12403          	lw	s0,44(sp)
 1c0:	03010113          	addi	sp,sp,48
 1c4:	00008067          	ret

000001c8 <benchmark_main>:
 1c8:	fd010113          	addi	sp,sp,-48
 1cc:	02112623          	sw	ra,44(sp)
 1d0:	02812423          	sw	s0,40(sp)
 1d4:	02912223          	sw	s1,36(sp)
 1d8:	03010413          	addi	s0,sp,48
 1dc:	00010313          	mv	t1,sp
 1e0:	00030493          	mv	s1,t1
 1e4:	00400313          	li	t1,4
 1e8:	fe642423          	sw	t1,-24(s0)
 1ec:	fe842303          	lw	t1,-24(s0)
 1f0:	fff30e13          	addi	t3,t1,-1
 1f4:	ffc42223          	sw	t3,-28(s0)
 1f8:	00030e13          	mv	t3,t1
 1fc:	000e0813          	mv	a6,t3
 200:	00000893          	li	a7,0
 204:	01b85e13          	srli	t3,a6,0x1b
 208:	00589693          	slli	a3,a7,0x5
 20c:	00de66b3          	or	a3,t3,a3
 210:	00581613          	slli	a2,a6,0x5
 214:	00030693          	mv	a3,t1
 218:	00068513          	mv	a0,a3
 21c:	00000593          	li	a1,0
 220:	01b55693          	srli	a3,a0,0x1b
 224:	00559793          	slli	a5,a1,0x5
 228:	00f6e7b3          	or	a5,a3,a5
 22c:	00551713          	slli	a4,a0,0x5
 230:	00030793          	mv	a5,t1
 234:	00279793          	slli	a5,a5,0x2
 238:	00f78793          	addi	a5,a5,15
 23c:	0047d793          	srli	a5,a5,0x4
 240:	00479793          	slli	a5,a5,0x4
 244:	40f10133          	sub	sp,sp,a5
 248:	00010793          	mv	a5,sp
 24c:	00378793          	addi	a5,a5,3
 250:	0027d793          	srli	a5,a5,0x2
 254:	00279793          	slli	a5,a5,0x2
 258:	fef42023          	sw	a5,-32(s0)
 25c:	fe042623          	sw	zero,-20(s0)
 260:	02c0006f          	j	28c <benchmark_main+0xc4>
 264:	0c0000ef          	jal	324 <getchar_uart>
 268:	00050693          	mv	a3,a0
 26c:	fe042703          	lw	a4,-32(s0)
 270:	fec42783          	lw	a5,-20(s0)
 274:	00279793          	slli	a5,a5,0x2
 278:	00f707b3          	add	a5,a4,a5
 27c:	00d7a023          	sw	a3,0(a5)
 280:	fec42783          	lw	a5,-20(s0)
 284:	00178793          	addi	a5,a5,1
 288:	fef42623          	sw	a5,-20(s0)
 28c:	fec42703          	lw	a4,-20(s0)
 290:	fe842783          	lw	a5,-24(s0)
 294:	fcf748e3          	blt	a4,a5,264 <benchmark_main+0x9c>
 298:	fe842583          	lw	a1,-24(s0)
 29c:	fe042503          	lw	a0,-32(s0)
 2a0:	d79ff0ef          	jal	18 <sort_array>
 2a4:	080000ef          	jal	324 <getchar_uart>
 2a8:	fca42e23          	sw	a0,-36(s0)
 2ac:	fe842783          	lw	a5,-24(s0)
 2b0:	fff78793          	addi	a5,a5,-1
 2b4:	fdc42683          	lw	a3,-36(s0)
 2b8:	00078613          	mv	a2,a5
 2bc:	00000593          	li	a1,0
 2c0:	fe042503          	lw	a0,-32(s0)
 2c4:	e41ff0ef          	jal	104 <binary_search>
 2c8:	fca42c23          	sw	a0,-40(s0)
 2cc:	fd842503          	lw	a0,-40(s0)
 2d0:	078000ef          	jal	348 <putchar_uart>
 2d4:	00000793          	li	a5,0
 2d8:	00048113          	mv	sp,s1
 2dc:	00078513          	mv	a0,a5
 2e0:	fd040113          	addi	sp,s0,-48
 2e4:	02c12083          	lw	ra,44(sp)
 2e8:	02812403          	lw	s0,40(sp)
 2ec:	02412483          	lw	s1,36(sp)
 2f0:	03010113          	addi	sp,sp,48
 2f4:	00008067          	ret

000002f8 <main>:
 2f8:	ff010113          	addi	sp,sp,-16
 2fc:	00112623          	sw	ra,12(sp)
 300:	00812423          	sw	s0,8(sp)
 304:	01010413          	addi	s0,sp,16
 308:	ec1ff0ef          	jal	1c8 <benchmark_main>
 30c:	00000793          	li	a5,0
 310:	00078513          	mv	a0,a5
 314:	00c12083          	lw	ra,12(sp)
 318:	00812403          	lw	s0,8(sp)
 31c:	01010113          	addi	sp,sp,16
 320:	00008067          	ret

00000324 <getchar_uart>:
 324:	ff010113          	addi	sp,sp,-16
 328:	00812623          	sw	s0,12(sp)
 32c:	01010413          	addi	s0,sp,16
 330:	400007b7          	lui	a5,0x40000
 334:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 338:	00078513          	mv	a0,a5
 33c:	00c12403          	lw	s0,12(sp)
 340:	01010113          	addi	sp,sp,16
 344:	00008067          	ret

00000348 <putchar_uart>:
 348:	fe010113          	addi	sp,sp,-32
 34c:	00812e23          	sw	s0,28(sp)
 350:	02010413          	addi	s0,sp,32
 354:	fea42623          	sw	a0,-20(s0)
 358:	400007b7          	lui	a5,0x40000
 35c:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 360:	fec42703          	lw	a4,-20(s0)
 364:	00e7a023          	sw	a4,0(a5)
 368:	00000013          	nop
 36c:	01c12403          	lw	s0,28(sp)
 370:	02010113          	addi	sp,sp,32
 374:	00008067          	ret

