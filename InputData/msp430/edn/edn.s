
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/edn/edn.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 3e 40 	call	#16446		;#0x403e
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <__mspabi_func_epilog_7>:
    4024:	34 41       	pop	r4		;

00004026 <__mspabi_func_epilog_6>:
    4026:	35 41       	pop	r5		;

00004028 <__mspabi_func_epilog_5>:
    4028:	36 41       	pop	r6		;

0000402a <__mspabi_func_epilog_4>:
    402a:	37 41       	pop	r7		;

0000402c <__mspabi_func_epilog_3>:
    402c:	38 41       	pop	r8		;

0000402e <__mspabi_func_epilog_2>:
    402e:	39 41       	pop	r9		;

00004030 <__mspabi_func_epilog_1>:
    4030:	3a 41       	pop	r10		;
    4032:	30 41       	ret			

00004034 <putchar_uart>:
    4034:	82 4c 06 00 	mov	r12,	&0x0006	;
    4038:	82 4d 08 00 	mov	r13,	&0x0008	;
    403c:	30 41       	ret			

0000403e <main>:
    403e:	b0 12 74 48 	call	#18548		;#0x4874
    4042:	4c 43       	clr.b	r12		;
    4044:	30 41       	ret			

00004046 <vec_mpy1>:
    4046:	0a 12       	push	r10		;
    4048:	07 12       	push	r7		;
    404a:	06 12       	push	r6		;
    404c:	05 12       	push	r5		;
    404e:	04 12       	push	r4		;
    4050:	05 4c       	mov	r12,	r5	;
    4052:	04 4e       	mov	r14,	r4	;
    4054:	0a 4c       	mov	r12,	r10	;
    4056:	07 4d       	mov	r13,	r7	;
    4058:	35 50 20 00 	add	#32,	r5	;#0x0020

0000405c <.L2>:
    405c:	36 4a       	mov	@r10+,	r6	;
    405e:	0d 44       	mov	r4,	r13	;
    4060:	3c 47       	mov	@r7+,	r12	;
    4062:	b0 12 7c 4a 	call	#19068		;#0x4a7c
    4066:	b0 12 bc 49 	call	#18876		;#0x49bc
    406a:	0c 56       	add	r6,	r12	;
    406c:	8a 4c fe ff 	mov	r12,	-2(r10)	; 0xfffe
    4070:	0a 95       	cmp	r5,	r10	;
    4072:	f4 23       	jnz	$-22     	;abs 0x405c
    4074:	34 41       	pop	r4		;
    4076:	35 41       	pop	r5		;
    4078:	36 41       	pop	r6		;
    407a:	37 41       	pop	r7		;
    407c:	3a 41       	pop	r10		;
    407e:	30 41       	ret			

00004080 <mac>:
    4080:	0a 12       	push	r10		;
    4082:	07 12       	push	r7		;
    4084:	06 12       	push	r6		;
    4086:	05 12       	push	r5		;
    4088:	04 12       	push	r4		;
    408a:	31 82       	sub	#8,	r1	;r2 As==11
    408c:	04 4d       	mov	r13,	r4	;
    408e:	81 4e 04 00 	mov	r14,	4(r1)	;
    4092:	81 4f 06 00 	mov	r15,	6(r1)	;
    4096:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    409a:	a1 4d 00 00 	mov	@r13,	0(r1)	;
    409e:	91 4d 02 00 	mov	2(r13),	2(r1)	;
    40a2:	02 00 
    40a4:	07 44       	mov	r4,	r7	;
    40a6:	05 4c       	mov	r12,	r5	;
    40a8:	34 50 20 00 	add	#32,	r4	;#0x0020

000040ac <.L5>:
    40ac:	3a 47       	mov	@r7+,	r10	;
    40ae:	36 40 7c 4a 	mov	#19068,	r6	;#0x4a7c
    40b2:	3d 45       	mov	@r5+,	r13	;
    40b4:	0c 4a       	mov	r10,	r12	;
    40b6:	86 12       	call	r6		;
    40b8:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40bc:	0d 7d       	subc	r13,	r13	;
    40be:	3d e3       	inv	r13		;
    40c0:	2e 41       	mov	@r1,	r14	;
    40c2:	1f 41 02 00 	mov	2(r1),	r15	;
    40c6:	0e 5c       	add	r12,	r14	;
    40c8:	0f 6d       	addc	r13,	r15	;
    40ca:	81 4e 00 00 	mov	r14,	0(r1)	;
    40ce:	81 4f 02 00 	mov	r15,	2(r1)	;
    40d2:	0d 4a       	mov	r10,	r13	;
    40d4:	0c 4a       	mov	r10,	r12	;
    40d6:	86 12       	call	r6		;
    40d8:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40dc:	0d 7d       	subc	r13,	r13	;
    40de:	3d e3       	inv	r13		;
    40e0:	1e 41 04 00 	mov	4(r1),	r14	;
    40e4:	1f 41 06 00 	mov	6(r1),	r15	;
    40e8:	0e 5c       	add	r12,	r14	;
    40ea:	0f 6d       	addc	r13,	r15	;
    40ec:	81 4e 04 00 	mov	r14,	4(r1)	;
    40f0:	81 4f 06 00 	mov	r15,	6(r1)	;
    40f4:	07 94       	cmp	r4,	r7	;
    40f6:	da 23       	jnz	$-74     	;abs 0x40ac
    40f8:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    40fc:	af 41 00 00 	mov	@r1,	0(r15)	;
    4100:	9f 41 02 00 	mov	2(r1),	2(r15)	;
    4104:	02 00 
    4106:	1c 41 04 00 	mov	4(r1),	r12	;
    410a:	1d 41 06 00 	mov	6(r1),	r13	;
    410e:	31 52       	add	#8,	r1	;r2 As==11
    4110:	34 41       	pop	r4		;
    4112:	35 41       	pop	r5		;
    4114:	36 41       	pop	r6		;
    4116:	37 41       	pop	r7		;
    4118:	3a 41       	pop	r10		;
    411a:	30 41       	ret			

0000411c <fir>:
    411c:	0a 12       	push	r10		;
    411e:	07 12       	push	r7		;
    4120:	06 12       	push	r6		;
    4122:	05 12       	push	r5		;
    4124:	04 12       	push	r4		;
    4126:	31 82       	sub	#8,	r1	;r2 As==11
    4128:	81 4d 04 00 	mov	r13,	4(r1)	;
    412c:	81 4e 02 00 	mov	r14,	2(r1)	;
    4130:	81 4c 00 00 	mov	r12,	0(r1)	;
    4134:	3c 50 10 00 	add	#16,	r12	;#0x0010
    4138:	81 4c 06 00 	mov	r12,	6(r1)	;
    413c:	04 4d       	mov	r13,	r4	;
    413e:	34 50 10 00 	add	#16,	r4	;#0x0010

00004142 <.L8>:
    4142:	1a 41 04 00 	mov	4(r1),	r10	;
    4146:	25 41       	mov	@r1,	r5	;
    4148:	46 43       	clr.b	r6		;
    414a:	47 43       	clr.b	r7		;

