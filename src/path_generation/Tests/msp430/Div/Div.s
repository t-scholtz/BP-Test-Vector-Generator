Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 3e 02 	mov	#574,	r13	;#0x023e
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 dc 00 	call	#220		;#0x00dc

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 ee 00 	call	#238		;#0x00ee

0000001e <.LVL1>:
  1e:	b0 12 ca 00 	call	#202		;#0x00ca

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
  68:	b0 12 86 01 	call	#390		;#0x0186
  6c:	81 4c 00 00 	mov	r12,	0(r1)	;
  70:	81 4d 02 00 	mov	r13,	2(r1)	;
  74:	2c 41       	mov	@r1,	r12	;
  76:	1d 41 02 00 	mov	2(r1),	r13	;
  7a:	b0 12 ac 00 	call	#172		;#0x00ac
  7e:	4c 43       	clr.b	r12		;
  80:	4d 43       	clr.b	r13		;
  82:	31 50 0c 00 	add	#12,	r1	;#0x000c
  86:	30 41       	ret			

00000088 <main>:
  88:	b0 12 3c 00 	call	#60		;#0x003c
  8c:	4c 43       	clr.b	r12		;
  8e:	30 41       	ret			

00000090 <getchar_uart>:
  90:	21 82       	sub	#4,	r1	;r2 As==10
  92:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
  96:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
  9a:	81 4c 00 00 	mov	r12,	0(r1)	;
  9e:	81 4d 02 00 	mov	r13,	2(r1)	;
  a2:	2c 41       	mov	@r1,	r12	;
  a4:	1d 41 02 00 	mov	2(r1),	r13	;
  a8:	21 52       	add	#4,	r1	;r2 As==10
  aa:	30 41       	ret			

000000ac <putchar_uart>:
  ac:	21 82       	sub	#4,	r1	;r2 As==10
  ae:	81 4c 00 00 	mov	r12,	0(r1)	;
  b2:	81 4d 02 00 	mov	r13,	2(r1)	;
  b6:	2c 41       	mov	@r1,	r12	;
  b8:	1d 41 02 00 	mov	2(r1),	r13	;
  bc:	82 4c 06 00 	mov	r12,	&0x0006	;
  c0:	82 4d 08 00 	mov	r13,	&0x0008	;
  c4:	03 43       	nop			
  c6:	21 52       	add	#4,	r1	;r2 As==10
  c8:	30 41       	ret			

000000ca <__libc_init_array>:
  ca:	3c 40 00 00 	mov	#0,	r12	;

000000ce <.L2>:
  ce:	3c 90 00 00 	cmp	#0,	r12	;
  d2:	01 20       	jnz	$+4      	;abs 0xd6

000000d4 <.Loc.49.1>:
  d4:	30 41       	ret			

000000d6 <.L3>:
  d6:	3d 4c       	mov	@r12+,	r13	;

000000d8 <.LVL3>:
  d8:	8d 12       	call	r13		;

000000da <.LVL4>:
  da:	f9 3f       	jmp	$-12     	;abs 0xce

000000dc <memcpy>:
  dc:	0f 4c       	mov	r12,	r15	;

000000de <L0^A>:
  de:	0e 5d       	add	r13,	r14	;

000000e0 <.L2>:
  e0:	0d 9e       	cmp	r14,	r13	;
  e2:	01 20       	jnz	$+4      	;abs 0xe6

000000e4 <.Loc.149.1>:
  e4:	30 41       	ret			

000000e6 <.L3>:
  e6:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000000ea <.LVL4>:
  ea:	1f 53       	inc	r15		;
  ec:	f9 3f       	jmp	$-12     	;abs 0xe0

000000ee <memset>:
  ee:	0e 5c       	add	r12,	r14	;

000000f0 <L0^A>:
  f0:	0f 4c       	mov	r12,	r15	;

