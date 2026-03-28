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
  38:	098000ef          	jal	d0 <__mulsi3>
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

Disassembly of section .text.__umulsi3:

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

Disassembly of section .text.__mulsi3:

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

