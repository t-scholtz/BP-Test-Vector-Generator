Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 6c 42 	call	#17004		;#0x426c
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
    403e:	04 12       	push	r4		;
    4040:	31 80 0a 00 	sub	#10,	r1	;#0x000a
    4044:	b0 12 74 42 	call	#17012		;#0x4274
    4048:	06 4c       	mov	r12,	r6	;
    404a:	07 4d       	mov	r13,	r7	;
    404c:	b0 12 74 42 	call	#17012		;#0x4274
    4050:	04 4c       	mov	r12,	r4	;
    4052:	05 4d       	mov	r13,	r5	;
    4054:	0a 4c       	mov	r12,	r10	;
    4056:	0a 56       	add	r6,	r10	;
    4058:	08 4d       	mov	r13,	r8	;
    405a:	08 67       	addc	r7,	r8	;
    405c:	0c 4a       	mov	r10,	r12	;
    405e:	0d 48       	mov	r8,	r13	;
    4060:	b0 12 7e 42 	call	#17022		;#0x427e
    4064:	0c 46       	mov	r6,	r12	;
    4066:	0d 47       	mov	r7,	r13	;
    4068:	0c 84       	sub	r4,	r12	;
    406a:	0d 75       	subc	r5,	r13	;
    406c:	b0 12 7e 42 	call	#17022		;#0x427e
    4070:	0e 44       	mov	r4,	r14	;
    4072:	0f 45       	mov	r5,	r15	;
    4074:	0c 46       	mov	r6,	r12	;
    4076:	0d 47       	mov	r7,	r13	;
    4078:	b0 12 c4 43 	call	#17348		;#0x43c4
    407c:	b0 12 7e 42 	call	#17022		;#0x427e
    4080:	0e 44       	mov	r4,	r14	;
    4082:	0f 45       	mov	r5,	r15	;
    4084:	0c 46       	mov	r6,	r12	;
    4086:	0d 47       	mov	r7,	r13	;
    4088:	b0 12 0e 43 	call	#17166		;#0x430e
    408c:	b0 12 7e 42 	call	#17022		;#0x427e
    4090:	0e 44       	mov	r4,	r14	;
    4092:	0f 45       	mov	r5,	r15	;
    4094:	0c 46       	mov	r6,	r12	;
    4096:	0d 47       	mov	r7,	r13	;
    4098:	b0 12 58 43 	call	#17240		;#0x4358
    409c:	b0 12 7e 42 	call	#17022		;#0x427e
    40a0:	0c 44       	mov	r4,	r12	;
    40a2:	0c f6       	and	r6,	r12	;
    40a4:	0d 45       	mov	r5,	r13	;
    40a6:	0d f7       	and	r7,	r13	;
    40a8:	b0 12 7e 42 	call	#17022		;#0x427e
    40ac:	0c 44       	mov	r4,	r12	;
    40ae:	0c d6       	bis	r6,	r12	;
    40b0:	81 4c 06 00 	mov	r12,	6(r1)	;
    40b4:	0c 45       	mov	r5,	r12	;
    40b6:	0c d7       	bis	r7,	r12	;
    40b8:	81 4c 08 00 	mov	r12,	8(r1)	;
    40bc:	1c 41 06 00 	mov	6(r1),	r12	;
    40c0:	1d 41 08 00 	mov	8(r1),	r13	;
    40c4:	b0 12 7e 42 	call	#17022		;#0x427e
    40c8:	0c 44       	mov	r4,	r12	;
    40ca:	0c e6       	xor	r6,	r12	;
    40cc:	0d 45       	mov	r5,	r13	;
    40ce:	0d e7       	xor	r7,	r13	;
    40d0:	b0 12 7e 42 	call	#17022		;#0x427e
    40d4:	0c 46       	mov	r6,	r12	;
    40d6:	3c e3       	inv	r12		;
    40d8:	0d 47       	mov	r7,	r13	;
    40da:	3d e3       	inv	r13		;
    40dc:	b0 12 7e 42 	call	#17022		;#0x427e
    40e0:	0c 44       	mov	r4,	r12	;
    40e2:	3c e3       	inv	r12		;
    40e4:	0d 45       	mov	r5,	r13	;
    40e6:	3d e3       	inv	r13		;
    40e8:	b0 12 7e 42 	call	#17022		;#0x427e
    40ec:	0c 46       	mov	r6,	r12	;
    40ee:	0d 47       	mov	r7,	r13	;
    40f0:	0c 5c       	rla	r12		;
    40f2:	0d 6d       	rlc	r13		;
    40f4:	0c 5c       	rla	r12		;
    40f6:	0d 6d       	rlc	r13		;
    40f8:	b0 12 7e 42 	call	#17022		;#0x427e
    40fc:	0c 44       	mov	r4,	r12	;
    40fe:	0d 45       	mov	r5,	r13	;
    4100:	0d 11       	rra	r13		;
    4102:	0c 10       	rrc	r12		;
    4104:	0d 11       	rra	r13		;
    4106:	0c 10       	rrc	r12		;
    4108:	b0 12 7e 42 	call	#17022		;#0x427e
    410c:	4c 43       	clr.b	r12		;
    410e:	4d 43       	clr.b	r13		;
    4110:	0c 86       	sub	r6,	r12	;
    4112:	0d 77       	subc	r7,	r13	;
    4114:	b0 12 7e 42 	call	#17022		;#0x427e
    4118:	0c 44       	mov	r4,	r12	;
    411a:	0d 45       	mov	r5,	r13	;
    411c:	b0 12 7e 42 	call	#17022		;#0x427e
    4120:	0c 4a       	mov	r10,	r12	;
    4122:	0d 48       	mov	r8,	r13	;
    4124:	b0 12 7e 42 	call	#17022		;#0x427e
    4128:	3a 53       	add	#-1,	r10	;r3 As==11
    412a:	0b 48       	mov	r8,	r11	;
    412c:	3b 63       	addc	#-1,	r11	;r3 As==11
    412e:	0c 4a       	mov	r10,	r12	;
    4130:	0d 4b       	mov	r11,	r13	;
    4132:	81 4b 00 00 	mov	r11,	0(r1)	;
    4136:	b0 12 7e 42 	call	#17022		;#0x427e
    413a:	0a 5a       	rla	r10		;
    413c:	81 4a 02 00 	mov	r10,	2(r1)	;
    4140:	2b 41       	mov	@r1,	r11	;
    4142:	0b 6b       	rlc	r11		;
    4144:	81 4b 04 00 	mov	r11,	4(r1)	;
    4148:	1c 41 02 00 	mov	2(r1),	r12	;
    414c:	1d 41 04 00 	mov	4(r1),	r13	;
    4150:	b0 12 7e 42 	call	#17022		;#0x427e
    4154:	1c 41 02 00 	mov	2(r1),	r12	;
    4158:	1d 41 04 00 	mov	4(r1),	r13	;
    415c:	0d 11       	rra	r13		;
    415e:	0c 10       	rrc	r12		;
    4160:	b0 12 7e 42 	call	#17022		;#0x427e
    4164:	0e 46       	mov	r6,	r14	;
    4166:	0e d7       	bis	r7,	r14	;
    4168:	0c 46       	mov	r6,	r12	;
    416a:	0d 47       	mov	r7,	r13	;
    416c:	0e 93       	cmp	#0,	r14	;r3 As==00
    416e:	24 24       	jz	$+74     	;abs 0x41b8
    4170:	04 d5       	bis	r5,	r4	;
    4172:	0c 43       	clr	r12		;
    4174:	0c 84       	sub	r4,	r12	;
    4176:	04 dc       	bis	r12,	r4	;
    4178:	12 c3       	clrc			
    417a:	04 10       	rrc	r4		;
    417c:	12 c3       	clrc			
    417e:	04 10       	rrc	r4		;
    4180:	12 c3       	clrc			
    4182:	04 10       	rrc	r4		;
    4184:	12 c3       	clrc			
    4186:	04 10       	rrc	r4		;
    4188:	12 c3       	clrc			
    418a:	04 10       	rrc	r4		;
    418c:	12 c3       	clrc			
    418e:	04 10       	rrc	r4		;
    4190:	12 c3       	clrc			
    4192:	04 10       	rrc	r4		;
    4194:	12 c3       	clrc			
    4196:	04 10       	rrc	r4		;
    4198:	12 c3       	clrc			
    419a:	04 10       	rrc	r4		;
    419c:	12 c3       	clrc			
    419e:	04 10       	rrc	r4		;
    41a0:	12 c3       	clrc			
    41a2:	04 10       	rrc	r4		;
    41a4:	12 c3       	clrc			
    41a6:	04 10       	rrc	r4		;
    41a8:	12 c3       	clrc			
    41aa:	04 10       	rrc	r4		;
    41ac:	12 c3       	clrc			
    41ae:	04 10       	rrc	r4		;
    41b0:	12 c3       	clrc			
    41b2:	04 10       	rrc	r4		;
    41b4:	0c 44       	mov	r4,	r12	;
    41b6:	0d 43       	clr	r13		;

