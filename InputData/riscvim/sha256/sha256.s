
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/riscvim/sha256/sha256.elf:     file format elf32-littleriscv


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
  38:	090000ef          	jal	c8 <benchmark_main>
  3c:	00000513          	li	a0,0
  40:	00c12083          	lw	ra,12(sp)
  44:	01010113          	addi	sp,sp,16
  48:	00008067          	ret

Disassembly of section .text.memcpy:

0000004c <memcpy>:
  4c:	02060063          	beqz	a2,6c <memcpy+0x20>
  50:	00c50633          	add	a2,a0,a2
  54:	00050793          	mv	a5,a0
  58:	00158593          	addi	a1,a1,1
  5c:	00178793          	addi	a5,a5,1
  60:	fff5c703          	lbu	a4,-1(a1)
  64:	fee78fa3          	sb	a4,-1(a5)
  68:	fef618e3          	bne	a2,a5,58 <memcpy+0xc>
  6c:	00008067          	ret

Disassembly of section .text.memset:

00000070 <memset>:
  70:	00060c63          	beqz	a2,88 <memset+0x18>
  74:	00c50633          	add	a2,a0,a2
  78:	00050793          	mv	a5,a0
  7c:	00178793          	addi	a5,a5,1
  80:	feb78fa3          	sb	a1,-1(a5)
  84:	fef61ce3          	bne	a2,a5,7c <memset+0xc>
  88:	00008067          	ret

Disassembly of section .text.print_hash:

0000008c <print_hash>:
  8c:	ff010113          	addi	sp,sp,-16
  90:	00112623          	sw	ra,12(sp)
  94:	00812423          	sw	s0,8(sp)
  98:	00912223          	sw	s1,4(sp)
  9c:	00050413          	mv	s0,a0
  a0:	02050493          	addi	s1,a0,32
  a4:	00044503          	lbu	a0,0(s0)
  a8:	f7dff0ef          	jal	24 <putchar_uart>
  ac:	00140413          	addi	s0,s0,1
  b0:	fe941ae3          	bne	s0,s1,a4 <print_hash+0x18>
  b4:	00c12083          	lw	ra,12(sp)
  b8:	00812403          	lw	s0,8(sp)
  bc:	00412483          	lw	s1,4(sp)
  c0:	01010113          	addi	sp,sp,16
  c4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000000c8 <benchmark_main>:
  c8:	e6010113          	addi	sp,sp,-416
  cc:	18112e23          	sw	ra,412(sp)
  d0:	18812c23          	sw	s0,408(sp)
  d4:	18912a23          	sw	s1,404(sp)
  d8:	00010413          	mv	s0,sp
  dc:	10010493          	addi	s1,sp,256
  e0:	f39ff0ef          	jal	18 <getchar_uart>
  e4:	00a40023          	sb	a0,0(s0)
  e8:	00140413          	addi	s0,s0,1
  ec:	fe941ae3          	bne	s0,s1,e0 <benchmark_main+0x18>
  f0:	12010513          	addi	a0,sp,288
  f4:	090000ef          	jal	184 <sha256_init>
  f8:	10010513          	addi	a0,sp,256
  fc:	f91ff0ef          	jal	8c <print_hash>
 100:	10000613          	li	a2,256
 104:	00010593          	mv	a1,sp
 108:	12010513          	addi	a0,sp,288
 10c:	0f0000ef          	jal	1fc <sha256_update>
 110:	10010513          	addi	a0,sp,256
 114:	f79ff0ef          	jal	8c <print_hash>
 118:	10010593          	addi	a1,sp,256
 11c:	12010513          	addi	a0,sp,288
 120:	5dc000ef          	jal	6fc <sha256_final>
 124:	10010513          	addi	a0,sp,256
 128:	f65ff0ef          	jal	8c <print_hash>
 12c:	00000513          	li	a0,0
 130:	19c12083          	lw	ra,412(sp)
 134:	19812403          	lw	s0,408(sp)
 138:	19412483          	lw	s1,404(sp)
 13c:	1a010113          	addi	sp,sp,416
 140:	00008067          	ret

Disassembly of section .text.burnStack:

00000144 <burnStack>:
 144:	f7010113          	addi	sp,sp,-144
 148:	08112623          	sw	ra,140(sp)
 14c:	08812423          	sw	s0,136(sp)
 150:	00050413          	mv	s0,a0
 154:	08000613          	li	a2,128
 158:	00000593          	li	a1,0
 15c:	00010513          	mv	a0,sp
 160:	f11ff0ef          	jal	70 <memset>
 164:	f8040513          	addi	a0,s0,-128
 168:	00a04a63          	bgtz	a0,17c <burnStack+0x38>
 16c:	08c12083          	lw	ra,140(sp)
 170:	08812403          	lw	s0,136(sp)
 174:	09010113          	addi	sp,sp,144
 178:	00008067          	ret
 17c:	fc9ff0ef          	jal	144 <burnStack>
 180:	fedff06f          	j	16c <burnStack+0x28>

Disassembly of section .text.sha256_init:

00000184 <sha256_init>:
 184:	00000793          	li	a5,0
 188:	00000813          	li	a6,0
 18c:	00f52023          	sw	a5,0(a0)
 190:	01052223          	sw	a6,4(a0)
 194:	6a09e7b7          	lui	a5,0x6a09e
 198:	66778793          	addi	a5,a5,1639 # 6a09e667 <IO_BASE+0x2a09e667>
 19c:	00f52423          	sw	a5,8(a0)
 1a0:	bb67b7b7          	lui	a5,0xbb67b
 1a4:	e8578793          	addi	a5,a5,-379 # bb67ae85 <IO_BASE+0x7b67ae85>
 1a8:	00f52623          	sw	a5,12(a0)
 1ac:	3c6ef7b7          	lui	a5,0x3c6ef
 1b0:	37278793          	addi	a5,a5,882 # 3c6ef372 <__bram_size+0x3c68f372>
 1b4:	00f52823          	sw	a5,16(a0)
 1b8:	a54ff7b7          	lui	a5,0xa54ff
 1bc:	53a78793          	addi	a5,a5,1338 # a54ff53a <IO_BASE+0x654ff53a>
 1c0:	00f52a23          	sw	a5,20(a0)
 1c4:	510e57b7          	lui	a5,0x510e5
 1c8:	27f78793          	addi	a5,a5,639 # 510e527f <IO_BASE+0x110e527f>
 1cc:	00f52c23          	sw	a5,24(a0)
 1d0:	9b0577b7          	lui	a5,0x9b057
 1d4:	88c78793          	addi	a5,a5,-1908 # 9b05688c <IO_BASE+0x5b05688c>
 1d8:	00f52e23          	sw	a5,28(a0)
 1dc:	1f83e7b7          	lui	a5,0x1f83e
 1e0:	9ab78793          	addi	a5,a5,-1621 # 1f83d9ab <__bram_size+0x1f7dd9ab>
 1e4:	02f52023          	sw	a5,32(a0)
 1e8:	5be0d7b7          	lui	a5,0x5be0d
 1ec:	d1978793          	addi	a5,a5,-743 # 5be0cd19 <IO_BASE+0x1be0cd19>
 1f0:	02f52223          	sw	a5,36(a0)
 1f4:	02052423          	sw	zero,40(a0)
 1f8:	00008067          	ret

Disassembly of section .text.sha256_update:

000001fc <sha256_update>:
 1fc:	4e060e63          	beqz	a2,6f8 <sha256_update+0x4fc>
 200:	eb010113          	addi	sp,sp,-336
 204:	14112623          	sw	ra,332(sp)
 208:	14812423          	sw	s0,328(sp)
 20c:	14912223          	sw	s1,324(sp)
 210:	15212023          	sw	s2,320(sp)
 214:	13312e23          	sw	s3,316(sp)
 218:	13412c23          	sw	s4,312(sp)
 21c:	13512a23          	sw	s5,308(sp)
 220:	13612823          	sw	s6,304(sp)
 224:	13712623          	sw	s7,300(sp)
 228:	13812423          	sw	s8,296(sp)
 22c:	13912223          	sw	s9,292(sp)
 230:	13a12023          	sw	s10,288(sp)
 234:	11b12e23          	sw	s11,284(sp)
 238:	00050413          	mv	s0,a0
 23c:	00058d13          	mv	s10,a1
 240:	00060913          	mv	s2,a2
 244:	00000b13          	li	s6,0
 248:	04000c93          	li	s9,64
 24c:	ff010a37          	lui	s4,0xff010
 250:	f00a0a13          	addi	s4,s4,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 254:	00ff09b7          	lui	s3,0xff0
 258:	0ff98993          	addi	s3,s3,255 # ff00ff <__bram_size+0xf900ff>
 25c:	05010c13          	addi	s8,sp,80
 260:	10810493          	addi	s1,sp,264
 264:	000017b7          	lui	a5,0x1
 268:	94878b93          	addi	s7,a5,-1720 # 948 <__rodata_end>
 26c:	0540006f          	j	2c0 <sha256_update+0xc4>
 270:	02c50513          	addi	a0,a0,44
 274:	000a8613          	mv	a2,s5
 278:	000d0593          	mv	a1,s10
 27c:	00a40533          	add	a0,s0,a0
 280:	dcdff0ef          	jal	4c <memcpy>
 284:	003a9713          	slli	a4,s5,0x3
 288:	00042783          	lw	a5,0(s0)
 28c:	00442683          	lw	a3,4(s0)
 290:	00e78733          	add	a4,a5,a4
 294:	00f737b3          	sltu	a5,a4,a5
 298:	00d787b3          	add	a5,a5,a3
 29c:	00e42023          	sw	a4,0(s0)
 2a0:	00f42223          	sw	a5,4(s0)
 2a4:	02842783          	lw	a5,40(s0)
 2a8:	00fa87b3          	add	a5,s5,a5
 2ac:	02f42423          	sw	a5,40(s0)
 2b0:	015d0d33          	add	s10,s10,s5
 2b4:	41590933          	sub	s2,s2,s5
 2b8:	01978e63          	beq	a5,s9,2d4 <sha256_update+0xd8>
 2bc:	3e090863          	beqz	s2,6ac <sha256_update+0x4b0>
 2c0:	02842503          	lw	a0,40(s0)
 2c4:	40ac8ab3          	sub	s5,s9,a0
 2c8:	fb5974e3          	bgeu	s2,s5,270 <sha256_update+0x74>
 2cc:	00090a93          	mv	s5,s2
 2d0:	fa1ff06f          	j	270 <sha256_update+0x74>
 2d4:	02c40593          	addi	a1,s0,44
 2d8:	01010613          	addi	a2,sp,16
 2dc:	0005a703          	lw	a4,0(a1)
 2e0:	00460613          	addi	a2,a2,4
 2e4:	00875793          	srli	a5,a4,0x8
 2e8:	01871693          	slli	a3,a4,0x18
 2ec:	00d7e7b3          	or	a5,a5,a3
 2f0:	0147f7b3          	and	a5,a5,s4
 2f4:	00871693          	slli	a3,a4,0x8
 2f8:	01875713          	srli	a4,a4,0x18
 2fc:	00e6e733          	or	a4,a3,a4
 300:	01377733          	and	a4,a4,s3
 304:	00e7e7b3          	or	a5,a5,a4
 308:	fef62e23          	sw	a5,-4(a2)
 30c:	00458593          	addi	a1,a1,4
 310:	fd8616e3          	bne	a2,s8,2dc <sha256_update+0xe0>
 314:	04810713          	addi	a4,sp,72
 318:	00072683          	lw	a3,0(a4)
 31c:	fcc72603          	lw	a2,-52(a4)
 320:	00f69793          	slli	a5,a3,0xf
 324:	0116d593          	srli	a1,a3,0x11
 328:	00b7e7b3          	or	a5,a5,a1
 32c:	00d69593          	slli	a1,a3,0xd
 330:	0136d513          	srli	a0,a3,0x13
 334:	00a5e5b3          	or	a1,a1,a0
 338:	00b7c7b3          	xor	a5,a5,a1
 33c:	00a6d693          	srli	a3,a3,0xa
 340:	00d7c7b3          	xor	a5,a5,a3
 344:	fec72683          	lw	a3,-20(a4)
 348:	fc872583          	lw	a1,-56(a4)
 34c:	00b686b3          	add	a3,a3,a1
 350:	00d787b3          	add	a5,a5,a3
 354:	00765693          	srli	a3,a2,0x7
 358:	01961593          	slli	a1,a2,0x19
 35c:	00b6e6b3          	or	a3,a3,a1
 360:	00e61593          	slli	a1,a2,0xe
 364:	01265513          	srli	a0,a2,0x12
 368:	00a5e5b3          	or	a1,a1,a0
 36c:	00b6c6b3          	xor	a3,a3,a1
 370:	00365613          	srli	a2,a2,0x3
 374:	00c6c6b3          	xor	a3,a3,a2
 378:	00d787b3          	add	a5,a5,a3
 37c:	00f72423          	sw	a5,8(a4)
 380:	00470713          	addi	a4,a4,4
 384:	f8971ae3          	bne	a4,s1,318 <sha256_update+0x11c>
 388:	00842d83          	lw	s11,8(s0)
 38c:	00c42b03          	lw	s6,12(s0)
 390:	01042a83          	lw	s5,16(s0)
 394:	01442383          	lw	t2,20(s0)
 398:	01842603          	lw	a2,24(s0)
 39c:	01c42783          	lw	a5,28(s0)
 3a0:	00078513          	mv	a0,a5
 3a4:	00f12023          	sw	a5,0(sp)
 3a8:	02042683          	lw	a3,32(s0)
 3ac:	02442583          	lw	a1,36(s0)
 3b0:	00038893          	mv	a7,t2
 3b4:	000a8313          	mv	t1,s5
 3b8:	000b0e13          	mv	t3,s6
 3bc:	000d8e93          	mv	t4,s11
 3c0:	00068793          	mv	a5,a3
 3c4:	00058713          	mv	a4,a1
 3c8:	00060813          	mv	a6,a2
 3cc:	01010293          	addi	t0,sp,16
 3d0:	00001f37          	lui	t5,0x1
 3d4:	848f0f13          	addi	t5,t5,-1976 # 848 <K>
 3d8:	01b12223          	sw	s11,4(sp)
 3dc:	01612423          	sw	s6,8(sp)
 3e0:	01512623          	sw	s5,12(sp)
 3e4:	00685b13          	srli	s6,a6,0x6
 3e8:	01a81a93          	slli	s5,a6,0x1a
 3ec:	015b6b33          	or	s6,s6,s5
 3f0:	00b85a93          	srli	s5,a6,0xb
 3f4:	01581d93          	slli	s11,a6,0x15
 3f8:	01baeab3          	or	s5,s5,s11
 3fc:	015b4ab3          	xor	s5,s6,s5
 400:	00781b13          	slli	s6,a6,0x7
 404:	01985d93          	srli	s11,a6,0x19
 408:	01bb6b33          	or	s6,s6,s11
 40c:	016acb33          	xor	s6,s5,s6
 410:	000f2a83          	lw	s5,0(t5)
 414:	0002ad83          	lw	s11,0(t0)
 418:	01ba8ab3          	add	s5,s5,s11
 41c:	015b0ab3          	add	s5,s6,s5
 420:	00f54b33          	xor	s6,a0,a5
 424:	010b7b33          	and	s6,s6,a6
 428:	00fb4b33          	xor	s6,s6,a5
 42c:	016a8ab3          	add	s5,s5,s6
 430:	00ea8ab3          	add	s5,s5,a4
 434:	002edb13          	srli	s6,t4,0x2
 438:	01ee9713          	slli	a4,t4,0x1e
 43c:	00eb6b33          	or	s6,s6,a4
 440:	00ded713          	srli	a4,t4,0xd
 444:	013e9d93          	slli	s11,t4,0x13
 448:	01b76733          	or	a4,a4,s11
 44c:	00eb4733          	xor	a4,s6,a4
 450:	00ae9b13          	slli	s6,t4,0xa
 454:	016edd93          	srli	s11,t4,0x16
 458:	01bb6b33          	or	s6,s6,s11
 45c:	01674b33          	xor	s6,a4,s6
 460:	006e6733          	or	a4,t3,t1
 464:	01d77733          	and	a4,a4,t4
 468:	006e7db3          	and	s11,t3,t1
 46c:	01b76733          	or	a4,a4,s11
 470:	00eb0b33          	add	s6,s6,a4
 474:	011a8733          	add	a4,s5,a7
 478:	016a88b3          	add	a7,s5,s6
 47c:	004f2a83          	lw	s5,4(t5)
 480:	0042ab03          	lw	s6,4(t0)
 484:	016a8ab3          	add	s5,s5,s6
 488:	00fa8ab3          	add	s5,s5,a5
 48c:	00a847b3          	xor	a5,a6,a0
 490:	00e7f7b3          	and	a5,a5,a4
 494:	00a7c7b3          	xor	a5,a5,a0
 498:	00fa8ab3          	add	s5,s5,a5
 49c:	00675b13          	srli	s6,a4,0x6
 4a0:	01a71793          	slli	a5,a4,0x1a
 4a4:	00fb6b33          	or	s6,s6,a5
 4a8:	00b75793          	srli	a5,a4,0xb
 4ac:	01571d93          	slli	s11,a4,0x15
 4b0:	01b7e7b3          	or	a5,a5,s11
 4b4:	00fb47b3          	xor	a5,s6,a5
 4b8:	00771b13          	slli	s6,a4,0x7
 4bc:	01975d93          	srli	s11,a4,0x19
 4c0:	01bb6b33          	or	s6,s6,s11
 4c4:	0167c7b3          	xor	a5,a5,s6
 4c8:	00fa8ab3          	add	s5,s5,a5
 4cc:	0028db13          	srli	s6,a7,0x2
 4d0:	01e89793          	slli	a5,a7,0x1e
 4d4:	00fb6b33          	or	s6,s6,a5
 4d8:	00d8d793          	srli	a5,a7,0xd
 4dc:	01389d93          	slli	s11,a7,0x13
 4e0:	01b7e7b3          	or	a5,a5,s11
 4e4:	00fb47b3          	xor	a5,s6,a5
 4e8:	00a89b13          	slli	s6,a7,0xa
 4ec:	0168dd93          	srli	s11,a7,0x16
 4f0:	01bb6b33          	or	s6,s6,s11
 4f4:	0167cb33          	xor	s6,a5,s6
 4f8:	01cee7b3          	or	a5,t4,t3
 4fc:	0117f7b3          	and	a5,a5,a7
 500:	01cefdb3          	and	s11,t4,t3
 504:	01b7e7b3          	or	a5,a5,s11
 508:	00fb0b33          	add	s6,s6,a5
 50c:	006a87b3          	add	a5,s5,t1
 510:	016a8333          	add	t1,s5,s6
 514:	008f2a83          	lw	s5,8(t5)
 518:	0082ab03          	lw	s6,8(t0)
 51c:	016a8ab3          	add	s5,s5,s6
 520:	00aa8ab3          	add	s5,s5,a0
 524:	01074533          	xor	a0,a4,a6
 528:	00f57533          	and	a0,a0,a5
 52c:	01054533          	xor	a0,a0,a6
 530:	00aa8ab3          	add	s5,s5,a0
 534:	0067db13          	srli	s6,a5,0x6
 538:	01a79513          	slli	a0,a5,0x1a
 53c:	00ab6b33          	or	s6,s6,a0
 540:	00b7d513          	srli	a0,a5,0xb
 544:	01579d93          	slli	s11,a5,0x15
 548:	01b56533          	or	a0,a0,s11
 54c:	00ab4533          	xor	a0,s6,a0
 550:	00779b13          	slli	s6,a5,0x7
 554:	0197dd93          	srli	s11,a5,0x19
 558:	01bb6b33          	or	s6,s6,s11
 55c:	01654533          	xor	a0,a0,s6
 560:	00aa8ab3          	add	s5,s5,a0
 564:	00235b13          	srli	s6,t1,0x2
 568:	01e31513          	slli	a0,t1,0x1e
 56c:	00ab6b33          	or	s6,s6,a0
 570:	00d35513          	srli	a0,t1,0xd
 574:	01331d93          	slli	s11,t1,0x13
 578:	01b56533          	or	a0,a0,s11
 57c:	00ab4533          	xor	a0,s6,a0
 580:	00a31b13          	slli	s6,t1,0xa
 584:	01635d93          	srli	s11,t1,0x16
 588:	01bb6b33          	or	s6,s6,s11
 58c:	01654b33          	xor	s6,a0,s6
 590:	01d8e533          	or	a0,a7,t4
 594:	00657533          	and	a0,a0,t1
 598:	01d8fdb3          	and	s11,a7,t4
 59c:	01b56533          	or	a0,a0,s11
 5a0:	00ab0b33          	add	s6,s6,a0
 5a4:	01ca8533          	add	a0,s5,t3
 5a8:	016a8e33          	add	t3,s5,s6
 5ac:	010f0f13          	addi	t5,t5,16
 5b0:	01028293          	addi	t0,t0,16
 5b4:	ffcf2a83          	lw	s5,-4(t5)
 5b8:	ffc2ab03          	lw	s6,-4(t0)
 5bc:	016a8ab3          	add	s5,s5,s6
 5c0:	010a8ab3          	add	s5,s5,a6
 5c4:	00f74833          	xor	a6,a4,a5
 5c8:	00a87833          	and	a6,a6,a0
 5cc:	00e84833          	xor	a6,a6,a4
 5d0:	010a8ab3          	add	s5,s5,a6
 5d4:	00655b13          	srli	s6,a0,0x6
 5d8:	01a51813          	slli	a6,a0,0x1a
 5dc:	010b6b33          	or	s6,s6,a6
 5e0:	00b55813          	srli	a6,a0,0xb
 5e4:	01551d93          	slli	s11,a0,0x15
 5e8:	01b86833          	or	a6,a6,s11
 5ec:	010b4833          	xor	a6,s6,a6
 5f0:	00751b13          	slli	s6,a0,0x7
 5f4:	01955d93          	srli	s11,a0,0x19
 5f8:	01bb6b33          	or	s6,s6,s11
 5fc:	01684833          	xor	a6,a6,s6
 600:	010a8ab3          	add	s5,s5,a6
 604:	002e5b13          	srli	s6,t3,0x2
 608:	01ee1813          	slli	a6,t3,0x1e
 60c:	010b6b33          	or	s6,s6,a6
 610:	00de5813          	srli	a6,t3,0xd
 614:	013e1d93          	slli	s11,t3,0x13
 618:	01b86833          	or	a6,a6,s11
 61c:	010b4833          	xor	a6,s6,a6
 620:	00ae1b13          	slli	s6,t3,0xa
 624:	016e5d93          	srli	s11,t3,0x16
 628:	01bb6b33          	or	s6,s6,s11
 62c:	01684b33          	xor	s6,a6,s6
 630:	0068e833          	or	a6,a7,t1
 634:	01c87833          	and	a6,a6,t3
 638:	0068fdb3          	and	s11,a7,t1
 63c:	01b86833          	or	a6,a6,s11
 640:	010b0b33          	add	s6,s6,a6
 644:	01da8833          	add	a6,s5,t4
 648:	016a8eb3          	add	t4,s5,s6
 64c:	d97f1ce3          	bne	t5,s7,3e4 <sha256_update+0x1e8>
 650:	00412d83          	lw	s11,4(sp)
 654:	00812b03          	lw	s6,8(sp)
 658:	00c12a83          	lw	s5,12(sp)
 65c:	01dd8db3          	add	s11,s11,t4
 660:	01b42423          	sw	s11,8(s0)
 664:	01cb0b33          	add	s6,s6,t3
 668:	01642623          	sw	s6,12(s0)
 66c:	006a8ab3          	add	s5,s5,t1
 670:	01542823          	sw	s5,16(s0)
 674:	011383b3          	add	t2,t2,a7
 678:	00742a23          	sw	t2,20(s0)
 67c:	01060633          	add	a2,a2,a6
 680:	00c42c23          	sw	a2,24(s0)
 684:	00012603          	lw	a2,0(sp)
 688:	00a60633          	add	a2,a2,a0
 68c:	00c42e23          	sw	a2,28(s0)
 690:	00f686b3          	add	a3,a3,a5
 694:	02d42023          	sw	a3,32(s0)
 698:	00e585b3          	add	a1,a1,a4
 69c:	02b42223          	sw	a1,36(s0)
 6a0:	02042423          	sw	zero,40(s0)
 6a4:	00100b13          	li	s6,1
 6a8:	c15ff06f          	j	2bc <sha256_update+0xc0>
 6ac:	040b1063          	bnez	s6,6ec <sha256_update+0x4f0>
 6b0:	14c12083          	lw	ra,332(sp)
 6b4:	14812403          	lw	s0,328(sp)
 6b8:	14412483          	lw	s1,324(sp)
 6bc:	14012903          	lw	s2,320(sp)
 6c0:	13c12983          	lw	s3,316(sp)
 6c4:	13812a03          	lw	s4,312(sp)
 6c8:	13412a83          	lw	s5,308(sp)
 6cc:	13012b03          	lw	s6,304(sp)
 6d0:	12c12b83          	lw	s7,300(sp)
 6d4:	12812c03          	lw	s8,296(sp)
 6d8:	12412c83          	lw	s9,292(sp)
 6dc:	12012d03          	lw	s10,288(sp)
 6e0:	11c12d83          	lw	s11,284(sp)
 6e4:	15010113          	addi	sp,sp,336
 6e8:	00008067          	ret
 6ec:	14400513          	li	a0,324
 6f0:	a55ff0ef          	jal	144 <burnStack>
 6f4:	fbdff06f          	j	6b0 <sha256_update+0x4b4>
 6f8:	00008067          	ret