0000414c <.L9>:
    414c:	3d 4a       	mov	@r10+,	r13	;
    414e:	3c 45       	mov	@r5+,	r12	;
    4150:	b0 12 7c 4a 	call	#19068		;#0x4a7c
    4154:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4158:	0d 7d       	subc	r13,	r13	;
    415a:	3d e3       	inv	r13		;
    415c:	06 5c       	add	r12,	r6	;
    415e:	07 6d       	addc	r13,	r7	;
    4160:	0a 94       	cmp	r4,	r10	;
    4162:	f4 23       	jnz	$-22     	;abs 0x414c
    4164:	0c 46       	mov	r6,	r12	;
    4166:	0d 47       	mov	r7,	r13	;
    4168:	b0 12 e6 49 	call	#18918		;#0x49e6
    416c:	1e 41 02 00 	mov	2(r1),	r14	;
    4170:	8e 4c 00 00 	mov	r12,	0(r14)	;
    4174:	8e 4d 02 00 	mov	r13,	2(r14)	;
    4178:	2e 52       	add	#4,	r14	;r2 As==10
    417a:	81 4e 02 00 	mov	r14,	2(r1)	;
    417e:	a1 53 00 00 	incd	0(r1)		;
    4182:	91 91 06 00 	cmp	6(r1),	0(r1)	;
    4186:	00 00 
    4188:	dc 23       	jnz	$-70     	;abs 0x4142
    418a:	31 52       	add	#8,	r1	;r2 As==11
    418c:	34 41       	pop	r4		;
    418e:	35 41       	pop	r5		;
    4190:	36 41       	pop	r6		;
    4192:	37 41       	pop	r7		;
    4194:	3a 41       	pop	r10		;
    4196:	30 41       	ret			

00004198 <fir_no_red_ld>:
    4198:	0a 12       	push	r10		;
    419a:	07 12       	push	r7		;
    419c:	06 12       	push	r6		;
    419e:	05 12       	push	r5		;
    41a0:	04 12       	push	r4		;
    41a2:	31 80 10 00 	sub	#16,	r1	;#0x0010
    41a6:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    41aa:	81 4c 06 00 	mov	r12,	6(r1)	;
    41ae:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    41b2:	3c 50 20 00 	add	#32,	r12	;#0x0020
    41b6:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    41ba:	0c 4d       	mov	r13,	r12	;
    41bc:	3c 50 12 00 	add	#18,	r12	;#0x0012
    41c0:	81 4c 08 00 	mov	r12,	8(r1)	;
    41c4:	20 3c       	jmp	$+66     	;abs 0x4206

000041c6 <.L18>:
    41c6:	14 41 02 00 	mov	2(r1),	r4	;
    41ca:	05 4e       	mov	r14,	r5	;
    41cc:	0c 46       	mov	r6,	r12	;
    41ce:	0d 44       	mov	r4,	r13	;
    41d0:	b0 12 e6 49 	call	#18918		;#0x49e6
    41d4:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    41d8:	8e 4c 00 00 	mov	r12,	0(r14)	;
    41dc:	8e 4d 02 00 	mov	r13,	2(r14)	;
    41e0:	0c 47       	mov	r7,	r12	;
    41e2:	0d 45       	mov	r5,	r13	;
    41e4:	b0 12 e6 49 	call	#18918		;#0x49e6
    41e8:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    41ec:	8e 4c 04 00 	mov	r12,	4(r14)	;
    41f0:	8e 4d 06 00 	mov	r13,	6(r14)	;
    41f4:	a1 52 06 00 	add	#4,	6(r1)	;r2 As==10
    41f8:	3e 52       	add	#8,	r14	;r2 As==11
    41fa:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    41fe:	91 91 0e 00 	cmp	14(r1),	6(r1)	;0x0000e
    4202:	06 00 
    4204:	53 24       	jz	$+168    	;abs 0x42ac

00004206 <.L14>:
    4206:	1e 41 06 00 	mov	6(r1),	r14	;
    420a:	a1 4e 04 00 	mov	@r14,	4(r1)	;
    420e:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    4212:	2a 53       	incd	r10		;
    4214:	47 43       	clr.b	r7		;
    4216:	45 43       	clr.b	r5		;
    4218:	46 43       	clr.b	r6		;
    421a:	44 43       	clr.b	r4		;
    421c:	81 44 02 00 	mov	r4,	2(r1)	;
    4220:	04 4e       	mov	r14,	r4	;
    4222:	81 45 00 00 	mov	r5,	0(r1)	;

00004226 <.L13>:
    4226:	35 40 7c 4a 	mov	#19068,	r5	;#0x4a7c
    422a:	1d 41 04 00 	mov	4(r1),	r13	;
    422e:	1c 4a fe ff 	mov	-2(r10),r12	;
    4232:	85 12       	call	r5		;
    4234:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4238:	0d 7d       	subc	r13,	r13	;
    423a:	3d e3       	inv	r13		;
    423c:	06 5c       	add	r12,	r6	;
    423e:	1e 41 02 00 	mov	2(r1),	r14	;
    4242:	0e 6d       	addc	r13,	r14	;
    4244:	81 4e 02 00 	mov	r14,	2(r1)	;
    4248:	1d 4a fe ff 	mov	-2(r10),r13	;
    424c:	1c 44 02 00 	mov	2(r4),	r12	;
    4250:	85 12       	call	r5		;
    4252:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4256:	0d 7d       	subc	r13,	r13	;
    4258:	3d e3       	inv	r13		;
    425a:	07 5c       	add	r12,	r7	;
    425c:	2e 41       	mov	@r1,	r14	;
    425e:	0e 6d       	addc	r13,	r14	;
    4260:	81 4e 00 00 	mov	r14,	0(r1)	;
    4264:	91 44 04 00 	mov	4(r4),	4(r1)	;
    4268:	04 00 
    426a:	2d 4a       	mov	@r10,	r13	;
    426c:	1c 44 02 00 	mov	2(r4),	r12	;
    4270:	85 12       	call	r5		;
    4272:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4276:	0d 7d       	subc	r13,	r13	;
    4278:	3d e3       	inv	r13		;
    427a:	06 5c       	add	r12,	r6	;
    427c:	1e 41 02 00 	mov	2(r1),	r14	;
    4280:	0e 6d       	addc	r13,	r14	;
    4282:	81 4e 02 00 	mov	r14,	2(r1)	;
    4286:	2d 4a       	mov	@r10,	r13	;
    4288:	1c 44 04 00 	mov	4(r4),	r12	;
    428c:	85 12       	call	r5		;
    428e:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4292:	0d 7d       	subc	r13,	r13	;
    4294:	3d e3       	inv	r13		;
    4296:	07 5c       	add	r12,	r7	;
    4298:	2e 41       	mov	@r1,	r14	;
    429a:	0e 6d       	addc	r13,	r14	;
    429c:	81 4e 00 00 	mov	r14,	0(r1)	;
    42a0:	24 52       	add	#4,	r4	;r2 As==10
    42a2:	2a 52       	add	#4,	r10	;r2 As==10
    42a4:	1a 91 08 00 	cmp	8(r1),	r10	;
    42a8:	be 23       	jnz	$-130    	;abs 0x4226
    42aa:	8d 3f       	jmp	$-228    	;abs 0x41c6

000042ac <.L17>:
    42ac:	31 50 10 00 	add	#16,	r1	;#0x0010
    42b0:	34 41       	pop	r4		;
    42b2:	35 41       	pop	r5		;
    42b4:	36 41       	pop	r6		;
    42b6:	37 41       	pop	r7		;
    42b8:	3a 41       	pop	r10		;
    42ba:	30 41       	ret			

