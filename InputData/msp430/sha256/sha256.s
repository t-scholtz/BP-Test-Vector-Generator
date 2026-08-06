Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 9a 56 	call	#22170		;#0x569a
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <benchmark_main>:
    4024:	0a 12       	push	r10		;
    4026:	04 12       	push	r4		;
    4028:	31 80 8c 01 	sub	#396,	r1	;#0x018c
    402c:	0a 41       	mov	r1,	r10	;
    402e:	3a 50 8c 00 	add	#140,	r10	;#0x008c
    4032:	04 41       	mov	r1,	r4	;
    4034:	34 50 8c 01 	add	#396,	r4	;#0x018c

00004038 <.L6>:
    4038:	b0 12 a2 56 	call	#22178		;#0x56a2
    403c:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    4040:	1a 53       	inc	r10		;
    4042:	0a 94       	cmp	r4,	r10	;
    4044:	f9 23       	jnz	$-12     	;abs 0x4038
    4046:	04 41       	mov	r1,	r4	;
    4048:	34 50 20 00 	add	#32,	r4	;#0x0020
    404c:	0c 44       	mov	r4,	r12	;
    404e:	b0 12 b2 40 	call	#16562		;#0x40b2
    4052:	3e 40 00 01 	mov	#256,	r14	;#0x0100
    4056:	4f 43       	clr.b	r15		;
    4058:	0d 41       	mov	r1,	r13	;
    405a:	3d 50 8c 00 	add	#140,	r13	;#0x008c
    405e:	0c 44       	mov	r4,	r12	;
    4060:	b0 12 2c 41 	call	#16684		;#0x412c
    4064:	0d 41       	mov	r1,	r13	;
    4066:	0c 44       	mov	r4,	r12	;
    4068:	b0 12 64 54 	call	#21604		;#0x5464
    406c:	0a 41       	mov	r1,	r10	;

0000406e <.L7>:
    406e:	7c 4a       	mov.b	@r10+,	r12	;
    4070:	b0 12 ac 56 	call	#22188		;#0x56ac
    4074:	04 9a       	cmp	r10,	r4	;
    4076:	fb 23       	jnz	$-8      	;abs 0x406e
    4078:	4c 43       	clr.b	r12		;
    407a:	4d 43       	clr.b	r13		;
    407c:	31 50 8c 01 	add	#396,	r1	;#0x018c
    4080:	34 41       	pop	r4		;
    4082:	3a 41       	pop	r10		;
    4084:	30 41       	ret			

00004086 <burnStack>:
    4086:	0a 12       	push	r10		;
    4088:	31 80 80 00 	sub	#128,	r1	;#0x0080
    408c:	0a 4c       	mov	r12,	r10	;
    408e:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    4092:	4d 43       	clr.b	r13		;
    4094:	0c 41       	mov	r1,	r12	;
    4096:	b0 12 c8 56 	call	#22216		;#0x56c8
    409a:	0c 4a       	mov	r10,	r12	;
    409c:	3c 50 80 ff 	add	#-128,	r12	;#0xff80
    40a0:	4d 43       	clr.b	r13		;
    40a2:	0d 9c       	cmp	r12,	r13	;
    40a4:	02 34       	jge	$+6      	;abs 0x40aa
    40a6:	b0 12 86 40 	call	#16518		;#0x4086

000040aa <.L1>:
    40aa:	31 50 80 00 	add	#128,	r1	;#0x0080
    40ae:	3a 41       	pop	r10		;
    40b0:	30 41       	ret			

000040b2 <sha256_init>:
    40b2:	8c 43 00 00 	mov	#0,	0(r12)	;r3 As==00
    40b6:	8c 43 02 00 	mov	#0,	2(r12)	;r3 As==00
    40ba:	8c 43 04 00 	mov	#0,	4(r12)	;r3 As==00
    40be:	8c 43 06 00 	mov	#0,	6(r12)	;r3 As==00
    40c2:	bc 40 67 e6 	mov	#-6553,	8(r12)	;#0xe667
    40c6:	08 00 
    40c8:	bc 40 09 6a 	mov	#27145,	10(r12)	;#0x6a09, 0x000a
    40cc:	0a 00 
    40ce:	bc 40 85 ae 	mov	#-20859,12(r12)	;#0xae85, 0x000c
    40d2:	0c 00 
    40d4:	bc 40 67 bb 	mov	#-17561,14(r12)	;#0xbb67, 0x000e
    40d8:	0e 00 
    40da:	bc 40 72 f3 	mov	#-3214,	16(r12)	;#0xf372, 0x0010
    40de:	10 00 
    40e0:	bc 40 6e 3c 	mov	#15470,	18(r12)	;#0x3c6e, 0x0012
    40e4:	12 00 
    40e6:	bc 40 3a f5 	mov	#-2758,	20(r12)	;#0xf53a, 0x0014
    40ea:	14 00 
    40ec:	bc 40 4f a5 	mov	#-23217,22(r12)	;#0xa54f, 0x0016
    40f0:	16 00 
    40f2:	bc 40 7f 52 	mov	#21119,	24(r12)	;#0x527f, 0x0018
    40f6:	18 00 
    40f8:	bc 40 0e 51 	mov	#20750,	26(r12)	;#0x510e, 0x001a
    40fc:	1a 00 
    40fe:	bc 40 8c 68 	mov	#26764,	28(r12)	;#0x688c, 0x001c
    4102:	1c 00 
    4104:	bc 40 05 9b 	mov	#-25851,30(r12)	;#0x9b05, 0x001e
    4108:	1e 00 
    410a:	bc 40 ab d9 	mov	#-9813,	32(r12)	;#0xd9ab, 0x0020
    410e:	20 00 
    4110:	bc 40 83 1f 	mov	#8067,	34(r12)	;#0x1f83, 0x0022
    4114:	22 00 
    4116:	bc 40 19 cd 	mov	#-13031,36(r12)	;#0xcd19, 0x0024
    411a:	24 00 
    411c:	bc 40 e0 5b 	mov	#23520,	38(r12)	;#0x5be0, 0x0026
    4120:	26 00 
    4122:	8c 43 28 00 	mov	#0,	40(r12)	;r3 As==00, 0x0028
    4126:	8c 43 2a 00 	mov	#0,	42(r12)	;r3 As==00, 0x002a
    412a:	30 41       	ret			

0000412c <sha256_update>:
    412c:	0a 12       	push	r10		;
    412e:	08 12       	push	r8		;
    4130:	07 12       	push	r7		;
    4132:	06 12       	push	r6		;
    4134:	05 12       	push	r5		;
    4136:	04 12       	push	r4		;
    4138:	31 80 52 01 	sub	#338,	r1	;#0x0152
    413c:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    4140:	81 4d 30 00 	mov	r13,	48(r1)	; 0x0030
    4144:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    4148:	81 4f 28 00 	mov	r15,	40(r1)	; 0x0028
    414c:	0c 4e       	mov	r14,	r12	;
    414e:	0c df       	bis	r15,	r12	;
    4150:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4154:	0c 93       	cmp	#0,	r12	;r3 As==00
    4156:	62 20       	jnz	$+198    	;abs 0x421c
    4158:	30 40 10 54 	br	#0x5410		;

0000415c <.L32>:
    415c:	17 91 28 00 	cmp	40(r1),	r7	;0x00028
    4160:	02 20       	jnz	$+6      	;abs 0x4166
    4162:	30 40 22 54 	br	#0x5422		;

00004166 <.L8>:
    4166:	0a 46       	mov	r6,	r10	;
    4168:	3c 50 2c 00 	add	#44,	r12	;#0x002c
    416c:	0e 46       	mov	r6,	r14	;
    416e:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    4172:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    4176:	b0 12 b6 56 	call	#22198		;#0x56b6
    417a:	0c 46       	mov	r6,	r12	;
    417c:	0d 47       	mov	r7,	r13	;
    417e:	0c 5c       	rla	r12		;
    4180:	0d 6d       	rlc	r13		;
    4182:	0c 5c       	rla	r12		;
    4184:	0d 6d       	rlc	r13		;
    4186:	0c 5c       	rla	r12		;
    4188:	0d 6d       	rlc	r13		;
    418a:	04 4d       	mov	r13,	r4	;
    418c:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    4190:	1d 48 02 00 	mov	2(r8),	r13	;
    4194:	05 48       	mov	r8,	r5	;
    4196:	18 48 04 00 	mov	4(r8),	r8	;
    419a:	0e 45       	mov	r5,	r14	;
    419c:	15 45 06 00 	mov	6(r5),	r5	;
    41a0:	0f 4c       	mov	r12,	r15	;
    41a2:	2f 5e       	add	@r14,	r15	;
    41a4:	5e 43       	mov.b	#1,	r14	;r3 As==01
    41a6:	0f 9c       	cmp	r12,	r15	;
    41a8:	01 28       	jnc	$+4      	;abs 0x41ac
    41aa:	4e 43       	clr.b	r14		;

000041ac <.L10>:
    41ac:	0d 54       	add	r4,	r13	;
    41ae:	5c 43       	mov.b	#1,	r12	;r3 As==01
    41b0:	0d 94       	cmp	r4,	r13	;
    41b2:	01 28       	jnc	$+4      	;abs 0x41b6
    41b4:	4c 43       	clr.b	r12		;

000041b6 <.L11>:
    41b6:	0e 5d       	add	r13,	r14	;
    41b8:	54 43       	mov.b	#1,	r4	;r3 As==01
    41ba:	0e 9d       	cmp	r13,	r14	;
    41bc:	01 28       	jnc	$+4      	;abs 0x41c0
    41be:	44 43       	clr.b	r4		;

000041c0 <.L12>:
    41c0:	0c d4       	bis	r4,	r12	;
    41c2:	4d 43       	clr.b	r13		;
    41c4:	0c 58       	add	r8,	r12	;
    41c6:	54 43       	mov.b	#1,	r4	;r3 As==01
    41c8:	0c 98       	cmp	r8,	r12	;
    41ca:	01 28       	jnc	$+4      	;abs 0x41ce
    41cc:	44 43       	clr.b	r4		;

000041ce <.L14>:
    41ce:	0d d4       	bis	r4,	r13	;
    41d0:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    41d4:	88 4f 00 00 	mov	r15,	0(r8)	;
    41d8:	88 4e 02 00 	mov	r14,	2(r8)	;
    41dc:	88 4c 04 00 	mov	r12,	4(r8)	;
    41e0:	0d 55       	add	r5,	r13	;
    41e2:	88 4d 06 00 	mov	r13,	6(r8)	;
    41e6:	0c 46       	mov	r6,	r12	;
    41e8:	1c 58 28 00 	add	40(r8),	r12	;0x00028
    41ec:	1d 48 2a 00 	mov	42(r8),	r13	;0x0002a
    41f0:	0d 67       	addc	r7,	r13	;
    41f2:	88 4c 28 00 	mov	r12,	40(r8)	; 0x0028
    41f6:	88 4d 2a 00 	mov	r13,	42(r8)	; 0x002a
    41fa:	81 5a 30 00 	add	r10,	48(r1)	; 0x0030
    41fe:	81 86 26 00 	sub	r6,	38(r1)	; 0x0026
    4202:	81 77 28 00 	subc	r7,	40(r1)	; 0x0028
    4206:	3c 90 40 00 	cmp	#64,	r12	;#0x0040
    420a:	1c 24       	jz	$+58     	;abs 0x4244

0000420c <.L15>:
    420c:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4210:	1c d1 28 00 	bis	40(r1),	r12	;0x00028
    4214:	0c 93       	cmp	#0,	r12	;r3 As==00
    4216:	02 20       	jnz	$+6      	;abs 0x421c
    4218:	30 40 0a 54 	br	#0x540a		;

0000421c <.L6>:
    421c:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
    4220:	1c 45 28 00 	mov	40(r5),	r12	;0x00028
    4224:	1d 45 2a 00 	mov	42(r5),	r13	;0x0002a
    4228:	76 40 40 00 	mov.b	#64,	r6	;#0x0040
    422c:	47 43       	clr.b	r7		;
    422e:	06 8c       	sub	r12,	r6	;
    4230:	07 7d       	subc	r13,	r7	;
    4232:	1e 41 28 00 	mov	40(r1),	r14	;0x00028
    4236:	0e 97       	cmp	r7,	r14	;
    4238:	91 2f       	jc	$-220    	;abs 0x415c
    423a:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    423e:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    4242:	91 3f       	jmp	$-220    	;abs 0x4166

00004244 <.L30>:
    4244:	0d 93       	cmp	#0,	r13	;r3 As==00
    4246:	e2 23       	jnz	$-58     	;abs 0x420c
    4248:	0f 48       	mov	r8,	r15	;
    424a:	3f 50 2c 00 	add	#44,	r15	;#0x002c
    424e:	0c 41       	mov	r1,	r12	;
    4250:	3c 50 52 00 	add	#82,	r12	;#0x0052
    4254:	07 41       	mov	r1,	r7	;
    4256:	37 50 92 00 	add	#146,	r7	;#0x0092

0000425a <.L16>:
    425a:	2d 4f       	mov	@r15,	r13	;
    425c:	1e 4f 02 00 	mov	2(r15),	r14	;
    4260:	2f 52       	add	#4,	r15	;r2 As==10
    4262:	2c 52       	add	#4,	r12	;r2 As==10
    4264:	08 4e       	mov	r14,	r8	;
    4266:	08 58       	rla	r8		;
    4268:	08 58       	rla	r8		;
    426a:	08 58       	rla	r8		;
    426c:	08 58       	rla	r8		;
    426e:	08 58       	rla	r8		;
    4270:	08 58       	rla	r8		;
    4272:	08 58       	rla	r8		;
    4274:	08 58       	rla	r8		;
    4276:	0a 4d       	mov	r13,	r10	;
    4278:	0a 5a       	rla	r10		;
    427a:	0a 5a       	rla	r10		;
    427c:	0a 5a       	rla	r10		;
    427e:	0a 5a       	rla	r10		;
    4280:	0a 5a       	rla	r10		;
    4282:	0a 5a       	rla	r10		;
    4284:	0a 5a       	rla	r10		;
    4286:	0a 5a       	rla	r10		;
    4288:	12 c3       	clrc			
    428a:	0e 10       	rrc	r14		;
    428c:	12 c3       	clrc			
    428e:	0e 10       	rrc	r14		;
    4290:	12 c3       	clrc			
    4292:	0e 10       	rrc	r14		;
    4294:	12 c3       	clrc			
    4296:	0e 10       	rrc	r14		;
    4298:	12 c3       	clrc			
    429a:	0e 10       	rrc	r14		;
    429c:	12 c3       	clrc			
    429e:	0e 10       	rrc	r14		;
    42a0:	12 c3       	clrc			
    42a2:	0e 10       	rrc	r14		;
    42a4:	12 c3       	clrc			
    42a6:	0e 10       	rrc	r14		;
    42a8:	12 c3       	clrc			
    42aa:	0d 10       	rrc	r13		;
    42ac:	12 c3       	clrc			
    42ae:	0d 10       	rrc	r13		;
    42b0:	12 c3       	clrc			
    42b2:	0d 10       	rrc	r13		;
    42b4:	12 c3       	clrc			
    42b6:	0d 10       	rrc	r13		;
    42b8:	12 c3       	clrc			
    42ba:	0d 10       	rrc	r13		;
    42bc:	12 c3       	clrc			
    42be:	0d 10       	rrc	r13		;
    42c0:	12 c3       	clrc			
    42c2:	0d 10       	rrc	r13		;
    42c4:	12 c3       	clrc			
    42c6:	0d 10       	rrc	r13		;
    42c8:	08 de       	bis	r14,	r8	;
    42ca:	8c 48 fc ff 	mov	r8,	-4(r12)	; 0xfffc
    42ce:	0a dd       	bis	r13,	r10	;
    42d0:	8c 4a fe ff 	mov	r10,	-2(r12)	; 0xfffe
    42d4:	0c 97       	cmp	r7,	r12	;
    42d6:	c1 23       	jnz	$-124    	;abs 0x425a
    42d8:	0a 41       	mov	r1,	r10	;
    42da:	3a 50 52 00 	add	#82,	r10	;#0x0052
    42de:	0c 41       	mov	r1,	r12	;
    42e0:	3c 50 12 01 	add	#274,	r12	;#0x0112
    42e4:	81 4c 00 00 	mov	r12,	0(r1)	;

