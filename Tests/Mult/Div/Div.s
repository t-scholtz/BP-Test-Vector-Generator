Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	04c000ef          	jal	54 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	04c000ef          	jal	70 <getchar_uart>
  28:	00050413          	mv	s0,a0
  2c:	044000ef          	jal	70 <getchar_uart>
  30:	00050593          	mv	a1,a0
  34:	00040513          	mv	a0,s0
  38:	230000ef          	jal	268 <__divsi3>
  3c:	040000ef          	jal	7c <putchar_uart>
  40:	00000513          	li	a0,0
  44:	00c12083          	lw	ra,12(sp)
  48:	00812403          	lw	s0,8(sp)
  4c:	01010113          	addi	sp,sp,16
  50:	00008067          	ret

00000054 <main>:
  54:	ff010113          	addi	sp,sp,-16
  58:	00112623          	sw	ra,12(sp)
  5c:	fbdff0ef          	jal	18 <benchmark_main>
  60:	00000513          	li	a0,0
  64:	00c12083          	lw	ra,12(sp)
  68:	01010113          	addi	sp,sp,16
  6c:	00008067          	ret

00000070 <getchar_uart>:
  70:	400007b7          	lui	a5,0x40000
  74:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  78:	00008067          	ret

0000007c <putchar_uart>:
  7c:	400007b7          	lui	a5,0x40000
  80:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  84:	00008067          	ret

00000088 <__umulsi3>:
  88:	00050793          	mv	a5,a0
  8c:	00b56863          	bltu	a0,a1,9c <__umulsi3+0x14>
  90:	00058713          	mv	a4,a1
  94:	00050593          	mv	a1,a0
  98:	00070793          	mv	a5,a4
  9c:	02078663          	beqz	a5,c8 <__umulsi3+0x40>
  a0:	00000513          	li	a0,0
  a4:	0100006f          	j	b4 <__umulsi3+0x2c>
  a8:	00159593          	slli	a1,a1,0x1
  ac:	0017d793          	srli	a5,a5,0x1
  b0:	00078a63          	beqz	a5,c4 <__umulsi3+0x3c>
  b4:	0017f713          	andi	a4,a5,1
  b8:	fe0708e3          	beqz	a4,a8 <__umulsi3+0x20>
  bc:	00b50533          	add	a0,a0,a1
  c0:	fe9ff06f          	j	a8 <__umulsi3+0x20>
  c4:	00008067          	ret
  c8:	00078513          	mv	a0,a5
  cc:	00008067          	ret

000000d0 <__mulsi3>:
  d0:	ff010113          	addi	sp,sp,-16
  d4:	00112623          	sw	ra,12(sp)
  d8:	00054863          	bltz	a0,e8 <__mulsi3+0x18>
  dc:	0205c463          	bltz	a1,104 <__mulsi3+0x34>
  e0:	fa9ff0ef          	jal	88 <__umulsi3>
  e4:	0140006f          	j	f8 <__mulsi3+0x28>
  e8:	40a00533          	neg	a0,a0
  ec:	0205c263          	bltz	a1,110 <__mulsi3+0x40>
  f0:	f99ff0ef          	jal	88 <__umulsi3>
  f4:	40a00533          	neg	a0,a0
  f8:	00c12083          	lw	ra,12(sp)
  fc:	01010113          	addi	sp,sp,16
 100:	00008067          	ret
 104:	40b005b3          	neg	a1,a1
 108:	f81ff0ef          	jal	88 <__umulsi3>
 10c:	fe9ff06f          	j	f4 <__mulsi3+0x24>
 110:	40b005b3          	neg	a1,a1
 114:	f75ff0ef          	jal	88 <__umulsi3>
 118:	fe1ff06f          	j	f8 <__mulsi3+0x28>

