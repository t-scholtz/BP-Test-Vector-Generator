Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	060000ef          	jal	68 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00912223          	sw	s1,4(sp)
  28:	00a00413          	li	s0,10
  2c:	00000493          	li	s1,0
  30:	054000ef          	jal	84 <getchar_uart>
  34:	00a484b3          	add	s1,s1,a0
  38:	fff40413          	addi	s0,s0,-1
  3c:	fe041ae3          	bnez	s0,30 <benchmark_main+0x18>
  40:	00a00593          	li	a1,10
  44:	00048513          	mv	a0,s1
  48:	234000ef          	jal	27c <__divsi3>
  4c:	044000ef          	jal	90 <putchar_uart>
  50:	00000513          	li	a0,0
  54:	00c12083          	lw	ra,12(sp)
  58:	00812403          	lw	s0,8(sp)
  5c:	00412483          	lw	s1,4(sp)
  60:	01010113          	addi	sp,sp,16
  64:	00008067          	ret

00000068 <main>:
  68:	ff010113          	addi	sp,sp,-16
  6c:	00112623          	sw	ra,12(sp)
  70:	fa9ff0ef          	jal	18 <benchmark_main>
  74:	00000513          	li	a0,0
  78:	00c12083          	lw	ra,12(sp)
  7c:	01010113          	addi	sp,sp,16
  80:	00008067          	ret

00000084 <getchar_uart>:
  84:	400007b7          	lui	a5,0x40000
  88:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  8c:	00008067          	ret

00000090 <putchar_uart>:
  90:	400007b7          	lui	a5,0x40000
  94:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  98:	00008067          	ret

0000009c <__umulsi3>:
  9c:	00050793          	mv	a5,a0
  a0:	00b56863          	bltu	a0,a1,b0 <__umulsi3+0x14>
  a4:	00058713          	mv	a4,a1
  a8:	00050593          	mv	a1,a0
  ac:	00070793          	mv	a5,a4
  b0:	02078663          	beqz	a5,dc <__umulsi3+0x40>
  b4:	00000513          	li	a0,0
  b8:	0100006f          	j	c8 <__umulsi3+0x2c>
  bc:	00159593          	slli	a1,a1,0x1
  c0:	0017d793          	srli	a5,a5,0x1
  c4:	00078a63          	beqz	a5,d8 <__umulsi3+0x3c>
  c8:	0017f713          	andi	a4,a5,1
  cc:	fe0708e3          	beqz	a4,bc <__umulsi3+0x20>
  d0:	00b50533          	add	a0,a0,a1
  d4:	fe9ff06f          	j	bc <__umulsi3+0x20>
  d8:	00008067          	ret
  dc:	00078513          	mv	a0,a5
  e0:	00008067          	ret

000000e4 <__mulsi3>:
  e4:	ff010113          	addi	sp,sp,-16
  e8:	00112623          	sw	ra,12(sp)
  ec:	00054863          	bltz	a0,fc <__mulsi3+0x18>
  f0:	0205c463          	bltz	a1,118 <__mulsi3+0x34>
  f4:	fa9ff0ef          	jal	9c <__umulsi3>
  f8:	0140006f          	j	10c <__mulsi3+0x28>
  fc:	40a00533          	neg	a0,a0
 100:	0205c263          	bltz	a1,124 <__mulsi3+0x40>
 104:	f99ff0ef          	jal	9c <__umulsi3>
 108:	40a00533          	neg	a0,a0
 10c:	00c12083          	lw	ra,12(sp)
 110:	01010113          	addi	sp,sp,16
 114:	00008067          	ret
 118:	40b005b3          	neg	a1,a1
 11c:	f81ff0ef          	jal	9c <__umulsi3>
 120:	fe9ff06f          	j	108 <__mulsi3+0x24>
 124:	40b005b3          	neg	a1,a1
 128:	f75ff0ef          	jal	9c <__umulsi3>
 12c:	fe1ff06f          	j	10c <__mulsi3+0x28>

