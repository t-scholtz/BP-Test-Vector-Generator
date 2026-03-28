Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 a0 4e 	call	#20128		;#0x4ea0
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <print_hash>:
    401e:	0a 12       	push	r10		;
    4020:	08 12       	push	r8		;
    4022:	0a 4c       	mov	r12,	r10	;
    4024:	08 4c       	mov	r12,	r8	;
    4026:	38 50 20 00 	add	#32,	r8	;#0x0020

0000402a <.L2>:
    402a:	7c 4a       	mov.b	@r10+,	r12	;
    402c:	b0 12 b2 4e 	call	#20146		;#0x4eb2
    4030:	0a 98       	cmp	r8,	r10	;
    4032:	fb 23       	jnz	$-8      	;abs 0x402a
    4034:	38 41       	pop	r8		;
    4036:	3a 41       	pop	r10		;
    4038:	30 41       	ret			

0000403a <benchmark_main>:
    403a:	0a 12       	push	r10		;
    403c:	08 12       	push	r8		;
    403e:	31 80 8c 01 	sub	#396,	r1	;#0x018c
    4042:	0a 41       	mov	r1,	r10	;
    4044:	08 41       	mov	r1,	r8	;
    4046:	38 50 00 01 	add	#256,	r8	;#0x0100

0000404a <.L5>:
    404a:	b0 12 a8 4e 	call	#20136		;#0x4ea8
    404e:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    4052:	1a 53       	inc	r10		;
    4054:	0a 98       	cmp	r8,	r10	;
    4056:	f9 23       	jnz	$-12     	;abs 0x404a
    4058:	0c 41       	mov	r1,	r12	;
    405a:	3c 50 20 01 	add	#288,	r12	;#0x0120
    405e:	b0 12 dc 40 	call	#16604		;#0x40dc
    4062:	3a 40 1e 40 	mov	#16414,	r10	;#0x401e
    4066:	0c 41       	mov	r1,	r12	;
    4068:	3c 50 00 01 	add	#256,	r12	;#0x0100
    406c:	8a 12       	call	r10		;
    406e:	3e 40 00 01 	mov	#256,	r14	;#0x0100
    4072:	4f 43       	clr.b	r15		;
    4074:	0d 41       	mov	r1,	r13	;
    4076:	0c 41       	mov	r1,	r12	;
    4078:	3c 50 20 01 	add	#288,	r12	;#0x0120
    407c:	b0 12 56 41 	call	#16726		;#0x4156
    4080:	0c 41       	mov	r1,	r12	;
    4082:	3c 50 00 01 	add	#256,	r12	;#0x0100
    4086:	8a 12       	call	r10		;
    4088:	0d 41       	mov	r1,	r13	;
    408a:	3d 50 00 01 	add	#256,	r13	;#0x0100
    408e:	0c 41       	mov	r1,	r12	;
    4090:	3c 50 20 01 	add	#288,	r12	;#0x0120
    4094:	b0 12 76 4c 	call	#19574		;#0x4c76
    4098:	0c 41       	mov	r1,	r12	;
    409a:	3c 50 00 01 	add	#256,	r12	;#0x0100
    409e:	8a 12       	call	r10		;
    40a0:	4c 43       	clr.b	r12		;
    40a2:	4d 43       	clr.b	r13		;
    40a4:	31 50 8c 01 	add	#396,	r1	;#0x018c
    40a8:	38 41       	pop	r8		;
    40aa:	3a 41       	pop	r10		;
    40ac:	30 41       	ret			

000040ae <burnStack>:
    40ae:	0a 12       	push	r10		;
    40b0:	31 80 80 00 	sub	#128,	r1	;#0x0080
    40b4:	0a 4c       	mov	r12,	r10	;
    40b6:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    40ba:	4d 43       	clr.b	r13		;
    40bc:	0c 41       	mov	r1,	r12	;
    40be:	b0 12 ce 4e 	call	#20174		;#0x4ece
    40c2:	0c 4a       	mov	r10,	r12	;
    40c4:	3c 50 80 ff 	add	#-128,	r12	;#0xff80
    40c8:	4d 43       	clr.b	r13		;
    40ca:	0d 9c       	cmp	r12,	r13	;
    40cc:	04 38       	jl	$+10     	;abs 0x40d6

000040ce <.L1>:
    40ce:	31 50 80 00 	add	#128,	r1	;#0x0080
    40d2:	3a 41       	pop	r10		;
    40d4:	30 41       	ret			

000040d6 <.L3>:
    40d6:	b0 12 ae 40 	call	#16558		;#0x40ae
    40da:	f9 3f       	jmp	$-12     	;abs 0x40ce

000040dc <sha256_init>:
    40dc:	8c 43 00 00 	mov	#0,	0(r12)	;r3 As==00
    40e0:	8c 43 02 00 	mov	#0,	2(r12)	;r3 As==00
    40e4:	8c 43 04 00 	mov	#0,	4(r12)	;r3 As==00
    40e8:	8c 43 06 00 	mov	#0,	6(r12)	;r3 As==00
    40ec:	bc 40 67 e6 	mov	#-6553,	8(r12)	;#0xe667
    40f0:	08 00 
    40f2:	bc 40 09 6a 	mov	#27145,	10(r12)	;#0x6a09, 0x000a
    40f6:	0a 00 
    40f8:	bc 40 85 ae 	mov	#-20859,12(r12)	;#0xae85, 0x000c
    40fc:	0c 00 
    40fe:	bc 40 67 bb 	mov	#-17561,14(r12)	;#0xbb67, 0x000e
    4102:	0e 00 
    4104:	bc 40 72 f3 	mov	#-3214,	16(r12)	;#0xf372, 0x0010
    4108:	10 00 
    410a:	bc 40 6e 3c 	mov	#15470,	18(r12)	;#0x3c6e, 0x0012
    410e:	12 00 
    4110:	bc 40 3a f5 	mov	#-2758,	20(r12)	;#0xf53a, 0x0014
    4114:	14 00 
    4116:	bc 40 4f a5 	mov	#-23217,22(r12)	;#0xa54f, 0x0016
    411a:	16 00 
    411c:	bc 40 7f 52 	mov	#21119,	24(r12)	;#0x527f, 0x0018
    4120:	18 00 
    4122:	bc 40 0e 51 	mov	#20750,	26(r12)	;#0x510e, 0x001a
    4126:	1a 00 
    4128:	bc 40 8c 68 	mov	#26764,	28(r12)	;#0x688c, 0x001c
    412c:	1c 00 
    412e:	bc 40 05 9b 	mov	#-25851,30(r12)	;#0x9b05, 0x001e
    4132:	1e 00 
    4134:	bc 40 ab d9 	mov	#-9813,	32(r12)	;#0xd9ab, 0x0020
    4138:	20 00 
    413a:	bc 40 83 1f 	mov	#8067,	34(r12)	;#0x1f83, 0x0022
    413e:	22 00 
    4140:	bc 40 19 cd 	mov	#-13031,36(r12)	;#0xcd19, 0x0024
    4144:	24 00 
    4146:	bc 40 e0 5b 	mov	#23520,	38(r12)	;#0x5be0, 0x0026
    414a:	26 00 
    414c:	8c 43 28 00 	mov	#0,	40(r12)	;r3 As==00, 0x0028
    4150:	8c 43 2a 00 	mov	#0,	42(r12)	;r3 As==00, 0x002a
    4154:	30 41       	ret			

00004156 <sha256_update>:
    4156:	0a 12       	push	r10		;
    4158:	08 12       	push	r8		;
    415a:	07 12       	push	r7		;
    415c:	06 12       	push	r6		;
    415e:	05 12       	push	r5		;
    4160:	04 12       	push	r4		;
    4162:	31 80 4e 01 	sub	#334,	r1	;#0x014e
    4166:	81 4c 26 00 	mov	r12,	38(r1)	; 0x0026
    416a:	81 4d 2c 00 	mov	r13,	44(r1)	; 0x002c
    416e:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    4172:	81 4f 2a 00 	mov	r15,	42(r1)	; 0x002a
    4176:	0c 4e       	mov	r14,	r12	;
    4178:	0c df       	bis	r15,	r12	;
    417a:	0c 93       	cmp	#0,	r12	;r3 As==00
    417c:	02 20       	jnz	$+6      	;abs 0x4182
    417e:	30 40 5a 4c 	br	#0x4c5a		;
    4182:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    4186:	0c 41       	mov	r1,	r12	;
    4188:	3c 50 8e 00 	add	#142,	r12	;#0x008e
    418c:	81 4c 00 00 	mov	r12,	0(r1)	;
    4190:	5e 3c       	jmp	$+190    	;abs 0x424e

00004192 <.L9>:
    4192:	14 41 28 00 	mov	40(r1),	r4	;0x00028
    4196:	15 41 2a 00 	mov	42(r1),	r5	;0x0002a

0000419a <.L8>:
    419a:	0a 44       	mov	r4,	r10	;
    419c:	3c 50 2c 00 	add	#44,	r12	;#0x002c
    41a0:	0e 44       	mov	r4,	r14	;
    41a2:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
    41a6:	1c 51 26 00 	add	38(r1),	r12	;0x00026
    41aa:	b0 12 bc 4e 	call	#20156		;#0x4ebc
    41ae:	0c 44       	mov	r4,	r12	;
    41b0:	0d 45       	mov	r5,	r13	;
    41b2:	b0 12 30 4f 	call	#20272		;#0x4f30
    41b6:	08 4c       	mov	r12,	r8	;
    41b8:	0f 4d       	mov	r13,	r15	;
    41ba:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    41be:	1d 4c 02 00 	mov	2(r12),	r13	;
    41c2:	16 4c 04 00 	mov	4(r12),	r6	;
    41c6:	1b 4c 06 00 	mov	6(r12),	r11	;
    41ca:	07 48       	mov	r8,	r7	;
    41cc:	27 5c       	add	@r12,	r7	;
    41ce:	5e 43       	mov.b	#1,	r14	;r3 As==01
    41d0:	07 98       	cmp	r8,	r7	;
    41d2:	01 28       	jnc	$+4      	;abs 0x41d6
    41d4:	4e 43       	clr.b	r14		;

000041d6 <.L10>:
    41d6:	0d 5f       	add	r15,	r13	;
    41d8:	5c 43       	mov.b	#1,	r12	;r3 As==01
    41da:	0d 9f       	cmp	r15,	r13	;
    41dc:	01 28       	jnc	$+4      	;abs 0x41e0
    41de:	4c 43       	clr.b	r12		;

000041e0 <.L11>:
    41e0:	0e 5d       	add	r13,	r14	;
    41e2:	5f 43       	mov.b	#1,	r15	;r3 As==01
    41e4:	0e 9d       	cmp	r13,	r14	;
    41e6:	01 28       	jnc	$+4      	;abs 0x41ea
    41e8:	4f 43       	clr.b	r15		;

000041ea <.L12>:
    41ea:	0c df       	bis	r15,	r12	;
    41ec:	0f 46       	mov	r6,	r15	;
    41ee:	5d 43       	mov.b	#1,	r13	;r3 As==01
    41f0:	06 93       	cmp	#0,	r6	;r3 As==00
    41f2:	01 28       	jnc	$+4      	;abs 0x41f6
    41f4:	4d 43       	clr.b	r13		;

