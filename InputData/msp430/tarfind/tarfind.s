Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 68 42 	call	#17000		;#0x4268
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <__mspabi_func_epilog_7>:
    4024:	34 41       	pop	r4		;

00004026 <__mspabi_func_epilog_6>:
    4026:	35 41       	pop	r5		;

00004028 <__mspabi_func_epilog_5>:
    4028:	36 41       	pop	r6		;

0000402a <__mspabi_func_epilog_4>:
    402a:	37 41       	pop	r7		;

0000402c <__mspabi_func_epilog_3>:
    402c:	38 41       	pop	r8		;

0000402e <__mspabi_func_epilog_2>:
    402e:	39 41       	pop	r9		;

00004030 <__mspabi_func_epilog_1>:
    4030:	3a 41       	pop	r10		;
    4032:	30 41       	ret			

00004034 <benchmark_main>:
    4034:	0a 12       	push	r10		;
    4036:	08 12       	push	r8		;
    4038:	07 12       	push	r7		;
    403a:	06 12       	push	r6		;
    403c:	05 12       	push	r5		;
    403e:	3d 40 0c 0a 	mov	#2572,	r13	;#0x0a0c
    4042:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4046:	b0 12 16 42 	call	#16918		;#0x4216
    404a:	3c 40 0a 0a 	mov	#2570,	r12	;#0x0a0a
    404e:	b0 12 2e 42 	call	#16942		;#0x422e
    4052:	0a 4c       	mov	r12,	r10	;
    4054:	07 4c       	mov	r12,	r7	;
    4056:	37 50 05 00 	add	#5,	r7	;
    405a:	05 4c       	mov	r12,	r5	;
    405c:	35 50 19 0a 	add	#2585,	r5	;#0x0a19
    4060:	06 4c       	mov	r12,	r6	;

00004062 <.L3>:
    4062:	3e 40 01 01 	mov	#257,	r14	;#0x0101
    4066:	4d 43       	clr.b	r13		;
    4068:	0c 46       	mov	r6,	r12	;
    406a:	b0 12 7a 42 	call	#17018		;#0x427a
    406e:	f6 40 30 00 	mov.b	#48,	156(r6)	;#0x0030, 0x009c
    4072:	9c 00 
    4074:	08 46       	mov	r6,	r8	;

00004076 <.L2>:
    4076:	b0 12 3c 41 	call	#16700		;#0x413c
    407a:	7d 40 1a 00 	mov.b	#26,	r13	;#0x001a
    407e:	b0 12 c8 42 	call	#17096		;#0x42c8
    4082:	7c 50 41 00 	add.b	#65,	r12	;#0x0041
    4086:	c8 4c 00 00 	mov.b	r12,	0(r8)	;
    408a:	18 53       	inc	r8		;
    408c:	08 97       	cmp	r7,	r8	;
    408e:	f3 23       	jnz	$-24     	;abs 0x4076
    4090:	f6 40 30 00 	mov.b	#48,	124(r6)	;#0x0030, 0x007c
    4094:	7c 00 
    4096:	36 50 01 01 	add	#257,	r6	;#0x0101
    409a:	07 48       	mov	r8,	r7	;
    409c:	37 50 02 01 	add	#258,	r7	;#0x0102
    40a0:	07 95       	cmp	r5,	r7	;
    40a2:	df 23       	jnz	$-64     	;abs 0x4062
    40a4:	07 4a       	mov	r10,	r7	;
    40a6:	37 50 05 05 	add	#1285,	r7	;#0x0505
    40aa:	06 4a       	mov	r10,	r6	;
    40ac:	36 50 0a 0a 	add	#2570,	r6	;#0x0a0a
    40b0:	48 43       	clr.b	r8		;

000040b2 <.L10>:
    40b2:	05 4a       	mov	r10,	r5	;

000040b4 <.L9>:
    40b4:	6f 45       	mov.b	@r5,	r15	;
    40b6:	c5 93 00 00 	cmp.b	#0,	0(r5)	;r3 As==00
    40ba:	26 24       	jz	$+78     	;abs 0x4108
    40bc:	0b 45       	mov	r5,	r11	;
    40be:	1b 53       	inc	r11		;
    40c0:	0d 47       	mov	r7,	r13	;
    40c2:	06 3c       	jmp	$+14     	;abs 0x40d0

