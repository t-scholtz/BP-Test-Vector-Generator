
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/tarfind/tarfind.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <search_off+0x1ff34>
  34:	00112623          	sw	ra,12(sp)
  38:	234000ef          	jal	26c <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.memset:

0000004c <memset>:
  4c:	00060c63          	beqz	a2,64 <memset+0x18>
  50:	00c50633          	add	a2,a0,a2
  54:	00050793          	mv	a5,a0
  58:	00178793          	addi	a5,a5,1
  5c:	feb78fa3          	sb	a1,-1(a5)
  60:	fef61ce3          	bne	a2,a5,58 <memset+0xc>
  64:	00008067          	ret

Disassembly of section .text.benchmark_body:

00000068 <benchmark_body>:
  68:	fd010113          	addi	sp,sp,-48
  6c:	02112623          	sw	ra,44(sp)
  70:	02812423          	sw	s0,40(sp)
  74:	02912223          	sw	s1,36(sp)
  78:	03212023          	sw	s2,32(sp)
  7c:	01312e23          	sw	s3,28(sp)
  80:	01412c23          	sw	s4,24(sp)
  84:	01512a23          	sw	s5,20(sp)
  88:	01612823          	sw	s6,16(sp)
  8c:	01712623          	sw	s7,12(sp)
  90:	01812423          	sw	s8,8(sp)
  94:	01912223          	sw	s9,4(sp)
  98:	01a12023          	sw	s10,0(sp)
  9c:	000407b7          	lui	a5,0x40
  a0:	0ac78793          	addi	a5,a5,172 # 400ac <heap_requested>
  a4:	00040737          	lui	a4,0x40
  a8:	0af72823          	sw	a5,176(a4) # 400b0 <heap_end>
  ac:	00040737          	lui	a4,0x40
  b0:	0ac00693          	li	a3,172
  b4:	0ad72623          	sw	a3,172(a4) # 400ac <heap_requested>
  b8:	00040737          	lui	a4,0x40
  bc:	0af72a23          	sw	a5,180(a4) # 400b4 <heap_ptr>
  c0:	00040a37          	lui	s4,0x40
  c4:	000a0b13          	mv	s6,s4
  c8:	000a0a13          	mv	s4,s4
  cc:	00000a93          	li	s5,0
  d0:	03000c13          	li	s8,48
  d4:	ffc00d13          	li	s10,-4
  d8:	00040cb7          	lui	s9,0x40
  dc:	41c65937          	lui	s2,0x41c65
  e0:	e6d90913          	addi	s2,s2,-403 # 41c64e6d <IO_BASE+0x1c64e6d>
  e4:	000034b7          	lui	s1,0x3
  e8:	03948493          	addi	s1,s1,57 # 3039 <__rodata_end+0x2d71>
  ec:	80000437          	lui	s0,0x80000
  f0:	fff40413          	addi	s0,s0,-1 # 7fffffff <IO_BASE+0x3fffffff>
  f4:	01a00993          	li	s3,26
  f8:	000a0b93          	mv	s7,s4
  fc:	03900613          	li	a2,57
 100:	00000593          	li	a1,0
 104:	000a0513          	mv	a0,s4
 108:	f45ff0ef          	jal	4c <memset>
 10c:	41fad793          	srai	a5,s5,0x1f
 110:	01d7d793          	srli	a5,a5,0x1d
 114:	00fa85b3          	add	a1,s5,a5
 118:	0075f593          	andi	a1,a1,7
 11c:	40f585b3          	sub	a1,a1,a5
 120:	038a0823          	sb	s8,48(s4) # 40030 <heap_u+0x30>
 124:	0fa5ca63          	blt	a1,s10,218 <benchmark_body+0x1b0>
 128:	0b8ca783          	lw	a5,184(s9) # 400b8 <seed>
 12c:	005a0613          	addi	a2,s4,5
 130:	00b60633          	add	a2,a2,a1
 134:	000a0693          	mv	a3,s4
 138:	032787b3          	mul	a5,a5,s2
 13c:	009787b3          	add	a5,a5,s1
 140:	0087f7b3          	and	a5,a5,s0
 144:	0107d713          	srli	a4,a5,0x10
 148:	03376733          	rem	a4,a4,s3
 14c:	04170713          	addi	a4,a4,65
 150:	00e68023          	sb	a4,0(a3)
 154:	00168693          	addi	a3,a3,1
 158:	fec690e3          	bne	a3,a2,138 <benchmark_body+0xd0>
 15c:	0afcac23          	sw	a5,184(s9)
 160:	00bb85b3          	add	a1,s7,a1
 164:	00e58223          	sb	a4,4(a1)
 168:	018b8e23          	sb	s8,28(s7)
 16c:	001a8a93          	addi	s5,s5,1
 170:	00300793          	li	a5,3
 174:	00fa8663          	beq	s5,a5,180 <benchmark_body+0x118>
 178:	039a0a13          	addi	s4,s4,57
 17c:	f7dff06f          	j	f8 <benchmark_body+0x90>
 180:	000407b7          	lui	a5,0x40
 184:	0bc7a303          	lw	t1,188(a5) # 400bc <search_off>
 188:	00337313          	andi	t1,t1,3
 18c:	00130813          	addi	a6,t1,1
 190:	00430313          	addi	t1,t1,4
 194:	00000e13          	li	t3,0
 198:	00300f13          	li	t5,3
 19c:	00040eb7          	lui	t4,0x40
 1a0:	000e8e93          	mv	t4,t4
 1a4:	0abb0893          	addi	a7,s6,171
 1a8:	0500006f          	j	1f8 <benchmark_body+0x190>
 1ac:	00074783          	lbu	a5,0(a4)
 1b0:	02078e63          	beqz	a5,1ec <benchmark_body+0x184>
 1b4:	03958593          	addi	a1,a1,57
 1b8:	03158c63          	beq	a1,a7,1f0 <benchmark_body+0x188>
 1bc:	00058613          	mv	a2,a1
 1c0:	0005c783          	lbu	a5,0(a1)
 1c4:	00050713          	mv	a4,a0
 1c8:	fe0782e3          	beqz	a5,1ac <benchmark_body+0x144>
 1cc:	00074683          	lbu	a3,0(a4)
 1d0:	fe0682e3          	beqz	a3,1b4 <benchmark_body+0x14c>
 1d4:	fef690e3          	bne	a3,a5,1b4 <benchmark_body+0x14c>
 1d8:	00160613          	addi	a2,a2,1
 1dc:	00170713          	addi	a4,a4,1
 1e0:	00064783          	lbu	a5,0(a2)
 1e4:	fe0794e3          	bnez	a5,1cc <benchmark_body+0x164>
 1e8:	fc5ff06f          	j	1ac <benchmark_body+0x144>
 1ec:	001e0e13          	addi	t3,t3,1
 1f0:	00180813          	addi	a6,a6,1
 1f4:	02680c63          	beq	a6,t1,22c <benchmark_body+0x1c4>
 1f8:	03e867b3          	rem	a5,a6,t5
 1fc:	00379513          	slli	a0,a5,0x3
 200:	40f50533          	sub	a0,a0,a5
 204:	00351513          	slli	a0,a0,0x3
 208:	00f50533          	add	a0,a0,a5
 20c:	01d50533          	add	a0,a0,t4
 210:	000b0593          	mv	a1,s6
 214:	fa9ff06f          	j	1bc <benchmark_body+0x154>
 218:	03000793          	li	a5,48
 21c:	00fa0e23          	sb	a5,28(s4)
 220:	001a8a93          	addi	s5,s5,1
 224:	039a0a13          	addi	s4,s4,57
 228:	ed1ff06f          	j	f8 <benchmark_body+0x90>
 22c:	ffde0513          	addi	a0,t3,-3
 230:	00153513          	seqz	a0,a0
 234:	02c12083          	lw	ra,44(sp)
 238:	02812403          	lw	s0,40(sp)
 23c:	02412483          	lw	s1,36(sp)
 240:	02012903          	lw	s2,32(sp)
 244:	01c12983          	lw	s3,28(sp)
 248:	01812a03          	lw	s4,24(sp)
 24c:	01412a83          	lw	s5,20(sp)
 250:	01012b03          	lw	s6,16(sp)
 254:	00c12b83          	lw	s7,12(sp)
 258:	00812c03          	lw	s8,8(sp)
 25c:	00412c83          	lw	s9,4(sp)
 260:	00012d03          	lw	s10,0(sp)
 264:	03010113          	addi	sp,sp,48
 268:	00008067          	ret