000041f6 <.L13>:
    41f6:	0c 56       	add	r6,	r12	;
    41f8:	58 43       	mov.b	#1,	r8	;r3 As==01
    41fa:	0c 9f       	cmp	r15,	r12	;
    41fc:	01 28       	jnc	$+4      	;abs 0x4200
    41fe:	48 43       	clr.b	r8		;

00004200 <.L14>:
    4200:	0d d8       	bis	r8,	r13	;
    4202:	1f 41 26 00 	mov	38(r1),	r15	;0x00026
    4206:	8f 47 00 00 	mov	r7,	0(r15)	;
    420a:	8f 4e 02 00 	mov	r14,	2(r15)	;
    420e:	8f 4c 04 00 	mov	r12,	4(r15)	;
    4212:	0d 5b       	add	r11,	r13	;
    4214:	8f 4d 06 00 	mov	r13,	6(r15)	;
    4218:	0c 44       	mov	r4,	r12	;
    421a:	1c 5f 28 00 	add	40(r15),r12	;0x00028
    421e:	0d 45       	mov	r5,	r13	;
    4220:	1d 6f 2a 00 	addc	42(r15),r13	;0x0002a
    4224:	8f 4c 28 00 	mov	r12,	40(r15)	; 0x0028
    4228:	8f 4d 2a 00 	mov	r13,	42(r15)	; 0x002a
    422c:	81 5a 2c 00 	add	r10,	44(r1)	; 0x002c
    4230:	81 84 28 00 	sub	r4,	40(r1)	; 0x0028
    4234:	81 75 2a 00 	subc	r5,	42(r1)	; 0x002a
    4238:	3c 90 40 00 	cmp	#64,	r12	;#0x0040
    423c:	1f 24       	jz	$+64     	;abs 0x427c

0000423e <.L15>:
    423e:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    4242:	1c d1 2a 00 	bis	42(r1),	r12	;0x0002a
    4246:	0c 93       	cmp	#0,	r12	;r3 As==00
    4248:	02 20       	jnz	$+6      	;abs 0x424e
    424a:	30 40 54 4c 	br	#0x4c54		;

0000424e <.L19>:
    424e:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    4252:	1c 4e 28 00 	mov	40(r14),r12	;0x00028
    4256:	1d 4e 2a 00 	mov	42(r14),r13	;0x0002a
    425a:	74 40 40 00 	mov.b	#64,	r4	;#0x0040
    425e:	45 43       	clr.b	r5		;
    4260:	04 8c       	sub	r12,	r4	;
    4262:	05 7d       	subc	r13,	r5	;
    4264:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    4268:	0e 95       	cmp	r5,	r14	;
    426a:	93 2b       	jnc	$-216    	;abs 0x4192
    426c:	15 91 2a 00 	cmp	42(r1),	r5	;0x0002a
    4270:	94 23       	jnz	$-214    	;abs 0x419a
    4272:	1e 41 28 00 	mov	40(r1),	r14	;0x00028
    4276:	0e 94       	cmp	r4,	r14	;
    4278:	90 2f       	jc	$-222    	;abs 0x419a
    427a:	8b 3f       	jmp	$-232    	;abs 0x4192

0000427c <.L24>:
    427c:	0d 93       	cmp	#0,	r13	;r3 As==00
    427e:	df 23       	jnz	$-64     	;abs 0x423e
    4280:	05 4f       	mov	r15,	r5	;
    4282:	35 50 2c 00 	add	#44,	r5	;#0x002c
    4286:	06 41       	mov	r1,	r6	;
    4288:	36 50 4e 00 	add	#78,	r6	;#0x004e

0000428c <.L16>:
    428c:	a1 45 02 00 	mov	@r5,	2(r1)	;
    4290:	18 45 02 00 	mov	2(r5),	r8	;
    4294:	25 52       	add	#4,	r5	;r2 As==10
    4296:	26 52       	add	#4,	r6	;r2 As==10
    4298:	0c 48       	mov	r8,	r12	;
    429a:	b0 12 ee 4e 	call	#20206		;#0x4eee
    429e:	07 4c       	mov	r12,	r7	;
    42a0:	1c 41 02 00 	mov	2(r1),	r12	;
    42a4:	b0 12 78 4f 	call	#20344		;#0x4f78
    42a8:	07 dc       	bis	r12,	r7	;
    42aa:	1c 41 02 00 	mov	2(r1),	r12	;
    42ae:	b0 12 ee 4e 	call	#20206		;#0x4eee
    42b2:	0a 4c       	mov	r12,	r10	;
    42b4:	0c 48       	mov	r8,	r12	;
    42b6:	b0 12 78 4f 	call	#20344		;#0x4f78
    42ba:	0a dc       	bis	r12,	r10	;
    42bc:	04 47       	mov	r7,	r4	;
    42be:	34 f0 00 ff 	and	#-256,	r4	;#0xff00
    42c2:	3a f0 00 ff 	and	#-256,	r10	;#0xff00
    42c6:	0c 48       	mov	r8,	r12	;
    42c8:	b0 12 78 4f 	call	#20344		;#0x4f78
    42cc:	08 4c       	mov	r12,	r8	;
    42ce:	1c 41 02 00 	mov	2(r1),	r12	;
    42d2:	b0 12 ee 4e 	call	#20206		;#0x4eee
    42d6:	08 dc       	bis	r12,	r8	;
    42d8:	78 f0 ff 00 	and.b	#255,	r8	;#0x00ff
    42dc:	0c 47       	mov	r7,	r12	;
    42de:	7c f0 ff 00 	and.b	#255,	r12	;#0x00ff
    42e2:	04 d8       	bis	r8,	r4	;
    42e4:	86 44 fc ff 	mov	r4,	-4(r6)	; 0xfffc
    42e8:	0a dc       	bis	r12,	r10	;
    42ea:	86 4a fe ff 	mov	r10,	-2(r6)	; 0xfffe
    42ee:	26 91       	cmp	@r1,	r6	;
    42f0:	cd 23       	jnz	$-100    	;abs 0x428c
    42f2:	0a 41       	mov	r1,	r10	;
    42f4:	3a 50 4e 00 	add	#78,	r10	;#0x004e
    42f8:	0c 41       	mov	r1,	r12	;
    42fa:	3c 50 0e 01 	add	#270,	r12	;#0x010e
    42fe:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c

