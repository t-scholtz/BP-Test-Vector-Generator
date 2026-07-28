Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 a8 43 	call	#17320		;#0x43a8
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
    402a:	31 80 1c 00 	sub	#28,	r1	;#0x001c
    402e:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    4032:	2e 4c       	mov	@r12,	r14	;
    4034:	1f 4c 02 00 	mov	2(r12),	r15	;
    4038:	16 4c 04 00 	mov	4(r12),	r6	;
    403c:	17 4c 06 00 	mov	6(r12),	r7	;
    4040:	a1 4d 0c 00 	mov	@r13,	12(r1)	; 0x000c
    4044:	91 4d 02 00 	mov	2(r13),	18(r1)	; 0x0012
    4048:	12 00 
    404a:	91 4d 04 00 	mov	4(r13),	14(r1)	; 0x000e
    404e:	0e 00 
    4050:	91 4d 06 00 	mov	6(r13),	20(r1)	; 0x0014
    4054:	14 00 
    4056:	91 4d 08 00 	mov	8(r13),	16(r1)	; 0x0010
    405a:	10 00 
    405c:	91 4d 0a 00 	mov	10(r13),22(r1)	;0x0000a, 0x0016
    4060:	16 00 
    4062:	18 4d 0c 00 	mov	12(r13),r8	;0x0000c
    4066:	91 4d 0e 00 	mov	14(r13),24(r1)	;0x0000e, 0x0018
    406a:	18 00 
    406c:	4a 43       	clr.b	r10		;
    406e:	4b 43       	clr.b	r11		;

