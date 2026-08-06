Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	27c000ef          	jal	284 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	fd010113          	addi	sp,sp,-48 # 5ffd0 <seed+0x1f5b8>
  1c:	02112623          	sw	ra,44(sp)
  20:	02812423          	sw	s0,40(sp)
  24:	02912223          	sw	s1,36(sp)
  28:	03212023          	sw	s2,32(sp)
  2c:	01312e23          	sw	s3,28(sp)
  30:	01412c23          	sw	s4,24(sp)
  34:	01512a23          	sw	s5,20(sp)
  38:	01612823          	sw	s6,16(sp)
  3c:	01712623          	sw	s7,12(sp)
  40:	01812423          	sw	s8,8(sp)
  44:	01912223          	sw	s9,4(sp)
  48:	000015b7          	lui	a1,0x1
  4c:	a0c58593          	addi	a1,a1,-1524 # a0c <__rodata_end+0x744>
  50:	00040537          	lui	a0,0x40
  54:	00050513          	mv	a0,a0
  58:	198000ef          	jal	1f0 <init_heap_beebs>
  5c:	00001537          	lui	a0,0x1
  60:	a0a50513          	addi	a0,a0,-1526 # a0a <__rodata_end+0x742>
  64:	1b4000ef          	jal	218 <malloc_beebs>
  68:	00050a93          	mv	s5,a0
  6c:	00050993          	mv	s3,a0
  70:	00000a13          	li	s4,0
  74:	03000b13          	li	s6,48
  78:	05e00c93          	li	s9,94
  7c:	01a00913          	li	s2,26
  80:	00a00c13          	li	s8,10
  84:	01c0006f          	j	a0 <benchmark_main+0x88>
  88:	076b8e23          	sb	s6,124(s7)
  8c:	001a0a13          	addi	s4,s4,1
  90:	010a1a13          	slli	s4,s4,0x10
  94:	010a5a13          	srli	s4,s4,0x10
  98:	10198993          	addi	s3,s3,257
  9c:	058a0463          	beq	s4,s8,e4 <benchmark_main+0xcc>
  a0:	00098b93          	mv	s7,s3
  a4:	10100613          	li	a2,257
  a8:	00000593          	li	a1,0
  ac:	00098513          	mv	a0,s3
  b0:	1fc000ef          	jal	2ac <memset>
  b4:	09698e23          	sb	s6,156(s3)
  b8:	00598493          	addi	s1,s3,5
  bc:	039a77b3          	remu	a5,s4,s9
  c0:	00f484b3          	add	s1,s1,a5
  c4:	00098413          	mv	s0,s3
  c8:	0f4000ef          	jal	1bc <rand_beebs>
  cc:	03256533          	rem	a0,a0,s2
  d0:	04150513          	addi	a0,a0,65
  d4:	00a40023          	sb	a0,0(s0)
  d8:	00140413          	addi	s0,s0,1
  dc:	fe9416e3          	bne	s0,s1,c8 <benchmark_main+0xb0>
  e0:	fa9ff06f          	j	88 <benchmark_main+0x70>
  e4:	00500493          	li	s1,5
  e8:	00000993          	li	s3,0
  ec:	00a00913          	li	s2,10
  f0:	00001437          	lui	s0,0x1
  f4:	a0a40413          	addi	s0,s0,-1526 # a0a <__rodata_end+0x742>
  f8:	008a8433          	add	s0,s5,s0
  fc:	05c0006f          	j	158 <benchmark_main+0x140>
 100:	00074783          	lbu	a5,0(a4)
 104:	02078e63          	beqz	a5,140 <benchmark_main+0x128>
 108:	10158593          	addi	a1,a1,257
 10c:	04858263          	beq	a1,s0,150 <benchmark_main+0x138>
 110:	00058613          	mv	a2,a1
 114:	0005c783          	lbu	a5,0(a1)
 118:	00050713          	mv	a4,a0
 11c:	fe0782e3          	beqz	a5,100 <benchmark_main+0xe8>
 120:	00074683          	lbu	a3,0(a4)
 124:	fe0682e3          	beqz	a3,108 <benchmark_main+0xf0>
 128:	fef690e3          	bne	a3,a5,108 <benchmark_main+0xf0>
 12c:	00160613          	addi	a2,a2,1
 130:	00170713          	addi	a4,a4,1
 134:	00064783          	lbu	a5,0(a2)
 138:	fe0794e3          	bnez	a5,120 <benchmark_main+0x108>
 13c:	fc5ff06f          	j	100 <benchmark_main+0xe8>
 140:	00198993          	addi	s3,s3,1
 144:	0ff9f993          	zext.b	s3,s3
 148:	00098513          	mv	a0,s3
 14c:	154000ef          	jal	2a0 <putchar_uart>
 150:	00148493          	addi	s1,s1,1
 154:	01248e63          	beq	s1,s2,170 <benchmark_main+0x158>
 158:	0324e7b3          	rem	a5,s1,s2
 15c:	00879513          	slli	a0,a5,0x8
 160:	00f50533          	add	a0,a0,a5
 164:	00aa8533          	add	a0,s5,a0
 168:	000a8593          	mv	a1,s5
 16c:	fa5ff06f          	j	110 <benchmark_main+0xf8>
 170:	000a8513          	mv	a0,s5
 174:	10c000ef          	jal	280 <free_beebs>
 178:	ffb98513          	addi	a0,s3,-5
 17c:	00153513          	seqz	a0,a0
 180:	03050513          	addi	a0,a0,48
 184:	11c000ef          	jal	2a0 <putchar_uart>
 188:	02c12083          	lw	ra,44(sp)
 18c:	02812403          	lw	s0,40(sp)
 190:	02412483          	lw	s1,36(sp)
 194:	02012903          	lw	s2,32(sp)
 198:	01c12983          	lw	s3,28(sp)
 19c:	01812a03          	lw	s4,24(sp)
 1a0:	01412a83          	lw	s5,20(sp)
 1a4:	01012b03          	lw	s6,16(sp)
 1a8:	00c12b83          	lw	s7,12(sp)
 1ac:	00812c03          	lw	s8,8(sp)
 1b0:	00412c83          	lw	s9,4(sp)
 1b4:	03010113          	addi	sp,sp,48
 1b8:	00008067          	ret

