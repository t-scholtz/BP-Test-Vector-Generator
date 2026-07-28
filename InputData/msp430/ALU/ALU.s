Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 66 42 	call	#16998		;#0x4266
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <__mspabi_func_epilog_7>:
    401e:	34 41       	pop	r4		;

00004020 <__mspabi_func_epilog_6>:
    4020:	35 41       	pop	r5		;

00004022 <__mspabi_func_epilog_5>:
    4022:	36 41       	pop	r6		;

00004024 <__mspabi_func_epilog_4>:
    4024:	37 41       	pop	r7		;

00004026 <__mspabi_func_epilog_3>:
    4026:	38 41       	pop	r8		;

00004028 <__mspabi_func_epilog_2>:
    4028:	39 41       	pop	r9		;

0000402a <__mspabi_func_epilog_1>:
    402a:	3a 41       	pop	r10		;
    402c:	30 41       	ret			

0000402e <benchmark_main>:
    402e:	0a 12       	push	r10		;
    4030:	08 12       	push	r8		;
    4032:	07 12       	push	r7		;
    4034:	06 12       	push	r6		;
    4036:	05 12       	push	r5		;
    4038:	04 12       	push	r4		;
    403a:	31 80 0a 00 	sub	#10,	r1	;#0x000a
    403e:	b0 12 6e 42 	call	#17006		;#0x426e
    4042:	06 4c       	mov	r12,	r6	;
    4044:	07 4d       	mov	r13,	r7	;
    4046:	b0 12 6e 42 	call	#17006		;#0x426e
    404a:	04 4c       	mov	r12,	r4	;
    404c:	05 4d       	mov	r13,	r5	;
    404e:	0a 4c       	mov	r12,	r10	;
    4050:	0a 56       	add	r6,	r10	;
    4052:	08 4d       	mov	r13,	r8	;
    4054:	08 67       	addc	r7,	r8	;
    4056:	0c 4a       	mov	r10,	r12	;
    4058:	0d 48       	mov	r8,	r13	;
    405a:	b0 12 78 42 	call	#17016		;#0x4278
    405e:	0c 46       	mov	r6,	r12	;
    4060:	0d 47       	mov	r7,	r13	;
    4062:	0c 84       	sub	r4,	r12	;
    4064:	0d 75       	subc	r5,	r13	;
    4066:	b0 12 78 42 	call	#17016		;#0x4278
    406a:	0e 44       	mov	r4,	r14	;
    406c:	0f 45       	mov	r5,	r15	;
    406e:	0c 46       	mov	r6,	r12	;
    4070:	0d 47       	mov	r7,	r13	;
    4072:	b0 12 be 43 	call	#17342		;#0x43be
    4076:	b0 12 78 42 	call	#17016		;#0x4278
    407a:	0e 44       	mov	r4,	r14	;
    407c:	0f 45       	mov	r5,	r15	;
    407e:	0c 46       	mov	r6,	r12	;
    4080:	0d 47       	mov	r7,	r13	;
    4082:	b0 12 08 43 	call	#17160		;#0x4308
    4086:	b0 12 78 42 	call	#17016		;#0x4278
    408a:	0e 44       	mov	r4,	r14	;
    408c:	0f 45       	mov	r5,	r15	;
    408e:	0c 46       	mov	r6,	r12	;
    4090:	0d 47       	mov	r7,	r13	;
    4092:	b0 12 52 43 	call	#17234		;#0x4352
    4096:	b0 12 78 42 	call	#17016		;#0x4278
    409a:	0c 44       	mov	r4,	r12	;
    409c:	0c f6       	and	r6,	r12	;
    409e:	0d 45       	mov	r5,	r13	;
    40a0:	0d f7       	and	r7,	r13	;
    40a2:	b0 12 78 42 	call	#17016		;#0x4278
    40a6:	0c 44       	mov	r4,	r12	;
    40a8:	0c d6       	bis	r6,	r12	;
    40aa:	81 4c 06 00 	mov	r12,	6(r1)	;
    40ae:	0c 45       	mov	r5,	r12	;
    40b0:	0c d7       	bis	r7,	r12	;
    40b2:	81 4c 08 00 	mov	r12,	8(r1)	;
    40b6:	1c 41 06 00 	mov	6(r1),	r12	;
    40ba:	1d 41 08 00 	mov	8(r1),	r13	;
    40be:	b0 12 78 42 	call	#17016		;#0x4278
    40c2:	0c 44       	mov	r4,	r12	;
    40c4:	0c e6       	xor	r6,	r12	;
    40c6:	0d 45       	mov	r5,	r13	;
    40c8:	0d e7       	xor	r7,	r13	;
    40ca:	b0 12 78 42 	call	#17016		;#0x4278
    40ce:	0c 46       	mov	r6,	r12	;
    40d0:	3c e3       	inv	r12		;
    40d2:	0d 47       	mov	r7,	r13	;
    40d4:	3d e3       	inv	r13		;
    40d6:	b0 12 78 42 	call	#17016		;#0x4278
    40da:	0c 44       	mov	r4,	r12	;
    40dc:	3c e3       	inv	r12		;
    40de:	0d 45       	mov	r5,	r13	;
    40e0:	3d e3       	inv	r13		;
    40e2:	b0 12 78 42 	call	#17016		;#0x4278
    40e6:	0c 46       	mov	r6,	r12	;
    40e8:	0d 47       	mov	r7,	r13	;
    40ea:	0c 5c       	rla	r12		;
    40ec:	0d 6d       	rlc	r13		;
    40ee:	0c 5c       	rla	r12		;
    40f0:	0d 6d       	rlc	r13		;
    40f2:	b0 12 78 42 	call	#17016		;#0x4278
    40f6:	0c 44       	mov	r4,	r12	;
    40f8:	0d 45       	mov	r5,	r13	;
    40fa:	0d 11       	rra	r13		;
    40fc:	0c 10       	rrc	r12		;
    40fe:	0d 11       	rra	r13		;
    4100:	0c 10       	rrc	r12		;
    4102:	b0 12 78 42 	call	#17016		;#0x4278
    4106:	4c 43       	clr.b	r12		;
    4108:	4d 43       	clr.b	r13		;
    410a:	0c 86       	sub	r6,	r12	;
    410c:	0d 77       	subc	r7,	r13	;
    410e:	b0 12 78 42 	call	#17016		;#0x4278
    4112:	0c 44       	mov	r4,	r12	;
    4114:	0d 45       	mov	r5,	r13	;
    4116:	b0 12 78 42 	call	#17016		;#0x4278
    411a:	0c 4a       	mov	r10,	r12	;
    411c:	0d 48       	mov	r8,	r13	;
    411e:	b0 12 78 42 	call	#17016		;#0x4278
    4122:	3a 53       	add	#-1,	r10	;r3 As==11
    4124:	0b 48       	mov	r8,	r11	;
    4126:	3b 63       	addc	#-1,	r11	;r3 As==11
    4128:	0c 4a       	mov	r10,	r12	;
    412a:	0d 4b       	mov	r11,	r13	;
    412c:	81 4b 00 00 	mov	r11,	0(r1)	;
    4130:	b0 12 78 42 	call	#17016		;#0x4278
    4134:	0a 5a       	rla	r10		;
    4136:	81 4a 02 00 	mov	r10,	2(r1)	;
    413a:	2b 41       	mov	@r1,	r11	;
    413c:	0b 6b       	rlc	r11		;
    413e:	81 4b 04 00 	mov	r11,	4(r1)	;
    4142:	1c 41 02 00 	mov	2(r1),	r12	;
    4146:	1d 41 04 00 	mov	4(r1),	r13	;
    414a:	b0 12 78 42 	call	#17016		;#0x4278
    414e:	1c 41 02 00 	mov	2(r1),	r12	;
    4152:	1d 41 04 00 	mov	4(r1),	r13	;
    4156:	0d 11       	rra	r13		;
    4158:	0c 10       	rrc	r12		;
    415a:	b0 12 78 42 	call	#17016		;#0x4278
    415e:	0e 46       	mov	r6,	r14	;
    4160:	0e d7       	bis	r7,	r14	;
    4162:	0c 46       	mov	r6,	r12	;
    4164:	0d 47       	mov	r7,	r13	;
    4166:	0e 93       	cmp	#0,	r14	;r3 As==00
    4168:	24 24       	jz	$+74     	;abs 0x41b2
    416a:	04 d5       	bis	r5,	r4	;
    416c:	0c 43       	clr	r12		;
    416e:	0c 84       	sub	r4,	r12	;
    4170:	04 dc       	bis	r12,	r4	;
    4172:	12 c3       	clrc			
    4174:	04 10       	rrc	r4		;
    4176:	12 c3       	clrc			
    4178:	04 10       	rrc	r4		;
    417a:	12 c3       	clrc			
    417c:	04 10       	rrc	r4		;
    417e:	12 c3       	clrc			
    4180:	04 10       	rrc	r4		;
    4182:	12 c3       	clrc			
    4184:	04 10       	rrc	r4		;
    4186:	12 c3       	clrc			
    4188:	04 10       	rrc	r4		;
    418a:	12 c3       	clrc			
    418c:	04 10       	rrc	r4		;
    418e:	12 c3       	clrc			
    4190:	04 10       	rrc	r4		;
    4192:	12 c3       	clrc			
    4194:	04 10       	rrc	r4		;
    4196:	12 c3       	clrc			
    4198:	04 10       	rrc	r4		;
    419a:	12 c3       	clrc			
    419c:	04 10       	rrc	r4		;
    419e:	12 c3       	clrc			
    41a0:	04 10       	rrc	r4		;
    41a2:	12 c3       	clrc			
    41a4:	04 10       	rrc	r4		;
    41a6:	12 c3       	clrc			
    41a8:	04 10       	rrc	r4		;
    41aa:	12 c3       	clrc			
    41ac:	04 10       	rrc	r4		;
    41ae:	0c 44       	mov	r4,	r12	;
    41b0:	0d 43       	clr	r13		;

