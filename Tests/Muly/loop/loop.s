Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	060000ef          	jal	68 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00912223          	sw	s1,4(sp)
  24:	060000ef          	jal	84 <getchar_uart>
  28:	00050493          	mv	s1,a0
  2c:	00500793          	li	a5,5
  30:	00a7d463          	bge	a5,a0,38 <benchmark_main+0x20>
  34:	00500493          	li	s1,5
  38:	02a05063          	blez	a0,58 <benchmark_main+0x40>
  3c:	00812423          	sw	s0,8(sp)
  40:	00000413          	li	s0,0
  44:	00040513          	mv	a0,s0
  48:	048000ef          	jal	90 <putchar_uart>
  4c:	00140413          	addi	s0,s0,1
  50:	fe944ae3          	blt	s0,s1,44 <benchmark_main+0x2c>
  54:	00812403          	lw	s0,8(sp)
  58:	00c12083          	lw	ra,12(sp)
  5c:	00412483          	lw	s1,4(sp)
  60:	01010113          	addi	sp,sp,16
  64:	00008067          	ret

00000068 <main>:
  68:	ff010113          	addi	sp,sp,-16
  6c:	00112623          	sw	ra,12(sp)
  70:	fa9ff0ef          	jal	18 <benchmark_main>
  74:	00000513          	li	a0,0
  78:	00c12083          	lw	ra,12(sp)
  7c:	01010113          	addi	sp,sp,16
  80:	00008067          	ret

00000084 <getchar_uart>:
  84:	400007b7          	lui	a5,0x40000
  88:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  8c:	00008067          	ret

00000090 <putchar_uart>:
  90:	400007b7          	lui	a5,0x40000
  94:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  98:	00008067          	ret

