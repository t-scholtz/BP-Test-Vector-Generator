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
    4044:	b0 12 f2 40 	call	#16626		;#0x40f2

00004048 <.LVL0>:
    4048:	3e 40 00 00 	mov	#0,	r14	;
    404c:	4d 43       	clr.b	r13		;
    404e:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4052:	b0 12 04 41 	call	#16644		;#0x4104

00004056 <.LVL1>:
    4056:	b0 12 e0 40 	call	#16608		;#0x40e0

0000405a <.LVL2>:
    405a:	4d 43       	clr.b	r13		;
    405c:	4c 43       	clr.b	r12		;
    405e:	b0 12 b0 40 	call	#16560		;#0x40b0

00004062 <.L2>:
    4062:	ff 3f       	jmp	$+0      	;abs 0x4062

00004064 <benchmark_main>:
    4064:	31 80   	sub	#12,	r1	;#0x000c

00004066 <L0^A>:
    4066:	0c 00       	mova	@r0,	r12	;
    4068:	b0 12 b8 40 	call	#16568		;#0x40b8
    406c:	81 4c 08 00 	mov	r12,	8(r1)	;
    4070:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4074:	b0 12 b8 40 	call	#16568		;#0x40b8
    4078:	81 4c 04 00 	mov	r12,	4(r1)	;
    407c:	81 4d 06 00 	mov	r13,	6(r1)	;
    4080:	1e 41 04 00 	mov	4(r1),	r14	;
    4084:	1f 41 06 00 	mov	6(r1),	r15	;
    4088:	1c 41 08 00 	mov	8(r1),	r12	;
    408c:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    4090:	b0 12 9c 41 	call	#16796		;#0x419c
    4094:	81 4c 00 00 	mov	r12,	0(r1)	;
    4098:	81 4d 02 00 	mov	r13,	2(r1)	;
    409c:	2c 41       	mov	@r1,	r12	;
    409e:	1d 41 02 00 	mov	2(r1),	r13	;
    40a2:	b0 12 c2 40 	call	#16578		;#0x40c2
    40a6:	4c 43       	clr.b	r12		;
    40a8:	4d 43       	clr.b	r13		;
    40aa:	31 50 0c 00 	add	#12,	r1	;#0x000c
    40ae:	30 41       	ret			

000040b0 <main>:
    40b0:	b0 12 64 40 	call	#16484		;#0x4064
    40b4:	4c 43       	clr.b	r12		;
    40b6:	30 41       	ret			

000040b8 <getchar_uart>:
    40b8:	6c 43       	mov.b	#2,	r12	;r3 As==10
    40ba:	1d 4c 02 00 	mov	2(r12),	r13	;
    40be:	2c 4c       	mov	@r12,	r12	;
    40c0:	30 41       	ret			

000040c2 <putchar_uart>:
    40c2:	21 82       	sub	#4,	r1	;r2 As==10
    40c4:	81 4c 00 00 	mov	r12,	0(r1)	;
    40c8:	81 4d 02 00 	mov	r13,	2(r1)	;
    40cc:	7c 40 06 00 	mov.b	#6,	r12	;
    40d0:	ac 41 00 00 	mov	@r1,	0(r12)	;
    40d4:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    40d8:	02 00 
    40da:	03 43       	nop			
    40dc:	21 52       	add	#4,	r1	;r2 As==10
    40de:	30 41       	ret			

000040e0 <__libc_init_array>:
    40e0:	3c 40 f6 41 	mov	#16886,	r12	;#0x41f6

000040e4 <.L2>:
    40e4:	3c 90 f6 41 	cmp	#16886,	r12	;#0x41f6
    40e8:	01 20       	jnz	$+4      	;abs 0x40ec

000040ea <.Loc.49.1>:
    40ea:	30 41       	ret			

000040ec <.L3>:
    40ec:	3d 4c       	mov	@r12+,	r13	;

000040ee <.LVL3>:
    40ee:	8d 12       	call	r13		;

000040f0 <.LVL4>:
    40f0:	f9 3f       	jmp	$-12     	;abs 0x40e4

000040f2 <memcpy>:
    40f2:	0f 4c       	mov	r12,	r15	;

000040f4 <L0^A>:
    40f4:	0e 5d       	add	r13,	r14	;

000040f6 <.L2>:
    40f6:	0d 9e       	cmp	r14,	r13	;
    40f8:	01 20       	jnz	$+4      	;abs 0x40fc

000040fa <.Loc.149.1>:
    40fa:	30 41       	ret			