00004302 <.L17>:
    4302:	16 4a 38 00 	mov	56(r10),r6	;0x00038
    4306:	17 4a 3a 00 	mov	58(r10),r7	;0x0003a
    430a:	91 4a 24 00 	mov	36(r10),6(r1)	;0x00024
    430e:	06 00 
    4310:	91 4a 26 00 	mov	38(r10),10(r1)	;0x00026, 0x000a
    4314:	0a 00 
    4316:	91 4a 04 00 	mov	4(r10),	2(r1)	;
    431a:	02 00 
    431c:	91 4a 06 00 	mov	6(r10),	4(r1)	;
    4320:	04 00 
    4322:	05 46       	mov	r6,	r5	;
    4324:	12 c3       	clrc			
    4326:	05 10       	rrc	r5		;
    4328:	0c 47       	mov	r7,	r12	;
    432a:	b0 12 e0 4e 	call	#20192		;#0x4ee0
    432e:	05 dc       	bis	r12,	r5	;
    4330:	81 45 08 00 	mov	r5,	8(r1)	;
    4334:	04 47       	mov	r7,	r4	;
    4336:	12 c3       	clrc			
    4338:	04 10       	rrc	r4		;
    433a:	0c 46       	mov	r6,	r12	;
    433c:	b0 12 e0 4e 	call	#20192		;#0x4ee0
    4340:	04 dc       	bis	r12,	r4	;
    4342:	05 46       	mov	r6,	r5	;
    4344:	12 c3       	clrc			
    4346:	05 10       	rrc	r5		;
    4348:	12 c3       	clrc			
    434a:	05 10       	rrc	r5		;
    434c:	12 c3       	clrc			
    434e:	05 10       	rrc	r5		;
    4350:	0c 47       	mov	r7,	r12	;
    4352:	b0 12 e4 4e 	call	#20196		;#0x4ee4
    4356:	05 dc       	bis	r12,	r5	;
    4358:	08 47       	mov	r7,	r8	;
    435a:	12 c3       	clrc			
    435c:	08 10       	rrc	r8		;
    435e:	12 c3       	clrc			
    4360:	08 10       	rrc	r8		;
    4362:	12 c3       	clrc			
    4364:	08 10       	rrc	r8		;
    4366:	0c 46       	mov	r6,	r12	;
    4368:	b0 12 e4 4e 	call	#20196		;#0x4ee4
    436c:	08 dc       	bis	r12,	r8	;
    436e:	04 e8       	xor	r8,	r4	;
    4370:	15 e1 08 00 	xor	8(r1),	r5	;
    4374:	0c 46       	mov	r6,	r12	;
    4376:	0d 47       	mov	r7,	r13	;
    4378:	b0 12 b8 4f 	call	#20408		;#0x4fb8
    437c:	04 ec       	xor	r12,	r4	;
    437e:	05 ed       	xor	r13,	r5	;
    4380:	1e 41 06 00 	mov	6(r1),	r14	;
    4384:	3e 5a       	add	@r10+,	r14	;
    4386:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    438a:	3f 6a       	addc	@r10+,	r15	;
    438c:	0e 54       	add	r4,	r14	;
    438e:	81 4e 06 00 	mov	r14,	6(r1)	;
    4392:	07 45       	mov	r5,	r7	;
    4394:	07 6f       	addc	r15,	r7	;
    4396:	1c 41 04 00 	mov	4(r1),	r12	;
    439a:	b0 12 ec 4e 	call	#20204		;#0x4eec
    439e:	05 4c       	mov	r12,	r5	;
    43a0:	1c 41 02 00 	mov	2(r1),	r12	;
    43a4:	b0 12 7c 4f 	call	#20348		;#0x4f7c
    43a8:	05 dc       	bis	r12,	r5	;
    43aa:	1c 41 02 00 	mov	2(r1),	r12	;
    43ae:	b0 12 ec 4e 	call	#20204		;#0x4eec
    43b2:	08 4c       	mov	r12,	r8	;
    43b4:	1c 41 04 00 	mov	4(r1),	r12	;
    43b8:	b0 12 7c 4f 	call	#20348		;#0x4f7c
    43bc:	08 dc       	bis	r12,	r8	;
    43be:	14 41 02 00 	mov	2(r1),	r4	;
    43c2:	12 c3       	clrc			
    43c4:	04 10       	rrc	r4		;
    43c6:	12 c3       	clrc			
    43c8:	04 10       	rrc	r4		;
    43ca:	1c 41 04 00 	mov	4(r1),	r12	;
    43ce:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    43d2:	04 dc       	bis	r12,	r4	;
    43d4:	16 41 04 00 	mov	4(r1),	r6	;
    43d8:	12 c3       	clrc			
    43da:	06 10       	rrc	r6		;
    43dc:	12 c3       	clrc			
    43de:	06 10       	rrc	r6		;
    43e0:	1c 41 02 00 	mov	2(r1),	r12	;
    43e4:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    43e8:	06 dc       	bis	r12,	r6	;
    43ea:	05 e6       	xor	r6,	r5	;
    43ec:	08 e4       	xor	r4,	r8	;
    43ee:	1c 41 02 00 	mov	2(r1),	r12	;
    43f2:	1d 41 04 00 	mov	4(r1),	r13	;
    43f6:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    43fa:	05 ec       	xor	r12,	r5	;
    43fc:	08 ed       	xor	r13,	r8	;
    43fe:	15 51 06 00 	add	6(r1),	r5	;
    4402:	8a 45 3c 00 	mov	r5,	60(r10)	; 0x003c
    4406:	07 68       	addc	r8,	r7	;
    4408:	8a 47 3e 00 	mov	r7,	62(r10)	; 0x003e
    440c:	1a 91 0c 00 	cmp	12(r1),	r10	;0x0000c
    4410:	78 23       	jnz	$-270    	;abs 0x4302
    4412:	1d 41 26 00 	mov	38(r1),	r13	;0x00026
    4416:	91 4d 08 00 	mov	8(r13),	46(r1)	; 0x002e
    441a:	2e 00 
    441c:	91 4d 0a 00 	mov	10(r13),62(r1)	;0x0000a, 0x003e
    4420:	3e 00 
    4422:	91 4d 0c 00 	mov	12(r13),48(r1)	;0x0000c, 0x0030
    4426:	30 00 
    4428:	91 4d 0e 00 	mov	14(r13),64(r1)	;0x0000e, 0x0040
    442c:	40 00 
    442e:	91 4d 10 00 	mov	16(r13),50(r1)	;0x00010, 0x0032
    4432:	32 00 
    4434:	91 4d 12 00 	mov	18(r13),66(r1)	;0x00012, 0x0042
    4438:	42 00 
    443a:	91 4d 14 00 	mov	20(r13),52(r1)	;0x00014, 0x0034
    443e:	34 00 
    4440:	91 4d 16 00 	mov	22(r13),68(r1)	;0x00016, 0x0044
    4444:	44 00 
    4446:	91 4d 18 00 	mov	24(r13),54(r1)	;0x00018, 0x0036
    444a:	36 00 
    444c:	91 4d 1a 00 	mov	26(r13),70(r1)	;0x0001a, 0x0046
    4450:	46 00 
    4452:	91 4d 1c 00 	mov	28(r13),56(r1)	;0x0001c, 0x0038
    4456:	38 00 
    4458:	91 4d 1e 00 	mov	30(r13),72(r1)	;0x0001e, 0x0048
    445c:	48 00 
    445e:	91 4d 20 00 	mov	32(r13),58(r1)	;0x00020, 0x003a
    4462:	3a 00 
    4464:	91 4d 22 00 	mov	34(r13),74(r1)	;0x00022, 0x004a
    4468:	4a 00 
    446a:	91 4d 24 00 	mov	36(r13),60(r1)	;0x00024, 0x003c
    446e:	3c 00 
    4470:	91 4d 26 00 	mov	38(r13),76(r1)	;0x00026, 0x004c
    4474:	4c 00 
    4476:	91 41 34 00 	mov	52(r1),	4(r1)	;0x00034
    447a:	04 00 
    447c:	91 41 44 00 	mov	68(r1),	22(r1)	;0x00044, 0x0016
    4480:	16 00 
    4482:	91 41 32 00 	mov	50(r1),	6(r1)	;0x00032
    4486:	06 00 
    4488:	91 41 42 00 	mov	66(r1),	24(r1)	;0x00042, 0x0018
    448c:	18 00 
    448e:	91 41 30 00 	mov	48(r1),	8(r1)	;0x00030
    4492:	08 00 
    4494:	91 41 40 00 	mov	64(r1),	26(r1)	;0x00040, 0x001a
    4498:	1a 00 
    449a:	91 41 2e 00 	mov	46(r1),	10(r1)	;0x0002e, 0x000a
    449e:	0a 00 
    44a0:	91 41 3e 00 	mov	62(r1),	28(r1)	;0x0003e, 0x001c
    44a4:	1c 00 
    44a6:	91 41 3a 00 	mov	58(r1),	16(r1)	;0x0003a, 0x0010
    44aa:	10 00 
    44ac:	91 41 4a 00 	mov	74(r1),	32(r1)	;0x0004a, 0x0020
    44b0:	20 00 
    44b2:	91 41 38 00 	mov	56(r1),	18(r1)	;0x00038, 0x0012
    44b6:	12 00 
    44b8:	91 41 48 00 	mov	72(r1),	34(r1)	;0x00048, 0x0022
    44bc:	22 00 
    44be:	91 41 3c 00 	mov	60(r1),	14(r1)	;0x0003c, 0x000e
    44c2:	0e 00 
    44c4:	91 41 4c 00 	mov	76(r1),	30(r1)	;0x0004c, 0x001e
    44c8:	1e 00 
    44ca:	91 41 36 00 	mov	54(r1),	20(r1)	;0x00036, 0x0014
    44ce:	14 00 
    44d0:	91 41 46 00 	mov	70(r1),	36(r1)	;0x00046, 0x0024
    44d4:	24 00 
    44d6:	0e 41       	mov	r1,	r14	;
    44d8:	3e 50 4e 00 	add	#78,	r14	;#0x004e
    44dc:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    44e0:	b1 40 64 50 	mov	#20580,	2(r1)	;#0x5064
    44e4:	02 00 

