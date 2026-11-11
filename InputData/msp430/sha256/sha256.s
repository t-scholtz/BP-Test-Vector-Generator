
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/sha256/sha256.elf:     file format elf32-msp430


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
    4038:	b0 12 84 40 	call	#16516		;#0x4084
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <memcpy>:
    4040:	0e 93       	cmp	#0,	r14	;r3 As==00
    4042:	07 24       	jz	$+16     	;abs 0x4052
    4044:	0f 4c       	mov	r12,	r15	;
    4046:	0e 5d       	add	r13,	r14	;

00004048 <.L3>:
    4048:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;
    404c:	1f 53       	inc	r15		;
    404e:	0d 9e       	cmp	r14,	r13	;
    4050:	fb 23       	jnz	$-8      	;abs 0x4048

00004052 <.L2>:
    4052:	30 41       	ret			

00004054 <memset>:
    4054:	0e 93       	cmp	#0,	r14	;r3 As==00
    4056:	07 24       	jz	$+16     	;abs 0x4066
    4058:	0e 5c       	add	r12,	r14	;
    405a:	0f 4c       	mov	r12,	r15	;

0000405c <.L14>:
    405c:	1f 53       	inc	r15		;
    405e:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    4062:	0e 9f       	cmp	r15,	r14	;
    4064:	fb 23       	jnz	$-8      	;abs 0x405c

00004066 <.L13>:
    4066:	30 41       	ret			

00004068 <print_hash>:
    4068:	0a 12       	push	r10		;
    406a:	07 12       	push	r7		;
    406c:	0a 4c       	mov	r12,	r10	;
    406e:	07 4c       	mov	r12,	r7	;
    4070:	37 50 20 00 	add	#32,	r7	;#0x0020

00004074 <.L2>:
    4074:	7c 4a       	mov.b	@r10+,	r12	;
    4076:	b0 12 2e 40 	call	#16430		;#0x402e
    407a:	0a 97       	cmp	r7,	r10	;
    407c:	fb 23       	jnz	$-8      	;abs 0x4074
    407e:	37 41       	pop	r7		;
    4080:	3a 41       	pop	r10		;
    4082:	30 41       	ret			

00004084 <benchmark_main>:
    4084:	0a 12       	push	r10		;
    4086:	07 12       	push	r7		;
    4088:	31 80 8c 01 	sub	#396,	r1	;#0x018c
    408c:	0a 41       	mov	r1,	r10	;
    408e:	07 41       	mov	r1,	r7	;
    4090:	37 50 00 01 	add	#256,	r7	;#0x0100

00004094 <.L5>:
    4094:	b0 12 24 40 	call	#16420		;#0x4024
    4098:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    409c:	1a 53       	inc	r10		;
    409e:	0a 97       	cmp	r7,	r10	;
    40a0:	f9 23       	jnz	$-12     	;abs 0x4094
    40a2:	0c 41       	mov	r1,	r12	;
    40a4:	3c 50 20 01 	add	#288,	r12	;#0x0120
    40a8:	b0 12 26 41 	call	#16678		;#0x4126
    40ac:	3a 40 68 40 	mov	#16488,	r10	;#0x4068
    40b0:	0c 41       	mov	r1,	r12	;
    40b2:	3c 50 00 01 	add	#256,	r12	;#0x0100
    40b6:	8a 12       	call	r10		;
    40b8:	3e 40 00 01 	mov	#256,	r14	;#0x0100
    40bc:	4f 43       	clr.b	r15		;
    40be:	0d 41       	mov	r1,	r13	;
    40c0:	0c 41       	mov	r1,	r12	;
    40c2:	3c 50 20 01 	add	#288,	r12	;#0x0120
    40c6:	b0 12 a0 41 	call	#16800		;#0x41a0
    40ca:	0c 41       	mov	r1,	r12	;
    40cc:	3c 50 00 01 	add	#256,	r12	;#0x0100
    40d0:	8a 12       	call	r10		;
    40d2:	0d 41       	mov	r1,	r13	;
    40d4:	3d 50 00 01 	add	#256,	r13	;#0x0100
    40d8:	0c 41       	mov	r1,	r12	;
    40da:	3c 50 20 01 	add	#288,	r12	;#0x0120
    40de:	b0 12 14 4d 	call	#19732		;#0x4d14
    40e2:	0c 41       	mov	r1,	r12	;
    40e4:	3c 50 00 01 	add	#256,	r12	;#0x0100
    40e8:	8a 12       	call	r10		;
    40ea:	4c 43       	clr.b	r12		;
    40ec:	4d 43       	clr.b	r13		;
    40ee:	31 50 8c 01 	add	#396,	r1	;#0x018c
    40f2:	37 41       	pop	r7		;
    40f4:	3a 41       	pop	r10		;
    40f6:	30 41       	ret			

000040f8 <burnStack>:
    40f8:	0a 12       	push	r10		;
    40fa:	31 80 80 00 	sub	#128,	r1	;#0x0080
    40fe:	0a 4c       	mov	r12,	r10	;
    4100:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    4104:	4d 43       	clr.b	r13		;
    4106:	0c 41       	mov	r1,	r12	;
    4108:	b0 12 54 40 	call	#16468		;#0x4054
    410c:	0c 4a       	mov	r10,	r12	;
    410e:	3c 50 80 ff 	add	#-128,	r12	;#0xff80
    4112:	4d 43       	clr.b	r13		;
    4114:	0d 9c       	cmp	r12,	r13	;
    4116:	04 38       	jl	$+10     	;abs 0x4120

00004118 <.L1>:
    4118:	31 50 80 00 	add	#128,	r1	;#0x0080
    411c:	3a 41       	pop	r10		;
    411e:	30 41       	ret			

00004120 <.L3>:
    4120:	b0 12 f8 40 	call	#16632		;#0x40f8
    4124:	f9 3f       	jmp	$-12     	;abs 0x4118

00004126 <sha256_init>:
    4126:	8c 43 00 00 	mov	#0,	0(r12)	;r3 As==00
    412a:	8c 43 02 00 	mov	#0,	2(r12)	;r3 As==00
    412e:	8c 43 04 00 	mov	#0,	4(r12)	;r3 As==00
    4132:	8c 43 06 00 	mov	#0,	6(r12)	;r3 As==00
    4136:	bc 40 67 e6 	mov	#-6553,	8(r12)	;#0xe667
    413a:	08 00 
    413c:	bc 40 09 6a 	mov	#27145,	10(r12)	;#0x6a09, 0x000a
    4140:	0a 00 
    4142:	bc 40 85 ae 	mov	#-20859,12(r12)	;#0xae85, 0x000c
    4146:	0c 00 
    4148:	bc 40 67 bb 	mov	#-17561,14(r12)	;#0xbb67, 0x000e
    414c:	0e 00 
    414e:	bc 40 72 f3 	mov	#-3214,	16(r12)	;#0xf372, 0x0010
    4152:	10 00 
    4154:	bc 40 6e 3c 	mov	#15470,	18(r12)	;#0x3c6e, 0x0012
    4158:	12 00 
    415a:	bc 40 3a f5 	mov	#-2758,	20(r12)	;#0xf53a, 0x0014
    415e:	14 00 
    4160:	bc 40 4f a5 	mov	#-23217,22(r12)	;#0xa54f, 0x0016
    4164:	16 00 
    4166:	bc 40 7f 52 	mov	#21119,	24(r12)	;#0x527f, 0x0018
    416a:	18 00 
    416c:	bc 40 0e 51 	mov	#20750,	26(r12)	;#0x510e, 0x001a
    4170:	1a 00 
    4172:	bc 40 8c 68 	mov	#26764,	28(r12)	;#0x688c, 0x001c
    4176:	1c 00 
    4178:	bc 40 05 9b 	mov	#-25851,30(r12)	;#0x9b05, 0x001e
    417c:	1e 00 
    417e:	bc 40 ab d9 	mov	#-9813,	32(r12)	;#0xd9ab, 0x0020
    4182:	20 00 
    4184:	bc 40 83 1f 	mov	#8067,	34(r12)	;#0x1f83, 0x0022
    4188:	22 00 
    418a:	bc 40 19 cd 	mov	#-13031,36(r12)	;#0xcd19, 0x0024
    418e:	24 00 
    4190:	bc 40 e0 5b 	mov	#23520,	38(r12)	;#0x5be0, 0x0026
    4194:	26 00 
    4196:	8c 43 28 00 	mov	#0,	40(r12)	;r3 As==00, 0x0028
    419a:	8c 43 2a 00 	mov	#0,	42(r12)	;r3 As==00, 0x002a
    419e:	30 41       	ret			

000041a0 <sha256_update>:
    41a0:	0a 12       	push	r10		;
    41a2:	07 12       	push	r7		;
    41a4:	06 12       	push	r6		;
    41a6:	05 12       	push	r5		;
    41a8:	04 12       	push	r4		;
    41aa:	31 80 52 01 	sub	#338,	r1	;#0x0152
    41ae:	81 4c 2a 00 	mov	r12,	42(r1)	; 0x002a
    41b2:	81 4d 30 00 	mov	r13,	48(r1)	; 0x0030
    41b6:	81 4e 2c 00 	mov	r14,	44(r1)	; 0x002c
    41ba:	81 4f 2e 00 	mov	r15,	46(r1)	; 0x002e
    41be:	0c 4e       	mov	r14,	r12	;
    41c0:	0c df       	bis	r15,	r12	;
    41c2:	0c 93       	cmp	#0,	r12	;r3 As==00
    41c4:	02 20       	jnz	$+6      	;abs 0x41ca
    41c6:	30 40 fa 4c 	br	#0x4cfa		;
    41ca:	81 43 06 00 	mov	#0,	6(r1)	;r3 As==00
    41ce:	0c 41       	mov	r1,	r12	;
    41d0:	3c 50 92 00 	add	#146,	r12	;#0x0092
    41d4:	81 4c 02 00 	mov	r12,	2(r1)	;
    41d8:	0d 41       	mov	r1,	r13	;
    41da:	3d 50 12 01 	add	#274,	r13	;#0x0112
    41de:	81 4d 00 00 	mov	r13,	0(r1)	;
    41e2:	60 3c       	jmp	$+194    	;abs 0x42a4

000041e4 <.L9>:
    41e4:	14 41 2c 00 	mov	44(r1),	r4	;0x0002c
    41e8:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e