000042e8 <.L17>:
    42e8:	1e 4a 38 00 	mov	56(r10),r14	;0x00038
    42ec:	1f 4a 3a 00 	mov	58(r10),r15	;0x0003a
    42f0:	17 4a 26 00 	mov	38(r10),r7	;0x00026
    42f4:	1c 4a 04 00 	mov	4(r10),	r12	;
    42f8:	1d 4a 06 00 	mov	6(r10),	r13	;
    42fc:	06 4e       	mov	r14,	r6	;
    42fe:	12 c3       	clrc			
    4300:	06 10       	rrc	r6		;
    4302:	08 4f       	mov	r15,	r8	;
    4304:	08 58       	rla	r8		;
    4306:	08 58       	rla	r8		;
    4308:	08 58       	rla	r8		;
    430a:	08 58       	rla	r8		;
    430c:	08 58       	rla	r8		;
    430e:	08 58       	rla	r8		;
    4310:	08 58       	rla	r8		;
    4312:	08 58       	rla	r8		;
    4314:	08 58       	rla	r8		;
    4316:	08 58       	rla	r8		;
    4318:	08 58       	rla	r8		;
    431a:	08 58       	rla	r8		;
    431c:	08 58       	rla	r8		;
    431e:	08 58       	rla	r8		;
    4320:	08 58       	rla	r8		;
    4322:	08 d6       	bis	r6,	r8	;
    4324:	04 4f       	mov	r15,	r4	;
    4326:	12 c3       	clrc			
    4328:	04 10       	rrc	r4		;
    432a:	06 4e       	mov	r14,	r6	;
    432c:	06 56       	rla	r6		;
    432e:	06 56       	rla	r6		;
    4330:	06 56       	rla	r6		;
    4332:	06 56       	rla	r6		;
    4334:	06 56       	rla	r6		;
    4336:	06 56       	rla	r6		;
    4338:	06 56       	rla	r6		;
    433a:	06 56       	rla	r6		;
    433c:	06 56       	rla	r6		;
    433e:	06 56       	rla	r6		;
    4340:	06 56       	rla	r6		;
    4342:	06 56       	rla	r6		;
    4344:	06 56       	rla	r6		;
    4346:	06 56       	rla	r6		;
    4348:	06 56       	rla	r6		;
    434a:	04 d6       	bis	r6,	r4	;
    434c:	05 4e       	mov	r14,	r5	;
    434e:	12 c3       	clrc			
    4350:	05 10       	rrc	r5		;
    4352:	12 c3       	clrc			
    4354:	05 10       	rrc	r5		;
    4356:	12 c3       	clrc			
    4358:	05 10       	rrc	r5		;
    435a:	06 4f       	mov	r15,	r6	;
    435c:	06 56       	rla	r6		;
    435e:	06 56       	rla	r6		;
    4360:	06 56       	rla	r6		;
    4362:	06 56       	rla	r6		;
    4364:	06 56       	rla	r6		;
    4366:	06 56       	rla	r6		;
    4368:	06 56       	rla	r6		;
    436a:	06 56       	rla	r6		;
    436c:	06 56       	rla	r6		;
    436e:	06 56       	rla	r6		;
    4370:	06 56       	rla	r6		;
    4372:	06 56       	rla	r6		;
    4374:	06 56       	rla	r6		;
    4376:	05 d6       	bis	r6,	r5	;
    4378:	06 4f       	mov	r15,	r6	;
    437a:	12 c3       	clrc			
    437c:	06 10       	rrc	r6		;
    437e:	12 c3       	clrc			
    4380:	06 10       	rrc	r6		;
    4382:	12 c3       	clrc			
    4384:	06 10       	rrc	r6		;
    4386:	0b 4e       	mov	r14,	r11	;
    4388:	0b 5b       	rla	r11		;
    438a:	0b 5b       	rla	r11		;
    438c:	0b 5b       	rla	r11		;
    438e:	0b 5b       	rla	r11		;
    4390:	0b 5b       	rla	r11		;
    4392:	0b 5b       	rla	r11		;
    4394:	0b 5b       	rla	r11		;
    4396:	0b 5b       	rla	r11		;
    4398:	0b 5b       	rla	r11		;
    439a:	0b 5b       	rla	r11		;
    439c:	0b 5b       	rla	r11		;
    439e:	0b 5b       	rla	r11		;
    43a0:	0b 5b       	rla	r11		;
    43a2:	06 db       	bis	r11,	r6	;
    43a4:	06 e4       	xor	r4,	r6	;
    43a6:	08 e5       	xor	r5,	r8	;
    43a8:	04 4e       	mov	r14,	r4	;
    43aa:	05 4f       	mov	r15,	r5	;
    43ac:	12 c3       	clrc			
    43ae:	05 10       	rrc	r5		;
    43b0:	04 10       	rrc	r4		;
    43b2:	12 c3       	clrc			
    43b4:	05 10       	rrc	r5		;
    43b6:	04 10       	rrc	r4		;
    43b8:	12 c3       	clrc			
    43ba:	05 10       	rrc	r5		;
    43bc:	04 10       	rrc	r4		;
    43be:	12 c3       	clrc			
    43c0:	05 10       	rrc	r5		;
    43c2:	04 10       	rrc	r4		;
    43c4:	12 c3       	clrc			
    43c6:	05 10       	rrc	r5		;
    43c8:	04 10       	rrc	r4		;
    43ca:	12 c3       	clrc			
    43cc:	05 10       	rrc	r5		;
    43ce:	04 10       	rrc	r4		;
    43d0:	12 c3       	clrc			
    43d2:	05 10       	rrc	r5		;
    43d4:	04 10       	rrc	r4		;
    43d6:	12 c3       	clrc			
    43d8:	05 10       	rrc	r5		;
    43da:	04 10       	rrc	r4		;
    43dc:	12 c3       	clrc			
    43de:	05 10       	rrc	r5		;
    43e0:	04 10       	rrc	r4		;
    43e2:	12 c3       	clrc			
    43e4:	05 10       	rrc	r5		;
    43e6:	04 10       	rrc	r4		;
    43e8:	0e 44       	mov	r4,	r14	;
    43ea:	0e e6       	xor	r6,	r14	;
    43ec:	0f 45       	mov	r5,	r15	;
    43ee:	0f e8       	xor	r8,	r15	;
    43f0:	18 4a 24 00 	mov	36(r10),r8	;0x00024
    43f4:	38 5a       	add	@r10+,	r8	;
    43f6:	37 6a       	addc	@r10+,	r7	;
    43f8:	0e 58       	add	r8,	r14	;
    43fa:	0f 67       	addc	r7,	r15	;
    43fc:	07 4d       	mov	r13,	r7	;
    43fe:	07 57       	rla	r7		;
    4400:	07 57       	rla	r7		;
    4402:	07 57       	rla	r7		;
    4404:	07 57       	rla	r7		;
    4406:	07 57       	rla	r7		;
    4408:	07 57       	rla	r7		;
    440a:	07 57       	rla	r7		;
    440c:	07 57       	rla	r7		;
    440e:	07 57       	rla	r7		;
    4410:	08 4c       	mov	r12,	r8	;
    4412:	12 c3       	clrc			
    4414:	08 10       	rrc	r8		;
    4416:	12 c3       	clrc			
    4418:	08 10       	rrc	r8		;
    441a:	12 c3       	clrc			
    441c:	08 10       	rrc	r8		;
    441e:	12 c3       	clrc			
    4420:	08 10       	rrc	r8		;
    4422:	12 c3       	clrc			
    4424:	08 10       	rrc	r8		;
    4426:	12 c3       	clrc			
    4428:	08 10       	rrc	r8		;
    442a:	12 c3       	clrc			
    442c:	08 10       	rrc	r8		;
    442e:	08 d7       	bis	r7,	r8	;
    4430:	05 4c       	mov	r12,	r5	;
    4432:	05 55       	rla	r5		;
    4434:	05 55       	rla	r5		;
    4436:	05 55       	rla	r5		;
    4438:	05 55       	rla	r5		;
    443a:	05 55       	rla	r5		;
    443c:	05 55       	rla	r5		;
    443e:	05 55       	rla	r5		;
    4440:	05 55       	rla	r5		;
    4442:	05 55       	rla	r5		;
    4444:	07 4d       	mov	r13,	r7	;
    4446:	12 c3       	clrc			
    4448:	07 10       	rrc	r7		;
    444a:	12 c3       	clrc			
    444c:	07 10       	rrc	r7		;
    444e:	12 c3       	clrc			
    4450:	07 10       	rrc	r7		;
    4452:	12 c3       	clrc			
    4454:	07 10       	rrc	r7		;
    4456:	12 c3       	clrc			
    4458:	07 10       	rrc	r7		;
    445a:	12 c3       	clrc			
    445c:	07 10       	rrc	r7		;
    445e:	12 c3       	clrc			
    4460:	07 10       	rrc	r7		;
    4462:	05 d7       	bis	r7,	r5	;
    4464:	06 4c       	mov	r12,	r6	;
    4466:	12 c3       	clrc			
    4468:	06 10       	rrc	r6		;
    446a:	12 c3       	clrc			
    446c:	06 10       	rrc	r6		;
    446e:	07 4d       	mov	r13,	r7	;
    4470:	07 57       	rla	r7		;
    4472:	07 57       	rla	r7		;
    4474:	07 57       	rla	r7		;
    4476:	07 57       	rla	r7		;
    4478:	07 57       	rla	r7		;
    447a:	07 57       	rla	r7		;
    447c:	07 57       	rla	r7		;
    447e:	07 57       	rla	r7		;
    4480:	07 57       	rla	r7		;
    4482:	07 57       	rla	r7		;
    4484:	07 57       	rla	r7		;
    4486:	07 57       	rla	r7		;
    4488:	07 57       	rla	r7		;
    448a:	07 57       	rla	r7		;
    448c:	07 d6       	bis	r6,	r7	;
    448e:	06 4d       	mov	r13,	r6	;
    4490:	12 c3       	clrc			
    4492:	06 10       	rrc	r6		;
    4494:	12 c3       	clrc			
    4496:	06 10       	rrc	r6		;
    4498:	04 4c       	mov	r12,	r4	;
    449a:	04 54       	rla	r4		;
    449c:	04 54       	rla	r4		;
    449e:	04 54       	rla	r4		;
    44a0:	04 54       	rla	r4		;
    44a2:	04 54       	rla	r4		;
    44a4:	04 54       	rla	r4		;
    44a6:	04 54       	rla	r4		;
    44a8:	04 54       	rla	r4		;
    44aa:	04 54       	rla	r4		;
    44ac:	04 54       	rla	r4		;
    44ae:	04 54       	rla	r4		;
    44b0:	04 54       	rla	r4		;
    44b2:	04 54       	rla	r4		;
    44b4:	04 54       	rla	r4		;
    44b6:	06 d4       	bis	r4,	r6	;
    44b8:	08 e6       	xor	r6,	r8	;
    44ba:	05 e7       	xor	r7,	r5	;
    44bc:	06 4c       	mov	r12,	r6	;
    44be:	07 4d       	mov	r13,	r7	;
    44c0:	12 c3       	clrc			
    44c2:	07 10       	rrc	r7		;
    44c4:	06 10       	rrc	r6		;
    44c6:	12 c3       	clrc			
    44c8:	07 10       	rrc	r7		;
    44ca:	06 10       	rrc	r6		;
    44cc:	12 c3       	clrc			
    44ce:	07 10       	rrc	r7		;
    44d0:	06 10       	rrc	r6		;
    44d2:	0d 48       	mov	r8,	r13	;
    44d4:	0d e6       	xor	r6,	r13	;
    44d6:	0c 45       	mov	r5,	r12	;
    44d8:	0c e7       	xor	r7,	r12	;
    44da:	0e 5d       	add	r13,	r14	;
    44dc:	8a 4e 3c 00 	mov	r14,	60(r10)	; 0x003c
    44e0:	0f 6c       	addc	r12,	r15	;
    44e2:	8a 4f 3e 00 	mov	r15,	62(r10)	; 0x003e
    44e6:	2a 91       	cmp	@r1,	r10	;
    44e8:	ff 22       	jnz	$-512    	;abs 0x42e8
    44ea:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
    44ee:	91 45 08 00 	mov	8(r5),	50(r1)	; 0x0032
    44f2:	32 00 
    44f4:	91 45 0a 00 	mov	10(r5),	66(r1)	;0x0000a, 0x0042
    44f8:	42 00 
    44fa:	91 45 0c 00 	mov	12(r5),	52(r1)	;0x0000c, 0x0034
    44fe:	34 00 
    4500:	91 45 0e 00 	mov	14(r5),	68(r1)	;0x0000e, 0x0044
    4504:	44 00 
    4506:	91 45 10 00 	mov	16(r5),	54(r1)	;0x00010, 0x0036
    450a:	36 00 
    450c:	91 45 12 00 	mov	18(r5),	70(r1)	;0x00012, 0x0046
    4510:	46 00 
    4512:	91 45 14 00 	mov	20(r5),	56(r1)	;0x00014, 0x0038
    4516:	38 00 
    4518:	91 45 16 00 	mov	22(r5),	72(r1)	;0x00016, 0x0048
    451c:	48 00 
    451e:	91 45 18 00 	mov	24(r5),	58(r1)	;0x00018, 0x003a
    4522:	3a 00 
    4524:	91 45 1a 00 	mov	26(r5),	74(r1)	;0x0001a, 0x004a
    4528:	4a 00 
    452a:	91 45 1c 00 	mov	28(r5),	60(r1)	;0x0001c, 0x003c
    452e:	3c 00 
    4530:	91 45 1e 00 	mov	30(r5),	76(r1)	;0x0001e, 0x004c
    4534:	4c 00 
    4536:	91 45 20 00 	mov	32(r5),	62(r1)	;0x00020, 0x003e
    453a:	3e 00 
    453c:	91 45 22 00 	mov	34(r5),	78(r1)	;0x00022, 0x004e
    4540:	4e 00 
    4542:	91 45 24 00 	mov	36(r5),	64(r1)	;0x00024, 0x0040
    4546:	40 00 
    4548:	91 45 26 00 	mov	38(r5),	80(r1)	;0x00026, 0x0050
    454c:	50 00 
    454e:	91 41 38 00 	mov	56(r1),	0(r1)	;0x00038
    4552:	00 00 
    4554:	91 41 48 00 	mov	72(r1),	14(r1)	;0x00048, 0x000e
    4558:	0e 00 
    455a:	91 41 36 00 	mov	54(r1),	2(r1)	;0x00036
    455e:	02 00 
    4560:	91 41 46 00 	mov	70(r1),	16(r1)	;0x00046, 0x0010
    4564:	10 00 
    4566:	91 41 34 00 	mov	52(r1),	4(r1)	;0x00034
    456a:	04 00 
    456c:	91 41 44 00 	mov	68(r1),	18(r1)	;0x00044, 0x0012
    4570:	12 00 
    4572:	91 41 32 00 	mov	50(r1),	6(r1)	;0x00032
    4576:	06 00 
    4578:	91 41 42 00 	mov	66(r1),	20(r1)	;0x00042, 0x0014
    457c:	14 00 
    457e:	91 41 3e 00 	mov	62(r1),	10(r1)	;0x0003e, 0x000a
    4582:	0a 00 
    4584:	91 41 4e 00 	mov	78(r1),	24(r1)	;0x0004e, 0x0018
    4588:	18 00 
    458a:	91 41 3c 00 	mov	60(r1),	12(r1)	;0x0003c, 0x000c
    458e:	0c 00 
    4590:	91 41 4c 00 	mov	76(r1),	26(r1)	;0x0004c, 0x001a
    4594:	1a 00 
    4596:	91 41 40 00 	mov	64(r1),	8(r1)	;0x00040
    459a:	08 00 
    459c:	91 41 50 00 	mov	80(r1),	22(r1)	;0x00050, 0x0016
    45a0:	16 00 
    45a2:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    45a6:	1f 41 4a 00 	mov	74(r1),	r15	;0x0004a
    45aa:	b1 40 a5 db 	mov	#-9307,	36(r1)	;#0xdba5, 0x0024
    45ae:	24 00 
    45b0:	b1 40 b5 e9 	mov	#-5707,	46(r1)	;#0xe9b5, 0x002e
    45b4:	2e 00 
    45b6:	b1 40 cf fb 	mov	#-1073,	34(r1)	;#0xfbcf, 0x0022
    45ba:	22 00 
    45bc:	b1 40 c0 b5 	mov	#-19008,44(r1)	;#0xb5c0, 0x002c
    45c0:	2c 00 
    45c2:	b1 40 91 44 	mov	#17553,	32(r1)	;#0x4491, 0x0020
    45c6:	20 00 
    45c8:	b1 40 37 71 	mov	#28983,	42(r1)	;#0x7137, 0x002a
    45cc:	2a 00 
    45ce:	3a 40 98 2f 	mov	#12184,	r10	;#0x2f98
    45d2:	38 40 8a 42 	mov	#17034,	r8	;#0x428a
    45d6:	0e 41       	mov	r1,	r14	;
    45d8:	3e 50 52 00 	add	#82,	r14	;#0x0052
    45dc:	b1 40 66 57 	mov	#22374,	28(r1)	;#0x5766, 0x001c
    45e0:	1c 00 
    45e2:	04 4a       	mov	r10,	r4	;
    45e4:	05 48       	mov	r8,	r5	;
    45e6:	17 3c       	jmp	$+48     	;abs 0x4616