000041b8 <.L2>:
    41b8:	b0 12 7e 42 	call	#17022		;#0x427e
    41bc:	18 41 06 00 	mov	6(r1),	r8	;
    41c0:	18 d1 08 00 	bis	8(r1),	r8	;
    41c4:	0c 43       	clr	r12		;
    41c6:	0c 88       	sub	r8,	r12	;
    41c8:	0c d8       	bis	r8,	r12	;
    41ca:	12 c3       	clrc			
    41cc:	0c 10       	rrc	r12		;
    41ce:	12 c3       	clrc			
    41d0:	0c 10       	rrc	r12		;
    41d2:	12 c3       	clrc			
    41d4:	0c 10       	rrc	r12		;
    41d6:	12 c3       	clrc			
    41d8:	0c 10       	rrc	r12		;
    41da:	12 c3       	clrc			
    41dc:	0c 10       	rrc	r12		;
    41de:	12 c3       	clrc			
    41e0:	0c 10       	rrc	r12		;
    41e2:	12 c3       	clrc			
    41e4:	0c 10       	rrc	r12		;
    41e6:	12 c3       	clrc			
    41e8:	0c 10       	rrc	r12		;
    41ea:	12 c3       	clrc			
    41ec:	0c 10       	rrc	r12		;
    41ee:	12 c3       	clrc			
    41f0:	0c 10       	rrc	r12		;
    41f2:	12 c3       	clrc			
    41f4:	0c 10       	rrc	r12		;
    41f6:	12 c3       	clrc			
    41f8:	0c 10       	rrc	r12		;
    41fa:	12 c3       	clrc			
    41fc:	0c 10       	rrc	r12		;
    41fe:	12 c3       	clrc			
    4200:	0c 10       	rrc	r12		;
    4202:	12 c3       	clrc			
    4204:	0c 10       	rrc	r12		;
    4206:	0d 43       	clr	r13		;
    4208:	b0 12 7e 42 	call	#17022		;#0x427e
    420c:	06 d7       	bis	r7,	r6	;
    420e:	0c 46       	mov	r6,	r12	;
    4210:	3c 53       	add	#-1,	r12	;r3 As==11
    4212:	0c c6       	bic	r6,	r12	;
    4214:	12 c3       	clrc			
    4216:	0c 10       	rrc	r12		;
    4218:	12 c3       	clrc			
    421a:	0c 10       	rrc	r12		;
    421c:	12 c3       	clrc			
    421e:	0c 10       	rrc	r12		;
    4220:	12 c3       	clrc			
    4222:	0c 10       	rrc	r12		;
    4224:	12 c3       	clrc			
    4226:	0c 10       	rrc	r12		;
    4228:	12 c3       	clrc			
    422a:	0c 10       	rrc	r12		;
    422c:	12 c3       	clrc			
    422e:	0c 10       	rrc	r12		;
    4230:	12 c3       	clrc			
    4232:	0c 10       	rrc	r12		;
    4234:	12 c3       	clrc			
    4236:	0c 10       	rrc	r12		;
    4238:	12 c3       	clrc			
    423a:	0c 10       	rrc	r12		;
    423c:	12 c3       	clrc			
    423e:	0c 10       	rrc	r12		;
    4240:	12 c3       	clrc			
    4242:	0c 10       	rrc	r12		;
    4244:	12 c3       	clrc			
    4246:	0c 10       	rrc	r12		;
    4248:	12 c3       	clrc			
    424a:	0c 10       	rrc	r12		;
    424c:	12 c3       	clrc			
    424e:	0c 10       	rrc	r12		;
    4250:	0d 43       	clr	r13		;
    4252:	b0 12 7e 42 	call	#17022		;#0x427e
    4256:	4c 43       	clr.b	r12		;
    4258:	4d 43       	clr.b	r13		;
    425a:	31 50 0a 00 	add	#10,	r1	;#0x000a
    425e:	34 41       	pop	r4		;
    4260:	35 41       	pop	r5		;
    4262:	36 41       	pop	r6		;
    4264:	37 41       	pop	r7		;
    4266:	38 41       	pop	r8		;
    4268:	3a 41       	pop	r10		;
    426a:	30 41       	ret			

