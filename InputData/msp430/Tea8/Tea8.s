Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 24 43 	call	#17188		;#0x4324
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <code>:
    401e:	0a 12       	push	r10		;
    4020:	08 12       	push	r8		;
    4022:	07 12       	push	r7		;
    4024:	06 12       	push	r6		;
    4026:	05 12       	push	r5		;
    4028:	04 12       	push	r4		;
    402a:	31 80 1e 00 	sub	#30,	r1	;#0x001e
    402e:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    4032:	a1 4c 00 00 	mov	@r12,	0(r1)	;
    4036:	91 4c 02 00 	mov	2(r12),	2(r1)	;
    403a:	02 00 
    403c:	91 4c 04 00 	mov	4(r12),	4(r1)	;
    4040:	04 00 
    4042:	91 4c 06 00 	mov	6(r12),	6(r1)	;
    4046:	06 00 
    4048:	25 4d       	mov	@r13,	r5	;
    404a:	91 4d 02 00 	mov	2(r13),	20(r1)	; 0x0014
    404e:	14 00 
    4050:	91 4d 04 00 	mov	4(r13),	16(r1)	; 0x0010
    4054:	10 00 
    4056:	91 4d 06 00 	mov	6(r13),	22(r1)	; 0x0016
    405a:	16 00 
    405c:	91 4d 08 00 	mov	8(r13),	18(r1)	; 0x0012
    4060:	12 00 
    4062:	91 4d 0a 00 	mov	10(r13),24(r1)	;0x0000a, 0x0018
    4066:	18 00 
    4068:	18 4d 0c 00 	mov	12(r13),r8	;0x0000c
    406c:	91 4d 0e 00 	mov	14(r13),26(r1)	;0x0000e, 0x001a
    4070:	1a 00 
    4072:	46 43       	clr.b	r6		;
    4074:	47 43       	clr.b	r7		;

00004076 <.L3>:
    4076:	36 50 b9 79 	add	#31161,	r6	;#0x79b9
    407a:	37 60 37 9e 	addc	#-25033,r7	;#0x9e37
    407e:	1c 41 04 00 	mov	4(r1),	r12	;
    4082:	1d 41 06 00 	mov	6(r1),	r13	;
    4086:	b0 12 6c 43 	call	#17260		;#0x436c
    408a:	0a 4c       	mov	r12,	r10	;
    408c:	0a 55       	add	r5,	r10	;
    408e:	14 41 14 00 	mov	20(r1),	r4	;0x00014
    4092:	04 6d       	addc	r13,	r4	;
    4094:	1c 41 04 00 	mov	4(r1),	r12	;
    4098:	1d 41 06 00 	mov	6(r1),	r13	;
    409c:	b0 12 ba 43 	call	#17338		;#0x43ba
    40a0:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    40a4:	1d 61 16 00 	addc	22(r1),	r13	;0x00016
    40a8:	0c ea       	xor	r10,	r12	;
    40aa:	04 ed       	xor	r13,	r4	;
    40ac:	0e 46       	mov	r6,	r14	;
    40ae:	1e 51 04 00 	add	4(r1),	r14	;
    40b2:	1d 41 06 00 	mov	6(r1),	r13	;
    40b6:	0d 67       	addc	r7,	r13	;
    40b8:	0c ee       	xor	r14,	r12	;
    40ba:	81 4c 08 00 	mov	r12,	8(r1)	;
    40be:	04 ed       	xor	r13,	r4	;
    40c0:	81 44 0a 00 	mov	r4,	10(r1)	; 0x000a
    40c4:	91 51 08 00 	rla	8(r1)		;
    40c8:	00 00 
    40ca:	91 61 0a 00 	rlc	10(r1)		;#0x0000a
    40ce:	02 00 
    40d0:	2c 41       	mov	@r1,	r12	;
    40d2:	1d 41 02 00 	mov	2(r1),	r13	;
    40d6:	b0 12 6c 43 	call	#17260		;#0x436c
    40da:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    40de:	0a 5c       	add	r12,	r10	;
    40e0:	14 41 18 00 	mov	24(r1),	r4	;0x00018
    40e4:	04 6d       	addc	r13,	r4	;
    40e6:	2c 41       	mov	@r1,	r12	;
    40e8:	1d 41 02 00 	mov	2(r1),	r13	;
    40ec:	b0 12 ba 43 	call	#17338		;#0x43ba
    40f0:	0c 58       	add	r8,	r12	;
    40f2:	1d 61 1a 00 	addc	26(r1),	r13	;0x0001a
    40f6:	0c ea       	xor	r10,	r12	;
    40f8:	04 ed       	xor	r13,	r4	;
    40fa:	0e 46       	mov	r6,	r14	;
    40fc:	2e 51       	add	@r1,	r14	;
    40fe:	1d 41 02 00 	mov	2(r1),	r13	;
    4102:	0d 67       	addc	r7,	r13	;
    4104:	0c ee       	xor	r14,	r12	;
    4106:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    410a:	04 ed       	xor	r13,	r4	;
    410c:	81 44 0e 00 	mov	r4,	14(r1)	; 0x000e
    4110:	91 51 0c 00 	rla	12(r1)		;#0x0000c
    4114:	04 00 
    4116:	91 61 0e 00 	rlc	14(r1)		;#0x0000e
    411a:	06 00 
    411c:	36 90 20 37 	cmp	#14112,	r6	;#0x3720
    4120:	aa 23       	jnz	$-170    	;abs 0x4076
    4122:	37 90 ef c6 	cmp	#-14609,r7	;#0xc6ef
    4126:	a7 23       	jnz	$-176    	;abs 0x4076
    4128:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    412c:	ac 41 00 00 	mov	@r1,	0(r12)	;
    4130:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    4134:	02 00 
    4136:	9c 41 04 00 	mov	4(r1),	4(r12)	;
    413a:	04 00 
    413c:	9c 41 06 00 	mov	6(r1),	6(r12)	;
    4140:	06 00 
    4142:	31 50 1e 00 	add	#30,	r1	;#0x001e
    4146:	34 41       	pop	r4		;
    4148:	35 41       	pop	r5		;
    414a:	36 41       	pop	r6		;
    414c:	37 41       	pop	r7		;
    414e:	38 41       	pop	r8		;
    4150:	3a 41       	pop	r10		;
    4152:	30 41       	ret			