000040fc <.L3>:
    40fc:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00004100 <.LVL4>:
    4100:	1f 53       	inc	r15		;
    4102:	f9 3f       	jmp	$-12     	;abs 0x40f6

00004104 <memset>:
    4104:	0e 5c       	add	r12,	r14	;

00004106 <L0^A>:
    4106:	0f 4c       	mov	r12,	r15	;

00004108 <.L2>:
    4108:	0f 9e       	cmp	r14,	r15	;
    410a:	01 20       	jnz	$+4      	;abs 0x410e

0000410c <.Loc.111.1>:
    410c:	30 41       	ret			

0000410e <.L3>:
    410e:	1f 53       	inc	r15		;

00004110 <.LVL4>:
    4110:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    4114:	f9 3f       	jmp	$-12     	;abs 0x4108

00004116 <udivmodsi4>:
    4116:	0a 12       	push	r10		;

00004118 <L0^A>:
    4118:	09 12       	push	r9		;

0000411a <.LCFI1>:
    411a:	08 12       	push	r8		;

0000411c <.LCFI2>:
    411c:	07 12       	push	r7		;

0000411e <.LCFI3>:
    411e:	06 12       	push	r6		;

00004120 <.LCFI4>:
    4120:	0a 4c       	mov	r12,	r10	;
    4122:	0b 4d       	mov	r13,	r11	;

00004124 <.LVL1>:
    4124:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00004128 <.LVL2>:
    4128:	58 43       	mov.b	#1,	r8	;r3 As==01
    412a:	49 43       	clr.b	r9		;

0000412c <.L2>:
    412c:	0f 9b       	cmp	r11,	r15	;
    412e:	04 28       	jnc	$+10     	;abs 0x4138
    4130:	0b 9f       	cmp	r15,	r11	;
    4132:	07 20       	jnz	$+16     	;abs 0x4142
    4134:	0e 9a       	cmp	r10,	r14	;
    4136:	05 2c       	jc	$+12     	;abs 0x4142

00004138 <.L15>:
    4138:	3c 53       	add	#-1,	r12	;r3 As==11

0000413a <.Loc.38.1>:
    413a:	0c 93       	cmp	#0,	r12	;r3 As==00
    413c:	2c 24       	jz	$+90     	;abs 0x4196

0000413e <.Loc.38.1>:
    413e:	0f 93       	cmp	#0,	r15	;r3 As==00
    4140:	0c 34       	jge	$+26     	;abs 0x415a

00004142 <.L13>:
    4142:	4c 43       	clr.b	r12		;
    4144:	4d 43       	clr.b	r13		;

00004146 <.L8>:
    4146:	07 48       	mov	r8,	r7	;
    4148:	07 d9       	bis	r9,	r7	;
    414a:	07 93       	cmp	#0,	r7	;r3 As==00
    414c:	13 20       	jnz	$+40     	;abs 0x4174

0000414e <.L5>:
    414e:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4152:	02 24       	jz	$+6      	;abs 0x4158
    4154:	0c 4a       	mov	r10,	r12	;
    4156:	0d 4b       	mov	r11,	r13	;

00004158 <.L1>:
    4158:	48 3c       	jmp	$+146    	;abs 0x41ea

0000415a <.L6>:
    415a:	06 4e       	mov	r14,	r6	;
    415c:	07 4f       	mov	r15,	r7	;
    415e:	06 5e       	add	r14,	r6	;
    4160:	07 6f       	addc	r15,	r7	;
    4162:	0e 46       	mov	r6,	r14	;

00004164 <.LVL7>:
    4164:	0f 47       	mov	r7,	r15	;

00004166 <.LVL8>:
    4166:	06 48       	mov	r8,	r6	;
    4168:	07 49       	mov	r9,	r7	;
    416a:	06 58       	add	r8,	r6	;
    416c:	07 69       	addc	r9,	r7	;
    416e:	08 46       	mov	r6,	r8	;

00004170 <.LVL9>:
    4170:	09 47       	mov	r7,	r9	;

00004172 <.LVL10>:
    4172:	dc 3f       	jmp	$-70     	;abs 0x412c

00004174 <.L11>:
    4174:	0b 9f       	cmp	r15,	r11	;
    4176:	08 28       	jnc	$+18     	;abs 0x4188
    4178:	0f 9b       	cmp	r11,	r15	;
    417a:	02 20       	jnz	$+6      	;abs 0x4180
    417c:	0a 9e       	cmp	r14,	r10	;
    417e:	04 28       	jnc	$+10     	;abs 0x4188

