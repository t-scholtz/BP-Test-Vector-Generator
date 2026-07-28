Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 b2 56 	call	#22194		;#0x56b2
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <benchmark_main>:
    401e:	0a 12       	push	r10		;
    4020:	08 12       	push	r8		;
    4022:	04 12       	push	r4		;
    4024:	31 80 8c 01 	sub	#396,	r1	;#0x018c
    4028:	0a 41       	mov	r1,	r10	;
    402a:	3a 50 8c 00 	add	#140,	r10	;#0x008c
    402e:	04 41       	mov	r1,	r4	;
    4030:	34 50 8c 01 	add	#396,	r4	;#0x018c

00004034 <.L6>:
    4034:	b0 12 ba 56 	call	#22202		;#0x56ba
    4038:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    403c:	1a 53       	inc	r10		;
    403e:	0a 94       	cmp	r4,	r10	;
    4040:	f9 23       	jnz	$-12     	;abs 0x4034
    4042:	0a 41       	mov	r1,	r10	;
    4044:	3a 50 20 00 	add	#32,	r10	;#0x0020
    4048:	0c 4a       	mov	r10,	r12	;
    404a:	b0 12 ca 40 	call	#16586		;#0x40ca
    404e:	04 41       	mov	r1,	r4	;
    4050:	08 41       	mov	r1,	r8	;

00004052 <.L7>:
    4052:	7c 48       	mov.b	@r8+,	r12	;
    4054:	b0 12 c4 56 	call	#22212		;#0x56c4
    4058:	0a 98       	cmp	r8,	r10	;
    405a:	fb 23       	jnz	$-8      	;abs 0x4052
    405c:	3e 40 00 01 	mov	#256,	r14	;#0x0100
    4060:	4f 43       	clr.b	r15		;
    4062:	0d 41       	mov	r1,	r13	;
    4064:	3d 50 8c 00 	add	#140,	r13	;#0x008c
    4068:	0c 4a       	mov	r10,	r12	;
    406a:	b0 12 44 41 	call	#16708		;#0x4144
    406e:	08 41       	mov	r1,	r8	;
    4070:	08 53       	add	#0,	r8	;r3 As==00

00004072 <.L8>:
    4072:	7c 48       	mov.b	@r8+,	r12	;
    4074:	b0 12 c4 56 	call	#22212		;#0x56c4
    4078:	0a 98       	cmp	r8,	r10	;
    407a:	fb 23       	jnz	$-8      	;abs 0x4072
    407c:	0d 41       	mov	r1,	r13	;
    407e:	0c 4a       	mov	r10,	r12	;
    4080:	b0 12 7c 54 	call	#21628		;#0x547c

00004084 <.L9>:
    4084:	7c 44       	mov.b	@r4+,	r12	;
    4086:	b0 12 c4 56 	call	#22212		;#0x56c4
    408a:	0a 94       	cmp	r4,	r10	;
    408c:	fb 23       	jnz	$-8      	;abs 0x4084
    408e:	4c 43       	clr.b	r12		;
    4090:	4d 43       	clr.b	r13		;
    4092:	31 50 8c 01 	add	#396,	r1	;#0x018c
    4096:	34 41       	pop	r4		;
    4098:	38 41       	pop	r8		;
    409a:	3a 41       	pop	r10		;
    409c:	30 41       	ret			

0000409e <burnStack>:
    409e:	0a 12       	push	r10		;
    40a0:	31 80 80 00 	sub	#128,	r1	;#0x0080
    40a4:	0a 4c       	mov	r12,	r10	;
    40a6:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    40aa:	4d 43       	clr.b	r13		;
    40ac:	0c 41       	mov	r1,	r12	;
    40ae:	b0 12 e0 56 	call	#22240		;#0x56e0
    40b2:	0c 4a       	mov	r10,	r12	;
    40b4:	3c 50 80 ff 	add	#-128,	r12	;#0xff80
    40b8:	4d 43       	clr.b	r13		;
    40ba:	0d 9c       	cmp	r12,	r13	;
    40bc:	02 34       	jge	$+6      	;abs 0x40c2
    40be:	b0 12 9e 40 	call	#16542		;#0x409e

000040c2 <.L1>:
    40c2:	31 50 80 00 	add	#128,	r1	;#0x0080
    40c6:	3a 41       	pop	r10		;
    40c8:	30 41       	ret			

000040ca <sha256_init>:
    40ca:	8c 43 00 00 	mov	#0,	0(r12)	;r3 As==00
    40ce:	8c 43 02 00 	mov	#0,	2(r12)	;r3 As==00
    40d2:	8c 43 04 00 	mov	#0,	4(r12)	;r3 As==00
    40d6:	8c 43 06 00 	mov	#0,	6(r12)	;r3 As==00
    40da:	bc 40 67 e6 	mov	#-6553,	8(r12)	;#0xe667
    40de:	08 00 
    40e0:	bc 40 09 6a 	mov	#27145,	10(r12)	;#0x6a09, 0x000a
    40e4:	0a 00 
    40e6:	bc 40 85 ae 	mov	#-20859,12(r12)	;#0xae85, 0x000c
    40ea:	0c 00 
    40ec:	bc 40 67 bb 	mov	#-17561,14(r12)	;#0xbb67, 0x000e
    40f0:	0e 00 
    40f2:	bc 40 72 f3 	mov	#-3214,	16(r12)	;#0xf372, 0x0010
    40f6:	10 00 
    40f8:	bc 40 6e 3c 	mov	#15470,	18(r12)	;#0x3c6e, 0x0012
    40fc:	12 00 
    40fe:	bc 40 3a f5 	mov	#-2758,	20(r12)	;#0xf53a, 0x0014
    4102:	14 00 
    4104:	bc 40 4f a5 	mov	#-23217,22(r12)	;#0xa54f, 0x0016
    4108:	16 00 
    410a:	bc 40 7f 52 	mov	#21119,	24(r12)	;#0x527f, 0x0018
    410e:	18 00 
    4110:	bc 40 0e 51 	mov	#20750,	26(r12)	;#0x510e, 0x001a
    4114:	1a 00 
    4116:	bc 40 8c 68 	mov	#26764,	28(r12)	;#0x688c, 0x001c
    411a:	1c 00 
    411c:	bc 40 05 9b 	mov	#-25851,30(r12)	;#0x9b05, 0x001e
    4120:	1e 00 
    4122:	bc 40 ab d9 	mov	#-9813,	32(r12)	;#0xd9ab, 0x0020
    4126:	20 00 
    4128:	bc 40 83 1f 	mov	#8067,	34(r12)	;#0x1f83, 0x0022
    412c:	22 00 
    412e:	bc 40 19 cd 	mov	#-13031,36(r12)	;#0xcd19, 0x0024
    4132:	24 00 
    4134:	bc 40 e0 5b 	mov	#23520,	38(r12)	;#0x5be0, 0x0026
    4138:	26 00 
    413a:	8c 43 28 00 	mov	#0,	40(r12)	;r3 As==00, 0x0028
    413e:	8c 43 2a 00 	mov	#0,	42(r12)	;r3 As==00, 0x002a
    4142:	30 41       	ret			

00004144 <sha256_update>:
    4144:	0a 12       	push	r10		;
    4146:	08 12       	push	r8		;
    4148:	07 12       	push	r7		;
    414a:	06 12       	push	r6		;
    414c:	05 12       	push	r5		;
    414e:	04 12       	push	r4		;
    4150:	31 80 52 01 	sub	#338,	r1	;#0x0152
    4154:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    4158:	81 4d 30 00 	mov	r13,	48(r1)	; 0x0030
    415c:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    4160:	81 4f 28 00 	mov	r15,	40(r1)	; 0x0028
    4164:	0c 4e       	mov	r14,	r12	;
    4166:	0c df       	bis	r15,	r12	;
    4168:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    416c:	0c 93       	cmp	#0,	r12	;r3 As==00
    416e:	62 20       	jnz	$+198    	;abs 0x4234
    4170:	30 40 28 54 	br	#0x5428		;

00004174 <.L32>:
    4174:	17 91 28 00 	cmp	40(r1),	r7	;0x00028
    4178:	02 20       	jnz	$+6      	;abs 0x417e
    417a:	30 40 3a 54 	br	#0x543a		;

0000417e <.L8>:
    417e:	0a 46       	mov	r6,	r10	;
    4180:	3c 50 2c 00 	add	#44,	r12	;#0x002c
    4184:	0e 46       	mov	r6,	r14	;
    4186:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    418a:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    418e:	b0 12 ce 56 	call	#22222		;#0x56ce
    4192:	0c 46       	mov	r6,	r12	;
    4194:	0d 47       	mov	r7,	r13	;
    4196:	0c 5c       	rla	r12		;
    4198:	0d 6d       	rlc	r13		;
    419a:	0c 5c       	rla	r12		;
    419c:	0d 6d       	rlc	r13		;
    419e:	0c 5c       	rla	r12		;
    41a0:	0d 6d       	rlc	r13		;
    41a2:	04 4d       	mov	r13,	r4	;
    41a4:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    41a8:	1d 48 02 00 	mov	2(r8),	r13	;
    41ac:	05 48       	mov	r8,	r5	;
    41ae:	18 48 04 00 	mov	4(r8),	r8	;
    41b2:	0e 45       	mov	r5,	r14	;
    41b4:	15 45 06 00 	mov	6(r5),	r5	;
    41b8:	0f 4c       	mov	r12,	r15	;
    41ba:	2f 5e       	add	@r14,	r15	;
    41bc:	5e 43       	mov.b	#1,	r14	;r3 As==01
    41be:	0f 9c       	cmp	r12,	r15	;
    41c0:	01 28       	jnc	$+4      	;abs 0x41c4
    41c2:	4e 43       	clr.b	r14		;

000041c4 <.L10>:
    41c4:	0d 54       	add	r4,	r13	;
    41c6:	5c 43       	mov.b	#1,	r12	;r3 As==01
    41c8:	0d 94       	cmp	r4,	r13	;
    41ca:	01 28       	jnc	$+4      	;abs 0x41ce
    41cc:	4c 43       	clr.b	r12		;

000041ce <.L11>:
    41ce:	0e 5d       	add	r13,	r14	;
    41d0:	54 43       	mov.b	#1,	r4	;r3 As==01
    41d2:	0e 9d       	cmp	r13,	r14	;
    41d4:	01 28       	jnc	$+4      	;abs 0x41d8
    41d6:	44 43       	clr.b	r4		;

000041d8 <.L12>:
    41d8:	0c d4       	bis	r4,	r12	;
    41da:	4d 43       	clr.b	r13		;
    41dc:	0c 58       	add	r8,	r12	;
    41de:	54 43       	mov.b	#1,	r4	;r3 As==01
    41e0:	0c 98       	cmp	r8,	r12	;
    41e2:	01 28       	jnc	$+4      	;abs 0x41e6
    41e4:	44 43       	clr.b	r4		;

000041e6 <.L14>:
    41e6:	0d d4       	bis	r4,	r13	;
    41e8:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    41ec:	88 4f 00 00 	mov	r15,	0(r8)	;
    41f0:	88 4e 02 00 	mov	r14,	2(r8)	;
    41f4:	88 4c 04 00 	mov	r12,	4(r8)	;
    41f8:	0d 55       	add	r5,	r13	;
    41fa:	88 4d 06 00 	mov	r13,	6(r8)	;
    41fe:	0c 46       	mov	r6,	r12	;
    4200:	1c 58 28 00 	add	40(r8),	r12	;0x00028
    4204:	1d 48 2a 00 	mov	42(r8),	r13	;0x0002a
    4208:	0d 67       	addc	r7,	r13	;
    420a:	88 4c 28 00 	mov	r12,	40(r8)	; 0x0028
    420e:	88 4d 2a 00 	mov	r13,	42(r8)	; 0x002a
    4212:	81 5a 30 00 	add	r10,	48(r1)	; 0x0030
    4216:	81 86 26 00 	sub	r6,	38(r1)	; 0x0026
    421a:	81 77 28 00 	subc	r7,	40(r1)	; 0x0028
    421e:	3c 90 40 00 	cmp	#64,	r12	;#0x0040
    4222:	1c 24       	jz	$+58     	;abs 0x425c

00004224 <.L15>:
    4224:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4228:	1c d1 28 00 	bis	40(r1),	r12	;0x00028
    422c:	0c 93       	cmp	#0,	r12	;r3 As==00
    422e:	02 20       	jnz	$+6      	;abs 0x4234
    4230:	30 40 22 54 	br	#0x5422		;

00004234 <.L6>:
    4234:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
    4238:	1c 45 28 00 	mov	40(r5),	r12	;0x00028
    423c:	1d 45 2a 00 	mov	42(r5),	r13	;0x0002a
    4240:	76 40 40 00 	mov.b	#64,	r6	;#0x0040
    4244:	47 43       	clr.b	r7		;
    4246:	06 8c       	sub	r12,	r6	;
    4248:	07 7d       	subc	r13,	r7	;
    424a:	1e 41 28 00 	mov	40(r1),	r14	;0x00028
    424e:	0e 97       	cmp	r7,	r14	;
    4250:	91 2f       	jc	$-220    	;abs 0x4174
    4252:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    4256:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    425a:	91 3f       	jmp	$-220    	;abs 0x417e

0000425c <.L30>:
    425c:	0d 93       	cmp	#0,	r13	;r3 As==00
    425e:	e2 23       	jnz	$-58     	;abs 0x4224
    4260:	0f 48       	mov	r8,	r15	;
    4262:	3f 50 2c 00 	add	#44,	r15	;#0x002c
    4266:	0c 41       	mov	r1,	r12	;
    4268:	3c 50 52 00 	add	#82,	r12	;#0x0052
    426c:	07 41       	mov	r1,	r7	;
    426e:	37 50 92 00 	add	#146,	r7	;#0x0092