000041b2 <.L2>:
    41b2:	b0 12 78 42 	call	#17016		;#0x4278
    41b6:	18 41 06 00 	mov	6(r1),	r8	;
    41ba:	18 d1 08 00 	bis	8(r1),	r8	;
    41be:	0c 43       	clr	r12		;
    41c0:	0c 88       	sub	r8,	r12	;
    41c2:	0c d8       	bis	r8,	r12	;
    41c4:	12 c3       	clrc			
    41c6:	0c 10       	rrc	r12		;
    41c8:	12 c3       	clrc			
    41ca:	0c 10       	rrc	r12		;
    41cc:	12 c3       	clrc			
    41ce:	0c 10       	rrc	r12		;
    41d0:	12 c3       	clrc			
    41d2:	0c 10       	rrc	r12		;
    41d4:	12 c3       	clrc			
    41d6:	0c 10       	rrc	r12		;
    41d8:	12 c3       	clrc			
    41da:	0c 10       	rrc	r12		;
    41dc:	12 c3       	clrc			
    41de:	0c 10       	rrc	r12		;
    41e0:	12 c3       	clrc			
    41e2:	0c 10       	rrc	r12		;
    41e4:	12 c3       	clrc			
    41e6:	0c 10       	rrc	r12		;
    41e8:	12 c3       	clrc			
    41ea:	0c 10       	rrc	r12		;
    41ec:	12 c3       	clrc			
    41ee:	0c 10       	rrc	r12		;
    41f0:	12 c3       	clrc			
    41f2:	0c 10       	rrc	r12		;
    41f4:	12 c3       	clrc			
    41f6:	0c 10       	rrc	r12		;
    41f8:	12 c3       	clrc			
    41fa:	0c 10       	rrc	r12		;
    41fc:	12 c3       	clrc			
    41fe:	0c 10       	rrc	r12		;
    4200:	0d 43       	clr	r13		;
    4202:	b0 12 78 42 	call	#17016		;#0x4278
    4206:	06 d7       	bis	r7,	r6	;
    4208:	0c 46       	mov	r6,	r12	;
    420a:	3c 53       	add	#-1,	r12	;r3 As==11
    420c:	0c c6       	bic	r6,	r12	;
    420e:	12 c3       	clrc			
    4210:	0c 10       	rrc	r12		;
    4212:	12 c3       	clrc			
    4214:	0c 10       	rrc	r12		;
    4216:	12 c3       	clrc			
    4218:	0c 10       	rrc	r12		;
    421a:	12 c3       	clrc			
    421c:	0c 10       	rrc	r12		;
    421e:	12 c3       	clrc			
    4220:	0c 10       	rrc	r12		;
    4222:	12 c3       	clrc			
    4224:	0c 10       	rrc	r12		;
    4226:	12 c3       	clrc			
    4228:	0c 10       	rrc	r12		;
    422a:	12 c3       	clrc			
    422c:	0c 10       	rrc	r12		;
    422e:	12 c3       	clrc			
    4230:	0c 10       	rrc	r12		;
    4232:	12 c3       	clrc			
    4234:	0c 10       	rrc	r12		;
    4236:	12 c3       	clrc			
    4238:	0c 10       	rrc	r12		;
    423a:	12 c3       	clrc			
    423c:	0c 10       	rrc	r12		;
    423e:	12 c3       	clrc			
    4240:	0c 10       	rrc	r12		;
    4242:	12 c3       	clrc			
    4244:	0c 10       	rrc	r12		;
    4246:	12 c3       	clrc			
    4248:	0c 10       	rrc	r12		;
    424a:	0d 43       	clr	r13		;
    424c:	b0 12 78 42 	call	#17016		;#0x4278
    4250:	4c 43       	clr.b	r12		;
    4252:	4d 43       	clr.b	r13		;
    4254:	31 50 0a 00 	add	#10,	r1	;#0x000a
    4258:	34 41       	pop	r4		;
    425a:	35 41       	pop	r5		;
    425c:	36 41       	pop	r6		;
    425e:	37 41       	pop	r7		;
    4260:	38 41       	pop	r8		;
    4262:	3a 41       	pop	r10		;
    4264:	30 41       	ret			