00004180 <.L16>:
    4180:	0a 8e       	sub	r14,	r10	;
    4182:	0b 7f       	subc	r15,	r11	;

00004184 <.Loc.48.1>:
    4184:	0c d8       	bis	r8,	r12	;

00004186 <.LVL13>:
    4186:	0d d9       	bis	r9,	r13	;

00004188 <.L9>:
    4188:	12 c3       	clrc			
    418a:	09 10       	rrc	r9		;
    418c:	08 10       	rrc	r8		;

0000418e <.Loc.51.1>:
    418e:	12 c3       	clrc			
    4190:	0f 10       	rrc	r15		;
    4192:	0e 10       	rrc	r14		;
    4194:	d8 3f       	jmp	$-78     	;abs 0x4146

00004196 <.L14>:
    4196:	4c 43       	clr.b	r12		;
    4198:	4d 43       	clr.b	r13		;
    419a:	d9 3f       	jmp	$-76     	;abs 0x414e

0000419c <__mspabi_divli>:
    419c:	0a 12       	push	r10		;

0000419e <.LCFI6>:
    419e:	09 12       	push	r9		;

000041a0 <.LCFI7>:
    41a0:	08 12       	push	r8		;

000041a2 <.LCFI8>:
    41a2:	21 83       	decd	r1		;

000041a4 <L0^A>:
    41a4:	4a 43       	clr.b	r10		;

000041a6 <.Loc.64.1>:
    41a6:	0d 93       	cmp	#0,	r13	;r3 As==00
    41a8:	07 34       	jge	$+16     	;abs 0x41b8

000041aa <.Loc.66.1>:
    41aa:	48 43       	clr.b	r8		;
    41ac:	49 43       	clr.b	r9		;
    41ae:	08 8c       	sub	r12,	r8	;
    41b0:	09 7d       	subc	r13,	r9	;
    41b2:	0c 48       	mov	r8,	r12	;

000041b4 <.LVL20>:
    41b4:	0d 49       	mov	r9,	r13	;

000041b6 <.LVL21>:
    41b6:	5a 43       	mov.b	#1,	r10	;r3 As==01

000041b8 <.L21>:
    41b8:	0f 93       	cmp	#0,	r15	;r3 As==00
    41ba:	07 34       	jge	$+16     	;abs 0x41ca

000041bc <.Loc.72.1>:
    41bc:	48 43       	clr.b	r8		;
    41be:	49 43       	clr.b	r9		;
    41c0:	08 8e       	sub	r14,	r8	;
    41c2:	09 7f       	subc	r15,	r9	;
    41c4:	0e 48       	mov	r8,	r14	;

000041c6 <.LVL23>:
    41c6:	0f 49       	mov	r9,	r15	;

000041c8 <.LVL24>:
    41c8:	1a e3       	xor	#1,	r10	;r3 As==01

000041ca <.L23>:
    41ca:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    41ce:	b0 12 16 41 	call	#16662		;#0x4116

000041d2 <.LVL26>:
    41d2:	0a 93       	cmp	#0,	r10	;r3 As==00
    41d4:	06 24       	jz	$+14     	;abs 0x41e2

000041d6 <.LVL27>:
    41d6:	49 43       	clr.b	r9		;
    41d8:	4a 43       	clr.b	r10		;
    41da:	09 8c       	sub	r12,	r9	;
    41dc:	0a 7d       	subc	r13,	r10	;
    41de:	0c 49       	mov	r9,	r12	;

000041e0 <.LVL28>:
    41e0:	0d 4a       	mov	r10,	r13	;

000041e2 <.L20>:
    41e2:	21 53       	incd	r1		;

000041e4 <.LCFI10>:
    41e4:	04 3c       	jmp	$+10     	;abs 0x41ee

000041e6 <__mspabi_func_epilog_7>:
    41e6:	34 41       	pop	r4		;

000041e8 <__mspabi_func_epilog_6>:
    41e8:	35 41       	pop	r5		;

000041ea <__mspabi_func_epilog_5>:
    41ea:	36 41       	pop	r6		;

000041ec <__mspabi_func_epilog_4>:
    41ec:	37 41       	pop	r7		;

000041ee <__mspabi_func_epilog_3>:
    41ee:	38 41       	pop	r8		;

000041f0 <__mspabi_func_epilog_2>:
    41f0:	39 41       	pop	r9		;

000041f2 <__mspabi_func_epilog_1>:
    41f2:	3a 41       	pop	r10		;
    41f4:	30 41       	ret			

Disassembly of section .stack:

20000000 <.stack>:
	...

