
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/crc32/crc32.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00030237          	lui	tp,0x30
   8:	01c000ef          	jal	24 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.putchar_uart:

00000018 <putchar_uart>:
  18:	400007b7          	lui	a5,0x40000
  1c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  20:	00008067          	ret

Disassembly of section .text.main:

00000024 <main>:
  24:	ff010113          	addi	sp,sp,-16 # 5fff0 <seed+0x1fff0>
  28:	00112623          	sw	ra,12(sp)
  2c:	0b0000ef          	jal	dc <benchmark_main>
  30:	00000513          	li	a0,0
  34:	00c12083          	lw	ra,12(sp)
  38:	01010113          	addi	sp,sp,16
  3c:	00008067          	ret

Disassembly of section .text.crc32pseudo:

00000040 <crc32pseudo>:
  40:	000407b7          	lui	a5,0x40
  44:	0007a703          	lw	a4,0(a5) # 40000 <seed>
  48:	04000693          	li	a3,64
  4c:	fff00513          	li	a0,-1
  50:	00003837          	lui	a6,0x3
  54:	03980813          	addi	a6,a6,57 # 3039 <__rodata_end+0x2b1d>
  58:	800005b7          	lui	a1,0x80000
  5c:	fff58593          	addi	a1,a1,-1 # 7fffffff <IO_BASE+0x3fffffff>
  60:	11c00613          	li	a2,284
  64:	00871793          	slli	a5,a4,0x8
  68:	40e787b3          	sub	a5,a5,a4
  6c:	00379793          	slli	a5,a5,0x3
  70:	00e787b3          	add	a5,a5,a4
  74:	00779793          	slli	a5,a5,0x7
  78:	00e787b3          	add	a5,a5,a4
  7c:	00379793          	slli	a5,a5,0x3
  80:	40e787b3          	sub	a5,a5,a4
  84:	00579893          	slli	a7,a5,0x5
  88:	011787b3          	add	a5,a5,a7
  8c:	00279793          	slli	a5,a5,0x2
  90:	40e787b3          	sub	a5,a5,a4
  94:	00279793          	slli	a5,a5,0x2
  98:	00e787b3          	add	a5,a5,a4
  9c:	010787b3          	add	a5,a5,a6
  a0:	00b7f733          	and	a4,a5,a1
  a4:	01075793          	srli	a5,a4,0x10
  a8:	00f547b3          	xor	a5,a0,a5
  ac:	0ff7f793          	zext.b	a5,a5
  b0:	00279793          	slli	a5,a5,0x2
  b4:	00f607b3          	add	a5,a2,a5
  b8:	0007a783          	lw	a5,0(a5)
  bc:	00855513          	srli	a0,a0,0x8
  c0:	00a7c533          	xor	a0,a5,a0
  c4:	fff68693          	addi	a3,a3,-1
  c8:	f8069ee3          	bnez	a3,64 <crc32pseudo+0x24>
  cc:	000407b7          	lui	a5,0x40
  d0:	00e7a023          	sw	a4,0(a5) # 40000 <seed>
  d4:	fff54513          	not	a0,a0
  d8:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000dc <benchmark_main>:
  dc:	ff010113          	addi	sp,sp,-16
  e0:	00112623          	sw	ra,12(sp)
  e4:	00812423          	sw	s0,8(sp)
  e8:	000407b7          	lui	a5,0x40
  ec:	0007a023          	sw	zero,0(a5) # 40000 <seed>
  f0:	f51ff0ef          	jal	40 <crc32pseudo>
  f4:	00050413          	mv	s0,a0
  f8:	f21ff0ef          	jal	18 <putchar_uart>
  fc:	01141513          	slli	a0,s0,0x11
 100:	01155513          	srli	a0,a0,0x11
 104:	f15ff0ef          	jal	18 <putchar_uart>
 108:	00000513          	li	a0,0
 10c:	00c12083          	lw	ra,12(sp)
 110:	00812403          	lw	s0,8(sp)
 114:	01010113          	addi	sp,sp,16
 118:	00008067          	ret