Disassembly of section .text.rand_beebs:

000001bc <rand_beebs>:
 1bc:	00041737          	lui	a4,0x41
 1c0:	a1872503          	lw	a0,-1512(a4) # 40a18 <seed>
 1c4:	41c657b7          	lui	a5,0x41c65
 1c8:	e6d78793          	addi	a5,a5,-403 # 41c64e6d <IO_BASE+0x1c64e6d>
 1cc:	02f50533          	mul	a0,a0,a5
 1d0:	000037b7          	lui	a5,0x3
 1d4:	03978793          	addi	a5,a5,57 # 3039 <__rodata_end+0x2d71>
 1d8:	00f50533          	add	a0,a0,a5
 1dc:	00151513          	slli	a0,a0,0x1
 1e0:	00155513          	srli	a0,a0,0x1
 1e4:	a0a72c23          	sw	a0,-1512(a4)
 1e8:	01055513          	srli	a0,a0,0x10
 1ec:	00008067          	ret

Disassembly of section .text.init_heap_beebs:

000001f0 <init_heap_beebs>:
 1f0:	000417b7          	lui	a5,0x41
 1f4:	a007ac23          	sw	zero,-1512(a5) # 40a18 <seed>
 1f8:	000417b7          	lui	a5,0x41
 1fc:	a007a623          	sw	zero,-1524(a5) # 40a0c <heap_requested>
 200:	000417b7          	lui	a5,0x41
 204:	a0a7aa23          	sw	a0,-1516(a5) # 40a14 <heap_ptr>
 208:	00b50533          	add	a0,a0,a1
 20c:	000417b7          	lui	a5,0x41
 210:	a0a7a823          	sw	a0,-1520(a5) # 40a10 <heap_end>
 214:	00008067          	ret

Disassembly of section .text.malloc_beebs:

00000218 <malloc_beebs>:
 218:	00050793          	mv	a5,a0
 21c:	04050a63          	beqz	a0,270 <malloc_beebs+0x58>
 220:	00041737          	lui	a4,0x41
 224:	a1472503          	lw	a0,-1516(a4) # 40a14 <heap_ptr>
 228:	00f50733          	add	a4,a0,a5
 22c:	000416b7          	lui	a3,0x41
 230:	a0c6a683          	lw	a3,-1524(a3) # 40a0c <heap_requested>
 234:	00d787b3          	add	a5,a5,a3
 238:	00377613          	andi	a2,a4,3
 23c:	00060a63          	beqz	a2,250 <malloc_beebs+0x38>
 240:	00400693          	li	a3,4
 244:	40c686b3          	sub	a3,a3,a2
 248:	00d70733          	add	a4,a4,a3
 24c:	00d787b3          	add	a5,a5,a3
 250:	000416b7          	lui	a3,0x41
 254:	a0f6a623          	sw	a5,-1524(a3) # 40a0c <heap_requested>
 258:	000417b7          	lui	a5,0x41
 25c:	a107a783          	lw	a5,-1520(a5) # 40a10 <heap_end>
 260:	00e7ec63          	bltu	a5,a4,278 <malloc_beebs+0x60>
 264:	000417b7          	lui	a5,0x41
 268:	a0e7aa23          	sw	a4,-1516(a5) # 40a14 <heap_ptr>
 26c:	00008067          	ret
 270:	00000513          	li	a0,0
 274:	00008067          	ret
 278:	00000513          	li	a0,0
 27c:	00008067          	ret

Disassembly of section .text.free_beebs:

00000280 <free_beebs>:
 280:	00008067          	ret

Disassembly of section .text.main:

00000284 <main>:
 284:	ff010113          	addi	sp,sp,-16
 288:	00112623          	sw	ra,12(sp)
 28c:	d8dff0ef          	jal	18 <benchmark_main>
 290:	00000513          	li	a0,0
 294:	00c12083          	lw	ra,12(sp)
 298:	01010113          	addi	sp,sp,16
 29c:	00008067          	ret

Disassembly of section .text.putchar_uart:

000002a0 <putchar_uart>:
 2a0:	400007b7          	lui	a5,0x40000
 2a4:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 2a8:	00008067          	ret

Disassembly of section .text.memset:

000002ac <memset>:
 2ac:	00050313          	mv	t1,a0
 2b0:	00060a63          	beqz	a2,2c4 <memset+0x18>
 2b4:	00b30023          	sb	a1,0(t1)
 2b8:	fff60613          	addi	a2,a2,-1
 2bc:	00130313          	addi	t1,t1,1
 2c0:	fe061ae3          	bnez	a2,2b4 <memset+0x8>
 2c4:	00008067          	ret

