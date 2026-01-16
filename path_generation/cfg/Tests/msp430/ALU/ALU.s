Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 72 05 	mov	#1394,	r13	;#0x0572
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 18 03 	call	#792		;#0x0318

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 2a 03 	call	#810		;#0x032a

0000001e <.LVL1>:
  1e:	b0 12 06 03 	call	#774		;#0x0306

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
  78:	b0 12 e8 02 	call	#744		;#0x02e8
  7c:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  80:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  84:	1c 81 1c 00 	sub	28(r1),	r12	;0x0001c
  88:	1d 71 1e 00 	subc	30(r1),	r13	;0x0001e
  8c:	b0 12 e8 02 	call	#744		;#0x02e8
  90:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
  94:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
  98:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  9c:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  a0:	b0 12 b8 04 	call	#1208		;#0x04b8
  a4:	b0 12 e8 02 	call	#744		;#0x02e8
  a8:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
  ac:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
  b0:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  b4:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  b8:	b0 12 c2 03 	call	#962		;#0x03c2
  bc:	b0 12 e8 02 	call	#744		;#0x02e8
  c0:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  c4:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
  c8:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
  cc:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
  d0:	b0 12 0c 04 	call	#1036		;#0x040c
  d4:	b0 12 e8 02 	call	#744		;#0x02e8
  d8:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
  dc:	1c f1 1c 00 	and	28(r1),	r12	;0x0001c
  e0:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
  e4:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
  e8:	1e f1 1e 00 	and	30(r1),	r14	;0x0001e
  ec:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016
  f0:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
  f4:	1d 41 16 00 	mov	22(r1),	r13	;0x00016
  f8:	b0 12 e8 02 	call	#744		;#0x02e8
  fc:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 100:	1c d1 1c 00 	bis	28(r1),	r12	;0x0001c
 104:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
 108:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
 10c:	1e d1 1e 00 	bis	30(r1),	r14	;0x0001e
 110:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
 114:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
 118:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
 11c:	b0 12 e8 02 	call	#744		;#0x02e8
 120:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 124:	1c e1 1c 00 	xor	28(r1),	r12	;0x0001c
 128:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
 12c:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
 130:	1e e1 1e 00 	xor	30(r1),	r14	;0x0001e
 134:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
 138:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
 13c:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
 140:	b0 12 e8 02 	call	#744		;#0x02e8
 144:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 148:	3c e3       	inv	r12		;
 14a:	81 4c 08 00 	mov	r12,	8(r1)	;
 14e:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
 152:	3e e3       	inv	r14		;
 154:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
 158:	1c 41 08 00 	mov	8(r1),	r12	;
 15c:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
 160:	b0 12 e8 02 	call	#744		;#0x02e8
 164:	14 41 1c 00 	mov	28(r1),	r4	;0x0001c
 168:	34 e3       	inv	r4		;
 16a:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
 16e:	35 e3       	inv	r5		;
 170:	0c 44       	mov	r4,	r12	;
 172:	0d 45       	mov	r5,	r13	;
 174:	b0 12 e8 02 	call	#744		;#0x02e8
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
 1a0:	b0 12 e8 02 	call	#744		;#0x02e8
 1a4:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 1a8:	1d 41 1e 00 	mov	30(r1),	r13	;0x0001e
 1ac:	0d 11       	rra	r13		;
 1ae:	0c 10       	rrc	r12		;
 1b0:	0d 11       	rra	r13		;
 1b2:	0c 10       	rrc	r12		;
 1b4:	b0 12 e8 02 	call	#744		;#0x02e8
 1b8:	4c 43       	clr.b	r12		;
 1ba:	4d 43       	clr.b	r13		;
 1bc:	1c 81 20 00 	sub	32(r1),	r12	;0x00020
 1c0:	1d 71 22 00 	subc	34(r1),	r13	;0x00022
 1c4:	b0 12 e8 02 	call	#744		;#0x02e8
 1c8:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
 1cc:	1d 41 1e 00 	mov	30(r1),	r13	;0x0001e
 1d0:	b0 12 e8 02 	call	#744		;#0x02e8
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
 1f4:	b0 12 e8 02 	call	#744		;#0x02e8
 1f8:	b1 53 18 00 	add	#-1,	24(r1)	;r3 As==11, 0x0018
 1fc:	b1 63 1a 00 	addc	#-1,	26(r1)	;r3 As==11, 0x001a
 200:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 204:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
 208:	b0 12 e8 02 	call	#744		;#0x02e8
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
 236:	b0 12 e8 02 	call	#744		;#0x02e8
 23a:	11 11 1a 00 	rra	26(r1)		;0001a
 23e:	11 10 18 00 	rrc	24(r1)		;00018
 242:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
 246:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
 24a:	b0 12 e8 02 	call	#744		;#0x02e8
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
 274:	b0 12 e8 02 	call	#744		;#0x02e8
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
 29e:	b0 12 e8 02 	call	#744		;#0x02e8
 2a2:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
 2a6:	1c d1 22 00 	bis	34(r1),	r12	;0x00022
 2aa:	0d 43       	clr	r13		;
 2ac:	0d 8c       	sub	r12,	r13	;
 2ae:	0c dd       	bis	r13,	r12	;
 2b0:	3c e3       	inv	r12		;
 2b2:	b0 12 7a 04 	call	#1146		;#0x047a
 2b6:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
 2ba:	0d 43       	clr	r13		;
 2bc:	b0 12 e8 02 	call	#744		;#0x02e8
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
 2de:	6c 43       	mov.b	#2,	r12	;r3 As==10
 2e0:	1d 4c 02 00 	mov	2(r12),	r13	;
 2e4:	2c 4c       	mov	@r12,	r12	;
 2e6:	30 41       	ret			

