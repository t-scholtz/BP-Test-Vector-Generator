
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/InSort/InSort.elf:     file format elf32-littleriscv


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
  38:	080000ef          	jal	b8 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.insertionSort:

0000004c <insertionSort>:
  4c:	00100793          	li	a5,1
  50:	06b7d263          	bge	a5,a1,b4 <insertionSort+0x68>
  54:	00450813          	addi	a6,a0,4
  58:	00259593          	slli	a1,a1,0x2
  5c:	00b50333          	add	t1,a0,a1
  60:	00000893          	li	a7,0
  64:	fff00593          	li	a1,-1
  68:	0200006f          	j	88 <insertionSort+0x3c>
  6c:	00170713          	addi	a4,a4,1
  70:	00271713          	slli	a4,a4,0x2
  74:	00e50733          	add	a4,a0,a4
  78:	00c72023          	sw	a2,0(a4)
  7c:	00188893          	addi	a7,a7,1
  80:	00480813          	addi	a6,a6,4
  84:	02680863          	beq	a6,t1,b4 <insertionSort+0x68>
  88:	00082603          	lw	a2,0(a6)
  8c:	00088713          	mv	a4,a7
  90:	00080793          	mv	a5,a6
  94:	fc08cce3          	bltz	a7,6c <insertionSort+0x20>
  98:	ffc7a683          	lw	a3,-4(a5)
  9c:	fcd658e3          	bge	a2,a3,6c <insertionSort+0x20>
  a0:	00d7a023          	sw	a3,0(a5)
  a4:	fff70713          	addi	a4,a4,-1
  a8:	ffc78793          	addi	a5,a5,-4
  ac:	feb716e3          	bne	a4,a1,98 <insertionSort+0x4c>
  b0:	fbdff06f          	j	6c <insertionSort+0x20>
  b4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000b8 <benchmark_main>:
  b8:	fe010113          	addi	sp,sp,-32
  bc:	00112e23          	sw	ra,28(sp)
  c0:	00812c23          	sw	s0,24(sp)
  c4:	00912a23          	sw	s1,20(sp)
  c8:	01212823          	sw	s2,16(sp)
  cc:	00010413          	mv	s0,sp
  d0:	01010913          	addi	s2,sp,16
  d4:	00040493          	mv	s1,s0
  d8:	f41ff0ef          	jal	18 <getchar_uart>
  dc:	00a4a023          	sw	a0,0(s1)
  e0:	00448493          	addi	s1,s1,4
  e4:	ff249ae3          	bne	s1,s2,d8 <benchmark_main+0x20>
  e8:	00400593          	li	a1,4
  ec:	00010513          	mv	a0,sp
  f0:	f5dff0ef          	jal	4c <insertionSort>
  f4:	00042503          	lw	a0,0(s0)
  f8:	f2dff0ef          	jal	24 <putchar_uart>
  fc:	00440413          	addi	s0,s0,4
 100:	ff241ae3          	bne	s0,s2,f4 <benchmark_main+0x3c>
 104:	00000513          	li	a0,0
 108:	01c12083          	lw	ra,28(sp)
 10c:	01812403          	lw	s0,24(sp)
 110:	01412483          	lw	s1,20(sp)
 114:	01012903          	lw	s2,16(sp)
 118:	02010113          	addi	sp,sp,32
 11c:	00008067          	ret
