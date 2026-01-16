Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 38 01 	mov	#312,	r13	;#0x0138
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
  68:	b0 12 ee 00 	call	#238		;#0x00ee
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

000000ee <__mspabi_mpyl>:
  ee:	0a 12       	push	r10		;

000000f0 <L0^A>:
  f0:	09 12       	push	r9		;

000000f2 <.LCFI11>:
  f2:	08 12       	push	r8		;

000000f4 <.LCFI12>:
  f4:	07 12       	push	r7		;

000000f6 <.LCFI13>:
  f6:	06 12       	push	r6		;

000000f8 <.LCFI14>:
  f8:	0a 4c       	mov	r12,	r10	;
  fa:	0b 4d       	mov	r13,	r11	;

000000fc <.LVL27>:
  fc:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00000100 <.Loc.30.2>:
 100:	4c 43       	clr.b	r12		;

00000102 <.LVL28>:
 102:	4d 43       	clr.b	r13		;

00000104 <.L6>:
 104:	09 4e       	mov	r14,	r9	;
 106:	09 df       	bis	r15,	r9	;
 108:	09 93       	cmp	#0,	r9	;r3 As==00
 10a:	05 24       	jz	$+12     	;abs 0x116
 10c:	49 48       	mov.b	r8,	r9	;
 10e:	79 53       	add.b	#-1,	r9	;r3 As==11
 110:	48 49       	mov.b	r9,	r8	;

00000112 <.LVL30>:
 112:	49 93       	cmp.b	#0,	r9	;r3 As==00
 114:	01 20       	jnz	$+4      	;abs 0x118

00000116 <.L5>:
 116:	8c 3f       	jmp	$-230    	;abs 0x30

00000118 <.L10>:
 118:	09 4e       	mov	r14,	r9	;
 11a:	59 f3       	and.b	#1,	r9	;r3 As==01

0000011c <.Loc.36.2>:
 11c:	09 93       	cmp	#0,	r9	;r3 As==00
 11e:	02 24       	jz	$+6      	;abs 0x124

00000120 <.Loc.37.2>:
 120:	0c 5a       	add	r10,	r12	;

00000122 <.LVL31>:
 122:	0d 6b       	addc	r11,	r13	;

00000124 <.L7>:
 124:	06 4a       	mov	r10,	r6	;
 126:	07 4b       	mov	r11,	r7	;
 128:	06 5a       	add	r10,	r6	;
 12a:	07 6b       	addc	r11,	r7	;
 12c:	0a 46       	mov	r6,	r10	;

0000012e <.LVL33>:
 12e:	0b 47       	mov	r7,	r11	;

00000130 <.LVL34>:
 130:	12 c3       	clrc			
 132:	0f 10       	rrc	r15		;
 134:	0e 10       	rrc	r14		;

00000136 <.LVL35>:
 136:	e6 3f       	jmp	$-50     	;abs 0x104

Disassembly of section .stack:

00008000 <__stack_start>:
	...

