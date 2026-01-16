Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 14 04 	mov	#1044,	r13	;#0x0414
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 74 03 	call	#884		;#0x0374

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 86 03 	call	#902		;#0x0386

0000001e <.LVL1>:
  1e:	b0 12 62 03 	call	#866		;#0x0362

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 32 03 	call	#818		;#0x0332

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

0000003c <sort_array>:
  3c:	31 80 12 00 	sub	#18,	r1	;#0x0012
  40:	81 4c 04 00 	mov	r12,	4(r1)	;
  44:	81 4d 00 00 	mov	r13,	0(r1)	;
  48:	81 4e 02 00 	mov	r14,	2(r1)	;
  4c:	91 43 0e 00 	mov	#1,	14(r1)	;r3 As==01, 0x000e
  50:	81 43 10 00 	mov	#0,	16(r1)	;r3 As==00, 0x0010
  54:	55 3c       	jmp	$+172    	;abs 0x100

00000056 <.L8>:
  56:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
  5a:	0c 5c       	rla	r12		;
  5c:	0c 5c       	rla	r12		;
  5e:	1c 51 04 00 	add	4(r1),	r12	;
  62:	a1 4c 06 00 	mov	@r12,	6(r1)	;
  66:	91 4c 02 00 	mov	2(r12),	8(r1)	;
  6a:	08 00 
  6c:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
  70:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
  74:	3c 53       	add	#-1,	r12	;r3 As==11
  76:	3d 63       	addc	#-1,	r13	;r3 As==11
  78:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
  7c:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
  80:	19 3c       	jmp	$+52     	;abs 0xb4

00000082 <.L6>:
  82:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
  86:	0c 5c       	rla	r12		;
  88:	0c 5c       	rla	r12		;
  8a:	1c 51 04 00 	add	4(r1),	r12	;
  8e:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
  92:	1d 53       	inc	r13		;
  94:	0d 5d       	rla	r13		;
  96:	0d 5d       	rla	r13		;
  98:	1e 41 04 00 	mov	4(r1),	r14	;
  9c:	0e 5d       	add	r13,	r14	;
  9e:	1d 4c 02 00 	mov	2(r12),	r13	;
  a2:	2c 4c       	mov	@r12,	r12	;
  a4:	8e 4c 00 00 	mov	r12,	0(r14)	;
  a8:	8e 4d 02 00 	mov	r13,	2(r14)	;
  ac:	b1 53 0a 00 	add	#-1,	10(r1)	;r3 As==11, 0x000a
  b0:	b1 63 0c 00 	addc	#-1,	12(r1)	;r3 As==11, 0x000c

000000b4 <.L3>:
  b4:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
  b8:	12 38       	jl	$+38     	;abs 0xde
  ba:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
  be:	0c 5c       	rla	r12		;
  c0:	0c 5c       	rla	r12		;
  c2:	1c 51 04 00 	add	4(r1),	r12	;
  c6:	1d 4c 02 00 	mov	2(r12),	r13	;
  ca:	2c 4c       	mov	@r12,	r12	;
  cc:	81 9d 08 00 	cmp	r13,	8(r1)	;
  d0:	d8 3b       	jl	$-78     	;abs 0x82
  d2:	81 9d 08 00 	cmp	r13,	8(r1)	;
  d6:	03 20       	jnz	$+8      	;abs 0xde
  d8:	81 9c 06 00 	cmp	r12,	6(r1)	;
  dc:	d2 2b       	jnc	$-90     	;abs 0x82

000000de <.L4>:
  de:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
  e2:	1c 53       	inc	r12		;
  e4:	0c 5c       	rla	r12		;
  e6:	0c 5c       	rla	r12		;
  e8:	1c 51 04 00 	add	4(r1),	r12	;
  ec:	9c 41 06 00 	mov	6(r1),	0(r12)	;
  f0:	00 00 
  f2:	9c 41 08 00 	mov	8(r1),	2(r12)	;
  f6:	02 00 
  f8:	91 53 0e 00 	inc	14(r1)		;
  fc:	81 63 10 00 	adc	16(r1)		;

