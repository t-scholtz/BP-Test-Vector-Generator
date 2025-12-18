
./build/programs/tHold/tHold.elf:     file format elf32-msp430


Disassembly of section .init:

00004030 <_start>:
    4030:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00

00004034 <.Loc.60.1>:
    4034:	01 3c       	jmp	$+4      	;abs 0x4038

00004036 <.Loc.61.1>:
    4036:	30 41       	ret			

Disassembly of section .text:

00004038 <_cstart>:
    4038:	3e 40 00 00 	mov	#0,	r14	;
    403c:	3d 40 00 00 	mov	#0,	r13	;
    4040:	3c 40 00 00 	mov	#0,	r12	;
    4044:	b0 12 02 42 	call	#16898		;#0x4202

00004048 <.LVL0>:
    4048:	3e 40 00 00 	mov	#0,	r14	;
    404c:	4d 43       	clr.b	r13		;
    404e:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4052:	b0 12 14 42 	call	#16916		;#0x4214

00004056 <.LVL1>:
    4056:	b0 12 f0 41 	call	#16880		;#0x41f0

0000405a <.LVL2>:
    405a:	4d 43       	clr.b	r13		;
    405c:	4c 43       	clr.b	r12		;
    405e:	b0 12 c0 41 	call	#16832		;#0x41c0

00004062 <.L2>:
    4062:	ff 3f       	jmp	$+0      	;abs 0x4062

00004064 <benchmark_main>:
    4064:	21 82       	sub	#4,	r1	;r2 As==10

00004066 <L0^A>:
    4066:	b0 12 c8 41 	call	#16840		;#0x41c8
    406a:	81 4c 00 00 	mov	r12,	0(r1)	;
    406e:	81 4d 02 00 	mov	r13,	2(r1)	;
    4072:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4076:	07 20       	jnz	$+16     	;abs 0x4086
    4078:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    407c:	0a 20       	jnz	$+22     	;abs 0x4092
    407e:	7c 40 63 00 	mov.b	#99,	r12	;#0x0063
    4082:	2c 91       	cmp	@r1,	r12	;
    4084:	06 2c       	jc	$+14     	;abs 0x4092

00004086 <.L24>:
    4086:	7c 40 64 00 	mov.b	#100,	r12	;#0x0064
    408a:	4d 43       	clr.b	r13		;
    408c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4090:	95 3c       	jmp	$+300    	;abs 0x41bc

00004092 <.L2>:
    4092:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4096:	07 20       	jnz	$+16     	;abs 0x40a6
    4098:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    409c:	0a 20       	jnz	$+22     	;abs 0x40b2
    409e:	7c 40 59 00 	mov.b	#89,	r12	;#0x0059
    40a2:	2c 91       	cmp	@r1,	r12	;
    40a4:	06 2c       	jc	$+14     	;abs 0x40b2

000040a6 <.L25>:
    40a6:	7c 40 5a 00 	mov.b	#90,	r12	;#0x005a
    40aa:	4d 43       	clr.b	r13		;
    40ac:	b0 12 d2 41 	call	#16850		;#0x41d2
    40b0:	85 3c       	jmp	$+268    	;abs 0x41bc

000040b2 <.L5>:
    40b2:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40b6:	07 20       	jnz	$+16     	;abs 0x40c6
    40b8:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40bc:	0a 20       	jnz	$+22     	;abs 0x40d2
    40be:	7c 40 4f 00 	mov.b	#79,	r12	;#0x004f
    40c2:	2c 91       	cmp	@r1,	r12	;
    40c4:	06 2c       	jc	$+14     	;abs 0x40d2

000040c6 <.L26>:
    40c6:	7c 40 50 00 	mov.b	#80,	r12	;#0x0050
    40ca:	4d 43       	clr.b	r13		;
    40cc:	b0 12 d2 41 	call	#16850		;#0x41d2
    40d0:	75 3c       	jmp	$+236    	;abs 0x41bc

000040d2 <.L7>:
    40d2:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40d6:	07 20       	jnz	$+16     	;abs 0x40e6
    40d8:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40dc:	0a 20       	jnz	$+22     	;abs 0x40f2
    40de:	7c 40 45 00 	mov.b	#69,	r12	;#0x0045
    40e2:	2c 91       	cmp	@r1,	r12	;
    40e4:	06 2c       	jc	$+14     	;abs 0x40f2

000040e6 <.L27>:
    40e6:	7c 40 46 00 	mov.b	#70,	r12	;#0x0046
    40ea:	4d 43       	clr.b	r13		;
    40ec:	b0 12 d2 41 	call	#16850		;#0x41d2
    40f0:	65 3c       	jmp	$+204    	;abs 0x41bc

000040f2 <.L9>:
    40f2:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40f6:	07 20       	jnz	$+16     	;abs 0x4106
    40f8:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40fc:	0a 20       	jnz	$+22     	;abs 0x4112
    40fe:	7c 40 3b 00 	mov.b	#59,	r12	;#0x003b
    4102:	2c 91       	cmp	@r1,	r12	;
    4104:	06 2c       	jc	$+14     	;abs 0x4112

00004106 <.L28>:
    4106:	7c 40 3c 00 	mov.b	#60,	r12	;#0x003c
    410a:	4d 43       	clr.b	r13		;
    410c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4110:	55 3c       	jmp	$+172    	;abs 0x41bc

00004112 <.L11>:
    4112:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4116:	07 20       	jnz	$+16     	;abs 0x4126
    4118:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    411c:	0a 20       	jnz	$+22     	;abs 0x4132
    411e:	7c 40 31 00 	mov.b	#49,	r12	;#0x0031
    4122:	2c 91       	cmp	@r1,	r12	;
    4124:	06 2c       	jc	$+14     	;abs 0x4132

00004126 <.L29>:
    4126:	7c 40 32 00 	mov.b	#50,	r12	;#0x0032
    412a:	4d 43       	clr.b	r13		;
    412c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4130:	45 3c       	jmp	$+140    	;abs 0x41bc

00004132 <.L13>:
    4132:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4136:	07 20       	jnz	$+16     	;abs 0x4146
    4138:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    413c:	0a 20       	jnz	$+22     	;abs 0x4152
    413e:	7c 40 27 00 	mov.b	#39,	r12	;#0x0027
    4142:	2c 91       	cmp	@r1,	r12	;
    4144:	06 2c       	jc	$+14     	;abs 0x4152

00004146 <.L30>:
    4146:	7c 40 28 00 	mov.b	#40,	r12	;#0x0028
    414a:	4d 43       	clr.b	r13		;
    414c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4150:	35 3c       	jmp	$+108    	;abs 0x41bc

00004152 <.L15>:
    4152:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4156:	07 20       	jnz	$+16     	;abs 0x4166
    4158:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    415c:	0a 20       	jnz	$+22     	;abs 0x4172
    415e:	7c 40 1d 00 	mov.b	#29,	r12	;#0x001d
    4162:	2c 91       	cmp	@r1,	r12	;
    4164:	06 2c       	jc	$+14     	;abs 0x4172

00004166 <.L31>:
    4166:	7c 40 1e 00 	mov.b	#30,	r12	;#0x001e
    416a:	4d 43       	clr.b	r13		;
    416c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4170:	25 3c       	jmp	$+76     	;abs 0x41bc