00000130 <__udiv_umod_si3>:
 130:	00050713          	mv	a4,a0
 134:	02058c63          	beqz	a1,16c <__udiv_umod_si3+0x3c>
 138:	06a5fc63          	bgeu	a1,a0,1b0 <__udiv_umod_si3+0x80>
 13c:	0205c463          	bltz	a1,164 <__udiv_umod_si3+0x34>
 140:	00100793          	li	a5,1
 144:	00179793          	slli	a5,a5,0x1
 148:	00159593          	slli	a1,a1,0x1
 14c:	00e5f463          	bgeu	a1,a4,154 <__udiv_umod_si3+0x24>
 150:	fe05dae3          	bgez	a1,144 <__udiv_umod_si3+0x14>
 154:	04078863          	beqz	a5,1a4 <__udiv_umod_si3+0x74>
 158:	00070513          	mv	a0,a4
 15c:	00000713          	li	a4,0
 160:	0200006f          	j	180 <__udiv_umod_si3+0x50>
 164:	00100793          	li	a5,1
 168:	ff1ff06f          	j	158 <__udiv_umod_si3+0x28>
 16c:	00058513          	mv	a0,a1
 170:	00008067          	ret
 174:	0017d793          	srli	a5,a5,0x1
 178:	0015d593          	srli	a1,a1,0x1
 17c:	00078e63          	beqz	a5,198 <__udiv_umod_si3+0x68>
 180:	feb56ae3          	bltu	a0,a1,174 <__udiv_umod_si3+0x44>
 184:	40b50533          	sub	a0,a0,a1
 188:	00f70733          	add	a4,a4,a5
 18c:	0017d793          	srli	a5,a5,0x1
 190:	0015d593          	srli	a1,a1,0x1
 194:	fe0514e3          	bnez	a0,17c <__udiv_umod_si3+0x4c>
 198:	02060263          	beqz	a2,1bc <__udiv_umod_si3+0x8c>
 19c:	00070513          	mv	a0,a4
 1a0:	00008067          	ret
 1a4:	00070513          	mv	a0,a4
 1a8:	00078713          	mv	a4,a5
 1ac:	fedff06f          	j	198 <__udiv_umod_si3+0x68>
 1b0:	fe0504e3          	beqz	a0,198 <__udiv_umod_si3+0x68>
 1b4:	00100793          	li	a5,1
 1b8:	fa1ff06f          	j	158 <__udiv_umod_si3+0x28>
 1bc:	00008067          	ret

000001c0 <__udivsi3>:
 1c0:	ff010113          	addi	sp,sp,-16
 1c4:	00112623          	sw	ra,12(sp)
 1c8:	00100613          	li	a2,1
 1cc:	f65ff0ef          	jal	130 <__udiv_umod_si3>
 1d0:	00c12083          	lw	ra,12(sp)
 1d4:	01010113          	addi	sp,sp,16
 1d8:	00008067          	ret

000001dc <__umodsi3>:
 1dc:	ff010113          	addi	sp,sp,-16
 1e0:	00112623          	sw	ra,12(sp)
 1e4:	00000613          	li	a2,0
 1e8:	f49ff0ef          	jal	130 <__udiv_umod_si3>
 1ec:	00c12083          	lw	ra,12(sp)
 1f0:	01010113          	addi	sp,sp,16
 1f4:	00008067          	ret

000001f8 <__div_mod_si3>:
 1f8:	06058e63          	beqz	a1,274 <__div_mod_si3+0x7c>
 1fc:	ff010113          	addi	sp,sp,-16
 200:	00112623          	sw	ra,12(sp)
 204:	00812423          	sw	s0,8(sp)
 208:	00912223          	sw	s1,4(sp)
 20c:	01212023          	sw	s2,0(sp)
 210:	00060413          	mv	s0,a2
 214:	00000493          	li	s1,0
 218:	02054c63          	bltz	a0,250 <__div_mod_si3+0x58>
 21c:	00000913          	li	s2,0
 220:	0205ce63          	bltz	a1,25c <__div_mod_si3+0x64>
 224:	00040613          	mv	a2,s0
 228:	f09ff0ef          	jal	130 <__udiv_umod_si3>
 22c:	02040e63          	beqz	s0,268 <__div_mod_si3+0x70>
 230:	01248463          	beq	s1,s2,238 <__div_mod_si3+0x40>
 234:	40a00533          	neg	a0,a0
 238:	00c12083          	lw	ra,12(sp)
 23c:	00812403          	lw	s0,8(sp)
 240:	00412483          	lw	s1,4(sp)
 244:	00012903          	lw	s2,0(sp)
 248:	01010113          	addi	sp,sp,16
 24c:	00008067          	ret
 250:	40a00533          	neg	a0,a0
 254:	00100493          	li	s1,1
 258:	fc5ff06f          	j	21c <__div_mod_si3+0x24>
 25c:	40b005b3          	neg	a1,a1
 260:	00100913          	li	s2,1
 264:	fc1ff06f          	j	224 <__div_mod_si3+0x2c>
 268:	fc0488e3          	beqz	s1,238 <__div_mod_si3+0x40>
 26c:	40a00533          	neg	a0,a0
 270:	fc9ff06f          	j	238 <__div_mod_si3+0x40>
 274:	00058513          	mv	a0,a1
 278:	00008067          	ret

0000027c <__divsi3>:
 27c:	ff010113          	addi	sp,sp,-16
 280:	00112623          	sw	ra,12(sp)
 284:	00100613          	li	a2,1
 288:	f71ff0ef          	jal	1f8 <__div_mod_si3>
 28c:	00c12083          	lw	ra,12(sp)
 290:	01010113          	addi	sp,sp,16
 294:	00008067          	ret

00000298 <__modsi3>:
 298:	ff010113          	addi	sp,sp,-16
 29c:	00112623          	sw	ra,12(sp)
 2a0:	00000613          	li	a2,0
 2a4:	f55ff0ef          	jal	1f8 <__div_mod_si3>
 2a8:	00c12083          	lw	ra,12(sp)
 2ac:	01010113          	addi	sp,sp,16
 2b0:	00008067          	ret