0000426c <main>:
    426c:	b0 12 34 40 	call	#16436		;#0x4034
    4270:	4c 43       	clr.b	r12		;
    4272:	30 41       	ret			

00004274 <getchar_uart>:
    4274:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4278:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    427c:	30 41       	ret			

0000427e <putchar_uart>:
    427e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4282:	82 4d 08 00 	mov	r13,	&0x0008	;
    4286:	30 41       	ret			

00004288 <udivmodsi4>:
    4288:	0a 12       	push	r10		;

0000428a <.LCFI0>:
    428a:	09 12       	push	r9		;

0000428c <.LCFI1>:
    428c:	08 12       	push	r8		;

0000428e <.LCFI2>:
    428e:	07 12       	push	r7		;

00004290 <.LCFI3>:
    4290:	06 12       	push	r6		;

00004292 <.LCFI4>:
    4292:	0a 4c       	mov	r12,	r10	;
    4294:	0b 4d       	mov	r13,	r11	;

00004296 <.LVL1>:
    4296:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000429a <.LVL2>:
    429a:	58 43       	mov.b	#1,	r8	;r3 As==01
    429c:	49 43       	clr.b	r9		;

0000429e <.L2>:
    429e:	0f 9b       	cmp	r11,	r15	;
    42a0:	04 28       	jnc	$+10     	;abs 0x42aa
    42a2:	0b 9f       	cmp	r15,	r11	;
    42a4:	07 20       	jnz	$+16     	;abs 0x42b4
    42a6:	0e 9a       	cmp	r10,	r14	;
    42a8:	05 2c       	jc	$+12     	;abs 0x42b4

