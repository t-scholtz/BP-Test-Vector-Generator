
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/crc32/crc32.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <seed+0x1fff0>
  34:	00112623          	sw	ra,12(sp)
  38:	0b0000ef          	jal	e8 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.crc32pseudo:

0000004c <crc32pseudo>:
  4c:	000407b7          	lui	a5,0x40
  50:	0007a703          	lw	a4,0(a5) # 40000 <seed>
  54:	04000693          	li	a3,64
  58:	fff00513          	li	a0,-1
  5c:	00003837          	lui	a6,0x3
  60:	03980813          	addi	a6,a6,57 # 3039 <__rodata_end+0x2b05>
  64:	800005b7          	lui	a1,0x80000
  68:	fff58593          	addi	a1,a1,-1 # 7fffffff <IO_BASE+0x3fffffff>
  6c:	13400613          	li	a2,308
  70:	00871793          	slli	a5,a4,0x8
  74:	40e787b3          	sub	a5,a5,a4
  78:	00379793          	slli	a5,a5,0x3
  7c:	00e787b3          	add	a5,a5,a4
  80:	00779793          	slli	a5,a5,0x7
  84:	00e787b3          	add	a5,a5,a4
  88:	00379793          	slli	a5,a5,0x3
  8c:	40e787b3          	sub	a5,a5,a4
  90:	00579893          	slli	a7,a5,0x5
  94:	011787b3          	add	a5,a5,a7
  98:	00279793          	slli	a5,a5,0x2
  9c:	40e787b3          	sub	a5,a5,a4
  a0:	00279793          	slli	a5,a5,0x2
  a4:	00e787b3          	add	a5,a5,a4
  a8:	010787b3          	add	a5,a5,a6
  ac:	00b7f733          	and	a4,a5,a1
  b0:	01075793          	srli	a5,a4,0x10
  b4:	00f547b3          	xor	a5,a0,a5
  b8:	0ff7f793          	zext.b	a5,a5
  bc:	00279793          	slli	a5,a5,0x2
  c0:	00f607b3          	add	a5,a2,a5
  c4:	0007a783          	lw	a5,0(a5)
  c8:	00855513          	srli	a0,a0,0x8
  cc:	00a7c533          	xor	a0,a5,a0
  d0:	fff68693          	addi	a3,a3,-1
  d4:	f8069ee3          	bnez	a3,70 <crc32pseudo+0x24>
  d8:	000407b7          	lui	a5,0x40
  dc:	00e7a023          	sw	a4,0(a5) # 40000 <seed>
  e0:	fff54513          	not	a0,a0
  e4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000e8 <benchmark_main>:
  e8:	ff010113          	addi	sp,sp,-16
  ec:	00112623          	sw	ra,12(sp)
  f0:	00812423          	sw	s0,8(sp)
  f4:	f25ff0ef          	jal	18 <getchar_uart>
  f8:	00151513          	slli	a0,a0,0x1
  fc:	00155513          	srli	a0,a0,0x1
 100:	000407b7          	lui	a5,0x40
 104:	00a7a023          	sw	a0,0(a5) # 40000 <seed>
 108:	f45ff0ef          	jal	4c <crc32pseudo>
 10c:	00050413          	mv	s0,a0
 110:	f15ff0ef          	jal	24 <putchar_uart>
 114:	01141513          	slli	a0,s0,0x11
 118:	01155513          	srli	a0,a0,0x11
 11c:	f09ff0ef          	jal	24 <putchar_uart>
 120:	00000513          	li	a0,0
 124:	00c12083          	lw	ra,12(sp)
 128:	00812403          	lw	s0,8(sp)
 12c:	01010113          	addi	sp,sp,16
 130:	00008067          	ret
