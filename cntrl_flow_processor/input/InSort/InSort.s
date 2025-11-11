
./build/programs/InSort/InSort.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	238000ef          	jal	240 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <insertionSort>:
  18:	fd010113          	addi	sp,sp,-48 # 5ffd0 <__heap_start+0x1ffd0>
  1c:	02812623          	sw	s0,44(sp)
  20:	03010413          	addi	s0,sp,48
  24:	fca42e23          	sw	a0,-36(s0)
  28:	fcb42c23          	sw	a1,-40(s0)
  2c:	00100793          	li	a5,1
  30:	fef42623          	sw	a5,-20(s0)
  34:	0b00006f          	j	e4 <insertionSort+0xcc>
  38:	fec42783          	lw	a5,-20(s0)
  3c:	00279793          	slli	a5,a5,0x2
  40:	fdc42703          	lw	a4,-36(s0)
  44:	00f707b3          	add	a5,a4,a5
  48:	0007a783          	lw	a5,0(a5)
  4c:	fef42223          	sw	a5,-28(s0)
  50:	fec42783          	lw	a5,-20(s0)
  54:	fff78793          	addi	a5,a5,-1
  58:	fef42423          	sw	a5,-24(s0)
  5c:	03c0006f          	j	98 <insertionSort+0x80>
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
  9c:	0207c063          	bltz	a5,bc <insertionSort+0xa4>
  a0:	fe842783          	lw	a5,-24(s0)
  a4:	00279793          	slli	a5,a5,0x2
  a8:	fdc42703          	lw	a4,-36(s0)
  ac:	00f707b3          	add	a5,a4,a5
  b0:	0007a783          	lw	a5,0(a5)
  b4:	fe442703          	lw	a4,-28(s0)
  b8:	faf744e3          	blt	a4,a5,60 <insertionSort+0x48>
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
  ec:	f4f746e3          	blt	a4,a5,38 <insertionSort+0x20>
  f0:	00000013          	nop
  f4:	00000013          	nop
  f8:	02c12403          	lw	s0,44(sp)
  fc:	03010113          	addi	sp,sp,48
 100:	00008067          	ret

