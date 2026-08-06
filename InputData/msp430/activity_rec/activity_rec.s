Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 7c 46 	call	#18044		;#0x467c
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

00004034 <acquire_window>:
    4034:	0a 12       	push	r10		;
    4036:	08 12       	push	r8		;
    4038:	07 12       	push	r7		;
    403a:	06 12       	push	r6		;
    403c:	05 12       	push	r5		;
    403e:	04 12       	push	r4		;
    4040:	31 80 10 00 	sub	#16,	r1	;#0x0010
    4044:	91 42 00 02 	mov	&0x0200,12(r1)	;0x0200, 0x000c
    4048:	0c 00 
    404a:	91 42 02 02 	mov	&0x0202,14(r1)	;0x0202, 0x000e
    404e:	0e 00 
    4050:	0a 4c       	mov	r12,	r10	;
    4052:	08 4c       	mov	r12,	r8	;
    4054:	38 50 09 00 	add	#9,	r8	;
    4058:	91 41 0c 00 	mov	12(r1),	4(r1)	;0x0000c
    405c:	04 00 
    405e:	91 41 0e 00 	mov	14(r1),	6(r1)	;0x0000e
    4062:	06 00 

00004064 <.L5>:
    4064:	16 41 04 00 	mov	4(r1),	r6	;
    4068:	47 43       	clr.b	r7		;
    406a:	04 46       	mov	r6,	r4	;
    406c:	05 47       	mov	r7,	r5	;
    406e:	04 54       	rla	r4		;
    4070:	05 65       	rlc	r5		;
    4072:	04 54       	rla	r4		;
    4074:	05 65       	rlc	r5		;
    4076:	04 54       	rla	r4		;
    4078:	05 65       	rlc	r5		;
    407a:	0c 44       	mov	r4,	r12	;
    407c:	0c 54       	add	r4,	r12	;
    407e:	0d 45       	mov	r5,	r13	;
    4080:	0d 65       	addc	r5,	r13	;
    4082:	7e 40 55 00 	mov.b	#85,	r14	;#0x0055
    4086:	4f 43       	clr.b	r15		;
    4088:	0c 56       	add	r6,	r12	;
    408a:	0d 67       	addc	r7,	r13	;
    408c:	b0 12 76 47 	call	#18294		;#0x4776
    4090:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    4094:	0c 44       	mov	r4,	r12	;
    4096:	0c 56       	add	r6,	r12	;
    4098:	81 4c 08 00 	mov	r12,	8(r1)	;
    409c:	0d 45       	mov	r5,	r13	;
    409e:	0d 67       	addc	r7,	r13	;
    40a0:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    40a4:	1c 41 08 00 	mov	8(r1),	r12	;
    40a8:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    40ac:	0c 5c       	rla	r12		;
    40ae:	0d 6d       	rlc	r13		;
    40b0:	0c 5c       	rla	r12		;
    40b2:	0d 6d       	rlc	r13		;
    40b4:	0c 5c       	rla	r12		;
    40b6:	0d 6d       	rlc	r13		;
    40b8:	0c 5c       	rla	r12		;
    40ba:	0d 6d       	rlc	r13		;
    40bc:	0c 5c       	rla	r12		;
    40be:	0d 6d       	rlc	r13		;
    40c0:	0e 4c       	mov	r12,	r14	;
    40c2:	0e 56       	add	r6,	r14	;
    40c4:	81 4e 00 00 	mov	r14,	0(r1)	;
    40c8:	0e 4d       	mov	r13,	r14	;
    40ca:	0e 67       	addc	r7,	r14	;
    40cc:	81 4e 02 00 	mov	r14,	2(r1)	;
    40d0:	7e 40 55 00 	mov.b	#85,	r14	;#0x0055
    40d4:	4f 43       	clr.b	r15		;
    40d6:	2c 41       	mov	@r1,	r12	;
    40d8:	1d 41 02 00 	mov	2(r1),	r13	;
    40dc:	b0 12 76 47 	call	#18294		;#0x4776
    40e0:	ca 4c 01 00 	mov.b	r12,	1(r10)	;
    40e4:	24 41       	mov	@r1,	r4	;
    40e6:	15 41 02 00 	mov	2(r1),	r5	;
    40ea:	04 54       	rla	r4		;
    40ec:	05 65       	rlc	r5		;
    40ee:	04 54       	rla	r4		;
    40f0:	05 65       	rlc	r5		;
    40f2:	04 54       	rla	r4		;
    40f4:	05 65       	rlc	r5		;
    40f6:	04 54       	rla	r4		;
    40f8:	05 65       	rlc	r5		;
    40fa:	7e 40 55 00 	mov.b	#85,	r14	;#0x0055
    40fe:	4f 43       	clr.b	r15		;
    4100:	0c 44       	mov	r4,	r12	;
    4102:	2c 51       	add	@r1,	r12	;
    4104:	0d 45       	mov	r5,	r13	;
    4106:	1d 61 02 00 	addc	2(r1),	r13	;
    410a:	b0 12 76 47 	call	#18294		;#0x4776
    410e:	ca 4c 02 00 	mov.b	r12,	2(r10)	;
    4112:	91 53 04 00 	inc	4(r1)		;
    4116:	81 63 06 00 	adc	6(r1)		;
    411a:	3a 50 03 00 	add	#3,	r10	;
    411e:	08 9a       	cmp	r10,	r8	;
    4120:	a1 23       	jnz	$-188    	;abs 0x4064
    4122:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    4126:	3e 50 03 00 	add	#3,	r14	;
    412a:	82 4e 00 02 	mov	r14,	&0x0200	;
    412e:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    4132:	0c 63       	adc	r12		;
    4134:	82 4c 02 02 	mov	r12,	&0x0202	;
    4138:	31 50 10 00 	add	#16,	r1	;#0x0010
    413c:	34 41       	pop	r4		;
    413e:	35 41       	pop	r5		;
    4140:	36 41       	pop	r6		;
    4142:	37 41       	pop	r7		;
    4144:	38 41       	pop	r8		;
    4146:	3a 41       	pop	r10		;
    4148:	30 41       	ret			

0000414a <transform>:
    414a:	0a 12       	push	r10		;
    414c:	08 12       	push	r8		;
    414e:	0a 4c       	mov	r12,	r10	;
    4150:	7c 40 74 00 	mov.b	#116,	r12	;#0x0074
    4154:	4d 43       	clr.b	r13		;
    4156:	b0 12 8e 46 	call	#18062		;#0x468e
    415a:	0c 4a       	mov	r10,	r12	;
    415c:	0b 4a       	mov	r10,	r11	;
    415e:	3b 50 09 00 	add	#9,	r11	;
    4162:	4a 43       	clr.b	r10		;