000002e8 <putchar_uart>:
 2e8:	21 82       	sub	#4,	r1	;r2 As==10
 2ea:	81 4c 00 00 	mov	r12,	0(r1)	;
 2ee:	81 4d 02 00 	mov	r13,	2(r1)	;
 2f2:	7c 40 06 00 	mov.b	#6,	r12	;
 2f6:	ac 41 00 00 	mov	@r1,	0(r12)	;
 2fa:	9c 41 02 00 	mov	2(r1),	2(r12)	;
 2fe:	02 00 
 300:	03 43       	nop			
 302:	21 52       	add	#4,	r1	;r2 As==10
 304:	30 41       	ret			

00000306 <__libc_init_array>:
 306:	3c 40 00 00 	mov	#0,	r12	;

0000030a <.L2>:
 30a:	3c 90 00 00 	cmp	#0,	r12	;
 30e:	01 20       	jnz	$+4      	;abs 0x312

00000310 <.Loc.49.1>:
 310:	30 41       	ret			

00000312 <.L3>:
 312:	3d 4c       	mov	@r12+,	r13	;

00000314 <.LVL3>:
 314:	8d 12       	call	r13		;

00000316 <.LVL4>:
 316:	f9 3f       	jmp	$-12     	;abs 0x30a

00000318 <memcpy>:
 318:	0f 4c       	mov	r12,	r15	;

0000031a <L0^A>:
 31a:	0e 5d       	add	r13,	r14	;

0000031c <.L2>:
 31c:	0d 9e       	cmp	r14,	r13	;
 31e:	01 20       	jnz	$+4      	;abs 0x322

00000320 <.Loc.149.1>:
 320:	30 41       	ret			

00000322 <.L3>:
 322:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00000326 <.LVL4>:
 326:	1f 53       	inc	r15		;
 328:	f9 3f       	jmp	$-12     	;abs 0x31c

0000032a <memset>:
 32a:	0e 5c       	add	r12,	r14	;

0000032c <L0^A>:
 32c:	0f 4c       	mov	r12,	r15	;

0000032e <.L2>:
 32e:	0f 9e       	cmp	r14,	r15	;
 330:	01 20       	jnz	$+4      	;abs 0x334

00000332 <.Loc.111.1>:
 332:	30 41       	ret			

