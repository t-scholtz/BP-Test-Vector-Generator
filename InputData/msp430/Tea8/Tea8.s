
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/Tea8/Tea8.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 38 40 	call	#16440		;#0x4038
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <getchar_uart>:
    4024:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4028:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    402c:	30 41       	ret			

0000402e <putchar_uart>:
    402e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4032:	82 4d 08 00 	mov	r13,	&0x0008	;
    4036:	30 41       	ret			

00004038 <main>:
    4038:	b0 12 b2 42 	call	#17074		;#0x42b2
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <code>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	31 80 20 00 	sub	#32,	r1	;#0x0020
    404e:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    4052:	a1 4c 00 00 	mov	@r12,	0(r1)	;
    4056:	91 4c 02 00 	mov	2(r12),	2(r1)	;
    405a:	02 00 
    405c:	91 4c 04 00 	mov	4(r12),	4(r1)	;
    4060:	04 00 
    4062:	91 4c 06 00 	mov	6(r12),	6(r1)	;
    4066:	06 00 
    4068:	a1 4d 10 00 	mov	@r13,	16(r1)	; 0x0010
    406c:	91 4d 02 00 	mov	2(r13),	22(r1)	; 0x0016
    4070:	16 00 
    4072:	15 4d 04 00 	mov	4(r13),	r5	;
    4076:	91 4d 06 00 	mov	6(r13),	24(r1)	; 0x0018
    407a:	18 00 
    407c:	91 4d 08 00 	mov	8(r13),	18(r1)	; 0x0012
    4080:	12 00 
    4082:	91 4d 0a 00 	mov	10(r13),26(r1)	;0x0000a, 0x001a
    4086:	1a 00 
    4088:	91 4d 0c 00 	mov	12(r13),20(r1)	;0x0000c, 0x0014
    408c:	14 00 
    408e:	91 4d 0e 00 	mov	14(r13),28(r1)	;0x0000e, 0x001c
    4092:	1c 00 
    4094:	46 43       	clr.b	r6		;
    4096:	47 43       	clr.b	r7		;