00004172 <.L17>:
    4172:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4176:	07 20       	jnz	$+16     	;abs 0x4186
    4178:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    417c:	0a 20       	jnz	$+22     	;abs 0x4192
    417e:	7c 40 13 00 	mov.b	#19,	r12	;#0x0013
    4182:	2c 91       	cmp	@r1,	r12	;
    4184:	06 2c       	jc	$+14     	;abs 0x4192

00004186 <.L32>:
    4186:	7c 40 14 00 	mov.b	#20,	r12	;#0x0014
    418a:	4d 43       	clr.b	r13		;
    418c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4190:	15 3c       	jmp	$+44     	;abs 0x41bc

00004192 <.L19>:
    4192:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4196:	07 20       	jnz	$+16     	;abs 0x41a6
    4198:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    419c:	0a 20       	jnz	$+22     	;abs 0x41b2
    419e:	7c 40 09 00 	mov.b	#9,	r12	;
    41a2:	2c 91       	cmp	@r1,	r12	;
    41a4:	06 2c       	jc	$+14     	;abs 0x41b2

000041a6 <.L33>:
    41a6:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    41aa:	4d 43       	clr.b	r13		;
    41ac:	b0 12 d2 41 	call	#16850		;#0x41d2
    41b0:	05 3c       	jmp	$+12     	;abs 0x41bc

000041b2 <.L21>:
    41b2:	4c 43       	clr.b	r12		;
    41b4:	4d 43       	clr.b	r13		;
    41b6:	b0 12 d2 41 	call	#16850		;#0x41d2
    41ba:	03 43       	nop			

000041bc <.L1>:
    41bc:	21 52       	add	#4,	r1	;r2 As==10
    41be:	30 41       	ret			

000041c0 <main>:
    41c0:	b0 12 64 40 	call	#16484		;#0x4064
    41c4:	4c 43       	clr.b	r12		;
    41c6:	30 41       	ret			

000041c8 <getchar_uart>:
    41c8:	6c 43       	mov.b	#2,	r12	;r3 As==10
    41ca:	1d 4c 02 00 	mov	2(r12),	r13	;
    41ce:	2c 4c       	mov	@r12,	r12	;
    41d0:	30 41       	ret			

000041d2 <putchar_uart>:
    41d2:	21 82       	sub	#4,	r1	;r2 As==10
    41d4:	81 4c 00 00 	mov	r12,	0(r1)	;
    41d8:	81 4d 02 00 	mov	r13,	2(r1)	;
    41dc:	7c 40 06 00 	mov.b	#6,	r12	;
    41e0:	ac 41 00 00 	mov	@r1,	0(r12)	;
    41e4:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    41e8:	02 00 
    41ea:	03 43       	nop			
    41ec:	21 52       	add	#4,	r1	;r2 As==10
    41ee:	30 41       	ret			

000041f0 <__libc_init_array>:
    41f0:	3c 40 26 42 	mov	#16934,	r12	;#0x4226

000041f4 <.L2>:
    41f4:	3c 90 26 42 	cmp	#16934,	r12	;#0x4226
    41f8:	01 20       	jnz	$+4      	;abs 0x41fc

000041fa <.Loc.49.1>:
    41fa:	30 41       	ret			

000041fc <.L3>:
    41fc:	3d 4c       	mov	@r12+,	r13	;

000041fe <.LVL3>:
    41fe:	8d 12       	call	r13		;

00004200 <.LVL4>:
    4200:	f9 3f       	jmp	$-12     	;abs 0x41f4

00004202 <memcpy>:
    4202:	0f 4c       	mov	r12,	r15	;

00004204 <L0^A>:
    4204:	0e 5d       	add	r13,	r14	;

00004206 <.L2>:
    4206:	0d 9e       	cmp	r14,	r13	;
    4208:	01 20       	jnz	$+4      	;abs 0x420c

0000420a <.Loc.149.1>:
    420a:	30 41       	ret			

0000420c <.L3>:
    420c:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00004210 <.LVL4>:
    4210:	1f 53       	inc	r15		;
    4212:	f9 3f       	jmp	$-12     	;abs 0x4206

00004214 <memset>:
    4214:	0e 5c       	add	r12,	r14	;

00004216 <L0^A>:
    4216:	0f 4c       	mov	r12,	r15	;

00004218 <.L2>:
    4218:	0f 9e       	cmp	r14,	r15	;
    421a:	01 20       	jnz	$+4      	;abs 0x421e

0000421c <.Loc.111.1>:
    421c:	30 41       	ret			

0000421e <.L3>:
    421e:	1f 53       	inc	r15		;

00004220 <.LVL4>:
    4220:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    4224:	f9 3f       	jmp	$-12     	;abs 0x4218

Disassembly of section .stack:

20000000 <.stack>:
	...

Disassembly of section .comment:

00000000 <.comment>:
   0:	47 43       	clr.b	r7		;
   2:	43 3a       	jl	$-888    	;abs 0xfffffffffffffc8a
   4:	20 28       	jnc	$+66     	;abs 0x46
   6:	4d 69       	addc.b	r9,	r13	;
   8:	74 74       	subc.b	@r4+,	r4	;
   a:	6f 20       	jnz	$+224    	;abs 0xea
   c:	
Disassembly of section .MSP430.attributes:

00000000 <.MSP430.attributes>:
   0:	41 16       	popm.a	#5,	r5	;20-bit words
   2:	00 00       	beq			
   4:	00 6d       	addc	r13,	r0	;
   6:	
Disassembly of section .debug_aranges:

00000000 <.debug_aranges>:
   0:	24 00 00 00 	mova	&0,	r4	;
   4:	02 00       	mova	@r0,	r2	;
   6:	00 00       	beq			
   8:	00 00       	beq			
   a:	04 00       	mova	@r0,	r4	;
   c:	00 00       	beq			
   e:	00 00       	beq			
  10:	38 40 00 00 	mov	#0,	r8	;
  14:	2c 00 00 00 	mova	&0,	r12	;
  18:	30 40 00 00 	br	#0x0000		;
  1c:	08 00       	mova	@r0,	r8	;
	...
  26:	00 00       	beq			
  28:	1c 00       	mova	@r0+,	r12	;
  2a:	00 00       	beq			
  2c:	02 00       	mova	@r0,	r2	;
  2e:	f1 02       	suba	r2,	r1	;
  30:	00 00       	beq			
  32:	04 00       	mova	@r0,	r4	;
  34:	00 00       	beq			
  36:	00 00       	beq			
  38:	f0 41 00 00 	pop.b	0x0000		;PC rel. abs addr 0x003a
  3c:	12 00       	mova	@r0+,	r2	;
	...
  46:	00 00       	beq			
  48:	1c 00       	mova	@r0+,	r12	;
  4a:	00 00       	beq			
  4c:	02 00       	mova	@r0,	r2	;
  4e:	0e 04       	mova	@r4,	r14	;
  50:	00 00       	beq			
  52:	04 00       	mova	@r0,	r4	;
  54:	00 00       	beq			
  56:	00 00       	beq			
  58:	02 42       	mov	r2,	r2	;
  5a:	00 00       	beq			
  5c:	12 00       	mova	@r0+,	r2	;
	...
  66:	00 00       	beq			
  68:	1c 00       	mova	@r0+,	r12	;
  6a:	00 00       	beq			
  6c:	02 00       	mova	@r0,	r2	;
  6e:	7c 06 00 00 	mova	r6,	0(r12)	;
  72:	04 00       	mova	@r0,	r4	;
  74:	00 00       	beq			
  76:	00 00       	beq			
  78:	14 42 00 00 	mov	&0x0000,r4	;0x0000
  7c:	12 00       	mova	@r0+,	r2	;
	...