000040c4 <.L27>:
    40c4:	0f 9e       	cmp	r14,	r15	;
    40c6:	07 20       	jnz	$+16     	;abs 0x40d6
    40c8:	0c 4d       	mov	r13,	r12	;
    40ca:	7f 4b       	mov.b	@r11+,	r15	;
    40cc:	0f 93       	cmp	#0,	r15	;r3 As==00
    40ce:	1d 24       	jz	$+60     	;abs 0x410a

000040d0 <.L5>:
    40d0:	7e 4d       	mov.b	@r13+,	r14	;
    40d2:	0e 93       	cmp	#0,	r14	;r3 As==00
    40d4:	f7 23       	jnz	$-16     	;abs 0x40c4

000040d6 <.L6>:
    40d6:	35 50 01 01 	add	#257,	r5	;#0x0101
    40da:	05 96       	cmp	r6,	r5	;
    40dc:	eb 23       	jnz	$-40     	;abs 0x40b4
    40de:	37 50 01 01 	add	#257,	r7	;#0x0101
    40e2:	07 96       	cmp	r6,	r7	;
    40e4:	e6 23       	jnz	$-50     	;abs 0x40b2

000040e6 <.L28>:
    40e6:	0c 4a       	mov	r10,	r12	;
    40e8:	b0 12 66 42 	call	#16998		;#0x4266
    40ec:	38 90 05 00 	cmp	#5,	r8	;
    40f0:	1a 24       	jz	$+54     	;abs 0x4126
    40f2:	7c 40 30 00 	mov.b	#48,	r12	;#0x0030
    40f6:	4d 43       	clr.b	r13		;
    40f8:	b0 12 70 42 	call	#17008		;#0x4270
    40fc:	35 41       	pop	r5		;
    40fe:	36 41       	pop	r6		;
    4100:	37 41       	pop	r7		;
    4102:	38 41       	pop	r8		;
    4104:	3a 41       	pop	r10		;
    4106:	30 41       	ret			

00004108 <.L13>:
    4108:	0c 47       	mov	r7,	r12	;

0000410a <.L4>:
    410a:	cc 93 00 00 	cmp.b	#0,	0(r12)	;r3 As==00
    410e:	e3 23       	jnz	$-56     	;abs 0x40d6
    4110:	4c 48       	mov.b	r8,	r12	;
    4112:	5c 53       	inc.b	r12		;
    4114:	48 4c       	mov.b	r12,	r8	;
    4116:	0d 43       	clr	r13		;
    4118:	b0 12 70 42 	call	#17008		;#0x4270
    411c:	37 50 01 01 	add	#257,	r7	;#0x0101
    4120:	07 96       	cmp	r6,	r7	;
    4122:	c7 23       	jnz	$-112    	;abs 0x40b2
    4124:	e0 3f       	jmp	$-62     	;abs 0x40e6

00004126 <.L14>:
    4126:	7c 40 31 00 	mov.b	#49,	r12	;#0x0031
    412a:	4d 43       	clr.b	r13		;
    412c:	b0 12 70 42 	call	#17008		;#0x4270
    4130:	35 41       	pop	r5		;
    4132:	36 41       	pop	r6		;
    4134:	37 41       	pop	r7		;
    4136:	38 41       	pop	r8		;
    4138:	3a 41       	pop	r10		;
    413a:	30 41       	ret			

