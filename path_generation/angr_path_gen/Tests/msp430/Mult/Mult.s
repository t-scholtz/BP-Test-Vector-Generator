Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 4a 01 	mov	#330,	r13	;#0x014a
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
  68:	b0 12 00 01 	call	#256		;#0x0100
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

00000100 <__mspabi_mpyl>:
 100:	0a 12       	push	r10		;

00000102 <L0^A>:
 102:	09 12       	push	r9		;

00000104 <.LCFI11>:
 104:	08 12       	push	r8		;

00000106 <.LCFI12>:
 106:	07 12       	push	r7		;

00000108 <.LCFI13>:
 108:	06 12       	push	r6		;

0000010a <.LCFI14>:
 10a:	0a 4c       	mov	r12,	r10	;
 10c:	0b 4d       	mov	r13,	r11	;

0000010e <.LVL27>:
 10e:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00000112 <.Loc.30.2>:
 112:	4c 43       	clr.b	r12		;

00000114 <.LVL28>:
 114:	4d 43       	clr.b	r13		;

00000116 <.L6>:
 116:	09 4e       	mov	r14,	r9	;
 118:	09 df       	bis	r15,	r9	;
 11a:	09 93       	cmp	#0,	r9	;r3 As==00
 11c:	05 24       	jz	$+12     	;abs 0x128
 11e:	49 48       	mov.b	r8,	r9	;
 120:	79 53       	add.b	#-1,	r9	;r3 As==11
 122:	48 49       	mov.b	r9,	r8	;

00000124 <.LVL30>:
 124:	49 93       	cmp.b	#0,	r9	;r3 As==00
 126:	01 20       	jnz	$+4      	;abs 0x12a

00000128 <.L5>:
 128:	83 3f       	jmp	$-248    	;abs 0x30

0000012a <.L10>:
 12a:	09 4e       	mov	r14,	r9	;
 12c:	59 f3       	and.b	#1,	r9	;r3 As==01

0000012e <.Loc.36.2>:
 12e:	09 93       	cmp	#0,	r9	;r3 As==00
 130:	02 24       	jz	$+6      	;abs 0x136

00000132 <.Loc.37.2>:
 132:	0c 5a       	add	r10,	r12	;

00000134 <.LVL31>:
 134:	0d 6b       	addc	r11,	r13	;

00000136 <.L7>:
 136:	06 4a       	mov	r10,	r6	;
 138:	07 4b       	mov	r11,	r7	;
 13a:	06 5a       	add	r10,	r6	;
 13c:	07 6b       	addc	r11,	r7	;
 13e:	0a 46       	mov	r6,	r10	;

00000140 <.LVL33>:
 140:	0b 47       	mov	r7,	r11	;

00000142 <.LVL34>:
 142:	12 c3       	clrc			
 144:	0f 10       	rrc	r15		;
 146:	0e 10       	rrc	r14		;

00000148 <.LVL35>:
 148:	e6 3f       	jmp	$-50     	;abs 0x116

Disassembly of section .stack:

00008000 <__stack_start>:
	...

