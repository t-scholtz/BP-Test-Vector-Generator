Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	130000ef          	jal	138 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00112e23          	sw	ra,28(sp)
  20:	00812c23          	sw	s0,24(sp)
  24:	00912a23          	sw	s1,20(sp)
  28:	01212823          	sw	s2,16(sp)
  2c:	01312623          	sw	s3,12(sp)
  30:	124000ef          	jal	154 <getchar_uart>
  34:	00050413          	mv	s0,a0
  38:	11c000ef          	jal	154 <getchar_uart>
  3c:	00050493          	mv	s1,a0
  40:	00a40933          	add	s2,s0,a0
  44:	00090513          	mv	a0,s2
  48:	118000ef          	jal	160 <putchar_uart>
  4c:	40940533          	sub	a0,s0,s1
  50:	110000ef          	jal	160 <putchar_uart>
  54:	00048593          	mv	a1,s1
  58:	00040513          	mv	a0,s0
  5c:	158000ef          	jal	1b4 <__mulsi3>
  60:	100000ef          	jal	160 <putchar_uart>
  64:	00048593          	mv	a1,s1
  68:	00040513          	mv	a0,s0
  6c:	2a8000ef          	jal	314 <__divsi3>
  70:	0f0000ef          	jal	160 <putchar_uart>
  74:	00048593          	mv	a1,s1
  78:	00040513          	mv	a0,s0
  7c:	2b4000ef          	jal	330 <__modsi3>
  80:	0e0000ef          	jal	160 <putchar_uart>
  84:	00947533          	and	a0,s0,s1
  88:	0d8000ef          	jal	160 <putchar_uart>
  8c:	009469b3          	or	s3,s0,s1
  90:	00098513          	mv	a0,s3
  94:	0cc000ef          	jal	160 <putchar_uart>
  98:	00944533          	xor	a0,s0,s1
  9c:	0c4000ef          	jal	160 <putchar_uart>
  a0:	fff44513          	not	a0,s0
  a4:	0bc000ef          	jal	160 <putchar_uart>
  a8:	fff4c513          	not	a0,s1
  ac:	0b4000ef          	jal	160 <putchar_uart>
  b0:	00241513          	slli	a0,s0,0x2
  b4:	0ac000ef          	jal	160 <putchar_uart>
  b8:	4024d513          	srai	a0,s1,0x2
  bc:	0a4000ef          	jal	160 <putchar_uart>
  c0:	40800533          	neg	a0,s0
  c4:	09c000ef          	jal	160 <putchar_uart>
  c8:	00048513          	mv	a0,s1
  cc:	094000ef          	jal	160 <putchar_uart>
  d0:	00090513          	mv	a0,s2
  d4:	08c000ef          	jal	160 <putchar_uart>
  d8:	fff90913          	addi	s2,s2,-1
  dc:	00090513          	mv	a0,s2
  e0:	080000ef          	jal	160 <putchar_uart>
  e4:	00191913          	slli	s2,s2,0x1
  e8:	00090513          	mv	a0,s2
  ec:	074000ef          	jal	160 <putchar_uart>
  f0:	40195513          	srai	a0,s2,0x1
  f4:	06c000ef          	jal	160 <putchar_uart>
  f8:	00040513          	mv	a0,s0
  fc:	00040463          	beqz	s0,104 <benchmark_main+0xec>
 100:	00903533          	snez	a0,s1
 104:	05c000ef          	jal	160 <putchar_uart>
 108:	01303533          	snez	a0,s3
 10c:	054000ef          	jal	160 <putchar_uart>
 110:	00143513          	seqz	a0,s0
 114:	04c000ef          	jal	160 <putchar_uart>
 118:	00000513          	li	a0,0
 11c:	01c12083          	lw	ra,28(sp)
 120:	01812403          	lw	s0,24(sp)
 124:	01412483          	lw	s1,20(sp)
 128:	01012903          	lw	s2,16(sp)
 12c:	00c12983          	lw	s3,12(sp)
 130:	02010113          	addi	sp,sp,32
 134:	00008067          	ret

Disassembly of section .text.main:

00000138 <main>:
 138:	ff010113          	addi	sp,sp,-16
 13c:	00112623          	sw	ra,12(sp)
 140:	ed9ff0ef          	jal	18 <benchmark_main>
 144:	00000513          	li	a0,0
 148:	00c12083          	lw	ra,12(sp)
 14c:	01010113          	addi	sp,sp,16
 150:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000154 <getchar_uart>:
 154:	400007b7          	lui	a5,0x40000
 158:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 15c:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000160 <putchar_uart>:
 160:	400007b7          	lui	a5,0x40000
 164:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 168:	00008067          	ret

Disassembly of section .text.__umulsi3:

0000016c <__umulsi3>:
 16c:	00050793          	mv	a5,a0
 170:	00b56863          	bltu	a0,a1,180 <__umulsi3+0x14>
 174:	00058713          	mv	a4,a1
 178:	00050593          	mv	a1,a0
 17c:	00070793          	mv	a5,a4
 180:	02078663          	beqz	a5,1ac <__umulsi3+0x40>
 184:	00000513          	li	a0,0
 188:	0100006f          	j	198 <__umulsi3+0x2c>
 18c:	00159593          	slli	a1,a1,0x1
 190:	0017d793          	srli	a5,a5,0x1
 194:	00078a63          	beqz	a5,1a8 <__umulsi3+0x3c>
 198:	0017f713          	andi	a4,a5,1
 19c:	fe0708e3          	beqz	a4,18c <__umulsi3+0x20>
 1a0:	00b50533          	add	a0,a0,a1
 1a4:	fe9ff06f          	j	18c <__umulsi3+0x20>
 1a8:	00008067          	ret
 1ac:	00078513          	mv	a0,a5
 1b0:	00008067          	ret

Disassembly of section .text.__mulsi3:

000001b4 <__mulsi3>:
 1b4:	ff010113          	addi	sp,sp,-16
 1b8:	00112623          	sw	ra,12(sp)
 1bc:	00054863          	bltz	a0,1cc <__mulsi3+0x18>
 1c0:	0205c463          	bltz	a1,1e8 <__mulsi3+0x34>
 1c4:	fa9ff0ef          	jal	16c <__umulsi3>
 1c8:	0140006f          	j	1dc <__mulsi3+0x28>
 1cc:	40a00533          	neg	a0,a0
 1d0:	0205c263          	bltz	a1,1f4 <__mulsi3+0x40>
 1d4:	f99ff0ef          	jal	16c <__umulsi3>
 1d8:	40a00533          	neg	a0,a0
 1dc:	00c12083          	lw	ra,12(sp)
 1e0:	01010113          	addi	sp,sp,16
 1e4:	00008067          	ret
 1e8:	40b005b3          	neg	a1,a1
 1ec:	f81ff0ef          	jal	16c <__umulsi3>
 1f0:	fe9ff06f          	j	1d8 <__mulsi3+0x24>
 1f4:	40b005b3          	neg	a1,a1
 1f8:	f75ff0ef          	jal	16c <__umulsi3>
 1fc:	fe1ff06f          	j	1dc <__mulsi3+0x28>

Disassembly of section .text.__udiv_umod_si3:

00000200 <__udiv_umod_si3>:
 200:	00050713          	mv	a4,a0
 204:	02058c63          	beqz	a1,23c <__udiv_umod_si3+0x3c>
 208:	06a5fc63          	bgeu	a1,a0,280 <__udiv_umod_si3+0x80>
 20c:	0205c463          	bltz	a1,234 <__udiv_umod_si3+0x34>
 210:	00100793          	li	a5,1
 214:	00179793          	slli	a5,a5,0x1
 218:	00159593          	slli	a1,a1,0x1
 21c:	00e5f463          	bgeu	a1,a4,224 <__udiv_umod_si3+0x24>
 220:	fe05dae3          	bgez	a1,214 <__udiv_umod_si3+0x14>
 224:	04078863          	beqz	a5,274 <__udiv_umod_si3+0x74>
 228:	00070513          	mv	a0,a4
 22c:	00000713          	li	a4,0
 230:	0200006f          	j	250 <__udiv_umod_si3+0x50>
 234:	00100793          	li	a5,1
 238:	ff1ff06f          	j	228 <__udiv_umod_si3+0x28>
 23c:	00058513          	mv	a0,a1
 240:	00008067          	ret
 244:	0017d793          	srli	a5,a5,0x1
 248:	0015d593          	srli	a1,a1,0x1
 24c:	00078e63          	beqz	a5,268 <__udiv_umod_si3+0x68>
 250:	feb56ae3          	bltu	a0,a1,244 <__udiv_umod_si3+0x44>
 254:	40b50533          	sub	a0,a0,a1
 258:	00f70733          	add	a4,a4,a5
 25c:	0017d793          	srli	a5,a5,0x1
 260:	0015d593          	srli	a1,a1,0x1
 264:	fe0514e3          	bnez	a0,24c <__udiv_umod_si3+0x4c>
 268:	02060263          	beqz	a2,28c <__udiv_umod_si3+0x8c>
 26c:	00070513          	mv	a0,a4
 270:	00008067          	ret
 274:	00070513          	mv	a0,a4
 278:	00078713          	mv	a4,a5
 27c:	fedff06f          	j	268 <__udiv_umod_si3+0x68>
 280:	fe0504e3          	beqz	a0,268 <__udiv_umod_si3+0x68>
 284:	00100793          	li	a5,1
 288:	fa1ff06f          	j	228 <__udiv_umod_si3+0x28>
 28c:	00008067          	ret