00004070 <.L3>:
    4070:	3a 50 b9 79 	add	#31161,	r10	;#0x79b9
    4074:	3b 60 37 9e 	addc	#-25033,r11	;#0x9e37
    4078:	0c 46       	mov	r6,	r12	;
    407a:	0d 47       	mov	r7,	r13	;
    407c:	0c 5c       	rla	r12		;
    407e:	0d 6d       	rlc	r13		;
    4080:	0c 5c       	rla	r12		;
    4082:	0d 6d       	rlc	r13		;
    4084:	0c 5c       	rla	r12		;
    4086:	0d 6d       	rlc	r13		;
    4088:	0c 5c       	rla	r12		;
    408a:	0d 6d       	rlc	r13		;
    408c:	15 41 0c 00 	mov	12(r1),	r5	;0x0000c
    4090:	05 5c       	add	r12,	r5	;
    4092:	81 45 00 00 	mov	r5,	0(r1)	;
    4096:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    409a:	05 6d       	addc	r13,	r5	;
    409c:	81 45 04 00 	mov	r5,	4(r1)	;
    40a0:	0c 46       	mov	r6,	r12	;
    40a2:	0d 47       	mov	r7,	r13	;
    40a4:	12 c3       	clrc			
    40a6:	0d 10       	rrc	r13		;
    40a8:	0c 10       	rrc	r12		;
    40aa:	12 c3       	clrc			
    40ac:	0d 10       	rrc	r13		;
    40ae:	0c 10       	rrc	r12		;
    40b0:	12 c3       	clrc			
    40b2:	0d 10       	rrc	r13		;
    40b4:	0c 10       	rrc	r12		;
    40b6:	12 c3       	clrc			
    40b8:	0d 10       	rrc	r13		;
    40ba:	0c 10       	rrc	r12		;
    40bc:	12 c3       	clrc			
    40be:	0d 10       	rrc	r13		;
    40c0:	0c 10       	rrc	r12		;
    40c2:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    40c6:	05 5c       	add	r12,	r5	;
    40c8:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    40cc:	0c 6d       	addc	r13,	r12	;
    40ce:	2d 41       	mov	@r1,	r13	;
    40d0:	0d e5       	xor	r5,	r13	;
    40d2:	1c e1 04 00 	xor	4(r1),	r12	;
    40d6:	05 4a       	mov	r10,	r5	;
    40d8:	05 56       	add	r6,	r5	;
    40da:	81 45 00 00 	mov	r5,	0(r1)	;
    40de:	05 4b       	mov	r11,	r5	;
    40e0:	05 67       	addc	r7,	r5	;
    40e2:	2d e1       	xor	@r1,	r13	;
    40e4:	81 4d 08 00 	mov	r13,	8(r1)	;
    40e8:	0c e5       	xor	r5,	r12	;
    40ea:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    40ee:	1e 51 08 00 	add	8(r1),	r14	;
    40f2:	1f 61 0a 00 	addc	10(r1),	r15	;0x0000a
    40f6:	0c 4e       	mov	r14,	r12	;
    40f8:	0d 4f       	mov	r15,	r13	;
    40fa:	0c 5c       	rla	r12		;
    40fc:	0d 6d       	rlc	r13		;
    40fe:	0c 5c       	rla	r12		;
    4100:	0d 6d       	rlc	r13		;
    4102:	0c 5c       	rla	r12		;
    4104:	0d 6d       	rlc	r13		;
    4106:	0c 5c       	rla	r12		;
    4108:	0d 6d       	rlc	r13		;
    410a:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    410e:	05 5c       	add	r12,	r5	;
    4110:	81 45 00 00 	mov	r5,	0(r1)	;
    4114:	15 41 16 00 	mov	22(r1),	r5	;0x00016
    4118:	05 6d       	addc	r13,	r5	;
    411a:	81 45 04 00 	mov	r5,	4(r1)	;
    411e:	0c 4e       	mov	r14,	r12	;
    4120:	0d 4f       	mov	r15,	r13	;
    4122:	12 c3       	clrc			
    4124:	0d 10       	rrc	r13		;
    4126:	0c 10       	rrc	r12		;
    4128:	12 c3       	clrc			
    412a:	0d 10       	rrc	r13		;
    412c:	0c 10       	rrc	r12		;
    412e:	12 c3       	clrc			
    4130:	0d 10       	rrc	r13		;
    4132:	0c 10       	rrc	r12		;
    4134:	12 c3       	clrc			
    4136:	0d 10       	rrc	r13		;
    4138:	0c 10       	rrc	r12		;
    413a:	12 c3       	clrc			
    413c:	0d 10       	rrc	r13		;
    413e:	0c 10       	rrc	r12		;
    4140:	05 4c       	mov	r12,	r5	;
    4142:	05 58       	add	r8,	r5	;
    4144:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4148:	0c 6d       	addc	r13,	r12	;
    414a:	2d 41       	mov	@r1,	r13	;
    414c:	0d e5       	xor	r5,	r13	;
    414e:	1c e1 04 00 	xor	4(r1),	r12	;
    4152:	05 4a       	mov	r10,	r5	;
    4154:	05 5e       	add	r14,	r5	;
    4156:	81 45 00 00 	mov	r5,	0(r1)	;
    415a:	05 4b       	mov	r11,	r5	;
    415c:	05 6f       	addc	r15,	r5	;
    415e:	81 45 04 00 	mov	r5,	4(r1)	;
    4162:	24 41       	mov	@r1,	r4	;
    4164:	04 ed       	xor	r13,	r4	;
    4166:	05 ec       	xor	r12,	r5	;
    4168:	06 54       	add	r4,	r6	;
    416a:	07 65       	addc	r5,	r7	;
    416c:	3a 90 20 37 	cmp	#14112,	r10	;#0x3720
    4170:	7f 23       	jnz	$-256    	;abs 0x4070
    4172:	3b 90 ef c6 	cmp	#-14609,r11	;#0xc6ef
    4176:	7c 23       	jnz	$-262    	;abs 0x4070
    4178:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    417c:	8c 4e 00 00 	mov	r14,	0(r12)	;
    4180:	8c 4f 02 00 	mov	r15,	2(r12)	;
    4184:	8c 46 04 00 	mov	r6,	4(r12)	;
    4188:	8c 47 06 00 	mov	r7,	6(r12)	;
    418c:	31 50 1c 00 	add	#28,	r1	;#0x001c
    4190:	34 41       	pop	r4		;
    4192:	35 41       	pop	r5		;
    4194:	36 41       	pop	r6		;
    4196:	37 41       	pop	r7		;
    4198:	38 41       	pop	r8		;
    419a:	3a 41       	pop	r10		;
    419c:	30 41       	ret			