00000100 <.L2>:
 100:	91 91 02 00 	cmp	2(r1),	16(r1)	; 0x0010
 104:	10 00 
 106:	a7 3b       	jl	$-176    	;abs 0x56
 108:	91 91 10 00 	cmp	16(r1),	2(r1)	;0x00010
 10c:	02 00 
 10e:	03 20       	jnz	$+8      	;abs 0x116
 110:	a1 91 0e 00 	cmp	@r1,	14(r1)	; 0x000e
 114:	a0 2b       	jnc	$-190    	;abs 0x56

00000116 <.L10>:
 116:	03 43       	nop			
 118:	31 50 12 00 	add	#18,	r1	;#0x0012
 11c:	30 41       	ret			

0000011e <binary_search>:
 11e:	21 83       	decd	r1		;
 120:	91 41 02 00 	mov	2(r1),	0(r1)	;
 124:	00 00 
 126:	09 12       	push	r9		;
 128:	08 12       	push	r8		;
 12a:	07 12       	push	r7		;
 12c:	06 12       	push	r6		;
 12e:	31 80 0a 00 	sub	#10,	r1	;#0x000a
 132:	81 4c 04 00 	mov	r12,	4(r1)	;
 136:	81 4d 00 00 	mov	r13,	0(r1)	;
 13a:	81 4e 02 00 	mov	r14,	2(r1)	;
 13e:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
 142:	58 3c       	jmp	$+178    	;abs 0x1f4

00000144 <.L17>:
 144:	18 41 14 00 	mov	20(r1),	r8	;0x00014
 148:	19 41 16 00 	mov	22(r1),	r9	;0x00016
 14c:	28 81       	sub	@r1,	r8	;
 14e:	19 71 02 00 	subc	2(r1),	r9	;
 152:	0c 49       	mov	r9,	r12	;
 154:	b0 12 d6 03 	call	#982		;#0x03d6
 158:	0d 43       	clr	r13		;
 15a:	06 4c       	mov	r12,	r6	;
 15c:	06 58       	add	r8,	r6	;
 15e:	07 4d       	mov	r13,	r7	;
 160:	07 69       	addc	r9,	r7	;
 162:	0c 46       	mov	r6,	r12	;
 164:	0d 47       	mov	r7,	r13	;
 166:	0d 11       	rra	r13		;
 168:	0c 10       	rrc	r12		;
 16a:	0e 4c       	mov	r12,	r14	;
 16c:	0f 4d       	mov	r13,	r15	;
 16e:	2e 51       	add	@r1,	r14	;
 170:	1f 61 02 00 	addc	2(r1),	r15	;
 174:	81 4e 06 00 	mov	r14,	6(r1)	;
 178:	81 4f 08 00 	mov	r15,	8(r1)	;
 17c:	1c 41 06 00 	mov	6(r1),	r12	;
 180:	0c 5c       	rla	r12		;
 182:	0c 5c       	rla	r12		;
 184:	1c 51 04 00 	add	4(r1),	r12	;
 188:	1d 4c 02 00 	mov	2(r12),	r13	;
 18c:	2c 4c       	mov	@r12,	r12	;
 18e:	81 9c 18 00 	cmp	r12,	24(r1)	; 0x0018
 192:	08 20       	jnz	$+18     	;abs 0x1a4
 194:	81 9d 1a 00 	cmp	r13,	26(r1)	; 0x001a
 198:	05 20       	jnz	$+12     	;abs 0x1a4
 19a:	1c 41 06 00 	mov	6(r1),	r12	;
 19e:	1d 41 08 00 	mov	8(r1),	r13	;
 1a2:	35 3c       	jmp	$+108    	;abs 0x20e

