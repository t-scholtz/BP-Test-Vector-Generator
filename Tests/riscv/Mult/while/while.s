Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	070000ef          	jal	78 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	070000ef          	jal	94 <getchar_uart>
  28:	00050413          	mv	s0,a0
  2c:	ff600793          	li	a5,-10
  30:	00f55463          	bge	a0,a5,38 <benchmark_main+0x20>
  34:	ff600413          	li	s0,-10
  38:	00900793          	li	a5,9
  3c:	02a7c063          	blt	a5,a0,5c <benchmark_main+0x44>
  40:	00912223          	sw	s1,4(sp)
  44:	00900493          	li	s1,9
  48:	00140413          	addi	s0,s0,1
  4c:	00040513          	mv	a0,s0
  50:	050000ef          	jal	a0 <putchar_uart>
  54:	fe84dae3          	bge	s1,s0,48 <benchmark_main+0x30>
  58:	00412483          	lw	s1,4(sp)
  5c:	00100513          	li	a0,1
  60:	040000ef          	jal	a0 <putchar_uart>
  64:	00000513          	li	a0,0
  68:	00c12083          	lw	ra,12(sp)
  6c:	00812403          	lw	s0,8(sp)
  70:	01010113          	addi	sp,sp,16
  74:	00008067          	ret

00000078 <main>:
  78:	ff010113          	addi	sp,sp,-16
  7c:	00112623          	sw	ra,12(sp)
  80:	f99ff0ef          	jal	18 <benchmark_main>
  84:	00000513          	li	a0,0
  88:	00c12083          	lw	ra,12(sp)
  8c:	01010113          	addi	sp,sp,16
  90:	00008067          	ret

00000094 <getchar_uart>:
  94:	400007b7          	lui	a5,0x40000
  98:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  9c:	00008067          	ret

000000a0 <putchar_uart>:
  a0:	400007b7          	lui	a5,0x40000
  a4:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  a8:	00008067          	ret

