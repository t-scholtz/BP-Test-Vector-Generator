Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 7a 02 	mov	#634,	r13	;#0x027a
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 18 01 	call	#280		;#0x0118

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 2a 01 	call	#298		;#0x012a

0000001e <.LVL1>:
  1e:	b0 12 06 01 	call	#262		;#0x0106

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 c4 00 	call	#196		;#0x00c4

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
  3c:	31 80 10 00 	sub	#16,	r1	;#0x0010
  40:	b1 40 0a 00 	mov	#10,	4(r1)	;#0x000a
  44:	04 00 
  46:	81 43 06 00 	mov	#0,	6(r1)	;r3 As==00
  4a:	81 43 0c 00 	mov	#0,	12(r1)	;r3 As==00, 0x000c
  4e:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
  52:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00
  56:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
  5a:	10 3c       	jmp	$+34     	;abs 0x7c

0000005c <.L3>:
  5c:	b0 12 cc 00 	call	#204		;#0x00cc
  60:	0e 4c       	mov	r12,	r14	;
  62:	0f 4d       	mov	r13,	r15	;
  64:	1e 51 0c 00 	add	12(r1),	r14	;0x0000c
  68:	1f 61 0e 00 	addc	14(r1),	r15	;0x0000e
  6c:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
  70:	81 4f 0e 00 	mov	r15,	14(r1)	; 0x000e
  74:	91 53 08 00 	inc	8(r1)		;
  78:	81 63 0a 00 	adc	10(r1)		;

0000007c <.L2>:
  7c:	91 91 06 00 	cmp	6(r1),	10(r1)	; 0x000a
  80:	0a 00 
  82:	ec 3b       	jl	$-38     	;abs 0x5c
  84:	91 91 0a 00 	cmp	10(r1),	6(r1)	;0x0000a
  88:	06 00 
  8a:	04 20       	jnz	$+10     	;abs 0x94
  8c:	91 91 04 00 	cmp	4(r1),	8(r1)	;
  90:	08 00 
  92:	e4 2b       	jnc	$-54     	;abs 0x5c

00000094 <.L6>:
  94:	1e 41 04 00 	mov	4(r1),	r14	;
  98:	1f 41 06 00 	mov	6(r1),	r15	;
  9c:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
  a0:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
  a4:	b0 12 c2 01 	call	#450		;#0x01c2
  a8:	81 4c 00 00 	mov	r12,	0(r1)	;
  ac:	81 4d 02 00 	mov	r13,	2(r1)	;
  b0:	2c 41       	mov	@r1,	r12	;
  b2:	1d 41 02 00 	mov	2(r1),	r13	;
  b6:	b0 12 e8 00 	call	#232		;#0x00e8
  ba:	4c 43       	clr.b	r12		;
  bc:	4d 43       	clr.b	r13		;
  be:	31 50 10 00 	add	#16,	r1	;#0x0010
  c2:	30 41       	ret			

000000c4 <main>:
  c4:	b0 12 3c 00 	call	#60		;#0x003c
  c8:	4c 43       	clr.b	r12		;
  ca:	30 41       	ret			

000000cc <getchar_uart>:
  cc:	21 82       	sub	#4,	r1	;r2 As==10
  ce:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
  d2:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
  d6:	81 4c 00 00 	mov	r12,	0(r1)	;
  da:	81 4d 02 00 	mov	r13,	2(r1)	;
  de:	2c 41       	mov	@r1,	r12	;
  e0:	1d 41 02 00 	mov	2(r1),	r13	;
  e4:	21 52       	add	#4,	r1	;r2 As==10
  e6:	30 41       	ret			

000000e8 <putchar_uart>:
  e8:	21 82       	sub	#4,	r1	;r2 As==10
  ea:	81 4c 00 00 	mov	r12,	0(r1)	;
  ee:	81 4d 02 00 	mov	r13,	2(r1)	;
  f2:	2c 41       	mov	@r1,	r12	;
  f4:	1d 41 02 00 	mov	2(r1),	r13	;
  f8:	82 4c 06 00 	mov	r12,	&0x0006	;
  fc:	82 4d 08 00 	mov	r13,	&0x0008	;
 100:	03 43       	nop			
 102:	21 52       	add	#4,	r1	;r2 As==10
 104:	30 41       	ret			

00000106 <__libc_init_array>:
 106:	3c 40 00 00 	mov	#0,	r12	;

0000010a <.L2>:
 10a:	3c 90 00 00 	cmp	#0,	r12	;
 10e:	01 20       	jnz	$+4      	;abs 0x112