000001a4 <.L13>:
 1a4:	1c 41 06 00 	mov	6(r1),	r12	;
 1a8:	0c 5c       	rla	r12		;
 1aa:	0c 5c       	rla	r12		;
 1ac:	1c 51 04 00 	add	4(r1),	r12	;
 1b0:	1d 4c 02 00 	mov	2(r12),	r13	;
 1b4:	2c 4c       	mov	@r12,	r12	;
 1b6:	0e 4d       	mov	r13,	r14	;
 1b8:	1e 91 1a 00 	cmp	26(r1),	r14	;0x0001a
 1bc:	06 38       	jl	$+14     	;abs 0x1ca
 1be:	81 9d 1a 00 	cmp	r13,	26(r1)	; 0x001a
 1c2:	0e 20       	jnz	$+30     	;abs 0x1e0
 1c4:	1c 91 18 00 	cmp	24(r1),	r12	;0x00018
 1c8:	0b 2c       	jc	$+24     	;abs 0x1e0

000001ca <.L19>:
 1ca:	1c 41 06 00 	mov	6(r1),	r12	;
 1ce:	1d 41 08 00 	mov	8(r1),	r13	;
 1d2:	1c 53       	inc	r12		;
 1d4:	0d 63       	adc	r13		;
 1d6:	81 4c 00 00 	mov	r12,	0(r1)	;
 1da:	81 4d 02 00 	mov	r13,	2(r1)	;
 1de:	0a 3c       	jmp	$+22     	;abs 0x1f4

000001e0 <.L15>:
 1e0:	1d 41 06 00 	mov	6(r1),	r13	;
 1e4:	1e 41 08 00 	mov	8(r1),	r14	;
 1e8:	3d 53       	add	#-1,	r13	;r3 As==11
 1ea:	3e 63       	addc	#-1,	r14	;r3 As==11
 1ec:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
 1f0:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016

000001f4 <.L12>:
 1f4:	91 91 02 00 	cmp	2(r1),	22(r1)	; 0x0016
 1f8:	16 00 
 1fa:	07 38       	jl	$+16     	;abs 0x20a
 1fc:	91 91 16 00 	cmp	22(r1),	2(r1)	;0x00016
 200:	02 00 
 202:	a0 23       	jnz	$-190    	;abs 0x144
 204:	a1 91 14 00 	cmp	@r1,	20(r1)	; 0x0014
 208:	9d 2f       	jc	$-196    	;abs 0x144

0000020a <.L20>:
 20a:	3c 43       	mov	#-1,	r12	;r3 As==11
 20c:	3d 43       	mov	#-1,	r13	;r3 As==11

0000020e <.L14>:
 20e:	31 50 0a 00 	add	#10,	r1	;#0x000a
 212:	36 41       	pop	r6		;
 214:	37 41       	pop	r7		;
 216:	38 41       	pop	r8		;
 218:	39 41       	pop	r9		;
 21a:	a1 41 02 00 	mov	@r1,	2(r1)	;
 21e:	21 53       	incd	r1		;
 220:	30 41       	ret			

00000222 <benchmark_main>:
 222:	0a 12       	push	r10		;
 224:	09 12       	push	r9		;
 226:	08 12       	push	r8		;
 228:	07 12       	push	r7		;
 22a:	06 12       	push	r6		;
 22c:	05 12       	push	r5		;
 22e:	04 12       	push	r4		;
 230:	04 41       	mov	r1,	r4	;
 232:	31 80 1a 00 	sub	#26,	r1	;#0x001a
 236:	05 41       	mov	r1,	r5	;
 238:	0c 41       	mov	r1,	r12	;
 23a:	0a 4c       	mov	r12,	r10	;
 23c:	a4 42 f8 ff 	mov	#4,	-8(r4)	;r2 As==10, 0xfff8
 240:	84 43 fa ff 	mov	#0,	-6(r4)	;r3 As==00, 0xfffa
 244:	16 44 f8 ff 	mov	-8(r4),	r6	;
 248:	17 44 fa ff 	mov	-6(r4),	r7	;
 24c:	0c 46       	mov	r6,	r12	;
 24e:	3c 53       	add	#-1,	r12	;r3 As==11
 250:	84 4c f6 ff 	mov	r12,	-10(r4)	; 0xfff6
 254:	0c 46       	mov	r6,	r12	;
 256:	0d 43       	clr	r13		;
 258:	b0 12 c0 03 	call	#960		;#0x03c0
 25c:	0c 46       	mov	r6,	r12	;
 25e:	0d 43       	clr	r13		;
 260:	b0 12 c0 03 	call	#960		;#0x03c0
 264:	0c 46       	mov	r6,	r12	;
 266:	0c 5c       	rla	r12		;
 268:	0c 5c       	rla	r12		;
 26a:	1c 53       	inc	r12		;
 26c:	12 c3       	clrc			
 26e:	0c 10       	rrc	r12		;
 270:	0c 5c       	rla	r12		;
 272:	01 8c       	sub	r12,	r1	;
 274:	0c 41       	mov	r1,	r12	;
 276:	3c 50 06 00 	add	#6,	r12	;
 27a:	1c 53       	inc	r12		;
 27c:	12 c3       	clrc			
 27e:	0c 10       	rrc	r12		;
 280:	0c 5c       	rla	r12		;
 282:	84 4c f4 ff 	mov	r12,	-12(r4)	; 0xfff4
 286:	84 43 fc ff 	mov	#0,	-4(r4)	;r3 As==00, 0xfffc
 28a:	84 43 fe ff 	mov	#0,	-2(r4)	;r3 As==00, 0xfffe
 28e:	11 3c       	jmp	$+36     	;abs 0x2b2

