
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/intFilt/intFilt.elf:     file format elf32-littleriscv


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
  38:	048000ef          	jal	80 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.__mulsi3:

0000004c <__mulsi3>:
  4c:	00050713          	mv	a4,a0
  50:	02000793          	li	a5,32
  54:	00000513          	li	a0,0
  58:	0140006f          	j	6c <__mulsi3+0x20>
  5c:	00171713          	slli	a4,a4,0x1
  60:	0015d593          	srli	a1,a1,0x1
  64:	fff78793          	addi	a5,a5,-1
  68:	00078a63          	beqz	a5,7c <__mulsi3+0x30>
  6c:	0015f693          	andi	a3,a1,1
  70:	fe0686e3          	beqz	a3,5c <__mulsi3+0x10>
  74:	00e50533          	add	a0,a0,a4
  78:	fe5ff06f          	j	5c <__mulsi3+0x10>
  7c:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000080 <benchmark_main>:
  80:	fc010113          	addi	sp,sp,-64
  84:	02112e23          	sw	ra,60(sp)
  88:	02812c23          	sw	s0,56(sp)
  8c:	02912a23          	sw	s1,52(sp)
  90:	03212823          	sw	s2,48(sp)
  94:	03312623          	sw	s3,44(sp)
  98:	03412423          	sw	s4,40(sp)
  9c:	03512223          	sw	s5,36(sp)
  a0:	03612023          	sw	s6,32(sp)
  a4:	00012023          	sw	zero,0(sp)
  a8:	00012223          	sw	zero,4(sp)
  ac:	00012423          	sw	zero,8(sp)
  b0:	00012623          	sw	zero,12(sp)
  b4:	00012823          	sw	zero,16(sp)
  b8:	00012a23          	sw	zero,20(sp)
  bc:	00012c23          	sw	zero,24(sp)
  c0:	00011e23          	sh	zero,28(sp)
  c4:	00610413          	addi	s0,sp,6
  c8:	00010493          	mv	s1,sp
  cc:	01e10913          	addi	s2,sp,30
  d0:	f49ff0ef          	jal	18 <getchar_uart>
  d4:	00a41023          	sh	a0,0(s0)
  d8:	00240413          	addi	s0,s0,2
  dc:	ff241ae3          	bne	s0,s2,d0 <benchmark_main+0x50>
  e0:	f39ff0ef          	jal	18 <getchar_uart>
  e4:	01051b13          	slli	s6,a0,0x10
  e8:	410b5b13          	srai	s6,s6,0x10
  ec:	f2dff0ef          	jal	18 <getchar_uart>
  f0:	01051a93          	slli	s5,a0,0x10
  f4:	410ada93          	srai	s5,s5,0x10
  f8:	f21ff0ef          	jal	18 <getchar_uart>
  fc:	01051a13          	slli	s4,a0,0x10
 100:	410a5a13          	srai	s4,s4,0x10
 104:	f15ff0ef          	jal	18 <getchar_uart>
 108:	01051993          	slli	s3,a0,0x10
 10c:	4109d993          	srai	s3,s3,0x10
 110:	01810913          	addi	s2,sp,24
 114:	000b0593          	mv	a1,s6
 118:	00649503          	lh	a0,6(s1)
 11c:	f31ff0ef          	jal	4c <__mulsi3>
 120:	00050413          	mv	s0,a0
 124:	000a8593          	mv	a1,s5
 128:	00449503          	lh	a0,4(s1)
 12c:	f21ff0ef          	jal	4c <__mulsi3>
 130:	00a40433          	add	s0,s0,a0
 134:	000a0593          	mv	a1,s4
 138:	00249503          	lh	a0,2(s1)
 13c:	f11ff0ef          	jal	4c <__mulsi3>
 140:	00a40433          	add	s0,s0,a0
 144:	00098593          	mv	a1,s3
 148:	00049503          	lh	a0,0(s1)
 14c:	f01ff0ef          	jal	4c <__mulsi3>
 150:	00a40533          	add	a0,s0,a0
 154:	ed1ff0ef          	jal	24 <putchar_uart>
 158:	00248493          	addi	s1,s1,2
 15c:	fb249ce3          	bne	s1,s2,114 <benchmark_main+0x94>
 160:	00000513          	li	a0,0
 164:	ec1ff0ef          	jal	24 <putchar_uart>
 168:	00000513          	li	a0,0
 16c:	03c12083          	lw	ra,60(sp)
 170:	03812403          	lw	s0,56(sp)
 174:	03412483          	lw	s1,52(sp)
 178:	03012903          	lw	s2,48(sp)
 17c:	02c12983          	lw	s3,44(sp)
 180:	02812a03          	lw	s4,40(sp)
 184:	02412a83          	lw	s5,36(sp)
 188:	02012b03          	lw	s6,32(sp)
 18c:	04010113          	addi	sp,sp,64
 190:	00008067          	ret
