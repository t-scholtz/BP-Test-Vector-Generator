Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 84 05 	mov	#1412,	r13	;#0x0584
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 c6 04 	call	#1222		;#0x04c6

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 d8 04 	call	#1240		;#0x04d8

0000001e <.LVL1>:
  1e:	b0 12 b4 04 	call	#1204		;#0x04b4

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 72 04 	call	#1138		;#0x0472

0000002a <.L2>:
  2a:	ff 3f       	jmp	$+0      	;abs 0x2a

0000002c <__mspabi_func_epilog_7>:
  2c:	34 41       	pop	r4		;

0000002e <__mspabi_func_epilog_6>:
  2e:	35 41       	pop	r5		;

00000030 <__mspabi_func_epilog_5>:
  30:	36 41       	pop	r6		;

00000032 <__mspabi_func_epilog_4>:
  32:	37 41       	pop	r7		;

00000034 <__mspabi_func_epilog_3>:
  34:	38 41       	pop	r8		;

00000036 <__mspabi_func_epilog_2>:
  36:	39 41       	pop	r9		;

00000038 <__mspabi_func_epilog_1>:
  38:	3a 41       	pop	r10		;
  3a:	30 41       	ret			

0000003c <code>:
  3c:	0a 12       	push	r10		;
  3e:	09 12       	push	r9		;
  40:	08 12       	push	r8		;
  42:	07 12       	push	r7		;
  44:	06 12       	push	r6		;
  46:	05 12       	push	r5		;
  48:	04 12       	push	r4		;
  4a:	31 80 32 00 	sub	#50,	r1	;#0x0032
  4e:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
  52:	81 4d 1c 00 	mov	r13,	28(r1)	; 0x001c
  56:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
  5a:	a1 4c 2e 00 	mov	@r12,	46(r1)	; 0x002e
  5e:	91 4c 02 00 	mov	2(r12),	48(r1)	; 0x0030
  62:	30 00 
  64:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
  68:	91 4c 04 00 	mov	4(r12),	42(r1)	; 0x002a
  6c:	2a 00 
  6e:	91 4c 06 00 	mov	6(r12),	44(r1)	; 0x002c
  72:	2c 00 
  74:	81 43 26 00 	mov	#0,	38(r1)	;r3 As==00, 0x0026
  78:	81 43 28 00 	mov	#0,	40(r1)	;r3 As==00, 0x0028
  7c:	b1 40 b9 79 	mov	#31161,	32(r1)	;#0x79b9, 0x0020
  80:	20 00 
  82:	b1 40 37 9e 	mov	#-25033,34(r1)	;#0x9e37, 0x0022
  86:	22 00 
  88:	81 43 24 00 	mov	#0,	36(r1)	;r3 As==00, 0x0024
  8c:	a1 3c       	jmp	$+324    	;abs 0x1d0

