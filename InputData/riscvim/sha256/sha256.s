Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	778000ef          	jal	780 <main>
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
  34:	774000ef          	jal	7a8 <putchar_uart>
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
  6c:	730000ef          	jal	79c <getchar_uart>
  70:	00a40023          	sb	a0,0(s0)
  74:	00140413          	addi	s0,s0,1
  78:	fe941ae3          	bne	s0,s1,6c <benchmark_main+0x18>
  7c:	12010513          	addi	a0,sp,288
  80:	080000ef          	jal	100 <sha256_init>
  84:	10000613          	li	a2,256
  88:	00010593          	mv	a1,sp
  8c:	12010513          	addi	a0,sp,288
  90:	0e8000ef          	jal	178 <sha256_update>
  94:	10010593          	addi	a1,sp,256
  98:	12010513          	addi	a0,sp,288
  9c:	5dc000ef          	jal	678 <sha256_final>
  a0:	10010513          	addi	a0,sp,256
  a4:	f75ff0ef          	jal	18 <print_hash>
  a8:	00000513          	li	a0,0
  ac:	19c12083          	lw	ra,412(sp)
  b0:	19812403          	lw	s0,408(sp)
  b4:	19412483          	lw	s1,404(sp)
  b8:	1a010113          	addi	sp,sp,416
  bc:	00008067          	ret

Disassembly of section .text.burnStack:

000000c0 <burnStack>:
  c0:	f7010113          	addi	sp,sp,-144
  c4:	08112623          	sw	ra,140(sp)
  c8:	08812423          	sw	s0,136(sp)
  cc:	00050413          	mv	s0,a0
  d0:	08000613          	li	a2,128
  d4:	00000593          	li	a1,0
  d8:	00010513          	mv	a0,sp
  dc:	6fc000ef          	jal	7d8 <memset>
  e0:	f8040513          	addi	a0,s0,-128
  e4:	00a04a63          	bgtz	a0,f8 <burnStack+0x38>
  e8:	08c12083          	lw	ra,140(sp)
  ec:	08812403          	lw	s0,136(sp)
  f0:	09010113          	addi	sp,sp,144
  f4:	00008067          	ret
  f8:	fc9ff0ef          	jal	c0 <burnStack>
  fc:	fedff06f          	j	e8 <burnStack+0x28>

Disassembly of section .text.sha256_init:

00000100 <sha256_init>:
 100:	00000793          	li	a5,0
 104:	00000813          	li	a6,0
 108:	00f52023          	sw	a5,0(a0)
 10c:	01052223          	sw	a6,4(a0)
 110:	6a09e7b7          	lui	a5,0x6a09e
 114:	66778793          	addi	a5,a5,1639 # 6a09e667 <IO_BASE+0x2a09e667>
 118:	00f52423          	sw	a5,8(a0)
 11c:	bb67b7b7          	lui	a5,0xbb67b
 120:	e8578793          	addi	a5,a5,-379 # bb67ae85 <IO_BASE+0x7b67ae85>
 124:	00f52623          	sw	a5,12(a0)
 128:	3c6ef7b7          	lui	a5,0x3c6ef
 12c:	37278793          	addi	a5,a5,882 # 3c6ef372 <__bram_size+0x3c68f372>
 130:	00f52823          	sw	a5,16(a0)
 134:	a54ff7b7          	lui	a5,0xa54ff
 138:	53a78793          	addi	a5,a5,1338 # a54ff53a <IO_BASE+0x654ff53a>
 13c:	00f52a23          	sw	a5,20(a0)
 140:	510e57b7          	lui	a5,0x510e5
 144:	27f78793          	addi	a5,a5,639 # 510e527f <IO_BASE+0x110e527f>
 148:	00f52c23          	sw	a5,24(a0)
 14c:	9b0577b7          	lui	a5,0x9b057
 150:	88c78793          	addi	a5,a5,-1908 # 9b05688c <IO_BASE+0x5b05688c>
 154:	00f52e23          	sw	a5,28(a0)
 158:	1f83e7b7          	lui	a5,0x1f83e
 15c:	9ab78793          	addi	a5,a5,-1621 # 1f83d9ab <__bram_size+0x1f7dd9ab>
 160:	02f52023          	sw	a5,32(a0)
 164:	5be0d7b7          	lui	a5,0x5be0d
 168:	d1978793          	addi	a5,a5,-743 # 5be0cd19 <IO_BASE+0x1be0cd19>
 16c:	02f52223          	sw	a5,36(a0)
 170:	02052423          	sw	zero,40(a0)
 174:	00008067          	ret