00000290 <.L23>:
 290:	b0 12 3a 03 	call	#826		;#0x033a
 294:	1f 44 f4 ff 	mov	-12(r4),r15	;0xfffffff4
 298:	1e 44 fc ff 	mov	-4(r4),	r14	;
 29c:	0e 5e       	rla	r14		;
 29e:	0e 5e       	rla	r14		;
 2a0:	0e 5f       	add	r15,	r14	;
 2a2:	8e 4c 00 00 	mov	r12,	0(r14)	;
 2a6:	8e 4d 02 00 	mov	r13,	2(r14)	;
 2aa:	94 53 fc ff 	inc	-4(r4)		;
 2ae:	84 63 fe ff 	adc	-2(r4)		;

000002b2 <.L22>:
 2b2:	94 94 fa ff 	cmp	-6(r4),	-2(r4)	; 0xfffe
 2b6:	fe ff 
 2b8:	eb 3b       	jl	$-40     	;abs 0x290
 2ba:	94 94 fe ff 	cmp	-2(r4),	-6(r4)	; 0xfffa
 2be:	fa ff 
 2c0:	04 20       	jnz	$+10     	;abs 0x2ca
 2c2:	94 94 f8 ff 	cmp	-8(r4),	-4(r4)	; 0xfffc
 2c6:	fc ff 
 2c8:	e3 2b       	jnc	$-56     	;abs 0x290

000002ca <.L26>:
 2ca:	1c 44 f4 ff 	mov	-12(r4),r12	;0xfffffff4
 2ce:	1d 44 f8 ff 	mov	-8(r4),	r13	;
 2d2:	1e 44 fa ff 	mov	-6(r4),	r14	;
 2d6:	b0 12 3c 00 	call	#60		;#0x003c
 2da:	b0 12 3a 03 	call	#826		;#0x033a
 2de:	84 4c f0 ff 	mov	r12,	-16(r4)	; 0xfff0
 2e2:	84 4d f2 ff 	mov	r13,	-14(r4)	; 0xfff2
 2e6:	1c 44 f4 ff 	mov	-12(r4),r12	;0xfffffff4
 2ea:	18 44 f8 ff 	mov	-8(r4),	r8	;
 2ee:	38 53       	add	#-1,	r8	;r3 As==11
 2f0:	19 44 fa ff 	mov	-6(r4),	r9	;
 2f4:	39 63       	addc	#-1,	r9	;r3 As==11
 2f6:	91 44 f0 ff 	mov	-16(r4),2(r1)	;0xfffffff0
 2fa:	02 00 
 2fc:	91 44 f2 ff 	mov	-14(r4),4(r1)	;0xfffffff2
 300:	04 00 
 302:	81 49 00 00 	mov	r9,	0(r1)	;
 306:	0f 48       	mov	r8,	r15	;
 308:	4d 43       	clr.b	r13		;
 30a:	4e 43       	clr.b	r14		;
 30c:	b0 12 1e 01 	call	#286		;#0x011e
 310:	84 4c ec ff 	mov	r12,	-20(r4)	; 0xffec
 314:	84 4d ee ff 	mov	r13,	-18(r4)	; 0xffee
 318:	1c 44 ec ff 	mov	-20(r4),r12	;0xffffffec
 31c:	1d 44 ee ff 	mov	-18(r4),r13	;0xffffffee
 320:	b0 12 44 03 	call	#836		;#0x0344
 324:	4c 43       	clr.b	r12		;
 326:	4d 43       	clr.b	r13		;
 328:	01 4a       	mov	r10,	r1	;
 32a:	01 45       	mov	r5,	r1	;
 32c:	31 50 1a 00 	add	#26,	r1	;#0x001a
 330:	7d 3e       	jmp	$-772    	;abs 0x2c

