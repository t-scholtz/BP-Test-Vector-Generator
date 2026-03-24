Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 ae 41 	call	#16814		;#0x41ae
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
    403e:	3a 40 b6 41 	mov	#16822,	r10	;#0x41b6
    4042:	8a 12       	call	r10		;
    4044:	06 4c       	mov	r12,	r6	;
    4046:	07 4d       	mov	r13,	r7	;
    4048:	8a 12       	call	r10		;
    404a:	81 4c 00 00 	mov	r12,	0(r1)	;
    404e:	81 4d 02 00 	mov	r13,	2(r1)	;
    4052:	08 46       	mov	r6,	r8	;
    4054:	08 5c       	add	r12,	r8	;
    4056:	15 41 02 00 	mov	2(r1),	r5	;
    405a:	05 67       	addc	r7,	r5	;
    405c:	3a 40 c0 41 	mov	#16832,	r10	;#0x41c0
    4060:	0c 48       	mov	r8,	r12	;
    4062:	0d 45       	mov	r5,	r13	;
    4064:	8a 12       	call	r10		;
    4066:	0c 46       	mov	r6,	r12	;
    4068:	0d 47       	mov	r7,	r13	;
    406a:	2c 81       	sub	@r1,	r12	;
    406c:	1d 71 02 00 	subc	2(r1),	r13	;
    4070:	8a 12       	call	r10		;
    4072:	2e 41       	mov	@r1,	r14	;
    4074:	1f 41 02 00 	mov	2(r1),	r15	;
    4078:	0c 46       	mov	r6,	r12	;
    407a:	0d 47       	mov	r7,	r13	;
    407c:	b0 12 44 43 	call	#17220		;#0x4344
    4080:	8a 12       	call	r10		;
    4082:	2e 41       	mov	@r1,	r14	;
    4084:	1f 41 02 00 	mov	2(r1),	r15	;
    4088:	0c 46       	mov	r6,	r12	;
    408a:	0d 47       	mov	r7,	r13	;
    408c:	b0 12 50 42 	call	#16976		;#0x4250
    4090:	8a 12       	call	r10		;
    4092:	2e 41       	mov	@r1,	r14	;
    4094:	1f 41 02 00 	mov	2(r1),	r15	;
    4098:	0c 46       	mov	r6,	r12	;
    409a:	0d 47       	mov	r7,	r13	;
    409c:	b0 12 9a 42 	call	#17050		;#0x429a
    40a0:	8a 12       	call	r10		;
    40a2:	0c 46       	mov	r6,	r12	;
    40a4:	2c f1       	and	@r1,	r12	;
    40a6:	0d 47       	mov	r7,	r13	;
    40a8:	1d f1 02 00 	and	2(r1),	r13	;
    40ac:	8a 12       	call	r10		;
    40ae:	24 41       	mov	@r1,	r4	;
    40b0:	04 d6       	bis	r6,	r4	;
    40b2:	0c 47       	mov	r7,	r12	;
    40b4:	1c d1 02 00 	bis	2(r1),	r12	;
    40b8:	81 4c 08 00 	mov	r12,	8(r1)	;
    40bc:	0c 44       	mov	r4,	r12	;
    40be:	1d 41 08 00 	mov	8(r1),	r13	;
    40c2:	8a 12       	call	r10		;
    40c4:	0c 46       	mov	r6,	r12	;
    40c6:	2c e1       	xor	@r1,	r12	;
    40c8:	0d 47       	mov	r7,	r13	;
    40ca:	1d e1 02 00 	xor	2(r1),	r13	;
    40ce:	8a 12       	call	r10		;
    40d0:	0c 46       	mov	r6,	r12	;
    40d2:	3c e3       	inv	r12		;
    40d4:	0d 47       	mov	r7,	r13	;
    40d6:	3d e3       	inv	r13		;
    40d8:	8a 12       	call	r10		;
    40da:	2c 41       	mov	@r1,	r12	;
    40dc:	3c e3       	inv	r12		;
    40de:	1d 41 02 00 	mov	2(r1),	r13	;
    40e2:	3d e3       	inv	r13		;
    40e4:	8a 12       	call	r10		;
    40e6:	0c 46       	mov	r6,	r12	;
    40e8:	0c 56       	add	r6,	r12	;
    40ea:	0d 47       	mov	r7,	r13	;
    40ec:	0d 67       	addc	r7,	r13	;
    40ee:	0c 5c       	rla	r12		;
    40f0:	0d 6d       	rlc	r13		;
    40f2:	8a 12       	call	r10		;
    40f4:	2c 41       	mov	@r1,	r12	;
    40f6:	1d 41 02 00 	mov	2(r1),	r13	;
    40fa:	0d 11       	rra	r13		;
    40fc:	0c 10       	rrc	r12		;
    40fe:	0d 11       	rra	r13		;
    4100:	0c 10       	rrc	r12		;
    4102:	8a 12       	call	r10		;
    4104:	4c 43       	clr.b	r12		;
    4106:	4d 43       	clr.b	r13		;
    4108:	0c 86       	sub	r6,	r12	;
    410a:	0d 77       	subc	r7,	r13	;
    410c:	8a 12       	call	r10		;
    410e:	2c 41       	mov	@r1,	r12	;
    4110:	1d 41 02 00 	mov	2(r1),	r13	;
    4114:	8a 12       	call	r10		;
    4116:	0c 48       	mov	r8,	r12	;
    4118:	0d 45       	mov	r5,	r13	;
    411a:	8a 12       	call	r10		;
    411c:	38 53       	add	#-1,	r8	;r3 As==11
    411e:	35 63       	addc	#-1,	r5	;r3 As==11
    4120:	0c 48       	mov	r8,	r12	;
    4122:	0d 45       	mov	r5,	r13	;
    4124:	8a 12       	call	r10		;
    4126:	08 58       	rla	r8		;
    4128:	81 48 04 00 	mov	r8,	4(r1)	;
    412c:	05 65       	rlc	r5		;
    412e:	81 45 06 00 	mov	r5,	6(r1)	;
    4132:	1c 41 04 00 	mov	4(r1),	r12	;
    4136:	1d 41 06 00 	mov	6(r1),	r13	;
    413a:	8a 12       	call	r10		;
    413c:	1c 41 04 00 	mov	4(r1),	r12	;
    4140:	1d 41 06 00 	mov	6(r1),	r13	;
    4144:	0d 11       	rra	r13		;
    4146:	0c 10       	rrc	r12		;
    4148:	8a 12       	call	r10		;
    414a:	0c 46       	mov	r6,	r12	;
    414c:	0c d7       	bis	r7,	r12	;
    414e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4150:	2c 24       	jz	$+90     	;abs 0x41aa
    4152:	2c 41       	mov	@r1,	r12	;
    4154:	1c d1 02 00 	bis	2(r1),	r12	;
    4158:	0d 43       	clr	r13		;
    415a:	0d 8c       	sub	r12,	r13	;
    415c:	0c dd       	bis	r13,	r12	;
    415e:	b0 12 06 43 	call	#17158		;#0x4306