Disassembly of section .text.sha256_update:

00000178 <sha256_update>:
 178:	4e060e63          	beqz	a2,674 <sha256_update+0x4fc>
 17c:	eb010113          	addi	sp,sp,-336
 180:	14112623          	sw	ra,332(sp)
 184:	14812423          	sw	s0,328(sp)
 188:	14912223          	sw	s1,324(sp)
 18c:	15212023          	sw	s2,320(sp)
 190:	13312e23          	sw	s3,316(sp)
 194:	13412c23          	sw	s4,312(sp)
 198:	13512a23          	sw	s5,308(sp)
 19c:	13612823          	sw	s6,304(sp)
 1a0:	13712623          	sw	s7,300(sp)
 1a4:	13812423          	sw	s8,296(sp)
 1a8:	13912223          	sw	s9,292(sp)
 1ac:	13a12023          	sw	s10,288(sp)
 1b0:	11b12e23          	sw	s11,284(sp)
 1b4:	00050413          	mv	s0,a0
 1b8:	00058d13          	mv	s10,a1
 1bc:	00060913          	mv	s2,a2
 1c0:	00000b13          	li	s6,0
 1c4:	04000c93          	li	s9,64
 1c8:	ff010a37          	lui	s4,0xff010
 1cc:	f00a0a13          	addi	s4,s4,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 1d0:	00ff09b7          	lui	s3,0xff0
 1d4:	0ff98993          	addi	s3,s3,255 # ff00ff <__bram_size+0xf900ff>
 1d8:	05010c13          	addi	s8,sp,80
 1dc:	10810493          	addi	s1,sp,264
 1e0:	000017b7          	lui	a5,0x1
 1e4:	93478b93          	addi	s7,a5,-1740 # 934 <__rodata_end>
 1e8:	0540006f          	j	23c <sha256_update+0xc4>
 1ec:	02c50513          	addi	a0,a0,44
 1f0:	000a8613          	mv	a2,s5
 1f4:	000d0593          	mv	a1,s10
 1f8:	00a40533          	add	a0,s0,a0
 1fc:	5b8000ef          	jal	7b4 <memcpy>
 200:	003a9713          	slli	a4,s5,0x3
 204:	00042783          	lw	a5,0(s0)
 208:	00442683          	lw	a3,4(s0)
 20c:	00e78733          	add	a4,a5,a4
 210:	00f737b3          	sltu	a5,a4,a5
 214:	00d787b3          	add	a5,a5,a3
 218:	00e42023          	sw	a4,0(s0)
 21c:	00f42223          	sw	a5,4(s0)
 220:	02842783          	lw	a5,40(s0)
 224:	00fa87b3          	add	a5,s5,a5
 228:	02f42423          	sw	a5,40(s0)
 22c:	015d0d33          	add	s10,s10,s5
 230:	41590933          	sub	s2,s2,s5
 234:	01978e63          	beq	a5,s9,250 <sha256_update+0xd8>
 238:	3e090863          	beqz	s2,628 <sha256_update+0x4b0>
 23c:	02842503          	lw	a0,40(s0)
 240:	40ac8ab3          	sub	s5,s9,a0
 244:	fb5974e3          	bgeu	s2,s5,1ec <sha256_update+0x74>
 248:	00090a93          	mv	s5,s2
 24c:	fa1ff06f          	j	1ec <sha256_update+0x74>
 250:	02c40593          	addi	a1,s0,44
 254:	01010613          	addi	a2,sp,16
 258:	0005a703          	lw	a4,0(a1)
 25c:	00460613          	addi	a2,a2,4
 260:	00875793          	srli	a5,a4,0x8
 264:	01871693          	slli	a3,a4,0x18
 268:	00d7e7b3          	or	a5,a5,a3
 26c:	0147f7b3          	and	a5,a5,s4
 270:	00871693          	slli	a3,a4,0x8
 274:	01875713          	srli	a4,a4,0x18
 278:	00e6e733          	or	a4,a3,a4
 27c:	01377733          	and	a4,a4,s3
 280:	00e7e7b3          	or	a5,a5,a4
 284:	fef62e23          	sw	a5,-4(a2)
 288:	00458593          	addi	a1,a1,4
 28c:	fd8616e3          	bne	a2,s8,258 <sha256_update+0xe0>
 290:	04810713          	addi	a4,sp,72
 294:	00072683          	lw	a3,0(a4)
 298:	fcc72603          	lw	a2,-52(a4)
 29c:	00f69793          	slli	a5,a3,0xf
 2a0:	0116d593          	srli	a1,a3,0x11
 2a4:	00b7e7b3          	or	a5,a5,a1
 2a8:	00d69593          	slli	a1,a3,0xd
 2ac:	0136d513          	srli	a0,a3,0x13
 2b0:	00a5e5b3          	or	a1,a1,a0
 2b4:	00b7c7b3          	xor	a5,a5,a1
 2b8:	00a6d693          	srli	a3,a3,0xa
 2bc:	00d7c7b3          	xor	a5,a5,a3
 2c0:	fec72683          	lw	a3,-20(a4)
 2c4:	fc872583          	lw	a1,-56(a4)
 2c8:	00b686b3          	add	a3,a3,a1
 2cc:	00d787b3          	add	a5,a5,a3
 2d0:	00765693          	srli	a3,a2,0x7
 2d4:	01961593          	slli	a1,a2,0x19
 2d8:	00b6e6b3          	or	a3,a3,a1
 2dc:	00e61593          	slli	a1,a2,0xe
 2e0:	01265513          	srli	a0,a2,0x12
 2e4:	00a5e5b3          	or	a1,a1,a0
 2e8:	00b6c6b3          	xor	a3,a3,a1
 2ec:	00365613          	srli	a2,a2,0x3
 2f0:	00c6c6b3          	xor	a3,a3,a2
 2f4:	00d787b3          	add	a5,a5,a3
 2f8:	00f72423          	sw	a5,8(a4)
 2fc:	00470713          	addi	a4,a4,4
 300:	f8971ae3          	bne	a4,s1,294 <sha256_update+0x11c>
 304:	00842d83          	lw	s11,8(s0)
 308:	00c42b03          	lw	s6,12(s0)
 30c:	01042a83          	lw	s5,16(s0)
 310:	01442383          	lw	t2,20(s0)
 314:	01842603          	lw	a2,24(s0)
 318:	01c42783          	lw	a5,28(s0)
 31c:	00078513          	mv	a0,a5
 320:	00f12023          	sw	a5,0(sp)
 324:	02042683          	lw	a3,32(s0)
 328:	02442583          	lw	a1,36(s0)
 32c:	00038893          	mv	a7,t2
 330:	000a8313          	mv	t1,s5
 334:	000b0e13          	mv	t3,s6
 338:	000d8e93          	mv	t4,s11
 33c:	00068793          	mv	a5,a3
 340:	00058713          	mv	a4,a1
 344:	00060813          	mv	a6,a2
 348:	01010293          	addi	t0,sp,16
 34c:	00001f37          	lui	t5,0x1
 350:	834f0f13          	addi	t5,t5,-1996 # 834 <K>
 354:	01b12223          	sw	s11,4(sp)
 358:	01612423          	sw	s6,8(sp)
 35c:	01512623          	sw	s5,12(sp)
 360:	00685b13          	srli	s6,a6,0x6
 364:	01a81a93          	slli	s5,a6,0x1a
 368:	015b6b33          	or	s6,s6,s5
 36c:	00b85a93          	srli	s5,a6,0xb
 370:	01581d93          	slli	s11,a6,0x15
 374:	01baeab3          	or	s5,s5,s11
 378:	015b4ab3          	xor	s5,s6,s5
 37c:	00781b13          	slli	s6,a6,0x7
 380:	01985d93          	srli	s11,a6,0x19
 384:	01bb6b33          	or	s6,s6,s11
 388:	016acb33          	xor	s6,s5,s6
 38c:	000f2a83          	lw	s5,0(t5)
 390:	0002ad83          	lw	s11,0(t0)
 394:	01ba8ab3          	add	s5,s5,s11
 398:	015b0ab3          	add	s5,s6,s5
 39c:	00f54b33          	xor	s6,a0,a5
 3a0:	010b7b33          	and	s6,s6,a6
 3a4:	00fb4b33          	xor	s6,s6,a5
 3a8:	016a8ab3          	add	s5,s5,s6
 3ac:	00ea8ab3          	add	s5,s5,a4
 3b0:	002edb13          	srli	s6,t4,0x2
 3b4:	01ee9713          	slli	a4,t4,0x1e
 3b8:	00eb6b33          	or	s6,s6,a4
 3bc:	00ded713          	srli	a4,t4,0xd
 3c0:	013e9d93          	slli	s11,t4,0x13
 3c4:	01b76733          	or	a4,a4,s11
 3c8:	00eb4733          	xor	a4,s6,a4
 3cc:	00ae9b13          	slli	s6,t4,0xa
 3d0:	016edd93          	srli	s11,t4,0x16
 3d4:	01bb6b33          	or	s6,s6,s11
 3d8:	01674b33          	xor	s6,a4,s6
 3dc:	006e6733          	or	a4,t3,t1
 3e0:	01d77733          	and	a4,a4,t4
 3e4:	006e7db3          	and	s11,t3,t1
 3e8:	01b76733          	or	a4,a4,s11
 3ec:	00eb0b33          	add	s6,s6,a4
 3f0:	011a8733          	add	a4,s5,a7
 3f4:	016a88b3          	add	a7,s5,s6
 3f8:	004f2a83          	lw	s5,4(t5)
 3fc:	0042ab03          	lw	s6,4(t0)
 400:	016a8ab3          	add	s5,s5,s6
 404:	00fa8ab3          	add	s5,s5,a5
 408:	00a847b3          	xor	a5,a6,a0
 40c:	00e7f7b3          	and	a5,a5,a4
 410:	00a7c7b3          	xor	a5,a5,a0
 414:	00fa8ab3          	add	s5,s5,a5
 418:	00675b13          	srli	s6,a4,0x6
 41c:	01a71793          	slli	a5,a4,0x1a
 420:	00fb6b33          	or	s6,s6,a5
 424:	00b75793          	srli	a5,a4,0xb
 428:	01571d93          	slli	s11,a4,0x15
 42c:	01b7e7b3          	or	a5,a5,s11
 430:	00fb47b3          	xor	a5,s6,a5
 434:	00771b13          	slli	s6,a4,0x7
 438:	01975d93          	srli	s11,a4,0x19
 43c:	01bb6b33          	or	s6,s6,s11
 440:	0167c7b3          	xor	a5,a5,s6
 444:	00fa8ab3          	add	s5,s5,a5
 448:	0028db13          	srli	s6,a7,0x2
 44c:	01e89793          	slli	a5,a7,0x1e
 450:	00fb6b33          	or	s6,s6,a5
 454:	00d8d793          	srli	a5,a7,0xd
 458:	01389d93          	slli	s11,a7,0x13
 45c:	01b7e7b3          	or	a5,a5,s11
 460:	00fb47b3          	xor	a5,s6,a5
 464:	00a89b13          	slli	s6,a7,0xa
 468:	0168dd93          	srli	s11,a7,0x16
 46c:	01bb6b33          	or	s6,s6,s11
 470:	0167cb33          	xor	s6,a5,s6
 474:	01cee7b3          	or	a5,t4,t3
 478:	0117f7b3          	and	a5,a5,a7
 47c:	01cefdb3          	and	s11,t4,t3
 480:	01b7e7b3          	or	a5,a5,s11
 484:	00fb0b33          	add	s6,s6,a5
 488:	006a87b3          	add	a5,s5,t1
 48c:	016a8333          	add	t1,s5,s6
 490:	008f2a83          	lw	s5,8(t5)
 494:	0082ab03          	lw	s6,8(t0)
 498:	016a8ab3          	add	s5,s5,s6
 49c:	00aa8ab3          	add	s5,s5,a0
 4a0:	01074533          	xor	a0,a4,a6
 4a4:	00f57533          	and	a0,a0,a5
 4a8:	01054533          	xor	a0,a0,a6
 4ac:	00aa8ab3          	add	s5,s5,a0
 4b0:	0067db13          	srli	s6,a5,0x6
 4b4:	01a79513          	slli	a0,a5,0x1a
 4b8:	00ab6b33          	or	s6,s6,a0
 4bc:	00b7d513          	srli	a0,a5,0xb
 4c0:	01579d93          	slli	s11,a5,0x15
 4c4:	01b56533          	or	a0,a0,s11
 4c8:	00ab4533          	xor	a0,s6,a0
 4cc:	00779b13          	slli	s6,a5,0x7
 4d0:	0197dd93          	srli	s11,a5,0x19
 4d4:	01bb6b33          	or	s6,s6,s11
 4d8:	01654533          	xor	a0,a0,s6
 4dc:	00aa8ab3          	add	s5,s5,a0
 4e0:	00235b13          	srli	s6,t1,0x2
 4e4:	01e31513          	slli	a0,t1,0x1e
 4e8:	00ab6b33          	or	s6,s6,a0
 4ec:	00d35513          	srli	a0,t1,0xd
 4f0:	01331d93          	slli	s11,t1,0x13
 4f4:	01b56533          	or	a0,a0,s11
 4f8:	00ab4533          	xor	a0,s6,a0
 4fc:	00a31b13          	slli	s6,t1,0xa
 500:	01635d93          	srli	s11,t1,0x16
 504:	01bb6b33          	or	s6,s6,s11
 508:	01654b33          	xor	s6,a0,s6
 50c:	01d8e533          	or	a0,a7,t4
 510:	00657533          	and	a0,a0,t1
 514:	01d8fdb3          	and	s11,a7,t4
 518:	01b56533          	or	a0,a0,s11
 51c:	00ab0b33          	add	s6,s6,a0
 520:	01ca8533          	add	a0,s5,t3
 524:	016a8e33          	add	t3,s5,s6
 528:	010f0f13          	addi	t5,t5,16
 52c:	01028293          	addi	t0,t0,16
 530:	ffcf2a83          	lw	s5,-4(t5)
 534:	ffc2ab03          	lw	s6,-4(t0)
 538:	016a8ab3          	add	s5,s5,s6
 53c:	010a8ab3          	add	s5,s5,a6
 540:	00f74833          	xor	a6,a4,a5
 544:	00a87833          	and	a6,a6,a0
 548:	00e84833          	xor	a6,a6,a4
 54c:	010a8ab3          	add	s5,s5,a6
 550:	00655b13          	srli	s6,a0,0x6
 554:	01a51813          	slli	a6,a0,0x1a
 558:	010b6b33          	or	s6,s6,a6
 55c:	00b55813          	srli	a6,a0,0xb
 560:	01551d93          	slli	s11,a0,0x15
 564:	01b86833          	or	a6,a6,s11
 568:	010b4833          	xor	a6,s6,a6
 56c:	00751b13          	slli	s6,a0,0x7
 570:	01955d93          	srli	s11,a0,0x19
 574:	01bb6b33          	or	s6,s6,s11
 578:	01684833          	xor	a6,a6,s6
 57c:	010a8ab3          	add	s5,s5,a6
 580:	002e5b13          	srli	s6,t3,0x2
 584:	01ee1813          	slli	a6,t3,0x1e
 588:	010b6b33          	or	s6,s6,a6
 58c:	00de5813          	srli	a6,t3,0xd
 590:	013e1d93          	slli	s11,t3,0x13
 594:	01b86833          	or	a6,a6,s11
 598:	010b4833          	xor	a6,s6,a6
 59c:	00ae1b13          	slli	s6,t3,0xa
 5a0:	016e5d93          	srli	s11,t3,0x16
 5a4:	01bb6b33          	or	s6,s6,s11
 5a8:	01684b33          	xor	s6,a6,s6
 5ac:	0068e833          	or	a6,a7,t1
 5b0:	01c87833          	and	a6,a6,t3
 5b4:	0068fdb3          	and	s11,a7,t1
 5b8:	01b86833          	or	a6,a6,s11
 5bc:	010b0b33          	add	s6,s6,a6
 5c0:	01da8833          	add	a6,s5,t4
 5c4:	016a8eb3          	add	t4,s5,s6
 5c8:	d97f1ce3          	bne	t5,s7,360 <sha256_update+0x1e8>
 5cc:	00412d83          	lw	s11,4(sp)
 5d0:	00812b03          	lw	s6,8(sp)
 5d4:	00c12a83          	lw	s5,12(sp)
 5d8:	01dd8db3          	add	s11,s11,t4
 5dc:	01b42423          	sw	s11,8(s0)
 5e0:	01cb0b33          	add	s6,s6,t3
 5e4:	01642623          	sw	s6,12(s0)
 5e8:	006a8ab3          	add	s5,s5,t1
 5ec:	01542823          	sw	s5,16(s0)
 5f0:	011383b3          	add	t2,t2,a7
 5f4:	00742a23          	sw	t2,20(s0)
 5f8:	01060633          	add	a2,a2,a6
 5fc:	00c42c23          	sw	a2,24(s0)
 600:	00012603          	lw	a2,0(sp)
 604:	00a60633          	add	a2,a2,a0
 608:	00c42e23          	sw	a2,28(s0)
 60c:	00f686b3          	add	a3,a3,a5
 610:	02d42023          	sw	a3,32(s0)
 614:	00e585b3          	add	a1,a1,a4
 618:	02b42223          	sw	a1,36(s0)
 61c:	02042423          	sw	zero,40(s0)
 620:	00100b13          	li	s6,1
 624:	c15ff06f          	j	238 <sha256_update+0xc0>
 628:	040b1063          	bnez	s6,668 <sha256_update+0x4f0>
 62c:	14c12083          	lw	ra,332(sp)
 630:	14812403          	lw	s0,328(sp)
 634:	14412483          	lw	s1,324(sp)
 638:	14012903          	lw	s2,320(sp)
 63c:	13c12983          	lw	s3,316(sp)
 640:	13812a03          	lw	s4,312(sp)
 644:	13412a83          	lw	s5,308(sp)
 648:	13012b03          	lw	s6,304(sp)
 64c:	12c12b83          	lw	s7,300(sp)
 650:	12812c03          	lw	s8,296(sp)
 654:	12412c83          	lw	s9,292(sp)
 658:	12012d03          	lw	s10,288(sp)
 65c:	11c12d83          	lw	s11,284(sp)
 660:	15010113          	addi	sp,sp,336
 664:	00008067          	ret
 668:	14400513          	li	a0,324
 66c:	a55ff0ef          	jal	c0 <burnStack>
 670:	fbdff06f          	j	62c <sha256_update+0x4b4>
 674:	00008067          	ret