000041ec <.L8>:
    41ec:	0e 44       	mov	r4,	r14	;
    41ee:	81 44 04 00 	mov	r4,	4(r1)	;
    41f2:	3c 50 2c 00 	add	#44,	r12	;#0x002c
    41f6:	1d 41 30 00 	mov	48(r1),	r13	;0x00030
    41fa:	1c 51 2a 00 	add	42(r1),	r12	;0x0002a
    41fe:	b0 12 40 40 	call	#16448		;#0x4040
    4202:	0c 44       	mov	r4,	r12	;
    4204:	0d 45       	mov	r5,	r13	;
    4206:	b0 12 9e 4f 	call	#20382		;#0x4f9e
    420a:	07 4c       	mov	r12,	r7	;
    420c:	0f 4d       	mov	r13,	r15	;
    420e:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    4212:	1d 4c 02 00 	mov	2(r12),	r13	;
    4216:	1a 4c 04 00 	mov	4(r12),	r10	;
    421a:	1b 4c 06 00 	mov	6(r12),	r11	;
    421e:	06 47       	mov	r7,	r6	;
    4220:	26 5c       	add	@r12,	r6	;
    4222:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4224:	06 97       	cmp	r7,	r6	;
    4226:	01 28       	jnc	$+4      	;abs 0x422a
    4228:	4e 43       	clr.b	r14		;

0000422a <.L10>:
    422a:	0d 5f       	add	r15,	r13	;
    422c:	5c 43       	mov.b	#1,	r12	;r3 As==01
    422e:	0d 9f       	cmp	r15,	r13	;
    4230:	01 28       	jnc	$+4      	;abs 0x4234
    4232:	4c 43       	clr.b	r12		;

00004234 <.L11>:
    4234:	0e 5d       	add	r13,	r14	;
    4236:	5f 43       	mov.b	#1,	r15	;r3 As==01
    4238:	0e 9d       	cmp	r13,	r14	;
    423a:	01 28       	jnc	$+4      	;abs 0x423e
    423c:	4f 43       	clr.b	r15		;

0000423e <.L12>:
    423e:	0c df       	bis	r15,	r12	;
    4240:	0f 4a       	mov	r10,	r15	;
    4242:	5d 43       	mov.b	#1,	r13	;r3 As==01
    4244:	0a 93       	cmp	#0,	r10	;r3 As==00
    4246:	01 28       	jnc	$+4      	;abs 0x424a
    4248:	4d 43       	clr.b	r13		;

0000424a <.L13>:
    424a:	0c 5a       	add	r10,	r12	;
    424c:	57 43       	mov.b	#1,	r7	;r3 As==01
    424e:	0c 9f       	cmp	r15,	r12	;
    4250:	01 28       	jnc	$+4      	;abs 0x4254
    4252:	47 43       	clr.b	r7		;

00004254 <.L14>:
    4254:	0d d7       	bis	r7,	r13	;
    4256:	1f 41 2a 00 	mov	42(r1),	r15	;0x0002a
    425a:	8f 46 00 00 	mov	r6,	0(r15)	;
    425e:	8f 4e 02 00 	mov	r14,	2(r15)	;
    4262:	8f 4c 04 00 	mov	r12,	4(r15)	;
    4266:	0d 5b       	add	r11,	r13	;
    4268:	8f 4d 06 00 	mov	r13,	6(r15)	;
    426c:	0c 44       	mov	r4,	r12	;
    426e:	1c 5f 28 00 	add	40(r15),r12	;0x00028
    4272:	0d 45       	mov	r5,	r13	;
    4274:	1d 6f 2a 00 	addc	42(r15),r13	;0x0002a
    4278:	8f 4c 28 00 	mov	r12,	40(r15)	; 0x0028
    427c:	8f 4d 2a 00 	mov	r13,	42(r15)	; 0x002a
    4280:	91 51 04 00 	rla	4(r1)		;
    4284:	30 00 
    4286:	81 84 2c 00 	sub	r4,	44(r1)	; 0x002c
    428a:	81 75 2e 00 	subc	r5,	46(r1)	; 0x002e
    428e:	3c 90 40 00 	cmp	#64,	r12	;#0x0040
    4292:	1f 24       	jz	$+64     	;abs 0x42d2

00004294 <.L15>:
    4294:	1c 41 2c 00 	mov	44(r1),	r12	;0x0002c
    4298:	1c d1 2e 00 	bis	46(r1),	r12	;0x0002e
    429c:	0c 93       	cmp	#0,	r12	;r3 As==00
    429e:	02 20       	jnz	$+6      	;abs 0x42a4
    42a0:	30 40 f4 4c 	br	#0x4cf4		;

000042a4 <.L19>:
    42a4:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    42a8:	1c 4e 28 00 	mov	40(r14),r12	;0x00028
    42ac:	1d 4e 2a 00 	mov	42(r14),r13	;0x0002a
    42b0:	74 40 40 00 	mov.b	#64,	r4	;#0x0040
    42b4:	45 43       	clr.b	r5		;
    42b6:	04 8c       	sub	r12,	r4	;
    42b8:	05 7d       	subc	r13,	r5	;
    42ba:	1e 41 2e 00 	mov	46(r1),	r14	;0x0002e
    42be:	0e 95       	cmp	r5,	r14	;
    42c0:	91 2b       	jnc	$-220    	;abs 0x41e4
    42c2:	15 91 2e 00 	cmp	46(r1),	r5	;0x0002e
    42c6:	92 23       	jnz	$-218    	;abs 0x41ec
    42c8:	1e 41 2c 00 	mov	44(r1),	r14	;0x0002c
    42cc:	0e 94       	cmp	r4,	r14	;
    42ce:	8e 2f       	jc	$-226    	;abs 0x41ec
    42d0:	89 3f       	jmp	$-236    	;abs 0x41e4

000042d2 <.L24>:
    42d2:	0d 93       	cmp	#0,	r13	;r3 As==00
    42d4:	df 23       	jnz	$-64     	;abs 0x4294
    42d6:	04 4f       	mov	r15,	r4	;
    42d8:	34 50 2c 00 	add	#44,	r4	;#0x002c
    42dc:	05 41       	mov	r1,	r5	;
    42de:	35 50 52 00 	add	#82,	r5	;#0x0052

000042e2 <.L16>:
    42e2:	a1 44 04 00 	mov	@r4,	4(r1)	;
    42e6:	16 44 02 00 	mov	2(r4),	r6	;
    42ea:	24 52       	add	#4,	r4	;r2 As==10
    42ec:	25 52       	add	#4,	r5	;r2 As==10
    42ee:	0c 46       	mov	r6,	r12	;
    42f0:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    42f4:	0a 4c       	mov	r12,	r10	;
    42f6:	1c 41 04 00 	mov	4(r1),	r12	;
    42fa:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    42fe:	0a dc       	bis	r12,	r10	;
    4300:	1c 41 04 00 	mov	4(r1),	r12	;
    4304:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4308:	07 4c       	mov	r12,	r7	;
    430a:	0c 46       	mov	r6,	r12	;
    430c:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4310:	07 dc       	bis	r12,	r7	;
    4312:	0c 4a       	mov	r10,	r12	;
    4314:	3c f0 00 ff 	and	#-256,	r12	;#0xff00
    4318:	81 4c 06 00 	mov	r12,	6(r1)	;
    431c:	37 f0 00 ff 	and	#-256,	r7	;#0xff00
    4320:	0c 46       	mov	r6,	r12	;
    4322:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4326:	06 4c       	mov	r12,	r6	;
    4328:	1c 41 04 00 	mov	4(r1),	r12	;
    432c:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4330:	06 dc       	bis	r12,	r6	;
    4332:	76 f0 ff 00 	and.b	#255,	r6	;#0x00ff
    4336:	7a f0 ff 00 	and.b	#255,	r10	;#0x00ff
    433a:	16 d1 06 00 	bis	6(r1),	r6	;
    433e:	85 46 fc ff 	mov	r6,	-4(r5)	; 0xfffc
    4342:	07 da       	bis	r10,	r7	;
    4344:	85 47 fe ff 	mov	r7,	-2(r5)	; 0xfffe
    4348:	15 91 02 00 	cmp	2(r1),	r5	;
    434c:	ca 23       	jnz	$-106    	;abs 0x42e2
    434e:	0a 41       	mov	r1,	r10	;
    4350:	3a 50 52 00 	add	#82,	r10	;#0x0052
    4354:	07 4a       	mov	r10,	r7	;