000045e8 <.L33>:
    45e8:	17 41 1c 00 	mov	28(r1),	r7	;0x0001c
    45ec:	24 47       	mov	@r7,	r4	;
    45ee:	15 47 02 00 	mov	2(r7),	r5	;
    45f2:	91 47 04 00 	mov	4(r7),	32(r1)	; 0x0020
    45f6:	20 00 
    45f8:	91 47 06 00 	mov	6(r7),	42(r1)	; 0x002a
    45fc:	2a 00 
    45fe:	91 47 08 00 	mov	8(r7),	34(r1)	; 0x0022
    4602:	22 00 
    4604:	91 47 0a 00 	mov	10(r7),	44(r1)	;0x0000a, 0x002c
    4608:	2c 00 
    460a:	91 47 0c 00 	mov	12(r7),	36(r1)	;0x0000c, 0x0024
    460e:	24 00 
    4610:	91 47 0e 00 	mov	14(r7),	46(r1)	;0x0000e, 0x002e
    4614:	2e 00 

00004616 <.L19>:
    4616:	0a 4f       	mov	r15,	r10	;
    4618:	0a 5a       	rla	r10		;
    461a:	0a 5a       	rla	r10		;
    461c:	0a 5a       	rla	r10		;
    461e:	0a 5a       	rla	r10		;
    4620:	0a 5a       	rla	r10		;
    4622:	0a 5a       	rla	r10		;
    4624:	0a 5a       	rla	r10		;
    4626:	0a 5a       	rla	r10		;
    4628:	0a 5a       	rla	r10		;
    462a:	0a 5a       	rla	r10		;
    462c:	0c 4d       	mov	r13,	r12	;
    462e:	12 c3       	clrc			
    4630:	0c 10       	rrc	r12		;
    4632:	12 c3       	clrc			
    4634:	0c 10       	rrc	r12		;
    4636:	12 c3       	clrc			
    4638:	0c 10       	rrc	r12		;
    463a:	12 c3       	clrc			
    463c:	0c 10       	rrc	r12		;
    463e:	12 c3       	clrc			
    4640:	0c 10       	rrc	r12		;
    4642:	12 c3       	clrc			
    4644:	0c 10       	rrc	r12		;
    4646:	07 4a       	mov	r10,	r7	;
    4648:	07 dc       	bis	r12,	r7	;
    464a:	06 4d       	mov	r13,	r6	;
    464c:	06 56       	rla	r6		;
    464e:	06 56       	rla	r6		;
    4650:	06 56       	rla	r6		;
    4652:	06 56       	rla	r6		;
    4654:	06 56       	rla	r6		;
    4656:	06 56       	rla	r6		;
    4658:	06 56       	rla	r6		;
    465a:	06 56       	rla	r6		;
    465c:	06 56       	rla	r6		;
    465e:	06 56       	rla	r6		;
    4660:	0c 4f       	mov	r15,	r12	;
    4662:	12 c3       	clrc			
    4664:	0c 10       	rrc	r12		;
    4666:	12 c3       	clrc			
    4668:	0c 10       	rrc	r12		;
    466a:	12 c3       	clrc			
    466c:	0c 10       	rrc	r12		;
    466e:	12 c3       	clrc			
    4670:	0c 10       	rrc	r12		;
    4672:	12 c3       	clrc			
    4674:	0c 10       	rrc	r12		;
    4676:	12 c3       	clrc			
    4678:	0c 10       	rrc	r12		;
    467a:	0c d6       	bis	r6,	r12	;
    467c:	08 4f       	mov	r15,	r8	;
    467e:	08 58       	rla	r8		;
    4680:	08 58       	rla	r8		;
    4682:	08 58       	rla	r8		;
    4684:	08 58       	rla	r8		;
    4686:	08 58       	rla	r8		;
    4688:	0a 4d       	mov	r13,	r10	;
    468a:	12 c3       	clrc			
    468c:	0a 10       	rrc	r10		;
    468e:	12 c3       	clrc			
    4690:	0a 10       	rrc	r10		;
    4692:	12 c3       	clrc			
    4694:	0a 10       	rrc	r10		;
    4696:	12 c3       	clrc			
    4698:	0a 10       	rrc	r10		;
    469a:	12 c3       	clrc			
    469c:	0a 10       	rrc	r10		;
    469e:	12 c3       	clrc			
    46a0:	0a 10       	rrc	r10		;
    46a2:	12 c3       	clrc			
    46a4:	0a 10       	rrc	r10		;
    46a6:	12 c3       	clrc			
    46a8:	0a 10       	rrc	r10		;
    46aa:	12 c3       	clrc			
    46ac:	0a 10       	rrc	r10		;
    46ae:	12 c3       	clrc			
    46b0:	0a 10       	rrc	r10		;
    46b2:	12 c3       	clrc			
    46b4:	0a 10       	rrc	r10		;
    46b6:	0a d8       	bis	r8,	r10	;
    46b8:	08 4d       	mov	r13,	r8	;
    46ba:	08 58       	rla	r8		;
    46bc:	08 58       	rla	r8		;
    46be:	08 58       	rla	r8		;
    46c0:	08 58       	rla	r8		;
    46c2:	08 58       	rla	r8		;
    46c4:	06 4f       	mov	r15,	r6	;
    46c6:	12 c3       	clrc			
    46c8:	06 10       	rrc	r6		;
    46ca:	12 c3       	clrc			
    46cc:	06 10       	rrc	r6		;
    46ce:	12 c3       	clrc			
    46d0:	06 10       	rrc	r6		;
    46d2:	12 c3       	clrc			
    46d4:	06 10       	rrc	r6		;
    46d6:	12 c3       	clrc			
    46d8:	06 10       	rrc	r6		;
    46da:	12 c3       	clrc			
    46dc:	06 10       	rrc	r6		;
    46de:	12 c3       	clrc			
    46e0:	06 10       	rrc	r6		;
    46e2:	12 c3       	clrc			
    46e4:	06 10       	rrc	r6		;
    46e6:	12 c3       	clrc			
    46e8:	06 10       	rrc	r6		;
    46ea:	12 c3       	clrc			
    46ec:	06 10       	rrc	r6		;
    46ee:	12 c3       	clrc			
    46f0:	06 10       	rrc	r6		;
    46f2:	06 d8       	bis	r8,	r6	;
    46f4:	0a e7       	xor	r7,	r10	;
    46f6:	06 ec       	xor	r12,	r6	;
    46f8:	08 4d       	mov	r13,	r8	;
    46fa:	12 c3       	clrc			
    46fc:	08 10       	rrc	r8		;
    46fe:	12 c3       	clrc			
    4700:	08 10       	rrc	r8		;
    4702:	12 c3       	clrc			
    4704:	08 10       	rrc	r8		;
    4706:	12 c3       	clrc			
    4708:	08 10       	rrc	r8		;
    470a:	12 c3       	clrc			
    470c:	08 10       	rrc	r8		;
    470e:	12 c3       	clrc			
    4710:	08 10       	rrc	r8		;
    4712:	12 c3       	clrc			
    4714:	08 10       	rrc	r8		;
    4716:	12 c3       	clrc			
    4718:	08 10       	rrc	r8		;
    471a:	12 c3       	clrc			
    471c:	08 10       	rrc	r8		;
    471e:	0c 4f       	mov	r15,	r12	;
    4720:	0c 5c       	rla	r12		;
    4722:	0c 5c       	rla	r12		;
    4724:	0c 5c       	rla	r12		;
    4726:	0c 5c       	rla	r12		;
    4728:	0c 5c       	rla	r12		;
    472a:	0c 5c       	rla	r12		;
    472c:	0c 5c       	rla	r12		;
    472e:	0c d8       	bis	r8,	r12	;
    4730:	07 4f       	mov	r15,	r7	;
    4732:	12 c3       	clrc			
    4734:	07 10       	rrc	r7		;
    4736:	12 c3       	clrc			
    4738:	07 10       	rrc	r7		;
    473a:	12 c3       	clrc			
    473c:	07 10       	rrc	r7		;
    473e:	12 c3       	clrc			
    4740:	07 10       	rrc	r7		;
    4742:	12 c3       	clrc			
    4744:	07 10       	rrc	r7		;
    4746:	12 c3       	clrc			
    4748:	07 10       	rrc	r7		;
    474a:	12 c3       	clrc			
    474c:	07 10       	rrc	r7		;
    474e:	12 c3       	clrc			
    4750:	07 10       	rrc	r7		;
    4752:	12 c3       	clrc			
    4754:	07 10       	rrc	r7		;
    4756:	08 4d       	mov	r13,	r8	;
    4758:	08 58       	rla	r8		;
    475a:	08 58       	rla	r8		;
    475c:	08 58       	rla	r8		;
    475e:	08 58       	rla	r8		;
    4760:	08 58       	rla	r8		;
    4762:	08 58       	rla	r8		;
    4764:	08 58       	rla	r8		;
    4766:	07 d8       	bis	r8,	r7	;
    4768:	0a e7       	xor	r7,	r10	;
    476a:	0c e6       	xor	r6,	r12	;
    476c:	1b 41 0c 00 	mov	12(r1),	r11	;0x0000c
    4770:	1b e1 0a 00 	xor	10(r1),	r11	;0x0000a
    4774:	16 41 1a 00 	mov	26(r1),	r6	;0x0001a
    4778:	16 e1 18 00 	xor	24(r1),	r6	;0x00018
    477c:	0b fd       	and	r13,	r11	;
    477e:	06 ff       	and	r15,	r6	;
    4780:	1b e1 0a 00 	xor	10(r1),	r11	;0x0000a
    4784:	16 e1 18 00 	xor	24(r1),	r6	;0x00018
    4788:	0a 5b       	add	r11,	r10	;
    478a:	0c 66       	addc	r6,	r12	;
    478c:	2a 5e       	add	@r14,	r10	;
    478e:	18 4e 02 00 	mov	2(r14),	r8	;
    4792:	08 6c       	addc	r12,	r8	;
    4794:	1a 51 08 00 	add	8(r1),	r10	;
    4798:	18 61 16 00 	addc	22(r1),	r8	;0x00016
    479c:	0a 54       	add	r4,	r10	;
    479e:	08 65       	addc	r5,	r8	;
    47a0:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    47a4:	05 55       	rla	r5		;
    47a6:	05 55       	rla	r5		;
    47a8:	05 55       	rla	r5		;
    47aa:	05 55       	rla	r5		;
    47ac:	05 55       	rla	r5		;
    47ae:	05 55       	rla	r5		;
    47b0:	05 55       	rla	r5		;
    47b2:	05 55       	rla	r5		;
    47b4:	05 55       	rla	r5		;
    47b6:	05 55       	rla	r5		;
    47b8:	05 55       	rla	r5		;
    47ba:	05 55       	rla	r5		;
    47bc:	05 55       	rla	r5		;
    47be:	05 55       	rla	r5		;
    47c0:	1c 41 06 00 	mov	6(r1),	r12	;
    47c4:	12 c3       	clrc			
    47c6:	0c 10       	rrc	r12		;
    47c8:	12 c3       	clrc			
    47ca:	0c 10       	rrc	r12		;
    47cc:	05 dc       	bis	r12,	r5	;
    47ce:	17 41 06 00 	mov	6(r1),	r7	;
    47d2:	07 57       	rla	r7		;
    47d4:	07 57       	rla	r7		;
    47d6:	07 57       	rla	r7		;
    47d8:	07 57       	rla	r7		;
    47da:	07 57       	rla	r7		;
    47dc:	07 57       	rla	r7		;
    47de:	07 57       	rla	r7		;
    47e0:	07 57       	rla	r7		;
    47e2:	07 57       	rla	r7		;
    47e4:	07 57       	rla	r7		;
    47e6:	07 57       	rla	r7		;
    47e8:	07 57       	rla	r7		;
    47ea:	07 57       	rla	r7		;
    47ec:	07 57       	rla	r7		;
    47ee:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    47f2:	12 c3       	clrc			
    47f4:	0c 10       	rrc	r12		;
    47f6:	12 c3       	clrc			
    47f8:	0c 10       	rrc	r12		;
    47fa:	06 47       	mov	r7,	r6	;
    47fc:	06 dc       	bis	r12,	r6	;
    47fe:	17 41 14 00 	mov	20(r1),	r7	;0x00014
    4802:	07 57       	rla	r7		;
    4804:	07 57       	rla	r7		;
    4806:	07 57       	rla	r7		;
    4808:	1c 41 06 00 	mov	6(r1),	r12	;
    480c:	12 c3       	clrc			
    480e:	0c 10       	rrc	r12		;
    4810:	12 c3       	clrc			
    4812:	0c 10       	rrc	r12		;
    4814:	12 c3       	clrc			
    4816:	0c 10       	rrc	r12		;
    4818:	12 c3       	clrc			
    481a:	0c 10       	rrc	r12		;
    481c:	12 c3       	clrc			
    481e:	0c 10       	rrc	r12		;
    4820:	12 c3       	clrc			
    4822:	0c 10       	rrc	r12		;
    4824:	12 c3       	clrc			
    4826:	0c 10       	rrc	r12		;
    4828:	12 c3       	clrc			
    482a:	0c 10       	rrc	r12		;
    482c:	12 c3       	clrc			
    482e:	0c 10       	rrc	r12		;
    4830:	12 c3       	clrc			
    4832:	0c 10       	rrc	r12		;
    4834:	12 c3       	clrc			
    4836:	0c 10       	rrc	r12		;
    4838:	12 c3       	clrc			
    483a:	0c 10       	rrc	r12		;
    483c:	12 c3       	clrc			
    483e:	0c 10       	rrc	r12		;
    4840:	0c d7       	bis	r7,	r12	;
    4842:	14 41 06 00 	mov	6(r1),	r4	;
    4846:	04 54       	rla	r4		;
    4848:	04 54       	rla	r4		;
    484a:	04 54       	rla	r4		;
    484c:	17 41 14 00 	mov	20(r1),	r7	;0x00014
    4850:	12 c3       	clrc			
    4852:	07 10       	rrc	r7		;
    4854:	12 c3       	clrc			
    4856:	07 10       	rrc	r7		;
    4858:	12 c3       	clrc			
    485a:	07 10       	rrc	r7		;
    485c:	12 c3       	clrc			
    485e:	07 10       	rrc	r7		;
    4860:	12 c3       	clrc			
    4862:	07 10       	rrc	r7		;
    4864:	12 c3       	clrc			
    4866:	07 10       	rrc	r7		;
    4868:	12 c3       	clrc			
    486a:	07 10       	rrc	r7		;
    486c:	12 c3       	clrc			
    486e:	07 10       	rrc	r7		;
    4870:	12 c3       	clrc			
    4872:	07 10       	rrc	r7		;
    4874:	12 c3       	clrc			
    4876:	07 10       	rrc	r7		;
    4878:	12 c3       	clrc			
    487a:	07 10       	rrc	r7		;
    487c:	12 c3       	clrc			
    487e:	07 10       	rrc	r7		;
    4880:	12 c3       	clrc			
    4882:	07 10       	rrc	r7		;
    4884:	07 d4       	bis	r4,	r7	;
    4886:	0c e5       	xor	r5,	r12	;
    4888:	07 e6       	xor	r6,	r7	;
    488a:	15 41 06 00 	mov	6(r1),	r5	;
    488e:	12 c3       	clrc			
    4890:	05 10       	rrc	r5		;
    4892:	12 c3       	clrc			
    4894:	05 10       	rrc	r5		;
    4896:	12 c3       	clrc			
    4898:	05 10       	rrc	r5		;
    489a:	12 c3       	clrc			
    489c:	05 10       	rrc	r5		;
    489e:	12 c3       	clrc			
    48a0:	05 10       	rrc	r5		;
    48a2:	12 c3       	clrc			
    48a4:	05 10       	rrc	r5		;
    48a6:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    48aa:	06 56       	rla	r6		;
    48ac:	06 56       	rla	r6		;
    48ae:	06 56       	rla	r6		;
    48b0:	06 56       	rla	r6		;
    48b2:	06 56       	rla	r6		;
    48b4:	06 56       	rla	r6		;
    48b6:	06 56       	rla	r6		;
    48b8:	06 56       	rla	r6		;
    48ba:	06 56       	rla	r6		;
    48bc:	06 56       	rla	r6		;
    48be:	06 d5       	bis	r5,	r6	;
    48c0:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    48c4:	12 c3       	clrc			
    48c6:	05 10       	rrc	r5		;
    48c8:	12 c3       	clrc			
    48ca:	05 10       	rrc	r5		;
    48cc:	12 c3       	clrc			
    48ce:	05 10       	rrc	r5		;
    48d0:	12 c3       	clrc			
    48d2:	05 10       	rrc	r5		;
    48d4:	12 c3       	clrc			
    48d6:	05 10       	rrc	r5		;
    48d8:	12 c3       	clrc			
    48da:	05 10       	rrc	r5		;
    48dc:	14 41 06 00 	mov	6(r1),	r4	;
    48e0:	04 54       	rla	r4		;
    48e2:	04 54       	rla	r4		;
    48e4:	04 54       	rla	r4		;
    48e6:	04 54       	rla	r4		;
    48e8:	04 54       	rla	r4		;
    48ea:	04 54       	rla	r4		;
    48ec:	04 54       	rla	r4		;
    48ee:	04 54       	rla	r4		;
    48f0:	04 54       	rla	r4		;
    48f2:	04 54       	rla	r4		;
    48f4:	05 d4       	bis	r4,	r5	;
    48f6:	0c e5       	xor	r5,	r12	;
    48f8:	81 4c 08 00 	mov	r12,	8(r1)	;
    48fc:	07 e6       	xor	r6,	r7	;
    48fe:	16 41 04 00 	mov	4(r1),	r6	;
    4902:	16 d1 02 00 	bis	2(r1),	r6	;
    4906:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    490a:	15 d1 10 00 	bis	16(r1),	r5	;0x00010
    490e:	16 f1 06 00 	and	6(r1),	r6	;
    4912:	15 f1 14 00 	and	20(r1),	r5	;0x00014
    4916:	1b 41 04 00 	mov	4(r1),	r11	;
    491a:	1b f1 02 00 	and	2(r1),	r11	;
    491e:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4922:	1c f1 10 00 	and	16(r1),	r12	;0x00010
    4926:	06 db       	bis	r11,	r6	;
    4928:	05 dc       	bis	r12,	r5	;
    492a:	16 51 08 00 	add	8(r1),	r6	;
    492e:	05 67       	addc	r7,	r5	;
    4930:	27 41       	mov	@r1,	r7	;
    4932:	07 5a       	add	r10,	r7	;
    4934:	81 47 08 00 	mov	r7,	8(r1)	;
    4938:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    493c:	0c 68       	addc	r8,	r12	;
    493e:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    4942:	0a 56       	add	r6,	r10	;
    4944:	81 4a 00 00 	mov	r10,	0(r1)	;
    4948:	08 65       	addc	r5,	r8	;
    494a:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    494e:	17 41 0c 00 	mov	12(r1),	r7	;0x0000c
    4952:	07 ed       	xor	r13,	r7	;
    4954:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    4958:	0a ef       	xor	r15,	r10	;
    495a:	17 f1 08 00 	and	8(r1),	r7	;
    495e:	0a fc       	and	r12,	r10	;
    4960:	17 e1 0c 00 	xor	12(r1),	r7	;0x0000c
    4964:	1a e1 1a 00 	xor	26(r1),	r10	;0x0001a
    4968:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    496c:	1c 5e 04 00 	add	4(r14),	r12	;
    4970:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4974:	18 6e 06 00 	addc	6(r14),	r8	;
    4978:	07 5c       	add	r12,	r7	;
    497a:	0a 68       	addc	r8,	r10	;
    497c:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    4980:	08 58       	rla	r8		;
    4982:	08 58       	rla	r8		;
    4984:	08 58       	rla	r8		;
    4986:	08 58       	rla	r8		;
    4988:	08 58       	rla	r8		;
    498a:	08 58       	rla	r8		;
    498c:	08 58       	rla	r8		;
    498e:	08 58       	rla	r8		;
    4990:	08 58       	rla	r8		;
    4992:	08 58       	rla	r8		;
    4994:	1c 41 08 00 	mov	8(r1),	r12	;
    4998:	12 c3       	clrc			
    499a:	0c 10       	rrc	r12		;
    499c:	12 c3       	clrc			
    499e:	0c 10       	rrc	r12		;
    49a0:	12 c3       	clrc			
    49a2:	0c 10       	rrc	r12		;
    49a4:	12 c3       	clrc			
    49a6:	0c 10       	rrc	r12		;
    49a8:	12 c3       	clrc			
    49aa:	0c 10       	rrc	r12		;
    49ac:	12 c3       	clrc			
    49ae:	0c 10       	rrc	r12		;
    49b0:	04 48       	mov	r8,	r4	;
    49b2:	04 dc       	bis	r12,	r4	;
    49b4:	16 41 08 00 	mov	8(r1),	r6	;
    49b8:	06 56       	rla	r6		;
    49ba:	06 56       	rla	r6		;
    49bc:	06 56       	rla	r6		;
    49be:	06 56       	rla	r6		;
    49c0:	06 56       	rla	r6		;
    49c2:	06 56       	rla	r6		;
    49c4:	06 56       	rla	r6		;
    49c6:	06 56       	rla	r6		;
    49c8:	06 56       	rla	r6		;
    49ca:	06 56       	rla	r6		;
    49cc:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    49d0:	12 c3       	clrc			
    49d2:	0c 10       	rrc	r12		;
    49d4:	12 c3       	clrc			
    49d6:	0c 10       	rrc	r12		;
    49d8:	12 c3       	clrc			
    49da:	0c 10       	rrc	r12		;
    49dc:	12 c3       	clrc			
    49de:	0c 10       	rrc	r12		;
    49e0:	12 c3       	clrc			
    49e2:	0c 10       	rrc	r12		;
    49e4:	12 c3       	clrc			
    49e6:	0c 10       	rrc	r12		;
    49e8:	05 46       	mov	r6,	r5	;
    49ea:	05 dc       	bis	r12,	r5	;
    49ec:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    49f0:	08 58       	rla	r8		;
    49f2:	08 58       	rla	r8		;
    49f4:	08 58       	rla	r8		;
    49f6:	08 58       	rla	r8		;
    49f8:	08 58       	rla	r8		;
    49fa:	1c 41 08 00 	mov	8(r1),	r12	;
    49fe:	12 c3       	clrc			
    4a00:	0c 10       	rrc	r12		;
    4a02:	12 c3       	clrc			
    4a04:	0c 10       	rrc	r12		;
    4a06:	12 c3       	clrc			
    4a08:	0c 10       	rrc	r12		;
    4a0a:	12 c3       	clrc			
    4a0c:	0c 10       	rrc	r12		;
    4a0e:	12 c3       	clrc			
    4a10:	0c 10       	rrc	r12		;
    4a12:	12 c3       	clrc			
    4a14:	0c 10       	rrc	r12		;
    4a16:	12 c3       	clrc			
    4a18:	0c 10       	rrc	r12		;
    4a1a:	12 c3       	clrc			
    4a1c:	0c 10       	rrc	r12		;
    4a1e:	12 c3       	clrc			
    4a20:	0c 10       	rrc	r12		;
    4a22:	12 c3       	clrc			
    4a24:	0c 10       	rrc	r12		;
    4a26:	12 c3       	clrc			
    4a28:	0c 10       	rrc	r12		;
    4a2a:	0c d8       	bis	r8,	r12	;
    4a2c:	18 41 08 00 	mov	8(r1),	r8	;
    4a30:	08 58       	rla	r8		;
    4a32:	08 58       	rla	r8		;
    4a34:	08 58       	rla	r8		;
    4a36:	08 58       	rla	r8		;
    4a38:	08 58       	rla	r8		;
    4a3a:	16 41 16 00 	mov	22(r1),	r6	;0x00016
    4a3e:	12 c3       	clrc			
    4a40:	06 10       	rrc	r6		;
    4a42:	12 c3       	clrc			
    4a44:	06 10       	rrc	r6		;
    4a46:	12 c3       	clrc			
    4a48:	06 10       	rrc	r6		;
    4a4a:	12 c3       	clrc			
    4a4c:	06 10       	rrc	r6		;
    4a4e:	12 c3       	clrc			
    4a50:	06 10       	rrc	r6		;
    4a52:	12 c3       	clrc			
    4a54:	06 10       	rrc	r6		;
    4a56:	12 c3       	clrc			
    4a58:	06 10       	rrc	r6		;
    4a5a:	12 c3       	clrc			
    4a5c:	06 10       	rrc	r6		;
    4a5e:	12 c3       	clrc			
    4a60:	06 10       	rrc	r6		;
    4a62:	12 c3       	clrc			
    4a64:	06 10       	rrc	r6		;
    4a66:	12 c3       	clrc			
    4a68:	06 10       	rrc	r6		;
    4a6a:	06 d8       	bis	r8,	r6	;
    4a6c:	08 44       	mov	r4,	r8	;
    4a6e:	08 ec       	xor	r12,	r8	;
    4a70:	06 e5       	xor	r5,	r6	;
    4a72:	15 41 08 00 	mov	8(r1),	r5	;
    4a76:	12 c3       	clrc			
    4a78:	05 10       	rrc	r5		;
    4a7a:	12 c3       	clrc			
    4a7c:	05 10       	rrc	r5		;
    4a7e:	12 c3       	clrc			
    4a80:	05 10       	rrc	r5		;
    4a82:	12 c3       	clrc			
    4a84:	05 10       	rrc	r5		;
    4a86:	12 c3       	clrc			
    4a88:	05 10       	rrc	r5		;
    4a8a:	12 c3       	clrc			
    4a8c:	05 10       	rrc	r5		;
    4a8e:	12 c3       	clrc			
    4a90:	05 10       	rrc	r5		;
    4a92:	12 c3       	clrc			
    4a94:	05 10       	rrc	r5		;
    4a96:	12 c3       	clrc			
    4a98:	05 10       	rrc	r5		;
    4a9a:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4a9e:	0c 5c       	rla	r12		;
    4aa0:	0c 5c       	rla	r12		;
    4aa2:	0c 5c       	rla	r12		;
    4aa4:	0c 5c       	rla	r12		;
    4aa6:	0c 5c       	rla	r12		;
    4aa8:	0c 5c       	rla	r12		;
    4aaa:	0c 5c       	rla	r12		;
    4aac:	05 dc       	bis	r12,	r5	;
    4aae:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4ab2:	12 c3       	clrc			
    4ab4:	0c 10       	rrc	r12		;
    4ab6:	12 c3       	clrc			
    4ab8:	0c 10       	rrc	r12		;
    4aba:	12 c3       	clrc			
    4abc:	0c 10       	rrc	r12		;
    4abe:	12 c3       	clrc			
    4ac0:	0c 10       	rrc	r12		;
    4ac2:	12 c3       	clrc			
    4ac4:	0c 10       	rrc	r12		;
    4ac6:	12 c3       	clrc			
    4ac8:	0c 10       	rrc	r12		;
    4aca:	12 c3       	clrc			
    4acc:	0c 10       	rrc	r12		;
    4ace:	12 c3       	clrc			
    4ad0:	0c 10       	rrc	r12		;
    4ad2:	12 c3       	clrc			
    4ad4:	0c 10       	rrc	r12		;
    4ad6:	14 41 08 00 	mov	8(r1),	r4	;
    4ada:	04 54       	rla	r4		;
    4adc:	04 54       	rla	r4		;
    4ade:	04 54       	rla	r4		;
    4ae0:	04 54       	rla	r4		;
    4ae2:	04 54       	rla	r4		;
    4ae4:	04 54       	rla	r4		;
    4ae6:	04 54       	rla	r4		;
    4ae8:	0c d4       	bis	r4,	r12	;
    4aea:	0c e8       	xor	r8,	r12	;
    4aec:	06 e5       	xor	r5,	r6	;
    4aee:	0c 57       	add	r7,	r12	;
    4af0:	0a 66       	addc	r6,	r10	;
    4af2:	1c 51 20 00 	add	32(r1),	r12	;0x00020
    4af6:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    4afa:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    4afe:	05 55       	rla	r5		;
    4b00:	05 55       	rla	r5		;
    4b02:	05 55       	rla	r5		;
    4b04:	05 55       	rla	r5		;
    4b06:	05 55       	rla	r5		;
    4b08:	05 55       	rla	r5		;
    4b0a:	05 55       	rla	r5		;
    4b0c:	05 55       	rla	r5		;
    4b0e:	05 55       	rla	r5		;
    4b10:	05 55       	rla	r5		;
    4b12:	05 55       	rla	r5		;
    4b14:	05 55       	rla	r5		;
    4b16:	05 55       	rla	r5		;
    4b18:	05 55       	rla	r5		;
    4b1a:	28 41       	mov	@r1,	r8	;
    4b1c:	12 c3       	clrc			
    4b1e:	08 10       	rrc	r8		;
    4b20:	12 c3       	clrc			
    4b22:	08 10       	rrc	r8		;
    4b24:	05 d8       	bis	r8,	r5	;
    4b26:	27 41       	mov	@r1,	r7	;
    4b28:	07 57       	rla	r7		;
    4b2a:	07 57       	rla	r7		;
    4b2c:	07 57       	rla	r7		;
    4b2e:	07 57       	rla	r7		;
    4b30:	07 57       	rla	r7		;
    4b32:	07 57       	rla	r7		;
    4b34:	07 57       	rla	r7		;
    4b36:	07 57       	rla	r7		;
    4b38:	07 57       	rla	r7		;
    4b3a:	07 57       	rla	r7		;
    4b3c:	07 57       	rla	r7		;
    4b3e:	07 57       	rla	r7		;
    4b40:	07 57       	rla	r7		;
    4b42:	07 57       	rla	r7		;
    4b44:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    4b48:	12 c3       	clrc			
    4b4a:	08 10       	rrc	r8		;
    4b4c:	12 c3       	clrc			
    4b4e:	08 10       	rrc	r8		;
    4b50:	06 47       	mov	r7,	r6	;
    4b52:	06 d8       	bis	r8,	r6	;
    4b54:	17 41 0e 00 	mov	14(r1),	r7	;0x0000e
    4b58:	07 57       	rla	r7		;
    4b5a:	07 57       	rla	r7		;
    4b5c:	07 57       	rla	r7		;
    4b5e:	28 41       	mov	@r1,	r8	;
    4b60:	12 c3       	clrc			
    4b62:	08 10       	rrc	r8		;
    4b64:	12 c3       	clrc			
    4b66:	08 10       	rrc	r8		;
    4b68:	12 c3       	clrc			
    4b6a:	08 10       	rrc	r8		;
    4b6c:	12 c3       	clrc			
    4b6e:	08 10       	rrc	r8		;
    4b70:	12 c3       	clrc			
    4b72:	08 10       	rrc	r8		;
    4b74:	12 c3       	clrc			
    4b76:	08 10       	rrc	r8		;
    4b78:	12 c3       	clrc			
    4b7a:	08 10       	rrc	r8		;
    4b7c:	12 c3       	clrc			
    4b7e:	08 10       	rrc	r8		;
    4b80:	12 c3       	clrc			
    4b82:	08 10       	rrc	r8		;
    4b84:	12 c3       	clrc			
    4b86:	08 10       	rrc	r8		;
    4b88:	12 c3       	clrc			
    4b8a:	08 10       	rrc	r8		;
    4b8c:	12 c3       	clrc			
    4b8e:	08 10       	rrc	r8		;
    4b90:	12 c3       	clrc			
    4b92:	08 10       	rrc	r8		;
    4b94:	08 d7       	bis	r7,	r8	;
    4b96:	24 41       	mov	@r1,	r4	;
    4b98:	04 54       	rla	r4		;
    4b9a:	04 54       	rla	r4		;
    4b9c:	04 54       	rla	r4		;
    4b9e:	17 41 0e 00 	mov	14(r1),	r7	;0x0000e
    4ba2:	12 c3       	clrc			
    4ba4:	07 10       	rrc	r7		;
    4ba6:	12 c3       	clrc			
    4ba8:	07 10       	rrc	r7		;
    4baa:	12 c3       	clrc			
    4bac:	07 10       	rrc	r7		;
    4bae:	12 c3       	clrc			
    4bb0:	07 10       	rrc	r7		;
    4bb2:	12 c3       	clrc			
    4bb4:	07 10       	rrc	r7		;
    4bb6:	12 c3       	clrc			
    4bb8:	07 10       	rrc	r7		;
    4bba:	12 c3       	clrc			
    4bbc:	07 10       	rrc	r7		;
    4bbe:	12 c3       	clrc			
    4bc0:	07 10       	rrc	r7		;
    4bc2:	12 c3       	clrc			
    4bc4:	07 10       	rrc	r7		;
    4bc6:	12 c3       	clrc			
    4bc8:	07 10       	rrc	r7		;
    4bca:	12 c3       	clrc			
    4bcc:	07 10       	rrc	r7		;
    4bce:	12 c3       	clrc			
    4bd0:	07 10       	rrc	r7		;
    4bd2:	12 c3       	clrc			
    4bd4:	07 10       	rrc	r7		;
    4bd6:	07 d4       	bis	r4,	r7	;
    4bd8:	08 e5       	xor	r5,	r8	;
    4bda:	07 e6       	xor	r6,	r7	;
    4bdc:	25 41       	mov	@r1,	r5	;
    4bde:	12 c3       	clrc			
    4be0:	05 10       	rrc	r5		;
    4be2:	12 c3       	clrc			
    4be4:	05 10       	rrc	r5		;
    4be6:	12 c3       	clrc			
    4be8:	05 10       	rrc	r5		;
    4bea:	12 c3       	clrc			
    4bec:	05 10       	rrc	r5		;
    4bee:	12 c3       	clrc			
    4bf0:	05 10       	rrc	r5		;
    4bf2:	12 c3       	clrc			
    4bf4:	05 10       	rrc	r5		;
    4bf6:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4bfa:	06 56       	rla	r6		;
    4bfc:	06 56       	rla	r6		;
    4bfe:	06 56       	rla	r6		;
    4c00:	06 56       	rla	r6		;
    4c02:	06 56       	rla	r6		;
    4c04:	06 56       	rla	r6		;
    4c06:	06 56       	rla	r6		;
    4c08:	06 56       	rla	r6		;
    4c0a:	06 56       	rla	r6		;
    4c0c:	06 56       	rla	r6		;
    4c0e:	05 d6       	bis	r6,	r5	;
    4c10:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4c14:	12 c3       	clrc			
    4c16:	06 10       	rrc	r6		;
    4c18:	12 c3       	clrc			
    4c1a:	06 10       	rrc	r6		;
    4c1c:	12 c3       	clrc			
    4c1e:	06 10       	rrc	r6		;
    4c20:	12 c3       	clrc			
    4c22:	06 10       	rrc	r6		;
    4c24:	12 c3       	clrc			
    4c26:	06 10       	rrc	r6		;
    4c28:	12 c3       	clrc			
    4c2a:	06 10       	rrc	r6		;
    4c2c:	24 41       	mov	@r1,	r4	;
    4c2e:	04 54       	rla	r4		;
    4c30:	04 54       	rla	r4		;
    4c32:	04 54       	rla	r4		;
    4c34:	04 54       	rla	r4		;
    4c36:	04 54       	rla	r4		;
    4c38:	04 54       	rla	r4		;
    4c3a:	04 54       	rla	r4		;
    4c3c:	04 54       	rla	r4		;
    4c3e:	04 54       	rla	r4		;
    4c40:	04 54       	rla	r4		;
    4c42:	06 d4       	bis	r4,	r6	;
    4c44:	08 e6       	xor	r6,	r8	;
    4c46:	07 e5       	xor	r5,	r7	;
    4c48:	16 41 06 00 	mov	6(r1),	r6	;
    4c4c:	16 d1 04 00 	bis	4(r1),	r6	;
    4c50:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    4c54:	15 d1 12 00 	bis	18(r1),	r5	;0x00012
    4c58:	04 45       	mov	r5,	r4	;
    4c5a:	26 f1       	and	@r1,	r6	;
    4c5c:	14 f1 0e 00 	and	14(r1),	r4	;0x0000e
    4c60:	1b 41 06 00 	mov	6(r1),	r11	;
    4c64:	1b f1 04 00 	and	4(r1),	r11	;
    4c68:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    4c6c:	15 f1 12 00 	and	18(r1),	r5	;0x00012
    4c70:	06 db       	bis	r11,	r6	;
    4c72:	05 d4       	bis	r4,	r5	;
    4c74:	06 58       	add	r8,	r6	;
    4c76:	05 67       	addc	r7,	r5	;
    4c78:	17 41 02 00 	mov	2(r1),	r7	;
    4c7c:	07 5c       	add	r12,	r7	;
    4c7e:	81 47 0a 00 	mov	r7,	10(r1)	; 0x000a
    4c82:	18 41 10 00 	mov	16(r1),	r8	;0x00010
    4c86:	08 6a       	addc	r10,	r8	;
    4c88:	81 48 18 00 	mov	r8,	24(r1)	; 0x0018
    4c8c:	0c 56       	add	r6,	r12	;
    4c8e:	81 4c 02 00 	mov	r12,	2(r1)	;
    4c92:	0a 65       	addc	r5,	r10	;
    4c94:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    4c98:	17 41 08 00 	mov	8(r1),	r7	;
    4c9c:	07 ed       	xor	r13,	r7	;
    4c9e:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    4ca2:	0a ef       	xor	r15,	r10	;
    4ca4:	17 f1 0a 00 	and	10(r1),	r7	;0x0000a
    4ca8:	0a f8       	and	r8,	r10	;
    4caa:	07 ed       	xor	r13,	r7	;
    4cac:	0a ef       	xor	r15,	r10	;
    4cae:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4cb2:	1c 5e 08 00 	add	8(r14),	r12	;
    4cb6:	18 41 1a 00 	mov	26(r1),	r8	;0x0001a
    4cba:	18 6e 0a 00 	addc	10(r14),r8	;0x0000a
    4cbe:	07 5c       	add	r12,	r7	;
    4cc0:	0a 68       	addc	r8,	r10	;
    4cc2:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4cc6:	08 58       	rla	r8		;
    4cc8:	08 58       	rla	r8		;
    4cca:	08 58       	rla	r8		;
    4ccc:	08 58       	rla	r8		;
    4cce:	08 58       	rla	r8		;
    4cd0:	08 58       	rla	r8		;
    4cd2:	08 58       	rla	r8		;
    4cd4:	08 58       	rla	r8		;
    4cd6:	08 58       	rla	r8		;
    4cd8:	08 58       	rla	r8		;
    4cda:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4cde:	12 c3       	clrc			
    4ce0:	0c 10       	rrc	r12		;
    4ce2:	12 c3       	clrc			
    4ce4:	0c 10       	rrc	r12		;
    4ce6:	12 c3       	clrc			
    4ce8:	0c 10       	rrc	r12		;
    4cea:	12 c3       	clrc			
    4cec:	0c 10       	rrc	r12		;
    4cee:	12 c3       	clrc			
    4cf0:	0c 10       	rrc	r12		;
    4cf2:	12 c3       	clrc			
    4cf4:	0c 10       	rrc	r12		;
    4cf6:	04 48       	mov	r8,	r4	;
    4cf8:	04 dc       	bis	r12,	r4	;
    4cfa:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    4cfe:	06 56       	rla	r6		;
    4d00:	06 56       	rla	r6		;
    4d02:	06 56       	rla	r6		;
    4d04:	06 56       	rla	r6		;
    4d06:	06 56       	rla	r6		;
    4d08:	06 56       	rla	r6		;
    4d0a:	06 56       	rla	r6		;
    4d0c:	06 56       	rla	r6		;
    4d0e:	06 56       	rla	r6		;
    4d10:	06 56       	rla	r6		;
    4d12:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4d16:	12 c3       	clrc			
    4d18:	0c 10       	rrc	r12		;
    4d1a:	12 c3       	clrc			
    4d1c:	0c 10       	rrc	r12		;
    4d1e:	12 c3       	clrc			
    4d20:	0c 10       	rrc	r12		;
    4d22:	12 c3       	clrc			
    4d24:	0c 10       	rrc	r12		;
    4d26:	12 c3       	clrc			
    4d28:	0c 10       	rrc	r12		;
    4d2a:	12 c3       	clrc			
    4d2c:	0c 10       	rrc	r12		;
    4d2e:	05 46       	mov	r6,	r5	;
    4d30:	05 dc       	bis	r12,	r5	;
    4d32:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4d36:	08 58       	rla	r8		;
    4d38:	08 58       	rla	r8		;
    4d3a:	08 58       	rla	r8		;
    4d3c:	08 58       	rla	r8		;
    4d3e:	08 58       	rla	r8		;
    4d40:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4d44:	12 c3       	clrc			
    4d46:	0c 10       	rrc	r12		;
    4d48:	12 c3       	clrc			
    4d4a:	0c 10       	rrc	r12		;
    4d4c:	12 c3       	clrc			
    4d4e:	0c 10       	rrc	r12		;
    4d50:	12 c3       	clrc			
    4d52:	0c 10       	rrc	r12		;
    4d54:	12 c3       	clrc			
    4d56:	0c 10       	rrc	r12		;
    4d58:	12 c3       	clrc			
    4d5a:	0c 10       	rrc	r12		;
    4d5c:	12 c3       	clrc			
    4d5e:	0c 10       	rrc	r12		;
    4d60:	12 c3       	clrc			
    4d62:	0c 10       	rrc	r12		;
    4d64:	12 c3       	clrc			
    4d66:	0c 10       	rrc	r12		;
    4d68:	12 c3       	clrc			
    4d6a:	0c 10       	rrc	r12		;
    4d6c:	12 c3       	clrc			
    4d6e:	0c 10       	rrc	r12		;
    4d70:	0c d8       	bis	r8,	r12	;
    4d72:	18 41 0a 00 	mov	10(r1),	r8	;0x0000a
    4d76:	08 58       	rla	r8		;
    4d78:	08 58       	rla	r8		;
    4d7a:	08 58       	rla	r8		;
    4d7c:	08 58       	rla	r8		;
    4d7e:	08 58       	rla	r8		;
    4d80:	16 41 18 00 	mov	24(r1),	r6	;0x00018
    4d84:	12 c3       	clrc			
    4d86:	06 10       	rrc	r6		;
    4d88:	12 c3       	clrc			
    4d8a:	06 10       	rrc	r6		;
    4d8c:	12 c3       	clrc			
    4d8e:	06 10       	rrc	r6		;
    4d90:	12 c3       	clrc			
    4d92:	06 10       	rrc	r6		;
    4d94:	12 c3       	clrc			
    4d96:	06 10       	rrc	r6		;
    4d98:	12 c3       	clrc			
    4d9a:	06 10       	rrc	r6		;
    4d9c:	12 c3       	clrc			
    4d9e:	06 10       	rrc	r6		;
    4da0:	12 c3       	clrc			
    4da2:	06 10       	rrc	r6		;
    4da4:	12 c3       	clrc			
    4da6:	06 10       	rrc	r6		;
    4da8:	12 c3       	clrc			
    4daa:	06 10       	rrc	r6		;
    4dac:	12 c3       	clrc			
    4dae:	06 10       	rrc	r6		;
    4db0:	06 d8       	bis	r8,	r6	;
    4db2:	08 44       	mov	r4,	r8	;
    4db4:	08 ec       	xor	r12,	r8	;
    4db6:	06 e5       	xor	r5,	r6	;
    4db8:	15 41 0a 00 	mov	10(r1),	r5	;0x0000a
    4dbc:	12 c3       	clrc			
    4dbe:	05 10       	rrc	r5		;
    4dc0:	12 c3       	clrc			
    4dc2:	05 10       	rrc	r5		;
    4dc4:	12 c3       	clrc			
    4dc6:	05 10       	rrc	r5		;
    4dc8:	12 c3       	clrc			
    4dca:	05 10       	rrc	r5		;
    4dcc:	12 c3       	clrc			
    4dce:	05 10       	rrc	r5		;
    4dd0:	12 c3       	clrc			
    4dd2:	05 10       	rrc	r5		;
    4dd4:	12 c3       	clrc			
    4dd6:	05 10       	rrc	r5		;
    4dd8:	12 c3       	clrc			
    4dda:	05 10       	rrc	r5		;
    4ddc:	12 c3       	clrc			
    4dde:	05 10       	rrc	r5		;
    4de0:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4de4:	0c 5c       	rla	r12		;
    4de6:	0c 5c       	rla	r12		;
    4de8:	0c 5c       	rla	r12		;
    4dea:	0c 5c       	rla	r12		;
    4dec:	0c 5c       	rla	r12		;
    4dee:	0c 5c       	rla	r12		;
    4df0:	0c 5c       	rla	r12		;
    4df2:	05 dc       	bis	r12,	r5	;
    4df4:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4df8:	12 c3       	clrc			
    4dfa:	0c 10       	rrc	r12		;
    4dfc:	12 c3       	clrc			
    4dfe:	0c 10       	rrc	r12		;
    4e00:	12 c3       	clrc			
    4e02:	0c 10       	rrc	r12		;
    4e04:	12 c3       	clrc			
    4e06:	0c 10       	rrc	r12		;
    4e08:	12 c3       	clrc			
    4e0a:	0c 10       	rrc	r12		;
    4e0c:	12 c3       	clrc			
    4e0e:	0c 10       	rrc	r12		;
    4e10:	12 c3       	clrc			
    4e12:	0c 10       	rrc	r12		;
    4e14:	12 c3       	clrc			
    4e16:	0c 10       	rrc	r12		;
    4e18:	12 c3       	clrc			
    4e1a:	0c 10       	rrc	r12		;
    4e1c:	14 41 0a 00 	mov	10(r1),	r4	;0x0000a
    4e20:	04 54       	rla	r4		;
    4e22:	04 54       	rla	r4		;
    4e24:	04 54       	rla	r4		;
    4e26:	04 54       	rla	r4		;
    4e28:	04 54       	rla	r4		;
    4e2a:	04 54       	rla	r4		;
    4e2c:	04 54       	rla	r4		;
    4e2e:	0c d4       	bis	r4,	r12	;
    4e30:	0c e8       	xor	r8,	r12	;
    4e32:	06 e5       	xor	r5,	r6	;
    4e34:	0c 57       	add	r7,	r12	;
    4e36:	0a 66       	addc	r6,	r10	;
    4e38:	1c 51 22 00 	add	34(r1),	r12	;0x00022
    4e3c:	1a 61 2c 00 	addc	44(r1),	r10	;0x0002c
    4e40:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4e44:	05 55       	rla	r5		;
    4e46:	05 55       	rla	r5		;
    4e48:	05 55       	rla	r5		;
    4e4a:	05 55       	rla	r5		;
    4e4c:	05 55       	rla	r5		;
    4e4e:	05 55       	rla	r5		;
    4e50:	05 55       	rla	r5		;
    4e52:	05 55       	rla	r5		;
    4e54:	05 55       	rla	r5		;
    4e56:	05 55       	rla	r5		;
    4e58:	05 55       	rla	r5		;
    4e5a:	05 55       	rla	r5		;
    4e5c:	05 55       	rla	r5		;
    4e5e:	05 55       	rla	r5		;
    4e60:	18 41 02 00 	mov	2(r1),	r8	;
    4e64:	12 c3       	clrc			
    4e66:	08 10       	rrc	r8		;
    4e68:	12 c3       	clrc			
    4e6a:	08 10       	rrc	r8		;
    4e6c:	05 d8       	bis	r8,	r5	;
    4e6e:	17 41 02 00 	mov	2(r1),	r7	;
    4e72:	07 57       	rla	r7		;
    4e74:	07 57       	rla	r7		;
    4e76:	07 57       	rla	r7		;
    4e78:	07 57       	rla	r7		;
    4e7a:	07 57       	rla	r7		;
    4e7c:	07 57       	rla	r7		;
    4e7e:	07 57       	rla	r7		;
    4e80:	07 57       	rla	r7		;
    4e82:	07 57       	rla	r7		;
    4e84:	07 57       	rla	r7		;
    4e86:	07 57       	rla	r7		;
    4e88:	07 57       	rla	r7		;
    4e8a:	07 57       	rla	r7		;
    4e8c:	07 57       	rla	r7		;
    4e8e:	18 41 10 00 	mov	16(r1),	r8	;0x00010
    4e92:	12 c3       	clrc			
    4e94:	08 10       	rrc	r8		;
    4e96:	12 c3       	clrc			
    4e98:	08 10       	rrc	r8		;
    4e9a:	06 47       	mov	r7,	r6	;
    4e9c:	06 d8       	bis	r8,	r6	;
    4e9e:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    4ea2:	07 57       	rla	r7		;
    4ea4:	07 57       	rla	r7		;
    4ea6:	07 57       	rla	r7		;
    4ea8:	18 41 02 00 	mov	2(r1),	r8	;
    4eac:	12 c3       	clrc			
    4eae:	08 10       	rrc	r8		;
    4eb0:	12 c3       	clrc			
    4eb2:	08 10       	rrc	r8		;
    4eb4:	12 c3       	clrc			
    4eb6:	08 10       	rrc	r8		;
    4eb8:	12 c3       	clrc			
    4eba:	08 10       	rrc	r8		;
    4ebc:	12 c3       	clrc			
    4ebe:	08 10       	rrc	r8		;
    4ec0:	12 c3       	clrc			
    4ec2:	08 10       	rrc	r8		;
    4ec4:	12 c3       	clrc			
    4ec6:	08 10       	rrc	r8		;
    4ec8:	12 c3       	clrc			
    4eca:	08 10       	rrc	r8		;
    4ecc:	12 c3       	clrc			
    4ece:	08 10       	rrc	r8		;
    4ed0:	12 c3       	clrc			
    4ed2:	08 10       	rrc	r8		;
    4ed4:	12 c3       	clrc			
    4ed6:	08 10       	rrc	r8		;
    4ed8:	12 c3       	clrc			
    4eda:	08 10       	rrc	r8		;
    4edc:	12 c3       	clrc			
    4ede:	08 10       	rrc	r8		;
    4ee0:	08 d7       	bis	r7,	r8	;
    4ee2:	14 41 02 00 	mov	2(r1),	r4	;
    4ee6:	04 54       	rla	r4		;
    4ee8:	04 54       	rla	r4		;
    4eea:	04 54       	rla	r4		;
    4eec:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    4ef0:	12 c3       	clrc			
    4ef2:	07 10       	rrc	r7		;
    4ef4:	12 c3       	clrc			
    4ef6:	07 10       	rrc	r7		;
    4ef8:	12 c3       	clrc			
    4efa:	07 10       	rrc	r7		;
    4efc:	12 c3       	clrc			
    4efe:	07 10       	rrc	r7		;
    4f00:	12 c3       	clrc			
    4f02:	07 10       	rrc	r7		;
    4f04:	12 c3       	clrc			
    4f06:	07 10       	rrc	r7		;
    4f08:	12 c3       	clrc			
    4f0a:	07 10       	rrc	r7		;
    4f0c:	12 c3       	clrc			
    4f0e:	07 10       	rrc	r7		;
    4f10:	12 c3       	clrc			
    4f12:	07 10       	rrc	r7		;
    4f14:	12 c3       	clrc			
    4f16:	07 10       	rrc	r7		;
    4f18:	12 c3       	clrc			
    4f1a:	07 10       	rrc	r7		;
    4f1c:	12 c3       	clrc			
    4f1e:	07 10       	rrc	r7		;
    4f20:	12 c3       	clrc			
    4f22:	07 10       	rrc	r7		;
    4f24:	07 d4       	bis	r4,	r7	;
    4f26:	08 e5       	xor	r5,	r8	;
    4f28:	07 e6       	xor	r6,	r7	;
    4f2a:	15 41 02 00 	mov	2(r1),	r5	;
    4f2e:	12 c3       	clrc			
    4f30:	05 10       	rrc	r5		;
    4f32:	12 c3       	clrc			
    4f34:	05 10       	rrc	r5		;
    4f36:	12 c3       	clrc			
    4f38:	05 10       	rrc	r5		;
    4f3a:	12 c3       	clrc			
    4f3c:	05 10       	rrc	r5		;
    4f3e:	12 c3       	clrc			
    4f40:	05 10       	rrc	r5		;
    4f42:	12 c3       	clrc			
    4f44:	05 10       	rrc	r5		;
    4f46:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    4f4a:	06 56       	rla	r6		;
    4f4c:	06 56       	rla	r6		;
    4f4e:	06 56       	rla	r6		;
    4f50:	06 56       	rla	r6		;
    4f52:	06 56       	rla	r6		;
    4f54:	06 56       	rla	r6		;
    4f56:	06 56       	rla	r6		;
    4f58:	06 56       	rla	r6		;
    4f5a:	06 56       	rla	r6		;
    4f5c:	06 56       	rla	r6		;
    4f5e:	06 d5       	bis	r5,	r6	;
    4f60:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4f64:	12 c3       	clrc			
    4f66:	05 10       	rrc	r5		;
    4f68:	12 c3       	clrc			
    4f6a:	05 10       	rrc	r5		;
    4f6c:	12 c3       	clrc			
    4f6e:	05 10       	rrc	r5		;
    4f70:	12 c3       	clrc			
    4f72:	05 10       	rrc	r5		;
    4f74:	12 c3       	clrc			
    4f76:	05 10       	rrc	r5		;
    4f78:	12 c3       	clrc			
    4f7a:	05 10       	rrc	r5		;
    4f7c:	14 41 02 00 	mov	2(r1),	r4	;
    4f80:	04 54       	rla	r4		;
    4f82:	04 54       	rla	r4		;
    4f84:	04 54       	rla	r4		;
    4f86:	04 54       	rla	r4		;
    4f88:	04 54       	rla	r4		;
    4f8a:	04 54       	rla	r4		;
    4f8c:	04 54       	rla	r4		;
    4f8e:	04 54       	rla	r4		;
    4f90:	04 54       	rla	r4		;
    4f92:	04 54       	rla	r4		;
    4f94:	05 d4       	bis	r4,	r5	;
    4f96:	08 e5       	xor	r5,	r8	;
    4f98:	07 e6       	xor	r6,	r7	;
    4f9a:	25 41       	mov	@r1,	r5	;
    4f9c:	15 d1 06 00 	bis	6(r1),	r5	;
    4fa0:	04 45       	mov	r5,	r4	;
    4fa2:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4fa6:	16 d1 14 00 	bis	20(r1),	r6	;0x00014
    4faa:	14 f1 02 00 	and	2(r1),	r4	;
    4fae:	16 f1 10 00 	and	16(r1),	r6	;0x00010
    4fb2:	25 41       	mov	@r1,	r5	;
    4fb4:	15 f1 06 00 	and	6(r1),	r5	;
    4fb8:	1b 41 0e 00 	mov	14(r1),	r11	;0x0000e
    4fbc:	1b f1 14 00 	and	20(r1),	r11	;0x00014
    4fc0:	05 d4       	bis	r4,	r5	;
    4fc2:	06 db       	bis	r11,	r6	;
    4fc4:	08 55       	add	r5,	r8	;
    4fc6:	06 67       	addc	r7,	r6	;
    4fc8:	17 41 04 00 	mov	4(r1),	r7	;
    4fcc:	07 5c       	add	r12,	r7	;
    4fce:	81 47 0c 00 	mov	r7,	12(r1)	; 0x000c
    4fd2:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    4fd6:	05 6a       	addc	r10,	r5	;
    4fd8:	81 45 1a 00 	mov	r5,	26(r1)	; 0x001a
    4fdc:	0c 58       	add	r8,	r12	;
    4fde:	81 4c 04 00 	mov	r12,	4(r1)	;
    4fe2:	0a 66       	addc	r6,	r10	;
    4fe4:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    4fe8:	b1 50 10 00 	add	#16,	28(r1)	;#0x0010, 0x001c
    4fec:	1c 00 
    4fee:	3e 50 10 00 	add	#16,	r14	;#0x0010
    4ff2:	1c 41 08 00 	mov	8(r1),	r12	;
    4ff6:	1c e1 0a 00 	xor	10(r1),	r12	;0x0000a
    4ffa:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    4ffe:	1a e1 18 00 	xor	24(r1),	r10	;0x00018
    5002:	0c f7       	and	r7,	r12	;
    5004:	0a f5       	and	r5,	r10	;
    5006:	1c e1 08 00 	xor	8(r1),	r12	;
    500a:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
    500e:	1d 5e fc ff 	add	-4(r14),r13	;
    5012:	1f 6e fe ff 	addc	-2(r14),r15	;
    5016:	0d 5c       	add	r12,	r13	;
    5018:	0f 6a       	addc	r10,	r15	;
    501a:	08 45       	mov	r5,	r8	;
    501c:	08 58       	rla	r8		;
    501e:	08 58       	rla	r8		;
    5020:	08 58       	rla	r8		;
    5022:	08 58       	rla	r8		;
    5024:	08 58       	rla	r8		;
    5026:	08 58       	rla	r8		;
    5028:	08 58       	rla	r8		;
    502a:	08 58       	rla	r8		;
    502c:	08 58       	rla	r8		;
    502e:	08 58       	rla	r8		;
    5030:	0c 47       	mov	r7,	r12	;
    5032:	12 c3       	clrc			
    5034:	0c 10       	rrc	r12		;
    5036:	12 c3       	clrc			
    5038:	0c 10       	rrc	r12		;
    503a:	12 c3       	clrc			
    503c:	0c 10       	rrc	r12		;
    503e:	12 c3       	clrc			
    5040:	0c 10       	rrc	r12		;
    5042:	12 c3       	clrc			
    5044:	0c 10       	rrc	r12		;
    5046:	12 c3       	clrc			
    5048:	0c 10       	rrc	r12		;
    504a:	06 48       	mov	r8,	r6	;
    504c:	06 dc       	bis	r12,	r6	;
    504e:	0a 47       	mov	r7,	r10	;
    5050:	0a 5a       	rla	r10		;
    5052:	0a 5a       	rla	r10		;
    5054:	0a 5a       	rla	r10		;
    5056:	0a 5a       	rla	r10		;
    5058:	0a 5a       	rla	r10		;
    505a:	0a 5a       	rla	r10		;
    505c:	0a 5a       	rla	r10		;
    505e:	0a 5a       	rla	r10		;
    5060:	0a 5a       	rla	r10		;
    5062:	0a 5a       	rla	r10		;
    5064:	0c 45       	mov	r5,	r12	;
    5066:	12 c3       	clrc			
    5068:	0c 10       	rrc	r12		;
    506a:	12 c3       	clrc			
    506c:	0c 10       	rrc	r12		;
    506e:	12 c3       	clrc			
    5070:	0c 10       	rrc	r12		;
    5072:	12 c3       	clrc			
    5074:	0c 10       	rrc	r12		;
    5076:	12 c3       	clrc			
    5078:	0c 10       	rrc	r12		;
    507a:	12 c3       	clrc			
    507c:	0c 10       	rrc	r12		;
    507e:	07 4a       	mov	r10,	r7	;
    5080:	07 dc       	bis	r12,	r7	;
    5082:	08 45       	mov	r5,	r8	;
    5084:	08 58       	rla	r8		;
    5086:	08 58       	rla	r8		;
    5088:	08 58       	rla	r8		;
    508a:	08 58       	rla	r8		;
    508c:	08 58       	rla	r8		;
    508e:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    5092:	12 c3       	clrc			
    5094:	0c 10       	rrc	r12		;
    5096:	12 c3       	clrc			
    5098:	0c 10       	rrc	r12		;
    509a:	12 c3       	clrc			
    509c:	0c 10       	rrc	r12		;
    509e:	12 c3       	clrc			
    50a0:	0c 10       	rrc	r12		;
    50a2:	12 c3       	clrc			
    50a4:	0c 10       	rrc	r12		;
    50a6:	12 c3       	clrc			
    50a8:	0c 10       	rrc	r12		;
    50aa:	12 c3       	clrc			
    50ac:	0c 10       	rrc	r12		;
    50ae:	12 c3       	clrc			
    50b0:	0c 10       	rrc	r12		;
    50b2:	12 c3       	clrc			
    50b4:	0c 10       	rrc	r12		;
    50b6:	12 c3       	clrc			
    50b8:	0c 10       	rrc	r12		;
    50ba:	12 c3       	clrc			
    50bc:	0c 10       	rrc	r12		;
    50be:	0c d8       	bis	r8,	r12	;
    50c0:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    50c4:	08 58       	rla	r8		;
    50c6:	08 58       	rla	r8		;
    50c8:	08 58       	rla	r8		;
    50ca:	08 58       	rla	r8		;
    50cc:	08 58       	rla	r8		;
    50ce:	0a 45       	mov	r5,	r10	;
    50d0:	12 c3       	clrc			
    50d2:	0a 10       	rrc	r10		;
    50d4:	12 c3       	clrc			
    50d6:	0a 10       	rrc	r10		;
    50d8:	12 c3       	clrc			
    50da:	0a 10       	rrc	r10		;
    50dc:	12 c3       	clrc			
    50de:	0a 10       	rrc	r10		;
    50e0:	12 c3       	clrc			
    50e2:	0a 10       	rrc	r10		;
    50e4:	12 c3       	clrc			
    50e6:	0a 10       	rrc	r10		;
    50e8:	12 c3       	clrc			
    50ea:	0a 10       	rrc	r10		;
    50ec:	12 c3       	clrc			
    50ee:	0a 10       	rrc	r10		;
    50f0:	12 c3       	clrc			
    50f2:	0a 10       	rrc	r10		;
    50f4:	12 c3       	clrc			
    50f6:	0a 10       	rrc	r10		;
    50f8:	12 c3       	clrc			
    50fa:	0a 10       	rrc	r10		;
    50fc:	0a d8       	bis	r8,	r10	;
    50fe:	08 46       	mov	r6,	r8	;
    5100:	08 ec       	xor	r12,	r8	;
    5102:	0a e7       	xor	r7,	r10	;
    5104:	17 41 0c 00 	mov	12(r1),	r7	;0x0000c
    5108:	12 c3       	clrc			
    510a:	07 10       	rrc	r7		;
    510c:	12 c3       	clrc			
    510e:	07 10       	rrc	r7		;
    5110:	12 c3       	clrc			
    5112:	07 10       	rrc	r7		;
    5114:	12 c3       	clrc			
    5116:	07 10       	rrc	r7		;
    5118:	12 c3       	clrc			
    511a:	07 10       	rrc	r7		;
    511c:	12 c3       	clrc			
    511e:	07 10       	rrc	r7		;
    5120:	12 c3       	clrc			
    5122:	07 10       	rrc	r7		;
    5124:	12 c3       	clrc			
    5126:	07 10       	rrc	r7		;
    5128:	12 c3       	clrc			
    512a:	07 10       	rrc	r7		;
    512c:	0c 45       	mov	r5,	r12	;
    512e:	0c 5c       	rla	r12		;
    5130:	0c 5c       	rla	r12		;
    5132:	0c 5c       	rla	r12		;
    5134:	0c 5c       	rla	r12		;
    5136:	0c 5c       	rla	r12		;
    5138:	0c 5c       	rla	r12		;
    513a:	0c 5c       	rla	r12		;
    513c:	07 dc       	bis	r12,	r7	;
    513e:	0c 45       	mov	r5,	r12	;
    5140:	12 c3       	clrc			
    5142:	0c 10       	rrc	r12		;
    5144:	12 c3       	clrc			
    5146:	0c 10       	rrc	r12		;
    5148:	12 c3       	clrc			
    514a:	0c 10       	rrc	r12		;
    514c:	12 c3       	clrc			
    514e:	0c 10       	rrc	r12		;
    5150:	12 c3       	clrc			
    5152:	0c 10       	rrc	r12		;
    5154:	12 c3       	clrc			
    5156:	0c 10       	rrc	r12		;
    5158:	12 c3       	clrc			
    515a:	0c 10       	rrc	r12		;
    515c:	12 c3       	clrc			
    515e:	0c 10       	rrc	r12		;
    5160:	12 c3       	clrc			
    5162:	0c 10       	rrc	r12		;
    5164:	16 41 0c 00 	mov	12(r1),	r6	;0x0000c
    5168:	06 56       	rla	r6		;
    516a:	06 56       	rla	r6		;
    516c:	06 56       	rla	r6		;
    516e:	06 56       	rla	r6		;
    5170:	06 56       	rla	r6		;
    5172:	06 56       	rla	r6		;
    5174:	06 56       	rla	r6		;
    5176:	0c d6       	bis	r6,	r12	;
    5178:	0c e8       	xor	r8,	r12	;
    517a:	0a e7       	xor	r7,	r10	;
    517c:	0c 5d       	add	r13,	r12	;
    517e:	0a 6f       	addc	r15,	r10	;
    5180:	1c 51 24 00 	add	36(r1),	r12	;0x00024
    5184:	1a 61 2e 00 	addc	46(r1),	r10	;0x0002e
    5188:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    518c:	07 57       	rla	r7		;
    518e:	07 57       	rla	r7		;
    5190:	07 57       	rla	r7		;
    5192:	07 57       	rla	r7		;
    5194:	07 57       	rla	r7		;
    5196:	07 57       	rla	r7		;
    5198:	07 57       	rla	r7		;
    519a:	07 57       	rla	r7		;
    519c:	07 57       	rla	r7		;
    519e:	07 57       	rla	r7		;
    51a0:	07 57       	rla	r7		;
    51a2:	07 57       	rla	r7		;
    51a4:	07 57       	rla	r7		;
    51a6:	07 57       	rla	r7		;
    51a8:	1d 41 04 00 	mov	4(r1),	r13	;
    51ac:	12 c3       	clrc			
    51ae:	0d 10       	rrc	r13		;
    51b0:	12 c3       	clrc			
    51b2:	0d 10       	rrc	r13		;
    51b4:	07 dd       	bis	r13,	r7	;
    51b6:	1f 41 04 00 	mov	4(r1),	r15	;
    51ba:	0f 5f       	rla	r15		;
    51bc:	0f 5f       	rla	r15		;
    51be:	0f 5f       	rla	r15		;
    51c0:	0f 5f       	rla	r15		;
    51c2:	0f 5f       	rla	r15		;
    51c4:	0f 5f       	rla	r15		;
    51c6:	0f 5f       	rla	r15		;
    51c8:	0f 5f       	rla	r15		;
    51ca:	0f 5f       	rla	r15		;
    51cc:	0f 5f       	rla	r15		;
    51ce:	0f 5f       	rla	r15		;
    51d0:	0f 5f       	rla	r15		;
    51d2:	0f 5f       	rla	r15		;
    51d4:	0f 5f       	rla	r15		;
    51d6:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    51da:	12 c3       	clrc			
    51dc:	0d 10       	rrc	r13		;
    51de:	12 c3       	clrc			
    51e0:	0d 10       	rrc	r13		;
    51e2:	08 4f       	mov	r15,	r8	;
    51e4:	08 dd       	bis	r13,	r8	;
    51e6:	1f 41 12 00 	mov	18(r1),	r15	;0x00012
    51ea:	0f 5f       	rla	r15		;
    51ec:	0f 5f       	rla	r15		;
    51ee:	0f 5f       	rla	r15		;
    51f0:	1d 41 04 00 	mov	4(r1),	r13	;
    51f4:	12 c3       	clrc			
    51f6:	0d 10       	rrc	r13		;
    51f8:	12 c3       	clrc			
    51fa:	0d 10       	rrc	r13		;
    51fc:	12 c3       	clrc			
    51fe:	0d 10       	rrc	r13		;
    5200:	12 c3       	clrc			
    5202:	0d 10       	rrc	r13		;
    5204:	12 c3       	clrc			
    5206:	0d 10       	rrc	r13		;
    5208:	12 c3       	clrc			
    520a:	0d 10       	rrc	r13		;
    520c:	12 c3       	clrc			
    520e:	0d 10       	rrc	r13		;
    5210:	12 c3       	clrc			
    5212:	0d 10       	rrc	r13		;
    5214:	12 c3       	clrc			
    5216:	0d 10       	rrc	r13		;
    5218:	12 c3       	clrc			
    521a:	0d 10       	rrc	r13		;
    521c:	12 c3       	clrc			
    521e:	0d 10       	rrc	r13		;
    5220:	12 c3       	clrc			
    5222:	0d 10       	rrc	r13		;
    5224:	12 c3       	clrc			
    5226:	0d 10       	rrc	r13		;
    5228:	0d df       	bis	r15,	r13	;
    522a:	16 41 04 00 	mov	4(r1),	r6	;
    522e:	06 56       	rla	r6		;
    5230:	06 56       	rla	r6		;
    5232:	06 56       	rla	r6		;
    5234:	1f 41 12 00 	mov	18(r1),	r15	;0x00012
    5238:	12 c3       	clrc			
    523a:	0f 10       	rrc	r15		;
    523c:	12 c3       	clrc			
    523e:	0f 10       	rrc	r15		;
    5240:	12 c3       	clrc			
    5242:	0f 10       	rrc	r15		;
    5244:	12 c3       	clrc			
    5246:	0f 10       	rrc	r15		;
    5248:	12 c3       	clrc			
    524a:	0f 10       	rrc	r15		;
    524c:	12 c3       	clrc			
    524e:	0f 10       	rrc	r15		;
    5250:	12 c3       	clrc			
    5252:	0f 10       	rrc	r15		;
    5254:	12 c3       	clrc			
    5256:	0f 10       	rrc	r15		;
    5258:	12 c3       	clrc			
    525a:	0f 10       	rrc	r15		;
    525c:	12 c3       	clrc			
    525e:	0f 10       	rrc	r15		;
    5260:	12 c3       	clrc			
    5262:	0f 10       	rrc	r15		;
    5264:	12 c3       	clrc			
    5266:	0f 10       	rrc	r15		;
    5268:	12 c3       	clrc			
    526a:	0f 10       	rrc	r15		;
    526c:	0f d6       	bis	r6,	r15	;
    526e:	0d e7       	xor	r7,	r13	;
    5270:	0f e8       	xor	r8,	r15	;
    5272:	17 41 04 00 	mov	4(r1),	r7	;
    5276:	12 c3       	clrc			
    5278:	07 10       	rrc	r7		;
    527a:	12 c3       	clrc			
    527c:	07 10       	rrc	r7		;
    527e:	12 c3       	clrc			
    5280:	07 10       	rrc	r7		;
    5282:	12 c3       	clrc			
    5284:	07 10       	rrc	r7		;
    5286:	12 c3       	clrc			
    5288:	07 10       	rrc	r7		;
    528a:	12 c3       	clrc			
    528c:	07 10       	rrc	r7		;
    528e:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    5292:	08 58       	rla	r8		;
    5294:	08 58       	rla	r8		;
    5296:	08 58       	rla	r8		;
    5298:	08 58       	rla	r8		;
    529a:	08 58       	rla	r8		;
    529c:	08 58       	rla	r8		;
    529e:	08 58       	rla	r8		;
    52a0:	08 58       	rla	r8		;
    52a2:	08 58       	rla	r8		;
    52a4:	08 58       	rla	r8		;
    52a6:	07 d8       	bis	r8,	r7	;
    52a8:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    52ac:	12 c3       	clrc			
    52ae:	08 10       	rrc	r8		;
    52b0:	12 c3       	clrc			
    52b2:	08 10       	rrc	r8		;
    52b4:	12 c3       	clrc			
    52b6:	08 10       	rrc	r8		;
    52b8:	12 c3       	clrc			
    52ba:	08 10       	rrc	r8		;
    52bc:	12 c3       	clrc			
    52be:	08 10       	rrc	r8		;
    52c0:	12 c3       	clrc			
    52c2:	08 10       	rrc	r8		;
    52c4:	16 41 04 00 	mov	4(r1),	r6	;
    52c8:	06 56       	rla	r6		;
    52ca:	06 56       	rla	r6		;
    52cc:	06 56       	rla	r6		;
    52ce:	06 56       	rla	r6		;
    52d0:	06 56       	rla	r6		;
    52d2:	06 56       	rla	r6		;
    52d4:	06 56       	rla	r6		;
    52d6:	06 56       	rla	r6		;
    52d8:	06 56       	rla	r6		;
    52da:	06 56       	rla	r6		;
    52dc:	08 d6       	bis	r6,	r8	;
    52de:	0d e8       	xor	r8,	r13	;
    52e0:	0f e7       	xor	r7,	r15	;
    52e2:	26 41       	mov	@r1,	r6	;
    52e4:	16 d1 02 00 	bis	2(r1),	r6	;
    52e8:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    52ec:	18 d1 10 00 	bis	16(r1),	r8	;0x00010
    52f0:	16 f1 04 00 	and	4(r1),	r6	;
    52f4:	18 f1 12 00 	and	18(r1),	r8	;0x00012
    52f8:	27 41       	mov	@r1,	r7	;
    52fa:	17 f1 02 00 	and	2(r1),	r7	;
    52fe:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    5302:	15 f1 10 00 	and	16(r1),	r5	;0x00010
    5306:	07 d6       	bis	r6,	r7	;
    5308:	08 d5       	bis	r5,	r8	;
    530a:	07 5d       	add	r13,	r7	;
    530c:	08 6f       	addc	r15,	r8	;
    530e:	1d 41 06 00 	mov	6(r1),	r13	;
    5312:	0d 5c       	add	r12,	r13	;
    5314:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    5318:	0f 6a       	addc	r10,	r15	;
    531a:	0c 57       	add	r7,	r12	;
    531c:	81 4c 06 00 	mov	r12,	6(r1)	;
    5320:	0a 68       	addc	r8,	r10	;
    5322:	81 4a 14 00 	mov	r10,	20(r1)	; 0x0014
    5326:	36 40 52 01 	mov	#338,	r6	;#0x0152
    532a:	06 51       	add	r1,	r6	;
    532c:	0e 96       	cmp	r6,	r14	;
    532e:	02 24       	jz	$+6      	;abs 0x5334
    5330:	30 40 e8 45 	br	#0x45e8		;
    5334:	1c 41 32 00 	mov	50(r1),	r12	;0x00032
    5338:	1c 51 06 00 	add	6(r1),	r12	;
    533c:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    5340:	88 4c 08 00 	mov	r12,	8(r8)	;
    5344:	1e 41 42 00 	mov	66(r1),	r14	;0x00042
    5348:	1e 61 14 00 	addc	20(r1),	r14	;0x00014
    534c:	88 4e 0a 00 	mov	r14,	10(r8)	; 0x000a
    5350:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    5354:	15 51 04 00 	add	4(r1),	r5	;
    5358:	88 45 0c 00 	mov	r5,	12(r8)	; 0x000c
    535c:	16 41 44 00 	mov	68(r1),	r6	;0x00044
    5360:	16 61 12 00 	addc	18(r1),	r6	;0x00012
    5364:	88 46 0e 00 	mov	r6,	14(r8)	; 0x000e
    5368:	17 41 36 00 	mov	54(r1),	r7	;0x00036
    536c:	17 51 02 00 	add	2(r1),	r7	;
    5370:	88 47 10 00 	mov	r7,	16(r8)	; 0x0010
    5374:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    5378:	1c 61 10 00 	addc	16(r1),	r12	;0x00010
    537c:	88 4c 12 00 	mov	r12,	18(r8)	; 0x0012
    5380:	1e 41 38 00 	mov	56(r1),	r14	;0x00038
    5384:	2e 51       	add	@r1,	r14	;
    5386:	88 4e 14 00 	mov	r14,	20(r8)	; 0x0014
    538a:	15 41 48 00 	mov	72(r1),	r5	;0x00048
    538e:	15 61 0e 00 	addc	14(r1),	r5	;0x0000e
    5392:	88 45 16 00 	mov	r5,	22(r8)	; 0x0016
    5396:	1d 51 3a 00 	add	58(r1),	r13	;0x0003a
    539a:	88 4d 18 00 	mov	r13,	24(r8)	; 0x0018
    539e:	1f 61 4a 00 	addc	74(r1),	r15	;0x0004a
    53a2:	88 4f 1a 00 	mov	r15,	26(r8)	; 0x001a
    53a6:	16 41 3c 00 	mov	60(r1),	r6	;0x0003c
    53aa:	16 51 0c 00 	add	12(r1),	r6	;0x0000c
    53ae:	88 46 1c 00 	mov	r6,	28(r8)	; 0x001c
    53b2:	17 41 4c 00 	mov	76(r1),	r7	;0x0004c
    53b6:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    53ba:	88 47 1e 00 	mov	r7,	30(r8)	; 0x001e
    53be:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    53c2:	1c 51 0a 00 	add	10(r1),	r12	;0x0000a
    53c6:	88 4c 20 00 	mov	r12,	32(r8)	; 0x0020
    53ca:	1d 41 4e 00 	mov	78(r1),	r13	;0x0004e
    53ce:	1d 61 18 00 	addc	24(r1),	r13	;0x00018
    53d2:	88 4d 22 00 	mov	r13,	34(r8)	; 0x0022
    53d6:	1e 41 40 00 	mov	64(r1),	r14	;0x00040
    53da:	1e 51 08 00 	add	8(r1),	r14	;
    53de:	88 4e 24 00 	mov	r14,	36(r8)	; 0x0024
    53e2:	1f 41 50 00 	mov	80(r1),	r15	;0x00050
    53e6:	1f 61 16 00 	addc	22(r1),	r15	;0x00016
    53ea:	88 4f 26 00 	mov	r15,	38(r8)	; 0x0026
    53ee:	88 43 28 00 	mov	#0,	40(r8)	;r3 As==00, 0x0028
    53f2:	88 43 2a 00 	mov	#0,	42(r8)	;r3 As==00, 0x002a
    53f6:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    53fa:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    53fe:	1c d1 28 00 	bis	40(r1),	r12	;0x00028
    5402:	0c 93       	cmp	#0,	r12	;r3 As==00
    5404:	02 24       	jz	$+6      	;abs 0x540a
    5406:	30 40 1c 42 	br	#0x421c		;