000042bc <latsynth>:
    42bc:	0a 12       	push	r10		;
    42be:	07 12       	push	r7		;
    42c0:	06 12       	push	r6		;
    42c2:	05 12       	push	r5		;
    42c4:	04 12       	push	r4		;
    42c6:	31 80 06 00 	sub	#6,	r1	;
    42ca:	81 4c 04 00 	mov	r12,	4(r1)	;
    42ce:	06 4d       	mov	r13,	r6	;
    42d0:	0a 4e       	mov	r14,	r10	;
    42d2:	07 4f       	mov	r15,	r7	;
    42d4:	05 4e       	mov	r14,	r5	;
    42d6:	0c 4e       	mov	r14,	r12	;
    42d8:	3c 50 ff 7f 	add	#32767,	r12	;#0x7fff
    42dc:	0c 5c       	rla	r12		;
    42de:	1e 41 04 00 	mov	4(r1),	r14	;
    42e2:	0e 5c       	add	r12,	r14	;
    42e4:	0c 5d       	add	r13,	r12	;
    42e6:	2d 4c       	mov	@r12,	r13	;
    42e8:	2c 4e       	mov	@r14,	r12	;
    42ea:	b0 12 7c 4a 	call	#19068		;#0x4a7c
    42ee:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    42f2:	0d 7d       	subc	r13,	r13	;
    42f4:	3d e3       	inv	r13		;
    42f6:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    42fa:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    42fe:	0e 8c       	sub	r12,	r14	;
    4300:	0f 7d       	subc	r13,	r15	;
    4302:	81 4e 00 00 	mov	r14,	0(r1)	;
    4306:	81 4f 02 00 	mov	r15,	2(r1)	;
    430a:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    430e:	37 63       	addc	#-1,	r7	;r3 As==11
    4310:	07 93       	cmp	#0,	r7	;r3 As==00
    4312:	32 38       	jl	$+102    	;abs 0x4378
    4314:	04 4a       	mov	r10,	r4	;
    4316:	04 54       	rla	r4		;
    4318:	1a 41 04 00 	mov	4(r1),	r10	;
    431c:	0a 54       	add	r4,	r10	;
    431e:	06 54       	add	r4,	r6	;
    4320:	1c 41 04 00 	mov	4(r1),	r12	;
    4324:	2c 53       	incd	r12		;
    4326:	04 5c       	add	r12,	r4	;
    4328:	05 55       	rla	r5		;
    432a:	04 85       	sub	r5,	r4	;

0000432c <.L22>:
    432c:	25 4a       	mov	@r10,	r5	;
    432e:	27 46       	mov	@r6,	r7	;
    4330:	0d 47       	mov	r7,	r13	;
    4332:	0c 45       	mov	r5,	r12	;
    4334:	b0 12 7c 4a 	call	#19068		;#0x4a7c
    4338:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    433c:	0d 7d       	subc	r13,	r13	;
    433e:	3d e3       	inv	r13		;
    4340:	81 8c 00 00 	sub	r12,	0(r1)	;
    4344:	81 7d 02 00 	subc	r13,	2(r1)	;
    4348:	1c 41 02 00 	mov	2(r1),	r12	;
    434c:	b0 12 bc 49 	call	#18876		;#0x49bc
    4350:	0d 4c       	mov	r12,	r13	;
    4352:	1c 41 02 00 	mov	2(r1),	r12	;
    4356:	0e 47       	mov	r7,	r14	;
    4358:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    435c:	0f 7f       	subc	r15,	r15	;
    435e:	3f e3       	inv	r15		;
    4360:	b0 12 30 4a 	call	#18992		;#0x4a30
    4364:	07 4d       	mov	r13,	r7	;
    4366:	05 57       	add	r7,	r5	;
    4368:	8a 45 02 00 	mov	r5,	2(r10)	;
    436c:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    4370:	36 50 fe ff 	add	#-2,	r6	;#0xfffe
    4374:	0a 94       	cmp	r4,	r10	;
    4376:	da 23       	jnz	$-74     	;abs 0x432c

00004378 <.L20>:
    4378:	1c 41 02 00 	mov	2(r1),	r12	;
    437c:	1f 41 04 00 	mov	4(r1),	r15	;
    4380:	8f 4c 00 00 	mov	r12,	0(r15)	;
    4384:	2c 41       	mov	@r1,	r12	;
    4386:	1d 41 02 00 	mov	2(r1),	r13	;
    438a:	31 50 06 00 	add	#6,	r1	;
    438e:	34 41       	pop	r4		;
    4390:	35 41       	pop	r5		;
    4392:	36 41       	pop	r6		;
    4394:	37 41       	pop	r7		;
    4396:	3a 41       	pop	r10		;
    4398:	30 41       	ret			

0000439a <iir1>:
    439a:	0a 12       	push	r10		;
    439c:	07 12       	push	r7		;
    439e:	06 12       	push	r6		;
    43a0:	05 12       	push	r5		;
    43a2:	04 12       	push	r4		;
    43a4:	31 80 14 00 	sub	#20,	r1	;#0x0014
    43a8:	05 4c       	mov	r12,	r5	;
    43aa:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
    43ae:	04 4f       	mov	r15,	r4	;
    43b0:	2d 4d       	mov	@r13,	r13	;
    43b2:	06 4d       	mov	r13,	r6	;
    43b4:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    43b8:	07 77       	subc	r7,	r7	;
    43ba:	37 e3       	inv	r7		;
    43bc:	0a 4c       	mov	r12,	r10	;
    43be:	3a 50 20 00 	add	#32,	r10	;#0x0020
    43c2:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    43c6:	81 46 00 00 	mov	r6,	0(r1)	;
    43ca:	81 47 02 00 	mov	r7,	2(r1)	;