Disassembly of section .debug_info:

00000000 <.debug_info>:
   0:	ed 02       	adda	r2,	r13	;
   2:	00 00       	beq			
   4:	04 00       	mova	@r0,	r4	;
   6:	00 00       	beq			
   8:	00 00       	beq			
   a:	04 01       	mova	@r1,	r4	;
   c:	a6 00 00 00 	adda	#0,	r6	;
  10:	0c 07       	mova	@r7,	r12	;
  12:	01 00       	mova	@r0,	r1	;
  14:	00 80       	sub	r0,	r0	;
	...
  22:	00 00       	beq			
  24:	00 02       	bra	@r2		;
  26:	01 06       	mova	@r6,	r1	;
  28:	5d 01       	rram	#1,	r13	;
  2a:	00 00       	beq			
  2c:	03 28       	jnc	$+8      	;abs 0x34
  2e:	01 00       	mova	@r0,	r1	;
  30:	00 03       	bra	@r3		;
  32:	d7 18 38 00 	movax	0(r0),	r8	;
  36:	00 00 
  38:	02 01       	mova	@r1,	r2	;
  3a:	08 5b       	add	r11,	r8	;
  3c:	01 00       	mova	@r0,	r1	;
  3e:	00 02       	bra	@r2		;
  40:	02 05       	mova	@r5,	r2	;
  42:	0a 00       	mova	@r0,	r10	;
  44:	00 00       	beq			
  46:	03 2b       	jnc	$-504    	;abs 0xfffffffffffffe4e
  48:	00 00       	beq			
  4a:	00 03       	bra	@r3		;
  4c:	e0 19 52 00 	rrcmx	#1,	r2	;
  50:	00 00       	beq			
  52:	02 02       	mova	@r2,	r2	;
  54:	07 bc       	bit	r12,	r7	;
  56:	01 00       	mova	@r0,	r1	;
  58:	00 02       	bra	@r2		;
  5a:	04 05       	mova	@r5,	r4	;
  5c:	77 00 00 00 	mova	r0,	0(r7)	;
  60:	02 04       	mova	@r4,	r2	;
  62:	07 99       	cmp	r9,	r7	;
  64:	01 00       	mova	@r0,	r1	;
  66:	00 02       	bra	@r2		;
  68:	08 05       	mova	@r5,	r8	;
  6a:	72 00 00 00 	mova	r0,	0(r2)	;
  6e:	02 08       	mova	@r8,	r2	;
  70:	07 94       	cmp	r4,	r7	;
  72:	01 00       	mova	@r0,	r1	;
  74:	00 04       	bra	@r4		;
  76:	02 05       	mova	@r5,	r2	;
  78:	69 6e       	addc.b	@r14,	r9	;
  7a:	74 00 05 ef 	mova	r0,	-4347(r4); 0xffffef05
  7e:	01 00       	mova	@r0,	r1	;
  80:	00 03       	bra	@r3		;
  82:	58 01       	rram	#1,	r8	;
  84:	1a 89 00 00 	sub	0(r9),	r10	;
  88:	00 02       	bra	@r2		;
  8a:	02 07       	mova	@r7,	r2	;
  8c:	9e 01 00 00 	cmpa	#65536,	r14	;0x10000
  90:	
Disassembly of section .debug_abbrev:

