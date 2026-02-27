Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	790000ef          	jal	798 <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

00000018 <print_hash>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <__heap_start+0x1fff0>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00912223          	sw	s1,4(sp)
  28:	00050413          	mv	s0,a0
  2c:	02050493          	addi	s1,a0,32
  30:	00044503          	lbu	a0,0(s0)
  34:	78c000ef          	jal	7c0 <putchar_uart>
  38:	00140413          	addi	s0,s0,1
  3c:	fe941ae3          	bne	s0,s1,30 <print_hash+0x18>
  40:	00c12083          	lw	ra,12(sp)
  44:	00812403          	lw	s0,8(sp)
  48:	00412483          	lw	s1,4(sp)
  4c:	01010113          	addi	sp,sp,16
  50:	00008067          	ret

00000054 <benchmark_main>:
  54:	e6010113          	addi	sp,sp,-416
  58:	18112e23          	sw	ra,412(sp)
  5c:	18812c23          	sw	s0,408(sp)
  60:	18912a23          	sw	s1,404(sp)
  64:	00010413          	mv	s0,sp
  68:	10010493          	addi	s1,sp,256
  6c:	748000ef          	jal	7b4 <getchar_uart>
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
  ac:	5e0000ef          	jal	68c <sha256_final>
  b0:	10010513          	addi	a0,sp,256
  b4:	f65ff0ef          	jal	18 <print_hash>
  b8:	00000513          	li	a0,0
  bc:	19c12083          	lw	ra,412(sp)
  c0:	19812403          	lw	s0,408(sp)
  c4:	19412483          	lw	s1,404(sp)
  c8:	1a010113          	addi	sp,sp,416
  cc:	00008067          	ret

000000d0 <burnStack>:
  d0:	f7010113          	addi	sp,sp,-144
  d4:	08112623          	sw	ra,140(sp)
  d8:	08812423          	sw	s0,136(sp)
  dc:	00050413          	mv	s0,a0
  e0:	08000613          	li	a2,128
  e4:	00000593          	li	a1,0
  e8:	00010513          	mv	a0,sp
  ec:	704000ef          	jal	7f0 <memset>
  f0:	f8040513          	addi	a0,s0,-128
  f4:	00a04a63          	bgtz	a0,108 <burnStack+0x38>
  f8:	08c12083          	lw	ra,140(sp)
  fc:	08812403          	lw	s0,136(sp)
 100:	09010113          	addi	sp,sp,144
 104:	00008067          	ret
 108:	fc9ff0ef          	jal	d0 <burnStack>
 10c:	fedff06f          	j	f8 <burnStack+0x28>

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