00004162 <.L2>:
    4162:	3a 40 c0 41 	mov	#16832,	r10	;#0x41c0
    4166:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    416a:	0d 7d       	subc	r13,	r13	;
    416c:	3d e3       	inv	r13		;
    416e:	8a 12       	call	r10		;
    4170:	14 d1 08 00 	bis	8(r1),	r4	;
    4174:	0c 43       	clr	r12		;
    4176:	0c 84       	sub	r4,	r12	;
    4178:	0c d4       	bis	r4,	r12	;
    417a:	b0 12 06 43 	call	#17158		;#0x4306
    417e:	0d 43       	clr	r13		;
    4180:	8a 12       	call	r10		;
    4182:	06 d7       	bis	r7,	r6	;
    4184:	0c 43       	clr	r12		;
    4186:	0c 86       	sub	r6,	r12	;
    4188:	0c d6       	bis	r6,	r12	;
    418a:	3c e3       	inv	r12		;
    418c:	b0 12 06 43 	call	#17158		;#0x4306
    4190:	0d 43       	clr	r13		;
    4192:	8a 12       	call	r10		;
    4194:	4c 43       	clr.b	r12		;
    4196:	4d 43       	clr.b	r13		;
    4198:	31 50 0a 00 	add	#10,	r1	;#0x000a
    419c:	34 41       	pop	r4		;
    419e:	35 41       	pop	r5		;
    41a0:	36 41       	pop	r6		;
    41a2:	37 41       	pop	r7		;
    41a4:	38 41       	pop	r8		;
    41a6:	3a 41       	pop	r10		;
    41a8:	30 41       	ret			

