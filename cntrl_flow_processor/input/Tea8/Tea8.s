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
    4044:	b0 12 dc 44 	call	#17628		;#0x44dc

00004048 <.LVL0>:
    4048:	3e 40 00 00 	mov	#0,	r14	;
    404c:	4d 43       	clr.b	r13		;
    404e:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4052:	b0 12 ee 44 	call	#17646		;#0x44ee

00004056 <.LVL1>:
    4056:	b0 12 ca 44 	call	#17610		;#0x44ca

0000405a <.LVL2>:
    405a:	4d 43       	clr.b	r13		;
    405c:	4c 43       	clr.b	r12		;
    405e:	b0 12 9a 44 	call	#17562		;#0x449a

00004062 <.L2>:
    4062:	ff 3f       	jmp	$+0      	;abs 0x4062

00004064 <code>:
    4064:	0a 12       	push	r10		;

00004066 <L0^A>:
    4066:	09 12       	push	r9		;
    4068:	08 12       	push	r8		;
    406a:	07 12       	push	r7		;
    406c:	06 12       	push	r6		;
    406e:	05 12       	push	r5		;
    4070:	04 12       	push	r4		;
    4072:	31 80 32 00 	sub	#50,	r1	;#0x0032
    4076:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    407a:	81 4d 1c 00 	mov	r13,	28(r1)	; 0x001c
    407e:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4082:	a1 4c 2e 00 	mov	@r12,	46(r1)	; 0x002e
    4086:	91 4c 02 00 	mov	2(r12),	48(r1)	; 0x0030
    408a:	30 00 
    408c:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4090:	91 4c 04 00 	mov	4(r12),	42(r1)	; 0x002a
    4094:	2a 00 
    4096:	91 4c 06 00 	mov	6(r12),	44(r1)	; 0x002c
    409a:	2c 00 
    409c:	81 43 26 00 	mov	#0,	38(r1)	;r3 As==00, 0x0026
    40a0:	81 43 28 00 	mov	#0,	40(r1)	;r3 As==00, 0x0028
    40a4:	b1 40 b9 79 	mov	#31161,	32(r1)	;#0x79b9, 0x0020
    40a8:	20 00 
    40aa:	b1 40 37 9e 	mov	#-25033,34(r1)	;#0x9e37, 0x0022
    40ae:	22 00 
    40b0:	81 43 24 00 	mov	#0,	36(r1)	;r3 As==00, 0x0024
    40b4:	a1 3c       	jmp	$+324    	;abs 0x41f8