00000188 <sha256_update>:
 188:	50060063          	beqz	a2,688 <sha256_update+0x500>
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
 1f4:	80c78793          	addi	a5,a5,-2036 # 80c <K>
 1f8:	10078b93          	addi	s7,a5,256
 1fc:	0540006f          	j	250 <sha256_update+0xc8>
 200:	02c50513          	addi	a0,a0,44
 204:	000a8613          	mv	a2,s5
 208:	000d0593          	mv	a1,s10
 20c:	00a40533          	add	a0,s0,a0
 210:	5bc000ef          	jal	7cc <memcpy>
 214:	003a9713          	slli	a4,s5,0x3
 218:	00042783          	lw	a5,0(s0)
 21c:	00442683          	lw	a3,4(s0)
 220:	00e78733          	add	a4,a5,a4
 224:	00f737b3          	sltu	a5,a4,a5
 228:	00d787b3          	add	a5,a5,a3
 22c:	00e42023          	sw	a4,0(s0)
 230:	00f42223          	sw	a5,4(s0)
 234:	02842783          	lw	a5,40(s0)
 238:	00fa87b3          	add	a5,s5,a5
 23c:	02f42423          	sw	a5,40(s0)
 240:	015d0d33          	add	s10,s10,s5
 244:	41590933          	sub	s2,s2,s5
 248:	01978e63          	beq	a5,s9,264 <sha256_update+0xdc>
 24c:	3e090863          	beqz	s2,63c <sha256_update+0x4b4>
 250:	02842503          	lw	a0,40(s0)
 254:	40ac8ab3          	sub	s5,s9,a0
 258:	fb5974e3          	bgeu	s2,s5,200 <sha256_update+0x78>
 25c:	00090a93          	mv	s5,s2
 260:	fa1ff06f          	j	200 <sha256_update+0x78>
 264:	02c40593          	addi	a1,s0,44
 268:	01010613          	addi	a2,sp,16
 26c:	0005a703          	lw	a4,0(a1)
 270:	00460613          	addi	a2,a2,4
 274:	00875793          	srli	a5,a4,0x8
 278:	01871693          	slli	a3,a4,0x18
 27c:	00d7e7b3          	or	a5,a5,a3
 280:	0147f7b3          	and	a5,a5,s4
 284:	00871693          	slli	a3,a4,0x8
 288:	01875713          	srli	a4,a4,0x18
 28c:	00e6e733          	or	a4,a3,a4
 290:	01377733          	and	a4,a4,s3
 294:	00e7e7b3          	or	a5,a5,a4
 298:	fef62e23          	sw	a5,-4(a2)
 29c:	00458593          	addi	a1,a1,4
 2a0:	fd8616e3          	bne	a2,s8,26c <sha256_update+0xe4>
 2a4:	04810713          	addi	a4,sp,72
 2a8:	00072683          	lw	a3,0(a4)
 2ac:	fcc72603          	lw	a2,-52(a4)
 2b0:	00f69793          	slli	a5,a3,0xf
 2b4:	0116d593          	srli	a1,a3,0x11
 2b8:	00b7e7b3          	or	a5,a5,a1
 2bc:	00d69593          	slli	a1,a3,0xd
 2c0:	0136d513          	srli	a0,a3,0x13
 2c4:	00a5e5b3          	or	a1,a1,a0
 2c8:	00b7c7b3          	xor	a5,a5,a1
 2cc:	00a6d693          	srli	a3,a3,0xa
 2d0:	00d7c7b3          	xor	a5,a5,a3
 2d4:	fec72683          	lw	a3,-20(a4)
 2d8:	fc872583          	lw	a1,-56(a4)
 2dc:	00b686b3          	add	a3,a3,a1
 2e0:	00d787b3          	add	a5,a5,a3
 2e4:	00765693          	srli	a3,a2,0x7
 2e8:	01961593          	slli	a1,a2,0x19
 2ec:	00b6e6b3          	or	a3,a3,a1
 2f0:	00e61593          	slli	a1,a2,0xe
 2f4:	01265513          	srli	a0,a2,0x12
 2f8:	00a5e5b3          	or	a1,a1,a0
 2fc:	00b6c6b3          	xor	a3,a3,a1
 300:	00365613          	srli	a2,a2,0x3
 304:	00c6c6b3          	xor	a3,a3,a2
 308:	00d787b3          	add	a5,a5,a3
 30c:	00f72423          	sw	a5,8(a4)
 310:	00470713          	addi	a4,a4,4
 314:	f8971ae3          	bne	a4,s1,2a8 <sha256_update+0x120>
 318:	00842d83          	lw	s11,8(s0)
 31c:	00c42b03          	lw	s6,12(s0)
 320:	01042a83          	lw	s5,16(s0)
 324:	01442383          	lw	t2,20(s0)
 328:	01842603          	lw	a2,24(s0)
 32c:	01c42783          	lw	a5,28(s0)
 330:	00078513          	mv	a0,a5
 334:	00f12023          	sw	a5,0(sp)
 338:	02042683          	lw	a3,32(s0)
 33c:	02442583          	lw	a1,36(s0)
 340:	00038893          	mv	a7,t2
 344:	000a8313          	mv	t1,s5
 348:	000b0e13          	mv	t3,s6
 34c:	000d8e93          	mv	t4,s11
 350:	00068793          	mv	a5,a3
 354:	00058713          	mv	a4,a1
 358:	00060813          	mv	a6,a2
 35c:	01010293          	addi	t0,sp,16
 360:	00001f37          	lui	t5,0x1
 364:	80cf0f13          	addi	t5,t5,-2036 # 80c <K>
 368:	01b12223          	sw	s11,4(sp)
 36c:	01612423          	sw	s6,8(sp)
 370:	01512623          	sw	s5,12(sp)
 374:	00685b13          	srli	s6,a6,0x6
 378:	01a81a93          	slli	s5,a6,0x1a
 37c:	015b6b33          	or	s6,s6,s5
 380:	00b85a93          	srli	s5,a6,0xb
 384:	01581d93          	slli	s11,a6,0x15
 388:	01baeab3          	or	s5,s5,s11
 38c:	015b4ab3          	xor	s5,s6,s5
 390:	00781b13          	slli	s6,a6,0x7
 394:	01985d93          	srli	s11,a6,0x19
 398:	01bb6b33          	or	s6,s6,s11
 39c:	016acb33          	xor	s6,s5,s6
 3a0:	000f2a83          	lw	s5,0(t5)
 3a4:	0002ad83          	lw	s11,0(t0)
 3a8:	01ba8ab3          	add	s5,s5,s11
 3ac:	015b0ab3          	add	s5,s6,s5
 3b0:	00f54b33          	xor	s6,a0,a5
 3b4:	010b7b33          	and	s6,s6,a6
 3b8:	00fb4b33          	xor	s6,s6,a5
 3bc:	016a8ab3          	add	s5,s5,s6
 3c0:	00ea8ab3          	add	s5,s5,a4
 3c4:	002edb13          	srli	s6,t4,0x2
 3c8:	01ee9713          	slli	a4,t4,0x1e
 3cc:	00eb6b33          	or	s6,s6,a4
 3d0:	00ded713          	srli	a4,t4,0xd
 3d4:	013e9d93          	slli	s11,t4,0x13
 3d8:	01b76733          	or	a4,a4,s11
 3dc:	00eb4733          	xor	a4,s6,a4
 3e0:	00ae9b13          	slli	s6,t4,0xa
 3e4:	016edd93          	srli	s11,t4,0x16
 3e8:	01bb6b33          	or	s6,s6,s11
 3ec:	01674b33          	xor	s6,a4,s6
 3f0:	006e6733          	or	a4,t3,t1
 3f4:	01d77733          	and	a4,a4,t4
 3f8:	006e7db3          	and	s11,t3,t1
 3fc:	01b76733          	or	a4,a4,s11
 400:	00eb0b33          	add	s6,s6,a4
 404:	011a8733          	add	a4,s5,a7
 408:	016a88b3          	add	a7,s5,s6
 40c:	004f2a83          	lw	s5,4(t5)
 410:	0042ab03          	lw	s6,4(t0)
 414:	016a8ab3          	add	s5,s5,s6
 418:	00fa8ab3          	add	s5,s5,a5
 41c:	00a847b3          	xor	a5,a6,a0
 420:	00e7f7b3          	and	a5,a5,a4
 424:	00a7c7b3          	xor	a5,a5,a0
 428:	00fa8ab3          	add	s5,s5,a5
 42c:	00675b13          	srli	s6,a4,0x6
 430:	01a71793          	slli	a5,a4,0x1a
 434:	00fb6b33          	or	s6,s6,a5
 438:	00b75793          	srli	a5,a4,0xb
 43c:	01571d93          	slli	s11,a4,0x15
 440:	01b7e7b3          	or	a5,a5,s11
 444:	00fb47b3          	xor	a5,s6,a5
 448:	00771b13          	slli	s6,a4,0x7
 44c:	01975d93          	srli	s11,a4,0x19
 450:	01bb6b33          	or	s6,s6,s11
 454:	0167c7b3          	xor	a5,a5,s6
 458:	00fa8ab3          	add	s5,s5,a5
 45c:	0028db13          	srli	s6,a7,0x2
 460:	01e89793          	slli	a5,a7,0x1e
 464:	00fb6b33          	or	s6,s6,a5
 468:	00d8d793          	srli	a5,a7,0xd
 46c:	01389d93          	slli	s11,a7,0x13
 470:	01b7e7b3          	or	a5,a5,s11
 474:	00fb47b3          	xor	a5,s6,a5
 478:	00a89b13          	slli	s6,a7,0xa
 47c:	0168dd93          	srli	s11,a7,0x16
 480:	01bb6b33          	or	s6,s6,s11
 484:	0167cb33          	xor	s6,a5,s6
 488:	01cee7b3          	or	a5,t4,t3
 48c:	0117f7b3          	and	a5,a5,a7
 490:	01cefdb3          	and	s11,t4,t3
 494:	01b7e7b3          	or	a5,a5,s11
 498:	00fb0b33          	add	s6,s6,a5
 49c:	006a87b3          	add	a5,s5,t1
 4a0:	016a8333          	add	t1,s5,s6
 4a4:	008f2a83          	lw	s5,8(t5)
 4a8:	0082ab03          	lw	s6,8(t0)
 4ac:	016a8ab3          	add	s5,s5,s6
 4b0:	00aa8ab3          	add	s5,s5,a0
 4b4:	01074533          	xor	a0,a4,a6
 4b8:	00f57533          	and	a0,a0,a5
 4bc:	01054533          	xor	a0,a0,a6
 4c0:	00aa8ab3          	add	s5,s5,a0
 4c4:	0067db13          	srli	s6,a5,0x6
 4c8:	01a79513          	slli	a0,a5,0x1a
 4cc:	00ab6b33          	or	s6,s6,a0
 4d0:	00b7d513          	srli	a0,a5,0xb
 4d4:	01579d93          	slli	s11,a5,0x15
 4d8:	01b56533          	or	a0,a0,s11
 4dc:	00ab4533          	xor	a0,s6,a0
 4e0:	00779b13          	slli	s6,a5,0x7
 4e4:	0197dd93          	srli	s11,a5,0x19
 4e8:	01bb6b33          	or	s6,s6,s11
 4ec:	01654533          	xor	a0,a0,s6
 4f0:	00aa8ab3          	add	s5,s5,a0
 4f4:	00235b13          	srli	s6,t1,0x2
 4f8:	01e31513          	slli	a0,t1,0x1e
 4fc:	00ab6b33          	or	s6,s6,a0
 500:	00d35513          	srli	a0,t1,0xd
 504:	01331d93          	slli	s11,t1,0x13
 508:	01b56533          	or	a0,a0,s11
 50c:	00ab4533          	xor	a0,s6,a0
 510:	00a31b13          	slli	s6,t1,0xa
 514:	01635d93          	srli	s11,t1,0x16
 518:	01bb6b33          	or	s6,s6,s11
 51c:	01654b33          	xor	s6,a0,s6
 520:	01d8e533          	or	a0,a7,t4
 524:	00657533          	and	a0,a0,t1
 528:	01d8fdb3          	and	s11,a7,t4
 52c:	01b56533          	or	a0,a0,s11
 530:	00ab0b33          	add	s6,s6,a0
 534:	01ca8533          	add	a0,s5,t3
 538:	016a8e33          	add	t3,s5,s6
 53c:	010f0f13          	addi	t5,t5,16
 540:	01028293          	addi	t0,t0,16
 544:	ffcf2a83          	lw	s5,-4(t5)
 548:	ffc2ab03          	lw	s6,-4(t0)
 54c:	016a8ab3          	add	s5,s5,s6
 550:	010a8ab3          	add	s5,s5,a6
 554:	00f74833          	xor	a6,a4,a5
 558:	00a87833          	and	a6,a6,a0
 55c:	00e84833          	xor	a6,a6,a4
 560:	010a8ab3          	add	s5,s5,a6
 564:	00655b13          	srli	s6,a0,0x6
 568:	01a51813          	slli	a6,a0,0x1a
 56c:	010b6b33          	or	s6,s6,a6
 570:	00b55813          	srli	a6,a0,0xb
 574:	01551d93          	slli	s11,a0,0x15
 578:	01b86833          	or	a6,a6,s11
 57c:	010b4833          	xor	a6,s6,a6
 580:	00751b13          	slli	s6,a0,0x7
 584:	01955d93          	srli	s11,a0,0x19
 588:	01bb6b33          	or	s6,s6,s11
 58c:	01684833          	xor	a6,a6,s6
 590:	010a8ab3          	add	s5,s5,a6
 594:	002e5b13          	srli	s6,t3,0x2
 598:	01ee1813          	slli	a6,t3,0x1e
 59c:	010b6b33          	or	s6,s6,a6
 5a0:	00de5813          	srli	a6,t3,0xd
 5a4:	013e1d93          	slli	s11,t3,0x13
 5a8:	01b86833          	or	a6,a6,s11
 5ac:	010b4833          	xor	a6,s6,a6
 5b0:	00ae1b13          	slli	s6,t3,0xa
 5b4:	016e5d93          	srli	s11,t3,0x16
 5b8:	01bb6b33          	or	s6,s6,s11
 5bc:	01684b33          	xor	s6,a6,s6
 5c0:	0068e833          	or	a6,a7,t1
 5c4:	01c87833          	and	a6,a6,t3
 5c8:	0068fdb3          	and	s11,a7,t1
 5cc:	01b86833          	or	a6,a6,s11
 5d0:	010b0b33          	add	s6,s6,a6
 5d4:	01da8833          	add	a6,s5,t4
 5d8:	016a8eb3          	add	t4,s5,s6
 5dc:	d97f1ce3          	bne	t5,s7,374 <sha256_update+0x1ec>
 5e0:	00412d83          	lw	s11,4(sp)
 5e4:	00812b03          	lw	s6,8(sp)
 5e8:	00c12a83          	lw	s5,12(sp)
 5ec:	01dd8db3          	add	s11,s11,t4
 5f0:	01b42423          	sw	s11,8(s0)
 5f4:	01cb0b33          	add	s6,s6,t3
 5f8:	01642623          	sw	s6,12(s0)
 5fc:	006a8ab3          	add	s5,s5,t1
 600:	01542823          	sw	s5,16(s0)
 604:	011383b3          	add	t2,t2,a7
 608:	00742a23          	sw	t2,20(s0)
 60c:	01060633          	add	a2,a2,a6
 610:	00c42c23          	sw	a2,24(s0)
 614:	00012603          	lw	a2,0(sp)
 618:	00a60633          	add	a2,a2,a0
 61c:	00c42e23          	sw	a2,28(s0)
 620:	00f686b3          	add	a3,a3,a5
 624:	02d42023          	sw	a3,32(s0)
 628:	00e585b3          	add	a1,a1,a4
 62c:	02b42223          	sw	a1,36(s0)
 630:	02042423          	sw	zero,40(s0)
 634:	00100b13          	li	s6,1
 638:	c15ff06f          	j	24c <sha256_update+0xc4>
 63c:	040b1063          	bnez	s6,67c <sha256_update+0x4f4>
 640:	14c12083          	lw	ra,332(sp)
 644:	14812403          	lw	s0,328(sp)
 648:	14412483          	lw	s1,324(sp)
 64c:	14012903          	lw	s2,320(sp)
 650:	13c12983          	lw	s3,316(sp)
 654:	13812a03          	lw	s4,312(sp)
 658:	13412a83          	lw	s5,308(sp)
 65c:	13012b03          	lw	s6,304(sp)
 660:	12c12b83          	lw	s7,300(sp)
 664:	12812c03          	lw	s8,296(sp)
 668:	12412c83          	lw	s9,292(sp)
 66c:	12012d03          	lw	s10,288(sp)
 670:	11c12d83          	lw	s11,284(sp)
 674:	15010113          	addi	sp,sp,336
 678:	00008067          	ret
 67c:	14400513          	li	a0,324
 680:	a51ff0ef          	jal	d0 <burnStack>
 684:	fbdff06f          	j	640 <sha256_update+0x4b8>
 688:	00008067          	ret

