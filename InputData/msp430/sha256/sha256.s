Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 b8 56 	call	#22200		;#0x56b8
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <benchmark_main>:
    4024:	0a 12       	push	r10		;
    4026:	08 12       	push	r8		;
    4028:	04 12       	push	r4		;
    402a:	31 80 8c 01 	sub	#396,	r1	;#0x018c
    402e:	0a 41       	mov	r1,	r10	;
    4030:	3a 50 8c 00 	add	#140,	r10	;#0x008c
    4034:	04 41       	mov	r1,	r4	;
    4036:	34 50 8c 01 	add	#396,	r4	;#0x018c

0000403a <.L6>:
    403a:	b0 12 c0 56 	call	#22208		;#0x56c0
    403e:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    4042:	1a 53       	inc	r10		;
    4044:	0a 94       	cmp	r4,	r10	;
    4046:	f9 23       	jnz	$-12     	;abs 0x403a
    4048:	0a 41       	mov	r1,	r10	;
    404a:	3a 50 20 00 	add	#32,	r10	;#0x0020
    404e:	0c 4a       	mov	r10,	r12	;
    4050:	b0 12 d0 40 	call	#16592		;#0x40d0
    4054:	04 41       	mov	r1,	r4	;
    4056:	08 41       	mov	r1,	r8	;

00004058 <.L7>:
    4058:	7c 48       	mov.b	@r8+,	r12	;
    405a:	b0 12 ca 56 	call	#22218		;#0x56ca
    405e:	0a 98       	cmp	r8,	r10	;
    4060:	fb 23       	jnz	$-8      	;abs 0x4058
    4062:	3e 40 00 01 	mov	#256,	r14	;#0x0100
    4066:	4f 43       	clr.b	r15		;
    4068:	0d 41       	mov	r1,	r13	;
    406a:	3d 50 8c 00 	add	#140,	r13	;#0x008c
    406e:	0c 4a       	mov	r10,	r12	;
    4070:	b0 12 4a 41 	call	#16714		;#0x414a
    4074:	08 41       	mov	r1,	r8	;
    4076:	08 53       	add	#0,	r8	;r3 As==00

00004078 <.L8>:
    4078:	7c 48       	mov.b	@r8+,	r12	;
    407a:	b0 12 ca 56 	call	#22218		;#0x56ca
    407e:	0a 98       	cmp	r8,	r10	;
    4080:	fb 23       	jnz	$-8      	;abs 0x4078
    4082:	0d 41       	mov	r1,	r13	;
    4084:	0c 4a       	mov	r10,	r12	;
    4086:	b0 12 82 54 	call	#21634		;#0x5482

0000408a <.L9>:
    408a:	7c 44       	mov.b	@r4+,	r12	;
    408c:	b0 12 ca 56 	call	#22218		;#0x56ca
    4090:	0a 94       	cmp	r4,	r10	;
    4092:	fb 23       	jnz	$-8      	;abs 0x408a
    4094:	4c 43       	clr.b	r12		;
    4096:	4d 43       	clr.b	r13		;
    4098:	31 50 8c 01 	add	#396,	r1	;#0x018c
    409c:	34 41       	pop	r4		;
    409e:	38 41       	pop	r8		;
    40a0:	3a 41       	pop	r10		;
    40a2:	30 41       	ret			

000040a4 <burnStack>:
    40a4:	0a 12       	push	r10		;
    40a6:	31 80 80 00 	sub	#128,	r1	;#0x0080
    40aa:	0a 4c       	mov	r12,	r10	;
    40ac:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    40b0:	4d 43       	clr.b	r13		;
    40b2:	0c 41       	mov	r1,	r12	;
    40b4:	b0 12 e6 56 	call	#22246		;#0x56e6
    40b8:	0c 4a       	mov	r10,	r12	;
    40ba:	3c 50 80 ff 	add	#-128,	r12	;#0xff80
    40be:	4d 43       	clr.b	r13		;
    40c0:	0d 9c       	cmp	r12,	r13	;
    40c2:	02 34       	jge	$+6      	;abs 0x40c8
    40c4:	b0 12 a4 40 	call	#16548		;#0x40a4

000040c8 <.L1>:
    40c8:	31 50 80 00 	add	#128,	r1	;#0x0080
    40cc:	3a 41       	pop	r10		;
    40ce:	30 41       	ret			

000040d0 <sha256_init>:
    40d0:	8c 43 00 00 	mov	#0,	0(r12)	;r3 As==00
    40d4:	8c 43 02 00 	mov	#0,	2(r12)	;r3 As==00
    40d8:	8c 43 04 00 	mov	#0,	4(r12)	;r3 As==00
    40dc:	8c 43 06 00 	mov	#0,	6(r12)	;r3 As==00
    40e0:	bc 40 67 e6 	mov	#-6553,	8(r12)	;#0xe667
    40e4:	08 00 
    40e6:	bc 40 09 6a 	mov	#27145,	10(r12)	;#0x6a09, 0x000a
    40ea:	0a 00 
    40ec:	bc 40 85 ae 	mov	#-20859,12(r12)	;#0xae85, 0x000c
    40f0:	0c 00 
    40f2:	bc 40 67 bb 	mov	#-17561,14(r12)	;#0xbb67, 0x000e
    40f6:	0e 00 
    40f8:	bc 40 72 f3 	mov	#-3214,	16(r12)	;#0xf372, 0x0010
    40fc:	10 00 
    40fe:	bc 40 6e 3c 	mov	#15470,	18(r12)	;#0x3c6e, 0x0012
    4102:	12 00 
    4104:	bc 40 3a f5 	mov	#-2758,	20(r12)	;#0xf53a, 0x0014
    4108:	14 00 
    410a:	bc 40 4f a5 	mov	#-23217,22(r12)	;#0xa54f, 0x0016
    410e:	16 00 
    4110:	bc 40 7f 52 	mov	#21119,	24(r12)	;#0x527f, 0x0018
    4114:	18 00 
    4116:	bc 40 0e 51 	mov	#20750,	26(r12)	;#0x510e, 0x001a
    411a:	1a 00 
    411c:	bc 40 8c 68 	mov	#26764,	28(r12)	;#0x688c, 0x001c
    4120:	1c 00 
    4122:	bc 40 05 9b 	mov	#-25851,30(r12)	;#0x9b05, 0x001e
    4126:	1e 00 
    4128:	bc 40 ab d9 	mov	#-9813,	32(r12)	;#0xd9ab, 0x0020
    412c:	20 00 
    412e:	bc 40 83 1f 	mov	#8067,	34(r12)	;#0x1f83, 0x0022
    4132:	22 00 
    4134:	bc 40 19 cd 	mov	#-13031,36(r12)	;#0xcd19, 0x0024
    4138:	24 00 
    413a:	bc 40 e0 5b 	mov	#23520,	38(r12)	;#0x5be0, 0x0026
    413e:	26 00 
    4140:	8c 43 28 00 	mov	#0,	40(r12)	;r3 As==00, 0x0028
    4144:	8c 43 2a 00 	mov	#0,	42(r12)	;r3 As==00, 0x002a
    4148:	30 41       	ret			

0000414a <sha256_update>:
    414a:	0a 12       	push	r10		;
    414c:	08 12       	push	r8		;
    414e:	07 12       	push	r7		;
    4150:	06 12       	push	r6		;
    4152:	05 12       	push	r5		;
    4154:	04 12       	push	r4		;
    4156:	31 80 52 01 	sub	#338,	r1	;#0x0152
    415a:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    415e:	81 4d 30 00 	mov	r13,	48(r1)	; 0x0030
    4162:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    4166:	81 4f 28 00 	mov	r15,	40(r1)	; 0x0028
    416a:	0c 4e       	mov	r14,	r12	;
    416c:	0c df       	bis	r15,	r12	;
    416e:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4172:	0c 93       	cmp	#0,	r12	;r3 As==00
    4174:	62 20       	jnz	$+198    	;abs 0x423a
    4176:	30 40 2e 54 	br	#0x542e		;

0000417a <.L32>:
    417a:	17 91 28 00 	cmp	40(r1),	r7	;0x00028
    417e:	02 20       	jnz	$+6      	;abs 0x4184
    4180:	30 40 40 54 	br	#0x5440		;

00004184 <.L8>:
    4184:	0a 46       	mov	r6,	r10	;
    4186:	3c 50 2c 00 	add	#44,	r12	;#0x002c
    418a:	0e 46       	mov	r6,	r14	;
    418c:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    4190:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    4194:	b0 12 d4 56 	call	#22228		;#0x56d4
    4198:	0c 46       	mov	r6,	r12	;
    419a:	0d 47       	mov	r7,	r13	;
    419c:	0c 5c       	rla	r12		;
    419e:	0d 6d       	rlc	r13		;
    41a0:	0c 5c       	rla	r12		;
    41a2:	0d 6d       	rlc	r13		;
    41a4:	0c 5c       	rla	r12		;
    41a6:	0d 6d       	rlc	r13		;
    41a8:	04 4d       	mov	r13,	r4	;
    41aa:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    41ae:	1d 48 02 00 	mov	2(r8),	r13	;
    41b2:	05 48       	mov	r8,	r5	;
    41b4:	18 48 04 00 	mov	4(r8),	r8	;
    41b8:	0e 45       	mov	r5,	r14	;
    41ba:	15 45 06 00 	mov	6(r5),	r5	;
    41be:	0f 4c       	mov	r12,	r15	;
    41c0:	2f 5e       	add	@r14,	r15	;
    41c2:	5e 43       	mov.b	#1,	r14	;r3 As==01
    41c4:	0f 9c       	cmp	r12,	r15	;
    41c6:	01 28       	jnc	$+4      	;abs 0x41ca
    41c8:	4e 43       	clr.b	r14		;

000041ca <.L10>:
    41ca:	0d 54       	add	r4,	r13	;
    41cc:	5c 43       	mov.b	#1,	r12	;r3 As==01
    41ce:	0d 94       	cmp	r4,	r13	;
    41d0:	01 28       	jnc	$+4      	;abs 0x41d4
    41d2:	4c 43       	clr.b	r12		;

000041d4 <.L11>:
    41d4:	0e 5d       	add	r13,	r14	;
    41d6:	54 43       	mov.b	#1,	r4	;r3 As==01
    41d8:	0e 9d       	cmp	r13,	r14	;
    41da:	01 28       	jnc	$+4      	;abs 0x41de
    41dc:	44 43       	clr.b	r4		;

000041de <.L12>:
    41de:	0c d4       	bis	r4,	r12	;
    41e0:	4d 43       	clr.b	r13		;
    41e2:	0c 58       	add	r8,	r12	;
    41e4:	54 43       	mov.b	#1,	r4	;r3 As==01
    41e6:	0c 98       	cmp	r8,	r12	;
    41e8:	01 28       	jnc	$+4      	;abs 0x41ec
    41ea:	44 43       	clr.b	r4		;

000041ec <.L14>:
    41ec:	0d d4       	bis	r4,	r13	;
    41ee:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    41f2:	88 4f 00 00 	mov	r15,	0(r8)	;
    41f6:	88 4e 02 00 	mov	r14,	2(r8)	;
    41fa:	88 4c 04 00 	mov	r12,	4(r8)	;
    41fe:	0d 55       	add	r5,	r13	;
    4200:	88 4d 06 00 	mov	r13,	6(r8)	;
    4204:	0c 46       	mov	r6,	r12	;
    4206:	1c 58 28 00 	add	40(r8),	r12	;0x00028
    420a:	1d 48 2a 00 	mov	42(r8),	r13	;0x0002a
    420e:	0d 67       	addc	r7,	r13	;
    4210:	88 4c 28 00 	mov	r12,	40(r8)	; 0x0028
    4214:	88 4d 2a 00 	mov	r13,	42(r8)	; 0x002a
    4218:	81 5a 30 00 	add	r10,	48(r1)	; 0x0030
    421c:	81 86 26 00 	sub	r6,	38(r1)	; 0x0026
    4220:	81 77 28 00 	subc	r7,	40(r1)	; 0x0028
    4224:	3c 90 40 00 	cmp	#64,	r12	;#0x0040
    4228:	1c 24       	jz	$+58     	;abs 0x4262

0000422a <.L15>:
    422a:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    422e:	1c d1 28 00 	bis	40(r1),	r12	;0x00028
    4232:	0c 93       	cmp	#0,	r12	;r3 As==00
    4234:	02 20       	jnz	$+6      	;abs 0x423a
    4236:	30 40 28 54 	br	#0x5428		;

0000423a <.L6>:
    423a:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
    423e:	1c 45 28 00 	mov	40(r5),	r12	;0x00028
    4242:	1d 45 2a 00 	mov	42(r5),	r13	;0x0002a
    4246:	76 40 40 00 	mov.b	#64,	r6	;#0x0040
    424a:	47 43       	clr.b	r7		;
    424c:	06 8c       	sub	r12,	r6	;
    424e:	07 7d       	subc	r13,	r7	;
    4250:	1e 41 28 00 	mov	40(r1),	r14	;0x00028
    4254:	0e 97       	cmp	r7,	r14	;
    4256:	91 2f       	jc	$-220    	;abs 0x417a
    4258:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    425c:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    4260:	91 3f       	jmp	$-220    	;abs 0x4184

00004262 <.L30>:
    4262:	0d 93       	cmp	#0,	r13	;r3 As==00
    4264:	e2 23       	jnz	$-58     	;abs 0x422a
    4266:	0f 48       	mov	r8,	r15	;
    4268:	3f 50 2c 00 	add	#44,	r15	;#0x002c
    426c:	0c 41       	mov	r1,	r12	;
    426e:	3c 50 52 00 	add	#82,	r12	;#0x0052
    4272:	07 41       	mov	r1,	r7	;
    4274:	37 50 92 00 	add	#146,	r7	;#0x0092

00004278 <.L16>:
    4278:	2d 4f       	mov	@r15,	r13	;
    427a:	1e 4f 02 00 	mov	2(r15),	r14	;
    427e:	2f 52       	add	#4,	r15	;r2 As==10
    4280:	2c 52       	add	#4,	r12	;r2 As==10
    4282:	08 4e       	mov	r14,	r8	;
    4284:	08 58       	rla	r8		;
    4286:	08 58       	rla	r8		;
    4288:	08 58       	rla	r8		;
    428a:	08 58       	rla	r8		;
    428c:	08 58       	rla	r8		;
    428e:	08 58       	rla	r8		;
    4290:	08 58       	rla	r8		;
    4292:	08 58       	rla	r8		;
    4294:	0a 4d       	mov	r13,	r10	;
    4296:	0a 5a       	rla	r10		;
    4298:	0a 5a       	rla	r10		;
    429a:	0a 5a       	rla	r10		;
    429c:	0a 5a       	rla	r10		;
    429e:	0a 5a       	rla	r10		;
    42a0:	0a 5a       	rla	r10		;
    42a2:	0a 5a       	rla	r10		;
    42a4:	0a 5a       	rla	r10		;
    42a6:	12 c3       	clrc			
    42a8:	0e 10       	rrc	r14		;
    42aa:	12 c3       	clrc			
    42ac:	0e 10       	rrc	r14		;
    42ae:	12 c3       	clrc			
    42b0:	0e 10       	rrc	r14		;
    42b2:	12 c3       	clrc			
    42b4:	0e 10       	rrc	r14		;
    42b6:	12 c3       	clrc			
    42b8:	0e 10       	rrc	r14		;
    42ba:	12 c3       	clrc			
    42bc:	0e 10       	rrc	r14		;
    42be:	12 c3       	clrc			
    42c0:	0e 10       	rrc	r14		;
    42c2:	12 c3       	clrc			
    42c4:	0e 10       	rrc	r14		;
    42c6:	12 c3       	clrc			
    42c8:	0d 10       	rrc	r13		;
    42ca:	12 c3       	clrc			
    42cc:	0d 10       	rrc	r13		;
    42ce:	12 c3       	clrc			
    42d0:	0d 10       	rrc	r13		;
    42d2:	12 c3       	clrc			
    42d4:	0d 10       	rrc	r13		;
    42d6:	12 c3       	clrc			
    42d8:	0d 10       	rrc	r13		;
    42da:	12 c3       	clrc			
    42dc:	0d 10       	rrc	r13		;
    42de:	12 c3       	clrc			
    42e0:	0d 10       	rrc	r13		;
    42e2:	12 c3       	clrc			
    42e4:	0d 10       	rrc	r13		;
    42e6:	08 de       	bis	r14,	r8	;
    42e8:	8c 48 fc ff 	mov	r8,	-4(r12)	; 0xfffc
    42ec:	0a dd       	bis	r13,	r10	;
    42ee:	8c 4a fe ff 	mov	r10,	-2(r12)	; 0xfffe
    42f2:	0c 97       	cmp	r7,	r12	;
    42f4:	c1 23       	jnz	$-124    	;abs 0x4278
    42f6:	0a 41       	mov	r1,	r10	;
    42f8:	3a 50 52 00 	add	#82,	r10	;#0x0052
    42fc:	0c 41       	mov	r1,	r12	;
    42fe:	3c 50 12 01 	add	#274,	r12	;#0x0112
    4302:	81 4c 00 00 	mov	r12,	0(r1)	;