000040b6 <.L3>:
    40b6:	91 51 20 00 	rla	32(r1)		;#0x00020
    40ba:	26 00 
    40bc:	91 61 22 00 	rlc	34(r1)		;#0x00022
    40c0:	28 00 
    40c2:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    40c6:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
    40ca:	b0 12 3c 45 	call	#17724		;#0x453c
    40ce:	0e 4c       	mov	r12,	r14	;
    40d0:	0f 4d       	mov	r13,	r15	;
    40d2:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    40d6:	1d 4c 02 00 	mov	2(r12),	r13	;
    40da:	2c 4c       	mov	@r12,	r12	;
    40dc:	0a 4e       	mov	r14,	r10	;
    40de:	0a 5c       	add	r12,	r10	;
    40e0:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    40e4:	0a 4f       	mov	r15,	r10	;
    40e6:	0a 6d       	addc	r13,	r10	;
    40e8:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    40ec:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    40f0:	1c 51 26 00 	add	38(r1),	r12	;0x00026
    40f4:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    40f8:	1a 41 2c 00 	mov	44(r1),	r10	;0x0002c
    40fc:	1a 61 28 00 	addc	40(r1),	r10	;0x00028
    4100:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    4104:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4108:	1c e1 14 00 	xor	20(r1),	r12	;0x00014
    410c:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    4110:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    4114:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
    4118:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    411c:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    4120:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
    4124:	b0 12 8a 45 	call	#17802		;#0x458a
    4128:	0e 4c       	mov	r12,	r14	;
    412a:	0f 4d       	mov	r13,	r15	;
    412c:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4130:	2c 52       	add	#4,	r12	;r2 As==10
    4132:	1d 4c 02 00 	mov	2(r12),	r13	;
    4136:	2c 4c       	mov	@r12,	r12	;
    4138:	0a 4e       	mov	r14,	r10	;
    413a:	0a 5c       	add	r12,	r10	;
    413c:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    4140:	0a 4f       	mov	r15,	r10	;
    4142:	0a 6d       	addc	r13,	r10	;
    4144:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    4148:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    414c:	1c e1 0c 00 	xor	12(r1),	r12	;0x0000c
    4150:	81 4c 08 00 	mov	r12,	8(r1)	;
    4154:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    4158:	1a e1 0e 00 	xor	14(r1),	r10	;0x0000e
    415c:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4160:	91 51 08 00 	rla	8(r1)		;
    4164:	2e 00 
    4166:	91 61 0a 00 	rlc	10(r1)		;#0x0000a
    416a:	30 00 
    416c:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    4170:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    4174:	b0 12 3c 45 	call	#17724		;#0x453c
    4178:	0e 4c       	mov	r12,	r14	;
    417a:	0f 4d       	mov	r13,	r15	;
    417c:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4180:	3c 52       	add	#8,	r12	;r2 As==11
    4182:	1d 4c 02 00 	mov	2(r12),	r13	;
    4186:	2c 4c       	mov	@r12,	r12	;
    4188:	0a 4e       	mov	r14,	r10	;
    418a:	0a 5c       	add	r12,	r10	;
    418c:	81 4a 04 00 	mov	r10,	4(r1)	;
    4190:	0a 4f       	mov	r15,	r10	;
    4192:	0a 6d       	addc	r13,	r10	;
    4194:	81 4a 06 00 	mov	r10,	6(r1)	;
    4198:	14 41 2e 00 	mov	46(r1),	r4	;0x0002e
    419c:	14 51 26 00 	add	38(r1),	r4	;0x00026
    41a0:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    41a4:	15 61 28 00 	addc	40(r1),	r5	;0x00028
    41a8:	06 44       	mov	r4,	r6	;
    41aa:	16 e1 04 00 	xor	4(r1),	r6	;
    41ae:	07 45       	mov	r5,	r7	;
    41b0:	17 e1 06 00 	xor	6(r1),	r7	;
    41b4:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    41b8:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    41bc:	b0 12 8a 45 	call	#17802		;#0x458a
    41c0:	0e 4c       	mov	r12,	r14	;
    41c2:	0f 4d       	mov	r13,	r15	;
    41c4:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    41c8:	3c 50 0c 00 	add	#12,	r12	;#0x000c
    41cc:	1d 4c 02 00 	mov	2(r12),	r13	;
    41d0:	2c 4c       	mov	@r12,	r12	;
    41d2:	08 4e       	mov	r14,	r8	;
    41d4:	08 5c       	add	r12,	r8	;
    41d6:	09 4f       	mov	r15,	r9	;
    41d8:	09 6d       	addc	r13,	r9	;
    41da:	0c 46       	mov	r6,	r12	;
    41dc:	0c e8       	xor	r8,	r12	;
    41de:	81 4c 00 00 	mov	r12,	0(r1)	;
    41e2:	0a 47       	mov	r7,	r10	;
    41e4:	0a e9       	xor	r9,	r10	;
    41e6:	81 4a 02 00 	mov	r10,	2(r1)	;
    41ea:	a1 51 2a 00 	add	@r1,	42(r1)	; 0x002a
    41ee:	91 61 02 00 	rlc	2(r1)		;
    41f2:	2c 00 
    41f4:	91 53 24 00 	inc	36(r1)		;

000041f8 <.L2>:
    41f8:	7c 40 1f 00 	mov.b	#31,	r12	;#0x001f
    41fc:	1c 91 24 00 	cmp	36(r1),	r12	;0x00024
    4200:	5a 37       	jge	$-330    	;abs 0x40b6
    4202:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4206:	9c 41 2e 00 	mov	46(r1),	0(r12)	;0x0002e
    420a:	00 00 
    420c:	9c 41 30 00 	mov	48(r1),	2(r12)	;0x00030
    4210:	02 00 
    4212:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4216:	2c 52       	add	#4,	r12	;r2 As==10
    4218:	9c 41 2a 00 	mov	42(r1),	0(r12)	;0x0002a
    421c:	00 00 
    421e:	9c 41 2c 00 	mov	44(r1),	2(r12)	;0x0002c
    4222:	02 00 
    4224:	03 43       	nop			
    4226:	31 50 32 00 	add	#50,	r1	;#0x0032
    422a:	6a 3d       	jmp	$+726    	;abs 0x4500