000044e6 <.L18>:
    44e6:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    44ea:	b0 12 ea 4e 	call	#20202		;#0x4eea
    44ee:	05 4c       	mov	r12,	r5	;
    44f0:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    44f4:	b0 12 80 4f 	call	#20352		;#0x4f80
    44f8:	05 dc       	bis	r12,	r5	;
    44fa:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    44fe:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4502:	08 4c       	mov	r12,	r8	;
    4504:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    4508:	b0 12 80 4f 	call	#20352		;#0x4f80
    450c:	08 dc       	bis	r12,	r8	;
    450e:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    4512:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    4516:	0a 4c       	mov	r12,	r10	;
    4518:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    451c:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    4520:	0a dc       	bis	r12,	r10	;
    4522:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4526:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    452a:	07 4c       	mov	r12,	r7	;
    452c:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    4530:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    4534:	0c d7       	bis	r7,	r12	;
    4536:	0a e5       	xor	r5,	r10	;
    4538:	08 ec       	xor	r12,	r8	;
    453a:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    453e:	b0 12 74 4f 	call	#20340		;#0x4f74
    4542:	07 4c       	mov	r12,	r7	;
    4544:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    4548:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    454c:	07 dc       	bis	r12,	r7	;
    454e:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    4552:	b0 12 74 4f 	call	#20340		;#0x4f74
    4556:	06 4c       	mov	r12,	r6	;
    4558:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    455c:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    4560:	0c d6       	bis	r6,	r12	;
    4562:	0a ec       	xor	r12,	r10	;
    4564:	08 e7       	xor	r7,	r8	;
    4566:	1f 41 02 00 	mov	2(r1),	r15	;
    456a:	2d 4f       	mov	@r15,	r13	;
    456c:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    4570:	2d 5f       	add	@r15,	r13	;
    4572:	1c 41 02 00 	mov	2(r1),	r12	;
    4576:	17 4c 02 00 	mov	2(r12),	r7	;
    457a:	17 6f 02 00 	addc	2(r15),	r7	;
    457e:	0a 5d       	add	r13,	r10	;
    4580:	08 67       	addc	r7,	r8	;
    4582:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    4586:	1d e1 10 00 	xor	16(r1),	r13	;0x00010
    458a:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    458e:	17 e1 20 00 	xor	32(r1),	r7	;0x00020
    4592:	1d f1 14 00 	and	20(r1),	r13	;0x00014
    4596:	17 f1 24 00 	and	36(r1),	r7	;0x00024
    459a:	1d e1 10 00 	xor	16(r1),	r13	;0x00010
    459e:	17 e1 20 00 	xor	32(r1),	r7	;0x00020
    45a2:	0a 5d       	add	r13,	r10	;
    45a4:	08 67       	addc	r7,	r8	;
    45a6:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    45aa:	18 61 1e 00 	addc	30(r1),	r8	;0x0001e
    45ae:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    45b2:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    45b6:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    45ba:	12 c3       	clrc			
    45bc:	0d 10       	rrc	r13		;
    45be:	12 c3       	clrc			
    45c0:	0d 10       	rrc	r13		;
    45c2:	05 4c       	mov	r12,	r5	;
    45c4:	05 dd       	bis	r13,	r5	;
    45c6:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    45ca:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    45ce:	1d 41 1c 00 	mov	28(r1),	r13	;0x0001c
    45d2:	12 c3       	clrc			
    45d4:	0d 10       	rrc	r13		;
    45d6:	12 c3       	clrc			
    45d8:	0d 10       	rrc	r13		;
    45da:	07 4c       	mov	r12,	r7	;
    45dc:	07 dd       	bis	r13,	r7	;
    45de:	14 41 1c 00 	mov	28(r1),	r4	;0x0001c
    45e2:	04 54       	rla	r4		;
    45e4:	04 54       	rla	r4		;
    45e6:	04 54       	rla	r4		;
    45e8:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    45ec:	b0 12 64 4f 	call	#20324		;#0x4f64
    45f0:	04 dc       	bis	r12,	r4	;
    45f2:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    45f6:	06 56       	rla	r6		;
    45f8:	06 56       	rla	r6		;
    45fa:	06 56       	rla	r6		;
    45fc:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4600:	b0 12 64 4f 	call	#20324		;#0x4f64
    4604:	06 dc       	bis	r12,	r6	;
    4606:	04 e5       	xor	r5,	r4	;
    4608:	06 e7       	xor	r7,	r6	;
    460a:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    460e:	b0 12 80 4f 	call	#20352		;#0x4f80
    4612:	05 4c       	mov	r12,	r5	;
    4614:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4618:	b0 12 ea 4e 	call	#20202		;#0x4eea
    461c:	05 dc       	bis	r12,	r5	;
    461e:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4622:	b0 12 80 4f 	call	#20352		;#0x4f80
    4626:	07 4c       	mov	r12,	r7	;
    4628:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    462c:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4630:	0c d7       	bis	r7,	r12	;
    4632:	04 ec       	xor	r12,	r4	;
    4634:	06 e5       	xor	r5,	r6	;
    4636:	1d 41 08 00 	mov	8(r1),	r13	;
    463a:	1d d1 06 00 	bis	6(r1),	r13	;
    463e:	15 41 1a 00 	mov	26(r1),	r5	;0x0001a
    4642:	15 d1 18 00 	bis	24(r1),	r5	;0x00018
    4646:	1d f1 0a 00 	and	10(r1),	r13	;0x0000a
    464a:	15 f1 1c 00 	and	28(r1),	r5	;0x0001c
    464e:	17 41 08 00 	mov	8(r1),	r7	;
    4652:	17 f1 06 00 	and	6(r1),	r7	;
    4656:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    465a:	1e f1 18 00 	and	24(r1),	r14	;0x00018
    465e:	07 dd       	bis	r13,	r7	;
    4660:	05 de       	bis	r14,	r5	;
    4662:	04 57       	add	r7,	r4	;
    4664:	06 65       	addc	r5,	r6	;
    4666:	1d 41 04 00 	mov	4(r1),	r13	;
    466a:	0d 5a       	add	r10,	r13	;
    466c:	81 4d 0e 00 	mov	r13,	14(r1)	; 0x000e
    4670:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    4674:	0e 68       	addc	r8,	r14	;
    4676:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    467a:	0a 54       	add	r4,	r10	;
    467c:	81 4a 04 00 	mov	r10,	4(r1)	;
    4680:	08 66       	addc	r6,	r8	;
    4682:	81 48 16 00 	mov	r8,	22(r1)	; 0x0016
    4686:	1f 41 02 00 	mov	2(r1),	r15	;
    468a:	1a 4f 04 00 	mov	4(r15),	r10	;
    468e:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    4692:	1a 5f 04 00 	add	4(r15),	r10	;
    4696:	1c 41 02 00 	mov	2(r1),	r12	;
    469a:	15 4c 06 00 	mov	6(r12),	r5	;
    469e:	15 6f 06 00 	addc	6(r15),	r5	;
    46a2:	1a 51 10 00 	add	16(r1),	r10	;0x00010
    46a6:	15 61 20 00 	addc	32(r1),	r5	;0x00020
    46aa:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    46ae:	1d e1 12 00 	xor	18(r1),	r13	;0x00012
    46b2:	17 41 24 00 	mov	36(r1),	r7	;0x00024
    46b6:	17 e1 22 00 	xor	34(r1),	r7	;0x00022
    46ba:	1d f1 0e 00 	and	14(r1),	r13	;0x0000e
    46be:	07 fe       	and	r14,	r7	;
    46c0:	1d e1 12 00 	xor	18(r1),	r13	;0x00012
    46c4:	17 e1 22 00 	xor	34(r1),	r7	;0x00022
    46c8:	04 4a       	mov	r10,	r4	;
    46ca:	04 5d       	add	r13,	r4	;
    46cc:	05 67       	addc	r7,	r5	;
    46ce:	0c 4e       	mov	r14,	r12	;
    46d0:	b0 12 ea 4e 	call	#20202		;#0x4eea
    46d4:	0a 4c       	mov	r12,	r10	;
    46d6:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    46da:	b0 12 80 4f 	call	#20352		;#0x4f80
    46de:	0a dc       	bis	r12,	r10	;
    46e0:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    46e4:	b0 12 ea 4e 	call	#20202		;#0x4eea
    46e8:	07 4c       	mov	r12,	r7	;
    46ea:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    46ee:	b0 12 80 4f 	call	#20352		;#0x4f80
    46f2:	07 dc       	bis	r12,	r7	;
    46f4:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    46f8:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    46fc:	08 4c       	mov	r12,	r8	;
    46fe:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    4702:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    4706:	08 dc       	bis	r12,	r8	;
    4708:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    470c:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    4710:	06 4c       	mov	r12,	r6	;
    4712:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4716:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    471a:	0c d6       	bis	r6,	r12	;
    471c:	08 ea       	xor	r10,	r8	;
    471e:	07 ec       	xor	r12,	r7	;
    4720:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    4724:	b0 12 74 4f 	call	#20340		;#0x4f74
    4728:	06 4c       	mov	r12,	r6	;
    472a:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    472e:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    4732:	06 dc       	bis	r12,	r6	;
    4734:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4738:	b0 12 74 4f 	call	#20340		;#0x4f74
    473c:	0a 4c       	mov	r12,	r10	;
    473e:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    4742:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    4746:	0a dc       	bis	r12,	r10	;
    4748:	0a e8       	xor	r8,	r10	;
    474a:	07 e6       	xor	r6,	r7	;
    474c:	0a 54       	add	r4,	r10	;
    474e:	05 67       	addc	r7,	r5	;
    4750:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4754:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    4758:	1d 41 04 00 	mov	4(r1),	r13	;
    475c:	12 c3       	clrc			
    475e:	0d 10       	rrc	r13		;
    4760:	12 c3       	clrc			
    4762:	0d 10       	rrc	r13		;
    4764:	06 4c       	mov	r12,	r6	;
    4766:	06 dd       	bis	r13,	r6	;
    4768:	1c 41 04 00 	mov	4(r1),	r12	;
    476c:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    4770:	1d 41 16 00 	mov	22(r1),	r13	;0x00016
    4774:	12 c3       	clrc			
    4776:	0d 10       	rrc	r13		;
    4778:	12 c3       	clrc			
    477a:	0d 10       	rrc	r13		;
    477c:	08 4c       	mov	r12,	r8	;
    477e:	08 dd       	bis	r13,	r8	;
    4780:	14 41 16 00 	mov	22(r1),	r4	;0x00016
    4784:	04 54       	rla	r4		;
    4786:	04 54       	rla	r4		;
    4788:	04 54       	rla	r4		;
    478a:	1c 41 04 00 	mov	4(r1),	r12	;
    478e:	b0 12 64 4f 	call	#20324		;#0x4f64
    4792:	04 dc       	bis	r12,	r4	;
    4794:	17 41 04 00 	mov	4(r1),	r7	;
    4798:	07 57       	rla	r7		;
    479a:	07 57       	rla	r7		;
    479c:	07 57       	rla	r7		;
    479e:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    47a2:	b0 12 64 4f 	call	#20324		;#0x4f64
    47a6:	07 dc       	bis	r12,	r7	;
    47a8:	04 e6       	xor	r6,	r4	;
    47aa:	07 e8       	xor	r8,	r7	;
    47ac:	1c 41 04 00 	mov	4(r1),	r12	;
    47b0:	b0 12 80 4f 	call	#20352		;#0x4f80
    47b4:	06 4c       	mov	r12,	r6	;
    47b6:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    47ba:	b0 12 ea 4e 	call	#20202		;#0x4eea
    47be:	06 dc       	bis	r12,	r6	;
    47c0:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    47c4:	b0 12 80 4f 	call	#20352		;#0x4f80
    47c8:	08 4c       	mov	r12,	r8	;
    47ca:	1c 41 04 00 	mov	4(r1),	r12	;
    47ce:	b0 12 ea 4e 	call	#20202		;#0x4eea
    47d2:	0c d8       	bis	r8,	r12	;
    47d4:	04 ec       	xor	r12,	r4	;
    47d6:	07 e6       	xor	r6,	r7	;
    47d8:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    47dc:	1d d1 08 00 	bis	8(r1),	r13	;
    47e0:	16 41 1c 00 	mov	28(r1),	r6	;0x0001c
    47e4:	16 d1 1a 00 	bis	26(r1),	r6	;0x0001a
    47e8:	1d f1 04 00 	and	4(r1),	r13	;
    47ec:	16 f1 16 00 	and	22(r1),	r6	;0x00016
    47f0:	18 41 0a 00 	mov	10(r1),	r8	;0x0000a
    47f4:	18 f1 08 00 	and	8(r1),	r8	;
    47f8:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
    47fc:	1e f1 1a 00 	and	26(r1),	r14	;0x0001a
    4800:	08 dd       	bis	r13,	r8	;
    4802:	06 de       	bis	r14,	r6	;
    4804:	04 58       	add	r8,	r4	;
    4806:	07 66       	addc	r6,	r7	;
    4808:	1d 41 06 00 	mov	6(r1),	r13	;
    480c:	0d 5a       	add	r10,	r13	;
    480e:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    4812:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    4816:	0e 65       	addc	r5,	r14	;
    4818:	81 4e 20 00 	mov	r14,	32(r1)	; 0x0020
    481c:	0a 54       	add	r4,	r10	;
    481e:	81 4a 06 00 	mov	r10,	6(r1)	;
    4822:	05 67       	addc	r7,	r5	;
    4824:	81 45 18 00 	mov	r5,	24(r1)	; 0x0018
    4828:	1f 41 02 00 	mov	2(r1),	r15	;
    482c:	1a 4f 08 00 	mov	8(r15),	r10	;
    4830:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    4834:	1a 5f 08 00 	add	8(r15),	r10	;
    4838:	1c 41 02 00 	mov	2(r1),	r12	;
    483c:	15 4c 0a 00 	mov	10(r12),r5	;0x0000a
    4840:	15 6f 0a 00 	addc	10(r15),r5	;0x0000a
    4844:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    4848:	15 61 22 00 	addc	34(r1),	r5	;0x00022
    484c:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    4850:	1d e1 14 00 	xor	20(r1),	r13	;0x00014
    4854:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    4858:	18 e1 24 00 	xor	36(r1),	r8	;0x00024
    485c:	1d f1 10 00 	and	16(r1),	r13	;0x00010
    4860:	08 fe       	and	r14,	r8	;
    4862:	1d e1 14 00 	xor	20(r1),	r13	;0x00014
    4866:	18 e1 24 00 	xor	36(r1),	r8	;0x00024
    486a:	04 4a       	mov	r10,	r4	;
    486c:	04 5d       	add	r13,	r4	;
    486e:	05 68       	addc	r8,	r5	;
    4870:	0c 4e       	mov	r14,	r12	;
    4872:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4876:	0a 4c       	mov	r12,	r10	;
    4878:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    487c:	b0 12 80 4f 	call	#20352		;#0x4f80
    4880:	0a dc       	bis	r12,	r10	;
    4882:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    4886:	b0 12 ea 4e 	call	#20202		;#0x4eea
    488a:	08 4c       	mov	r12,	r8	;
    488c:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    4890:	b0 12 80 4f 	call	#20352		;#0x4f80
    4894:	08 dc       	bis	r12,	r8	;
    4896:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    489a:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    489e:	06 4c       	mov	r12,	r6	;
    48a0:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    48a4:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    48a8:	06 dc       	bis	r12,	r6	;
    48aa:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    48ae:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    48b2:	07 4c       	mov	r12,	r7	;
    48b4:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    48b8:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    48bc:	0c d7       	bis	r7,	r12	;
    48be:	06 ea       	xor	r10,	r6	;
    48c0:	08 ec       	xor	r12,	r8	;
    48c2:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    48c6:	b0 12 74 4f 	call	#20340		;#0x4f74
    48ca:	07 4c       	mov	r12,	r7	;
    48cc:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    48d0:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    48d4:	07 dc       	bis	r12,	r7	;
    48d6:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    48da:	b0 12 74 4f 	call	#20340		;#0x4f74
    48de:	0a 4c       	mov	r12,	r10	;
    48e0:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    48e4:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    48e8:	0a dc       	bis	r12,	r10	;
    48ea:	0a e6       	xor	r6,	r10	;
    48ec:	08 e7       	xor	r7,	r8	;
    48ee:	0a 54       	add	r4,	r10	;
    48f0:	05 68       	addc	r8,	r5	;
    48f2:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    48f6:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    48fa:	1d 41 06 00 	mov	6(r1),	r13	;
    48fe:	12 c3       	clrc			
    4900:	0d 10       	rrc	r13		;
    4902:	12 c3       	clrc			
    4904:	0d 10       	rrc	r13		;
    4906:	06 4c       	mov	r12,	r6	;
    4908:	06 dd       	bis	r13,	r6	;
    490a:	1c 41 06 00 	mov	6(r1),	r12	;
    490e:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    4912:	1d 41 18 00 	mov	24(r1),	r13	;0x00018
    4916:	12 c3       	clrc			
    4918:	0d 10       	rrc	r13		;
    491a:	12 c3       	clrc			
    491c:	0d 10       	rrc	r13		;
    491e:	08 4c       	mov	r12,	r8	;
    4920:	08 dd       	bis	r13,	r8	;
    4922:	14 41 18 00 	mov	24(r1),	r4	;0x00018
    4926:	04 54       	rla	r4		;
    4928:	04 54       	rla	r4		;
    492a:	04 54       	rla	r4		;
    492c:	1c 41 06 00 	mov	6(r1),	r12	;
    4930:	b0 12 64 4f 	call	#20324		;#0x4f64
    4934:	04 dc       	bis	r12,	r4	;
    4936:	17 41 06 00 	mov	6(r1),	r7	;
    493a:	07 57       	rla	r7		;
    493c:	07 57       	rla	r7		;
    493e:	07 57       	rla	r7		;
    4940:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4944:	b0 12 64 4f 	call	#20324		;#0x4f64
    4948:	07 dc       	bis	r12,	r7	;
    494a:	04 e6       	xor	r6,	r4	;
    494c:	07 e8       	xor	r8,	r7	;
    494e:	1c 41 06 00 	mov	6(r1),	r12	;
    4952:	b0 12 80 4f 	call	#20352		;#0x4f80
    4956:	06 4c       	mov	r12,	r6	;
    4958:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    495c:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4960:	06 dc       	bis	r12,	r6	;
    4962:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4966:	b0 12 80 4f 	call	#20352		;#0x4f80
    496a:	08 4c       	mov	r12,	r8	;
    496c:	1c 41 06 00 	mov	6(r1),	r12	;
    4970:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4974:	0c d8       	bis	r8,	r12	;
    4976:	04 ec       	xor	r12,	r4	;
    4978:	07 e6       	xor	r6,	r7	;
    497a:	1d 41 04 00 	mov	4(r1),	r13	;
    497e:	1d d1 0a 00 	bis	10(r1),	r13	;0x0000a
    4982:	16 41 16 00 	mov	22(r1),	r6	;0x00016
    4986:	16 d1 1c 00 	bis	28(r1),	r6	;0x0001c
    498a:	1d f1 06 00 	and	6(r1),	r13	;
    498e:	16 f1 18 00 	and	24(r1),	r6	;0x00018
    4992:	18 41 04 00 	mov	4(r1),	r8	;
    4996:	18 f1 0a 00 	and	10(r1),	r8	;0x0000a
    499a:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    499e:	1e f1 1c 00 	and	28(r1),	r14	;0x0001c
    49a2:	08 dd       	bis	r13,	r8	;
    49a4:	06 de       	bis	r14,	r6	;
    49a6:	04 58       	add	r8,	r4	;
    49a8:	07 66       	addc	r6,	r7	;
    49aa:	1d 41 08 00 	mov	8(r1),	r13	;
    49ae:	0d 5a       	add	r10,	r13	;
    49b0:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    49b4:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    49b8:	0e 65       	addc	r5,	r14	;
    49ba:	81 4e 22 00 	mov	r14,	34(r1)	; 0x0022
    49be:	0a 54       	add	r4,	r10	;
    49c0:	81 4a 08 00 	mov	r10,	8(r1)	;
    49c4:	05 67       	addc	r7,	r5	;
    49c6:	81 45 1a 00 	mov	r5,	26(r1)	; 0x001a
    49ca:	b1 50 10 00 	add	#16,	2(r1)	;#0x0010
    49ce:	02 00 
    49d0:	b1 50 10 00 	add	#16,	12(r1)	;#0x0010, 0x000c
    49d4:	0c 00 
    49d6:	1f 41 02 00 	mov	2(r1),	r15	;
    49da:	1a 4f fc ff 	mov	-4(r15),r10	;
    49de:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    49e2:	1a 5f fc ff 	add	-4(r15),r10	;
    49e6:	1c 41 02 00 	mov	2(r1),	r12	;
    49ea:	15 4c fe ff 	mov	-2(r12),r5	;
    49ee:	15 6f fe ff 	addc	-2(r15),r5	;
    49f2:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    49f6:	15 61 24 00 	addc	36(r1),	r5	;0x00024
    49fa:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    49fe:	1d e1 10 00 	xor	16(r1),	r13	;0x00010
    4a02:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    4a06:	18 e1 20 00 	xor	32(r1),	r8	;0x00020
    4a0a:	1d f1 12 00 	and	18(r1),	r13	;0x00012
    4a0e:	08 fe       	and	r14,	r8	;
    4a10:	1d e1 0e 00 	xor	14(r1),	r13	;0x0000e
    4a14:	18 e1 1e 00 	xor	30(r1),	r8	;0x0001e
    4a18:	04 4a       	mov	r10,	r4	;
    4a1a:	04 5d       	add	r13,	r4	;
    4a1c:	05 68       	addc	r8,	r5	;
    4a1e:	0c 4e       	mov	r14,	r12	;
    4a20:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4a24:	0a 4c       	mov	r12,	r10	;
    4a26:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4a2a:	b0 12 80 4f 	call	#20352		;#0x4f80
    4a2e:	0a dc       	bis	r12,	r10	;
    4a30:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4a34:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4a38:	08 4c       	mov	r12,	r8	;
    4a3a:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4a3e:	b0 12 80 4f 	call	#20352		;#0x4f80
    4a42:	08 dc       	bis	r12,	r8	;
    4a44:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4a48:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    4a4c:	06 4c       	mov	r12,	r6	;
    4a4e:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4a52:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    4a56:	06 dc       	bis	r12,	r6	;
    4a58:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4a5c:	b0 12 f4 4e 	call	#20212		;#0x4ef4
    4a60:	07 4c       	mov	r12,	r7	;
    4a62:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4a66:	b0 12 6c 4f 	call	#20332		;#0x4f6c
    4a6a:	0c d7       	bis	r7,	r12	;
    4a6c:	06 ea       	xor	r10,	r6	;
    4a6e:	08 ec       	xor	r12,	r8	;
    4a70:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4a74:	b0 12 74 4f 	call	#20340		;#0x4f74
    4a78:	07 4c       	mov	r12,	r7	;
    4a7a:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4a7e:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    4a82:	07 dc       	bis	r12,	r7	;
    4a84:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4a88:	b0 12 74 4f 	call	#20340		;#0x4f74
    4a8c:	0a 4c       	mov	r12,	r10	;
    4a8e:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4a92:	b0 12 f0 4e 	call	#20208		;#0x4ef0
    4a96:	0a dc       	bis	r12,	r10	;
    4a98:	0a e6       	xor	r6,	r10	;
    4a9a:	08 e7       	xor	r7,	r8	;
    4a9c:	0a 54       	add	r4,	r10	;
    4a9e:	05 68       	addc	r8,	r5	;
    4aa0:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    4aa4:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    4aa8:	1d 41 08 00 	mov	8(r1),	r13	;
    4aac:	12 c3       	clrc			
    4aae:	0d 10       	rrc	r13		;
    4ab0:	12 c3       	clrc			
    4ab2:	0d 10       	rrc	r13		;
    4ab4:	06 4c       	mov	r12,	r6	;
    4ab6:	06 dd       	bis	r13,	r6	;
    4ab8:	1c 41 08 00 	mov	8(r1),	r12	;
    4abc:	b0 12 e2 4e 	call	#20194		;#0x4ee2
    4ac0:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4ac4:	12 c3       	clrc			
    4ac6:	0d 10       	rrc	r13		;
    4ac8:	12 c3       	clrc			
    4aca:	0d 10       	rrc	r13		;
    4acc:	08 4c       	mov	r12,	r8	;
    4ace:	08 dd       	bis	r13,	r8	;
    4ad0:	14 41 1a 00 	mov	26(r1),	r4	;0x0001a
    4ad4:	04 54       	rla	r4		;
    4ad6:	04 54       	rla	r4		;
    4ad8:	04 54       	rla	r4		;
    4ada:	1c 41 08 00 	mov	8(r1),	r12	;
    4ade:	b0 12 64 4f 	call	#20324		;#0x4f64
    4ae2:	04 dc       	bis	r12,	r4	;
    4ae4:	17 41 08 00 	mov	8(r1),	r7	;
    4ae8:	07 57       	rla	r7		;
    4aea:	07 57       	rla	r7		;
    4aec:	07 57       	rla	r7		;
    4aee:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    4af2:	b0 12 64 4f 	call	#20324		;#0x4f64
    4af6:	07 dc       	bis	r12,	r7	;
    4af8:	04 e6       	xor	r6,	r4	;
    4afa:	07 e8       	xor	r8,	r7	;
    4afc:	1c 41 08 00 	mov	8(r1),	r12	;
    4b00:	b0 12 80 4f 	call	#20352		;#0x4f80
    4b04:	06 4c       	mov	r12,	r6	;
    4b06:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    4b0a:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4b0e:	06 dc       	bis	r12,	r6	;
    4b10:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    4b14:	b0 12 80 4f 	call	#20352		;#0x4f80
    4b18:	08 4c       	mov	r12,	r8	;
    4b1a:	1c 41 08 00 	mov	8(r1),	r12	;
    4b1e:	b0 12 ea 4e 	call	#20202		;#0x4eea
    4b22:	0c d8       	bis	r8,	r12	;
    4b24:	04 ec       	xor	r12,	r4	;
    4b26:	07 e6       	xor	r6,	r7	;
    4b28:	1d 41 04 00 	mov	4(r1),	r13	;
    4b2c:	1d d1 06 00 	bis	6(r1),	r13	;
    4b30:	16 41 16 00 	mov	22(r1),	r6	;0x00016
    4b34:	16 d1 18 00 	bis	24(r1),	r6	;0x00018
    4b38:	1d f1 08 00 	and	8(r1),	r13	;
    4b3c:	16 f1 1a 00 	and	26(r1),	r6	;0x0001a
    4b40:	18 41 04 00 	mov	4(r1),	r8	;
    4b44:	18 f1 06 00 	and	6(r1),	r8	;
    4b48:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    4b4c:	1e f1 18 00 	and	24(r1),	r14	;0x00018
    4b50:	08 dd       	bis	r13,	r8	;
    4b52:	06 de       	bis	r14,	r6	;
    4b54:	04 58       	add	r8,	r4	;
    4b56:	07 66       	addc	r6,	r7	;
    4b58:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    4b5c:	0d 5a       	add	r10,	r13	;
    4b5e:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    4b62:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
    4b66:	0e 65       	addc	r5,	r14	;
    4b68:	81 4e 24 00 	mov	r14,	36(r1)	; 0x0024
    4b6c:	0a 54       	add	r4,	r10	;
    4b6e:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4b72:	05 67       	addc	r7,	r5	;
    4b74:	81 45 1c 00 	mov	r5,	28(r1)	; 0x001c
    4b78:	b1 90 64 51 	cmp	#20836,	2(r1)	;#0x5164
    4b7c:	02 00 
    4b7e:	02 24       	jz	$+6      	;abs 0x4b84
    4b80:	30 40 e6 44 	br	#0x44e6		;
    4b84:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    4b88:	0c 5a       	add	r10,	r12	;
    4b8a:	1f 41 26 00 	mov	38(r1),	r15	;0x00026
    4b8e:	8f 4c 08 00 	mov	r12,	8(r15)	;
    4b92:	1d 41 3e 00 	mov	62(r1),	r13	;0x0003e
    4b96:	0d 65       	addc	r5,	r13	;
    4b98:	8f 4d 0a 00 	mov	r13,	10(r15)	; 0x000a
    4b9c:	1e 41 30 00 	mov	48(r1),	r14	;0x00030
    4ba0:	1e 51 08 00 	add	8(r1),	r14	;
    4ba4:	8f 4e 0c 00 	mov	r14,	12(r15)	; 0x000c
    4ba8:	1c 41 40 00 	mov	64(r1),	r12	;0x00040
    4bac:	1c 61 1a 00 	addc	26(r1),	r12	;0x0001a
    4bb0:	8f 4c 0e 00 	mov	r12,	14(r15)	; 0x000e
    4bb4:	1d 41 32 00 	mov	50(r1),	r13	;0x00032
    4bb8:	1d 51 06 00 	add	6(r1),	r13	;
    4bbc:	8f 4d 10 00 	mov	r13,	16(r15)	; 0x0010
    4bc0:	1e 41 42 00 	mov	66(r1),	r14	;0x00042
    4bc4:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    4bc8:	8f 4e 12 00 	mov	r14,	18(r15)	; 0x0012
    4bcc:	1c 41 34 00 	mov	52(r1),	r12	;0x00034
    4bd0:	1c 51 04 00 	add	4(r1),	r12	;
    4bd4:	8f 4c 14 00 	mov	r12,	20(r15)	; 0x0014
    4bd8:	1d 41 44 00 	mov	68(r1),	r13	;0x00044
    4bdc:	1d 61 16 00 	addc	22(r1),	r13	;0x00016
    4be0:	8f 4d 16 00 	mov	r13,	22(r15)	; 0x0016
    4be4:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    4be8:	1e 51 14 00 	add	20(r1),	r14	;0x00014
    4bec:	8f 4e 18 00 	mov	r14,	24(r15)	; 0x0018
    4bf0:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    4bf4:	1c 61 24 00 	addc	36(r1),	r12	;0x00024
    4bf8:	8f 4c 1a 00 	mov	r12,	26(r15)	; 0x001a
    4bfc:	1d 41 38 00 	mov	56(r1),	r13	;0x00038
    4c00:	1d 51 12 00 	add	18(r1),	r13	;0x00012
    4c04:	8f 4d 1c 00 	mov	r13,	28(r15)	; 0x001c
    4c08:	1e 41 48 00 	mov	72(r1),	r14	;0x00048
    4c0c:	1e 61 22 00 	addc	34(r1),	r14	;0x00022
    4c10:	8f 4e 1e 00 	mov	r14,	30(r15)	; 0x001e
    4c14:	1c 41 3a 00 	mov	58(r1),	r12	;0x0003a
    4c18:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    4c1c:	8f 4c 20 00 	mov	r12,	32(r15)	; 0x0020
    4c20:	1d 41 4a 00 	mov	74(r1),	r13	;0x0004a
    4c24:	1d 61 20 00 	addc	32(r1),	r13	;0x00020
    4c28:	8f 4d 22 00 	mov	r13,	34(r15)	; 0x0022
    4c2c:	1e 41 3c 00 	mov	60(r1),	r14	;0x0003c
    4c30:	1e 51 0e 00 	add	14(r1),	r14	;0x0000e
    4c34:	8f 4e 24 00 	mov	r14,	36(r15)	; 0x0024
    4c38:	1c 41 4c 00 	mov	76(r1),	r12	;0x0004c
    4c3c:	1c 61 1e 00 	addc	30(r1),	r12	;0x0001e
    4c40:	8f 4c 26 00 	mov	r12,	38(r15)	; 0x0026
    4c44:	8f 43 28 00 	mov	#0,	40(r15)	;r3 As==00, 0x0028
    4c48:	8f 43 2a 00 	mov	#0,	42(r15)	;r3 As==00, 0x002a
    4c4c:	91 43 02 00 	mov	#1,	2(r1)	;r3 As==01
    4c50:	30 40 3e 42 	br	#0x423e		;

