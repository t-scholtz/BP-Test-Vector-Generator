Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	278000ef          	jal	280 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.rle_encode_block:

00000018 <rle_encode_block>:
  18:	00050f13          	mv	t5,a0
  1c:	fff00813          	li	a6,-1
  20:	00000513          	li	a0,0
  24:	00000793          	li	a5,0
  28:	00300313          	li	t1,3
  2c:	00279613          	slli	a2,a5,0x2
  30:	00cf0633          	add	a2,t5,a2
  34:	00251693          	slli	a3,a0,0x2
  38:	00d586b3          	add	a3,a1,a3
  3c:	08f34463          	blt	t1,a5,c4 <rle_encode_block+0xac>
  40:	00178793          	addi	a5,a5,1
  44:	00062703          	lw	a4,0(a2)
  48:	00150893          	addi	a7,a0,1
  4c:	00e6a023          	sw	a4,0(a3)
  50:	00460613          	addi	a2,a2,4
  54:	00468693          	addi	a3,a3,4
  58:	00e80863          	beq	a6,a4,68 <rle_encode_block+0x50>
  5c:	00070813          	mv	a6,a4
  60:	00088513          	mv	a0,a7
  64:	fd9ff06f          	j	3c <rle_encode_block+0x24>
  68:	00279693          	slli	a3,a5,0x2
  6c:	00df06b3          	add	a3,t5,a3
  70:	00000713          	li	a4,0
  74:	00400e13          	li	t3,4
  78:	0ff00e93          	li	t4,255
  7c:	09c78063          	beq	a5,t3,fc <rle_encode_block+0xe4>
  80:	0006a603          	lw	a2,0(a3)
  84:	05061263          	bne	a2,a6,c8 <rle_encode_block+0xb0>
  88:	00170713          	addi	a4,a4,1
  8c:	0ff77713          	zext.b	a4,a4
  90:	00178793          	addi	a5,a5,1
  94:	00468693          	addi	a3,a3,4
  98:	ffd712e3          	bne	a4,t4,7c <rle_encode_block+0x64>
  9c:	00250613          	addi	a2,a0,2
  a0:	00289893          	slli	a7,a7,0x2
  a4:	011588b3          	add	a7,a1,a7
  a8:	0ff00713          	li	a4,255
  ac:	00e8a023          	sw	a4,0(a7)
  b0:	00300713          	li	a4,3
  b4:	02f75263          	bge	a4,a5,d8 <rle_encode_block+0xc0>
  b8:	00060513          	mv	a0,a2
  bc:	fff00813          	li	a6,-1
  c0:	f6dff06f          	j	2c <rle_encode_block+0x14>
  c4:	00008067          	ret
  c8:	00250613          	addi	a2,a0,2
  cc:	00289693          	slli	a3,a7,0x2
  d0:	00d586b3          	add	a3,a1,a3
  d4:	00e6a023          	sw	a4,0(a3)
  d8:	00279713          	slli	a4,a5,0x2
  dc:	00ef0733          	add	a4,t5,a4
  e0:	00072803          	lw	a6,0(a4)
  e4:	00350513          	addi	a0,a0,3
  e8:	00261713          	slli	a4,a2,0x2
  ec:	00e58733          	add	a4,a1,a4
  f0:	01072023          	sw	a6,0(a4)
  f4:	00178793          	addi	a5,a5,1
  f8:	f35ff06f          	j	2c <rle_encode_block+0x14>
  fc:	00250613          	addi	a2,a0,2
 100:	00289893          	slli	a7,a7,0x2
 104:	011588b3          	add	a7,a1,a7
 108:	00e8a023          	sw	a4,0(a7)
 10c:	fadff06f          	j	b8 <rle_encode_block+0xa0>

Disassembly of section .text.rle_decode_block:

00000110 <rle_decode_block>:
 110:	00050e13          	mv	t3,a0
 114:	0ab05e63          	blez	a1,1d0 <rle_decode_block+0xc0>
 118:	fff00313          	li	t1,-1
 11c:	00000793          	li	a5,0
 120:	00000693          	li	a3,0
 124:	0700006f          	j	194 <rle_decode_block+0x84>
 128:	00b8c463          	blt	a7,a1,130 <rle_decode_block+0x20>
 12c:	00008067          	ret
 130:	00268693          	addi	a3,a3,2
 134:	010e0833          	add	a6,t3,a6
 138:	00482883          	lw	a7,4(a6)
 13c:	03105c63          	blez	a7,174 <rle_decode_block+0x64>
 140:	00300813          	li	a6,3
 144:	02a84e63          	blt	a6,a0,180 <rle_decode_block+0x70>
 148:	00078813          	mv	a6,a5
 14c:	011507b3          	add	a5,a0,a7
 150:	00400893          	li	a7,4
 154:	00150513          	addi	a0,a0,1
 158:	00e82223          	sw	a4,4(a6)
 15c:	02f50863          	beq	a0,a5,18c <rle_decode_block+0x7c>
 160:	00480813          	addi	a6,a6,4
 164:	ff1518e3          	bne	a0,a7,154 <rle_decode_block+0x44>
 168:	00050793          	mv	a5,a0
 16c:	fff00313          	li	t1,-1
 170:	0200006f          	j	190 <rle_decode_block+0x80>
 174:	00050793          	mv	a5,a0
 178:	fff00313          	li	t1,-1
 17c:	0140006f          	j	190 <rle_decode_block+0x80>
 180:	00050793          	mv	a5,a0
 184:	fff00313          	li	t1,-1
 188:	0080006f          	j	190 <rle_decode_block+0x80>
 18c:	fff00313          	li	t1,-1
 190:	02b6dc63          	bge	a3,a1,1c8 <rle_decode_block+0xb8>
 194:	00168893          	addi	a7,a3,1
 198:	00269813          	slli	a6,a3,0x2
 19c:	010e0733          	add	a4,t3,a6
 1a0:	00072703          	lw	a4,0(a4)
 1a4:	00178513          	addi	a0,a5,1
 1a8:	00279793          	slli	a5,a5,0x2
 1ac:	00f607b3          	add	a5,a2,a5
 1b0:	00e7a023          	sw	a4,0(a5)
 1b4:	f6670ae3          	beq	a4,t1,128 <rle_decode_block+0x18>
 1b8:	00070313          	mv	t1,a4
 1bc:	00050793          	mv	a5,a0
 1c0:	00088693          	mv	a3,a7
 1c4:	fcdff06f          	j	190 <rle_decode_block+0x80>
 1c8:	00078513          	mv	a0,a5
 1cc:	00008067          	ret
 1d0:	00000513          	li	a0,0
 1d4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000001d8 <benchmark_main>:
 1d8:	fb010113          	addi	sp,sp,-80 # 5ffb0 <__heap_start+0x1ffb0>
 1dc:	04112623          	sw	ra,76(sp)
 1e0:	04812423          	sw	s0,72(sp)
 1e4:	04912223          	sw	s1,68(sp)
 1e8:	05212023          	sw	s2,64(sp)
 1ec:	03010413          	addi	s0,sp,48
 1f0:	04010493          	addi	s1,sp,64
 1f4:	0a8000ef          	jal	29c <getchar_uart>
 1f8:	00a42023          	sw	a0,0(s0)
 1fc:	00440413          	addi	s0,s0,4
 200:	fe941ae3          	bne	s0,s1,1f4 <benchmark_main+0x1c>
 204:	01010593          	addi	a1,sp,16
 208:	03010513          	addi	a0,sp,48
 20c:	e0dff0ef          	jal	18 <rle_encode_block>
 210:	00050913          	mv	s2,a0
 214:	02a05063          	blez	a0,234 <benchmark_main+0x5c>
 218:	01010493          	addi	s1,sp,16
 21c:	00000413          	li	s0,0
 220:	0004a503          	lw	a0,0(s1)
 224:	084000ef          	jal	2a8 <putchar_uart>
 228:	00140413          	addi	s0,s0,1
 22c:	00448493          	addi	s1,s1,4
 230:	fe8918e3          	bne	s2,s0,220 <benchmark_main+0x48>
 234:	00010613          	mv	a2,sp
 238:	00090593          	mv	a1,s2
 23c:	01010513          	addi	a0,sp,16
 240:	ed1ff0ef          	jal	110 <rle_decode_block>
 244:	00050913          	mv	s2,a0
 248:	02a05063          	blez	a0,268 <benchmark_main+0x90>
 24c:	00010493          	mv	s1,sp
 250:	00000413          	li	s0,0
 254:	0004a503          	lw	a0,0(s1)
 258:	050000ef          	jal	2a8 <putchar_uart>
 25c:	00140413          	addi	s0,s0,1
 260:	00448493          	addi	s1,s1,4
 264:	fe8918e3          	bne	s2,s0,254 <benchmark_main+0x7c>
 268:	04c12083          	lw	ra,76(sp)
 26c:	04812403          	lw	s0,72(sp)
 270:	04412483          	lw	s1,68(sp)
 274:	04012903          	lw	s2,64(sp)
 278:	05010113          	addi	sp,sp,80
 27c:	00008067          	ret

Disassembly of section .text.main:

00000280 <main>:
 280:	ff010113          	addi	sp,sp,-16
 284:	00112623          	sw	ra,12(sp)
 288:	f51ff0ef          	jal	1d8 <benchmark_main>
 28c:	00000513          	li	a0,0
 290:	00c12083          	lw	ra,12(sp)
 294:	01010113          	addi	sp,sp,16
 298:	00008067          	ret

Disassembly of section .text.getchar_uart:

0000029c <getchar_uart>:
 29c:	400007b7          	lui	a5,0x40000
 2a0:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 2a4:	00008067          	ret

Disassembly of section .text.putchar_uart:

000002a8 <putchar_uart>:
 2a8:	400007b7          	lui	a5,0x40000
 2ac:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 2b0:	00008067          	ret