00004154 <decode>:
    4154:	0a 12       	push	r10		;
    4156:	08 12       	push	r8		;
    4158:	07 12       	push	r7		;
    415a:	06 12       	push	r6		;
    415c:	05 12       	push	r5		;
    415e:	04 12       	push	r4		;
    4160:	31 80 20 00 	sub	#32,	r1	;#0x0020
    4164:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    4168:	a1 4c 04 00 	mov	@r12,	4(r1)	;
    416c:	91 4c 02 00 	mov	2(r12),	6(r1)	;
    4170:	06 00 
    4172:	91 4c 04 00 	mov	4(r12),	0(r1)	;
    4176:	00 00 
    4178:	91 4c 06 00 	mov	6(r12),	2(r1)	;
    417c:	02 00 
    417e:	91 4d 08 00 	mov	8(r13),	16(r1)	; 0x0010
    4182:	10 00 
    4184:	91 4d 0a 00 	mov	10(r13),22(r1)	;0x0000a, 0x0016
    4188:	16 00 
    418a:	91 4d 0c 00 	mov	12(r13),18(r1)	;0x0000c, 0x0012
    418e:	12 00 
    4190:	91 4d 0e 00 	mov	14(r13),24(r1)	;0x0000e, 0x0018
    4194:	18 00 
    4196:	25 4d       	mov	@r13,	r5	;
    4198:	91 4d 02 00 	mov	2(r13),	26(r1)	; 0x001a
    419c:	1a 00 
    419e:	18 4d 04 00 	mov	4(r13),	r8	;
    41a2:	91 4d 06 00 	mov	6(r13),	28(r1)	; 0x001c
    41a6:	1c 00 
    41a8:	36 40 20 37 	mov	#14112,	r6	;#0x3720
    41ac:	37 40 ef c6 	mov	#-14609,r7	;#0xc6ef
    41b0:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    41b4:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c