000041aa <.L4>:
    41aa:	4c 43       	clr.b	r12		;
    41ac:	da 3f       	jmp	$-74     	;abs 0x4162

000041ae <main>:
    41ae:	b0 12 2e 40 	call	#16430		;#0x402e
    41b2:	4c 43       	clr.b	r12		;
    41b4:	30 41       	ret			

000041b6 <getchar_uart>:
    41b6:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    41ba:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    41be:	30 41       	ret			

000041c0 <putchar_uart>:
    41c0:	82 4c 06 00 	mov	r12,	&0x0006	;
    41c4:	82 4d 08 00 	mov	r13,	&0x0008	;
    41c8:	30 41       	ret			

000041ca <udivmodsi4>:
    41ca:	0a 12       	push	r10		;

000041cc <.LCFI0>:
    41cc:	09 12       	push	r9		;

000041ce <.LCFI1>:
    41ce:	08 12       	push	r8		;

000041d0 <.LCFI2>:
    41d0:	07 12       	push	r7		;

000041d2 <.LCFI3>:
    41d2:	06 12       	push	r6		;

000041d4 <.LCFI4>:
    41d4:	0a 4c       	mov	r12,	r10	;
    41d6:	0b 4d       	mov	r13,	r11	;

000041d8 <.LVL1>:
    41d8:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

000041dc <.LVL2>:
    41dc:	58 43       	mov.b	#1,	r8	;r3 As==01
    41de:	49 43       	clr.b	r9		;

000041e0 <.L2>:
    41e0:	0f 9b       	cmp	r11,	r15	;
    41e2:	04 28       	jnc	$+10     	;abs 0x41ec
    41e4:	0b 9f       	cmp	r15,	r11	;
    41e6:	07 20       	jnz	$+16     	;abs 0x41f6
    41e8:	0e 9a       	cmp	r10,	r14	;
    41ea:	05 2c       	jc	$+12     	;abs 0x41f6

000041ec <.L15>:
    41ec:	3c 53       	add	#-1,	r12	;r3 As==11

000041ee <.Loc.38.1>:
    41ee:	0c 93       	cmp	#0,	r12	;r3 As==00
    41f0:	2c 24       	jz	$+90     	;abs 0x424a

000041f2 <.Loc.38.1>:
    41f2:	0f 93       	cmp	#0,	r15	;r3 As==00
    41f4:	0c 34       	jge	$+26     	;abs 0x420e

000041f6 <.L13>:
    41f6:	4c 43       	clr.b	r12		;
    41f8:	4d 43       	clr.b	r13		;

000041fa <.L8>:
    41fa:	07 48       	mov	r8,	r7	;
    41fc:	07 d9       	bis	r9,	r7	;
    41fe:	07 93       	cmp	#0,	r7	;r3 As==00
    4200:	13 20       	jnz	$+40     	;abs 0x4228

00004202 <.L5>:
    4202:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4206:	02 24       	jz	$+6      	;abs 0x420c
    4208:	0c 4a       	mov	r10,	r12	;
    420a:	0d 4b       	mov	r11,	r13	;

0000420c <.L1>:
    420c:	0a 3f       	jmp	$-490    	;abs 0x4022

0000420e <.L6>:
    420e:	06 4e       	mov	r14,	r6	;
    4210:	07 4f       	mov	r15,	r7	;
    4212:	06 5e       	add	r14,	r6	;
    4214:	07 6f       	addc	r15,	r7	;
    4216:	0e 46       	mov	r6,	r14	;

00004218 <.LVL7>:
    4218:	0f 47       	mov	r7,	r15	;

0000421a <.LVL8>:
    421a:	06 48       	mov	r8,	r6	;
    421c:	07 49       	mov	r9,	r7	;
    421e:	06 58       	add	r8,	r6	;
    4220:	07 69       	addc	r9,	r7	;
    4222:	08 46       	mov	r6,	r8	;

00004224 <.LVL9>:
    4224:	09 47       	mov	r7,	r9	;

