Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 bc 02 	mov	#700,	r13	;#0x02bc
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 5a 02 	call	#602		;#0x025a

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 6c 02 	call	#620		;#0x026c

0000001e <.LVL1>:
  1e:	b0 12 48 02 	call	#584		;#0x0248

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 18 02 	call	#536		;#0x0218

0000002a <.L2>:
  2a:	ff 3f       	jmp	$+0      	;abs 0x2a

0000002c <insertionSort>:
  2c:	31 80   	sub	#18,	r1	;#0x0012

0000002e <L0^A>:
  2e:	12 00       	mova	@r0+,	r2	;
  30:	81 4c 04 00 	mov	r12,	4(r1)	;
  34:	81 4d 00 00 	mov	r13,	0(r1)	;
  38:	81 4e 02 00 	mov	r14,	2(r1)	;
  3c:	91 43 0e 00 	mov	#1,	14(r1)	;r3 As==01, 0x000e
  40:	81 43 10 00 	mov	#0,	16(r1)	;r3 As==00, 0x0010
  44:	55 3c       	jmp	$+172    	;abs 0xf0

00000046 <.L8>:
  46:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
  4a:	0c 5c       	rla	r12		;
  4c:	0c 5c       	rla	r12		;
  4e:	1c 51 04 00 	add	4(r1),	r12	;
  52:	a1 4c 06 00 	mov	@r12,	6(r1)	;
  56:	91 4c 02 00 	mov	2(r12),	8(r1)	;
  5a:	08 00 
  5c:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
  60:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
  64:	3c 53       	add	#-1,	r12	;r3 As==11
  66:	3d 63       	addc	#-1,	r13	;r3 As==11
  68:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
  6c:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
  70:	19 3c       	jmp	$+52     	;abs 0xa4

00000072 <.L6>:
  72:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
  76:	0c 5c       	rla	r12		;
  78:	0c 5c       	rla	r12		;
  7a:	1c 51 04 00 	add	4(r1),	r12	;
  7e:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
  82:	1d 53       	inc	r13		;
  84:	0d 5d       	rla	r13		;
  86:	0d 5d       	rla	r13		;
  88:	1e 41 04 00 	mov	4(r1),	r14	;
  8c:	0e 5d       	add	r13,	r14	;
  8e:	1d 4c 02 00 	mov	2(r12),	r13	;
  92:	2c 4c       	mov	@r12,	r12	;
  94:	8e 4c 00 00 	mov	r12,	0(r14)	;
  98:	8e 4d 02 00 	mov	r13,	2(r14)	;
  9c:	b1 53 0a 00 	add	#-1,	10(r1)	;r3 As==11, 0x000a
  a0:	b1 63 0c 00 	addc	#-1,	12(r1)	;r3 As==11, 0x000c

000000a4 <.L3>:
  a4:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
  a8:	12 38       	jl	$+38     	;abs 0xce
  aa:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
  ae:	0c 5c       	rla	r12		;
  b0:	0c 5c       	rla	r12		;
  b2:	1c 51 04 00 	add	4(r1),	r12	;
  b6:	1d 4c 02 00 	mov	2(r12),	r13	;
  ba:	2c 4c       	mov	@r12,	r12	;
  bc:	81 9d 08 00 	cmp	r13,	8(r1)	;
  c0:	d8 3b       	jl	$-78     	;abs 0x72
  c2:	81 9d 08 00 	cmp	r13,	8(r1)	;
  c6:	03 20       	jnz	$+8      	;abs 0xce
  c8:	81 9c 06 00 	cmp	r12,	6(r1)	;
  cc:	d2 2b       	jnc	$-90     	;abs 0x72

000000ce <.L4>:
  ce:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
  d2:	1c 53       	inc	r12		;
  d4:	0c 5c       	rla	r12		;
  d6:	0c 5c       	rla	r12		;
  d8:	1c 51 04 00 	add	4(r1),	r12	;
  dc:	9c 41 06 00 	mov	6(r1),	0(r12)	;
  e0:	00 00 
  e2:	9c 41 08 00 	mov	8(r1),	2(r12)	;
  e6:	02 00 
  e8:	91 53 0e 00 	inc	14(r1)		;
  ec:	81 63 10 00 	adc	16(r1)		;