00004356 <.L17>:
    4356:	16 47 38 00 	mov	56(r7),	r6	;0x00038
    435a:	91 47 3a 00 	mov	58(r7),	4(r1)	;0x0003a
    435e:	04 00 
    4360:	91 47 24 00 	mov	36(r7),	10(r1)	;0x00024, 0x000a
    4364:	0a 00 
    4366:	91 47 26 00 	mov	38(r7),	14(r1)	;0x00026, 0x000e
    436a:	0e 00 
    436c:	91 47 04 00 	mov	4(r7),	6(r1)	;
    4370:	06 00 
    4372:	91 47 06 00 	mov	6(r7),	8(r1)	;
    4376:	08 00 
    4378:	05 46       	mov	r6,	r5	;
    437a:	12 c3       	clrc			
    437c:	05 10       	rrc	r5		;
    437e:	1c 41 04 00 	mov	4(r1),	r12	;
    4382:	b0 12 4e 4f 	call	#20302		;#0x4f4e
    4386:	05 dc       	bis	r12,	r5	;
    4388:	81 45 0c 00 	mov	r5,	12(r1)	; 0x000c
    438c:	14 41 04 00 	mov	4(r1),	r4	;
    4390:	12 c3       	clrc			
    4392:	04 10       	rrc	r4		;
    4394:	0c 46       	mov	r6,	r12	;
    4396:	b0 12 4e 4f 	call	#20302		;#0x4f4e
    439a:	04 dc       	bis	r12,	r4	;
    439c:	05 46       	mov	r6,	r5	;
    439e:	12 c3       	clrc			
    43a0:	05 10       	rrc	r5		;
    43a2:	12 c3       	clrc			
    43a4:	05 10       	rrc	r5		;
    43a6:	12 c3       	clrc			
    43a8:	05 10       	rrc	r5		;
    43aa:	1c 41 04 00 	mov	4(r1),	r12	;
    43ae:	b0 12 52 4f 	call	#20306		;#0x4f52
    43b2:	05 dc       	bis	r12,	r5	;
    43b4:	1a 41 04 00 	mov	4(r1),	r10	;
    43b8:	12 c3       	clrc			
    43ba:	0a 10       	rrc	r10		;
    43bc:	12 c3       	clrc			
    43be:	0a 10       	rrc	r10		;
    43c0:	12 c3       	clrc			
    43c2:	0a 10       	rrc	r10		;
    43c4:	0c 46       	mov	r6,	r12	;
    43c6:	b0 12 52 4f 	call	#20306		;#0x4f52
    43ca:	0a dc       	bis	r12,	r10	;
    43cc:	04 ea       	xor	r10,	r4	;
    43ce:	15 e1 0c 00 	xor	12(r1),	r5	;0x0000c
    43d2:	0c 46       	mov	r6,	r12	;
    43d4:	1d 41 04 00 	mov	4(r1),	r13	;
    43d8:	b0 12 26 50 	call	#20518		;#0x5026
    43dc:	04 ec       	xor	r12,	r4	;
    43de:	05 ed       	xor	r13,	r5	;
    43e0:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    43e4:	3e 57       	add	@r7+,	r14	;
    43e6:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    43ea:	3f 67       	addc	@r7+,	r15	;
    43ec:	0e 54       	add	r4,	r14	;
    43ee:	81 4e 04 00 	mov	r14,	4(r1)	;
    43f2:	05 6f       	addc	r15,	r5	;
    43f4:	81 45 0a 00 	mov	r5,	10(r1)	; 0x000a
    43f8:	1c 41 08 00 	mov	8(r1),	r12	;
    43fc:	b0 12 5a 4f 	call	#20314		;#0x4f5a
    4400:	05 4c       	mov	r12,	r5	;
    4402:	1c 41 06 00 	mov	6(r1),	r12	;
    4406:	b0 12 ea 4f 	call	#20458		;#0x4fea
    440a:	05 dc       	bis	r12,	r5	;
    440c:	1c 41 06 00 	mov	6(r1),	r12	;
    4410:	b0 12 5a 4f 	call	#20314		;#0x4f5a
    4414:	0a 4c       	mov	r12,	r10	;
    4416:	1c 41 08 00 	mov	8(r1),	r12	;
    441a:	b0 12 ea 4f 	call	#20458		;#0x4fea
    441e:	0a dc       	bis	r12,	r10	;
    4420:	14 41 06 00 	mov	6(r1),	r4	;
    4424:	12 c3       	clrc			
    4426:	04 10       	rrc	r4		;
    4428:	12 c3       	clrc			
    442a:	04 10       	rrc	r4		;
    442c:	1c 41 08 00 	mov	8(r1),	r12	;
    4430:	b0 12 50 4f 	call	#20304		;#0x4f50
    4434:	04 dc       	bis	r12,	r4	;
    4436:	16 41 08 00 	mov	8(r1),	r6	;
    443a:	12 c3       	clrc			
    443c:	06 10       	rrc	r6		;
    443e:	12 c3       	clrc			
    4440:	06 10       	rrc	r6		;
    4442:	1c 41 06 00 	mov	6(r1),	r12	;
    4446:	b0 12 50 4f 	call	#20304		;#0x4f50
    444a:	06 dc       	bis	r12,	r6	;
    444c:	05 e6       	xor	r6,	r5	;
    444e:	0a e4       	xor	r4,	r10	;
    4450:	1c 41 06 00 	mov	6(r1),	r12	;
    4454:	1d 41 08 00 	mov	8(r1),	r13	;
    4458:	b0 12 50 50 	call	#20560		;#0x5050
    445c:	05 ec       	xor	r12,	r5	;
    445e:	0a ed       	xor	r13,	r10	;
    4460:	15 51 04 00 	add	4(r1),	r5	;
    4464:	87 45 3c 00 	mov	r5,	60(r7)	; 0x003c
    4468:	1a 61 0a 00 	addc	10(r1),	r10	;0x0000a
    446c:	87 4a 3e 00 	mov	r10,	62(r7)	; 0x003e
    4470:	27 91       	cmp	@r1,	r7	;
    4472:	71 23       	jnz	$-284    	;abs 0x4356
    4474:	1d 41 2a 00 	mov	42(r1),	r13	;0x0002a
    4478:	91 4d 08 00 	mov	8(r13),	50(r1)	; 0x0032
    447c:	32 00 
    447e:	91 4d 0a 00 	mov	10(r13),66(r1)	;0x0000a, 0x0042
    4482:	42 00 
    4484:	91 4d 0c 00 	mov	12(r13),52(r1)	;0x0000c, 0x0034
    4488:	34 00 
    448a:	91 4d 0e 00 	mov	14(r13),68(r1)	;0x0000e, 0x0044
    448e:	44 00 
    4490:	91 4d 10 00 	mov	16(r13),54(r1)	;0x00010, 0x0036
    4494:	36 00 
    4496:	91 4d 12 00 	mov	18(r13),70(r1)	;0x00012, 0x0046
    449a:	46 00 
    449c:	91 4d 14 00 	mov	20(r13),56(r1)	;0x00014, 0x0038
    44a0:	38 00 
    44a2:	91 4d 16 00 	mov	22(r13),72(r1)	;0x00016, 0x0048
    44a6:	48 00 
    44a8:	91 4d 18 00 	mov	24(r13),58(r1)	;0x00018, 0x003a
    44ac:	3a 00 
    44ae:	91 4d 1a 00 	mov	26(r13),74(r1)	;0x0001a, 0x004a
    44b2:	4a 00 
    44b4:	91 4d 1c 00 	mov	28(r13),60(r1)	;0x0001c, 0x003c
    44b8:	3c 00 
    44ba:	91 4d 1e 00 	mov	30(r13),76(r1)	;0x0001e, 0x004c
    44be:	4c 00 
    44c0:	91 4d 20 00 	mov	32(r13),62(r1)	;0x00020, 0x003e
    44c4:	3e 00 
    44c6:	91 4d 22 00 	mov	34(r13),78(r1)	;0x00022, 0x004e
    44ca:	4e 00 
    44cc:	91 4d 24 00 	mov	36(r13),64(r1)	;0x00024, 0x0040
    44d0:	40 00 
    44d2:	91 4d 26 00 	mov	38(r13),80(r1)	;0x00026, 0x0050
    44d6:	50 00 
    44d8:	91 41 38 00 	mov	56(r1),	6(r1)	;0x00038
    44dc:	06 00 
    44de:	91 41 48 00 	mov	72(r1),	26(r1)	;0x00048, 0x001a
    44e2:	1a 00 
    44e4:	91 41 36 00 	mov	54(r1),	8(r1)	;0x00036
    44e8:	08 00 
    44ea:	91 41 46 00 	mov	70(r1),	28(r1)	;0x00046, 0x001c
    44ee:	1c 00 
    44f0:	91 41 34 00 	mov	52(r1),	10(r1)	;0x00034, 0x000a
    44f4:	0a 00 
    44f6:	91 41 44 00 	mov	68(r1),	30(r1)	;0x00044, 0x001e
    44fa:	1e 00 
    44fc:	91 41 32 00 	mov	50(r1),	12(r1)	;0x00032, 0x000c
    4500:	0c 00 
    4502:	91 41 42 00 	mov	66(r1),	32(r1)	;0x00042, 0x0020
    4506:	20 00 
    4508:	91 41 3e 00 	mov	62(r1),	20(r1)	;0x0003e, 0x0014
    450c:	14 00 
    450e:	91 41 4e 00 	mov	78(r1),	36(r1)	;0x0004e, 0x0024
    4512:	24 00 
    4514:	91 41 3c 00 	mov	60(r1),	22(r1)	;0x0003c, 0x0016
    4518:	16 00 
    451a:	91 41 4c 00 	mov	76(r1),	38(r1)	;0x0004c, 0x0026
    451e:	26 00 
    4520:	91 41 40 00 	mov	64(r1),	18(r1)	;0x00040, 0x0012
    4524:	12 00 
    4526:	91 41 50 00 	mov	80(r1),	34(r1)	;0x00050, 0x0022
    452a:	22 00 
    452c:	91 41 3a 00 	mov	58(r1),	24(r1)	;0x0003a, 0x0018
    4530:	18 00 
    4532:	91 41 4a 00 	mov	74(r1),	40(r1)	;0x0004a, 0x0028
    4536:	28 00 
    4538:	0e 41       	mov	r1,	r14	;
    453a:	3e 50 52 00 	add	#82,	r14	;#0x0052
    453e:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    4542:	b1 40 d2 50 	mov	#20690,	4(r1)	;#0x50d2
    4546:	04 00 