00004306 <.L17>:
    4306:	1e 4a 38 00 	mov	56(r10),r14	;0x00038
    430a:	1f 4a 3a 00 	mov	58(r10),r15	;0x0003a
    430e:	17 4a 26 00 	mov	38(r10),r7	;0x00026
    4312:	1c 4a 04 00 	mov	4(r10),	r12	;
    4316:	1d 4a 06 00 	mov	6(r10),	r13	;
    431a:	06 4e       	mov	r14,	r6	;
    431c:	12 c3       	clrc			
    431e:	06 10       	rrc	r6		;
    4320:	08 4f       	mov	r15,	r8	;
    4322:	08 58       	rla	r8		;
    4324:	08 58       	rla	r8		;
    4326:	08 58       	rla	r8		;
    4328:	08 58       	rla	r8		;
    432a:	08 58       	rla	r8		;
    432c:	08 58       	rla	r8		;
    432e:	08 58       	rla	r8		;
    4330:	08 58       	rla	r8		;
    4332:	08 58       	rla	r8		;
    4334:	08 58       	rla	r8		;
    4336:	08 58       	rla	r8		;
    4338:	08 58       	rla	r8		;
    433a:	08 58       	rla	r8		;
    433c:	08 58       	rla	r8		;
    433e:	08 58       	rla	r8		;
    4340:	08 d6       	bis	r6,	r8	;
    4342:	04 4f       	mov	r15,	r4	;
    4344:	12 c3       	clrc			
    4346:	04 10       	rrc	r4		;
    4348:	06 4e       	mov	r14,	r6	;
    434a:	06 56       	rla	r6		;
    434c:	06 56       	rla	r6		;
    434e:	06 56       	rla	r6		;
    4350:	06 56       	rla	r6		;
    4352:	06 56       	rla	r6		;
    4354:	06 56       	rla	r6		;
    4356:	06 56       	rla	r6		;
    4358:	06 56       	rla	r6		;
    435a:	06 56       	rla	r6		;
    435c:	06 56       	rla	r6		;
    435e:	06 56       	rla	r6		;
    4360:	06 56       	rla	r6		;
    4362:	06 56       	rla	r6		;
    4364:	06 56       	rla	r6		;
    4366:	06 56       	rla	r6		;
    4368:	04 d6       	bis	r6,	r4	;
    436a:	05 4e       	mov	r14,	r5	;
    436c:	12 c3       	clrc			
    436e:	05 10       	rrc	r5		;
    4370:	12 c3       	clrc			
    4372:	05 10       	rrc	r5		;
    4374:	12 c3       	clrc			
    4376:	05 10       	rrc	r5		;
    4378:	06 4f       	mov	r15,	r6	;
    437a:	06 56       	rla	r6		;
    437c:	06 56       	rla	r6		;
    437e:	06 56       	rla	r6		;
    4380:	06 56       	rla	r6		;
    4382:	06 56       	rla	r6		;
    4384:	06 56       	rla	r6		;
    4386:	06 56       	rla	r6		;
    4388:	06 56       	rla	r6		;
    438a:	06 56       	rla	r6		;
    438c:	06 56       	rla	r6		;
    438e:	06 56       	rla	r6		;
    4390:	06 56       	rla	r6		;
    4392:	06 56       	rla	r6		;
    4394:	05 d6       	bis	r6,	r5	;
    4396:	06 4f       	mov	r15,	r6	;
    4398:	12 c3       	clrc			
    439a:	06 10       	rrc	r6		;
    439c:	12 c3       	clrc			
    439e:	06 10       	rrc	r6		;
    43a0:	12 c3       	clrc			
    43a2:	06 10       	rrc	r6		;
    43a4:	0b 4e       	mov	r14,	r11	;
    43a6:	0b 5b       	rla	r11		;
    43a8:	0b 5b       	rla	r11		;
    43aa:	0b 5b       	rla	r11		;
    43ac:	0b 5b       	rla	r11		;
    43ae:	0b 5b       	rla	r11		;
    43b0:	0b 5b       	rla	r11		;
    43b2:	0b 5b       	rla	r11		;
    43b4:	0b 5b       	rla	r11		;
    43b6:	0b 5b       	rla	r11		;
    43b8:	0b 5b       	rla	r11		;
    43ba:	0b 5b       	rla	r11		;
    43bc:	0b 5b       	rla	r11		;
    43be:	0b 5b       	rla	r11		;
    43c0:	06 db       	bis	r11,	r6	;
    43c2:	06 e4       	xor	r4,	r6	;
    43c4:	08 e5       	xor	r5,	r8	;
    43c6:	04 4e       	mov	r14,	r4	;
    43c8:	05 4f       	mov	r15,	r5	;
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
    43e8:	12 c3       	clrc			
    43ea:	05 10       	rrc	r5		;
    43ec:	04 10       	rrc	r4		;
    43ee:	12 c3       	clrc			
    43f0:	05 10       	rrc	r5		;
    43f2:	04 10       	rrc	r4		;
    43f4:	12 c3       	clrc			
    43f6:	05 10       	rrc	r5		;
    43f8:	04 10       	rrc	r4		;
    43fa:	12 c3       	clrc			
    43fc:	05 10       	rrc	r5		;
    43fe:	04 10       	rrc	r4		;
    4400:	12 c3       	clrc			
    4402:	05 10       	rrc	r5		;
    4404:	04 10       	rrc	r4		;
    4406:	0e 44       	mov	r4,	r14	;
    4408:	0e e6       	xor	r6,	r14	;
    440a:	0f 45       	mov	r5,	r15	;
    440c:	0f e8       	xor	r8,	r15	;
    440e:	18 4a 24 00 	mov	36(r10),r8	;0x00024
    4412:	38 5a       	add	@r10+,	r8	;
    4414:	37 6a       	addc	@r10+,	r7	;
    4416:	0e 58       	add	r8,	r14	;
    4418:	0f 67       	addc	r7,	r15	;
    441a:	07 4d       	mov	r13,	r7	;
    441c:	07 57       	rla	r7		;
    441e:	07 57       	rla	r7		;
    4420:	07 57       	rla	r7		;
    4422:	07 57       	rla	r7		;
    4424:	07 57       	rla	r7		;
    4426:	07 57       	rla	r7		;
    4428:	07 57       	rla	r7		;
    442a:	07 57       	rla	r7		;
    442c:	07 57       	rla	r7		;
    442e:	08 4c       	mov	r12,	r8	;
    4430:	12 c3       	clrc			
    4432:	08 10       	rrc	r8		;
    4434:	12 c3       	clrc			
    4436:	08 10       	rrc	r8		;
    4438:	12 c3       	clrc			
    443a:	08 10       	rrc	r8		;
    443c:	12 c3       	clrc			
    443e:	08 10       	rrc	r8		;
    4440:	12 c3       	clrc			
    4442:	08 10       	rrc	r8		;
    4444:	12 c3       	clrc			
    4446:	08 10       	rrc	r8		;
    4448:	12 c3       	clrc			
    444a:	08 10       	rrc	r8		;
    444c:	08 d7       	bis	r7,	r8	;
    444e:	05 4c       	mov	r12,	r5	;
    4450:	05 55       	rla	r5		;
    4452:	05 55       	rla	r5		;
    4454:	05 55       	rla	r5		;
    4456:	05 55       	rla	r5		;
    4458:	05 55       	rla	r5		;
    445a:	05 55       	rla	r5		;
    445c:	05 55       	rla	r5		;
    445e:	05 55       	rla	r5		;
    4460:	05 55       	rla	r5		;
    4462:	07 4d       	mov	r13,	r7	;
    4464:	12 c3       	clrc			
    4466:	07 10       	rrc	r7		;
    4468:	12 c3       	clrc			
    446a:	07 10       	rrc	r7		;
    446c:	12 c3       	clrc			
    446e:	07 10       	rrc	r7		;
    4470:	12 c3       	clrc			
    4472:	07 10       	rrc	r7		;
    4474:	12 c3       	clrc			
    4476:	07 10       	rrc	r7		;
    4478:	12 c3       	clrc			
    447a:	07 10       	rrc	r7		;
    447c:	12 c3       	clrc			
    447e:	07 10       	rrc	r7		;
    4480:	05 d7       	bis	r7,	r5	;
    4482:	06 4c       	mov	r12,	r6	;
    4484:	12 c3       	clrc			
    4486:	06 10       	rrc	r6		;
    4488:	12 c3       	clrc			
    448a:	06 10       	rrc	r6		;
    448c:	07 4d       	mov	r13,	r7	;
    448e:	07 57       	rla	r7		;
    4490:	07 57       	rla	r7		;
    4492:	07 57       	rla	r7		;
    4494:	07 57       	rla	r7		;
    4496:	07 57       	rla	r7		;
    4498:	07 57       	rla	r7		;
    449a:	07 57       	rla	r7		;
    449c:	07 57       	rla	r7		;
    449e:	07 57       	rla	r7		;
    44a0:	07 57       	rla	r7		;
    44a2:	07 57       	rla	r7		;
    44a4:	07 57       	rla	r7		;
    44a6:	07 57       	rla	r7		;
    44a8:	07 57       	rla	r7		;
    44aa:	07 d6       	bis	r6,	r7	;
    44ac:	06 4d       	mov	r13,	r6	;
    44ae:	12 c3       	clrc			
    44b0:	06 10       	rrc	r6		;
    44b2:	12 c3       	clrc			
    44b4:	06 10       	rrc	r6		;
    44b6:	04 4c       	mov	r12,	r4	;
    44b8:	04 54       	rla	r4		;
    44ba:	04 54       	rla	r4		;
    44bc:	04 54       	rla	r4		;
    44be:	04 54       	rla	r4		;
    44c0:	04 54       	rla	r4		;
    44c2:	04 54       	rla	r4		;
    44c4:	04 54       	rla	r4		;
    44c6:	04 54       	rla	r4		;
    44c8:	04 54       	rla	r4		;
    44ca:	04 54       	rla	r4		;
    44cc:	04 54       	rla	r4		;
    44ce:	04 54       	rla	r4		;
    44d0:	04 54       	rla	r4		;
    44d2:	04 54       	rla	r4		;
    44d4:	06 d4       	bis	r4,	r6	;
    44d6:	08 e6       	xor	r6,	r8	;
    44d8:	05 e7       	xor	r7,	r5	;
    44da:	06 4c       	mov	r12,	r6	;
    44dc:	07 4d       	mov	r13,	r7	;
    44de:	12 c3       	clrc			
    44e0:	07 10       	rrc	r7		;
    44e2:	06 10       	rrc	r6		;
    44e4:	12 c3       	clrc			
    44e6:	07 10       	rrc	r7		;
    44e8:	06 10       	rrc	r6		;
    44ea:	12 c3       	clrc			
    44ec:	07 10       	rrc	r7		;
    44ee:	06 10       	rrc	r6		;
    44f0:	0d 48       	mov	r8,	r13	;
    44f2:	0d e6       	xor	r6,	r13	;
    44f4:	0c 45       	mov	r5,	r12	;
    44f6:	0c e7       	xor	r7,	r12	;
    44f8:	0e 5d       	add	r13,	r14	;
    44fa:	8a 4e 3c 00 	mov	r14,	60(r10)	; 0x003c
    44fe:	0f 6c       	addc	r12,	r15	;
    4500:	8a 4f 3e 00 	mov	r15,	62(r10)	; 0x003e
    4504:	2a 91       	cmp	@r1,	r10	;
    4506:	ff 22       	jnz	$-512    	;abs 0x4306
    4508:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
    450c:	91 45 08 00 	mov	8(r5),	50(r1)	; 0x0032
    4510:	32 00 
    4512:	91 45 0a 00 	mov	10(r5),	66(r1)	;0x0000a, 0x0042
    4516:	42 00 
    4518:	91 45 0c 00 	mov	12(r5),	52(r1)	;0x0000c, 0x0034
    451c:	34 00 
    451e:	91 45 0e 00 	mov	14(r5),	68(r1)	;0x0000e, 0x0044
    4522:	44 00 
    4524:	91 45 10 00 	mov	16(r5),	54(r1)	;0x00010, 0x0036
    4528:	36 00 
    452a:	91 45 12 00 	mov	18(r5),	70(r1)	;0x00012, 0x0046
    452e:	46 00 
    4530:	91 45 14 00 	mov	20(r5),	56(r1)	;0x00014, 0x0038
    4534:	38 00 
    4536:	91 45 16 00 	mov	22(r5),	72(r1)	;0x00016, 0x0048
    453a:	48 00 
    453c:	91 45 18 00 	mov	24(r5),	58(r1)	;0x00018, 0x003a
    4540:	3a 00 
    4542:	91 45 1a 00 	mov	26(r5),	74(r1)	;0x0001a, 0x004a
    4546:	4a 00 
    4548:	91 45 1c 00 	mov	28(r5),	60(r1)	;0x0001c, 0x003c
    454c:	3c 00 
    454e:	91 45 1e 00 	mov	30(r5),	76(r1)	;0x0001e, 0x004c
    4552:	4c 00 
    4554:	91 45 20 00 	mov	32(r5),	62(r1)	;0x00020, 0x003e
    4558:	3e 00 
    455a:	91 45 22 00 	mov	34(r5),	78(r1)	;0x00022, 0x004e
    455e:	4e 00 
    4560:	91 45 24 00 	mov	36(r5),	64(r1)	;0x00024, 0x0040
    4564:	40 00 
    4566:	91 45 26 00 	mov	38(r5),	80(r1)	;0x00026, 0x0050
    456a:	50 00 
    456c:	91 41 38 00 	mov	56(r1),	0(r1)	;0x00038
    4570:	00 00 
    4572:	91 41 48 00 	mov	72(r1),	14(r1)	;0x00048, 0x000e
    4576:	0e 00 
    4578:	91 41 36 00 	mov	54(r1),	2(r1)	;0x00036
    457c:	02 00 
    457e:	91 41 46 00 	mov	70(r1),	16(r1)	;0x00046, 0x0010
    4582:	10 00 
    4584:	91 41 34 00 	mov	52(r1),	4(r1)	;0x00034
    4588:	04 00 
    458a:	91 41 44 00 	mov	68(r1),	18(r1)	;0x00044, 0x0012
    458e:	12 00 
    4590:	91 41 32 00 	mov	50(r1),	6(r1)	;0x00032
    4594:	06 00 
    4596:	91 41 42 00 	mov	66(r1),	20(r1)	;0x00042, 0x0014
    459a:	14 00 
    459c:	91 41 3e 00 	mov	62(r1),	10(r1)	;0x0003e, 0x000a
    45a0:	0a 00 
    45a2:	91 41 4e 00 	mov	78(r1),	24(r1)	;0x0004e, 0x0018
    45a6:	18 00 
    45a8:	91 41 3c 00 	mov	60(r1),	12(r1)	;0x0003c, 0x000c
    45ac:	0c 00 
    45ae:	91 41 4c 00 	mov	76(r1),	26(r1)	;0x0004c, 0x001a
    45b2:	1a 00 
    45b4:	91 41 40 00 	mov	64(r1),	8(r1)	;0x00040
    45b8:	08 00 
    45ba:	91 41 50 00 	mov	80(r1),	22(r1)	;0x00050, 0x0016
    45be:	16 00 
    45c0:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    45c4:	1f 41 4a 00 	mov	74(r1),	r15	;0x0004a
    45c8:	b1 40 a5 db 	mov	#-9307,	36(r1)	;#0xdba5, 0x0024
    45cc:	24 00 
    45ce:	b1 40 b5 e9 	mov	#-5707,	46(r1)	;#0xe9b5, 0x002e
    45d2:	2e 00 
    45d4:	b1 40 cf fb 	mov	#-1073,	34(r1)	;#0xfbcf, 0x0022
    45d8:	22 00 
    45da:	b1 40 c0 b5 	mov	#-19008,44(r1)	;#0xb5c0, 0x002c
    45de:	2c 00 
    45e0:	b1 40 91 44 	mov	#17553,	32(r1)	;#0x4491, 0x0020
    45e4:	20 00 
    45e6:	b1 40 37 71 	mov	#28983,	42(r1)	;#0x7137, 0x002a
    45ea:	2a 00 
    45ec:	3a 40 98 2f 	mov	#12184,	r10	;#0x2f98
    45f0:	38 40 8a 42 	mov	#17034,	r8	;#0x428a
    45f4:	0e 41       	mov	r1,	r14	;
    45f6:	3e 50 52 00 	add	#82,	r14	;#0x0052
    45fa:	b1 40 84 57 	mov	#22404,	28(r1)	;#0x5784, 0x001c
    45fe:	1c 00 
    4600:	04 4a       	mov	r10,	r4	;
    4602:	05 48       	mov	r8,	r5	;
    4604:	17 3c       	jmp	$+48     	;abs 0x4634