00004098 <.L3>:
    4098:	36 50 b9 79 	add	#31161,	r6	;#0x79b9
    409c:	37 60 37 9e 	addc	#-25033,r7	;#0x9e37
    40a0:	1c 41 04 00 	mov	4(r1),	r12	;
    40a4:	1d 41 06 00 	mov	6(r1),	r13	;
    40a8:	b0 12 74 43 	call	#17268		;#0x4374
    40ac:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    40b0:	0a 5c       	add	r12,	r10	;
    40b2:	14 41 16 00 	mov	22(r1),	r4	;0x00016
    40b6:	04 6d       	addc	r13,	r4	;
    40b8:	1c 41 04 00 	mov	4(r1),	r12	;
    40bc:	1d 41 06 00 	mov	6(r1),	r13	;
    40c0:	b0 12 c2 43 	call	#17346		;#0x43c2
    40c4:	0c 55       	add	r5,	r12	;
    40c6:	1d 61 18 00 	addc	24(r1),	r13	;0x00018
    40ca:	0c ea       	xor	r10,	r12	;
    40cc:	04 ed       	xor	r13,	r4	;
    40ce:	0e 46       	mov	r6,	r14	;
    40d0:	1e 51 04 00 	add	4(r1),	r14	;
    40d4:	1d 41 06 00 	mov	6(r1),	r13	;
    40d8:	0d 67       	addc	r7,	r13	;
    40da:	0c ee       	xor	r14,	r12	;
    40dc:	81 4c 08 00 	mov	r12,	8(r1)	;
    40e0:	04 ed       	xor	r13,	r4	;
    40e2:	81 44 0a 00 	mov	r4,	10(r1)	; 0x000a
    40e6:	91 51 08 00 	rla	8(r1)		;
    40ea:	00 00 
    40ec:	91 61 0a 00 	rlc	10(r1)		;#0x0000a
    40f0:	02 00 
    40f2:	2c 41       	mov	@r1,	r12	;
    40f4:	1d 41 02 00 	mov	2(r1),	r13	;
    40f8:	b0 12 74 43 	call	#17268		;#0x4374
    40fc:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    4100:	0a 5c       	add	r12,	r10	;
    4102:	14 41 1a 00 	mov	26(r1),	r4	;0x0001a
    4106:	04 6d       	addc	r13,	r4	;
    4108:	2c 41       	mov	@r1,	r12	;
    410a:	1d 41 02 00 	mov	2(r1),	r13	;
    410e:	b0 12 c2 43 	call	#17346		;#0x43c2
    4112:	1c 51 14 00 	add	20(r1),	r12	;0x00014
    4116:	1d 61 1c 00 	addc	28(r1),	r13	;0x0001c
    411a:	0c ea       	xor	r10,	r12	;
    411c:	04 ed       	xor	r13,	r4	;
    411e:	0e 46       	mov	r6,	r14	;
    4120:	2e 51       	add	@r1,	r14	;
    4122:	1d 41 02 00 	mov	2(r1),	r13	;
    4126:	0d 67       	addc	r7,	r13	;
    4128:	0c ee       	xor	r14,	r12	;
    412a:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    412e:	04 ed       	xor	r13,	r4	;
    4130:	81 44 0e 00 	mov	r4,	14(r1)	; 0x000e
    4134:	91 51 0c 00 	rla	12(r1)		;#0x0000c
    4138:	04 00 
    413a:	91 61 0e 00 	rlc	14(r1)		;#0x0000e
    413e:	06 00 
    4140:	36 90 20 37 	cmp	#14112,	r6	;#0x3720
    4144:	a9 23       	jnz	$-172    	;abs 0x4098
    4146:	37 90 ef c6 	cmp	#-14609,r7	;#0xc6ef
    414a:	a6 23       	jnz	$-178    	;abs 0x4098
    414c:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4150:	ac 41 00 00 	mov	@r1,	0(r12)	;
    4154:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    4158:	02 00 
    415a:	9c 41 04 00 	mov	4(r1),	4(r12)	;
    415e:	04 00 
    4160:	9c 41 06 00 	mov	6(r1),	6(r12)	;
    4164:	06 00 
    4166:	31 50 20 00 	add	#32,	r1	;#0x0020
    416a:	34 41       	pop	r4		;
    416c:	35 41       	pop	r5		;
    416e:	36 41       	pop	r6		;
    4170:	37 41       	pop	r7		;
    4172:	3a 41       	pop	r10		;
    4174:	30 41       	ret			

00004176 <decode>:
    4176:	0a 12       	push	r10		;
    4178:	07 12       	push	r7		;
    417a:	06 12       	push	r6		;
    417c:	05 12       	push	r5		;
    417e:	04 12       	push	r4		;
    4180:	31 80 22 00 	sub	#34,	r1	;#0x0022
    4184:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    4188:	a1 4c 04 00 	mov	@r12,	4(r1)	;
    418c:	91 4c 02 00 	mov	2(r12),	6(r1)	;
    4190:	06 00 
    4192:	91 4c 04 00 	mov	4(r12),	0(r1)	;
    4196:	00 00 
    4198:	91 4c 06 00 	mov	6(r12),	2(r1)	;
    419c:	02 00 
    419e:	91 4d 08 00 	mov	8(r13),	16(r1)	; 0x0010
    41a2:	10 00 
    41a4:	91 4d 0a 00 	mov	10(r13),24(r1)	;0x0000a, 0x0018
    41a8:	18 00 
    41aa:	91 4d 0c 00 	mov	12(r13),18(r1)	;0x0000c, 0x0012
    41ae:	12 00 
    41b0:	91 4d 0e 00 	mov	14(r13),26(r1)	;0x0000e, 0x001a
    41b4:	1a 00 
    41b6:	a1 4d 14 00 	mov	@r13,	20(r1)	; 0x0014
    41ba:	91 4d 02 00 	mov	2(r13),	28(r1)	; 0x001c
    41be:	1c 00 
    41c0:	15 4d 04 00 	mov	4(r13),	r5	;
    41c4:	91 4d 06 00 	mov	6(r13),	30(r1)	; 0x001e
    41c8:	1e 00 
    41ca:	36 40 20 37 	mov	#14112,	r6	;#0x3720
    41ce:	37 40 ef c6 	mov	#-14609,r7	;#0xc6ef
    41d2:	81 45 16 00 	mov	r5,	22(r1)	; 0x0016