0000413c <rand_beebs>:
    413c:	0a 12       	push	r10		;
    413e:	07 12       	push	r7		;
    4140:	06 12       	push	r6		;
    4142:	05 12       	push	r5		;
    4144:	04 12       	push	r4		;
    4146:	1c 42 12 0c 	mov	&0x0c12,r12	;0x0c12
    414a:	1d 42 14 0c 	mov	&0x0c14,r13	;0x0c14
    414e:	04 4c       	mov	r12,	r4	;
    4150:	05 4d       	mov	r13,	r5	;
    4152:	04 54       	rla	r4		;
    4154:	05 65       	rlc	r5		;
    4156:	04 54       	rla	r4		;
    4158:	05 65       	rlc	r5		;
    415a:	04 54       	rla	r4		;
    415c:	05 65       	rlc	r5		;
    415e:	04 54       	rla	r4		;
    4160:	05 65       	rlc	r5		;
    4162:	04 54       	rla	r4		;
    4164:	05 65       	rlc	r5		;
    4166:	04 54       	rla	r4		;
    4168:	05 65       	rlc	r5		;
    416a:	04 54       	rla	r4		;
    416c:	05 65       	rlc	r5		;
    416e:	04 54       	rla	r4		;
    4170:	05 65       	rlc	r5		;
    4172:	04 8c       	sub	r12,	r4	;
    4174:	05 7d       	subc	r13,	r5	;
    4176:	04 54       	rla	r4		;
    4178:	05 65       	rlc	r5		;
    417a:	04 54       	rla	r4		;
    417c:	05 65       	rlc	r5		;
    417e:	04 54       	rla	r4		;
    4180:	05 65       	rlc	r5		;
    4182:	06 44       	mov	r4,	r6	;
    4184:	06 5c       	add	r12,	r6	;
    4186:	07 45       	mov	r5,	r7	;
    4188:	07 6d       	addc	r13,	r7	;
    418a:	06 56       	rla	r6		;
    418c:	07 67       	rlc	r7		;
    418e:	06 56       	rla	r6		;
    4190:	07 67       	rlc	r7		;
    4192:	06 56       	rla	r6		;
    4194:	07 67       	rlc	r7		;
    4196:	06 56       	rla	r6		;
    4198:	07 67       	rlc	r7		;
    419a:	06 56       	rla	r6		;
    419c:	07 67       	rlc	r7		;
    419e:	06 56       	rla	r6		;
    41a0:	07 67       	rlc	r7		;
    41a2:	06 56       	rla	r6		;
    41a4:	07 67       	rlc	r7		;
    41a6:	0a 46       	mov	r6,	r10	;
    41a8:	0a 5c       	add	r12,	r10	;
    41aa:	0b 47       	mov	r7,	r11	;
    41ac:	0b 6d       	addc	r13,	r11	;
    41ae:	0a 5a       	rla	r10		;
    41b0:	0b 6b       	rlc	r11		;
    41b2:	0a 5a       	rla	r10		;
    41b4:	0b 6b       	rlc	r11		;
    41b6:	0a 5a       	rla	r10		;
    41b8:	0b 6b       	rlc	r11		;
    41ba:	0a 8c       	sub	r12,	r10	;
    41bc:	0b 7d       	subc	r13,	r11	;
    41be:	06 4a       	mov	r10,	r6	;
    41c0:	07 4b       	mov	r11,	r7	;
    41c2:	06 56       	rla	r6		;
    41c4:	07 67       	rlc	r7		;
    41c6:	06 56       	rla	r6		;
    41c8:	07 67       	rlc	r7		;
    41ca:	06 56       	rla	r6		;
    41cc:	07 67       	rlc	r7		;
    41ce:	06 56       	rla	r6		;
    41d0:	07 67       	rlc	r7		;
    41d2:	06 56       	rla	r6		;
    41d4:	07 67       	rlc	r7		;
    41d6:	0e 4a       	mov	r10,	r14	;
    41d8:	0e 56       	add	r6,	r14	;
    41da:	0f 4b       	mov	r11,	r15	;
    41dc:	0f 67       	addc	r7,	r15	;
    41de:	0e 5e       	rla	r14		;
    41e0:	0f 6f       	rlc	r15		;
    41e2:	0e 5e       	rla	r14		;
    41e4:	0f 6f       	rlc	r15		;
    41e6:	0e 8c       	sub	r12,	r14	;
    41e8:	0f 7d       	subc	r13,	r15	;
    41ea:	0e 5e       	rla	r14		;
    41ec:	0f 6f       	rlc	r15		;
    41ee:	0e 5e       	rla	r14		;
    41f0:	0f 6f       	rlc	r15		;
    41f2:	0e 5c       	add	r12,	r14	;
    41f4:	0c 4f       	mov	r15,	r12	;
    41f6:	0c 6d       	addc	r13,	r12	;
    41f8:	3e 50 39 30 	add	#12345,	r14	;#0x3039
    41fc:	0c 63       	adc	r12		;
    41fe:	3c f0 ff 7f 	and	#32767,	r12	;#0x7fff
    4202:	82 4e 12 0c 	mov	r14,	&0x0c12	;
    4206:	82 4c 14 0c 	mov	r12,	&0x0c14	;
    420a:	34 41       	pop	r4		;
    420c:	35 41       	pop	r5		;
    420e:	36 41       	pop	r6		;
    4210:	37 41       	pop	r7		;
    4212:	3a 41       	pop	r10		;
    4214:	30 41       	ret			

