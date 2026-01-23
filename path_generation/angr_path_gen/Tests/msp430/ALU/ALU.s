Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 84 05 	mov	#1412,	r13	;#0x0584
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 2a 03 	call	#810		;#0x032a

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 3c 03 	call	#828		;#0x033c

0000001e <.LVL1>:
  1e:	b0 12 18 03 	call	#792		;#0x0318

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 d6 02 	call	#726		;#0x02d6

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

0000003c <benchmark_main>:
  3c:	09 12       	push	r9		;
  3e:	08 12       	push	r8		;
  40:	07 12       	push	r7		;
  42:	06 12       	push	r6		;
  44:	05 12       	push	r5		;
  46:	04 12       	push	r4		;
  48:	31 80 24 00 	sub	#36,	r1	;#0x0024
  4c:	b0 12 de 02 	call	#734		;#0x02de
  50:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
  54:	81 4d 22 00 	mov	r13,	34(r1)	; 0x0022
  58:	b0 12 de 02 	call	#734		;#0x02de
  5c:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
  60:	81 4d 1e 00 	mov	r13,	30(r1)	; 0x001e
  64:	18 41 20 00 	mov	32(r1),	r8	;0x00020
  68:	18 51 1c 00 	add	28(r1),	r8	;0x0001c
  6c:	19 41 22 00 	mov	34(r1),	r9	;0x00022
  70:	19 61 1e 00 	addc	30(r1),	r9	;0x0001e
  74:	0c 48       	mov	r8,	r12	;
  76:	0d 49       	mov	r9,	r13	;
  78:	b0 12 fa 02 	call	#762		;#0x02fa
  7c:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  80:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  84:	1c 81 1c 00 	sub	28(r1),	r12	;0x0001c
  88:	1d 71 1e 00 	subc	30(r1),	r13	;0x0001e
  8c:	b0 12 fa 02 	call	#762		;#0x02fa
  90:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
  94:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
  98:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  9c:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  a0:	b0 12 ca 04 	call	#1226		;#0x04ca
  a4:	b0 12 fa 02 	call	#762		;#0x02fa
  a8:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
  ac:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
  b0:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  b4:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  b8:	b0 12 d4 03 	call	#980		;#0x03d4
  bc:	b0 12 fa 02 	call	#762		;#0x02fa
  c0:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  c4:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  c8:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
  cc:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
  d0:	b0 12 1e 04 	call	#1054		;#0x041e
  d4:	b0 12 fa 02 	call	#762		;#0x02fa
  d8:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  dc:	1c f1 1c 00 	and	28(r1),	r12	;0x0001c
  e0:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
  e4:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
  e8:	1e f1 1e 00 	and	30(r1),	r14	;0x0001e
  ec:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016
  f0:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
  f4:	1d 41 16 00 	mov	22(r1),	r13	;0x00016
  f8:	b0 12 fa 02 	call	#762		;#0x02fa
  fc:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 100:	1c d1 1c 00 	bis	28(r1),	r12	;0x0001c
 104:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
 108:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
 10c:	1e d1 1e 00 	bis	30(r1),	r14	;0x0001e
 110:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
 114:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
 118:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
 11c:	b0 12 fa 02 	call	#762		;#0x02fa
 120:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 124:	1c e1 1c 00 	xor	28(r1),	r12	;0x0001c
 128:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
 12c:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
 130:	1e e1 1e 00 	xor	30(r1),	r14	;0x0001e
 134:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
 138:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
 13c:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
 140:	b0 12 fa 02 	call	#762		;#0x02fa
 144:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 148:	3c e3       	inv	r12		;
 14a:	81 4c 08 00 	mov	r12,	8(r1)	;
 14e:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
 152:	3e e3       	inv	r14		;
 154:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
 158:	1c 41 08 00 	mov	8(r1),	r12	;
 15c:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
 160:	b0 12 fa 02 	call	#762		;#0x02fa
 164:	14 41 1c 00 	mov	28(r1),	r4	;0x0001c
 168:	34 e3       	inv	r4		;
 16a:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
 16e:	35 e3       	inv	r5		;
 170:	0c 44       	mov	r4,	r12	;
 172:	0d 45       	mov	r5,	r13	;
 174:	b0 12 fa 02 	call	#762		;#0x02fa
 178:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 17c:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
 180:	06 4c       	mov	r12,	r6	;
 182:	06 5c       	add	r12,	r6	;
 184:	07 4d       	mov	r13,	r7	;
 186:	07 6d       	addc	r13,	r7	;
 188:	0c 46       	mov	r6,	r12	;
 18a:	0c 56       	add	r6,	r12	;
 18c:	81 4c 04 00 	mov	r12,	4(r1)	;
 190:	0e 47       	mov	r7,	r14	;
 192:	0e 67       	addc	r7,	r14	;
 194:	81 4e 06 00 	mov	r14,	6(r1)	;
 198:	1c 41 04 00 	mov	4(r1),	r12	;
 19c:	1d 41 06 00 	mov	6(r1),	r13	;
 1a0:	b0 12 fa 02 	call	#762		;#0x02fa
 1a4:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 1a8:	1d 41 1e 00 	mov	30(r1),	r13	;0x0001e
 1ac:	0d 11       	rra	r13		;
 1ae:	0c 10       	rrc	r12		;
 1b0:	0d 11       	rra	r13		;
 1b2:	0c 10       	rrc	r12		;
 1b4:	b0 12 fa 02 	call	#762		;#0x02fa
 1b8:	4c 43       	clr.b	r12		;
 1ba:	4d 43       	clr.b	r13		;
 1bc:	1c 81 20 00 	sub	32(r1),	r12	;0x00020
 1c0:	1d 71 22 00 	subc	34(r1),	r13	;0x00022
 1c4:	b0 12 fa 02 	call	#762		;#0x02fa
 1c8:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 1cc:	1d 41 1e 00 	mov	30(r1),	r13	;0x0001e
 1d0:	b0 12 fa 02 	call	#762		;#0x02fa
 1d4:	91 41 20 00 	mov	32(r1),	24(r1)	;0x00020, 0x0018
 1d8:	18 00 
 1da:	91 41 22 00 	mov	34(r1),	26(r1)	;0x00022, 0x001a
 1de:	1a 00 
 1e0:	91 51 1c 00 	rla	28(r1)		;#0x0001c
 1e4:	18 00 
 1e6:	91 61 1e 00 	rlc	30(r1)		;#0x0001e
 1ea:	1a 00 
 1ec:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 1f0:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
 1f4:	b0 12 fa 02 	call	#762		;#0x02fa
 1f8:	b1 53 18 00 	add	#-1,	24(r1)	;r3 As==11, 0x0018
 1fc:	b1 63 1a 00 	addc	#-1,	26(r1)	;r3 As==11, 0x001a
 200:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 204:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
 208:	b0 12 fa 02 	call	#762		;#0x02fa
 20c:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 210:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
 214:	0e 4c       	mov	r12,	r14	;
 216:	0e 5c       	add	r12,	r14	;
 218:	81 4e 00 00 	mov	r14,	0(r1)	;
 21c:	0e 4d       	mov	r13,	r14	;
 21e:	0e 6d       	addc	r13,	r14	;
 220:	81 4e 02 00 	mov	r14,	2(r1)	;
 224:	a1 41 18 00 	mov	@r1,	24(r1)	; 0x0018
 228:	91 41 02 00 	mov	2(r1),	26(r1)	; 0x001a
 22c:	1a 00 
 22e:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 232:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
 236:	b0 12 fa 02 	call	#762		;#0x02fa
 23a:	11 11 1a 00 	rra	26(r1)		;0001a
 23e:	11 10 18 00 	rrc	24(r1)		;00018
 242:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 246:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
 24a:	b0 12 fa 02 	call	#762		;#0x02fa
 24e:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 252:	1c d1 22 00 	bis	34(r1),	r12	;0x00022
 256:	0c 93       	cmp	#0,	r12	;r3 As==00
 258:	08 24       	jz	$+18     	;abs 0x26a
 25a:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 25e:	1c d1 1e 00 	bis	30(r1),	r12	;0x0001e
 262:	0c 93       	cmp	#0,	r12	;r3 As==00
 264:	02 24       	jz	$+6      	;abs 0x26a
 266:	5c 43       	mov.b	#1,	r12	;r3 As==01
 268:	01 3c       	jmp	$+4      	;abs 0x26c

