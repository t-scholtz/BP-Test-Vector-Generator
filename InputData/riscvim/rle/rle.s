
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/rle/rle.elf:     file format elf32-littleriscv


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
  38:	1d4000ef          	jal	20c <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.rle_encode_block:

0000004c <rle_encode_block>:
  4c:	00050f13          	mv	t5,a0
  50:	fff00813          	li	a6,-1
  54:	00000513          	li	a0,0
  58:	00000793          	li	a5,0
  5c:	00300313          	li	t1,3
  60:	00279613          	slli	a2,a5,0x2
  64:	00cf0633          	add	a2,t5,a2
  68:	00251693          	slli	a3,a0,0x2
  6c:	00d586b3          	add	a3,a1,a3
  70:	08f34463          	blt	t1,a5,f8 <rle_encode_block+0xac>
  74:	00178793          	addi	a5,a5,1
  78:	00062703          	lw	a4,0(a2)
  7c:	00150893          	addi	a7,a0,1
  80:	00e6a023          	sw	a4,0(a3)
  84:	00460613          	addi	a2,a2,4
  88:	00468693          	addi	a3,a3,4
  8c:	00e80863          	beq	a6,a4,9c <rle_encode_block+0x50>
  90:	00070813          	mv	a6,a4
  94:	00088513          	mv	a0,a7
  98:	fd9ff06f          	j	70 <rle_encode_block+0x24>
  9c:	00279693          	slli	a3,a5,0x2
  a0:	00df06b3          	add	a3,t5,a3
  a4:	00000713          	li	a4,0
  a8:	00400e13          	li	t3,4
  ac:	0ff00e93          	li	t4,255
  b0:	09c78063          	beq	a5,t3,130 <rle_encode_block+0xe4>
  b4:	0006a603          	lw	a2,0(a3)
  b8:	05061263          	bne	a2,a6,fc <rle_encode_block+0xb0>
  bc:	00170713          	addi	a4,a4,1
  c0:	0ff77713          	zext.b	a4,a4
  c4:	00178793          	addi	a5,a5,1
  c8:	00468693          	addi	a3,a3,4
  cc:	ffd712e3          	bne	a4,t4,b0 <rle_encode_block+0x64>
  d0:	00250613          	addi	a2,a0,2
  d4:	00289893          	slli	a7,a7,0x2
  d8:	011588b3          	add	a7,a1,a7
  dc:	0ff00713          	li	a4,255
  e0:	00e8a023          	sw	a4,0(a7)
  e4:	00300713          	li	a4,3
  e8:	02f75263          	bge	a4,a5,10c <rle_encode_block+0xc0>
  ec:	00060513          	mv	a0,a2
  f0:	fff00813          	li	a6,-1
  f4:	f6dff06f          	j	60 <rle_encode_block+0x14>
  f8:	00008067          	ret
  fc:	00250613          	addi	a2,a0,2
 100:	00289693          	slli	a3,a7,0x2
 104:	00d586b3          	add	a3,a1,a3
 108:	00e6a023          	sw	a4,0(a3)
 10c:	00279713          	slli	a4,a5,0x2
 110:	00ef0733          	add	a4,t5,a4
 114:	00072803          	lw	a6,0(a4)
 118:	00350513          	addi	a0,a0,3
 11c:	00261713          	slli	a4,a2,0x2
 120:	00e58733          	add	a4,a1,a4
 124:	01072023          	sw	a6,0(a4)
 128:	00178793          	addi	a5,a5,1
 12c:	f35ff06f          	j	60 <rle_encode_block+0x14>
 130:	00250613          	addi	a2,a0,2
 134:	00289893          	slli	a7,a7,0x2
 138:	011588b3          	add	a7,a1,a7
 13c:	00e8a023          	sw	a4,0(a7)
 140:	fadff06f          	j	ec <rle_encode_block+0xa0>

Disassembly of section .text.rle_decode_block:

00000144 <rle_decode_block>:
 144:	00050e13          	mv	t3,a0
 148:	0ab05e63          	blez	a1,204 <rle_decode_block+0xc0>
 14c:	fff00313          	li	t1,-1
 150:	00000793          	li	a5,0
 154:	00000693          	li	a3,0
 158:	0700006f          	j	1c8 <rle_decode_block+0x84>
 15c:	00b8c463          	blt	a7,a1,164 <rle_decode_block+0x20>
 160:	00008067          	ret
 164:	00268693          	addi	a3,a3,2
 168:	010e0833          	add	a6,t3,a6
 16c:	00482883          	lw	a7,4(a6)
 170:	03105c63          	blez	a7,1a8 <rle_decode_block+0x64>
 174:	00300813          	li	a6,3
 178:	02a84e63          	blt	a6,a0,1b4 <rle_decode_block+0x70>
 17c:	00078813          	mv	a6,a5
 180:	011507b3          	add	a5,a0,a7
 184:	00400893          	li	a7,4
 188:	00150513          	addi	a0,a0,1
 18c:	00e82223          	sw	a4,4(a6)
 190:	02f50863          	beq	a0,a5,1c0 <rle_decode_block+0x7c>
 194:	00480813          	addi	a6,a6,4
 198:	ff1518e3          	bne	a0,a7,188 <rle_decode_block+0x44>
 19c:	00050793          	mv	a5,a0
 1a0:	fff00313          	li	t1,-1
 1a4:	0200006f          	j	1c4 <rle_decode_block+0x80>
 1a8:	00050793          	mv	a5,a0
 1ac:	fff00313          	li	t1,-1
 1b0:	0140006f          	j	1c4 <rle_decode_block+0x80>
 1b4:	00050793          	mv	a5,a0
 1b8:	fff00313          	li	t1,-1
 1bc:	0080006f          	j	1c4 <rle_decode_block+0x80>
 1c0:	fff00313          	li	t1,-1
 1c4:	02b6dc63          	bge	a3,a1,1fc <rle_decode_block+0xb8>
 1c8:	00168893          	addi	a7,a3,1
 1cc:	00269813          	slli	a6,a3,0x2
 1d0:	010e0733          	add	a4,t3,a6
 1d4:	00072703          	lw	a4,0(a4)
 1d8:	00178513          	addi	a0,a5,1
 1dc:	00279793          	slli	a5,a5,0x2
 1e0:	00f607b3          	add	a5,a2,a5
 1e4:	00e7a023          	sw	a4,0(a5)
 1e8:	f6670ae3          	beq	a4,t1,15c <rle_decode_block+0x18>
 1ec:	00070313          	mv	t1,a4
 1f0:	00050793          	mv	a5,a0
 1f4:	00088693          	mv	a3,a7
 1f8:	fcdff06f          	j	1c4 <rle_decode_block+0x80>
 1fc:	00078513          	mv	a0,a5
 200:	00008067          	ret
 204:	00000513          	li	a0,0
 208:	00008067          	ret

Disassembly of section .text.benchmark_main:

0000020c <benchmark_main>:
 20c:	fb010113          	addi	sp,sp,-80
 210:	04112623          	sw	ra,76(sp)
 214:	04812423          	sw	s0,72(sp)
 218:	04912223          	sw	s1,68(sp)
 21c:	05212023          	sw	s2,64(sp)
 220:	03010413          	addi	s0,sp,48
 224:	04010493          	addi	s1,sp,64
 228:	df1ff0ef          	jal	18 <getchar_uart>
 22c:	00a42023          	sw	a0,0(s0)
 230:	00440413          	addi	s0,s0,4
 234:	fe941ae3          	bne	s0,s1,228 <benchmark_main+0x1c>
 238:	01010593          	addi	a1,sp,16
 23c:	03010513          	addi	a0,sp,48
 240:	e0dff0ef          	jal	4c <rle_encode_block>
 244:	00050913          	mv	s2,a0
 248:	02a05063          	blez	a0,268 <benchmark_main+0x5c>
 24c:	01010493          	addi	s1,sp,16
 250:	00000413          	li	s0,0
 254:	0004a503          	lw	a0,0(s1)
 258:	dcdff0ef          	jal	24 <putchar_uart>
 25c:	00140413          	addi	s0,s0,1
 260:	00448493          	addi	s1,s1,4
 264:	fe8918e3          	bne	s2,s0,254 <benchmark_main+0x48>
 268:	00010613          	mv	a2,sp
 26c:	00090593          	mv	a1,s2
 270:	01010513          	addi	a0,sp,16
 274:	ed1ff0ef          	jal	144 <rle_decode_block>
 278:	00050913          	mv	s2,a0
 27c:	02a05063          	blez	a0,29c <benchmark_main+0x90>
 280:	00010493          	mv	s1,sp
 284:	00000413          	li	s0,0
 288:	0004a503          	lw	a0,0(s1)
 28c:	d99ff0ef          	jal	24 <putchar_uart>
 290:	00140413          	addi	s0,s0,1
 294:	00448493          	addi	s1,s1,4
 298:	fe8918e3          	bne	s2,s0,288 <benchmark_main+0x7c>
 29c:	04c12083          	lw	ra,76(sp)
 2a0:	04812403          	lw	s0,72(sp)
 2a4:	04412483          	lw	s1,68(sp)
 2a8:	04012903          	lw	s2,64(sp)
 2ac:	05010113          	addi	sp,sp,80
 2b0:	00008067          	ret