00004266 <main>:
    4266:	b0 12 2e 40 	call	#16430		;#0x402e
    426a:	4c 43       	clr.b	r12		;
    426c:	30 41       	ret			

0000426e <getchar_uart>:
    426e:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4272:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4276:	30 41       	ret			

00004278 <putchar_uart>:
    4278:	82 4c 06 00 	mov	r12,	&0x0006	;
    427c:	82 4d 08 00 	mov	r13,	&0x0008	;
    4280:	30 41       	ret			

00004282 <udivmodsi4>:
    4282:	0a 12       	push	r10		;

00004284 <.LCFI0>:
    4284:	09 12       	push	r9		;

00004286 <.LCFI1>:
    4286:	08 12       	push	r8		;

00004288 <.LCFI2>:
    4288:	07 12       	push	r7		;

0000428a <.LCFI3>:
    428a:	06 12       	push	r6		;

0000428c <.LCFI4>:
    428c:	0a 4c       	mov	r12,	r10	;
    428e:	0b 4d       	mov	r13,	r11	;

00004290 <.LVL1>:
    4290:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00004294 <.LVL2>:
    4294:	58 43       	mov.b	#1,	r8	;r3 As==01
    4296:	49 43       	clr.b	r9		;

00004298 <.L2>:
    4298:	0f 9b       	cmp	r11,	r15	;
    429a:	04 28       	jnc	$+10     	;abs 0x42a4
    429c:	0b 9f       	cmp	r15,	r11	;
    429e:	07 20       	jnz	$+16     	;abs 0x42ae
    42a0:	0e 9a       	cmp	r10,	r14	;
    42a2:	05 2c       	jc	$+12     	;abs 0x42ae