00004606 <.L33>:
    4606:	17 41 1c 00 	mov	28(r1),	r7	;0x0001c
    460a:	24 47       	mov	@r7,	r4	;
    460c:	15 47 02 00 	mov	2(r7),	r5	;
    4610:	91 47 04 00 	mov	4(r7),	32(r1)	; 0x0020
    4614:	20 00 
    4616:	91 47 06 00 	mov	6(r7),	42(r1)	; 0x002a
    461a:	2a 00 
    461c:	91 47 08 00 	mov	8(r7),	34(r1)	; 0x0022
    4620:	22 00 
    4622:	91 47 0a 00 	mov	10(r7),	44(r1)	;0x0000a, 0x002c
    4626:	2c 00 
    4628:	91 47 0c 00 	mov	12(r7),	36(r1)	;0x0000c, 0x0024
    462c:	24 00 
    462e:	91 47 0e 00 	mov	14(r7),	46(r1)	;0x0000e, 0x002e
    4632:	2e 00 

00004634 <.L19>:
    4634:	0a 4f       	mov	r15,	r10	;
    4636:	0a 5a       	rla	r10		;
    4638:	0a 5a       	rla	r10		;
    463a:	0a 5a       	rla	r10		;
    463c:	0a 5a       	rla	r10		;
    463e:	0a 5a       	rla	r10		;
    4640:	0a 5a       	rla	r10		;
    4642:	0a 5a       	rla	r10		;
    4644:	0a 5a       	rla	r10		;
    4646:	0a 5a       	rla	r10		;
    4648:	0a 5a       	rla	r10		;
    464a:	0c 4d       	mov	r13,	r12	;
    464c:	12 c3       	clrc			
    464e:	0c 10       	rrc	r12		;
    4650:	12 c3       	clrc			
    4652:	0c 10       	rrc	r12		;
    4654:	12 c3       	clrc			
    4656:	0c 10       	rrc	r12		;
    4658:	12 c3       	clrc			
    465a:	0c 10       	rrc	r12		;
    465c:	12 c3       	clrc			
    465e:	0c 10       	rrc	r12		;
    4660:	12 c3       	clrc			
    4662:	0c 10       	rrc	r12		;
    4664:	07 4a       	mov	r10,	r7	;
    4666:	07 dc       	bis	r12,	r7	;
    4668:	06 4d       	mov	r13,	r6	;
    466a:	06 56       	rla	r6		;
    466c:	06 56       	rla	r6		;
    466e:	06 56       	rla	r6		;
    4670:	06 56       	rla	r6		;
    4672:	06 56       	rla	r6		;
    4674:	06 56       	rla	r6		;
    4676:	06 56       	rla	r6		;
    4678:	06 56       	rla	r6		;
    467a:	06 56       	rla	r6		;
    467c:	06 56       	rla	r6		;
    467e:	0c 4f       	mov	r15,	r12	;
    4680:	12 c3       	clrc			
    4682:	0c 10       	rrc	r12		;
    4684:	12 c3       	clrc			
    4686:	0c 10       	rrc	r12		;
    4688:	12 c3       	clrc			
    468a:	0c 10       	rrc	r12		;
    468c:	12 c3       	clrc			
    468e:	0c 10       	rrc	r12		;
    4690:	12 c3       	clrc			
    4692:	0c 10       	rrc	r12		;
    4694:	12 c3       	clrc			
    4696:	0c 10       	rrc	r12		;
    4698:	0c d6       	bis	r6,	r12	;
    469a:	08 4f       	mov	r15,	r8	;
    469c:	08 58       	rla	r8		;
    469e:	08 58       	rla	r8		;
    46a0:	08 58       	rla	r8		;
    46a2:	08 58       	rla	r8		;
    46a4:	08 58       	rla	r8		;
    46a6:	0a 4d       	mov	r13,	r10	;
    46a8:	12 c3       	clrc			
    46aa:	0a 10       	rrc	r10		;
    46ac:	12 c3       	clrc			
    46ae:	0a 10       	rrc	r10		;
    46b0:	12 c3       	clrc			
    46b2:	0a 10       	rrc	r10		;
    46b4:	12 c3       	clrc			
    46b6:	0a 10       	rrc	r10		;
    46b8:	12 c3       	clrc			
    46ba:	0a 10       	rrc	r10		;
    46bc:	12 c3       	clrc			
    46be:	0a 10       	rrc	r10		;
    46c0:	12 c3       	clrc			
    46c2:	0a 10       	rrc	r10		;
    46c4:	12 c3       	clrc			
    46c6:	0a 10       	rrc	r10		;
    46c8:	12 c3       	clrc			
    46ca:	0a 10       	rrc	r10		;
    46cc:	12 c3       	clrc			
    46ce:	0a 10       	rrc	r10		;
    46d0:	12 c3       	clrc			
    46d2:	0a 10       	rrc	r10		;
    46d4:	0a d8       	bis	r8,	r10	;
    46d6:	08 4d       	mov	r13,	r8	;
    46d8:	08 58       	rla	r8		;
    46da:	08 58       	rla	r8		;
    46dc:	08 58       	rla	r8		;
    46de:	08 58       	rla	r8		;
    46e0:	08 58       	rla	r8		;
    46e2:	06 4f       	mov	r15,	r6	;
    46e4:	12 c3       	clrc			
    46e6:	06 10       	rrc	r6		;
    46e8:	12 c3       	clrc			
    46ea:	06 10       	rrc	r6		;
    46ec:	12 c3       	clrc			
    46ee:	06 10       	rrc	r6		;
    46f0:	12 c3       	clrc			
    46f2:	06 10       	rrc	r6		;
    46f4:	12 c3       	clrc			
    46f6:	06 10       	rrc	r6		;
    46f8:	12 c3       	clrc			
    46fa:	06 10       	rrc	r6		;
    46fc:	12 c3       	clrc			
    46fe:	06 10       	rrc	r6		;
    4700:	12 c3       	clrc			
    4702:	06 10       	rrc	r6		;
    4704:	12 c3       	clrc			
    4706:	06 10       	rrc	r6		;
    4708:	12 c3       	clrc			
    470a:	06 10       	rrc	r6		;
    470c:	12 c3       	clrc			
    470e:	06 10       	rrc	r6		;
    4710:	06 d8       	bis	r8,	r6	;
    4712:	0a e7       	xor	r7,	r10	;
    4714:	06 ec       	xor	r12,	r6	;
    4716:	08 4d       	mov	r13,	r8	;
    4718:	12 c3       	clrc			
    471a:	08 10       	rrc	r8		;
    471c:	12 c3       	clrc			
    471e:	08 10       	rrc	r8		;
    4720:	12 c3       	clrc			
    4722:	08 10       	rrc	r8		;
    4724:	12 c3       	clrc			
    4726:	08 10       	rrc	r8		;
    4728:	12 c3       	clrc			
    472a:	08 10       	rrc	r8		;
    472c:	12 c3       	clrc			
    472e:	08 10       	rrc	r8		;
    4730:	12 c3       	clrc			
    4732:	08 10       	rrc	r8		;
    4734:	12 c3       	clrc			
    4736:	08 10       	rrc	r8		;
    4738:	12 c3       	clrc			
    473a:	08 10       	rrc	r8		;
    473c:	0c 4f       	mov	r15,	r12	;
    473e:	0c 5c       	rla	r12		;
    4740:	0c 5c       	rla	r12		;
    4742:	0c 5c       	rla	r12		;
    4744:	0c 5c       	rla	r12		;
    4746:	0c 5c       	rla	r12		;
    4748:	0c 5c       	rla	r12		;
    474a:	0c 5c       	rla	r12		;
    474c:	0c d8       	bis	r8,	r12	;
    474e:	07 4f       	mov	r15,	r7	;
    4750:	12 c3       	clrc			
    4752:	07 10       	rrc	r7		;
    4754:	12 c3       	clrc			
    4756:	07 10       	rrc	r7		;
    4758:	12 c3       	clrc			
    475a:	07 10       	rrc	r7		;
    475c:	12 c3       	clrc			
    475e:	07 10       	rrc	r7		;
    4760:	12 c3       	clrc			
    4762:	07 10       	rrc	r7		;
    4764:	12 c3       	clrc			
    4766:	07 10       	rrc	r7		;
    4768:	12 c3       	clrc			
    476a:	07 10       	rrc	r7		;
    476c:	12 c3       	clrc			
    476e:	07 10       	rrc	r7		;
    4770:	12 c3       	clrc			
    4772:	07 10       	rrc	r7		;
    4774:	08 4d       	mov	r13,	r8	;
    4776:	08 58       	rla	r8		;
    4778:	08 58       	rla	r8		;
    477a:	08 58       	rla	r8		;
    477c:	08 58       	rla	r8		;
    477e:	08 58       	rla	r8		;
    4780:	08 58       	rla	r8		;
    4782:	08 58       	rla	r8		;
    4784:	07 d8       	bis	r8,	r7	;
    4786:	0a e7       	xor	r7,	r10	;
    4788:	0c e6       	xor	r6,	r12	;
    478a:	1b 41 0c 00 	mov	12(r1),	r11	;0x0000c
    478e:	1b e1 0a 00 	xor	10(r1),	r11	;0x0000a
    4792:	16 41 1a 00 	mov	26(r1),	r6	;0x0001a
    4796:	16 e1 18 00 	xor	24(r1),	r6	;0x00018
    479a:	0b fd       	and	r13,	r11	;
    479c:	06 ff       	and	r15,	r6	;
    479e:	1b e1 0a 00 	xor	10(r1),	r11	;0x0000a
    47a2:	16 e1 18 00 	xor	24(r1),	r6	;0x00018
    47a6:	0a 5b       	add	r11,	r10	;
    47a8:	0c 66       	addc	r6,	r12	;
    47aa:	2a 5e       	add	@r14,	r10	;
    47ac:	18 4e 02 00 	mov	2(r14),	r8	;
    47b0:	08 6c       	addc	r12,	r8	;
    47b2:	1a 51 08 00 	add	8(r1),	r10	;
    47b6:	18 61 16 00 	addc	22(r1),	r8	;0x00016
    47ba:	0a 54       	add	r4,	r10	;
    47bc:	08 65       	addc	r5,	r8	;
    47be:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    47c2:	05 55       	rla	r5		;
    47c4:	05 55       	rla	r5		;
    47c6:	05 55       	rla	r5		;
    47c8:	05 55       	rla	r5		;
    47ca:	05 55       	rla	r5		;
    47cc:	05 55       	rla	r5		;
    47ce:	05 55       	rla	r5		;
    47d0:	05 55       	rla	r5		;
    47d2:	05 55       	rla	r5		;
    47d4:	05 55       	rla	r5		;
    47d6:	05 55       	rla	r5		;
    47d8:	05 55       	rla	r5		;
    47da:	05 55       	rla	r5		;
    47dc:	05 55       	rla	r5		;
    47de:	1c 41 06 00 	mov	6(r1),	r12	;
    47e2:	12 c3       	clrc			
    47e4:	0c 10       	rrc	r12		;
    47e6:	12 c3       	clrc			
    47e8:	0c 10       	rrc	r12		;
    47ea:	05 dc       	bis	r12,	r5	;
    47ec:	17 41 06 00 	mov	6(r1),	r7	;
    47f0:	07 57       	rla	r7		;
    47f2:	07 57       	rla	r7		;
    47f4:	07 57       	rla	r7		;
    47f6:	07 57       	rla	r7		;
    47f8:	07 57       	rla	r7		;
    47fa:	07 57       	rla	r7		;
    47fc:	07 57       	rla	r7		;
    47fe:	07 57       	rla	r7		;
    4800:	07 57       	rla	r7		;
    4802:	07 57       	rla	r7		;
    4804:	07 57       	rla	r7		;
    4806:	07 57       	rla	r7		;
    4808:	07 57       	rla	r7		;
    480a:	07 57       	rla	r7		;
    480c:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4810:	12 c3       	clrc			
    4812:	0c 10       	rrc	r12		;
    4814:	12 c3       	clrc			
    4816:	0c 10       	rrc	r12		;
    4818:	06 47       	mov	r7,	r6	;
    481a:	06 dc       	bis	r12,	r6	;
    481c:	17 41 14 00 	mov	20(r1),	r7	;0x00014
    4820:	07 57       	rla	r7		;
    4822:	07 57       	rla	r7		;
    4824:	07 57       	rla	r7		;
    4826:	1c 41 06 00 	mov	6(r1),	r12	;
    482a:	12 c3       	clrc			
    482c:	0c 10       	rrc	r12		;
    482e:	12 c3       	clrc			
    4830:	0c 10       	rrc	r12		;
    4832:	12 c3       	clrc			
    4834:	0c 10       	rrc	r12		;
    4836:	12 c3       	clrc			
    4838:	0c 10       	rrc	r12		;
    483a:	12 c3       	clrc			
    483c:	0c 10       	rrc	r12		;
    483e:	12 c3       	clrc			
    4840:	0c 10       	rrc	r12		;
    4842:	12 c3       	clrc			
    4844:	0c 10       	rrc	r12		;
    4846:	12 c3       	clrc			
    4848:	0c 10       	rrc	r12		;
    484a:	12 c3       	clrc			
    484c:	0c 10       	rrc	r12		;
    484e:	12 c3       	clrc			
    4850:	0c 10       	rrc	r12		;
    4852:	12 c3       	clrc			
    4854:	0c 10       	rrc	r12		;
    4856:	12 c3       	clrc			
    4858:	0c 10       	rrc	r12		;
    485a:	12 c3       	clrc			
    485c:	0c 10       	rrc	r12		;
    485e:	0c d7       	bis	r7,	r12	;
    4860:	14 41 06 00 	mov	6(r1),	r4	;
    4864:	04 54       	rla	r4		;
    4866:	04 54       	rla	r4		;
    4868:	04 54       	rla	r4		;
    486a:	17 41 14 00 	mov	20(r1),	r7	;0x00014
    486e:	12 c3       	clrc			
    4870:	07 10       	rrc	r7		;
    4872:	12 c3       	clrc			
    4874:	07 10       	rrc	r7		;
    4876:	12 c3       	clrc			
    4878:	07 10       	rrc	r7		;
    487a:	12 c3       	clrc			
    487c:	07 10       	rrc	r7		;
    487e:	12 c3       	clrc			
    4880:	07 10       	rrc	r7		;
    4882:	12 c3       	clrc			
    4884:	07 10       	rrc	r7		;
    4886:	12 c3       	clrc			
    4888:	07 10       	rrc	r7		;
    488a:	12 c3       	clrc			
    488c:	07 10       	rrc	r7		;
    488e:	12 c3       	clrc			
    4890:	07 10       	rrc	r7		;
    4892:	12 c3       	clrc			
    4894:	07 10       	rrc	r7		;
    4896:	12 c3       	clrc			
    4898:	07 10       	rrc	r7		;
    489a:	12 c3       	clrc			
    489c:	07 10       	rrc	r7		;
    489e:	12 c3       	clrc			
    48a0:	07 10       	rrc	r7		;
    48a2:	07 d4       	bis	r4,	r7	;
    48a4:	0c e5       	xor	r5,	r12	;
    48a6:	07 e6       	xor	r6,	r7	;
    48a8:	15 41 06 00 	mov	6(r1),	r5	;
    48ac:	12 c3       	clrc			
    48ae:	05 10       	rrc	r5		;
    48b0:	12 c3       	clrc			
    48b2:	05 10       	rrc	r5		;
    48b4:	12 c3       	clrc			
    48b6:	05 10       	rrc	r5		;
    48b8:	12 c3       	clrc			
    48ba:	05 10       	rrc	r5		;
    48bc:	12 c3       	clrc			
    48be:	05 10       	rrc	r5		;
    48c0:	12 c3       	clrc			
    48c2:	05 10       	rrc	r5		;
    48c4:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    48c8:	06 56       	rla	r6		;
    48ca:	06 56       	rla	r6		;
    48cc:	06 56       	rla	r6		;
    48ce:	06 56       	rla	r6		;
    48d0:	06 56       	rla	r6		;
    48d2:	06 56       	rla	r6		;
    48d4:	06 56       	rla	r6		;
    48d6:	06 56       	rla	r6		;
    48d8:	06 56       	rla	r6		;
    48da:	06 56       	rla	r6		;
    48dc:	06 d5       	bis	r5,	r6	;
    48de:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    48e2:	12 c3       	clrc			
    48e4:	05 10       	rrc	r5		;
    48e6:	12 c3       	clrc			
    48e8:	05 10       	rrc	r5		;
    48ea:	12 c3       	clrc			
    48ec:	05 10       	rrc	r5		;
    48ee:	12 c3       	clrc			
    48f0:	05 10       	rrc	r5		;
    48f2:	12 c3       	clrc			
    48f4:	05 10       	rrc	r5		;
    48f6:	12 c3       	clrc			
    48f8:	05 10       	rrc	r5		;
    48fa:	14 41 06 00 	mov	6(r1),	r4	;
    48fe:	04 54       	rla	r4		;
    4900:	04 54       	rla	r4		;
    4902:	04 54       	rla	r4		;
    4904:	04 54       	rla	r4		;
    4906:	04 54       	rla	r4		;
    4908:	04 54       	rla	r4		;
    490a:	04 54       	rla	r4		;
    490c:	04 54       	rla	r4		;
    490e:	04 54       	rla	r4		;
    4910:	04 54       	rla	r4		;
    4912:	05 d4       	bis	r4,	r5	;
    4914:	0c e5       	xor	r5,	r12	;
    4916:	81 4c 08 00 	mov	r12,	8(r1)	;
    491a:	07 e6       	xor	r6,	r7	;
    491c:	16 41 04 00 	mov	4(r1),	r6	;
    4920:	16 d1 02 00 	bis	2(r1),	r6	;
    4924:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    4928:	15 d1 10 00 	bis	16(r1),	r5	;0x00010
    492c:	16 f1 06 00 	and	6(r1),	r6	;
    4930:	15 f1 14 00 	and	20(r1),	r5	;0x00014
    4934:	1b 41 04 00 	mov	4(r1),	r11	;
    4938:	1b f1 02 00 	and	2(r1),	r11	;
    493c:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4940:	1c f1 10 00 	and	16(r1),	r12	;0x00010
    4944:	06 db       	bis	r11,	r6	;
    4946:	05 dc       	bis	r12,	r5	;
    4948:	16 51 08 00 	add	8(r1),	r6	;
    494c:	05 67       	addc	r7,	r5	;
    494e:	27 41       	mov	@r1,	r7	;
    4950:	07 5a       	add	r10,	r7	;
    4952:	81 47 08 00 	mov	r7,	8(r1)	;
    4956:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    495a:	0c 68       	addc	r8,	r12	;
    495c:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    4960:	0a 56       	add	r6,	r10	;
    4962:	81 4a 00 00 	mov	r10,	0(r1)	;
    4966:	08 65       	addc	r5,	r8	;
    4968:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    496c:	17 41 0c 00 	mov	12(r1),	r7	;0x0000c
    4970:	07 ed       	xor	r13,	r7	;
    4972:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    4976:	0a ef       	xor	r15,	r10	;
    4978:	17 f1 08 00 	and	8(r1),	r7	;
    497c:	0a fc       	and	r12,	r10	;
    497e:	17 e1 0c 00 	xor	12(r1),	r7	;0x0000c
    4982:	1a e1 1a 00 	xor	26(r1),	r10	;0x0001a
    4986:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    498a:	1c 5e 04 00 	add	4(r14),	r12	;
    498e:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4992:	18 6e 06 00 	addc	6(r14),	r8	;
    4996:	07 5c       	add	r12,	r7	;
    4998:	0a 68       	addc	r8,	r10	;
    499a:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    499e:	08 58       	rla	r8		;
    49a0:	08 58       	rla	r8		;
    49a2:	08 58       	rla	r8		;
    49a4:	08 58       	rla	r8		;
    49a6:	08 58       	rla	r8		;
    49a8:	08 58       	rla	r8		;
    49aa:	08 58       	rla	r8		;
    49ac:	08 58       	rla	r8		;
    49ae:	08 58       	rla	r8		;
    49b0:	08 58       	rla	r8		;
    49b2:	1c 41 08 00 	mov	8(r1),	r12	;
    49b6:	12 c3       	clrc			
    49b8:	0c 10       	rrc	r12		;
    49ba:	12 c3       	clrc			
    49bc:	0c 10       	rrc	r12		;
    49be:	12 c3       	clrc			
    49c0:	0c 10       	rrc	r12		;
    49c2:	12 c3       	clrc			
    49c4:	0c 10       	rrc	r12		;
    49c6:	12 c3       	clrc			
    49c8:	0c 10       	rrc	r12		;
    49ca:	12 c3       	clrc			
    49cc:	0c 10       	rrc	r12		;
    49ce:	04 48       	mov	r8,	r4	;
    49d0:	04 dc       	bis	r12,	r4	;
    49d2:	16 41 08 00 	mov	8(r1),	r6	;
    49d6:	06 56       	rla	r6		;
    49d8:	06 56       	rla	r6		;
    49da:	06 56       	rla	r6		;
    49dc:	06 56       	rla	r6		;
    49de:	06 56       	rla	r6		;
    49e0:	06 56       	rla	r6		;
    49e2:	06 56       	rla	r6		;
    49e4:	06 56       	rla	r6		;
    49e6:	06 56       	rla	r6		;
    49e8:	06 56       	rla	r6		;
    49ea:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    49ee:	12 c3       	clrc			
    49f0:	0c 10       	rrc	r12		;
    49f2:	12 c3       	clrc			
    49f4:	0c 10       	rrc	r12		;
    49f6:	12 c3       	clrc			
    49f8:	0c 10       	rrc	r12		;
    49fa:	12 c3       	clrc			
    49fc:	0c 10       	rrc	r12		;
    49fe:	12 c3       	clrc			
    4a00:	0c 10       	rrc	r12		;
    4a02:	12 c3       	clrc			
    4a04:	0c 10       	rrc	r12		;
    4a06:	05 46       	mov	r6,	r5	;
    4a08:	05 dc       	bis	r12,	r5	;
    4a0a:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    4a0e:	08 58       	rla	r8		;
    4a10:	08 58       	rla	r8		;
    4a12:	08 58       	rla	r8		;
    4a14:	08 58       	rla	r8		;
    4a16:	08 58       	rla	r8		;
    4a18:	1c 41 08 00 	mov	8(r1),	r12	;
    4a1c:	12 c3       	clrc			
    4a1e:	0c 10       	rrc	r12		;
    4a20:	12 c3       	clrc			
    4a22:	0c 10       	rrc	r12		;
    4a24:	12 c3       	clrc			
    4a26:	0c 10       	rrc	r12		;
    4a28:	12 c3       	clrc			
    4a2a:	0c 10       	rrc	r12		;
    4a2c:	12 c3       	clrc			
    4a2e:	0c 10       	rrc	r12		;
    4a30:	12 c3       	clrc			
    4a32:	0c 10       	rrc	r12		;
    4a34:	12 c3       	clrc			
    4a36:	0c 10       	rrc	r12		;
    4a38:	12 c3       	clrc			
    4a3a:	0c 10       	rrc	r12		;
    4a3c:	12 c3       	clrc			
    4a3e:	0c 10       	rrc	r12		;
    4a40:	12 c3       	clrc			
    4a42:	0c 10       	rrc	r12		;
    4a44:	12 c3       	clrc			
    4a46:	0c 10       	rrc	r12		;
    4a48:	0c d8       	bis	r8,	r12	;
    4a4a:	18 41 08 00 	mov	8(r1),	r8	;
    4a4e:	08 58       	rla	r8		;
    4a50:	08 58       	rla	r8		;
    4a52:	08 58       	rla	r8		;
    4a54:	08 58       	rla	r8		;
    4a56:	08 58       	rla	r8		;
    4a58:	16 41 16 00 	mov	22(r1),	r6	;0x00016
    4a5c:	12 c3       	clrc			
    4a5e:	06 10       	rrc	r6		;
    4a60:	12 c3       	clrc			
    4a62:	06 10       	rrc	r6		;
    4a64:	12 c3       	clrc			
    4a66:	06 10       	rrc	r6		;
    4a68:	12 c3       	clrc			
    4a6a:	06 10       	rrc	r6		;
    4a6c:	12 c3       	clrc			
    4a6e:	06 10       	rrc	r6		;
    4a70:	12 c3       	clrc			
    4a72:	06 10       	rrc	r6		;
    4a74:	12 c3       	clrc			
    4a76:	06 10       	rrc	r6		;
    4a78:	12 c3       	clrc			
    4a7a:	06 10       	rrc	r6		;
    4a7c:	12 c3       	clrc			
    4a7e:	06 10       	rrc	r6		;
    4a80:	12 c3       	clrc			
    4a82:	06 10       	rrc	r6		;
    4a84:	12 c3       	clrc			
    4a86:	06 10       	rrc	r6		;
    4a88:	06 d8       	bis	r8,	r6	;
    4a8a:	08 44       	mov	r4,	r8	;
    4a8c:	08 ec       	xor	r12,	r8	;
    4a8e:	06 e5       	xor	r5,	r6	;
    4a90:	15 41 08 00 	mov	8(r1),	r5	;
    4a94:	12 c3       	clrc			
    4a96:	05 10       	rrc	r5		;
    4a98:	12 c3       	clrc			
    4a9a:	05 10       	rrc	r5		;
    4a9c:	12 c3       	clrc			
    4a9e:	05 10       	rrc	r5		;
    4aa0:	12 c3       	clrc			
    4aa2:	05 10       	rrc	r5		;
    4aa4:	12 c3       	clrc			
    4aa6:	05 10       	rrc	r5		;
    4aa8:	12 c3       	clrc			
    4aaa:	05 10       	rrc	r5		;
    4aac:	12 c3       	clrc			
    4aae:	05 10       	rrc	r5		;
    4ab0:	12 c3       	clrc			
    4ab2:	05 10       	rrc	r5		;
    4ab4:	12 c3       	clrc			
    4ab6:	05 10       	rrc	r5		;
    4ab8:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4abc:	0c 5c       	rla	r12		;
    4abe:	0c 5c       	rla	r12		;
    4ac0:	0c 5c       	rla	r12		;
    4ac2:	0c 5c       	rla	r12		;
    4ac4:	0c 5c       	rla	r12		;
    4ac6:	0c 5c       	rla	r12		;
    4ac8:	0c 5c       	rla	r12		;
    4aca:	05 dc       	bis	r12,	r5	;
    4acc:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4ad0:	12 c3       	clrc			
    4ad2:	0c 10       	rrc	r12		;
    4ad4:	12 c3       	clrc			
    4ad6:	0c 10       	rrc	r12		;
    4ad8:	12 c3       	clrc			
    4ada:	0c 10       	rrc	r12		;
    4adc:	12 c3       	clrc			
    4ade:	0c 10       	rrc	r12		;
    4ae0:	12 c3       	clrc			
    4ae2:	0c 10       	rrc	r12		;
    4ae4:	12 c3       	clrc			
    4ae6:	0c 10       	rrc	r12		;
    4ae8:	12 c3       	clrc			
    4aea:	0c 10       	rrc	r12		;
    4aec:	12 c3       	clrc			
    4aee:	0c 10       	rrc	r12		;
    4af0:	12 c3       	clrc			
    4af2:	0c 10       	rrc	r12		;
    4af4:	14 41 08 00 	mov	8(r1),	r4	;
    4af8:	04 54       	rla	r4		;
    4afa:	04 54       	rla	r4		;
    4afc:	04 54       	rla	r4		;
    4afe:	04 54       	rla	r4		;
    4b00:	04 54       	rla	r4		;
    4b02:	04 54       	rla	r4		;
    4b04:	04 54       	rla	r4		;
    4b06:	0c d4       	bis	r4,	r12	;
    4b08:	0c e8       	xor	r8,	r12	;
    4b0a:	06 e5       	xor	r5,	r6	;
    4b0c:	0c 57       	add	r7,	r12	;
    4b0e:	0a 66       	addc	r6,	r10	;
    4b10:	1c 51 20 00 	add	32(r1),	r12	;0x00020
    4b14:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    4b18:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    4b1c:	05 55       	rla	r5		;
    4b1e:	05 55       	rla	r5		;
    4b20:	05 55       	rla	r5		;
    4b22:	05 55       	rla	r5		;
    4b24:	05 55       	rla	r5		;
    4b26:	05 55       	rla	r5		;
    4b28:	05 55       	rla	r5		;
    4b2a:	05 55       	rla	r5		;
    4b2c:	05 55       	rla	r5		;
    4b2e:	05 55       	rla	r5		;
    4b30:	05 55       	rla	r5		;
    4b32:	05 55       	rla	r5		;
    4b34:	05 55       	rla	r5		;
    4b36:	05 55       	rla	r5		;
    4b38:	28 41       	mov	@r1,	r8	;
    4b3a:	12 c3       	clrc			
    4b3c:	08 10       	rrc	r8		;
    4b3e:	12 c3       	clrc			
    4b40:	08 10       	rrc	r8		;
    4b42:	05 d8       	bis	r8,	r5	;
    4b44:	27 41       	mov	@r1,	r7	;
    4b46:	07 57       	rla	r7		;
    4b48:	07 57       	rla	r7		;
    4b4a:	07 57       	rla	r7		;
    4b4c:	07 57       	rla	r7		;
    4b4e:	07 57       	rla	r7		;
    4b50:	07 57       	rla	r7		;
    4b52:	07 57       	rla	r7		;
    4b54:	07 57       	rla	r7		;
    4b56:	07 57       	rla	r7		;
    4b58:	07 57       	rla	r7		;
    4b5a:	07 57       	rla	r7		;
    4b5c:	07 57       	rla	r7		;
    4b5e:	07 57       	rla	r7		;
    4b60:	07 57       	rla	r7		;
    4b62:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    4b66:	12 c3       	clrc			
    4b68:	08 10       	rrc	r8		;
    4b6a:	12 c3       	clrc			
    4b6c:	08 10       	rrc	r8		;
    4b6e:	06 47       	mov	r7,	r6	;
    4b70:	06 d8       	bis	r8,	r6	;
    4b72:	17 41 0e 00 	mov	14(r1),	r7	;0x0000e
    4b76:	07 57       	rla	r7		;
    4b78:	07 57       	rla	r7		;
    4b7a:	07 57       	rla	r7		;
    4b7c:	28 41       	mov	@r1,	r8	;
    4b7e:	12 c3       	clrc			
    4b80:	08 10       	rrc	r8		;
    4b82:	12 c3       	clrc			
    4b84:	08 10       	rrc	r8		;
    4b86:	12 c3       	clrc			
    4b88:	08 10       	rrc	r8		;
    4b8a:	12 c3       	clrc			
    4b8c:	08 10       	rrc	r8		;
    4b8e:	12 c3       	clrc			
    4b90:	08 10       	rrc	r8		;
    4b92:	12 c3       	clrc			
    4b94:	08 10       	rrc	r8		;
    4b96:	12 c3       	clrc			
    4b98:	08 10       	rrc	r8		;
    4b9a:	12 c3       	clrc			
    4b9c:	08 10       	rrc	r8		;
    4b9e:	12 c3       	clrc			
    4ba0:	08 10       	rrc	r8		;
    4ba2:	12 c3       	clrc			
    4ba4:	08 10       	rrc	r8		;
    4ba6:	12 c3       	clrc			
    4ba8:	08 10       	rrc	r8		;
    4baa:	12 c3       	clrc			
    4bac:	08 10       	rrc	r8		;
    4bae:	12 c3       	clrc			
    4bb0:	08 10       	rrc	r8		;
    4bb2:	08 d7       	bis	r7,	r8	;
    4bb4:	24 41       	mov	@r1,	r4	;
    4bb6:	04 54       	rla	r4		;
    4bb8:	04 54       	rla	r4		;
    4bba:	04 54       	rla	r4		;
    4bbc:	17 41 0e 00 	mov	14(r1),	r7	;0x0000e
    4bc0:	12 c3       	clrc			
    4bc2:	07 10       	rrc	r7		;
    4bc4:	12 c3       	clrc			
    4bc6:	07 10       	rrc	r7		;
    4bc8:	12 c3       	clrc			
    4bca:	07 10       	rrc	r7		;
    4bcc:	12 c3       	clrc			
    4bce:	07 10       	rrc	r7		;
    4bd0:	12 c3       	clrc			
    4bd2:	07 10       	rrc	r7		;
    4bd4:	12 c3       	clrc			
    4bd6:	07 10       	rrc	r7		;
    4bd8:	12 c3       	clrc			
    4bda:	07 10       	rrc	r7		;
    4bdc:	12 c3       	clrc			
    4bde:	07 10       	rrc	r7		;
    4be0:	12 c3       	clrc			
    4be2:	07 10       	rrc	r7		;
    4be4:	12 c3       	clrc			
    4be6:	07 10       	rrc	r7		;
    4be8:	12 c3       	clrc			
    4bea:	07 10       	rrc	r7		;
    4bec:	12 c3       	clrc			
    4bee:	07 10       	rrc	r7		;
    4bf0:	12 c3       	clrc			
    4bf2:	07 10       	rrc	r7		;
    4bf4:	07 d4       	bis	r4,	r7	;
    4bf6:	08 e5       	xor	r5,	r8	;
    4bf8:	07 e6       	xor	r6,	r7	;
    4bfa:	25 41       	mov	@r1,	r5	;
    4bfc:	12 c3       	clrc			
    4bfe:	05 10       	rrc	r5		;
    4c00:	12 c3       	clrc			
    4c02:	05 10       	rrc	r5		;
    4c04:	12 c3       	clrc			
    4c06:	05 10       	rrc	r5		;
    4c08:	12 c3       	clrc			
    4c0a:	05 10       	rrc	r5		;
    4c0c:	12 c3       	clrc			
    4c0e:	05 10       	rrc	r5		;
    4c10:	12 c3       	clrc			
    4c12:	05 10       	rrc	r5		;
    4c14:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4c18:	06 56       	rla	r6		;
    4c1a:	06 56       	rla	r6		;
    4c1c:	06 56       	rla	r6		;
    4c1e:	06 56       	rla	r6		;
    4c20:	06 56       	rla	r6		;
    4c22:	06 56       	rla	r6		;
    4c24:	06 56       	rla	r6		;
    4c26:	06 56       	rla	r6		;
    4c28:	06 56       	rla	r6		;
    4c2a:	06 56       	rla	r6		;
    4c2c:	05 d6       	bis	r6,	r5	;
    4c2e:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4c32:	12 c3       	clrc			
    4c34:	06 10       	rrc	r6		;
    4c36:	12 c3       	clrc			
    4c38:	06 10       	rrc	r6		;
    4c3a:	12 c3       	clrc			
    4c3c:	06 10       	rrc	r6		;
    4c3e:	12 c3       	clrc			
    4c40:	06 10       	rrc	r6		;
    4c42:	12 c3       	clrc			
    4c44:	06 10       	rrc	r6		;
    4c46:	12 c3       	clrc			
    4c48:	06 10       	rrc	r6		;
    4c4a:	24 41       	mov	@r1,	r4	;
    4c4c:	04 54       	rla	r4		;
    4c4e:	04 54       	rla	r4		;
    4c50:	04 54       	rla	r4		;
    4c52:	04 54       	rla	r4		;
    4c54:	04 54       	rla	r4		;
    4c56:	04 54       	rla	r4		;
    4c58:	04 54       	rla	r4		;
    4c5a:	04 54       	rla	r4		;
    4c5c:	04 54       	rla	r4		;
    4c5e:	04 54       	rla	r4		;
    4c60:	06 d4       	bis	r4,	r6	;
    4c62:	08 e6       	xor	r6,	r8	;
    4c64:	07 e5       	xor	r5,	r7	;
    4c66:	16 41 06 00 	mov	6(r1),	r6	;
    4c6a:	16 d1 04 00 	bis	4(r1),	r6	;
    4c6e:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    4c72:	15 d1 12 00 	bis	18(r1),	r5	;0x00012
    4c76:	04 45       	mov	r5,	r4	;
    4c78:	26 f1       	and	@r1,	r6	;
    4c7a:	14 f1 0e 00 	and	14(r1),	r4	;0x0000e
    4c7e:	1b 41 06 00 	mov	6(r1),	r11	;
    4c82:	1b f1 04 00 	and	4(r1),	r11	;
    4c86:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    4c8a:	15 f1 12 00 	and	18(r1),	r5	;0x00012
    4c8e:	06 db       	bis	r11,	r6	;
    4c90:	05 d4       	bis	r4,	r5	;
    4c92:	06 58       	add	r8,	r6	;
    4c94:	05 67       	addc	r7,	r5	;
    4c96:	17 41 02 00 	mov	2(r1),	r7	;
    4c9a:	07 5c       	add	r12,	r7	;
    4c9c:	81 47 0a 00 	mov	r7,	10(r1)	; 0x000a
    4ca0:	18 41 10 00 	mov	16(r1),	r8	;0x00010
    4ca4:	08 6a       	addc	r10,	r8	;
    4ca6:	81 48 18 00 	mov	r8,	24(r1)	; 0x0018
    4caa:	0c 56       	add	r6,	r12	;
    4cac:	81 4c 02 00 	mov	r12,	2(r1)	;
    4cb0:	0a 65       	addc	r5,	r10	;
    4cb2:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    4cb6:	17 41 08 00 	mov	8(r1),	r7	;
    4cba:	07 ed       	xor	r13,	r7	;
    4cbc:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    4cc0:	0a ef       	xor	r15,	r10	;
    4cc2:	17 f1 0a 00 	and	10(r1),	r7	;0x0000a
    4cc6:	0a f8       	and	r8,	r10	;
    4cc8:	07 ed       	xor	r13,	r7	;
    4cca:	0a ef       	xor	r15,	r10	;
    4ccc:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4cd0:	1c 5e 08 00 	add	8(r14),	r12	;
    4cd4:	18 41 1a 00 	mov	26(r1),	r8	;0x0001a
    4cd8:	18 6e 0a 00 	addc	10(r14),r8	;0x0000a
    4cdc:	07 5c       	add	r12,	r7	;
    4cde:	0a 68       	addc	r8,	r10	;
    4ce0:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4ce4:	08 58       	rla	r8		;
    4ce6:	08 58       	rla	r8		;
    4ce8:	08 58       	rla	r8		;
    4cea:	08 58       	rla	r8		;
    4cec:	08 58       	rla	r8		;
    4cee:	08 58       	rla	r8		;
    4cf0:	08 58       	rla	r8		;
    4cf2:	08 58       	rla	r8		;
    4cf4:	08 58       	rla	r8		;
    4cf6:	08 58       	rla	r8		;
    4cf8:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4cfc:	12 c3       	clrc			
    4cfe:	0c 10       	rrc	r12		;
    4d00:	12 c3       	clrc			
    4d02:	0c 10       	rrc	r12		;
    4d04:	12 c3       	clrc			
    4d06:	0c 10       	rrc	r12		;
    4d08:	12 c3       	clrc			
    4d0a:	0c 10       	rrc	r12		;
    4d0c:	12 c3       	clrc			
    4d0e:	0c 10       	rrc	r12		;
    4d10:	12 c3       	clrc			
    4d12:	0c 10       	rrc	r12		;
    4d14:	04 48       	mov	r8,	r4	;
    4d16:	04 dc       	bis	r12,	r4	;
    4d18:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    4d1c:	06 56       	rla	r6		;
    4d1e:	06 56       	rla	r6		;
    4d20:	06 56       	rla	r6		;
    4d22:	06 56       	rla	r6		;
    4d24:	06 56       	rla	r6		;
    4d26:	06 56       	rla	r6		;
    4d28:	06 56       	rla	r6		;
    4d2a:	06 56       	rla	r6		;
    4d2c:	06 56       	rla	r6		;
    4d2e:	06 56       	rla	r6		;
    4d30:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4d34:	12 c3       	clrc			
    4d36:	0c 10       	rrc	r12		;
    4d38:	12 c3       	clrc			
    4d3a:	0c 10       	rrc	r12		;
    4d3c:	12 c3       	clrc			
    4d3e:	0c 10       	rrc	r12		;
    4d40:	12 c3       	clrc			
    4d42:	0c 10       	rrc	r12		;
    4d44:	12 c3       	clrc			
    4d46:	0c 10       	rrc	r12		;
    4d48:	12 c3       	clrc			
    4d4a:	0c 10       	rrc	r12		;
    4d4c:	05 46       	mov	r6,	r5	;
    4d4e:	05 dc       	bis	r12,	r5	;
    4d50:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4d54:	08 58       	rla	r8		;
    4d56:	08 58       	rla	r8		;
    4d58:	08 58       	rla	r8		;
    4d5a:	08 58       	rla	r8		;
    4d5c:	08 58       	rla	r8		;
    4d5e:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4d62:	12 c3       	clrc			
    4d64:	0c 10       	rrc	r12		;
    4d66:	12 c3       	clrc			
    4d68:	0c 10       	rrc	r12		;
    4d6a:	12 c3       	clrc			
    4d6c:	0c 10       	rrc	r12		;
    4d6e:	12 c3       	clrc			
    4d70:	0c 10       	rrc	r12		;
    4d72:	12 c3       	clrc			
    4d74:	0c 10       	rrc	r12		;
    4d76:	12 c3       	clrc			
    4d78:	0c 10       	rrc	r12		;
    4d7a:	12 c3       	clrc			
    4d7c:	0c 10       	rrc	r12		;
    4d7e:	12 c3       	clrc			
    4d80:	0c 10       	rrc	r12		;
    4d82:	12 c3       	clrc			
    4d84:	0c 10       	rrc	r12		;
    4d86:	12 c3       	clrc			
    4d88:	0c 10       	rrc	r12		;
    4d8a:	12 c3       	clrc			
    4d8c:	0c 10       	rrc	r12		;
    4d8e:	0c d8       	bis	r8,	r12	;
    4d90:	18 41 0a 00 	mov	10(r1),	r8	;0x0000a
    4d94:	08 58       	rla	r8		;
    4d96:	08 58       	rla	r8		;
    4d98:	08 58       	rla	r8		;
    4d9a:	08 58       	rla	r8		;
    4d9c:	08 58       	rla	r8		;
    4d9e:	16 41 18 00 	mov	24(r1),	r6	;0x00018
    4da2:	12 c3       	clrc			
    4da4:	06 10       	rrc	r6		;
    4da6:	12 c3       	clrc			
    4da8:	06 10       	rrc	r6		;
    4daa:	12 c3       	clrc			
    4dac:	06 10       	rrc	r6		;
    4dae:	12 c3       	clrc			
    4db0:	06 10       	rrc	r6		;
    4db2:	12 c3       	clrc			
    4db4:	06 10       	rrc	r6		;
    4db6:	12 c3       	clrc			
    4db8:	06 10       	rrc	r6		;
    4dba:	12 c3       	clrc			
    4dbc:	06 10       	rrc	r6		;
    4dbe:	12 c3       	clrc			
    4dc0:	06 10       	rrc	r6		;
    4dc2:	12 c3       	clrc			
    4dc4:	06 10       	rrc	r6		;
    4dc6:	12 c3       	clrc			
    4dc8:	06 10       	rrc	r6		;
    4dca:	12 c3       	clrc			
    4dcc:	06 10       	rrc	r6		;
    4dce:	06 d8       	bis	r8,	r6	;
    4dd0:	08 44       	mov	r4,	r8	;
    4dd2:	08 ec       	xor	r12,	r8	;
    4dd4:	06 e5       	xor	r5,	r6	;
    4dd6:	15 41 0a 00 	mov	10(r1),	r5	;0x0000a
    4dda:	12 c3       	clrc			
    4ddc:	05 10       	rrc	r5		;
    4dde:	12 c3       	clrc			
    4de0:	05 10       	rrc	r5		;
    4de2:	12 c3       	clrc			
    4de4:	05 10       	rrc	r5		;
    4de6:	12 c3       	clrc			
    4de8:	05 10       	rrc	r5		;
    4dea:	12 c3       	clrc			
    4dec:	05 10       	rrc	r5		;
    4dee:	12 c3       	clrc			
    4df0:	05 10       	rrc	r5		;
    4df2:	12 c3       	clrc			
    4df4:	05 10       	rrc	r5		;
    4df6:	12 c3       	clrc			
    4df8:	05 10       	rrc	r5		;
    4dfa:	12 c3       	clrc			
    4dfc:	05 10       	rrc	r5		;
    4dfe:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4e02:	0c 5c       	rla	r12		;
    4e04:	0c 5c       	rla	r12		;
    4e06:	0c 5c       	rla	r12		;
    4e08:	0c 5c       	rla	r12		;
    4e0a:	0c 5c       	rla	r12		;
    4e0c:	0c 5c       	rla	r12		;
    4e0e:	0c 5c       	rla	r12		;
    4e10:	05 dc       	bis	r12,	r5	;
    4e12:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4e16:	12 c3       	clrc			
    4e18:	0c 10       	rrc	r12		;
    4e1a:	12 c3       	clrc			
    4e1c:	0c 10       	rrc	r12		;
    4e1e:	12 c3       	clrc			
    4e20:	0c 10       	rrc	r12		;
    4e22:	12 c3       	clrc			
    4e24:	0c 10       	rrc	r12		;
    4e26:	12 c3       	clrc			
    4e28:	0c 10       	rrc	r12		;
    4e2a:	12 c3       	clrc			
    4e2c:	0c 10       	rrc	r12		;
    4e2e:	12 c3       	clrc			
    4e30:	0c 10       	rrc	r12		;
    4e32:	12 c3       	clrc			
    4e34:	0c 10       	rrc	r12		;
    4e36:	12 c3       	clrc			
    4e38:	0c 10       	rrc	r12		;
    4e3a:	14 41 0a 00 	mov	10(r1),	r4	;0x0000a
    4e3e:	04 54       	rla	r4		;
    4e40:	04 54       	rla	r4		;
    4e42:	04 54       	rla	r4		;
    4e44:	04 54       	rla	r4		;
    4e46:	04 54       	rla	r4		;
    4e48:	04 54       	rla	r4		;
    4e4a:	04 54       	rla	r4		;
    4e4c:	0c d4       	bis	r4,	r12	;
    4e4e:	0c e8       	xor	r8,	r12	;
    4e50:	06 e5       	xor	r5,	r6	;
    4e52:	0c 57       	add	r7,	r12	;
    4e54:	0a 66       	addc	r6,	r10	;
    4e56:	1c 51 22 00 	add	34(r1),	r12	;0x00022
    4e5a:	1a 61 2c 00 	addc	44(r1),	r10	;0x0002c
    4e5e:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4e62:	05 55       	rla	r5		;
    4e64:	05 55       	rla	r5		;
    4e66:	05 55       	rla	r5		;
    4e68:	05 55       	rla	r5		;
    4e6a:	05 55       	rla	r5		;
    4e6c:	05 55       	rla	r5		;
    4e6e:	05 55       	rla	r5		;
    4e70:	05 55       	rla	r5		;
    4e72:	05 55       	rla	r5		;
    4e74:	05 55       	rla	r5		;
    4e76:	05 55       	rla	r5		;
    4e78:	05 55       	rla	r5		;
    4e7a:	05 55       	rla	r5		;
    4e7c:	05 55       	rla	r5		;
    4e7e:	18 41 02 00 	mov	2(r1),	r8	;
    4e82:	12 c3       	clrc			
    4e84:	08 10       	rrc	r8		;
    4e86:	12 c3       	clrc			
    4e88:	08 10       	rrc	r8		;
    4e8a:	05 d8       	bis	r8,	r5	;
    4e8c:	17 41 02 00 	mov	2(r1),	r7	;
    4e90:	07 57       	rla	r7		;
    4e92:	07 57       	rla	r7		;
    4e94:	07 57       	rla	r7		;
    4e96:	07 57       	rla	r7		;
    4e98:	07 57       	rla	r7		;
    4e9a:	07 57       	rla	r7		;
    4e9c:	07 57       	rla	r7		;
    4e9e:	07 57       	rla	r7		;
    4ea0:	07 57       	rla	r7		;
    4ea2:	07 57       	rla	r7		;
    4ea4:	07 57       	rla	r7		;
    4ea6:	07 57       	rla	r7		;
    4ea8:	07 57       	rla	r7		;
    4eaa:	07 57       	rla	r7		;
    4eac:	18 41 10 00 	mov	16(r1),	r8	;0x00010
    4eb0:	12 c3       	clrc			
    4eb2:	08 10       	rrc	r8		;
    4eb4:	12 c3       	clrc			
    4eb6:	08 10       	rrc	r8		;
    4eb8:	06 47       	mov	r7,	r6	;
    4eba:	06 d8       	bis	r8,	r6	;
    4ebc:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    4ec0:	07 57       	rla	r7		;
    4ec2:	07 57       	rla	r7		;
    4ec4:	07 57       	rla	r7		;
    4ec6:	18 41 02 00 	mov	2(r1),	r8	;
    4eca:	12 c3       	clrc			
    4ecc:	08 10       	rrc	r8		;
    4ece:	12 c3       	clrc			
    4ed0:	08 10       	rrc	r8		;
    4ed2:	12 c3       	clrc			
    4ed4:	08 10       	rrc	r8		;
    4ed6:	12 c3       	clrc			
    4ed8:	08 10       	rrc	r8		;
    4eda:	12 c3       	clrc			
    4edc:	08 10       	rrc	r8		;
    4ede:	12 c3       	clrc			
    4ee0:	08 10       	rrc	r8		;
    4ee2:	12 c3       	clrc			
    4ee4:	08 10       	rrc	r8		;
    4ee6:	12 c3       	clrc			
    4ee8:	08 10       	rrc	r8		;
    4eea:	12 c3       	clrc			
    4eec:	08 10       	rrc	r8		;
    4eee:	12 c3       	clrc			
    4ef0:	08 10       	rrc	r8		;
    4ef2:	12 c3       	clrc			
    4ef4:	08 10       	rrc	r8		;
    4ef6:	12 c3       	clrc			
    4ef8:	08 10       	rrc	r8		;
    4efa:	12 c3       	clrc			
    4efc:	08 10       	rrc	r8		;
    4efe:	08 d7       	bis	r7,	r8	;
    4f00:	14 41 02 00 	mov	2(r1),	r4	;
    4f04:	04 54       	rla	r4		;
    4f06:	04 54       	rla	r4		;
    4f08:	04 54       	rla	r4		;
    4f0a:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    4f0e:	12 c3       	clrc			
    4f10:	07 10       	rrc	r7		;
    4f12:	12 c3       	clrc			
    4f14:	07 10       	rrc	r7		;
    4f16:	12 c3       	clrc			
    4f18:	07 10       	rrc	r7		;
    4f1a:	12 c3       	clrc			
    4f1c:	07 10       	rrc	r7		;
    4f1e:	12 c3       	clrc			
    4f20:	07 10       	rrc	r7		;
    4f22:	12 c3       	clrc			
    4f24:	07 10       	rrc	r7		;
    4f26:	12 c3       	clrc			
    4f28:	07 10       	rrc	r7		;
    4f2a:	12 c3       	clrc			
    4f2c:	07 10       	rrc	r7		;
    4f2e:	12 c3       	clrc			
    4f30:	07 10       	rrc	r7		;
    4f32:	12 c3       	clrc			
    4f34:	07 10       	rrc	r7		;
    4f36:	12 c3       	clrc			
    4f38:	07 10       	rrc	r7		;
    4f3a:	12 c3       	clrc			
    4f3c:	07 10       	rrc	r7		;
    4f3e:	12 c3       	clrc			
    4f40:	07 10       	rrc	r7		;
    4f42:	07 d4       	bis	r4,	r7	;
    4f44:	08 e5       	xor	r5,	r8	;
    4f46:	07 e6       	xor	r6,	r7	;
    4f48:	15 41 02 00 	mov	2(r1),	r5	;
    4f4c:	12 c3       	clrc			
    4f4e:	05 10       	rrc	r5		;
    4f50:	12 c3       	clrc			
    4f52:	05 10       	rrc	r5		;
    4f54:	12 c3       	clrc			
    4f56:	05 10       	rrc	r5		;
    4f58:	12 c3       	clrc			
    4f5a:	05 10       	rrc	r5		;
    4f5c:	12 c3       	clrc			
    4f5e:	05 10       	rrc	r5		;
    4f60:	12 c3       	clrc			
    4f62:	05 10       	rrc	r5		;
    4f64:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    4f68:	06 56       	rla	r6		;
    4f6a:	06 56       	rla	r6		;
    4f6c:	06 56       	rla	r6		;
    4f6e:	06 56       	rla	r6		;
    4f70:	06 56       	rla	r6		;
    4f72:	06 56       	rla	r6		;
    4f74:	06 56       	rla	r6		;
    4f76:	06 56       	rla	r6		;
    4f78:	06 56       	rla	r6		;
    4f7a:	06 56       	rla	r6		;
    4f7c:	06 d5       	bis	r5,	r6	;
    4f7e:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4f82:	12 c3       	clrc			
    4f84:	05 10       	rrc	r5		;
    4f86:	12 c3       	clrc			
    4f88:	05 10       	rrc	r5		;
    4f8a:	12 c3       	clrc			
    4f8c:	05 10       	rrc	r5		;
    4f8e:	12 c3       	clrc			
    4f90:	05 10       	rrc	r5		;
    4f92:	12 c3       	clrc			
    4f94:	05 10       	rrc	r5		;
    4f96:	12 c3       	clrc			
    4f98:	05 10       	rrc	r5		;
    4f9a:	14 41 02 00 	mov	2(r1),	r4	;
    4f9e:	04 54       	rla	r4		;
    4fa0:	04 54       	rla	r4		;
    4fa2:	04 54       	rla	r4		;
    4fa4:	04 54       	rla	r4		;
    4fa6:	04 54       	rla	r4		;
    4fa8:	04 54       	rla	r4		;
    4faa:	04 54       	rla	r4		;
    4fac:	04 54       	rla	r4		;
    4fae:	04 54       	rla	r4		;
    4fb0:	04 54       	rla	r4		;
    4fb2:	05 d4       	bis	r4,	r5	;
    4fb4:	08 e5       	xor	r5,	r8	;
    4fb6:	07 e6       	xor	r6,	r7	;
    4fb8:	25 41       	mov	@r1,	r5	;
    4fba:	15 d1 06 00 	bis	6(r1),	r5	;
    4fbe:	04 45       	mov	r5,	r4	;
    4fc0:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4fc4:	16 d1 14 00 	bis	20(r1),	r6	;0x00014
    4fc8:	14 f1 02 00 	and	2(r1),	r4	;
    4fcc:	16 f1 10 00 	and	16(r1),	r6	;0x00010
    4fd0:	25 41       	mov	@r1,	r5	;
    4fd2:	15 f1 06 00 	and	6(r1),	r5	;
    4fd6:	1b 41 0e 00 	mov	14(r1),	r11	;0x0000e
    4fda:	1b f1 14 00 	and	20(r1),	r11	;0x00014
    4fde:	05 d4       	bis	r4,	r5	;
    4fe0:	06 db       	bis	r11,	r6	;
    4fe2:	08 55       	add	r5,	r8	;
    4fe4:	06 67       	addc	r7,	r6	;
    4fe6:	17 41 04 00 	mov	4(r1),	r7	;
    4fea:	07 5c       	add	r12,	r7	;
    4fec:	81 47 0c 00 	mov	r7,	12(r1)	; 0x000c
    4ff0:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    4ff4:	05 6a       	addc	r10,	r5	;
    4ff6:	81 45 1a 00 	mov	r5,	26(r1)	; 0x001a
    4ffa:	0c 58       	add	r8,	r12	;
    4ffc:	81 4c 04 00 	mov	r12,	4(r1)	;
    5000:	0a 66       	addc	r6,	r10	;
    5002:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    5006:	b1 50 10 00 	add	#16,	28(r1)	;#0x0010, 0x001c
    500a:	1c 00 
    500c:	3e 50 10 00 	add	#16,	r14	;#0x0010
    5010:	1c 41 08 00 	mov	8(r1),	r12	;
    5014:	1c e1 0a 00 	xor	10(r1),	r12	;0x0000a
    5018:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    501c:	1a e1 18 00 	xor	24(r1),	r10	;0x00018
    5020:	0c f7       	and	r7,	r12	;
    5022:	0a f5       	and	r5,	r10	;
    5024:	1c e1 08 00 	xor	8(r1),	r12	;
    5028:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
    502c:	1d 5e fc ff 	add	-4(r14),r13	;
    5030:	1f 6e fe ff 	addc	-2(r14),r15	;
    5034:	0d 5c       	add	r12,	r13	;
    5036:	0f 6a       	addc	r10,	r15	;
    5038:	08 45       	mov	r5,	r8	;
    503a:	08 58       	rla	r8		;
    503c:	08 58       	rla	r8		;
    503e:	08 58       	rla	r8		;
    5040:	08 58       	rla	r8		;
    5042:	08 58       	rla	r8		;
    5044:	08 58       	rla	r8		;
    5046:	08 58       	rla	r8		;
    5048:	08 58       	rla	r8		;
    504a:	08 58       	rla	r8		;
    504c:	08 58       	rla	r8		;
    504e:	0c 47       	mov	r7,	r12	;
    5050:	12 c3       	clrc			
    5052:	0c 10       	rrc	r12		;
    5054:	12 c3       	clrc			
    5056:	0c 10       	rrc	r12		;
    5058:	12 c3       	clrc			
    505a:	0c 10       	rrc	r12		;
    505c:	12 c3       	clrc			
    505e:	0c 10       	rrc	r12		;
    5060:	12 c3       	clrc			
    5062:	0c 10       	rrc	r12		;
    5064:	12 c3       	clrc			
    5066:	0c 10       	rrc	r12		;
    5068:	06 48       	mov	r8,	r6	;
    506a:	06 dc       	bis	r12,	r6	;
    506c:	0a 47       	mov	r7,	r10	;
    506e:	0a 5a       	rla	r10		;
    5070:	0a 5a       	rla	r10		;
    5072:	0a 5a       	rla	r10		;
    5074:	0a 5a       	rla	r10		;
    5076:	0a 5a       	rla	r10		;
    5078:	0a 5a       	rla	r10		;
    507a:	0a 5a       	rla	r10		;
    507c:	0a 5a       	rla	r10		;
    507e:	0a 5a       	rla	r10		;
    5080:	0a 5a       	rla	r10		;
    5082:	0c 45       	mov	r5,	r12	;
    5084:	12 c3       	clrc			
    5086:	0c 10       	rrc	r12		;
    5088:	12 c3       	clrc			
    508a:	0c 10       	rrc	r12		;
    508c:	12 c3       	clrc			
    508e:	0c 10       	rrc	r12		;
    5090:	12 c3       	clrc			
    5092:	0c 10       	rrc	r12		;
    5094:	12 c3       	clrc			
    5096:	0c 10       	rrc	r12		;
    5098:	12 c3       	clrc			
    509a:	0c 10       	rrc	r12		;
    509c:	07 4a       	mov	r10,	r7	;
    509e:	07 dc       	bis	r12,	r7	;
    50a0:	08 45       	mov	r5,	r8	;
    50a2:	08 58       	rla	r8		;
    50a4:	08 58       	rla	r8		;
    50a6:	08 58       	rla	r8		;
    50a8:	08 58       	rla	r8		;
    50aa:	08 58       	rla	r8		;
    50ac:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    50b0:	12 c3       	clrc			
    50b2:	0c 10       	rrc	r12		;
    50b4:	12 c3       	clrc			
    50b6:	0c 10       	rrc	r12		;
    50b8:	12 c3       	clrc			
    50ba:	0c 10       	rrc	r12		;
    50bc:	12 c3       	clrc			
    50be:	0c 10       	rrc	r12		;
    50c0:	12 c3       	clrc			
    50c2:	0c 10       	rrc	r12		;
    50c4:	12 c3       	clrc			
    50c6:	0c 10       	rrc	r12		;
    50c8:	12 c3       	clrc			
    50ca:	0c 10       	rrc	r12		;
    50cc:	12 c3       	clrc			
    50ce:	0c 10       	rrc	r12		;
    50d0:	12 c3       	clrc			
    50d2:	0c 10       	rrc	r12		;
    50d4:	12 c3       	clrc			
    50d6:	0c 10       	rrc	r12		;
    50d8:	12 c3       	clrc			
    50da:	0c 10       	rrc	r12		;
    50dc:	0c d8       	bis	r8,	r12	;
    50de:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    50e2:	08 58       	rla	r8		;
    50e4:	08 58       	rla	r8		;
    50e6:	08 58       	rla	r8		;
    50e8:	08 58       	rla	r8		;
    50ea:	08 58       	rla	r8		;
    50ec:	0a 45       	mov	r5,	r10	;
    50ee:	12 c3       	clrc			
    50f0:	0a 10       	rrc	r10		;
    50f2:	12 c3       	clrc			
    50f4:	0a 10       	rrc	r10		;
    50f6:	12 c3       	clrc			
    50f8:	0a 10       	rrc	r10		;
    50fa:	12 c3       	clrc			
    50fc:	0a 10       	rrc	r10		;
    50fe:	12 c3       	clrc			
    5100:	0a 10       	rrc	r10		;
    5102:	12 c3       	clrc			
    5104:	0a 10       	rrc	r10		;
    5106:	12 c3       	clrc			
    5108:	0a 10       	rrc	r10		;
    510a:	12 c3       	clrc			
    510c:	0a 10       	rrc	r10		;
    510e:	12 c3       	clrc			
    5110:	0a 10       	rrc	r10		;
    5112:	12 c3       	clrc			
    5114:	0a 10       	rrc	r10		;
    5116:	12 c3       	clrc			
    5118:	0a 10       	rrc	r10		;
    511a:	0a d8       	bis	r8,	r10	;
    511c:	08 46       	mov	r6,	r8	;
    511e:	08 ec       	xor	r12,	r8	;
    5120:	0a e7       	xor	r7,	r10	;
    5122:	17 41 0c 00 	mov	12(r1),	r7	;0x0000c
    5126:	12 c3       	clrc			
    5128:	07 10       	rrc	r7		;
    512a:	12 c3       	clrc			
    512c:	07 10       	rrc	r7		;
    512e:	12 c3       	clrc			
    5130:	07 10       	rrc	r7		;
    5132:	12 c3       	clrc			
    5134:	07 10       	rrc	r7		;
    5136:	12 c3       	clrc			
    5138:	07 10       	rrc	r7		;
    513a:	12 c3       	clrc			
    513c:	07 10       	rrc	r7		;
    513e:	12 c3       	clrc			
    5140:	07 10       	rrc	r7		;
    5142:	12 c3       	clrc			
    5144:	07 10       	rrc	r7		;
    5146:	12 c3       	clrc			
    5148:	07 10       	rrc	r7		;
    514a:	0c 45       	mov	r5,	r12	;
    514c:	0c 5c       	rla	r12		;
    514e:	0c 5c       	rla	r12		;
    5150:	0c 5c       	rla	r12		;
    5152:	0c 5c       	rla	r12		;
    5154:	0c 5c       	rla	r12		;
    5156:	0c 5c       	rla	r12		;
    5158:	0c 5c       	rla	r12		;
    515a:	07 dc       	bis	r12,	r7	;
    515c:	0c 45       	mov	r5,	r12	;
    515e:	12 c3       	clrc			
    5160:	0c 10       	rrc	r12		;
    5162:	12 c3       	clrc			
    5164:	0c 10       	rrc	r12		;
    5166:	12 c3       	clrc			
    5168:	0c 10       	rrc	r12		;
    516a:	12 c3       	clrc			
    516c:	0c 10       	rrc	r12		;
    516e:	12 c3       	clrc			
    5170:	0c 10       	rrc	r12		;
    5172:	12 c3       	clrc			
    5174:	0c 10       	rrc	r12		;
    5176:	12 c3       	clrc			
    5178:	0c 10       	rrc	r12		;
    517a:	12 c3       	clrc			
    517c:	0c 10       	rrc	r12		;
    517e:	12 c3       	clrc			
    5180:	0c 10       	rrc	r12		;
    5182:	16 41 0c 00 	mov	12(r1),	r6	;0x0000c
    5186:	06 56       	rla	r6		;
    5188:	06 56       	rla	r6		;
    518a:	06 56       	rla	r6		;
    518c:	06 56       	rla	r6		;
    518e:	06 56       	rla	r6		;
    5190:	06 56       	rla	r6		;
    5192:	06 56       	rla	r6		;
    5194:	0c d6       	bis	r6,	r12	;
    5196:	0c e8       	xor	r8,	r12	;
    5198:	0a e7       	xor	r7,	r10	;
    519a:	0c 5d       	add	r13,	r12	;
    519c:	0a 6f       	addc	r15,	r10	;
    519e:	1c 51 24 00 	add	36(r1),	r12	;0x00024
    51a2:	1a 61 2e 00 	addc	46(r1),	r10	;0x0002e
    51a6:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    51aa:	07 57       	rla	r7		;
    51ac:	07 57       	rla	r7		;
    51ae:	07 57       	rla	r7		;
    51b0:	07 57       	rla	r7		;
    51b2:	07 57       	rla	r7		;
    51b4:	07 57       	rla	r7		;
    51b6:	07 57       	rla	r7		;
    51b8:	07 57       	rla	r7		;
    51ba:	07 57       	rla	r7		;
    51bc:	07 57       	rla	r7		;
    51be:	07 57       	rla	r7		;
    51c0:	07 57       	rla	r7		;
    51c2:	07 57       	rla	r7		;
    51c4:	07 57       	rla	r7		;
    51c6:	1d 41 04 00 	mov	4(r1),	r13	;
    51ca:	12 c3       	clrc			
    51cc:	0d 10       	rrc	r13		;
    51ce:	12 c3       	clrc			
    51d0:	0d 10       	rrc	r13		;
    51d2:	07 dd       	bis	r13,	r7	;
    51d4:	1f 41 04 00 	mov	4(r1),	r15	;
    51d8:	0f 5f       	rla	r15		;
    51da:	0f 5f       	rla	r15		;
    51dc:	0f 5f       	rla	r15		;
    51de:	0f 5f       	rla	r15		;
    51e0:	0f 5f       	rla	r15		;
    51e2:	0f 5f       	rla	r15		;
    51e4:	0f 5f       	rla	r15		;
    51e6:	0f 5f       	rla	r15		;
    51e8:	0f 5f       	rla	r15		;
    51ea:	0f 5f       	rla	r15		;
    51ec:	0f 5f       	rla	r15		;
    51ee:	0f 5f       	rla	r15		;
    51f0:	0f 5f       	rla	r15		;
    51f2:	0f 5f       	rla	r15		;
    51f4:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    51f8:	12 c3       	clrc			
    51fa:	0d 10       	rrc	r13		;
    51fc:	12 c3       	clrc			
    51fe:	0d 10       	rrc	r13		;
    5200:	08 4f       	mov	r15,	r8	;
    5202:	08 dd       	bis	r13,	r8	;
    5204:	1f 41 12 00 	mov	18(r1),	r15	;0x00012
    5208:	0f 5f       	rla	r15		;
    520a:	0f 5f       	rla	r15		;
    520c:	0f 5f       	rla	r15		;
    520e:	1d 41 04 00 	mov	4(r1),	r13	;
    5212:	12 c3       	clrc			
    5214:	0d 10       	rrc	r13		;
    5216:	12 c3       	clrc			
    5218:	0d 10       	rrc	r13		;
    521a:	12 c3       	clrc			
    521c:	0d 10       	rrc	r13		;
    521e:	12 c3       	clrc			
    5220:	0d 10       	rrc	r13		;
    5222:	12 c3       	clrc			
    5224:	0d 10       	rrc	r13		;
    5226:	12 c3       	clrc			
    5228:	0d 10       	rrc	r13		;
    522a:	12 c3       	clrc			
    522c:	0d 10       	rrc	r13		;
    522e:	12 c3       	clrc			
    5230:	0d 10       	rrc	r13		;
    5232:	12 c3       	clrc			
    5234:	0d 10       	rrc	r13		;
    5236:	12 c3       	clrc			
    5238:	0d 10       	rrc	r13		;
    523a:	12 c3       	clrc			
    523c:	0d 10       	rrc	r13		;
    523e:	12 c3       	clrc			
    5240:	0d 10       	rrc	r13		;
    5242:	12 c3       	clrc			
    5244:	0d 10       	rrc	r13		;
    5246:	0d df       	bis	r15,	r13	;
    5248:	16 41 04 00 	mov	4(r1),	r6	;
    524c:	06 56       	rla	r6		;
    524e:	06 56       	rla	r6		;
    5250:	06 56       	rla	r6		;
    5252:	1f 41 12 00 	mov	18(r1),	r15	;0x00012
    5256:	12 c3       	clrc			
    5258:	0f 10       	rrc	r15		;
    525a:	12 c3       	clrc			
    525c:	0f 10       	rrc	r15		;
    525e:	12 c3       	clrc			
    5260:	0f 10       	rrc	r15		;
    5262:	12 c3       	clrc			
    5264:	0f 10       	rrc	r15		;
    5266:	12 c3       	clrc			
    5268:	0f 10       	rrc	r15		;
    526a:	12 c3       	clrc			
    526c:	0f 10       	rrc	r15		;
    526e:	12 c3       	clrc			
    5270:	0f 10       	rrc	r15		;
    5272:	12 c3       	clrc			
    5274:	0f 10       	rrc	r15		;
    5276:	12 c3       	clrc			
    5278:	0f 10       	rrc	r15		;
    527a:	12 c3       	clrc			
    527c:	0f 10       	rrc	r15		;
    527e:	12 c3       	clrc			
    5280:	0f 10       	rrc	r15		;
    5282:	12 c3       	clrc			
    5284:	0f 10       	rrc	r15		;
    5286:	12 c3       	clrc			
    5288:	0f 10       	rrc	r15		;
    528a:	0f d6       	bis	r6,	r15	;
    528c:	0d e7       	xor	r7,	r13	;
    528e:	0f e8       	xor	r8,	r15	;
    5290:	17 41 04 00 	mov	4(r1),	r7	;
    5294:	12 c3       	clrc			
    5296:	07 10       	rrc	r7		;
    5298:	12 c3       	clrc			
    529a:	07 10       	rrc	r7		;
    529c:	12 c3       	clrc			
    529e:	07 10       	rrc	r7		;
    52a0:	12 c3       	clrc			
    52a2:	07 10       	rrc	r7		;
    52a4:	12 c3       	clrc			
    52a6:	07 10       	rrc	r7		;
    52a8:	12 c3       	clrc			
    52aa:	07 10       	rrc	r7		;
    52ac:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    52b0:	08 58       	rla	r8		;
    52b2:	08 58       	rla	r8		;
    52b4:	08 58       	rla	r8		;
    52b6:	08 58       	rla	r8		;
    52b8:	08 58       	rla	r8		;
    52ba:	08 58       	rla	r8		;
    52bc:	08 58       	rla	r8		;
    52be:	08 58       	rla	r8		;
    52c0:	08 58       	rla	r8		;
    52c2:	08 58       	rla	r8		;
    52c4:	07 d8       	bis	r8,	r7	;
    52c6:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    52ca:	12 c3       	clrc			
    52cc:	08 10       	rrc	r8		;
    52ce:	12 c3       	clrc			
    52d0:	08 10       	rrc	r8		;
    52d2:	12 c3       	clrc			
    52d4:	08 10       	rrc	r8		;
    52d6:	12 c3       	clrc			
    52d8:	08 10       	rrc	r8		;
    52da:	12 c3       	clrc			
    52dc:	08 10       	rrc	r8		;
    52de:	12 c3       	clrc			
    52e0:	08 10       	rrc	r8		;
    52e2:	16 41 04 00 	mov	4(r1),	r6	;
    52e6:	06 56       	rla	r6		;
    52e8:	06 56       	rla	r6		;
    52ea:	06 56       	rla	r6		;
    52ec:	06 56       	rla	r6		;
    52ee:	06 56       	rla	r6		;
    52f0:	06 56       	rla	r6		;
    52f2:	06 56       	rla	r6		;
    52f4:	06 56       	rla	r6		;
    52f6:	06 56       	rla	r6		;
    52f8:	06 56       	rla	r6		;
    52fa:	08 d6       	bis	r6,	r8	;
    52fc:	0d e8       	xor	r8,	r13	;
    52fe:	0f e7       	xor	r7,	r15	;
    5300:	26 41       	mov	@r1,	r6	;
    5302:	16 d1 02 00 	bis	2(r1),	r6	;
    5306:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    530a:	18 d1 10 00 	bis	16(r1),	r8	;0x00010
    530e:	16 f1 04 00 	and	4(r1),	r6	;
    5312:	18 f1 12 00 	and	18(r1),	r8	;0x00012
    5316:	27 41       	mov	@r1,	r7	;
    5318:	17 f1 02 00 	and	2(r1),	r7	;
    531c:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    5320:	15 f1 10 00 	and	16(r1),	r5	;0x00010
    5324:	07 d6       	bis	r6,	r7	;
    5326:	08 d5       	bis	r5,	r8	;
    5328:	07 5d       	add	r13,	r7	;
    532a:	08 6f       	addc	r15,	r8	;
    532c:	1d 41 06 00 	mov	6(r1),	r13	;
    5330:	0d 5c       	add	r12,	r13	;
    5332:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    5336:	0f 6a       	addc	r10,	r15	;
    5338:	0c 57       	add	r7,	r12	;
    533a:	81 4c 06 00 	mov	r12,	6(r1)	;
    533e:	0a 68       	addc	r8,	r10	;
    5340:	81 4a 14 00 	mov	r10,	20(r1)	; 0x0014
    5344:	36 40 52 01 	mov	#338,	r6	;#0x0152
    5348:	06 51       	add	r1,	r6	;
    534a:	0e 96       	cmp	r6,	r14	;
    534c:	02 24       	jz	$+6      	;abs 0x5352
    534e:	30 40 06 46 	br	#0x4606		;
    5352:	1c 41 32 00 	mov	50(r1),	r12	;0x00032
    5356:	1c 51 06 00 	add	6(r1),	r12	;
    535a:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    535e:	88 4c 08 00 	mov	r12,	8(r8)	;
    5362:	1e 41 42 00 	mov	66(r1),	r14	;0x00042
    5366:	1e 61 14 00 	addc	20(r1),	r14	;0x00014
    536a:	88 4e 0a 00 	mov	r14,	10(r8)	; 0x000a
    536e:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    5372:	15 51 04 00 	add	4(r1),	r5	;
    5376:	88 45 0c 00 	mov	r5,	12(r8)	; 0x000c
    537a:	16 41 44 00 	mov	68(r1),	r6	;0x00044
    537e:	16 61 12 00 	addc	18(r1),	r6	;0x00012
    5382:	88 46 0e 00 	mov	r6,	14(r8)	; 0x000e
    5386:	17 41 36 00 	mov	54(r1),	r7	;0x00036
    538a:	17 51 02 00 	add	2(r1),	r7	;
    538e:	88 47 10 00 	mov	r7,	16(r8)	; 0x0010
    5392:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    5396:	1c 61 10 00 	addc	16(r1),	r12	;0x00010
    539a:	88 4c 12 00 	mov	r12,	18(r8)	; 0x0012
    539e:	1e 41 38 00 	mov	56(r1),	r14	;0x00038
    53a2:	2e 51       	add	@r1,	r14	;
    53a4:	88 4e 14 00 	mov	r14,	20(r8)	; 0x0014
    53a8:	15 41 48 00 	mov	72(r1),	r5	;0x00048
    53ac:	15 61 0e 00 	addc	14(r1),	r5	;0x0000e
    53b0:	88 45 16 00 	mov	r5,	22(r8)	; 0x0016
    53b4:	1d 51 3a 00 	add	58(r1),	r13	;0x0003a
    53b8:	88 4d 18 00 	mov	r13,	24(r8)	; 0x0018
    53bc:	1f 61 4a 00 	addc	74(r1),	r15	;0x0004a
    53c0:	88 4f 1a 00 	mov	r15,	26(r8)	; 0x001a
    53c4:	16 41 3c 00 	mov	60(r1),	r6	;0x0003c
    53c8:	16 51 0c 00 	add	12(r1),	r6	;0x0000c
    53cc:	88 46 1c 00 	mov	r6,	28(r8)	; 0x001c
    53d0:	17 41 4c 00 	mov	76(r1),	r7	;0x0004c
    53d4:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    53d8:	88 47 1e 00 	mov	r7,	30(r8)	; 0x001e
    53dc:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    53e0:	1c 51 0a 00 	add	10(r1),	r12	;0x0000a
    53e4:	88 4c 20 00 	mov	r12,	32(r8)	; 0x0020
    53e8:	1d 41 4e 00 	mov	78(r1),	r13	;0x0004e
    53ec:	1d 61 18 00 	addc	24(r1),	r13	;0x00018
    53f0:	88 4d 22 00 	mov	r13,	34(r8)	; 0x0022
    53f4:	1e 41 40 00 	mov	64(r1),	r14	;0x00040
    53f8:	1e 51 08 00 	add	8(r1),	r14	;
    53fc:	88 4e 24 00 	mov	r14,	36(r8)	; 0x0024
    5400:	1f 41 50 00 	mov	80(r1),	r15	;0x00050
    5404:	1f 61 16 00 	addc	22(r1),	r15	;0x00016
    5408:	88 4f 26 00 	mov	r15,	38(r8)	; 0x0026
    540c:	88 43 28 00 	mov	#0,	40(r8)	;r3 As==00, 0x0028
    5410:	88 43 2a 00 	mov	#0,	42(r8)	;r3 As==00, 0x002a
    5414:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    5418:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    541c:	1c d1 28 00 	bis	40(r1),	r12	;0x00028
    5420:	0c 93       	cmp	#0,	r12	;r3 As==00
    5422:	02 24       	jz	$+6      	;abs 0x5428
    5424:	30 40 3a 42 	br	#0x423a		;