000041b8 <.L5>:
    41b8:	1c 41 04 00 	mov	4(r1),	r12	;
    41bc:	1d 41 06 00 	mov	6(r1),	r13	;
    41c0:	b0 12 6c 43 	call	#17260		;#0x436c
    41c4:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    41c8:	0a 5c       	add	r12,	r10	;
    41ca:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    41ce:	08 6d       	addc	r13,	r8	;
    41d0:	1c 41 04 00 	mov	4(r1),	r12	;
    41d4:	1d 41 06 00 	mov	6(r1),	r13	;
    41d8:	b0 12 ba 43 	call	#17338		;#0x43ba
    41dc:	1c 51 12 00 	add	18(r1),	r12	;0x00012
    41e0:	1d 61 18 00 	addc	24(r1),	r13	;0x00018
    41e4:	0c ea       	xor	r10,	r12	;
    41e6:	0d e8       	xor	r8,	r13	;
    41e8:	1f 41 04 00 	mov	4(r1),	r15	;
    41ec:	0f 56       	add	r6,	r15	;
    41ee:	1e 41 06 00 	mov	6(r1),	r14	;
    41f2:	0e 67       	addc	r7,	r14	;
    41f4:	04 4c       	mov	r12,	r4	;
    41f6:	04 ef       	xor	r15,	r4	;
    41f8:	05 4d       	mov	r13,	r5	;
    41fa:	05 ee       	xor	r14,	r5	;
    41fc:	81 84 00 00 	sub	r4,	0(r1)	;
    4200:	81 75 02 00 	subc	r5,	2(r1)	;
    4204:	2c 41       	mov	@r1,	r12	;
    4206:	1d 41 02 00 	mov	2(r1),	r13	;
    420a:	b0 12 6c 43 	call	#17260		;#0x436c
    420e:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    4212:	0a 5c       	add	r12,	r10	;
    4214:	18 41 1a 00 	mov	26(r1),	r8	;0x0001a
    4218:	08 6d       	addc	r13,	r8	;
    421a:	2c 41       	mov	@r1,	r12	;
    421c:	1d 41 02 00 	mov	2(r1),	r13	;
    4220:	b0 12 ba 43 	call	#17338		;#0x43ba
    4224:	1c 51 0c 00 	add	12(r1),	r12	;0x0000c
    4228:	1d 61 1c 00 	addc	28(r1),	r13	;0x0001c
    422c:	0c ea       	xor	r10,	r12	;
    422e:	0d e8       	xor	r8,	r13	;
    4230:	2f 41       	mov	@r1,	r15	;
    4232:	0f 56       	add	r6,	r15	;
    4234:	1e 41 02 00 	mov	2(r1),	r14	;
    4238:	0e 67       	addc	r7,	r14	;
    423a:	0c ef       	xor	r15,	r12	;
    423c:	81 4c 08 00 	mov	r12,	8(r1)	;
    4240:	0d ee       	xor	r14,	r13	;
    4242:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4246:	91 81 08 00 	sub	8(r1),	4(r1)	;
    424a:	04 00 
    424c:	91 71 0a 00 	subc	10(r1),	6(r1)	;0x0000a
    4250:	06 00 
    4252:	36 50 47 86 	add	#-31161,r6	;#0x8647
    4256:	37 60 c8 61 	addc	#25032,	r7	;#0x61c8
    425a:	0c 46       	mov	r6,	r12	;
    425c:	0c d7       	bis	r7,	r12	;
    425e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4260:	ab 23       	jnz	$-168    	;abs 0x41b8
    4262:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4266:	9c 41 04 00 	mov	4(r1),	0(r12)	;
    426a:	00 00 
    426c:	9c 41 06 00 	mov	6(r1),	2(r12)	;
    4270:	02 00 
    4272:	ac 41 04 00 	mov	@r1,	4(r12)	;
    4276:	9c 41 02 00 	mov	2(r1),	6(r12)	;
    427a:	06 00 
    427c:	31 50 20 00 	add	#32,	r1	;#0x0020
    4280:	34 41       	pop	r4		;
    4282:	35 41       	pop	r5		;
    4284:	36 41       	pop	r6		;
    4286:	37 41       	pop	r7		;
    4288:	38 41       	pop	r8		;
    428a:	3a 41       	pop	r10		;
    428c:	30 41       	ret			