0000026a <.L2>:
 26a:	4c 43       	clr.b	r12		;

0000026c <.L5>:
 26c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
 270:	0d 7d       	subc	r13,	r13	;
 272:	3d e3       	inv	r13		;
 274:	b0 12 fa 02 	call	#762		;#0x02fa
 278:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 27c:	1c d1 22 00 	bis	34(r1),	r12	;0x00022
 280:	0c 93       	cmp	#0,	r12	;r3 As==00
 282:	06 20       	jnz	$+14     	;abs 0x290
 284:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 288:	1c d1 1e 00 	bis	30(r1),	r12	;0x0001e
 28c:	0c 93       	cmp	#0,	r12	;r3 As==00
 28e:	02 24       	jz	$+6      	;abs 0x294

00000290 <.L6>:
 290:	5c 43       	mov.b	#1,	r12	;r3 As==01
 292:	01 3c       	jmp	$+4      	;abs 0x296

00000294 <.L7>:
 294:	4c 43       	clr.b	r12		;

00000296 <.L9>:
 296:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
 29a:	0d 7d       	subc	r13,	r13	;
 29c:	3d e3       	inv	r13		;
 29e:	b0 12 fa 02 	call	#762		;#0x02fa
 2a2:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 2a6:	1c d1 22 00 	bis	34(r1),	r12	;0x00022
 2aa:	0d 43       	clr	r13		;
 2ac:	0d 8c       	sub	r12,	r13	;
 2ae:	0c dd       	bis	r13,	r12	;
 2b0:	3c e3       	inv	r12		;
 2b2:	b0 12 8c 04 	call	#1164		;#0x048c
 2b6:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
 2ba:	0d 43       	clr	r13		;
 2bc:	b0 12 fa 02 	call	#762		;#0x02fa
 2c0:	4c 43       	clr.b	r12		;
 2c2:	4d 43       	clr.b	r13		;
 2c4:	31 50 24 00 	add	#36,	r1	;#0x0024
 2c8:	34 41       	pop	r4		;
 2ca:	35 41       	pop	r5		;
 2cc:	36 41       	pop	r6		;
 2ce:	37 41       	pop	r7		;
 2d0:	38 41       	pop	r8		;
 2d2:	39 41       	pop	r9		;
 2d4:	30 41       	ret			