00005428 <.L31>:
    5428:	81 93 00 00 	cmp	#0,	0(r1)	;r3 As==00
    542c:	15 20       	jnz	$+44     	;abs 0x5458

0000542e <.L5>:
    542e:	31 50 52 01 	add	#338,	r1	;#0x0152
    5432:	34 41       	pop	r4		;
    5434:	35 41       	pop	r5		;
    5436:	36 41       	pop	r6		;
    5438:	37 41       	pop	r7		;
    543a:	38 41       	pop	r8		;
    543c:	3a 41       	pop	r10		;
    543e:	30 41       	ret			

00005440 <.L29>:
    5440:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    5444:	0e 96       	cmp	r6,	r14	;
    5446:	02 28       	jnc	$+6      	;abs 0x544c
    5448:	30 40 84 41 	br	#0x4184		;
    544c:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    5450:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    5454:	30 40 84 41 	br	#0x4184		;

00005458 <.L34>:
    5458:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    545c:	4d 43       	clr.b	r13		;
    545e:	0c 41       	mov	r1,	r12	;
    5460:	3c 50 52 00 	add	#82,	r12	;#0x0052
    5464:	b0 12 e6 56 	call	#22246		;#0x56e6
    5468:	7c 40 b6 00 	mov.b	#182,	r12	;#0x00b6
    546c:	b0 12 a4 40 	call	#16548		;#0x40a4
    5470:	31 50 52 01 	add	#338,	r1	;#0x0152
    5474:	34 41       	pop	r4		;
    5476:	35 41       	pop	r5		;
    5478:	36 41       	pop	r6		;
    547a:	37 41       	pop	r7		;
    547c:	38 41       	pop	r8		;
    547e:	3a 41       	pop	r10		;
    5480:	30 41       	ret			

