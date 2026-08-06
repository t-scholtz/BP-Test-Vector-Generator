Disassembly of section .text:

00000000 <_start>:
   0:	00060137          	lui	sp,0x60
   4:	00010113          	mv	sp,sp
   8:	3e4000ef          	jal	3ec <main>
   c:	0040006f          	j	10 <_exit>

00000010 <_exit>:
  10:	00100073          	ebreak
  14:	0000006f          	j	14 <_exit+0x4>

Disassembly of section .text.print_path:

00000018 <print_path>:
  18:	ff010113          	addi	sp,sp,-16 # 5fff0 <qHead+0x1fe00>
  1c:	00112623          	sw	ra,12(sp)
  20:	00812423          	sw	s0,8(sp)
  24:	00058413          	mv	s0,a1
  28:	00259793          	slli	a5,a1,0x2
  2c:	00f507b3          	add	a5,a0,a5
  30:	0027d583          	lhu	a1,2(a5)
  34:	0ff00793          	li	a5,255
  38:	00f59e63          	bne	a1,a5,54 <print_path+0x3c>
  3c:	00040513          	mv	a0,s0
  40:	3d4000ef          	jal	414 <putchar_uart>
  44:	00c12083          	lw	ra,12(sp)
  48:	00812403          	lw	s0,8(sp)
  4c:	01010113          	addi	sp,sp,16
  50:	00008067          	ret
  54:	fc5ff0ef          	jal	18 <print_path>
  58:	fe5ff06f          	j	3c <print_path+0x24>

Disassembly of section .text.enqueue:

0000005c <enqueue>:
  5c:	00040737          	lui	a4,0x40
  60:	1ee75883          	lhu	a7,494(a4) # 401ee <notAll>
  64:	00188793          	addi	a5,a7,1
  68:	01079793          	slli	a5,a5,0x10
  6c:	0107d793          	srli	a5,a5,0x10
  70:	1ef71723          	sh	a5,494(a4)
  74:	01f00713          	li	a4,31
  78:	06f76463          	bltu	a4,a5,e0 <enqueue+0x84>
  7c:	00189693          	slli	a3,a7,0x1
  80:	01168333          	add	t1,a3,a7
  84:	00231313          	slli	t1,t1,0x2
  88:	00040737          	lui	a4,0x40
  8c:	02070713          	addi	a4,a4,32 # 40020 <allocated>
  90:	00e30333          	add	t1,t1,a4
  94:	00040837          	lui	a6,0x40
  98:	1f082e03          	lw	t3,496(a6) # 401f0 <qHead>
  9c:	00a31223          	sh	a0,4(t1)
  a0:	00b31323          	sh	a1,6(t1)
  a4:	00c31423          	sh	a2,8(t1)
  a8:	00032023          	sw	zero,0(t1)
  ac:	020e0c63          	beqz	t3,e4 <enqueue+0x88>
  b0:	00040737          	lui	a4,0x40
  b4:	ffe78793          	addi	a5,a5,-2
  b8:	00179693          	slli	a3,a5,0x1
  bc:	00f686b3          	add	a3,a3,a5
  c0:	00269693          	slli	a3,a3,0x2
  c4:	02070793          	addi	a5,a4,32 # 40020 <allocated>
  c8:	00d787b3          	add	a5,a5,a3
  cc:	0067a023          	sw	t1,0(a5)
  d0:	00040737          	lui	a4,0x40
  d4:	1ec75783          	lhu	a5,492(a4) # 401ec <g_qCount>
  d8:	00178793          	addi	a5,a5,1
  dc:	1ef71623          	sh	a5,492(a4)
  e0:	00008067          	ret
  e4:	000407b7          	lui	a5,0x40
  e8:	1e67a823          	sw	t1,496(a5) # 401f0 <qHead>
  ec:	fe5ff06f          	j	d0 <enqueue+0x74>

Disassembly of section .text.dequeue:

000000f0 <dequeue>:
  f0:	000407b7          	lui	a5,0x40
  f4:	1f07a783          	lw	a5,496(a5) # 401f0 <qHead>
  f8:	04078263          	beqz	a5,13c <dequeue+0x4c>
  fc:	0047d783          	lhu	a5,4(a5)
 100:	00f51023          	sh	a5,0(a0)
 104:	000407b7          	lui	a5,0x40
 108:	1f07a703          	lw	a4,496(a5) # 401f0 <qHead>
 10c:	00675703          	lhu	a4,6(a4)
 110:	00e59023          	sh	a4,0(a1)
 114:	1f07a703          	lw	a4,496(a5)
 118:	00875703          	lhu	a4,8(a4)
 11c:	00e61023          	sh	a4,0(a2)
 120:	1f07a703          	lw	a4,496(a5)
 124:	00072703          	lw	a4,0(a4)
 128:	1ee7a823          	sw	a4,496(a5)
 12c:	00040737          	lui	a4,0x40
 130:	1ec75783          	lhu	a5,492(a4) # 401ec <g_qCount>
 134:	fff78793          	addi	a5,a5,-1
 138:	1ef71623          	sh	a5,492(a4)
 13c:	00008067          	ret

Disassembly of section .text.dijkstra:

00000140 <dijkstra>:
 140:	fd010113          	addi	sp,sp,-48
 144:	02112623          	sw	ra,44(sp)
 148:	01712623          	sw	s7,12(sp)
 14c:	00058b93          	mv	s7,a1
 150:	000407b7          	lui	a5,0x40
 154:	1e079723          	sh	zero,494(a5) # 401ee <notAll>
 158:	000407b7          	lui	a5,0x40
 15c:	00078793          	mv	a5,a5
 160:	02078693          	addi	a3,a5,32 # 40020 <allocated>
 164:	0ff00713          	li	a4,255
 168:	00e79023          	sh	a4,0(a5)
 16c:	00e79123          	sh	a4,2(a5)
 170:	00478793          	addi	a5,a5,4
 174:	fef69ae3          	bne	a3,a5,168 <dijkstra+0x28>
 178:	000407b7          	lui	a5,0x40
 17c:	00800713          	li	a4,8
 180:	1ee79523          	sh	a4,490(a5) # 401ea <ch>
 184:	07750a63          	beq	a0,s7,1f8 <dijkstra+0xb8>
 188:	000407b7          	lui	a5,0x40
 18c:	00251713          	slli	a4,a0,0x2
 190:	00078793          	mv	a5,a5
 194:	00e787b3          	add	a5,a5,a4
 198:	00079023          	sh	zero,0(a5) # 40000 <rgnNodes>
 19c:	0ff00713          	li	a4,255
 1a0:	00e79123          	sh	a4,2(a5)
 1a4:	0ff00613          	li	a2,255
 1a8:	00000593          	li	a1,0
 1ac:	eb1ff0ef          	jal	5c <enqueue>
 1b0:	000407b7          	lui	a5,0x40
 1b4:	1ec7d783          	lhu	a5,492(a5) # 401ec <g_qCount>
 1b8:	10078e63          	beqz	a5,2d4 <dijkstra+0x194>
 1bc:	02812423          	sw	s0,40(sp)
 1c0:	02912223          	sw	s1,36(sp)
 1c4:	03212023          	sw	s2,32(sp)
 1c8:	01312e23          	sw	s3,28(sp)
 1cc:	01412c23          	sw	s4,24(sp)
 1d0:	01512a23          	sw	s5,20(sp)
 1d4:	01612823          	sw	s6,16(sp)
 1d8:	00040ab7          	lui	s5,0x40
 1dc:	00040937          	lui	s2,0x40
 1e0:	00040437          	lui	s0,0x40
 1e4:	00040b37          	lui	s6,0x40
 1e8:	1a0b0b13          	addi	s6,s6,416 # 401a0 <AdjMatrix>
 1ec:	00040a37          	lui	s4,0x40
 1f0:	000a0a13          	mv	s4,s4
 1f4:	09c0006f          	j	290 <dijkstra+0x150>
 1f8:	fff00513          	li	a0,-1
 1fc:	218000ef          	jal	414 <putchar_uart>
 200:	0e40006f          	j	2e4 <dijkstra+0x1a4>
 204:	1e0ad783          	lhu	a5,480(s5) # 401e0 <iDist>
 208:	00f585b3          	add	a1,a1,a5
 20c:	01059593          	slli	a1,a1,0x10
 210:	0105d593          	srli	a1,a1,0x10
 214:	00271713          	slli	a4,a4,0x2
 218:	00ea0733          	add	a4,s4,a4
 21c:	00b71023          	sh	a1,0(a4)
 220:	00c71123          	sh	a2,2(a4)
 224:	e39ff0ef          	jal	5c <enqueue>
 228:	1e445503          	lhu	a0,484(s0) # 401e4 <i>
 22c:	00150513          	addi	a0,a0,1
 230:	01051513          	slli	a0,a0,0x10
 234:	01055513          	srli	a0,a0,0x10
 238:	1ea41223          	sh	a0,484(s0)
 23c:	00700793          	li	a5,7
 240:	04a7e263          	bltu	a5,a0,284 <dijkstra+0x144>
 244:	1e695603          	lhu	a2,486(s2) # 401e6 <iNode>
 248:	00050713          	mv	a4,a0
 24c:	00361793          	slli	a5,a2,0x3
 250:	00fb07b3          	add	a5,s6,a5
 254:	00a787b3          	add	a5,a5,a0
 258:	0007c583          	lbu	a1,0(a5)
 25c:	1eb99123          	sh	a1,482(s3)
 260:	fc9584e3          	beq	a1,s1,228 <dijkstra+0xe8>
 264:	00251793          	slli	a5,a0,0x2
 268:	00fa07b3          	add	a5,s4,a5
 26c:	0007d683          	lhu	a3,0(a5)
 270:	f8968ae3          	beq	a3,s1,204 <dijkstra+0xc4>
 274:	1e0ad783          	lhu	a5,480(s5)
 278:	00b787b3          	add	a5,a5,a1
 27c:	fad7d6e3          	bge	a5,a3,228 <dijkstra+0xe8>
 280:	f85ff06f          	j	204 <dijkstra+0xc4>
 284:	000407b7          	lui	a5,0x40
 288:	1ec7d783          	lhu	a5,492(a5) # 401ec <g_qCount>
 28c:	02078663          	beqz	a5,2b8 <dijkstra+0x178>
 290:	00040637          	lui	a2,0x40
 294:	1e860613          	addi	a2,a2,488 # 401e8 <iPrev>
 298:	1e0a8593          	addi	a1,s5,480
 29c:	1e690513          	addi	a0,s2,486
 2a0:	e51ff0ef          	jal	f0 <dequeue>
 2a4:	1e041223          	sh	zero,484(s0)
 2a8:	00000513          	li	a0,0
 2ac:	000409b7          	lui	s3,0x40
 2b0:	0ff00493          	li	s1,255
 2b4:	f91ff06f          	j	244 <dijkstra+0x104>
 2b8:	02812403          	lw	s0,40(sp)
 2bc:	02412483          	lw	s1,36(sp)
 2c0:	02012903          	lw	s2,32(sp)
 2c4:	01c12983          	lw	s3,28(sp)
 2c8:	01812a03          	lw	s4,24(sp)
 2cc:	01412a83          	lw	s5,20(sp)
 2d0:	01012b03          	lw	s6,16(sp)
 2d4:	000b8593          	mv	a1,s7
 2d8:	00040537          	lui	a0,0x40
 2dc:	00050513          	mv	a0,a0
 2e0:	d39ff0ef          	jal	18 <print_path>
 2e4:	00000513          	li	a0,0
 2e8:	02c12083          	lw	ra,44(sp)
 2ec:	00c12b83          	lw	s7,12(sp)
 2f0:	03010113          	addi	sp,sp,48
 2f4:	00008067          	ret

Disassembly of section .text.benchmark_main:

000002f8 <benchmark_main>:
 2f8:	fe010113          	addi	sp,sp,-32
 2fc:	00112e23          	sw	ra,28(sp)
 300:	00812c23          	sw	s0,24(sp)
 304:	00912a23          	sw	s1,20(sp)
 308:	01212823          	sw	s2,16(sp)
 30c:	01312623          	sw	s3,12(sp)
 310:	01412423          	sw	s4,8(sp)
 314:	01512223          	sw	s5,4(sp)
 318:	00040a37          	lui	s4,0x40
 31c:	1a0a0a13          	addi	s4,s4,416 # 401a0 <AdjMatrix>
 320:	00000913          	li	s2,0
 324:	00000a93          	li	s5,0
 328:	00800993          	li	s3,8
 32c:	0400006f          	j	36c <benchmark_main+0x74>
 330:	00048023          	sb	zero,0(s1)
 334:	00140413          	addi	s0,s0,1
 338:	01041413          	slli	s0,s0,0x10
 33c:	01045413          	srli	s0,s0,0x10
 340:	00148493          	addi	s1,s1,1
 344:	01340a63          	beq	s0,s3,358 <benchmark_main+0x60>
 348:	fe8914e3          	bne	s2,s0,330 <benchmark_main+0x38>
 34c:	0bc000ef          	jal	408 <getchar_uart>
 350:	00a48023          	sb	a0,0(s1)
 354:	fe1ff06f          	j	334 <benchmark_main+0x3c>
 358:	00190913          	addi	s2,s2,1
 35c:	01091913          	slli	s2,s2,0x10
 360:	01095913          	srli	s2,s2,0x10
 364:	008a0a13          	addi	s4,s4,8
 368:	01390863          	beq	s2,s3,378 <benchmark_main+0x80>
 36c:	000a0493          	mv	s1,s4
 370:	000a8413          	mv	s0,s5
 374:	fd5ff06f          	j	348 <benchmark_main+0x50>
 378:	000407b7          	lui	a5,0x40
 37c:	1e079623          	sh	zero,492(a5) # 401ec <g_qCount>
 380:	088000ef          	jal	408 <getchar_uart>
 384:	00050413          	mv	s0,a0
 388:	080000ef          	jal	408 <getchar_uart>
 38c:	01051793          	slli	a5,a0,0x10
 390:	0107d793          	srli	a5,a5,0x10
 394:	00040513          	mv	a0,s0
 398:	01041413          	slli	s0,s0,0x10
 39c:	01045413          	srli	s0,s0,0x10
 3a0:	00700713          	li	a4,7
 3a4:	00877463          	bgeu	a4,s0,3ac <benchmark_main+0xb4>
 3a8:	00700513          	li	a0,7
 3ac:	0087b593          	sltiu	a1,a5,8
 3b0:	40b005b3          	neg	a1,a1
 3b4:	00b7f5b3          	and	a1,a5,a1
 3b8:	01051513          	slli	a0,a0,0x10
 3bc:	01055513          	srli	a0,a0,0x10
 3c0:	d81ff0ef          	jal	140 <dijkstra>
 3c4:	00000513          	li	a0,0
 3c8:	01c12083          	lw	ra,28(sp)
 3cc:	01812403          	lw	s0,24(sp)
 3d0:	01412483          	lw	s1,20(sp)
 3d4:	01012903          	lw	s2,16(sp)
 3d8:	00c12983          	lw	s3,12(sp)
 3dc:	00812a03          	lw	s4,8(sp)
 3e0:	00412a83          	lw	s5,4(sp)
 3e4:	02010113          	addi	sp,sp,32
 3e8:	00008067          	ret

Disassembly of section .text.main:

000003ec <main>:
 3ec:	ff010113          	addi	sp,sp,-16
 3f0:	00112623          	sw	ra,12(sp)
 3f4:	f05ff0ef          	jal	2f8 <benchmark_main>
 3f8:	00000513          	li	a0,0
 3fc:	00c12083          	lw	ra,12(sp)
 400:	01010113          	addi	sp,sp,16
 404:	00008067          	ret

Disassembly of section .text.getchar_uart:

00000408 <getchar_uart>:
 408:	400007b7          	lui	a5,0x40000
 40c:	0007a503          	lw	a0,0(a5) # 40000000 <IO_BASE>
 410:	00008067          	ret

Disassembly of section .text.putchar_uart:

00000414 <putchar_uart>:
 414:	400007b7          	lui	a5,0x40000
 418:	00a7a223          	sw	a0,4(a5) # 40000004 <IO_BASE+0x4>
 41c:	00008067          	ret