0000008e <.L3>:
  8e:	91 51 20 00 	rla	32(r1)		;#0x00020
  92:	26 00 
  94:	91 61 22 00 	rlc	34(r1)		;#0x00022
  98:	28 00 
  9a:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
  9e:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
  a2:	b0 12 16 05 	call	#1302		;#0x0516
  a6:	0e 4c       	mov	r12,	r14	;
  a8:	0f 4d       	mov	r13,	r15	;
  aa:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
  ae:	1d 4c 02 00 	mov	2(r12),	r13	;
  b2:	2c 4c       	mov	@r12,	r12	;
  b4:	0a 4e       	mov	r14,	r10	;
  b6:	0a 5c       	add	r12,	r10	;
  b8:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
  bc:	0a 4f       	mov	r15,	r10	;
  be:	0a 6d       	addc	r13,	r10	;
  c0:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
  c4:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
  c8:	1c 51 26 00 	add	38(r1),	r12	;0x00026
  cc:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
  d0:	1a 41 2c 00 	mov	44(r1),	r10	;0x0002c
  d4:	1a 61 28 00 	addc	40(r1),	r10	;0x00028
  d8:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
  dc:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
  e0:	1c e1 14 00 	xor	20(r1),	r12	;0x00014
  e4:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
  e8:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
  ec:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
  f0:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
  f4:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
  f8:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
  fc:	b0 12 64 05 	call	#1380		;#0x0564
 100:	0e 4c       	mov	r12,	r14	;
 102:	0f 4d       	mov	r13,	r15	;
 104:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 108:	2c 52       	add	#4,	r12	;r2 As==10
 10a:	1d 4c 02 00 	mov	2(r12),	r13	;
 10e:	2c 4c       	mov	@r12,	r12	;
 110:	0a 4e       	mov	r14,	r10	;
 112:	0a 5c       	add	r12,	r10	;
 114:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
 118:	0a 4f       	mov	r15,	r10	;
 11a:	0a 6d       	addc	r13,	r10	;
 11c:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
 120:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
 124:	1c e1 0c 00 	xor	12(r1),	r12	;0x0000c
 128:	81 4c 08 00 	mov	r12,	8(r1)	;
 12c:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
 130:	1a e1 0e 00 	xor	14(r1),	r10	;0x0000e
 134:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
 138:	91 51 08 00 	rla	8(r1)		;
 13c:	2e 00 
 13e:	91 61 0a 00 	rlc	10(r1)		;#0x0000a
 142:	30 00 
 144:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
 148:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
 14c:	b0 12 16 05 	call	#1302		;#0x0516
 150:	0e 4c       	mov	r12,	r14	;
 152:	0f 4d       	mov	r13,	r15	;
 154:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 158:	3c 52       	add	#8,	r12	;r2 As==11
 15a:	1d 4c 02 00 	mov	2(r12),	r13	;
 15e:	2c 4c       	mov	@r12,	r12	;
 160:	0a 4e       	mov	r14,	r10	;
 162:	0a 5c       	add	r12,	r10	;
 164:	81 4a 04 00 	mov	r10,	4(r1)	;
 168:	0a 4f       	mov	r15,	r10	;
 16a:	0a 6d       	addc	r13,	r10	;
 16c:	81 4a 06 00 	mov	r10,	6(r1)	;
 170:	14 41 2e 00 	mov	46(r1),	r4	;0x0002e
 174:	14 51 26 00 	add	38(r1),	r4	;0x00026
 178:	15 41 30 00 	mov	48(r1),	r5	;0x00030
 17c:	15 61 28 00 	addc	40(r1),	r5	;0x00028
 180:	06 44       	mov	r4,	r6	;
 182:	16 e1 04 00 	xor	4(r1),	r6	;
 186:	07 45       	mov	r5,	r7	;
 188:	17 e1 06 00 	xor	6(r1),	r7	;
 18c:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
 190:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
 194:	b0 12 64 05 	call	#1380		;#0x0564
 198:	0e 4c       	mov	r12,	r14	;
 19a:	0f 4d       	mov	r13,	r15	;
 19c:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 1a0:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 1a4:	1d 4c 02 00 	mov	2(r12),	r13	;
 1a8:	2c 4c       	mov	@r12,	r12	;
 1aa:	08 4e       	mov	r14,	r8	;
 1ac:	08 5c       	add	r12,	r8	;
 1ae:	09 4f       	mov	r15,	r9	;
 1b0:	09 6d       	addc	r13,	r9	;
 1b2:	0c 46       	mov	r6,	r12	;
 1b4:	0c e8       	xor	r8,	r12	;
 1b6:	81 4c 00 00 	mov	r12,	0(r1)	;
 1ba:	0a 47       	mov	r7,	r10	;
 1bc:	0a e9       	xor	r9,	r10	;
 1be:	81 4a 02 00 	mov	r10,	2(r1)	;
 1c2:	a1 51 2a 00 	add	@r1,	42(r1)	; 0x002a
 1c6:	91 61 02 00 	rlc	2(r1)		;
 1ca:	2c 00 
 1cc:	91 53 24 00 	inc	36(r1)		;

