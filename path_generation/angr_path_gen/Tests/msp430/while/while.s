Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 0a 01 	mov	#266,	r13	;#0x010a
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 e6 00 	call	#230		;#0x00e6

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 f8 00 	call	#248		;#0x00f8

0000001e <.LVL1>:
  1e:	b0 12 d4 00 	call	#212		;#0x00d4

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 92 00 	call	#146		;#0x0092

0000002a <.L2>:
  2a:	ff 3f       	jmp	$+0      	;abs 0x2a

0000002c <benchmark_main>:
  2c:	21 82       	sub	#4,	r1	;r2 As==10

0000002e <L0^A>:
  2e:	b0 12 9a 00 	call	#154		;#0x009a
  32:	81 4c 00 00 	mov	r12,	0(r1)	;
  36:	81 4d 02 00 	mov	r13,	2(r1)	;
  3a:	b1 93 02 00 	cmp	#-1,	2(r1)	;r3 As==11
  3e:	07 38       	jl	$+16     	;abs 0x4e
  40:	b1 93 02 00 	cmp	#-1,	2(r1)	;r3 As==11
  44:	13 20       	jnz	$+40     	;abs 0x6c
  46:	b1 90 f6 ff 	cmp	#-10,	0(r1)	;#0xfff6
  4a:	00 00 
  4c:	05 2c       	jc	$+12     	;abs 0x58

0000004e <.L8>:
  4e:	b1 40 f6 ff 	mov	#-10,	0(r1)	;#0xfff6
  52:	00 00 
  54:	b1 43 02 00 	mov	#-1,	2(r1)	;r3 As==11

00000058 <.L2>:
  58:	09 3c       	jmp	$+20     	;abs 0x6c

0000005a <.L5>:
  5a:	91 53 00 00 	inc	0(r1)		;
  5e:	81 63 02 00 	adc	2(r1)		;
  62:	2c 41       	mov	@r1,	r12	;
  64:	1d 41 02 00 	mov	2(r1),	r13	;
  68:	b0 12 b6 00 	call	#182		;#0x00b6

0000006c <.L4>:
  6c:	4c 43       	clr.b	r12		;
  6e:	1c 91 02 00 	cmp	2(r1),	r12	;
  72:	07 38       	jl	$+16     	;abs 0x82
  74:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  78:	f0 23       	jnz	$-30     	;abs 0x5a
  7a:	7c 40 09 00 	mov.b	#9,	r12	;
  7e:	2c 91       	cmp	@r1,	r12	;
  80:	ec 2f       	jc	$-38     	;abs 0x5a

00000082 <.L9>:
  82:	5c 43       	mov.b	#1,	r12	;r3 As==01
  84:	4d 43       	clr.b	r13		;
  86:	b0 12 b6 00 	call	#182		;#0x00b6
  8a:	4c 43       	clr.b	r12		;
  8c:	4d 43       	clr.b	r13		;
  8e:	21 52       	add	#4,	r1	;r2 As==10
  90:	30 41       	ret			

00000092 <main>:
  92:	b0 12 2c 00 	call	#44		;#0x002c
  96:	4c 43       	clr.b	r12		;
  98:	30 41       	ret			

0000009a <getchar_uart>:
  9a:	21 82       	sub	#4,	r1	;r2 As==10
  9c:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
  a0:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
  a4:	81 4c 00 00 	mov	r12,	0(r1)	;
  a8:	81 4d 02 00 	mov	r13,	2(r1)	;
  ac:	2c 41       	mov	@r1,	r12	;
  ae:	1d 41 02 00 	mov	2(r1),	r13	;
  b2:	21 52       	add	#4,	r1	;r2 As==10
  b4:	30 41       	ret			

000000b6 <putchar_uart>:
  b6:	21 82       	sub	#4,	r1	;r2 As==10
  b8:	81 4c 00 00 	mov	r12,	0(r1)	;
  bc:	81 4d 02 00 	mov	r13,	2(r1)	;
  c0:	2c 41       	mov	@r1,	r12	;
  c2:	1d 41 02 00 	mov	2(r1),	r13	;
  c6:	82 4c 06 00 	mov	r12,	&0x0006	;
  ca:	82 4d 08 00 	mov	r13,	&0x0008	;
  ce:	03 43       	nop			
  d0:	21 52       	add	#4,	r1	;r2 As==10
  d2:	30 41       	ret			

000000d4 <__libc_init_array>:
  d4:	3c 40 00 00 	mov	#0,	r12	;

000000d8 <.L2>:
  d8:	3c 90 00 00 	cmp	#0,	r12	;
  dc:	01 20       	jnz	$+4      	;abs 0xe0

000000de <.Loc.49.1>:
  de:	30 41       	ret			

000000e0 <.L3>:
  e0:	3d 4c       	mov	@r12+,	r13	;

000000e2 <.LVL3>:
  e2:	8d 12       	call	r13		;

000000e4 <.LVL4>:
  e4:	f9 3f       	jmp	$-12     	;abs 0xd8

000000e6 <memcpy>:
  e6:	0f 4c       	mov	r12,	r15	;

000000e8 <L0^A>:
  e8:	0e 5d       	add	r13,	r14	;

000000ea <.L2>:
  ea:	0d 9e       	cmp	r14,	r13	;
  ec:	01 20       	jnz	$+4      	;abs 0xf0

000000ee <.Loc.149.1>:
  ee:	30 41       	ret			

000000f0 <.L3>:
  f0:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000000f4 <.LVL4>:
  f4:	1f 53       	inc	r15		;
  f6:	f9 3f       	jmp	$-12     	;abs 0xea

000000f8 <memset>:
  f8:	0e 5c       	add	r12,	r14	;

000000fa <L0^A>:
  fa:	0f 4c       	mov	r12,	r15	;

000000fc <.L2>:
  fc:	0f 9e       	cmp	r14,	r15	;
  fe:	01 20       	jnz	$+4      	;abs 0x102

00000100 <.Loc.111.1>:
 100:	30 41       	ret			

00000102 <.L3>:
 102:	1f 53       	inc	r15		;

00000104 <.LVL4>:
 104:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 108:	f9 3f       	jmp	$-12     	;abs 0xfc

Disassembly of section .stack:

00008000 <__stack_start>:
	...