000042aa <.L15>:
    42aa:	3c 53       	add	#-1,	r12	;r3 As==11

000042ac <.Loc.38.1>:
    42ac:	0c 93       	cmp	#0,	r12	;r3 As==00
    42ae:	2c 24       	jz	$+90     	;abs 0x4308

000042b0 <.Loc.38.1>:
    42b0:	0f 93       	cmp	#0,	r15	;r3 As==00
    42b2:	0c 34       	jge	$+26     	;abs 0x42cc

000042b4 <.L13>:
    42b4:	4c 43       	clr.b	r12		;
    42b6:	4d 43       	clr.b	r13		;

000042b8 <.L8>:
    42b8:	07 48       	mov	r8,	r7	;
    42ba:	07 d9       	bis	r9,	r7	;
    42bc:	07 93       	cmp	#0,	r7	;r3 As==00
    42be:	13 20       	jnz	$+40     	;abs 0x42e6

000042c0 <.L5>:
    42c0:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    42c4:	02 24       	jz	$+6      	;abs 0x42ca
    42c6:	0c 4a       	mov	r10,	r12	;
    42c8:	0d 4b       	mov	r11,	r13	;

000042ca <.L1>:
    42ca:	ae 3e       	jmp	$-674    	;abs 0x4028

000042cc <.L6>:
    42cc:	06 4e       	mov	r14,	r6	;
    42ce:	07 4f       	mov	r15,	r7	;
    42d0:	06 5e       	add	r14,	r6	;
    42d2:	07 6f       	addc	r15,	r7	;
    42d4:	0e 46       	mov	r6,	r14	;

