Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 ee 00 	mov	#238,	r13	;#0x00ee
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

0000002c <benchmark_main>:
  2c:	21 82       	sub	#4,	r1	;r2 As==10

0000002e <L0^A>:
  2e:	b0 12 90 00 	call	#144		;#0x0090
  32:	81 4c 00 00 	mov	r12,	0(r1)	;
  36:	81 4d 02 00 	mov	r13,	2(r1)	;
  3a:	b1 93 02 00 	cmp	#-1,	2(r1)	;r3 As==11
  3e:	07 38       	jl	$+16     	;abs 0x4e
  40:	b1 93 02 00 	cmp	#-1,	2(r1)	;r3 As==11
  44:	0e 20       	jnz	$+30     	;abs 0x62
  46:	b1 90 f6 ff 	cmp	#-10,	0(r1)	;#0xfff6
  4a:	00 00 
  4c:	05 2c       	jc	$+12     	;abs 0x58

0000004e <.L8>:
  4e:	b1 40 f6 ff 	mov	#-10,	0(r1)	;#0xfff6
  52:	00 00 
  54:	b1 43 02 00 	mov	#-1,	2(r1)	;r3 As==11

00000058 <.L2>:
  58:	04 3c       	jmp	$+10     	;abs 0x62

0000005a <.L5>:
  5a:	91 53 00 00 	inc	0(r1)		;
  5e:	81 63 02 00 	adc	2(r1)		;

00000062 <.L4>:
  62:	4c 43       	clr.b	r12		;
  64:	1c 91 02 00 	cmp	2(r1),	r12	;
  68:	07 38       	jl	$+16     	;abs 0x78
  6a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  6e:	f5 23       	jnz	$-20     	;abs 0x5a
  70:	7c 40 09 00 	mov.b	#9,	r12	;
  74:	2c 91       	cmp	@r1,	r12	;
  76:	f1 2f       	jc	$-28     	;abs 0x5a

00000078 <.L9>:
  78:	5c 43       	mov.b	#1,	r12	;r3 As==01
  7a:	4d 43       	clr.b	r13		;
  7c:	b0 12 9a 00 	call	#154		;#0x009a
  80:	4c 43       	clr.b	r12		;
  82:	4d 43       	clr.b	r13		;
  84:	21 52       	add	#4,	r1	;r2 As==10
  86:	30 41       	ret			

00000088 <main>:
  88:	b0 12 2c 00 	call	#44		;#0x002c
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

Disassembly of section .stack:

00008000 <__stack_start>:
	...

