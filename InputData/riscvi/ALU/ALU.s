
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/ALU/ALU.elf:     file format elf32-littleriscv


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
  38:	120000ef          	jal	158 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.__mulsi3:

0000004c <__mulsi3>:
  4c:	00050713          	mv	a4,a0
  50:	02000793          	li	a5,32
  54:	00000513          	li	a0,0
  58:	0140006f          	j	6c <__mulsi3+0x20>
  5c:	00171713          	slli	a4,a4,0x1
  60:	0015d593          	srli	a1,a1,0x1
  64:	fff78793          	addi	a5,a5,-1
  68:	00078a63          	beqz	a5,7c <__mulsi3+0x30>
  6c:	0015f693          	andi	a3,a1,1
  70:	fe0686e3          	beqz	a3,5c <__mulsi3+0x10>
  74:	00e50533          	add	a0,a0,a4
  78:	fe5ff06f          	j	5c <__mulsi3+0x10>
  7c:	00008067          	ret

Disassembly of section .text.__divsi3:

00000080 <__divsi3>:
  80:	06058863          	beqz	a1,f0 <__divsi3+0x70>
  84:	41f55793          	srai	a5,a0,0x1f
  88:	00a7c6b3          	xor	a3,a5,a0
  8c:	40f686b3          	sub	a3,a3,a5
  90:	41f5d793          	srai	a5,a1,0x1f
  94:	00b7c8b3          	xor	a7,a5,a1
  98:	40f888b3          	sub	a7,a7,a5
  9c:	02000613          	li	a2,32
  a0:	00000793          	li	a5,0
  a4:	00000713          	li	a4,0
  a8:	00c0006f          	j	b4 <__divsi3+0x34>
  ac:	fff60613          	addi	a2,a2,-1
  b0:	02060463          	beqz	a2,d8 <__divsi3+0x58>
  b4:	00179793          	slli	a5,a5,0x1
  b8:	01f6d813          	srli	a6,a3,0x1f
  bc:	00f867b3          	or	a5,a6,a5
  c0:	00169693          	slli	a3,a3,0x1
  c4:	00171713          	slli	a4,a4,0x1
  c8:	ff17e2e3          	bltu	a5,a7,ac <__divsi3+0x2c>
  cc:	411787b3          	sub	a5,a5,a7
  d0:	00176713          	ori	a4,a4,1
  d4:	fd9ff06f          	j	ac <__divsi3+0x2c>
  d8:	00a5c5b3          	xor	a1,a1,a0
  dc:	0005c663          	bltz	a1,e8 <__divsi3+0x68>
  e0:	00070513          	mv	a0,a4
  e4:	00008067          	ret
  e8:	40e00733          	neg	a4,a4
  ec:	ff5ff06f          	j	e0 <__divsi3+0x60>
  f0:	fff00513          	li	a0,-1
  f4:	00008067          	ret

Disassembly of section .text.__modsi3:

000000f8 <__modsi3>:
  f8:	04058a63          	beqz	a1,14c <__modsi3+0x54>
  fc:	41f55793          	srai	a5,a0,0x1f
 100:	00a7c733          	xor	a4,a5,a0
 104:	40f70733          	sub	a4,a4,a5
 108:	41f5d793          	srai	a5,a1,0x1f
 10c:	00b7c5b3          	xor	a1,a5,a1
 110:	40f585b3          	sub	a1,a1,a5
 114:	02000693          	li	a3,32
 118:	00000793          	li	a5,0
 11c:	00c0006f          	j	128 <__modsi3+0x30>
 120:	fff68693          	addi	a3,a3,-1
 124:	02068063          	beqz	a3,144 <__modsi3+0x4c>
 128:	00179793          	slli	a5,a5,0x1
 12c:	01f75613          	srli	a2,a4,0x1f
 130:	00f667b3          	or	a5,a2,a5
 134:	00171713          	slli	a4,a4,0x1
 138:	feb7e4e3          	bltu	a5,a1,120 <__modsi3+0x28>
 13c:	40b787b3          	sub	a5,a5,a1
 140:	fe1ff06f          	j	120 <__modsi3+0x28>
 144:	00054663          	bltz	a0,150 <__modsi3+0x58>
 148:	00078513          	mv	a0,a5
 14c:	00008067          	ret
 150:	40f007b3          	neg	a5,a5
 154:	ff5ff06f          	j	148 <__modsi3+0x50>