00000000 <.debug_abbrev>:
   0:	01 11       	rra	r1		;
   2:	01 25       	jz	$+516    	;abs 0x206
   4:	0e 13       	reti			;return from interupt
   6:	0b 03       	mova	@r3,	r11	;
   8:	0e 1b 0e 55 	rpt #15 { addx.?	r5,	r14	; Warning: reserved use of A/L and B/W bits detected
   c:	17 11 01 10 	rra	4097(r7)	;01001
  10:	17 00       	mova	@r0+,	r7	;
  12:	00 02       	bra	@r2		;
  14:	24 00 0b 0b 	mova	&2827,	r4	;0x00b0b
  18:	3e 0b 03 0e 	mova	3587(r11),r14	;0x00e03
  1c:	00 00       	beq			
  1e:	03 16       	popm.a	#1,	r3	;20-bit words
  20:	00 03       	bra	@r3		;
  22:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffc40
  24:	0b 3b       	jl	$-488    	;abs 0xfffffffffffffe3c
  26:	0b 39       	jl	$+536    	;abs 0x23e
  28:	0b 49       	mov	r9,	r11	;
  2a:	13 00       	mova	@r0+,	r3	;
  2c:	00 04       	bra	@r4		;
  2e:	24 00 0b 0b 	mova	&2827,	r4	;0x00b0b
  32:	3e 0b 03 08 	mova	2051(r11),r14	;0x00803
  36:	00 00       	beq			
  38:	05 16       	popm.a	#1,	r5	;20-bit words
  3a:	00 03       	bra	@r3		;
  3c:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffc5a
  3e:	0b 3b       	jl	$-488    	;abs 0xfffffffffffffe56
  40:	05 39       	jl	$+524    	;abs 0x24c
  42:	0b 49       	mov	r9,	r11	;
  44:	13 00       	mova	@r0+,	r3	;
  46:	00 06       	bra	@r6		;
  48:	01 01       	mova	@r1,	r1	;
  4a:	49 13       	calla	r9		;
  4c:	01 13       	reti			;return from interupt
  4e:	00 00       	beq			
  50:	07 21       	jnz	$+528    	;abs 0x260
  52:	00 00       	beq			
  54:	00 08       	bra	@r8		;
  56:	34 00 03 0e 	mova	3587(r0),r4	;PC rel. 0x00e5b
  5a:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
  5e:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
  62:	3f 19 3c 19 	.word	0x193f, 0x193c;	????
  66:	00 00       	beq			
  68:	09 13       	reti			;return from interupt
  6a:	00 03       	bra	@r3		;
  6c:	0e 3c       	jmp	$+30     	;abs 0x8a
  6e:	19 00       	mova	@r0+,	r9	;
  70:	00 0a       	bra	@r10		;
  72:	13 01       	mova	@r1+,	r3	;
  74:	03 0e       	mova	@r14,	r3	;
  76:	0b 0b       	mova	@r11,	r11	;
  78:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
  7c:	39 0b 01 13 	mova	4865(r11),r9	;0x01301
  80:	00 00       	beq			
  82:	0b 0d       	mova	@r13,	r11	;
  84:	00 03       	bra	@r3		;
  86:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffca4
  88:	0b 3b       	jl	$-488    	;abs 0xfffffffffffffea0
  8a:	0b 39       	jl	$+536    	;abs 0x2a2
  8c:	0b 49       	mov	r9,	r11	;
  8e:	13 38       	jl	$+40     	;abs 0xb6
  90:	0b 00       	mova	@r0,	r11	;
  92:	00 0c       	bra	@r12		;
  94:	0d 00       	mova	@r0,	r13	;
  96:	03 08       	mova	@r8,	r3	;
  98:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
  9c:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
  a0:	38 0b 00 00 	mova	0(r11),	r8	;
  a4:	0d 15       	pushm	#1,	r13	;16-bit words
  a6:	01 27       	jz	$-508    	;abs 0xfffffffffffffeaa
  a8:	19 49 13 01 	mov	275(r9),r9	;0x00113
  ac:	13 00       	mova	@r0+,	r3	;
  ae:	00 0e       	bra	@r14		;
  b0:	05 00       	mova	@r0,	r5	;
  b2:	49 13       	calla	r9		;
  b4:	00 00       	beq			
  b6:	0f 0f       	mova	@r15,	r15	;
  b8:	00 0b       	bra	@r11		;
  ba:	0b 49       	mov	r9,	r11	;
  bc:	13 00       	mova	@r0+,	r3	;
  be:	00 10       	rrc	r0		;
  c0:	26 00 49 13 	mova	&4937,	r6	;0x01349
  c4:	00 00       	beq			
  c6:	11 2e       	jc	$-988    	;abs 0xfffffffffffffcea
  c8:	00 3f       	jmp	$-510    	;abs 0xfffffffffffffeca
  ca:	19 03       	mova	@r3+,	r9	;
  cc:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffcea
  ce:	0b 3b       	jl	$-488    	;abs 0xfffffffffffffee6
  d0:	0b 39       	jl	$+536    	;abs 0x2e8
  d2:	0b 27       	jz	$-488    	;abs 0xfffffffffffffeea
  d4:	19 11 01 12 	rra	4609(r9)	;01201
  d8:	06 40       	mov	r0,	r6	;
  da:	18 97 42 19 	cmp	6466(r7),r8	;0x01942
  de:	00 00       	beq			
  e0:	12 2e       	jc	$-986    	;abs 0xfffffffffffffd06
  e2:	01 03       	mova	@r3,	r1	;
  e4:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffd02
  e6:	0b 3b       	jl	$-488    	;abs 0xfffffffffffffefe
  e8:	0b 39       	jl	$+536    	;abs 0x300
  ea:	0b 27       	jz	$-488    	;abs 0xffffffffffffff02
  ec:	19 11 01 12 	rra	4609(r9)	;01201
  f0:	06 40       	mov	r0,	r6	;
  f2:	18 97 42 19 	cmp	6466(r7),r8	;0x01942
  f6:	01 13       	reti			;return from interupt
  f8:	00 00       	beq			
  fa:	13 1d 01 31 	rpt #4 { jnx.?	$+516    	;abs 0x300, Warning: reserved use of A/L and B/W bits detected
  fe:	13 11       	rra	#1		;r3 As==01
 100:	01 12       	push	r1		;
 102:	06 58       	add	r8,	r6	;
 104:	0b 59       	add	r9,	r11	;
 106:	0b 57       	add	r7,	r11	;
 108:	0b 00       	mova	@r0,	r11	;
 10a:	00 14       	pushm.a	#1,	r0	;20-bit words
 10c:	34 00 31 13 	mova	4913(r0),r4	;PC rel. 0x0143f
 110:	00 00       	beq			
 112:	15 89 82 01 	sub	386(r9),r5	;0x00182
 116:	01 11       	rra	r1		;
 118:	01 31       	jn	$+516    	;abs 0x31c
 11a:	13 01       	mova	@r1+,	r3	;
 11c:	13 00       	mova	@r0+,	r3	;
 11e:	00 16       	popm.a	#1,	r0	;20-bit words
 120:	8a 82 01 00 	sub	r2,	1(r10)	;
 124:	02 18 00 00 	rpt #3 { beqx			
 128:	17 8a 82 01 	sub	386(r10),r7	;0x00182
 12c:	00 02       	bra	@r2		;
 12e:	18 91 42 18 	cmp	6210(r1),r8	;0x01842
 132:	00 00       	beq			
 134:	18 89 82 01 	sub	386(r9),r8	;0x00182
 138:	00 11       	rra	r0		;
 13a:	01 31       	jn	$+516    	;abs 0x33e
 13c:	13 00       	mova	@r0+,	r3	;
 13e:	00 19 89 82 	subx.?	r2,	257(r9)	; Warning: reserved use of A/L and B/W bits detected
 142:	01 01 
 144:	11 01       	mova	@r1+,	r1	;
 146:	31 13       	reti			;return from interupt
 148:	00 00       	beq			
 14a:	1a 2e       	jc	$-970    	;abs 0xfffffffffffffd80
 14c:	01 03       	mova	@r3,	r1	;
 14e:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffd6c
 150:	0b 3b       	jl	$-488    	;abs 0xffffffffffffff68
 152:	0b 39       	jl	$+536    	;abs 0x36a
 154:	0b 27       	jz	$-488    	;abs 0xffffffffffffff6c
 156:	19 87 01 19 	sub	6401(r7),r9	;0x01901
 15a:	20 0b 01 13 	bra	&725761	;0xb1301
 15e:	00 00       	beq			
 160:	1b 34       	jge	$+56     	;abs 0x198
 162:	00 03       	bra	@r3		;
 164:	08 3a       	jl	$-1006   	;abs 0xfffffffffffffd76
 166:	0b 3b       	jl	$-488    	;abs 0xffffffffffffff7e
 168:	0b 39       	jl	$+536    	;abs 0x380
 16a:	0b 49       	mov	r9,	r11	;
 16c:	13 00       	mova	@r0+,	r3	;
 16e:	00 1c 2e 00 	movax	&6463,	r14	;0x0193f
 172:	3f 19 
 174:	3c 19 6e 0e 	movax	r14,	&921091	; 0xe0e03
 178:	03 0e 
 17a:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 17e:	39 0b 00 00 	mova	0(r11),	r9	;
 182:	00 01       	bra	@r1		;
 184:	11 01       	mova	@r1+,	r1	;
 186:	25 0e 13 0b 	mova	&920339,r5	;0xe0b13
 18a:	03 0e       	mova	@r14,	r3	;
 18c:	1b 0e       	mova	@r14+,	r11	;
 18e:	55 17       	popm	#6,	r10	;16-bit words
 190:	11 01       	mova	@r1+,	r1	;
 192:	10 17       	popm	#2,	r1	;16-bit words
 194:	00 00       	beq			
 196:	02 24       	jz	$+6      	;abs 0x19c
 198:	00 0b       	bra	@r11		;
 19a:	0b 3e       	jmp	$-1000   	;abs 0xfffffffffffffdb2
 19c:	0b 03       	mova	@r3,	r11	;
 19e:	0e 00       	mova	@r0,	r14	;
 1a0:	00 03       	bra	@r3		;
 1a2:	24 00 0b 0b 	mova	&2827,	r4	;0x00b0b
 1a6:	3e 0b 03 08 	mova	2051(r11),r14	;0x00803
 1aa:	00 00       	beq			
 1ac:	04 01       	mova	@r1,	r4	;
 1ae:	01 49       	mov	r9,	r1	;
 1b0:	13 01       	mova	@r1+,	r3	;
 1b2:	13 00       	mova	@r0+,	r3	;
 1b4:	00 05       	bra	@r5		;
 1b6:	21 00 00 00 	mova	&0,	r1	;
 1ba:	06 0f       	mova	@r15,	r6	;
 1bc:	00 0b       	bra	@r11		;
 1be:	0b 49       	mov	r9,	r11	;
 1c0:	13 00       	mova	@r0+,	r3	;
 1c2:	00 07       	bra	@r7		;
 1c4:	15 00       	mova	@r0+,	r5	;
 1c6:	27 19 00 00 	rpt #8 { beqx			
 1ca:	08 34       	jge	$+18     	;abs 0x1dc
 1cc:	00 03       	bra	@r3		;
 1ce:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffdec
 1d0:	0b 3b       	jl	$-488    	;abs 0xffffffffffffffe8
 1d2:	0b 39       	jl	$+536    	;abs 0x3ea
 1d4:	0b 49       	mov	r9,	r11	;
 1d6:	13 3f       	jmp	$-472    	;abs 0xfffffffffffffffe
 1d8:	19 3c       	jmp	$+52     	;abs 0x20c
 1da:	19 00       	mova	@r0+,	r9	;
 1dc:	00 09       	bra	@r9		;
 1de:	2e 01 3f 19 	mova	&71999,	r14	;0x1193f
 1e2:	03 0e       	mova	@r14,	r3	;
 1e4:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 1e8:	39 0b 27 19 	mova	6439(r11),r9	;0x01927
 1ec:	11 01       	mova	@r1+,	r1	;
 1ee:	12 06       	mova	@r6+,	r2	;
 1f0:	40 18 96 42 	movx.w	&0x00119,19(r6)	; 0x00013
 1f4:	19 01 13 00 
 1f8:	00 0a       	bra	@r10		;
 1fa:	34 00 03 08 	mova	2051(r0),r4	;PC rel. 0x009ff
 1fe:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 202:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
 206:	02 17       	popm	#1,	r2	;16-bit words
 208:	00 00       	beq			
 20a:	0b 34       	jge	$+24     	;abs 0x222
 20c:	00 03       	bra	@r3		;
 20e:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffe2c
 210:	0b 3b       	jl	$-488    	;abs 0x28
 212:	0b 39       	jl	$+536    	;abs 0x42a
 214:	0b 49       	mov	r9,	r11	;
 216:	13 00       	mova	@r0+,	r3	;
 218:	00 00       	beq			
 21a:	01 11       	rra	r1		;
 21c:	01 25       	jz	$+516    	;abs 0x420
 21e:	0e 13       	reti			;return from interupt
 220:	0b 03       	mova	@r3,	r11	;
 222:	0e 1b 0e 55 	rpt #15 { addx.?	r5,	r14	; Warning: reserved use of A/L and B/W bits detected
 226:	17 11 01 10 	rra	4097(r7)	;01001
 22a:	17 00       	mova	@r0+,	r7	;
 22c:	00 02       	bra	@r2		;
 22e:	24 00 0b 0b 	mova	&2827,	r4	;0x00b0b
 232:	3e 0b 03 0e 	mova	3587(r11),r14	;0x00e03
 236:	00 00       	beq			
 238:	03 24       	jz	$+8      	;abs 0x240
 23a:	00 0b       	bra	@r11		;
 23c:	0b 3e       	jmp	$-1000   	;abs 0xfffffffffffffe54
 23e:	0b 03       	mova	@r3,	r11	;
 240:	08 00       	mova	@r0,	r8	;
 242:	00 04       	bra	@r4		;
 244:	16 00       	mova	@r0+,	r6	;
 246:	03 0e       	mova	@r14,	r3	;
 248:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 24c:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
 250:	00 00       	beq			
 252:	05 16       	popm.a	#1,	r5	;20-bit words
 254:	00 03       	bra	@r3		;
 256:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffe74
 258:	0b 3b       	jl	$-488    	;abs 0x70
 25a:	05 39       	jl	$+524    	;abs 0x466
 25c:	0b 49       	mov	r9,	r11	;
 25e:	13 00       	mova	@r0+,	r3	;
 260:	00 06       	bra	@r6		;
 262:	26 00 49 13 	mova	&4937,	r6	;0x01349
 266:	00 00       	beq			
 268:	07 0f       	mova	@r15,	r7	;
 26a:	00 0b       	bra	@r11		;
 26c:	0b 49       	mov	r9,	r11	;
 26e:	13 00       	mova	@r0+,	r3	;
 270:	00 08       	bra	@r8		;
 272:	34 00 03 0e 	mova	3587(r0),r4	;PC rel. 0x01077
 276:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 27a:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
 27e:	3f 19 3c 19 	.word	0x193f, 0x193c;	????
 282:	00 00       	beq			
 284:	09 37       	jge	$-492    	;abs 0x98
 286:	00 49       	br	r9		;
 288:	13 00       	mova	@r0+,	r3	;
 28a:	00 0a       	bra	@r10		;
 28c:	26 00 00 00 	mova	&0,	r6	;
 290:	0b 01       	mova	@r1,	r11	;
 292:	01 49       	mov	r9,	r1	;
 294:	13 01       	mova	@r1+,	r3	;
 296:	13 00       	mova	@r0+,	r3	;
 298:	00 0c       	bra	@r12		;
 29a:	21 00 00 00 	mova	&0,	r1	;
 29e:	0d 21       	jnz	$+540    	;abs 0x4ba
 2a0:	00 49       	br	r9		;
 2a2:	13 2f       	jc	$-472    	;abs 0xca
 2a4:	0b 00       	mova	@r0,	r11	;
 2a6:	00 0e       	bra	@r14		;
 2a8:	2e 01 3f 19 	mova	&71999,	r14	;0x1193f
 2ac:	03 0e       	mova	@r14,	r3	;
 2ae:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 2b2:	39 0b 27 19 	mova	6439(r11),r9	;0x01927
 2b6:	49 13       	calla	r9		;
 2b8:	11 01       	mova	@r1+,	r1	;
 2ba:	12 06       	mova	@r6+,	r2	;
 2bc:	40 18 97 42 	movx.w	&0x00119,19(r7)	; 0x00013
 2c0:	19 01 13 00 
 2c4:	00 0f       	bra	@r15		;
 2c6:	05 00       	mova	@r0,	r5	;
 2c8:	03 0e       	mova	@r14,	r3	;
 2ca:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 2ce:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
 2d2:	02 18 00 00 	rpt #3 { beqx			
 2d6:	10 05       	bra	@r5+		;
 2d8:	00 03       	bra	@r3		;
 2da:	0e 3a       	jl	$-994    	;abs 0xfffffffffffffef8
 2dc:	0b 3b       	jl	$-488    	;abs 0xf4
 2de:	0b 39       	jl	$+536    	;abs 0x4f6
 2e0:	0b 49       	mov	r9,	r11	;
 2e2:	13 02       	mova	@r2+,	r3	;
 2e4:	17 00       	mova	@r0+,	r7	;
 2e6:	00 11       	rra	r0		;
 2e8:	34 00 03 08 	mova	2051(r0),r4	;PC rel. 0x00aed
 2ec:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 2f0:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
 2f4:	02 18 00 00 	rpt #3 { beqx			
 2f8:	12 34       	jge	$+38     	;abs 0x31e
 2fa:	00 03       	bra	@r3		;
 2fc:	08 3a       	jl	$-1006   	;abs 0xffffffffffffff0e
 2fe:	0b 3b       	jl	$-488    	;abs 0x116
 300:	0b 39       	jl	$+536    	;abs 0x518
 302:	0b 49       	mov	r9,	r11	;
 304:	13 02       	mova	@r2+,	r3	;
 306:	17 00       	mova	@r0+,	r7	;
 308:	00 13       	reti			
 30a:	0f 00       	mova	@r0,	r15	;
 30c:	0b 0b       	mova	@r11,	r11	;
 30e:	00 00       	beq			
 310:	00 01       	bra	@r1		;
 312:	11 01       	mova	@r1+,	r1	;
 314:	25 0e 13 0b 	mova	&920339,r5	;0xe0b13
 318:	03 0e       	mova	@r14,	r3	;
 31a:	1b 0e       	mova	@r14+,	r11	;
 31c:	55 17       	popm	#6,	r10	;16-bit words
 31e:	11 01       	mova	@r1+,	r1	;
 320:	10 17       	popm	#2,	r1	;16-bit words
 322:	00 00       	beq			
 324:	02 24       	jz	$+6      	;abs 0x32a
 326:	00 0b       	bra	@r11		;
 328:	0b 3e       	jmp	$-1000   	;abs 0xffffffffffffff40
 32a:	0b 03       	mova	@r3,	r11	;
 32c:	0e 00       	mova	@r0,	r14	;
 32e:	00 03       	bra	@r3		;
 330:	24 00 0b 0b 	mova	&2827,	r4	;0x00b0b
 334:	3e 0b 03 08 	mova	2051(r11),r14	;0x00803
 338:	00 00       	beq			
 33a:	04 16       	popm.a	#1,	r4	;20-bit words
 33c:	00 03       	bra	@r3		;
 33e:	0e 3a       	jl	$-994    	;abs 0xffffffffffffff5c
 340:	0b 3b       	jl	$-488    	;abs 0x158
 342:	0b 39       	jl	$+536    	;abs 0x55a
 344:	0b 49       	mov	r9,	r11	;
 346:	13 00       	mova	@r0+,	r3	;
 348:	00 05       	bra	@r5		;
 34a:	16 00       	mova	@r0+,	r6	;
 34c:	03 0e       	mova	@r14,	r3	;
 34e:	3a 0b 3b 05 	mova	1339(r11),r10	;0x0053b
 352:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
 356:	00 00       	beq			
 358:	06 26       	jz	$-1010   	;abs 0xffffffffffffff66
 35a:	00 49       	br	r9		;
 35c:	13 00       	mova	@r0+,	r3	;
 35e:	00 07       	bra	@r7		;
 360:	0f 00       	mova	@r0,	r15	;
 362:	0b 0b       	mova	@r11,	r11	;
 364:	49 13       	calla	r9		;
 366:	00 00       	beq			
 368:	08 34       	jge	$+18     	;abs 0x37a
 36a:	00 03       	bra	@r3		;
 36c:	0e 3a       	jl	$-994    	;abs 0xffffffffffffff8a
 36e:	0b 3b       	jl	$-488    	;abs 0x186
 370:	0b 39       	jl	$+536    	;abs 0x588
 372:	0b 49       	mov	r9,	r11	;
 374:	13 3f       	jmp	$-472    	;abs 0x19c
 376:	19 3c       	jmp	$+52     	;abs 0x3aa
 378:	19 00       	mova	@r0+,	r9	;
 37a:	00 09       	bra	@r9		;
 37c:	01 01       	mova	@r1,	r1	;
 37e:	49 13       	calla	r9		;
 380:	01 13       	reti			;return from interupt
 382:	00 00       	beq			
 384:	0a 21       	jnz	$+534    	;abs 0x59a
 386:	00 00       	beq			
 388:	00 0b       	bra	@r11		;
 38a:	21 00 49 13 	mova	&4937,	r1	;0x01349
 38e:	2f 0b 00 00 	mova	&720896,r15	;0xb0000
 392:	0c 2e       	jc	$-998    	;abs 0xffffffffffffffac
 394:	01 3f       	jmp	$-508    	;abs 0x198
 396:	19 03       	mova	@r3+,	r9	;
 398:	0e 3a       	jl	$-994    	;abs 0xffffffffffffffb6
 39a:	0b 3b       	jl	$-488    	;abs 0x1b2
 39c:	0b 39       	jl	$+536    	;abs 0x5b4
 39e:	0b 27       	jz	$-488    	;abs 0x1b6
 3a0:	19 49 13 11 	mov	4371(r9),r9	;0x01113
 3a4:	01 12       	push	r1		;
 3a6:	06 40       	mov	r0,	r6	;
 3a8:	18 97 42 19 	cmp	6466(r7),r8	;0x01942
 3ac:	01 13       	reti			;return from interupt
 3ae:	00 00       	beq			
 3b0:	0d 05       	mova	@r5,	r13	;
 3b2:	00 03       	bra	@r3		;
 3b4:	08 3a       	jl	$-1006   	;abs 0xffffffffffffffc6
 3b6:	0b 3b       	jl	$-488    	;abs 0x1ce
 3b8:	0b 39       	jl	$+536    	;abs 0x5d0
 3ba:	0b 49       	mov	r9,	r11	;
 3bc:	13 02       	mova	@r2+,	r3	;
 3be:	18 00       	mova	@r0+,	r8	;
 3c0:	00 0e       	bra	@r14		;
 3c2:	05 00       	mova	@r0,	r5	;
 3c4:	03 08       	mova	@r8,	r3	;
 3c6:	3a 0b 3b 0b 	mova	2875(r11),r10	;0x00b3b
 3ca:	39 0b 49 13 	mova	4937(r11),r9	;0x01349
 3ce:	02 17       	popm	#1,	r2	;16-bit words
 3d0:	00 00       	beq			
 3d2:	0f 34       	jge	$+32     	;abs 0x3f2
 3d4:	00 03       	bra	@r3		;
 3d6:	08 3a       	jl	$-1006   	;abs 0xffffffffffffffe8
 3d8:	0b 3b       	jl	$-488    	;abs 0x1f0
 3da:	0b 39       	jl	$+536    	;abs 0x5f2
 3dc:	0b 49       	mov	r9,	r11	;
 3de:	13 02       	mova	@r2+,	r3	;
 3e0:	17 00       	mova	@r0+,	r7	;
 3e2:	00 10       	rrc	r0		;
 3e4:	0f 00       	mova	@r0,	r15	;
 3e6:	0b 0b       	mova	@r11,	r11	;
 3e8:	00 00       	beq			
	...