000042a4 <.L15>:
    42a4:	3c 53       	add	#-1,	r12	;r3 As==11

000042a6 <.Loc.38.1>:
    42a6:	0c 93       	cmp	#0,	r12	;r3 As==00
    42a8:	2c 24       	jz	$+90     	;abs 0x4302

000042aa <.Loc.38.1>:
    42aa:	0f 93       	cmp	#0,	r15	;r3 As==00
    42ac:	0c 34       	jge	$+26     	;abs 0x42c6

000042ae <.L13>:
    42ae:	4c 43       	clr.b	r12		;
    42b0:	4d 43       	clr.b	r13		;

000042b2 <.L8>:
    42b2:	07 48       	mov	r8,	r7	;
    42b4:	07 d9       	bis	r9,	r7	;
    42b6:	07 93       	cmp	#0,	r7	;r3 As==00
    42b8:	13 20       	jnz	$+40     	;abs 0x42e0

000042ba <.L5>:
    42ba:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    42be:	02 24       	jz	$+6      	;abs 0x42c4
    42c0:	0c 4a       	mov	r10,	r12	;
    42c2:	0d 4b       	mov	r11,	r13	;

000042c4 <.L1>:
    42c4:	ae 3e       	jmp	$-674    	;abs 0x4022

000042c6 <.L6>:
    42c6:	06 4e       	mov	r14,	r6	;
    42c8:	07 4f       	mov	r15,	r7	;
    42ca:	06 5e       	add	r14,	r6	;
    42cc:	07 6f       	addc	r15,	r7	;
    42ce:	0e 46       	mov	r6,	r14	;