00004548 <.L18>:
    4548:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    454c:	b0 12 58 4f 	call	#20312		;#0x4f58
    4550:	04 4c       	mov	r12,	r4	;
    4552:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4556:	b0 12 ee 4f 	call	#20462		;#0x4fee
    455a:	04 dc       	bis	r12,	r4	;
    455c:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4560:	b0 12 58 4f 	call	#20312		;#0x4f58
    4564:	07 4c       	mov	r12,	r7	;
    4566:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    456a:	b0 12 ee 4f 	call	#20462		;#0x4fee
    456e:	07 dc       	bis	r12,	r7	;
    4570:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    4574:	b0 12 62 4f 	call	#20322		;#0x4f62
    4578:	0a 4c       	mov	r12,	r10	;
    457a:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    457e:	b0 12 da 4f 	call	#20442		;#0x4fda
    4582:	0a dc       	bis	r12,	r10	;
    4584:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4588:	b0 12 62 4f 	call	#20322		;#0x4f62
    458c:	06 4c       	mov	r12,	r6	;
    458e:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    4592:	b0 12 da 4f 	call	#20442		;#0x4fda
    4596:	0c d6       	bis	r6,	r12	;
    4598:	0a e4       	xor	r4,	r10	;
    459a:	07 ec       	xor	r12,	r7	;
    459c:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    45a0:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    45a4:	06 4c       	mov	r12,	r6	;
    45a6:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    45aa:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    45ae:	06 dc       	bis	r12,	r6	;
    45b0:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    45b4:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    45b8:	05 4c       	mov	r12,	r5	;
    45ba:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    45be:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    45c2:	0c d5       	bis	r5,	r12	;
    45c4:	0a ec       	xor	r12,	r10	;
    45c6:	07 e6       	xor	r6,	r7	;
    45c8:	1f 41 04 00 	mov	4(r1),	r15	;
    45cc:	2d 4f       	mov	@r15,	r13	;
    45ce:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    45d2:	2d 5f       	add	@r15,	r13	;
    45d4:	1c 41 04 00 	mov	4(r1),	r12	;
    45d8:	16 4c 02 00 	mov	2(r12),	r6	;
    45dc:	16 6f 02 00 	addc	2(r15),	r6	;
    45e0:	0a 5d       	add	r13,	r10	;
    45e2:	07 66       	addc	r6,	r7	;
    45e4:	1d 41 16 00 	mov	22(r1),	r13	;0x00016
    45e8:	1d e1 14 00 	xor	20(r1),	r13	;0x00014
    45ec:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    45f0:	16 e1 24 00 	xor	36(r1),	r6	;0x00024
    45f4:	1d f1 18 00 	and	24(r1),	r13	;0x00018
    45f8:	16 f1 28 00 	and	40(r1),	r6	;0x00028
    45fc:	1d e1 14 00 	xor	20(r1),	r13	;0x00014
    4600:	16 e1 24 00 	xor	36(r1),	r6	;0x00024
    4604:	0a 5d       	add	r13,	r10	;
    4606:	07 66       	addc	r6,	r7	;
    4608:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    460c:	17 61 22 00 	addc	34(r1),	r7	;0x00022
    4610:	81 47 10 00 	mov	r7,	16(r1)	; 0x0010
    4614:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    4618:	b0 12 50 4f 	call	#20304		;#0x4f50
    461c:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    4620:	12 c3       	clrc			
    4622:	0d 10       	rrc	r13		;
    4624:	12 c3       	clrc			
    4626:	0d 10       	rrc	r13		;
    4628:	05 4c       	mov	r12,	r5	;
    462a:	05 dd       	bis	r13,	r5	;
    462c:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4630:	b0 12 50 4f 	call	#20304		;#0x4f50
    4634:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    4638:	12 c3       	clrc			
    463a:	0d 10       	rrc	r13		;
    463c:	12 c3       	clrc			
    463e:	0d 10       	rrc	r13		;
    4640:	07 4c       	mov	r12,	r7	;
    4642:	07 dd       	bis	r13,	r7	;
    4644:	14 41 20 00 	mov	32(r1),	r4	;0x00020
    4648:	04 54       	rla	r4		;
    464a:	04 54       	rla	r4		;
    464c:	04 54       	rla	r4		;
    464e:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4652:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    4656:	04 dc       	bis	r12,	r4	;
    4658:	16 41 0c 00 	mov	12(r1),	r6	;0x0000c
    465c:	06 56       	rla	r6		;
    465e:	06 56       	rla	r6		;
    4660:	06 56       	rla	r6		;
    4662:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    4666:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    466a:	06 dc       	bis	r12,	r6	;
    466c:	04 e5       	xor	r5,	r4	;
    466e:	06 e7       	xor	r7,	r6	;
    4670:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4674:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4678:	05 4c       	mov	r12,	r5	;
    467a:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    467e:	b0 12 58 4f 	call	#20312		;#0x4f58
    4682:	05 dc       	bis	r12,	r5	;
    4684:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    4688:	b0 12 ee 4f 	call	#20462		;#0x4fee
    468c:	07 4c       	mov	r12,	r7	;
    468e:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4692:	b0 12 58 4f 	call	#20312		;#0x4f58
    4696:	0c d7       	bis	r7,	r12	;
    4698:	04 ec       	xor	r12,	r4	;
    469a:	06 e5       	xor	r5,	r6	;
    469c:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    46a0:	1d d1 08 00 	bis	8(r1),	r13	;
    46a4:	15 41 1e 00 	mov	30(r1),	r5	;0x0001e
    46a8:	15 d1 1c 00 	bis	28(r1),	r5	;0x0001c
    46ac:	1d f1 0c 00 	and	12(r1),	r13	;0x0000c
    46b0:	15 f1 20 00 	and	32(r1),	r5	;0x00020
    46b4:	17 41 0a 00 	mov	10(r1),	r7	;0x0000a
    46b8:	17 f1 08 00 	and	8(r1),	r7	;
    46bc:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    46c0:	1e f1 1c 00 	and	28(r1),	r14	;0x0001c
    46c4:	07 dd       	bis	r13,	r7	;
    46c6:	05 de       	bis	r14,	r5	;
    46c8:	04 57       	add	r7,	r4	;
    46ca:	06 65       	addc	r5,	r6	;
    46cc:	1d 41 06 00 	mov	6(r1),	r13	;
    46d0:	0d 5a       	add	r10,	r13	;
    46d2:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    46d6:	1e 41 10 00 	mov	16(r1),	r14	;0x00010
    46da:	1e 61 1a 00 	addc	26(r1),	r14	;0x0001a
    46de:	81 4e 22 00 	mov	r14,	34(r1)	; 0x0022
    46e2:	0a 54       	add	r4,	r10	;
    46e4:	81 4a 06 00 	mov	r10,	6(r1)	;
    46e8:	16 61 10 00 	addc	16(r1),	r6	;0x00010
    46ec:	81 46 1a 00 	mov	r6,	26(r1)	; 0x001a
    46f0:	1f 41 04 00 	mov	4(r1),	r15	;
    46f4:	1a 4f 04 00 	mov	4(r15),	r10	;
    46f8:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    46fc:	1a 5f 04 00 	add	4(r15),	r10	;
    4700:	1c 41 04 00 	mov	4(r1),	r12	;
    4704:	1d 4c 06 00 	mov	6(r12),	r13	;
    4708:	1d 6f 06 00 	addc	6(r15),	r13	;
    470c:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    4710:	1d 61 24 00 	addc	36(r1),	r13	;0x00024
    4714:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4718:	1c e1 16 00 	xor	22(r1),	r12	;0x00016
    471c:	1e 41 28 00 	mov	40(r1),	r14	;0x00028
    4720:	1e e1 26 00 	xor	38(r1),	r14	;0x00026
    4724:	1c f1 12 00 	and	18(r1),	r12	;0x00012
    4728:	1e f1 22 00 	and	34(r1),	r14	;0x00022
    472c:	1c e1 16 00 	xor	22(r1),	r12	;0x00016
    4730:	1e e1 26 00 	xor	38(r1),	r14	;0x00026
    4734:	04 4a       	mov	r10,	r4	;
    4736:	04 5c       	add	r12,	r4	;
    4738:	0d 6e       	addc	r14,	r13	;
    473a:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    473e:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4742:	b0 12 58 4f 	call	#20312		;#0x4f58
    4746:	0a 4c       	mov	r12,	r10	;
    4748:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    474c:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4750:	0a dc       	bis	r12,	r10	;
    4752:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4756:	b0 12 58 4f 	call	#20312		;#0x4f58
    475a:	06 4c       	mov	r12,	r6	;
    475c:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4760:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4764:	06 dc       	bis	r12,	r6	;
    4766:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    476a:	b0 12 62 4f 	call	#20322		;#0x4f62
    476e:	07 4c       	mov	r12,	r7	;
    4770:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4774:	b0 12 da 4f 	call	#20442		;#0x4fda
    4778:	07 dc       	bis	r12,	r7	;
    477a:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    477e:	b0 12 62 4f 	call	#20322		;#0x4f62
    4782:	05 4c       	mov	r12,	r5	;
    4784:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4788:	b0 12 da 4f 	call	#20442		;#0x4fda
    478c:	0c d5       	bis	r5,	r12	;
    478e:	07 ea       	xor	r10,	r7	;
    4790:	06 ec       	xor	r12,	r6	;
    4792:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4796:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    479a:	05 4c       	mov	r12,	r5	;
    479c:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    47a0:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    47a4:	05 dc       	bis	r12,	r5	;
    47a6:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    47aa:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    47ae:	0a 4c       	mov	r12,	r10	;
    47b0:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    47b4:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    47b8:	0a dc       	bis	r12,	r10	;
    47ba:	0a e7       	xor	r7,	r10	;
    47bc:	06 e5       	xor	r5,	r6	;
    47be:	0a 54       	add	r4,	r10	;
    47c0:	16 61 10 00 	addc	16(r1),	r6	;0x00010
    47c4:	81 46 10 00 	mov	r6,	16(r1)	; 0x0010
    47c8:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    47cc:	b0 12 50 4f 	call	#20304		;#0x4f50
    47d0:	1d 41 06 00 	mov	6(r1),	r13	;
    47d4:	12 c3       	clrc			
    47d6:	0d 10       	rrc	r13		;
    47d8:	12 c3       	clrc			
    47da:	0d 10       	rrc	r13		;
    47dc:	05 4c       	mov	r12,	r5	;
    47de:	05 dd       	bis	r13,	r5	;
    47e0:	1c 41 06 00 	mov	6(r1),	r12	;
    47e4:	b0 12 50 4f 	call	#20304		;#0x4f50
    47e8:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    47ec:	12 c3       	clrc			
    47ee:	0d 10       	rrc	r13		;
    47f0:	12 c3       	clrc			
    47f2:	0d 10       	rrc	r13		;
    47f4:	07 4c       	mov	r12,	r7	;
    47f6:	07 dd       	bis	r13,	r7	;
    47f8:	14 41 1a 00 	mov	26(r1),	r4	;0x0001a
    47fc:	04 54       	rla	r4		;
    47fe:	04 54       	rla	r4		;
    4800:	04 54       	rla	r4		;
    4802:	1c 41 06 00 	mov	6(r1),	r12	;
    4806:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    480a:	04 dc       	bis	r12,	r4	;
    480c:	16 41 06 00 	mov	6(r1),	r6	;
    4810:	06 56       	rla	r6		;
    4812:	06 56       	rla	r6		;
    4814:	06 56       	rla	r6		;
    4816:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    481a:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    481e:	06 dc       	bis	r12,	r6	;
    4820:	04 e5       	xor	r5,	r4	;
    4822:	06 e7       	xor	r7,	r6	;
    4824:	1c 41 06 00 	mov	6(r1),	r12	;
    4828:	b0 12 ee 4f 	call	#20462		;#0x4fee
    482c:	05 4c       	mov	r12,	r5	;
    482e:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    4832:	b0 12 58 4f 	call	#20312		;#0x4f58
    4836:	05 dc       	bis	r12,	r5	;
    4838:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    483c:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4840:	07 4c       	mov	r12,	r7	;
    4842:	1c 41 06 00 	mov	6(r1),	r12	;
    4846:	b0 12 58 4f 	call	#20312		;#0x4f58
    484a:	0c d7       	bis	r7,	r12	;
    484c:	04 ec       	xor	r12,	r4	;
    484e:	06 e5       	xor	r5,	r6	;
    4850:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    4854:	1d d1 0a 00 	bis	10(r1),	r13	;0x0000a
    4858:	15 41 20 00 	mov	32(r1),	r5	;0x00020
    485c:	15 d1 1e 00 	bis	30(r1),	r5	;0x0001e
    4860:	1d f1 06 00 	and	6(r1),	r13	;
    4864:	15 f1 1a 00 	and	26(r1),	r5	;0x0001a
    4868:	17 41 0c 00 	mov	12(r1),	r7	;0x0000c
    486c:	17 f1 0a 00 	and	10(r1),	r7	;0x0000a
    4870:	1e 41 20 00 	mov	32(r1),	r14	;0x00020
    4874:	1e f1 1e 00 	and	30(r1),	r14	;0x0001e
    4878:	07 dd       	bis	r13,	r7	;
    487a:	05 de       	bis	r14,	r5	;
    487c:	04 57       	add	r7,	r4	;
    487e:	06 65       	addc	r5,	r6	;
    4880:	1d 41 08 00 	mov	8(r1),	r13	;
    4884:	0d 5a       	add	r10,	r13	;
    4886:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    488a:	1e 41 10 00 	mov	16(r1),	r14	;0x00010
    488e:	1e 61 1c 00 	addc	28(r1),	r14	;0x0001c
    4892:	81 4e 24 00 	mov	r14,	36(r1)	; 0x0024
    4896:	0a 54       	add	r4,	r10	;
    4898:	81 4a 08 00 	mov	r10,	8(r1)	;
    489c:	16 61 10 00 	addc	16(r1),	r6	;0x00010
    48a0:	81 46 1c 00 	mov	r6,	28(r1)	; 0x001c
    48a4:	1f 41 04 00 	mov	4(r1),	r15	;
    48a8:	1a 4f 08 00 	mov	8(r15),	r10	;
    48ac:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    48b0:	1a 5f 08 00 	add	8(r15),	r10	;
    48b4:	1c 41 04 00 	mov	4(r1),	r12	;
    48b8:	1d 4c 0a 00 	mov	10(r12),r13	;0x0000a
    48bc:	1d 6f 0a 00 	addc	10(r15),r13	;0x0000a
    48c0:	1a 51 16 00 	add	22(r1),	r10	;0x00016
    48c4:	1d 61 26 00 	addc	38(r1),	r13	;0x00026
    48c8:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    48cc:	1c e1 18 00 	xor	24(r1),	r12	;0x00018
    48d0:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
    48d4:	1e e1 28 00 	xor	40(r1),	r14	;0x00028
    48d8:	1c f1 14 00 	and	20(r1),	r12	;0x00014
    48dc:	1e f1 24 00 	and	36(r1),	r14	;0x00024
    48e0:	1c e1 18 00 	xor	24(r1),	r12	;0x00018
    48e4:	1e e1 28 00 	xor	40(r1),	r14	;0x00028
    48e8:	04 4a       	mov	r10,	r4	;
    48ea:	04 5c       	add	r12,	r4	;
    48ec:	0d 6e       	addc	r14,	r13	;
    48ee:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    48f2:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    48f6:	b0 12 58 4f 	call	#20312		;#0x4f58
    48fa:	0a 4c       	mov	r12,	r10	;
    48fc:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4900:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4904:	0a dc       	bis	r12,	r10	;
    4906:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    490a:	b0 12 58 4f 	call	#20312		;#0x4f58
    490e:	06 4c       	mov	r12,	r6	;
    4910:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    4914:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4918:	06 dc       	bis	r12,	r6	;
    491a:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    491e:	b0 12 62 4f 	call	#20322		;#0x4f62
    4922:	07 4c       	mov	r12,	r7	;
    4924:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4928:	b0 12 da 4f 	call	#20442		;#0x4fda
    492c:	07 dc       	bis	r12,	r7	;
    492e:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4932:	b0 12 62 4f 	call	#20322		;#0x4f62
    4936:	05 4c       	mov	r12,	r5	;
    4938:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    493c:	b0 12 da 4f 	call	#20442		;#0x4fda
    4940:	0c d5       	bis	r5,	r12	;
    4942:	07 ea       	xor	r10,	r7	;
    4944:	06 ec       	xor	r12,	r6	;
    4946:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    494a:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    494e:	05 4c       	mov	r12,	r5	;
    4950:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    4954:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    4958:	05 dc       	bis	r12,	r5	;
    495a:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    495e:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    4962:	0a 4c       	mov	r12,	r10	;
    4964:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4968:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    496c:	0a dc       	bis	r12,	r10	;
    496e:	0a e7       	xor	r7,	r10	;
    4970:	06 e5       	xor	r5,	r6	;
    4972:	0a 54       	add	r4,	r10	;
    4974:	16 61 10 00 	addc	16(r1),	r6	;0x00010
    4978:	81 46 10 00 	mov	r6,	16(r1)	; 0x0010
    497c:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4980:	b0 12 50 4f 	call	#20304		;#0x4f50
    4984:	1d 41 08 00 	mov	8(r1),	r13	;
    4988:	12 c3       	clrc			
    498a:	0d 10       	rrc	r13		;
    498c:	12 c3       	clrc			
    498e:	0d 10       	rrc	r13		;
    4990:	05 4c       	mov	r12,	r5	;
    4992:	05 dd       	bis	r13,	r5	;
    4994:	1c 41 08 00 	mov	8(r1),	r12	;
    4998:	b0 12 50 4f 	call	#20304		;#0x4f50
    499c:	1d 41 1c 00 	mov	28(r1),	r13	;0x0001c
    49a0:	12 c3       	clrc			
    49a2:	0d 10       	rrc	r13		;
    49a4:	12 c3       	clrc			
    49a6:	0d 10       	rrc	r13		;
    49a8:	07 4c       	mov	r12,	r7	;
    49aa:	07 dd       	bis	r13,	r7	;
    49ac:	14 41 1c 00 	mov	28(r1),	r4	;0x0001c
    49b0:	04 54       	rla	r4		;
    49b2:	04 54       	rla	r4		;
    49b4:	04 54       	rla	r4		;
    49b6:	1c 41 08 00 	mov	8(r1),	r12	;
    49ba:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    49be:	04 dc       	bis	r12,	r4	;
    49c0:	16 41 08 00 	mov	8(r1),	r6	;
    49c4:	06 56       	rla	r6		;
    49c6:	06 56       	rla	r6		;
    49c8:	06 56       	rla	r6		;
    49ca:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    49ce:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    49d2:	06 dc       	bis	r12,	r6	;
    49d4:	04 e5       	xor	r5,	r4	;
    49d6:	06 e7       	xor	r7,	r6	;
    49d8:	1c 41 08 00 	mov	8(r1),	r12	;
    49dc:	b0 12 ee 4f 	call	#20462		;#0x4fee
    49e0:	05 4c       	mov	r12,	r5	;
    49e2:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    49e6:	b0 12 58 4f 	call	#20312		;#0x4f58
    49ea:	05 dc       	bis	r12,	r5	;
    49ec:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    49f0:	b0 12 ee 4f 	call	#20462		;#0x4fee
    49f4:	07 4c       	mov	r12,	r7	;
    49f6:	1c 41 08 00 	mov	8(r1),	r12	;
    49fa:	b0 12 58 4f 	call	#20312		;#0x4f58
    49fe:	0c d7       	bis	r7,	r12	;
    4a00:	04 ec       	xor	r12,	r4	;
    4a02:	06 e5       	xor	r5,	r6	;
    4a04:	1d 41 06 00 	mov	6(r1),	r13	;
    4a08:	1d d1 0c 00 	bis	12(r1),	r13	;0x0000c
    4a0c:	15 41 1a 00 	mov	26(r1),	r5	;0x0001a
    4a10:	15 d1 20 00 	bis	32(r1),	r5	;0x00020
    4a14:	1d f1 08 00 	and	8(r1),	r13	;
    4a18:	15 f1 1c 00 	and	28(r1),	r5	;0x0001c
    4a1c:	17 41 06 00 	mov	6(r1),	r7	;
    4a20:	17 f1 0c 00 	and	12(r1),	r7	;0x0000c
    4a24:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    4a28:	1e f1 20 00 	and	32(r1),	r14	;0x00020
    4a2c:	07 dd       	bis	r13,	r7	;
    4a2e:	05 de       	bis	r14,	r5	;
    4a30:	04 57       	add	r7,	r4	;
    4a32:	06 65       	addc	r5,	r6	;
    4a34:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    4a38:	0d 5a       	add	r10,	r13	;
    4a3a:	81 4d 16 00 	mov	r13,	22(r1)	; 0x0016
    4a3e:	1e 41 10 00 	mov	16(r1),	r14	;0x00010
    4a42:	1e 61 1e 00 	addc	30(r1),	r14	;0x0001e
    4a46:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    4a4a:	0a 54       	add	r4,	r10	;
    4a4c:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4a50:	16 61 10 00 	addc	16(r1),	r6	;0x00010
    4a54:	81 46 1e 00 	mov	r6,	30(r1)	; 0x001e
    4a58:	b1 50 10 00 	add	#16,	4(r1)	;#0x0010
    4a5c:	04 00 
    4a5e:	b1 50 10 00 	add	#16,	14(r1)	;#0x0010, 0x000e
    4a62:	0e 00 
    4a64:	1f 41 04 00 	mov	4(r1),	r15	;
    4a68:	1a 4f fc ff 	mov	-4(r15),r10	;
    4a6c:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    4a70:	1a 5f fc ff 	add	-4(r15),r10	;
    4a74:	1c 41 04 00 	mov	4(r1),	r12	;
    4a78:	1d 4c fe ff 	mov	-2(r12),r13	;
    4a7c:	1d 6f fe ff 	addc	-2(r15),r13	;
    4a80:	1a 51 18 00 	add	24(r1),	r10	;0x00018
    4a84:	1d 61 28 00 	addc	40(r1),	r13	;0x00028
    4a88:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4a8c:	1c e1 14 00 	xor	20(r1),	r12	;0x00014
    4a90:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
    4a94:	1e e1 24 00 	xor	36(r1),	r14	;0x00024
    4a98:	1c f1 16 00 	and	22(r1),	r12	;0x00016
    4a9c:	1e f1 26 00 	and	38(r1),	r14	;0x00026
    4aa0:	1c e1 12 00 	xor	18(r1),	r12	;0x00012
    4aa4:	1e e1 22 00 	xor	34(r1),	r14	;0x00022
    4aa8:	04 4a       	mov	r10,	r4	;
    4aaa:	04 5c       	add	r12,	r4	;
    4aac:	0d 6e       	addc	r14,	r13	;
    4aae:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    4ab2:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4ab6:	b0 12 58 4f 	call	#20312		;#0x4f58
    4aba:	0a 4c       	mov	r12,	r10	;
    4abc:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4ac0:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4ac4:	0a dc       	bis	r12,	r10	;
    4ac6:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4aca:	b0 12 58 4f 	call	#20312		;#0x4f58
    4ace:	06 4c       	mov	r12,	r6	;
    4ad0:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4ad4:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4ad8:	06 dc       	bis	r12,	r6	;
    4ada:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4ade:	b0 12 62 4f 	call	#20322		;#0x4f62
    4ae2:	07 4c       	mov	r12,	r7	;
    4ae4:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4ae8:	b0 12 da 4f 	call	#20442		;#0x4fda
    4aec:	07 dc       	bis	r12,	r7	;
    4aee:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4af2:	b0 12 62 4f 	call	#20322		;#0x4f62
    4af6:	05 4c       	mov	r12,	r5	;
    4af8:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4afc:	b0 12 da 4f 	call	#20442		;#0x4fda
    4b00:	0c d5       	bis	r5,	r12	;
    4b02:	07 ea       	xor	r10,	r7	;
    4b04:	06 ec       	xor	r12,	r6	;
    4b06:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4b0a:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    4b0e:	05 4c       	mov	r12,	r5	;
    4b10:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4b14:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    4b18:	05 dc       	bis	r12,	r5	;
    4b1a:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4b1e:	b0 12 e2 4f 	call	#20450		;#0x4fe2
    4b22:	0a 4c       	mov	r12,	r10	;
    4b24:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4b28:	b0 12 5e 4f 	call	#20318		;#0x4f5e
    4b2c:	0a dc       	bis	r12,	r10	;
    4b2e:	0a e7       	xor	r7,	r10	;
    4b30:	06 e5       	xor	r5,	r6	;
    4b32:	0a 54       	add	r4,	r10	;
    4b34:	16 61 10 00 	addc	16(r1),	r6	;0x00010
    4b38:	81 46 10 00 	mov	r6,	16(r1)	; 0x0010
    4b3c:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4b40:	b0 12 50 4f 	call	#20304		;#0x4f50
    4b44:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    4b48:	12 c3       	clrc			
    4b4a:	0d 10       	rrc	r13		;
    4b4c:	12 c3       	clrc			
    4b4e:	0d 10       	rrc	r13		;
    4b50:	05 4c       	mov	r12,	r5	;
    4b52:	05 dd       	bis	r13,	r5	;
    4b54:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4b58:	b0 12 50 4f 	call	#20304		;#0x4f50
    4b5c:	1d 41 1e 00 	mov	30(r1),	r13	;0x0001e
    4b60:	12 c3       	clrc			
    4b62:	0d 10       	rrc	r13		;
    4b64:	12 c3       	clrc			
    4b66:	0d 10       	rrc	r13		;
    4b68:	07 4c       	mov	r12,	r7	;
    4b6a:	07 dd       	bis	r13,	r7	;
    4b6c:	14 41 1e 00 	mov	30(r1),	r4	;0x0001e
    4b70:	04 54       	rla	r4		;
    4b72:	04 54       	rla	r4		;
    4b74:	04 54       	rla	r4		;
    4b76:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4b7a:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    4b7e:	04 dc       	bis	r12,	r4	;
    4b80:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    4b84:	06 56       	rla	r6		;
    4b86:	06 56       	rla	r6		;
    4b88:	06 56       	rla	r6		;
    4b8a:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4b8e:	b0 12 d2 4f 	call	#20434		;#0x4fd2
    4b92:	06 dc       	bis	r12,	r6	;
    4b94:	04 e5       	xor	r5,	r4	;
    4b96:	06 e7       	xor	r7,	r6	;
    4b98:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4b9c:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4ba0:	05 4c       	mov	r12,	r5	;
    4ba2:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4ba6:	b0 12 58 4f 	call	#20312		;#0x4f58
    4baa:	05 dc       	bis	r12,	r5	;
    4bac:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4bb0:	b0 12 ee 4f 	call	#20462		;#0x4fee
    4bb4:	07 4c       	mov	r12,	r7	;
    4bb6:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4bba:	b0 12 58 4f 	call	#20312		;#0x4f58
    4bbe:	0c d7       	bis	r7,	r12	;
    4bc0:	04 ec       	xor	r12,	r4	;
    4bc2:	06 e5       	xor	r5,	r6	;
    4bc4:	1d 41 06 00 	mov	6(r1),	r13	;
    4bc8:	1d d1 08 00 	bis	8(r1),	r13	;
    4bcc:	15 41 1a 00 	mov	26(r1),	r5	;0x0001a
    4bd0:	15 d1 1c 00 	bis	28(r1),	r5	;0x0001c
    4bd4:	1d f1 0a 00 	and	10(r1),	r13	;0x0000a
    4bd8:	15 f1 1e 00 	and	30(r1),	r5	;0x0001e
    4bdc:	17 41 06 00 	mov	6(r1),	r7	;
    4be0:	17 f1 08 00 	and	8(r1),	r7	;
    4be4:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    4be8:	1e f1 1c 00 	and	28(r1),	r14	;0x0001c
    4bec:	07 dd       	bis	r13,	r7	;
    4bee:	05 de       	bis	r14,	r5	;
    4bf0:	04 57       	add	r7,	r4	;
    4bf2:	06 65       	addc	r5,	r6	;
    4bf4:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    4bf8:	0d 5a       	add	r10,	r13	;
    4bfa:	81 4d 18 00 	mov	r13,	24(r1)	; 0x0018
    4bfe:	1e 41 10 00 	mov	16(r1),	r14	;0x00010
    4c02:	1e 61 20 00 	addc	32(r1),	r14	;0x00020
    4c06:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    4c0a:	0a 54       	add	r4,	r10	;
    4c0c:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    4c10:	16 61 10 00 	addc	16(r1),	r6	;0x00010
    4c14:	81 46 20 00 	mov	r6,	32(r1)	; 0x0020
    4c18:	b1 90 d2 51 	cmp	#20946,	4(r1)	;#0x51d2
    4c1c:	04 00 
    4c1e:	02 24       	jz	$+6      	;abs 0x4c24
    4c20:	30 40 48 45 	br	#0x4548		;
    4c24:	1c 41 32 00 	mov	50(r1),	r12	;0x00032
    4c28:	0c 5a       	add	r10,	r12	;
    4c2a:	1f 41 2a 00 	mov	42(r1),	r15	;0x0002a
    4c2e:	8f 4c 08 00 	mov	r12,	8(r15)	;
    4c32:	1d 41 42 00 	mov	66(r1),	r13	;0x00042
    4c36:	0d 66       	addc	r6,	r13	;
    4c38:	8f 4d 0a 00 	mov	r13,	10(r15)	; 0x000a
    4c3c:	1e 41 34 00 	mov	52(r1),	r14	;0x00034
    4c40:	1e 51 0a 00 	add	10(r1),	r14	;0x0000a
    4c44:	8f 4e 0c 00 	mov	r14,	12(r15)	; 0x000c
    4c48:	1c 41 44 00 	mov	68(r1),	r12	;0x00044
    4c4c:	1c 61 1e 00 	addc	30(r1),	r12	;0x0001e
    4c50:	8f 4c 0e 00 	mov	r12,	14(r15)	; 0x000e
    4c54:	1d 41 36 00 	mov	54(r1),	r13	;0x00036
    4c58:	1d 51 08 00 	add	8(r1),	r13	;
    4c5c:	8f 4d 10 00 	mov	r13,	16(r15)	; 0x0010
    4c60:	1e 41 46 00 	mov	70(r1),	r14	;0x00046
    4c64:	1e 61 1c 00 	addc	28(r1),	r14	;0x0001c
    4c68:	8f 4e 12 00 	mov	r14,	18(r15)	; 0x0012
    4c6c:	1c 41 38 00 	mov	56(r1),	r12	;0x00038
    4c70:	1c 51 06 00 	add	6(r1),	r12	;
    4c74:	8f 4c 14 00 	mov	r12,	20(r15)	; 0x0014
    4c78:	1d 41 48 00 	mov	72(r1),	r13	;0x00048
    4c7c:	1d 61 1a 00 	addc	26(r1),	r13	;0x0001a
    4c80:	8f 4d 16 00 	mov	r13,	22(r15)	; 0x0016
    4c84:	1e 41 3a 00 	mov	58(r1),	r14	;0x0003a
    4c88:	1e 51 18 00 	add	24(r1),	r14	;0x00018
    4c8c:	8f 4e 18 00 	mov	r14,	24(r15)	; 0x0018
    4c90:	1c 41 4a 00 	mov	74(r1),	r12	;0x0004a
    4c94:	1c 61 28 00 	addc	40(r1),	r12	;0x00028
    4c98:	8f 4c 1a 00 	mov	r12,	26(r15)	; 0x001a
    4c9c:	1d 41 3c 00 	mov	60(r1),	r13	;0x0003c
    4ca0:	1d 51 16 00 	add	22(r1),	r13	;0x00016
    4ca4:	8f 4d 1c 00 	mov	r13,	28(r15)	; 0x001c
    4ca8:	1e 41 4c 00 	mov	76(r1),	r14	;0x0004c
    4cac:	1e 61 26 00 	addc	38(r1),	r14	;0x00026
    4cb0:	8f 4e 1e 00 	mov	r14,	30(r15)	; 0x001e
    4cb4:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    4cb8:	1c 51 14 00 	add	20(r1),	r12	;0x00014
    4cbc:	8f 4c 20 00 	mov	r12,	32(r15)	; 0x0020
    4cc0:	1d 41 4e 00 	mov	78(r1),	r13	;0x0004e
    4cc4:	1d 61 24 00 	addc	36(r1),	r13	;0x00024
    4cc8:	8f 4d 22 00 	mov	r13,	34(r15)	; 0x0022
    4ccc:	1e 41 40 00 	mov	64(r1),	r14	;0x00040
    4cd0:	1e 51 12 00 	add	18(r1),	r14	;0x00012
    4cd4:	8f 4e 24 00 	mov	r14,	36(r15)	; 0x0024
    4cd8:	1c 41 50 00 	mov	80(r1),	r12	;0x00050
    4cdc:	1c 61 22 00 	addc	34(r1),	r12	;0x00022
    4ce0:	8f 4c 26 00 	mov	r12,	38(r15)	; 0x0026
    4ce4:	8f 43 28 00 	mov	#0,	40(r15)	;r3 As==00, 0x0028
    4ce8:	8f 43 2a 00 	mov	#0,	42(r15)	;r3 As==00, 0x002a
    4cec:	91 43 06 00 	mov	#1,	6(r1)	;r3 As==01
    4cf0:	30 40 94 42 	br	#0x4294		;

