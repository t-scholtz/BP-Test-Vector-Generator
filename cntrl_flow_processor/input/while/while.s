Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	084000ef          	jal	8c <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <benchmark_main>:
  18:	fe010113          	addi	sp,sp,-32 # 5ffe0 <__heap_start+0x1ffe0>
  1c:	00812e23          	sw	s0,28(sp)
  20:	02010413          	addi	s0,sp,32
  24:	fe042423          	sw	zero,-24(s0)
  28:	fe042623          	sw	zero,-20(s0)
  2c:	0400006f          	j	6c <benchmark_main+0x54>
  30:	fec42783          	lw	a5,-20(s0)
  34:	0017f793          	andi	a5,a5,1
  38:	00079c63          	bnez	a5,50 <benchmark_main+0x38>
  3c:	fe842703          	lw	a4,-24(s0)
  40:	fec42783          	lw	a5,-20(s0)
  44:	00f707b3          	add	a5,a4,a5
  48:	fef42423          	sw	a5,-24(s0)
  4c:	0140006f          	j	60 <benchmark_main+0x48>
  50:	fe842703          	lw	a4,-24(s0)
  54:	fec42783          	lw	a5,-20(s0)
  58:	40f707b3          	sub	a5,a4,a5
  5c:	fef42423          	sw	a5,-24(s0)
  60:	fec42783          	lw	a5,-20(s0)
  64:	00178793          	addi	a5,a5,1
  68:	fef42623          	sw	a5,-20(s0)
  6c:	fec42703          	lw	a4,-20(s0)
  70:	00900793          	li	a5,9
  74:	fae7dee3          	bge	a5,a4,30 <benchmark_main+0x18>
  78:	fe842783          	lw	a5,-24(s0)
  7c:	00078513          	mv	a0,a5
  80:	01c12403          	lw	s0,28(sp)
  84:	02010113          	addi	sp,sp,32
  88:	00008067          	ret

0000008c <main>:
  8c:	ff010113          	addi	sp,sp,-16
  90:	00112623          	sw	ra,12(sp)
  94:	00812423          	sw	s0,8(sp)
  98:	01010413          	addi	s0,sp,16
  9c:	f7dff0ef          	jal	18 <benchmark_main>
  a0:	00000793          	li	a5,0
  a4:	00078513          	mv	a0,a5
  a8:	00c12083          	lw	ra,12(sp)
  ac:	00812403          	lw	s0,8(sp)
  b0:	01010113          	addi	sp,sp,16
  b4:	00008067          	ret