Disassembly of section .debug_line:

00000000 <.Ldebug_line_start>:
   0:	a0 01 00 00 	adda	#65536,	r0	;0x10000
   4:	03 00       	mova	@r0,	r3	;
   6:	0d 01       	mova	@r1,	r13	;
	...

0000000a <L0^A>:
   a:	01 01       	mova	@r1,	r1	;
   c:	fb 0e       	suba	r14,	r11	;
   e:	0d 00       	mova	@r0,	r13	;
  10:	01 01       	mova	@r1,	r1	;
  12:	01 01       	mova	@r1,	r1	;
  14:	00 00       	beq			
  16:	00 01       	bra	@r1		;
  18:	00 00       	beq			
  1a:	01 2e       	jc	$-1020   	;abs 0xfffffffffffffc1e
  1c:	2e 2f       	jc	$-418    	;abs 0xfffffffffffffe7a
  1e:	70 69       	addc.b	@r9+,	r0	;
  20:	
000001a4 <.Ldebug_line_start>:
 1a4:	c0 00       	mova	r0,	r0	;
 1a6:	00 00       	beq			
 1a8:	03 00       	mova	@r0,	r3	;
 1aa:	5b 00       	rrcm	#1,	r11	;
	...

000001ae <L0^A>:
 1ae:	01 01       	mova	@r1,	r1	;
 1b0:	fb 0e       	suba	r14,	r11	;
 1b2:	0d 00       	mova	@r0,	r13	;
 1b4:	01 01       	mova	@r1,	r1	;
 1b6:	01 01       	mova	@r1,	r1	;
 1b8:	00 00       	beq			
 1ba:	00 01       	bra	@r1		;
 1bc:	00 00       	beq			
 1be:	01 2e       	jc	$-1020   	;abs 0xfffffffffffffdc2
 1c0:	2e 2f       	jc	$-418    	;abs 0x1e
 1c2:	6e 65       	addc.b	@r5,	r14	;
 1c4:	77 6c       	addc.b	@r12+,	r7	;
 1c6:	69 62       	addc.b	#4,	r9	;r2 As==10
 1c8:	2f 6c       	addc	@r12,	r15	;
 1ca:	69 62       	addc.b	#4,	r9	;r2 As==10
 1cc:	63 2f       	jc	$-312    	;abs 0x94
 1ce:	6d 69       	addc.b	@r9,	r13	;
 1d0:	