00004164 <.L13>:
    4164:	6f 4c       	mov.b	@r12,	r15	;
    4166:	8f 11       	sxt	r15		;
    4168:	5d 4c 01 00 	mov.b	1(r12),	r13	;
    416c:	8d 11       	sxt	r13		;
    416e:	5e 4c 02 00 	mov.b	2(r12),	r14	;
    4172:	8e 11       	sxt	r14		;
    4174:	78 40 09 00 	mov.b	#9,	r8	;
    4178:	68 9c       	cmp.b	@r12,	r8	;
    417a:	1e 34       	jge	$+62     	;abs 0x41b8
    417c:	48 9d       	cmp.b	r13,	r8	;
    417e:	02 34       	jge	$+6      	;abs 0x4184
    4180:	48 9e       	cmp.b	r14,	r8	;
    4182:	13 38       	jl	$+40     	;abs 0x41aa

00004184 <.L9>:
    4184:	7f 90 0a 00 	cmp.b	#10,	r15	;#0x000a
    4188:	19 24       	jz	$+52     	;abs 0x41bc

0000418a <.L8>:
    418a:	cc 4f 00 00 	mov.b	r15,	0(r12)	;
    418e:	7f 40 0a 00 	mov.b	#10,	r15	;#0x000a
    4192:	4f 9d       	cmp.b	r13,	r15	;
    4194:	01 38       	jl	$+4      	;abs 0x4198
    4196:	0d 4a       	mov	r10,	r13	;

00004198 <.L11>:
    4198:	cc 4d 01 00 	mov.b	r13,	1(r12)	;
    419c:	78 40 0a 00 	mov.b	#10,	r8	;#0x000a
    41a0:	48 9e       	cmp.b	r14,	r8	;
    41a2:	01 38       	jl	$+4      	;abs 0x41a6
    41a4:	0e 4a       	mov	r10,	r14	;

000041a6 <.L12>:
    41a6:	cc 4e 02 00 	mov.b	r14,	2(r12)	;

000041aa <.L10>:
    41aa:	3c 50 03 00 	add	#3,	r12	;
    41ae:	0b 9c       	cmp	r12,	r11	;
    41b0:	d9 23       	jnz	$-76     	;abs 0x4164
    41b2:	38 41       	pop	r8		;
    41b4:	3a 41       	pop	r10		;
    41b6:	30 41       	ret			

000041b8 <.L14>:
    41b8:	0f 4a       	mov	r10,	r15	;
    41ba:	e7 3f       	jmp	$-48     	;abs 0x418a

000041bc <.L18>:
    41bc:	4f 43       	clr.b	r15		;
    41be:	e5 3f       	jmp	$-52     	;abs 0x418a

000041c0 <featurize>:
    41c0:	0a 12       	push	r10		;
    41c2:	08 12       	push	r8		;
    41c4:	07 12       	push	r7		;
    41c6:	06 12       	push	r6		;
    41c8:	05 12       	push	r5		;
    41ca:	04 12       	push	r4		;
    41cc:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    41d0:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    41d4:	0c 4d       	mov	r13,	r12	;
    41d6:	06 4d       	mov	r13,	r6	;
    41d8:	36 50 09 00 	add	#9,	r6	;
    41dc:	0e 4d       	mov	r13,	r14	;
    41de:	4a 43       	clr.b	r10		;
    41e0:	48 43       	clr.b	r8		;
    41e2:	4d 43       	clr.b	r13		;

000041e4 <.L20>:
    41e4:	6d 5e       	add.b	@r14,	r13	;
    41e6:	8d 11       	sxt	r13		;
    41e8:	58 5e 01 00 	add.b	1(r14),	r8	;
    41ec:	88 11       	sxt	r8		;
    41ee:	5a 5e 02 00 	add.b	2(r14),	r10	;
    41f2:	8a 11       	sxt	r10		;
    41f4:	3e 50 03 00 	add	#3,	r14	;
    41f8:	06 9e       	cmp	r14,	r6	;
    41fa:	f4 23       	jnz	$-22     	;abs 0x41e4
    41fc:	0d 11       	rra	r13		;
    41fe:	0d 11       	rra	r13		;
    4200:	08 11       	rra	r8		;
    4202:	08 11       	rra	r8		;
    4204:	0a 11       	rra	r10		;
    4206:	0a 11       	rra	r10		;
    4208:	4e 4d       	mov.b	r13,	r14	;
    420a:	81 4e 02 00 	mov	r14,	2(r1)	;
    420e:	4e 48       	mov.b	r8,	r14	;
    4210:	81 4e 04 00 	mov	r14,	4(r1)	;
    4214:	45 4a       	mov.b	r10,	r5	;
    4216:	4e 43       	clr.b	r14		;
    4218:	4f 43       	clr.b	r15		;
    421a:	4b 43       	clr.b	r11		;
    421c:	c1 4d 07 00 	mov.b	r13,	7(r1)	;
    4220:	c1 48 08 00 	mov.b	r8,	8(r1)	;
    4224:	c1 4a 09 00 	mov.b	r10,	9(r1)	;
    4228:	81 4d 00 00 	mov	r13,	0(r1)	;

0000422c <.L27>:
    422c:	3b f0 ff 00 	and	#255,	r11	;#0x00ff
    4230:	64 4c       	mov.b	@r12,	r4	;
    4232:	e1 9c 07 00 	cmp.b	@r12,	7(r1)	;
    4236:	6d 34       	jge	$+220    	;abs 0x4312
    4238:	47 44       	mov.b	r4,	r7	;
    423a:	1d 41 02 00 	mov	2(r1),	r13	;
    423e:	47 8d       	sub.b	r13,	r7	;
    4240:	37 f0 ff 00 	and	#255,	r7	;#0x00ff

00004244 <.L22>:
    4244:	4b 57       	add.b	r7,	r11	;
    4246:	8b 11       	sxt	r11		;
    4248:	3f f0 ff 00 	and	#255,	r15	;#0x00ff
    424c:	54 4c 01 00 	mov.b	1(r12),	r4	;
    4250:	d1 9c 01 00 	cmp.b	1(r12),	8(r1)	;
    4254:	08 00 
    4256:	57 34       	jge	$+176    	;abs 0x4306
    4258:	47 44       	mov.b	r4,	r7	;
    425a:	1d 41 04 00 	mov	4(r1),	r13	;
    425e:	47 8d       	sub.b	r13,	r7	;
    4260:	37 f0 ff 00 	and	#255,	r7	;#0x00ff

