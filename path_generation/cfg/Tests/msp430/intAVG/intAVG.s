Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 68 02 	mov	#616,	r13	;#0x0268
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 06 01 	call	#262		;#0x0106

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 18 01 	call	#280		;#0x0118

0000001e <.LVL1>:
  1e:	b0 12 f4 00 	call	#244		;#0x00f4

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
  a4:	b0 12 b0 01 	call	#432		;#0x01b0
  a8:	81 4c 00 00 	mov	r12,	0(r1)	;
  ac:	81 4d 02 00 	mov	r13,	2(r1)	;
  b0:	2c 41       	mov	@r1,	r12	;
  b2:	1d 41 02 00 	mov	2(r1),	r13	;
  b6:	b0 12 d6 00 	call	#214		;#0x00d6
  ba:	4c 43       	clr.b	r12		;
  bc:	4d 43       	clr.b	r13		;
  be:	31 50 10 00 	add	#16,	r1	;#0x0010
  c2:	30 41       	ret			

000000c4 <main>:
  c4:	b0 12 3c 00 	call	#60		;#0x003c
  c8:	4c 43       	clr.b	r12		;
  ca:	30 41       	ret			

000000cc <getchar_uart>:
  cc:	6c 43       	mov.b	#2,	r12	;r3 As==10
  ce:	1d 4c 02 00 	mov	2(r12),	r13	;
  d2:	2c 4c       	mov	@r12,	r12	;
  d4:	30 41       	ret			

000000d6 <putchar_uart>:
  d6:	21 82       	sub	#4,	r1	;r2 As==10
  d8:	81 4c 00 00 	mov	r12,	0(r1)	;
  dc:	81 4d 02 00 	mov	r13,	2(r1)	;
  e0:	7c 40 06 00 	mov.b	#6,	r12	;
  e4:	ac 41 00 00 	mov	@r1,	0(r12)	;
  e8:	9c 41 02 00 	mov	2(r1),	2(r12)	;
  ec:	02 00 
  ee:	03 43       	nop			
  f0:	21 52       	add	#4,	r1	;r2 As==10
  f2:	30 41       	ret			

000000f4 <__libc_init_array>:
  f4:	3c 40 00 00 	mov	#0,	r12	;

000000f8 <.L2>:
  f8:	3c 90 00 00 	cmp	#0,	r12	;
  fc:	01 20       	jnz	$+4      	;abs 0x100

000000fe <.Loc.49.1>:
  fe:	30 41       	ret			

00000100 <.L3>:
 100:	3d 4c       	mov	@r12+,	r13	;

00000102 <.LVL3>:
 102:	8d 12       	call	r13		;

00000104 <.LVL4>:
 104:	f9 3f       	jmp	$-12     	;abs 0xf8

00000106 <memcpy>:
 106:	0f 4c       	mov	r12,	r15	;

00000108 <L0^A>:
 108:	0e 5d       	add	r13,	r14	;

0000010a <.L2>:
 10a:	0d 9e       	cmp	r14,	r13	;
 10c:	01 20       	jnz	$+4      	;abs 0x110

0000010e <.Loc.149.1>:
 10e:	30 41       	ret			

00000110 <.L3>:
 110:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00000114 <.LVL4>:
 114:	1f 53       	inc	r15		;
 116:	f9 3f       	jmp	$-12     	;abs 0x10a

00000118 <memset>:
 118:	0e 5c       	add	r12,	r14	;

0000011a <L0^A>:
 11a:	0f 4c       	mov	r12,	r15	;

0000011c <.L2>:
 11c:	0f 9e       	cmp	r14,	r15	;
 11e:	01 20       	jnz	$+4      	;abs 0x122

00000120 <.Loc.111.1>:
 120:	30 41       	ret			

00000122 <.L3>:
 122:	1f 53       	inc	r15		;

00000124 <.LVL4>:
 124:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 128:	f9 3f       	jmp	$-12     	;abs 0x11c

0000012a <udivmodsi4>:
 12a:	0a 12       	push	r10		;

0000012c <L0^A>:
 12c:	09 12       	push	r9		;

0000012e <.LCFI1>:
 12e:	08 12       	push	r8		;

00000130 <.LCFI2>:
 130:	07 12       	push	r7		;

00000132 <.LCFI3>:
 132:	06 12       	push	r6		;

00000134 <.LCFI4>:
 134:	0a 4c       	mov	r12,	r10	;
 136:	0b 4d       	mov	r13,	r11	;

00000138 <.LVL1>:
 138:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000013c <.LVL2>:
 13c:	58 43       	mov.b	#1,	r8	;r3 As==01
 13e:	49 43       	clr.b	r9		;

00000140 <.L2>:
 140:	0f 9b       	cmp	r11,	r15	;
 142:	04 28       	jnc	$+10     	;abs 0x14c
 144:	0b 9f       	cmp	r15,	r11	;
 146:	07 20       	jnz	$+16     	;abs 0x156
 148:	0e 9a       	cmp	r10,	r14	;
 14a:	05 2c       	jc	$+12     	;abs 0x156

0000014c <.L15>:
 14c:	3c 53       	add	#-1,	r12	;r3 As==11

0000014e <.Loc.38.1>:
 14e:	0c 93       	cmp	#0,	r12	;r3 As==00
 150:	2c 24       	jz	$+90     	;abs 0x1aa

00000152 <.Loc.38.1>:
 152:	0f 93       	cmp	#0,	r15	;r3 As==00
 154:	0c 34       	jge	$+26     	;abs 0x16e

00000156 <.L13>:
 156:	4c 43       	clr.b	r12		;
 158:	4d 43       	clr.b	r13		;

