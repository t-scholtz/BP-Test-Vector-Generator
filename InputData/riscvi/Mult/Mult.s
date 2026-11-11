
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvi/Mult/Mult.elf:     file format elf32-littleriscv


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
  38:	048000ef          	jal	80 <benchmark_main>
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

Disassembly of section .text.benchmark_main:

00000080 <benchmark_main>:
  80:	ff010113          	addi	sp,sp,-16
  84:	00112623          	sw	ra,12(sp)
  88:	00812423          	sw	s0,8(sp)
  8c:	f8dff0ef          	jal	18 <getchar_uart>
  90:	00050413          	mv	s0,a0
  94:	f85ff0ef          	jal	18 <getchar_uart>
  98:	00050593          	mv	a1,a0
  9c:	00040513          	mv	a0,s0
  a0:	fadff0ef          	jal	4c <__mulsi3>
  a4:	f81ff0ef          	jal	24 <putchar_uart>
  a8:	00000513          	li	a0,0
  ac:	00c12083          	lw	ra,12(sp)
  b0:	00812403          	lw	s0,8(sp)
  b4:	01010113          	addi	sp,sp,16
  b8:	00008067          	ret