00004264 <.L24>:
    4264:	4f 57       	add.b	r7,	r15	;
    4266:	8f 11       	sxt	r15		;
    4268:	3e f0 ff 00 	and	#255,	r14	;#0x00ff
    426c:	54 4c 02 00 	mov.b	2(r12),	r4	;
    4270:	d1 9c 02 00 	cmp.b	2(r12),	9(r1)	;
    4274:	09 00 
    4276:	42 34       	jge	$+134    	;abs 0x42fc
    4278:	47 44       	mov.b	r4,	r7	;
    427a:	47 85       	sub.b	r5,	r7	;
    427c:	37 f0 ff 00 	and	#255,	r7	;#0x00ff

00004280 <.L26>:
    4280:	4e 57       	add.b	r7,	r14	;
    4282:	8e 11       	sxt	r14		;
    4284:	3c 50 03 00 	add	#3,	r12	;
    4288:	06 9c       	cmp	r12,	r6	;
    428a:	d0 23       	jnz	$-94     	;abs 0x422c
    428c:	2d 41       	mov	@r1,	r13	;
    428e:	05 4b       	mov	r11,	r5	;
    4290:	05 11       	rra	r5		;
    4292:	05 11       	rra	r5		;
    4294:	04 4f       	mov	r15,	r4	;
    4296:	04 11       	rra	r4		;
    4298:	04 11       	rra	r4		;
    429a:	06 4e       	mov	r14,	r6	;
    429c:	06 11       	rra	r6		;
    429e:	06 11       	rra	r6		;
    42a0:	0c 4d       	mov	r13,	r12	;
    42a2:	b0 12 84 47 	call	#18308		;#0x4784
    42a6:	07 4c       	mov	r12,	r7	;
    42a8:	0d 48       	mov	r8,	r13	;
    42aa:	0c 48       	mov	r8,	r12	;
    42ac:	b0 12 84 47 	call	#18308		;#0x4784
    42b0:	07 5c       	add	r12,	r7	;
    42b2:	0d 4a       	mov	r10,	r13	;
    42b4:	0c 4a       	mov	r10,	r12	;
    42b6:	b0 12 84 47 	call	#18308		;#0x4784
    42ba:	07 5c       	add	r12,	r7	;
    42bc:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    42c0:	8e 47 00 00 	mov	r7,	0(r14)	;
    42c4:	0d 45       	mov	r5,	r13	;
    42c6:	0c 45       	mov	r5,	r12	;
    42c8:	b0 12 84 47 	call	#18308		;#0x4784
    42cc:	0a 4c       	mov	r12,	r10	;
    42ce:	0d 44       	mov	r4,	r13	;
    42d0:	0c 44       	mov	r4,	r12	;
    42d2:	b0 12 84 47 	call	#18308		;#0x4784
    42d6:	0a 5c       	add	r12,	r10	;
    42d8:	0d 46       	mov	r6,	r13	;
    42da:	0c 46       	mov	r6,	r12	;
    42dc:	b0 12 84 47 	call	#18308		;#0x4784
    42e0:	0a 5c       	add	r12,	r10	;
    42e2:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    42e6:	8e 4a 02 00 	mov	r10,	2(r14)	;
    42ea:	31 50 0c 00 	add	#12,	r1	;#0x000c
    42ee:	34 41       	pop	r4		;
    42f0:	35 41       	pop	r5		;
    42f2:	36 41       	pop	r6		;
    42f4:	37 41       	pop	r7		;
    42f6:	38 41       	pop	r8		;
    42f8:	3a 41       	pop	r10		;
    42fa:	30 41       	ret			

000042fc <.L25>:
    42fc:	47 45       	mov.b	r5,	r7	;
    42fe:	47 84       	sub.b	r4,	r7	;
    4300:	37 f0 ff 00 	and	#255,	r7	;#0x00ff
    4304:	bd 3f       	jmp	$-132    	;abs 0x4280

00004306 <.L23>:
    4306:	17 41 04 00 	mov	4(r1),	r7	;
    430a:	47 84       	sub.b	r4,	r7	;
    430c:	37 f0 ff 00 	and	#255,	r7	;#0x00ff
    4310:	a9 3f       	jmp	$-172    	;abs 0x4264

00004312 <.L21>:
    4312:	17 41 02 00 	mov	2(r1),	r7	;
    4316:	47 84       	sub.b	r4,	r7	;
    4318:	37 f0 ff 00 	and	#255,	r7	;#0x00ff
    431c:	93 3f       	jmp	$-216    	;abs 0x4244

0000431e <classify>:
    431e:	0a 12       	push	r10		;
    4320:	08 12       	push	r8		;
    4322:	07 12       	push	r7		;
    4324:	06 12       	push	r6		;
    4326:	05 12       	push	r5		;
    4328:	04 12       	push	r4		;
    432a:	2e 4c       	mov	@r12,	r14	;
    432c:	1c 4c 02 00 	mov	2(r12),	r12	;
    4330:	07 4d       	mov	r13,	r7	;
    4332:	37 50 20 00 	add	#32,	r7	;#0x0020
    4336:	4b 43       	clr.b	r11		;
    4338:	4a 43       	clr.b	r10		;

0000433a <.L43>:
    433a:	2f 4d       	mov	@r13,	r15	;
    433c:	0e 9f       	cmp	r15,	r14	;
    433e:	35 2c       	jc	$+108    	;abs 0x43aa
    4340:	08 4f       	mov	r15,	r8	;
    4342:	08 8e       	sub	r14,	r8	;

00004344 <.L32>:
    4344:	1f 4d 02 00 	mov	2(r13),	r15	;
    4348:	0c 9f       	cmp	r15,	r12	;
    434a:	2c 2c       	jc	$+90     	;abs 0x43a4
    434c:	06 4f       	mov	r15,	r6	;
    434e:	06 8c       	sub	r12,	r6	;

00004350 <.L34>:
    4350:	1f 4d 20 00 	mov	32(r13),r15	;0x00020
    4354:	0e 9f       	cmp	r15,	r14	;
    4356:	23 2c       	jc	$+72     	;abs 0x439e
    4358:	05 4f       	mov	r15,	r5	;
    435a:	05 8e       	sub	r14,	r5	;