0000540a <.L31>:
    540a:	81 93 00 00 	cmp	#0,	0(r1)	;r3 As==00
    540e:	15 20       	jnz	$+44     	;abs 0x543a

00005410 <.L5>:
    5410:	31 50 52 01 	add	#338,	r1	;#0x0152
    5414:	34 41       	pop	r4		;
    5416:	35 41       	pop	r5		;
    5418:	36 41       	pop	r6		;
    541a:	37 41       	pop	r7		;
    541c:	38 41       	pop	r8		;
    541e:	3a 41       	pop	r10		;
    5420:	30 41       	ret			

00005422 <.L29>:
    5422:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    5426:	0e 96       	cmp	r6,	r14	;
    5428:	02 28       	jnc	$+6      	;abs 0x542e
    542a:	30 40 66 41 	br	#0x4166		;
    542e:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    5432:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    5436:	30 40 66 41 	br	#0x4166		;

0000543a <.L34>:
    543a:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    543e:	4d 43       	clr.b	r13		;
    5440:	0c 41       	mov	r1,	r12	;
    5442:	3c 50 52 00 	add	#82,	r12	;#0x0052
    5446:	b0 12 c8 56 	call	#22216		;#0x56c8
    544a:	7c 40 b6 00 	mov.b	#182,	r12	;#0x00b6
    544e:	b0 12 86 40 	call	#16518		;#0x4086
    5452:	31 50 52 01 	add	#338,	r1	;#0x0152
    5456:	34 41       	pop	r4		;
    5458:	35 41       	pop	r5		;
    545a:	36 41       	pop	r6		;
    545c:	37 41       	pop	r7		;
    545e:	38 41       	pop	r8		;
    5460:	3a 41       	pop	r10		;
    5462:	30 41       	ret			