Disassembly of section .text.benchmark_main:

00000158 <benchmark_main>:
 158:	fe010113          	addi	sp,sp,-32
 15c:	00112e23          	sw	ra,28(sp)
 160:	00812c23          	sw	s0,24(sp)
 164:	00912a23          	sw	s1,20(sp)
 168:	01212823          	sw	s2,16(sp)
 16c:	01312623          	sw	s3,12(sp)
 170:	ea9ff0ef          	jal	18 <getchar_uart>
 174:	00050413          	mv	s0,a0
 178:	ea1ff0ef          	jal	18 <getchar_uart>
 17c:	00050493          	mv	s1,a0
 180:	00a40933          	add	s2,s0,a0
 184:	00090513          	mv	a0,s2
 188:	e9dff0ef          	jal	24 <putchar_uart>
 18c:	40940533          	sub	a0,s0,s1
 190:	e95ff0ef          	jal	24 <putchar_uart>
 194:	00048593          	mv	a1,s1
 198:	00040513          	mv	a0,s0
 19c:	eb1ff0ef          	jal	4c <__mulsi3>
 1a0:	e85ff0ef          	jal	24 <putchar_uart>
 1a4:	00048593          	mv	a1,s1
 1a8:	00040513          	mv	a0,s0
 1ac:	ed5ff0ef          	jal	80 <__divsi3>
 1b0:	e75ff0ef          	jal	24 <putchar_uart>
 1b4:	00048593          	mv	a1,s1
 1b8:	00040513          	mv	a0,s0
 1bc:	f3dff0ef          	jal	f8 <__modsi3>
 1c0:	e65ff0ef          	jal	24 <putchar_uart>
 1c4:	00947533          	and	a0,s0,s1
 1c8:	e5dff0ef          	jal	24 <putchar_uart>
 1cc:	009469b3          	or	s3,s0,s1
 1d0:	00098513          	mv	a0,s3
 1d4:	e51ff0ef          	jal	24 <putchar_uart>
 1d8:	00944533          	xor	a0,s0,s1
 1dc:	e49ff0ef          	jal	24 <putchar_uart>
 1e0:	fff44513          	not	a0,s0
 1e4:	e41ff0ef          	jal	24 <putchar_uart>
 1e8:	fff4c513          	not	a0,s1
 1ec:	e39ff0ef          	jal	24 <putchar_uart>
 1f0:	00241513          	slli	a0,s0,0x2
 1f4:	e31ff0ef          	jal	24 <putchar_uart>
 1f8:	4024d513          	srai	a0,s1,0x2
 1fc:	e29ff0ef          	jal	24 <putchar_uart>
 200:	40800533          	neg	a0,s0
 204:	e21ff0ef          	jal	24 <putchar_uart>
 208:	00048513          	mv	a0,s1
 20c:	e19ff0ef          	jal	24 <putchar_uart>
 210:	00090513          	mv	a0,s2
 214:	e11ff0ef          	jal	24 <putchar_uart>
 218:	fff90913          	addi	s2,s2,-1
 21c:	00090513          	mv	a0,s2
 220:	e05ff0ef          	jal	24 <putchar_uart>
 224:	00191913          	slli	s2,s2,0x1
 228:	00090513          	mv	a0,s2
 22c:	df9ff0ef          	jal	24 <putchar_uart>
 230:	40195513          	srai	a0,s2,0x1
 234:	df1ff0ef          	jal	24 <putchar_uart>
 238:	00040513          	mv	a0,s0
 23c:	00040463          	beqz	s0,244 <benchmark_main+0xec>
 240:	00903533          	snez	a0,s1
 244:	de1ff0ef          	jal	24 <putchar_uart>
 248:	01303533          	snez	a0,s3
 24c:	dd9ff0ef          	jal	24 <putchar_uart>
 250:	00143513          	seqz	a0,s0
 254:	dd1ff0ef          	jal	24 <putchar_uart>
 258:	00000513          	li	a0,0
 25c:	01c12083          	lw	ra,28(sp)
 260:	01812403          	lw	s0,24(sp)
 264:	01412483          	lw	s1,20(sp)
 268:	01012903          	lw	s2,16(sp)
 26c:	00c12983          	lw	s3,12(sp)
 270:	02010113          	addi	sp,sp,32
 274:	00008067          	ret