0000068c <sha256_final>:
 68c:	fe010113          	addi	sp,sp,-32
 690:	00112e23          	sw	ra,28(sp)
 694:	00812c23          	sw	s0,24(sp)
 698:	00912a23          	sw	s1,20(sp)
 69c:	00050493          	mv	s1,a0
 6a0:	00058413          	mv	s0,a1
 6a4:	02852783          	lw	a5,40(a0)
 6a8:	07800613          	li	a2,120
 6ac:	40f60633          	sub	a2,a2,a5
 6b0:	04000713          	li	a4,64
 6b4:	00c77663          	bgeu	a4,a2,6c0 <sha256_final+0x34>
 6b8:	03800613          	li	a2,56
 6bc:	40f60633          	sub	a2,a2,a5
 6c0:	0004a703          	lw	a4,0(s1)
 6c4:	0044a683          	lw	a3,4(s1)
 6c8:	00875793          	srli	a5,a4,0x8
 6cc:	01871593          	slli	a1,a4,0x18
 6d0:	00b7e7b3          	or	a5,a5,a1
 6d4:	ff010837          	lui	a6,0xff010
 6d8:	f0080813          	addi	a6,a6,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 6dc:	0107f7b3          	and	a5,a5,a6
 6e0:	00871593          	slli	a1,a4,0x8
 6e4:	01875713          	srli	a4,a4,0x18
 6e8:	00e5e733          	or	a4,a1,a4
 6ec:	00ff0537          	lui	a0,0xff0
 6f0:	0ff50513          	addi	a0,a0,255 # ff00ff <__bram_size+0xf900ff>
 6f4:	00a77733          	and	a4,a4,a0
 6f8:	00e7e7b3          	or	a5,a5,a4
 6fc:	0086d713          	srli	a4,a3,0x8
 700:	01869593          	slli	a1,a3,0x18
 704:	00b76733          	or	a4,a4,a1
 708:	01077733          	and	a4,a4,a6
 70c:	00869593          	slli	a1,a3,0x8
 710:	0186d693          	srli	a3,a3,0x18
 714:	00d5e6b3          	or	a3,a1,a3
 718:	00a6f6b3          	and	a3,a3,a0
 71c:	00d76733          	or	a4,a4,a3
 720:	00e12423          	sw	a4,8(sp)
 724:	00f12623          	sw	a5,12(sp)
 728:	000015b7          	lui	a1,0x1
 72c:	90c58593          	addi	a1,a1,-1780 # 90c <padding>
 730:	00048513          	mv	a0,s1
 734:	a55ff0ef          	jal	188 <sha256_update>
 738:	00800613          	li	a2,8
 73c:	00810593          	addi	a1,sp,8
 740:	00048513          	mv	a0,s1
 744:	a45ff0ef          	jal	188 <sha256_update>
 748:	02040e63          	beqz	s0,784 <sha256_final+0xf8>
 74c:	00848513          	addi	a0,s1,8
 750:	02040713          	addi	a4,s0,32
 754:	00354783          	lbu	a5,3(a0)
 758:	00f40023          	sb	a5,0(s0)
 75c:	00255783          	lhu	a5,2(a0)
 760:	00f400a3          	sb	a5,1(s0)
 764:	00052783          	lw	a5,0(a0)
 768:	0087d793          	srli	a5,a5,0x8
 76c:	00f40123          	sb	a5,2(s0)
 770:	00052783          	lw	a5,0(a0)
 774:	00f401a3          	sb	a5,3(s0)
 778:	00440413          	addi	s0,s0,4
 77c:	00450513          	addi	a0,a0,4
 780:	fce41ae3          	bne	s0,a4,754 <sha256_final+0xc8>
 784:	01c12083          	lw	ra,28(sp)
 788:	01812403          	lw	s0,24(sp)
 78c:	01412483          	lw	s1,20(sp)
 790:	02010113          	addi	sp,sp,32
 794:	00008067          	ret

