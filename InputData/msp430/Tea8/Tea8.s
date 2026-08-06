Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 ae 43 	call	#17326		;#0x43ae
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <code>:
    4024:	0a 12       	push	r10		;
    4026:	08 12       	push	r8		;
    4028:	07 12       	push	r7		;
    402a:	06 12       	push	r6		;
    402c:	05 12       	push	r5		;
    402e:	04 12       	push	r4		;
    4030:	31 80 1c 00 	sub	#28,	r1	;#0x001c
    4034:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    4038:	2e 4c       	mov	@r12,	r14	;
    403a:	1f 4c 02 00 	mov	2(r12),	r15	;
    403e:	16 4c 04 00 	mov	4(r12),	r6	;
    4042:	17 4c 06 00 	mov	6(r12),	r7	;
    4046:	a1 4d 0c 00 	mov	@r13,	12(r1)	; 0x000c
    404a:	91 4d 02 00 	mov	2(r13),	18(r1)	; 0x0012
    404e:	12 00 
    4050:	91 4d 04 00 	mov	4(r13),	14(r1)	; 0x000e
    4054:	0e 00 
    4056:	91 4d 06 00 	mov	6(r13),	20(r1)	; 0x0014
    405a:	14 00 
    405c:	91 4d 08 00 	mov	8(r13),	16(r1)	; 0x0010
    4060:	10 00 
    4062:	91 4d 0a 00 	mov	10(r13),22(r1)	;0x0000a, 0x0016
    4066:	16 00 
    4068:	18 4d 0c 00 	mov	12(r13),r8	;0x0000c
    406c:	91 4d 0e 00 	mov	14(r13),24(r1)	;0x0000e, 0x0018
    4070:	18 00 
    4072:	4a 43       	clr.b	r10		;
    4074:	4b 43       	clr.b	r11		;

