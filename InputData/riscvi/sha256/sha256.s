Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	78c000ef          	jal	794 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.print_hash:

00000018 <print_hash>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00912223          	sw	s1,4(sp)
  28:	00050413          	mv	s0,a0
  2c:	02050493          	addi	s1,a0,32
  30:	00044503          	lbu	a0,0(s0)
  34:	788000ef          	jal	7bc <putchar_uart>
  38:	00140413          	addi	s0,s0,1
  3c:	fe941ae3          	bne	s0,s1,30 <print_hash+0x18>
  40:	00c12083          	lw	ra,12(sp)
  44:	00812403          	lw	s0,8(sp)
  48:	00412483          	lw	s1,4(sp)
  4c:	01010113          	addi	sp,sp,16
  50:	00008067          	ret

Disassembly of section .text.benchmark_main:

00000054 <benchmark_main>:
  54:	e6010113          	addi	sp,sp,-416
  58:	18112e23          	sw	ra,412(sp)
  5c:	18812c23          	sw	s0,408(sp)
  60:	18912a23          	sw	s1,404(sp)
  64:	00010413          	mv	s0,sp
  68:	10010493          	addi	s1,sp,256
  6c:	744000ef          	jal	7b0 <getchar_uart>
  70:	00a40023          	sb	a0,0(s0)
  74:	00140413          	addi	s0,s0,1
  78:	fe941ae3          	bne	s0,s1,6c <benchmark_main+0x18>
  7c:	12010513          	addi	a0,sp,288
  80:	090000ef          	jal	110 <sha256_init>
  84:	10010513          	addi	a0,sp,256
  88:	f91ff0ef          	jal	18 <print_hash>
  8c:	10000613          	li	a2,256
  90:	00010593          	mv	a1,sp
  94:	12010513          	addi	a0,sp,288
  98:	0f0000ef          	jal	188 <sha256_update>
  9c:	10010513          	addi	a0,sp,256
  a0:	f79ff0ef          	jal	18 <print_hash>
  a4:	10010593          	addi	a1,sp,256
  a8:	12010513          	addi	a0,sp,288
  ac:	5dc000ef          	jal	688 <sha256_final>
  b0:	10010513          	addi	a0,sp,256
  b4:	f65ff0ef          	jal	18 <print_hash>
  b8:	00000513          	li	a0,0
  bc:	19c12083          	lw	ra,412(sp)
  c0:	19812403          	lw	s0,408(sp)
  c4:	19412483          	lw	s1,404(sp)
  c8:	1a010113          	addi	sp,sp,416
  cc:	00008067          	ret

Disassembly of section .text.burnStack:

000000d0 <burnStack>:
  d0:	f7010113          	addi	sp,sp,-144
  d4:	08112623          	sw	ra,140(sp)
  d8:	08812423          	sw	s0,136(sp)
  dc:	00050413          	mv	s0,a0
  e0:	08000613          	li	a2,128
  e4:	00000593          	li	a1,0
  e8:	00010513          	mv	a0,sp
  ec:	700000ef          	jal	7ec <memset>
  f0:	f8040513          	addi	a0,s0,-128
  f4:	00a04a63          	bgtz	a0,108 <burnStack+0x38>
  f8:	08c12083          	lw	ra,140(sp)
  fc:	08812403          	lw	s0,136(sp)
 100:	09010113          	addi	sp,sp,144
 104:	00008067          	ret
 108:	fc9ff0ef          	jal	d0 <burnStack>
 10c:	fedff06f          	j	f8 <burnStack+0x28>

Disassembly of section .text.sha256_init:

00000110 <sha256_init>:
 110:	00000793          	li	a5,0
 114:	00000813          	li	a6,0
 118:	00f52023          	sw	a5,0(a0)
 11c:	01052223          	sw	a6,4(a0)
 120:	6a09e7b7          	lui	a5,0x6a09e
 124:	66778793          	addi	a5,a5,1639 # 6a09e667 <IO_BASE+0x2a09e667>
 128:	00f52423          	sw	a5,8(a0)
 12c:	bb67b7b7          	lui	a5,0xbb67b
 130:	e8578793          	addi	a5,a5,-379 # bb67ae85 <IO_BASE+0x7b67ae85>
 134:	00f52623          	sw	a5,12(a0)
 138:	3c6ef7b7          	lui	a5,0x3c6ef
 13c:	37278793          	addi	a5,a5,882 # 3c6ef372 <__bram_size+0x3c68f372>
 140:	00f52823          	sw	a5,16(a0)
 144:	a54ff7b7          	lui	a5,0xa54ff
 148:	53a78793          	addi	a5,a5,1338 # a54ff53a <IO_BASE+0x654ff53a>
 14c:	00f52a23          	sw	a5,20(a0)
 150:	510e57b7          	lui	a5,0x510e5
 154:	27f78793          	addi	a5,a5,639 # 510e527f <IO_BASE+0x110e527f>
 158:	00f52c23          	sw	a5,24(a0)
 15c:	9b0577b7          	lui	a5,0x9b057
 160:	88c78793          	addi	a5,a5,-1908 # 9b05688c <IO_BASE+0x5b05688c>
 164:	00f52e23          	sw	a5,28(a0)
 168:	1f83e7b7          	lui	a5,0x1f83e
 16c:	9ab78793          	addi	a5,a5,-1621 # 1f83d9ab <__bram_size+0x1f7dd9ab>
 170:	02f52023          	sw	a5,32(a0)
 174:	5be0d7b7          	lui	a5,0x5be0d
 178:	d1978793          	addi	a5,a5,-743 # 5be0cd19 <IO_BASE+0x1be0cd19>
 17c:	02f52223          	sw	a5,36(a0)
 180:	02052423          	sw	zero,40(a0)
 184:	00008067          	ret

Disassembly of section .text.sha256_update:

00000188 <sha256_update>:
 188:	4e060e63          	beqz	a2,684 <sha256_update+0x4fc>
 18c:	eb010113          	addi	sp,sp,-336
 190:	14112623          	sw	ra,332(sp)
 194:	14812423          	sw	s0,328(sp)
 198:	14912223          	sw	s1,324(sp)
 19c:	15212023          	sw	s2,320(sp)
 1a0:	13312e23          	sw	s3,316(sp)
 1a4:	13412c23          	sw	s4,312(sp)
 1a8:	13512a23          	sw	s5,308(sp)
 1ac:	13612823          	sw	s6,304(sp)
 1b0:	13712623          	sw	s7,300(sp)
 1b4:	13812423          	sw	s8,296(sp)
 1b8:	13912223          	sw	s9,292(sp)
 1bc:	13a12023          	sw	s10,288(sp)
 1c0:	11b12e23          	sw	s11,284(sp)
 1c4:	00050413          	mv	s0,a0
 1c8:	00058d13          	mv	s10,a1
 1cc:	00060913          	mv	s2,a2
 1d0:	00000b13          	li	s6,0
 1d4:	04000c93          	li	s9,64
 1d8:	ff010a37          	lui	s4,0xff010
 1dc:	f00a0a13          	addi	s4,s4,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 1e0:	00ff09b7          	lui	s3,0xff0
 1e4:	0ff98993          	addi	s3,s3,255 # ff00ff <__bram_size+0xf900ff>
 1e8:	05010c13          	addi	s8,sp,80
 1ec:	10810493          	addi	s1,sp,264
 1f0:	000017b7          	lui	a5,0x1
 1f4:	94878b93          	addi	s7,a5,-1720 # 948 <__rodata_end>
 1f8:	0540006f          	j	24c <sha256_update+0xc4>
 1fc:	02c50513          	addi	a0,a0,44
 200:	000a8613          	mv	a2,s5
 204:	000d0593          	mv	a1,s10
 208:	00a40533          	add	a0,s0,a0
 20c:	5bc000ef          	jal	7c8 <memcpy>
 210:	003a9713          	slli	a4,s5,0x3
 214:	00042783          	lw	a5,0(s0)
 218:	00442683          	lw	a3,4(s0)
 21c:	00e78733          	add	a4,a5,a4
 220:	00f737b3          	sltu	a5,a4,a5
 224:	00d787b3          	add	a5,a5,a3
 228:	00e42023          	sw	a4,0(s0)
 22c:	00f42223          	sw	a5,4(s0)
 230:	02842783          	lw	a5,40(s0)
 234:	00fa87b3          	add	a5,s5,a5
 238:	02f42423          	sw	a5,40(s0)
 23c:	015d0d33          	add	s10,s10,s5
 240:	41590933          	sub	s2,s2,s5
 244:	01978e63          	beq	a5,s9,260 <sha256_update+0xd8>
 248:	3e090863          	beqz	s2,638 <sha256_update+0x4b0>
 24c:	02842503          	lw	a0,40(s0)
 250:	40ac8ab3          	sub	s5,s9,a0
 254:	fb5974e3          	bgeu	s2,s5,1fc <sha256_update+0x74>
 258:	00090a93          	mv	s5,s2
 25c:	fa1ff06f          	j	1fc <sha256_update+0x74>
 260:	02c40593          	addi	a1,s0,44
 264:	01010613          	addi	a2,sp,16
 268:	0005a703          	lw	a4,0(a1)
 26c:	00460613          	addi	a2,a2,4
 270:	00875793          	srli	a5,a4,0x8
 274:	01871693          	slli	a3,a4,0x18
 278:	00d7e7b3          	or	a5,a5,a3
 27c:	0147f7b3          	and	a5,a5,s4
 280:	00871693          	slli	a3,a4,0x8
 284:	01875713          	srli	a4,a4,0x18
 288:	00e6e733          	or	a4,a3,a4
 28c:	01377733          	and	a4,a4,s3
 290:	00e7e7b3          	or	a5,a5,a4
 294:	fef62e23          	sw	a5,-4(a2)
 298:	00458593          	addi	a1,a1,4
 29c:	fd8616e3          	bne	a2,s8,268 <sha256_update+0xe0>
 2a0:	04810713          	addi	a4,sp,72
 2a4:	00072683          	lw	a3,0(a4)
 2a8:	fcc72603          	lw	a2,-52(a4)
 2ac:	00f69793          	slli	a5,a3,0xf
 2b0:	0116d593          	srli	a1,a3,0x11
 2b4:	00b7e7b3          	or	a5,a5,a1
 2b8:	00d69593          	slli	a1,a3,0xd
 2bc:	0136d513          	srli	a0,a3,0x13
 2c0:	00a5e5b3          	or	a1,a1,a0
 2c4:	00b7c7b3          	xor	a5,a5,a1
 2c8:	00a6d693          	srli	a3,a3,0xa
 2cc:	00d7c7b3          	xor	a5,a5,a3
 2d0:	fec72683          	lw	a3,-20(a4)
 2d4:	fc872583          	lw	a1,-56(a4)
 2d8:	00b686b3          	add	a3,a3,a1
 2dc:	00d787b3          	add	a5,a5,a3
 2e0:	00765693          	srli	a3,a2,0x7
 2e4:	01961593          	slli	a1,a2,0x19
 2e8:	00b6e6b3          	or	a3,a3,a1
 2ec:	00e61593          	slli	a1,a2,0xe
 2f0:	01265513          	srli	a0,a2,0x12
 2f4:	00a5e5b3          	or	a1,a1,a0
 2f8:	00b6c6b3          	xor	a3,a3,a1
 2fc:	00365613          	srli	a2,a2,0x3
 300:	00c6c6b3          	xor	a3,a3,a2
 304:	00d787b3          	add	a5,a5,a3
 308:	00f72423          	sw	a5,8(a4)
 30c:	00470713          	addi	a4,a4,4
 310:	f8971ae3          	bne	a4,s1,2a4 <sha256_update+0x11c>
 314:	00842d83          	lw	s11,8(s0)
 318:	00c42b03          	lw	s6,12(s0)
 31c:	01042a83          	lw	s5,16(s0)
 320:	01442383          	lw	t2,20(s0)
 324:	01842603          	lw	a2,24(s0)
 328:	01c42783          	lw	a5,28(s0)
 32c:	00078513          	mv	a0,a5
 330:	00f12023          	sw	a5,0(sp)
 334:	02042683          	lw	a3,32(s0)
 338:	02442583          	lw	a1,36(s0)
 33c:	00038893          	mv	a7,t2
 340:	000a8313          	mv	t1,s5
 344:	000b0e13          	mv	t3,s6
 348:	000d8e93          	mv	t4,s11
 34c:	00068793          	mv	a5,a3
 350:	00058713          	mv	a4,a1
 354:	00060813          	mv	a6,a2
 358:	01010293          	addi	t0,sp,16
 35c:	00001f37          	lui	t5,0x1
 360:	848f0f13          	addi	t5,t5,-1976 # 848 <K>
 364:	01b12223          	sw	s11,4(sp)
 368:	01612423          	sw	s6,8(sp)
 36c:	01512623          	sw	s5,12(sp)
 370:	00685b13          	srli	s6,a6,0x6
 374:	01a81a93          	slli	s5,a6,0x1a
 378:	015b6b33          	or	s6,s6,s5
 37c:	00b85a93          	srli	s5,a6,0xb
 380:	01581d93          	slli	s11,a6,0x15
 384:	01baeab3          	or	s5,s5,s11
 388:	015b4ab3          	xor	s5,s6,s5
 38c:	00781b13          	slli	s6,a6,0x7
 390:	01985d93          	srli	s11,a6,0x19
 394:	01bb6b33          	or	s6,s6,s11
 398:	016acb33          	xor	s6,s5,s6
 39c:	000f2a83          	lw	s5,0(t5)
 3a0:	0002ad83          	lw	s11,0(t0)
 3a4:	01ba8ab3          	add	s5,s5,s11
 3a8:	015b0ab3          	add	s5,s6,s5
 3ac:	00f54b33          	xor	s6,a0,a5
 3b0:	010b7b33          	and	s6,s6,a6
 3b4:	00fb4b33          	xor	s6,s6,a5
 3b8:	016a8ab3          	add	s5,s5,s6
 3bc:	00ea8ab3          	add	s5,s5,a4
 3c0:	002edb13          	srli	s6,t4,0x2
 3c4:	01ee9713          	slli	a4,t4,0x1e
 3c8:	00eb6b33          	or	s6,s6,a4
 3cc:	00ded713          	srli	a4,t4,0xd
 3d0:	013e9d93          	slli	s11,t4,0x13
 3d4:	01b76733          	or	a4,a4,s11
 3d8:	00eb4733          	xor	a4,s6,a4
 3dc:	00ae9b13          	slli	s6,t4,0xa
 3e0:	016edd93          	srli	s11,t4,0x16
 3e4:	01bb6b33          	or	s6,s6,s11
 3e8:	01674b33          	xor	s6,a4,s6
 3ec:	006e6733          	or	a4,t3,t1
 3f0:	01d77733          	and	a4,a4,t4
 3f4:	006e7db3          	and	s11,t3,t1
 3f8:	01b76733          	or	a4,a4,s11
 3fc:	00eb0b33          	add	s6,s6,a4
 400:	011a8733          	add	a4,s5,a7
 404:	016a88b3          	add	a7,s5,s6
 408:	004f2a83          	lw	s5,4(t5)
 40c:	0042ab03          	lw	s6,4(t0)
 410:	016a8ab3          	add	s5,s5,s6
 414:	00fa8ab3          	add	s5,s5,a5
 418:	00a847b3          	xor	a5,a6,a0
 41c:	00e7f7b3          	and	a5,a5,a4
 420:	00a7c7b3          	xor	a5,a5,a0
 424:	00fa8ab3          	add	s5,s5,a5
 428:	00675b13          	srli	s6,a4,0x6
 42c:	01a71793          	slli	a5,a4,0x1a
 430:	00fb6b33          	or	s6,s6,a5
 434:	00b75793          	srli	a5,a4,0xb
 438:	01571d93          	slli	s11,a4,0x15
 43c:	01b7e7b3          	or	a5,a5,s11
 440:	00fb47b3          	xor	a5,s6,a5
 444:	00771b13          	slli	s6,a4,0x7
 448:	01975d93          	srli	s11,a4,0x19
 44c:	01bb6b33          	or	s6,s6,s11
 450:	0167c7b3          	xor	a5,a5,s6
 454:	00fa8ab3          	add	s5,s5,a5
 458:	0028db13          	srli	s6,a7,0x2
 45c:	01e89793          	slli	a5,a7,0x1e
 460:	00fb6b33          	or	s6,s6,a5
 464:	00d8d793          	srli	a5,a7,0xd
 468:	01389d93          	slli	s11,a7,0x13
 46c:	01b7e7b3          	or	a5,a5,s11
 470:	00fb47b3          	xor	a5,s6,a5
 474:	00a89b13          	slli	s6,a7,0xa
 478:	0168dd93          	srli	s11,a7,0x16
 47c:	01bb6b33          	or	s6,s6,s11
 480:	0167cb33          	xor	s6,a5,s6
 484:	01cee7b3          	or	a5,t4,t3
 488:	0117f7b3          	and	a5,a5,a7
 48c:	01cefdb3          	and	s11,t4,t3
 490:	01b7e7b3          	or	a5,a5,s11
 494:	00fb0b33          	add	s6,s6,a5
 498:	006a87b3          	add	a5,s5,t1
 49c:	016a8333          	add	t1,s5,s6
 4a0:	008f2a83          	lw	s5,8(t5)
 4a4:	0082ab03          	lw	s6,8(t0)
 4a8:	016a8ab3          	add	s5,s5,s6
 4ac:	00aa8ab3          	add	s5,s5,a0
 4b0:	01074533          	xor	a0,a4,a6
 4b4:	00f57533          	and	a0,a0,a5
 4b8:	01054533          	xor	a0,a0,a6
 4bc:	00aa8ab3          	add	s5,s5,a0
 4c0:	0067db13          	srli	s6,a5,0x6
 4c4:	01a79513          	slli	a0,a5,0x1a
 4c8:	00ab6b33          	or	s6,s6,a0
 4cc:	00b7d513          	srli	a0,a5,0xb
 4d0:	01579d93          	slli	s11,a5,0x15
 4d4:	01b56533          	or	a0,a0,s11
 4d8:	00ab4533          	xor	a0,s6,a0
 4dc:	00779b13          	slli	s6,a5,0x7
 4e0:	0197dd93          	srli	s11,a5,0x19
 4e4:	01bb6b33          	or	s6,s6,s11
 4e8:	01654533          	xor	a0,a0,s6
 4ec:	00aa8ab3          	add	s5,s5,a0
 4f0:	00235b13          	srli	s6,t1,0x2
 4f4:	01e31513          	slli	a0,t1,0x1e
 4f8:	00ab6b33          	or	s6,s6,a0
 4fc:	00d35513          	srli	a0,t1,0xd
 500:	01331d93          	slli	s11,t1,0x13
 504:	01b56533          	or	a0,a0,s11
 508:	00ab4533          	xor	a0,s6,a0
 50c:	00a31b13          	slli	s6,t1,0xa
 510:	01635d93          	srli	s11,t1,0x16
 514:	01bb6b33          	or	s6,s6,s11
 518:	01654b33          	xor	s6,a0,s6
 51c:	01d8e533          	or	a0,a7,t4
 520:	00657533          	and	a0,a0,t1
 524:	01d8fdb3          	and	s11,a7,t4
 528:	01b56533          	or	a0,a0,s11
 52c:	00ab0b33          	add	s6,s6,a0
 530:	01ca8533          	add	a0,s5,t3
 534:	016a8e33          	add	t3,s5,s6
 538:	010f0f13          	addi	t5,t5,16
 53c:	01028293          	addi	t0,t0,16
 540:	ffcf2a83          	lw	s5,-4(t5)
 544:	ffc2ab03          	lw	s6,-4(t0)
 548:	016a8ab3          	add	s5,s5,s6
 54c:	010a8ab3          	add	s5,s5,a6
 550:	00f74833          	xor	a6,a4,a5
 554:	00a87833          	and	a6,a6,a0
 558:	00e84833          	xor	a6,a6,a4
 55c:	010a8ab3          	add	s5,s5,a6
 560:	00655b13          	srli	s6,a0,0x6
 564:	01a51813          	slli	a6,a0,0x1a
 568:	010b6b33          	or	s6,s6,a6
 56c:	00b55813          	srli	a6,a0,0xb
 570:	01551d93          	slli	s11,a0,0x15
 574:	01b86833          	or	a6,a6,s11
 578:	010b4833          	xor	a6,s6,a6
 57c:	00751b13          	slli	s6,a0,0x7
 580:	01955d93          	srli	s11,a0,0x19
 584:	01bb6b33          	or	s6,s6,s11
 588:	01684833          	xor	a6,a6,s6
 58c:	010a8ab3          	add	s5,s5,a6
 590:	002e5b13          	srli	s6,t3,0x2
 594:	01ee1813          	slli	a6,t3,0x1e
 598:	010b6b33          	or	s6,s6,a6
 59c:	00de5813          	srli	a6,t3,0xd
 5a0:	013e1d93          	slli	s11,t3,0x13
 5a4:	01b86833          	or	a6,a6,s11
 5a8:	010b4833          	xor	a6,s6,a6
 5ac:	00ae1b13          	slli	s6,t3,0xa
 5b0:	016e5d93          	srli	s11,t3,0x16
 5b4:	01bb6b33          	or	s6,s6,s11
 5b8:	01684b33          	xor	s6,a6,s6
 5bc:	0068e833          	or	a6,a7,t1
 5c0:	01c87833          	and	a6,a6,t3
 5c4:	0068fdb3          	and	s11,a7,t1
 5c8:	01b86833          	or	a6,a6,s11
 5cc:	010b0b33          	add	s6,s6,a6
 5d0:	01da8833          	add	a6,s5,t4
 5d4:	016a8eb3          	add	t4,s5,s6
 5d8:	d97f1ce3          	bne	t5,s7,370 <sha256_update+0x1e8>
 5dc:	00412d83          	lw	s11,4(sp)
 5e0:	00812b03          	lw	s6,8(sp)
 5e4:	00c12a83          	lw	s5,12(sp)
 5e8:	01dd8db3          	add	s11,s11,t4
 5ec:	01b42423          	sw	s11,8(s0)
 5f0:	01cb0b33          	add	s6,s6,t3
 5f4:	01642623          	sw	s6,12(s0)
 5f8:	006a8ab3          	add	s5,s5,t1
 5fc:	01542823          	sw	s5,16(s0)
 600:	011383b3          	add	t2,t2,a7
 604:	00742a23          	sw	t2,20(s0)
 608:	01060633          	add	a2,a2,a6
 60c:	00c42c23          	sw	a2,24(s0)
 610:	00012603          	lw	a2,0(sp)
 614:	00a60633          	add	a2,a2,a0
 618:	00c42e23          	sw	a2,28(s0)
 61c:	00f686b3          	add	a3,a3,a5
 620:	02d42023          	sw	a3,32(s0)
 624:	00e585b3          	add	a1,a1,a4
 628:	02b42223          	sw	a1,36(s0)
 62c:	02042423          	sw	zero,40(s0)
 630:	00100b13          	li	s6,1
 634:	c15ff06f          	j	248 <sha256_update+0xc0>
 638:	040b1063          	bnez	s6,678 <sha256_update+0x4f0>
 63c:	14c12083          	lw	ra,332(sp)
 640:	14812403          	lw	s0,328(sp)
 644:	14412483          	lw	s1,324(sp)
 648:	14012903          	lw	s2,320(sp)
 64c:	13c12983          	lw	s3,316(sp)
 650:	13812a03          	lw	s4,312(sp)
 654:	13412a83          	lw	s5,308(sp)
 658:	13012b03          	lw	s6,304(sp)
 65c:	12c12b83          	lw	s7,300(sp)
 660:	12812c03          	lw	s8,296(sp)
 664:	12412c83          	lw	s9,292(sp)
 668:	12012d03          	lw	s10,288(sp)
 66c:	11c12d83          	lw	s11,284(sp)
 670:	15010113          	addi	sp,sp,336
 674:	00008067          	ret
 678:	14400513          	li	a0,324
 67c:	a55ff0ef          	jal	d0 <burnStack>
 680:	fbdff06f          	j	63c <sha256_update+0x4b4>
 684:	00008067          	ret