00004cf4 <.L25>:
    4cf4:	81 93 06 00 	cmp	#0,	6(r1)	;r3 As==00
    4cf8:	08 20       	jnz	$+18     	;abs 0x4d0a

00004cfa <.L5>:
    4cfa:	31 50 52 01 	add	#338,	r1	;#0x0152
    4cfe:	34 41       	pop	r4		;
    4d00:	35 41       	pop	r5		;
    4d02:	36 41       	pop	r6		;
    4d04:	37 41       	pop	r7		;
    4d06:	3a 41       	pop	r10		;
    4d08:	30 41       	ret			

00004d0a <.L26>:
    4d0a:	3c 40 36 01 	mov	#310,	r12	;#0x0136
    4d0e:	b0 12 f8 40 	call	#16632		;#0x40f8
    4d12:	f3 3f       	jmp	$-24     	;abs 0x4cfa

00004d14 <sha256_final>:
    4d14:	0a 12       	push	r10		;
    4d16:	07 12       	push	r7		;
    4d18:	06 12       	push	r6		;
    4d1a:	05 12       	push	r5		;
    4d1c:	04 12       	push	r4		;
    4d1e:	31 80 1a 00 	sub	#26,	r1	;#0x001a
    4d22:	07 4c       	mov	r12,	r7	;
    4d24:	05 4d       	mov	r13,	r5	;
    4d26:	1c 4c 28 00 	mov	40(r12),r12	;0x00028
    4d2a:	1d 47 2a 00 	mov	42(r7),	r13	;0x0002a
    4d2e:	7e 40 78 00 	mov.b	#120,	r14	;#0x0078
    4d32:	4f 43       	clr.b	r15		;
    4d34:	0e 8c       	sub	r12,	r14	;
    4d36:	0f 7d       	subc	r13,	r15	;
    4d38:	81 4e 06 00 	mov	r14,	6(r1)	;
    4d3c:	81 4f 08 00 	mov	r15,	8(r1)	;
    4d40:	0f 93       	cmp	#0,	r15	;r3 As==00
    4d42:	09 20       	jnz	$+20     	;abs 0x4d56
    4d44:	1e 41 08 00 	mov	8(r1),	r14	;
    4d48:	0e 93       	cmp	#0,	r14	;r3 As==00
    4d4a:	0e 20       	jnz	$+30     	;abs 0x4d68
    4d4c:	7f 40 40 00 	mov.b	#64,	r15	;#0x0040
    4d50:	1f 91 06 00 	cmp	6(r1),	r15	;
    4d54:	09 2c       	jc	$+20     	;abs 0x4d68