00004272 <.L16>:
    4272:	2d 4f       	mov	@r15,	r13	;
    4274:	1e 4f 02 00 	mov	2(r15),	r14	;
    4278:	2f 52       	add	#4,	r15	;r2 As==10
    427a:	2c 52       	add	#4,	r12	;r2 As==10
    427c:	08 4e       	mov	r14,	r8	;
    427e:	08 58       	rla	r8		;
    4280:	08 58       	rla	r8		;
    4282:	08 58       	rla	r8		;
    4284:	08 58       	rla	r8		;
    4286:	08 58       	rla	r8		;
    4288:	08 58       	rla	r8		;
    428a:	08 58       	rla	r8		;
    428c:	08 58       	rla	r8		;
    428e:	0a 4d       	mov	r13,	r10	;
    4290:	0a 5a       	rla	r10		;
    4292:	0a 5a       	rla	r10		;
    4294:	0a 5a       	rla	r10		;
    4296:	0a 5a       	rla	r10		;
    4298:	0a 5a       	rla	r10		;
    429a:	0a 5a       	rla	r10		;
    429c:	0a 5a       	rla	r10		;
    429e:	0a 5a       	rla	r10		;
    42a0:	12 c3       	clrc			
    42a2:	0e 10       	rrc	r14		;
    42a4:	12 c3       	clrc			
    42a6:	0e 10       	rrc	r14		;
    42a8:	12 c3       	clrc			
    42aa:	0e 10       	rrc	r14		;
    42ac:	12 c3       	clrc			
    42ae:	0e 10       	rrc	r14		;
    42b0:	12 c3       	clrc			
    42b2:	0e 10       	rrc	r14		;
    42b4:	12 c3       	clrc			
    42b6:	0e 10       	rrc	r14		;
    42b8:	12 c3       	clrc			
    42ba:	0e 10       	rrc	r14		;
    42bc:	12 c3       	clrc			
    42be:	0e 10       	rrc	r14		;
    42c0:	12 c3       	clrc			
    42c2:	0d 10       	rrc	r13		;
    42c4:	12 c3       	clrc			
    42c6:	0d 10       	rrc	r13		;
    42c8:	12 c3       	clrc			
    42ca:	0d 10       	rrc	r13		;
    42cc:	12 c3       	clrc			
    42ce:	0d 10       	rrc	r13		;
    42d0:	12 c3       	clrc			
    42d2:	0d 10       	rrc	r13		;
    42d4:	12 c3       	clrc			
    42d6:	0d 10       	rrc	r13		;
    42d8:	12 c3       	clrc			
    42da:	0d 10       	rrc	r13		;
    42dc:	12 c3       	clrc			
    42de:	0d 10       	rrc	r13		;
    42e0:	08 de       	bis	r14,	r8	;
    42e2:	8c 48 fc ff 	mov	r8,	-4(r12)	; 0xfffc
    42e6:	0a dd       	bis	r13,	r10	;
    42e8:	8c 4a fe ff 	mov	r10,	-2(r12)	; 0xfffe
    42ec:	0c 97       	cmp	r7,	r12	;
    42ee:	c1 23       	jnz	$-124    	;abs 0x4272
    42f0:	0a 41       	mov	r1,	r10	;
    42f2:	3a 50 52 00 	add	#82,	r10	;#0x0052
    42f6:	0c 41       	mov	r1,	r12	;
    42f8:	3c 50 12 01 	add	#274,	r12	;#0x0112
    42fc:	81 4c 00 00 	mov	r12,	0(r1)	;

00004300 <.L17>:
    4300:	1e 4a 38 00 	mov	56(r10),r14	;0x00038
    4304:	1f 4a 3a 00 	mov	58(r10),r15	;0x0003a
    4308:	17 4a 26 00 	mov	38(r10),r7	;0x00026
    430c:	1c 4a 04 00 	mov	4(r10),	r12	;
    4310:	1d 4a 06 00 	mov	6(r10),	r13	;
    4314:	06 4e       	mov	r14,	r6	;
    4316:	12 c3       	clrc			
    4318:	06 10       	rrc	r6		;
    431a:	08 4f       	mov	r15,	r8	;
    431c:	08 58       	rla	r8		;
    431e:	08 58       	rla	r8		;
    4320:	08 58       	rla	r8		;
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
    433a:	08 d6       	bis	r6,	r8	;
    433c:	04 4f       	mov	r15,	r4	;
    433e:	12 c3       	clrc			
    4340:	04 10       	rrc	r4		;
    4342:	06 4e       	mov	r14,	r6	;
    4344:	06 56       	rla	r6		;
    4346:	06 56       	rla	r6		;
    4348:	06 56       	rla	r6		;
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
    4362:	04 d6       	bis	r6,	r4	;
    4364:	05 4e       	mov	r14,	r5	;
    4366:	12 c3       	clrc			
    4368:	05 10       	rrc	r5		;
    436a:	12 c3       	clrc			
    436c:	05 10       	rrc	r5		;
    436e:	12 c3       	clrc			
    4370:	05 10       	rrc	r5		;
    4372:	06 4f       	mov	r15,	r6	;
    4374:	06 56       	rla	r6		;
    4376:	06 56       	rla	r6		;
    4378:	06 56       	rla	r6		;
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
    438e:	05 d6       	bis	r6,	r5	;
    4390:	06 4f       	mov	r15,	r6	;
    4392:	12 c3       	clrc			
    4394:	06 10       	rrc	r6		;
    4396:	12 c3       	clrc			
    4398:	06 10       	rrc	r6		;
    439a:	12 c3       	clrc			
    439c:	06 10       	rrc	r6		;
    439e:	0b 4e       	mov	r14,	r11	;
    43a0:	0b 5b       	rla	r11		;
    43a2:	0b 5b       	rla	r11		;
    43a4:	0b 5b       	rla	r11		;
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
    43ba:	06 db       	bis	r11,	r6	;
    43bc:	06 e4       	xor	r4,	r6	;
    43be:	08 e5       	xor	r5,	r8	;
    43c0:	04 4e       	mov	r14,	r4	;
    43c2:	05 4f       	mov	r15,	r5	;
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
    4400:	0e 44       	mov	r4,	r14	;
    4402:	0e e6       	xor	r6,	r14	;
    4404:	0f 45       	mov	r5,	r15	;
    4406:	0f e8       	xor	r8,	r15	;
    4408:	18 4a 24 00 	mov	36(r10),r8	;0x00024
    440c:	38 5a       	add	@r10+,	r8	;
    440e:	37 6a       	addc	@r10+,	r7	;
    4410:	0e 58       	add	r8,	r14	;
    4412:	0f 67       	addc	r7,	r15	;
    4414:	07 4d       	mov	r13,	r7	;
    4416:	07 57       	rla	r7		;
    4418:	07 57       	rla	r7		;
    441a:	07 57       	rla	r7		;
    441c:	07 57       	rla	r7		;
    441e:	07 57       	rla	r7		;
    4420:	07 57       	rla	r7		;
    4422:	07 57       	rla	r7		;
    4424:	07 57       	rla	r7		;
    4426:	07 57       	rla	r7		;
    4428:	08 4c       	mov	r12,	r8	;
    442a:	12 c3       	clrc			
    442c:	08 10       	rrc	r8		;
    442e:	12 c3       	clrc			
    4430:	08 10       	rrc	r8		;
    4432:	12 c3       	clrc			
    4434:	08 10       	rrc	r8		;
    4436:	12 c3       	clrc			
    4438:	08 10       	rrc	r8		;
    443a:	12 c3       	clrc			
    443c:	08 10       	rrc	r8		;
    443e:	12 c3       	clrc			
    4440:	08 10       	rrc	r8		;
    4442:	12 c3       	clrc			
    4444:	08 10       	rrc	r8		;
    4446:	08 d7       	bis	r7,	r8	;
    4448:	05 4c       	mov	r12,	r5	;
    444a:	05 55       	rla	r5		;
    444c:	05 55       	rla	r5		;
    444e:	05 55       	rla	r5		;
    4450:	05 55       	rla	r5		;
    4452:	05 55       	rla	r5		;
    4454:	05 55       	rla	r5		;
    4456:	05 55       	rla	r5		;
    4458:	05 55       	rla	r5		;
    445a:	05 55       	rla	r5		;
    445c:	07 4d       	mov	r13,	r7	;
    445e:	12 c3       	clrc			
    4460:	07 10       	rrc	r7		;
    4462:	12 c3       	clrc			
    4464:	07 10       	rrc	r7		;
    4466:	12 c3       	clrc			
    4468:	07 10       	rrc	r7		;
    446a:	12 c3       	clrc			
    446c:	07 10       	rrc	r7		;
    446e:	12 c3       	clrc			
    4470:	07 10       	rrc	r7		;
    4472:	12 c3       	clrc			
    4474:	07 10       	rrc	r7		;
    4476:	12 c3       	clrc			
    4478:	07 10       	rrc	r7		;
    447a:	05 d7       	bis	r7,	r5	;
    447c:	06 4c       	mov	r12,	r6	;
    447e:	12 c3       	clrc			
    4480:	06 10       	rrc	r6		;
    4482:	12 c3       	clrc			
    4484:	06 10       	rrc	r6		;
    4486:	07 4d       	mov	r13,	r7	;
    4488:	07 57       	rla	r7		;
    448a:	07 57       	rla	r7		;
    448c:	07 57       	rla	r7		;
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
    44a4:	07 d6       	bis	r6,	r7	;
    44a6:	06 4d       	mov	r13,	r6	;
    44a8:	12 c3       	clrc			
    44aa:	06 10       	rrc	r6		;
    44ac:	12 c3       	clrc			
    44ae:	06 10       	rrc	r6		;
    44b0:	04 4c       	mov	r12,	r4	;
    44b2:	04 54       	rla	r4		;
    44b4:	04 54       	rla	r4		;
    44b6:	04 54       	rla	r4		;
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
    44ce:	06 d4       	bis	r4,	r6	;
    44d0:	08 e6       	xor	r6,	r8	;
    44d2:	05 e7       	xor	r7,	r5	;
    44d4:	06 4c       	mov	r12,	r6	;
    44d6:	07 4d       	mov	r13,	r7	;
    44d8:	12 c3       	clrc			
    44da:	07 10       	rrc	r7		;
    44dc:	06 10       	rrc	r6		;
    44de:	12 c3       	clrc			
    44e0:	07 10       	rrc	r7		;
    44e2:	06 10       	rrc	r6		;
    44e4:	12 c3       	clrc			
    44e6:	07 10       	rrc	r7		;
    44e8:	06 10       	rrc	r6		;
    44ea:	0d 48       	mov	r8,	r13	;
    44ec:	0d e6       	xor	r6,	r13	;
    44ee:	0c 45       	mov	r5,	r12	;
    44f0:	0c e7       	xor	r7,	r12	;
    44f2:	0e 5d       	add	r13,	r14	;
    44f4:	8a 4e 3c 00 	mov	r14,	60(r10)	; 0x003c
    44f8:	0f 6c       	addc	r12,	r15	;
    44fa:	8a 4f 3e 00 	mov	r15,	62(r10)	; 0x003e
    44fe:	2a 91       	cmp	@r1,	r10	;
    4500:	ff 22       	jnz	$-512    	;abs 0x4300
    4502:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
    4506:	91 45 08 00 	mov	8(r5),	50(r1)	; 0x0032
    450a:	32 00 
    450c:	91 45 0a 00 	mov	10(r5),	66(r1)	;0x0000a, 0x0042
    4510:	42 00 
    4512:	91 45 0c 00 	mov	12(r5),	52(r1)	;0x0000c, 0x0034
    4516:	34 00 
    4518:	91 45 0e 00 	mov	14(r5),	68(r1)	;0x0000e, 0x0044
    451c:	44 00 
    451e:	91 45 10 00 	mov	16(r5),	54(r1)	;0x00010, 0x0036
    4522:	36 00 
    4524:	91 45 12 00 	mov	18(r5),	70(r1)	;0x00012, 0x0046
    4528:	46 00 
    452a:	91 45 14 00 	mov	20(r5),	56(r1)	;0x00014, 0x0038
    452e:	38 00 
    4530:	91 45 16 00 	mov	22(r5),	72(r1)	;0x00016, 0x0048
    4534:	48 00 
    4536:	91 45 18 00 	mov	24(r5),	58(r1)	;0x00018, 0x003a
    453a:	3a 00 
    453c:	91 45 1a 00 	mov	26(r5),	74(r1)	;0x0001a, 0x004a
    4540:	4a 00 
    4542:	91 45 1c 00 	mov	28(r5),	60(r1)	;0x0001c, 0x003c
    4546:	3c 00 
    4548:	91 45 1e 00 	mov	30(r5),	76(r1)	;0x0001e, 0x004c
    454c:	4c 00 
    454e:	91 45 20 00 	mov	32(r5),	62(r1)	;0x00020, 0x003e
    4552:	3e 00 
    4554:	91 45 22 00 	mov	34(r5),	78(r1)	;0x00022, 0x004e
    4558:	4e 00 
    455a:	91 45 24 00 	mov	36(r5),	64(r1)	;0x00024, 0x0040
    455e:	40 00 
    4560:	91 45 26 00 	mov	38(r5),	80(r1)	;0x00026, 0x0050
    4564:	50 00 
    4566:	91 41 38 00 	mov	56(r1),	0(r1)	;0x00038
    456a:	00 00 
    456c:	91 41 48 00 	mov	72(r1),	14(r1)	;0x00048, 0x000e
    4570:	0e 00 
    4572:	91 41 36 00 	mov	54(r1),	2(r1)	;0x00036
    4576:	02 00 
    4578:	91 41 46 00 	mov	70(r1),	16(r1)	;0x00046, 0x0010
    457c:	10 00 
    457e:	91 41 34 00 	mov	52(r1),	4(r1)	;0x00034
    4582:	04 00 
    4584:	91 41 44 00 	mov	68(r1),	18(r1)	;0x00044, 0x0012
    4588:	12 00 
    458a:	91 41 32 00 	mov	50(r1),	6(r1)	;0x00032
    458e:	06 00 
    4590:	91 41 42 00 	mov	66(r1),	20(r1)	;0x00042, 0x0014
    4594:	14 00 
    4596:	91 41 3e 00 	mov	62(r1),	10(r1)	;0x0003e, 0x000a
    459a:	0a 00 
    459c:	91 41 4e 00 	mov	78(r1),	24(r1)	;0x0004e, 0x0018
    45a0:	18 00 
    45a2:	91 41 3c 00 	mov	60(r1),	12(r1)	;0x0003c, 0x000c
    45a6:	0c 00 
    45a8:	91 41 4c 00 	mov	76(r1),	26(r1)	;0x0004c, 0x001a
    45ac:	1a 00 
    45ae:	91 41 40 00 	mov	64(r1),	8(r1)	;0x00040
    45b2:	08 00 
    45b4:	91 41 50 00 	mov	80(r1),	22(r1)	;0x00050, 0x0016
    45b8:	16 00 
    45ba:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    45be:	1f 41 4a 00 	mov	74(r1),	r15	;0x0004a
    45c2:	b1 40 a5 db 	mov	#-9307,	36(r1)	;#0xdba5, 0x0024
    45c6:	24 00 
    45c8:	b1 40 b5 e9 	mov	#-5707,	46(r1)	;#0xe9b5, 0x002e
    45cc:	2e 00 
    45ce:	b1 40 cf fb 	mov	#-1073,	34(r1)	;#0xfbcf, 0x0022
    45d2:	22 00 
    45d4:	b1 40 c0 b5 	mov	#-19008,44(r1)	;#0xb5c0, 0x002c
    45d8:	2c 00 
    45da:	b1 40 91 44 	mov	#17553,	32(r1)	;#0x4491, 0x0020
    45de:	20 00 
    45e0:	b1 40 37 71 	mov	#28983,	42(r1)	;#0x7137, 0x002a
    45e4:	2a 00 
    45e6:	3a 40 98 2f 	mov	#12184,	r10	;#0x2f98
    45ea:	38 40 8a 42 	mov	#17034,	r8	;#0x428a
    45ee:	0e 41       	mov	r1,	r14	;
    45f0:	3e 50 52 00 	add	#82,	r14	;#0x0052
    45f4:	b1 40 7e 57 	mov	#22398,	28(r1)	;#0x577e, 0x001c
    45f8:	1c 00 
    45fa:	04 4a       	mov	r10,	r4	;
    45fc:	05 48       	mov	r8,	r5	;
    45fe:	17 3c       	jmp	$+48     	;abs 0x462e