00004c54 <.L25>:
    4c54:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4c58:	09 20       	jnz	$+20     	;abs 0x4c6c

00004c5a <.L5>:
    4c5a:	31 50 4e 01 	add	#334,	r1	;#0x014e
    4c5e:	34 41       	pop	r4		;
    4c60:	35 41       	pop	r5		;
    4c62:	36 41       	pop	r6		;
    4c64:	37 41       	pop	r7		;
    4c66:	38 41       	pop	r8		;
    4c68:	3a 41       	pop	r10		;
    4c6a:	30 41       	ret			

00004c6c <.L26>:
    4c6c:	3c 40 36 01 	mov	#310,	r12	;#0x0136
    4c70:	b0 12 ae 40 	call	#16558		;#0x40ae
    4c74:	f2 3f       	jmp	$-26     	;abs 0x4c5a

00004c76 <sha256_final>:
    4c76:	0a 12       	push	r10		;
    4c78:	08 12       	push	r8		;
    4c7a:	07 12       	push	r7		;
    4c7c:	06 12       	push	r6		;
    4c7e:	05 12       	push	r5		;
    4c80:	04 12       	push	r4		;
    4c82:	31 80 18 00 	sub	#24,	r1	;#0x0018
    4c86:	04 4c       	mov	r12,	r4	;
    4c88:	05 4d       	mov	r13,	r5	;
    4c8a:	1c 4c 28 00 	mov	40(r12),r12	;0x00028
    4c8e:	1d 44 2a 00 	mov	42(r4),	r13	;0x0002a
    4c92:	7e 40 78 00 	mov.b	#120,	r14	;#0x0078
    4c96:	4f 43       	clr.b	r15		;
    4c98:	0e 8c       	sub	r12,	r14	;
    4c9a:	0f 7d       	subc	r13,	r15	;
    4c9c:	81 4e 04 00 	mov	r14,	4(r1)	;
    4ca0:	81 4f 06 00 	mov	r15,	6(r1)	;
    4ca4:	0f 93       	cmp	#0,	r15	;r3 As==00
    4ca6:	09 20       	jnz	$+20     	;abs 0x4cba
    4ca8:	1e 41 06 00 	mov	6(r1),	r14	;
    4cac:	0e 93       	cmp	#0,	r14	;r3 As==00
    4cae:	0e 20       	jnz	$+30     	;abs 0x4ccc
    4cb0:	7f 40 40 00 	mov.b	#64,	r15	;#0x0040
    4cb4:	1f 91 04 00 	cmp	4(r1),	r15	;
    4cb8:	09 2c       	jc	$+20     	;abs 0x4ccc