00004d56 <.L32>:
    4d56:	7e 40 38 00 	mov.b	#56,	r14	;#0x0038
    4d5a:	4f 43       	clr.b	r15		;
    4d5c:	0e 8c       	sub	r12,	r14	;
    4d5e:	0f 7d       	subc	r13,	r15	;
    4d60:	81 4e 06 00 	mov	r14,	6(r1)	;
    4d64:	81 4f 08 00 	mov	r15,	8(r1)	;

00004d68 <.L28>:
    4d68:	28 47       	mov	@r7,	r8	;
    4d6a:	19 47 02 00 	mov	2(r7),	r9	;
    4d6e:	1a 47 04 00 	mov	4(r7),	r10	;
    4d72:	1b 47 06 00 	mov	6(r7),	r11	;
    4d76:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4d7a:	b0 12 72 50 	call	#20594		;#0x5072
    4d7e:	81 4d 04 00 	mov	r13,	4(r1)	;
    4d82:	81 4c 02 00 	mov	r12,	2(r1)	;
    4d86:	a1 47 00 00 	mov	@r7,	0(r1)	;
    4d8a:	1c 47 02 00 	mov	2(r7),	r12	;
    4d8e:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4d92:	0a 4c       	mov	r12,	r10	;
    4d94:	2c 41       	mov	@r1,	r12	;
    4d96:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4d9a:	0a dc       	bis	r12,	r10	;
    4d9c:	2c 41       	mov	@r1,	r12	;
    4d9e:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4da2:	06 4c       	mov	r12,	r6	;
    4da4:	1c 47 02 00 	mov	2(r7),	r12	;
    4da8:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4dac:	0c d6       	bis	r6,	r12	;
    4dae:	04 4a       	mov	r10,	r4	;
    4db0:	34 f0 00 ff 	and	#-256,	r4	;#0xff00
    4db4:	3c f0 00 ff 	and	#-256,	r12	;#0xff00
    4db8:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    4dbc:	1c 47 02 00 	mov	2(r7),	r12	;
    4dc0:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4dc4:	06 4c       	mov	r12,	r6	;
    4dc6:	2c 41       	mov	@r1,	r12	;
    4dc8:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4dcc:	06 dc       	bis	r12,	r6	;
    4dce:	76 f0 ff 00 	and.b	#255,	r6	;#0x00ff
    4dd2:	0c 4a       	mov	r10,	r12	;
    4dd4:	7c f0 ff 00 	and.b	#255,	r12	;#0x00ff
    4dd8:	1c d1 0a 00 	bis	10(r1),	r12	;0x0000a
    4ddc:	0d 44       	mov	r4,	r13	;
    4dde:	0d d6       	bis	r6,	r13	;
    4de0:	08 4d       	mov	r13,	r8	;
    4de2:	09 4c       	mov	r12,	r9	;
    4de4:	4a 43       	clr.b	r10		;
    4de6:	4b 43       	clr.b	r11		;
    4de8:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4dec:	b0 12 ac 4f 	call	#20396		;#0x4fac
    4df0:	81 4c 00 00 	mov	r12,	0(r1)	;
    4df4:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4df8:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    4dfc:	81 4f 0e 00 	mov	r15,	14(r1)	; 0x000e
    4e00:	1c 41 04 00 	mov	4(r1),	r12	;
    4e04:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4e08:	04 4c       	mov	r12,	r4	;
    4e0a:	1c 41 02 00 	mov	2(r1),	r12	;
    4e0e:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4e12:	04 dc       	bis	r12,	r4	;
    4e14:	1c 41 02 00 	mov	2(r1),	r12	;
    4e18:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4e1c:	0a 4c       	mov	r12,	r10	;
    4e1e:	1c 41 04 00 	mov	4(r1),	r12	;
    4e22:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4e26:	0a dc       	bis	r12,	r10	;
    4e28:	0f 44       	mov	r4,	r15	;
    4e2a:	3f f0 00 ff 	and	#-256,	r15	;#0xff00
    4e2e:	81 4f 10 00 	mov	r15,	16(r1)	; 0x0010
    4e32:	3a f0 00 ff 	and	#-256,	r10	;#0xff00
    4e36:	1c 41 04 00 	mov	4(r1),	r12	;
    4e3a:	b0 12 e6 4f 	call	#20454		;#0x4fe6
    4e3e:	06 4c       	mov	r12,	r6	;
    4e40:	1c 41 02 00 	mov	2(r1),	r12	;
    4e44:	b0 12 5c 4f 	call	#20316		;#0x4f5c
    4e48:	06 dc       	bis	r12,	r6	;
    4e4a:	76 f0 ff 00 	and.b	#255,	r6	;#0x00ff
    4e4e:	0c 44       	mov	r4,	r12	;
    4e50:	7c f0 ff 00 	and.b	#255,	r12	;#0x00ff
    4e54:	0a dc       	bis	r12,	r10	;
    4e56:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    4e5a:	0d d6       	bis	r6,	r13	;
    4e5c:	2d d1       	bis	@r1,	r13	;
    4e5e:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    4e62:	1a d1 0a 00 	bis	10(r1),	r10	;0x0000a
    4e66:	81 4a 14 00 	mov	r10,	20(r1)	; 0x0014
    4e6a:	91 41 0c 00 	mov	12(r1),	22(r1)	;0x0000c, 0x0016
    4e6e:	16 00 
    4e70:	91 41 0e 00 	mov	14(r1),	24(r1)	;0x0000e, 0x0018
    4e74:	18 00 
    4e76:	3a 40 a0 41 	mov	#16800,	r10	;#0x41a0
    4e7a:	1e 41 06 00 	mov	6(r1),	r14	;
    4e7e:	1f 41 08 00 	mov	8(r1),	r15	;
    4e82:	3d 40 92 50 	mov	#20626,	r13	;#0x5092
    4e86:	0c 47       	mov	r7,	r12	;
    4e88:	8a 12       	call	r10		;
    4e8a:	7e 42       	mov.b	#8,	r14	;r2 As==11
    4e8c:	4f 43       	clr.b	r15		;
    4e8e:	0d 41       	mov	r1,	r13	;
    4e90:	3d 50 12 00 	add	#18,	r13	;#0x0012
    4e94:	0c 47       	mov	r7,	r12	;
    4e96:	8a 12       	call	r10		;
    4e98:	05 93       	cmp	#0,	r5	;r3 As==00
    4e9a:	51 24       	jz	$+164    	;abs 0x4f3e
    4e9c:	0a 47       	mov	r7,	r10	;
    4e9e:	3a 52       	add	#8,	r10	;r2 As==11
    4ea0:	04 45       	mov	r5,	r4	;
    4ea2:	34 50 20 00 	add	#32,	r4	;#0x0020
    4ea6:	76 40 18 00 	mov.b	#24,	r6	;#0x0018