000001d0 <.L2>:
 1d0:	7c 40 1f 00 	mov.b	#31,	r12	;#0x001f
 1d4:	1c 91 24 00 	cmp	36(r1),	r12	;0x00024
 1d8:	5a 37       	jge	$-330    	;abs 0x8e
 1da:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
 1de:	9c 41 2e 00 	mov	46(r1),	0(r12)	;0x0002e
 1e2:	00 00 
 1e4:	9c 41 30 00 	mov	48(r1),	2(r12)	;0x00030
 1e8:	02 00 
 1ea:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
 1ee:	2c 52       	add	#4,	r12	;r2 As==10
 1f0:	9c 41 2a 00 	mov	42(r1),	0(r12)	;0x0002a
 1f4:	00 00 
 1f6:	9c 41 2c 00 	mov	44(r1),	2(r12)	;0x0002c
 1fa:	02 00 
 1fc:	03 43       	nop			
 1fe:	31 50 32 00 	add	#50,	r1	;#0x0032
 202:	14 3f       	jmp	$-470    	;abs 0x2c

00000204 <decode>:
 204:	0a 12       	push	r10		;
 206:	09 12       	push	r9		;
 208:	08 12       	push	r8		;
 20a:	07 12       	push	r7		;
 20c:	06 12       	push	r6		;
 20e:	05 12       	push	r5		;
 210:	04 12       	push	r4		;
 212:	31 80 32 00 	sub	#50,	r1	;#0x0032
 216:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
 21a:	81 4d 1c 00 	mov	r13,	28(r1)	; 0x001c
 21e:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
 222:	a1 4c 2e 00 	mov	@r12,	46(r1)	; 0x002e
 226:	91 4c 02 00 	mov	2(r12),	48(r1)	; 0x0030
 22a:	30 00 
 22c:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
 230:	91 4c 04 00 	mov	4(r12),	42(r1)	; 0x002a
 234:	2a 00 
 236:	91 4c 06 00 	mov	6(r12),	44(r1)	; 0x002c
 23a:	2c 00 
 23c:	b1 40 20 37 	mov	#14112,	38(r1)	;#0x3720, 0x0026
 240:	26 00 
 242:	b1 40 ef c6 	mov	#-14609,40(r1)	;#0xc6ef, 0x0028
 246:	28 00 
 248:	b1 40 b9 79 	mov	#31161,	32(r1)	;#0x79b9, 0x0020
 24c:	20 00 
 24e:	b1 40 37 9e 	mov	#-25033,34(r1)	;#0x9e37, 0x0022
 252:	22 00 
 254:	81 43 24 00 	mov	#0,	36(r1)	;r3 As==00, 0x0024
 258:	a1 3c       	jmp	$+324    	;abs 0x39c

