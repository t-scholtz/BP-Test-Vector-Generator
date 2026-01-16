Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	138000ef          	jal	140 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	144000ef          	jal	16c <getchar_uart>
  2c:	00050793          	mv	a5,a0
  30:	fef42623          	sw	a5,-20(s0)
  34:	fec42703          	lw	a4,-20(s0)
  38:	06300793          	li	a5,99
  3c:	00e7f863          	bgeu	a5,a4,4c <benchmark_main+0x34>
  40:	06400513          	li	a0,100
  44:	14c000ef          	jal	190 <putchar_uart>
  48:	0e80006f          	j	130 <benchmark_main+0x118>
  4c:	fec42703          	lw	a4,-20(s0)
  50:	05900793          	li	a5,89
  54:	00e7f863          	bgeu	a5,a4,64 <benchmark_main+0x4c>
  58:	05a00513          	li	a0,90
  5c:	134000ef          	jal	190 <putchar_uart>
  60:	0d00006f          	j	130 <benchmark_main+0x118>
  64:	fec42703          	lw	a4,-20(s0)
  68:	04f00793          	li	a5,79
  6c:	00e7f863          	bgeu	a5,a4,7c <benchmark_main+0x64>
  70:	05000513          	li	a0,80
  74:	11c000ef          	jal	190 <putchar_uart>
  78:	0b80006f          	j	130 <benchmark_main+0x118>
  7c:	fec42703          	lw	a4,-20(s0)
  80:	04500793          	li	a5,69
  84:	00e7f863          	bgeu	a5,a4,94 <benchmark_main+0x7c>
  88:	04600513          	li	a0,70
  8c:	104000ef          	jal	190 <putchar_uart>
  90:	0a00006f          	j	130 <benchmark_main+0x118>
  94:	fec42703          	lw	a4,-20(s0)
  98:	03b00793          	li	a5,59
  9c:	00e7f863          	bgeu	a5,a4,ac <benchmark_main+0x94>
  a0:	03c00513          	li	a0,60
  a4:	0ec000ef          	jal	190 <putchar_uart>
  a8:	0880006f          	j	130 <benchmark_main+0x118>
  ac:	fec42703          	lw	a4,-20(s0)
  b0:	03100793          	li	a5,49
  b4:	00e7f863          	bgeu	a5,a4,c4 <benchmark_main+0xac>
  b8:	03200513          	li	a0,50
  bc:	0d4000ef          	jal	190 <putchar_uart>
  c0:	0700006f          	j	130 <benchmark_main+0x118>
  c4:	fec42703          	lw	a4,-20(s0)
  c8:	02700793          	li	a5,39
  cc:	00e7f863          	bgeu	a5,a4,dc <benchmark_main+0xc4>
  d0:	02800513          	li	a0,40
  d4:	0bc000ef          	jal	190 <putchar_uart>
  d8:	0580006f          	j	130 <benchmark_main+0x118>
  dc:	fec42703          	lw	a4,-20(s0)
  e0:	01d00793          	li	a5,29
  e4:	00e7f863          	bgeu	a5,a4,f4 <benchmark_main+0xdc>
  e8:	01e00513          	li	a0,30
  ec:	0a4000ef          	jal	190 <putchar_uart>
  f0:	0400006f          	j	130 <benchmark_main+0x118>
  f4:	fec42703          	lw	a4,-20(s0)
  f8:	01300793          	li	a5,19
  fc:	00e7f863          	bgeu	a5,a4,10c <benchmark_main+0xf4>
 100:	01400513          	li	a0,20
 104:	08c000ef          	jal	190 <putchar_uart>
 108:	0280006f          	j	130 <benchmark_main+0x118>
 10c:	fec42703          	lw	a4,-20(s0)
 110:	00900793          	li	a5,9
 114:	00e7f863          	bgeu	a5,a4,124 <benchmark_main+0x10c>
 118:	00a00513          	li	a0,10
 11c:	074000ef          	jal	190 <putchar_uart>
 120:	0100006f          	j	130 <benchmark_main+0x118>
 124:	00000513          	li	a0,0
 128:	068000ef          	jal	190 <putchar_uart>
 12c:	00000013          	nop
 130:	01c12083          	lw	ra,28(sp)
 134:	01812403          	lw	s0,24(sp)
 138:	02010113          	addi	sp,sp,32
 13c:	00008067          	ret

00000140 <main>:
 140:	ff010113          	addi	sp,sp,-16
 144:	00112623          	sw	ra,12(sp)
 148:	00812423          	sw	s0,8(sp)
 14c:	01010413          	addi	s0,sp,16
 150:	ec9ff0ef          	jal	18 <benchmark_main>
 154:	00000793          	li	a5,0
 158:	00078513          	mv	a0,a5
 15c:	00c12083          	lw	ra,12(sp)
 160:	00812403          	lw	s0,8(sp)
 164:	01010113          	addi	sp,sp,16
 168:	00008067          	ret

0000016c <getchar_uart>:
 16c:	ff010113          	addi	sp,sp,-16
 170:	00812623          	sw	s0,12(sp)
 174:	01010413          	addi	s0,sp,16
 178:	400007b7          	lui	a5,0x40000
 17c:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
 180:	00078513          	mv	a0,a5
 184:	00c12403          	lw	s0,12(sp)
 188:	01010113          	addi	sp,sp,16
 18c:	00008067          	ret

00000190 <putchar_uart>:
 190:	fe010113          	addi	sp,sp,-32
 194:	00812e23          	sw	s0,28(sp)
 198:	02010413          	addi	s0,sp,32
 19c:	fea42623          	sw	a0,-20(s0)
 1a0:	400007b7          	lui	a5,0x40000
 1a4:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
 1a8:	fec42703          	lw	a4,-20(s0)
 1ac:	00e7a023          	sw	a4,0(a5)
 1b0:	00000013          	nop
 1b4:	01c12403          	lw	s0,28(sp)
 1b8:	02010113          	addi	sp,sp,32
 1bc:	00008067          	ret