0000435c <.L36>:
    435c:	1f 4d 22 00 	mov	34(r13),r15	;0x00022
    4360:	0c 9f       	cmp	r15,	r12	;
    4362:	1a 2c       	jc	$+54     	;abs 0x4398
    4364:	04 4f       	mov	r15,	r4	;
    4366:	04 8c       	sub	r12,	r4	;

00004368 <.L38>:
    4368:	05 98       	cmp	r8,	r5	;
    436a:	14 2c       	jc	$+42     	;abs 0x4394
    436c:	1a 53       	inc	r10		;

0000436e <.L40>:
    436e:	04 96       	cmp	r6,	r4	;
    4370:	0f 2c       	jc	$+32     	;abs 0x4390
    4372:	1a 53       	inc	r10		;

00004374 <.L42>:
    4374:	2d 52       	add	#4,	r13	;r2 As==10
    4376:	07 9d       	cmp	r13,	r7	;
    4378:	e0 23       	jnz	$-62     	;abs 0x433a
    437a:	5c 43       	mov.b	#1,	r12	;r3 As==01
    437c:	0b 9a       	cmp	r10,	r11	;
    437e:	01 38       	jl	$+4      	;abs 0x4382
    4380:	4c 43       	clr.b	r12		;

00004382 <.L44>:
    4382:	34 41       	pop	r4		;
    4384:	35 41       	pop	r5		;
    4386:	36 41       	pop	r6		;
    4388:	37 41       	pop	r7		;
    438a:	38 41       	pop	r8		;
    438c:	3a 41       	pop	r10		;
    438e:	30 41       	ret			

00004390 <.L41>:
    4390:	1b 53       	inc	r11		;
    4392:	f0 3f       	jmp	$-30     	;abs 0x4374

00004394 <.L39>:
    4394:	1b 53       	inc	r11		;
    4396:	eb 3f       	jmp	$-40     	;abs 0x436e

00004398 <.L37>:
    4398:	04 4c       	mov	r12,	r4	;
    439a:	04 8f       	sub	r15,	r4	;
    439c:	e5 3f       	jmp	$-52     	;abs 0x4368

0000439e <.L35>:
    439e:	05 4e       	mov	r14,	r5	;
    43a0:	05 8f       	sub	r15,	r5	;
    43a2:	dc 3f       	jmp	$-70     	;abs 0x435c

000043a4 <.L33>:
    43a4:	06 4c       	mov	r12,	r6	;
    43a6:	06 8f       	sub	r15,	r6	;
    43a8:	d3 3f       	jmp	$-88     	;abs 0x4350

000043aa <.L31>:
    43aa:	08 4e       	mov	r14,	r8	;
    43ac:	08 8f       	sub	r15,	r8	;
    43ae:	ca 3f       	jmp	$-106    	;abs 0x4344

000043b0 <record_stats>:
    43b0:	0a 12       	push	r10		;
    43b2:	0a 4c       	mov	r12,	r10	;
    43b4:	9c 53 00 00 	inc	0(r12)		;
    43b8:	0d 93       	cmp	#0,	r13	;r3 As==00
    43ba:	26 24       	jz	$+78     	;abs 0x4408
    43bc:	1d 93       	cmp	#1,	r13	;r3 As==01
    43be:	02 20       	jnz	$+6      	;abs 0x43c4
    43c0:	9c 53 02 00 	inc	2(r12)		;

000043c4 <.L48>:
    43c4:	7c 40 73 00 	mov.b	#115,	r12	;#0x0073
    43c8:	4d 43       	clr.b	r13		;
    43ca:	b0 12 8e 46 	call	#18062		;#0x468e
    43ce:	1e 4a 04 00 	mov	4(r10),	r14	;
    43d2:	0c 4e       	mov	r14,	r12	;
    43d4:	0d 43       	clr	r13		;
    43d6:	b0 12 8e 46 	call	#18062		;#0x468e
    43da:	7c 40 6d 00 	mov.b	#109,	r12	;#0x006d
    43de:	4d 43       	clr.b	r13		;
    43e0:	b0 12 8e 46 	call	#18062		;#0x468e
    43e4:	1e 4a 02 00 	mov	2(r10),	r14	;
    43e8:	0c 4e       	mov	r14,	r12	;
    43ea:	0d 43       	clr	r13		;
    43ec:	b0 12 8e 46 	call	#18062		;#0x468e
    43f0:	7c 40 74 00 	mov.b	#116,	r12	;#0x0074
    43f4:	4d 43       	clr.b	r13		;
    43f6:	b0 12 8e 46 	call	#18062		;#0x468e
    43fa:	2a 4a       	mov	@r10,	r10	;
    43fc:	0c 4a       	mov	r10,	r12	;
    43fe:	0d 43       	clr	r13		;
    4400:	b0 12 8e 46 	call	#18062		;#0x468e
    4404:	3a 41       	pop	r10		;
    4406:	30 41       	ret			

00004408 <.L47>:
    4408:	9c 53 04 00 	inc	4(r12)		;
    440c:	db 3f       	jmp	$-72     	;abs 0x43c4

