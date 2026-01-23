Disassembly of section .text:

00000000 <_cstart>:
   0:	3e 40 00 00 	mov	#0,	r14	;
   4:	3d 40 00 02 	mov	#512,	r13	;#0x0200
   8:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
   c:	b0 12 dc 01 	call	#476		;#0x01dc

00000010 <.LVL0>:
  10:	3e 40 00 00 	mov	#0,	r14	;
  14:	4d 43       	clr.b	r13		;
  16:	3c 40 00 80 	mov	#-32768,r12	;#0x8000
  1a:	b0 12 ee 01 	call	#494		;#0x01ee

0000001e <.LVL1>:
  1e:	b0 12 ca 01 	call	#458		;#0x01ca

00000022 <.LVL2>:
  22:	4d 43       	clr.b	r13		;
  24:	4c 43       	clr.b	r12		;
  26:	b0 12 88 01 	call	#392		;#0x0188

0000002a <.L2>:
  2a:	ff 3f       	jmp	$+0      	;abs 0x2a

0000002c <benchmark_main>:
  2c:	21 82       	sub	#4,	r1	;r2 As==10

0000002e <L0^A>:
  2e:	b0 12 90 01 	call	#400		;#0x0190
  32:	81 4c 00 00 	mov	r12,	0(r1)	;
  36:	81 4d 02 00 	mov	r13,	2(r1)	;
  3a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  3e:	07 20       	jnz	$+16     	;abs 0x4e
  40:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  44:	0a 20       	jnz	$+22     	;abs 0x5a
  46:	7c 40 63 00 	mov.b	#99,	r12	;#0x0063
  4a:	2c 91       	cmp	@r1,	r12	;
  4c:	06 2c       	jc	$+14     	;abs 0x5a

0000004e <.L24>:
  4e:	7c 40 64 00 	mov.b	#100,	r12	;#0x0064
  52:	4d 43       	clr.b	r13		;
  54:	b0 12 ac 01 	call	#428		;#0x01ac
  58:	95 3c       	jmp	$+300    	;abs 0x184

0000005a <.L2>:
  5a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  5e:	07 20       	jnz	$+16     	;abs 0x6e
  60:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  64:	0a 20       	jnz	$+22     	;abs 0x7a
  66:	7c 40 59 00 	mov.b	#89,	r12	;#0x0059
  6a:	2c 91       	cmp	@r1,	r12	;
  6c:	06 2c       	jc	$+14     	;abs 0x7a

0000006e <.L25>:
  6e:	7c 40 5a 00 	mov.b	#90,	r12	;#0x005a
  72:	4d 43       	clr.b	r13		;
  74:	b0 12 ac 01 	call	#428		;#0x01ac
  78:	85 3c       	jmp	$+268    	;abs 0x184

0000007a <.L5>:
  7a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  7e:	07 20       	jnz	$+16     	;abs 0x8e
  80:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  84:	0a 20       	jnz	$+22     	;abs 0x9a
  86:	7c 40 4f 00 	mov.b	#79,	r12	;#0x004f
  8a:	2c 91       	cmp	@r1,	r12	;
  8c:	06 2c       	jc	$+14     	;abs 0x9a

0000008e <.L26>:
  8e:	7c 40 50 00 	mov.b	#80,	r12	;#0x0050
  92:	4d 43       	clr.b	r13		;
  94:	b0 12 ac 01 	call	#428		;#0x01ac
  98:	75 3c       	jmp	$+236    	;abs 0x184

0000009a <.L7>:
  9a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  9e:	07 20       	jnz	$+16     	;abs 0xae
  a0:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  a4:	0a 20       	jnz	$+22     	;abs 0xba
  a6:	7c 40 45 00 	mov.b	#69,	r12	;#0x0045
  aa:	2c 91       	cmp	@r1,	r12	;
  ac:	06 2c       	jc	$+14     	;abs 0xba

000000ae <.L27>:
  ae:	7c 40 46 00 	mov.b	#70,	r12	;#0x0046
  b2:	4d 43       	clr.b	r13		;
  b4:	b0 12 ac 01 	call	#428		;#0x01ac
  b8:	65 3c       	jmp	$+204    	;abs 0x184