00000798 <main>:
 798:	ff010113          	addi	sp,sp,-16
 79c:	00112623          	sw	ra,12(sp)
 7a0:	8b5ff0ef          	jal	54 <benchmark_main>
 7a4:	00000513          	li	a0,0
 7a8:	00c12083          	lw	ra,12(sp)
 7ac:	01010113          	addi	sp,sp,16
 7b0:	00008067          	ret

000007b4 <getchar_uart>:
 7b4:	400007b7          	lui	a5,0x40000
 7b8:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 7bc:	00008067          	ret

000007c0 <putchar_uart>:
 7c0:	400007b7          	lui	a5,0x40000
 7c4:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 7c8:	00008067          	ret

Disassembly of section .text.memcpy:

000007cc <memcpy>:
#ifdef _MACHINE_RISCV_MEMCPY_ASM_
.section .text.memcpy
.global memcpy
.type	memcpy, @function
memcpy:
  mv t1, a0
 7cc:	00050313          	mv	t1,a0
  beqz a2, 2f
 7d0:	00060e63          	beqz	a2,7ec <memcpy+0x20>

1:
  lb t2, 0(a1)
 7d4:	00058383          	lb	t2,0(a1)
  sb t2, 0(t1)
 7d8:	00730023          	sb	t2,0(t1)
  add   a2, a2, -1
 7dc:	fff60613          	addi	a2,a2,-1
  add   t1, t1, 1
 7e0:	00130313          	addi	t1,t1,1
  add   a1, a1, 1
 7e4:	00158593          	addi	a1,a1,1
  bnez a2, 1b
 7e8:	fe0616e3          	bnez	a2,7d4 <memcpy+0x8>