00004600 <.L33>:
    4600:	17 41 1c 00 	mov	28(r1),	r7	;0x0001c
    4604:	24 47       	mov	@r7,	r4	;
    4606:	15 47 02 00 	mov	2(r7),	r5	;
    460a:	91 47 04 00 	mov	4(r7),	32(r1)	; 0x0020
    460e:	20 00 
    4610:	91 47 06 00 	mov	6(r7),	42(r1)	; 0x002a
    4614:	2a 00 
    4616:	91 47 08 00 	mov	8(r7),	34(r1)	; 0x0022
    461a:	22 00 
    461c:	91 47 0a 00 	mov	10(r7),	44(r1)	;0x0000a, 0x002c
    4620:	2c 00 
    4622:	91 47 0c 00 	mov	12(r7),	36(r1)	;0x0000c, 0x0024
    4626:	24 00 
    4628:	91 47 0e 00 	mov	14(r7),	46(r1)	;0x0000e, 0x002e
    462c:	2e 00 

0000462e <.L19>:
    462e:	0a 4f       	mov	r15,	r10	;
    4630:	0a 5a       	rla	r10		;
    4632:	0a 5a       	rla	r10		;
    4634:	0a 5a       	rla	r10		;
    4636:	0a 5a       	rla	r10		;
    4638:	0a 5a       	rla	r10		;
    463a:	0a 5a       	rla	r10		;
    463c:	0a 5a       	rla	r10		;
    463e:	0a 5a       	rla	r10		;
    4640:	0a 5a       	rla	r10		;
    4642:	0a 5a       	rla	r10		;
    4644:	0c 4d       	mov	r13,	r12	;
    4646:	12 c3       	clrc			
    4648:	0c 10       	rrc	r12		;
    464a:	12 c3       	clrc			
    464c:	0c 10       	rrc	r12		;
    464e:	12 c3       	clrc			
    4650:	0c 10       	rrc	r12		;
    4652:	12 c3       	clrc			
    4654:	0c 10       	rrc	r12		;
    4656:	12 c3       	clrc			
    4658:	0c 10       	rrc	r12		;
    465a:	12 c3       	clrc			
    465c:	0c 10       	rrc	r12		;
    465e:	07 4a       	mov	r10,	r7	;
    4660:	07 dc       	bis	r12,	r7	;
    4662:	06 4d       	mov	r13,	r6	;
    4664:	06 56       	rla	r6		;
    4666:	06 56       	rla	r6		;
    4668:	06 56       	rla	r6		;
    466a:	06 56       	rla	r6		;
    466c:	06 56       	rla	r6		;
    466e:	06 56       	rla	r6		;
    4670:	06 56       	rla	r6		;
    4672:	06 56       	rla	r6		;
    4674:	06 56       	rla	r6		;
    4676:	06 56       	rla	r6		;
    4678:	0c 4f       	mov	r15,	r12	;
    467a:	12 c3       	clrc			
    467c:	0c 10       	rrc	r12		;
    467e:	12 c3       	clrc			
    4680:	0c 10       	rrc	r12		;
    4682:	12 c3       	clrc			
    4684:	0c 10       	rrc	r12		;
    4686:	12 c3       	clrc			
    4688:	0c 10       	rrc	r12		;
    468a:	12 c3       	clrc			
    468c:	0c 10       	rrc	r12		;
    468e:	12 c3       	clrc			
    4690:	0c 10       	rrc	r12		;
    4692:	0c d6       	bis	r6,	r12	;
    4694:	08 4f       	mov	r15,	r8	;
    4696:	08 58       	rla	r8		;
    4698:	08 58       	rla	r8		;
    469a:	08 58       	rla	r8		;
    469c:	08 58       	rla	r8		;
    469e:	08 58       	rla	r8		;
    46a0:	0a 4d       	mov	r13,	r10	;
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
    46b6:	12 c3       	clrc			
    46b8:	0a 10       	rrc	r10		;
    46ba:	12 c3       	clrc			
    46bc:	0a 10       	rrc	r10		;
    46be:	12 c3       	clrc			
    46c0:	0a 10       	rrc	r10		;
    46c2:	12 c3       	clrc			
    46c4:	0a 10       	rrc	r10		;
    46c6:	12 c3       	clrc			
    46c8:	0a 10       	rrc	r10		;
    46ca:	12 c3       	clrc			
    46cc:	0a 10       	rrc	r10		;
    46ce:	0a d8       	bis	r8,	r10	;
    46d0:	08 4d       	mov	r13,	r8	;
    46d2:	08 58       	rla	r8		;
    46d4:	08 58       	rla	r8		;
    46d6:	08 58       	rla	r8		;
    46d8:	08 58       	rla	r8		;
    46da:	08 58       	rla	r8		;
    46dc:	06 4f       	mov	r15,	r6	;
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
    46f2:	12 c3       	clrc			
    46f4:	06 10       	rrc	r6		;
    46f6:	12 c3       	clrc			
    46f8:	06 10       	rrc	r6		;
    46fa:	12 c3       	clrc			
    46fc:	06 10       	rrc	r6		;
    46fe:	12 c3       	clrc			
    4700:	06 10       	rrc	r6		;
    4702:	12 c3       	clrc			
    4704:	06 10       	rrc	r6		;
    4706:	12 c3       	clrc			
    4708:	06 10       	rrc	r6		;
    470a:	06 d8       	bis	r8,	r6	;
    470c:	0a e7       	xor	r7,	r10	;
    470e:	06 ec       	xor	r12,	r6	;
    4710:	08 4d       	mov	r13,	r8	;
    4712:	12 c3       	clrc			
    4714:	08 10       	rrc	r8		;
    4716:	12 c3       	clrc			
    4718:	08 10       	rrc	r8		;
    471a:	12 c3       	clrc			
    471c:	08 10       	rrc	r8		;
    471e:	12 c3       	clrc			
    4720:	08 10       	rrc	r8		;
    4722:	12 c3       	clrc			
    4724:	08 10       	rrc	r8		;
    4726:	12 c3       	clrc			
    4728:	08 10       	rrc	r8		;
    472a:	12 c3       	clrc			
    472c:	08 10       	rrc	r8		;
    472e:	12 c3       	clrc			
    4730:	08 10       	rrc	r8		;
    4732:	12 c3       	clrc			
    4734:	08 10       	rrc	r8		;
    4736:	0c 4f       	mov	r15,	r12	;
    4738:	0c 5c       	rla	r12		;
    473a:	0c 5c       	rla	r12		;
    473c:	0c 5c       	rla	r12		;
    473e:	0c 5c       	rla	r12		;
    4740:	0c 5c       	rla	r12		;
    4742:	0c 5c       	rla	r12		;
    4744:	0c 5c       	rla	r12		;
    4746:	0c d8       	bis	r8,	r12	;
    4748:	07 4f       	mov	r15,	r7	;
    474a:	12 c3       	clrc			
    474c:	07 10       	rrc	r7		;
    474e:	12 c3       	clrc			
    4750:	07 10       	rrc	r7		;
    4752:	12 c3       	clrc			
    4754:	07 10       	rrc	r7		;
    4756:	12 c3       	clrc			
    4758:	07 10       	rrc	r7		;
    475a:	12 c3       	clrc			
    475c:	07 10       	rrc	r7		;
    475e:	12 c3       	clrc			
    4760:	07 10       	rrc	r7		;
    4762:	12 c3       	clrc			
    4764:	07 10       	rrc	r7		;
    4766:	12 c3       	clrc			
    4768:	07 10       	rrc	r7		;
    476a:	12 c3       	clrc			
    476c:	07 10       	rrc	r7		;
    476e:	08 4d       	mov	r13,	r8	;
    4770:	08 58       	rla	r8		;
    4772:	08 58       	rla	r8		;
    4774:	08 58       	rla	r8		;
    4776:	08 58       	rla	r8		;
    4778:	08 58       	rla	r8		;
    477a:	08 58       	rla	r8		;
    477c:	08 58       	rla	r8		;
    477e:	07 d8       	bis	r8,	r7	;
    4780:	0a e7       	xor	r7,	r10	;
    4782:	0c e6       	xor	r6,	r12	;
    4784:	1b 41 0c 00 	mov	12(r1),	r11	;0x0000c
    4788:	1b e1 0a 00 	xor	10(r1),	r11	;0x0000a
    478c:	16 41 1a 00 	mov	26(r1),	r6	;0x0001a
    4790:	16 e1 18 00 	xor	24(r1),	r6	;0x00018
    4794:	0b fd       	and	r13,	r11	;
    4796:	06 ff       	and	r15,	r6	;
    4798:	1b e1 0a 00 	xor	10(r1),	r11	;0x0000a
    479c:	16 e1 18 00 	xor	24(r1),	r6	;0x00018
    47a0:	0a 5b       	add	r11,	r10	;
    47a2:	0c 66       	addc	r6,	r12	;
    47a4:	2a 5e       	add	@r14,	r10	;
    47a6:	18 4e 02 00 	mov	2(r14),	r8	;
    47aa:	08 6c       	addc	r12,	r8	;
    47ac:	1a 51 08 00 	add	8(r1),	r10	;
    47b0:	18 61 16 00 	addc	22(r1),	r8	;0x00016
    47b4:	0a 54       	add	r4,	r10	;
    47b6:	08 65       	addc	r5,	r8	;
    47b8:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    47bc:	05 55       	rla	r5		;
    47be:	05 55       	rla	r5		;
    47c0:	05 55       	rla	r5		;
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
    47d8:	1c 41 06 00 	mov	6(r1),	r12	;
    47dc:	12 c3       	clrc			
    47de:	0c 10       	rrc	r12		;
    47e0:	12 c3       	clrc			
    47e2:	0c 10       	rrc	r12		;
    47e4:	05 dc       	bis	r12,	r5	;
    47e6:	17 41 06 00 	mov	6(r1),	r7	;
    47ea:	07 57       	rla	r7		;
    47ec:	07 57       	rla	r7		;
    47ee:	07 57       	rla	r7		;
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
    4806:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    480a:	12 c3       	clrc			
    480c:	0c 10       	rrc	r12		;
    480e:	12 c3       	clrc			
    4810:	0c 10       	rrc	r12		;
    4812:	06 47       	mov	r7,	r6	;
    4814:	06 dc       	bis	r12,	r6	;
    4816:	17 41 14 00 	mov	20(r1),	r7	;0x00014
    481a:	07 57       	rla	r7		;
    481c:	07 57       	rla	r7		;
    481e:	07 57       	rla	r7		;
    4820:	1c 41 06 00 	mov	6(r1),	r12	;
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
    4840:	12 c3       	clrc			
    4842:	0c 10       	rrc	r12		;
    4844:	12 c3       	clrc			
    4846:	0c 10       	rrc	r12		;
    4848:	12 c3       	clrc			
    484a:	0c 10       	rrc	r12		;
    484c:	12 c3       	clrc			
    484e:	0c 10       	rrc	r12		;
    4850:	12 c3       	clrc			
    4852:	0c 10       	rrc	r12		;
    4854:	12 c3       	clrc			
    4856:	0c 10       	rrc	r12		;
    4858:	0c d7       	bis	r7,	r12	;
    485a:	14 41 06 00 	mov	6(r1),	r4	;
    485e:	04 54       	rla	r4		;
    4860:	04 54       	rla	r4		;
    4862:	04 54       	rla	r4		;
    4864:	17 41 14 00 	mov	20(r1),	r7	;0x00014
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
    4884:	12 c3       	clrc			
    4886:	07 10       	rrc	r7		;
    4888:	12 c3       	clrc			
    488a:	07 10       	rrc	r7		;
    488c:	12 c3       	clrc			
    488e:	07 10       	rrc	r7		;
    4890:	12 c3       	clrc			
    4892:	07 10       	rrc	r7		;
    4894:	12 c3       	clrc			
    4896:	07 10       	rrc	r7		;
    4898:	12 c3       	clrc			
    489a:	07 10       	rrc	r7		;
    489c:	07 d4       	bis	r4,	r7	;
    489e:	0c e5       	xor	r5,	r12	;
    48a0:	07 e6       	xor	r6,	r7	;
    48a2:	15 41 06 00 	mov	6(r1),	r5	;
    48a6:	12 c3       	clrc			
    48a8:	05 10       	rrc	r5		;
    48aa:	12 c3       	clrc			
    48ac:	05 10       	rrc	r5		;
    48ae:	12 c3       	clrc			
    48b0:	05 10       	rrc	r5		;
    48b2:	12 c3       	clrc			
    48b4:	05 10       	rrc	r5		;
    48b6:	12 c3       	clrc			
    48b8:	05 10       	rrc	r5		;
    48ba:	12 c3       	clrc			
    48bc:	05 10       	rrc	r5		;
    48be:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    48c2:	06 56       	rla	r6		;
    48c4:	06 56       	rla	r6		;
    48c6:	06 56       	rla	r6		;
    48c8:	06 56       	rla	r6		;
    48ca:	06 56       	rla	r6		;
    48cc:	06 56       	rla	r6		;
    48ce:	06 56       	rla	r6		;
    48d0:	06 56       	rla	r6		;
    48d2:	06 56       	rla	r6		;
    48d4:	06 56       	rla	r6		;
    48d6:	06 d5       	bis	r5,	r6	;
    48d8:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    48dc:	12 c3       	clrc			
    48de:	05 10       	rrc	r5		;
    48e0:	12 c3       	clrc			
    48e2:	05 10       	rrc	r5		;
    48e4:	12 c3       	clrc			
    48e6:	05 10       	rrc	r5		;
    48e8:	12 c3       	clrc			
    48ea:	05 10       	rrc	r5		;
    48ec:	12 c3       	clrc			
    48ee:	05 10       	rrc	r5		;
    48f0:	12 c3       	clrc			
    48f2:	05 10       	rrc	r5		;
    48f4:	14 41 06 00 	mov	6(r1),	r4	;
    48f8:	04 54       	rla	r4		;
    48fa:	04 54       	rla	r4		;
    48fc:	04 54       	rla	r4		;
    48fe:	04 54       	rla	r4		;
    4900:	04 54       	rla	r4		;
    4902:	04 54       	rla	r4		;
    4904:	04 54       	rla	r4		;
    4906:	04 54       	rla	r4		;
    4908:	04 54       	rla	r4		;
    490a:	04 54       	rla	r4		;
    490c:	05 d4       	bis	r4,	r5	;
    490e:	0c e5       	xor	r5,	r12	;
    4910:	81 4c 08 00 	mov	r12,	8(r1)	;
    4914:	07 e6       	xor	r6,	r7	;
    4916:	16 41 04 00 	mov	4(r1),	r6	;
    491a:	16 d1 02 00 	bis	2(r1),	r6	;
    491e:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    4922:	15 d1 10 00 	bis	16(r1),	r5	;0x00010
    4926:	16 f1 06 00 	and	6(r1),	r6	;
    492a:	15 f1 14 00 	and	20(r1),	r5	;0x00014
    492e:	1b 41 04 00 	mov	4(r1),	r11	;
    4932:	1b f1 02 00 	and	2(r1),	r11	;
    4936:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    493a:	1c f1 10 00 	and	16(r1),	r12	;0x00010
    493e:	06 db       	bis	r11,	r6	;
    4940:	05 dc       	bis	r12,	r5	;
    4942:	16 51 08 00 	add	8(r1),	r6	;
    4946:	05 67       	addc	r7,	r5	;
    4948:	27 41       	mov	@r1,	r7	;
    494a:	07 5a       	add	r10,	r7	;
    494c:	81 47 08 00 	mov	r7,	8(r1)	;
    4950:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    4954:	0c 68       	addc	r8,	r12	;
    4956:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    495a:	0a 56       	add	r6,	r10	;
    495c:	81 4a 00 00 	mov	r10,	0(r1)	;
    4960:	08 65       	addc	r5,	r8	;
    4962:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    4966:	17 41 0c 00 	mov	12(r1),	r7	;0x0000c
    496a:	07 ed       	xor	r13,	r7	;
    496c:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    4970:	0a ef       	xor	r15,	r10	;
    4972:	17 f1 08 00 	and	8(r1),	r7	;
    4976:	0a fc       	and	r12,	r10	;
    4978:	17 e1 0c 00 	xor	12(r1),	r7	;0x0000c
    497c:	1a e1 1a 00 	xor	26(r1),	r10	;0x0001a
    4980:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4984:	1c 5e 04 00 	add	4(r14),	r12	;
    4988:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    498c:	18 6e 06 00 	addc	6(r14),	r8	;
    4990:	07 5c       	add	r12,	r7	;
    4992:	0a 68       	addc	r8,	r10	;
    4994:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    4998:	08 58       	rla	r8		;
    499a:	08 58       	rla	r8		;
    499c:	08 58       	rla	r8		;
    499e:	08 58       	rla	r8		;
    49a0:	08 58       	rla	r8		;
    49a2:	08 58       	rla	r8		;
    49a4:	08 58       	rla	r8		;
    49a6:	08 58       	rla	r8		;
    49a8:	08 58       	rla	r8		;
    49aa:	08 58       	rla	r8		;
    49ac:	1c 41 08 00 	mov	8(r1),	r12	;
    49b0:	12 c3       	clrc			
    49b2:	0c 10       	rrc	r12		;
    49b4:	12 c3       	clrc			
    49b6:	0c 10       	rrc	r12		;
    49b8:	12 c3       	clrc			
    49ba:	0c 10       	rrc	r12		;
    49bc:	12 c3       	clrc			
    49be:	0c 10       	rrc	r12		;
    49c0:	12 c3       	clrc			
    49c2:	0c 10       	rrc	r12		;
    49c4:	12 c3       	clrc			
    49c6:	0c 10       	rrc	r12		;
    49c8:	04 48       	mov	r8,	r4	;
    49ca:	04 dc       	bis	r12,	r4	;
    49cc:	16 41 08 00 	mov	8(r1),	r6	;
    49d0:	06 56       	rla	r6		;
    49d2:	06 56       	rla	r6		;
    49d4:	06 56       	rla	r6		;
    49d6:	06 56       	rla	r6		;
    49d8:	06 56       	rla	r6		;
    49da:	06 56       	rla	r6		;
    49dc:	06 56       	rla	r6		;
    49de:	06 56       	rla	r6		;
    49e0:	06 56       	rla	r6		;
    49e2:	06 56       	rla	r6		;
    49e4:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    49e8:	12 c3       	clrc			
    49ea:	0c 10       	rrc	r12		;
    49ec:	12 c3       	clrc			
    49ee:	0c 10       	rrc	r12		;
    49f0:	12 c3       	clrc			
    49f2:	0c 10       	rrc	r12		;
    49f4:	12 c3       	clrc			
    49f6:	0c 10       	rrc	r12		;
    49f8:	12 c3       	clrc			
    49fa:	0c 10       	rrc	r12		;
    49fc:	12 c3       	clrc			
    49fe:	0c 10       	rrc	r12		;
    4a00:	05 46       	mov	r6,	r5	;
    4a02:	05 dc       	bis	r12,	r5	;
    4a04:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    4a08:	08 58       	rla	r8		;
    4a0a:	08 58       	rla	r8		;
    4a0c:	08 58       	rla	r8		;
    4a0e:	08 58       	rla	r8		;
    4a10:	08 58       	rla	r8		;
    4a12:	1c 41 08 00 	mov	8(r1),	r12	;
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
    4a2a:	12 c3       	clrc			
    4a2c:	0c 10       	rrc	r12		;
    4a2e:	12 c3       	clrc			
    4a30:	0c 10       	rrc	r12		;
    4a32:	12 c3       	clrc			
    4a34:	0c 10       	rrc	r12		;
    4a36:	12 c3       	clrc			
    4a38:	0c 10       	rrc	r12		;
    4a3a:	12 c3       	clrc			
    4a3c:	0c 10       	rrc	r12		;
    4a3e:	12 c3       	clrc			
    4a40:	0c 10       	rrc	r12		;
    4a42:	0c d8       	bis	r8,	r12	;
    4a44:	18 41 08 00 	mov	8(r1),	r8	;
    4a48:	08 58       	rla	r8		;
    4a4a:	08 58       	rla	r8		;
    4a4c:	08 58       	rla	r8		;
    4a4e:	08 58       	rla	r8		;
    4a50:	08 58       	rla	r8		;
    4a52:	16 41 16 00 	mov	22(r1),	r6	;0x00016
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
    4a6a:	12 c3       	clrc			
    4a6c:	06 10       	rrc	r6		;
    4a6e:	12 c3       	clrc			
    4a70:	06 10       	rrc	r6		;
    4a72:	12 c3       	clrc			
    4a74:	06 10       	rrc	r6		;
    4a76:	12 c3       	clrc			
    4a78:	06 10       	rrc	r6		;
    4a7a:	12 c3       	clrc			
    4a7c:	06 10       	rrc	r6		;
    4a7e:	12 c3       	clrc			
    4a80:	06 10       	rrc	r6		;
    4a82:	06 d8       	bis	r8,	r6	;
    4a84:	08 44       	mov	r4,	r8	;
    4a86:	08 ec       	xor	r12,	r8	;
    4a88:	06 e5       	xor	r5,	r6	;
    4a8a:	15 41 08 00 	mov	8(r1),	r5	;
    4a8e:	12 c3       	clrc			
    4a90:	05 10       	rrc	r5		;
    4a92:	12 c3       	clrc			
    4a94:	05 10       	rrc	r5		;
    4a96:	12 c3       	clrc			
    4a98:	05 10       	rrc	r5		;
    4a9a:	12 c3       	clrc			
    4a9c:	05 10       	rrc	r5		;
    4a9e:	12 c3       	clrc			
    4aa0:	05 10       	rrc	r5		;
    4aa2:	12 c3       	clrc			
    4aa4:	05 10       	rrc	r5		;
    4aa6:	12 c3       	clrc			
    4aa8:	05 10       	rrc	r5		;
    4aaa:	12 c3       	clrc			
    4aac:	05 10       	rrc	r5		;
    4aae:	12 c3       	clrc			
    4ab0:	05 10       	rrc	r5		;
    4ab2:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4ab6:	0c 5c       	rla	r12		;
    4ab8:	0c 5c       	rla	r12		;
    4aba:	0c 5c       	rla	r12		;
    4abc:	0c 5c       	rla	r12		;
    4abe:	0c 5c       	rla	r12		;
    4ac0:	0c 5c       	rla	r12		;
    4ac2:	0c 5c       	rla	r12		;
    4ac4:	05 dc       	bis	r12,	r5	;
    4ac6:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4aca:	12 c3       	clrc			
    4acc:	0c 10       	rrc	r12		;
    4ace:	12 c3       	clrc			
    4ad0:	0c 10       	rrc	r12		;
    4ad2:	12 c3       	clrc			
    4ad4:	0c 10       	rrc	r12		;
    4ad6:	12 c3       	clrc			
    4ad8:	0c 10       	rrc	r12		;
    4ada:	12 c3       	clrc			
    4adc:	0c 10       	rrc	r12		;
    4ade:	12 c3       	clrc			
    4ae0:	0c 10       	rrc	r12		;
    4ae2:	12 c3       	clrc			
    4ae4:	0c 10       	rrc	r12		;
    4ae6:	12 c3       	clrc			
    4ae8:	0c 10       	rrc	r12		;
    4aea:	12 c3       	clrc			
    4aec:	0c 10       	rrc	r12		;
    4aee:	14 41 08 00 	mov	8(r1),	r4	;
    4af2:	04 54       	rla	r4		;
    4af4:	04 54       	rla	r4		;
    4af6:	04 54       	rla	r4		;
    4af8:	04 54       	rla	r4		;
    4afa:	04 54       	rla	r4		;
    4afc:	04 54       	rla	r4		;
    4afe:	04 54       	rla	r4		;
    4b00:	0c d4       	bis	r4,	r12	;
    4b02:	0c e8       	xor	r8,	r12	;
    4b04:	06 e5       	xor	r5,	r6	;
    4b06:	0c 57       	add	r7,	r12	;
    4b08:	0a 66       	addc	r6,	r10	;
    4b0a:	1c 51 20 00 	add	32(r1),	r12	;0x00020
    4b0e:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    4b12:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    4b16:	05 55       	rla	r5		;
    4b18:	05 55       	rla	r5		;
    4b1a:	05 55       	rla	r5		;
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
    4b32:	28 41       	mov	@r1,	r8	;
    4b34:	12 c3       	clrc			
    4b36:	08 10       	rrc	r8		;
    4b38:	12 c3       	clrc			
    4b3a:	08 10       	rrc	r8		;
    4b3c:	05 d8       	bis	r8,	r5	;
    4b3e:	27 41       	mov	@r1,	r7	;
    4b40:	07 57       	rla	r7		;
    4b42:	07 57       	rla	r7		;
    4b44:	07 57       	rla	r7		;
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
    4b5c:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    4b60:	12 c3       	clrc			
    4b62:	08 10       	rrc	r8		;
    4b64:	12 c3       	clrc			
    4b66:	08 10       	rrc	r8		;
    4b68:	06 47       	mov	r7,	r6	;
    4b6a:	06 d8       	bis	r8,	r6	;
    4b6c:	17 41 0e 00 	mov	14(r1),	r7	;0x0000e
    4b70:	07 57       	rla	r7		;
    4b72:	07 57       	rla	r7		;
    4b74:	07 57       	rla	r7		;
    4b76:	28 41       	mov	@r1,	r8	;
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
    4b94:	12 c3       	clrc			
    4b96:	08 10       	rrc	r8		;
    4b98:	12 c3       	clrc			
    4b9a:	08 10       	rrc	r8		;
    4b9c:	12 c3       	clrc			
    4b9e:	08 10       	rrc	r8		;
    4ba0:	12 c3       	clrc			
    4ba2:	08 10       	rrc	r8		;
    4ba4:	12 c3       	clrc			
    4ba6:	08 10       	rrc	r8		;
    4ba8:	12 c3       	clrc			
    4baa:	08 10       	rrc	r8		;
    4bac:	08 d7       	bis	r7,	r8	;
    4bae:	24 41       	mov	@r1,	r4	;
    4bb0:	04 54       	rla	r4		;
    4bb2:	04 54       	rla	r4		;
    4bb4:	04 54       	rla	r4		;
    4bb6:	17 41 0e 00 	mov	14(r1),	r7	;0x0000e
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
    4bd6:	12 c3       	clrc			
    4bd8:	07 10       	rrc	r7		;
    4bda:	12 c3       	clrc			
    4bdc:	07 10       	rrc	r7		;
    4bde:	12 c3       	clrc			
    4be0:	07 10       	rrc	r7		;
    4be2:	12 c3       	clrc			
    4be4:	07 10       	rrc	r7		;
    4be6:	12 c3       	clrc			
    4be8:	07 10       	rrc	r7		;
    4bea:	12 c3       	clrc			
    4bec:	07 10       	rrc	r7		;
    4bee:	07 d4       	bis	r4,	r7	;
    4bf0:	08 e5       	xor	r5,	r8	;
    4bf2:	07 e6       	xor	r6,	r7	;
    4bf4:	25 41       	mov	@r1,	r5	;
    4bf6:	12 c3       	clrc			
    4bf8:	05 10       	rrc	r5		;
    4bfa:	12 c3       	clrc			
    4bfc:	05 10       	rrc	r5		;
    4bfe:	12 c3       	clrc			
    4c00:	05 10       	rrc	r5		;
    4c02:	12 c3       	clrc			
    4c04:	05 10       	rrc	r5		;
    4c06:	12 c3       	clrc			
    4c08:	05 10       	rrc	r5		;
    4c0a:	12 c3       	clrc			
    4c0c:	05 10       	rrc	r5		;
    4c0e:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4c12:	06 56       	rla	r6		;
    4c14:	06 56       	rla	r6		;
    4c16:	06 56       	rla	r6		;
    4c18:	06 56       	rla	r6		;
    4c1a:	06 56       	rla	r6		;
    4c1c:	06 56       	rla	r6		;
    4c1e:	06 56       	rla	r6		;
    4c20:	06 56       	rla	r6		;
    4c22:	06 56       	rla	r6		;
    4c24:	06 56       	rla	r6		;
    4c26:	05 d6       	bis	r6,	r5	;
    4c28:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4c2c:	12 c3       	clrc			
    4c2e:	06 10       	rrc	r6		;
    4c30:	12 c3       	clrc			
    4c32:	06 10       	rrc	r6		;
    4c34:	12 c3       	clrc			
    4c36:	06 10       	rrc	r6		;
    4c38:	12 c3       	clrc			
    4c3a:	06 10       	rrc	r6		;
    4c3c:	12 c3       	clrc			
    4c3e:	06 10       	rrc	r6		;
    4c40:	12 c3       	clrc			
    4c42:	06 10       	rrc	r6		;
    4c44:	24 41       	mov	@r1,	r4	;
    4c46:	04 54       	rla	r4		;
    4c48:	04 54       	rla	r4		;
    4c4a:	04 54       	rla	r4		;
    4c4c:	04 54       	rla	r4		;
    4c4e:	04 54       	rla	r4		;
    4c50:	04 54       	rla	r4		;
    4c52:	04 54       	rla	r4		;
    4c54:	04 54       	rla	r4		;
    4c56:	04 54       	rla	r4		;
    4c58:	04 54       	rla	r4		;
    4c5a:	06 d4       	bis	r4,	r6	;
    4c5c:	08 e6       	xor	r6,	r8	;
    4c5e:	07 e5       	xor	r5,	r7	;
    4c60:	16 41 06 00 	mov	6(r1),	r6	;
    4c64:	16 d1 04 00 	bis	4(r1),	r6	;
    4c68:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    4c6c:	15 d1 12 00 	bis	18(r1),	r5	;0x00012
    4c70:	04 45       	mov	r5,	r4	;
    4c72:	26 f1       	and	@r1,	r6	;
    4c74:	14 f1 0e 00 	and	14(r1),	r4	;0x0000e
    4c78:	1b 41 06 00 	mov	6(r1),	r11	;
    4c7c:	1b f1 04 00 	and	4(r1),	r11	;
    4c80:	15 41 14 00 	mov	20(r1),	r5	;0x00014
    4c84:	15 f1 12 00 	and	18(r1),	r5	;0x00012
    4c88:	06 db       	bis	r11,	r6	;
    4c8a:	05 d4       	bis	r4,	r5	;
    4c8c:	06 58       	add	r8,	r6	;
    4c8e:	05 67       	addc	r7,	r5	;
    4c90:	17 41 02 00 	mov	2(r1),	r7	;
    4c94:	07 5c       	add	r12,	r7	;
    4c96:	81 47 0a 00 	mov	r7,	10(r1)	; 0x000a
    4c9a:	18 41 10 00 	mov	16(r1),	r8	;0x00010
    4c9e:	08 6a       	addc	r10,	r8	;
    4ca0:	81 48 18 00 	mov	r8,	24(r1)	; 0x0018
    4ca4:	0c 56       	add	r6,	r12	;
    4ca6:	81 4c 02 00 	mov	r12,	2(r1)	;
    4caa:	0a 65       	addc	r5,	r10	;
    4cac:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    4cb0:	17 41 08 00 	mov	8(r1),	r7	;
    4cb4:	07 ed       	xor	r13,	r7	;
    4cb6:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    4cba:	0a ef       	xor	r15,	r10	;
    4cbc:	17 f1 0a 00 	and	10(r1),	r7	;0x0000a
    4cc0:	0a f8       	and	r8,	r10	;
    4cc2:	07 ed       	xor	r13,	r7	;
    4cc4:	0a ef       	xor	r15,	r10	;
    4cc6:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4cca:	1c 5e 08 00 	add	8(r14),	r12	;
    4cce:	18 41 1a 00 	mov	26(r1),	r8	;0x0001a
    4cd2:	18 6e 0a 00 	addc	10(r14),r8	;0x0000a
    4cd6:	07 5c       	add	r12,	r7	;
    4cd8:	0a 68       	addc	r8,	r10	;
    4cda:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4cde:	08 58       	rla	r8		;
    4ce0:	08 58       	rla	r8		;
    4ce2:	08 58       	rla	r8		;
    4ce4:	08 58       	rla	r8		;
    4ce6:	08 58       	rla	r8		;
    4ce8:	08 58       	rla	r8		;
    4cea:	08 58       	rla	r8		;
    4cec:	08 58       	rla	r8		;
    4cee:	08 58       	rla	r8		;
    4cf0:	08 58       	rla	r8		;
    4cf2:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4cf6:	12 c3       	clrc			
    4cf8:	0c 10       	rrc	r12		;
    4cfa:	12 c3       	clrc			
    4cfc:	0c 10       	rrc	r12		;
    4cfe:	12 c3       	clrc			
    4d00:	0c 10       	rrc	r12		;
    4d02:	12 c3       	clrc			
    4d04:	0c 10       	rrc	r12		;
    4d06:	12 c3       	clrc			
    4d08:	0c 10       	rrc	r12		;
    4d0a:	12 c3       	clrc			
    4d0c:	0c 10       	rrc	r12		;
    4d0e:	04 48       	mov	r8,	r4	;
    4d10:	04 dc       	bis	r12,	r4	;
    4d12:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    4d16:	06 56       	rla	r6		;
    4d18:	06 56       	rla	r6		;
    4d1a:	06 56       	rla	r6		;
    4d1c:	06 56       	rla	r6		;
    4d1e:	06 56       	rla	r6		;
    4d20:	06 56       	rla	r6		;
    4d22:	06 56       	rla	r6		;
    4d24:	06 56       	rla	r6		;
    4d26:	06 56       	rla	r6		;
    4d28:	06 56       	rla	r6		;
    4d2a:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4d2e:	12 c3       	clrc			
    4d30:	0c 10       	rrc	r12		;
    4d32:	12 c3       	clrc			
    4d34:	0c 10       	rrc	r12		;
    4d36:	12 c3       	clrc			
    4d38:	0c 10       	rrc	r12		;
    4d3a:	12 c3       	clrc			
    4d3c:	0c 10       	rrc	r12		;
    4d3e:	12 c3       	clrc			
    4d40:	0c 10       	rrc	r12		;
    4d42:	12 c3       	clrc			
    4d44:	0c 10       	rrc	r12		;
    4d46:	05 46       	mov	r6,	r5	;
    4d48:	05 dc       	bis	r12,	r5	;
    4d4a:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    4d4e:	08 58       	rla	r8		;
    4d50:	08 58       	rla	r8		;
    4d52:	08 58       	rla	r8		;
    4d54:	08 58       	rla	r8		;
    4d56:	08 58       	rla	r8		;
    4d58:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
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
    4d70:	12 c3       	clrc			
    4d72:	0c 10       	rrc	r12		;
    4d74:	12 c3       	clrc			
    4d76:	0c 10       	rrc	r12		;
    4d78:	12 c3       	clrc			
    4d7a:	0c 10       	rrc	r12		;
    4d7c:	12 c3       	clrc			
    4d7e:	0c 10       	rrc	r12		;
    4d80:	12 c3       	clrc			
    4d82:	0c 10       	rrc	r12		;
    4d84:	12 c3       	clrc			
    4d86:	0c 10       	rrc	r12		;
    4d88:	0c d8       	bis	r8,	r12	;
    4d8a:	18 41 0a 00 	mov	10(r1),	r8	;0x0000a
    4d8e:	08 58       	rla	r8		;
    4d90:	08 58       	rla	r8		;
    4d92:	08 58       	rla	r8		;
    4d94:	08 58       	rla	r8		;
    4d96:	08 58       	rla	r8		;
    4d98:	16 41 18 00 	mov	24(r1),	r6	;0x00018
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
    4db0:	12 c3       	clrc			
    4db2:	06 10       	rrc	r6		;
    4db4:	12 c3       	clrc			
    4db6:	06 10       	rrc	r6		;
    4db8:	12 c3       	clrc			
    4dba:	06 10       	rrc	r6		;
    4dbc:	12 c3       	clrc			
    4dbe:	06 10       	rrc	r6		;
    4dc0:	12 c3       	clrc			
    4dc2:	06 10       	rrc	r6		;
    4dc4:	12 c3       	clrc			
    4dc6:	06 10       	rrc	r6		;
    4dc8:	06 d8       	bis	r8,	r6	;
    4dca:	08 44       	mov	r4,	r8	;
    4dcc:	08 ec       	xor	r12,	r8	;
    4dce:	06 e5       	xor	r5,	r6	;
    4dd0:	15 41 0a 00 	mov	10(r1),	r5	;0x0000a
    4dd4:	12 c3       	clrc			
    4dd6:	05 10       	rrc	r5		;
    4dd8:	12 c3       	clrc			
    4dda:	05 10       	rrc	r5		;
    4ddc:	12 c3       	clrc			
    4dde:	05 10       	rrc	r5		;
    4de0:	12 c3       	clrc			
    4de2:	05 10       	rrc	r5		;
    4de4:	12 c3       	clrc			
    4de6:	05 10       	rrc	r5		;
    4de8:	12 c3       	clrc			
    4dea:	05 10       	rrc	r5		;
    4dec:	12 c3       	clrc			
    4dee:	05 10       	rrc	r5		;
    4df0:	12 c3       	clrc			
    4df2:	05 10       	rrc	r5		;
    4df4:	12 c3       	clrc			
    4df6:	05 10       	rrc	r5		;
    4df8:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4dfc:	0c 5c       	rla	r12		;
    4dfe:	0c 5c       	rla	r12		;
    4e00:	0c 5c       	rla	r12		;
    4e02:	0c 5c       	rla	r12		;
    4e04:	0c 5c       	rla	r12		;
    4e06:	0c 5c       	rla	r12		;
    4e08:	0c 5c       	rla	r12		;
    4e0a:	05 dc       	bis	r12,	r5	;
    4e0c:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4e10:	12 c3       	clrc			
    4e12:	0c 10       	rrc	r12		;
    4e14:	12 c3       	clrc			
    4e16:	0c 10       	rrc	r12		;
    4e18:	12 c3       	clrc			
    4e1a:	0c 10       	rrc	r12		;
    4e1c:	12 c3       	clrc			
    4e1e:	0c 10       	rrc	r12		;
    4e20:	12 c3       	clrc			
    4e22:	0c 10       	rrc	r12		;
    4e24:	12 c3       	clrc			
    4e26:	0c 10       	rrc	r12		;
    4e28:	12 c3       	clrc			
    4e2a:	0c 10       	rrc	r12		;
    4e2c:	12 c3       	clrc			
    4e2e:	0c 10       	rrc	r12		;
    4e30:	12 c3       	clrc			
    4e32:	0c 10       	rrc	r12		;
    4e34:	14 41 0a 00 	mov	10(r1),	r4	;0x0000a
    4e38:	04 54       	rla	r4		;
    4e3a:	04 54       	rla	r4		;
    4e3c:	04 54       	rla	r4		;
    4e3e:	04 54       	rla	r4		;
    4e40:	04 54       	rla	r4		;
    4e42:	04 54       	rla	r4		;
    4e44:	04 54       	rla	r4		;
    4e46:	0c d4       	bis	r4,	r12	;
    4e48:	0c e8       	xor	r8,	r12	;
    4e4a:	06 e5       	xor	r5,	r6	;
    4e4c:	0c 57       	add	r7,	r12	;
    4e4e:	0a 66       	addc	r6,	r10	;
    4e50:	1c 51 22 00 	add	34(r1),	r12	;0x00022
    4e54:	1a 61 2c 00 	addc	44(r1),	r10	;0x0002c
    4e58:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4e5c:	05 55       	rla	r5		;
    4e5e:	05 55       	rla	r5		;
    4e60:	05 55       	rla	r5		;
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
    4e78:	18 41 02 00 	mov	2(r1),	r8	;
    4e7c:	12 c3       	clrc			
    4e7e:	08 10       	rrc	r8		;
    4e80:	12 c3       	clrc			
    4e82:	08 10       	rrc	r8		;
    4e84:	05 d8       	bis	r8,	r5	;
    4e86:	17 41 02 00 	mov	2(r1),	r7	;
    4e8a:	07 57       	rla	r7		;
    4e8c:	07 57       	rla	r7		;
    4e8e:	07 57       	rla	r7		;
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
    4ea6:	18 41 10 00 	mov	16(r1),	r8	;0x00010
    4eaa:	12 c3       	clrc			
    4eac:	08 10       	rrc	r8		;
    4eae:	12 c3       	clrc			
    4eb0:	08 10       	rrc	r8		;
    4eb2:	06 47       	mov	r7,	r6	;
    4eb4:	06 d8       	bis	r8,	r6	;
    4eb6:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    4eba:	07 57       	rla	r7		;
    4ebc:	07 57       	rla	r7		;
    4ebe:	07 57       	rla	r7		;
    4ec0:	18 41 02 00 	mov	2(r1),	r8	;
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
    4ee0:	12 c3       	clrc			
    4ee2:	08 10       	rrc	r8		;
    4ee4:	12 c3       	clrc			
    4ee6:	08 10       	rrc	r8		;
    4ee8:	12 c3       	clrc			
    4eea:	08 10       	rrc	r8		;
    4eec:	12 c3       	clrc			
    4eee:	08 10       	rrc	r8		;
    4ef0:	12 c3       	clrc			
    4ef2:	08 10       	rrc	r8		;
    4ef4:	12 c3       	clrc			
    4ef6:	08 10       	rrc	r8		;
    4ef8:	08 d7       	bis	r7,	r8	;
    4efa:	14 41 02 00 	mov	2(r1),	r4	;
    4efe:	04 54       	rla	r4		;
    4f00:	04 54       	rla	r4		;
    4f02:	04 54       	rla	r4		;
    4f04:	17 41 10 00 	mov	16(r1),	r7	;0x00010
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
    4f24:	12 c3       	clrc			
    4f26:	07 10       	rrc	r7		;
    4f28:	12 c3       	clrc			
    4f2a:	07 10       	rrc	r7		;
    4f2c:	12 c3       	clrc			
    4f2e:	07 10       	rrc	r7		;
    4f30:	12 c3       	clrc			
    4f32:	07 10       	rrc	r7		;
    4f34:	12 c3       	clrc			
    4f36:	07 10       	rrc	r7		;
    4f38:	12 c3       	clrc			
    4f3a:	07 10       	rrc	r7		;
    4f3c:	07 d4       	bis	r4,	r7	;
    4f3e:	08 e5       	xor	r5,	r8	;
    4f40:	07 e6       	xor	r6,	r7	;
    4f42:	15 41 02 00 	mov	2(r1),	r5	;
    4f46:	12 c3       	clrc			
    4f48:	05 10       	rrc	r5		;
    4f4a:	12 c3       	clrc			
    4f4c:	05 10       	rrc	r5		;
    4f4e:	12 c3       	clrc			
    4f50:	05 10       	rrc	r5		;
    4f52:	12 c3       	clrc			
    4f54:	05 10       	rrc	r5		;
    4f56:	12 c3       	clrc			
    4f58:	05 10       	rrc	r5		;
    4f5a:	12 c3       	clrc			
    4f5c:	05 10       	rrc	r5		;
    4f5e:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    4f62:	06 56       	rla	r6		;
    4f64:	06 56       	rla	r6		;
    4f66:	06 56       	rla	r6		;
    4f68:	06 56       	rla	r6		;
    4f6a:	06 56       	rla	r6		;
    4f6c:	06 56       	rla	r6		;
    4f6e:	06 56       	rla	r6		;
    4f70:	06 56       	rla	r6		;
    4f72:	06 56       	rla	r6		;
    4f74:	06 56       	rla	r6		;
    4f76:	06 d5       	bis	r5,	r6	;
    4f78:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4f7c:	12 c3       	clrc			
    4f7e:	05 10       	rrc	r5		;
    4f80:	12 c3       	clrc			
    4f82:	05 10       	rrc	r5		;
    4f84:	12 c3       	clrc			
    4f86:	05 10       	rrc	r5		;
    4f88:	12 c3       	clrc			
    4f8a:	05 10       	rrc	r5		;
    4f8c:	12 c3       	clrc			
    4f8e:	05 10       	rrc	r5		;
    4f90:	12 c3       	clrc			
    4f92:	05 10       	rrc	r5		;
    4f94:	14 41 02 00 	mov	2(r1),	r4	;
    4f98:	04 54       	rla	r4		;
    4f9a:	04 54       	rla	r4		;
    4f9c:	04 54       	rla	r4		;
    4f9e:	04 54       	rla	r4		;
    4fa0:	04 54       	rla	r4		;
    4fa2:	04 54       	rla	r4		;
    4fa4:	04 54       	rla	r4		;
    4fa6:	04 54       	rla	r4		;
    4fa8:	04 54       	rla	r4		;
    4faa:	04 54       	rla	r4		;
    4fac:	05 d4       	bis	r4,	r5	;
    4fae:	08 e5       	xor	r5,	r8	;
    4fb0:	07 e6       	xor	r6,	r7	;
    4fb2:	25 41       	mov	@r1,	r5	;
    4fb4:	15 d1 06 00 	bis	6(r1),	r5	;
    4fb8:	04 45       	mov	r5,	r4	;
    4fba:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4fbe:	16 d1 14 00 	bis	20(r1),	r6	;0x00014
    4fc2:	14 f1 02 00 	and	2(r1),	r4	;
    4fc6:	16 f1 10 00 	and	16(r1),	r6	;0x00010
    4fca:	25 41       	mov	@r1,	r5	;
    4fcc:	15 f1 06 00 	and	6(r1),	r5	;
    4fd0:	1b 41 0e 00 	mov	14(r1),	r11	;0x0000e
    4fd4:	1b f1 14 00 	and	20(r1),	r11	;0x00014
    4fd8:	05 d4       	bis	r4,	r5	;
    4fda:	06 db       	bis	r11,	r6	;
    4fdc:	08 55       	add	r5,	r8	;
    4fde:	06 67       	addc	r7,	r6	;
    4fe0:	17 41 04 00 	mov	4(r1),	r7	;
    4fe4:	07 5c       	add	r12,	r7	;
    4fe6:	81 47 0c 00 	mov	r7,	12(r1)	; 0x000c
    4fea:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    4fee:	05 6a       	addc	r10,	r5	;
    4ff0:	81 45 1a 00 	mov	r5,	26(r1)	; 0x001a
    4ff4:	0c 58       	add	r8,	r12	;
    4ff6:	81 4c 04 00 	mov	r12,	4(r1)	;
    4ffa:	0a 66       	addc	r6,	r10	;
    4ffc:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    5000:	b1 50 10 00 	add	#16,	28(r1)	;#0x0010, 0x001c
    5004:	1c 00 
    5006:	3e 50 10 00 	add	#16,	r14	;#0x0010
    500a:	1c 41 08 00 	mov	8(r1),	r12	;
    500e:	1c e1 0a 00 	xor	10(r1),	r12	;0x0000a
    5012:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    5016:	1a e1 18 00 	xor	24(r1),	r10	;0x00018
    501a:	0c f7       	and	r7,	r12	;
    501c:	0a f5       	and	r5,	r10	;
    501e:	1c e1 08 00 	xor	8(r1),	r12	;
    5022:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
    5026:	1d 5e fc ff 	add	-4(r14),r13	;
    502a:	1f 6e fe ff 	addc	-2(r14),r15	;
    502e:	0d 5c       	add	r12,	r13	;
    5030:	0f 6a       	addc	r10,	r15	;
    5032:	08 45       	mov	r5,	r8	;
    5034:	08 58       	rla	r8		;
    5036:	08 58       	rla	r8		;
    5038:	08 58       	rla	r8		;
    503a:	08 58       	rla	r8		;
    503c:	08 58       	rla	r8		;
    503e:	08 58       	rla	r8		;
    5040:	08 58       	rla	r8		;
    5042:	08 58       	rla	r8		;
    5044:	08 58       	rla	r8		;
    5046:	08 58       	rla	r8		;
    5048:	0c 47       	mov	r7,	r12	;
    504a:	12 c3       	clrc			
    504c:	0c 10       	rrc	r12		;
    504e:	12 c3       	clrc			
    5050:	0c 10       	rrc	r12		;
    5052:	12 c3       	clrc			
    5054:	0c 10       	rrc	r12		;
    5056:	12 c3       	clrc			
    5058:	0c 10       	rrc	r12		;
    505a:	12 c3       	clrc			
    505c:	0c 10       	rrc	r12		;
    505e:	12 c3       	clrc			
    5060:	0c 10       	rrc	r12		;
    5062:	06 48       	mov	r8,	r6	;
    5064:	06 dc       	bis	r12,	r6	;
    5066:	0a 47       	mov	r7,	r10	;
    5068:	0a 5a       	rla	r10		;
    506a:	0a 5a       	rla	r10		;
    506c:	0a 5a       	rla	r10		;
    506e:	0a 5a       	rla	r10		;
    5070:	0a 5a       	rla	r10		;
    5072:	0a 5a       	rla	r10		;
    5074:	0a 5a       	rla	r10		;
    5076:	0a 5a       	rla	r10		;
    5078:	0a 5a       	rla	r10		;
    507a:	0a 5a       	rla	r10		;
    507c:	0c 45       	mov	r5,	r12	;
    507e:	12 c3       	clrc			
    5080:	0c 10       	rrc	r12		;
    5082:	12 c3       	clrc			
    5084:	0c 10       	rrc	r12		;
    5086:	12 c3       	clrc			
    5088:	0c 10       	rrc	r12		;
    508a:	12 c3       	clrc			
    508c:	0c 10       	rrc	r12		;
    508e:	12 c3       	clrc			
    5090:	0c 10       	rrc	r12		;
    5092:	12 c3       	clrc			
    5094:	0c 10       	rrc	r12		;
    5096:	07 4a       	mov	r10,	r7	;
    5098:	07 dc       	bis	r12,	r7	;
    509a:	08 45       	mov	r5,	r8	;
    509c:	08 58       	rla	r8		;
    509e:	08 58       	rla	r8		;
    50a0:	08 58       	rla	r8		;
    50a2:	08 58       	rla	r8		;
    50a4:	08 58       	rla	r8		;
    50a6:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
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
    50be:	12 c3       	clrc			
    50c0:	0c 10       	rrc	r12		;
    50c2:	12 c3       	clrc			
    50c4:	0c 10       	rrc	r12		;
    50c6:	12 c3       	clrc			
    50c8:	0c 10       	rrc	r12		;
    50ca:	12 c3       	clrc			
    50cc:	0c 10       	rrc	r12		;
    50ce:	12 c3       	clrc			
    50d0:	0c 10       	rrc	r12		;
    50d2:	12 c3       	clrc			
    50d4:	0c 10       	rrc	r12		;
    50d6:	0c d8       	bis	r8,	r12	;
    50d8:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    50dc:	08 58       	rla	r8		;
    50de:	08 58       	rla	r8		;
    50e0:	08 58       	rla	r8		;
    50e2:	08 58       	rla	r8		;
    50e4:	08 58       	rla	r8		;
    50e6:	0a 45       	mov	r5,	r10	;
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
    50fc:	12 c3       	clrc			
    50fe:	0a 10       	rrc	r10		;
    5100:	12 c3       	clrc			
    5102:	0a 10       	rrc	r10		;
    5104:	12 c3       	clrc			
    5106:	0a 10       	rrc	r10		;
    5108:	12 c3       	clrc			
    510a:	0a 10       	rrc	r10		;
    510c:	12 c3       	clrc			
    510e:	0a 10       	rrc	r10		;
    5110:	12 c3       	clrc			
    5112:	0a 10       	rrc	r10		;
    5114:	0a d8       	bis	r8,	r10	;
    5116:	08 46       	mov	r6,	r8	;
    5118:	08 ec       	xor	r12,	r8	;
    511a:	0a e7       	xor	r7,	r10	;
    511c:	17 41 0c 00 	mov	12(r1),	r7	;0x0000c
    5120:	12 c3       	clrc			
    5122:	07 10       	rrc	r7		;
    5124:	12 c3       	clrc			
    5126:	07 10       	rrc	r7		;
    5128:	12 c3       	clrc			
    512a:	07 10       	rrc	r7		;
    512c:	12 c3       	clrc			
    512e:	07 10       	rrc	r7		;
    5130:	12 c3       	clrc			
    5132:	07 10       	rrc	r7		;
    5134:	12 c3       	clrc			
    5136:	07 10       	rrc	r7		;
    5138:	12 c3       	clrc			
    513a:	07 10       	rrc	r7		;
    513c:	12 c3       	clrc			
    513e:	07 10       	rrc	r7		;
    5140:	12 c3       	clrc			
    5142:	07 10       	rrc	r7		;
    5144:	0c 45       	mov	r5,	r12	;
    5146:	0c 5c       	rla	r12		;
    5148:	0c 5c       	rla	r12		;
    514a:	0c 5c       	rla	r12		;
    514c:	0c 5c       	rla	r12		;
    514e:	0c 5c       	rla	r12		;
    5150:	0c 5c       	rla	r12		;
    5152:	0c 5c       	rla	r12		;
    5154:	07 dc       	bis	r12,	r7	;
    5156:	0c 45       	mov	r5,	r12	;
    5158:	12 c3       	clrc			
    515a:	0c 10       	rrc	r12		;
    515c:	12 c3       	clrc			
    515e:	0c 10       	rrc	r12		;
    5160:	12 c3       	clrc			
    5162:	0c 10       	rrc	r12		;
    5164:	12 c3       	clrc			
    5166:	0c 10       	rrc	r12		;
    5168:	12 c3       	clrc			
    516a:	0c 10       	rrc	r12		;
    516c:	12 c3       	clrc			
    516e:	0c 10       	rrc	r12		;
    5170:	12 c3       	clrc			
    5172:	0c 10       	rrc	r12		;
    5174:	12 c3       	clrc			
    5176:	0c 10       	rrc	r12		;
    5178:	12 c3       	clrc			
    517a:	0c 10       	rrc	r12		;
    517c:	16 41 0c 00 	mov	12(r1),	r6	;0x0000c
    5180:	06 56       	rla	r6		;
    5182:	06 56       	rla	r6		;
    5184:	06 56       	rla	r6		;
    5186:	06 56       	rla	r6		;
    5188:	06 56       	rla	r6		;
    518a:	06 56       	rla	r6		;
    518c:	06 56       	rla	r6		;
    518e:	0c d6       	bis	r6,	r12	;
    5190:	0c e8       	xor	r8,	r12	;
    5192:	0a e7       	xor	r7,	r10	;
    5194:	0c 5d       	add	r13,	r12	;
    5196:	0a 6f       	addc	r15,	r10	;
    5198:	1c 51 24 00 	add	36(r1),	r12	;0x00024
    519c:	1a 61 2e 00 	addc	46(r1),	r10	;0x0002e
    51a0:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    51a4:	07 57       	rla	r7		;
    51a6:	07 57       	rla	r7		;
    51a8:	07 57       	rla	r7		;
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
    51c0:	1d 41 04 00 	mov	4(r1),	r13	;
    51c4:	12 c3       	clrc			
    51c6:	0d 10       	rrc	r13		;
    51c8:	12 c3       	clrc			
    51ca:	0d 10       	rrc	r13		;
    51cc:	07 dd       	bis	r13,	r7	;
    51ce:	1f 41 04 00 	mov	4(r1),	r15	;
    51d2:	0f 5f       	rla	r15		;
    51d4:	0f 5f       	rla	r15		;
    51d6:	0f 5f       	rla	r15		;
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
    51ee:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    51f2:	12 c3       	clrc			
    51f4:	0d 10       	rrc	r13		;
    51f6:	12 c3       	clrc			
    51f8:	0d 10       	rrc	r13		;
    51fa:	08 4f       	mov	r15,	r8	;
    51fc:	08 dd       	bis	r13,	r8	;
    51fe:	1f 41 12 00 	mov	18(r1),	r15	;0x00012
    5202:	0f 5f       	rla	r15		;
    5204:	0f 5f       	rla	r15		;
    5206:	0f 5f       	rla	r15		;
    5208:	1d 41 04 00 	mov	4(r1),	r13	;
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
    5228:	12 c3       	clrc			
    522a:	0d 10       	rrc	r13		;
    522c:	12 c3       	clrc			
    522e:	0d 10       	rrc	r13		;
    5230:	12 c3       	clrc			
    5232:	0d 10       	rrc	r13		;
    5234:	12 c3       	clrc			
    5236:	0d 10       	rrc	r13		;
    5238:	12 c3       	clrc			
    523a:	0d 10       	rrc	r13		;
    523c:	12 c3       	clrc			
    523e:	0d 10       	rrc	r13		;
    5240:	0d df       	bis	r15,	r13	;
    5242:	16 41 04 00 	mov	4(r1),	r6	;
    5246:	06 56       	rla	r6		;
    5248:	06 56       	rla	r6		;
    524a:	06 56       	rla	r6		;
    524c:	1f 41 12 00 	mov	18(r1),	r15	;0x00012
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
    526c:	12 c3       	clrc			
    526e:	0f 10       	rrc	r15		;
    5270:	12 c3       	clrc			
    5272:	0f 10       	rrc	r15		;
    5274:	12 c3       	clrc			
    5276:	0f 10       	rrc	r15		;
    5278:	12 c3       	clrc			
    527a:	0f 10       	rrc	r15		;
    527c:	12 c3       	clrc			
    527e:	0f 10       	rrc	r15		;
    5280:	12 c3       	clrc			
    5282:	0f 10       	rrc	r15		;
    5284:	0f d6       	bis	r6,	r15	;
    5286:	0d e7       	xor	r7,	r13	;
    5288:	0f e8       	xor	r8,	r15	;
    528a:	17 41 04 00 	mov	4(r1),	r7	;
    528e:	12 c3       	clrc			
    5290:	07 10       	rrc	r7		;
    5292:	12 c3       	clrc			
    5294:	07 10       	rrc	r7		;
    5296:	12 c3       	clrc			
    5298:	07 10       	rrc	r7		;
    529a:	12 c3       	clrc			
    529c:	07 10       	rrc	r7		;
    529e:	12 c3       	clrc			
    52a0:	07 10       	rrc	r7		;
    52a2:	12 c3       	clrc			
    52a4:	07 10       	rrc	r7		;
    52a6:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    52aa:	08 58       	rla	r8		;
    52ac:	08 58       	rla	r8		;
    52ae:	08 58       	rla	r8		;
    52b0:	08 58       	rla	r8		;
    52b2:	08 58       	rla	r8		;
    52b4:	08 58       	rla	r8		;
    52b6:	08 58       	rla	r8		;
    52b8:	08 58       	rla	r8		;
    52ba:	08 58       	rla	r8		;
    52bc:	08 58       	rla	r8		;
    52be:	07 d8       	bis	r8,	r7	;
    52c0:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    52c4:	12 c3       	clrc			
    52c6:	08 10       	rrc	r8		;
    52c8:	12 c3       	clrc			
    52ca:	08 10       	rrc	r8		;
    52cc:	12 c3       	clrc			
    52ce:	08 10       	rrc	r8		;
    52d0:	12 c3       	clrc			
    52d2:	08 10       	rrc	r8		;
    52d4:	12 c3       	clrc			
    52d6:	08 10       	rrc	r8		;
    52d8:	12 c3       	clrc			
    52da:	08 10       	rrc	r8		;
    52dc:	16 41 04 00 	mov	4(r1),	r6	;
    52e0:	06 56       	rla	r6		;
    52e2:	06 56       	rla	r6		;
    52e4:	06 56       	rla	r6		;
    52e6:	06 56       	rla	r6		;
    52e8:	06 56       	rla	r6		;
    52ea:	06 56       	rla	r6		;
    52ec:	06 56       	rla	r6		;
    52ee:	06 56       	rla	r6		;
    52f0:	06 56       	rla	r6		;
    52f2:	06 56       	rla	r6		;
    52f4:	08 d6       	bis	r6,	r8	;
    52f6:	0d e8       	xor	r8,	r13	;
    52f8:	0f e7       	xor	r7,	r15	;
    52fa:	26 41       	mov	@r1,	r6	;
    52fc:	16 d1 02 00 	bis	2(r1),	r6	;
    5300:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    5304:	18 d1 10 00 	bis	16(r1),	r8	;0x00010
    5308:	16 f1 04 00 	and	4(r1),	r6	;
    530c:	18 f1 12 00 	and	18(r1),	r8	;0x00012
    5310:	27 41       	mov	@r1,	r7	;
    5312:	17 f1 02 00 	and	2(r1),	r7	;
    5316:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    531a:	15 f1 10 00 	and	16(r1),	r5	;0x00010
    531e:	07 d6       	bis	r6,	r7	;
    5320:	08 d5       	bis	r5,	r8	;
    5322:	07 5d       	add	r13,	r7	;
    5324:	08 6f       	addc	r15,	r8	;
    5326:	1d 41 06 00 	mov	6(r1),	r13	;
    532a:	0d 5c       	add	r12,	r13	;
    532c:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    5330:	0f 6a       	addc	r10,	r15	;
    5332:	0c 57       	add	r7,	r12	;
    5334:	81 4c 06 00 	mov	r12,	6(r1)	;
    5338:	0a 68       	addc	r8,	r10	;
    533a:	81 4a 14 00 	mov	r10,	20(r1)	; 0x0014
    533e:	36 40 52 01 	mov	#338,	r6	;#0x0152
    5342:	06 51       	add	r1,	r6	;
    5344:	0e 96       	cmp	r6,	r14	;
    5346:	02 24       	jz	$+6      	;abs 0x534c
    5348:	30 40 00 46 	br	#0x4600		;
    534c:	1c 41 32 00 	mov	50(r1),	r12	;0x00032
    5350:	1c 51 06 00 	add	6(r1),	r12	;
    5354:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    5358:	88 4c 08 00 	mov	r12,	8(r8)	;
    535c:	1e 41 42 00 	mov	66(r1),	r14	;0x00042
    5360:	1e 61 14 00 	addc	20(r1),	r14	;0x00014
    5364:	88 4e 0a 00 	mov	r14,	10(r8)	; 0x000a
    5368:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    536c:	15 51 04 00 	add	4(r1),	r5	;
    5370:	88 45 0c 00 	mov	r5,	12(r8)	; 0x000c
    5374:	16 41 44 00 	mov	68(r1),	r6	;0x00044
    5378:	16 61 12 00 	addc	18(r1),	r6	;0x00012
    537c:	88 46 0e 00 	mov	r6,	14(r8)	; 0x000e
    5380:	17 41 36 00 	mov	54(r1),	r7	;0x00036
    5384:	17 51 02 00 	add	2(r1),	r7	;
    5388:	88 47 10 00 	mov	r7,	16(r8)	; 0x0010
    538c:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    5390:	1c 61 10 00 	addc	16(r1),	r12	;0x00010
    5394:	88 4c 12 00 	mov	r12,	18(r8)	; 0x0012
    5398:	1e 41 38 00 	mov	56(r1),	r14	;0x00038
    539c:	2e 51       	add	@r1,	r14	;
    539e:	88 4e 14 00 	mov	r14,	20(r8)	; 0x0014
    53a2:	15 41 48 00 	mov	72(r1),	r5	;0x00048
    53a6:	15 61 0e 00 	addc	14(r1),	r5	;0x0000e
    53aa:	88 45 16 00 	mov	r5,	22(r8)	; 0x0016
    53ae:	1d 51 3a 00 	add	58(r1),	r13	;0x0003a
    53b2:	88 4d 18 00 	mov	r13,	24(r8)	; 0x0018
    53b6:	1f 61 4a 00 	addc	74(r1),	r15	;0x0004a
    53ba:	88 4f 1a 00 	mov	r15,	26(r8)	; 0x001a
    53be:	16 41 3c 00 	mov	60(r1),	r6	;0x0003c
    53c2:	16 51 0c 00 	add	12(r1),	r6	;0x0000c
    53c6:	88 46 1c 00 	mov	r6,	28(r8)	; 0x001c
    53ca:	17 41 4c 00 	mov	76(r1),	r7	;0x0004c
    53ce:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    53d2:	88 47 1e 00 	mov	r7,	30(r8)	; 0x001e
    53d6:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    53da:	1c 51 0a 00 	add	10(r1),	r12	;0x0000a
    53de:	88 4c 20 00 	mov	r12,	32(r8)	; 0x0020
    53e2:	1d 41 4e 00 	mov	78(r1),	r13	;0x0004e
    53e6:	1d 61 18 00 	addc	24(r1),	r13	;0x00018
    53ea:	88 4d 22 00 	mov	r13,	34(r8)	; 0x0022
    53ee:	1e 41 40 00 	mov	64(r1),	r14	;0x00040
    53f2:	1e 51 08 00 	add	8(r1),	r14	;
    53f6:	88 4e 24 00 	mov	r14,	36(r8)	; 0x0024
    53fa:	1f 41 50 00 	mov	80(r1),	r15	;0x00050
    53fe:	1f 61 16 00 	addc	22(r1),	r15	;0x00016
    5402:	88 4f 26 00 	mov	r15,	38(r8)	; 0x0026
    5406:	88 43 28 00 	mov	#0,	40(r8)	;r3 As==00, 0x0028
    540a:	88 43 2a 00 	mov	#0,	42(r8)	;r3 As==00, 0x002a
    540e:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    5412:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    5416:	1c d1 28 00 	bis	40(r1),	r12	;0x00028
    541a:	0c 93       	cmp	#0,	r12	;r3 As==00
    541c:	02 24       	jz	$+6      	;abs 0x5422
    541e:	30 40 34 42 	br	#0x4234		;

