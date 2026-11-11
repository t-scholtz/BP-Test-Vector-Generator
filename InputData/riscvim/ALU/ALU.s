
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/ALU/ALU.elf:     file format elf32-littleriscv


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
  38:	014000ef          	jal	4c <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.benchmark_main:

0000004c <benchmark_main>:
  4c:	fe010113          	addi	sp,sp,-32
  50:	00112e23          	sw	ra,28(sp)
  54:	00812c23          	sw	s0,24(sp)
  58:	00912a23          	sw	s1,20(sp)
  5c:	01212823          	sw	s2,16(sp)
  60:	01312623          	sw	s3,12(sp)
  64:	fb5ff0ef          	jal	18 <getchar_uart>
  68:	00050413          	mv	s0,a0
  6c:	fadff0ef          	jal	18 <getchar_uart>
  70:	00050493          	mv	s1,a0
  74:	00a40933          	add	s2,s0,a0
  78:	00090513          	mv	a0,s2
  7c:	fa9ff0ef          	jal	24 <putchar_uart>
  80:	40940533          	sub	a0,s0,s1
  84:	fa1ff0ef          	jal	24 <putchar_uart>
  88:	02940533          	mul	a0,s0,s1
  8c:	f99ff0ef          	jal	24 <putchar_uart>
  90:	02944533          	div	a0,s0,s1
  94:	f91ff0ef          	jal	24 <putchar_uart>
  98:	02946533          	rem	a0,s0,s1
  9c:	f89ff0ef          	jal	24 <putchar_uart>
  a0:	00947533          	and	a0,s0,s1
  a4:	f81ff0ef          	jal	24 <putchar_uart>
  a8:	009469b3          	or	s3,s0,s1
  ac:	00098513          	mv	a0,s3
  b0:	f75ff0ef          	jal	24 <putchar_uart>
  b4:	00944533          	xor	a0,s0,s1
  b8:	f6dff0ef          	jal	24 <putchar_uart>
  bc:	fff44513          	not	a0,s0
  c0:	f65ff0ef          	jal	24 <putchar_uart>
  c4:	fff4c513          	not	a0,s1
  c8:	f5dff0ef          	jal	24 <putchar_uart>
  cc:	00241513          	slli	a0,s0,0x2
  d0:	f55ff0ef          	jal	24 <putchar_uart>
  d4:	4024d513          	srai	a0,s1,0x2
  d8:	f4dff0ef          	jal	24 <putchar_uart>
  dc:	40800533          	neg	a0,s0
  e0:	f45ff0ef          	jal	24 <putchar_uart>
  e4:	00048513          	mv	a0,s1
  e8:	f3dff0ef          	jal	24 <putchar_uart>
  ec:	00090513          	mv	a0,s2
  f0:	f35ff0ef          	jal	24 <putchar_uart>
  f4:	fff90913          	addi	s2,s2,-1
  f8:	00090513          	mv	a0,s2
  fc:	f29ff0ef          	jal	24 <putchar_uart>
 100:	00191913          	slli	s2,s2,0x1
 104:	00090513          	mv	a0,s2
 108:	f1dff0ef          	jal	24 <putchar_uart>
 10c:	40195513          	srai	a0,s2,0x1
 110:	f15ff0ef          	jal	24 <putchar_uart>
 114:	00040513          	mv	a0,s0
 118:	00040463          	beqz	s0,120 <benchmark_main+0xd4>
 11c:	00903533          	snez	a0,s1
 120:	f05ff0ef          	jal	24 <putchar_uart>
 124:	01303533          	snez	a0,s3
 128:	efdff0ef          	jal	24 <putchar_uart>
 12c:	00143513          	seqz	a0,s0
 130:	ef5ff0ef          	jal	24 <putchar_uart>
 134:	00000513          	li	a0,0
 138:	01c12083          	lw	ra,28(sp)
 13c:	01812403          	lw	s0,24(sp)
 140:	01412483          	lw	s1,20(sp)
 144:	01012903          	lw	s2,16(sp)
 148:	00c12983          	lw	s3,12(sp)
 14c:	02010113          	addi	sp,sp,32
 150:	00008067          	ret