000043ce <.L25>:
    43ce:	a1 44 04 00 	mov	@r4,	4(r1)	;
    43d2:	91 44 02 00 	mov	2(r4),	6(r1)	;
    43d6:	06 00 
    43d8:	91 44 04 00 	mov	4(r4),	8(r1)	;
    43dc:	08 00 
    43de:	91 44 06 00 	mov	6(r4),	10(r1)	; 0x000a
    43e2:	0a 00 
    43e4:	37 40 30 4a 	mov	#18992,	r7	;#0x4a30
    43e8:	1e 41 04 00 	mov	4(r1),	r14	;
    43ec:	1f 41 06 00 	mov	6(r1),	r15	;
    43f0:	1b 45 04 00 	mov	4(r5),	r11	;
    43f4:	0c 4b       	mov	r11,	r12	;
    43f6:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    43fa:	0d 7d       	subc	r13,	r13	;
    43fc:	3d e3       	inv	r13		;
    43fe:	87 12       	call	r7		;
    4400:	0a 4c       	mov	r12,	r10	;
    4402:	06 4d       	mov	r13,	r6	;
    4404:	1e 41 08 00 	mov	8(r1),	r14	;
    4408:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    440c:	1b 45 06 00 	mov	6(r5),	r11	;
    4410:	0c 4b       	mov	r11,	r12	;
    4412:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4416:	0d 7d       	subc	r13,	r13	;
    4418:	3d e3       	inv	r13		;
    441a:	87 12       	call	r7		;
    441c:	0c 5a       	add	r10,	r12	;
    441e:	0d 66       	addc	r6,	r13	;
    4420:	b0 12 e6 49 	call	#18918		;#0x49e6
    4424:	0a 4c       	mov	r12,	r10	;
    4426:	2a 51       	add	@r1,	r10	;
    4428:	1d 61 02 00 	addc	2(r1),	r13	;
    442c:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    4430:	1e 41 04 00 	mov	4(r1),	r14	;
    4434:	1f 41 06 00 	mov	6(r1),	r15	;
    4438:	26 45       	mov	@r5,	r6	;
    443a:	0c 46       	mov	r6,	r12	;
    443c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4440:	0d 7d       	subc	r13,	r13	;
    4442:	3d e3       	inv	r13		;
    4444:	87 12       	call	r7		;
    4446:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    444a:	06 4d       	mov	r13,	r6	;
    444c:	1e 41 08 00 	mov	8(r1),	r14	;
    4450:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    4454:	1b 45 02 00 	mov	2(r5),	r11	;
    4458:	0c 4b       	mov	r11,	r12	;
    445a:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    445e:	0d 7d       	subc	r13,	r13	;
    4460:	3d e3       	inv	r13		;
    4462:	87 12       	call	r7		;
    4464:	1c 51 0e 00 	add	14(r1),	r12	;0x0000e
    4468:	0d 66       	addc	r6,	r13	;
    446a:	b0 12 e6 49 	call	#18918		;#0x49e6
    446e:	0c 5a       	add	r10,	r12	;
    4470:	81 4c 00 00 	mov	r12,	0(r1)	;
    4474:	1d 61 0c 00 	addc	12(r1),	r13	;0x0000c
    4478:	81 4d 02 00 	mov	r13,	2(r1)	;
    447c:	94 41 04 00 	mov	4(r1),	4(r4)	;
    4480:	04 00 
    4482:	94 41 06 00 	mov	6(r1),	6(r4)	;
    4486:	06 00 
    4488:	84 4a 00 00 	mov	r10,	0(r4)	;
    448c:	94 41 0c 00 	mov	12(r1),	2(r4)	;0x0000c
    4490:	02 00 
    4492:	35 52       	add	#8,	r5	;r2 As==11
    4494:	34 52       	add	#8,	r4	;r2 As==11
    4496:	81 95 10 00 	cmp	r5,	16(r1)	; 0x0010
    449a:	99 23       	jnz	$-204    	;abs 0x43ce
    449c:	26 41       	mov	@r1,	r6	;
    449e:	17 41 02 00 	mov	2(r1),	r7	;
    44a2:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    44a6:	8a 46 00 00 	mov	r6,	0(r10)	;
    44aa:	8a 47 02 00 	mov	r7,	2(r10)	;
    44ae:	31 50 14 00 	add	#20,	r1	;#0x0014
    44b2:	34 41       	pop	r4		;
    44b4:	35 41       	pop	r5		;
    44b6:	36 41       	pop	r6		;
    44b8:	37 41       	pop	r7		;
    44ba:	3a 41       	pop	r10		;
    44bc:	30 41       	ret			

000044be <jpegdct>:
    44be:	0a 12       	push	r10		;
    44c0:	07 12       	push	r7		;
    44c2:	06 12       	push	r6		;
    44c4:	05 12       	push	r5		;
    44c6:	04 12       	push	r4		;
    44c8:	31 80 6a 00 	sub	#106,	r1	;#0x006a
    44cc:	81 4c 38 00 	mov	r12,	56(r1)	; 0x0038
    44d0:	06 4d       	mov	r13,	r6	;
    44d2:	a1 43 24 00 	mov	#2,	36(r1)	;r3 As==10, 0x0024
    44d6:	b1 40 0e 00 	mov	#14,	38(r1)	;#0x000e, 0x0026
    44da:	26 00 
    44dc:	81 43 34 00 	mov	#0,	52(r1)	;r3 As==00, 0x0034
    44e0:	91 43 36 00 	mov	#1,	54(r1)	;r3 As==01, 0x0036
    44e4:	07 41       	mov	r1,	r7	;
    44e6:	37 50 4a 00 	add	#74,	r7	;#0x004a
    44ea:	81 47 00 00 	mov	r7,	0(r1)	;
    44ee:	86 3d       	jmp	$+782    	;abs 0x47fc