0000025a <.L6>:
 25a:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
 25e:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
 262:	b0 12 16 05 	call	#1302		;#0x0516
 266:	0e 4c       	mov	r12,	r14	;
 268:	0f 4d       	mov	r13,	r15	;
 26a:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 26e:	3c 52       	add	#8,	r12	;r2 As==11
 270:	1d 4c 02 00 	mov	2(r12),	r13	;
 274:	2c 4c       	mov	@r12,	r12	;
 276:	0a 4e       	mov	r14,	r10	;
 278:	0a 5c       	add	r12,	r10	;
 27a:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
 27e:	0a 4f       	mov	r15,	r10	;
 280:	0a 6d       	addc	r13,	r10	;
 282:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
 286:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
 28a:	1c 51 26 00 	add	38(r1),	r12	;0x00026
 28e:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
 292:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
 296:	1a 61 28 00 	addc	40(r1),	r10	;0x00028
 29a:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
 29e:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 2a2:	1c e1 14 00 	xor	20(r1),	r12	;0x00014
 2a6:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
 2aa:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
 2ae:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
 2b2:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
 2b6:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
 2ba:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
 2be:	b0 12 64 05 	call	#1380		;#0x0564
 2c2:	0e 4c       	mov	r12,	r14	;
 2c4:	0f 4d       	mov	r13,	r15	;
 2c6:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 2ca:	3c 50 0c 00 	add	#12,	r12	;#0x000c
 2ce:	1d 4c 02 00 	mov	2(r12),	r13	;
 2d2:	2c 4c       	mov	@r12,	r12	;
 2d4:	0a 4e       	mov	r14,	r10	;
 2d6:	0a 5c       	add	r12,	r10	;
 2d8:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
 2dc:	0a 4f       	mov	r15,	r10	;
 2de:	0a 6d       	addc	r13,	r10	;
 2e0:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
 2e4:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
 2e8:	1c e1 0c 00 	xor	12(r1),	r12	;0x0000c
 2ec:	81 4c 08 00 	mov	r12,	8(r1)	;
 2f0:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
 2f4:	1a e1 0e 00 	xor	14(r1),	r10	;0x0000e
 2f8:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
 2fc:	91 81 08 00 	sub	8(r1),	42(r1)	; 0x002a
 300:	2a 00 
 302:	91 71 0a 00 	subc	10(r1),	44(r1)	;0x0000a, 0x002c
 306:	2c 00 
 308:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
 30c:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
 310:	b0 12 16 05 	call	#1302		;#0x0516
 314:	0e 4c       	mov	r12,	r14	;
 316:	0f 4d       	mov	r13,	r15	;
 318:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 31c:	1d 4c 02 00 	mov	2(r12),	r13	;
 320:	2c 4c       	mov	@r12,	r12	;
 322:	0a 4e       	mov	r14,	r10	;
 324:	0a 5c       	add	r12,	r10	;
 326:	81 4a 04 00 	mov	r10,	4(r1)	;
 32a:	0a 4f       	mov	r15,	r10	;
 32c:	0a 6d       	addc	r13,	r10	;
 32e:	81 4a 06 00 	mov	r10,	6(r1)	;
 332:	14 41 2a 00 	mov	42(r1),	r4	;0x0002a
 336:	14 51 26 00 	add	38(r1),	r4	;0x00026
 33a:	15 41 2c 00 	mov	44(r1),	r5	;0x0002c
 33e:	15 61 28 00 	addc	40(r1),	r5	;0x00028
 342:	06 44       	mov	r4,	r6	;
 344:	16 e1 04 00 	xor	4(r1),	r6	;
 348:	07 45       	mov	r5,	r7	;
 34a:	17 e1 06 00 	xor	6(r1),	r7	;
 34e:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
 352:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
 356:	b0 12 64 05 	call	#1380		;#0x0564
 35a:	0e 4c       	mov	r12,	r14	;
 35c:	0f 4d       	mov	r13,	r15	;
 35e:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 362:	2c 52       	add	#4,	r12	;r2 As==10
 364:	1d 4c 02 00 	mov	2(r12),	r13	;
 368:	2c 4c       	mov	@r12,	r12	;
 36a:	08 4e       	mov	r14,	r8	;
 36c:	08 5c       	add	r12,	r8	;
 36e:	09 4f       	mov	r15,	r9	;
 370:	09 6d       	addc	r13,	r9	;
 372:	0c 46       	mov	r6,	r12	;
 374:	0c e8       	xor	r8,	r12	;
 376:	81 4c 00 00 	mov	r12,	0(r1)	;
 37a:	0a 47       	mov	r7,	r10	;
 37c:	0a e9       	xor	r9,	r10	;
 37e:	81 4a 02 00 	mov	r10,	2(r1)	;
 382:	a1 81 2e 00 	sub	@r1,	46(r1)	; 0x002e
 386:	91 71 02 00 	subc	2(r1),	48(r1)	; 0x0030
 38a:	30 00 
 38c:	91 81 20 00 	sub	32(r1),	38(r1)	;0x00020, 0x0026
 390:	26 00 
 392:	91 71 22 00 	subc	34(r1),	40(r1)	;0x00022, 0x0028
 396:	28 00 
 398:	91 53 24 00 	inc	36(r1)		;