00000334 <.L3>:
 334:	1f 53       	inc	r15		;

00000336 <.LVL4>:
 336:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 33a:	f9 3f       	jmp	$-12     	;abs 0x32e

0000033c <udivmodsi4>:
 33c:	0a 12       	push	r10		;

0000033e <L0^A>:
 33e:	09 12       	push	r9		;

00000340 <.LCFI1>:
 340:	08 12       	push	r8		;

00000342 <.LCFI2>:
 342:	07 12       	push	r7		;

00000344 <.LCFI3>:
 344:	06 12       	push	r6		;

00000346 <.LCFI4>:
 346:	0a 4c       	mov	r12,	r10	;
 348:	0b 4d       	mov	r13,	r11	;

0000034a <.LVL1>:
 34a:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000034e <.LVL2>:
 34e:	58 43       	mov.b	#1,	r8	;r3 As==01
 350:	49 43       	clr.b	r9		;

00000352 <.L2>:
 352:	0f 9b       	cmp	r11,	r15	;
 354:	04 28       	jnc	$+10     	;abs 0x35e
 356:	0b 9f       	cmp	r15,	r11	;
 358:	07 20       	jnz	$+16     	;abs 0x368
 35a:	0e 9a       	cmp	r10,	r14	;
 35c:	05 2c       	jc	$+12     	;abs 0x368

0000035e <.L15>:
 35e:	3c 53       	add	#-1,	r12	;r3 As==11

00000360 <.Loc.38.1>:
 360:	0c 93       	cmp	#0,	r12	;r3 As==00
 362:	2c 24       	jz	$+90     	;abs 0x3bc

00000364 <.Loc.38.1>:
 364:	0f 93       	cmp	#0,	r15	;r3 As==00
 366:	0c 34       	jge	$+26     	;abs 0x380

00000368 <.L13>:
 368:	4c 43       	clr.b	r12		;
 36a:	4d 43       	clr.b	r13		;

0000036c <.L8>:
 36c:	07 48       	mov	r8,	r7	;
 36e:	07 d9       	bis	r9,	r7	;
 370:	07 93       	cmp	#0,	r7	;r3 As==00
 372:	13 20       	jnz	$+40     	;abs 0x39a

00000374 <.L5>:
 374:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
 378:	02 24       	jz	$+6      	;abs 0x37e
 37a:	0c 4a       	mov	r10,	r12	;
 37c:	0d 4b       	mov	r11,	r13	;

0000037e <.L1>:
 37e:	58 3e       	jmp	$-846    	;abs 0x30

00000380 <.L6>:
 380:	06 4e       	mov	r14,	r6	;
 382:	07 4f       	mov	r15,	r7	;
 384:	06 5e       	add	r14,	r6	;
 386:	07 6f       	addc	r15,	r7	;
 388:	0e 46       	mov	r6,	r14	;

0000038a <.LVL7>:
 38a:	0f 47       	mov	r7,	r15	;

0000038c <.LVL8>:
 38c:	06 48       	mov	r8,	r6	;
 38e:	07 49       	mov	r9,	r7	;
 390:	06 58       	add	r8,	r6	;
 392:	07 69       	addc	r9,	r7	;
 394:	08 46       	mov	r6,	r8	;

00000396 <.LVL9>:
 396:	09 47       	mov	r7,	r9	;

00000398 <.LVL10>:
 398:	dc 3f       	jmp	$-70     	;abs 0x352

0000039a <.L11>:
 39a:	0b 9f       	cmp	r15,	r11	;
 39c:	08 28       	jnc	$+18     	;abs 0x3ae
 39e:	0f 9b       	cmp	r11,	r15	;
 3a0:	02 20       	jnz	$+6      	;abs 0x3a6
 3a2:	0a 9e       	cmp	r14,	r10	;
 3a4:	04 28       	jnc	$+10     	;abs 0x3ae

000003a6 <.L16>:
 3a6:	0a 8e       	sub	r14,	r10	;
 3a8:	0b 7f       	subc	r15,	r11	;