000002d6 <main>:
 2d6:	b0 12 3c 00 	call	#60		;#0x003c
 2da:	4c 43       	clr.b	r12		;
 2dc:	30 41       	ret			

000002de <getchar_uart>:
 2de:	21 82       	sub	#4,	r1	;r2 As==10
 2e0:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
 2e4:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
 2e8:	81 4c 00 00 	mov	r12,	0(r1)	;
 2ec:	81 4d 02 00 	mov	r13,	2(r1)	;
 2f0:	2c 41       	mov	@r1,	r12	;
 2f2:	1d 41 02 00 	mov	2(r1),	r13	;
 2f6:	21 52       	add	#4,	r1	;r2 As==10
 2f8:	30 41       	ret			

000002fa <putchar_uart>:
 2fa:	21 82       	sub	#4,	r1	;r2 As==10
 2fc:	81 4c 00 00 	mov	r12,	0(r1)	;
 300:	81 4d 02 00 	mov	r13,	2(r1)	;
 304:	2c 41       	mov	@r1,	r12	;
 306:	1d 41 02 00 	mov	2(r1),	r13	;
 30a:	82 4c 06 00 	mov	r12,	&0x0006	;
 30e:	82 4d 08 00 	mov	r13,	&0x0008	;
 312:	03 43       	nop			
 314:	21 52       	add	#4,	r1	;r2 As==10
 316:	30 41       	ret			

00000318 <__libc_init_array>:
 318:	3c 40 00 00 	mov	#0,	r12	;

0000031c <.L2>:
 31c:	3c 90 00 00 	cmp	#0,	r12	;
 320:	01 20       	jnz	$+4      	;abs 0x324

00000322 <.Loc.49.1>:
 322:	30 41       	ret			

00000324 <.L3>:
 324:	3d 4c       	mov	@r12+,	r13	;

00000326 <.LVL3>:
 326:	8d 12       	call	r13		;

00000328 <.LVL4>:
 328:	f9 3f       	jmp	$-12     	;abs 0x31c

