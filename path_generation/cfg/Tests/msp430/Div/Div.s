Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 2c 02 	mov	#556,	r13	;#0x022c
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 ca 00 	call	#202		;#0x00ca

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 dc 00 	call	#220		;#0x00dc

0000001e <.LVL1>:
  1e:	b0 12 b8 00 	call	#184		;#0x00b8

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 88 00 	call	#136		;#0x0088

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
  3c:	31 80 0c 00 	sub	#12,	r1	;#0x000c
  40:	b0 12 90 00 	call	#144		;#0x0090
  44:	81 4c 08 00 	mov	r12,	8(r1)	;
  48:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
  4c:	b0 12 90 00 	call	#144		;#0x0090
  50:	81 4c 04 00 	mov	r12,	4(r1)	;
  54:	81 4d 06 00 	mov	r13,	6(r1)	;
  58:	1e 41 04 00 	mov	4(r1),	r14	;
  5c:	1f 41 06 00 	mov	6(r1),	r15	;
  60:	1c 41 08 00 	mov	8(r1),	r12	;
  64:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
  68:	b0 12 74 01 	call	#372		;#0x0174
  6c:	81 4c 00 00 	mov	r12,	0(r1)	;
  70:	81 4d 02 00 	mov	r13,	2(r1)	;
  74:	2c 41       	mov	@r1,	r12	;
  76:	1d 41 02 00 	mov	2(r1),	r13	;
  7a:	b0 12 9a 00 	call	#154		;#0x009a
  7e:	4c 43       	clr.b	r12		;
  80:	4d 43       	clr.b	r13		;
  82:	31 50 0c 00 	add	#12,	r1	;#0x000c
  86:	30 41       	ret			

00000088 <main>:
  88:	b0 12 3c 00 	call	#60		;#0x003c
  8c:	4c 43       	clr.b	r12		;
  8e:	30 41       	ret			

00000090 <getchar_uart>:
  90:	6c 43       	mov.b	#2,	r12	;r3 As==10
  92:	1d 4c 02 00 	mov	2(r12),	r13	;
  96:	2c 4c       	mov	@r12,	r12	;
  98:	30 41       	ret			

0000009a <putchar_uart>:
  9a:	21 82       	sub	#4,	r1	;r2 As==10
  9c:	81 4c 00 00 	mov	r12,	0(r1)	;
  a0:	81 4d 02 00 	mov	r13,	2(r1)	;
  a4:	7c 40 06 00 	mov.b	#6,	r12	;
  a8:	ac 41 00 00 	mov	@r1,	0(r12)	;
  ac:	9c 41 02 00 	mov	2(r1),	2(r12)	;
  b0:	02 00 
  b2:	03 43       	nop			
  b4:	21 52       	add	#4,	r1	;r2 As==10
  b6:	30 41       	ret			

000000b8 <__libc_init_array>:
  b8:	3c 40 00 00 	mov	#0,	r12	;

000000bc <.L2>:
  bc:	3c 90 00 00 	cmp	#0,	r12	;
  c0:	01 20       	jnz	$+4      	;abs 0xc4

000000c2 <.Loc.49.1>:
  c2:	30 41       	ret			

000000c4 <.L3>:
  c4:	3d 4c       	mov	@r12+,	r13	;

000000c6 <.LVL3>:
  c6:	8d 12       	call	r13		;

000000c8 <.LVL4>:
  c8:	f9 3f       	jmp	$-12     	;abs 0xbc

000000ca <memcpy>:
  ca:	0f 4c       	mov	r12,	r15	;

000000cc <L0^A>:
  cc:	0e 5d       	add	r13,	r14	;

000000ce <.L2>:
  ce:	0d 9e       	cmp	r14,	r13	;
  d0:	01 20       	jnz	$+4      	;abs 0xd4

000000d2 <.Loc.149.1>:
  d2:	30 41       	ret			

000000d4 <.L3>:
  d4:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000000d8 <.LVL4>:
  d8:	1f 53       	inc	r15		;
  da:	f9 3f       	jmp	$-12     	;abs 0xce