Disassembly of section .text.sha256_final:

000006fc <sha256_final>:
 6fc:	fe010113          	addi	sp,sp,-32
 700:	00112e23          	sw	ra,28(sp)
 704:	00812c23          	sw	s0,24(sp)
 708:	00912a23          	sw	s1,20(sp)
 70c:	00050493          	mv	s1,a0
 710:	00058413          	mv	s0,a1
 714:	02852783          	lw	a5,40(a0)
 718:	07800613          	li	a2,120
 71c:	40f60633          	sub	a2,a2,a5
 720:	04000713          	li	a4,64
 724:	00c77663          	bgeu	a4,a2,730 <sha256_final+0x34>
 728:	03800613          	li	a2,56
 72c:	40f60633          	sub	a2,a2,a5
 730:	0004a703          	lw	a4,0(s1)
 734:	0044a683          	lw	a3,4(s1)
 738:	00875793          	srli	a5,a4,0x8
 73c:	01871593          	slli	a1,a4,0x18
 740:	00b7e7b3          	or	a5,a5,a1
 744:	ff010837          	lui	a6,0xff010
 748:	f0080813          	addi	a6,a6,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 74c:	0107f7b3          	and	a5,a5,a6
 750:	00871593          	slli	a1,a4,0x8
 754:	01875713          	srli	a4,a4,0x18
 758:	00e5e733          	or	a4,a1,a4
 75c:	00ff0537          	lui	a0,0xff0
 760:	0ff50513          	addi	a0,a0,255 # ff00ff <__bram_size+0xf900ff>
 764:	00a77733          	and	a4,a4,a0
 768:	00e7e7b3          	or	a5,a5,a4
 76c:	0086d713          	srli	a4,a3,0x8
 770:	01869593          	slli	a1,a3,0x18
 774:	00b76733          	or	a4,a4,a1
 778:	01077733          	and	a4,a4,a6
 77c:	00869593          	slli	a1,a3,0x8
 780:	0186d693          	srli	a3,a3,0x18
 784:	00d5e6b3          	or	a3,a1,a3
 788:	00a6f6b3          	and	a3,a3,a0
 78c:	00d76733          	or	a4,a4,a3
 790:	00e12423          	sw	a4,8(sp)
 794:	00f12623          	sw	a5,12(sp)
 798:	000015b7          	lui	a1,0x1
 79c:	80858593          	addi	a1,a1,-2040 # 808 <padding>
 7a0:	00048513          	mv	a0,s1
 7a4:	a59ff0ef          	jal	1fc <sha256_update>
 7a8:	00800613          	li	a2,8
 7ac:	00810593          	addi	a1,sp,8
 7b0:	00048513          	mv	a0,s1
 7b4:	a49ff0ef          	jal	1fc <sha256_update>
 7b8:	02040e63          	beqz	s0,7f4 <sha256_final+0xf8>
 7bc:	00848513          	addi	a0,s1,8
 7c0:	02040713          	addi	a4,s0,32
 7c4:	00354783          	lbu	a5,3(a0)
 7c8:	00f40023          	sb	a5,0(s0)
 7cc:	00255783          	lhu	a5,2(a0)
 7d0:	00f400a3          	sb	a5,1(s0)
 7d4:	00052783          	lw	a5,0(a0)
 7d8:	0087d793          	srli	a5,a5,0x8
 7dc:	00f40123          	sb	a5,2(s0)
 7e0:	00052783          	lw	a5,0(a0)
 7e4:	00f401a3          	sb	a5,3(s0)
 7e8:	00440413          	addi	s0,s0,4
 7ec:	00450513          	addi	a0,a0,4
 7f0:	fce41ae3          	bne	s0,a4,7c4 <sha256_final+0xc8>
 7f4:	01c12083          	lw	ra,28(sp)
 7f8:	01812403          	lw	s0,24(sp)
 7fc:	01412483          	lw	s1,20(sp)
 800:	02010113          	addi	sp,sp,32
 804:	00008067          	ret