0000032a <memcpy>:
 32a:	0f 4c       	mov	r12,	r15	;

0000032c <L0^A>:
 32c:	0e 5d       	add	r13,	r14	;

0000032e <.L2>:
 32e:	0d 9e       	cmp	r14,	r13	;
 330:	01 20       	jnz	$+4      	;abs 0x334

00000332 <.Loc.149.1>:
 332:	30 41       	ret			

00000334 <.L3>:
 334:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00000338 <.LVL4>:
 338:	1f 53       	inc	r15		;
 33a:	f9 3f       	jmp	$-12     	;abs 0x32e

0000033c <memset>:
 33c:	0e 5c       	add	r12,	r14	;

0000033e <L0^A>:
 33e:	0f 4c       	mov	r12,	r15	;

00000340 <.L2>:
 340:	0f 9e       	cmp	r14,	r15	;
 342:	01 20       	jnz	$+4      	;abs 0x346

00000344 <.Loc.111.1>:
 344:	30 41       	ret			

00000346 <.L3>:
 346:	1f 53       	inc	r15		;

00000348 <.LVL4>:
 348:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 34c:	f9 3f       	jmp	$-12     	;abs 0x340

0000034e <udivmodsi4>:
 34e:	0a 12       	push	r10		;

00000350 <L0^A>:
 350:	09 12       	push	r9		;

00000352 <.LCFI1>:
 352:	08 12       	push	r8		;

00000354 <.LCFI2>:
 354:	07 12       	push	r7		;

00000356 <.LCFI3>:
 356:	06 12       	push	r6		;

00000358 <.LCFI4>:
 358:	0a 4c       	mov	r12,	r10	;
 35a:	0b 4d       	mov	r13,	r11	;

0000035c <.LVL1>:
 35c:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00000360 <.LVL2>:
 360:	58 43       	mov.b	#1,	r8	;r3 As==01
 362:	49 43       	clr.b	r9		;

00000364 <.L2>:
 364:	0f 9b       	cmp	r11,	r15	;
 366:	04 28       	jnc	$+10     	;abs 0x370
 368:	0b 9f       	cmp	r15,	r11	;
 36a:	07 20       	jnz	$+16     	;abs 0x37a
 36c:	0e 9a       	cmp	r10,	r14	;
 36e:	05 2c       	jc	$+12     	;abs 0x37a

00000370 <.L15>:
 370:	3c 53       	add	#-1,	r12	;r3 As==11

00000372 <.Loc.38.1>:
 372:	0c 93       	cmp	#0,	r12	;r3 As==00
 374:	2c 24       	jz	$+90     	;abs 0x3ce

00000376 <.Loc.38.1>:
 376:	0f 93       	cmp	#0,	r15	;r3 As==00
 378:	0c 34       	jge	$+26     	;abs 0x392

0000037a <.L13>:
 37a:	4c 43       	clr.b	r12		;
 37c:	4d 43       	clr.b	r13		;

0000037e <.L8>:
 37e:	07 48       	mov	r8,	r7	;
 380:	07 d9       	bis	r9,	r7	;
 382:	07 93       	cmp	#0,	r7	;r3 As==00
 384:	13 20       	jnz	$+40     	;abs 0x3ac

00000386 <.L5>:
 386:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
 38a:	02 24       	jz	$+6      	;abs 0x390
 38c:	0c 4a       	mov	r10,	r12	;
 38e:	0d 4b       	mov	r11,	r13	;

00000390 <.L1>:
 390:	4f 3e       	jmp	$-864    	;abs 0x30

00000392 <.L6>:
 392:	06 4e       	mov	r14,	r6	;
 394:	07 4f       	mov	r15,	r7	;
 396:	06 5e       	add	r14,	r6	;
 398:	07 6f       	addc	r15,	r7	;
 39a:	0e 46       	mov	r6,	r14	;

0000039c <.LVL7>:
 39c:	0f 47       	mov	r7,	r15	;

0000039e <.LVL8>:
 39e:	06 48       	mov	r8,	r6	;
 3a0:	07 49       	mov	r9,	r7	;
 3a2:	06 58       	add	r8,	r6	;
 3a4:	07 69       	addc	r9,	r7	;
 3a6:	08 46       	mov	r6,	r8	;

