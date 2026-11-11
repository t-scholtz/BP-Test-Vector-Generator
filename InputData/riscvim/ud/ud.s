
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/ud/ud.elf:     file format elf32-littleriscv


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
  30:	ff010113          	addi	sp,sp,-16 # 5fff0 <chkerr+0x1ff30>
  34:	00112623          	sw	ra,12(sp)
  38:	014000ef          	jal	4c <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.benchmark_main:

0000004c <benchmark_main>:
  4c:	fb010113          	addi	sp,sp,-80
  50:	04112623          	sw	ra,76(sp)
  54:	04812423          	sw	s0,72(sp)
  58:	04912223          	sw	s1,68(sp)
  5c:	05212023          	sw	s2,64(sp)
  60:	03312e23          	sw	s3,60(sp)
  64:	03412c23          	sw	s4,56(sp)
  68:	03512a23          	sw	s5,52(sp)
  6c:	03612823          	sw	s6,48(sp)
  70:	03712623          	sw	s7,44(sp)
  74:	03812423          	sw	s8,40(sp)
  78:	00040c37          	lui	s8,0x40
  7c:	018c0c13          	addi	s8,s8,24 # 40018 <b>
  80:	00040bb7          	lui	s7,0x40
  84:	030b8b13          	addi	s6,s7,48 # 40030 <a>
  88:	030b8b93          	addi	s7,s7,48
  8c:	00000993          	li	s3,0
  90:	00600a13          	li	s4,6
  94:	0500006f          	j	e4 <benchmark_main+0x98>
  98:	00179793          	slli	a5,a5,0x1
  9c:	00f4a023          	sw	a5,0(s1)
  a0:	0004a783          	lw	a5,0(s1)
  a4:	00f90933          	add	s2,s2,a5
  a8:	00140413          	addi	s0,s0,1
  ac:	00448493          	addi	s1,s1,4
  b0:	03440063          	beq	s0,s4,d0 <benchmark_main+0x84>
  b4:	f65ff0ef          	jal	18 <getchar_uart>
  b8:	008a87b3          	add	a5,s5,s0
  bc:	00357513          	andi	a0,a0,3
  c0:	00a787b3          	add	a5,a5,a0
  c4:	fc898ae3          	beq	s3,s0,98 <benchmark_main+0x4c>
  c8:	00f4a023          	sw	a5,0(s1)
  cc:	fd5ff06f          	j	a0 <benchmark_main+0x54>
  d0:	00198993          	addi	s3,s3,1
  d4:	012c2023          	sw	s2,0(s8)
  d8:	004c0c13          	addi	s8,s8,4
  dc:	018b8b93          	addi	s7,s7,24
  e0:	01498c63          	beq	s3,s4,f8 <benchmark_main+0xac>
  e4:	000b8493          	mv	s1,s7
  e8:	00000413          	li	s0,0
  ec:	00000913          	li	s2,0
  f0:	00298a93          	addi	s5,s3,2
  f4:	fc1ff06f          	j	b4 <benchmark_main+0x68>
  f8:	000403b7          	lui	t2,0x40
  fc:	04838293          	addi	t0,t2,72 # 40048 <a+0x18>
 100:	090b0493          	addi	s1,s6,144
 104:	04838e93          	addi	t4,t2,72
 108:	00048313          	mv	t1,s1
 10c:	000b0893          	mv	a7,s6
 110:	04838393          	addi	t2,t2,72
 114:	00000e13          	li	t3,0
 118:	00000413          	li	s0,0
 11c:	018b0b13          	addi	s6,s6,24
 120:	00500913          	li	s2,5
 124:	0b80006f          	j	1dc <benchmark_main+0x190>
 128:	0008a783          	lw	a5,0(a7)
 12c:	02f6c6b3          	div	a3,a3,a5
 130:	00d9a023          	sw	a3,0(s3)
 134:	01858593          	addi	a1,a1,24
 138:	02658c63          	beq	a1,t1,170 <benchmark_main+0x124>
 13c:	00058993          	mv	s3,a1
 140:	0005a683          	lw	a3,0(a1)
 144:	ffc052e3          	blez	t3,128 <benchmark_main+0xdc>
 148:	00ba0633          	add	a2,s4,a1
 14c:	f7030793          	addi	a5,t1,-144
 150:	00062703          	lw	a4,0(a2)
 154:	0007a503          	lw	a0,0(a5)
 158:	02a70733          	mul	a4,a4,a0
 15c:	40e686b3          	sub	a3,a3,a4
 160:	00460613          	addi	a2,a2,4
 164:	01878793          	addi	a5,a5,24
 168:	ff1794e3          	bne	a5,a7,150 <benchmark_main+0x104>
 16c:	fbdff06f          	j	128 <benchmark_main+0xdc>
 170:	f7430a13          	addi	s4,t1,-140
 174:	00038993          	mv	s3,t2
 178:	00098a93          	mv	s5,s3
 17c:	0049a583          	lw	a1,4(s3)
 180:	020f4a63          	bltz	t5,1b4 <benchmark_main+0x168>
 184:	000a0613          	mv	a2,s4
 188:	000e8693          	mv	a3,t4
 18c:	00000713          	li	a4,0
 190:	0006a783          	lw	a5,0(a3)
 194:	00062503          	lw	a0,0(a2)
 198:	02a787b3          	mul	a5,a5,a0
 19c:	40f585b3          	sub	a1,a1,a5
 1a0:	00070793          	mv	a5,a4
 1a4:	00170713          	addi	a4,a4,1
 1a8:	00468693          	addi	a3,a3,4
 1ac:	01860613          	addi	a2,a2,24
 1b0:	fef810e3          	bne	a6,a5,190 <benchmark_main+0x144>
 1b4:	00baa223          	sw	a1,4(s5)
 1b8:	00498993          	addi	s3,s3,4
 1bc:	004a0a13          	addi	s4,s4,4
 1c0:	fb6a1ce3          	bne	s4,s6,178 <benchmark_main+0x12c>
 1c4:	001e0e13          	addi	t3,t3,1
 1c8:	01c38393          	addi	t2,t2,28
 1cc:	01c88893          	addi	a7,a7,28
 1d0:	00430313          	addi	t1,t1,4
 1d4:	018e8e93          	addi	t4,t4,24
 1d8:	01240e63          	beq	s0,s2,1f4 <benchmark_main+0x1a8>
 1dc:	00040813          	mv	a6,s0
 1e0:	00140413          	addi	s0,s0,1
 1e4:	00038593          	mv	a1,t2
 1e8:	000e0f13          	mv	t5,t3
 1ec:	40648a33          	sub	s4,s1,t1
 1f0:	f4dff06f          	j	13c <benchmark_main+0xf0>
 1f4:	000407b7          	lui	a5,0x40
 1f8:	0187a783          	lw	a5,24(a5) # 40018 <b>
 1fc:	00f12423          	sw	a5,8(sp)
 200:	000408b7          	lui	a7,0x40
 204:	01c88893          	addi	a7,a7,28 # 4001c <b+0x4>
 208:	00c10513          	addi	a0,sp,12
 20c:	00100813          	li	a6,1
 210:	00600313          	li	t1,6
 214:	0008a603          	lw	a2,0(a7)
 218:	15005263          	blez	a6,35c <benchmark_main+0x310>
 21c:	00810793          	addi	a5,sp,8
 220:	00028693          	mv	a3,t0
 224:	0006a703          	lw	a4,0(a3)
 228:	0007a583          	lw	a1,0(a5)
 22c:	02b70733          	mul	a4,a4,a1
 230:	40e60633          	sub	a2,a2,a4
 234:	00468693          	addi	a3,a3,4
 238:	00478793          	addi	a5,a5,4
 23c:	fea794e3          	bne	a5,a0,224 <benchmark_main+0x1d8>
 240:	00c52023          	sw	a2,0(a0)
 244:	00180813          	addi	a6,a6,1
 248:	00488893          	addi	a7,a7,4
 24c:	00450513          	addi	a0,a0,4
 250:	01828293          	addi	t0,t0,24
 254:	fc6810e3          	bne	a6,t1,214 <benchmark_main+0x1c8>
 258:	000407b7          	lui	a5,0x40
 25c:	0bc7a703          	lw	a4,188(a5) # 400bc <a+0x8c>
 260:	01c12783          	lw	a5,28(sp)
 264:	02e7c7b3          	div	a5,a5,a4
 268:	00040737          	lui	a4,0x40
 26c:	00f72a23          	sw	a5,20(a4) # 40014 <x+0x14>
 270:	01810e13          	addi	t3,sp,24
 274:	000408b7          	lui	a7,0x40
 278:	0a088893          	addi	a7,a7,160 # 400a0 <a+0x70>
 27c:	00040837          	lui	a6,0x40
 280:	01080813          	addi	a6,a6,16 # 40010 <x+0x10>
 284:	00500313          	li	t1,5
 288:	00500e93          	li	t4,5
 28c:	01470513          	addi	a0,a4,20
 290:	000e2603          	lw	a2,0(t3)
 294:	0a6ec463          	blt	t4,t1,33c <benchmark_main+0x2f0>
 298:	00080793          	mv	a5,a6
 29c:	00088693          	mv	a3,a7
 2a0:	0046a703          	lw	a4,4(a3)
 2a4:	0047a583          	lw	a1,4(a5)
 2a8:	02b70733          	mul	a4,a4,a1
 2ac:	40e60633          	sub	a2,a2,a4
 2b0:	00468693          	addi	a3,a3,4
 2b4:	00478793          	addi	a5,a5,4
 2b8:	fef514e3          	bne	a0,a5,2a0 <benchmark_main+0x254>
 2bc:	0008a783          	lw	a5,0(a7)
 2c0:	02f64633          	div	a2,a2,a5
 2c4:	00c82023          	sw	a2,0(a6)
 2c8:	fff30313          	addi	t1,t1,-1
 2cc:	ffce0e13          	addi	t3,t3,-4
 2d0:	fe488893          	addi	a7,a7,-28
 2d4:	ffc80813          	addi	a6,a6,-4
 2d8:	fa031ce3          	bnez	t1,290 <benchmark_main+0x244>
 2dc:	000407b7          	lui	a5,0x40
 2e0:	0c07a023          	sw	zero,192(a5) # 400c0 <chkerr>
 2e4:	0c07a503          	lw	a0,192(a5)
 2e8:	d3dff0ef          	jal	24 <putchar_uart>
 2ec:	00040437          	lui	s0,0x40
 2f0:	00040413          	mv	s0,s0
 2f4:	01840493          	addi	s1,s0,24 # 40018 <b>
 2f8:	00042503          	lw	a0,0(s0)
 2fc:	d29ff0ef          	jal	24 <putchar_uart>
 300:	00440413          	addi	s0,s0,4
 304:	fe849ae3          	bne	s1,s0,2f8 <benchmark_main+0x2ac>
 308:	00000513          	li	a0,0
 30c:	04c12083          	lw	ra,76(sp)
 310:	04812403          	lw	s0,72(sp)
 314:	04412483          	lw	s1,68(sp)
 318:	04012903          	lw	s2,64(sp)
 31c:	03c12983          	lw	s3,60(sp)
 320:	03812a03          	lw	s4,56(sp)
 324:	03412a83          	lw	s5,52(sp)
 328:	03012b03          	lw	s6,48(sp)
 32c:	02c12b83          	lw	s7,44(sp)
 330:	02812c03          	lw	s8,40(sp)
 334:	05010113          	addi	sp,sp,80
 338:	00008067          	ret
 33c:	0008a783          	lw	a5,0(a7)
 340:	02f64633          	div	a2,a2,a5
 344:	00c82023          	sw	a2,0(a6)
 348:	fff30313          	addi	t1,t1,-1
 34c:	ffce0e13          	addi	t3,t3,-4
 350:	fe488893          	addi	a7,a7,-28
 354:	ffc80813          	addi	a6,a6,-4
 358:	f39ff06f          	j	290 <benchmark_main+0x244>
 35c:	00c52023          	sw	a2,0(a0)
 360:	00180813          	addi	a6,a6,1
 364:	00488893          	addi	a7,a7,4
 368:	00450513          	addi	a0,a0,4
 36c:	01828293          	addi	t0,t0,24
 370:	ea5ff06f          	j	214 <benchmark_main+0x1c8>