00004cba <.L32>:
    4cba:	7e 40 38 00 	mov.b	#56,	r14	;#0x0038
    4cbe:	4f 43       	clr.b	r15		;
    4cc0:	0e 8c       	sub	r12,	r14	;
    4cc2:	0f 7d       	subc	r13,	r15	;
    4cc4:	81 4e 04 00 	mov	r14,	4(r1)	;
    4cc8:	81 4f 06 00 	mov	r15,	6(r1)	;

00004ccc <.L28>:
    4ccc:	28 44       	mov	@r4,	r8	;
    4cce:	19 44 02 00 	mov	2(r4),	r9	;
    4cd2:	1a 44 04 00 	mov	4(r4),	r10	;
    4cd6:	1b 44 06 00 	mov	6(r4),	r11	;
    4cda:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4cde:	b0 12 04 50 	call	#20484		;#0x5004
    4ce2:	81 4d 02 00 	mov	r13,	2(r1)	;
    4ce6:	81 4c 00 00 	mov	r12,	0(r1)	;
    4cea:	1c 44 02 00 	mov	2(r4),	r12	;
    4cee:	b0 12 ee 4e 	call	#20206		;#0x4eee
    4cf2:	06 4c       	mov	r12,	r6	;
    4cf4:	0c 48       	mov	r8,	r12	;
    4cf6:	b0 12 78 4f 	call	#20344		;#0x4f78
    4cfa:	06 dc       	bis	r12,	r6	;
    4cfc:	0c 48       	mov	r8,	r12	;
    4cfe:	b0 12 ee 4e 	call	#20206		;#0x4eee
    4d02:	07 4c       	mov	r12,	r7	;
    4d04:	1c 44 02 00 	mov	2(r4),	r12	;
    4d08:	b0 12 78 4f 	call	#20344		;#0x4f78
    4d0c:	07 dc       	bis	r12,	r7	;
    4d0e:	0f 46       	mov	r6,	r15	;
    4d10:	3f f0 00 ff 	and	#-256,	r15	;#0xff00
    4d14:	81 4f 08 00 	mov	r15,	8(r1)	;
    4d18:	37 f0 00 ff 	and	#-256,	r7	;#0xff00
    4d1c:	1c 44 02 00 	mov	2(r4),	r12	;
    4d20:	b0 12 78 4f 	call	#20344		;#0x4f78
    4d24:	0a 4c       	mov	r12,	r10	;
    4d26:	0c 48       	mov	r8,	r12	;
    4d28:	b0 12 ee 4e 	call	#20206		;#0x4eee
    4d2c:	0a dc       	bis	r12,	r10	;
    4d2e:	7a f0 ff 00 	and.b	#255,	r10	;#0x00ff
    4d32:	76 f0 ff 00 	and.b	#255,	r6	;#0x00ff
    4d36:	06 d7       	bis	r7,	r6	;
    4d38:	18 41 08 00 	mov	8(r1),	r8	;
    4d3c:	08 da       	bis	r10,	r8	;
    4d3e:	09 46       	mov	r6,	r9	;
    4d40:	4a 43       	clr.b	r10		;
    4d42:	4b 43       	clr.b	r11		;
    4d44:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4d48:	b0 12 3e 4f 	call	#20286		;#0x4f3e
    4d4c:	81 4c 08 00 	mov	r12,	8(r1)	;
    4d50:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4d54:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    4d58:	81 4f 0e 00 	mov	r15,	14(r1)	; 0x000e
    4d5c:	1c 41 02 00 	mov	2(r1),	r12	;
    4d60:	b0 12 ee 4e 	call	#20206		;#0x4eee
    4d64:	06 4c       	mov	r12,	r6	;
    4d66:	2c 41       	mov	@r1,	r12	;
    4d68:	b0 12 78 4f 	call	#20344		;#0x4f78
    4d6c:	06 dc       	bis	r12,	r6	;
    4d6e:	2c 41       	mov	@r1,	r12	;
    4d70:	b0 12 ee 4e 	call	#20206		;#0x4eee
    4d74:	0a 4c       	mov	r12,	r10	;
    4d76:	1c 41 02 00 	mov	2(r1),	r12	;
    4d7a:	b0 12 78 4f 	call	#20344		;#0x4f78
    4d7e:	0a dc       	bis	r12,	r10	;
    4d80:	08 46       	mov	r6,	r8	;
    4d82:	38 f0 00 ff 	and	#-256,	r8	;#0xff00
    4d86:	3a f0 00 ff 	and	#-256,	r10	;#0xff00
    4d8a:	1c 41 02 00 	mov	2(r1),	r12	;
    4d8e:	b0 12 78 4f 	call	#20344		;#0x4f78
    4d92:	07 4c       	mov	r12,	r7	;
    4d94:	2c 41       	mov	@r1,	r12	;
    4d96:	b0 12 ee 4e 	call	#20206		;#0x4eee
    4d9a:	07 dc       	bis	r12,	r7	;
    4d9c:	77 f0 ff 00 	and.b	#255,	r7	;#0x00ff
    4da0:	76 f0 ff 00 	and.b	#255,	r6	;#0x00ff
    4da4:	06 da       	bis	r10,	r6	;
    4da6:	0d 48       	mov	r8,	r13	;
    4da8:	0d d7       	bis	r7,	r13	;
    4daa:	1d d1 08 00 	bis	8(r1),	r13	;
    4dae:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    4db2:	16 d1 0a 00 	bis	10(r1),	r6	;0x0000a
    4db6:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    4dba:	91 41 0c 00 	mov	12(r1),	20(r1)	;0x0000c, 0x0014
    4dbe:	14 00 
    4dc0:	91 41 0e 00 	mov	14(r1),	22(r1)	;0x0000e, 0x0016
    4dc4:	16 00 
    4dc6:	3a 40 56 41 	mov	#16726,	r10	;#0x4156
    4dca:	1e 41 04 00 	mov	4(r1),	r14	;
    4dce:	1f 41 06 00 	mov	6(r1),	r15	;
    4dd2:	3d 40 24 50 	mov	#20516,	r13	;#0x5024
    4dd6:	0c 44       	mov	r4,	r12	;
    4dd8:	8a 12       	call	r10		;
    4dda:	7e 42       	mov.b	#8,	r14	;r2 As==11
    4ddc:	4f 43       	clr.b	r15		;
    4dde:	0d 41       	mov	r1,	r13	;
    4de0:	3d 50 10 00 	add	#16,	r13	;#0x0010
    4de4:	0c 44       	mov	r4,	r12	;
    4de6:	8a 12       	call	r10		;
    4de8:	05 93       	cmp	#0,	r5	;r3 As==00
    4dea:	51 24       	jz	$+164    	;abs 0x4e8e
    4dec:	0a 44       	mov	r4,	r10	;
    4dee:	3a 52       	add	#8,	r10	;r2 As==11
    4df0:	08 45       	mov	r5,	r8	;
    4df2:	38 50 20 00 	add	#32,	r8	;#0x0020
    4df6:	76 40 18 00 	mov.b	#24,	r6	;#0x0018

