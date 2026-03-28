Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	04c000ef          	jal	54 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.benchmark_main:

00000018 <benchmark_main>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	04c000ef          	jal	70 <getchar_uart>
  28:	00050413          	mv	s0,a0
  2c:	044000ef          	jal	70 <getchar_uart>
  30:	00050593          	mv	a1,a0
  34:	00040513          	mv	a0,s0
  38:	164000ef          	jal	19c <__divsi3>
  3c:	040000ef          	jal	7c <putchar_uart>
  40:	00000513          	li	a0,0
  44:	00c12083          	lw	ra,12(sp)
  48:	00812403          	lw	s0,8(sp)
  4c:	01010113          	addi	sp,sp,16
  50:	00008067          	ret

Disassembly of section .text.main:

00000054 <main>:
  54:	ff010113          	addi	sp,sp,-16
  58:	00112623          	sw	ra,12(sp)
  5c:	fbdff0ef          	jal	18 <benchmark_main>
  60:	00000513          	li	a0,0
  64:	00c12083          	lw	ra,12(sp)
  68:	01010113          	addi	sp,sp,16
  6c:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000070 <getchar_uart>:
  70:	400007b7          	lui	a5,0x40000
  74:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
  78:	00008067          	ret

Disassembly of section .text.putchar_uart:

0000007c <putchar_uart>:
  7c:	400007b7          	lui	a5,0x40000
  80:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
  84:	00008067          	ret

Disassembly of section .text.__udiv_umod_si3:

00000088 <__udiv_umod_si3>:
  88:	00050713          	mv	a4,a0
  8c:	02058c63          	beqz	a1,c4 <__udiv_umod_si3+0x3c>
  90:	06a5fc63          	bgeu	a1,a0,108 <__udiv_umod_si3+0x80>
  94:	0205c463          	bltz	a1,bc <__udiv_umod_si3+0x34>
  98:	00100793          	li	a5,1
  9c:	00179793          	slli	a5,a5,0x1
  a0:	00159593          	slli	a1,a1,0x1
  a4:	00e5f463          	bgeu	a1,a4,ac <__udiv_umod_si3+0x24>
  a8:	fe05dae3          	bgez	a1,9c <__udiv_umod_si3+0x14>
  ac:	04078863          	beqz	a5,fc <__udiv_umod_si3+0x74>
  b0:	00070513          	mv	a0,a4
  b4:	00000713          	li	a4,0
  b8:	0200006f          	j	d8 <__udiv_umod_si3+0x50>
  bc:	00100793          	li	a5,1
  c0:	ff1ff06f          	j	b0 <__udiv_umod_si3+0x28>
  c4:	00058513          	mv	a0,a1
  c8:	00008067          	ret
  cc:	0017d793          	srli	a5,a5,0x1
  d0:	0015d593          	srli	a1,a1,0x1
  d4:	00078e63          	beqz	a5,f0 <__udiv_umod_si3+0x68>
  d8:	feb56ae3          	bltu	a0,a1,cc <__udiv_umod_si3+0x44>
  dc:	40b50533          	sub	a0,a0,a1
  e0:	00f70733          	add	a4,a4,a5
  e4:	0017d793          	srli	a5,a5,0x1
  e8:	0015d593          	srli	a1,a1,0x1
  ec:	fe0514e3          	bnez	a0,d4 <__udiv_umod_si3+0x4c>
  f0:	02060263          	beqz	a2,114 <__udiv_umod_si3+0x8c>
  f4:	00070513          	mv	a0,a4
  f8:	00008067          	ret
  fc:	00070513          	mv	a0,a4
 100:	00078713          	mv	a4,a5
 104:	fedff06f          	j	f0 <__udiv_umod_si3+0x68>
 108:	fe0504e3          	beqz	a0,f0 <__udiv_umod_si3+0x68>
 10c:	00100793          	li	a5,1
 110:	fa1ff06f          	j	b0 <__udiv_umod_si3+0x28>
 114:	00008067          	ret

Disassembly of section .text.__div_mod_si3:

00000118 <__div_mod_si3>:
 118:	06058e63          	beqz	a1,194 <__div_mod_si3+0x7c>
 11c:	ff010113          	addi	sp,sp,-16
 120:	00112623          	sw	ra,12(sp)
 124:	00812423          	sw	s0,8(sp)
 128:	00912223          	sw	s1,4(sp)
 12c:	01212023          	sw	s2,0(sp)
 130:	00060413          	mv	s0,a2
 134:	00000493          	li	s1,0
 138:	02054c63          	bltz	a0,170 <__div_mod_si3+0x58>
 13c:	00000913          	li	s2,0
 140:	0205ce63          	bltz	a1,17c <__div_mod_si3+0x64>
 144:	00040613          	mv	a2,s0
 148:	f41ff0ef          	jal	88 <__udiv_umod_si3>
 14c:	02040e63          	beqz	s0,188 <__div_mod_si3+0x70>
 150:	01248463          	beq	s1,s2,158 <__div_mod_si3+0x40>
 154:	40a00533          	neg	a0,a0
 158:	00c12083          	lw	ra,12(sp)
 15c:	00812403          	lw	s0,8(sp)
 160:	00412483          	lw	s1,4(sp)
 164:	00012903          	lw	s2,0(sp)
 168:	01010113          	addi	sp,sp,16
 16c:	00008067          	ret
 170:	40a00533          	neg	a0,a0
 174:	00100493          	li	s1,1
 178:	fc5ff06f          	j	13c <__div_mod_si3+0x24>
 17c:	40b005b3          	neg	a1,a1
 180:	00100913          	li	s2,1
 184:	fc1ff06f          	j	144 <__div_mod_si3+0x2c>
 188:	fc0488e3          	beqz	s1,158 <__div_mod_si3+0x40>
 18c:	40a00533          	neg	a0,a0
 190:	fc9ff06f          	j	158 <__div_mod_si3+0x40>
 194:	00058513          	mv	a0,a1
 198:	00008067          	ret

Disassembly of section .text.__divsi3:

0000019c <__divsi3>:
 19c:	ff010113          	addi	sp,sp,-16
 1a0:	00112623          	sw	ra,12(sp)
 1a4:	00100613          	li	a2,1
 1a8:	f71ff0ef          	jal	118 <__div_mod_si3>
 1ac:	00c12083          	lw	ra,12(sp)
 1b0:	01010113          	addi	sp,sp,16
 1b4:	00008067          	ret