000041d6 <.L5>:
    41d6:	1c 41 04 00 	mov	4(r1),	r12	;
    41da:	1d 41 06 00 	mov	6(r1),	r13	;
    41de:	b0 12 74 43 	call	#17268		;#0x4374
    41e2:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    41e6:	0a 5c       	add	r12,	r10	;
    41e8:	1d 61 18 00 	addc	24(r1),	r13	;0x00018
    41ec:	81 4d 08 00 	mov	r13,	8(r1)	;
    41f0:	1c 41 04 00 	mov	4(r1),	r12	;
    41f4:	1d 41 06 00 	mov	6(r1),	r13	;
    41f8:	b0 12 c2 43 	call	#17346		;#0x43c2
    41fc:	1c 51 12 00 	add	18(r1),	r12	;0x00012
    4200:	1d 61 1a 00 	addc	26(r1),	r13	;0x0001a
    4204:	0c ea       	xor	r10,	r12	;
    4206:	1d e1 08 00 	xor	8(r1),	r13	;
    420a:	1f 41 04 00 	mov	4(r1),	r15	;
    420e:	0f 56       	add	r6,	r15	;
    4210:	1e 41 06 00 	mov	6(r1),	r14	;
    4214:	0e 67       	addc	r7,	r14	;
    4216:	04 4c       	mov	r12,	r4	;
    4218:	04 ef       	xor	r15,	r4	;
    421a:	05 4d       	mov	r13,	r5	;
    421c:	05 ee       	xor	r14,	r5	;
    421e:	81 84 00 00 	sub	r4,	0(r1)	;
    4222:	81 75 02 00 	subc	r5,	2(r1)	;
    4226:	2c 41       	mov	@r1,	r12	;
    4228:	1d 41 02 00 	mov	2(r1),	r13	;
    422c:	b0 12 74 43 	call	#17268		;#0x4374
    4230:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    4234:	0a 5c       	add	r12,	r10	;
    4236:	1d 61 1c 00 	addc	28(r1),	r13	;0x0001c
    423a:	81 4d 08 00 	mov	r13,	8(r1)	;
    423e:	2c 41       	mov	@r1,	r12	;
    4240:	1d 41 02 00 	mov	2(r1),	r13	;
    4244:	b0 12 c2 43 	call	#17346		;#0x43c2
    4248:	1c 51 16 00 	add	22(r1),	r12	;0x00016
    424c:	1d 61 1e 00 	addc	30(r1),	r13	;0x0001e
    4250:	0c ea       	xor	r10,	r12	;
    4252:	1d e1 08 00 	xor	8(r1),	r13	;
    4256:	2f 41       	mov	@r1,	r15	;
    4258:	0f 56       	add	r6,	r15	;
    425a:	1e 41 02 00 	mov	2(r1),	r14	;
    425e:	0e 67       	addc	r7,	r14	;
    4260:	0c ef       	xor	r15,	r12	;
    4262:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    4266:	0d ee       	xor	r14,	r13	;
    4268:	81 4d 0e 00 	mov	r13,	14(r1)	; 0x000e
    426c:	91 81 0c 00 	sub	12(r1),	4(r1)	;0x0000c
    4270:	04 00 
    4272:	91 71 0e 00 	subc	14(r1),	6(r1)	;0x0000e
    4276:	06 00 
    4278:	36 50 47 86 	add	#-31161,r6	;#0x8647
    427c:	37 60 c8 61 	addc	#25032,	r7	;#0x61c8
    4280:	0c 46       	mov	r6,	r12	;
    4282:	0c d7       	bis	r7,	r12	;
    4284:	0c 93       	cmp	#0,	r12	;r3 As==00
    4286:	a7 23       	jnz	$-176    	;abs 0x41d6
    4288:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    428c:	9c 41 04 00 	mov	4(r1),	0(r12)	;
    4290:	00 00 
    4292:	9c 41 06 00 	mov	6(r1),	2(r12)	;
    4296:	02 00 
    4298:	ac 41 04 00 	mov	@r1,	4(r12)	;
    429c:	9c 41 02 00 	mov	2(r1),	6(r12)	;
    42a0:	06 00 
    42a2:	31 50 22 00 	add	#34,	r1	;#0x0022
    42a6:	34 41       	pop	r4		;
    42a8:	35 41       	pop	r5		;
    42aa:	36 41       	pop	r6		;
    42ac:	37 41       	pop	r7		;
    42ae:	3a 41       	pop	r10		;
    42b0:	30 41       	ret			