00000110 <.Loc.49.1>:
 110:	30 41       	ret			

00000112 <.L3>:
 112:	3d 4c       	mov	@r12+,	r13	;

00000114 <.LVL3>:
 114:	8d 12       	call	r13		;

00000116 <.LVL4>:
 116:	f9 3f       	jmp	$-12     	;abs 0x10a

00000118 <memcpy>:
 118:	0f 4c       	mov	r12,	r15	;

0000011a <L0^A>:
 11a:	0e 5d       	add	r13,	r14	;

0000011c <.L2>:
 11c:	0d 9e       	cmp	r14,	r13	;
 11e:	01 20       	jnz	$+4      	;abs 0x122

00000120 <.Loc.149.1>:
 120:	30 41       	ret			

00000122 <.L3>:
 122:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00000126 <.LVL4>:
 126:	1f 53       	inc	r15		;
 128:	f9 3f       	jmp	$-12     	;abs 0x11c

0000012a <memset>:
 12a:	0e 5c       	add	r12,	r14	;

0000012c <L0^A>:
 12c:	0f 4c       	mov	r12,	r15	;

0000012e <.L2>:
 12e:	0f 9e       	cmp	r14,	r15	;
 130:	01 20       	jnz	$+4      	;abs 0x134

00000132 <.Loc.111.1>:
 132:	30 41       	ret			

00000134 <.L3>:
 134:	1f 53       	inc	r15		;

00000136 <.LVL4>:
 136:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 13a:	f9 3f       	jmp	$-12     	;abs 0x12e

0000013c <udivmodsi4>:
 13c:	0a 12       	push	r10		;

0000013e <L0^A>:
 13e:	09 12       	push	r9		;

00000140 <.LCFI1>:
 140:	08 12       	push	r8		;

00000142 <.LCFI2>:
 142:	07 12       	push	r7		;

00000144 <.LCFI3>:
 144:	06 12       	push	r6		;

00000146 <.LCFI4>:
 146:	0a 4c       	mov	r12,	r10	;
 148:	0b 4d       	mov	r13,	r11	;

0000014a <.LVL1>:
 14a:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000014e <.LVL2>:
 14e:	58 43       	mov.b	#1,	r8	;r3 As==01
 150:	49 43       	clr.b	r9		;

00000152 <.L2>:
 152:	0f 9b       	cmp	r11,	r15	;
 154:	04 28       	jnc	$+10     	;abs 0x15e
 156:	0b 9f       	cmp	r15,	r11	;
 158:	07 20       	jnz	$+16     	;abs 0x168
 15a:	0e 9a       	cmp	r10,	r14	;
 15c:	05 2c       	jc	$+12     	;abs 0x168

0000015e <.L15>:
 15e:	3c 53       	add	#-1,	r12	;r3 As==11

00000160 <.Loc.38.1>:
 160:	0c 93       	cmp	#0,	r12	;r3 As==00
 162:	2c 24       	jz	$+90     	;abs 0x1bc

00000164 <.Loc.38.1>:
 164:	0f 93       	cmp	#0,	r15	;r3 As==00
 166:	0c 34       	jge	$+26     	;abs 0x180

00000168 <.L13>:
 168:	4c 43       	clr.b	r12		;
 16a:	4d 43       	clr.b	r13		;

0000016c <.L8>:
 16c:	07 48       	mov	r8,	r7	;
 16e:	07 d9       	bis	r9,	r7	;
 170:	07 93       	cmp	#0,	r7	;r3 As==00
 172:	13 20       	jnz	$+40     	;abs 0x19a

00000174 <.L5>:
 174:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
 178:	02 24       	jz	$+6      	;abs 0x17e
 17a:	0c 4a       	mov	r10,	r12	;
 17c:	0d 4b       	mov	r11,	r13	;

0000017e <.L1>:
 17e:	58 3f       	jmp	$-334    	;abs 0x30

00000180 <.L6>:
 180:	06 4e       	mov	r14,	r6	;
 182:	07 4f       	mov	r15,	r7	;
 184:	06 5e       	add	r14,	r6	;
 186:	07 6f       	addc	r15,	r7	;
 188:	0e 46       	mov	r6,	r14	;

0000018a <.LVL7>:
 18a:	0f 47       	mov	r7,	r15	;

0000018c <.LVL8>:
 18c:	06 48       	mov	r8,	r6	;
 18e:	07 49       	mov	r9,	r7	;
 190:	06 58       	add	r8,	r6	;
 192:	07 69       	addc	r9,	r7	;
 194:	08 46       	mov	r6,	r8	;