Disassembly of section .text.sha256_final:

00000688 <sha256_final>:
 688:	fe010113          	addi	sp,sp,-32
 68c:	00112e23          	sw	ra,28(sp)
 690:	00812c23          	sw	s0,24(sp)
 694:	00912a23          	sw	s1,20(sp)
 698:	00050493          	mv	s1,a0
 69c:	00058413          	mv	s0,a1
 6a0:	02852783          	lw	a5,40(a0)
 6a4:	07800613          	li	a2,120
 6a8:	40f60633          	sub	a2,a2,a5
 6ac:	04000713          	li	a4,64
 6b0:	00c77663          	bgeu	a4,a2,6bc <sha256_final+0x34>
 6b4:	03800613          	li	a2,56
 6b8:	40f60633          	sub	a2,a2,a5
 6bc:	0004a703          	lw	a4,0(s1)
 6c0:	0044a683          	lw	a3,4(s1)
 6c4:	00875793          	srli	a5,a4,0x8
 6c8:	01871593          	slli	a1,a4,0x18
 6cc:	00b7e7b3          	or	a5,a5,a1
 6d0:	ff010837          	lui	a6,0xff010
 6d4:	f0080813          	addi	a6,a6,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 6d8:	0107f7b3          	and	a5,a5,a6
 6dc:	00871593          	slli	a1,a4,0x8
 6e0:	01875713          	srli	a4,a4,0x18
 6e4:	00e5e733          	or	a4,a1,a4
 6e8:	00ff0537          	lui	a0,0xff0
 6ec:	0ff50513          	addi	a0,a0,255 # ff00ff <__bram_size+0xf900ff>
 6f0:	00a77733          	and	a4,a4,a0
 6f4:	00e7e7b3          	or	a5,a5,a4
 6f8:	0086d713          	srli	a4,a3,0x8
 6fc:	01869593          	slli	a1,a3,0x18
 700:	00b76733          	or	a4,a4,a1
 704:	01077733          	and	a4,a4,a6
 708:	00869593          	slli	a1,a3,0x8
 70c:	0186d693          	srli	a3,a3,0x18
 710:	00d5e6b3          	or	a3,a1,a3
 714:	00a6f6b3          	and	a3,a3,a0
 718:	00d76733          	or	a4,a4,a3
 71c:	00e12423          	sw	a4,8(sp)
 720:	00f12623          	sw	a5,12(sp)
 724:	000015b7          	lui	a1,0x1
 728:	80858593          	addi	a1,a1,-2040 # 808 <padding>
 72c:	00048513          	mv	a0,s1
 730:	a59ff0ef          	jal	188 <sha256_update>
 734:	00800613          	li	a2,8
 738:	00810593          	addi	a1,sp,8
 73c:	00048513          	mv	a0,s1
 740:	a49ff0ef          	jal	188 <sha256_update>
 744:	02040e63          	beqz	s0,780 <sha256_final+0xf8>
 748:	00848513          	addi	a0,s1,8
 74c:	02040713          	addi	a4,s0,32
 750:	00354783          	lbu	a5,3(a0)
 754:	00f40023          	sb	a5,0(s0)
 758:	00255783          	lhu	a5,2(a0)
 75c:	00f400a3          	sb	a5,1(s0)
 760:	00052783          	lw	a5,0(a0)
 764:	0087d793          	srli	a5,a5,0x8
 768:	00f40123          	sb	a5,2(s0)
 76c:	00052783          	lw	a5,0(a0)
 770:	00f401a3          	sb	a5,3(s0)
 774:	00440413          	addi	s0,s0,4
 778:	00450513          	addi	a0,a0,4
 77c:	fce41ae3          	bne	s0,a4,750 <sha256_final+0xc8>
 780:	01c12083          	lw	ra,28(sp)
 784:	01812403          	lw	s0,24(sp)
 788:	01412483          	lw	s1,20(sp)
 78c:	02010113          	addi	sp,sp,32
 790:	00008067          	ret