000042b2 <benchmark_main>:
    42b2:	0a 12       	push	r10		;
    42b4:	07 12       	push	r7		;
    42b6:	31 80 18 00 	sub	#24,	r1	;#0x0018
    42ba:	b1 40 7b 00 	mov	#123,	8(r1)	;#0x007b
    42be:	08 00 
    42c0:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    42c4:	b1 40 c8 01 	mov	#456,	12(r1)	;#0x01c8, 0x000c
    42c8:	0c 00 
    42ca:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    42ce:	b1 40 15 03 	mov	#789,	16(r1)	;#0x0315, 0x0010
    42d2:	10 00 
    42d4:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    42d8:	b1 40 f3 03 	mov	#1011,	20(r1)	;#0x03f3, 0x0014
    42dc:	14 00 
    42de:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    42e2:	67 43       	mov.b	#2,	r7	;r3 As==10

000042e4 <.L8>:
    42e4:	3a 40 24 40 	mov	#16420,	r10	;#0x4024
    42e8:	8a 12       	call	r10		;
    42ea:	81 4c 00 00 	mov	r12,	0(r1)	;
    42ee:	81 4d 02 00 	mov	r13,	2(r1)	;
    42f2:	8a 12       	call	r10		;
    42f4:	81 4c 04 00 	mov	r12,	4(r1)	;
    42f8:	81 4d 06 00 	mov	r13,	6(r1)	;
    42fc:	0d 41       	mov	r1,	r13	;
    42fe:	3d 52       	add	#8,	r13	;r2 As==11
    4300:	0c 41       	mov	r1,	r12	;
    4302:	b0 12 40 40 	call	#16448		;#0x4040
    4306:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    430a:	2c 41       	mov	@r1,	r12	;
    430c:	1d 41 02 00 	mov	2(r1),	r13	;
    4310:	8a 12       	call	r10		;
    4312:	1c 41 04 00 	mov	4(r1),	r12	;
    4316:	1d 41 06 00 	mov	6(r1),	r13	;
    431a:	8a 12       	call	r10		;
    431c:	0d 41       	mov	r1,	r13	;
    431e:	3d 52       	add	#8,	r13	;r2 As==11
    4320:	0c 41       	mov	r1,	r12	;
    4322:	b0 12 76 41 	call	#16758		;#0x4176
    4326:	2c 41       	mov	@r1,	r12	;
    4328:	1d 41 02 00 	mov	2(r1),	r13	;
    432c:	8a 12       	call	r10		;
    432e:	1c 41 04 00 	mov	4(r1),	r12	;
    4332:	1d 41 06 00 	mov	6(r1),	r13	;
    4336:	8a 12       	call	r10		;
    4338:	37 53       	add	#-1,	r7	;r3 As==11
    433a:	07 93       	cmp	#0,	r7	;r3 As==00
    433c:	d3 23       	jnz	$-88     	;abs 0x42e4
    433e:	31 50 18 00 	add	#24,	r1	;#0x0018
    4342:	37 41       	pop	r7		;
    4344:	3a 41       	pop	r10		;
    4346:	30 41       	ret			

00004348 <__mspabi_slll_15>:
    4348:	0c 5c       	rla	r12		;
    434a:	0d 6d       	rlc	r13		;

0000434c <__mspabi_slll_14>:
    434c:	0c 5c       	rla	r12		;
    434e:	0d 6d       	rlc	r13		;

00004350 <__mspabi_slll_13>:
    4350:	0c 5c       	rla	r12		;
    4352:	0d 6d       	rlc	r13		;

00004354 <__mspabi_slll_12>:
    4354:	0c 5c       	rla	r12		;
    4356:	0d 6d       	rlc	r13		;

00004358 <__mspabi_slll_11>:
    4358:	0c 5c       	rla	r12		;
    435a:	0d 6d       	rlc	r13		;

0000435c <__mspabi_slll_10>:
    435c:	0c 5c       	rla	r12		;
    435e:	0d 6d       	rlc	r13		;