0000419e <decode>:
    419e:	0a 12       	push	r10		;
    41a0:	08 12       	push	r8		;
    41a2:	07 12       	push	r7		;
    41a4:	06 12       	push	r6		;
    41a6:	05 12       	push	r5		;
    41a8:	04 12       	push	r4		;
    41aa:	31 80 18 00 	sub	#24,	r1	;#0x0018
    41ae:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    41b2:	2a 4c       	mov	@r12,	r10	;
    41b4:	1b 4c 02 00 	mov	2(r12),	r11	;
    41b8:	16 4c 04 00 	mov	4(r12),	r6	;
    41bc:	17 4c 06 00 	mov	6(r12),	r7	;
    41c0:	91 4d 08 00 	mov	8(r13),	6(r1)	;
    41c4:	06 00 
    41c6:	91 4d 0a 00 	mov	10(r13),14(r1)	;0x0000a, 0x000e
    41ca:	0e 00 
    41cc:	18 4d 0c 00 	mov	12(r13),r8	;0x0000c
    41d0:	91 4d 0e 00 	mov	14(r13),16(r1)	;0x0000e, 0x0010
    41d4:	10 00 
    41d6:	a1 4d 08 00 	mov	@r13,	8(r1)	;
    41da:	91 4d 02 00 	mov	2(r13),	18(r1)	; 0x0012
    41de:	12 00 
    41e0:	91 4d 04 00 	mov	4(r13),	10(r1)	; 0x000a
    41e4:	0a 00 
    41e6:	91 4d 06 00 	mov	6(r13),	20(r1)	; 0x0014
    41ea:	14 00 
    41ec:	3c 40 20 37 	mov	#14112,	r12	;#0x3720
    41f0:	3d 40 ef c6 	mov	#-14609,r13	;#0xc6ef
    41f4:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c