00005464 <sha256_final>:
    5464:	0a 12       	push	r10		;
    5466:	08 12       	push	r8		;
    5468:	07 12       	push	r7		;
    546a:	06 12       	push	r6		;
    546c:	05 12       	push	r5		;
    546e:	04 12       	push	r4		;
    5470:	31 80 0e 00 	sub	#14,	r1	;#0x000e
    5474:	06 4c       	mov	r12,	r6	;
    5476:	07 4d       	mov	r13,	r7	;
    5478:	1c 4c 28 00 	mov	40(r12),r12	;0x00028
    547c:	1d 46 2a 00 	mov	42(r6),	r13	;0x0002a
    5480:	7e 40 78 00 	mov.b	#120,	r14	;#0x0078
    5484:	4f 43       	clr.b	r15		;
    5486:	0e 8c       	sub	r12,	r14	;
    5488:	0f 7d       	subc	r13,	r15	;
    548a:	81 4e 00 00 	mov	r14,	0(r1)	;
    548e:	81 4f 02 00 	mov	r15,	2(r1)	;
    5492:	0f 93       	cmp	#0,	r15	;r3 As==00
    5494:	f8 20       	jnz	$+498    	;abs 0x5686
    5496:	7f 40 40 00 	mov.b	#64,	r15	;#0x0040
    549a:	2f 91       	cmp	@r1,	r15	;
    549c:	f4 28       	jnc	$+490    	;abs 0x5686