00004226 <.LVL10>:
    4226:	dc 3f       	jmp	$-70     	;abs 0x41e0

00004228 <.L11>:
    4228:	0b 9f       	cmp	r15,	r11	;
    422a:	08 28       	jnc	$+18     	;abs 0x423c
    422c:	0f 9b       	cmp	r11,	r15	;
    422e:	02 20       	jnz	$+6      	;abs 0x4234
    4230:	0a 9e       	cmp	r14,	r10	;
    4232:	04 28       	jnc	$+10     	;abs 0x423c

00004234 <.L16>:
    4234:	0a 8e       	sub	r14,	r10	;
    4236:	0b 7f       	subc	r15,	r11	;

00004238 <.Loc.48.1>:
    4238:	0c d8       	bis	r8,	r12	;

0000423a <.LVL13>:
    423a:	0d d9       	bis	r9,	r13	;

0000423c <.L9>:
    423c:	12 c3       	clrc			
    423e:	09 10       	rrc	r9		;
    4240:	08 10       	rrc	r8		;

00004242 <.Loc.51.1>:
    4242:	12 c3       	clrc			
    4244:	0f 10       	rrc	r15		;
    4246:	0e 10       	rrc	r14		;
    4248:	d8 3f       	jmp	$-78     	;abs 0x41fa

0000424a <.L14>:
    424a:	4c 43       	clr.b	r12		;
    424c:	4d 43       	clr.b	r13		;
    424e:	d9 3f       	jmp	$-76     	;abs 0x4202

00004250 <__mspabi_divli>:
    4250:	0a 12       	push	r10		;

00004252 <.LCFI6>:
    4252:	09 12       	push	r9		;

00004254 <.LCFI7>:
    4254:	08 12       	push	r8		;

00004256 <.LCFI8>:
    4256:	21 83       	decd	r1		;

00004258 <L0^A>:
    4258:	4a 43       	clr.b	r10		;

0000425a <.Loc.64.1>:
    425a:	0d 93       	cmp	#0,	r13	;r3 As==00
    425c:	07 34       	jge	$+16     	;abs 0x426c

0000425e <.Loc.66.1>:
    425e:	48 43       	clr.b	r8		;
    4260:	49 43       	clr.b	r9		;
    4262:	08 8c       	sub	r12,	r8	;
    4264:	09 7d       	subc	r13,	r9	;
    4266:	0c 48       	mov	r8,	r12	;

00004268 <.LVL20>:
    4268:	0d 49       	mov	r9,	r13	;

0000426a <.LVL21>:
    426a:	5a 43       	mov.b	#1,	r10	;r3 As==01

0000426c <.L21>:
    426c:	0f 93       	cmp	#0,	r15	;r3 As==00
    426e:	07 34       	jge	$+16     	;abs 0x427e

00004270 <.Loc.72.1>:
    4270:	48 43       	clr.b	r8		;
    4272:	49 43       	clr.b	r9		;
    4274:	08 8e       	sub	r14,	r8	;
    4276:	09 7f       	subc	r15,	r9	;
    4278:	0e 48       	mov	r8,	r14	;

0000427a <.LVL23>:
    427a:	0f 49       	mov	r9,	r15	;

0000427c <.LVL24>:
    427c:	1a e3       	xor	#1,	r10	;r3 As==01

0000427e <.L23>:
    427e:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4282:	b0 12 ca 41 	call	#16842		;#0x41ca

00004286 <.LVL26>:
    4286:	0a 93       	cmp	#0,	r10	;r3 As==00
    4288:	06 24       	jz	$+14     	;abs 0x4296

0000428a <.LVL27>:
    428a:	49 43       	clr.b	r9		;
    428c:	4a 43       	clr.b	r10		;
    428e:	09 8c       	sub	r12,	r9	;
    4290:	0a 7d       	subc	r13,	r10	;
    4292:	0c 49       	mov	r9,	r12	;

00004294 <.LVL28>:
    4294:	0d 4a       	mov	r10,	r13	;

00004296 <.L20>:
    4296:	21 53       	incd	r1		;

00004298 <.LCFI10>:
    4298:	c6 3e       	jmp	$-626    	;abs 0x4026

0000429a <__mspabi_remli>:
    429a:	0a 12       	push	r10		;