00005422 <.L31>:
    5422:	81 93 00 00 	cmp	#0,	0(r1)	;r3 As==00
    5426:	15 20       	jnz	$+44     	;abs 0x5452

00005428 <.L5>:
    5428:	31 50 52 01 	add	#338,	r1	;#0x0152
    542c:	34 41       	pop	r4		;
    542e:	35 41       	pop	r5		;
    5430:	36 41       	pop	r6		;
    5432:	37 41       	pop	r7		;
    5434:	38 41       	pop	r8		;
    5436:	3a 41       	pop	r10		;
    5438:	30 41       	ret			

0000543a <.L29>:
    543a:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    543e:	0e 96       	cmp	r6,	r14	;
    5440:	02 28       	jnc	$+6      	;abs 0x5446
    5442:	30 40 7e 41 	br	#0x417e		;
    5446:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    544a:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    544e:	30 40 7e 41 	br	#0x417e		;

00005452 <.L34>:
    5452:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    5456:	4d 43       	clr.b	r13		;
    5458:	0c 41       	mov	r1,	r12	;
    545a:	3c 50 52 00 	add	#82,	r12	;#0x0052
    545e:	b0 12 e0 56 	call	#22240		;#0x56e0
    5462:	7c 40 b6 00 	mov.b	#182,	r12	;#0x00b6
    5466:	b0 12 9e 40 	call	#16542		;#0x409e
    546a:	31 50 52 01 	add	#338,	r1	;#0x0152
    546e:	34 41       	pop	r4		;
    5470:	35 41       	pop	r5		;
    5472:	36 41       	pop	r6		;
    5474:	37 41       	pop	r7		;
    5476:	38 41       	pop	r8		;
    5478:	3a 41       	pop	r10		;
    547a:	30 41       	ret			