00005482 <sha256_final>:
    5482:	0a 12       	push	r10		;
    5484:	08 12       	push	r8		;
    5486:	07 12       	push	r7		;
    5488:	06 12       	push	r6		;
    548a:	05 12       	push	r5		;
    548c:	04 12       	push	r4		;
    548e:	31 80 0e 00 	sub	#14,	r1	;#0x000e
    5492:	06 4c       	mov	r12,	r6	;
    5494:	07 4d       	mov	r13,	r7	;
    5496:	1c 4c 28 00 	mov	40(r12),r12	;0x00028
    549a:	1d 46 2a 00 	mov	42(r6),	r13	;0x0002a
    549e:	7e 40 78 00 	mov.b	#120,	r14	;#0x0078
    54a2:	4f 43       	clr.b	r15		;
    54a4:	0e 8c       	sub	r12,	r14	;
    54a6:	0f 7d       	subc	r13,	r15	;
    54a8:	81 4e 00 00 	mov	r14,	0(r1)	;
    54ac:	81 4f 02 00 	mov	r15,	2(r1)	;
    54b0:	0f 93       	cmp	#0,	r15	;r3 As==00
    54b2:	f8 20       	jnz	$+498    	;abs 0x56a4
    54b4:	7f 40 40 00 	mov.b	#64,	r15	;#0x0040
    54b8:	2f 91       	cmp	@r1,	r15	;
    54ba:	f4 28       	jnc	$+490    	;abs 0x56a4