000000dc <memset>:
  dc:	0e 5c       	add	r12,	r14	;

000000de <L0^A>:
  de:	0f 4c       	mov	r12,	r15	;

000000e0 <.L2>:
  e0:	0f 9e       	cmp	r14,	r15	;
  e2:	01 20       	jnz	$+4      	;abs 0xe6

000000e4 <.Loc.111.1>:
  e4:	30 41       	ret			

000000e6 <.L3>:
  e6:	1f 53       	inc	r15		;

000000e8 <.LVL4>:
  e8:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
  ec:	f9 3f       	jmp	$-12     	;abs 0xe0

000000ee <udivmodsi4>:
  ee:	0a 12       	push	r10		;

000000f0 <L0^A>:
  f0:	09 12       	push	r9		;

000000f2 <.LCFI1>:
  f2:	08 12       	push	r8		;

000000f4 <.LCFI2>:
  f4:	07 12       	push	r7		;

000000f6 <.LCFI3>:
  f6:	06 12       	push	r6		;

000000f8 <.LCFI4>:
  f8:	0a 4c       	mov	r12,	r10	;
  fa:	0b 4d       	mov	r13,	r11	;

000000fc <.LVL1>:
  fc:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00000100 <.LVL2>:
 100:	58 43       	mov.b	#1,	r8	;r3 As==01
 102:	49 43       	clr.b	r9		;

00000104 <.L2>:
 104:	0f 9b       	cmp	r11,	r15	;
 106:	04 28       	jnc	$+10     	;abs 0x110
 108:	0b 9f       	cmp	r15,	r11	;
 10a:	07 20       	jnz	$+16     	;abs 0x11a
 10c:	0e 9a       	cmp	r10,	r14	;
 10e:	05 2c       	jc	$+12     	;abs 0x11a

00000110 <.L15>:
 110:	3c 53       	add	#-1,	r12	;r3 As==11

00000112 <.Loc.38.1>:
 112:	0c 93       	cmp	#0,	r12	;r3 As==00
 114:	2c 24       	jz	$+90     	;abs 0x16e

00000116 <.Loc.38.1>:
 116:	0f 93       	cmp	#0,	r15	;r3 As==00
 118:	0c 34       	jge	$+26     	;abs 0x132

0000011a <.L13>:
 11a:	4c 43       	clr.b	r12		;
 11c:	4d 43       	clr.b	r13		;

0000011e <.L8>:
 11e:	07 48       	mov	r8,	r7	;
 120:	07 d9       	bis	r9,	r7	;
 122:	07 93       	cmp	#0,	r7	;r3 As==00
 124:	13 20       	jnz	$+40     	;abs 0x14c

00000126 <.L5>:
 126:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
 12a:	02 24       	jz	$+6      	;abs 0x130
 12c:	0c 4a       	mov	r10,	r12	;
 12e:	0d 4b       	mov	r11,	r13	;

00000130 <.L1>:
 130:	7f 3f       	jmp	$-256    	;abs 0x30

00000132 <.L6>:
 132:	06 4e       	mov	r14,	r6	;
 134:	07 4f       	mov	r15,	r7	;
 136:	06 5e       	add	r14,	r6	;
 138:	07 6f       	addc	r15,	r7	;
 13a:	0e 46       	mov	r6,	r14	;

0000013c <.LVL7>:
 13c:	0f 47       	mov	r7,	r15	;

0000013e <.LVL8>:
 13e:	06 48       	mov	r8,	r6	;
 140:	07 49       	mov	r9,	r7	;
 142:	06 58       	add	r8,	r6	;
 144:	07 69       	addc	r9,	r7	;
 146:	08 46       	mov	r6,	r8	;

00000148 <.LVL9>:
 148:	09 47       	mov	r7,	r9	;

0000014a <.LVL10>:
 14a:	dc 3f       	jmp	$-70     	;abs 0x104

