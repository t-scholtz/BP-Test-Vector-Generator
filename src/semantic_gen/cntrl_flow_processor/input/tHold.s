Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	0f8000ef          	jal	100 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	0fc000ef          	jal	11c <getchar_uart>
  24:	06300793          	li	a5,99
  28:	04a7ec63          	bltu	a5,a0,80 <benchmark_main+0x68>
  2c:	05900793          	li	a5,89
  30:	06a7e263          	bltu	a5,a0,94 <benchmark_main+0x7c>
  34:	04f00793          	li	a5,79
  38:	06a7e463          	bltu	a5,a0,a0 <benchmark_main+0x88>
  3c:	04500793          	li	a5,69
  40:	06a7e663          	bltu	a5,a0,ac <benchmark_main+0x94>
  44:	03b00793          	li	a5,59
  48:	06a7e863          	bltu	a5,a0,b8 <benchmark_main+0xa0>
  4c:	03100793          	li	a5,49
  50:	06a7ea63          	bltu	a5,a0,c4 <benchmark_main+0xac>
  54:	02700793          	li	a5,39
  58:	06a7ec63          	bltu	a5,a0,d0 <benchmark_main+0xb8>
  5c:	01d00793          	li	a5,29
  60:	06a7ee63          	bltu	a5,a0,dc <benchmark_main+0xc4>
  64:	01300793          	li	a5,19
  68:	08a7e063          	bltu	a5,a0,e8 <benchmark_main+0xd0>
  6c:	00900793          	li	a5,9
  70:	08a7f263          	bgeu	a5,a0,f4 <benchmark_main+0xdc>
  74:	00a00513          	li	a0,10
  78:	0b0000ef          	jal	128 <putchar_uart>
  7c:	00c0006f          	j	88 <benchmark_main+0x70>
  80:	06400513          	li	a0,100
  84:	0a4000ef          	jal	128 <putchar_uart>
  88:	00c12083          	lw	ra,12(sp)
  8c:	01010113          	addi	sp,sp,16
  90:	00008067          	ret
  94:	05a00513          	li	a0,90
  98:	090000ef          	jal	128 <putchar_uart>
  9c:	fedff06f          	j	88 <benchmark_main+0x70>
  a0:	05000513          	li	a0,80
  a4:	084000ef          	jal	128 <putchar_uart>
  a8:	fe1ff06f          	j	88 <benchmark_main+0x70>
  ac:	04600513          	li	a0,70
  b0:	078000ef          	jal	128 <putchar_uart>
  b4:	fd5ff06f          	j	88 <benchmark_main+0x70>
  b8:	03c00513          	li	a0,60
  bc:	06c000ef          	jal	128 <putchar_uart>
  c0:	fc9ff06f          	j	88 <benchmark_main+0x70>
  c4:	03200513          	li	a0,50
  c8:	060000ef          	jal	128 <putchar_uart>
  cc:	fbdff06f          	j	88 <benchmark_main+0x70>
  d0:	02800513          	li	a0,40
  d4:	054000ef          	jal	128 <putchar_uart>
  d8:	fb1ff06f          	j	88 <benchmark_main+0x70>
  dc:	01e00513          	li	a0,30
  e0:	048000ef          	jal	128 <putchar_uart>
  e4:	fa5ff06f          	j	88 <benchmark_main+0x70>
  e8:	01400513          	li	a0,20
  ec:	03c000ef          	jal	128 <putchar_uart>
  f0:	f99ff06f          	j	88 <benchmark_main+0x70>
  f4:	00000513          	li	a0,0
  f8:	030000ef          	jal	128 <putchar_uart>
  fc:	f8dff06f          	j	88 <benchmark_main+0x70>

Disassembly of section .text.main:

00000100 <main>:
 100:	ff010113          	addi	sp,sp,-16
 104:	00112623          	sw	ra,12(sp)
 108:	f11ff0ef          	jal	18 <benchmark_main>
 10c:	00000513          	li	a0,0
 110:	00c12083          	lw	ra,12(sp)
 114:	01010113          	addi	sp,sp,16
 118:	00008067          	ret

Disassembly of section .text.getchar_uart:

0000011c <getchar_uart>:
 11c:	400007b7          	lui	a5,0x40000
 120:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 124:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000128 <putchar_uart>:
 128:	400007b7          	lui	a5,0x40000
 12c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 130:	00008067          	ret