000000f2 <.L2>:
  f2:	0f 9e       	cmp	r14,	r15	;
  f4:	01 20       	jnz	$+4      	;abs 0xf8

000000f6 <.Loc.111.1>:
  f6:	30 41       	ret			

000000f8 <.L3>:
  f8:	1f 53       	inc	r15		;

000000fa <.LVL4>:
  fa:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
  fe:	f9 3f       	jmp	$-12     	;abs 0xf2

00000100 <udivmodsi4>:
 100:	0a 12       	push	r10		;

00000102 <L0^A>:
 102:	09 12       	push	r9		;

00000104 <.LCFI1>:
 104:	08 12       	push	r8		;

00000106 <.LCFI2>:
 106:	07 12       	push	r7		;

00000108 <.LCFI3>:
 108:	06 12       	push	r6		;

0000010a <.LCFI4>:
 10a:	0a 4c       	mov	r12,	r10	;
 10c:	0b 4d       	mov	r13,	r11	;

0000010e <.LVL1>:
 10e:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00000112 <.LVL2>:
 112:	58 43       	mov.b	#1,	r8	;r3 As==01
 114:	49 43       	clr.b	r9		;

00000116 <.L2>:
 116:	0f 9b       	cmp	r11,	r15	;
 118:	04 28       	jnc	$+10     	;abs 0x122
 11a:	0b 9f       	cmp	r15,	r11	;
 11c:	07 20       	jnz	$+16     	;abs 0x12c
 11e:	0e 9a       	cmp	r10,	r14	;
 120:	05 2c       	jc	$+12     	;abs 0x12c

00000122 <.L15>:
 122:	3c 53       	add	#-1,	r12	;r3 As==11

00000124 <.Loc.38.1>:
 124:	0c 93       	cmp	#0,	r12	;r3 As==00
 126:	2c 24       	jz	$+90     	;abs 0x180

00000128 <.Loc.38.1>:
 128:	0f 93       	cmp	#0,	r15	;r3 As==00
 12a:	0c 34       	jge	$+26     	;abs 0x144

0000012c <.L13>:
 12c:	4c 43       	clr.b	r12		;
 12e:	4d 43       	clr.b	r13		;

00000130 <.L8>:
 130:	07 48       	mov	r8,	r7	;
 132:	07 d9       	bis	r9,	r7	;
 134:	07 93       	cmp	#0,	r7	;r3 As==00
 136:	13 20       	jnz	$+40     	;abs 0x15e

00000138 <.L5>:
 138:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
 13c:	02 24       	jz	$+6      	;abs 0x142
 13e:	0c 4a       	mov	r10,	r12	;
 140:	0d 4b       	mov	r11,	r13	;

00000142 <.L1>:
 142:	76 3f       	jmp	$-274    	;abs 0x30

00000144 <.L6>:
 144:	06 4e       	mov	r14,	r6	;
 146:	07 4f       	mov	r15,	r7	;
 148:	06 5e       	add	r14,	r6	;
 14a:	07 6f       	addc	r15,	r7	;
 14c:	0e 46       	mov	r6,	r14	;

0000014e <.LVL7>:
 14e:	0f 47       	mov	r7,	r15	;

00000150 <.LVL8>:
 150:	06 48       	mov	r8,	r6	;
 152:	07 49       	mov	r9,	r7	;
 154:	06 58       	add	r8,	r6	;
 156:	07 69       	addc	r9,	r7	;
 158:	08 46       	mov	r6,	r8	;

0000015a <.LVL9>:
 15a:	09 47       	mov	r7,	r9	;

0000015c <.LVL10>:
 15c:	dc 3f       	jmp	$-70     	;abs 0x116

0000015e <.L11>:
 15e:	0b 9f       	cmp	r15,	r11	;
 160:	08 28       	jnc	$+18     	;abs 0x172
 162:	0f 9b       	cmp	r11,	r15	;
 164:	02 20       	jnz	$+6      	;abs 0x16a
 166:	0a 9e       	cmp	r14,	r10	;
 168:	04 28       	jnc	$+10     	;abs 0x172

