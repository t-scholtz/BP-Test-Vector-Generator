Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	788000ef          	jal	790 <main>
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
  34:	784000ef          	jal	7b8 <putchar_uart>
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
  6c:	740000ef          	jal	7ac <getchar_uart>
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
  ac:	5d8000ef          	jal	684 <sha256_final>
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
  ec:	6fc000ef          	jal	7e8 <memset>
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
 188:	4e060c63          	beqz	a2,680 <sha256_update+0x4f8>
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
 1d0:	00000b93          	li	s7,0
 1d4:	04000c93          	li	s9,64
 1d8:	ff010ab7          	lui	s5,0xff010
 1dc:	f00a8a93          	addi	s5,s5,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 1e0:	00ff09b7          	lui	s3,0xff0
 1e4:	0ff98993          	addi	s3,s3,255 # ff00ff <__bram_size+0xf900ff>
 1e8:	05010a13          	addi	s4,sp,80
 1ec:	10810493          	addi	s1,sp,264
 1f0:	000017b7          	lui	a5,0x1
 1f4:	80478793          	addi	a5,a5,-2044 # 804 <K>
 1f8:	10078c13          	addi	s8,a5,256
 1fc:	0540006f          	j	250 <sha256_update+0xc8>
 200:	02c50513          	addi	a0,a0,44
 204:	000b0613          	mv	a2,s6
 208:	000d0593          	mv	a1,s10
 20c:	00a40533          	add	a0,s0,a0
 210:	5b4000ef          	jal	7c4 <memcpy>
 214:	003b1713          	slli	a4,s6,0x3
 218:	00042783          	lw	a5,0(s0)
 21c:	00442683          	lw	a3,4(s0)
 220:	00e78733          	add	a4,a5,a4
 224:	00f737b3          	sltu	a5,a4,a5
 228:	00d787b3          	add	a5,a5,a3
 22c:	00e42023          	sw	a4,0(s0)
 230:	00f42223          	sw	a5,4(s0)
 234:	02842783          	lw	a5,40(s0)
 238:	00fb07b3          	add	a5,s6,a5
 23c:	02f42423          	sw	a5,40(s0)
 240:	016d0d33          	add	s10,s10,s6
 244:	41690933          	sub	s2,s2,s6
 248:	01978e63          	beq	a5,s9,264 <sha256_update+0xdc>
 24c:	3e090463          	beqz	s2,634 <sha256_update+0x4ac>
 250:	02842503          	lw	a0,40(s0)
 254:	40ac8b33          	sub	s6,s9,a0
 258:	fb6974e3          	bgeu	s2,s6,200 <sha256_update+0x78>
 25c:	00090b13          	mv	s6,s2
 260:	fa1ff06f          	j	200 <sha256_update+0x78>
 264:	02c40593          	addi	a1,s0,44
 268:	01010613          	addi	a2,sp,16
 26c:	0005a703          	lw	a4,0(a1)
 270:	00460613          	addi	a2,a2,4
 274:	00875793          	srli	a5,a4,0x8
 278:	01871693          	slli	a3,a4,0x18
 27c:	00d7e7b3          	or	a5,a5,a3
 280:	0157f7b3          	and	a5,a5,s5
 284:	00871693          	slli	a3,a4,0x8
 288:	01875713          	srli	a4,a4,0x18
 28c:	00e6e733          	or	a4,a3,a4
 290:	01377733          	and	a4,a4,s3
 294:	00e7e7b3          	or	a5,a5,a4
 298:	fef62e23          	sw	a5,-4(a2)
 29c:	00458593          	addi	a1,a1,4
 2a0:	fd4616e3          	bne	a2,s4,26c <sha256_update+0xe4>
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
 31c:	00c42b83          	lw	s7,12(s0)
 320:	01042b03          	lw	s6,16(s0)
 324:	01442383          	lw	t2,20(s0)
 328:	01842283          	lw	t0,24(s0)
 32c:	01c42603          	lw	a2,28(s0)
 330:	02042583          	lw	a1,32(s0)
 334:	02442683          	lw	a3,36(s0)
 338:	00038893          	mv	a7,t2
 33c:	000b0313          	mv	t1,s6
 340:	000b8e13          	mv	t3,s7
 344:	000d8e93          	mv	t4,s11
 348:	00058793          	mv	a5,a1
 34c:	00060513          	mv	a0,a2
 350:	00068713          	mv	a4,a3
 354:	00028813          	mv	a6,t0
 358:	01010f93          	addi	t6,sp,16
 35c:	00001f37          	lui	t5,0x1
 360:	804f0f13          	addi	t5,t5,-2044 # 804 <K>
 364:	01b12223          	sw	s11,4(sp)
 368:	01712423          	sw	s7,8(sp)
 36c:	01612623          	sw	s6,12(sp)
 370:	00685b93          	srli	s7,a6,0x6
 374:	01a81b13          	slli	s6,a6,0x1a
 378:	016bebb3          	or	s7,s7,s6
 37c:	00b85b13          	srli	s6,a6,0xb
 380:	01581d93          	slli	s11,a6,0x15
 384:	01bb6b33          	or	s6,s6,s11
 388:	016bcb33          	xor	s6,s7,s6
 38c:	00781b93          	slli	s7,a6,0x7
 390:	01985d93          	srli	s11,a6,0x19
 394:	01bbebb3          	or	s7,s7,s11
 398:	017b4bb3          	xor	s7,s6,s7
 39c:	000f2b03          	lw	s6,0(t5)
 3a0:	000fad83          	lw	s11,0(t6)
 3a4:	01bb0b33          	add	s6,s6,s11
 3a8:	016b8b33          	add	s6,s7,s6
 3ac:	00f54bb3          	xor	s7,a0,a5
 3b0:	010bfbb3          	and	s7,s7,a6
 3b4:	00fbcbb3          	xor	s7,s7,a5
 3b8:	017b0b33          	add	s6,s6,s7
 3bc:	00eb0b33          	add	s6,s6,a4
 3c0:	002edb93          	srli	s7,t4,0x2
 3c4:	01ee9713          	slli	a4,t4,0x1e
 3c8:	00ebebb3          	or	s7,s7,a4
 3cc:	00ded713          	srli	a4,t4,0xd
 3d0:	013e9d93          	slli	s11,t4,0x13
 3d4:	01b76733          	or	a4,a4,s11
 3d8:	00ebc733          	xor	a4,s7,a4
 3dc:	00ae9b93          	slli	s7,t4,0xa
 3e0:	016edd93          	srli	s11,t4,0x16
 3e4:	01bbebb3          	or	s7,s7,s11
 3e8:	01774bb3          	xor	s7,a4,s7
 3ec:	006e6733          	or	a4,t3,t1
 3f0:	01d77733          	and	a4,a4,t4
 3f4:	006e7db3          	and	s11,t3,t1
 3f8:	01b76733          	or	a4,a4,s11
 3fc:	00eb8bb3          	add	s7,s7,a4
 400:	011b0733          	add	a4,s6,a7
 404:	017b08b3          	add	a7,s6,s7
 408:	004f2b03          	lw	s6,4(t5)
 40c:	004fab83          	lw	s7,4(t6)
 410:	017b0b33          	add	s6,s6,s7
 414:	00fb0b33          	add	s6,s6,a5
 418:	00a847b3          	xor	a5,a6,a0
 41c:	00e7f7b3          	and	a5,a5,a4
 420:	00a7c7b3          	xor	a5,a5,a0
 424:	00fb0b33          	add	s6,s6,a5
 428:	00675b93          	srli	s7,a4,0x6
 42c:	01a71793          	slli	a5,a4,0x1a
 430:	00fbebb3          	or	s7,s7,a5
 434:	00b75793          	srli	a5,a4,0xb
 438:	01571d93          	slli	s11,a4,0x15
 43c:	01b7e7b3          	or	a5,a5,s11
 440:	00fbc7b3          	xor	a5,s7,a5
 444:	00771b93          	slli	s7,a4,0x7
 448:	01975d93          	srli	s11,a4,0x19
 44c:	01bbebb3          	or	s7,s7,s11
 450:	0177c7b3          	xor	a5,a5,s7
 454:	00fb0b33          	add	s6,s6,a5
 458:	0028db93          	srli	s7,a7,0x2
 45c:	01e89793          	slli	a5,a7,0x1e
 460:	00fbebb3          	or	s7,s7,a5
 464:	00d8d793          	srli	a5,a7,0xd
 468:	01389d93          	slli	s11,a7,0x13
 46c:	01b7e7b3          	or	a5,a5,s11
 470:	00fbc7b3          	xor	a5,s7,a5
 474:	00a89b93          	slli	s7,a7,0xa
 478:	0168dd93          	srli	s11,a7,0x16
 47c:	01bbebb3          	or	s7,s7,s11
 480:	0177cbb3          	xor	s7,a5,s7
 484:	01cee7b3          	or	a5,t4,t3
 488:	0117f7b3          	and	a5,a5,a7
 48c:	01cefdb3          	and	s11,t4,t3
 490:	01b7e7b3          	or	a5,a5,s11
 494:	00fb8bb3          	add	s7,s7,a5
 498:	006b07b3          	add	a5,s6,t1
 49c:	017b0333          	add	t1,s6,s7
 4a0:	008f2b03          	lw	s6,8(t5)
 4a4:	008fab83          	lw	s7,8(t6)
 4a8:	017b0b33          	add	s6,s6,s7
 4ac:	00ab0b33          	add	s6,s6,a0
 4b0:	01074533          	xor	a0,a4,a6
 4b4:	00f57533          	and	a0,a0,a5
 4b8:	01054533          	xor	a0,a0,a6
 4bc:	00ab0b33          	add	s6,s6,a0
 4c0:	0067db93          	srli	s7,a5,0x6
 4c4:	01a79513          	slli	a0,a5,0x1a
 4c8:	00abebb3          	or	s7,s7,a0
 4cc:	00b7d513          	srli	a0,a5,0xb
 4d0:	01579d93          	slli	s11,a5,0x15
 4d4:	01b56533          	or	a0,a0,s11
 4d8:	00abc533          	xor	a0,s7,a0
 4dc:	00779b93          	slli	s7,a5,0x7
 4e0:	0197dd93          	srli	s11,a5,0x19
 4e4:	01bbebb3          	or	s7,s7,s11
 4e8:	01754533          	xor	a0,a0,s7
 4ec:	00ab0b33          	add	s6,s6,a0
 4f0:	00235b93          	srli	s7,t1,0x2
 4f4:	01e31513          	slli	a0,t1,0x1e
 4f8:	00abebb3          	or	s7,s7,a0
 4fc:	00d35513          	srli	a0,t1,0xd
 500:	01331d93          	slli	s11,t1,0x13
 504:	01b56533          	or	a0,a0,s11
 508:	00abc533          	xor	a0,s7,a0
 50c:	00a31b93          	slli	s7,t1,0xa
 510:	01635d93          	srli	s11,t1,0x16
 514:	01bbebb3          	or	s7,s7,s11
 518:	01754bb3          	xor	s7,a0,s7
 51c:	01d8e533          	or	a0,a7,t4
 520:	00657533          	and	a0,a0,t1
 524:	01d8fdb3          	and	s11,a7,t4
 528:	01b56533          	or	a0,a0,s11
 52c:	00ab8bb3          	add	s7,s7,a0
 530:	01cb0533          	add	a0,s6,t3
 534:	017b0e33          	add	t3,s6,s7
 538:	010f0f13          	addi	t5,t5,16
 53c:	010f8f93          	addi	t6,t6,16
 540:	ffcf2b03          	lw	s6,-4(t5)
 544:	ffcfab83          	lw	s7,-4(t6)
 548:	017b0b33          	add	s6,s6,s7
 54c:	010b0b33          	add	s6,s6,a6
 550:	00f74833          	xor	a6,a4,a5
 554:	00a87833          	and	a6,a6,a0
 558:	00e84833          	xor	a6,a6,a4
 55c:	010b0b33          	add	s6,s6,a6
 560:	00655b93          	srli	s7,a0,0x6
 564:	01a51813          	slli	a6,a0,0x1a
 568:	010bebb3          	or	s7,s7,a6
 56c:	00b55813          	srli	a6,a0,0xb
 570:	01551d93          	slli	s11,a0,0x15
 574:	01b86833          	or	a6,a6,s11
 578:	010bc833          	xor	a6,s7,a6
 57c:	00751b93          	slli	s7,a0,0x7
 580:	01955d93          	srli	s11,a0,0x19
 584:	01bbebb3          	or	s7,s7,s11
 588:	01784833          	xor	a6,a6,s7
 58c:	010b0b33          	add	s6,s6,a6
 590:	002e5b93          	srli	s7,t3,0x2
 594:	01ee1813          	slli	a6,t3,0x1e
 598:	010bebb3          	or	s7,s7,a6
 59c:	00de5813          	srli	a6,t3,0xd
 5a0:	013e1d93          	slli	s11,t3,0x13
 5a4:	01b86833          	or	a6,a6,s11
 5a8:	010bc833          	xor	a6,s7,a6
 5ac:	00ae1b93          	slli	s7,t3,0xa
 5b0:	016e5d93          	srli	s11,t3,0x16
 5b4:	01bbebb3          	or	s7,s7,s11
 5b8:	01784bb3          	xor	s7,a6,s7
 5bc:	0068e833          	or	a6,a7,t1
 5c0:	01c87833          	and	a6,a6,t3
 5c4:	0068fdb3          	and	s11,a7,t1
 5c8:	01b86833          	or	a6,a6,s11
 5cc:	010b8bb3          	add	s7,s7,a6
 5d0:	01db0833          	add	a6,s6,t4
 5d4:	017b0eb3          	add	t4,s6,s7
 5d8:	d98f1ce3          	bne	t5,s8,370 <sha256_update+0x1e8>
 5dc:	00412d83          	lw	s11,4(sp)
 5e0:	00812b83          	lw	s7,8(sp)
 5e4:	00c12b03          	lw	s6,12(sp)
 5e8:	01dd8db3          	add	s11,s11,t4
 5ec:	01b42423          	sw	s11,8(s0)
 5f0:	01cb8bb3          	add	s7,s7,t3
 5f4:	01742623          	sw	s7,12(s0)
 5f8:	006b0b33          	add	s6,s6,t1
 5fc:	01642823          	sw	s6,16(s0)
 600:	011383b3          	add	t2,t2,a7
 604:	00742a23          	sw	t2,20(s0)
 608:	010282b3          	add	t0,t0,a6
 60c:	00542c23          	sw	t0,24(s0)
 610:	00a60633          	add	a2,a2,a0
 614:	00c42e23          	sw	a2,28(s0)
 618:	00f587b3          	add	a5,a1,a5
 61c:	02f42023          	sw	a5,32(s0)
 620:	00e686b3          	add	a3,a3,a4
 624:	02d42223          	sw	a3,36(s0)
 628:	02042423          	sw	zero,40(s0)
 62c:	00100b93          	li	s7,1
 630:	c1dff06f          	j	24c <sha256_update+0xc4>
 634:	040b9063          	bnez	s7,674 <sha256_update+0x4ec>
 638:	14c12083          	lw	ra,332(sp)
 63c:	14812403          	lw	s0,328(sp)
 640:	14412483          	lw	s1,324(sp)
 644:	14012903          	lw	s2,320(sp)
 648:	13c12983          	lw	s3,316(sp)
 64c:	13812a03          	lw	s4,312(sp)
 650:	13412a83          	lw	s5,308(sp)
 654:	13012b03          	lw	s6,304(sp)
 658:	12c12b83          	lw	s7,300(sp)
 65c:	12812c03          	lw	s8,296(sp)
 660:	12412c83          	lw	s9,292(sp)
 664:	12012d03          	lw	s10,288(sp)
 668:	11c12d83          	lw	s11,284(sp)
 66c:	15010113          	addi	sp,sp,336
 670:	00008067          	ret
 674:	14400513          	li	a0,324
 678:	a59ff0ef          	jal	d0 <burnStack>
 67c:	fbdff06f          	j	638 <sha256_update+0x4b0>
 680:	00008067          	ret