000054bc <.L36>:
    54bc:	14 46 02 00 	mov	2(r6),	r4	;
    54c0:	28 46       	mov	@r6,	r8	;
    54c2:	09 44       	mov	r4,	r9	;
    54c4:	1a 46 04 00 	mov	4(r6),	r10	;
    54c8:	1b 46 06 00 	mov	6(r6),	r11	;
    54cc:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    54d0:	b0 12 24 57 	call	#22308		;#0x5724
    54d4:	05 4d       	mov	r13,	r5	;
    54d6:	81 4c 04 00 	mov	r12,	4(r1)	;
    54da:	0c 48       	mov	r8,	r12	;
    54dc:	0e 44       	mov	r4,	r14	;
    54de:	0e 5e       	rla	r14		;
    54e0:	0e 5e       	rla	r14		;
    54e2:	0e 5e       	rla	r14		;
    54e4:	0e 5e       	rla	r14		;
    54e6:	0e 5e       	rla	r14		;
    54e8:	0e 5e       	rla	r14		;
    54ea:	0e 5e       	rla	r14		;
    54ec:	0e 5e       	rla	r14		;
    54ee:	0d 48       	mov	r8,	r13	;
    54f0:	0d 5d       	rla	r13		;
    54f2:	0d 5d       	rla	r13		;
    54f4:	0d 5d       	rla	r13		;
    54f6:	0d 5d       	rla	r13		;
    54f8:	0d 5d       	rla	r13		;
    54fa:	0d 5d       	rla	r13		;
    54fc:	0d 5d       	rla	r13		;
    54fe:	0d 5d       	rla	r13		;
    5500:	12 c3       	clrc			
    5502:	04 10       	rrc	r4		;
    5504:	12 c3       	clrc			
    5506:	04 10       	rrc	r4		;
    5508:	12 c3       	clrc			
    550a:	04 10       	rrc	r4		;
    550c:	12 c3       	clrc			
    550e:	04 10       	rrc	r4		;
    5510:	12 c3       	clrc			
    5512:	04 10       	rrc	r4		;
    5514:	12 c3       	clrc			
    5516:	04 10       	rrc	r4		;
    5518:	12 c3       	clrc			
    551a:	04 10       	rrc	r4		;
    551c:	12 c3       	clrc			
    551e:	04 10       	rrc	r4		;
    5520:	12 c3       	clrc			
    5522:	0c 10       	rrc	r12		;
    5524:	12 c3       	clrc			
    5526:	0c 10       	rrc	r12		;
    5528:	12 c3       	clrc			
    552a:	0c 10       	rrc	r12		;
    552c:	12 c3       	clrc			
    552e:	0c 10       	rrc	r12		;
    5530:	12 c3       	clrc			
    5532:	0c 10       	rrc	r12		;
    5534:	12 c3       	clrc			
    5536:	0c 10       	rrc	r12		;
    5538:	12 c3       	clrc			
    553a:	0c 10       	rrc	r12		;
    553c:	12 c3       	clrc			
    553e:	0c 10       	rrc	r12		;
    5540:	0c dd       	bis	r13,	r12	;
    5542:	08 4e       	mov	r14,	r8	;
    5544:	08 d4       	bis	r4,	r8	;
    5546:	09 4c       	mov	r12,	r9	;
    5548:	4a 43       	clr.b	r10		;
    554a:	4b 43       	clr.b	r11		;
    554c:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    5550:	b0 12 f8 56 	call	#22264		;#0x56f8
    5554:	0b 45       	mov	r5,	r11	;
    5556:	0b 5b       	rla	r11		;
    5558:	0b 5b       	rla	r11		;
    555a:	0b 5b       	rla	r11		;
    555c:	0b 5b       	rla	r11		;
    555e:	0b 5b       	rla	r11		;
    5560:	0b 5b       	rla	r11		;
    5562:	0b 5b       	rla	r11		;
    5564:	0b 5b       	rla	r11		;
    5566:	14 41 04 00 	mov	4(r1),	r4	;
    556a:	04 54       	rla	r4		;
    556c:	04 54       	rla	r4		;
    556e:	04 54       	rla	r4		;
    5570:	04 54       	rla	r4		;
    5572:	04 54       	rla	r4		;
    5574:	04 54       	rla	r4		;
    5576:	04 54       	rla	r4		;
    5578:	04 54       	rla	r4		;
    557a:	12 c3       	clrc			
    557c:	05 10       	rrc	r5		;
    557e:	12 c3       	clrc			
    5580:	05 10       	rrc	r5		;
    5582:	12 c3       	clrc			
    5584:	05 10       	rrc	r5		;
    5586:	12 c3       	clrc			
    5588:	05 10       	rrc	r5		;
    558a:	12 c3       	clrc			
    558c:	05 10       	rrc	r5		;
    558e:	12 c3       	clrc			
    5590:	05 10       	rrc	r5		;
    5592:	12 c3       	clrc			
    5594:	05 10       	rrc	r5		;
    5596:	12 c3       	clrc			
    5598:	05 10       	rrc	r5		;
    559a:	1a 41 04 00 	mov	4(r1),	r10	;
    559e:	12 c3       	clrc			
    55a0:	0a 10       	rrc	r10		;
    55a2:	12 c3       	clrc			
    55a4:	0a 10       	rrc	r10		;
    55a6:	12 c3       	clrc			
    55a8:	0a 10       	rrc	r10		;
    55aa:	12 c3       	clrc			
    55ac:	0a 10       	rrc	r10		;
    55ae:	12 c3       	clrc			
    55b0:	0a 10       	rrc	r10		;
    55b2:	12 c3       	clrc			
    55b4:	0a 10       	rrc	r10		;
    55b6:	12 c3       	clrc			
    55b8:	0a 10       	rrc	r10		;
    55ba:	12 c3       	clrc			
    55bc:	0a 10       	rrc	r10		;
    55be:	04 da       	bis	r10,	r4	;
    55c0:	0a 4b       	mov	r11,	r10	;
    55c2:	0a d5       	bis	r5,	r10	;
    55c4:	0c da       	bis	r10,	r12	;
    55c6:	81 4c 06 00 	mov	r12,	6(r1)	;
    55ca:	0d d4       	bis	r4,	r13	;
    55cc:	81 4d 08 00 	mov	r13,	8(r1)	;
    55d0:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    55d4:	81 4f 0c 00 	mov	r15,	12(r1)	; 0x000c
    55d8:	2e 41       	mov	@r1,	r14	;
    55da:	1f 41 02 00 	mov	2(r1),	r15	;
    55de:	3d 40 44 57 	mov	#22340,	r13	;#0x5744
    55e2:	0c 46       	mov	r6,	r12	;
    55e4:	b0 12 4a 41 	call	#16714		;#0x414a
    55e8:	7e 42       	mov.b	#8,	r14	;r2 As==11
    55ea:	4f 43       	clr.b	r15		;
    55ec:	0d 41       	mov	r1,	r13	;
    55ee:	3d 50 06 00 	add	#6,	r13	;
    55f2:	0c 46       	mov	r6,	r12	;
    55f4:	b0 12 4a 41 	call	#16714		;#0x414a
    55f8:	07 93       	cmp	#0,	r7	;r3 As==00
    55fa:	4b 24       	jz	$+152    	;abs 0x5692
    55fc:	36 52       	add	#8,	r6	;r2 As==11
    55fe:	0a 47       	mov	r7,	r10	;
    5600:	3a 50 20 00 	add	#32,	r10	;#0x0020
    5604:	74 40 18 00 	mov.b	#24,	r4	;#0x0018