00004076 <.L3>:
    4076:	3a 50 b9 79 	add	#31161,	r10	;#0x79b9
    407a:	3b 60 37 9e 	addc	#-25033,r11	;#0x9e37
    407e:	0c 46       	mov	r6,	r12	;
    4080:	0d 47       	mov	r7,	r13	;
    4082:	0c 5c       	rla	r12		;
    4084:	0d 6d       	rlc	r13		;
    4086:	0c 5c       	rla	r12		;
    4088:	0d 6d       	rlc	r13		;
    408a:	0c 5c       	rla	r12		;
    408c:	0d 6d       	rlc	r13		;
    408e:	0c 5c       	rla	r12		;
    4090:	0d 6d       	rlc	r13		;
    4092:	15 41 0c 00 	mov	12(r1),	r5	;0x0000c
    4096:	05 5c       	add	r12,	r5	;
    4098:	81 45 00 00 	mov	r5,	0(r1)	;
    409c:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    40a0:	05 6d       	addc	r13,	r5	;
    40a2:	81 45 04 00 	mov	r5,	4(r1)	;
    40a6:	0c 46       	mov	r6,	r12	;
    40a8:	0d 47       	mov	r7,	r13	;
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
    40c2:	12 c3       	clrc			
    40c4:	0d 10       	rrc	r13		;
    40c6:	0c 10       	rrc	r12		;
    40c8:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    40cc:	05 5c       	add	r12,	r5	;
    40ce:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    40d2:	0c 6d       	addc	r13,	r12	;
    40d4:	2d 41       	mov	@r1,	r13	;
    40d6:	0d e5       	xor	r5,	r13	;
    40d8:	1c e1 04 00 	xor	4(r1),	r12	;
    40dc:	05 4a       	mov	r10,	r5	;
    40de:	05 56       	add	r6,	r5	;
    40e0:	81 45 00 00 	mov	r5,	0(r1)	;
    40e4:	05 4b       	mov	r11,	r5	;
    40e6:	05 67       	addc	r7,	r5	;
    40e8:	2d e1       	xor	@r1,	r13	;
    40ea:	81 4d 08 00 	mov	r13,	8(r1)	;
    40ee:	0c e5       	xor	r5,	r12	;
    40f0:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    40f4:	1e 51 08 00 	add	8(r1),	r14	;
    40f8:	1f 61 0a 00 	addc	10(r1),	r15	;0x0000a
    40fc:	0c 4e       	mov	r14,	r12	;
    40fe:	0d 4f       	mov	r15,	r13	;
    4100:	0c 5c       	rla	r12		;
    4102:	0d 6d       	rlc	r13		;
    4104:	0c 5c       	rla	r12		;
    4106:	0d 6d       	rlc	r13		;
    4108:	0c 5c       	rla	r12		;
    410a:	0d 6d       	rlc	r13		;
    410c:	0c 5c       	rla	r12		;
    410e:	0d 6d       	rlc	r13		;
    4110:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4114:	05 5c       	add	r12,	r5	;
    4116:	81 45 00 00 	mov	r5,	0(r1)	;
    411a:	15 41 16 00 	mov	22(r1),	r5	;0x00016
    411e:	05 6d       	addc	r13,	r5	;
    4120:	81 45 04 00 	mov	r5,	4(r1)	;
    4124:	0c 4e       	mov	r14,	r12	;
    4126:	0d 4f       	mov	r15,	r13	;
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
    4140:	12 c3       	clrc			
    4142:	0d 10       	rrc	r13		;
    4144:	0c 10       	rrc	r12		;
    4146:	05 4c       	mov	r12,	r5	;
    4148:	05 58       	add	r8,	r5	;
    414a:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    414e:	0c 6d       	addc	r13,	r12	;
    4150:	2d 41       	mov	@r1,	r13	;
    4152:	0d e5       	xor	r5,	r13	;
    4154:	1c e1 04 00 	xor	4(r1),	r12	;
    4158:	05 4a       	mov	r10,	r5	;
    415a:	05 5e       	add	r14,	r5	;
    415c:	81 45 00 00 	mov	r5,	0(r1)	;
    4160:	05 4b       	mov	r11,	r5	;
    4162:	05 6f       	addc	r15,	r5	;
    4164:	81 45 04 00 	mov	r5,	4(r1)	;
    4168:	24 41       	mov	@r1,	r4	;
    416a:	04 ed       	xor	r13,	r4	;
    416c:	05 ec       	xor	r12,	r5	;
    416e:	06 54       	add	r4,	r6	;
    4170:	07 65       	addc	r5,	r7	;
    4172:	3a 90 20 37 	cmp	#14112,	r10	;#0x3720
    4176:	7f 23       	jnz	$-256    	;abs 0x4076
    4178:	3b 90 ef c6 	cmp	#-14609,r11	;#0xc6ef
    417c:	7c 23       	jnz	$-262    	;abs 0x4076
    417e:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    4182:	8c 4e 00 00 	mov	r14,	0(r12)	;
    4186:	8c 4f 02 00 	mov	r15,	2(r12)	;
    418a:	8c 46 04 00 	mov	r6,	4(r12)	;
    418e:	8c 47 06 00 	mov	r7,	6(r12)	;
    4192:	31 50 1c 00 	add	#28,	r1	;#0x001c
    4196:	34 41       	pop	r4		;
    4198:	35 41       	pop	r5		;
    419a:	36 41       	pop	r6		;
    419c:	37 41       	pop	r7		;
    419e:	38 41       	pop	r8		;
    41a0:	3a 41       	pop	r10		;
    41a2:	30 41       	ret			

000041a4 <decode>:
    41a4:	0a 12       	push	r10		;
    41a6:	08 12       	push	r8		;
    41a8:	07 12       	push	r7		;
    41aa:	06 12       	push	r6		;
    41ac:	05 12       	push	r5		;
    41ae:	04 12       	push	r4		;
    41b0:	31 80 18 00 	sub	#24,	r1	;#0x0018
    41b4:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    41b8:	2a 4c       	mov	@r12,	r10	;
    41ba:	1b 4c 02 00 	mov	2(r12),	r11	;
    41be:	16 4c 04 00 	mov	4(r12),	r6	;
    41c2:	17 4c 06 00 	mov	6(r12),	r7	;
    41c6:	91 4d 08 00 	mov	8(r13),	6(r1)	;
    41ca:	06 00 
    41cc:	91 4d 0a 00 	mov	10(r13),14(r1)	;0x0000a, 0x000e
    41d0:	0e 00 
    41d2:	18 4d 0c 00 	mov	12(r13),r8	;0x0000c
    41d6:	91 4d 0e 00 	mov	14(r13),16(r1)	;0x0000e, 0x0010
    41da:	10 00 
    41dc:	a1 4d 08 00 	mov	@r13,	8(r1)	;
    41e0:	91 4d 02 00 	mov	2(r13),	18(r1)	; 0x0012
    41e4:	12 00 
    41e6:	91 4d 04 00 	mov	4(r13),	10(r1)	; 0x000a
    41ea:	0a 00 
    41ec:	91 4d 06 00 	mov	6(r13),	20(r1)	; 0x0014
    41f0:	14 00 
    41f2:	3c 40 20 37 	mov	#14112,	r12	;#0x3720
    41f6:	3d 40 ef c6 	mov	#-14609,r13	;#0xc6ef
    41fa:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c