000044f0 <.L41>:
    44f0:	16 41 02 00 	mov	2(r1),	r6	;
    44f4:	1e 41 3a 00 	mov	58(r1),	r14	;0x0003a
    44f8:	1f 41 3c 00 	mov	60(r1),	r15	;0x0003c
    44fc:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    4500:	1d 41 48 00 	mov	72(r1),	r13	;0x00048
    4504:	07 4e       	mov	r14,	r7	;
    4506:	07 5c       	add	r12,	r7	;
    4508:	81 47 0c 00 	mov	r7,	12(r1)	; 0x000c
    450c:	0a 4f       	mov	r15,	r10	;
    450e:	0a 6d       	addc	r13,	r10	;
    4510:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    4514:	0a 4e       	mov	r14,	r10	;
    4516:	0b 4f       	mov	r15,	r11	;
    4518:	0a 8c       	sub	r12,	r10	;
    451a:	0b 7d       	subc	r13,	r11	;
    451c:	81 4a 02 00 	mov	r10,	2(r1)	;
    4520:	81 4b 04 00 	mov	r11,	4(r1)	;
    4524:	1e 41 3e 00 	mov	62(r1),	r14	;0x0003e
    4528:	1f 41 40 00 	mov	64(r1),	r15	;0x00040
    452c:	1c 41 42 00 	mov	66(r1),	r12	;0x00042
    4530:	1d 41 44 00 	mov	68(r1),	r13	;0x00044
    4534:	0b 4e       	mov	r14,	r11	;
    4536:	0b 5c       	add	r12,	r11	;
    4538:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010
    453c:	07 4f       	mov	r15,	r7	;
    453e:	07 6d       	addc	r13,	r7	;
    4540:	81 47 12 00 	mov	r7,	18(r1)	; 0x0012
    4544:	0a 4e       	mov	r14,	r10	;
    4546:	0b 4f       	mov	r15,	r11	;
    4548:	0a 8c       	sub	r12,	r10	;
    454a:	0b 7d       	subc	r13,	r11	;
    454c:	81 4a 06 00 	mov	r10,	6(r1)	;
    4550:	81 4b 08 00 	mov	r11,	8(r1)	;
    4554:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4558:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    455c:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    4560:	0d 67       	addc	r7,	r13	;
    4562:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    4566:	b0 12 2a 4a 	call	#18986		;#0x4a2a
    456a:	17 41 0a 00 	mov	10(r1),	r7	;0x0000a
    456e:	87 4c 00 00 	mov	r12,	0(r7)	;
    4572:	05 47       	mov	r7,	r5	;
    4574:	15 51 28 00 	add	40(r1),	r5	;0x00028
    4578:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    457c:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    4580:	1c 81 10 00 	sub	16(r1),	r12	;0x00010
    4584:	1d 71 12 00 	subc	18(r1),	r13	;0x00012
    4588:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    458c:	b0 12 2a 4a 	call	#18986		;#0x4a2a
    4590:	85 4c 00 00 	mov	r12,	0(r5)	;
    4594:	34 40 7c 4a 	mov	#19068,	r4	;#0x4a7c
    4598:	1d 46 14 00 	mov	20(r6),	r13	;0x00014
    459c:	0c 4a       	mov	r10,	r12	;
    459e:	1c 51 02 00 	add	2(r1),	r12	;
    45a2:	84 12       	call	r4		;
    45a4:	0a 4c       	mov	r12,	r10	;
    45a6:	15 51 22 00 	add	34(r1),	r5	;0x00022
    45aa:	37 40 30 4a 	mov	#18992,	r7	;#0x4a30
    45ae:	1e 41 02 00 	mov	2(r1),	r14	;
    45b2:	1f 41 04 00 	mov	4(r1),	r15	;
    45b6:	1b 46 12 00 	mov	18(r6),	r11	;0x00012
    45ba:	0c 4b       	mov	r11,	r12	;
    45bc:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    45c0:	0d 7d       	subc	r13,	r13	;
    45c2:	3d e3       	inv	r13		;
    45c4:	87 12       	call	r7		;
    45c6:	1e 41 2e 00 	mov	46(r1),	r14	;0x0002e
    45ca:	b0 12 2a 4a 	call	#18986		;#0x4a2a
    45ce:	0c 5a       	add	r10,	r12	;
    45d0:	85 4c 00 00 	mov	r12,	0(r5)	;
    45d4:	15 51 28 00 	add	40(r1),	r5	;0x00028
    45d8:	1e 41 06 00 	mov	6(r1),	r14	;
    45dc:	1f 41 08 00 	mov	8(r1),	r15	;
    45e0:	1b 46 16 00 	mov	22(r6),	r11	;0x00016
    45e4:	0c 4b       	mov	r11,	r12	;
    45e6:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    45ea:	0d 7d       	subc	r13,	r13	;
    45ec:	3d e3       	inv	r13		;
    45ee:	87 12       	call	r7		;
    45f0:	1e 41 2e 00 	mov	46(r1),	r14	;0x0002e
    45f4:	b0 12 2a 4a 	call	#18986		;#0x4a2a
    45f8:	0a 5c       	add	r12,	r10	;
    45fa:	85 4a 00 00 	mov	r10,	0(r5)	;
    45fe:	91 41 4a 00 	mov	74(r1),	6(r1)	;0x0004a
    4602:	06 00 
    4604:	1e 41 06 00 	mov	6(r1),	r14	;
    4608:	91 41 56 00 	mov	86(r1),	20(r1)	;0x00056, 0x0014
    460c:	14 00 
    460e:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4612:	1d 46 04 00 	mov	4(r6),	r13	;
    4616:	0c 5e       	add	r14,	r12	;
    4618:	84 12       	call	r4		;
    461a:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    461e:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4622:	0d 7d       	subc	r13,	r13	;
    4624:	3d e3       	inv	r13		;
    4626:	81 4c 3a 00 	mov	r12,	58(r1)	; 0x003a
    462a:	81 4d 3c 00 	mov	r13,	60(r1)	; 0x003c
    462e:	91 41 4e 00 	mov	78(r1),	22(r1)	;0x0004e, 0x0016
    4632:	16 00 
    4634:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    4638:	91 41 52 00 	mov	82(r1),	24(r1)	;0x00052, 0x0018
    463c:	18 00 
    463e:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4642:	2d 46       	mov	@r6,	r13	;
    4644:	0c 5e       	add	r14,	r12	;
    4646:	84 12       	call	r4		;
    4648:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    464c:	0a 4c       	mov	r12,	r10	;
    464e:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4652:	0b 7b       	subc	r11,	r11	;
    4654:	3b e3       	inv	r11		;
    4656:	81 4a 3e 00 	mov	r10,	62(r1)	; 0x003e
    465a:	81 4b 40 00 	mov	r11,	64(r1)	; 0x0040
    465e:	17 41 06 00 	mov	6(r1),	r7	;
    4662:	17 51 18 00 	add	24(r1),	r7	;0x00018
    4666:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    466a:	1a 51 16 00 	add	22(r1),	r10	;0x00016
    466e:	1d 46 10 00 	mov	16(r6),	r13	;0x00010
    4672:	0c 47       	mov	r7,	r12	;
    4674:	0c 5a       	add	r10,	r12	;
    4676:	84 12       	call	r4		;
    4678:	0d 4c       	mov	r12,	r13	;
    467a:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    467e:	0e 7e       	subc	r14,	r14	;
    4680:	3e e3       	inv	r14		;
    4682:	81 4d 02 00 	mov	r13,	2(r1)	;
    4686:	81 4e 04 00 	mov	r14,	4(r1)	;
    468a:	0d 47       	mov	r7,	r13	;
    468c:	1c 46 02 00 	mov	2(r6),	r12	;
    4690:	84 12       	call	r4		;
    4692:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4696:	0d 7d       	subc	r13,	r13	;
    4698:	3d e3       	inv	r13		;
    469a:	07 4c       	mov	r12,	r7	;
    469c:	17 51 02 00 	add	2(r1),	r7	;
    46a0:	1c 41 04 00 	mov	4(r1),	r12	;
    46a4:	0c 6d       	addc	r13,	r12	;
    46a6:	81 47 42 00 	mov	r7,	66(r1)	; 0x0042
    46aa:	81 4c 44 00 	mov	r12,	68(r1)	; 0x0044
    46ae:	0d 4a       	mov	r10,	r13	;
    46b0:	1c 46 06 00 	mov	6(r6),	r12	;
    46b4:	84 12       	call	r4		;
    46b6:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    46ba:	0d 7d       	subc	r13,	r13	;
    46bc:	3d e3       	inv	r13		;
    46be:	0a 4c       	mov	r12,	r10	;
    46c0:	1a 51 02 00 	add	2(r1),	r10	;
    46c4:	1c 41 04 00 	mov	4(r1),	r12	;
    46c8:	0c 6d       	addc	r13,	r12	;
    46ca:	81 4a 46 00 	mov	r10,	70(r1)	; 0x0046
    46ce:	81 4c 48 00 	mov	r12,	72(r1)	; 0x0048
    46d2:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    46d6:	1e 51 26 00 	add	38(r1),	r14	;0x00026
    46da:	81 4e 02 00 	mov	r14,	2(r1)	;
    46de:	1d 46 08 00 	mov	8(r6),	r13	;
    46e2:	1c 41 06 00 	mov	6(r1),	r12	;
    46e6:	84 12       	call	r4		;
    46e8:	1c 51 1c 00 	add	28(r1),	r12	;0x0001c
    46ec:	0c 57       	add	r7,	r12	;
    46ee:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    46f2:	b0 12 e0 49 	call	#18912		;#0x49e0
    46f6:	1b 41 02 00 	mov	2(r1),	r11	;
    46fa:	8b 4c 00 00 	mov	r12,	0(r11)	;
    46fe:	15 81 24 00 	sub	36(r1),	r5	;0x00024
    4702:	1d 46 0c 00 	mov	12(r6),	r13	;0x0000c
    4706:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    470a:	84 12       	call	r4		;
    470c:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    4710:	0c 5a       	add	r10,	r12	;
    4712:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4716:	b0 12 e0 49 	call	#18912		;#0x49e0
    471a:	85 4c 00 00 	mov	r12,	0(r5)	;
    471e:	15 51 22 00 	add	34(r1),	r5	;0x00022
    4722:	1d 46 0a 00 	mov	10(r6),	r13	;0x0000a
    4726:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    472a:	84 12       	call	r4		;
    472c:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    4730:	0c 57       	add	r7,	r12	;
    4732:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4736:	b0 12 e0 49 	call	#18912		;#0x49e0
    473a:	85 4c 00 00 	mov	r12,	0(r5)	;
    473e:	15 51 22 00 	add	34(r1),	r5	;0x00022
    4742:	1d 46 0e 00 	mov	14(r6),	r13	;0x0000e
    4746:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    474a:	84 12       	call	r4		;
    474c:	1c 51 1c 00 	add	28(r1),	r12	;0x0001c
    4750:	0c 5a       	add	r10,	r12	;
    4752:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4756:	b0 12 e0 49 	call	#18912		;#0x49e0
    475a:	85 4c 00 00 	mov	r12,	0(r5)	;
    475e:	91 51 32 00 	rla	50(r1)		;#0x00032
    4762:	0a 00 
    4764:	b1 53 20 00 	add	#-1,	32(r1)	;r3 As==11, 0x0020
    4768:	81 93 20 00 	cmp	#0,	32(r1)	;r3 As==00, 0x0020
    476c:	2d 24       	jz	$+92     	;abs 0x47c8