00000268 <.Ldebug_line_start>:
 268:	2d 01 00 00 	mova	&65536,	r13	;0x10000
 26c:	03 00       	mova	@r0,	r3	;
 26e:	dd 00       	cmpa	r0,	r13	;
	...

00000272 <L0^A>:
 272:	01 01       	mova	@r1,	r1	;
 274:	fb 0e       	suba	r14,	r11	;
 276:	0d 00       	mova	@r0,	r13	;
 278:	01 01       	mova	@r1,	r1	;
 27a:	01 01       	mova	@r1,	r1	;
 27c:	00 00       	beq			
 27e:	00 01       	bra	@r1		;
 280:	00 00       	beq			
 282:	01 2e       	jc	$-1020   	;abs 0xfffffffffffffe86
 284:	2e 2f       	jc	$-418    	;abs 0xe2
 286:	6e 65       	addc.b	@r5,	r14	;
 288:	77 6c       	addc.b	@r12+,	r7	;
 28a:	69 62       	addc.b	#4,	r9	;r2 As==10
 28c:	2f 6c       	addc	@r12,	r15	;
 28e:	69 62       	addc.b	#4,	r9	;r2 As==10
 290:	63 2f       	jc	$-312    	;abs 0x158
 292:	
00000399 <.Ldebug_line_start>:
 399:	36 01 00 00 	mova	0(r1),	r6	;
 39d:	03 00       	mova	@r0,	r3	;
 39f:	dd 00       	cmpa	r0,	r13	;
	...

