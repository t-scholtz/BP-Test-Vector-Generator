
./build/programs/tHold/tHold.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	05c000ef          	jal	64 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	02010413          	addi	s0,sp,32
  28:	068000ef          	jal	90 <getchar_uart>
  2c:	fea42623          	sw	a0,-20(s0)
  30:	fec42703          	lw	a4,-20(s0)
  34:	06300793          	li	a5,99
  38:	00e7d863          	bge	a5,a4,48 <benchmark_main+0x30>
  3c:	00100513          	li	a0,1
  40:	074000ef          	jal	b4 <putchar_uart>
  44:	0100006f          	j	54 <benchmark_main+0x3c>
  48:	00000513          	li	a0,0
  4c:	068000ef          	jal	b4 <putchar_uart>
  50:	00000013          	nop
  54:	01c12083          	lw	ra,28(sp)
  58:	01812403          	lw	s0,24(sp)
  5c:	02010113          	addi	sp,sp,32
  60:	00008067          	ret

00000064 <main>:
  64:	ff010113          	addi	sp,sp,-16
  68:	00112623          	sw	ra,12(sp)
  6c:	00812423          	sw	s0,8(sp)
  70:	01010413          	addi	s0,sp,16
  74:	fa5ff0ef          	jal	18 <benchmark_main>
  78:	00000793          	li	a5,0
  7c:	00078513          	mv	a0,a5
  80:	00c12083          	lw	ra,12(sp)
  84:	00812403          	lw	s0,8(sp)
  88:	01010113          	addi	sp,sp,16
  8c:	00008067          	ret

00000090 <getchar_uart>:
  90:	ff010113          	addi	sp,sp,-16
  94:	00812623          	sw	s0,12(sp)
  98:	01010413          	addi	s0,sp,16
  9c:	400007b7          	lui	a5,0x40000
  a0:	0007a783          	lw	a5,0(a5) # 40000000 <IO_BASE>
  a4:	00078513          	mv	a0,a5
  a8:	00c12403          	lw	s0,12(sp)
  ac:	01010113          	addi	sp,sp,16
  b0:	00008067          	ret

000000b4 <putchar_uart>:
  b4:	fe010113          	addi	sp,sp,-32
  b8:	00812e23          	sw	s0,28(sp)
  bc:	02010413          	addi	s0,sp,32
  c0:	fea42623          	sw	a0,-20(s0)
  c4:	400007b7          	lui	a5,0x40000
  c8:	00478793          	addi	a5,a5,4 # 40000004 <IO_BASE+0x4>
  cc:	fec42703          	lw	a4,-20(s0)
  d0:	00e7a023          	sw	a4,0(a5)
  d4:	00000013          	nop
  d8:	01c12403          	lw	s0,28(sp)
  dc:	02010113          	addi	sp,sp,32
  e0:	00008067          	ret