2:
  ret
 7ec:	00008067          	ret

Disassembly of section .text.memset:

000007f0 <memset>:
.section .text.memset
.global memset
.type	memset, @function
memset:
#if defined(__PREFER_SIZE_OVER_SPEED) || defined(__OPTIMIZE_SIZE__)
  mv t1, a0
 7f0:	00050313          	mv	t1,a0
  beqz a2, 2f
 7f4:	00060a63          	beqz	a2,808 <memset+0x18>

1:
  sb a1, 0(t1)
 7f8:	00b30023          	sb	a1,0(t1)
  add   a2, a2, -1
 7fc:	fff60613          	addi	a2,a2,-1
  add   t1, t1, 1
 800:	00130313          	addi	t1,t1,1
  bnez a2, 1b
 804:	fe061ae3          	bnez	a2,7f8 <memset+0x8>

2:
  ret
 808:	00008067          	ret

Disassembly of section .rodata:

0000080c <K>:
 80c:	2f98                	.insn	2, 0x2f98
 80e:	428a                	.insn	2, 0x428a
 810:	4491                	.insn	2, 0x4491
 812:	fbcf7137          	lui	sp,0xfbcf7
 816:	b5c0                	.insn	2, 0xb5c0
 818:	dba5                	.insn	2, 0xdba5
 81a:	e9b5                	.insn	2, 0xe9b5
 81c:	3956c25b          	.insn	4, 0x3956c25b
 820:	11f1                	.insn	2, 0x11f1
 822:	59f1                	.insn	2, 0x59f1
 824:	82a4                	.insn	2, 0x82a4
 826:	5ed5923f aa98ab1c 	.insn	8, 0xaa98ab1c5ed5923f
 82e:	5b01d807          	.insn	4, 0x5b01d807
 832:	85be1283          	lh	t0,-1957(t3)
 836:	2431                	.insn	2, 0x2431
 838:	550c7dc3          	.insn	4, 0x550c7dc3
 83c:	5d74                	.insn	2, 0x5d74
 83e:	72be                	.insn	2, 0x72be
 840:	b1fe                	.insn	2, 0xb1fe
 842:	80de                	.insn	2, 0x80de
 844:	9bdc06a7          	.insn	4, 0x9bdc06a7
 848:	f174                	.insn	2, 0xf174
 84a:	69c1c19b          	.insn	4, 0x69c1c19b
 84e:	4786e49b          	.insn	4, 0x4786e49b
 852:	efbe                	.insn	2, 0xefbe
 854:	9dc6                	.insn	2, 0x9dc6
 856:	0fc1                	.insn	2, 0x0fc1
 858:	a1cc                	.insn	2, 0xa1cc
 85a:	240c                	.insn	2, 0x240c
 85c:	2de92c6f          	jal	s8,92b3a <__bram_size+0x32b3a>
 860:	84aa                	.insn	2, 0x84aa
 862:	4a74                	.insn	2, 0x4a74
 864:	a9dc                	.insn	2, 0xa9dc
 866:	5cb0                	.insn	2, 0x5cb0
 868:	88da                	.insn	2, 0x88da
 86a:	76f9                	.insn	2, 0x76f9
 86c:	5152                	.insn	2, 0x5152
 86e:	983e                	.insn	2, 0x983e
 870:	c66d                	.insn	2, 0xc66d
 872:	a831                	.insn	2, 0xa831
 874:	27c8                	.insn	2, 0x27c8
 876:	7fc7b003          	.insn	4, 0x7fc7b003
 87a:	bf59                	.insn	2, 0xbf59
 87c:	c6e00bf3          	.insn	4, 0xc6e00bf3
 880:	d5a79147          	.insn	4, 0xd5a79147
 884:	6351                	.insn	2, 0x6351
 886:	06ca                	.insn	2, 0x06ca
 888:	14292967          	.insn	4, 0x14292967
 88c:	0a85                	.insn	2, 0x0a85
 88e:	213827b7          	lui	a5,0x21382
 892:	6dfc2e1b          	.insn	4, 0x6dfc2e1b
 896:	4d2c                	.insn	2, 0x4d2c
 898:	53380d13          	addi	s10,a6,1331
 89c:	7354                	.insn	2, 0x7354
 89e:	650a                	.insn	2, 0x650a
 8a0:	766a0abb          	.insn	4, 0x766a0abb
 8a4:	c92e                	.insn	2, 0xc92e
 8a6:	81c2                	.insn	2, 0x81c2
 8a8:	2c85                	.insn	2, 0x2c85
 8aa:	9272                	.insn	2, 0x9272
 8ac:	e8a1                	.insn	2, 0xe8a1
 8ae:	664ba2bf 8b70a81a 	.insn	8, 0x8b70a81a664ba2bf
 8b6:	51a3c24b          	.insn	4, 0x51a3c24b
 8ba:	c76c                	.insn	2, 0xc76c
 8bc:	e819                	.insn	2, 0xe819
 8be:	d192                	.insn	2, 0xd192
 8c0:	0624                	.insn	2, 0x0624
 8c2:	d699                	.insn	2, 0xd699
 8c4:	3585                	.insn	2, 0x3585
 8c6:	f40e                	.insn	2, 0xf40e
 8c8:	a070                	.insn	2, 0xa070
 8ca:	106a                	.insn	2, 0x106a
 8cc:	c116                	.insn	2, 0xc116
 8ce:	19a4                	.insn	2, 0x19a4
 8d0:	6c08                	.insn	2, 0x6c08
 8d2:	774c1e37          	lui	t3,0x774c1
 8d6:	2748                	.insn	2, 0x2748
 8d8:	bcb5                	.insn	2, 0xbcb5
 8da:	34b0                	.insn	2, 0x34b0
 8dc:	391c0cb3          	.insn	4, 0x391c0cb3
 8e0:	aa4a                	.insn	2, 0xaa4a
 8e2:	4ed8                	.insn	2, 0x4ed8
 8e4:	5b9cca4f          	.insn	4, 0x5b9cca4f
 8e8:	682e6ff3          	csrrsi	t6,0x682,28
 8ec:	82ee                	.insn	2, 0x82ee
 8ee:	636f748f          	.insn	4, 0x636f748f
 8f2:	78a5                	.insn	2, 0x78a5
 8f4:	7814                	.insn	2, 0x7814
 8f6:	84c8                	.insn	2, 0x84c8
 8f8:	0208                	.insn	2, 0x0208
 8fa:	fffa8cc7          	.insn	4, 0xfffa8cc7
 8fe:	90be                	.insn	2, 0x90be
 900:	a4506ceb          	.insn	4, 0xa4506ceb
 904:	bef9a3f7          	.insn	4, 0xbef9a3f7
 908:	78f2                	.insn	2, 0x78f2
 90a:	c671                	.insn	2, 0xc671

0000090c <padding>:
 90c:	0080                	.insn	2, 0x0080
	...