00004dfa <.L31>:
    4dfa:	2c 4a       	mov	@r10,	r12	;
    4dfc:	1d 4a 02 00 	mov	2(r10),	r13	;
    4e00:	0e 46       	mov	r6,	r14	;
    4e02:	b0 12 fe 4f 	call	#20478		;#0x4ffe
    4e06:	c5 4c 00 00 	mov.b	r12,	0(r5)	;
    4e0a:	3c 4a       	mov	@r10+,	r12	;
    4e0c:	3d 4a       	mov	@r10+,	r13	;
    4e0e:	12 c3       	clrc			
    4e10:	0d 10       	rrc	r13		;
    4e12:	0c 10       	rrc	r12		;
    4e14:	12 c3       	clrc			
    4e16:	0d 10       	rrc	r13		;
    4e18:	0c 10       	rrc	r12		;
    4e1a:	12 c3       	clrc			
    4e1c:	0d 10       	rrc	r13		;
    4e1e:	0c 10       	rrc	r12		;
    4e20:	12 c3       	clrc			
    4e22:	0d 10       	rrc	r13		;
    4e24:	0c 10       	rrc	r12		;
    4e26:	12 c3       	clrc			
    4e28:	0d 10       	rrc	r13		;
    4e2a:	0c 10       	rrc	r12		;
    4e2c:	12 c3       	clrc			
    4e2e:	0d 10       	rrc	r13		;
    4e30:	0c 10       	rrc	r12		;
    4e32:	12 c3       	clrc			
    4e34:	0d 10       	rrc	r13		;
    4e36:	0c 10       	rrc	r12		;
    4e38:	12 c3       	clrc			
    4e3a:	0d 10       	rrc	r13		;
    4e3c:	0c 10       	rrc	r12		;
    4e3e:	12 c3       	clrc			
    4e40:	0d 10       	rrc	r13		;
    4e42:	0c 10       	rrc	r12		;
    4e44:	12 c3       	clrc			
    4e46:	0d 10       	rrc	r13		;
    4e48:	0c 10       	rrc	r12		;
    4e4a:	12 c3       	clrc			
    4e4c:	0d 10       	rrc	r13		;
    4e4e:	0c 10       	rrc	r12		;
    4e50:	12 c3       	clrc			
    4e52:	0d 10       	rrc	r13		;
    4e54:	0c 10       	rrc	r12		;
    4e56:	12 c3       	clrc			
    4e58:	0d 10       	rrc	r13		;
    4e5a:	0c 10       	rrc	r12		;
    4e5c:	12 c3       	clrc			
    4e5e:	0d 10       	rrc	r13		;
    4e60:	0c 10       	rrc	r12		;
    4e62:	12 c3       	clrc			
    4e64:	0d 10       	rrc	r13		;
    4e66:	0c 10       	rrc	r12		;
    4e68:	12 c3       	clrc			
    4e6a:	0d 10       	rrc	r13		;
    4e6c:	0c 10       	rrc	r12		;
    4e6e:	c5 4c 01 00 	mov.b	r12,	1(r5)	;
    4e72:	1c 4a fc ff 	mov	-4(r10),r12	;
    4e76:	1d 4a fe ff 	mov	-2(r10),r13	;
    4e7a:	b0 12 c4 4f 	call	#20420		;#0x4fc4
    4e7e:	c5 4c 02 00 	mov.b	r12,	2(r5)	;
    4e82:	d5 4a fc ff 	mov.b	-4(r10),3(r5)	;
    4e86:	03 00 
    4e88:	25 52       	add	#4,	r5	;r2 As==10
    4e8a:	05 98       	cmp	r8,	r5	;
    4e8c:	b6 23       	jnz	$-146    	;abs 0x4dfa

00004e8e <.L27>:
    4e8e:	31 50 18 00 	add	#24,	r1	;#0x0018
    4e92:	34 41       	pop	r4		;
    4e94:	35 41       	pop	r5		;
    4e96:	36 41       	pop	r6		;
    4e98:	37 41       	pop	r7		;
    4e9a:	38 41       	pop	r8		;
    4e9c:	3a 41       	pop	r10		;
    4e9e:	30 41       	ret			

00004ea0 <main>:
    4ea0:	b0 12 3a 40 	call	#16442		;#0x403a
    4ea4:	4c 43       	clr.b	r12		;
    4ea6:	30 41       	ret			

00004ea8 <getchar_uart>:
    4ea8:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4eac:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4eb0:	30 41       	ret			

00004eb2 <putchar_uart>:
    4eb2:	82 4c 06 00 	mov	r12,	&0x0006	;
    4eb6:	82 4d 08 00 	mov	r13,	&0x0008	;
    4eba:	30 41       	ret			

00004ebc <memcpy>:
    4ebc:	0f 4c       	mov	r12,	r15	;
    4ebe:	0e 5d       	add	r13,	r14	;

00004ec0 <.L2>:
    4ec0:	0d 9e       	cmp	r14,	r13	;
    4ec2:	01 20       	jnz	$+4      	;abs 0x4ec6

00004ec4 <.Loc.111.1>:
    4ec4:	30 41       	ret			

00004ec6 <.L3>:
    4ec6:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00004eca <.LVL4>:
    4eca:	1f 53       	inc	r15		;
    4ecc:	f9 3f       	jmp	$-12     	;abs 0x4ec0

00004ece <memset>:
    4ece:	0e 5c       	add	r12,	r14	;

00004ed0 <L0^A>:
    4ed0:	0f 4c       	mov	r12,	r15	;

00004ed2 <.L2>:
    4ed2:	0f 9e       	cmp	r14,	r15	;
    4ed4:	01 20       	jnz	$+4      	;abs 0x4ed8

00004ed6 <.Loc.104.1>:
    4ed6:	30 41       	ret			

00004ed8 <.L3>:
    4ed8:	1f 53       	inc	r15		;

00004eda <.LVL4>:
    4eda:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    4ede:	f9 3f       	jmp	$-12     	;abs 0x4ed2

00004ee0 <__mspabi_slli_15>:
    4ee0:	0c 5c       	rla	r12		;

00004ee2 <__mspabi_slli_14>:
    4ee2:	0c 5c       	rla	r12		;

00004ee4 <__mspabi_slli_13>:
    4ee4:	0c 5c       	rla	r12		;

00004ee6 <__mspabi_slli_12>:
    4ee6:	0c 5c       	rla	r12		;

00004ee8 <__mspabi_slli_11>:
    4ee8:	0c 5c       	rla	r12		;

00004eea <__mspabi_slli_10>:
    4eea:	0c 5c       	rla	r12		;

00004eec <__mspabi_slli_9>:
    4eec:	0c 5c       	rla	r12		;

00004eee <__mspabi_slli_8>:
    4eee:	0c 5c       	rla	r12		;

00004ef0 <__mspabi_slli_7>:
    4ef0:	0c 5c       	rla	r12		;

00004ef2 <__mspabi_slli_6>:
    4ef2:	0c 5c       	rla	r12		;

00004ef4 <__mspabi_slli_5>:
    4ef4:	0c 5c       	rla	r12		;

00004ef6 <__mspabi_slli_4>:
    4ef6:	0c 5c       	rla	r12		;

00004ef8 <__mspabi_slli_3>:
    4ef8:	0c 5c       	rla	r12		;

00004efa <__mspabi_slli_2>:
    4efa:	0c 5c       	rla	r12		;

00004efc <__mspabi_slli_1>:
    4efc:	0c 5c       	rla	r12		;
    4efe:	30 41       	ret			

00004f00 <__mspabi_slll_15>:
    4f00:	0c 5c       	rla	r12		;
    4f02:	0d 6d       	rlc	r13		;

00004f04 <__mspabi_slll_14>:
    4f04:	0c 5c       	rla	r12		;
    4f06:	0d 6d       	rlc	r13		;

00004f08 <__mspabi_slll_13>:
    4f08:	0c 5c       	rla	r12		;
    4f0a:	0d 6d       	rlc	r13		;

00004f0c <__mspabi_slll_12>:
    4f0c:	0c 5c       	rla	r12		;
    4f0e:	0d 6d       	rlc	r13		;

00004f10 <__mspabi_slll_11>:
    4f10:	0c 5c       	rla	r12		;
    4f12:	0d 6d       	rlc	r13		;

00004f14 <__mspabi_slll_10>:
    4f14:	0c 5c       	rla	r12		;
    4f16:	0d 6d       	rlc	r13		;

00004f18 <__mspabi_slll_9>:
    4f18:	0c 5c       	rla	r12		;
    4f1a:	0d 6d       	rlc	r13		;

00004f1c <__mspabi_slll_8>:
    4f1c:	0c 5c       	rla	r12		;
    4f1e:	0d 6d       	rlc	r13		;

00004f20 <__mspabi_slll_7>:
    4f20:	0c 5c       	rla	r12		;
    4f22:	0d 6d       	rlc	r13		;

00004f24 <__mspabi_slll_6>:
    4f24:	0c 5c       	rla	r12		;
    4f26:	0d 6d       	rlc	r13		;

00004f28 <__mspabi_slll_5>:
    4f28:	0c 5c       	rla	r12		;
    4f2a:	0d 6d       	rlc	r13		;