000000f0 <.L2>:
  f0:	91 91 02 00 	cmp	2(r1),	16(r1)	; 0x0010
  f4:	10 00 
  f6:	a7 3b       	jl	$-176    	;abs 0x46
  f8:	91 91 10 00 	cmp	16(r1),	2(r1)	;0x00010
  fc:	02 00 
  fe:	03 20       	jnz	$+8      	;abs 0x106
 100:	a1 91 0e 00 	cmp	@r1,	14(r1)	; 0x000e
 104:	a0 2b       	jnc	$-190    	;abs 0x46

00000106 <.L10>:
 106:	03 43       	nop			
 108:	31 50 12 00 	add	#18,	r1	;#0x0012
 10c:	30 41       	ret			

0000010e <benchmark_main>:
 10e:	0a 12       	push	r10		;
 110:	09 12       	push	r9		;
 112:	08 12       	push	r8		;
 114:	07 12       	push	r7		;
 116:	04 12       	push	r4		;
 118:	04 41       	mov	r1,	r4	;
 11a:	31 80 0c 00 	sub	#12,	r1	;#0x000c
 11e:	07 41       	mov	r1,	r7	;
 120:	0c 41       	mov	r1,	r12	;
 122:	0a 4c       	mov	r12,	r10	;
 124:	a4 42 f8 ff 	mov	#4,	-8(r4)	;r2 As==10, 0xfff8
 128:	84 43 fa ff 	mov	#0,	-6(r4)	;r3 As==00, 0xfffa
 12c:	18 44 f8 ff 	mov	-8(r4),	r8	;
 130:	19 44 fa ff 	mov	-6(r4),	r9	;
 134:	0c 48       	mov	r8,	r12	;
 136:	3c 53       	add	#-1,	r12	;r3 As==11
 138:	84 4c f6 ff 	mov	r12,	-10(r4)	; 0xfff6
 13c:	0c 48       	mov	r8,	r12	;
 13e:	0d 43       	clr	r13		;
 140:	b0 12 a6 02 	call	#678		;#0x02a6
 144:	0c 48       	mov	r8,	r12	;
 146:	0d 43       	clr	r13		;
 148:	b0 12 a6 02 	call	#678		;#0x02a6
 14c:	0c 48       	mov	r8,	r12	;
 14e:	0c 5c       	rla	r12		;
 150:	0c 5c       	rla	r12		;
 152:	1c 53       	inc	r12		;
 154:	12 c3       	clrc			
 156:	0c 10       	rrc	r12		;
 158:	0c 5c       	rla	r12		;
 15a:	01 8c       	sub	r12,	r1	;
 15c:	0c 41       	mov	r1,	r12	;
 15e:	1c 53       	inc	r12		;
 160:	12 c3       	clrc			
 162:	0c 10       	rrc	r12		;
 164:	0c 5c       	rla	r12		;
 166:	84 4c f4 ff 	mov	r12,	-12(r4)	; 0xfff4
 16a:	84 43 fc ff 	mov	#0,	-4(r4)	;r3 As==00, 0xfffc
 16e:	84 43 fe ff 	mov	#0,	-2(r4)	;r3 As==00, 0xfffe
 172:	11 3c       	jmp	$+36     	;abs 0x196

00000174 <.L13>:
 174:	b0 12 20 02 	call	#544		;#0x0220
 178:	1f 44 f4 ff 	mov	-12(r4),r15	;0xfffffff4
 17c:	1e 44 fc ff 	mov	-4(r4),	r14	;
 180:	0e 5e       	rla	r14		;
 182:	0e 5e       	rla	r14		;
 184:	0e 5f       	add	r15,	r14	;
 186:	8e 4c 00 00 	mov	r12,	0(r14)	;
 18a:	8e 4d 02 00 	mov	r13,	2(r14)	;
 18e:	94 53 fc ff 	inc	-4(r4)		;
 192:	84 63 fe ff 	adc	-2(r4)		;