000003aa <.Loc.48.1>:
 3aa:	0c d8       	bis	r8,	r12	;

000003ac <.LVL13>:
 3ac:	0d d9       	bis	r9,	r13	;

000003ae <.L9>:
 3ae:	12 c3       	clrc			
 3b0:	09 10       	rrc	r9		;
 3b2:	08 10       	rrc	r8		;

000003b4 <.Loc.51.1>:
 3b4:	12 c3       	clrc			
 3b6:	0f 10       	rrc	r15		;
 3b8:	0e 10       	rrc	r14		;
 3ba:	d8 3f       	jmp	$-78     	;abs 0x36c

000003bc <.L14>:
 3bc:	4c 43       	clr.b	r12		;
 3be:	4d 43       	clr.b	r13		;
 3c0:	d9 3f       	jmp	$-76     	;abs 0x374

000003c2 <__mspabi_divli>:
 3c2:	0a 12       	push	r10		;

000003c4 <.LCFI6>:
 3c4:	09 12       	push	r9		;

000003c6 <.LCFI7>:
 3c6:	08 12       	push	r8		;

000003c8 <.LCFI8>:
 3c8:	21 83       	decd	r1		;

000003ca <L0^A>:
 3ca:	4a 43       	clr.b	r10		;

000003cc <.Loc.64.1>:
 3cc:	0d 93       	cmp	#0,	r13	;r3 As==00
 3ce:	07 34       	jge	$+16     	;abs 0x3de

000003d0 <.Loc.66.1>:
 3d0:	48 43       	clr.b	r8		;
 3d2:	49 43       	clr.b	r9		;
 3d4:	08 8c       	sub	r12,	r8	;
 3d6:	09 7d       	subc	r13,	r9	;
 3d8:	0c 48       	mov	r8,	r12	;

000003da <.LVL20>:
 3da:	0d 49       	mov	r9,	r13	;

000003dc <.LVL21>:
 3dc:	5a 43       	mov.b	#1,	r10	;r3 As==01

000003de <.L21>:
 3de:	0f 93       	cmp	#0,	r15	;r3 As==00
 3e0:	07 34       	jge	$+16     	;abs 0x3f0

000003e2 <.Loc.72.1>:
 3e2:	48 43       	clr.b	r8		;
 3e4:	49 43       	clr.b	r9		;
 3e6:	08 8e       	sub	r14,	r8	;
 3e8:	09 7f       	subc	r15,	r9	;
 3ea:	0e 48       	mov	r8,	r14	;

000003ec <.LVL23>:
 3ec:	0f 49       	mov	r9,	r15	;

000003ee <.LVL24>:
 3ee:	1a e3       	xor	#1,	r10	;r3 As==01

000003f0 <.L23>:
 3f0:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
 3f4:	b0 12 3c 03 	call	#828		;#0x033c

000003f8 <.LVL26>:
 3f8:	0a 93       	cmp	#0,	r10	;r3 As==00
 3fa:	06 24       	jz	$+14     	;abs 0x408

000003fc <.LVL27>:
 3fc:	49 43       	clr.b	r9		;
 3fe:	4a 43       	clr.b	r10		;
 400:	09 8c       	sub	r12,	r9	;
 402:	0a 7d       	subc	r13,	r10	;
 404:	0c 49       	mov	r9,	r12	;

00000406 <.LVL28>:
 406:	0d 4a       	mov	r10,	r13	;

00000408 <.L20>:
 408:	21 53       	incd	r1		;

0000040a <.LCFI10>:
 40a:	14 3e       	jmp	$-982    	;abs 0x34

0000040c <__mspabi_remli>:
 40c:	0a 12       	push	r10		;

0000040e <L0^A>:
 40e:	09 12       	push	r9		;

00000410 <.LCFI13>:
 410:	08 12       	push	r8		;

00000412 <.LCFI14>:
 412:	07 12       	push	r7		;

00000414 <.LCFI15>:
 414:	06 12       	push	r6		;