Disassembly of section .text.benchmark_main:

0000026c <benchmark_main>:
 26c:	ff010113          	addi	sp,sp,-16
 270:	00112623          	sw	ra,12(sp)
 274:	00812423          	sw	s0,8(sp)
 278:	da1ff0ef          	jal	18 <getchar_uart>
 27c:	01151513          	slli	a0,a0,0x11
 280:	01155513          	srli	a0,a0,0x11
 284:	000407b7          	lui	a5,0x40
 288:	0aa7ac23          	sw	a0,184(a5) # 400b8 <seed>
 28c:	d8dff0ef          	jal	18 <getchar_uart>
 290:	00357513          	andi	a0,a0,3
 294:	000407b7          	lui	a5,0x40
 298:	0aa7ae23          	sw	a0,188(a5) # 400bc <search_off>
 29c:	dcdff0ef          	jal	68 <benchmark_body>
 2a0:	00050413          	mv	s0,a0
 2a4:	00300513          	li	a0,3
 2a8:	d7dff0ef          	jal	24 <putchar_uart>
 2ac:	00040513          	mv	a0,s0
 2b0:	d75ff0ef          	jal	24 <putchar_uart>
 2b4:	00000513          	li	a0,0
 2b8:	00c12083          	lw	ra,12(sp)
 2bc:	00812403          	lw	s0,8(sp)
 2c0:	01010113          	addi	sp,sp,16
 2c4:	00008067          	ret