0000422c <decode>:
    422c:	0a 12       	push	r10		;
    422e:	09 12       	push	r9		;
    4230:	08 12       	push	r8		;
    4232:	07 12       	push	r7		;
    4234:	06 12       	push	r6		;
    4236:	05 12       	push	r5		;
    4238:	04 12       	push	r4		;
    423a:	31 80 32 00 	sub	#50,	r1	;#0x0032
    423e:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    4242:	81 4d 1c 00 	mov	r13,	28(r1)	; 0x001c
    4246:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    424a:	a1 4c 2e 00 	mov	@r12,	46(r1)	; 0x002e
    424e:	91 4c 02 00 	mov	2(r12),	48(r1)	; 0x0030
    4252:	30 00 
    4254:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4258:	91 4c 04 00 	mov	4(r12),	42(r1)	; 0x002a
    425c:	2a 00 
    425e:	91 4c 06 00 	mov	6(r12),	44(r1)	; 0x002c
    4262:	2c 00 
    4264:	b1 40 20 37 	mov	#14112,	38(r1)	;#0x3720, 0x0026
    4268:	26 00 
    426a:	b1 40 ef c6 	mov	#-14609,40(r1)	;#0xc6ef, 0x0028
    426e:	28 00 
    4270:	b1 40 b9 79 	mov	#31161,	32(r1)	;#0x79b9, 0x0020
    4274:	20 00 
    4276:	b1 40 37 9e 	mov	#-25033,34(r1)	;#0x9e37, 0x0022
    427a:	22 00 
    427c:	81 43 24 00 	mov	#0,	36(r1)	;r3 As==00, 0x0024
    4280:	a1 3c       	jmp	$+324    	;abs 0x43c4