00004eaa <.L31>:
    4eaa:	2c 4a       	mov	@r10,	r12	;
    4eac:	1d 4a 02 00 	mov	2(r10),	r13	;
    4eb0:	0e 46       	mov	r6,	r14	;
    4eb2:	b0 12 6c 50 	call	#20588		;#0x506c
    4eb6:	c5 4c 00 00 	mov.b	r12,	0(r5)	;
    4eba:	3c 4a       	mov	@r10+,	r12	;
    4ebc:	3d 4a       	mov	@r10+,	r13	;
    4ebe:	12 c3       	clrc			
    4ec0:	0d 10       	rrc	r13		;
    4ec2:	0c 10       	rrc	r12		;
    4ec4:	12 c3       	clrc			
    4ec6:	0d 10       	rrc	r13		;
    4ec8:	0c 10       	rrc	r12		;
    4eca:	12 c3       	clrc			
    4ecc:	0d 10       	rrc	r13		;
    4ece:	0c 10       	rrc	r12		;
    4ed0:	12 c3       	clrc			
    4ed2:	0d 10       	rrc	r13		;
    4ed4:	0c 10       	rrc	r12		;
    4ed6:	12 c3       	clrc			
    4ed8:	0d 10       	rrc	r13		;
    4eda:	0c 10       	rrc	r12		;
    4edc:	12 c3       	clrc			
    4ede:	0d 10       	rrc	r13		;
    4ee0:	0c 10       	rrc	r12		;
    4ee2:	12 c3       	clrc			
    4ee4:	0d 10       	rrc	r13		;
    4ee6:	0c 10       	rrc	r12		;
    4ee8:	12 c3       	clrc			
    4eea:	0d 10       	rrc	r13		;
    4eec:	0c 10       	rrc	r12		;
    4eee:	12 c3       	clrc			
    4ef0:	0d 10       	rrc	r13		;
    4ef2:	0c 10       	rrc	r12		;
    4ef4:	12 c3       	clrc			
    4ef6:	0d 10       	rrc	r13		;
    4ef8:	0c 10       	rrc	r12		;
    4efa:	12 c3       	clrc			
    4efc:	0d 10       	rrc	r13		;
    4efe:	0c 10       	rrc	r12		;
    4f00:	12 c3       	clrc			
    4f02:	0d 10       	rrc	r13		;
    4f04:	0c 10       	rrc	r12		;
    4f06:	12 c3       	clrc			
    4f08:	0d 10       	rrc	r13		;
    4f0a:	0c 10       	rrc	r12		;
    4f0c:	12 c3       	clrc			
    4f0e:	0d 10       	rrc	r13		;
    4f10:	0c 10       	rrc	r12		;
    4f12:	12 c3       	clrc			
    4f14:	0d 10       	rrc	r13		;
    4f16:	0c 10       	rrc	r12		;
    4f18:	12 c3       	clrc			
    4f1a:	0d 10       	rrc	r13		;
    4f1c:	0c 10       	rrc	r12		;
    4f1e:	c5 4c 01 00 	mov.b	r12,	1(r5)	;
    4f22:	1c 4a fc ff 	mov	-4(r10),r12	;
    4f26:	1d 4a fe ff 	mov	-2(r10),r13	;
    4f2a:	b0 12 32 50 	call	#20530		;#0x5032
    4f2e:	c5 4c 02 00 	mov.b	r12,	2(r5)	;
    4f32:	d5 4a fc ff 	mov.b	-4(r10),3(r5)	;
    4f36:	03 00 
    4f38:	25 52       	add	#4,	r5	;r2 As==10
    4f3a:	05 94       	cmp	r4,	r5	;
    4f3c:	b6 23       	jnz	$-146    	;abs 0x4eaa

00004f3e <.L27>:
    4f3e:	31 50 1a 00 	add	#26,	r1	;#0x001a
    4f42:	34 41       	pop	r4		;
    4f44:	35 41       	pop	r5		;
    4f46:	36 41       	pop	r6		;
    4f48:	37 41       	pop	r7		;
    4f4a:	3a 41       	pop	r10		;
    4f4c:	30 41       	ret			

00004f4e <__mspabi_slli_15>:
    4f4e:	0c 5c       	rla	r12		;

00004f50 <__mspabi_slli_14>:
    4f50:	0c 5c       	rla	r12		;

00004f52 <__mspabi_slli_13>:
    4f52:	0c 5c       	rla	r12		;