0000429c <L0^A>:
    429c:	09 12       	push	r9		;

0000429e <.LCFI13>:
    429e:	08 12       	push	r8		;

000042a0 <.LCFI14>:
    42a0:	07 12       	push	r7		;

000042a2 <.LCFI15>:
    42a2:	06 12       	push	r6		;

000042a4 <.LCFI16>:
    42a4:	21 83       	decd	r1		;

000042a6 <.LCFI17>:
    42a6:	08 4c       	mov	r12,	r8	;
    42a8:	09 4d       	mov	r13,	r9	;
    42aa:	0a 4e       	mov	r14,	r10	;
    42ac:	06 4f       	mov	r15,	r6	;

000042ae <.LVL31>:
    42ae:	47 43       	clr.b	r7		;

000042b0 <.Loc.90.1>:
    42b0:	0d 93       	cmp	#0,	r13	;r3 As==00
    42b2:	07 34       	jge	$+16     	;abs 0x42c2

000042b4 <.Loc.92.1>:
    42b4:	4c 43       	clr.b	r12		;

000042b6 <.LVL32>:
    42b6:	4d 43       	clr.b	r13		;
    42b8:	0c 88       	sub	r8,	r12	;
    42ba:	0d 79       	subc	r9,	r13	;
    42bc:	08 4c       	mov	r12,	r8	;
    42be:	09 4d       	mov	r13,	r9	;

000042c0 <.LVL33>:
    42c0:	57 43       	mov.b	#1,	r7	;r3 As==01

000042c2 <.L31>:
    42c2:	0c 4a       	mov	r10,	r12	;
    42c4:	0d 46       	mov	r6,	r13	;
    42c6:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    42ca:	b0 12 00 43 	call	#17152		;#0x4300
    42ce:	0e 4c       	mov	r12,	r14	;
    42d0:	0e ea       	xor	r10,	r14	;
    42d2:	0f 4d       	mov	r13,	r15	;
    42d4:	0f e6       	xor	r6,	r15	;
    42d6:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    42da:	0e 8c       	sub	r12,	r14	;
    42dc:	0f 7d       	subc	r13,	r15	;
    42de:	0c 48       	mov	r8,	r12	;
    42e0:	0d 49       	mov	r9,	r13	;
    42e2:	b0 12 ca 41 	call	#16842		;#0x41ca

000042e6 <.LVL36>:
    42e6:	07 93       	cmp	#0,	r7	;r3 As==00
    42e8:	06 24       	jz	$+14     	;abs 0x42f6

000042ea <.LVL37>:
    42ea:	4e 43       	clr.b	r14		;
    42ec:	4f 43       	clr.b	r15		;
    42ee:	0e 8c       	sub	r12,	r14	;
    42f0:	0f 7d       	subc	r13,	r15	;
    42f2:	0c 4e       	mov	r14,	r12	;

000042f4 <.LVL38>:
    42f4:	0d 4f       	mov	r15,	r13	;

000042f6 <.L30>:
    42f6:	21 53       	incd	r1		;

000042f8 <.LCFI18>:
    42f8:	94 3e       	jmp	$-726    	;abs 0x4022

000042fa <.L1^B2>:
    42fa:	3e 53       	add	#-1,	r14	;r3 As==11

000042fc <L0^A>:
    42fc:	0d 11       	rra	r13		;
    42fe:	0c 10       	rrc	r12		;

00004300 <__mspabi_sral>:
    4300:	0e 93       	cmp	#0,	r14	;r3 As==00
    4302:	fb 23       	jnz	$-8      	;abs 0x42fa
    4304:	30 41       	ret			

00004306 <__mspabi_srli_15>:
    4306:	12 c3       	clrc			
    4308:	0c 10       	rrc	r12		;

0000430a <__mspabi_srli_14>:
    430a:	12 c3       	clrc			
    430c:	0c 10       	rrc	r12		;

0000430e <__mspabi_srli_13>:
    430e:	12 c3       	clrc			
    4310:	0c 10       	rrc	r12		;

00004312 <__mspabi_srli_12>:
    4312:	12 c3       	clrc			
    4314:	0c 10       	rrc	r12		;

