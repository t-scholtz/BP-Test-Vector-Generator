Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	0e4000ef          	jal	ec <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.insertionSort:

00000018 <insertionSort>:
  18:	00100793          	li	a5,1
  1c:	06b7d263          	bge	a5,a1,80 <insertionSort+0x68>
  20:	00450813          	addi	a6,a0,4
  24:	00259593          	slli	a1,a1,0x2
  28:	00b50333          	add	t1,a0,a1
  2c:	00000893          	li	a7,0
  30:	fff00593          	li	a1,-1
  34:	0200006f          	j	54 <insertionSort+0x3c>
  38:	00170713          	addi	a4,a4,1
  3c:	00271713          	slli	a4,a4,0x2
  40:	00e50733          	add	a4,a0,a4
  44:	00c72023          	sw	a2,0(a4)
  48:	00188893          	addi	a7,a7,1
  4c:	00480813          	addi	a6,a6,4
  50:	02680863          	beq	a6,t1,80 <insertionSort+0x68>
  54:	00082603          	lw	a2,0(a6)
  58:	00088713          	mv	a4,a7
  5c:	00080793          	mv	a5,a6
  60:	fc08cce3          	bltz	a7,38 <insertionSort+0x20>
  64:	ffc7a683          	lw	a3,-4(a5)
  68:	fcd658e3          	bge	a2,a3,38 <insertionSort+0x20>
  6c:	00d7a023          	sw	a3,0(a5)
  70:	fff70713          	addi	a4,a4,-1
  74:	ffc78793          	addi	a5,a5,-4
  78:	feb716e3          	bne	a4,a1,64 <insertionSort+0x4c>
  7c:	fbdff06f          	j	38 <insertionSort+0x20>
  80:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000084 <benchmark_main>:
  84:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  88:	00112e23          	sw	ra,28(sp)
  8c:	00812c23          	sw	s0,24(sp)
  90:	00912a23          	sw	s1,20(sp)
  94:	01212823          	sw	s2,16(sp)
  98:	00010413          	mv	s0,sp
  9c:	01010913          	addi	s2,sp,16
  a0:	00040493          	mv	s1,s0
  a4:	064000ef          	jal	108 <getchar_uart>
  a8:	00a4a023          	sw	a0,0(s1)
  ac:	00448493          	addi	s1,s1,4
  b0:	ff249ae3          	bne	s1,s2,a4 <benchmark_main+0x20>
  b4:	00400593          	li	a1,4
  b8:	00010513          	mv	a0,sp
  bc:	f5dff0ef          	jal	18 <insertionSort>
  c0:	00042503          	lw	a0,0(s0)
  c4:	050000ef          	jal	114 <putchar_uart>
  c8:	00440413          	addi	s0,s0,4
  cc:	ff241ae3          	bne	s0,s2,c0 <benchmark_main+0x3c>
  d0:	00000513          	li	a0,0
  d4:	01c12083          	lw	ra,28(sp)
  d8:	01812403          	lw	s0,24(sp)
  dc:	01412483          	lw	s1,20(sp)
  e0:	01012903          	lw	s2,16(sp)
  e4:	02010113          	addi	sp,sp,32
  e8:	00008067          	ret

Disassembly of section .text.main:

000000ec <main>:
  ec:	ff010113          	addi	sp,sp,-16
  f0:	00112623          	sw	ra,12(sp)
  f4:	f91ff0ef          	jal	84 <benchmark_main>
  f8:	00000513          	li	a0,0
  fc:	00c12083          	lw	ra,12(sp)
 100:	01010113          	addi	sp,sp,16
 104:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000108 <getchar_uart>:
 108:	400007b7          	lui	a5,0x40000
 10c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 110:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000114 <putchar_uart>:
 114:	400007b7          	lui	a5,0x40000
 118:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 11c:	00008067          	ret