00000684 <sha256_final>:
 684:	fe010113          	addi	sp,sp,-32
 688:	00112e23          	sw	ra,28(sp)
 68c:	00812c23          	sw	s0,24(sp)
 690:	00912a23          	sw	s1,20(sp)
 694:	00050493          	mv	s1,a0
 698:	00058413          	mv	s0,a1
 69c:	02852783          	lw	a5,40(a0)
 6a0:	07800613          	li	a2,120
 6a4:	40f60633          	sub	a2,a2,a5
 6a8:	04000713          	li	a4,64
 6ac:	00c77663          	bgeu	a4,a2,6b8 <sha256_final+0x34>
 6b0:	03800613          	li	a2,56
 6b4:	40f60633          	sub	a2,a2,a5
 6b8:	0004a703          	lw	a4,0(s1)
 6bc:	0044a683          	lw	a3,4(s1)
 6c0:	00875793          	srli	a5,a4,0x8
 6c4:	01871593          	slli	a1,a4,0x18
 6c8:	00b7e7b3          	or	a5,a5,a1
 6cc:	ff010837          	lui	a6,0xff010
 6d0:	f0080813          	addi	a6,a6,-256 # ff00ff00 <IO_BASE+0xbf00ff00>
 6d4:	0107f7b3          	and	a5,a5,a6
 6d8:	00871593          	slli	a1,a4,0x8
 6dc:	01875713          	srli	a4,a4,0x18
 6e0:	00e5e733          	or	a4,a1,a4
 6e4:	00ff0537          	lui	a0,0xff0
 6e8:	0ff50513          	addi	a0,a0,255 # ff00ff <__bram_size+0xf900ff>
 6ec:	00a77733          	and	a4,a4,a0
 6f0:	00e7e7b3          	or	a5,a5,a4
 6f4:	0086d713          	srli	a4,a3,0x8
 6f8:	01869593          	slli	a1,a3,0x18
 6fc:	00b76733          	or	a4,a4,a1
 700:	01077733          	and	a4,a4,a6
 704:	00869593          	slli	a1,a3,0x8
 708:	0186d693          	srli	a3,a3,0x18
 70c:	00d5e6b3          	or	a3,a1,a3
 710:	00a6f6b3          	and	a3,a3,a0
 714:	00d76733          	or	a4,a4,a3
 718:	00e12423          	sw	a4,8(sp)
 71c:	00f12623          	sw	a5,12(sp)
 720:	000015b7          	lui	a1,0x1
 724:	90458593          	addi	a1,a1,-1788 # 904 <padding>
 728:	00048513          	mv	a0,s1
 72c:	a5dff0ef          	jal	188 <sha256_update>
 730:	00800613          	li	a2,8
 734:	00810593          	addi	a1,sp,8
 738:	00048513          	mv	a0,s1
 73c:	a4dff0ef          	jal	188 <sha256_update>
 740:	02040e63          	beqz	s0,77c <sha256_final+0xf8>
 744:	00848513          	addi	a0,s1,8
 748:	02040713          	addi	a4,s0,32
 74c:	00354783          	lbu	a5,3(a0)
 750:	00f40023          	sb	a5,0(s0)
 754:	00255783          	lhu	a5,2(a0)
 758:	00f400a3          	sb	a5,1(s0)
 75c:	00052783          	lw	a5,0(a0)
 760:	0087d793          	srli	a5,a5,0x8
 764:	00f40123          	sb	a5,2(s0)
 768:	00052783          	lw	a5,0(a0)
 76c:	00f401a3          	sb	a5,3(s0)
 770:	00440413          	addi	s0,s0,4
 774:	00450513          	addi	a0,a0,4
 778:	fce41ae3          	bne	s0,a4,74c <sha256_final+0xc8>
 77c:	01c12083          	lw	ra,28(sp)
 780:	01812403          	lw	s0,24(sp)
 784:	01412483          	lw	s1,20(sp)
 788:	02010113          	addi	sp,sp,32
 78c:	00008067          	ret