0000476e <.L39>:
    476e:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    4772:	0e 4f       	mov	r15,	r14	;
    4774:	1e 51 26 00 	add	38(r1),	r14	;0x00026
    4778:	0c 41       	mov	r1,	r12	;
    477a:	3c 50 3a 00 	add	#58,	r12	;#0x003a
    477e:	0d 4c       	mov	r12,	r13	;
    4780:	15 41 24 00 	mov	36(r1),	r5	;0x00024
    4784:	81 46 02 00 	mov	r6,	2(r1)	;

00004788 <.L36>:
    4788:	26 4f       	mov	@r15,	r6	;
    478a:	27 4e       	mov	@r14,	r7	;
    478c:	04 46       	mov	r6,	r4	;
    478e:	04 57       	add	r7,	r4	;
    4790:	0a 44       	mov	r4,	r10	;
    4792:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4796:	0b 7b       	subc	r11,	r11	;
    4798:	3b e3       	inv	r11		;
    479a:	8c 4a 00 00 	mov	r10,	0(r12)	;
    479e:	8c 4b 02 00 	mov	r11,	2(r12)	;
    47a2:	2c 52       	add	#4,	r12	;r2 As==10
    47a4:	0a 46       	mov	r6,	r10	;
    47a6:	0a 87       	sub	r7,	r10	;
    47a8:	06 4a       	mov	r10,	r6	;
    47aa:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    47ae:	07 77       	subc	r7,	r7	;
    47b0:	37 e3       	inv	r7		;
    47b2:	8d 46 1c 00 	mov	r6,	28(r13)	; 0x001c
    47b6:	8d 47 1e 00 	mov	r7,	30(r13)	; 0x001e
    47ba:	0f 55       	add	r5,	r15	;
    47bc:	0e 85       	sub	r5,	r14	;
    47be:	3d 50 fc ff 	add	#-4,	r13	;#0xfffc
    47c2:	2c 91       	cmp	@r1,	r12	;
    47c4:	e1 23       	jnz	$-60     	;abs 0x4788
    47c6:	94 3e       	jmp	$-726    	;abs 0x44f0

000047c8 <.L37>:
    47c8:	b1 50 07 00 	add	#7,	54(r1)	; 0x0036
    47cc:	36 00 
    47ce:	b1 50 03 00 	add	#3,	52(r1)	; 0x0034
    47d2:	34 00 
    47d4:	4c 43       	clr.b	r12		;
    47d6:	1c 81 24 00 	sub	36(r1),	r12	;0x00024
    47da:	0c 5c       	rla	r12		;
    47dc:	0c 5c       	rla	r12		;
    47de:	0c 5c       	rla	r12		;
    47e0:	3c 50 10 00 	add	#16,	r12	;#0x0010
    47e4:	81 5c 38 00 	add	r12,	56(r1)	; 0x0038
    47e8:	b1 50 62 00 	add	#98,	38(r1)	;#0x0062, 0x0026
    47ec:	26 00 
    47ee:	b1 50 0e 00 	add	#14,	36(r1)	;#0x000e, 0x0024
    47f2:	24 00 
    47f4:	b1 90 0f 00 	cmp	#15,	54(r1)	;#0x000f, 0x0036
    47f8:	36 00 
    47fa:	34 24       	jz	$+106    	;abs 0x4864

000047fc <.L35>:
    47fc:	17 41 34 00 	mov	52(r1),	r7	;0x00034
    4800:	37 50 0d 00 	add	#13,	r7	;#0x000d
    4804:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    4808:	1a 41 24 00 	mov	36(r1),	r10	;0x00024
    480c:	0a 5a       	rla	r10		;
    480e:	0a 5a       	rla	r10		;
    4810:	81 4a 28 00 	mov	r10,	40(r1)	; 0x0028
    4814:	77 40 12 00 	mov.b	#18,	r7	;#0x0012
    4818:	17 81 24 00 	sub	36(r1),	r7	;0x00024
    481c:	81 47 32 00 	mov	r7,	50(r1)	; 0x0032
    4820:	91 41 38 00 	mov	56(r1),	10(r1)	;0x00038, 0x000a
    4824:	0a 00 
    4826:	b1 42 20 00 	mov	#8,	32(r1)	;r2 As==11, 0x0020
    482a:	1b 41 34 00 	mov	52(r1),	r11	;0x00034
    482e:	0a 4b       	mov	r11,	r10	;
    4830:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4834:	0b 7b       	subc	r11,	r11	;
    4836:	3b e3       	inv	r11		;
    4838:	81 4a 2a 00 	mov	r10,	42(r1)	; 0x002a
    483c:	81 4b 2c 00 	mov	r11,	44(r1)	; 0x002c
    4840:	4c 43       	clr.b	r12		;
    4842:	1c 81 24 00 	sub	36(r1),	r12	;0x00024
    4846:	0c 5c       	rla	r12		;
    4848:	81 4c 22 00 	mov	r12,	34(r1)	; 0x0022
    484c:	1b 41 1a 00 	mov	26(r1),	r11	;0x0001a
    4850:	0a 4b       	mov	r11,	r10	;
    4852:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4856:	0b 7b       	subc	r11,	r11	;
    4858:	3b e3       	inv	r11		;
    485a:	81 4a 2e 00 	mov	r10,	46(r1)	; 0x002e
    485e:	81 4b 30 00 	mov	r11,	48(r1)	; 0x0030
    4862:	85 3f       	jmp	$-244    	;abs 0x476e

00004864 <.L34>:
    4864:	31 50 6a 00 	add	#106,	r1	;#0x006a
    4868:	34 41       	pop	r4		;
    486a:	35 41       	pop	r5		;
    486c:	36 41       	pop	r6		;
    486e:	37 41       	pop	r7		;
    4870:	3a 41       	pop	r10		;
    4872:	30 41       	ret			

00004874 <benchmark_main>:
    4874:	0a 12       	push	r10		;
    4876:	07 12       	push	r7		;
    4878:	06 12       	push	r6		;
    487a:	05 12       	push	r5		;
    487c:	04 12       	push	r4		;
    487e:	21 82       	sub	#4,	r1	;r2 As==10
    4880:	3a 40 ca 02 	mov	#714,	r10	;#0x02ca
    4884:	37 40 4a 02 	mov	#586,	r7	;#0x024a
    4888:	35 40 4a 03 	mov	#842,	r5	;#0x034a
    488c:	0d 4a       	mov	r10,	r13	;
    488e:	4e 43       	clr.b	r14		;
    4890:	4f 43       	clr.b	r15		;