00000196 <.L12>:
 196:	94 94 fa ff 	cmp	-6(r4),	-2(r4)	; 0xfffe
 19a:	fe ff 
 19c:	eb 3b       	jl	$-40     	;abs 0x174
 19e:	94 94 fe ff 	cmp	-2(r4),	-6(r4)	; 0xfffa
 1a2:	fa ff 
 1a4:	04 20       	jnz	$+10     	;abs 0x1ae
 1a6:	94 94 f8 ff 	cmp	-8(r4),	-4(r4)	; 0xfffc
 1aa:	fc ff 
 1ac:	e3 2b       	jnc	$-56     	;abs 0x174

000001ae <.L19>:
 1ae:	1c 44 f4 ff 	mov	-12(r4),r12	;0xfffffff4
 1b2:	1d 44 f8 ff 	mov	-8(r4),	r13	;
 1b6:	1e 44 fa ff 	mov	-6(r4),	r14	;
 1ba:	b0 12 2c 00 	call	#44		;#0x002c
 1be:	84 43 fc ff 	mov	#0,	-4(r4)	;r3 As==00, 0xfffc
 1c2:	84 43 fe ff 	mov	#0,	-2(r4)	;r3 As==00, 0xfffe
 1c6:	10 3c       	jmp	$+34     	;abs 0x1e8

000001c8 <.L16>:
 1c8:	1d 44 f4 ff 	mov	-12(r4),r13	;0xfffffff4
 1cc:	1c 44 fc ff 	mov	-4(r4),	r12	;
 1d0:	0c 5c       	rla	r12		;
 1d2:	0c 5c       	rla	r12		;
 1d4:	0c 5d       	add	r13,	r12	;
 1d6:	1d 4c 02 00 	mov	2(r12),	r13	;
 1da:	2c 4c       	mov	@r12,	r12	;
 1dc:	b0 12 2a 02 	call	#554		;#0x022a
 1e0:	94 53 fc ff 	inc	-4(r4)		;
 1e4:	84 63 fe ff 	adc	-2(r4)		;

000001e8 <.L15>:
 1e8:	94 94 fa ff 	cmp	-6(r4),	-2(r4)	; 0xfffe
 1ec:	fe ff 
 1ee:	ec 3b       	jl	$-38     	;abs 0x1c8
 1f0:	94 94 fe ff 	cmp	-2(r4),	-6(r4)	; 0xfffa
 1f4:	fa ff 
 1f6:	04 20       	jnz	$+10     	;abs 0x200
 1f8:	94 94 f8 ff 	cmp	-8(r4),	-4(r4)	; 0xfffc
 1fc:	fc ff 
 1fe:	e4 2b       	jnc	$-54     	;abs 0x1c8

00000200 <.L20>:
 200:	4c 43       	clr.b	r12		;
 202:	4d 43       	clr.b	r13		;
 204:	01 4a       	mov	r10,	r1	;
 206:	01 47       	mov	r7,	r1	;
 208:	31 50 0c 00 	add	#12,	r1	;#0x000c
 20c:	34 41       	pop	r4		;
 20e:	37 41       	pop	r7		;
 210:	38 41       	pop	r8		;
 212:	39 41       	pop	r9		;
 214:	3a 41       	pop	r10		;
 216:	30 41       	ret			

00000218 <main>:
 218:	b0 12 0e 01 	call	#270		;#0x010e
 21c:	4c 43       	clr.b	r12		;
 21e:	30 41       	ret			

00000220 <getchar_uart>:
 220:	6c 43       	mov.b	#2,	r12	;r3 As==10
 222:	1d 4c 02 00 	mov	2(r12),	r13	;
 226:	2c 4c       	mov	@r12,	r12	;
 228:	30 41       	ret			

0000022a <putchar_uart>:
 22a:	21 82       	sub	#4,	r1	;r2 As==10
 22c:	81 4c 00 00 	mov	r12,	0(r1)	;
 230:	81 4d 02 00 	mov	r13,	2(r1)	;
 234:	7c 40 06 00 	mov.b	#6,	r12	;
 238:	ac 41 00 00 	mov	@r1,	0(r12)	;
 23c:	9c 41 02 00 	mov	2(r1),	2(r12)	;
 240:	02 00 
 242:	03 43       	nop			
 244:	21 52       	add	#4,	r1	;r2 As==10
 246:	30 41       	ret			

