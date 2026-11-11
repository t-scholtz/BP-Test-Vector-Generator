
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/intAVG/intAVG.elf:     file format elf32-littleriscv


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
  d0:	00912223          	sw	s1,4(sp)
  d4:	00a00413          	li	s0,10
  d8:	00000493          	li	s1,0
  dc:	f3dff0ef          	jal	18 <getchar_uart>
  e0:	00a484b3          	add	s1,s1,a0
  e4:	fff40413          	addi	s0,s0,-1
  e8:	fe041ae3          	bnez	s0,dc <benchmark_main+0x18>
  ec:	00a00593          	li	a1,10
  f0:	00048513          	mv	a0,s1
  f4:	f59ff0ef          	jal	4c <__divsi3>
  f8:	f2dff0ef          	jal	24 <putchar_uart>
  fc:	00000513          	li	a0,0
 100:	00c12083          	lw	ra,12(sp)
 104:	00812403          	lw	s0,8(sp)
 108:	00412483          	lw	s1,4(sp)
 10c:	01010113          	addi	sp,sp,16
 110:	00008067          	ret
