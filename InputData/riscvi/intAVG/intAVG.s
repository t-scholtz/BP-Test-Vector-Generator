Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	060000ef          	jal	68 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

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
  48:	168000ef          	jal	1b0 <__divsi3>
  4c:	044000ef          	jal	90 <putchar_uart>
  50:	00000513          	li	a0,0
  54:	00c12083          	lw	ra,12(sp)
  58:	00812403          	lw	s0,8(sp)
  5c:	00412483          	lw	s1,4(sp)
  60:	01010113          	addi	sp,sp,16
  64:	00008067          	ret

Disassembly of section .text.main:

00000068 <main>:
  68:	ff010113          	addi	sp,sp,-16
  6c:	00112623          	sw	ra,12(sp)
  70:	fa9ff0ef          	jal	18 <benchmark_main>
  74:	00000513          	li	a0,0
  78:	00c12083          	lw	ra,12(sp)
  7c:	01010113          	addi	sp,sp,16
  80:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000084 <getchar_uart>:
  84:	400007b7          	lui	a5,0x40000
  88:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  8c:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000090 <putchar_uart>:
  90:	400007b7          	lui	a5,0x40000
  94:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  98:	00008067          	ret

Disassembly of section .text.__udiv_umod_si3:

0000009c <__udiv_umod_si3>:
  9c:	00050713          	mv	a4,a0
  a0:	02058c63          	beqz	a1,d8 <__udiv_umod_si3+0x3c>
  a4:	06a5fc63          	bgeu	a1,a0,11c <__udiv_umod_si3+0x80>
  a8:	0205c463          	bltz	a1,d0 <__udiv_umod_si3+0x34>
  ac:	00100793          	li	a5,1
  b0:	00179793          	slli	a5,a5,0x1
  b4:	00159593          	slli	a1,a1,0x1
  b8:	00e5f463          	bgeu	a1,a4,c0 <__udiv_umod_si3+0x24>
  bc:	fe05dae3          	bgez	a1,b0 <__udiv_umod_si3+0x14>
  c0:	04078863          	beqz	a5,110 <__udiv_umod_si3+0x74>
  c4:	00070513          	mv	a0,a4
  c8:	00000713          	li	a4,0
  cc:	0200006f          	j	ec <__udiv_umod_si3+0x50>
  d0:	00100793          	li	a5,1
  d4:	ff1ff06f          	j	c4 <__udiv_umod_si3+0x28>
  d8:	00058513          	mv	a0,a1
  dc:	00008067          	ret
  e0:	0017d793          	srli	a5,a5,0x1
  e4:	0015d593          	srli	a1,a1,0x1
  e8:	00078e63          	beqz	a5,104 <__udiv_umod_si3+0x68>
  ec:	feb56ae3          	bltu	a0,a1,e0 <__udiv_umod_si3+0x44>
  f0:	40b50533          	sub	a0,a0,a1
  f4:	00f70733          	add	a4,a4,a5
  f8:	0017d793          	srli	a5,a5,0x1
  fc:	0015d593          	srli	a1,a1,0x1
 100:	fe0514e3          	bnez	a0,e8 <__udiv_umod_si3+0x4c>
 104:	02060263          	beqz	a2,128 <__udiv_umod_si3+0x8c>
 108:	00070513          	mv	a0,a4
 10c:	00008067          	ret
 110:	00070513          	mv	a0,a4
 114:	00078713          	mv	a4,a5
 118:	fedff06f          	j	104 <__udiv_umod_si3+0x68>
 11c:	fe0504e3          	beqz	a0,104 <__udiv_umod_si3+0x68>
 120:	00100793          	li	a5,1
 124:	fa1ff06f          	j	c4 <__udiv_umod_si3+0x28>
 128:	00008067          	ret

Disassembly of section .text.__div_mod_si3:

0000012c <__div_mod_si3>:
 12c:	06058e63          	beqz	a1,1a8 <__div_mod_si3+0x7c>
 130:	ff010113          	addi	sp,sp,-16
 134:	00112623          	sw	ra,12(sp)
 138:	00812423          	sw	s0,8(sp)
 13c:	00912223          	sw	s1,4(sp)
 140:	01212023          	sw	s2,0(sp)
 144:	00060413          	mv	s0,a2
 148:	00000493          	li	s1,0
 14c:	02054c63          	bltz	a0,184 <__div_mod_si3+0x58>
 150:	00000913          	li	s2,0
 154:	0205ce63          	bltz	a1,190 <__div_mod_si3+0x64>
 158:	00040613          	mv	a2,s0
 15c:	f41ff0ef          	jal	9c <__udiv_umod_si3>
 160:	02040e63          	beqz	s0,19c <__div_mod_si3+0x70>
 164:	01248463          	beq	s1,s2,16c <__div_mod_si3+0x40>
 168:	40a00533          	neg	a0,a0
 16c:	00c12083          	lw	ra,12(sp)
 170:	00812403          	lw	s0,8(sp)
 174:	00412483          	lw	s1,4(sp)
 178:	00012903          	lw	s2,0(sp)
 17c:	01010113          	addi	sp,sp,16
 180:	00008067          	ret
 184:	40a00533          	neg	a0,a0
 188:	00100493          	li	s1,1
 18c:	fc5ff06f          	j	150 <__div_mod_si3+0x24>
 190:	40b005b3          	neg	a1,a1
 194:	00100913          	li	s2,1
 198:	fc1ff06f          	j	158 <__div_mod_si3+0x2c>
 19c:	fc0488e3          	beqz	s1,16c <__div_mod_si3+0x40>
 1a0:	40a00533          	neg	a0,a0
 1a4:	fc9ff06f          	j	16c <__div_mod_si3+0x40>
 1a8:	00058513          	mv	a0,a1
 1ac:	00008067          	ret

Disassembly of section .text.__divsi3:

000001b0 <__divsi3>:
 1b0:	ff010113          	addi	sp,sp,-16
 1b4:	00112623          	sw	ra,12(sp)
 1b8:	00100613          	li	a2,1
 1bc:	f71ff0ef          	jal	12c <__div_mod_si3>
 1c0:	00c12083          	lw	ra,12(sp)
 1c4:	01010113          	addi	sp,sp,16
 1c8:	00008067          	ret