00004f2c <__mspabi_slll_4>:
    4f2c:	0c 5c       	rla	r12		;
    4f2e:	0d 6d       	rlc	r13		;

00004f30 <__mspabi_slll_3>:
    4f30:	0c 5c       	rla	r12		;
    4f32:	0d 6d       	rlc	r13		;

00004f34 <__mspabi_slll_2>:
    4f34:	0c 5c       	rla	r12		;
    4f36:	0d 6d       	rlc	r13		;

00004f38 <__mspabi_slll_1>:
    4f38:	0c 5c       	rla	r12		;
    4f3a:	0d 6d       	rlc	r13		;
    4f3c:	30 41       	ret			

00004f3e <__mspabi_sllll>:
    4f3e:	0f 4b       	mov	r11,	r15	;
    4f40:	0b 4c       	mov	r12,	r11	;
    4f42:	0e 4a       	mov	r10,	r14	;
    4f44:	0d 49       	mov	r9,	r13	;
    4f46:	0c 48       	mov	r8,	r12	;
    4f48:	0b 93       	cmp	#0,	r11	;r3 As==00
    4f4a:	01 20       	jnz	$+4      	;abs 0x4f4e
    4f4c:	30 41       	ret			

00004f4e <.L1^B3>:
    4f4e:	0c 5c       	rla	r12		;
    4f50:	0d 6d       	rlc	r13		;
    4f52:	0e 6e       	rlc	r14		;
    4f54:	0f 6f       	rlc	r15		;
    4f56:	3b 53       	add	#-1,	r11	;r3 As==11
    4f58:	fa 23       	jnz	$-10     	;abs 0x4f4e
    4f5a:	30 41       	ret			

00004f5c <__mspabi_srli_15>:
    4f5c:	12 c3       	clrc			
    4f5e:	0c 10       	rrc	r12		;

00004f60 <__mspabi_srli_14>:
    4f60:	12 c3       	clrc			
    4f62:	0c 10       	rrc	r12		;

00004f64 <__mspabi_srli_13>:
    4f64:	12 c3       	clrc			
    4f66:	0c 10       	rrc	r12		;

00004f68 <__mspabi_srli_12>:
    4f68:	12 c3       	clrc			
    4f6a:	0c 10       	rrc	r12		;

00004f6c <__mspabi_srli_11>:
    4f6c:	12 c3       	clrc			
    4f6e:	0c 10       	rrc	r12		;

00004f70 <__mspabi_srli_10>:
    4f70:	12 c3       	clrc			
    4f72:	0c 10       	rrc	r12		;

00004f74 <__mspabi_srli_9>:
    4f74:	12 c3       	clrc			
    4f76:	0c 10       	rrc	r12		;

00004f78 <__mspabi_srli_8>:
    4f78:	12 c3       	clrc			
    4f7a:	0c 10       	rrc	r12		;

00004f7c <__mspabi_srli_7>:
    4f7c:	12 c3       	clrc			
    4f7e:	0c 10       	rrc	r12		;

00004f80 <__mspabi_srli_6>:
    4f80:	12 c3       	clrc			
    4f82:	0c 10       	rrc	r12		;

00004f84 <__mspabi_srli_5>:
    4f84:	12 c3       	clrc			
    4f86:	0c 10       	rrc	r12		;

00004f88 <__mspabi_srli_4>:
    4f88:	12 c3       	clrc			
    4f8a:	0c 10       	rrc	r12		;

00004f8c <__mspabi_srli_3>:
    4f8c:	12 c3       	clrc			
    4f8e:	0c 10       	rrc	r12		;

00004f90 <__mspabi_srli_2>:
    4f90:	12 c3       	clrc			
    4f92:	0c 10       	rrc	r12		;

00004f94 <__mspabi_srli_1>:
    4f94:	12 c3       	clrc			
    4f96:	0c 10       	rrc	r12		;
    4f98:	30 41       	ret			

00004f9a <__mspabi_srll_15>:
    4f9a:	12 c3       	clrc			
    4f9c:	0d 10       	rrc	r13		;
    4f9e:	0c 10       	rrc	r12		;

00004fa0 <__mspabi_srll_14>:
    4fa0:	12 c3       	clrc			
    4fa2:	0d 10       	rrc	r13		;
    4fa4:	0c 10       	rrc	r12		;

00004fa6 <__mspabi_srll_13>:
    4fa6:	12 c3       	clrc			
    4fa8:	0d 10       	rrc	r13		;
    4faa:	0c 10       	rrc	r12		;

00004fac <__mspabi_srll_12>:
    4fac:	12 c3       	clrc			
    4fae:	0d 10       	rrc	r13		;
    4fb0:	0c 10       	rrc	r12		;

00004fb2 <__mspabi_srll_11>:
    4fb2:	12 c3       	clrc			
    4fb4:	0d 10       	rrc	r13		;
    4fb6:	0c 10       	rrc	r12		;

00004fb8 <__mspabi_srll_10>:
    4fb8:	12 c3       	clrc			
    4fba:	0d 10       	rrc	r13		;
    4fbc:	0c 10       	rrc	r12		;

00004fbe <__mspabi_srll_9>:
    4fbe:	12 c3       	clrc			
    4fc0:	0d 10       	rrc	r13		;
    4fc2:	0c 10       	rrc	r12		;

00004fc4 <__mspabi_srll_8>:
    4fc4:	12 c3       	clrc			
    4fc6:	0d 10       	rrc	r13		;
    4fc8:	0c 10       	rrc	r12		;

00004fca <__mspabi_srll_7>:
    4fca:	12 c3       	clrc			
    4fcc:	0d 10       	rrc	r13		;
    4fce:	0c 10       	rrc	r12		;

00004fd0 <__mspabi_srll_6>:
    4fd0:	12 c3       	clrc			
    4fd2:	0d 10       	rrc	r13		;
    4fd4:	0c 10       	rrc	r12		;

00004fd6 <__mspabi_srll_5>:
    4fd6:	12 c3       	clrc			
    4fd8:	0d 10       	rrc	r13		;
    4fda:	0c 10       	rrc	r12		;

00004fdc <__mspabi_srll_4>:
    4fdc:	12 c3       	clrc			
    4fde:	0d 10       	rrc	r13		;
    4fe0:	0c 10       	rrc	r12		;

00004fe2 <__mspabi_srll_3>:
    4fe2:	12 c3       	clrc			
    4fe4:	0d 10       	rrc	r13		;
    4fe6:	0c 10       	rrc	r12		;

00004fe8 <__mspabi_srll_2>:
    4fe8:	12 c3       	clrc			
    4fea:	0d 10       	rrc	r13		;
    4fec:	0c 10       	rrc	r12		;

00004fee <__mspabi_srll_1>:
    4fee:	12 c3       	clrc			
    4ff0:	0d 10       	rrc	r13		;
    4ff2:	0c 10       	rrc	r12		;
    4ff4:	30 41       	ret			

00004ff6 <.L1^B2>:
    4ff6:	3e 53       	add	#-1,	r14	;r3 As==11
    4ff8:	12 c3       	clrc			
    4ffa:	0d 10       	rrc	r13		;
    4ffc:	0c 10       	rrc	r12		;

00004ffe <__mspabi_srll>:
    4ffe:	0e 93       	cmp	#0,	r14	;r3 As==00
    5000:	fa 23       	jnz	$-10     	;abs 0x4ff6
    5002:	30 41       	ret			

00005004 <__mspabi_srlll>:
    5004:	0f 4b       	mov	r11,	r15	;
    5006:	0b 4c       	mov	r12,	r11	;
    5008:	0e 4a       	mov	r10,	r14	;
    500a:	0d 49       	mov	r9,	r13	;
    500c:	0c 48       	mov	r8,	r12	;
    500e:	0b 93       	cmp	#0,	r11	;r3 As==00
    5010:	01 20       	jnz	$+4      	;abs 0x5014
    5012:	30 41       	ret			

00005014 <.L1^B3>:
    5014:	12 c3       	clrc			
    5016:	0f 10       	rrc	r15		;
    5018:	0e 10       	rrc	r14		;
    501a:	0d 10       	rrc	r13		;
    501c:	0c 10       	rrc	r12		;
    501e:	3b 53       	add	#-1,	r11	;r3 As==11
    5020:	f9 23       	jnz	$-12     	;abs 0x5014
    5022:	30 41       	ret			

Disassembly of section .rodata:

00005024 <padding>:
    5024:	80 00 00 00 	mova	#0,	r0	;
	...

00005064 <K>:
    5064:	98 2f       	jc	$-206    	;abs 0x4f96
    5066:	8a 42 91 44 	mov	r2,	17553(r10); 0x4491
    506a:	37 71       	subc	@r1+,	r7	;
    506c:	cf fb c0 b5 	and.b	r11,	-19008(r15); 0xb5c0
    5070:	a5 db b5 e9 	bis	@r11,	-5707(r5); 0xe9b5
    5074:	5b c2 56 39 	bic.b	&0x3956,r11	;0x3956
    5078:	f1 11       	.word	0x11f1;	????
    507a:	f1 59 a4 82 	add.b	@r9+,	-32092(r1); 0x82a4
    507e:	3f 92       	cmp	#8,	r15	;r2 As==11
    5080:	d5 5e 1c ab 	add.b	-21732(r14),-21864(r5);0xffffab1c, 0xaa98
    5084:	98 aa 
    5086:	07 d8       	bis	r8,	r7	;
    5088:	01 5b       	add	r11,	r1	;
    508a:	83 12       	call	#0		;r3 As==00
    508c:	be 85 31 24 	sub	@r5+,	9265(r14); 0x2431
    5090:	c3 7d 0c 55 	subc.b	r13,	21772(r3); 0x550c
    5094:	74 5d       	add.b	@r13+,	r4	;
    5096:	be 72 fe b1 	subc	#8,	-19970(r14);r2 As==11, 0xb1fe
    509a:	de 80 a7 06 	sub.b	0x06a7,	-25636(r14);PC rel. 0x5743, 0x9bdc
    509e:	dc 9b 
    50a0:	74 f1       	and.b	@r1+,	r4	;
    50a2:	9b c1 c1 69 	bic	27073(r1),-7013(r11);0x069c1, 0xe49b
    50a6:	9b e4 
    50a8:	86 47 be ef 	mov	r7,	-4162(r6); 0xefbe
    50ac:	c6 9d c1 0f 	cmp.b	r13,	4033(r6); 0x0fc1
    50b0:	cc a1 0c 24 	dadd.b	r1,	9228(r12); 0x240c
    50b4:	6f 2c       	jc	$+224    	;abs 0x5194
    50b6:	e9 2d       	jc	$+980    	;abs 0x548a
    50b8:	aa 84 74 4a 	sub	@r4,	19060(r10); 0x4a74
    50bc:	dc a9 b0 5c 	dadd.b	23728(r9),-30502(r12);0x05cb0, 0x88da
    50c0:	da 88 
    50c2:	f9 76 52 51 	subc.b	@r6+,	20818(r9); 0x5152
    50c6:	3e 98       	cmp	@r8+,	r14	;
    50c8:	6d c6       	bic.b	@r6,	r13	;
    50ca:	31 a8       	dadd	@r8+,	r1	;
    50cc:	c8 27       	jz	$-110    	;abs 0x505e
    50ce:	
