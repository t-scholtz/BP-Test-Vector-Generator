Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	14c000ef          	jal	154 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	158000ef          	jal	180 <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	fec42703          	lw	a4,-20(s0)
  34:	06300793          	li	a5,99
  38:	00e7d863          	bge	a5,a4,48 <benchmark_main+0x30>
  3c:	06400513          	li	a0,100
  40:	164000ef          	jal	1a4 <putchar_uart>
  44:	1000006f          	j	144 <benchmark_main+0x12c>
  48:	fec42703          	lw	a4,-20(s0)
  4c:	06300793          	li	a5,99
  50:	00e7d863          	bge	a5,a4,60 <benchmark_main+0x48>
  54:	06400513          	li	a0,100
  58:	14c000ef          	jal	1a4 <putchar_uart>
  5c:	0e80006f          	j	144 <benchmark_main+0x12c>
  60:	fec42703          	lw	a4,-20(s0)
  64:	05900793          	li	a5,89
  68:	00e7d863          	bge	a5,a4,78 <benchmark_main+0x60>
  6c:	05a00513          	li	a0,90
  70:	134000ef          	jal	1a4 <putchar_uart>
  74:	0d00006f          	j	144 <benchmark_main+0x12c>
  78:	fec42703          	lw	a4,-20(s0)
  7c:	04f00793          	li	a5,79
  80:	00e7d863          	bge	a5,a4,90 <benchmark_main+0x78>
  84:	05000513          	li	a0,80
  88:	11c000ef          	jal	1a4 <putchar_uart>
  8c:	0b80006f          	j	144 <benchmark_main+0x12c>
  90:	fec42703          	lw	a4,-20(s0)
  94:	04500793          	li	a5,69
  98:	00e7d863          	bge	a5,a4,a8 <benchmark_main+0x90>
  9c:	04600513          	li	a0,70
  a0:	104000ef          	jal	1a4 <putchar_uart>
  a4:	0a00006f          	j	144 <benchmark_main+0x12c>
  a8:	fec42703          	lw	a4,-20(s0)
  ac:	03b00793          	li	a5,59
  b0:	00e7d863          	bge	a5,a4,c0 <benchmark_main+0xa8>
  b4:	03c00513          	li	a0,60
  b8:	0ec000ef          	jal	1a4 <putchar_uart>
  bc:	0880006f          	j	144 <benchmark_main+0x12c>
  c0:	fec42703          	lw	a4,-20(s0)
  c4:	03100793          	li	a5,49
  c8:	00e7d863          	bge	a5,a4,d8 <benchmark_main+0xc0>
  cc:	03200513          	li	a0,50
  d0:	0d4000ef          	jal	1a4 <putchar_uart>
  d4:	0700006f          	j	144 <benchmark_main+0x12c>
  d8:	fec42703          	lw	a4,-20(s0)
  dc:	02700793          	li	a5,39
  e0:	00e7d863          	bge	a5,a4,f0 <benchmark_main+0xd8>
  e4:	02800513          	li	a0,40
  e8:	0bc000ef          	jal	1a4 <putchar_uart>
  ec:	0580006f          	j	144 <benchmark_main+0x12c>
  f0:	fec42703          	lw	a4,-20(s0)
  f4:	01d00793          	li	a5,29
  f8:	00e7d863          	bge	a5,a4,108 <benchmark_main+0xf0>
  fc:	01e00513          	li	a0,30
 100:	0a4000ef          	jal	1a4 <putchar_uart>
 104:	0400006f          	j	144 <benchmark_main+0x12c>
 108:	fec42703          	lw	a4,-20(s0)
 10c:	01300793          	li	a5,19
 110:	00e7d863          	bge	a5,a4,120 <benchmark_main+0x108>
 114:	01400513          	li	a0,20
 118:	08c000ef          	jal	1a4 <putchar_uart>
 11c:	0280006f          	j	144 <benchmark_main+0x12c>
 120:	fec42703          	lw	a4,-20(s0)
 124:	00900793          	li	a5,9
 128:	00e7d863          	bge	a5,a4,138 <benchmark_main+0x120>
 12c:	00a00513          	li	a0,10
 130:	074000ef          	jal	1a4 <putchar_uart>
 134:	0100006f          	j	144 <benchmark_main+0x12c>
 138:	00000513          	li	a0,0
 13c:	068000ef          	jal	1a4 <putchar_uart>
 140:	00000013          	nop
 144:	01c12083          	lw	ra,28(sp)
 148:	01812403          	lw	s0,24(sp)
 14c:	02010113          	addi	sp,sp,32
 150:	00008067          	ret

00000154 <main>:
 154:	ff010113          	addi	sp,sp,-16
 158:	00112623          	sw	ra,12(sp)
 15c:	00812423          	sw	s0,8(sp)
 160:	01010413          	addi	s0,sp,16
 164:	eb5ff0ef          	jal	18 <benchmark_main>
 168:	00000793          	li	a5,0
 16c:	00078513          	mv	a0,a5
 170:	00c12083          	lw	ra,12(sp)
 174:	00812403          	lw	s0,8(sp)
 178:	01010113          	addi	sp,sp,16
 17c:	00008067          	ret

00000180 <getchar_uart>:
 180:	ff010113          	addi	sp,sp,-16
 184:	00812623          	sw	s0,12(sp)
 188:	01010413          	addi	s0,sp,16
 18c:	400007b7          	lui	a5,0x40000
 190:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 194:	00078513          	mv	a0,a5
 198:	00c12403          	lw	s0,12(sp)
 19c:	01010113          	addi	sp,sp,16
 1a0:	00008067          	ret

000001a4 <putchar_uart>:
 1a4:	fe010113          	addi	sp,sp,-32
 1a8:	00812e23          	sw	s0,28(sp)
 1ac:	02010413          	addi	s0,sp,32
 1b0:	fea42623          	sw	a0,-20(s0)
 1b4:	400007b7          	lui	a5,0x40000
 1b8:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 1bc:	fec42703          	lw	a4,-20(s0)
 1c0:	00e7a023          	sw	a4,0(a5)
 1c4:	00000013          	nop
 1c8:	01c12403          	lw	s0,28(sp)
 1cc:	02010113          	addi	sp,sp,32
 1d0:	00008067          	ret