Disassembly of section .text.main:

00000794 <main>:
 794:	ff010113          	addi	sp,sp,-16
 798:	00112623          	sw	ra,12(sp)
 79c:	8b9ff0ef          	jal	54 <benchmark_main>
 7a0:	00000513          	li	a0,0
 7a4:	00c12083          	lw	ra,12(sp)
 7a8:	01010113          	addi	sp,sp,16
 7ac:	00008067          	ret

Disassembly of section .text.getchar_uart:

000007b0 <getchar_uart>:
 7b0:	400007b7          	lui	a5,0x40000
 7b4:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 7b8:	00008067          	ret

Disassembly of section .text.putchar_uart:

000007bc <putchar_uart>:
 7bc:	400007b7          	lui	a5,0x40000
 7c0:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 7c4:	00008067          	ret

Disassembly of section .text.memcpy:

000007c8 <memcpy>:
 7c8:	00050313          	mv	t1,a0
 7cc:	00060e63          	beqz	a2,7e8 <memcpy+0x20>
 7d0:	00058383          	lb	t2,0(a1)
 7d4:	00730023          	sb	t2,0(t1)
 7d8:	fff60613          	addi	a2,a2,-1
 7dc:	00130313          	addi	t1,t1,1
 7e0:	00158593          	addi	a1,a1,1
 7e4:	fe0616e3          	bnez	a2,7d0 <memcpy+0x8>
 7e8:	00008067          	ret