00004316 <__mspabi_srli_11>:
    4316:	12 c3       	clrc			
    4318:	0c 10       	rrc	r12		;

0000431a <__mspabi_srli_10>:
    431a:	12 c3       	clrc			
    431c:	0c 10       	rrc	r12		;

0000431e <__mspabi_srli_9>:
    431e:	12 c3       	clrc			
    4320:	0c 10       	rrc	r12		;

00004322 <__mspabi_srli_8>:
    4322:	12 c3       	clrc			
    4324:	0c 10       	rrc	r12		;

00004326 <__mspabi_srli_7>:
    4326:	12 c3       	clrc			
    4328:	0c 10       	rrc	r12		;

0000432a <__mspabi_srli_6>:
    432a:	12 c3       	clrc			
    432c:	0c 10       	rrc	r12		;

0000432e <__mspabi_srli_5>:
    432e:	12 c3       	clrc			
    4330:	0c 10       	rrc	r12		;

00004332 <__mspabi_srli_4>:
    4332:	12 c3       	clrc			
    4334:	0c 10       	rrc	r12		;

00004336 <__mspabi_srli_3>:
    4336:	12 c3       	clrc			
    4338:	0c 10       	rrc	r12		;

0000433a <__mspabi_srli_2>:
    433a:	12 c3       	clrc			
    433c:	0c 10       	rrc	r12		;

0000433e <__mspabi_srli_1>:
    433e:	12 c3       	clrc			
    4340:	0c 10       	rrc	r12		;
    4342:	30 41       	ret			

00004344 <__mspabi_mpyl>:
    4344:	0a 12       	push	r10		;

00004346 <.LCFI10>:
    4346:	09 12       	push	r9		;

00004348 <.LCFI11>:
    4348:	08 12       	push	r8		;

0000434a <.LCFI12>:
    434a:	07 12       	push	r7		;

0000434c <.LCFI13>:
    434c:	06 12       	push	r6		;

0000434e <.LCFI14>:
    434e:	0a 4c       	mov	r12,	r10	;
    4350:	0b 4d       	mov	r13,	r11	;

00004352 <.LVL27>:
    4352:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004356 <.Loc.30.2>:
    4356:	4c 43       	clr.b	r12		;

00004358 <.LVL28>:
    4358:	4d 43       	clr.b	r13		;

0000435a <.L6>:
    435a:	09 4e       	mov	r14,	r9	;
    435c:	09 df       	bis	r15,	r9	;
    435e:	09 93       	cmp	#0,	r9	;r3 As==00
    4360:	05 24       	jz	$+12     	;abs 0x436c
    4362:	49 48       	mov.b	r8,	r9	;
    4364:	79 53       	add.b	#-1,	r9	;r3 As==11
    4366:	48 49       	mov.b	r9,	r8	;

00004368 <.LVL30>:
    4368:	49 93       	cmp.b	#0,	r9	;r3 As==00
    436a:	01 20       	jnz	$+4      	;abs 0x436e

0000436c <.L5>:
    436c:	5a 3e       	jmp	$-842    	;abs 0x4022

0000436e <.L10>:
    436e:	09 4e       	mov	r14,	r9	;
    4370:	59 f3       	and.b	#1,	r9	;r3 As==01

00004372 <.Loc.36.2>:
    4372:	09 93       	cmp	#0,	r9	;r3 As==00
    4374:	02 24       	jz	$+6      	;abs 0x437a

00004376 <.Loc.37.2>:
    4376:	0c 5a       	add	r10,	r12	;

00004378 <.LVL31>:
    4378:	0d 6b       	addc	r11,	r13	;

0000437a <.L7>:
    437a:	06 4a       	mov	r10,	r6	;
    437c:	07 4b       	mov	r11,	r7	;
    437e:	06 5a       	add	r10,	r6	;
    4380:	07 6b       	addc	r11,	r7	;
    4382:	0a 46       	mov	r6,	r10	;

00004384 <.LVL33>:
    4384:	0b 47       	mov	r7,	r11	;

00004386 <.LVL34>:
    4386:	12 c3       	clrc			
    4388:	0f 10       	rrc	r15		;
    438a:	0e 10       	rrc	r14		;

0000438c <.LVL35>:
    438c:	e6 3f       	jmp	$-50     	;abs 0x435a