0000039c <.L5>:
 39c:	7c 40 1f 00 	mov.b	#31,	r12	;#0x001f
 3a0:	1c 91 24 00 	cmp	36(r1),	r12	;0x00024
 3a4:	5a 37       	jge	$-330    	;abs 0x25a
 3a6:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
 3aa:	9c 41 2e 00 	mov	46(r1),	0(r12)	;0x0002e
 3ae:	00 00 
 3b0:	9c 41 30 00 	mov	48(r1),	2(r12)	;0x00030
 3b4:	02 00 
 3b6:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
 3ba:	2c 52       	add	#4,	r12	;r2 As==10
 3bc:	9c 41 2a 00 	mov	42(r1),	0(r12)	;0x0002a
 3c0:	00 00 
 3c2:	9c 41 2c 00 	mov	44(r1),	2(r12)	;0x0002c
 3c6:	02 00 
 3c8:	03 43       	nop			
 3ca:	31 50 32 00 	add	#50,	r1	;#0x0032
 3ce:	2e 3e       	jmp	$-930    	;abs 0x2c

000003d0 <benchmark_main>:
 3d0:	31 80 1c 00 	sub	#28,	r1	;#0x001c
 3d4:	b1 40 7b 00 	mov	#123,	8(r1)	;#0x007b
 3d8:	08 00 
 3da:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
 3de:	b1 40 c8 01 	mov	#456,	12(r1)	;#0x01c8, 0x000c
 3e2:	0c 00 
 3e4:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
 3e8:	b1 40 15 03 	mov	#789,	16(r1)	;#0x0315, 0x0010
 3ec:	10 00 
 3ee:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
 3f2:	b1 40 f3 03 	mov	#1011,	20(r1)	;#0x03f3, 0x0014
 3f6:	14 00 
 3f8:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
 3fc:	a1 43 18 00 	mov	#2,	24(r1)	;r3 As==10, 0x0018
 400:	81 43 1a 00 	mov	#0,	26(r1)	;r3 As==00, 0x001a
 404:	2e 3c       	jmp	$+94     	;abs 0x462

00000406 <.L9>:
 406:	b0 12 7a 04 	call	#1146		;#0x047a
 40a:	81 4c 00 00 	mov	r12,	0(r1)	;
 40e:	81 4d 02 00 	mov	r13,	2(r1)	;
 412:	b0 12 7a 04 	call	#1146		;#0x047a
 416:	81 4c 04 00 	mov	r12,	4(r1)	;
 41a:	81 4d 06 00 	mov	r13,	6(r1)	;
 41e:	0d 41       	mov	r1,	r13	;
 420:	3d 52       	add	#8,	r13	;r2 As==11
 422:	0c 41       	mov	r1,	r12	;
 424:	b0 12 3c 00 	call	#60		;#0x003c
 428:	2c 41       	mov	@r1,	r12	;
 42a:	1d 41 02 00 	mov	2(r1),	r13	;
 42e:	b0 12 96 04 	call	#1174		;#0x0496
 432:	1c 41 04 00 	mov	4(r1),	r12	;
 436:	1d 41 06 00 	mov	6(r1),	r13	;
 43a:	b0 12 96 04 	call	#1174		;#0x0496
 43e:	0d 41       	mov	r1,	r13	;
 440:	3d 52       	add	#8,	r13	;r2 As==11
 442:	0c 41       	mov	r1,	r12	;
 444:	b0 12 04 02 	call	#516		;#0x0204
 448:	2c 41       	mov	@r1,	r12	;
 44a:	1d 41 02 00 	mov	2(r1),	r13	;
 44e:	b0 12 96 04 	call	#1174		;#0x0496
 452:	1c 41 04 00 	mov	4(r1),	r12	;
 456:	1d 41 06 00 	mov	6(r1),	r13	;
 45a:	b0 12 96 04 	call	#1174		;#0x0496
 45e:	91 53 1a 00 	inc	26(r1)		;

00000462 <.L8>:
 462:	91 91 18 00 	cmp	24(r1),	26(r1)	;0x00018, 0x001a
 466:	1a 00 
 468:	ce 3b       	jl	$-98     	;abs 0x406
 46a:	03 43       	nop			
 46c:	31 50 1c 00 	add	#28,	r1	;#0x001c
 470:	30 41       	ret			

00000472 <main>:
 472:	b0 12 d0 03 	call	#976		;#0x03d0
 476:	4c 43       	clr.b	r12		;
 478:	30 41       	ret			