0000428e <benchmark_main>:
    428e:	0a 12       	push	r10		;
    4290:	08 12       	push	r8		;
    4292:	31 80 18 00 	sub	#24,	r1	;#0x0018
    4296:	b1 40 7b 00 	mov	#123,	8(r1)	;#0x007b
    429a:	08 00 
    429c:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    42a0:	b1 40 c8 01 	mov	#456,	12(r1)	;#0x01c8, 0x000c
    42a4:	0c 00 
    42a6:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    42aa:	b1 40 15 03 	mov	#789,	16(r1)	;#0x0315, 0x0010
    42ae:	10 00 
    42b0:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    42b4:	b1 40 f3 03 	mov	#1011,	20(r1)	;#0x03f3, 0x0014
    42b8:	14 00 
    42ba:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    42be:	68 43       	mov.b	#2,	r8	;r3 As==10

000042c0 <.L8>:
    42c0:	3a 40 2c 43 	mov	#17196,	r10	;#0x432c
    42c4:	8a 12       	call	r10		;
    42c6:	81 4c 00 00 	mov	r12,	0(r1)	;
    42ca:	81 4d 02 00 	mov	r13,	2(r1)	;
    42ce:	8a 12       	call	r10		;
    42d0:	81 4c 04 00 	mov	r12,	4(r1)	;
    42d4:	81 4d 06 00 	mov	r13,	6(r1)	;
    42d8:	0d 41       	mov	r1,	r13	;
    42da:	3d 52       	add	#8,	r13	;r2 As==11
    42dc:	0c 41       	mov	r1,	r12	;
    42de:	b0 12 1e 40 	call	#16414		;#0x401e
    42e2:	3a 40 36 43 	mov	#17206,	r10	;#0x4336
    42e6:	2c 41       	mov	@r1,	r12	;
    42e8:	1d 41 02 00 	mov	2(r1),	r13	;
    42ec:	8a 12       	call	r10		;
    42ee:	1c 41 04 00 	mov	4(r1),	r12	;
    42f2:	1d 41 06 00 	mov	6(r1),	r13	;
    42f6:	8a 12       	call	r10		;
    42f8:	0d 41       	mov	r1,	r13	;
    42fa:	3d 52       	add	#8,	r13	;r2 As==11
    42fc:	0c 41       	mov	r1,	r12	;
    42fe:	b0 12 54 41 	call	#16724		;#0x4154
    4302:	2c 41       	mov	@r1,	r12	;
    4304:	1d 41 02 00 	mov	2(r1),	r13	;
    4308:	8a 12       	call	r10		;
    430a:	1c 41 04 00 	mov	4(r1),	r12	;
    430e:	1d 41 06 00 	mov	6(r1),	r13	;
    4312:	8a 12       	call	r10		;
    4314:	38 53       	add	#-1,	r8	;r3 As==11
    4316:	08 93       	cmp	#0,	r8	;r3 As==00
    4318:	d3 23       	jnz	$-88     	;abs 0x42c0
    431a:	31 50 18 00 	add	#24,	r1	;#0x0018
    431e:	38 41       	pop	r8		;
    4320:	3a 41       	pop	r10		;
    4322:	30 41       	ret			

00004324 <main>:
    4324:	b0 12 8e 42 	call	#17038		;#0x428e
    4328:	4c 43       	clr.b	r12		;
    432a:	30 41       	ret			

0000432c <getchar_uart>:
    432c:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4330:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4334:	30 41       	ret			

00004336 <putchar_uart>:
    4336:	82 4c 06 00 	mov	r12,	&0x0006	;
    433a:	82 4d 08 00 	mov	r13,	&0x0008	;
    433e:	30 41       	ret			

00004340 <__mspabi_slll_15>:
    4340:	0c 5c       	rla	r12		;
    4342:	0d 6d       	rlc	r13		;

00004344 <__mspabi_slll_14>:
    4344:	0c 5c       	rla	r12		;
    4346:	0d 6d       	rlc	r13		;

00004348 <__mspabi_slll_13>:
    4348:	0c 5c       	rla	r12		;
    434a:	0d 6d       	rlc	r13		;

0000434c <__mspabi_slll_12>:
    434c:	0c 5c       	rla	r12		;
    434e:	0d 6d       	rlc	r13		;

00004350 <__mspabi_slll_11>:
    4350:	0c 5c       	rla	r12		;
    4352:	0d 6d       	rlc	r13		;

00004354 <__mspabi_slll_10>:
    4354:	0c 5c       	rla	r12		;
    4356:	0d 6d       	rlc	r13		;