Disassembly of section .text.memset:

000007ec <memset>:
 7ec:	00050313          	mv	t1,a0
 7f0:	00060a63          	beqz	a2,804 <memset+0x18>
 7f4:	00b30023          	sb	a1,0(t1)
 7f8:	fff60613          	addi	a2,a2,-1
 7fc:	00130313          	addi	t1,t1,1
 800:	fe061ae3          	bnez	a2,7f4 <memset+0x8>
 804:	00008067          	ret

Disassembly of section .rodata:

00000808 <padding>:
 808:	0080                	.insn	2, 0x0080
	...

00000848 <K>:
 848:	2f98                	.insn	2, 0x2f98
 84a:	428a                	.insn	2, 0x428a
 84c:	4491                	.insn	2, 0x4491
 84e:	fbcf7137          	lui	sp,0xfbcf7
 852:	b5c0                	.insn	2, 0xb5c0
 854:	dba5                	.insn	2, 0xdba5
 856:	e9b5                	.insn	2, 0xe9b5
 858:	3956c25b          	.insn	4, 0x3956c25b
 85c:	11f1                	.insn	2, 0x11f1
 85e:	59f1                	.insn	2, 0x59f1
 860:	82a4                	.insn	2, 0x82a4
 862:	5ed5923f aa98ab1c 	.insn	8, 0xaa98ab1c5ed5923f
 86a:	5b01d807          	.insn	4, 0x5b01d807
 86e:	85be1283          	lh	t0,-1957(t3)
 872:	2431                	.insn	2, 0x2431
 874:	550c7dc3          	.insn	4, 0x550c7dc3
 878:	5d74                	.insn	2, 0x5d74
 87a:	72be                	.insn	2, 0x72be
 87c:	b1fe                	.insn	2, 0xb1fe
 87e:	80de                	.insn	2, 0x80de
 880:	9bdc06a7          	.insn	4, 0x9bdc06a7
 884:	f174                	.insn	2, 0xf174
 886:	69c1c19b          	.insn	4, 0x69c1c19b
 88a:	4786e49b          	.insn	4, 0x4786e49b
 88e:	efbe                	.insn	2, 0xefbe
 890:	9dc6                	.insn	2, 0x9dc6
 892:	0fc1                	.insn	2, 0x0fc1
 894:	a1cc                	.insn	2, 0xa1cc
 896:	240c                	.insn	2, 0x240c
 898:	2de92c6f          	jal	s8,92b76 <__heap_end+0x32b76>
 89c:	84aa                	.insn	2, 0x84aa
 89e:	4a74                	.insn	2, 0x4a74
 8a0:	a9dc                	.insn	2, 0xa9dc
 8a2:	5cb0                	.insn	2, 0x5cb0
 8a4:	88da                	.insn	2, 0x88da
 8a6:	76f9                	.insn	2, 0x76f9
 8a8:	5152                	.insn	2, 0x5152
 8aa:	983e                	.insn	2, 0x983e
 8ac:	c66d                	.insn	2, 0xc66d
 8ae:	a831                	.insn	2, 0xa831
 8b0:	27c8                	.insn	2, 0x27c8
 8b2:	7fc7b003          	.insn	4, 0x7fc7b003
 8b6:	bf59                	.insn	2, 0xbf59
 8b8:	c6e00bf3          	.insn	4, 0xc6e00bf3
 8bc:	d5a79147          	.insn	4, 0xd5a79147
 8c0:	6351                	.insn	2, 0x6351
 8c2:	06ca                	.insn	2, 0x06ca
 8c4:	14292967          	.insn	4, 0x14292967
 8c8:	0a85                	.insn	2, 0x0a85
 8ca:	213827b7          	lui	a5,0x21382
 8ce:	6dfc2e1b          	.insn	4, 0x6dfc2e1b
 8d2:	4d2c                	.insn	2, 0x4d2c
 8d4:	53380d13          	addi	s10,a6,1331
 8d8:	7354                	.insn	2, 0x7354
 8da:	650a                	.insn	2, 0x650a
 8dc:	766a0abb          	.insn	4, 0x766a0abb
 8e0:	c92e                	.insn	2, 0xc92e
 8e2:	81c2                	.insn	2, 0x81c2
 8e4:	2c85                	.insn	2, 0x2c85
 8e6:	9272                	.insn	2, 0x9272
 8e8:	e8a1                	.insn	2, 0xe8a1
 8ea:	664ba2bf 8b70a81a 	.insn	8, 0x8b70a81a664ba2bf
 8f2:	51a3c24b          	.insn	4, 0x51a3c24b
 8f6:	c76c                	.insn	2, 0xc76c
 8f8:	e819                	.insn	2, 0xe819
 8fa:	d192                	.insn	2, 0xd192
 8fc:	0624                	.insn	2, 0x0624
 8fe:	d699                	.insn	2, 0xd699
 900:	3585                	.insn	2, 0x3585
 902:	f40e                	.insn	2, 0xf40e
 904:	a070                	.insn	2, 0xa070
 906:	106a                	.insn	2, 0x106a
 908:	c116                	.insn	2, 0xc116
 90a:	19a4                	.insn	2, 0x19a4
 90c:	6c08                	.insn	2, 0x6c08
 90e:	774c1e37          	lui	t3,0x774c1
 912:	2748                	.insn	2, 0x2748
 914:	bcb5                	.insn	2, 0xbcb5
 916:	34b0                	.insn	2, 0x34b0
 918:	391c0cb3          	.insn	4, 0x391c0cb3
 91c:	aa4a                	.insn	2, 0xaa4a
 91e:	4ed8                	.insn	2, 0x4ed8
 920:	5b9cca4f          	.insn	4, 0x5b9cca4f
 924:	682e6ff3          	csrrsi	t6,0x682,28
 928:	82ee                	.insn	2, 0x82ee
 92a:	636f748f          	.insn	4, 0x636f748f
 92e:	78a5                	.insn	2, 0x78a5
 930:	7814                	.insn	2, 0x7814
 932:	84c8                	.insn	2, 0x84c8
 934:	0208                	.insn	2, 0x0208
 936:	fffa8cc7          	.insn	4, 0xfffa8cc7
 93a:	90be                	.insn	2, 0x90be
 93c:	a4506ceb          	.insn	4, 0xa4506ceb
 940:	bef9a3f7          	.insn	4, 0xbef9a3f7
 944:	78f2                	.insn	2, 0x78f2
 946:	c671                	.insn	2, 0xc671