00000196 <.LVL9>:
 196:	09 47       	mov	r7,	r9	;

00000198 <.LVL10>:
 198:	dc 3f       	jmp	$-70     	;abs 0x152

0000019a <.L11>:
 19a:	0b 9f       	cmp	r15,	r11	;
 19c:	08 28       	jnc	$+18     	;abs 0x1ae
 19e:	0f 9b       	cmp	r11,	r15	;
 1a0:	02 20       	jnz	$+6      	;abs 0x1a6
 1a2:	0a 9e       	cmp	r14,	r10	;
 1a4:	04 28       	jnc	$+10     	;abs 0x1ae

000001a6 <.L16>:
 1a6:	0a 8e       	sub	r14,	r10	;
 1a8:	0b 7f       	subc	r15,	r11	;

000001aa <.Loc.48.1>:
 1aa:	0c d8       	bis	r8,	r12	;

000001ac <.LVL13>:
 1ac:	0d d9       	bis	r9,	r13	;

000001ae <.L9>:
 1ae:	12 c3       	clrc			
 1b0:	09 10       	rrc	r9		;
 1b2:	08 10       	rrc	r8		;

000001b4 <.Loc.51.1>:
 1b4:	12 c3       	clrc			
 1b6:	0f 10       	rrc	r15		;
 1b8:	0e 10       	rrc	r14		;
 1ba:	d8 3f       	jmp	$-78     	;abs 0x16c

000001bc <.L14>:
 1bc:	4c 43       	clr.b	r12		;
 1be:	4d 43       	clr.b	r13		;
 1c0:	d9 3f       	jmp	$-76     	;abs 0x174

000001c2 <__mspabi_divli>:
 1c2:	0a 12       	push	r10		;

000001c4 <.LCFI6>:
 1c4:	09 12       	push	r9		;

000001c6 <.LCFI7>:
 1c6:	08 12       	push	r8		;

000001c8 <.LCFI8>:
 1c8:	21 83       	decd	r1		;

000001ca <L0^A>:
 1ca:	4a 43       	clr.b	r10		;

000001cc <.Loc.64.1>:
 1cc:	0d 93       	cmp	#0,	r13	;r3 As==00
 1ce:	07 34       	jge	$+16     	;abs 0x1de

000001d0 <.Loc.66.1>:
 1d0:	48 43       	clr.b	r8		;
 1d2:	49 43       	clr.b	r9		;
 1d4:	08 8c       	sub	r12,	r8	;
 1d6:	09 7d       	subc	r13,	r9	;
 1d8:	0c 48       	mov	r8,	r12	;

000001da <.LVL20>:
 1da:	0d 49       	mov	r9,	r13	;

000001dc <.LVL21>:
 1dc:	5a 43       	mov.b	#1,	r10	;r3 As==01

000001de <.L21>:
 1de:	0f 93       	cmp	#0,	r15	;r3 As==00
 1e0:	07 34       	jge	$+16     	;abs 0x1f0

000001e2 <.Loc.72.1>:
 1e2:	48 43       	clr.b	r8		;
 1e4:	49 43       	clr.b	r9		;
 1e6:	08 8e       	sub	r14,	r8	;
 1e8:	09 7f       	subc	r15,	r9	;
 1ea:	0e 48       	mov	r8,	r14	;

000001ec <.LVL23>:
 1ec:	0f 49       	mov	r9,	r15	;

000001ee <.LVL24>:
 1ee:	1a e3       	xor	#1,	r10	;r3 As==01

000001f0 <.L23>:
 1f0:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
 1f4:	b0 12 3c 01 	call	#316		;#0x013c

000001f8 <.LVL26>:
 1f8:	0a 93       	cmp	#0,	r10	;r3 As==00
 1fa:	06 24       	jz	$+14     	;abs 0x208

000001fc <.LVL27>:
 1fc:	49 43       	clr.b	r9		;
 1fe:	4a 43       	clr.b	r10		;
 200:	09 8c       	sub	r12,	r9	;
 202:	0a 7d       	subc	r13,	r10	;
 204:	0c 49       	mov	r9,	r12	;

00000206 <.LVL28>:
 206:	0d 4a       	mov	r10,	r13	;

00000208 <.L20>:
 208:	21 53       	incd	r1		;

0000020a <.LCFI10>:
 20a:	14 3f       	jmp	$-470    	;abs 0x34

Disassembly of section .stack:

00008000 <__stack_start>:
	...