0000547c <sha256_final>:
    547c:	0a 12       	push	r10		;
    547e:	08 12       	push	r8		;
    5480:	07 12       	push	r7		;
    5482:	06 12       	push	r6		;
    5484:	05 12       	push	r5		;
    5486:	04 12       	push	r4		;
    5488:	31 80 0e 00 	sub	#14,	r1	;#0x000e
    548c:	06 4c       	mov	r12,	r6	;
    548e:	07 4d       	mov	r13,	r7	;
    5490:	1c 4c 28 00 	mov	40(r12),r12	;0x00028
    5494:	1d 46 2a 00 	mov	42(r6),	r13	;0x0002a
    5498:	7e 40 78 00 	mov.b	#120,	r14	;#0x0078
    549c:	4f 43       	clr.b	r15		;
    549e:	0e 8c       	sub	r12,	r14	;
    54a0:	0f 7d       	subc	r13,	r15	;
    54a2:	81 4e 00 00 	mov	r14,	0(r1)	;
    54a6:	81 4f 02 00 	mov	r15,	2(r1)	;
    54aa:	0f 93       	cmp	#0,	r15	;r3 As==00
    54ac:	f8 20       	jnz	$+498    	;abs 0x569e
    54ae:	7f 40 40 00 	mov.b	#64,	r15	;#0x0040
    54b2:	2f 91       	cmp	@r1,	r15	;
    54b4:	f4 28       	jnc	$+490    	;abs 0x569e

