Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	044000ef          	jal	4c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	044000ef          	jal	68 <getchar_uart>
  28:	00050413          	mv	s0,a0
  2c:	03c000ef          	jal	68 <getchar_uart>
  30:	02a44533          	div	a0,s0,a0
  34:	040000ef          	jal	74 <putchar_uart>
  38:	00000513          	li	a0,0
  3c:	00c12083          	lw	ra,12(sp)
  40:	00812403          	lw	s0,8(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.main:

0000004c <main>:
  4c:	ff010113          	addi	sp,sp,-16
  50:	00112623          	sw	ra,12(sp)
  54:	fc5ff0ef          	jal	18 <benchmark_main>
  58:	00000513          	li	a0,0
  5c:	00c12083          	lw	ra,12(sp)
  60:	01010113          	addi	sp,sp,16
  64:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000068 <getchar_uart>:
  68:	400007b7          	lui	a5,0x40000
  6c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  70:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000074 <putchar_uart>:
  74:	400007b7          	lui	a5,0x40000
  78:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  7c:	00008067          	ret