000041fe <.L6>:
    41fe:	0e 4a       	mov	r10,	r14	;
    4200:	0f 4b       	mov	r11,	r15	;
    4202:	0e 5e       	rla	r14		;
    4204:	0f 6f       	rlc	r15		;
    4206:	0e 5e       	rla	r14		;
    4208:	0f 6f       	rlc	r15		;
    420a:	0e 5e       	rla	r14		;
    420c:	0f 6f       	rlc	r15		;
    420e:	0e 5e       	rla	r14		;
    4210:	0f 6f       	rlc	r15		;
    4212:	18 41 06 00 	mov	6(r1),	r8	;
    4216:	08 5e       	add	r14,	r8	;
    4218:	81 48 00 00 	mov	r8,	0(r1)	;
    421c:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    4220:	08 6f       	addc	r15,	r8	;
    4222:	0e 4a       	mov	r10,	r14	;
    4224:	0f 4b       	mov	r11,	r15	;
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
    423e:	12 c3       	clrc			
    4240:	0f 10       	rrc	r15		;
    4242:	0e 10       	rrc	r14		;
    4244:	1e 51 0c 00 	add	12(r1),	r14	;0x0000c
    4248:	1f 61 10 00 	addc	16(r1),	r15	;0x00010
    424c:	2e e1       	xor	@r1,	r14	;
    424e:	08 ef       	xor	r15,	r8	;
    4250:	81 48 00 00 	mov	r8,	0(r1)	;
    4254:	08 4a       	mov	r10,	r8	;
    4256:	08 5c       	add	r12,	r8	;
    4258:	0f 4b       	mov	r11,	r15	;
    425a:	0f 6d       	addc	r13,	r15	;
    425c:	04 4e       	mov	r14,	r4	;
    425e:	04 e8       	xor	r8,	r4	;
    4260:	25 41       	mov	@r1,	r5	;
    4262:	05 ef       	xor	r15,	r5	;
    4264:	06 84       	sub	r4,	r6	;
    4266:	07 75       	subc	r5,	r7	;
    4268:	0e 46       	mov	r6,	r14	;
    426a:	0f 47       	mov	r7,	r15	;
    426c:	0e 5e       	rla	r14		;
    426e:	0f 6f       	rlc	r15		;
    4270:	0e 5e       	rla	r14		;
    4272:	0f 6f       	rlc	r15		;
    4274:	0e 5e       	rla	r14		;
    4276:	0f 6f       	rlc	r15		;
    4278:	0e 5e       	rla	r14		;
    427a:	0f 6f       	rlc	r15		;
    427c:	18 41 08 00 	mov	8(r1),	r8	;
    4280:	08 5e       	add	r14,	r8	;
    4282:	81 48 00 00 	mov	r8,	0(r1)	;
    4286:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    428a:	08 6f       	addc	r15,	r8	;
    428c:	0e 46       	mov	r6,	r14	;
    428e:	0f 47       	mov	r7,	r15	;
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
    42a8:	12 c3       	clrc			
    42aa:	0f 10       	rrc	r15		;
    42ac:	0e 10       	rrc	r14		;
    42ae:	1e 51 0a 00 	add	10(r1),	r14	;0x0000a
    42b2:	1f 61 14 00 	addc	20(r1),	r15	;0x00014
    42b6:	2e e1       	xor	@r1,	r14	;
    42b8:	08 ef       	xor	r15,	r8	;
    42ba:	81 48 00 00 	mov	r8,	0(r1)	;
    42be:	08 46       	mov	r6,	r8	;
    42c0:	08 5c       	add	r12,	r8	;
    42c2:	0f 47       	mov	r7,	r15	;
    42c4:	0f 6d       	addc	r13,	r15	;
    42c6:	0e e8       	xor	r8,	r14	;
    42c8:	81 4e 02 00 	mov	r14,	2(r1)	;
    42cc:	2f e1       	xor	@r1,	r15	;
    42ce:	81 4f 04 00 	mov	r15,	4(r1)	;
    42d2:	1a 81 02 00 	sub	2(r1),	r10	;
    42d6:	1b 71 04 00 	subc	4(r1),	r11	;
    42da:	3c 50 47 86 	add	#-31161,r12	;#0x8647
    42de:	3d 60 c8 61 	addc	#25032,	r13	;#0x61c8
    42e2:	0e 4c       	mov	r12,	r14	;
    42e4:	0e dd       	bis	r13,	r14	;
    42e6:	0e 93       	cmp	#0,	r14	;r3 As==00
    42e8:	8a 23       	jnz	$-234    	;abs 0x41fe
    42ea:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    42ee:	8c 4a 00 00 	mov	r10,	0(r12)	;
    42f2:	8c 4b 02 00 	mov	r11,	2(r12)	;
    42f6:	8c 46 04 00 	mov	r6,	4(r12)	;
    42fa:	8c 47 06 00 	mov	r7,	6(r12)	;
    42fe:	31 50 18 00 	add	#24,	r1	;#0x0018
    4302:	34 41       	pop	r4		;
    4304:	35 41       	pop	r5		;
    4306:	36 41       	pop	r6		;
    4308:	37 41       	pop	r7		;
    430a:	38 41       	pop	r8		;
    430c:	3a 41       	pop	r10		;
    430e:	30 41       	ret			