0000016a <.L16>:
 16a:	0a 8e       	sub	r14,	r10	;
 16c:	0b 7f       	subc	r15,	r11	;

0000016e <.Loc.48.1>:
 16e:	0c d8       	bis	r8,	r12	;

00000170 <.LVL13>:
 170:	0d d9       	bis	r9,	r13	;

00000172 <.L9>:
 172:	12 c3       	clrc			
 174:	09 10       	rrc	r9		;
 176:	08 10       	rrc	r8		;

00000178 <.Loc.51.1>:
 178:	12 c3       	clrc			
 17a:	0f 10       	rrc	r15		;
 17c:	0e 10       	rrc	r14		;
 17e:	d8 3f       	jmp	$-78     	;abs 0x130

00000180 <.L14>:
 180:	4c 43       	clr.b	r12		;
 182:	4d 43       	clr.b	r13		;
 184:	d9 3f       	jmp	$-76     	;abs 0x138

00000186 <__mspabi_divli>:
 186:	0a 12       	push	r10		;

00000188 <.LCFI6>:
 188:	09 12       	push	r9		;

0000018a <.LCFI7>:
 18a:	08 12       	push	r8		;

0000018c <.LCFI8>:
 18c:	21 83       	decd	r1		;

0000018e <L0^A>:
 18e:	4a 43       	clr.b	r10		;

00000190 <.Loc.64.1>:
 190:	0d 93       	cmp	#0,	r13	;r3 As==00
 192:	07 34       	jge	$+16     	;abs 0x1a2

00000194 <.Loc.66.1>:
 194:	48 43       	clr.b	r8		;
 196:	49 43       	clr.b	r9		;
 198:	08 8c       	sub	r12,	r8	;
 19a:	09 7d       	subc	r13,	r9	;
 19c:	0c 48       	mov	r8,	r12	;

0000019e <.LVL20>:
 19e:	0d 49       	mov	r9,	r13	;

000001a0 <.LVL21>:
 1a0:	5a 43       	mov.b	#1,	r10	;r3 As==01

000001a2 <.L21>:
 1a2:	0f 93       	cmp	#0,	r15	;r3 As==00
 1a4:	07 34       	jge	$+16     	;abs 0x1b4

000001a6 <.Loc.72.1>:
 1a6:	48 43       	clr.b	r8		;
 1a8:	49 43       	clr.b	r9		;
 1aa:	08 8e       	sub	r14,	r8	;
 1ac:	09 7f       	subc	r15,	r9	;
 1ae:	0e 48       	mov	r8,	r14	;

000001b0 <.LVL23>:
 1b0:	0f 49       	mov	r9,	r15	;

000001b2 <.LVL24>:
 1b2:	1a e3       	xor	#1,	r10	;r3 As==01

000001b4 <.L23>:
 1b4:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
 1b8:	b0 12 00 01 	call	#256		;#0x0100

000001bc <.LVL26>:
 1bc:	0a 93       	cmp	#0,	r10	;r3 As==00
 1be:	06 24       	jz	$+14     	;abs 0x1cc

000001c0 <.LVL27>:
 1c0:	49 43       	clr.b	r9		;
 1c2:	4a 43       	clr.b	r10		;
 1c4:	09 8c       	sub	r12,	r9	;
 1c6:	0a 7d       	subc	r13,	r10	;
 1c8:	0c 49       	mov	r9,	r12	;

000001ca <.LVL28>:
 1ca:	0d 4a       	mov	r10,	r13	;

000001cc <.L20>:
 1cc:	21 53       	incd	r1		;

000001ce <.LCFI10>:
 1ce:	32 3f       	jmp	$-410    	;abs 0x34

Disassembly of section .stack:

00008000 <__stack_start>:
	...