000054b6 <.L36>:
    54b6:	14 46 02 00 	mov	2(r6),	r4	;
    54ba:	28 46       	mov	@r6,	r8	;
    54bc:	09 44       	mov	r4,	r9	;
    54be:	1a 46 04 00 	mov	4(r6),	r10	;
    54c2:	1b 46 06 00 	mov	6(r6),	r11	;
    54c6:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    54ca:	b0 12 1e 57 	call	#22302		;#0x571e
    54ce:	05 4d       	mov	r13,	r5	;
    54d0:	81 4c 04 00 	mov	r12,	4(r1)	;
    54d4:	0c 48       	mov	r8,	r12	;
    54d6:	0e 44       	mov	r4,	r14	;
    54d8:	0e 5e       	rla	r14		;
    54da:	0e 5e       	rla	r14		;
    54dc:	0e 5e       	rla	r14		;
    54de:	0e 5e       	rla	r14		;
    54e0:	0e 5e       	rla	r14		;
    54e2:	0e 5e       	rla	r14		;
    54e4:	0e 5e       	rla	r14		;
    54e6:	0e 5e       	rla	r14		;
    54e8:	0d 48       	mov	r8,	r13	;
    54ea:	0d 5d       	rla	r13		;
    54ec:	0d 5d       	rla	r13		;
    54ee:	0d 5d       	rla	r13		;
    54f0:	0d 5d       	rla	r13		;
    54f2:	0d 5d       	rla	r13		;
    54f4:	0d 5d       	rla	r13		;
    54f6:	0d 5d       	rla	r13		;
    54f8:	0d 5d       	rla	r13		;
    54fa:	12 c3       	clrc			
    54fc:	04 10       	rrc	r4		;
    54fe:	12 c3       	clrc			
    5500:	04 10       	rrc	r4		;
    5502:	12 c3       	clrc			
    5504:	04 10       	rrc	r4		;
    5506:	12 c3       	clrc			
    5508:	04 10       	rrc	r4		;
    550a:	12 c3       	clrc			
    550c:	04 10       	rrc	r4		;
    550e:	12 c3       	clrc			
    5510:	04 10       	rrc	r4		;
    5512:	12 c3       	clrc			
    5514:	04 10       	rrc	r4		;
    5516:	12 c3       	clrc			
    5518:	04 10       	rrc	r4		;
    551a:	12 c3       	clrc			
    551c:	0c 10       	rrc	r12		;
    551e:	12 c3       	clrc			
    5520:	0c 10       	rrc	r12		;
    5522:	12 c3       	clrc			
    5524:	0c 10       	rrc	r12		;
    5526:	12 c3       	clrc			
    5528:	0c 10       	rrc	r12		;
    552a:	12 c3       	clrc			
    552c:	0c 10       	rrc	r12		;
    552e:	12 c3       	clrc			
    5530:	0c 10       	rrc	r12		;
    5532:	12 c3       	clrc			
    5534:	0c 10       	rrc	r12		;
    5536:	12 c3       	clrc			
    5538:	0c 10       	rrc	r12		;
    553a:	0c dd       	bis	r13,	r12	;
    553c:	08 4e       	mov	r14,	r8	;
    553e:	08 d4       	bis	r4,	r8	;
    5540:	09 4c       	mov	r12,	r9	;
    5542:	4a 43       	clr.b	r10		;
    5544:	4b 43       	clr.b	r11		;
    5546:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    554a:	b0 12 f2 56 	call	#22258		;#0x56f2
    554e:	0b 45       	mov	r5,	r11	;
    5550:	0b 5b       	rla	r11		;
    5552:	0b 5b       	rla	r11		;
    5554:	0b 5b       	rla	r11		;
    5556:	0b 5b       	rla	r11		;
    5558:	0b 5b       	rla	r11		;
    555a:	0b 5b       	rla	r11		;
    555c:	0b 5b       	rla	r11		;
    555e:	0b 5b       	rla	r11		;
    5560:	14 41 04 00 	mov	4(r1),	r4	;
    5564:	04 54       	rla	r4		;
    5566:	04 54       	rla	r4		;
    5568:	04 54       	rla	r4		;
    556a:	04 54       	rla	r4		;
    556c:	04 54       	rla	r4		;
    556e:	04 54       	rla	r4		;
    5570:	04 54       	rla	r4		;
    5572:	04 54       	rla	r4		;
    5574:	12 c3       	clrc			
    5576:	05 10       	rrc	r5		;
    5578:	12 c3       	clrc			
    557a:	05 10       	rrc	r5		;
    557c:	12 c3       	clrc			
    557e:	05 10       	rrc	r5		;
    5580:	12 c3       	clrc			
    5582:	05 10       	rrc	r5		;
    5584:	12 c3       	clrc			
    5586:	05 10       	rrc	r5		;
    5588:	12 c3       	clrc			
    558a:	05 10       	rrc	r5		;
    558c:	12 c3       	clrc			
    558e:	05 10       	rrc	r5		;
    5590:	12 c3       	clrc			
    5592:	05 10       	rrc	r5		;
    5594:	1a 41 04 00 	mov	4(r1),	r10	;
    5598:	12 c3       	clrc			
    559a:	0a 10       	rrc	r10		;
    559c:	12 c3       	clrc			
    559e:	0a 10       	rrc	r10		;
    55a0:	12 c3       	clrc			
    55a2:	0a 10       	rrc	r10		;
    55a4:	12 c3       	clrc			
    55a6:	0a 10       	rrc	r10		;
    55a8:	12 c3       	clrc			
    55aa:	0a 10       	rrc	r10		;
    55ac:	12 c3       	clrc			
    55ae:	0a 10       	rrc	r10		;
    55b0:	12 c3       	clrc			
    55b2:	0a 10       	rrc	r10		;
    55b4:	12 c3       	clrc			
    55b6:	0a 10       	rrc	r10		;
    55b8:	04 da       	bis	r10,	r4	;
    55ba:	0a 4b       	mov	r11,	r10	;
    55bc:	0a d5       	bis	r5,	r10	;
    55be:	0c da       	bis	r10,	r12	;
    55c0:	81 4c 06 00 	mov	r12,	6(r1)	;
    55c4:	0d d4       	bis	r4,	r13	;
    55c6:	81 4d 08 00 	mov	r13,	8(r1)	;
    55ca:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    55ce:	81 4f 0c 00 	mov	r15,	12(r1)	; 0x000c
    55d2:	2e 41       	mov	@r1,	r14	;
    55d4:	1f 41 02 00 	mov	2(r1),	r15	;
    55d8:	3d 40 3e 57 	mov	#22334,	r13	;#0x573e
    55dc:	0c 46       	mov	r6,	r12	;
    55de:	b0 12 44 41 	call	#16708		;#0x4144
    55e2:	7e 42       	mov.b	#8,	r14	;r2 As==11
    55e4:	4f 43       	clr.b	r15		;
    55e6:	0d 41       	mov	r1,	r13	;
    55e8:	3d 50 06 00 	add	#6,	r13	;
    55ec:	0c 46       	mov	r6,	r12	;
    55ee:	b0 12 44 41 	call	#16708		;#0x4144
    55f2:	07 93       	cmp	#0,	r7	;r3 As==00
    55f4:	4b 24       	jz	$+152    	;abs 0x568c
    55f6:	36 52       	add	#8,	r6	;r2 As==11
    55f8:	0a 47       	mov	r7,	r10	;
    55fa:	3a 50 20 00 	add	#32,	r10	;#0x0020
    55fe:	74 40 18 00 	mov.b	#24,	r4	;#0x0018