00000416 <.LCFI16>:
 416:	21 83       	decd	r1		;

00000418 <.LCFI17>:
 418:	08 4c       	mov	r12,	r8	;
 41a:	09 4d       	mov	r13,	r9	;
 41c:	0a 4e       	mov	r14,	r10	;
 41e:	06 4f       	mov	r15,	r6	;

00000420 <.LVL31>:
 420:	47 43       	clr.b	r7		;

00000422 <.Loc.90.1>:
 422:	0d 93       	cmp	#0,	r13	;r3 As==00
 424:	07 34       	jge	$+16     	;abs 0x434

00000426 <.Loc.92.1>:
 426:	4c 43       	clr.b	r12		;

00000428 <.LVL32>:
 428:	4d 43       	clr.b	r13		;
 42a:	0c 88       	sub	r8,	r12	;
 42c:	0d 79       	subc	r9,	r13	;
 42e:	08 4c       	mov	r12,	r8	;
 430:	09 4d       	mov	r13,	r9	;

00000432 <.LVL33>:
 432:	57 43       	mov.b	#1,	r7	;r3 As==01

00000434 <.L31>:
 434:	0c 4a       	mov	r10,	r12	;
 436:	0d 46       	mov	r6,	r13	;
 438:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
 43c:	b0 12 74 04 	call	#1140		;#0x0474
 440:	0e 4c       	mov	r12,	r14	;
 442:	0e ea       	xor	r10,	r14	;
 444:	0f 4d       	mov	r13,	r15	;
 446:	0f e6       	xor	r6,	r15	;
 448:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
 44c:	0e 8c       	sub	r12,	r14	;
 44e:	0f 7d       	subc	r13,	r15	;
 450:	0c 48       	mov	r8,	r12	;
 452:	0d 49       	mov	r9,	r13	;
 454:	b0 12 3c 03 	call	#828		;#0x033c

00000458 <.LVL36>:
 458:	07 93       	cmp	#0,	r7	;r3 As==00
 45a:	06 24       	jz	$+14     	;abs 0x468

0000045c <.LVL37>:
 45c:	4e 43       	clr.b	r14		;
 45e:	4f 43       	clr.b	r15		;
 460:	0e 8c       	sub	r12,	r14	;
 462:	0f 7d       	subc	r13,	r15	;
 464:	0c 4e       	mov	r14,	r12	;

00000466 <.LVL38>:
 466:	0d 4f       	mov	r15,	r13	;

00000468 <.L30>:
 468:	21 53       	incd	r1		;

0000046a <.LCFI18>:
 46a:	30 40 30 00 	br	#0x0030		;

0000046e <L0^A>:
 46e:	3e 53       	add	#-1,	r14	;r3 As==11
 470:	0d 11       	rra	r13		;
 472:	0c 10       	rrc	r12		;

00000474 <__mspabi_sral>:
 474:	0e 93       	cmp	#0,	r14	;r3 As==00
 476:	fb 23       	jnz	$-8      	;abs 0x46e
 478:	30 41       	ret			

0000047a <__mspabi_srli_15>:
 47a:	12 c3       	clrc			
 47c:	0c 10       	rrc	r12		;

0000047e <__mspabi_srli_14>:
 47e:	12 c3       	clrc			
 480:	0c 10       	rrc	r12		;

00000482 <__mspabi_srli_13>:
 482:	12 c3       	clrc			
 484:	0c 10       	rrc	r12		;

00000486 <__mspabi_srli_12>:
 486:	12 c3       	clrc			
 488:	0c 10       	rrc	r12		;

0000048a <__mspabi_srli_11>:
 48a:	12 c3       	clrc			
 48c:	0c 10       	rrc	r12		;

0000048e <__mspabi_srli_10>:
 48e:	12 c3       	clrc			
 490:	0c 10       	rrc	r12		;

00000492 <__mspabi_srli_9>:
 492:	12 c3       	clrc			
 494:	0c 10       	rrc	r12		;

00000496 <__mspabi_srli_8>:
 496:	12 c3       	clrc			
 498:	0c 10       	rrc	r12		;