0000440e <print_stats>:
    440e:	0a 12       	push	r10		;
    4410:	08 12       	push	r8		;
    4412:	07 12       	push	r7		;
    4414:	06 12       	push	r6		;
    4416:	05 12       	push	r5		;
    4418:	21 83       	decd	r1		;
    441a:	0a 4c       	mov	r12,	r10	;
    441c:	17 4c 04 00 	mov	4(r12),	r7	;
    4420:	0c 47       	mov	r7,	r12	;
    4422:	0c 5c       	rla	r12		;
    4424:	0c 57       	add	r7,	r12	;
    4426:	0c 5c       	rla	r12		;
    4428:	0c 5c       	rla	r12		;
    442a:	0c 5c       	rla	r12		;
    442c:	0c 57       	add	r7,	r12	;
    442e:	2d 4a       	mov	@r10,	r13	;
    4430:	0c 5c       	rla	r12		;
    4432:	0c 5c       	rla	r12		;
    4434:	b0 12 e6 46 	call	#18150		;#0x46e6
    4438:	08 4c       	mov	r12,	r8	;
    443a:	16 4a 02 00 	mov	2(r10),	r6	;
    443e:	0c 46       	mov	r6,	r12	;
    4440:	0c 5c       	rla	r12		;
    4442:	0c 56       	add	r6,	r12	;
    4444:	0c 5c       	rla	r12		;
    4446:	0c 5c       	rla	r12		;
    4448:	0c 5c       	rla	r12		;
    444a:	0c 56       	add	r6,	r12	;
    444c:	2d 4a       	mov	@r10,	r13	;
    444e:	0c 5c       	rla	r12		;
    4450:	0c 5c       	rla	r12		;
    4452:	b0 12 e6 46 	call	#18150		;#0x46e6
    4456:	05 4c       	mov	r12,	r5	;
    4458:	07 56       	add	r6,	r7	;
    445a:	7c 40 73 00 	mov.b	#115,	r12	;#0x0073
    445e:	4d 43       	clr.b	r13		;
    4460:	b0 12 8e 46 	call	#18062		;#0x468e
    4464:	1e 4a 04 00 	mov	4(r10),	r14	;
    4468:	0c 4e       	mov	r14,	r12	;
    446a:	0d 43       	clr	r13		;
    446c:	b0 12 8e 46 	call	#18062		;#0x468e
    4470:	7c 40 6d 00 	mov.b	#109,	r12	;#0x006d
    4474:	4d 43       	clr.b	r13		;
    4476:	b0 12 8e 46 	call	#18062		;#0x468e
    447a:	1e 4a 02 00 	mov	2(r10),	r14	;
    447e:	0c 4e       	mov	r14,	r12	;
    4480:	0d 43       	clr	r13		;
    4482:	b0 12 8e 46 	call	#18062		;#0x468e
    4486:	7c 40 74 00 	mov.b	#116,	r12	;#0x0074
    448a:	4d 43       	clr.b	r13		;
    448c:	b0 12 8e 46 	call	#18062		;#0x468e
    4490:	2a 4a       	mov	@r10,	r10	;
    4492:	0c 4a       	mov	r10,	r12	;
    4494:	0d 43       	clr	r13		;
    4496:	b0 12 8e 46 	call	#18062		;#0x468e
    449a:	81 48 00 00 	mov	r8,	0(r1)	;
    449e:	81 45 00 00 	mov	r5,	0(r1)	;
    44a2:	81 47 00 00 	mov	r7,	0(r1)	;
    44a6:	2c 41       	mov	@r1,	r12	;
    44a8:	21 53       	incd	r1		;
    44aa:	35 41       	pop	r5		;
    44ac:	36 41       	pop	r6		;
    44ae:	37 41       	pop	r7		;
    44b0:	38 41       	pop	r8		;
    44b2:	3a 41       	pop	r10		;
    44b4:	30 41       	ret			

000044b6 <train>:
    44b6:	0a 12       	push	r10		;
    44b8:	08 12       	push	r8		;
    44ba:	31 80 0e 00 	sub	#14,	r1	;#0x000e
    44be:	b2 50 03 00 	add	#3,	&0x0200	;
    44c2:	00 02 
    44c4:	82 63 02 02 	adc	&0x0202		;
    44c8:	0a 4c       	mov	r12,	r10	;
    44ca:	08 4c       	mov	r12,	r8	;
    44cc:	38 50 20 00 	add	#32,	r8	;#0x0020

000044d0 <.L52>:
    44d0:	0c 41       	mov	r1,	r12	;
    44d2:	3c 50 05 00 	add	#5,	r12	;
    44d6:	b0 12 34 40 	call	#16436		;#0x4034
    44da:	0c 41       	mov	r1,	r12	;
    44dc:	3c 50 05 00 	add	#5,	r12	;
    44e0:	b0 12 4a 41 	call	#16714		;#0x414a
    44e4:	0d 41       	mov	r1,	r13	;
    44e6:	3d 50 05 00 	add	#5,	r13	;
    44ea:	0c 41       	mov	r1,	r12	;
    44ec:	b0 12 c0 41 	call	#16832		;#0x41c0
    44f0:	aa 41 00 00 	mov	@r1,	0(r10)	;
    44f4:	9a 41 02 00 	mov	2(r1),	2(r10)	;
    44f8:	02 00 
    44fa:	2a 52       	add	#4,	r10	;r2 As==10
    44fc:	0a 98       	cmp	r8,	r10	;
    44fe:	e8 23       	jnz	$-46     	;abs 0x44d0
    4500:	31 50 0e 00 	add	#14,	r1	;#0x000e
    4504:	38 41       	pop	r8		;
    4506:	3a 41       	pop	r10		;
    4508:	30 41       	ret			

0000450a <recognize>:
    450a:	0a 12       	push	r10		;
    450c:	08 12       	push	r8		;
    450e:	31 80 14 00 	sub	#20,	r1	;#0x0014
    4512:	08 4c       	mov	r12,	r8	;
    4514:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    4518:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00
    451c:	81 43 06 00 	mov	#0,	6(r1)	;r3 As==00
    4520:	7a 40 40 00 	mov.b	#64,	r10	;#0x0040

00004524 <.L55>:
    4524:	0c 41       	mov	r1,	r12	;
    4526:	3c 50 0b 00 	add	#11,	r12	;#0x000b
    452a:	b0 12 34 40 	call	#16436		;#0x4034
    452e:	0c 41       	mov	r1,	r12	;
    4530:	3c 50 0b 00 	add	#11,	r12	;#0x000b
    4534:	b0 12 4a 41 	call	#16714		;#0x414a
    4538:	0d 41       	mov	r1,	r13	;
    453a:	3d 50 0b 00 	add	#11,	r13	;#0x000b
    453e:	0c 41       	mov	r1,	r12	;
    4540:	b0 12 c0 41 	call	#16832		;#0x41c0
    4544:	0d 48       	mov	r8,	r13	;
    4546:	0c 41       	mov	r1,	r12	;
    4548:	b0 12 1e 43 	call	#17182		;#0x431e
    454c:	0d 4c       	mov	r12,	r13	;
    454e:	0c 41       	mov	r1,	r12	;
    4550:	2c 52       	add	#4,	r12	;r2 As==10
    4552:	b0 12 b0 43 	call	#17328		;#0x43b0
    4556:	3a 53       	add	#-1,	r10	;r3 As==11
    4558:	0a 93       	cmp	#0,	r10	;r3 As==00
    455a:	e4 23       	jnz	$-54     	;abs 0x4524
    455c:	0c 41       	mov	r1,	r12	;
    455e:	2c 52       	add	#4,	r12	;r2 As==10
    4560:	b0 12 0e 44 	call	#17422		;#0x440e
    4564:	31 50 14 00 	add	#20,	r1	;#0x0014
    4568:	38 41       	pop	r8		;
    456a:	3a 41       	pop	r10		;
    456c:	30 41       	ret			