00000104 <benchmark_main>:
 104:	fe010113          	addi	sp,sp,-32
 108:	00112e23          	sw	ra,28(sp)
 10c:	00812c23          	sw	s0,24(sp)
 110:	00912a23          	sw	s1,20(sp)
 114:	02010413          	addi	s0,sp,32
 118:	00010313          	mv	t1,sp
 11c:	00030493          	mv	s1,t1
 120:	00400313          	li	t1,4
 124:	fe642423          	sw	t1,-24(s0)
 128:	fe842303          	lw	t1,-24(s0)
 12c:	fff30e13          	addi	t3,t1,-1
 130:	ffc42223          	sw	t3,-28(s0)
 134:	00030e13          	mv	t3,t1
 138:	000e0813          	mv	a6,t3
 13c:	00000893          	li	a7,0
 140:	01b85e13          	srli	t3,a6,0x1b
 144:	00589693          	slli	a3,a7,0x5
 148:	00de66b3          	or	a3,t3,a3
 14c:	00581613          	slli	a2,a6,0x5
 150:	00030693          	mv	a3,t1
 154:	00068513          	mv	a0,a3
 158:	00000593          	li	a1,0
 15c:	01b55693          	srli	a3,a0,0x1b
 160:	00559793          	slli	a5,a1,0x5
 164:	00f6e7b3          	or	a5,a3,a5
 168:	00551713          	slli	a4,a0,0x5
 16c:	00030793          	mv	a5,t1
 170:	00279793          	slli	a5,a5,0x2
 174:	00f78793          	addi	a5,a5,15
 178:	0047d793          	srli	a5,a5,0x4
 17c:	00479793          	slli	a5,a5,0x4
 180:	40f10133          	sub	sp,sp,a5
 184:	00010793          	mv	a5,sp
 188:	00378793          	addi	a5,a5,3
 18c:	0027d793          	srli	a5,a5,0x2
 190:	00279793          	slli	a5,a5,0x2
 194:	fef42023          	sw	a5,-32(s0)
 198:	fe042623          	sw	zero,-20(s0)
 19c:	02c0006f          	j	1c8 <benchmark_main+0xc4>
 1a0:	0cc000ef          	jal	26c <getchar_uart>
 1a4:	00050693          	mv	a3,a0
 1a8:	fe042703          	lw	a4,-32(s0)
 1ac:	fec42783          	lw	a5,-20(s0)
 1b0:	00279793          	slli	a5,a5,0x2
 1b4:	00f707b3          	add	a5,a4,a5
 1b8:	00d7a023          	sw	a3,0(a5)
 1bc:	fec42783          	lw	a5,-20(s0)
 1c0:	00178793          	addi	a5,a5,1
 1c4:	fef42623          	sw	a5,-20(s0)
 1c8:	fec42703          	lw	a4,-20(s0)
 1cc:	fe842783          	lw	a5,-24(s0)
 1d0:	fcf748e3          	blt	a4,a5,1a0 <benchmark_main+0x9c>
 1d4:	fe842583          	lw	a1,-24(s0)
 1d8:	fe042503          	lw	a0,-32(s0)
 1dc:	e3dff0ef          	jal	18 <insertionSort>
 1e0:	fe042623          	sw	zero,-20(s0)
 1e4:	02c0006f          	j	210 <benchmark_main+0x10c>
 1e8:	fe042703          	lw	a4,-32(s0)
 1ec:	fec42783          	lw	a5,-20(s0)
 1f0:	00279793          	slli	a5,a5,0x2
 1f4:	00f707b3          	add	a5,a4,a5
 1f8:	0007a783          	lw	a5,0(a5)
 1fc:	00078513          	mv	a0,a5
 200:	090000ef          	jal	290 <putchar_uart>
 204:	fec42783          	lw	a5,-20(s0)
 208:	00178793          	addi	a5,a5,1
 20c:	fef42623          	sw	a5,-20(s0)
 210:	fec42703          	lw	a4,-20(s0)
 214:	fe842783          	lw	a5,-24(s0)
 218:	fcf748e3          	blt	a4,a5,1e8 <benchmark_main+0xe4>
 21c:	00000793          	li	a5,0
 220:	00048113          	mv	sp,s1
 224:	00078513          	mv	a0,a5
 228:	fe040113          	addi	sp,s0,-32
 22c:	01c12083          	lw	ra,28(sp)
 230:	01812403          	lw	s0,24(sp)
 234:	01412483          	lw	s1,20(sp)
 238:	02010113          	addi	sp,sp,32
 23c:	00008067          	ret

00000240 <main>:
 240:	ff010113          	addi	sp,sp,-16
 244:	00112623          	sw	ra,12(sp)
 248:	00812423          	sw	s0,8(sp)
 24c:	01010413          	addi	s0,sp,16
 250:	eb5ff0ef          	jal	104 <benchmark_main>
 254:	00000793          	li	a5,0
 258:	00078513          	mv	a0,a5
 25c:	00c12083          	lw	ra,12(sp)
 260:	00812403          	lw	s0,8(sp)
 264:	01010113          	addi	sp,sp,16
 268:	00008067          	ret

0000026c <getchar_uart>:
 26c:	ff010113          	addi	sp,sp,-16
 270:	00812623          	sw	s0,12(sp)
 274:	01010413          	addi	s0,sp,16
 278:	400007b7          	lui	a5,0x40000
 27c:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 280:	00078513          	mv	a0,a5
 284:	00c12403          	lw	s0,12(sp)
 288:	01010113          	addi	sp,sp,16
 28c:	00008067          	ret

00000290 <putchar_uart>:
 290:	fe010113          	addi	sp,sp,-32
 294:	00812e23          	sw	s0,28(sp)
 298:	02010413          	addi	s0,sp,32
 29c:	fea42623          	sw	a0,-20(s0)
 2a0:	400007b7          	lui	a5,0x40000
 2a4:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 2a8:	fec42703          	lw	a4,-20(s0)
 2ac:	00e7a023          	sw	a4,0(a5)
 2b0:	00000013          	nop
 2b4:	01c12403          	lw	s0,28(sp)
 2b8:	02010113          	addi	sp,sp,32
 2bc:	00008067          	ret