000041f8 <.L6>:
    41f8:	0e 4a       	mov	r10,	r14	;
    41fa:	0f 4b       	mov	r11,	r15	;
    41fc:	0e 5e       	rla	r14		;
    41fe:	0f 6f       	rlc	r15		;
    4200:	0e 5e       	rla	r14		;
    4202:	0f 6f       	rlc	r15		;
    4204:	0e 5e       	rla	r14		;
    4206:	0f 6f       	rlc	r15		;
    4208:	0e 5e       	rla	r14		;
    420a:	0f 6f       	rlc	r15		;
    420c:	18 41 06 00 	mov	6(r1),	r8	;
    4210:	08 5e       	add	r14,	r8	;
    4212:	81 48 00 00 	mov	r8,	0(r1)	;
    4216:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    421a:	08 6f       	addc	r15,	r8	;
    421c:	0e 4a       	mov	r10,	r14	;
    421e:	0f 4b       	mov	r11,	r15	;
    4220:	12 c3       	clrc			
    4222:	0f 10       	rrc	r15		;
    4224:	0e 10       	rrc	r14		;
    4226:	12 c3       	clrc			
    4228:	0f 10       	rrc	r15		;
    422a:	0e 10       	rrc	r14		;
    422c:	12 c3       	clrc			
    422e:	0f 10       	rrc	r15		;
    4230:	0e 10       	rrc	r14		;
    4232:	12 c3       	clrc			
    4234:	0f 10       	rrc	r15		;
    4236:	0e 10       	rrc	r14		;
    4238:	12 c3       	clrc			
    423a:	0f 10       	rrc	r15		;
    423c:	0e 10       	rrc	r14		;
    423e:	1e 51 0c 00 	add	12(r1),	r14	;0x0000c
    4242:	1f 61 10 00 	addc	16(r1),	r15	;0x00010
    4246:	2e e1       	xor	@r1,	r14	;
    4248:	08 ef       	xor	r15,	r8	;
    424a:	81 48 00 00 	mov	r8,	0(r1)	;
    424e:	08 4a       	mov	r10,	r8	;
    4250:	08 5c       	add	r12,	r8	;
    4252:	0f 4b       	mov	r11,	r15	;
    4254:	0f 6d       	addc	r13,	r15	;
    4256:	04 4e       	mov	r14,	r4	;
    4258:	04 e8       	xor	r8,	r4	;
    425a:	25 41       	mov	@r1,	r5	;
    425c:	05 ef       	xor	r15,	r5	;
    425e:	06 84       	sub	r4,	r6	;
    4260:	07 75       	subc	r5,	r7	;
    4262:	0e 46       	mov	r6,	r14	;
    4264:	0f 47       	mov	r7,	r15	;
    4266:	0e 5e       	rla	r14		;
    4268:	0f 6f       	rlc	r15		;
    426a:	0e 5e       	rla	r14		;
    426c:	0f 6f       	rlc	r15		;
    426e:	0e 5e       	rla	r14		;
    4270:	0f 6f       	rlc	r15		;
    4272:	0e 5e       	rla	r14		;
    4274:	0f 6f       	rlc	r15		;
    4276:	18 41 08 00 	mov	8(r1),	r8	;
    427a:	08 5e       	add	r14,	r8	;
    427c:	81 48 00 00 	mov	r8,	0(r1)	;
    4280:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    4284:	08 6f       	addc	r15,	r8	;
    4286:	0e 46       	mov	r6,	r14	;
    4288:	0f 47       	mov	r7,	r15	;
    428a:	12 c3       	clrc			
    428c:	0f 10       	rrc	r15		;
    428e:	0e 10       	rrc	r14		;
    4290:	12 c3       	clrc			
    4292:	0f 10       	rrc	r15		;
    4294:	0e 10       	rrc	r14		;
    4296:	12 c3       	clrc			
    4298:	0f 10       	rrc	r15		;
    429a:	0e 10       	rrc	r14		;
    429c:	12 c3       	clrc			
    429e:	0f 10       	rrc	r15		;
    42a0:	0e 10       	rrc	r14		;
    42a2:	12 c3       	clrc			
    42a4:	0f 10       	rrc	r15		;
    42a6:	0e 10       	rrc	r14		;
    42a8:	1e 51 0a 00 	add	10(r1),	r14	;0x0000a
    42ac:	1f 61 14 00 	addc	20(r1),	r15	;0x00014
    42b0:	2e e1       	xor	@r1,	r14	;
    42b2:	08 ef       	xor	r15,	r8	;
    42b4:	81 48 00 00 	mov	r8,	0(r1)	;
    42b8:	08 46       	mov	r6,	r8	;
    42ba:	08 5c       	add	r12,	r8	;
    42bc:	0f 47       	mov	r7,	r15	;
    42be:	0f 6d       	addc	r13,	r15	;
    42c0:	0e e8       	xor	r8,	r14	;
    42c2:	81 4e 02 00 	mov	r14,	2(r1)	;
    42c6:	2f e1       	xor	@r1,	r15	;
    42c8:	81 4f 04 00 	mov	r15,	4(r1)	;
    42cc:	1a 81 02 00 	sub	2(r1),	r10	;
    42d0:	1b 71 04 00 	subc	4(r1),	r11	;
    42d4:	3c 50 47 86 	add	#-31161,r12	;#0x8647
    42d8:	3d 60 c8 61 	addc	#25032,	r13	;#0x61c8
    42dc:	0e 4c       	mov	r12,	r14	;
    42de:	0e dd       	bis	r13,	r14	;
    42e0:	0e 93       	cmp	#0,	r14	;r3 As==00
    42e2:	8a 23       	jnz	$-234    	;abs 0x41f8
    42e4:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    42e8:	8c 4a 00 00 	mov	r10,	0(r12)	;
    42ec:	8c 4b 02 00 	mov	r11,	2(r12)	;
    42f0:	8c 46 04 00 	mov	r6,	4(r12)	;
    42f4:	8c 47 06 00 	mov	r7,	6(r12)	;
    42f8:	31 50 18 00 	add	#24,	r1	;#0x0018
    42fc:	34 41       	pop	r4		;
    42fe:	35 41       	pop	r5		;
    4300:	36 41       	pop	r6		;
    4302:	37 41       	pop	r7		;
    4304:	38 41       	pop	r8		;
    4306:	3a 41       	pop	r10		;
    4308:	30 41       	ret			