000003a3 <L0^A>:
 3a3:	01 01       	mova	@r1,	r1	;
 3a5:	fb 0e       	suba	r14,	r11	;
 3a7:	0d 00       	mova	@r0,	r13	;
 3a9:	01 01       	mova	@r1,	r1	;
 3ab:	01 01       	mova	@r1,	r1	;
 3ad:	00 00       	beq			
 3af:	00 01       	bra	@r1		;
 3b1:	00 00       	beq			
 3b3:	01 2e       	jc	$-1020   	;abs 0xffffffffffffffb7
 3b5:	2e 2f       	jc	$-418    	;abs 0x213
 3b7:	6e 65       	addc.b	@r5,	r14	;
 3b9:	77 6c       	addc.b	@r12+,	r7	;
 3bb:	69 62       	addc.b	#4,	r9	;r2 As==10
 3bd:	2f 6c       	addc	@r12,	r15	;
 3bf:	69 62       	addc.b	#4,	r9	;r2 As==10
 3c1:	63 2f       	jc	$-312    	;abs 0x289
 3c3:	
Disassembly of section .debug_frame:

00000000 <.debug_frame>:
   0:	10 00       	bra	@r0+		;
   2:	00 00       	beq			
   4:	ff ff ff ff 	and.b	@r15+,	-1(r15)	; 0xffff
   8:	03 00       	mova	@r0,	r3	;
   a:	01 7e       	subc	r14,	r1	;
   c:	00 0c       	bra	@r12		;
   e:	01 02       	mova	@r2,	r1	;
  10:	80 01 00 00 	mova	#65536,	r0	;0x10000
  14:	0c 00       	mova	@r0,	r12	;
  16:	00 00       	beq			
  18:	00 00       	beq			
  1a:	00 00       	beq			
  1c:	38 40 00 00 	mov	#0,	r8	;
  20:	2c 00 00 00 	mova	&0,	r12	;
  24:	0c 00       	mova	@r0,	r12	;
  26:	00 00       	beq			
  28:	00 00       	beq			
  2a:	00 00       	beq			
  2c:	30 40 00 00 	br	#0x0000		;
  30:	08 00       	mova	@r0,	r8	;
  32:	00 00       	beq			
  34:	10 00       	bra	@r0+		;
  36:	00 00       	beq			
  38:	ff ff ff ff 	and.b	@r15+,	-1(r15)	; 0xffff
  3c:	03 00       	mova	@r0,	r3	;
  3e:	01 7e       	subc	r14,	r1	;
  40:	00 0c       	bra	@r12		;
  42:	01 02       	mova	@r2,	r1	;
  44:	80 01 00 00 	mova	#65536,	r0	;0x10000
  48:	0c 00       	mova	@r0,	r12	;
  4a:	00 00       	beq			
  4c:	34 00 00 00 	mova	0(r0),	r4	;
  50:	f0 41 00 00 	pop.b	0x0000		;PC rel. abs addr 0x0052
  54:	12 00       	mova	@r0+,	r2	;
  56:	00 00       	beq			
  58:	10 00       	bra	@r0+		;
  5a:	00 00       	beq			
  5c:	ff ff ff ff 	and.b	@r15+,	-1(r15)	; 0xffff
  60:	03 00       	mova	@r0,	r3	;
  62:	01 7e       	subc	r14,	r1	;
  64:	00 0c       	bra	@r12		;
  66:	01 02       	mova	@r2,	r1	;
  68:	80 01 00 00 	mova	#65536,	r0	;0x10000
  6c:	0c 00       	mova	@r0,	r12	;
  6e:	00 00       	beq			
  70:	58 00       	rrcm	#1,	r8	;
  72:	00 00       	beq			
  74:	02 42       	mov	r2,	r2	;
  76:	00 00       	beq			
  78:	12 00       	mova	@r0+,	r2	;
  7a:	00 00       	beq			
  7c:	10 00       	bra	@r0+		;
  7e:	00 00       	beq			
  80:	ff ff ff ff 	and.b	@r15+,	-1(r15)	; 0xffff
  84:	03 00       	mova	@r0,	r3	;
  86:	01 7e       	subc	r14,	r1	;
  88:	00 0c       	bra	@r12		;
  8a:	01 02       	mova	@r2,	r1	;
  8c:	80 01 00 00 	mova	#65536,	r0	;0x10000
  90:	0c 00       	mova	@r0,	r12	;
  92:	00 00       	beq			
  94:	7c 00 00 00 	mova	r0,	0(r12)	;
  98:	14 42 00 00 	mov	&0x0000,r4	;0x0000
  9c:	12 00       	mova	@r0+,	r2	;
	...