0000549e <.L36>:
    549e:	14 46 02 00 	mov	2(r6),	r4	;
    54a2:	28 46       	mov	@r6,	r8	;
    54a4:	09 44       	mov	r4,	r9	;
    54a6:	1a 46 04 00 	mov	4(r6),	r10	;
    54aa:	1b 46 06 00 	mov	6(r6),	r11	;
    54ae:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    54b2:	b0 12 06 57 	call	#22278		;#0x5706
    54b6:	05 4d       	mov	r13,	r5	;
    54b8:	81 4c 04 00 	mov	r12,	4(r1)	;
    54bc:	0c 48       	mov	r8,	r12	;
    54be:	0e 44       	mov	r4,	r14	;
    54c0:	0e 5e       	rla	r14		;
    54c2:	0e 5e       	rla	r14		;
    54c4:	0e 5e       	rla	r14		;
    54c6:	0e 5e       	rla	r14		;
    54c8:	0e 5e       	rla	r14		;
    54ca:	0e 5e       	rla	r14		;
    54cc:	0e 5e       	rla	r14		;
    54ce:	0e 5e       	rla	r14		;
    54d0:	0d 48       	mov	r8,	r13	;
    54d2:	0d 5d       	rla	r13		;
    54d4:	0d 5d       	rla	r13		;
    54d6:	0d 5d       	rla	r13		;
    54d8:	0d 5d       	rla	r13		;
    54da:	0d 5d       	rla	r13		;
    54dc:	0d 5d       	rla	r13		;
    54de:	0d 5d       	rla	r13		;
    54e0:	0d 5d       	rla	r13		;
    54e2:	12 c3       	clrc			
    54e4:	04 10       	rrc	r4		;
    54e6:	12 c3       	clrc			
    54e8:	04 10       	rrc	r4		;
    54ea:	12 c3       	clrc			
    54ec:	04 10       	rrc	r4		;
    54ee:	12 c3       	clrc			
    54f0:	04 10       	rrc	r4		;
    54f2:	12 c3       	clrc			
    54f4:	04 10       	rrc	r4		;
    54f6:	12 c3       	clrc			
    54f8:	04 10       	rrc	r4		;
    54fa:	12 c3       	clrc			
    54fc:	04 10       	rrc	r4		;
    54fe:	12 c3       	clrc			
    5500:	04 10       	rrc	r4		;
    5502:	12 c3       	clrc			
    5504:	0c 10       	rrc	r12		;
    5506:	12 c3       	clrc			
    5508:	0c 10       	rrc	r12		;
    550a:	12 c3       	clrc			
    550c:	0c 10       	rrc	r12		;
    550e:	12 c3       	clrc			
    5510:	0c 10       	rrc	r12		;
    5512:	12 c3       	clrc			
    5514:	0c 10       	rrc	r12		;
    5516:	12 c3       	clrc			
    5518:	0c 10       	rrc	r12		;
    551a:	12 c3       	clrc			
    551c:	0c 10       	rrc	r12		;
    551e:	12 c3       	clrc			
    5520:	0c 10       	rrc	r12		;
    5522:	0c dd       	bis	r13,	r12	;
    5524:	08 4e       	mov	r14,	r8	;
    5526:	08 d4       	bis	r4,	r8	;
    5528:	09 4c       	mov	r12,	r9	;
    552a:	4a 43       	clr.b	r10		;
    552c:	4b 43       	clr.b	r11		;
    552e:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    5532:	b0 12 da 56 	call	#22234		;#0x56da
    5536:	0b 45       	mov	r5,	r11	;
    5538:	0b 5b       	rla	r11		;
    553a:	0b 5b       	rla	r11		;
    553c:	0b 5b       	rla	r11		;
    553e:	0b 5b       	rla	r11		;
    5540:	0b 5b       	rla	r11		;
    5542:	0b 5b       	rla	r11		;
    5544:	0b 5b       	rla	r11		;
    5546:	0b 5b       	rla	r11		;
    5548:	14 41 04 00 	mov	4(r1),	r4	;
    554c:	04 54       	rla	r4		;
    554e:	04 54       	rla	r4		;
    5550:	04 54       	rla	r4		;
    5552:	04 54       	rla	r4		;
    5554:	04 54       	rla	r4		;
    5556:	04 54       	rla	r4		;
    5558:	04 54       	rla	r4		;
    555a:	04 54       	rla	r4		;
    555c:	12 c3       	clrc			
    555e:	05 10       	rrc	r5		;
    5560:	12 c3       	clrc			
    5562:	05 10       	rrc	r5		;
    5564:	12 c3       	clrc			
    5566:	05 10       	rrc	r5		;
    5568:	12 c3       	clrc			
    556a:	05 10       	rrc	r5		;
    556c:	12 c3       	clrc			
    556e:	05 10       	rrc	r5		;
    5570:	12 c3       	clrc			
    5572:	05 10       	rrc	r5		;
    5574:	12 c3       	clrc			
    5576:	05 10       	rrc	r5		;
    5578:	12 c3       	clrc			
    557a:	05 10       	rrc	r5		;
    557c:	1a 41 04 00 	mov	4(r1),	r10	;
    5580:	12 c3       	clrc			
    5582:	0a 10       	rrc	r10		;
    5584:	12 c3       	clrc			
    5586:	0a 10       	rrc	r10		;
    5588:	12 c3       	clrc			
    558a:	0a 10       	rrc	r10		;
    558c:	12 c3       	clrc			
    558e:	0a 10       	rrc	r10		;
    5590:	12 c3       	clrc			
    5592:	0a 10       	rrc	r10		;
    5594:	12 c3       	clrc			
    5596:	0a 10       	rrc	r10		;
    5598:	12 c3       	clrc			
    559a:	0a 10       	rrc	r10		;
    559c:	12 c3       	clrc			
    559e:	0a 10       	rrc	r10		;
    55a0:	04 da       	bis	r10,	r4	;
    55a2:	0a 4b       	mov	r11,	r10	;
    55a4:	0a d5       	bis	r5,	r10	;
    55a6:	0c da       	bis	r10,	r12	;
    55a8:	81 4c 06 00 	mov	r12,	6(r1)	;
    55ac:	0d d4       	bis	r4,	r13	;
    55ae:	81 4d 08 00 	mov	r13,	8(r1)	;
    55b2:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    55b6:	81 4f 0c 00 	mov	r15,	12(r1)	; 0x000c
    55ba:	2e 41       	mov	@r1,	r14	;
    55bc:	1f 41 02 00 	mov	2(r1),	r15	;
    55c0:	3d 40 26 57 	mov	#22310,	r13	;#0x5726
    55c4:	0c 46       	mov	r6,	r12	;
    55c6:	b0 12 2c 41 	call	#16684		;#0x412c
    55ca:	7e 42       	mov.b	#8,	r14	;r2 As==11
    55cc:	4f 43       	clr.b	r15		;
    55ce:	0d 41       	mov	r1,	r13	;
    55d0:	3d 50 06 00 	add	#6,	r13	;
    55d4:	0c 46       	mov	r6,	r12	;
    55d6:	b0 12 2c 41 	call	#16684		;#0x412c
    55da:	07 93       	cmp	#0,	r7	;r3 As==00
    55dc:	4b 24       	jz	$+152    	;abs 0x5674
    55de:	36 52       	add	#8,	r6	;r2 As==11
    55e0:	0a 47       	mov	r7,	r10	;
    55e2:	3a 50 20 00 	add	#32,	r10	;#0x0020
    55e6:	74 40 18 00 	mov.b	#24,	r4	;#0x0018