000042d0 <.LVL7>:
    42d0:	0f 47       	mov	r7,	r15	;

000042d2 <.LVL8>:
    42d2:	06 48       	mov	r8,	r6	;
    42d4:	07 49       	mov	r9,	r7	;
    42d6:	06 58       	add	r8,	r6	;
    42d8:	07 69       	addc	r9,	r7	;
    42da:	08 46       	mov	r6,	r8	;

000042dc <.LVL9>:
    42dc:	09 47       	mov	r7,	r9	;

000042de <.LVL10>:
    42de:	dc 3f       	jmp	$-70     	;abs 0x4298

000042e0 <.L11>:
    42e0:	0b 9f       	cmp	r15,	r11	;
    42e2:	08 28       	jnc	$+18     	;abs 0x42f4
    42e4:	0f 9b       	cmp	r11,	r15	;
    42e6:	02 20       	jnz	$+6      	;abs 0x42ec
    42e8:	0a 9e       	cmp	r14,	r10	;
    42ea:	04 28       	jnc	$+10     	;abs 0x42f4

000042ec <.L16>:
    42ec:	0a 8e       	sub	r14,	r10	;
    42ee:	0b 7f       	subc	r15,	r11	;

000042f0 <.Loc.48.1>:
    42f0:	0c d8       	bis	r8,	r12	;

000042f2 <.LVL13>:
    42f2:	0d d9       	bis	r9,	r13	;

000042f4 <.L9>:
    42f4:	12 c3       	clrc			
    42f6:	09 10       	rrc	r9		;
    42f8:	08 10       	rrc	r8		;

000042fa <.Loc.51.1>:
    42fa:	12 c3       	clrc			
    42fc:	0f 10       	rrc	r15		;
    42fe:	0e 10       	rrc	r14		;
    4300:	d8 3f       	jmp	$-78     	;abs 0x42b2

00004302 <.L14>:
    4302:	4c 43       	clr.b	r12		;
    4304:	4d 43       	clr.b	r13		;
    4306:	d9 3f       	jmp	$-76     	;abs 0x42ba

00004308 <__mspabi_divli>:
    4308:	0a 12       	push	r10		;

0000430a <.LCFI6>:
    430a:	09 12       	push	r9		;

0000430c <.LCFI7>:
    430c:	08 12       	push	r8		;

0000430e <.LCFI8>:
    430e:	21 83       	decd	r1		;

00004310 <L0^A>:
    4310:	4a 43       	clr.b	r10		;

00004312 <.Loc.64.1>:
    4312:	0d 93       	cmp	#0,	r13	;r3 As==00
    4314:	07 34       	jge	$+16     	;abs 0x4324

00004316 <.Loc.66.1>:
    4316:	48 43       	clr.b	r8		;
    4318:	49 43       	clr.b	r9		;
    431a:	08 8c       	sub	r12,	r8	;
    431c:	09 7d       	subc	r13,	r9	;
    431e:	0c 48       	mov	r8,	r12	;