00004282 <.L6>:
    4282:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    4286:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    428a:	b0 12 3c 45 	call	#17724		;#0x453c
    428e:	0e 4c       	mov	r12,	r14	;
    4290:	0f 4d       	mov	r13,	r15	;
    4292:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4296:	3c 52       	add	#8,	r12	;r2 As==11
    4298:	1d 4c 02 00 	mov	2(r12),	r13	;
    429c:	2c 4c       	mov	@r12,	r12	;
    429e:	0a 4e       	mov	r14,	r10	;
    42a0:	0a 5c       	add	r12,	r10	;
    42a2:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    42a6:	0a 4f       	mov	r15,	r10	;
    42a8:	0a 6d       	addc	r13,	r10	;
    42aa:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    42ae:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    42b2:	1c 51 26 00 	add	38(r1),	r12	;0x00026
    42b6:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    42ba:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    42be:	1a 61 28 00 	addc	40(r1),	r10	;0x00028
    42c2:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    42c6:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    42ca:	1c e1 14 00 	xor	20(r1),	r12	;0x00014
    42ce:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    42d2:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    42d6:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
    42da:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    42de:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    42e2:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    42e6:	b0 12 8a 45 	call	#17802		;#0x458a
    42ea:	0e 4c       	mov	r12,	r14	;
    42ec:	0f 4d       	mov	r13,	r15	;
    42ee:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    42f2:	3c 50 0c 00 	add	#12,	r12	;#0x000c
    42f6:	1d 4c 02 00 	mov	2(r12),	r13	;
    42fa:	2c 4c       	mov	@r12,	r12	;
    42fc:	0a 4e       	mov	r14,	r10	;
    42fe:	0a 5c       	add	r12,	r10	;
    4300:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    4304:	0a 4f       	mov	r15,	r10	;
    4306:	0a 6d       	addc	r13,	r10	;
    4308:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    430c:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    4310:	1c e1 0c 00 	xor	12(r1),	r12	;0x0000c
    4314:	81 4c 08 00 	mov	r12,	8(r1)	;
    4318:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    431c:	1a e1 0e 00 	xor	14(r1),	r10	;0x0000e
    4320:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4324:	91 81 08 00 	sub	8(r1),	42(r1)	; 0x002a
    4328:	2a 00 
    432a:	91 71 0a 00 	subc	10(r1),	44(r1)	;0x0000a, 0x002c
    432e:	2c 00 
    4330:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    4334:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
    4338:	b0 12 3c 45 	call	#17724		;#0x453c
    433c:	0e 4c       	mov	r12,	r14	;
    433e:	0f 4d       	mov	r13,	r15	;
    4340:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4344:	1d 4c 02 00 	mov	2(r12),	r13	;
    4348:	2c 4c       	mov	@r12,	r12	;
    434a:	0a 4e       	mov	r14,	r10	;
    434c:	0a 5c       	add	r12,	r10	;
    434e:	81 4a 04 00 	mov	r10,	4(r1)	;
    4352:	0a 4f       	mov	r15,	r10	;
    4354:	0a 6d       	addc	r13,	r10	;
    4356:	81 4a 06 00 	mov	r10,	6(r1)	;
    435a:	14 41 2a 00 	mov	42(r1),	r4	;0x0002a
    435e:	14 51 26 00 	add	38(r1),	r4	;0x00026
    4362:	15 41 2c 00 	mov	44(r1),	r5	;0x0002c
    4366:	15 61 28 00 	addc	40(r1),	r5	;0x00028
    436a:	06 44       	mov	r4,	r6	;
    436c:	16 e1 04 00 	xor	4(r1),	r6	;
    4370:	07 45       	mov	r5,	r7	;
    4372:	17 e1 06 00 	xor	6(r1),	r7	;
    4376:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    437a:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
    437e:	b0 12 8a 45 	call	#17802		;#0x458a
    4382:	0e 4c       	mov	r12,	r14	;
    4384:	0f 4d       	mov	r13,	r15	;
    4386:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    438a:	2c 52       	add	#4,	r12	;r2 As==10
    438c:	1d 4c 02 00 	mov	2(r12),	r13	;
    4390:	2c 4c       	mov	@r12,	r12	;
    4392:	08 4e       	mov	r14,	r8	;
    4394:	08 5c       	add	r12,	r8	;
    4396:	09 4f       	mov	r15,	r9	;
    4398:	09 6d       	addc	r13,	r9	;
    439a:	0c 46       	mov	r6,	r12	;
    439c:	0c e8       	xor	r8,	r12	;
    439e:	81 4c 00 00 	mov	r12,	0(r1)	;
    43a2:	0a 47       	mov	r7,	r10	;
    43a4:	0a e9       	xor	r9,	r10	;
    43a6:	81 4a 02 00 	mov	r10,	2(r1)	;
    43aa:	a1 81 2e 00 	sub	@r1,	46(r1)	; 0x002e
    43ae:	91 71 02 00 	subc	2(r1),	48(r1)	; 0x0030
    43b2:	30 00 
    43b4:	91 81 20 00 	sub	32(r1),	38(r1)	;0x00020, 0x0026
    43b8:	26 00 
    43ba:	91 71 22 00 	subc	34(r1),	40(r1)	;0x00022, 0x0028
    43be:	28 00 
    43c0:	91 53 24 00 	inc	36(r1)		;

000043c4 <.L5>:
    43c4:	7c 40 1f 00 	mov.b	#31,	r12	;#0x001f
    43c8:	1c 91 24 00 	cmp	36(r1),	r12	;0x00024
    43cc:	5a 37       	jge	$-330    	;abs 0x4282
    43ce:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    43d2:	9c 41 2e 00 	mov	46(r1),	0(r12)	;0x0002e
    43d6:	00 00 
    43d8:	9c 41 30 00 	mov	48(r1),	2(r12)	;0x00030
    43dc:	02 00 
    43de:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    43e2:	2c 52       	add	#4,	r12	;r2 As==10
    43e4:	9c 41 2a 00 	mov	42(r1),	0(r12)	;0x0002a
    43e8:	00 00 
    43ea:	9c 41 2c 00 	mov	44(r1),	2(r12)	;0x0002c
    43ee:	02 00 
    43f0:	03 43       	nop			
    43f2:	31 50 32 00 	add	#50,	r1	;#0x0032
    43f6:	84 3c       	jmp	$+266    	;abs 0x4500