00005608 <.L39>:
    5608:	2c 46       	mov	@r6,	r12	;
    560a:	1d 46 02 00 	mov	2(r6),	r13	;
    560e:	0e 44       	mov	r4,	r14	;
    5610:	b0 12 1e 57 	call	#22302		;#0x571e
    5614:	c7 4c 00 00 	mov.b	r12,	0(r7)	;
    5618:	3c 46       	mov	@r6+,	r12	;
    561a:	3d 46       	mov	@r6+,	r13	;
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
    565e:	12 c3       	clrc			
    5660:	0d 10       	rrc	r13		;
    5662:	0c 10       	rrc	r12		;
    5664:	12 c3       	clrc			
    5666:	0d 10       	rrc	r13		;
    5668:	0c 10       	rrc	r12		;
    566a:	12 c3       	clrc			
    566c:	0d 10       	rrc	r13		;
    566e:	0c 10       	rrc	r12		;
    5670:	12 c3       	clrc			
    5672:	0d 10       	rrc	r13		;
    5674:	0c 10       	rrc	r12		;
    5676:	12 c3       	clrc			
    5678:	0d 10       	rrc	r13		;
    567a:	0c 10       	rrc	r12		;
    567c:	c7 4c 01 00 	mov.b	r12,	1(r7)	;
    5680:	d7 46 fd ff 	mov.b	-3(r6),	2(r7)	;
    5684:	02 00 
    5686:	d7 46 fc ff 	mov.b	-4(r6),	3(r7)	;
    568a:	03 00 
    568c:	27 52       	add	#4,	r7	;r2 As==10
    568e:	07 9a       	cmp	r10,	r7	;
    5690:	bb 23       	jnz	$-136    	;abs 0x5608