Disassembly of section .text.sha256_final:

00000678 <sha256_final>:
 678:	fe010113          	addi	sp,sp,-32
 67c:	00112e23          	sw	ra,28(sp)
 680:	00812c23          	sw	s0,24(sp)
 684:	00912a23          	sw	s1,20(sp)
 688:	00050493          	mv	s1,a0
 68c:	00058413          	mv	s0,a1
 690:	02852783          	lw	a5,40(a0)
 694:	07800613          	li	a2,120
 698:	40f60633          	sub	a2,a2,a5
 69c:	04000713          	li	a4,64
 6a0:	00c77663          	bgeu	a4,a2,6ac <sha256_final+0x34>
 6a4:	03800613          	li	a2,56
 6a8:	40f60633          	sub	a2,a2,a5
 6ac:	0004a703          	lw	a4,0(s1)
 6b0:	0044a683          	lw	a3,4(s1)
 6b4:	00875793          	srli	a5,a4,0x8
 6b8:	01871593          	slli	a1,a4,0x18
 6bc:	00b7e7b3          	or	a5,a5,a1
 6c0:	ff010837          	lui	a6,0xff010
 6c4:	f0080813          	addi	a6,a6,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 6c8:	0107f7b3          	and	a5,a5,a6
 6cc:	00871593          	slli	a1,a4,0x8
 6d0:	01875713          	srli	a4,a4,0x18
 6d4:	00e5e733          	or	a4,a1,a4
 6d8:	00ff0537          	lui	a0,0xff0
 6dc:	0ff50513          	addi	a0,a0,255 # ff00ff <__bram_size+0xf900ff>
 6e0:	00a77733          	and	a4,a4,a0
 6e4:	00e7e7b3          	or	a5,a5,a4
 6e8:	0086d713          	srli	a4,a3,0x8
 6ec:	01869593          	slli	a1,a3,0x18
 6f0:	00b76733          	or	a4,a4,a1
 6f4:	01077733          	and	a4,a4,a6
 6f8:	00869593          	slli	a1,a3,0x8
 6fc:	0186d693          	srli	a3,a3,0x18
 700:	00d5e6b3          	or	a3,a1,a3
 704:	00a6f6b3          	and	a3,a3,a0
 708:	00d76733          	or	a4,a4,a3
 70c:	00e12423          	sw	a4,8(sp)
 710:	00f12623          	sw	a5,12(sp)
 714:	7f400593          	li	a1,2036
 718:	00048513          	mv	a0,s1
 71c:	a5dff0ef          	jal	178 <sha256_update>
 720:	00800613          	li	a2,8
 724:	00810593          	addi	a1,sp,8
 728:	00048513          	mv	a0,s1
 72c:	a4dff0ef          	jal	178 <sha256_update>
 730:	02040e63          	beqz	s0,76c <sha256_final+0xf4>
 734:	00848513          	addi	a0,s1,8
 738:	02040713          	addi	a4,s0,32
 73c:	00354783          	lbu	a5,3(a0)
 740:	00f40023          	sb	a5,0(s0)
 744:	00255783          	lhu	a5,2(a0)
 748:	00f400a3          	sb	a5,1(s0)
 74c:	00052783          	lw	a5,0(a0)
 750:	0087d793          	srli	a5,a5,0x8
 754:	00f40123          	sb	a5,2(s0)
 758:	00052783          	lw	a5,0(a0)
 75c:	00f401a3          	sb	a5,3(s0)
 760:	00440413          	addi	s0,s0,4
 764:	00450513          	addi	a0,a0,4
 768:	fce41ae3          	bne	s0,a4,73c <sha256_final+0xc4>
 76c:	01c12083          	lw	ra,28(sp)
 770:	01812403          	lw	s0,24(sp)
 774:	01412483          	lw	s1,20(sp)
 778:	02010113          	addi	sp,sp,32
 77c:	00008067          	ret