000043f8 <benchmark_main>:
    43f8:	31 80 1c 00 	sub	#28,	r1	;#0x001c
    43fc:	b1 40 7b 00 	mov	#123,	8(r1)	;#0x007b
    4400:	08 00 
    4402:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    4406:	b1 40 c8 01 	mov	#456,	12(r1)	;#0x01c8, 0x000c
    440a:	0c 00 
    440c:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    4410:	b1 40 15 03 	mov	#789,	16(r1)	;#0x0315, 0x0010
    4414:	10 00 
    4416:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    441a:	b1 40 f3 03 	mov	#1011,	20(r1)	;#0x03f3, 0x0014
    441e:	14 00 
    4420:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    4424:	a1 43 18 00 	mov	#2,	24(r1)	;r3 As==10, 0x0018
    4428:	81 43 1a 00 	mov	#0,	26(r1)	;r3 As==00, 0x001a
    442c:	2e 3c       	jmp	$+94     	;abs 0x448a

0000442e <.L9>:
    442e:	b0 12 a2 44 	call	#17570		;#0x44a2
    4432:	81 4c 00 00 	mov	r12,	0(r1)	;
    4436:	81 4d 02 00 	mov	r13,	2(r1)	;
    443a:	b0 12 a2 44 	call	#17570		;#0x44a2
    443e:	81 4c 04 00 	mov	r12,	4(r1)	;
    4442:	81 4d 06 00 	mov	r13,	6(r1)	;
    4446:	0d 41       	mov	r1,	r13	;
    4448:	3d 52       	add	#8,	r13	;r2 As==11
    444a:	0c 41       	mov	r1,	r12	;
    444c:	b0 12 64 40 	call	#16484		;#0x4064
    4450:	2c 41       	mov	@r1,	r12	;
    4452:	1d 41 02 00 	mov	2(r1),	r13	;
    4456:	b0 12 ac 44 	call	#17580		;#0x44ac
    445a:	1c 41 04 00 	mov	4(r1),	r12	;
    445e:	1d 41 06 00 	mov	6(r1),	r13	;
    4462:	b0 12 ac 44 	call	#17580		;#0x44ac
    4466:	0d 41       	mov	r1,	r13	;
    4468:	3d 52       	add	#8,	r13	;r2 As==11
    446a:	0c 41       	mov	r1,	r12	;
    446c:	b0 12 2c 42 	call	#16940		;#0x422c
    4470:	2c 41       	mov	@r1,	r12	;
    4472:	1d 41 02 00 	mov	2(r1),	r13	;
    4476:	b0 12 ac 44 	call	#17580		;#0x44ac
    447a:	1c 41 04 00 	mov	4(r1),	r12	;
    447e:	1d 41 06 00 	mov	6(r1),	r13	;
    4482:	b0 12 ac 44 	call	#17580		;#0x44ac
    4486:	91 53 1a 00 	inc	26(r1)		;

0000448a <.L8>:
    448a:	91 91 18 00 	cmp	24(r1),	26(r1)	;0x00018, 0x001a
    448e:	1a 00 
    4490:	ce 3b       	jl	$-98     	;abs 0x442e
    4492:	03 43       	nop			
    4494:	31 50 1c 00 	add	#28,	r1	;#0x001c
    4498:	30 41       	ret			

0000449a <main>:
    449a:	b0 12 f8 43 	call	#17400		;#0x43f8
    449e:	4c 43       	clr.b	r12		;
    44a0:	30 41       	ret			

000044a2 <getchar_uart>:
    44a2:	6c 43       	mov.b	#2,	r12	;r3 As==10
    44a4:	1d 4c 02 00 	mov	2(r12),	r13	;
    44a8:	2c 4c       	mov	@r12,	r12	;
    44aa:	30 41       	ret			