0000047a <getchar_uart>:
 47a:	21 82       	sub	#4,	r1	;r2 As==10
 47c:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
 480:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
 484:	81 4c 00 00 	mov	r12,	0(r1)	;
 488:	81 4d 02 00 	mov	r13,	2(r1)	;
 48c:	2c 41       	mov	@r1,	r12	;
 48e:	1d 41 02 00 	mov	2(r1),	r13	;
 492:	21 52       	add	#4,	r1	;r2 As==10
 494:	30 41       	ret			

00000496 <putchar_uart>:
 496:	21 82       	sub	#4,	r1	;r2 As==10
 498:	81 4c 00 00 	mov	r12,	0(r1)	;
 49c:	81 4d 02 00 	mov	r13,	2(r1)	;
 4a0:	2c 41       	mov	@r1,	r12	;
 4a2:	1d 41 02 00 	mov	2(r1),	r13	;
 4a6:	82 4c 06 00 	mov	r12,	&0x0006	;
 4aa:	82 4d 08 00 	mov	r13,	&0x0008	;
 4ae:	03 43       	nop			
 4b0:	21 52       	add	#4,	r1	;r2 As==10
 4b2:	30 41       	ret			

000004b4 <__libc_init_array>:
 4b4:	3c 40 00 00 	mov	#0,	r12	;

000004b8 <.L2>:
 4b8:	3c 90 00 00 	cmp	#0,	r12	;
 4bc:	01 20       	jnz	$+4      	;abs 0x4c0

000004be <.Loc.49.1>:
 4be:	30 41       	ret			

000004c0 <.L3>:
 4c0:	3d 4c       	mov	@r12+,	r13	;

000004c2 <.LVL3>:
 4c2:	8d 12       	call	r13		;

000004c4 <.LVL4>:
 4c4:	f9 3f       	jmp	$-12     	;abs 0x4b8

000004c6 <memcpy>:
 4c6:	0f 4c       	mov	r12,	r15	;

000004c8 <L0^A>:
 4c8:	0e 5d       	add	r13,	r14	;

000004ca <.L2>:
 4ca:	0d 9e       	cmp	r14,	r13	;
 4cc:	01 20       	jnz	$+4      	;abs 0x4d0

000004ce <.Loc.149.1>:
 4ce:	30 41       	ret			

000004d0 <.L3>:
 4d0:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000004d4 <.LVL4>:
 4d4:	1f 53       	inc	r15		;
 4d6:	f9 3f       	jmp	$-12     	;abs 0x4ca

000004d8 <memset>:
 4d8:	0e 5c       	add	r12,	r14	;

000004da <L0^A>:
 4da:	0f 4c       	mov	r12,	r15	;

000004dc <.L2>:
 4dc:	0f 9e       	cmp	r14,	r15	;
 4de:	01 20       	jnz	$+4      	;abs 0x4e2

000004e0 <.Loc.111.1>:
 4e0:	30 41       	ret			

000004e2 <.L3>:
 4e2:	1f 53       	inc	r15		;

000004e4 <.LVL4>:
 4e4:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 4e8:	f9 3f       	jmp	$-12     	;abs 0x4dc

000004ea <__mspabi_slll_15>:
 4ea:	0c 5c       	rla	r12		;

000004ec <L0^A>:
 4ec:	0d 6d       	rlc	r13		;

000004ee <__mspabi_slll_14>:
 4ee:	0c 5c       	rla	r12		;
 4f0:	0d 6d       	rlc	r13		;

000004f2 <__mspabi_slll_13>:
 4f2:	0c 5c       	rla	r12		;
 4f4:	0d 6d       	rlc	r13		;

000004f6 <__mspabi_slll_12>:
 4f6:	0c 5c       	rla	r12		;
 4f8:	0d 6d       	rlc	r13		;

000004fa <__mspabi_slll_11>:
 4fa:	0c 5c       	rla	r12		;
 4fc:	0d 6d       	rlc	r13		;

000004fe <__mspabi_slll_10>:
 4fe:	0c 5c       	rla	r12		;
 500:	0d 6d       	rlc	r13		;

