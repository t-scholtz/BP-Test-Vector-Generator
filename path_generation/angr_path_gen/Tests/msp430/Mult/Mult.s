Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 00 01 	mov	#256,	r13	;#0x0100
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 92 00 	call	#146		;#0x0092

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 a4 00 	call	#164		;#0x00a4

0000001e <.LVL1>:
  1e:	b0 12 80 00 	call	#128		;#0x0080

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 64 00 	call	#100		;#0x0064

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
  3c:	0a 12       	push	r10		;
  3e:	09 12       	push	r9		;
  40:	08 12       	push	r8		;
  42:	3a 40 6c 00 	mov	#108,	r10	;#0x006c
  46:	8a 12       	call	r10		;
  48:	08 4c       	mov	r12,	r8	;
  4a:	09 4d       	mov	r13,	r9	;
  4c:	8a 12       	call	r10		;
  4e:	0e 4c       	mov	r12,	r14	;
  50:	0f 4d       	mov	r13,	r15	;
  52:	0c 48       	mov	r8,	r12	;
  54:	0d 49       	mov	r9,	r13	;
  56:	b0 12 b6 00 	call	#182		;#0x00b6
  5a:	b0 12 76 00 	call	#118		;#0x0076
  5e:	4c 43       	clr.b	r12		;
  60:	4d 43       	clr.b	r13		;
  62:	e8 3f       	jmp	$-46     	;abs 0x34

00000064 <main>:
  64:	b0 12 3c 00 	call	#60		;#0x003c
  68:	4c 43       	clr.b	r12		;
  6a:	30 41       	ret			

0000006c <getchar_uart>:
  6c:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
  70:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
  74:	30 41       	ret			

00000076 <putchar_uart>:
  76:	82 4c 06 00 	mov	r12,	&0x0006	;
  7a:	82 4d 08 00 	mov	r13,	&0x0008	;
  7e:	30 41       	ret			

00000080 <__libc_init_array>:
  80:	3c 40 00 00 	mov	#0,	r12	;

00000084 <.L2>:
  84:	3c 90 00 00 	cmp	#0,	r12	;
  88:	01 20       	jnz	$+4      	;abs 0x8c

0000008a <.Loc.49.1>:
  8a:	30 41       	ret			

0000008c <.L3>:
  8c:	3d 4c       	mov	@r12+,	r13	;

0000008e <.LVL3>:
  8e:	8d 12       	call	r13		;

00000090 <.LVL4>:
  90:	f9 3f       	jmp	$-12     	;abs 0x84

00000092 <memcpy>:
  92:	0f 4c       	mov	r12,	r15	;

00000094 <L0^A>:
  94:	0e 5d       	add	r13,	r14	;

00000096 <.L2>:
  96:	0d 9e       	cmp	r14,	r13	;
  98:	01 20       	jnz	$+4      	;abs 0x9c

0000009a <.Loc.149.1>:
  9a:	30 41       	ret			

0000009c <.L3>:
  9c:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000000a0 <.LVL4>:
  a0:	1f 53       	inc	r15		;
  a2:	f9 3f       	jmp	$-12     	;abs 0x96

000000a4 <memset>:
  a4:	0e 5c       	add	r12,	r14	;

000000a6 <L0^A>:
  a6:	0f 4c       	mov	r12,	r15	;

000000a8 <.L2>:
  a8:	0f 9e       	cmp	r14,	r15	;
  aa:	01 20       	jnz	$+4      	;abs 0xae

000000ac <.Loc.111.1>:
  ac:	30 41       	ret			

000000ae <.L3>:
  ae:	1f 53       	inc	r15		;

000000b0 <.LVL4>:
  b0:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
  b4:	f9 3f       	jmp	$-12     	;abs 0xa8

000000b6 <__mspabi_mpyl>:
  b6:	0a 12       	push	r10		;

000000b8 <L0^A>:
  b8:	09 12       	push	r9		;

000000ba <.LCFI11>:
  ba:	08 12       	push	r8		;

000000bc <.LCFI12>:
  bc:	07 12       	push	r7		;

000000be <.LCFI13>:
  be:	06 12       	push	r6		;

000000c0 <.LCFI14>:
  c0:	0a 4c       	mov	r12,	r10	;
  c2:	0b 4d       	mov	r13,	r11	;

000000c4 <.LVL27>:
  c4:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000000c8 <.Loc.30.2>:
  c8:	4c 43       	clr.b	r12		;

000000ca <.LVL28>:
  ca:	4d 43       	clr.b	r13		;

000000cc <.L6>:
  cc:	09 4e       	mov	r14,	r9	;
  ce:	09 df       	bis	r15,	r9	;
  d0:	09 93       	cmp	#0,	r9	;r3 As==00
  d2:	05 24       	jz	$+12     	;abs 0xde
  d4:	49 48       	mov.b	r8,	r9	;
  d6:	79 53       	add.b	#-1,	r9	;r3 As==11
  d8:	48 49       	mov.b	r9,	r8	;

000000da <.LVL30>:
  da:	49 93       	cmp.b	#0,	r9	;r3 As==00
  dc:	01 20       	jnz	$+4      	;abs 0xe0

000000de <.L5>:
  de:	a8 3f       	jmp	$-174    	;abs 0x30

000000e0 <.L10>:
  e0:	09 4e       	mov	r14,	r9	;
  e2:	59 f3       	and.b	#1,	r9	;r3 As==01

000000e4 <.Loc.36.2>:
  e4:	09 93       	cmp	#0,	r9	;r3 As==00
  e6:	02 24       	jz	$+6      	;abs 0xec

000000e8 <.Loc.37.2>:
  e8:	0c 5a       	add	r10,	r12	;

000000ea <.LVL31>:
  ea:	0d 6b       	addc	r11,	r13	;

000000ec <.L7>:
  ec:	06 4a       	mov	r10,	r6	;
  ee:	07 4b       	mov	r11,	r7	;
  f0:	06 5a       	add	r10,	r6	;
  f2:	07 6b       	addc	r11,	r7	;
  f4:	0a 46       	mov	r6,	r10	;

000000f6 <.LVL33>:
  f6:	0b 47       	mov	r7,	r11	;

000000f8 <.LVL34>:
  f8:	12 c3       	clrc			
  fa:	0f 10       	rrc	r15		;
  fc:	0e 10       	rrc	r14		;

000000fe <.LVL35>:
  fe:	e6 3f       	jmp	$-50     	;abs 0xcc

Disassembly of section .stack:

00008000 <__stack_start>:
	...