00004360 <__mspabi_slll_9>:
    4360:	0c 5c       	rla	r12		;
    4362:	0d 6d       	rlc	r13		;

00004364 <__mspabi_slll_8>:
    4364:	0c 5c       	rla	r12		;
    4366:	0d 6d       	rlc	r13		;

00004368 <__mspabi_slll_7>:
    4368:	0c 5c       	rla	r12		;
    436a:	0d 6d       	rlc	r13		;

0000436c <__mspabi_slll_6>:
    436c:	0c 5c       	rla	r12		;
    436e:	0d 6d       	rlc	r13		;

00004370 <__mspabi_slll_5>:
    4370:	0c 5c       	rla	r12		;
    4372:	0d 6d       	rlc	r13		;

00004374 <__mspabi_slll_4>:
    4374:	0c 5c       	rla	r12		;
    4376:	0d 6d       	rlc	r13		;

00004378 <__mspabi_slll_3>:
    4378:	0c 5c       	rla	r12		;
    437a:	0d 6d       	rlc	r13		;

0000437c <__mspabi_slll_2>:
    437c:	0c 5c       	rla	r12		;
    437e:	0d 6d       	rlc	r13		;

00004380 <__mspabi_slll_1>:
    4380:	0c 5c       	rla	r12		;
    4382:	0d 6d       	rlc	r13		;
    4384:	30 41       	ret			

00004386 <__mspabi_srll_15>:
    4386:	12 c3       	clrc			
    4388:	0d 10       	rrc	r13		;
    438a:	0c 10       	rrc	r12		;

0000438c <__mspabi_srll_14>:
    438c:	12 c3       	clrc			
    438e:	0d 10       	rrc	r13		;
    4390:	0c 10       	rrc	r12		;

00004392 <__mspabi_srll_13>:
    4392:	12 c3       	clrc			
    4394:	0d 10       	rrc	r13		;
    4396:	0c 10       	rrc	r12		;

00004398 <__mspabi_srll_12>:
    4398:	12 c3       	clrc			
    439a:	0d 10       	rrc	r13		;
    439c:	0c 10       	rrc	r12		;

0000439e <__mspabi_srll_11>:
    439e:	12 c3       	clrc			
    43a0:	0d 10       	rrc	r13		;
    43a2:	0c 10       	rrc	r12		;

000043a4 <__mspabi_srll_10>:
    43a4:	12 c3       	clrc			
    43a6:	0d 10       	rrc	r13		;
    43a8:	0c 10       	rrc	r12		;

000043aa <__mspabi_srll_9>:
    43aa:	12 c3       	clrc			
    43ac:	0d 10       	rrc	r13		;
    43ae:	0c 10       	rrc	r12		;

000043b0 <__mspabi_srll_8>:
    43b0:	12 c3       	clrc			
    43b2:	0d 10       	rrc	r13		;
    43b4:	0c 10       	rrc	r12		;

000043b6 <__mspabi_srll_7>:
    43b6:	12 c3       	clrc			
    43b8:	0d 10       	rrc	r13		;
    43ba:	0c 10       	rrc	r12		;

000043bc <__mspabi_srll_6>:
    43bc:	12 c3       	clrc			
    43be:	0d 10       	rrc	r13		;
    43c0:	0c 10       	rrc	r12		;

000043c2 <__mspabi_srll_5>:
    43c2:	12 c3       	clrc			
    43c4:	0d 10       	rrc	r13		;
    43c6:	0c 10       	rrc	r12		;

000043c8 <__mspabi_srll_4>:
    43c8:	12 c3       	clrc			
    43ca:	0d 10       	rrc	r13		;
    43cc:	0c 10       	rrc	r12		;

000043ce <__mspabi_srll_3>:
    43ce:	12 c3       	clrc			
    43d0:	0d 10       	rrc	r13		;
    43d2:	0c 10       	rrc	r12		;

000043d4 <__mspabi_srll_2>:
    43d4:	12 c3       	clrc			
    43d6:	0d 10       	rrc	r13		;
    43d8:	0c 10       	rrc	r12		;

000043da <__mspabi_srll_1>:
    43da:	12 c3       	clrc			
    43dc:	0d 10       	rrc	r13		;
    43de:	0c 10       	rrc	r12		;
    43e0:	30 41       	ret			