00000502 <__mspabi_slll_9>:
 502:	0c 5c       	rla	r12		;
 504:	0d 6d       	rlc	r13		;

00000506 <__mspabi_slll_8>:
 506:	0c 5c       	rla	r12		;
 508:	0d 6d       	rlc	r13		;

0000050a <__mspabi_slll_7>:
 50a:	0c 5c       	rla	r12		;
 50c:	0d 6d       	rlc	r13		;

0000050e <__mspabi_slll_6>:
 50e:	0c 5c       	rla	r12		;
 510:	0d 6d       	rlc	r13		;

00000512 <__mspabi_slll_5>:
 512:	0c 5c       	rla	r12		;
 514:	0d 6d       	rlc	r13		;

00000516 <__mspabi_slll_4>:
 516:	0c 5c       	rla	r12		;
 518:	0d 6d       	rlc	r13		;

0000051a <__mspabi_slll_3>:
 51a:	0c 5c       	rla	r12		;
 51c:	0d 6d       	rlc	r13		;

0000051e <__mspabi_slll_2>:
 51e:	0c 5c       	rla	r12		;
 520:	0d 6d       	rlc	r13		;

00000522 <__mspabi_slll_1>:
 522:	0c 5c       	rla	r12		;
 524:	0d 6d       	rlc	r13		;
 526:	30 41       	ret			

00000528 <__mspabi_srll_15>:
 528:	12 c3       	clrc			
 52a:	0d 10       	rrc	r13		;
 52c:	0c 10       	rrc	r12		;

0000052e <__mspabi_srll_14>:
 52e:	12 c3       	clrc			
 530:	0d 10       	rrc	r13		;
 532:	0c 10       	rrc	r12		;

00000534 <__mspabi_srll_13>:
 534:	12 c3       	clrc			
 536:	0d 10       	rrc	r13		;
 538:	0c 10       	rrc	r12		;

0000053a <__mspabi_srll_12>:
 53a:	12 c3       	clrc			
 53c:	0d 10       	rrc	r13		;
 53e:	0c 10       	rrc	r12		;

00000540 <__mspabi_srll_11>:
 540:	12 c3       	clrc			
 542:	0d 10       	rrc	r13		;
 544:	0c 10       	rrc	r12		;

00000546 <__mspabi_srll_10>:
 546:	12 c3       	clrc			
 548:	0d 10       	rrc	r13		;
 54a:	0c 10       	rrc	r12		;

0000054c <__mspabi_srll_9>:
 54c:	12 c3       	clrc			
 54e:	0d 10       	rrc	r13		;
 550:	0c 10       	rrc	r12		;

00000552 <__mspabi_srll_8>:
 552:	12 c3       	clrc			
 554:	0d 10       	rrc	r13		;
 556:	0c 10       	rrc	r12		;

00000558 <__mspabi_srll_7>:
 558:	12 c3       	clrc			
 55a:	0d 10       	rrc	r13		;
 55c:	0c 10       	rrc	r12		;

0000055e <__mspabi_srll_6>:
 55e:	12 c3       	clrc			
 560:	0d 10       	rrc	r13		;
 562:	0c 10       	rrc	r12		;

00000564 <__mspabi_srll_5>:
 564:	12 c3       	clrc			
 566:	0d 10       	rrc	r13		;
 568:	0c 10       	rrc	r12		;

0000056a <__mspabi_srll_4>:
 56a:	12 c3       	clrc			
 56c:	0d 10       	rrc	r13		;
 56e:	0c 10       	rrc	r12		;

00000570 <__mspabi_srll_3>:
 570:	12 c3       	clrc			
 572:	0d 10       	rrc	r13		;
 574:	0c 10       	rrc	r12		;

00000576 <__mspabi_srll_2>:
 576:	12 c3       	clrc			
 578:	0d 10       	rrc	r13		;
 57a:	0c 10       	rrc	r12		;

0000057c <__mspabi_srll_1>:
 57c:	12 c3       	clrc			
 57e:	0d 10       	rrc	r13		;
 580:	0c 10       	rrc	r12		;
 582:	30 41       	ret			

Disassembly of section .stack:

00008000 <__stack_start>:
	...