00004f54 <__mspabi_slli_12>:
    4f54:	0c 5c       	rla	r12		;

00004f56 <__mspabi_slli_11>:
    4f56:	0c 5c       	rla	r12		;

00004f58 <__mspabi_slli_10>:
    4f58:	0c 5c       	rla	r12		;

00004f5a <__mspabi_slli_9>:
    4f5a:	0c 5c       	rla	r12		;

00004f5c <__mspabi_slli_8>:
    4f5c:	0c 5c       	rla	r12		;

00004f5e <__mspabi_slli_7>:
    4f5e:	0c 5c       	rla	r12		;

00004f60 <__mspabi_slli_6>:
    4f60:	0c 5c       	rla	r12		;

00004f62 <__mspabi_slli_5>:
    4f62:	0c 5c       	rla	r12		;

00004f64 <__mspabi_slli_4>:
    4f64:	0c 5c       	rla	r12		;

00004f66 <__mspabi_slli_3>:
    4f66:	0c 5c       	rla	r12		;

00004f68 <__mspabi_slli_2>:
    4f68:	0c 5c       	rla	r12		;

00004f6a <__mspabi_slli_1>:
    4f6a:	0c 5c       	rla	r12		;
    4f6c:	30 41       	ret			

00004f6e <__mspabi_slll_15>:
    4f6e:	0c 5c       	rla	r12		;
    4f70:	0d 6d       	rlc	r13		;

00004f72 <__mspabi_slll_14>:
    4f72:	0c 5c       	rla	r12		;
    4f74:	0d 6d       	rlc	r13		;

00004f76 <__mspabi_slll_13>:
    4f76:	0c 5c       	rla	r12		;
    4f78:	0d 6d       	rlc	r13		;

00004f7a <__mspabi_slll_12>:
    4f7a:	0c 5c       	rla	r12		;
    4f7c:	0d 6d       	rlc	r13		;

00004f7e <__mspabi_slll_11>:
    4f7e:	0c 5c       	rla	r12		;
    4f80:	0d 6d       	rlc	r13		;

00004f82 <__mspabi_slll_10>:
    4f82:	0c 5c       	rla	r12		;
    4f84:	0d 6d       	rlc	r13		;

00004f86 <__mspabi_slll_9>:
    4f86:	0c 5c       	rla	r12		;
    4f88:	0d 6d       	rlc	r13		;

00004f8a <__mspabi_slll_8>:
    4f8a:	0c 5c       	rla	r12		;
    4f8c:	0d 6d       	rlc	r13		;

00004f8e <__mspabi_slll_7>:
    4f8e:	0c 5c       	rla	r12		;
    4f90:	0d 6d       	rlc	r13		;

00004f92 <__mspabi_slll_6>:
    4f92:	0c 5c       	rla	r12		;
    4f94:	0d 6d       	rlc	r13		;

00004f96 <__mspabi_slll_5>:
    4f96:	0c 5c       	rla	r12		;
    4f98:	0d 6d       	rlc	r13		;

00004f9a <__mspabi_slll_4>:
    4f9a:	0c 5c       	rla	r12		;
    4f9c:	0d 6d       	rlc	r13		;

00004f9e <__mspabi_slll_3>:
    4f9e:	0c 5c       	rla	r12		;
    4fa0:	0d 6d       	rlc	r13		;

00004fa2 <__mspabi_slll_2>:
    4fa2:	0c 5c       	rla	r12		;
    4fa4:	0d 6d       	rlc	r13		;

00004fa6 <__mspabi_slll_1>:
    4fa6:	0c 5c       	rla	r12		;
    4fa8:	0d 6d       	rlc	r13		;
    4faa:	30 41       	ret			

00004fac <__mspabi_sllll>:
    4fac:	0f 4b       	mov	r11,	r15	;
    4fae:	0b 4c       	mov	r12,	r11	;
    4fb0:	0e 4a       	mov	r10,	r14	;
    4fb2:	0d 49       	mov	r9,	r13	;
    4fb4:	0c 48       	mov	r8,	r12	;
    4fb6:	0b 93       	cmp	#0,	r11	;r3 As==00
    4fb8:	01 20       	jnz	$+4      	;abs 0x4fbc
    4fba:	30 41       	ret			

00004fbc <.L1^B3>:
    4fbc:	0c 5c       	rla	r12		;
    4fbe:	0d 6d       	rlc	r13		;
    4fc0:	0e 6e       	rlc	r14		;
    4fc2:	0f 6f       	rlc	r15		;
    4fc4:	3b 53       	add	#-1,	r11	;r3 As==11
    4fc6:	fa 23       	jnz	$-10     	;abs 0x4fbc
    4fc8:	30 41       	ret			

00004fca <__mspabi_srli_15>:
    4fca:	12 c3       	clrc			
    4fcc:	0c 10       	rrc	r12		;

00004fce <__mspabi_srli_14>:
    4fce:	12 c3       	clrc			
    4fd0:	0c 10       	rrc	r12		;

00004fd2 <__mspabi_srli_13>:
    4fd2:	12 c3       	clrc			
    4fd4:	0c 10       	rrc	r12		;

00004fd6 <__mspabi_srli_12>:
    4fd6:	12 c3       	clrc			
    4fd8:	0c 10       	rrc	r12		;

00004fda <__mspabi_srli_11>:
    4fda:	12 c3       	clrc			
    4fdc:	0c 10       	rrc	r12		;

00004fde <__mspabi_srli_10>:
    4fde:	12 c3       	clrc			
    4fe0:	0c 10       	rrc	r12		;

00004fe2 <__mspabi_srli_9>:
    4fe2:	12 c3       	clrc			
    4fe4:	0c 10       	rrc	r12		;

00004fe6 <__mspabi_srli_8>:
    4fe6:	12 c3       	clrc			
    4fe8:	0c 10       	rrc	r12		;

00004fea <__mspabi_srli_7>:
    4fea:	12 c3       	clrc			
    4fec:	0c 10       	rrc	r12		;

00004fee <__mspabi_srli_6>:
    4fee:	12 c3       	clrc			
    4ff0:	0c 10       	rrc	r12		;

00004ff2 <__mspabi_srli_5>:
    4ff2:	12 c3       	clrc			
    4ff4:	0c 10       	rrc	r12		;

00004ff6 <__mspabi_srli_4>:
    4ff6:	12 c3       	clrc			
    4ff8:	0c 10       	rrc	r12		;

00004ffa <__mspabi_srli_3>:
    4ffa:	12 c3       	clrc			
    4ffc:	0c 10       	rrc	r12		;

00004ffe <__mspabi_srli_2>:
    4ffe:	12 c3       	clrc			
    5000:	0c 10       	rrc	r12		;

00005002 <__mspabi_srli_1>:
    5002:	12 c3       	clrc			
    5004:	0c 10       	rrc	r12		;
    5006:	30 41       	ret			

00005008 <__mspabi_srll_15>:
    5008:	12 c3       	clrc			
    500a:	0d 10       	rrc	r13		;
    500c:	0c 10       	rrc	r12		;

0000500e <__mspabi_srll_14>:
    500e:	12 c3       	clrc			
    5010:	0d 10       	rrc	r13		;
    5012:	0c 10       	rrc	r12		;

00005014 <__mspabi_srll_13>:
    5014:	12 c3       	clrc			
    5016:	0d 10       	rrc	r13		;
    5018:	0c 10       	rrc	r12		;

0000501a <__mspabi_srll_12>:
    501a:	12 c3       	clrc			
    501c:	0d 10       	rrc	r13		;
    501e:	0c 10       	rrc	r12		;

00005020 <__mspabi_srll_11>:
    5020:	12 c3       	clrc			
    5022:	0d 10       	rrc	r13		;
    5024:	0c 10       	rrc	r12		;

00005026 <__mspabi_srll_10>:
    5026:	12 c3       	clrc			
    5028:	0d 10       	rrc	r13		;
    502a:	0c 10       	rrc	r12		;

0000502c <__mspabi_srll_9>:
    502c:	12 c3       	clrc			
    502e:	0d 10       	rrc	r13		;
    5030:	0c 10       	rrc	r12		;

00005032 <__mspabi_srll_8>:
    5032:	12 c3       	clrc			
    5034:	0d 10       	rrc	r13		;
    5036:	0c 10       	rrc	r12		;

00005038 <__mspabi_srll_7>:
    5038:	12 c3       	clrc			
    503a:	0d 10       	rrc	r13		;
    503c:	0c 10       	rrc	r12		;

0000503e <__mspabi_srll_6>:
    503e:	12 c3       	clrc			
    5040:	0d 10       	rrc	r13		;
    5042:	0c 10       	rrc	r12		;

00005044 <__mspabi_srll_5>:
    5044:	12 c3       	clrc			
    5046:	0d 10       	rrc	r13		;
    5048:	0c 10       	rrc	r12		;

0000504a <__mspabi_srll_4>:
    504a:	12 c3       	clrc			
    504c:	0d 10       	rrc	r13		;
    504e:	0c 10       	rrc	r12		;

00005050 <__mspabi_srll_3>:
    5050:	12 c3       	clrc			
    5052:	0d 10       	rrc	r13		;
    5054:	0c 10       	rrc	r12		;

00005056 <__mspabi_srll_2>:
    5056:	12 c3       	clrc			
    5058:	0d 10       	rrc	r13		;
    505a:	0c 10       	rrc	r12		;

0000505c <__mspabi_srll_1>:
    505c:	12 c3       	clrc			
    505e:	0d 10       	rrc	r13		;
    5060:	0c 10       	rrc	r12		;
    5062:	30 41       	ret			

00005064 <.L1^B2>:
    5064:	3e 53       	add	#-1,	r14	;r3 As==11
    5066:	12 c3       	clrc			
    5068:	0d 10       	rrc	r13		;
    506a:	0c 10       	rrc	r12		;

0000506c <__mspabi_srll>:
    506c:	0e 93       	cmp	#0,	r14	;r3 As==00
    506e:	fa 23       	jnz	$-10     	;abs 0x5064
    5070:	30 41       	ret			

00005072 <__mspabi_srlll>:
    5072:	0f 4b       	mov	r11,	r15	;
    5074:	0b 4c       	mov	r12,	r11	;
    5076:	0e 4a       	mov	r10,	r14	;
    5078:	0d 49       	mov	r9,	r13	;
    507a:	0c 48       	mov	r8,	r12	;
    507c:	0b 93       	cmp	#0,	r11	;r3 As==00
    507e:	01 20       	jnz	$+4      	;abs 0x5082
    5080:	30 41       	ret			

00005082 <.L1^B3>:
    5082:	12 c3       	clrc			
    5084:	0f 10       	rrc	r15		;
    5086:	0e 10       	rrc	r14		;
    5088:	0d 10       	rrc	r13		;
    508a:	0c 10       	rrc	r12		;
    508c:	3b 53       	add	#-1,	r11	;r3 As==11
    508e:	f9 23       	jnz	$-12     	;abs 0x5082
    5090:	30 41       	ret			