0000015a <.L8>:
 15a:	07 48       	mov	r8,	r7	;
 15c:	07 d9       	bis	r9,	r7	;
 15e:	07 93       	cmp	#0,	r7	;r3 As==00
 160:	13 20       	jnz	$+40     	;abs 0x188

00000162 <.L5>:
 162:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
 166:	02 24       	jz	$+6      	;abs 0x16c
 168:	0c 4a       	mov	r10,	r12	;
 16a:	0d 4b       	mov	r11,	r13	;

0000016c <.L1>:
 16c:	61 3f       	jmp	$-316    	;abs 0x30

0000016e <.L6>:
 16e:	06 4e       	mov	r14,	r6	;
 170:	07 4f       	mov	r15,	r7	;
 172:	06 5e       	add	r14,	r6	;
 174:	07 6f       	addc	r15,	r7	;
 176:	0e 46       	mov	r6,	r14	;

00000178 <.LVL7>:
 178:	0f 47       	mov	r7,	r15	;

0000017a <.LVL8>:
 17a:	06 48       	mov	r8,	r6	;
 17c:	07 49       	mov	r9,	r7	;
 17e:	06 58       	add	r8,	r6	;
 180:	07 69       	addc	r9,	r7	;
 182:	08 46       	mov	r6,	r8	;

00000184 <.LVL9>:
 184:	09 47       	mov	r7,	r9	;

00000186 <.LVL10>:
 186:	dc 3f       	jmp	$-70     	;abs 0x140

00000188 <.L11>:
 188:	0b 9f       	cmp	r15,	r11	;
 18a:	08 28       	jnc	$+18     	;abs 0x19c
 18c:	0f 9b       	cmp	r11,	r15	;
 18e:	02 20       	jnz	$+6      	;abs 0x194
 190:	0a 9e       	cmp	r14,	r10	;
 192:	04 28       	jnc	$+10     	;abs 0x19c

00000194 <.L16>:
 194:	0a 8e       	sub	r14,	r10	;
 196:	0b 7f       	subc	r15,	r11	;

00000198 <.Loc.48.1>:
 198:	0c d8       	bis	r8,	r12	;

0000019a <.LVL13>:
 19a:	0d d9       	bis	r9,	r13	;

0000019c <.L9>:
 19c:	12 c3       	clrc			
 19e:	09 10       	rrc	r9		;
 1a0:	08 10       	rrc	r8		;

000001a2 <.Loc.51.1>:
 1a2:	12 c3       	clrc			
 1a4:	0f 10       	rrc	r15		;
 1a6:	0e 10       	rrc	r14		;
 1a8:	d8 3f       	jmp	$-78     	;abs 0x15a

000001aa <.L14>:
 1aa:	4c 43       	clr.b	r12		;
 1ac:	4d 43       	clr.b	r13		;
 1ae:	d9 3f       	jmp	$-76     	;abs 0x162

000001b0 <__mspabi_divli>:
 1b0:	0a 12       	push	r10		;

000001b2 <.LCFI6>:
 1b2:	09 12       	push	r9		;

000001b4 <.LCFI7>:
 1b4:	08 12       	push	r8		;

000001b6 <.LCFI8>:
 1b6:	21 83       	decd	r1		;

000001b8 <L0^A>:
 1b8:	4a 43       	clr.b	r10		;

000001ba <.Loc.64.1>:
 1ba:	0d 93       	cmp	#0,	r13	;r3 As==00
 1bc:	07 34       	jge	$+16     	;abs 0x1cc

000001be <.Loc.66.1>:
 1be:	48 43       	clr.b	r8		;
 1c0:	49 43       	clr.b	r9		;
 1c2:	08 8c       	sub	r12,	r8	;
 1c4:	09 7d       	subc	r13,	r9	;
 1c6:	0c 48       	mov	r8,	r12	;

000001c8 <.LVL20>:
 1c8:	0d 49       	mov	r9,	r13	;

000001ca <.LVL21>:
 1ca:	5a 43       	mov.b	#1,	r10	;r3 As==01

000001cc <.L21>:
 1cc:	0f 93       	cmp	#0,	r15	;r3 As==00
 1ce:	07 34       	jge	$+16     	;abs 0x1de

000001d0 <.Loc.72.1>:
 1d0:	48 43       	clr.b	r8		;
 1d2:	49 43       	clr.b	r9		;
 1d4:	08 8e       	sub	r14,	r8	;
 1d6:	09 7f       	subc	r15,	r9	;
 1d8:	0e 48       	mov	r8,	r14	;

000001da <.LVL23>:
 1da:	0f 49       	mov	r9,	r15	;

000001dc <.LVL24>:
 1dc:	1a e3       	xor	#1,	r10	;r3 As==01

000001de <.L23>:
 1de:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
 1e2:	b0 12 2a 01 	call	#298		;#0x012a

000001e6 <.LVL26>:
 1e6:	0a 93       	cmp	#0,	r10	;r3 As==00
 1e8:	06 24       	jz	$+14     	;abs 0x1f6

000001ea <.LVL27>:
 1ea:	49 43       	clr.b	r9		;
 1ec:	4a 43       	clr.b	r10		;
 1ee:	09 8c       	sub	r12,	r9	;
 1f0:	0a 7d       	subc	r13,	r10	;
 1f2:	0c 49       	mov	r9,	r12	;

000001f4 <.LVL28>:
 1f4:	0d 4a       	mov	r10,	r13	;

000001f6 <.L20>:
 1f6:	21 53       	incd	r1		;

000001f8 <.LCFI10>:
 1f8:	1d 3f       	jmp	$-452    	;abs 0x34

Disassembly of section .stack:

00008000 <__stack_start>:
	...