0000049a <__mspabi_srli_7>:
 49a:	12 c3       	clrc			
 49c:	0c 10       	rrc	r12		;

0000049e <__mspabi_srli_6>:
 49e:	12 c3       	clrc			
 4a0:	0c 10       	rrc	r12		;

000004a2 <__mspabi_srli_5>:
 4a2:	12 c3       	clrc			
 4a4:	0c 10       	rrc	r12		;

000004a6 <__mspabi_srli_4>:
 4a6:	12 c3       	clrc			
 4a8:	0c 10       	rrc	r12		;

000004aa <__mspabi_srli_3>:
 4aa:	12 c3       	clrc			
 4ac:	0c 10       	rrc	r12		;

000004ae <__mspabi_srli_2>:
 4ae:	12 c3       	clrc			
 4b0:	0c 10       	rrc	r12		;

000004b2 <__mspabi_srli_1>:
 4b2:	12 c3       	clrc			
 4b4:	0c 10       	rrc	r12		;
 4b6:	30 41       	ret			

000004b8 <__mspabi_mpyl>:
 4b8:	0a 12       	push	r10		;

000004ba <.LCFI10>:
 4ba:	09 12       	push	r9		;

000004bc <.LCFI11>:
 4bc:	08 12       	push	r8		;

000004be <.LCFI12>:
 4be:	07 12       	push	r7		;

000004c0 <.LCFI13>:
 4c0:	06 12       	push	r6		;

000004c2 <.LCFI14>:
 4c2:	0a 4c       	mov	r12,	r10	;
 4c4:	0b 4d       	mov	r13,	r11	;

000004c6 <.LVL27>:
 4c6:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000004ca <.Loc.30.2>:
 4ca:	4c 43       	clr.b	r12		;

000004cc <.LVL28>:
 4cc:	4d 43       	clr.b	r13		;

000004ce <.L6>:
 4ce:	09 4e       	mov	r14,	r9	;
 4d0:	09 df       	bis	r15,	r9	;
 4d2:	09 93       	cmp	#0,	r9	;r3 As==00
 4d4:	05 24       	jz	$+12     	;abs 0x4e0
 4d6:	49 48       	mov.b	r8,	r9	;
 4d8:	79 53       	add.b	#-1,	r9	;r3 As==11
 4da:	48 49       	mov.b	r9,	r8	;

000004dc <.LVL30>:
 4dc:	49 93       	cmp.b	#0,	r9	;r3 As==00
 4de:	02 20       	jnz	$+6      	;abs 0x4e4

000004e0 <.L5>:
 4e0:	30 40 30 00 	br	#0x0030		;

000004e4 <.L10>:
 4e4:	09 4e       	mov	r14,	r9	;
 4e6:	59 f3       	and.b	#1,	r9	;r3 As==01

000004e8 <.Loc.36.2>:
 4e8:	09 93       	cmp	#0,	r9	;r3 As==00
 4ea:	02 24       	jz	$+6      	;abs 0x4f0

000004ec <.Loc.37.2>:
 4ec:	0c 5a       	add	r10,	r12	;

000004ee <.LVL31>:
 4ee:	0d 6b       	addc	r11,	r13	;

000004f0 <.L7>:
 4f0:	06 4a       	mov	r10,	r6	;
 4f2:	07 4b       	mov	r11,	r7	;
 4f4:	06 5a       	add	r10,	r6	;
 4f6:	07 6b       	addc	r11,	r7	;
 4f8:	0a 46       	mov	r6,	r10	;

000004fa <.LVL33>:
 4fa:	0b 47       	mov	r7,	r11	;

000004fc <.LVL34>:
 4fc:	12 c3       	clrc			
 4fe:	0f 10       	rrc	r15		;
 500:	0e 10       	rrc	r14		;

00000502 <.LVL35>:
 502:	e5 3f       	jmp	$-52     	;abs 0x4ce

Disassembly of section .stack:

00008000 <__stack_start>:
	...