000003a8 <.LVL9>:
 3a8:	09 47       	mov	r7,	r9	;

000003aa <.LVL10>:
 3aa:	dc 3f       	jmp	$-70     	;abs 0x364

000003ac <.L11>:
 3ac:	0b 9f       	cmp	r15,	r11	;
 3ae:	08 28       	jnc	$+18     	;abs 0x3c0
 3b0:	0f 9b       	cmp	r11,	r15	;
 3b2:	02 20       	jnz	$+6      	;abs 0x3b8
 3b4:	0a 9e       	cmp	r14,	r10	;
 3b6:	04 28       	jnc	$+10     	;abs 0x3c0

000003b8 <.L16>:
 3b8:	0a 8e       	sub	r14,	r10	;
 3ba:	0b 7f       	subc	r15,	r11	;

000003bc <.Loc.48.1>:
 3bc:	0c d8       	bis	r8,	r12	;

000003be <.LVL13>:
 3be:	0d d9       	bis	r9,	r13	;

000003c0 <.L9>:
 3c0:	12 c3       	clrc			
 3c2:	09 10       	rrc	r9		;
 3c4:	08 10       	rrc	r8		;

000003c6 <.Loc.51.1>:
 3c6:	12 c3       	clrc			
 3c8:	0f 10       	rrc	r15		;
 3ca:	0e 10       	rrc	r14		;
 3cc:	d8 3f       	jmp	$-78     	;abs 0x37e

000003ce <.L14>:
 3ce:	4c 43       	clr.b	r12		;
 3d0:	4d 43       	clr.b	r13		;
 3d2:	d9 3f       	jmp	$-76     	;abs 0x386

000003d4 <__mspabi_divli>:
 3d4:	0a 12       	push	r10		;

000003d6 <.LCFI6>:
 3d6:	09 12       	push	r9		;

000003d8 <.LCFI7>:
 3d8:	08 12       	push	r8		;

000003da <.LCFI8>:
 3da:	21 83       	decd	r1		;

000003dc <L0^A>:
 3dc:	4a 43       	clr.b	r10		;

000003de <.Loc.64.1>:
 3de:	0d 93       	cmp	#0,	r13	;r3 As==00
 3e0:	07 34       	jge	$+16     	;abs 0x3f0

000003e2 <.Loc.66.1>:
 3e2:	48 43       	clr.b	r8		;
 3e4:	49 43       	clr.b	r9		;
 3e6:	08 8c       	sub	r12,	r8	;
 3e8:	09 7d       	subc	r13,	r9	;
 3ea:	0c 48       	mov	r8,	r12	;

000003ec <.LVL20>:
 3ec:	0d 49       	mov	r9,	r13	;

000003ee <.LVL21>:
 3ee:	5a 43       	mov.b	#1,	r10	;r3 As==01

000003f0 <.L21>:
 3f0:	0f 93       	cmp	#0,	r15	;r3 As==00
 3f2:	07 34       	jge	$+16     	;abs 0x402

000003f4 <.Loc.72.1>:
 3f4:	48 43       	clr.b	r8		;
 3f6:	49 43       	clr.b	r9		;
 3f8:	08 8e       	sub	r14,	r8	;
 3fa:	09 7f       	subc	r15,	r9	;
 3fc:	0e 48       	mov	r8,	r14	;

000003fe <.LVL23>:
 3fe:	0f 49       	mov	r9,	r15	;

00000400 <.LVL24>:
 400:	1a e3       	xor	#1,	r10	;r3 As==01

00000402 <.L23>:
 402:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
 406:	b0 12 4e 03 	call	#846		;#0x034e

0000040a <.LVL26>:
 40a:	0a 93       	cmp	#0,	r10	;r3 As==00
 40c:	06 24       	jz	$+14     	;abs 0x41a

0000040e <.LVL27>:
 40e:	49 43       	clr.b	r9		;
 410:	4a 43       	clr.b	r10		;
 412:	09 8c       	sub	r12,	r9	;
 414:	0a 7d       	subc	r13,	r10	;
 416:	0c 49       	mov	r9,	r12	;

00000418 <.LVL28>:
 418:	0d 4a       	mov	r10,	r13	;

0000041a <.L20>:
 41a:	21 53       	incd	r1		;