00004892 <.L43>:
    4892:	0c 4e       	mov	r14,	r12	;
    4894:	7c f0 07 00 	and.b	#7,	r12	;
    4898:	0c 5c       	rla	r12		;
    489a:	9d 4c ce 4a 	mov	19150(r12),0(r13)	;0x04ace
    489e:	00 00 
    48a0:	2d 53       	incd	r13		;
    48a2:	97 4c be 4a 	mov	19134(r12),0(r7)	;0x04abe
    48a6:	00 00 
    48a8:	27 53       	incd	r7		;
    48aa:	1e 53       	inc	r14		;
    48ac:	0f 63       	adc	r15		;
    48ae:	0d 95       	cmp	r5,	r13	;
    48b0:	f0 23       	jnz	$-30     	;abs 0x4892
    48b2:	7e 40 03 00 	mov.b	#3,	r14	;
    48b6:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    48ba:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    48be:	b0 12 46 40 	call	#16454		;#0x4046
    48c2:	b1 40 00 02 	mov	#512,	0(r1)	;#0x0200
    48c6:	00 00 
    48c8:	7e 40 03 00 	mov.b	#3,	r14	;
    48cc:	4f 43       	clr.b	r15		;
    48ce:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    48d2:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    48d6:	b0 12 80 40 	call	#16512		;#0x4080
    48da:	04 4c       	mov	r12,	r4	;
    48dc:	82 4c 48 02 	mov	r12,	&0x0248	;
    48e0:	3e 40 00 02 	mov	#512,	r14	;#0x0200
    48e4:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    48e8:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    48ec:	b0 12 1c 41 	call	#16668		;#0x411c
    48f0:	3e 40 00 02 	mov	#512,	r14	;#0x0200
    48f4:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    48f8:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    48fc:	b0 12 98 41 	call	#16792		;#0x4198
    4900:	b1 40 aa aa 	mov	#-21846,0(r1)	;#0xaaaa
    4904:	00 00 
    4906:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    490a:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
    490e:	4f 43       	clr.b	r15		;
    4910:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4914:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4918:	b0 12 bc 42 	call	#17084		;#0x42bc
    491c:	06 4c       	mov	r12,	r6	;
    491e:	07 4d       	mov	r13,	r7	;
    4920:	82 4c 44 02 	mov	r12,	&0x0244	;
    4924:	82 4d 46 02 	mov	r13,	&0x0246	;
    4928:	3f 40 00 02 	mov	#512,	r15	;#0x0200
    492c:	3e 40 20 02 	mov	#544,	r14	;#0x0220
    4930:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4934:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4938:	b0 12 9a 43 	call	#17306		;#0x439a
    493c:	82 46 40 02 	mov	r6,	&0x0240	;
    4940:	82 47 42 02 	mov	r7,	&0x0242	;
    4944:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4948:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    494c:	b0 12 be 44 	call	#17598		;#0x44be
    4950:	37 40 34 40 	mov	#16436,	r7	;#0x4034
    4954:	0c 44       	mov	r4,	r12	;
    4956:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    495a:	0d 7d       	subc	r13,	r13	;
    495c:	3d e3       	inv	r13		;
    495e:	87 12       	call	r7		;
    4960:	1c 42 44 02 	mov	&0x0244,r12	;0x0244
    4964:	1d 42 46 02 	mov	&0x0246,r13	;0x0246
    4968:	87 12       	call	r7		;
    496a:	1c 42 40 02 	mov	&0x0240,r12	;0x0240
    496e:	1d 42 42 02 	mov	&0x0242,r13	;0x0242
    4972:	87 12       	call	r7		;
    4974:	4c 43       	clr.b	r12		;
    4976:	4d 43       	clr.b	r13		;

00004978 <.L44>:
    4978:	37 4a       	mov	@r10+,	r7	;
    497a:	0e 47       	mov	r7,	r14	;
    497c:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    4980:	0f 7f       	subc	r15,	r15	;
    4982:	3f e3       	inv	r15		;
    4984:	0c 5e       	add	r14,	r12	;
    4986:	0d 6f       	addc	r15,	r13	;
    4988:	0a 95       	cmp	r5,	r10	;
    498a:	f6 23       	jnz	$-18     	;abs 0x4978
    498c:	b0 12 34 40 	call	#16436		;#0x4034
    4990:	3d 40 00 02 	mov	#512,	r13	;#0x0200
    4994:	3c 40 40 02 	mov	#576,	r12	;#0x0240
    4998:	4e 43       	clr.b	r14		;
    499a:	4f 43       	clr.b	r15		;

0000499c <.L45>:
    499c:	3e 5d       	add	@r13+,	r14	;
    499e:	3f 6d       	addc	@r13+,	r15	;
    49a0:	0c 9d       	cmp	r13,	r12	;
    49a2:	fc 23       	jnz	$-6      	;abs 0x499c
    49a4:	0c 4e       	mov	r14,	r12	;
    49a6:	0d 4f       	mov	r15,	r13	;
    49a8:	b0 12 34 40 	call	#16436		;#0x4034
    49ac:	4c 43       	clr.b	r12		;
    49ae:	21 52       	add	#4,	r1	;r2 As==10
    49b0:	34 41       	pop	r4		;
    49b2:	35 41       	pop	r5		;
    49b4:	36 41       	pop	r6		;
    49b6:	37 41       	pop	r7		;
    49b8:	3a 41       	pop	r10		;
    49ba:	30 41       	ret			

000049bc <__mspabi_srai_15>:
    49bc:	0c 11       	rra	r12		;

000049be <__mspabi_srai_14>:
    49be:	0c 11       	rra	r12		;

000049c0 <__mspabi_srai_13>:
    49c0:	0c 11       	rra	r12		;

000049c2 <__mspabi_srai_12>:
    49c2:	0c 11       	rra	r12		;

000049c4 <__mspabi_srai_11>:
    49c4:	0c 11       	rra	r12		;

000049c6 <__mspabi_srai_10>:
    49c6:	0c 11       	rra	r12		;

000049c8 <__mspabi_srai_9>:
    49c8:	0c 11       	rra	r12		;

000049ca <__mspabi_srai_8>:
    49ca:	0c 11       	rra	r12		;

000049cc <__mspabi_srai_7>:
    49cc:	0c 11       	rra	r12		;

000049ce <__mspabi_srai_6>:
    49ce:	0c 11       	rra	r12		;

000049d0 <__mspabi_srai_5>:
    49d0:	0c 11       	rra	r12		;

000049d2 <__mspabi_srai_4>:
    49d2:	0c 11       	rra	r12		;

000049d4 <__mspabi_srai_3>:
    49d4:	0c 11       	rra	r12		;

000049d6 <__mspabi_srai_2>:
    49d6:	0c 11       	rra	r12		;

000049d8 <__mspabi_srai_1>:
    49d8:	0c 11       	rra	r12		;
    49da:	30 41       	ret			

000049dc <.L1^B1>:
    49dc:	3d 53       	add	#-1,	r13	;r3 As==11
    49de:	0c 11       	rra	r12		;

000049e0 <__mspabi_srai>:
    49e0:	0d 93       	cmp	#0,	r13	;r3 As==00
    49e2:	fc 23       	jnz	$-6      	;abs 0x49dc
    49e4:	30 41       	ret			

000049e6 <__mspabi_sral_15>:
    49e6:	0d 11       	rra	r13		;
    49e8:	0c 10       	rrc	r12		;

000049ea <__mspabi_sral_14>:
    49ea:	0d 11       	rra	r13		;
    49ec:	0c 10       	rrc	r12		;

000049ee <__mspabi_sral_13>:
    49ee:	0d 11       	rra	r13		;
    49f0:	0c 10       	rrc	r12		;

000049f2 <__mspabi_sral_12>:
    49f2:	0d 11       	rra	r13		;
    49f4:	0c 10       	rrc	r12		;

000049f6 <__mspabi_sral_11>:
    49f6:	0d 11       	rra	r13		;
    49f8:	0c 10       	rrc	r12		;

000049fa <__mspabi_sral_10>:
    49fa:	0d 11       	rra	r13		;
    49fc:	0c 10       	rrc	r12		;

000049fe <__mspabi_sral_9>:
    49fe:	0d 11       	rra	r13		;
    4a00:	0c 10       	rrc	r12		;

00004a02 <__mspabi_sral_8>:
    4a02:	0d 11       	rra	r13		;
    4a04:	0c 10       	rrc	r12		;