000000ba <.L9>:
  ba:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  be:	07 20       	jnz	$+16     	;abs 0xce
  c0:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  c4:	0a 20       	jnz	$+22     	;abs 0xda
  c6:	7c 40 3b 00 	mov.b	#59,	r12	;#0x003b
  ca:	2c 91       	cmp	@r1,	r12	;
  cc:	06 2c       	jc	$+14     	;abs 0xda

000000ce <.L28>:
  ce:	7c 40 3c 00 	mov.b	#60,	r12	;#0x003c
  d2:	4d 43       	clr.b	r13		;
  d4:	b0 12 ac 01 	call	#428		;#0x01ac
  d8:	55 3c       	jmp	$+172    	;abs 0x184

000000da <.L11>:
  da:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  de:	07 20       	jnz	$+16     	;abs 0xee
  e0:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  e4:	0a 20       	jnz	$+22     	;abs 0xfa
  e6:	7c 40 31 00 	mov.b	#49,	r12	;#0x0031
  ea:	2c 91       	cmp	@r1,	r12	;
  ec:	06 2c       	jc	$+14     	;abs 0xfa

000000ee <.L29>:
  ee:	7c 40 32 00 	mov.b	#50,	r12	;#0x0032
  f2:	4d 43       	clr.b	r13		;
  f4:	b0 12 ac 01 	call	#428		;#0x01ac
  f8:	45 3c       	jmp	$+140    	;abs 0x184

000000fa <.L13>:
  fa:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
  fe:	07 20       	jnz	$+16     	;abs 0x10e
 100:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
 104:	0a 20       	jnz	$+22     	;abs 0x11a
 106:	7c 40 27 00 	mov.b	#39,	r12	;#0x0027
 10a:	2c 91       	cmp	@r1,	r12	;
 10c:	06 2c       	jc	$+14     	;abs 0x11a

0000010e <.L30>:
 10e:	7c 40 28 00 	mov.b	#40,	r12	;#0x0028
 112:	4d 43       	clr.b	r13		;
 114:	b0 12 ac 01 	call	#428		;#0x01ac
 118:	35 3c       	jmp	$+108    	;abs 0x184

0000011a <.L15>:
 11a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
 11e:	07 20       	jnz	$+16     	;abs 0x12e
 120:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
 124:	0a 20       	jnz	$+22     	;abs 0x13a
 126:	7c 40 1d 00 	mov.b	#29,	r12	;#0x001d
 12a:	2c 91       	cmp	@r1,	r12	;
 12c:	06 2c       	jc	$+14     	;abs 0x13a

0000012e <.L31>:
 12e:	7c 40 1e 00 	mov.b	#30,	r12	;#0x001e
 132:	4d 43       	clr.b	r13		;
 134:	b0 12 ac 01 	call	#428		;#0x01ac
 138:	25 3c       	jmp	$+76     	;abs 0x184

0000013a <.L17>:
 13a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
 13e:	07 20       	jnz	$+16     	;abs 0x14e
 140:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
 144:	0a 20       	jnz	$+22     	;abs 0x15a
 146:	7c 40 13 00 	mov.b	#19,	r12	;#0x0013
 14a:	2c 91       	cmp	@r1,	r12	;
 14c:	06 2c       	jc	$+14     	;abs 0x15a

0000014e <.L32>:
 14e:	7c 40 14 00 	mov.b	#20,	r12	;#0x0014
 152:	4d 43       	clr.b	r13		;
 154:	b0 12 ac 01 	call	#428		;#0x01ac
 158:	15 3c       	jmp	$+44     	;abs 0x184

0000015a <.L19>:
 15a:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
 15e:	07 20       	jnz	$+16     	;abs 0x16e
 160:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
 164:	0a 20       	jnz	$+22     	;abs 0x17a
 166:	7c 40 09 00 	mov.b	#9,	r12	;
 16a:	2c 91       	cmp	@r1,	r12	;
 16c:	06 2c       	jc	$+14     	;abs 0x17a

