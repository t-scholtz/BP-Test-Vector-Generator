
./build/programs/tHold/tHold.elf:     file format elf32-littleriscv


Disassembly of section .vectors:

00000000 <.vectors>:
   0:	000000a0          	.word	0x000000a0
	...

Disassembly of section .text:

00000054 <benchmark_main>:
  54:	fe010113          	addi	sp,sp,-32
  58:	00112e23          	sw	ra,28(sp)
  5c:	00812c23          	sw	s0,24(sp)
  60:	02010413          	addi	s0,sp,32
  64:	084000ef          	jal	e8 <getchar_uart>
  68:	fea42623          	sw	a0,-20(s0)
  6c:	fec42703          	lw	a4,-20(s0)
  70:	06300793          	li	a5,99
  74:	00e7d863          	bge	a5,a4,84 <benchmark_main+0x30>
  78:	00100513          	li	a0,1
  7c:	090000ef          	jal	10c <putchar_uart>
  80:	0100006f          	j	90 <benchmark_main+0x3c>
  84:	00000513          	li	a0,0
  88:	084000ef          	jal	10c <putchar_uart>
  8c:	00000013          	nop
  90:	01c12083          	lw	ra,28(sp)
  94:	01812403          	lw	s0,24(sp)
  98:	02010113          	addi	sp,sp,32
  9c:	00008067          	ret

000000a0 <_start>:
  a0:	0007f137          	lui	sp,0x7f
  a4:	00010113          	mv	sp,sp
  a8:	014000ef          	jal	bc <main>
  ac:	0040006f          	j	b0 <_exit>

000000b0 <_exit>:
  b0:	0000000b          	.word	0x0000000b
  b4:	00100073          	ebreak
  b8:	0000006f          	j	b8 <_exit+0x8>

000000bc <main>:
  bc:	ff010113          	addi	sp,sp,-16 # 7eff0 <__heap_start+0x2fff0>
  c0:	00112623          	sw	ra,12(sp)
  c4:	00812423          	sw	s0,8(sp)
  c8:	01010413          	addi	s0,sp,16
  cc:	f89ff0ef          	jal	54 <benchmark_main>
  d0:	00000793          	li	a5,0
  d4:	00078513          	mv	a0,a5
  d8:	00c12083          	lw	ra,12(sp)
  dc:	00812403          	lw	s0,8(sp)
  e0:	01010113          	addi	sp,sp,16
  e4:	00008067          	ret

000000e8 <getchar_uart>:
  e8:	ff010113          	addi	sp,sp,-16
  ec:	00812623          	sw	s0,12(sp)
  f0:	01010413          	addi	s0,sp,16
  f4:	400007b7          	lui	a5,0x40000
  f8:	0007a783          	lw	a5,0(a5) # 40000000 <__bram_size+0x3ff81000>
  fc:	00078513          	mv	a0,a5
 100:	00c12403          	lw	s0,12(sp)
 104:	01010113          	addi	sp,sp,16
 108:	00008067          	ret

0000010c <putchar_uart>:
 10c:	fe010113          	addi	sp,sp,-32
 110:	00812e23          	sw	s0,28(sp)
 114:	02010413          	addi	s0,sp,32
 118:	fea42623          	sw	a0,-20(s0)
 11c:	400007b7          	lui	a5,0x40000
 120:	00478793          	addi	a5,a5,4 # 40000004 <__bram_size+0x3ff81004>
 124:	fec42703          	lw	a4,-20(s0)
 128:	00e7a023          	sw	a4,0(a5)
 12c:	00000013          	nop
 130:	01c12403          	lw	s0,28(sp)
 134:	02010113          	addi	sp,sp,32
 138:	00008067          	ret
