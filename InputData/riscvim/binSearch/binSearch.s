Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	134000ef          	jal	13c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.sort_array:

00000018 <sort_array>:
  18:	00100793          	li	a5,1
  1c:	06b7d263          	bge	a5,a1,80 <sort_array+0x68>
  20:	00450813          	addi	a6,a0,4
  24:	00259593          	slli	a1,a1,0x2
  28:	00b50333          	add	t1,a0,a1
  2c:	00000893          	li	a7,0
  30:	fff00593          	li	a1,-1
  34:	0200006f          	j	54 <sort_array+0x3c>
  38:	00170713          	addi	a4,a4,1
  3c:	00271713          	slli	a4,a4,0x2
  40:	00e50733          	add	a4,a0,a4
  44:	00c72023          	sw	a2,0(a4)
  48:	00188893          	addi	a7,a7,1
  4c:	00480813          	addi	a6,a6,4
  50:	02680863          	beq	a6,t1,80 <sort_array+0x68>
  54:	00082603          	lw	a2,0(a6)
  58:	00088713          	mv	a4,a7
  5c:	00080793          	mv	a5,a6
  60:	fc08cce3          	bltz	a7,38 <sort_array+0x20>
  64:	ffc7a683          	lw	a3,-4(a5)
  68:	fcd658e3          	bge	a2,a3,38 <sort_array+0x20>
  6c:	00d7a023          	sw	a3,0(a5)
  70:	fff70713          	addi	a4,a4,-1
  74:	ffc78793          	addi	a5,a5,-4
  78:	feb716e3          	bne	a4,a1,64 <sort_array+0x4c>
  7c:	fbdff06f          	j	38 <sort_array+0x20>
  80:	00008067          	ret

Disassembly of section .text.binary_search:

00000084 <binary_search>:
  84:	00050713          	mv	a4,a0
  88:	00b65a63          	bge	a2,a1,9c <binary_search+0x18>
  8c:	fff00513          	li	a0,-1
  90:	00008067          	ret
  94:	fff50613          	addi	a2,a0,-1
  98:	02b64a63          	blt	a2,a1,cc <binary_search+0x48>
  9c:	40b607b3          	sub	a5,a2,a1
  a0:	01f7d513          	srli	a0,a5,0x1f
  a4:	00f50533          	add	a0,a0,a5
  a8:	40155513          	srai	a0,a0,0x1
  ac:	00b50533          	add	a0,a0,a1
  b0:	00251793          	slli	a5,a0,0x2
  b4:	00f707b3          	add	a5,a4,a5
  b8:	0007a783          	lw	a5,0(a5)
  bc:	fcd78ae3          	beq	a5,a3,90 <binary_search+0xc>
  c0:	fcd7dae3          	bge	a5,a3,94 <binary_search+0x10>
  c4:	00150593          	addi	a1,a0,1
  c8:	fd1ff06f          	j	98 <binary_search+0x14>
  cc:	fff00513          	li	a0,-1
  d0:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000d4 <benchmark_main>:
  d4:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  d8:	00112e23          	sw	ra,28(sp)
  dc:	00812c23          	sw	s0,24(sp)
  e0:	00912a23          	sw	s1,20(sp)
  e4:	00010413          	mv	s0,sp
  e8:	01010493          	addi	s1,sp,16
  ec:	06c000ef          	jal	158 <getchar_uart>
  f0:	00a42023          	sw	a0,0(s0)
  f4:	00440413          	addi	s0,s0,4
  f8:	fe941ae3          	bne	s0,s1,ec <benchmark_main+0x18>
  fc:	00400593          	li	a1,4
 100:	00010513          	mv	a0,sp
 104:	f15ff0ef          	jal	18 <sort_array>
 108:	050000ef          	jal	158 <getchar_uart>
 10c:	00050693          	mv	a3,a0
 110:	00300613          	li	a2,3
 114:	00000593          	li	a1,0
 118:	00010513          	mv	a0,sp
 11c:	f69ff0ef          	jal	84 <binary_search>
 120:	044000ef          	jal	164 <putchar_uart>
 124:	00000513          	li	a0,0
 128:	01c12083          	lw	ra,28(sp)
 12c:	01812403          	lw	s0,24(sp)
 130:	01412483          	lw	s1,20(sp)
 134:	02010113          	addi	sp,sp,32
 138:	00008067          	ret

Disassembly of section .text.main:

0000013c <main>:
 13c:	ff010113          	addi	sp,sp,-16
 140:	00112623          	sw	ra,12(sp)
 144:	f91ff0ef          	jal	d4 <benchmark_main>
 148:	00000513          	li	a0,0
 14c:	00c12083          	lw	ra,12(sp)
 150:	01010113          	addi	sp,sp,16
 154:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000158 <getchar_uart>:
 158:	400007b7          	lui	a5,0x40000
 15c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 160:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000164 <putchar_uart>:
 164:	400007b7          	lui	a5,0x40000
 168:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 16c:	00008067          	ret