0000430a <benchmark_main>:
    430a:	0a 12       	push	r10		;
    430c:	08 12       	push	r8		;
    430e:	31 80 18 00 	sub	#24,	r1	;#0x0018
    4312:	b1 40 7b 00 	mov	#123,	8(r1)	;#0x007b
    4316:	08 00 
    4318:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    431c:	b1 40 c8 01 	mov	#456,	12(r1)	;#0x01c8, 0x000c
    4320:	0c 00 
    4322:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    4326:	b1 40 15 03 	mov	#789,	16(r1)	;#0x0315, 0x0010
    432a:	10 00 
    432c:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    4330:	b1 40 f3 03 	mov	#1011,	20(r1)	;#0x03f3, 0x0014
    4334:	14 00 
    4336:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    433a:	6a 43       	mov.b	#2,	r10	;r3 As==10
    433c:	58 43       	mov.b	#1,	r8	;r3 As==01

0000433e <.L9>:
    433e:	b0 12 b0 43 	call	#17328		;#0x43b0
    4342:	81 4c 00 00 	mov	r12,	0(r1)	;
    4346:	81 4d 02 00 	mov	r13,	2(r1)	;
    434a:	b0 12 b0 43 	call	#17328		;#0x43b0
    434e:	81 4c 04 00 	mov	r12,	4(r1)	;
    4352:	81 4d 06 00 	mov	r13,	6(r1)	;
    4356:	0d 41       	mov	r1,	r13	;
    4358:	3d 52       	add	#8,	r13	;r2 As==11
    435a:	0c 41       	mov	r1,	r12	;
    435c:	b0 12 1e 40 	call	#16414		;#0x401e
    4360:	2c 41       	mov	@r1,	r12	;
    4362:	1d 41 02 00 	mov	2(r1),	r13	;
    4366:	b0 12 ba 43 	call	#17338		;#0x43ba
    436a:	1c 41 04 00 	mov	4(r1),	r12	;
    436e:	1d 41 06 00 	mov	6(r1),	r13	;
    4372:	b0 12 ba 43 	call	#17338		;#0x43ba
    4376:	0d 41       	mov	r1,	r13	;
    4378:	3d 52       	add	#8,	r13	;r2 As==11
    437a:	0c 41       	mov	r1,	r12	;
    437c:	b0 12 9e 41 	call	#16798		;#0x419e
    4380:	2c 41       	mov	@r1,	r12	;
    4382:	1d 41 02 00 	mov	2(r1),	r13	;
    4386:	b0 12 ba 43 	call	#17338		;#0x43ba
    438a:	1c 41 04 00 	mov	4(r1),	r12	;
    438e:	1d 41 06 00 	mov	6(r1),	r13	;
    4392:	b0 12 ba 43 	call	#17338		;#0x43ba
    4396:	1a 93       	cmp	#1,	r10	;r3 As==01
    4398:	05 20       	jnz	$+12     	;abs 0x43a4
    439a:	31 50 18 00 	add	#24,	r1	;#0x0018
    439e:	38 41       	pop	r8		;
    43a0:	3a 41       	pop	r10		;
    43a2:	30 41       	ret			

000043a4 <.L10>:
    43a4:	0a 48       	mov	r8,	r10	;
    43a6:	cb 3f       	jmp	$-104    	;abs 0x433e

000043a8 <main>:
    43a8:	b0 12 0a 43 	call	#17162		;#0x430a
    43ac:	4c 43       	clr.b	r12		;
    43ae:	30 41       	ret			

000043b0 <getchar_uart>:
    43b0:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    43b4:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    43b8:	30 41       	ret			

000043ba <putchar_uart>:
    43ba:	82 4c 06 00 	mov	r12,	&0x0006	;
    43be:	82 4d 08 00 	mov	r13,	&0x0008	;
    43c2:	30 41       	ret			