00000790 <main>:
 790:	ff010113          	addi	sp,sp,-16
 794:	00112623          	sw	ra,12(sp)
 798:	8bdff0ef          	jal	54 <benchmark_main>
 79c:	00000513          	li	a0,0
 7a0:	00c12083          	lw	ra,12(sp)
 7a4:	01010113          	addi	sp,sp,16
 7a8:	00008067          	ret

000007ac <getchar_uart>:
 7ac:	400007b7          	lui	a5,0x40000
 7b0:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 7b4:	00008067          	ret

000007b8 <putchar_uart>:
 7b8:	400007b7          	lui	a5,0x40000
 7bc:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 7c0:	00008067          	ret

Disassembly of section .text.memcpy:

000007c4 <memcpy>:
#ifdef _MACHINE_RISCV_MEMCPY_ASM_
.section .text.memcpy
.global memcpy
.type	memcpy, @function
memcpy:
  mv t1, a0
 7c4:	00050313          	mv	t1,a0
  beqz a2, 2f
 7c8:	00060e63          	beqz	a2,7e4 <memcpy+0x20>

1:
  lb t2, 0(a1)
 7cc:	00058383          	lb	t2,0(a1)
  sb t2, 0(t1)
 7d0:	00730023          	sb	t2,0(t1)
  add   a2, a2, -1
 7d4:	fff60613          	addi	a2,a2,-1
  add   t1, t1, 1
 7d8:	00130313          	addi	t1,t1,1
  add   a1, a1, 1
 7dc:	00158593          	addi	a1,a1,1
  bnez a2, 1b
 7e0:	fe0616e3          	bnez	a2,7cc <memcpy+0x8>