00005692 <.L35>:
    5692:	31 50 0e 00 	add	#14,	r1	;#0x000e
    5696:	34 41       	pop	r4		;
    5698:	35 41       	pop	r5		;
    569a:	36 41       	pop	r6		;
    569c:	37 41       	pop	r7		;
    569e:	38 41       	pop	r8		;
    56a0:	3a 41       	pop	r10		;
    56a2:	30 41       	ret			

000056a4 <.L40>:
    56a4:	7e 40 38 00 	mov.b	#56,	r14	;#0x0038
    56a8:	4f 43       	clr.b	r15		;
    56aa:	0e 8c       	sub	r12,	r14	;
    56ac:	0f 7d       	subc	r13,	r15	;
    56ae:	81 4e 00 00 	mov	r14,	0(r1)	;
    56b2:	81 4f 02 00 	mov	r15,	2(r1)	;
    56b6:	02 3f       	jmp	$-506    	;abs 0x54bc

000056b8 <main>:
    56b8:	b0 12 24 40 	call	#16420		;#0x4024
    56bc:	4c 43       	clr.b	r12		;
    56be:	30 41       	ret			

000056c0 <getchar_uart>:
    56c0:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    56c4:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    56c8:	30 41       	ret			

000056ca <putchar_uart>:
    56ca:	82 4c 06 00 	mov	r12,	&0x0006	;
    56ce:	82 4d 08 00 	mov	r13,	&0x0008	;
    56d2:	30 41       	ret			

000056d4 <memcpy>:
    56d4:	0f 4c       	mov	r12,	r15	;
    56d6:	0e 5d       	add	r13,	r14	;

000056d8 <.L2>:
    56d8:	0d 9e       	cmp	r14,	r13	;
    56da:	01 20       	jnz	$+4      	;abs 0x56de

000056dc <.Loc.111.1>:
    56dc:	30 41       	ret			

000056de <.L3>:
    56de:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000056e2 <.LVL4>:
    56e2:	1f 53       	inc	r15		;
    56e4:	f9 3f       	jmp	$-12     	;abs 0x56d8

000056e6 <memset>:
    56e6:	0e 5c       	add	r12,	r14	;

000056e8 <L0^A>:
    56e8:	0f 4c       	mov	r12,	r15	;

000056ea <.L2>:
    56ea:	0f 9e       	cmp	r14,	r15	;
    56ec:	01 20       	jnz	$+4      	;abs 0x56f0

000056ee <.Loc.104.1>:
    56ee:	30 41       	ret			

000056f0 <.L3>:
    56f0:	1f 53       	inc	r15		;

000056f2 <.LVL4>:
    56f2:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    56f6:	f9 3f       	jmp	$-12     	;abs 0x56ea

000056f8 <__mspabi_sllll>:
    56f8:	0f 4b       	mov	r11,	r15	;

000056fa <L0^A>:
    56fa:	0b 4c       	mov	r12,	r11	;
    56fc:	0e 4a       	mov	r10,	r14	;
    56fe:	0d 49       	mov	r9,	r13	;
    5700:	0c 48       	mov	r8,	r12	;
    5702:	0b 93       	cmp	#0,	r11	;r3 As==00
    5704:	01 20       	jnz	$+4      	;abs 0x5708
    5706:	30 41       	ret			

00005708 <.L1^B3>:
    5708:	0c 5c       	rla	r12		;
    570a:	0d 6d       	rlc	r13		;
    570c:	0e 6e       	rlc	r14		;
    570e:	0f 6f       	rlc	r15		;
    5710:	3b 53       	add	#-1,	r11	;r3 As==11
    5712:	fa 23       	jnz	$-10     	;abs 0x5708
    5714:	30 41       	ret			

00005716 <.L1^B2>:
    5716:	3e 53       	add	#-1,	r14	;r3 As==11
    5718:	12 c3       	clrc			
    571a:	0d 10       	rrc	r13		;
    571c:	0c 10       	rrc	r12		;

0000571e <__mspabi_srll>:
    571e:	0e 93       	cmp	#0,	r14	;r3 As==00
    5720:	fa 23       	jnz	$-10     	;abs 0x5716
    5722:	30 41       	ret			

00005724 <__mspabi_srlll>:
    5724:	0f 4b       	mov	r11,	r15	;
    5726:	0b 4c       	mov	r12,	r11	;
    5728:	0e 4a       	mov	r10,	r14	;
    572a:	0d 49       	mov	r9,	r13	;
    572c:	0c 48       	mov	r8,	r12	;
    572e:	0b 93       	cmp	#0,	r11	;r3 As==00
    5730:	01 20       	jnz	$+4      	;abs 0x5734
    5732:	30 41       	ret			

00005734 <.L1^B3>:
    5734:	12 c3       	clrc			
    5736:	0f 10       	rrc	r15		;
    5738:	0e 10       	rrc	r14		;
    573a:	0d 10       	rrc	r13		;
    573c:	0c 10       	rrc	r12		;
    573e:	3b 53       	add	#-1,	r11	;r3 As==11
    5740:	f9 23       	jnz	$-12     	;abs 0x5734
    5742:	30 41       	ret			

Disassembly of section .rodata:

00005744 <padding>:
    5744:	80 00 00 00 	mova	#0,	r0	;
	...

00005784 <K>:
    5784:	98 2f       	jc	$-206    	;abs 0x56b6
    5786:	8a 42 91 44 	mov	r2,	17553(r10); 0x4491
    578a:	37 71       	subc	@r1+,	r7	;
    578c:	cf fb c0 b5 	and.b	r11,	-19008(r15); 0xb5c0
    5790:	a5 db b5 e9 	bis	@r11,	-5707(r5); 0xe9b5
    5794:	5b c2 56 39 	bic.b	&0x3956,r11	;0x3956
    5798:	f1 11       	.word	0x11f1;	????
    579a:	f1 59 a4 82 	add.b	@r9+,	-32092(r1); 0x82a4
    579e:	3f 92       	cmp	#8,	r15	;r2 As==11
    57a0:	d5 5e 1c ab 	add.b	-21732(r14),-21864(r5);0xffffab1c, 0xaa98
    57a4:	98 aa 
    57a6:	07 d8       	bis	r8,	r7	;
    57a8:	01 5b       	add	r11,	r1	;
    57aa:	83 12       	call	#0		;r3 As==00
    57ac:	be 85 31 24 	sub	@r5+,	9265(r14); 0x2431
    57b0:	c3 7d 0c 55 	subc.b	r13,	21772(r3); 0x550c
    57b4:	74 5d       	add.b	@r13+,	r4	;
    57b6:	be 72 fe b1 	subc	#8,	-19970(r14);r2 As==11, 0xb1fe
    57ba:	de 80 a7 06 	sub.b	0x06a7,	-25636(r14);PC rel. 0x5e63, 0x9bdc
    57be:	dc 9b 
    57c0:	74 f1       	and.b	@r1+,	r4	;
    57c2:	9b c1 c1 69 	bic	27073(r1),-7013(r11);0x069c1, 0xe49b
    57c6:	9b e4 
    57c8:	86 47 be ef 	mov	r7,	-4162(r6); 0xefbe
    57cc:	c6 9d c1 0f 	cmp.b	r13,	4033(r6); 0x0fc1
    57d0:	cc a1 0c 24 	dadd.b	r1,	9228(r12); 0x240c
    57d4:	6f 2c       	jc	$+224    	;abs 0x58b4
    57d6:	e9 2d       	jc	$+980    	;abs 0x5baa
    57d8:	aa 84 74 4a 	sub	@r4,	19060(r10); 0x4a74
    57dc:	dc a9 b0 5c 	dadd.b	23728(r9),-30502(r12);0x05cb0, 0x88da
    57e0:	da 88 
    57e2:	f9 76 52 51 	subc.b	@r6+,	20818(r9); 0x5152
    57e6:	3e 98       	cmp	@r8+,	r14	;
    57e8:	6d c6       	bic.b	@r6,	r13	;
    57ea:	31 a8       	dadd	@r8+,	r1	;
    57ec:	c8 27       	jz	$-110    	;abs 0x577e
    57ee:	