0000041c <.LCFI10>:
 41c:	0b 3e       	jmp	$-1000   	;abs 0x34

0000041e <__mspabi_remli>:
 41e:	0a 12       	push	r10		;

00000420 <L0^A>:
 420:	09 12       	push	r9		;

00000422 <.LCFI13>:
 422:	08 12       	push	r8		;

00000424 <.LCFI14>:
 424:	07 12       	push	r7		;

00000426 <.LCFI15>:
 426:	06 12       	push	r6		;

00000428 <.LCFI16>:
 428:	21 83       	decd	r1		;

0000042a <.LCFI17>:
 42a:	08 4c       	mov	r12,	r8	;
 42c:	09 4d       	mov	r13,	r9	;
 42e:	0a 4e       	mov	r14,	r10	;
 430:	06 4f       	mov	r15,	r6	;

00000432 <.LVL31>:
 432:	47 43       	clr.b	r7		;

00000434 <.Loc.90.1>:
 434:	0d 93       	cmp	#0,	r13	;r3 As==00
 436:	07 34       	jge	$+16     	;abs 0x446

00000438 <.Loc.92.1>:
 438:	4c 43       	clr.b	r12		;

0000043a <.LVL32>:
 43a:	4d 43       	clr.b	r13		;
 43c:	0c 88       	sub	r8,	r12	;
 43e:	0d 79       	subc	r9,	r13	;
 440:	08 4c       	mov	r12,	r8	;
 442:	09 4d       	mov	r13,	r9	;

00000444 <.LVL33>:
 444:	57 43       	mov.b	#1,	r7	;r3 As==01

00000446 <.L31>:
 446:	0c 4a       	mov	r10,	r12	;
 448:	0d 46       	mov	r6,	r13	;
 44a:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
 44e:	b0 12 86 04 	call	#1158		;#0x0486
 452:	0e 4c       	mov	r12,	r14	;
 454:	0e ea       	xor	r10,	r14	;
 456:	0f 4d       	mov	r13,	r15	;
 458:	0f e6       	xor	r6,	r15	;
 45a:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
 45e:	0e 8c       	sub	r12,	r14	;
 460:	0f 7d       	subc	r13,	r15	;
 462:	0c 48       	mov	r8,	r12	;
 464:	0d 49       	mov	r9,	r13	;
 466:	b0 12 4e 03 	call	#846		;#0x034e

0000046a <.LVL36>:
 46a:	07 93       	cmp	#0,	r7	;r3 As==00
 46c:	06 24       	jz	$+14     	;abs 0x47a

0000046e <.LVL37>:
 46e:	4e 43       	clr.b	r14		;
 470:	4f 43       	clr.b	r15		;
 472:	0e 8c       	sub	r12,	r14	;
 474:	0f 7d       	subc	r13,	r15	;
 476:	0c 4e       	mov	r14,	r12	;

00000478 <.LVL38>:
 478:	0d 4f       	mov	r15,	r13	;

0000047a <.L30>:
 47a:	21 53       	incd	r1		;

0000047c <.LCFI18>:
 47c:	30 40 30 00 	br	#0x0030		;

00000480 <L0^A>:
 480:	3e 53       	add	#-1,	r14	;r3 As==11
 482:	0d 11       	rra	r13		;
 484:	0c 10       	rrc	r12		;

00000486 <__mspabi_sral>:
 486:	0e 93       	cmp	#0,	r14	;r3 As==00
 488:	fb 23       	jnz	$-8      	;abs 0x480
 48a:	30 41       	ret			

0000048c <__mspabi_srli_15>:
 48c:	12 c3       	clrc			
 48e:	0c 10       	rrc	r12		;

00000490 <__mspabi_srli_14>:
 490:	12 c3       	clrc			
 492:	0c 10       	rrc	r12		;

00000494 <__mspabi_srli_13>:
 494:	12 c3       	clrc			
 496:	0c 10       	rrc	r12		;

00000498 <__mspabi_srli_12>:
 498:	12 c3       	clrc			
 49a:	0c 10       	rrc	r12		;

0000049c <__mspabi_srli_11>:
 49c:	12 c3       	clrc			
 49e:	0c 10       	rrc	r12		;

000004a0 <__mspabi_srli_10>:
 4a0:	12 c3       	clrc			
 4a2:	0c 10       	rrc	r12		;

