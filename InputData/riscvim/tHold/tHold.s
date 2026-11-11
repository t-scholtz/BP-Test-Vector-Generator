
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/tHold/tHold.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00030237          	lui	tp,0x30
   8:	028000ef          	jal	30 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.getchar_uart:

00000018 <getchar_uart>:
  18:	400007b7          	lui	a5,0x40000
  1c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  20:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000024 <putchar_uart>:
  24:	400007b7          	lui	a5,0x40000
  28:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  2c:	00008067          	ret

Disassembly of section .text.main:

00000030 <main>:
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  34:	00112623          	sw	ra,12(sp)
  38:	014000ef          	jal	4c <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.benchmark_main:

0000004c <benchmark_main>:
  4c:	ff010113          	addi	sp,sp,-16
  50:	00112623          	sw	ra,12(sp)
  54:	fc5ff0ef          	jal	18 <getchar_uart>
  58:	06300793          	li	a5,99
  5c:	04a7ec63          	bltu	a5,a0,b4 <benchmark_main+0x68>
  60:	05900793          	li	a5,89
  64:	06a7e263          	bltu	a5,a0,c8 <benchmark_main+0x7c>
  68:	04f00793          	li	a5,79
  6c:	06a7e463          	bltu	a5,a0,d4 <benchmark_main+0x88>
  70:	04500793          	li	a5,69
  74:	06a7e663          	bltu	a5,a0,e0 <benchmark_main+0x94>
  78:	03b00793          	li	a5,59
  7c:	06a7e863          	bltu	a5,a0,ec <benchmark_main+0xa0>
  80:	03100793          	li	a5,49
  84:	06a7ea63          	bltu	a5,a0,f8 <benchmark_main+0xac>
  88:	02700793          	li	a5,39
  8c:	06a7ec63          	bltu	a5,a0,104 <benchmark_main+0xb8>
  90:	01d00793          	li	a5,29
  94:	06a7ee63          	bltu	a5,a0,110 <benchmark_main+0xc4>
  98:	01300793          	li	a5,19
  9c:	08a7e063          	bltu	a5,a0,11c <benchmark_main+0xd0>
  a0:	00900793          	li	a5,9
  a4:	08a7f263          	bgeu	a5,a0,128 <benchmark_main+0xdc>
  a8:	00a00513          	li	a0,10
  ac:	f79ff0ef          	jal	24 <putchar_uart>
  b0:	00c0006f          	j	bc <benchmark_main+0x70>
  b4:	06400513          	li	a0,100
  b8:	f6dff0ef          	jal	24 <putchar_uart>
  bc:	00c12083          	lw	ra,12(sp)
  c0:	01010113          	addi	sp,sp,16
  c4:	00008067          	ret
  c8:	05a00513          	li	a0,90
  cc:	f59ff0ef          	jal	24 <putchar_uart>
  d0:	fedff06f          	j	bc <benchmark_main+0x70>
  d4:	05000513          	li	a0,80
  d8:	f4dff0ef          	jal	24 <putchar_uart>
  dc:	fe1ff06f          	j	bc <benchmark_main+0x70>
  e0:	04600513          	li	a0,70
  e4:	f41ff0ef          	jal	24 <putchar_uart>
  e8:	fd5ff06f          	j	bc <benchmark_main+0x70>
  ec:	03c00513          	li	a0,60
  f0:	f35ff0ef          	jal	24 <putchar_uart>
  f4:	fc9ff06f          	j	bc <benchmark_main+0x70>
  f8:	03200513          	li	a0,50
  fc:	f29ff0ef          	jal	24 <putchar_uart>
 100:	fbdff06f          	j	bc <benchmark_main+0x70>
 104:	02800513          	li	a0,40
 108:	f1dff0ef          	jal	24 <putchar_uart>
 10c:	fb1ff06f          	j	bc <benchmark_main+0x70>
 110:	01e00513          	li	a0,30
 114:	f11ff0ef          	jal	24 <putchar_uart>
 118:	fa5ff06f          	j	bc <benchmark_main+0x70>
 11c:	01400513          	li	a0,20
 120:	f05ff0ef          	jal	24 <putchar_uart>
 124:	f99ff06f          	j	bc <benchmark_main+0x70>
 128:	00000513          	li	a0,0
 12c:	ef9ff0ef          	jal	24 <putchar_uart>
 130:	f8dff06f          	j	bc <benchmark_main+0x70>