Disassembly of section .debug_str:

00000000 <.debug_str>:
   0:	5f 5f 62 73 	add.b	29538(r15),r15	;0x07362
   4:	
Disassembly of section .debug_loc:

00000000 <.debug_loc>:
   0:	f4 41 00 00 	pop.b	0(r4)		;
   4:	fc 41 00 00 	pop.b	0(r12)		;
   8:	01 00       	mova	@r0,	r1	;
   a:	5c fc 41 00 	and.b	65(r12),r12	;0x00041
   e:	00 fe       	and	r14,	r0	;
  10:	41 00       	rrcm.a	#1,	r1	;
  12:	00 03       	bra	@r3		;
  14:	00 7c       	subc	r12,	r0	;
  16:	02 9f       	cmp	r15,	r2	;
  18:	fe 41 00 00 	pop.b	0(r14)		;
  1c:	ff 41 00 00 	pop.b	0(r15)		;
  20:	01 00       	mova	@r0,	r1	;
  22:	5c 00       	rrcm	#1,	r12	;
  24:	00 00       	beq			
  26:	00 00       	beq			
  28:	00 00       	beq			
  2a:	00 02       	bra	@r2		;
  2c:	42 00       	rrcm.a	#1,	r2	;
  2e:	00 06       	bra	@r6		;
  30:	42 00       	rrcm.a	#1,	r2	;
  32:	00 01       	bra	@r1		;
  34:	00 5d       	add	r13,	r0	;
  36:	06 42       	mov	r2,	r6	;
  38:	00 00       	beq			
  3a:	14 42 00 00 	mov	&0x0000,r4	;0x0000
  3e:	04 00       	mova	@r0,	r4	;
  40:	f3 01       	suba	r1,	r3	;
  42:	5d 9f 00 00 	cmp.b	0(r15),	r13	;
  46:	00 00       	beq			
  48:	00 00       	beq			
  4a:	00 00       	beq			
  4c:	02 42       	mov	r2,	r2	;
  4e:	00 00       	beq			
  50:	06 42       	mov	r2,	r6	;
  52:	00 00       	beq			
  54:	01 00       	mova	@r0,	r1	;
  56:	5e 06       	rlam	#2,	r14	;
  58:	42 00       	rrcm.a	#1,	r2	;
  5a:	00 14       	pushm.a	#1,	r0	;20-bit words
  5c:	42 00       	rrcm.a	#1,	r2	;
  5e:	00 06       	bra	@r6		;
  60:	00 f3       	and	#0,	r0	;r3 As==00
  62:	01 5e       	add	r14,	r1	;
  64:	31 1c 9f 00 	cmpax	#0,	r15	;
  68:	00 00 
  6a:	00 00       	beq			
  6c:	00 00       	beq			
  6e:	00 02       	bra	@r2		;
  70:	42 00       	rrcm.a	#1,	r2	;
  72:	00 0c       	bra	@r12		;
  74:	42 00       	rrcm.a	#1,	r2	;
  76:	00 01       	bra	@r1		;
  78:	00 5d       	add	r13,	r0	;
  7a:	0c 42       	mov	r2,	r12	;
  7c:	00 00       	beq			
  7e:	10 42 00 00 	br	&0x0000		;
  82:	03 00       	mova	@r0,	r3	;
  84:	7d 01 9f 10 	mova	r1,	4255(r13); 0x0109f
  88:	42 00       	rrcm.a	#1,	r2	;
  8a:	00 14       	pushm.a	#1,	r0	;20-bit words
  8c:	42 00       	rrcm.a	#1,	r2	;
  8e:	00 01       	bra	@r1		;
  90:	00 5d       	add	r13,	r0	;
	...
  9a:	14 42 00 00 	mov	&0x0000,r4	;0x0000
  9e:	16 42 00 00 	mov	&0x0000,r6	;0x0000
  a2:	01 00       	mova	@r0,	r1	;
  a4:	5e 16       	popm.a	#6,	r19	;20-bit words
  a6:	42 00       	rrcm.a	#1,	r2	;
  a8:	00 18 42 00 	rrcmx.a	#1,	r2	;
  ac:	00 04       	bra	@r4		;
  ae:	00 f3       	and	#0,	r0	;r3 As==00
  b0:	01 5e       	add	r14,	r1	;
  b2:	9f 18 42 00 	rpt r15 { rrcmx.a	#1,	r2	;
  b6:	00 20       	jnz	$+2      	;abs 0xb8
  b8:	42 00       	rrcm.a	#1,	r2	;
  ba:	00 0b       	bra	@r11		;
  bc:	00 7f       	subc	r15,	r0	;
  be:	00 20       	jnz	$+2      	;abs 0xc0
  c0:	f3 01       	suba	r1,	r3	;
  c2:	5e 22       	jnz	$-834    	;abs 0xfffffffffffffd80
  c4:	7c 00 22 9f 	mova	r0,	-24798(r12); 0xffff9f22
  c8:	20 42       	br	#4		;r2 As==10
  ca:	00 00       	beq			
  cc:	26 42       	mov	#4,	r6	;r2 As==10
  ce:	00 00       	beq			
  d0:	0a 00       	mova	@r0,	r10	;
  d2:	7c 00 7f 00 	mova	r0,	127(r12); 0x0007f
  d6:	1c f3       	and	#1,	r12	;r3 As==01
  d8:	01 5e       	add	r14,	r1	;
  da:	22 9f       	cmp	@r15,	r2	;
	...
  e4:	14 42 00 00 	mov	&0x0000,r4	;0x0000
  e8:	18 42 00 00 	mov	&0x0000,r8	;0x0000
  ec:	01 00       	mova	@r0,	r1	;
  ee:	5c 18 42 00 	rpt #13 { rrcmx.a	#1,	r2	;
  f2:	00 26       	.word	0x2600;	????
  f4:	42 00       	rrcm.a	#1,	r2	;
  f6:	00 01       	bra	@r1		;
  f8:	00 5f       	add	r15,	r0	;
	...

Disassembly of section .debug_ranges:

00000000 <.debug_ranges>:
   0:	38 40 00 00 	mov	#0,	r8	;
   4:	64 40       	mov.b	@r0,	r4	;
   6:	00 00       	beq			
   8:	30 40 00 00 	br	#0x0000		;
   c:	38 40 00 00 	mov	#0,	r8	;
	...
  18:	f0 41 00 00 	pop.b	0x0000		;PC rel. abs addr 0x001a
  1c:	02 42       	mov	r2,	r2	;
	...
  26:	00 00       	beq			
  28:	02 42       	mov	r2,	r2	;
  2a:	00 00       	beq			
  2c:	14 42 00 00 	mov	&0x0000,r4	;0x0000
	...
  38:	14 42 00 00 	mov	&0x0000,r4	;0x0000
  3c:	26 42       	mov	#4,	r6	;r2 As==10
	...

Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	17 3c       	jmp	$+48     	;abs 0x4030

00004002 <_fin>:
    4002:	36 40 ad de 	mov	#-8531,	r6	;#0xdead
    4006:	03 43       	nop			

00004008 <_fin_loop>:
    4008:	ff 3f       	jmp	$+0      	;abs 0x4008

Disassembly of section __reset_vector:

0000fffe <__reset_vector>:
    fffe:	00 40       	interrupt service routine at 0x4000
