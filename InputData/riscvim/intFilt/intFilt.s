
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/intFilt/intFilt.elf:     file format elf32-littleriscv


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
  4c:	fc010113          	addi	sp,sp,-64
  50:	02112e23          	sw	ra,60(sp)
  54:	02812c23          	sw	s0,56(sp)
  58:	02912a23          	sw	s1,52(sp)
  5c:	03212823          	sw	s2,48(sp)
  60:	03312623          	sw	s3,44(sp)
  64:	03412423          	sw	s4,40(sp)
  68:	03512223          	sw	s5,36(sp)
  6c:	00012023          	sw	zero,0(sp)
  70:	00012223          	sw	zero,4(sp)
  74:	00012423          	sw	zero,8(sp)
  78:	00012623          	sw	zero,12(sp)
  7c:	00012823          	sw	zero,16(sp)
  80:	00012a23          	sw	zero,20(sp)
  84:	00012c23          	sw	zero,24(sp)
  88:	00011e23          	sh	zero,28(sp)
  8c:	00610493          	addi	s1,sp,6
  90:	00010413          	mv	s0,sp
  94:	01e10913          	addi	s2,sp,30
  98:	f81ff0ef          	jal	18 <getchar_uart>
  9c:	00a49023          	sh	a0,0(s1)
  a0:	00248493          	addi	s1,s1,2
  a4:	ff249ae3          	bne	s1,s2,98 <benchmark_main+0x4c>
  a8:	f71ff0ef          	jal	18 <getchar_uart>
  ac:	01051a93          	slli	s5,a0,0x10
  b0:	410ada93          	srai	s5,s5,0x10
  b4:	f65ff0ef          	jal	18 <getchar_uart>
  b8:	01051a13          	slli	s4,a0,0x10
  bc:	410a5a13          	srai	s4,s4,0x10
  c0:	f59ff0ef          	jal	18 <getchar_uart>
  c4:	01051993          	slli	s3,a0,0x10
  c8:	4109d993          	srai	s3,s3,0x10
  cc:	f4dff0ef          	jal	18 <getchar_uart>
  d0:	01051913          	slli	s2,a0,0x10
  d4:	41095913          	srai	s2,s2,0x10
  d8:	01810493          	addi	s1,sp,24
  dc:	00641783          	lh	a5,6(s0)
  e0:	035787b3          	mul	a5,a5,s5
  e4:	00441703          	lh	a4,4(s0)
  e8:	03470733          	mul	a4,a4,s4
  ec:	00e787b3          	add	a5,a5,a4
  f0:	00241703          	lh	a4,2(s0)
  f4:	03370733          	mul	a4,a4,s3
  f8:	00e787b3          	add	a5,a5,a4
  fc:	00041503          	lh	a0,0(s0)
 100:	03250533          	mul	a0,a0,s2
 104:	00a78533          	add	a0,a5,a0
 108:	f1dff0ef          	jal	24 <putchar_uart>
 10c:	00240413          	addi	s0,s0,2
 110:	fc9416e3          	bne	s0,s1,dc <benchmark_main+0x90>
 114:	00000513          	li	a0,0
 118:	f0dff0ef          	jal	24 <putchar_uart>
 11c:	00000513          	li	a0,0
 120:	03c12083          	lw	ra,60(sp)
 124:	03812403          	lw	s0,56(sp)
 128:	03412483          	lw	s1,52(sp)
 12c:	03012903          	lw	s2,48(sp)
 130:	02c12983          	lw	s3,44(sp)
 134:	02812a03          	lw	s4,40(sp)
 138:	02412a83          	lw	s5,36(sp)
 13c:	04010113          	addi	sp,sp,64
 140:	00008067          	ret