Disassembly of section .text.main:

00000780 <main>:
 780:	ff010113          	addi	sp,sp,-16
 784:	00112623          	sw	ra,12(sp)
 788:	8cdff0ef          	jal	54 <benchmark_main>
 78c:	00000513          	li	a0,0
 790:	00c12083          	lw	ra,12(sp)
 794:	01010113          	addi	sp,sp,16
 798:	00008067          	ret

Disassembly of section .text.getchar_uart:

0000079c <getchar_uart>:
 79c:	400007b7          	lui	a5,0x40000
 7a0:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 7a4:	00008067          	ret

Disassembly of section .text.putchar_uart:

000007a8 <putchar_uart>:
 7a8:	400007b7          	lui	a5,0x40000
 7ac:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 7b0:	00008067          	ret

Disassembly of section .text.memcpy:

000007b4 <memcpy>:
 7b4:	00050313          	mv	t1,a0
 7b8:	00060e63          	beqz	a2,7d4 <memcpy+0x20>
 7bc:	00058383          	lb	t2,0(a1)
 7c0:	00730023          	sb	t2,0(t1)
 7c4:	fff60613          	addi	a2,a2,-1
 7c8:	00130313          	addi	t1,t1,1
 7cc:	00158593          	addi	a1,a1,1
 7d0:	fe0616e3          	bnez	a2,7bc <memcpy+0x8>
 7d4:	00008067          	ret