000042d6 <.LVL7>:
    42d6:	0f 47       	mov	r7,	r15	;

000042d8 <.LVL8>:
    42d8:	06 48       	mov	r8,	r6	;
    42da:	07 49       	mov	r9,	r7	;
    42dc:	06 58       	add	r8,	r6	;
    42de:	07 69       	addc	r9,	r7	;
    42e0:	08 46       	mov	r6,	r8	;

000042e2 <.LVL9>:
    42e2:	09 47       	mov	r7,	r9	;

000042e4 <.LVL10>:
    42e4:	dc 3f       	jmp	$-70     	;abs 0x429e

000042e6 <.L11>:
    42e6:	0b 9f       	cmp	r15,	r11	;
    42e8:	08 28       	jnc	$+18     	;abs 0x42fa
    42ea:	0f 9b       	cmp	r11,	r15	;
    42ec:	02 20       	jnz	$+6      	;abs 0x42f2
    42ee:	0a 9e       	cmp	r14,	r10	;
    42f0:	04 28       	jnc	$+10     	;abs 0x42fa

000042f2 <.L16>:
    42f2:	0a 8e       	sub	r14,	r10	;
    42f4:	0b 7f       	subc	r15,	r11	;

000042f6 <.Loc.48.1>:
    42f6:	0c d8       	bis	r8,	r12	;

000042f8 <.LVL13>:
    42f8:	0d d9       	bis	r9,	r13	;

000042fa <.L9>:
    42fa:	12 c3       	clrc			
    42fc:	09 10       	rrc	r9		;
    42fe:	08 10       	rrc	r8		;

00004300 <.Loc.51.1>:
    4300:	12 c3       	clrc			
    4302:	0f 10       	rrc	r15		;
    4304:	0e 10       	rrc	r14		;
    4306:	d8 3f       	jmp	$-78     	;abs 0x42b8

00004308 <.L14>:
    4308:	4c 43       	clr.b	r12		;
    430a:	4d 43       	clr.b	r13		;
    430c:	d9 3f       	jmp	$-76     	;abs 0x42c0

0000430e <__mspabi_divli>:
    430e:	0a 12       	push	r10		;

00004310 <.LCFI6>:
    4310:	09 12       	push	r9		;

00004312 <.LCFI7>:
    4312:	08 12       	push	r8		;

00004314 <.LCFI8>:
    4314:	21 83       	decd	r1		;

00004316 <L0^A>:
    4316:	4a 43       	clr.b	r10		;

00004318 <.Loc.64.1>:
    4318:	0d 93       	cmp	#0,	r13	;r3 As==00
    431a:	07 34       	jge	$+16     	;abs 0x432a

0000431c <.Loc.66.1>:
    431c:	48 43       	clr.b	r8		;
    431e:	49 43       	clr.b	r9		;
    4320:	08 8c       	sub	r12,	r8	;
    4322:	09 7d       	subc	r13,	r9	;
    4324:	0c 48       	mov	r8,	r12	;

00004326 <.LVL20>:
    4326:	0d 49       	mov	r9,	r13	;

00004328 <.LVL21>:
    4328:	5a 43       	mov.b	#1,	r10	;r3 As==01