000055ea <.L39>:
    55ea:	2c 46       	mov	@r6,	r12	;
    55ec:	1d 46 02 00 	mov	2(r6),	r13	;
    55f0:	0e 44       	mov	r4,	r14	;
    55f2:	b0 12 00 57 	call	#22272		;#0x5700
    55f6:	c7 4c 00 00 	mov.b	r12,	0(r7)	;
    55fa:	3c 46       	mov	@r6+,	r12	;
    55fc:	3d 46       	mov	@r6+,	r13	;
    55fe:	12 c3       	clrc			
    5600:	0d 10       	rrc	r13		;
    5602:	0c 10       	rrc	r12		;
    5604:	12 c3       	clrc			
    5606:	0d 10       	rrc	r13		;
    5608:	0c 10       	rrc	r12		;
    560a:	12 c3       	clrc			
    560c:	0d 10       	rrc	r13		;
    560e:	0c 10       	rrc	r12		;
    5610:	12 c3       	clrc			
    5612:	0d 10       	rrc	r13		;
    5614:	0c 10       	rrc	r12		;
    5616:	12 c3       	clrc			
    5618:	0d 10       	rrc	r13		;
    561a:	0c 10       	rrc	r12		;
    561c:	12 c3       	clrc			
    561e:	0d 10       	rrc	r13		;
    5620:	0c 10       	rrc	r12		;
    5622:	12 c3       	clrc			
    5624:	0d 10       	rrc	r13		;
    5626:	0c 10       	rrc	r12		;
    5628:	12 c3       	clrc			
    562a:	0d 10       	rrc	r13		;
    562c:	0c 10       	rrc	r12		;
    562e:	12 c3       	clrc			
    5630:	0d 10       	rrc	r13		;
    5632:	0c 10       	rrc	r12		;
    5634:	12 c3       	clrc			
    5636:	0d 10       	rrc	r13		;
    5638:	0c 10       	rrc	r12		;
    563a:	12 c3       	clrc			
    563c:	0d 10       	rrc	r13		;
    563e:	0c 10       	rrc	r12		;
    5640:	12 c3       	clrc			
    5642:	0d 10       	rrc	r13		;
    5644:	0c 10       	rrc	r12		;
    5646:	12 c3       	clrc			
    5648:	0d 10       	rrc	r13		;
    564a:	0c 10       	rrc	r12		;
    564c:	12 c3       	clrc			
    564e:	0d 10       	rrc	r13		;
    5650:	0c 10       	rrc	r12		;
    5652:	12 c3       	clrc			
    5654:	0d 10       	rrc	r13		;
    5656:	0c 10       	rrc	r12		;
    5658:	12 c3       	clrc			
    565a:	0d 10       	rrc	r13		;
    565c:	0c 10       	rrc	r12		;
    565e:	c7 4c 01 00 	mov.b	r12,	1(r7)	;
    5662:	d7 46 fd ff 	mov.b	-3(r6),	2(r7)	;
    5666:	02 00 
    5668:	d7 46 fc ff 	mov.b	-4(r6),	3(r7)	;
    566c:	03 00 
    566e:	27 52       	add	#4,	r7	;r2 As==10
    5670:	07 9a       	cmp	r10,	r7	;
    5672:	bb 23       	jnz	$-136    	;abs 0x55ea