00005602 <.L39>:
    5602:	2c 46       	mov	@r6,	r12	;
    5604:	1d 46 02 00 	mov	2(r6),	r13	;
    5608:	0e 44       	mov	r4,	r14	;
    560a:	b0 12 18 57 	call	#22296		;#0x5718
    560e:	c7 4c 00 00 	mov.b	r12,	0(r7)	;
    5612:	3c 46       	mov	@r6+,	r12	;
    5614:	3d 46       	mov	@r6+,	r13	;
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
    5676:	c7 4c 01 00 	mov.b	r12,	1(r7)	;
    567a:	d7 46 fd ff 	mov.b	-3(r6),	2(r7)	;
    567e:	02 00 
    5680:	d7 46 fc ff 	mov.b	-4(r6),	3(r7)	;
    5684:	03 00 
    5686:	27 52       	add	#4,	r7	;r2 As==10
    5688:	07 9a       	cmp	r10,	r7	;
    568a:	bb 23       	jnz	$-136    	;abs 0x5602

0000568c <.L35>:
    568c:	31 50 0e 00 	add	#14,	r1	;#0x000e
    5690:	34 41       	pop	r4		;
    5692:	35 41       	pop	r5		;
    5694:	36 41       	pop	r6		;
    5696:	37 41       	pop	r7		;
    5698:	38 41       	pop	r8		;
    569a:	3a 41       	pop	r10		;
    569c:	30 41       	ret			