00004310 <benchmark_main>:
    4310:	0a 12       	push	r10		;
    4312:	08 12       	push	r8		;
    4314:	31 80 18 00 	sub	#24,	r1	;#0x0018
    4318:	b1 40 7b 00 	mov	#123,	8(r1)	;#0x007b
    431c:	08 00 
    431e:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    4322:	b1 40 c8 01 	mov	#456,	12(r1)	;#0x01c8, 0x000c
    4326:	0c 00 
    4328:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    432c:	b1 40 15 03 	mov	#789,	16(r1)	;#0x0315, 0x0010
    4330:	10 00 
    4332:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    4336:	b1 40 f3 03 	mov	#1011,	20(r1)	;#0x03f3, 0x0014
    433a:	14 00 
    433c:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    4340:	6a 43       	mov.b	#2,	r10	;r3 As==10
    4342:	58 43       	mov.b	#1,	r8	;r3 As==01

00004344 <.L9>:
    4344:	b0 12 b6 43 	call	#17334		;#0x43b6
    4348:	81 4c 00 00 	mov	r12,	0(r1)	;
    434c:	81 4d 02 00 	mov	r13,	2(r1)	;
    4350:	b0 12 b6 43 	call	#17334		;#0x43b6
    4354:	81 4c 04 00 	mov	r12,	4(r1)	;
    4358:	81 4d 06 00 	mov	r13,	6(r1)	;
    435c:	0d 41       	mov	r1,	r13	;
    435e:	3d 52       	add	#8,	r13	;r2 As==11
    4360:	0c 41       	mov	r1,	r12	;
    4362:	b0 12 24 40 	call	#16420		;#0x4024
    4366:	2c 41       	mov	@r1,	r12	;
    4368:	1d 41 02 00 	mov	2(r1),	r13	;
    436c:	b0 12 c0 43 	call	#17344		;#0x43c0
    4370:	1c 41 04 00 	mov	4(r1),	r12	;
    4374:	1d 41 06 00 	mov	6(r1),	r13	;
    4378:	b0 12 c0 43 	call	#17344		;#0x43c0
    437c:	0d 41       	mov	r1,	r13	;
    437e:	3d 52       	add	#8,	r13	;r2 As==11
    4380:	0c 41       	mov	r1,	r12	;
    4382:	b0 12 a4 41 	call	#16804		;#0x41a4
    4386:	2c 41       	mov	@r1,	r12	;
    4388:	1d 41 02 00 	mov	2(r1),	r13	;
    438c:	b0 12 c0 43 	call	#17344		;#0x43c0
    4390:	1c 41 04 00 	mov	4(r1),	r12	;
    4394:	1d 41 06 00 	mov	6(r1),	r13	;
    4398:	b0 12 c0 43 	call	#17344		;#0x43c0
    439c:	1a 93       	cmp	#1,	r10	;r3 As==01
    439e:	05 20       	jnz	$+12     	;abs 0x43aa
    43a0:	31 50 18 00 	add	#24,	r1	;#0x0018
    43a4:	38 41       	pop	r8		;
    43a6:	3a 41       	pop	r10		;
    43a8:	30 41       	ret			

000043aa <.L10>:
    43aa:	0a 48       	mov	r8,	r10	;
    43ac:	cb 3f       	jmp	$-104    	;abs 0x4344

000043ae <main>:
    43ae:	b0 12 10 43 	call	#17168		;#0x4310
    43b2:	4c 43       	clr.b	r12		;
    43b4:	30 41       	ret			

000043b6 <getchar_uart>:
    43b6:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    43ba:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    43be:	30 41       	ret			

000043c0 <putchar_uart>:
    43c0:	82 4c 06 00 	mov	r12,	&0x0006	;
    43c4:	82 4d 08 00 	mov	r13,	&0x0008	;
    43c8:	30 41       	ret			