0000011c <__udiv_umod_si3>:
 11c:	00050713          	mv	a4,a0
 120:	02058c63          	beqz	a1,158 <__udiv_umod_si3+0x3c>
 124:	06a5fc63          	bgeu	a1,a0,19c <__udiv_umod_si3+0x80>
 128:	0205c463          	bltz	a1,150 <__udiv_umod_si3+0x34>
 12c:	00100793          	li	a5,1
 130:	00179793          	slli	a5,a5,0x1
 134:	00159593          	slli	a1,a1,0x1
 138:	00e5f463          	bgeu	a1,a4,140 <__udiv_umod_si3+0x24>
 13c:	fe05dae3          	bgez	a1,130 <__udiv_umod_si3+0x14>
 140:	04078863          	beqz	a5,190 <__udiv_umod_si3+0x74>
 144:	00070513          	mv	a0,a4
 148:	00000713          	li	a4,0
 14c:	0200006f          	j	16c <__udiv_umod_si3+0x50>
 150:	00100793          	li	a5,1
 154:	ff1ff06f          	j	144 <__udiv_umod_si3+0x28>
 158:	00058513          	mv	a0,a1
 15c:	00008067          	ret
 160:	0017d793          	srli	a5,a5,0x1
 164:	0015d593          	srli	a1,a1,0x1
 168:	00078e63          	beqz	a5,184 <__udiv_umod_si3+0x68>
 16c:	feb56ae3          	bltu	a0,a1,160 <__udiv_umod_si3+0x44>
 170:	40b50533          	sub	a0,a0,a1
 174:	00f70733          	add	a4,a4,a5
 178:	0017d793          	srli	a5,a5,0x1
 17c:	0015d593          	srli	a1,a1,0x1
 180:	fe0514e3          	bnez	a0,168 <__udiv_umod_si3+0x4c>
 184:	02060263          	beqz	a2,1a8 <__udiv_umod_si3+0x8c>
 188:	00070513          	mv	a0,a4
 18c:	00008067          	ret
 190:	00070513          	mv	a0,a4
 194:	00078713          	mv	a4,a5
 198:	fedff06f          	j	184 <__udiv_umod_si3+0x68>
 19c:	fe0504e3          	beqz	a0,184 <__udiv_umod_si3+0x68>
 1a0:	00100793          	li	a5,1
 1a4:	fa1ff06f          	j	144 <__udiv_umod_si3+0x28>
 1a8:	00008067          	ret

000001ac <__udivsi3>:
 1ac:	ff010113          	addi	sp,sp,-16
 1b0:	00112623          	sw	ra,12(sp)
 1b4:	00100613          	li	a2,1
 1b8:	f65ff0ef          	jal	11c <__udiv_umod_si3>
 1bc:	00c12083          	lw	ra,12(sp)
 1c0:	01010113          	addi	sp,sp,16
 1c4:	00008067          	ret

000001c8 <__umodsi3>:
 1c8:	ff010113          	addi	sp,sp,-16
 1cc:	00112623          	sw	ra,12(sp)
 1d0:	00000613          	li	a2,0
 1d4:	f49ff0ef          	jal	11c <__udiv_umod_si3>
 1d8:	00c12083          	lw	ra,12(sp)
 1dc:	01010113          	addi	sp,sp,16
 1e0:	00008067          	ret

000001e4 <__div_mod_si3>:
 1e4:	06058e63          	beqz	a1,260 <__div_mod_si3+0x7c>
 1e8:	ff010113          	addi	sp,sp,-16
 1ec:	00112623          	sw	ra,12(sp)
 1f0:	00812423          	sw	s0,8(sp)
 1f4:	00912223          	sw	s1,4(sp)
 1f8:	01212023          	sw	s2,0(sp)
 1fc:	00060413          	mv	s0,a2
 200:	00000493          	li	s1,0
 204:	02054c63          	bltz	a0,23c <__div_mod_si3+0x58>
 208:	00000913          	li	s2,0
 20c:	0205ce63          	bltz	a1,248 <__div_mod_si3+0x64>
 210:	00040613          	mv	a2,s0
 214:	f09ff0ef          	jal	11c <__udiv_umod_si3>
 218:	02040e63          	beqz	s0,254 <__div_mod_si3+0x70>
 21c:	01248463          	beq	s1,s2,224 <__div_mod_si3+0x40>
 220:	40a00533          	neg	a0,a0
 224:	00c12083          	lw	ra,12(sp)
 228:	00812403          	lw	s0,8(sp)
 22c:	00412483          	lw	s1,4(sp)
 230:	00012903          	lw	s2,0(sp)
 234:	01010113          	addi	sp,sp,16
 238:	00008067          	ret
 23c:	40a00533          	neg	a0,a0
 240:	00100493          	li	s1,1
 244:	fc5ff06f          	j	208 <__div_mod_si3+0x24>
 248:	40b005b3          	neg	a1,a1
 24c:	00100913          	li	s2,1
 250:	fc1ff06f          	j	210 <__div_mod_si3+0x2c>
 254:	fc0488e3          	beqz	s1,224 <__div_mod_si3+0x40>
 258:	40a00533          	neg	a0,a0
 25c:	fc9ff06f          	j	224 <__div_mod_si3+0x40>
 260:	00058513          	mv	a0,a1
 264:	00008067          	ret

00000268 <__divsi3>:
 268:	ff010113          	addi	sp,sp,-16
 26c:	00112623          	sw	ra,12(sp)
 270:	00100613          	li	a2,1
 274:	f71ff0ef          	jal	1e4 <__div_mod_si3>
 278:	00c12083          	lw	ra,12(sp)
 27c:	01010113          	addi	sp,sp,16
 280:	00008067          	ret

00000284 <__modsi3>:
 284:	ff010113          	addi	sp,sp,-16
 288:	00112623          	sw	ra,12(sp)
 28c:	00000613          	li	a2,0
 290:	f55ff0ef          	jal	1e4 <__div_mod_si3>
 294:	00c12083          	lw	ra,12(sp)
 298:	01010113          	addi	sp,sp,16
 29c:	00008067          	ret