0000569e <.L40>:
    569e:	7e 40 38 00 	mov.b	#56,	r14	;#0x0038
    56a2:	4f 43       	clr.b	r15		;
    56a4:	0e 8c       	sub	r12,	r14	;
    56a6:	0f 7d       	subc	r13,	r15	;
    56a8:	81 4e 00 00 	mov	r14,	0(r1)	;
    56ac:	81 4f 02 00 	mov	r15,	2(r1)	;
    56b0:	02 3f       	jmp	$-506    	;abs 0x54b6

000056b2 <main>:
    56b2:	b0 12 1e 40 	call	#16414		;#0x401e
    56b6:	4c 43       	clr.b	r12		;
    56b8:	30 41       	ret			

000056ba <getchar_uart>:
    56ba:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    56be:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    56c2:	30 41       	ret			

000056c4 <putchar_uart>:
    56c4:	82 4c 06 00 	mov	r12,	&0x0006	;
    56c8:	82 4d 08 00 	mov	r13,	&0x0008	;
    56cc:	30 41       	ret			

000056ce <memcpy>:
    56ce:	0f 4c       	mov	r12,	r15	;
    56d0:	0e 5d       	add	r13,	r14	;

000056d2 <.L2>:
    56d2:	0d 9e       	cmp	r14,	r13	;
    56d4:	01 20       	jnz	$+4      	;abs 0x56d8

000056d6 <.Loc.111.1>:
    56d6:	30 41       	ret			

000056d8 <.L3>:
    56d8:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000056dc <.LVL4>:
    56dc:	1f 53       	inc	r15		;
    56de:	f9 3f       	jmp	$-12     	;abs 0x56d2

000056e0 <memset>:
    56e0:	0e 5c       	add	r12,	r14	;

000056e2 <L0^A>:
    56e2:	0f 4c       	mov	r12,	r15	;

000056e4 <.L2>:
    56e4:	0f 9e       	cmp	r14,	r15	;
    56e6:	01 20       	jnz	$+4      	;abs 0x56ea

000056e8 <.Loc.104.1>:
    56e8:	30 41       	ret			

000056ea <.L3>:
    56ea:	1f 53       	inc	r15		;

000056ec <.LVL4>:
    56ec:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    56f0:	f9 3f       	jmp	$-12     	;abs 0x56e4

000056f2 <__mspabi_sllll>:
    56f2:	0f 4b       	mov	r11,	r15	;

000056f4 <L0^A>:
    56f4:	0b 4c       	mov	r12,	r11	;
    56f6:	0e 4a       	mov	r10,	r14	;
    56f8:	0d 49       	mov	r9,	r13	;
    56fa:	0c 48       	mov	r8,	r12	;
    56fc:	0b 93       	cmp	#0,	r11	;r3 As==00
    56fe:	01 20       	jnz	$+4      	;abs 0x5702
    5700:	30 41       	ret			

00005702 <.L1^B3>:
    5702:	0c 5c       	rla	r12		;
    5704:	0d 6d       	rlc	r13		;
    5706:	0e 6e       	rlc	r14		;
    5708:	0f 6f       	rlc	r15		;
    570a:	3b 53       	add	#-1,	r11	;r3 As==11
    570c:	fa 23       	jnz	$-10     	;abs 0x5702
    570e:	30 41       	ret			

00005710 <.L1^B2>:
    5710:	3e 53       	add	#-1,	r14	;r3 As==11
    5712:	12 c3       	clrc			
    5714:	0d 10       	rrc	r13		;
    5716:	0c 10       	rrc	r12		;

00005718 <__mspabi_srll>:
    5718:	0e 93       	cmp	#0,	r14	;r3 As==00
    571a:	fa 23       	jnz	$-10     	;abs 0x5710
    571c:	30 41       	ret			

0000571e <__mspabi_srlll>:
    571e:	0f 4b       	mov	r11,	r15	;
    5720:	0b 4c       	mov	r12,	r11	;
    5722:	0e 4a       	mov	r10,	r14	;
    5724:	0d 49       	mov	r9,	r13	;
    5726:	0c 48       	mov	r8,	r12	;
    5728:	0b 93       	cmp	#0,	r11	;r3 As==00
    572a:	01 20       	jnz	$+4      	;abs 0x572e
    572c:	30 41       	ret			

0000572e <.L1^B3>:
    572e:	12 c3       	clrc			
    5730:	0f 10       	rrc	r15		;
    5732:	0e 10       	rrc	r14		;
    5734:	0d 10       	rrc	r13		;
    5736:	0c 10       	rrc	r12		;
    5738:	3b 53       	add	#-1,	r11	;r3 As==11
    573a:	f9 23       	jnz	$-12     	;abs 0x572e
    573c:	30 41       	ret			

Disassembly of section .rodata:

0000573e <padding>:
    573e:	80 00 00 00 	mova	#0,	r0	;
	...

0000577e <K>:
    577e:	98 2f       	jc	$-206    	;abs 0x56b0
    5780:	8a 42 91 44 	mov	r2,	17553(r10); 0x4491
    5784:	37 71       	subc	@r1+,	r7	;
    5786:	cf fb c0 b5 	and.b	r11,	-19008(r15); 0xb5c0
    578a:	a5 db b5 e9 	bis	@r11,	-5707(r5); 0xe9b5
    578e:	5b c2 56 39 	bic.b	&0x3956,r11	;0x3956
    5792:	f1 11       	.word	0x11f1;	????
    5794:	f1 59 a4 82 	add.b	@r9+,	-32092(r1); 0x82a4
    5798:	3f 92       	cmp	#8,	r15	;r2 As==11
    579a:	d5 5e 1c ab 	add.b	-21732(r14),-21864(r5);0xffffab1c, 0xaa98
    579e:	98 aa 
    57a0:	07 d8       	bis	r8,	r7	;
    57a2:	01 5b       	add	r11,	r1	;
    57a4:	83 12       	call	#0		;r3 As==00
    57a6:	be 85 31 24 	sub	@r5+,	9265(r14); 0x2431
    57aa:	c3 7d 0c 55 	subc.b	r13,	21772(r3); 0x550c
    57ae:	74 5d       	add.b	@r13+,	r4	;
    57b0:	be 72 fe b1 	subc	#8,	-19970(r14);r2 As==11, 0xb1fe
    57b4:	de 80 a7 06 	sub.b	0x06a7,	-25636(r14);PC rel. 0x5e5d, 0x9bdc
    57b8:	dc 9b 
    57ba:	74 f1       	and.b	@r1+,	r4	;
    57bc:	9b c1 c1 69 	bic	27073(r1),-7013(r11);0x069c1, 0xe49b
    57c0:	9b e4 
    57c2:	86 47 be ef 	mov	r7,	-4162(r6); 0xefbe
    57c6:	c6 9d c1 0f 	cmp.b	r13,	4033(r6); 0x0fc1
    57ca:	cc a1 0c 24 	dadd.b	r1,	9228(r12); 0x240c
    57ce:	6f 2c       	jc	$+224    	;abs 0x58ae
    57d0:	e9 2d       	jc	$+980    	;abs 0x5ba4
    57d2:	aa 84 74 4a 	sub	@r4,	19060(r10); 0x4a74
    57d6:	dc a9 b0 5c 	dadd.b	23728(r9),-30502(r12);0x05cb0, 0x88da
    57da:	da 88 
    57dc:	f9 76 52 51 	subc.b	@r6+,	20818(r9); 0x5152
    57e0:	3e 98       	cmp	@r8+,	r14	;
    57e2:	6d c6       	bic.b	@r6,	r13	;
    57e4:	31 a8       	dadd	@r8+,	r1	;
    57e6:	c8 27       	jz	$-110    	;abs 0x5778
    57e8:	
