
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/intAVG/intAVG.elf:     file format elf32-littleriscv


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
  54:	00812423          	sw	s0,8(sp)
  58:	00912223          	sw	s1,4(sp)
  5c:	00a00413          	li	s0,10
  60:	00000493          	li	s1,0
  64:	fb5ff0ef          	jal	18 <getchar_uart>
  68:	00a484b3          	add	s1,s1,a0
  6c:	fff40413          	addi	s0,s0,-1
  70:	fe041ae3          	bnez	s0,64 <benchmark_main+0x18>
  74:	00a00513          	li	a0,10
  78:	02a4c533          	div	a0,s1,a0
  7c:	fa9ff0ef          	jal	24 <putchar_uart>
  80:	00000513          	li	a0,0
  84:	00c12083          	lw	ra,12(sp)
  88:	00812403          	lw	s0,8(sp)
  8c:	00412483          	lw	s1,4(sp)
  90:	01010113          	addi	sp,sp,16
  94:	00008067          	ret
