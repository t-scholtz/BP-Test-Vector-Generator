
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/binSearch/binSearch.elf:     file format elf32-littleriscv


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
  38:	0d0000ef          	jal	108 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.sort_array:

0000004c <sort_array>:
  4c:	00100793          	li	a5,1
  50:	06b7d263          	bge	a5,a1,b4 <sort_array+0x68>
  54:	00450813          	addi	a6,a0,4
  58:	00259593          	slli	a1,a1,0x2
  5c:	00b50333          	add	t1,a0,a1
  60:	00000893          	li	a7,0
  64:	fff00593          	li	a1,-1
  68:	0200006f          	j	88 <sort_array+0x3c>
  6c:	00170713          	addi	a4,a4,1
  70:	00271713          	slli	a4,a4,0x2
  74:	00e50733          	add	a4,a0,a4
  78:	00c72023          	sw	a2,0(a4)
  7c:	00188893          	addi	a7,a7,1
  80:	00480813          	addi	a6,a6,4
  84:	02680863          	beq	a6,t1,b4 <sort_array+0x68>
  88:	00082603          	lw	a2,0(a6)
  8c:	00088713          	mv	a4,a7
  90:	00080793          	mv	a5,a6
  94:	fc08cce3          	bltz	a7,6c <sort_array+0x20>
  98:	ffc7a683          	lw	a3,-4(a5)
  9c:	fcd658e3          	bge	a2,a3,6c <sort_array+0x20>
  a0:	00d7a023          	sw	a3,0(a5)
  a4:	fff70713          	addi	a4,a4,-1
  a8:	ffc78793          	addi	a5,a5,-4
  ac:	feb716e3          	bne	a4,a1,98 <sort_array+0x4c>
  b0:	fbdff06f          	j	6c <sort_array+0x20>
  b4:	00008067          	ret

Disassembly of section .text.binary_search:

000000b8 <binary_search>:
  b8:	00050713          	mv	a4,a0
  bc:	00b65a63          	bge	a2,a1,d0 <binary_search+0x18>
  c0:	fff00513          	li	a0,-1
  c4:	00008067          	ret
  c8:	fff50613          	addi	a2,a0,-1
  cc:	02b64a63          	blt	a2,a1,100 <binary_search+0x48>
  d0:	40b607b3          	sub	a5,a2,a1
  d4:	01f7d513          	srli	a0,a5,0x1f
  d8:	00f50533          	add	a0,a0,a5
  dc:	40155513          	srai	a0,a0,0x1
  e0:	00b50533          	add	a0,a0,a1
  e4:	00251793          	slli	a5,a0,0x2
  e8:	00f707b3          	add	a5,a4,a5
  ec:	0007a783          	lw	a5,0(a5)
  f0:	fcd78ae3          	beq	a5,a3,c4 <binary_search+0xc>
  f4:	fcd7dae3          	bge	a5,a3,c8 <binary_search+0x10>
  f8:	00150593          	addi	a1,a0,1
  fc:	fd1ff06f          	j	cc <binary_search+0x14>
 100:	fff00513          	li	a0,-1
 104:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000108 <benchmark_main>:
 108:	fe010113          	addi	sp,sp,-32
 10c:	00112e23          	sw	ra,28(sp)
 110:	00812c23          	sw	s0,24(sp)
 114:	00912a23          	sw	s1,20(sp)
 118:	00010413          	mv	s0,sp
 11c:	01010493          	addi	s1,sp,16
 120:	ef9ff0ef          	jal	18 <getchar_uart>
 124:	00a42023          	sw	a0,0(s0)
 128:	00440413          	addi	s0,s0,4
 12c:	fe941ae3          	bne	s0,s1,120 <benchmark_main+0x18>
 130:	00400593          	li	a1,4
 134:	00010513          	mv	a0,sp
 138:	f15ff0ef          	jal	4c <sort_array>
 13c:	eddff0ef          	jal	18 <getchar_uart>
 140:	00050693          	mv	a3,a0
 144:	00300613          	li	a2,3
 148:	00000593          	li	a1,0
 14c:	00010513          	mv	a0,sp
 150:	f69ff0ef          	jal	b8 <binary_search>
 154:	ed1ff0ef          	jal	24 <putchar_uart>
 158:	00000513          	li	a0,0
 15c:	01c12083          	lw	ra,28(sp)
 160:	01812403          	lw	s0,24(sp)
 164:	01412483          	lw	s1,20(sp)
 168:	02010113          	addi	sp,sp,32
 16c:	00008067          	ret