00000248 <__libc_init_array>:
 248:	3c 40 00 00 	mov	#0,	r12	;

0000024c <.L2>:
 24c:	3c 90 00 00 	cmp	#0,	r12	;
 250:	01 20       	jnz	$+4      	;abs 0x254

00000252 <.Loc.49.1>:
 252:	30 41       	ret			

00000254 <.L3>:
 254:	3d 4c       	mov	@r12+,	r13	;

00000256 <.LVL3>:
 256:	8d 12       	call	r13		;

00000258 <.LVL4>:
 258:	f9 3f       	jmp	$-12     	;abs 0x24c

0000025a <memcpy>:
 25a:	0f 4c       	mov	r12,	r15	;

0000025c <L0^A>:
 25c:	0e 5d       	add	r13,	r14	;

0000025e <.L2>:
 25e:	0d 9e       	cmp	r14,	r13	;
 260:	01 20       	jnz	$+4      	;abs 0x264

00000262 <.Loc.149.1>:
 262:	30 41       	ret			

00000264 <.L3>:
 264:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00000268 <.LVL4>:
 268:	1f 53       	inc	r15		;
 26a:	f9 3f       	jmp	$-12     	;abs 0x25e

0000026c <memset>:
 26c:	0e 5c       	add	r12,	r14	;

0000026e <L0^A>:
 26e:	0f 4c       	mov	r12,	r15	;

00000270 <.L2>:
 270:	0f 9e       	cmp	r14,	r15	;
 272:	01 20       	jnz	$+4      	;abs 0x276

00000274 <.Loc.111.1>:
 274:	30 41       	ret			

00000276 <.L3>:
 276:	1f 53       	inc	r15		;

00000278 <.LVL4>:
 278:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 27c:	f9 3f       	jmp	$-12     	;abs 0x270

0000027e <__mspabi_slll_15>:
 27e:	0c 5c       	rla	r12		;

00000280 <L0^A>:
 280:	0d 6d       	rlc	r13		;

00000282 <__mspabi_slll_14>:
 282:	0c 5c       	rla	r12		;
 284:	0d 6d       	rlc	r13		;

00000286 <__mspabi_slll_13>:
 286:	0c 5c       	rla	r12		;
 288:	0d 6d       	rlc	r13		;

0000028a <__mspabi_slll_12>:
 28a:	0c 5c       	rla	r12		;
 28c:	0d 6d       	rlc	r13		;

0000028e <__mspabi_slll_11>:
 28e:	0c 5c       	rla	r12		;
 290:	0d 6d       	rlc	r13		;

00000292 <__mspabi_slll_10>:
 292:	0c 5c       	rla	r12		;
 294:	0d 6d       	rlc	r13		;

00000296 <__mspabi_slll_9>:
 296:	0c 5c       	rla	r12		;
 298:	0d 6d       	rlc	r13		;

0000029a <__mspabi_slll_8>:
 29a:	0c 5c       	rla	r12		;
 29c:	0d 6d       	rlc	r13		;

0000029e <__mspabi_slll_7>:
 29e:	0c 5c       	rla	r12		;
 2a0:	0d 6d       	rlc	r13		;

000002a2 <__mspabi_slll_6>:
 2a2:	0c 5c       	rla	r12		;
 2a4:	0d 6d       	rlc	r13		;

000002a6 <__mspabi_slll_5>:
 2a6:	0c 5c       	rla	r12		;
 2a8:	0d 6d       	rlc	r13		;

000002aa <__mspabi_slll_4>:
 2aa:	0c 5c       	rla	r12		;
 2ac:	0d 6d       	rlc	r13		;

000002ae <__mspabi_slll_3>:
 2ae:	0c 5c       	rla	r12		;
 2b0:	0d 6d       	rlc	r13		;

000002b2 <__mspabi_slll_2>:
 2b2:	0c 5c       	rla	r12		;
 2b4:	0d 6d       	rlc	r13		;

000002b6 <__mspabi_slll_1>:
 2b6:	0c 5c       	rla	r12		;
 2b8:	0d 6d       	rlc	r13		;
 2ba:	30 41       	ret			

Disassembly of section .stack:

00008000 <__stack_start>:
	...