00005674 <.L35>:
    5674:	31 50 0e 00 	add	#14,	r1	;#0x000e
    5678:	34 41       	pop	r4		;
    567a:	35 41       	pop	r5		;
    567c:	36 41       	pop	r6		;
    567e:	37 41       	pop	r7		;
    5680:	38 41       	pop	r8		;
    5682:	3a 41       	pop	r10		;
    5684:	30 41       	ret			

00005686 <.L40>:
    5686:	7e 40 38 00 	mov.b	#56,	r14	;#0x0038
    568a:	4f 43       	clr.b	r15		;
    568c:	0e 8c       	sub	r12,	r14	;
    568e:	0f 7d       	subc	r13,	r15	;
    5690:	81 4e 00 00 	mov	r14,	0(r1)	;
    5694:	81 4f 02 00 	mov	r15,	2(r1)	;
    5698:	02 3f       	jmp	$-506    	;abs 0x549e

0000569a <main>:
    569a:	b0 12 24 40 	call	#16420		;#0x4024
    569e:	4c 43       	clr.b	r12		;
    56a0:	30 41       	ret			

000056a2 <getchar_uart>:
    56a2:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    56a6:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    56aa:	30 41       	ret			

000056ac <putchar_uart>:
    56ac:	82 4c 06 00 	mov	r12,	&0x0006	;
    56b0:	82 4d 08 00 	mov	r13,	&0x0008	;
    56b4:	30 41       	ret			

000056b6 <memcpy>:
    56b6:	0f 4c       	mov	r12,	r15	;
    56b8:	0e 5d       	add	r13,	r14	;

000056ba <.L2>:
    56ba:	0d 9e       	cmp	r14,	r13	;
    56bc:	01 20       	jnz	$+4      	;abs 0x56c0

000056be <.Loc.111.1>:
    56be:	30 41       	ret			

000056c0 <.L3>:
    56c0:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000056c4 <.LVL4>:
    56c4:	1f 53       	inc	r15		;
    56c6:	f9 3f       	jmp	$-12     	;abs 0x56ba

000056c8 <memset>:
    56c8:	0e 5c       	add	r12,	r14	;

000056ca <L0^A>:
    56ca:	0f 4c       	mov	r12,	r15	;

000056cc <.L2>:
    56cc:	0f 9e       	cmp	r14,	r15	;
    56ce:	01 20       	jnz	$+4      	;abs 0x56d2

000056d0 <.Loc.104.1>:
    56d0:	30 41       	ret			

000056d2 <.L3>:
    56d2:	1f 53       	inc	r15		;

000056d4 <.LVL4>:
    56d4:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    56d8:	f9 3f       	jmp	$-12     	;abs 0x56cc

000056da <__mspabi_sllll>:
    56da:	0f 4b       	mov	r11,	r15	;

000056dc <L0^A>:
    56dc:	0b 4c       	mov	r12,	r11	;
    56de:	0e 4a       	mov	r10,	r14	;
    56e0:	0d 49       	mov	r9,	r13	;
    56e2:	0c 48       	mov	r8,	r12	;
    56e4:	0b 93       	cmp	#0,	r11	;r3 As==00
    56e6:	01 20       	jnz	$+4      	;abs 0x56ea
    56e8:	30 41       	ret			

000056ea <.L1^B3>:
    56ea:	0c 5c       	rla	r12		;
    56ec:	0d 6d       	rlc	r13		;
    56ee:	0e 6e       	rlc	r14		;
    56f0:	0f 6f       	rlc	r15		;
    56f2:	3b 53       	add	#-1,	r11	;r3 As==11
    56f4:	fa 23       	jnz	$-10     	;abs 0x56ea
    56f6:	30 41       	ret			

000056f8 <.L1^B2>:
    56f8:	3e 53       	add	#-1,	r14	;r3 As==11
    56fa:	12 c3       	clrc			
    56fc:	0d 10       	rrc	r13		;
    56fe:	0c 10       	rrc	r12		;

00005700 <__mspabi_srll>:
    5700:	0e 93       	cmp	#0,	r14	;r3 As==00
    5702:	fa 23       	jnz	$-10     	;abs 0x56f8
    5704:	30 41       	ret			

00005706 <__mspabi_srlll>:
    5706:	0f 4b       	mov	r11,	r15	;
    5708:	0b 4c       	mov	r12,	r11	;
    570a:	0e 4a       	mov	r10,	r14	;
    570c:	0d 49       	mov	r9,	r13	;
    570e:	0c 48       	mov	r8,	r12	;
    5710:	0b 93       	cmp	#0,	r11	;r3 As==00
    5712:	01 20       	jnz	$+4      	;abs 0x5716
    5714:	30 41       	ret			

00005716 <.L1^B3>:
    5716:	12 c3       	clrc			
    5718:	0f 10       	rrc	r15		;
    571a:	0e 10       	rrc	r14		;
    571c:	0d 10       	rrc	r13		;
    571e:	0c 10       	rrc	r12		;
    5720:	3b 53       	add	#-1,	r11	;r3 As==11
    5722:	f9 23       	jnz	$-12     	;abs 0x5716
    5724:	30 41       	ret			

Disassembly of section .rodata:

00005726 <padding>:
    5726:	80 00 00 00 	mova	#0,	r0	;
	...

00005766 <K>:
    5766:	98 2f       	jc	$-206    	;abs 0x5698
    5768:	8a 42 91 44 	mov	r2,	17553(r10); 0x4491
    576c:	37 71       	subc	@r1+,	r7	;
    576e:	cf fb c0 b5 	and.b	r11,	-19008(r15); 0xb5c0
    5772:	a5 db b5 e9 	bis	@r11,	-5707(r5); 0xe9b5
    5776:	5b c2 56 39 	bic.b	&0x3956,r11	;0x3956
    577a:	f1 11       	.word	0x11f1;	????
    577c:	f1 59 a4 82 	add.b	@r9+,	-32092(r1); 0x82a4
    5780:	3f 92       	cmp	#8,	r15	;r2 As==11
    5782:	d5 5e 1c ab 	add.b	-21732(r14),-21864(r5);0xffffab1c, 0xaa98
    5786:	98 aa 
    5788:	07 d8       	bis	r8,	r7	;
    578a:	01 5b       	add	r11,	r1	;
    578c:	83 12       	call	#0		;r3 As==00
    578e:	be 85 31 24 	sub	@r5+,	9265(r14); 0x2431
    5792:	c3 7d 0c 55 	subc.b	r13,	21772(r3); 0x550c
    5796:	74 5d       	add.b	@r13+,	r4	;
    5798:	be 72 fe b1 	subc	#8,	-19970(r14);r2 As==11, 0xb1fe
    579c:	de 80 a7 06 	sub.b	0x06a7,	-25636(r14);PC rel. 0x5e45, 0x9bdc
    57a0:	dc 9b 
    57a2:	74 f1       	and.b	@r1+,	r4	;
    57a4:	9b c1 c1 69 	bic	27073(r1),-7013(r11);0x069c1, 0xe49b
    57a8:	9b e4 
    57aa:	86 47 be ef 	mov	r7,	-4162(r6); 0xefbe
    57ae:	c6 9d c1 0f 	cmp.b	r13,	4033(r6); 0x0fc1
    57b2:	cc a1 0c 24 	dadd.b	r1,	9228(r12); 0x240c
    57b6:	6f 2c       	jc	$+224    	;abs 0x5896
    57b8:	e9 2d       	jc	$+980    	;abs 0x5b8c
    57ba:	aa 84 74 4a 	sub	@r4,	19060(r10); 0x4a74
    57be:	dc a9 b0 5c 	dadd.b	23728(r9),-30502(r12);0x05cb0, 0x88da
    57c2:	da 88 
    57c4:	f9 76 52 51 	subc.b	@r6+,	20818(r9); 0x5152
    57c8:	3e 98       	cmp	@r8+,	r14	;
    57ca:	6d c6       	bic.b	@r6,	r13	;
    57cc:	31 a8       	dadd	@r8+,	r1	;
    57ce:	c8 27       	jz	$-110    	;abs 0x5760
    57d0:	