00004216 <init_heap_beebs>:
    4216:	82 43 12 0c 	mov	#0,	&0x0c12	;r3 As==00
    421a:	82 43 14 0c 	mov	#0,	&0x0c14	;r3 As==00
    421e:	82 43 0c 0c 	mov	#0,	&0x0c0c	;r3 As==00
    4222:	82 4c 10 0c 	mov	r12,	&0x0c10	;
    4226:	0c 5d       	add	r13,	r12	;
    4228:	82 4c 0e 0c 	mov	r12,	&0x0c0e	;
    422c:	30 41       	ret			

0000422e <malloc_beebs>:
    422e:	0d 4c       	mov	r12,	r13	;
    4230:	0c 93       	cmp	#0,	r12	;r3 As==00
    4232:	17 24       	jz	$+48     	;abs 0x4262
    4234:	1c 42 10 0c 	mov	&0x0c10,r12	;0x0c10
    4238:	0e 4c       	mov	r12,	r14	;
    423a:	0e 5d       	add	r13,	r14	;
    423c:	1d 52 0c 0c 	add	&0x0c0c,r13	;0x0c0c
    4240:	1e b3       	bit	#1,	r14	;r3 As==01
    4242:	08 20       	jnz	$+18     	;abs 0x4254
    4244:	82 4d 0c 0c 	mov	r13,	&0x0c0c	;
    4248:	82 9e 0e 0c 	cmp	r14,	&0x0c0e	;
    424c:	0a 28       	jnc	$+22     	;abs 0x4262

0000424e <.L14>:
    424e:	82 4e 10 0c 	mov	r14,	&0x0c10	;
    4252:	30 41       	ret			

00004254 <.L10>:
    4254:	1e 53       	inc	r14		;
    4256:	1d 53       	inc	r13		;
    4258:	82 4d 0c 0c 	mov	r13,	&0x0c0c	;
    425c:	82 9e 0e 0c 	cmp	r14,	&0x0c0e	;
    4260:	f6 2f       	jc	$-18     	;abs 0x424e

00004262 <.L12>:
    4262:	4c 43       	clr.b	r12		;
    4264:	30 41       	ret			

00004266 <free_beebs>:
    4266:	30 41       	ret			

00004268 <main>:
    4268:	b0 12 34 40 	call	#16436		;#0x4034
    426c:	4c 43       	clr.b	r12		;
    426e:	30 41       	ret			

00004270 <putchar_uart>:
    4270:	82 4c 06 00 	mov	r12,	&0x0006	;
    4274:	82 4d 08 00 	mov	r13,	&0x0008	;
    4278:	30 41       	ret			

0000427a <memset>:
    427a:	0e 5c       	add	r12,	r14	;

0000427c <.LVL2>:
    427c:	0f 4c       	mov	r12,	r15	;

0000427e <.L2>:
    427e:	0f 9e       	cmp	r14,	r15	;
    4280:	01 20       	jnz	$+4      	;abs 0x4284

00004282 <.Loc.104.1>:
    4282:	30 41       	ret			

00004284 <.L3>:
    4284:	1f 53       	inc	r15		;

00004286 <.LVL4>:
    4286:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    428a:	f9 3f       	jmp	$-12     	;abs 0x427e

0000428c <udivmodhi4>:
    428c:	0f 4c       	mov	r12,	r15	;

0000428e <L0^A>:
    428e:	7c 40 11 00 	mov.b	#17,	r12	;#0x0011

00004292 <.LVL2>:
    4292:	5b 43       	mov.b	#1,	r11	;r3 As==01

00004294 <.L2>:
    4294:	0d 9f       	cmp	r15,	r13	;
    4296:	05 2c       	jc	$+12     	;abs 0x42a2
    4298:	3c 53       	add	#-1,	r12	;r3 As==11

0000429a <.Loc.38.1>:
    429a:	0c 93       	cmp	#0,	r12	;r3 As==00
    429c:	05 24       	jz	$+12     	;abs 0x42a8

0000429e <.Loc.38.1>:
    429e:	0d 93       	cmp	#0,	r13	;r3 As==00
    42a0:	07 34       	jge	$+16     	;abs 0x42b0