000044ac <putchar_uart>:
    44ac:	21 82       	sub	#4,	r1	;r2 As==10
    44ae:	81 4c 00 00 	mov	r12,	0(r1)	;
    44b2:	81 4d 02 00 	mov	r13,	2(r1)	;
    44b6:	7c 40 06 00 	mov.b	#6,	r12	;
    44ba:	ac 41 00 00 	mov	@r1,	0(r12)	;
    44be:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    44c2:	02 00 
    44c4:	03 43       	nop			
    44c6:	21 52       	add	#4,	r1	;r2 As==10
    44c8:	30 41       	ret			

000044ca <__libc_init_array>:
    44ca:	3c 40 aa 45 	mov	#17834,	r12	;#0x45aa

000044ce <.L2>:
    44ce:	3c 90 aa 45 	cmp	#17834,	r12	;#0x45aa
    44d2:	01 20       	jnz	$+4      	;abs 0x44d6

000044d4 <.Loc.49.1>:
    44d4:	30 41       	ret			

000044d6 <.L3>:
    44d6:	3d 4c       	mov	@r12+,	r13	;

000044d8 <.LVL3>:
    44d8:	8d 12       	call	r13		;

000044da <.LVL4>:
    44da:	f9 3f       	jmp	$-12     	;abs 0x44ce

000044dc <memcpy>:
    44dc:	0f 4c       	mov	r12,	r15	;

000044de <L0^A>:
    44de:	0e 5d       	add	r13,	r14	;

000044e0 <.L2>:
    44e0:	0d 9e       	cmp	r14,	r13	;
    44e2:	01 20       	jnz	$+4      	;abs 0x44e6

000044e4 <.Loc.149.1>:
    44e4:	30 41       	ret			

000044e6 <.L3>:
    44e6:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000044ea <.LVL4>:
    44ea:	1f 53       	inc	r15		;
    44ec:	f9 3f       	jmp	$-12     	;abs 0x44e0

000044ee <memset>:
    44ee:	0e 5c       	add	r12,	r14	;

000044f0 <L0^A>:
    44f0:	0f 4c       	mov	r12,	r15	;

000044f2 <.L2>:
    44f2:	0f 9e       	cmp	r14,	r15	;
    44f4:	01 20       	jnz	$+4      	;abs 0x44f8

000044f6 <.Loc.111.1>:
    44f6:	30 41       	ret			

000044f8 <.L3>:
    44f8:	1f 53       	inc	r15		;

000044fa <.LVL4>:
    44fa:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    44fe:	f9 3f       	jmp	$-12     	;abs 0x44f2

00004500 <__mspabi_func_epilog_7>:
    4500:	34 41       	pop	r4		;

00004502 <__mspabi_func_epilog_6>:
    4502:	35 41       	pop	r5		;

00004504 <__mspabi_func_epilog_5>:
    4504:	36 41       	pop	r6		;

00004506 <__mspabi_func_epilog_4>:
    4506:	37 41       	pop	r7		;

00004508 <__mspabi_func_epilog_3>:
    4508:	38 41       	pop	r8		;

0000450a <__mspabi_func_epilog_2>:
    450a:	39 41       	pop	r9		;

0000450c <__mspabi_func_epilog_1>:
    450c:	3a 41       	pop	r10		;
    450e:	30 41       	ret			

00004510 <__mspabi_slll_15>:
    4510:	0c 5c       	rla	r12		;
    4512:	0d 6d       	rlc	r13		;

00004514 <__mspabi_slll_14>:
    4514:	0c 5c       	rla	r12		;
    4516:	0d 6d       	rlc	r13		;

00004518 <__mspabi_slll_13>:
    4518:	0c 5c       	rla	r12		;
    451a:	0d 6d       	rlc	r13		;

0000451c <__mspabi_slll_12>:
    451c:	0c 5c       	rla	r12		;
    451e:	0d 6d       	rlc	r13		;

00004520 <__mspabi_slll_11>:
    4520:	0c 5c       	rla	r12		;
    4522:	0d 6d       	rlc	r13		;

00004524 <__mspabi_slll_10>:
    4524:	0c 5c       	rla	r12		;
    4526:	0d 6d       	rlc	r13		;

00004528 <__mspabi_slll_9>:
    4528:	0c 5c       	rla	r12		;
    452a:	0d 6d       	rlc	r13		;