0000456e <benchmark_main>:
    456e:	0a 12       	push	r10		;
    4570:	07 12       	push	r7		;
    4572:	06 12       	push	r6		;
    4574:	31 80 40 00 	sub	#64,	r1	;#0x0040
    4578:	b0 12 84 46 	call	#18052		;#0x4684
    457c:	07 4d       	mov	r13,	r7	;
    457e:	07 11       	rra	r7		;
    4580:	07 11       	rra	r7		;
    4582:	07 11       	rra	r7		;
    4584:	07 11       	rra	r7		;
    4586:	07 11       	rra	r7		;
    4588:	07 11       	rra	r7		;
    458a:	07 11       	rra	r7		;
    458c:	07 11       	rra	r7		;
    458e:	07 11       	rra	r7		;
    4590:	07 11       	rra	r7		;
    4592:	07 11       	rra	r7		;
    4594:	07 11       	rra	r7		;
    4596:	07 11       	rra	r7		;
    4598:	07 11       	rra	r7		;
    459a:	07 11       	rra	r7		;
    459c:	0a 47       	mov	r7,	r10	;
    459e:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    45a2:	0b 7b       	subc	r11,	r11	;
    45a4:	3b e3       	inv	r11		;
    45a6:	0e 4c       	mov	r12,	r14	;
    45a8:	0e e7       	xor	r7,	r14	;
    45aa:	0f 4d       	mov	r13,	r15	;
    45ac:	0f eb       	xor	r11,	r15	;
    45ae:	0e 8a       	sub	r10,	r14	;
    45b0:	0f 7b       	subc	r11,	r15	;
    45b2:	7e f0 03 00 	and.b	#3,	r14	;
    45b6:	0c 4e       	mov	r14,	r12	;
    45b8:	0c e7       	xor	r7,	r12	;
    45ba:	0d 4b       	mov	r11,	r13	;
    45bc:	0c 8a       	sub	r10,	r12	;
    45be:	0d 7b       	subc	r11,	r13	;
    45c0:	4a 4c       	mov.b	r12,	r10	;
    45c2:	7e 40 40 00 	mov.b	#64,	r14	;#0x0040
    45c6:	4d 43       	clr.b	r13		;
    45c8:	0c 41       	mov	r1,	r12	;
    45ca:	b0 12 98 46 	call	#18072		;#0x4698
    45ce:	92 43 00 02 	mov	#1,	&0x0200	;r3 As==01
    45d2:	82 43 02 02 	mov	#0,	&0x0202	;r3 As==00
    45d6:	c2 43 04 02 	mov.b	#0,	&0x0204	;r3 As==00
    45da:	4c 43       	clr.b	r12		;
    45dc:	76 40 03 00 	mov.b	#3,	r6	;
    45e0:	47 43       	clr.b	r7		;
    45e2:	15 3c       	jmp	$+44     	;abs 0x460e

000045e4 <.L95>:
    45e4:	5c 42 04 02 	mov.b	&0x0204,r12	;0x0204
    45e8:	1a 93       	cmp	#1,	r10	;r3 As==01
    45ea:	32 24       	jz	$+102    	;abs 0x4650
    45ec:	0c 93       	cmp	#0,	r12	;r3 As==00
    45ee:	1c 20       	jnz	$+58     	;abs 0x4628
    45f0:	5c 43       	mov.b	#1,	r12	;r3 As==01
    45f2:	4d 43       	clr.b	r13		;
    45f4:	b0 12 8e 46 	call	#18062		;#0x468e
    45f8:	0c 41       	mov	r1,	r12	;
    45fa:	3c 50 20 00 	add	#32,	r12	;#0x0020
    45fe:	b0 12 b6 44 	call	#17590		;#0x44b6
    4602:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004604 <.L79>:
    4604:	c2 93 04 02 	cmp.b	#0,	&0x0204	;r3 As==00
    4608:	0f 20       	jnz	$+32     	;abs 0x4628
    460a:	1c 42 06 02 	mov	&0x0206,r12	;0x0206

0000460e <.L80>:
    460e:	1c 53       	inc	r12		;
    4610:	82 4c 06 02 	mov	r12,	&0x0206	;
    4614:	0c 93       	cmp	#0,	r12	;r3 As==00
    4616:	e6 27       	jz	$-50     	;abs 0x45e4
    4618:	6d 43       	mov.b	#2,	r13	;r3 As==10
    461a:	0d 9c       	cmp	r12,	r13	;
    461c:	20 2c       	jc	$+66     	;abs 0x465e
    461e:	6d 42       	mov.b	#4,	r13	;r2 As==10
    4620:	0d 9c       	cmp	r12,	r13	;
    4622:	09 2c       	jc	$+20     	;abs 0x4636
    4624:	d2 43 04 02 	mov.b	#1,	&0x0204	;r3 As==01

00004628 <.L86>:
    4628:	4c 43       	clr.b	r12		;
    462a:	31 50 40 00 	add	#64,	r1	;#0x0040
    462e:	36 41       	pop	r6		;
    4630:	37 41       	pop	r7		;
    4632:	3a 41       	pop	r10		;
    4634:	30 41       	ret			

00004636 <.L97>:
    4636:	5a 42 04 02 	mov.b	&0x0204,r10	;0x0204
    463a:	c2 93 04 02 	cmp.b	#0,	&0x0204	;r3 As==00
    463e:	f4 23       	jnz	$-22     	;abs 0x4628
    4640:	4c 43       	clr.b	r12		;
    4642:	4d 43       	clr.b	r13		;
    4644:	b0 12 8e 46 	call	#18062		;#0x468e
    4648:	0c 41       	mov	r1,	r12	;
    464a:	b0 12 0a 45 	call	#17674		;#0x450a
    464e:	da 3f       	jmp	$-74     	;abs 0x4604

00004650 <.L73>:
    4650:	0c 93       	cmp	#0,	r12	;r3 As==00
    4652:	ea 23       	jnz	$-42     	;abs 0x4628
    4654:	0c 46       	mov	r6,	r12	;
    4656:	0d 47       	mov	r7,	r13	;
    4658:	b0 12 8e 46 	call	#18062		;#0x468e
    465c:	d3 3f       	jmp	$-88     	;abs 0x4604