0000432a <.L21>:
    432a:	0f 93       	cmp	#0,	r15	;r3 As==00
    432c:	07 34       	jge	$+16     	;abs 0x433c

0000432e <.Loc.72.1>:
    432e:	48 43       	clr.b	r8		;
    4330:	49 43       	clr.b	r9		;
    4332:	08 8e       	sub	r14,	r8	;
    4334:	09 7f       	subc	r15,	r9	;
    4336:	0e 48       	mov	r8,	r14	;

00004338 <.LVL23>:
    4338:	0f 49       	mov	r9,	r15	;

0000433a <.LVL24>:
    433a:	1a e3       	xor	#1,	r10	;r3 As==01

0000433c <.L23>:
    433c:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4340:	b0 12 88 42 	call	#17032		;#0x4288

00004344 <.LVL26>:
    4344:	0a 93       	cmp	#0,	r10	;r3 As==00
    4346:	06 24       	jz	$+14     	;abs 0x4354

00004348 <.LVL27>:
    4348:	49 43       	clr.b	r9		;
    434a:	4a 43       	clr.b	r10		;
    434c:	09 8c       	sub	r12,	r9	;
    434e:	0a 7d       	subc	r13,	r10	;
    4350:	0c 49       	mov	r9,	r12	;

00004352 <.LVL28>:
    4352:	0d 4a       	mov	r10,	r13	;

00004354 <.L20>:
    4354:	21 53       	incd	r1		;

00004356 <.LCFI10>:
    4356:	6a 3e       	jmp	$-810    	;abs 0x402c

00004358 <__mspabi_remli>:
    4358:	0a 12       	push	r10		;

0000435a <L0^A>:
    435a:	09 12       	push	r9		;

0000435c <.LCFI13>:
    435c:	08 12       	push	r8		;

0000435e <.LCFI14>:
    435e:	07 12       	push	r7		;

00004360 <.LCFI15>:
    4360:	06 12       	push	r6		;

00004362 <.LCFI16>:
    4362:	21 83       	decd	r1		;

00004364 <.LCFI17>:
    4364:	08 4c       	mov	r12,	r8	;
    4366:	09 4d       	mov	r13,	r9	;
    4368:	0a 4e       	mov	r14,	r10	;
    436a:	06 4f       	mov	r15,	r6	;

0000436c <.LVL31>:
    436c:	47 43       	clr.b	r7		;

0000436e <.Loc.90.1>:
    436e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4370:	07 34       	jge	$+16     	;abs 0x4380

00004372 <.Loc.92.1>:
    4372:	4c 43       	clr.b	r12		;

00004374 <.LVL32>:
    4374:	4d 43       	clr.b	r13		;
    4376:	0c 88       	sub	r8,	r12	;
    4378:	0d 79       	subc	r9,	r13	;
    437a:	08 4c       	mov	r12,	r8	;
    437c:	09 4d       	mov	r13,	r9	;

0000437e <.LVL33>:
    437e:	57 43       	mov.b	#1,	r7	;r3 As==01

00004380 <.L31>:
    4380:	0c 4a       	mov	r10,	r12	;
    4382:	0d 46       	mov	r6,	r13	;
    4384:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4388:	b0 12 be 43 	call	#17342		;#0x43be
    438c:	0e 4c       	mov	r12,	r14	;
    438e:	0e ea       	xor	r10,	r14	;
    4390:	0f 4d       	mov	r13,	r15	;
    4392:	0f e6       	xor	r6,	r15	;
    4394:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    4398:	0e 8c       	sub	r12,	r14	;
    439a:	0f 7d       	subc	r13,	r15	;
    439c:	0c 48       	mov	r8,	r12	;
    439e:	0d 49       	mov	r9,	r13	;
    43a0:	b0 12 88 42 	call	#17032		;#0x4288

000043a4 <.LVL36>:
    43a4:	07 93       	cmp	#0,	r7	;r3 As==00
    43a6:	06 24       	jz	$+14     	;abs 0x43b4