000042a2 <.L10>:
    42a2:	4c 43       	clr.b	r12		;

000042a4 <.L6>:
    42a4:	0b 93       	cmp	#0,	r11	;r3 As==00
    42a6:	07 20       	jnz	$+16     	;abs 0x42b6

000042a8 <.L4>:
    42a8:	0e 93       	cmp	#0,	r14	;r3 As==00
    42aa:	01 24       	jz	$+4      	;abs 0x42ae
    42ac:	0c 4f       	mov	r15,	r12	;

000042ae <.L1>:
    42ae:	30 41       	ret			

000042b0 <.L5>:
    42b0:	0d 5d       	rla	r13		;

000042b2 <.Loc.41.1>:
    42b2:	0b 5b       	rla	r11		;
    42b4:	ef 3f       	jmp	$-32     	;abs 0x4294

000042b6 <.L8>:
    42b6:	0f 9d       	cmp	r13,	r15	;
    42b8:	02 28       	jnc	$+6      	;abs 0x42be

000042ba <.Loc.47.1>:
    42ba:	0f 8d       	sub	r13,	r15	;

000042bc <.Loc.48.1>:
    42bc:	0c db       	bis	r11,	r12	;

000042be <.L7>:
    42be:	12 c3       	clrc			
    42c0:	0b 10       	rrc	r11		;

000042c2 <.Loc.51.1>:
    42c2:	12 c3       	clrc			
    42c4:	0d 10       	rrc	r13		;
    42c6:	ee 3f       	jmp	$-34     	;abs 0x42a4

000042c8 <__mspabi_remi>:
    42c8:	0a 12       	push	r10		;

000042ca <.LCFI2>:
    42ca:	09 12       	push	r9		;

000042cc <L0^A>:
    42cc:	08 12       	push	r8		;

000042ce <.LCFI4>:
    42ce:	0a 4c       	mov	r12,	r10	;
    42d0:	09 4d       	mov	r13,	r9	;

000042d2 <.LVL24>:
    42d2:	48 43       	clr.b	r8		;

000042d4 <.Loc.90.1>:
    42d4:	0c 93       	cmp	#0,	r12	;r3 As==00
    42d6:	04 34       	jge	$+10     	;abs 0x42e0

000042d8 <.Loc.92.1>:
    42d8:	4c 43       	clr.b	r12		;

000042da <.LVL25>:
    42da:	0c 8a       	sub	r10,	r12	;
    42dc:	0a 4c       	mov	r12,	r10	;

000042de <.LVL26>:
    42de:	58 43       	mov.b	#1,	r8	;r3 As==01

000042e0 <.L26>:
    42e0:	0c 49       	mov	r9,	r12	;
    42e2:	7d 40 0f 00 	mov.b	#15,	r13	;#0x000f

000042e6 <.LVL28>:
    42e6:	b0 12 08 43 	call	#17160		;#0x4308

000042ea <.LVL29>:
    42ea:	09 ec       	xor	r12,	r9	;

000042ec <.LVL30>:
    42ec:	5e 43       	mov.b	#1,	r14	;r3 As==01
    42ee:	0d 49       	mov	r9,	r13	;
    42f0:	0d 8c       	sub	r12,	r13	;
    42f2:	0c 4a       	mov	r10,	r12	;
    42f4:	b0 12 8c 42 	call	#17036		;#0x428c

000042f8 <.LVL31>:
    42f8:	08 93       	cmp	#0,	r8	;r3 As==00
    42fa:	03 24       	jz	$+8      	;abs 0x4302

000042fc <.LVL32>:
    42fc:	4d 43       	clr.b	r13		;
    42fe:	0d 8c       	sub	r12,	r13	;
    4300:	0c 4d       	mov	r13,	r12	;

00004302 <.L25>:
    4302:	94 3e       	jmp	$-726    	;abs 0x402c

00004304 <.L1^B1>:
    4304:	3d 53       	add	#-1,	r13	;r3 As==11

00004306 <L0^A>:
    4306:	0c 11       	rra	r12		;

00004308 <__mspabi_srai>:
    4308:	0d 93       	cmp	#0,	r13	;r3 As==00
    430a:	fc 23       	jnz	$-6      	;abs 0x4304
    430c:	30 41       	ret			