000004a4 <__mspabi_srli_9>:
 4a4:	12 c3       	clrc			
 4a6:	0c 10       	rrc	r12		;

000004a8 <__mspabi_srli_8>:
 4a8:	12 c3       	clrc			
 4aa:	0c 10       	rrc	r12		;

000004ac <__mspabi_srli_7>:
 4ac:	12 c3       	clrc			
 4ae:	0c 10       	rrc	r12		;

000004b0 <__mspabi_srli_6>:
 4b0:	12 c3       	clrc			
 4b2:	0c 10       	rrc	r12		;

000004b4 <__mspabi_srli_5>:
 4b4:	12 c3       	clrc			
 4b6:	0c 10       	rrc	r12		;

000004b8 <__mspabi_srli_4>:
 4b8:	12 c3       	clrc			
 4ba:	0c 10       	rrc	r12		;

000004bc <__mspabi_srli_3>:
 4bc:	12 c3       	clrc			
 4be:	0c 10       	rrc	r12		;

000004c0 <__mspabi_srli_2>:
 4c0:	12 c3       	clrc			
 4c2:	0c 10       	rrc	r12		;

000004c4 <__mspabi_srli_1>:
 4c4:	12 c3       	clrc			
 4c6:	0c 10       	rrc	r12		;
 4c8:	30 41       	ret			

000004ca <__mspabi_mpyl>:
 4ca:	0a 12       	push	r10		;

000004cc <.LCFI10>:
 4cc:	09 12       	push	r9		;

000004ce <.LCFI11>:
 4ce:	08 12       	push	r8		;

000004d0 <.LCFI12>:
 4d0:	07 12       	push	r7		;

000004d2 <.LCFI13>:
 4d2:	06 12       	push	r6		;

000004d4 <.LCFI14>:
 4d4:	0a 4c       	mov	r12,	r10	;
 4d6:	0b 4d       	mov	r13,	r11	;

000004d8 <.LVL27>:
 4d8:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000004dc <.Loc.30.2>:
 4dc:	4c 43       	clr.b	r12		;

000004de <.LVL28>:
 4de:	4d 43       	clr.b	r13		;

000004e0 <.L6>:
 4e0:	09 4e       	mov	r14,	r9	;
 4e2:	09 df       	bis	r15,	r9	;
 4e4:	09 93       	cmp	#0,	r9	;r3 As==00
 4e6:	05 24       	jz	$+12     	;abs 0x4f2
 4e8:	49 48       	mov.b	r8,	r9	;
 4ea:	79 53       	add.b	#-1,	r9	;r3 As==11
 4ec:	48 49       	mov.b	r9,	r8	;

000004ee <.LVL30>:
 4ee:	49 93       	cmp.b	#0,	r9	;r3 As==00
 4f0:	02 20       	jnz	$+6      	;abs 0x4f6

000004f2 <.L5>:
 4f2:	30 40 30 00 	br	#0x0030		;

000004f6 <.L10>:
 4f6:	09 4e       	mov	r14,	r9	;
 4f8:	59 f3       	and.b	#1,	r9	;r3 As==01

000004fa <.Loc.36.2>:
 4fa:	09 93       	cmp	#0,	r9	;r3 As==00
 4fc:	02 24       	jz	$+6      	;abs 0x502

000004fe <.Loc.37.2>:
 4fe:	0c 5a       	add	r10,	r12	;

00000500 <.LVL31>:
 500:	0d 6b       	addc	r11,	r13	;

00000502 <.L7>:
 502:	06 4a       	mov	r10,	r6	;
 504:	07 4b       	mov	r11,	r7	;
 506:	06 5a       	add	r10,	r6	;
 508:	07 6b       	addc	r11,	r7	;
 50a:	0a 46       	mov	r6,	r10	;

0000050c <.LVL33>:
 50c:	0b 47       	mov	r7,	r11	;

0000050e <.LVL34>:
 50e:	12 c3       	clrc			
 510:	0f 10       	rrc	r15		;
 512:	0e 10       	rrc	r14		;

00000514 <.LVL35>:
 514:	e5 3f       	jmp	$-52     	;abs 0x4e0

Disassembly of section .stack:

00008000 <__stack_start>:
	...