00000332 <main>:
 332:	b0 12 22 02 	call	#546		;#0x0222
 336:	4c 43       	clr.b	r12		;
 338:	30 41       	ret			

0000033a <getchar_uart>:
 33a:	6c 43       	mov.b	#2,	r12	;r3 As==10
 33c:	1d 4c 02 00 	mov	2(r12),	r13	;
 340:	2c 4c       	mov	@r12,	r12	;
 342:	30 41       	ret			

00000344 <putchar_uart>:
 344:	21 82       	sub	#4,	r1	;r2 As==10
 346:	81 4c 00 00 	mov	r12,	0(r1)	;
 34a:	81 4d 02 00 	mov	r13,	2(r1)	;
 34e:	7c 40 06 00 	mov.b	#6,	r12	;
 352:	ac 41 00 00 	mov	@r1,	0(r12)	;
 356:	9c 41 02 00 	mov	2(r1),	2(r12)	;
 35a:	02 00 
 35c:	03 43       	nop			
 35e:	21 52       	add	#4,	r1	;r2 As==10
 360:	30 41       	ret			

00000362 <__libc_init_array>:
 362:	3c 40 00 00 	mov	#0,	r12	;

00000366 <.L2>:
 366:	3c 90 00 00 	cmp	#0,	r12	;
 36a:	01 20       	jnz	$+4      	;abs 0x36e

0000036c <.Loc.49.1>:
 36c:	30 41       	ret			

0000036e <.L3>:
 36e:	3d 4c       	mov	@r12+,	r13	;

00000370 <.LVL3>:
 370:	8d 12       	call	r13		;

00000372 <.LVL4>:
 372:	f9 3f       	jmp	$-12     	;abs 0x366

00000374 <memcpy>:
 374:	0f 4c       	mov	r12,	r15	;

00000376 <L0^A>:
 376:	0e 5d       	add	r13,	r14	;

00000378 <.L2>:
 378:	0d 9e       	cmp	r14,	r13	;
 37a:	01 20       	jnz	$+4      	;abs 0x37e

0000037c <.Loc.149.1>:
 37c:	30 41       	ret			

0000037e <.L3>:
 37e:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00000382 <.LVL4>:
 382:	1f 53       	inc	r15		;
 384:	f9 3f       	jmp	$-12     	;abs 0x378

00000386 <memset>:
 386:	0e 5c       	add	r12,	r14	;

00000388 <L0^A>:
 388:	0f 4c       	mov	r12,	r15	;

0000038a <.L2>:
 38a:	0f 9e       	cmp	r14,	r15	;
 38c:	01 20       	jnz	$+4      	;abs 0x390

0000038e <.Loc.111.1>:
 38e:	30 41       	ret			

00000390 <.L3>:
 390:	1f 53       	inc	r15		;

00000392 <.LVL4>:
 392:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 396:	f9 3f       	jmp	$-12     	;abs 0x38a

00000398 <__mspabi_slll_15>:
 398:	0c 5c       	rla	r12		;

0000039a <L0^A>:
 39a:	0d 6d       	rlc	r13		;

0000039c <__mspabi_slll_14>:
 39c:	0c 5c       	rla	r12		;
 39e:	0d 6d       	rlc	r13		;

000003a0 <__mspabi_slll_13>:
 3a0:	0c 5c       	rla	r12		;
 3a2:	0d 6d       	rlc	r13		;

