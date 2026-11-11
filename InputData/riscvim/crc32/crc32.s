
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/crc32/crc32.elf:     file format elf32-littleriscv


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
  2c:	084000ef          	jal	b0 <benchmark_main>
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
  50:	41c658b7          	lui	a7,0x41c65
  54:	e6d88893          	addi	a7,a7,-403 # 41c64e6d <IO_BASE+0x1c64e6d>
  58:	00003837          	lui	a6,0x3
  5c:	03980813          	addi	a6,a6,57 # 3039 <__rodata_end+0x2b49>
  60:	800005b7          	lui	a1,0x80000
  64:	fff58593          	addi	a1,a1,-1 # 7fffffff <IO_BASE+0x3fffffff>
  68:	0f000613          	li	a2,240
  6c:	03170733          	mul	a4,a4,a7
  70:	01070733          	add	a4,a4,a6
  74:	00b77733          	and	a4,a4,a1
  78:	01075793          	srli	a5,a4,0x10
  7c:	00f547b3          	xor	a5,a0,a5
  80:	0ff7f793          	zext.b	a5,a5
  84:	00279793          	slli	a5,a5,0x2
  88:	00f607b3          	add	a5,a2,a5
  8c:	0007a783          	lw	a5,0(a5)
  90:	00855513          	srli	a0,a0,0x8
  94:	00a7c533          	xor	a0,a5,a0
  98:	fff68693          	addi	a3,a3,-1
  9c:	fc0698e3          	bnez	a3,6c <crc32pseudo+0x2c>
  a0:	000407b7          	lui	a5,0x40
  a4:	00e7a023          	sw	a4,0(a5) # 40000 <seed>
  a8:	fff54513          	not	a0,a0
  ac:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000b0 <benchmark_main>:
  b0:	ff010113          	addi	sp,sp,-16
  b4:	00112623          	sw	ra,12(sp)
  b8:	00812423          	sw	s0,8(sp)
  bc:	000407b7          	lui	a5,0x40
  c0:	0007a023          	sw	zero,0(a5) # 40000 <seed>
  c4:	f7dff0ef          	jal	40 <crc32pseudo>
  c8:	00050413          	mv	s0,a0
  cc:	f4dff0ef          	jal	18 <putchar_uart>
  d0:	01141513          	slli	a0,s0,0x11
  d4:	01155513          	srli	a0,a0,0x11
  d8:	f41ff0ef          	jal	18 <putchar_uart>
  dc:	00000513          	li	a0,0
  e0:	00c12083          	lw	ra,12(sp)
  e4:	00812403          	lw	s0,8(sp)
  e8:	01010113          	addi	sp,sp,16
  ec:	00008067          	ret