0000016e <.L33>:
 16e:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
 172:	4d 43       	clr.b	r13		;
 174:	b0 12 ac 01 	call	#428		;#0x01ac
 178:	05 3c       	jmp	$+12     	;abs 0x184

0000017a <.L21>:
 17a:	4c 43       	clr.b	r12		;
 17c:	4d 43       	clr.b	r13		;
 17e:	b0 12 ac 01 	call	#428		;#0x01ac
 182:	03 43       	nop			

00000184 <.L1>:
 184:	21 52       	add	#4,	r1	;r2 As==10
 186:	30 41       	ret			

00000188 <main>:
 188:	b0 12 2c 00 	call	#44		;#0x002c
 18c:	4c 43       	clr.b	r12		;
 18e:	30 41       	ret			

00000190 <getchar_uart>:
 190:	21 82       	sub	#4,	r1	;r2 As==10
 192:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
 196:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
 19a:	81 4c 00 00 	mov	r12,	0(r1)	;
 19e:	81 4d 02 00 	mov	r13,	2(r1)	;
 1a2:	2c 41       	mov	@r1,	r12	;
 1a4:	1d 41 02 00 	mov	2(r1),	r13	;
 1a8:	21 52       	add	#4,	r1	;r2 As==10
 1aa:	30 41       	ret			

000001ac <putchar_uart>:
 1ac:	21 82       	sub	#4,	r1	;r2 As==10
 1ae:	81 4c 00 00 	mov	r12,	0(r1)	;
 1b2:	81 4d 02 00 	mov	r13,	2(r1)	;
 1b6:	2c 41       	mov	@r1,	r12	;
 1b8:	1d 41 02 00 	mov	2(r1),	r13	;
 1bc:	82 4c 06 00 	mov	r12,	&0x0006	;
 1c0:	82 4d 08 00 	mov	r13,	&0x0008	;
 1c4:	03 43       	nop			
 1c6:	21 52       	add	#4,	r1	;r2 As==10
 1c8:	30 41       	ret			

000001ca <__libc_init_array>:
 1ca:	3c 40 00 00 	mov	#0,	r12	;

000001ce <.L2>:
 1ce:	3c 90 00 00 	cmp	#0,	r12	;
 1d2:	01 20       	jnz	$+4      	;abs 0x1d6

000001d4 <.Loc.49.1>:
 1d4:	30 41       	ret			

000001d6 <.L3>:
 1d6:	3d 4c       	mov	@r12+,	r13	;

000001d8 <.LVL3>:
 1d8:	8d 12       	call	r13		;

000001da <.LVL4>:
 1da:	f9 3f       	jmp	$-12     	;abs 0x1ce

000001dc <memcpy>:
 1dc:	0f 4c       	mov	r12,	r15	;

000001de <L0^A>:
 1de:	0e 5d       	add	r13,	r14	;

000001e0 <.L2>:
 1e0:	0d 9e       	cmp	r14,	r13	;
 1e2:	01 20       	jnz	$+4      	;abs 0x1e6

000001e4 <.Loc.149.1>:
 1e4:	30 41       	ret			

000001e6 <.L3>:
 1e6:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000001ea <.LVL4>:
 1ea:	1f 53       	inc	r15		;
 1ec:	f9 3f       	jmp	$-12     	;abs 0x1e0

000001ee <memset>:
 1ee:	0e 5c       	add	r12,	r14	;

000001f0 <L0^A>:
 1f0:	0f 4c       	mov	r12,	r15	;

000001f2 <.L2>:
 1f2:	0f 9e       	cmp	r14,	r15	;
 1f4:	01 20       	jnz	$+4      	;abs 0x1f8

000001f6 <.Loc.111.1>:
 1f6:	30 41       	ret			

000001f8 <.L3>:
 1f8:	1f 53       	inc	r15		;

000001fa <.LVL4>:
 1fa:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
 1fe:	f9 3f       	jmp	$-12     	;abs 0x1f2

Disassembly of section .stack:

00008000 <__stack_start>:
	...