00004320 <.LVL20>:
    4320:	0d 49       	mov	r9,	r13	;

00004322 <.LVL21>:
    4322:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004324 <.L21>:
    4324:	0f 93       	cmp	#0,	r15	;r3 As==00
    4326:	07 34       	jge	$+16     	;abs 0x4336

00004328 <.Loc.72.1>:
    4328:	48 43       	clr.b	r8		;
    432a:	49 43       	clr.b	r9		;
    432c:	08 8e       	sub	r14,	r8	;
    432e:	09 7f       	subc	r15,	r9	;
    4330:	0e 48       	mov	r8,	r14	;

00004332 <.LVL23>:
    4332:	0f 49       	mov	r9,	r15	;

00004334 <.LVL24>:
    4334:	1a e3       	xor	#1,	r10	;r3 As==01

00004336 <.L23>:
    4336:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    433a:	b0 12 82 42 	call	#17026		;#0x4282

0000433e <.LVL26>:
    433e:	0a 93       	cmp	#0,	r10	;r3 As==00
    4340:	06 24       	jz	$+14     	;abs 0x434e

00004342 <.LVL27>:
    4342:	49 43       	clr.b	r9		;
    4344:	4a 43       	clr.b	r10		;
    4346:	09 8c       	sub	r12,	r9	;
    4348:	0a 7d       	subc	r13,	r10	;
    434a:	0c 49       	mov	r9,	r12	;

0000434c <.LVL28>:
    434c:	0d 4a       	mov	r10,	r13	;

0000434e <.L20>:
    434e:	21 53       	incd	r1		;

00004350 <.LCFI10>:
    4350:	6a 3e       	jmp	$-810    	;abs 0x4026

00004352 <__mspabi_remli>:
    4352:	0a 12       	push	r10		;

00004354 <L0^A>:
    4354:	09 12       	push	r9		;

00004356 <.LCFI13>:
    4356:	08 12       	push	r8		;

00004358 <.LCFI14>:
    4358:	07 12       	push	r7		;

0000435a <.LCFI15>:
    435a:	06 12       	push	r6		;

0000435c <.LCFI16>:
    435c:	21 83       	decd	r1		;

0000435e <.LCFI17>:
    435e:	08 4c       	mov	r12,	r8	;
    4360:	09 4d       	mov	r13,	r9	;
    4362:	0a 4e       	mov	r14,	r10	;
    4364:	06 4f       	mov	r15,	r6	;

00004366 <.LVL31>:
    4366:	47 43       	clr.b	r7		;

00004368 <.Loc.90.1>:
    4368:	0d 93       	cmp	#0,	r13	;r3 As==00
    436a:	07 34       	jge	$+16     	;abs 0x437a

0000436c <.Loc.92.1>:
    436c:	4c 43       	clr.b	r12		;

0000436e <.LVL32>:
    436e:	4d 43       	clr.b	r13		;
    4370:	0c 88       	sub	r8,	r12	;
    4372:	0d 79       	subc	r9,	r13	;
    4374:	08 4c       	mov	r12,	r8	;
    4376:	09 4d       	mov	r13,	r9	;

00004378 <.LVL33>:
    4378:	57 43       	mov.b	#1,	r7	;r3 As==01

0000437a <.L31>:
    437a:	0c 4a       	mov	r10,	r12	;
    437c:	0d 46       	mov	r6,	r13	;
    437e:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4382:	b0 12 b8 43 	call	#17336		;#0x43b8
    4386:	0e 4c       	mov	r12,	r14	;
    4388:	0e ea       	xor	r10,	r14	;
    438a:	0f 4d       	mov	r13,	r15	;
    438c:	0f e6       	xor	r6,	r15	;
    438e:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    4392:	0e 8c       	sub	r12,	r14	;
    4394:	0f 7d       	subc	r13,	r15	;
    4396:	0c 48       	mov	r8,	r12	;
    4398:	0d 49       	mov	r9,	r13	;
    439a:	b0 12 82 42 	call	#17026		;#0x4282