000043a8 <.LVL37>:
    43a8:	4e 43       	clr.b	r14		;
    43aa:	4f 43       	clr.b	r15		;
    43ac:	0e 8c       	sub	r12,	r14	;
    43ae:	0f 7d       	subc	r13,	r15	;
    43b0:	0c 4e       	mov	r14,	r12	;

000043b2 <.LVL38>:
    43b2:	0d 4f       	mov	r15,	r13	;

000043b4 <.L30>:
    43b4:	21 53       	incd	r1		;

000043b6 <.LCFI18>:
    43b6:	38 3e       	jmp	$-910    	;abs 0x4028

000043b8 <.L1^B2>:
    43b8:	3e 53       	add	#-1,	r14	;r3 As==11

000043ba <L0^A>:
    43ba:	0d 11       	rra	r13		;
    43bc:	0c 10       	rrc	r12		;

000043be <__mspabi_sral>:
    43be:	0e 93       	cmp	#0,	r14	;r3 As==00
    43c0:	fb 23       	jnz	$-8      	;abs 0x43b8
    43c2:	30 41       	ret			

000043c4 <__mspabi_mpyl>:
    43c4:	0a 12       	push	r10		;

000043c6 <.LCFI10>:
    43c6:	09 12       	push	r9		;

000043c8 <.LCFI11>:
    43c8:	08 12       	push	r8		;

000043ca <.LCFI12>:
    43ca:	07 12       	push	r7		;

000043cc <.LCFI13>:
    43cc:	06 12       	push	r6		;

000043ce <.LCFI14>:
    43ce:	0a 4c       	mov	r12,	r10	;
    43d0:	0b 4d       	mov	r13,	r11	;

000043d2 <.LVL27>:
    43d2:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000043d6 <.Loc.30.2>:
    43d6:	4c 43       	clr.b	r12		;

000043d8 <.LVL28>:
    43d8:	4d 43       	clr.b	r13		;

000043da <.L6>:
    43da:	09 4e       	mov	r14,	r9	;
    43dc:	09 df       	bis	r15,	r9	;
    43de:	09 93       	cmp	#0,	r9	;r3 As==00
    43e0:	05 24       	jz	$+12     	;abs 0x43ec
    43e2:	49 48       	mov.b	r8,	r9	;
    43e4:	79 53       	add.b	#-1,	r9	;r3 As==11
    43e6:	48 49       	mov.b	r9,	r8	;

000043e8 <.LVL30>:
    43e8:	49 93       	cmp.b	#0,	r9	;r3 As==00
    43ea:	01 20       	jnz	$+4      	;abs 0x43ee

000043ec <.L5>:
    43ec:	1d 3e       	jmp	$-964    	;abs 0x4028

000043ee <.L10>:
    43ee:	09 4e       	mov	r14,	r9	;
    43f0:	59 f3       	and.b	#1,	r9	;r3 As==01

000043f2 <.Loc.36.2>:
    43f2:	09 93       	cmp	#0,	r9	;r3 As==00
    43f4:	02 24       	jz	$+6      	;abs 0x43fa

000043f6 <.Loc.37.2>:
    43f6:	0c 5a       	add	r10,	r12	;

000043f8 <.LVL31>:
    43f8:	0d 6b       	addc	r11,	r13	;

000043fa <.L7>:
    43fa:	06 4a       	mov	r10,	r6	;
    43fc:	07 4b       	mov	r11,	r7	;
    43fe:	06 5a       	add	r10,	r6	;
    4400:	07 6b       	addc	r11,	r7	;
    4402:	0a 46       	mov	r6,	r10	;

00004404 <.LVL33>:
    4404:	0b 47       	mov	r7,	r11	;

00004406 <.LVL34>:
    4406:	12 c3       	clrc			
    4408:	0f 10       	rrc	r15		;
    440a:	0e 10       	rrc	r14		;

0000440c <.LVL35>:
    440c:	e6 3f       	jmp	$-50     	;abs 0x43da

