
./build/programs/loop/loop.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	078000ef          	jal	80 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	084000ef          	jal	ac <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	fec42703          	lw	a4,-20(s0)
  34:	00500793          	li	a5,5
  38:	00e7d663          	bge	a5,a4,44 <benchmark_main+0x2c>
  3c:	00500793          	li	a5,5
  40:	fef42623          	sw	a5,-20(s0)
  44:	fe042423          	sw	zero,-24(s0)
  48:	0180006f          	j	60 <benchmark_main+0x48>
  4c:	fe842503          	lw	a0,-24(s0)
  50:	080000ef          	jal	d0 <putchar_uart>
  54:	fe842783          	lw	a5,-24(s0)
  58:	00178793          	addi	a5,a5,1
  5c:	fef42423          	sw	a5,-24(s0)
  60:	fe842703          	lw	a4,-24(s0)
  64:	fec42783          	lw	a5,-20(s0)
  68:	fef742e3          	blt	a4,a5,4c <benchmark_main+0x34>
  6c:	00000013          	nop
  70:	01c12083          	lw	ra,28(sp)
  74:	01812403          	lw	s0,24(sp)
  78:	02010113          	addi	sp,sp,32
  7c:	00008067          	ret

00000080 <main>:
  80:	ff010113          	addi	sp,sp,-16
  84:	00112623          	sw	ra,12(sp)
  88:	00812423          	sw	s0,8(sp)
  8c:	01010413          	addi	s0,sp,16
  90:	f89ff0ef          	jal	18 <benchmark_main>
  94:	00000793          	li	a5,0
  98:	00078513          	mv	a0,a5
  9c:	00c12083          	lw	ra,12(sp)
  a0:	00812403          	lw	s0,8(sp)
  a4:	01010113          	addi	sp,sp,16
  a8:	00008067          	ret

000000ac <getchar_uart>:
  ac:	ff010113          	addi	sp,sp,-16
  b0:	00812623          	sw	s0,12(sp)
  b4:	01010413          	addi	s0,sp,16
  b8:	400007b7          	lui	a5,0x40000
  bc:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  c0:	00078513          	mv	a0,a5
  c4:	00c12403          	lw	s0,12(sp)
  c8:	01010113          	addi	sp,sp,16
  cc:	00008067          	ret

000000d0 <putchar_uart>:
  d0:	fe010113          	addi	sp,sp,-32
  d4:	00812e23          	sw	s0,28(sp)
  d8:	02010413          	addi	s0,sp,32
  dc:	fea42623          	sw	a0,-20(s0)
  e0:	400007b7          	lui	a5,0x40000
  e4:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
  e8:	fec42703          	lw	a4,-20(s0)
  ec:	00e7a023          	sw	a4,0(a5)
  f0:	00000013          	nop
  f4:	01c12403          	lw	s0,28(sp)
  f8:	02010113          	addi	sp,sp,32
  fc:	00008067          	ret