0000452c <__mspabi_slll_8>:
    452c:	0c 5c       	rla	r12		;
    452e:	0d 6d       	rlc	r13		;

00004530 <__mspabi_slll_7>:
    4530:	0c 5c       	rla	r12		;
    4532:	0d 6d       	rlc	r13		;

00004534 <__mspabi_slll_6>:
    4534:	0c 5c       	rla	r12		;
    4536:	0d 6d       	rlc	r13		;

00004538 <__mspabi_slll_5>:
    4538:	0c 5c       	rla	r12		;
    453a:	0d 6d       	rlc	r13		;

0000453c <__mspabi_slll_4>:
    453c:	0c 5c       	rla	r12		;
    453e:	0d 6d       	rlc	r13		;

00004540 <__mspabi_slll_3>:
    4540:	0c 5c       	rla	r12		;
    4542:	0d 6d       	rlc	r13		;

00004544 <__mspabi_slll_2>:
    4544:	0c 5c       	rla	r12		;
    4546:	0d 6d       	rlc	r13		;

00004548 <__mspabi_slll_1>:
    4548:	0c 5c       	rla	r12		;
    454a:	0d 6d       	rlc	r13		;
    454c:	30 41       	ret			

0000454e <__mspabi_srll_15>:
    454e:	12 c3       	clrc			
    4550:	0d 10       	rrc	r13		;
    4552:	0c 10       	rrc	r12		;

00004554 <__mspabi_srll_14>:
    4554:	12 c3       	clrc			
    4556:	0d 10       	rrc	r13		;
    4558:	0c 10       	rrc	r12		;

0000455a <__mspabi_srll_13>:
    455a:	12 c3       	clrc			
    455c:	0d 10       	rrc	r13		;
    455e:	0c 10       	rrc	r12		;

00004560 <__mspabi_srll_12>:
    4560:	12 c3       	clrc			
    4562:	0d 10       	rrc	r13		;
    4564:	0c 10       	rrc	r12		;

00004566 <__mspabi_srll_11>:
    4566:	12 c3       	clrc			
    4568:	0d 10       	rrc	r13		;
    456a:	0c 10       	rrc	r12		;

0000456c <__mspabi_srll_10>:
    456c:	12 c3       	clrc			
    456e:	0d 10       	rrc	r13		;
    4570:	0c 10       	rrc	r12		;

00004572 <__mspabi_srll_9>:
    4572:	12 c3       	clrc			
    4574:	0d 10       	rrc	r13		;
    4576:	0c 10       	rrc	r12		;

00004578 <__mspabi_srll_8>:
    4578:	12 c3       	clrc			
    457a:	0d 10       	rrc	r13		;
    457c:	0c 10       	rrc	r12		;

0000457e <__mspabi_srll_7>:
    457e:	12 c3       	clrc			
    4580:	0d 10       	rrc	r13		;
    4582:	0c 10       	rrc	r12		;

00004584 <__mspabi_srll_6>:
    4584:	12 c3       	clrc			
    4586:	0d 10       	rrc	r13		;
    4588:	0c 10       	rrc	r12		;

0000458a <__mspabi_srll_5>:
    458a:	12 c3       	clrc			
    458c:	0d 10       	rrc	r13		;
    458e:	0c 10       	rrc	r12		;

00004590 <__mspabi_srll_4>:
    4590:	12 c3       	clrc			
    4592:	0d 10       	rrc	r13		;
    4594:	0c 10       	rrc	r12		;

00004596 <__mspabi_srll_3>:
    4596:	12 c3       	clrc			
    4598:	0d 10       	rrc	r13		;
    459a:	0c 10       	rrc	r12		;

0000459c <__mspabi_srll_2>:
    459c:	12 c3       	clrc			
    459e:	0d 10       	rrc	r13		;
    45a0:	0c 10       	rrc	r12		;

000045a2 <__mspabi_srll_1>:
    45a2:	12 c3       	clrc			
    45a4:	0d 10       	rrc	r13		;
    45a6:	0c 10       	rrc	r12		;
    45a8:	30 41       	ret			

Disassembly of section .stack:

20000000 <.stack>:
	...