2:
  ret
 7e4:	00008067          	ret

Disassembly of section .text.memset:

000007e8 <memset>:
.section .text.memset
.global memset
.type	memset, @function
memset:
#if defined(__PREFER_SIZE_OVER_SPEED) || defined(__OPTIMIZE_SIZE__)
  mv t1, a0
 7e8:	00050313          	mv	t1,a0
  beqz a2, 2f
 7ec:	00060a63          	beqz	a2,800 <memset+0x18>

1:
  sb a1, 0(t1)
 7f0:	00b30023          	sb	a1,0(t1)
  add   a2, a2, -1
 7f4:	fff60613          	addi	a2,a2,-1
  add   t1, t1, 1
 7f8:	00130313          	addi	t1,t1,1
  bnez a2, 1b
 7fc:	fe061ae3          	bnez	a2,7f0 <memset+0x8>

2:
  ret
 800:	00008067          	ret

Disassembly of section .rodata:

00000804 <K>:
 804:	2f98                	.insn	2, 0x2f98
 806:	428a                	.insn	2, 0x428a
 808:	4491                	.insn	2, 0x4491
 80a:	fbcf7137          	lui	sp,0xfbcf7
 80e:	b5c0                	.insn	2, 0xb5c0
 810:	dba5                	.insn	2, 0xdba5
 812:	e9b5                	.insn	2, 0xe9b5
 814:	3956c25b          	.insn	4, 0x3956c25b
 818:	11f1                	.insn	2, 0x11f1
 81a:	59f1                	.insn	2, 0x59f1
 81c:	82a4                	.insn	2, 0x82a4
 81e:	5ed5923f aa98ab1c 	.insn	8, 0xaa98ab1c5ed5923f
 826:	5b01d807          	.insn	4, 0x5b01d807
 82a:	85be1283          	lh	t0,-1957(t3)
 82e:	2431                	.insn	2, 0x2431
 830:	550c7dc3          	.insn	4, 0x550c7dc3
 834:	5d74                	.insn	2, 0x5d74
 836:	72be                	.insn	2, 0x72be
 838:	b1fe                	.insn	2, 0xb1fe
 83a:	80de                	.insn	2, 0x80de
 83c:	9bdc06a7          	.insn	4, 0x9bdc06a7
 840:	f174                	.insn	2, 0xf174
 842:	69c1c19b          	.insn	4, 0x69c1c19b
 846:	4786e49b          	.insn	4, 0x4786e49b
 84a:	efbe                	.insn	2, 0xefbe
 84c:	9dc6                	.insn	2, 0x9dc6
 84e:	0fc1                	.insn	2, 0x0fc1
 850:	a1cc                	.insn	2, 0xa1cc
 852:	240c                	.insn	2, 0x240c
 854:	2de92c6f          	jal	s8,92b32 <__bram_size+0x32b32>
 858:	84aa                	.insn	2, 0x84aa
 85a:	4a74                	.insn	2, 0x4a74
 85c:	a9dc                	.insn	2, 0xa9dc
 85e:	5cb0                	.insn	2, 0x5cb0
 860:	88da                	.insn	2, 0x88da
 862:	76f9                	.insn	2, 0x76f9
 864:	5152                	.insn	2, 0x5152
 866:	983e                	.insn	2, 0x983e
 868:	c66d                	.insn	2, 0xc66d
 86a:	a831                	.insn	2, 0xa831
 86c:	27c8                	.insn	2, 0x27c8
 86e:	7fc7b003          	.insn	4, 0x7fc7b003
 872:	bf59                	.insn	2, 0xbf59
 874:	c6e00bf3          	.insn	4, 0xc6e00bf3
 878:	d5a79147          	.insn	4, 0xd5a79147
 87c:	6351                	.insn	2, 0x6351
 87e:	06ca                	.insn	2, 0x06ca
 880:	14292967          	.insn	4, 0x14292967
 884:	0a85                	.insn	2, 0x0a85
 886:	213827b7          	lui	a5,0x21382
 88a:	6dfc2e1b          	.insn	4, 0x6dfc2e1b
 88e:	4d2c                	.insn	2, 0x4d2c
 890:	53380d13          	addi	s10,a6,1331
 894:	7354                	.insn	2, 0x7354
 896:	650a                	.insn	2, 0x650a
 898:	766a0abb          	.insn	4, 0x766a0abb
 89c:	c92e                	.insn	2, 0xc92e
 89e:	81c2                	.insn	2, 0x81c2
 8a0:	2c85                	.insn	2, 0x2c85
 8a2:	9272                	.insn	2, 0x9272
 8a4:	e8a1                	.insn	2, 0xe8a1
 8a6:	664ba2bf 8b70a81a 	.insn	8, 0x8b70a81a664ba2bf
 8ae:	51a3c24b          	.insn	4, 0x51a3c24b
 8b2:	c76c                	.insn	2, 0xc76c
 8b4:	e819                	.insn	2, 0xe819
 8b6:	d192                	.insn	2, 0xd192
 8b8:	0624                	.insn	2, 0x0624
 8ba:	d699                	.insn	2, 0xd699
 8bc:	3585                	.insn	2, 0x3585
 8be:	f40e                	.insn	2, 0xf40e
 8c0:	a070                	.insn	2, 0xa070
 8c2:	106a                	.insn	2, 0x106a
 8c4:	c116                	.insn	2, 0xc116
 8c6:	19a4                	.insn	2, 0x19a4
 8c8:	6c08                	.insn	2, 0x6c08
 8ca:	774c1e37          	lui	t3,0x774c1
 8ce:	2748                	.insn	2, 0x2748
 8d0:	bcb5                	.insn	2, 0xbcb5
 8d2:	34b0                	.insn	2, 0x34b0
 8d4:	391c0cb3          	.insn	4, 0x391c0cb3
 8d8:	aa4a                	.insn	2, 0xaa4a
 8da:	4ed8                	.insn	2, 0x4ed8
 8dc:	5b9cca4f          	.insn	4, 0x5b9cca4f
 8e0:	682e6ff3          	csrrsi	t6,0x682,28
 8e4:	82ee                	.insn	2, 0x82ee
 8e6:	636f748f          	.insn	4, 0x636f748f
 8ea:	78a5                	.insn	2, 0x78a5
 8ec:	7814                	.insn	2, 0x7814
 8ee:	84c8                	.insn	2, 0x84c8
 8f0:	0208                	.insn	2, 0x0208
 8f2:	fffa8cc7          	.insn	4, 0xfffa8cc7
 8f6:	90be                	.insn	2, 0x90be
 8f8:	a4506ceb          	.insn	4, 0xa4506ceb
 8fc:	bef9a3f7          	.insn	4, 0xbef9a3f7
 900:	78f2                	.insn	2, 0x78f2
 902:	c671                	.insn	2, 0xc671

00000904 <padding>:
 904:	0080                	.insn	2, 0x0080
	...