Disassembly of section .text.__div_mod_si3:

00000290 <__div_mod_si3>:
 290:	06058e63          	beqz	a1,30c <__div_mod_si3+0x7c>
 294:	ff010113          	addi	sp,sp,-16
 298:	00112623          	sw	ra,12(sp)
 29c:	00812423          	sw	s0,8(sp)
 2a0:	00912223          	sw	s1,4(sp)
 2a4:	01212023          	sw	s2,0(sp)
 2a8:	00060413          	mv	s0,a2
 2ac:	00000493          	li	s1,0
 2b0:	02054c63          	bltz	a0,2e8 <__div_mod_si3+0x58>
 2b4:	00000913          	li	s2,0
 2b8:	0205ce63          	bltz	a1,2f4 <__div_mod_si3+0x64>
 2bc:	00040613          	mv	a2,s0
 2c0:	f41ff0ef          	jal	200 <__udiv_umod_si3>
 2c4:	02040e63          	beqz	s0,300 <__div_mod_si3+0x70>
 2c8:	01248463          	beq	s1,s2,2d0 <__div_mod_si3+0x40>
 2cc:	40a00533          	neg	a0,a0
 2d0:	00c12083          	lw	ra,12(sp)
 2d4:	00812403          	lw	s0,8(sp)
 2d8:	00412483          	lw	s1,4(sp)
 2dc:	00012903          	lw	s2,0(sp)
 2e0:	01010113          	addi	sp,sp,16
 2e4:	00008067          	ret
 2e8:	40a00533          	neg	a0,a0
 2ec:	00100493          	li	s1,1
 2f0:	fc5ff06f          	j	2b4 <__div_mod_si3+0x24>
 2f4:	40b005b3          	neg	a1,a1
 2f8:	00100913          	li	s2,1
 2fc:	fc1ff06f          	j	2bc <__div_mod_si3+0x2c>
 300:	fc0488e3          	beqz	s1,2d0 <__div_mod_si3+0x40>
 304:	40a00533          	neg	a0,a0
 308:	fc9ff06f          	j	2d0 <__div_mod_si3+0x40>
 30c:	00058513          	mv	a0,a1
 310:	00008067          	ret

Disassembly of section .text.__divsi3:

00000314 <__divsi3>:
 314:	ff010113          	addi	sp,sp,-16
 318:	00112623          	sw	ra,12(sp)
 31c:	00100613          	li	a2,1
 320:	f71ff0ef          	jal	290 <__div_mod_si3>
 324:	00c12083          	lw	ra,12(sp)
 328:	01010113          	addi	sp,sp,16
 32c:	00008067          	ret

Disassembly of section .text.__modsi3:

00000330 <__modsi3>:
 330:	ff010113          	addi	sp,sp,-16
 334:	00112623          	sw	ra,12(sp)
 338:	00000613          	li	a2,0
 33c:	f55ff0ef          	jal	290 <__div_mod_si3>
 340:	00c12083          	lw	ra,12(sp)
 344:	01010113          	addi	sp,sp,16
 348:	00008067          	ret