0000439e <.LVL36>:
    439e:	07 93       	cmp	#0,	r7	;r3 As==00
    43a0:	06 24       	jz	$+14     	;abs 0x43ae

000043a2 <.LVL37>:
    43a2:	4e 43       	clr.b	r14		;
    43a4:	4f 43       	clr.b	r15		;
    43a6:	0e 8c       	sub	r12,	r14	;
    43a8:	0f 7d       	subc	r13,	r15	;
    43aa:	0c 4e       	mov	r14,	r12	;

000043ac <.LVL38>:
    43ac:	0d 4f       	mov	r15,	r13	;

000043ae <.L30>:
    43ae:	21 53       	incd	r1		;

000043b0 <.LCFI18>:
    43b0:	38 3e       	jmp	$-910    	;abs 0x4022

000043b2 <.L1^B2>:
    43b2:	3e 53       	add	#-1,	r14	;r3 As==11

000043b4 <L0^A>:
    43b4:	0d 11       	rra	r13		;
    43b6:	0c 10       	rrc	r12		;

000043b8 <__mspabi_sral>:
    43b8:	0e 93       	cmp	#0,	r14	;r3 As==00
    43ba:	fb 23       	jnz	$-8      	;abs 0x43b2
    43bc:	30 41       	ret			

000043be <__mspabi_mpyl>:
    43be:	0a 12       	push	r10		;

000043c0 <.LCFI10>:
    43c0:	09 12       	push	r9		;

000043c2 <.LCFI11>:
    43c2:	08 12       	push	r8		;

000043c4 <.LCFI12>:
    43c4:	07 12       	push	r7		;

000043c6 <.LCFI13>:
    43c6:	06 12       	push	r6		;

000043c8 <.LCFI14>:
    43c8:	0a 4c       	mov	r12,	r10	;
    43ca:	0b 4d       	mov	r13,	r11	;

000043cc <.LVL27>:
    43cc:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000043d0 <.Loc.30.2>:
    43d0:	4c 43       	clr.b	r12		;

000043d2 <.LVL28>:
    43d2:	4d 43       	clr.b	r13		;

000043d4 <.L6>:
    43d4:	09 4e       	mov	r14,	r9	;
    43d6:	09 df       	bis	r15,	r9	;
    43d8:	09 93       	cmp	#0,	r9	;r3 As==00
    43da:	05 24       	jz	$+12     	;abs 0x43e6
    43dc:	49 48       	mov.b	r8,	r9	;
    43de:	79 53       	add.b	#-1,	r9	;r3 As==11
    43e0:	48 49       	mov.b	r9,	r8	;

000043e2 <.LVL30>:
    43e2:	49 93       	cmp.b	#0,	r9	;r3 As==00
    43e4:	01 20       	jnz	$+4      	;abs 0x43e8

000043e6 <.L5>:
    43e6:	1d 3e       	jmp	$-964    	;abs 0x4022

000043e8 <.L10>:
    43e8:	09 4e       	mov	r14,	r9	;
    43ea:	59 f3       	and.b	#1,	r9	;r3 As==01

000043ec <.Loc.36.2>:
    43ec:	09 93       	cmp	#0,	r9	;r3 As==00
    43ee:	02 24       	jz	$+6      	;abs 0x43f4

000043f0 <.Loc.37.2>:
    43f0:	0c 5a       	add	r10,	r12	;

000043f2 <.LVL31>:
    43f2:	0d 6b       	addc	r11,	r13	;

000043f4 <.L7>:
    43f4:	06 4a       	mov	r10,	r6	;
    43f6:	07 4b       	mov	r11,	r7	;
    43f8:	06 5a       	add	r10,	r6	;
    43fa:	07 6b       	addc	r11,	r7	;
    43fc:	0a 46       	mov	r6,	r10	;

000043fe <.LVL33>:
    43fe:	0b 47       	mov	r7,	r11	;

00004400 <.LVL34>:
    4400:	12 c3       	clrc			
    4402:	0f 10       	rrc	r15		;
    4404:	0e 10       	rrc	r14		;

00004406 <.LVL35>:
    4406:	e6 3f       	jmp	$-50     	;abs 0x43d4

