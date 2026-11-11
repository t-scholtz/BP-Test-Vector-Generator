
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/Div/Div.elf:     file format elf32-littleriscv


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
  38:	08c000ef          	jal	c4 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.__divsi3:

0000004c <__divsi3>:
  4c:	06058863          	beqz	a1,bc <__divsi3+0x70>
  50:	41f55793          	srai	a5,a0,0x1f
  54:	00a7c6b3          	xor	a3,a5,a0
  58:	40f686b3          	sub	a3,a3,a5
  5c:	41f5d793          	srai	a5,a1,0x1f
  60:	00b7c8b3          	xor	a7,a5,a1
  64:	40f888b3          	sub	a7,a7,a5
  68:	02000613          	li	a2,32
  6c:	00000793          	li	a5,0
  70:	00000713          	li	a4,0
  74:	00c0006f          	j	80 <__divsi3+0x34>
  78:	fff60613          	addi	a2,a2,-1
  7c:	02060463          	beqz	a2,a4 <__divsi3+0x58>
  80:	00179793          	slli	a5,a5,0x1
  84:	01f6d813          	srli	a6,a3,0x1f
  88:	00f867b3          	or	a5,a6,a5
  8c:	00169693          	slli	a3,a3,0x1
  90:	00171713          	slli	a4,a4,0x1
  94:	ff17e2e3          	bltu	a5,a7,78 <__divsi3+0x2c>
  98:	411787b3          	sub	a5,a5,a7
  9c:	00176713          	ori	a4,a4,1
  a0:	fd9ff06f          	j	78 <__divsi3+0x2c>
  a4:	00a5c5b3          	xor	a1,a1,a0
  a8:	0005c663          	bltz	a1,b4 <__divsi3+0x68>
  ac:	00070513          	mv	a0,a4
  b0:	00008067          	ret
  b4:	40e00733          	neg	a4,a4
  b8:	ff5ff06f          	j	ac <__divsi3+0x60>
  bc:	fff00513          	li	a0,-1
  c0:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000c4 <benchmark_main>:
  c4:	ff010113          	addi	sp,sp,-16
  c8:	00112623          	sw	ra,12(sp)
  cc:	00812423          	sw	s0,8(sp)
  d0:	f49ff0ef          	jal	18 <getchar_uart>
  d4:	00050413          	mv	s0,a0
  d8:	f41ff0ef          	jal	18 <getchar_uart>
  dc:	00050593          	mv	a1,a0
  e0:	00040513          	mv	a0,s0
  e4:	f69ff0ef          	jal	4c <__divsi3>
  e8:	f3dff0ef          	jal	24 <putchar_uart>
  ec:	00000513          	li	a0,0
  f0:	00c12083          	lw	ra,12(sp)
  f4:	00812403          	lw	s0,8(sp)
  f8:	01010113          	addi	sp,sp,16
  fc:	00008067          	ret