0000465e <.L96>:
    465e:	5c 42 04 02 	mov.b	&0x0204,r12	;0x0204
    4662:	2a 93       	cmp	#2,	r10	;r3 As==10
    4664:	f5 27       	jz	$-20     	;abs 0x4650
    4666:	0c 93       	cmp	#0,	r12	;r3 As==00
    4668:	df 23       	jnz	$-64     	;abs 0x4628
    466a:	6c 43       	mov.b	#2,	r12	;r3 As==10
    466c:	4d 43       	clr.b	r13		;
    466e:	b0 12 8e 46 	call	#18062		;#0x468e
    4672:	0c 41       	mov	r1,	r12	;
    4674:	b0 12 b6 44 	call	#17590		;#0x44b6
    4678:	6a 43       	mov.b	#2,	r10	;r3 As==10
    467a:	c4 3f       	jmp	$-118    	;abs 0x4604

0000467c <main>:
    467c:	b0 12 6e 45 	call	#17774		;#0x456e
    4680:	4c 43       	clr.b	r12		;
    4682:	30 41       	ret			

00004684 <getchar_uart>:
    4684:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4688:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    468c:	30 41       	ret			

0000468e <putchar_uart>:
    468e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4692:	82 4d 08 00 	mov	r13,	&0x0008	;
    4696:	30 41       	ret			

00004698 <memset>:
    4698:	0e 5c       	add	r12,	r14	;

0000469a <.LVL2>:
    469a:	0f 4c       	mov	r12,	r15	;

0000469c <.L2>:
    469c:	0f 9e       	cmp	r14,	r15	;
    469e:	01 20       	jnz	$+4      	;abs 0x46a2

000046a0 <.Loc.104.1>:
    46a0:	30 41       	ret			

000046a2 <.L3>:
    46a2:	1f 53       	inc	r15		;

000046a4 <.LVL4>:
    46a4:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    46a8:	f9 3f       	jmp	$-12     	;abs 0x469c

000046aa <udivmodhi4>:
    46aa:	0f 4c       	mov	r12,	r15	;

000046ac <L0^A>:
    46ac:	7c 40 11 00 	mov.b	#17,	r12	;#0x0011

000046b0 <.LVL2>:
    46b0:	5b 43       	mov.b	#1,	r11	;r3 As==01

000046b2 <.L2>:
    46b2:	0d 9f       	cmp	r15,	r13	;
    46b4:	05 2c       	jc	$+12     	;abs 0x46c0
    46b6:	3c 53       	add	#-1,	r12	;r3 As==11

000046b8 <.Loc.38.1>:
    46b8:	0c 93       	cmp	#0,	r12	;r3 As==00
    46ba:	05 24       	jz	$+12     	;abs 0x46c6

000046bc <.Loc.38.1>:
    46bc:	0d 93       	cmp	#0,	r13	;r3 As==00
    46be:	07 34       	jge	$+16     	;abs 0x46ce

000046c0 <.L10>:
    46c0:	4c 43       	clr.b	r12		;

000046c2 <.L6>:
    46c2:	0b 93       	cmp	#0,	r11	;r3 As==00
    46c4:	07 20       	jnz	$+16     	;abs 0x46d4

000046c6 <.L4>:
    46c6:	0e 93       	cmp	#0,	r14	;r3 As==00
    46c8:	01 24       	jz	$+4      	;abs 0x46cc
    46ca:	0c 4f       	mov	r15,	r12	;

000046cc <.L1>:
    46cc:	30 41       	ret			

000046ce <.L5>:
    46ce:	0d 5d       	rla	r13		;

000046d0 <.Loc.41.1>:
    46d0:	0b 5b       	rla	r11		;
    46d2:	ef 3f       	jmp	$-32     	;abs 0x46b2

000046d4 <.L8>:
    46d4:	0f 9d       	cmp	r13,	r15	;
    46d6:	02 28       	jnc	$+6      	;abs 0x46dc

000046d8 <.Loc.47.1>:
    46d8:	0f 8d       	sub	r13,	r15	;

000046da <.Loc.48.1>:
    46da:	0c db       	bis	r11,	r12	;

000046dc <.L7>:
    46dc:	12 c3       	clrc			
    46de:	0b 10       	rrc	r11		;

000046e0 <.Loc.51.1>:
    46e0:	12 c3       	clrc			
    46e2:	0d 10       	rrc	r13		;
    46e4:	ee 3f       	jmp	$-34     	;abs 0x46c2

000046e6 <__mspabi_divu>:
    46e6:	4e 43       	clr.b	r14		;
    46e8:	b0 12   	call	#18090		;#0x46aa

000046ea <L0^A>:
    46ea:	aa 46   	mov	@r6,	16688(r10); 0x4130

000046ec <.LVL35>:
    46ec:	30 41       	ret			

000046ee <udivmodsi4>:
    46ee:	0a 12       	push	r10		;

000046f0 <.LCFI0>:
    46f0:	09 12       	push	r9		;

000046f2 <.LCFI1>:
    46f2:	08 12       	push	r8		;

000046f4 <.LCFI2>:
    46f4:	07 12       	push	r7		;

000046f6 <.LCFI3>:
    46f6:	06 12       	push	r6		;

000046f8 <.LCFI4>:
    46f8:	0a 4c       	mov	r12,	r10	;
    46fa:	0b 4d       	mov	r13,	r11	;

000046fc <.LVL1>:
    46fc:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00004700 <.LVL2>:
    4700:	58 43       	mov.b	#1,	r8	;r3 As==01
    4702:	49 43       	clr.b	r9		;

00004704 <.L2>:
    4704:	0f 9b       	cmp	r11,	r15	;
    4706:	04 28       	jnc	$+10     	;abs 0x4710
    4708:	0b 9f       	cmp	r15,	r11	;
    470a:	07 20       	jnz	$+16     	;abs 0x471a
    470c:	0e 9a       	cmp	r10,	r14	;
    470e:	05 2c       	jc	$+12     	;abs 0x471a

00004710 <.L15>:
    4710:	3c 53       	add	#-1,	r12	;r3 As==11

00004712 <.Loc.38.1>:
    4712:	0c 93       	cmp	#0,	r12	;r3 As==00
    4714:	2d 24       	jz	$+92     	;abs 0x4770