Disassembly of section .text.memset:

000007d8 <memset>:
 7d8:	00050313          	mv	t1,a0
 7dc:	00060a63          	beqz	a2,7f0 <memset+0x18>
 7e0:	00b30023          	sb	a1,0(t1)
 7e4:	fff60613          	addi	a2,a2,-1
 7e8:	00130313          	addi	t1,t1,1
 7ec:	fe061ae3          	bnez	a2,7e0 <memset+0x8>
 7f0:	00008067          	ret

Disassembly of section .rodata:

000007f4 <padding>:
 7f4:	0080                	.insn	2, 0x0080
	...

00000834 <K>:
 834:	2f98                	.insn	2, 0x2f98
 836:	428a                	.insn	2, 0x428a
 838:	4491                	.insn	2, 0x4491
 83a:	fbcf7137          	lui	sp,0xfbcf7
 83e:	b5c0                	.insn	2, 0xb5c0
 840:	dba5                	.insn	2, 0xdba5
 842:	e9b5                	.insn	2, 0xe9b5
 844:	3956c25b          	.insn	4, 0x3956c25b
 848:	11f1                	.insn	2, 0x11f1
 84a:	59f1                	.insn	2, 0x59f1
 84c:	82a4                	.insn	2, 0x82a4
 84e:	5ed5923f aa98ab1c 	.insn	8, 0xaa98ab1c5ed5923f
 856:	5b01d807          	.insn	4, 0x5b01d807
 85a:	85be1283          	lh	t0,-1957(t3)
 85e:	2431                	.insn	2, 0x2431
 860:	550c7dc3          	.insn	4, 0x550c7dc3
 864:	5d74                	.insn	2, 0x5d74
 866:	72be                	.insn	2, 0x72be
 868:	b1fe                	.insn	2, 0xb1fe
 86a:	80de                	.insn	2, 0x80de
 86c:	9bdc06a7          	.insn	4, 0x9bdc06a7
 870:	f174                	.insn	2, 0xf174
 872:	69c1c19b          	.insn	4, 0x69c1c19b
 876:	4786e49b          	.insn	4, 0x4786e49b
 87a:	efbe                	.insn	2, 0xefbe
 87c:	9dc6                	.insn	2, 0x9dc6
 87e:	0fc1                	.insn	2, 0x0fc1
 880:	a1cc                	.insn	2, 0xa1cc
 882:	240c                	.insn	2, 0x240c
 884:	2de92c6f          	jal	s8,92b62 <__heap_end+0x32b62>
 888:	84aa                	.insn	2, 0x84aa
 88a:	4a74                	.insn	2, 0x4a74
 88c:	a9dc                	.insn	2, 0xa9dc
 88e:	5cb0                	.insn	2, 0x5cb0
 890:	88da                	.insn	2, 0x88da
 892:	76f9                	.insn	2, 0x76f9
 894:	5152                	.insn	2, 0x5152
 896:	983e                	.insn	2, 0x983e
 898:	c66d                	.insn	2, 0xc66d
 89a:	a831                	.insn	2, 0xa831
 89c:	27c8                	.insn	2, 0x27c8
 89e:	7fc7b003          	.insn	4, 0x7fc7b003
 8a2:	bf59                	.insn	2, 0xbf59
 8a4:	c6e00bf3          	.insn	4, 0xc6e00bf3
 8a8:	d5a79147          	.insn	4, 0xd5a79147
 8ac:	6351                	.insn	2, 0x6351
 8ae:	06ca                	.insn	2, 0x06ca
 8b0:	14292967          	.insn	4, 0x14292967
 8b4:	0a85                	.insn	2, 0x0a85
 8b6:	213827b7          	lui	a5,0x21382
 8ba:	6dfc2e1b          	.insn	4, 0x6dfc2e1b
 8be:	4d2c                	.insn	2, 0x4d2c
 8c0:	53380d13          	addi	s10,a6,1331
 8c4:	7354                	.insn	2, 0x7354
 8c6:	650a                	.insn	2, 0x650a
 8c8:	766a0abb          	.insn	4, 0x766a0abb
 8cc:	c92e                	.insn	2, 0xc92e
 8ce:	81c2                	.insn	2, 0x81c2
 8d0:	2c85                	.insn	2, 0x2c85
 8d2:	9272                	.insn	2, 0x9272
 8d4:	e8a1                	.insn	2, 0xe8a1
 8d6:	664ba2bf 8b70a81a 	.insn	8, 0x8b70a81a664ba2bf
 8de:	51a3c24b          	.insn	4, 0x51a3c24b
 8e2:	c76c                	.insn	2, 0xc76c
 8e4:	e819                	.insn	2, 0xe819
 8e6:	d192                	.insn	2, 0xd192
 8e8:	0624                	.insn	2, 0x0624
 8ea:	d699                	.insn	2, 0xd699
 8ec:	3585                	.insn	2, 0x3585
 8ee:	f40e                	.insn	2, 0xf40e
 8f0:	a070                	.insn	2, 0xa070
 8f2:	106a                	.insn	2, 0x106a
 8f4:	c116                	.insn	2, 0xc116
 8f6:	19a4                	.insn	2, 0x19a4
 8f8:	6c08                	.insn	2, 0x6c08
 8fa:	774c1e37          	lui	t3,0x774c1
 8fe:	2748                	.insn	2, 0x2748
 900:	bcb5                	.insn	2, 0xbcb5
 902:	34b0                	.insn	2, 0x34b0
 904:	391c0cb3          	.insn	4, 0x391c0cb3
 908:	aa4a                	.insn	2, 0xaa4a
 90a:	4ed8                	.insn	2, 0x4ed8
 90c:	5b9cca4f          	.insn	4, 0x5b9cca4f
 910:	682e6ff3          	csrrsi	t6,0x682,28
 914:	82ee                	.insn	2, 0x82ee
 916:	636f748f          	.insn	4, 0x636f748f
 91a:	78a5                	.insn	2, 0x78a5
 91c:	7814                	.insn	2, 0x7814
 91e:	84c8                	.insn	2, 0x84c8
 920:	0208                	.insn	2, 0x0208
 922:	fffa8cc7          	.insn	4, 0xfffa8cc7
 926:	90be                	.insn	2, 0x90be
 928:	a4506ceb          	.insn	4, 0xa4506ceb
 92c:	bef9a3f7          	.insn	4, 0xbef9a3f7
 930:	78f2                	.insn	2, 0x78f2
 932:	c671                	.insn	2, 0xc671

