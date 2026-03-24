Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	118000ef          	jal	120 <main>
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
  30:	10c000ef          	jal	13c <getchar_uart>
  34:	00050413          	mv	s0,a0
  38:	104000ef          	jal	13c <getchar_uart>
  3c:	00050493          	mv	s1,a0
  40:	00a40933          	add	s2,s0,a0
  44:	00090513          	mv	a0,s2
  48:	100000ef          	jal	148 <putchar_uart>
  4c:	40940533          	sub	a0,s0,s1
  50:	0f8000ef          	jal	148 <putchar_uart>
  54:	02940533          	mul	a0,s0,s1
  58:	0f0000ef          	jal	148 <putchar_uart>
  5c:	02944533          	div	a0,s0,s1
  60:	0e8000ef          	jal	148 <putchar_uart>
  64:	02946533          	rem	a0,s0,s1
  68:	0e0000ef          	jal	148 <putchar_uart>
  6c:	00947533          	and	a0,s0,s1
  70:	0d8000ef          	jal	148 <putchar_uart>
  74:	009469b3          	or	s3,s0,s1
  78:	00098513          	mv	a0,s3
  7c:	0cc000ef          	jal	148 <putchar_uart>
  80:	00944533          	xor	a0,s0,s1
  84:	0c4000ef          	jal	148 <putchar_uart>
  88:	fff44513          	not	a0,s0
  8c:	0bc000ef          	jal	148 <putchar_uart>
  90:	fff4c513          	not	a0,s1
  94:	0b4000ef          	jal	148 <putchar_uart>
  98:	00241513          	slli	a0,s0,0x2
  9c:	0ac000ef          	jal	148 <putchar_uart>
  a0:	4024d513          	srai	a0,s1,0x2
  a4:	0a4000ef          	jal	148 <putchar_uart>
  a8:	40800533          	neg	a0,s0
  ac:	09c000ef          	jal	148 <putchar_uart>
  b0:	00048513          	mv	a0,s1
  b4:	094000ef          	jal	148 <putchar_uart>
  b8:	00090513          	mv	a0,s2
  bc:	08c000ef          	jal	148 <putchar_uart>
  c0:	fff90913          	addi	s2,s2,-1
  c4:	00090513          	mv	a0,s2
  c8:	080000ef          	jal	148 <putchar_uart>
  cc:	00191913          	slli	s2,s2,0x1
  d0:	00090513          	mv	a0,s2
  d4:	074000ef          	jal	148 <putchar_uart>
  d8:	40195513          	srai	a0,s2,0x1
  dc:	06c000ef          	jal	148 <putchar_uart>
  e0:	00040513          	mv	a0,s0
  e4:	00040463          	beqz	s0,ec <benchmark_main+0xd4>
  e8:	00903533          	snez	a0,s1
  ec:	05c000ef          	jal	148 <putchar_uart>
  f0:	01303533          	snez	a0,s3
  f4:	054000ef          	jal	148 <putchar_uart>
  f8:	00143513          	seqz	a0,s0
  fc:	04c000ef          	jal	148 <putchar_uart>
 100:	00000513          	li	a0,0
 104:	01c12083          	lw	ra,28(sp)
 108:	01812403          	lw	s0,24(sp)
 10c:	01412483          	lw	s1,20(sp)
 110:	01012903          	lw	s2,16(sp)
 114:	00c12983          	lw	s3,12(sp)
 118:	02010113          	addi	sp,sp,32
 11c:	00008067          	ret

Disassembly of section .text.main:

00000120 <main>:
 120:	ff010113          	addi	sp,sp,-16
 124:	00112623          	sw	ra,12(sp)
 128:	ef1ff0ef          	jal	18 <benchmark_main>
 12c:	00000513          	li	a0,0
 130:	00c12083          	lw	ra,12(sp)
 134:	01010113          	addi	sp,sp,16
 138:	00008067          	ret

Disassembly of section .text.getchar_uart:

0000013c <getchar_uart>:
 13c:	400007b7          	lui	a5,0x40000
 140:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 144:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000148 <putchar_uart>:
 148:	400007b7          	lui	a5,0x40000
 14c:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 150:	00008067          	ret