00004358 <__mspabi_slll_9>:
    4358:	0c 5c       	rla	r12		;
    435a:	0d 6d       	rlc	r13		;

0000435c <__mspabi_slll_8>:
    435c:	0c 5c       	rla	r12		;
    435e:	0d 6d       	rlc	r13		;

00004360 <__mspabi_slll_7>:
    4360:	0c 5c       	rla	r12		;
    4362:	0d 6d       	rlc	r13		;

00004364 <__mspabi_slll_6>:
    4364:	0c 5c       	rla	r12		;
    4366:	0d 6d       	rlc	r13		;

00004368 <__mspabi_slll_5>:
    4368:	0c 5c       	rla	r12		;
    436a:	0d 6d       	rlc	r13		;

0000436c <__mspabi_slll_4>:
    436c:	0c 5c       	rla	r12		;
    436e:	0d 6d       	rlc	r13		;

00004370 <__mspabi_slll_3>:
    4370:	0c 5c       	rla	r12		;
    4372:	0d 6d       	rlc	r13		;

00004374 <__mspabi_slll_2>:
    4374:	0c 5c       	rla	r12		;
    4376:	0d 6d       	rlc	r13		;

00004378 <__mspabi_slll_1>:
    4378:	0c 5c       	rla	r12		;
    437a:	0d 6d       	rlc	r13		;
    437c:	30 41       	ret			

0000437e <__mspabi_srll_15>:
    437e:	12 c3       	clrc			
    4380:	0d 10       	rrc	r13		;
    4382:	0c 10       	rrc	r12		;

00004384 <__mspabi_srll_14>:
    4384:	12 c3       	clrc			
    4386:	0d 10       	rrc	r13		;
    4388:	0c 10       	rrc	r12		;

0000438a <__mspabi_srll_13>:
    438a:	12 c3       	clrc			
    438c:	0d 10       	rrc	r13		;
    438e:	0c 10       	rrc	r12		;

00004390 <__mspabi_srll_12>:
    4390:	12 c3       	clrc			
    4392:	0d 10       	rrc	r13		;
    4394:	0c 10       	rrc	r12		;

00004396 <__mspabi_srll_11>:
    4396:	12 c3       	clrc			
    4398:	0d 10       	rrc	r13		;
    439a:	0c 10       	rrc	r12		;

0000439c <__mspabi_srll_10>:
    439c:	12 c3       	clrc			
    439e:	0d 10       	rrc	r13		;
    43a0:	0c 10       	rrc	r12		;

000043a2 <__mspabi_srll_9>:
    43a2:	12 c3       	clrc			
    43a4:	0d 10       	rrc	r13		;
    43a6:	0c 10       	rrc	r12		;

000043a8 <__mspabi_srll_8>:
    43a8:	12 c3       	clrc			
    43aa:	0d 10       	rrc	r13		;
    43ac:	0c 10       	rrc	r12		;

000043ae <__mspabi_srll_7>:
    43ae:	12 c3       	clrc			
    43b0:	0d 10       	rrc	r13		;
    43b2:	0c 10       	rrc	r12		;

000043b4 <__mspabi_srll_6>:
    43b4:	12 c3       	clrc			
    43b6:	0d 10       	rrc	r13		;
    43b8:	0c 10       	rrc	r12		;

000043ba <__mspabi_srll_5>:
    43ba:	12 c3       	clrc			
    43bc:	0d 10       	rrc	r13		;
    43be:	0c 10       	rrc	r12		;

000043c0 <__mspabi_srll_4>:
    43c0:	12 c3       	clrc			
    43c2:	0d 10       	rrc	r13		;
    43c4:	0c 10       	rrc	r12		;

000043c6 <__mspabi_srll_3>:
    43c6:	12 c3       	clrc			
    43c8:	0d 10       	rrc	r13		;
    43ca:	0c 10       	rrc	r12		;

000043cc <__mspabi_srll_2>:
    43cc:	12 c3       	clrc			
    43ce:	0d 10       	rrc	r13		;
    43d0:	0c 10       	rrc	r12		;

000043d2 <__mspabi_srll_1>:
    43d2:	12 c3       	clrc			
    43d4:	0d 10       	rrc	r13		;
    43d6:	0c 10       	rrc	r12		;
    43d8:	30 41       	ret			