0000014c <.L11>:
 14c:	0b 9f       	cmp	r15,	r11	;
 14e:	08 28       	jnc	$+18     	;abs 0x160
 150:	0f 9b       	cmp	r11,	r15	;
 152:	02 20       	jnz	$+6      	;abs 0x158
 154:	0a 9e       	cmp	r14,	r10	;
 156:	04 28       	jnc	$+10     	;abs 0x160

00000158 <.L16>:
 158:	0a 8e       	sub	r14,	r10	;
 15a:	0b 7f       	subc	r15,	r11	;

0000015c <.Loc.48.1>:
 15c:	0c d8       	bis	r8,	r12	;

0000015e <.LVL13>:
 15e:	0d d9       	bis	r9,	r13	;

00000160 <.L9>:
 160:	12 c3       	clrc			
 162:	09 10       	rrc	r9		;
 164:	08 10       	rrc	r8		;

00000166 <.Loc.51.1>:
 166:	12 c3       	clrc			
 168:	0f 10       	rrc	r15		;
 16a:	0e 10       	rrc	r14		;
 16c:	d8 3f       	jmp	$-78     	;abs 0x11e

0000016e <.L14>:
 16e:	4c 43       	clr.b	r12		;
 170:	4d 43       	clr.b	r13		;
 172:	d9 3f       	jmp	$-76     	;abs 0x126

00000174 <__mspabi_divli>:
 174:	0a 12       	push	r10		;

00000176 <.LCFI6>:
 176:	09 12       	push	r9		;

00000178 <.LCFI7>:
 178:	08 12       	push	r8		;

0000017a <.LCFI8>:
 17a:	21 83       	decd	r1		;

0000017c <L0^A>:
 17c:	4a 43       	clr.b	r10		;

0000017e <.Loc.64.1>:
 17e:	0d 93       	cmp	#0,	r13	;r3 As==00
 180:	07 34       	jge	$+16     	;abs 0x190

00000182 <.Loc.66.1>:
 182:	48 43       	clr.b	r8		;
 184:	49 43       	clr.b	r9		;
 186:	08 8c       	sub	r12,	r8	;
 188:	09 7d       	subc	r13,	r9	;
 18a:	0c 48       	mov	r8,	r12	;

0000018c <.LVL20>:
 18c:	0d 49       	mov	r9,	r13	;

0000018e <.LVL21>:
 18e:	5a 43       	mov.b	#1,	r10	;r3 As==01

00000190 <.L21>:
 190:	0f 93       	cmp	#0,	r15	;r3 As==00
 192:	07 34       	jge	$+16     	;abs 0x1a2

00000194 <.Loc.72.1>:
 194:	48 43       	clr.b	r8		;
 196:	49 43       	clr.b	r9		;
 198:	08 8e       	sub	r14,	r8	;
 19a:	09 7f       	subc	r15,	r9	;
 19c:	0e 48       	mov	r8,	r14	;

0000019e <.LVL23>:
 19e:	0f 49       	mov	r9,	r15	;

000001a0 <.LVL24>:
 1a0:	1a e3       	xor	#1,	r10	;r3 As==01

000001a2 <.L23>:
 1a2:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
 1a6:	b0 12 ee 00 	call	#238		;#0x00ee

000001aa <.LVL26>:
 1aa:	0a 93       	cmp	#0,	r10	;r3 As==00
 1ac:	06 24       	jz	$+14     	;abs 0x1ba

000001ae <.LVL27>:
 1ae:	49 43       	clr.b	r9		;
 1b0:	4a 43       	clr.b	r10		;
 1b2:	09 8c       	sub	r12,	r9	;
 1b4:	0a 7d       	subc	r13,	r10	;
 1b6:	0c 49       	mov	r9,	r12	;

000001b8 <.LVL28>:
 1b8:	0d 4a       	mov	r10,	r13	;

000001ba <.L20>:
 1ba:	21 53       	incd	r1		;

000001bc <.LCFI10>:
 1bc:	3b 3f       	jmp	$-392    	;abs 0x34

Disassembly of section .stack:

00008000 <__stack_start>:
	...