00004716 <.Loc.38.1>:
    4716:	0f 93       	cmp	#0,	r15	;r3 As==00
    4718:	0d 34       	jge	$+28     	;abs 0x4734

0000471a <.L13>:
    471a:	4c 43       	clr.b	r12		;
    471c:	4d 43       	clr.b	r13		;

0000471e <.L8>:
    471e:	07 48       	mov	r8,	r7	;
    4720:	07 d9       	bis	r9,	r7	;
    4722:	07 93       	cmp	#0,	r7	;r3 As==00
    4724:	14 20       	jnz	$+42     	;abs 0x474e

00004726 <.L5>:
    4726:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    472a:	02 24       	jz	$+6      	;abs 0x4730
    472c:	0c 4a       	mov	r10,	r12	;
    472e:	0d 4b       	mov	r11,	r13	;

00004730 <.L1>:
    4730:	30 40 28 40 	br	#0x4028		;

00004734 <.L6>:
    4734:	06 4e       	mov	r14,	r6	;
    4736:	07 4f       	mov	r15,	r7	;
    4738:	06 5e       	add	r14,	r6	;
    473a:	07 6f       	addc	r15,	r7	;
    473c:	0e 46       	mov	r6,	r14	;

0000473e <.LVL7>:
    473e:	0f 47       	mov	r7,	r15	;

00004740 <.LVL8>:
    4740:	06 48       	mov	r8,	r6	;
    4742:	07 49       	mov	r9,	r7	;
    4744:	06 58       	add	r8,	r6	;
    4746:	07 69       	addc	r9,	r7	;
    4748:	08 46       	mov	r6,	r8	;

0000474a <.LVL9>:
    474a:	09 47       	mov	r7,	r9	;

0000474c <.LVL10>:
    474c:	db 3f       	jmp	$-72     	;abs 0x4704

0000474e <.L11>:
    474e:	0b 9f       	cmp	r15,	r11	;
    4750:	08 28       	jnc	$+18     	;abs 0x4762
    4752:	0f 9b       	cmp	r11,	r15	;
    4754:	02 20       	jnz	$+6      	;abs 0x475a
    4756:	0a 9e       	cmp	r14,	r10	;
    4758:	04 28       	jnc	$+10     	;abs 0x4762

0000475a <.L16>:
    475a:	0a 8e       	sub	r14,	r10	;
    475c:	0b 7f       	subc	r15,	r11	;

0000475e <.Loc.48.1>:
    475e:	0c d8       	bis	r8,	r12	;

00004760 <.LVL13>:
    4760:	0d d9       	bis	r9,	r13	;

00004762 <.L9>:
    4762:	12 c3       	clrc			
    4764:	09 10       	rrc	r9		;
    4766:	08 10       	rrc	r8		;

00004768 <.Loc.51.1>:
    4768:	12 c3       	clrc			
    476a:	0f 10       	rrc	r15		;
    476c:	0e 10       	rrc	r14		;
    476e:	d7 3f       	jmp	$-80     	;abs 0x471e

00004770 <.L14>:
    4770:	4c 43       	clr.b	r12		;
    4772:	4d 43       	clr.b	r13		;
    4774:	d8 3f       	jmp	$-78     	;abs 0x4726

00004776 <__mspabi_remul>:
    4776:	21 83       	decd	r1		;

00004778 <.LCFI22>:
    4778:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01

0000477c <L0^A>:
    477c:	b0 12 ee 46 	call	#18158		;#0x46ee

00004780 <.LVL43>:
    4780:	21 53       	incd	r1		;

00004782 <.LCFI23>:
    4782:	30 41       	ret			

00004784 <__mspabi_mpyi>:
    4784:	0a 12       	push	r10		;

00004786 <.LCFI0>:
    4786:	0e 4c       	mov	r12,	r14	;

00004788 <.LVL1>:
    4788:	4f 43       	clr.b	r15		;

0000478a <.Loc.11.1>:
    478a:	0d 93       	cmp	#0,	r13	;r3 As==00
    478c:	04 34       	jge	$+10     	;abs 0x4796

0000478e <.Loc.13.1>:
    478e:	4c 43       	clr.b	r12		;

00004790 <.LVL2>:
    4790:	0c 8d       	sub	r13,	r12	;
    4792:	0d 4c       	mov	r12,	r13	;

00004794 <.LVL3>:
    4794:	5f 43       	mov.b	#1,	r15	;r3 As==01

00004796 <.L2>:
    4796:	7a 40 11 00 	mov.b	#17,	r10	;#0x0011

0000479a <.Loc.9.1>:
    479a:	4c 43       	clr.b	r12		;

0000479c <.L3>:
    479c:	0d 93       	cmp	#0,	r13	;r3 As==00
    479e:	04 20       	jnz	$+10     	;abs 0x47a8

000047a0 <.L9>:
    47a0:	0f 93       	cmp	#0,	r15	;r3 As==00
    47a2:	0d 20       	jnz	$+28     	;abs 0x47be

000047a4 <.L1>:
    47a4:	3a 41       	pop	r10		;

000047a6 <.LCFI1>:
    47a6:	30 41       	ret			

000047a8 <.L5>:
    47a8:	4b 4a       	mov.b	r10,	r11	;
    47aa:	7b 53       	add.b	#-1,	r11	;r3 As==11
    47ac:	4a 4b       	mov.b	r11,	r10	;

000047ae <.LVL9>:
    47ae:	4b 93       	cmp.b	#0,	r11	;r3 As==00
    47b0:	f7 27       	jz	$-16     	;abs 0x47a0

000047b2 <.Loc.19.1>:
    47b2:	1d b3       	bit	#1,	r13	;r3 As==01
    47b4:	01 24       	jz	$+4      	;abs 0x47b8

000047b6 <.Loc.20.1>:
    47b6:	0c 5e       	add	r14,	r12	;

000047b8 <.L4>:
    47b8:	0e 5e       	rla	r14		;

000047ba <.Loc.22.1>:
    47ba:	0d 11       	rra	r13		;

000047bc <.Loc.17.1>:
    47bc:	ef 3f       	jmp	$-32     	;abs 0x479c

000047be <.L6>:
    47be:	4d 43       	clr.b	r13		;

000047c0 <.LVL13>:
    47c0:	0d 8c       	sub	r12,	r13	;
    47c2:	0c 4d       	mov	r13,	r12	;

000047c4 <.LVL14>:
    47c4:	ef 3f       	jmp	$-32     	;abs 0x47a4