00004a06 <__mspabi_sral_7>:
    4a06:	0d 11       	rra	r13		;
    4a08:	0c 10       	rrc	r12		;

00004a0a <__mspabi_sral_6>:
    4a0a:	0d 11       	rra	r13		;
    4a0c:	0c 10       	rrc	r12		;

00004a0e <__mspabi_sral_5>:
    4a0e:	0d 11       	rra	r13		;
    4a10:	0c 10       	rrc	r12		;

00004a12 <__mspabi_sral_4>:
    4a12:	0d 11       	rra	r13		;
    4a14:	0c 10       	rrc	r12		;

00004a16 <__mspabi_sral_3>:
    4a16:	0d 11       	rra	r13		;
    4a18:	0c 10       	rrc	r12		;

00004a1a <__mspabi_sral_2>:
    4a1a:	0d 11       	rra	r13		;
    4a1c:	0c 10       	rrc	r12		;

00004a1e <__mspabi_sral_1>:
    4a1e:	0d 11       	rra	r13		;
    4a20:	0c 10       	rrc	r12		;
    4a22:	30 41       	ret			

00004a24 <.L1^B2>:
    4a24:	3e 53       	add	#-1,	r14	;r3 As==11
    4a26:	0d 11       	rra	r13		;
    4a28:	0c 10       	rrc	r12		;

00004a2a <__mspabi_sral>:
    4a2a:	0e 93       	cmp	#0,	r14	;r3 As==00
    4a2c:	fb 23       	jnz	$-8      	;abs 0x4a24
    4a2e:	30 41       	ret			

00004a30 <__mspabi_mpyl>:
    4a30:	0a 12       	push	r10		;

00004a32 <.LCFI10>:
    4a32:	09 12       	push	r9		;

00004a34 <.LCFI11>:
    4a34:	08 12       	push	r8		;

00004a36 <.LCFI12>:
    4a36:	07 12       	push	r7		;

00004a38 <.LCFI13>:
    4a38:	06 12       	push	r6		;

00004a3a <.LCFI14>:
    4a3a:	0a 4c       	mov	r12,	r10	;
    4a3c:	0b 4d       	mov	r13,	r11	;

00004a3e <.LVL27>:
    4a3e:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004a42 <.Loc.30.2>:
    4a42:	4c 43       	clr.b	r12		;

00004a44 <.LVL28>:
    4a44:	4d 43       	clr.b	r13		;

00004a46 <.L6>:
    4a46:	09 4e       	mov	r14,	r9	;
    4a48:	09 df       	bis	r15,	r9	;
    4a4a:	09 93       	cmp	#0,	r9	;r3 As==00
    4a4c:	05 24       	jz	$+12     	;abs 0x4a58
    4a4e:	49 48       	mov.b	r8,	r9	;
    4a50:	79 53       	add.b	#-1,	r9	;r3 As==11
    4a52:	48 49       	mov.b	r9,	r8	;

00004a54 <.LVL30>:
    4a54:	49 93       	cmp.b	#0,	r9	;r3 As==00
    4a56:	02 20       	jnz	$+6      	;abs 0x4a5c

00004a58 <.L5>:
    4a58:	30 40 28 40 	br	#0x4028		;

00004a5c <.L10>:
    4a5c:	09 4e       	mov	r14,	r9	;
    4a5e:	59 f3       	and.b	#1,	r9	;r3 As==01

00004a60 <.Loc.36.2>:
    4a60:	09 93       	cmp	#0,	r9	;r3 As==00
    4a62:	02 24       	jz	$+6      	;abs 0x4a68

00004a64 <.Loc.37.2>:
    4a64:	0c 5a       	add	r10,	r12	;

00004a66 <.LVL31>:
    4a66:	0d 6b       	addc	r11,	r13	;

00004a68 <.L7>:
    4a68:	06 4a       	mov	r10,	r6	;
    4a6a:	07 4b       	mov	r11,	r7	;
    4a6c:	06 5a       	add	r10,	r6	;
    4a6e:	07 6b       	addc	r11,	r7	;
    4a70:	0a 46       	mov	r6,	r10	;

00004a72 <.LVL33>:
    4a72:	0b 47       	mov	r7,	r11	;

00004a74 <.LVL34>:
    4a74:	12 c3       	clrc			
    4a76:	0f 10       	rrc	r15		;
    4a78:	0e 10       	rrc	r14		;

00004a7a <.LVL35>:
    4a7a:	e5 3f       	jmp	$-52     	;abs 0x4a46

00004a7c <__mspabi_mpyi>:
    4a7c:	0a 12       	push	r10		;

00004a7e <L0^A>:
    4a7e:	0e 4c       	mov	r12,	r14	;

00004a80 <.LVL1>:
    4a80:	4f 43       	clr.b	r15		;

00004a82 <.Loc.11.1>:
    4a82:	0d 93       	cmp	#0,	r13	;r3 As==00
    4a84:	04 34       	jge	$+10     	;abs 0x4a8e

00004a86 <.Loc.13.1>:
    4a86:	4c 43       	clr.b	r12		;

00004a88 <.LVL2>:
    4a88:	0c 8d       	sub	r13,	r12	;
    4a8a:	0d 4c       	mov	r12,	r13	;

00004a8c <.LVL3>:
    4a8c:	5f 43       	mov.b	#1,	r15	;r3 As==01

00004a8e <.L2>:
    4a8e:	7a 40 11 00 	mov.b	#17,	r10	;#0x0011

00004a92 <.Loc.9.1>:
    4a92:	4c 43       	clr.b	r12		;

00004a94 <.L3>:
    4a94:	0d 93       	cmp	#0,	r13	;r3 As==00
    4a96:	04 20       	jnz	$+10     	;abs 0x4aa0

00004a98 <.L9>:
    4a98:	0f 93       	cmp	#0,	r15	;r3 As==00
    4a9a:	0d 20       	jnz	$+28     	;abs 0x4ab6

00004a9c <.L1>:
    4a9c:	3a 41       	pop	r10		;

00004a9e <.LCFI1>:
    4a9e:	30 41       	ret			

00004aa0 <.L5>:
    4aa0:	4b 4a       	mov.b	r10,	r11	;
    4aa2:	7b 53       	add.b	#-1,	r11	;r3 As==11
    4aa4:	4a 4b       	mov.b	r11,	r10	;

00004aa6 <.LVL9>:
    4aa6:	4b 93       	cmp.b	#0,	r11	;r3 As==00
    4aa8:	f7 27       	jz	$-16     	;abs 0x4a98

00004aaa <.Loc.19.1>:
    4aaa:	1d b3       	bit	#1,	r13	;r3 As==01
    4aac:	01 24       	jz	$+4      	;abs 0x4ab0

00004aae <.Loc.20.1>:
    4aae:	0c 5e       	add	r14,	r12	;

00004ab0 <.L4>:
    4ab0:	0e 5e       	rla	r14		;

00004ab2 <.Loc.22.1>:
    4ab2:	0d 11       	rra	r13		;

00004ab4 <.Loc.17.1>:
    4ab4:	ef 3f       	jmp	$-32     	;abs 0x4a94

00004ab6 <.L6>:
    4ab6:	4d 43       	clr.b	r13		;

00004ab8 <.LVL13>:
    4ab8:	0d 8c       	sub	r12,	r13	;
    4aba:	0c 4d       	mov	r13,	r12	;

00004abc <.LVL14>:
    4abc:	ef 3f       	jmp	$-32     	;abs 0x4a9c