000003a4 <__mspabi_slll_12>:
 3a4:	0c 5c       	rla	r12		;
 3a6:	0d 6d       	rlc	r13		;

000003a8 <__mspabi_slll_11>:
 3a8:	0c 5c       	rla	r12		;
 3aa:	0d 6d       	rlc	r13		;

000003ac <__mspabi_slll_10>:
 3ac:	0c 5c       	rla	r12		;
 3ae:	0d 6d       	rlc	r13		;

000003b0 <__mspabi_slll_9>:
 3b0:	0c 5c       	rla	r12		;
 3b2:	0d 6d       	rlc	r13		;

000003b4 <__mspabi_slll_8>:
 3b4:	0c 5c       	rla	r12		;
 3b6:	0d 6d       	rlc	r13		;

000003b8 <__mspabi_slll_7>:
 3b8:	0c 5c       	rla	r12		;
 3ba:	0d 6d       	rlc	r13		;

000003bc <__mspabi_slll_6>:
 3bc:	0c 5c       	rla	r12		;
 3be:	0d 6d       	rlc	r13		;

000003c0 <__mspabi_slll_5>:
 3c0:	0c 5c       	rla	r12		;
 3c2:	0d 6d       	rlc	r13		;

000003c4 <__mspabi_slll_4>:
 3c4:	0c 5c       	rla	r12		;
 3c6:	0d 6d       	rlc	r13		;

000003c8 <__mspabi_slll_3>:
 3c8:	0c 5c       	rla	r12		;
 3ca:	0d 6d       	rlc	r13		;

000003cc <__mspabi_slll_2>:
 3cc:	0c 5c       	rla	r12		;
 3ce:	0d 6d       	rlc	r13		;

000003d0 <__mspabi_slll_1>:
 3d0:	0c 5c       	rla	r12		;
 3d2:	0d 6d       	rlc	r13		;
 3d4:	30 41       	ret			

000003d6 <__mspabi_srli_15>:
 3d6:	12 c3       	clrc			
 3d8:	0c 10       	rrc	r12		;

000003da <__mspabi_srli_14>:
 3da:	12 c3       	clrc			
 3dc:	0c 10       	rrc	r12		;

000003de <__mspabi_srli_13>:
 3de:	12 c3       	clrc			
 3e0:	0c 10       	rrc	r12		;

000003e2 <__mspabi_srli_12>:
 3e2:	12 c3       	clrc			
 3e4:	0c 10       	rrc	r12		;

000003e6 <__mspabi_srli_11>:
 3e6:	12 c3       	clrc			
 3e8:	0c 10       	rrc	r12		;

000003ea <__mspabi_srli_10>:
 3ea:	12 c3       	clrc			
 3ec:	0c 10       	rrc	r12		;

000003ee <__mspabi_srli_9>:
 3ee:	12 c3       	clrc			
 3f0:	0c 10       	rrc	r12		;

000003f2 <__mspabi_srli_8>:
 3f2:	12 c3       	clrc			
 3f4:	0c 10       	rrc	r12		;

000003f6 <__mspabi_srli_7>:
 3f6:	12 c3       	clrc			
 3f8:	0c 10       	rrc	r12		;

000003fa <__mspabi_srli_6>:
 3fa:	12 c3       	clrc			
 3fc:	0c 10       	rrc	r12		;

000003fe <__mspabi_srli_5>:
 3fe:	12 c3       	clrc			
 400:	0c 10       	rrc	r12		;

00000402 <__mspabi_srli_4>:
 402:	12 c3       	clrc			
 404:	0c 10       	rrc	r12		;

00000406 <__mspabi_srli_3>:
 406:	12 c3       	clrc			
 408:	0c 10       	rrc	r12		;

0000040a <__mspabi_srli_2>:
 40a:	12 c3       	clrc			
 40c:	0c 10       	rrc	r12		;

0000040e <__mspabi_srli_1>:
 40e:	12 c3       	clrc			
 410:	0c 10       	rrc	r12		;
 412:	30 41       	ret			

Disassembly of section .stack:

00008000 <__stack_start>:
	...

