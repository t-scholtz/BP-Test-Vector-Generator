
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/edn/edn.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 48 40 	call	#16456		;#0x4048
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

00004034 <getchar_uart>:
    4034:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4038:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    403c:	30 41       	ret			

0000403e <putchar_uart>:
    403e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4042:	82 4d 08 00 	mov	r13,	&0x0008	;
    4046:	30 41       	ret			

00004048 <main>:
    4048:	b0 12 7e 48 	call	#18558		;#0x487e
    404c:	4c 43       	clr.b	r12		;
    404e:	30 41       	ret			

00004050 <vec_mpy1>:
    4050:	0a 12       	push	r10		;
    4052:	07 12       	push	r7		;
    4054:	06 12       	push	r6		;
    4056:	05 12       	push	r5		;
    4058:	04 12       	push	r4		;
    405a:	05 4c       	mov	r12,	r5	;
    405c:	04 4e       	mov	r14,	r4	;
    405e:	0a 4c       	mov	r12,	r10	;
    4060:	07 4d       	mov	r13,	r7	;
    4062:	35 50 20 00 	add	#32,	r5	;#0x0020

00004066 <.L2>:
    4066:	36 4a       	mov	@r10+,	r6	;
    4068:	0d 44       	mov	r4,	r13	;
    406a:	3c 47       	mov	@r7+,	r12	;
    406c:	b0 12 bc 4a 	call	#19132		;#0x4abc
    4070:	b0 12 fc 49 	call	#18940		;#0x49fc
    4074:	0c 56       	add	r6,	r12	;
    4076:	8a 4c fe ff 	mov	r12,	-2(r10)	; 0xfffe
    407a:	0a 95       	cmp	r5,	r10	;
    407c:	f4 23       	jnz	$-22     	;abs 0x4066
    407e:	34 41       	pop	r4		;
    4080:	35 41       	pop	r5		;
    4082:	36 41       	pop	r6		;
    4084:	37 41       	pop	r7		;
    4086:	3a 41       	pop	r10		;
    4088:	30 41       	ret			

0000408a <mac>:
    408a:	0a 12       	push	r10		;
    408c:	07 12       	push	r7		;
    408e:	06 12       	push	r6		;
    4090:	05 12       	push	r5		;
    4092:	04 12       	push	r4		;
    4094:	31 82       	sub	#8,	r1	;r2 As==11
    4096:	04 4d       	mov	r13,	r4	;
    4098:	81 4e 04 00 	mov	r14,	4(r1)	;
    409c:	81 4f 06 00 	mov	r15,	6(r1)	;
    40a0:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    40a4:	a1 4d 00 00 	mov	@r13,	0(r1)	;
    40a8:	91 4d 02 00 	mov	2(r13),	2(r1)	;
    40ac:	02 00 
    40ae:	07 44       	mov	r4,	r7	;
    40b0:	05 4c       	mov	r12,	r5	;
    40b2:	34 50 20 00 	add	#32,	r4	;#0x0020

000040b6 <.L5>:
    40b6:	3a 47       	mov	@r7+,	r10	;
    40b8:	36 40 bc 4a 	mov	#19132,	r6	;#0x4abc
    40bc:	3d 45       	mov	@r5+,	r13	;
    40be:	0c 4a       	mov	r10,	r12	;
    40c0:	86 12       	call	r6		;
    40c2:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40c6:	0d 7d       	subc	r13,	r13	;
    40c8:	3d e3       	inv	r13		;
    40ca:	2e 41       	mov	@r1,	r14	;
    40cc:	1f 41 02 00 	mov	2(r1),	r15	;
    40d0:	0e 5c       	add	r12,	r14	;
    40d2:	0f 6d       	addc	r13,	r15	;
    40d4:	81 4e 00 00 	mov	r14,	0(r1)	;
    40d8:	81 4f 02 00 	mov	r15,	2(r1)	;
    40dc:	0d 4a       	mov	r10,	r13	;
    40de:	0c 4a       	mov	r10,	r12	;
    40e0:	86 12       	call	r6		;
    40e2:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40e6:	0d 7d       	subc	r13,	r13	;
    40e8:	3d e3       	inv	r13		;
    40ea:	1e 41 04 00 	mov	4(r1),	r14	;
    40ee:	1f 41 06 00 	mov	6(r1),	r15	;
    40f2:	0e 5c       	add	r12,	r14	;
    40f4:	0f 6d       	addc	r13,	r15	;
    40f6:	81 4e 04 00 	mov	r14,	4(r1)	;
    40fa:	81 4f 06 00 	mov	r15,	6(r1)	;
    40fe:	07 94       	cmp	r4,	r7	;
    4100:	da 23       	jnz	$-74     	;abs 0x40b6
    4102:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    4106:	af 41 00 00 	mov	@r1,	0(r15)	;
    410a:	9f 41 02 00 	mov	2(r1),	2(r15)	;
    410e:	02 00 
    4110:	1c 41 04 00 	mov	4(r1),	r12	;
    4114:	1d 41 06 00 	mov	6(r1),	r13	;
    4118:	31 52       	add	#8,	r1	;r2 As==11
    411a:	34 41       	pop	r4		;
    411c:	35 41       	pop	r5		;
    411e:	36 41       	pop	r6		;
    4120:	37 41       	pop	r7		;
    4122:	3a 41       	pop	r10		;
    4124:	30 41       	ret			

00004126 <fir>:
    4126:	0a 12       	push	r10		;
    4128:	07 12       	push	r7		;
    412a:	06 12       	push	r6		;
    412c:	05 12       	push	r5		;
    412e:	04 12       	push	r4		;
    4130:	31 82       	sub	#8,	r1	;r2 As==11
    4132:	81 4d 04 00 	mov	r13,	4(r1)	;
    4136:	81 4e 02 00 	mov	r14,	2(r1)	;
    413a:	81 4c 00 00 	mov	r12,	0(r1)	;
    413e:	3c 50 10 00 	add	#16,	r12	;#0x0010
    4142:	81 4c 06 00 	mov	r12,	6(r1)	;
    4146:	04 4d       	mov	r13,	r4	;
    4148:	34 50 10 00 	add	#16,	r4	;#0x0010

0000414c <.L8>:
    414c:	1a 41 04 00 	mov	4(r1),	r10	;
    4150:	25 41       	mov	@r1,	r5	;
    4152:	46 43       	clr.b	r6		;
    4154:	47 43       	clr.b	r7		;

00004156 <.L9>:
    4156:	3d 4a       	mov	@r10+,	r13	;
    4158:	3c 45       	mov	@r5+,	r12	;
    415a:	b0 12 bc 4a 	call	#19132		;#0x4abc
    415e:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4162:	0d 7d       	subc	r13,	r13	;
    4164:	3d e3       	inv	r13		;
    4166:	06 5c       	add	r12,	r6	;
    4168:	07 6d       	addc	r13,	r7	;
    416a:	0a 94       	cmp	r4,	r10	;
    416c:	f4 23       	jnz	$-22     	;abs 0x4156
    416e:	0c 46       	mov	r6,	r12	;
    4170:	0d 47       	mov	r7,	r13	;
    4172:	b0 12 26 4a 	call	#18982		;#0x4a26
    4176:	1e 41 02 00 	mov	2(r1),	r14	;
    417a:	8e 4c 00 00 	mov	r12,	0(r14)	;
    417e:	8e 4d 02 00 	mov	r13,	2(r14)	;
    4182:	2e 52       	add	#4,	r14	;r2 As==10
    4184:	81 4e 02 00 	mov	r14,	2(r1)	;
    4188:	a1 53 00 00 	incd	0(r1)		;
    418c:	91 91 06 00 	cmp	6(r1),	0(r1)	;
    4190:	00 00 
    4192:	dc 23       	jnz	$-70     	;abs 0x414c
    4194:	31 52       	add	#8,	r1	;r2 As==11
    4196:	34 41       	pop	r4		;
    4198:	35 41       	pop	r5		;
    419a:	36 41       	pop	r6		;
    419c:	37 41       	pop	r7		;
    419e:	3a 41       	pop	r10		;
    41a0:	30 41       	ret			

000041a2 <fir_no_red_ld>:
    41a2:	0a 12       	push	r10		;
    41a4:	07 12       	push	r7		;
    41a6:	06 12       	push	r6		;
    41a8:	05 12       	push	r5		;
    41aa:	04 12       	push	r4		;
    41ac:	31 80 10 00 	sub	#16,	r1	;#0x0010
    41b0:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    41b4:	81 4c 06 00 	mov	r12,	6(r1)	;
    41b8:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    41bc:	3c 50 20 00 	add	#32,	r12	;#0x0020
    41c0:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    41c4:	0c 4d       	mov	r13,	r12	;
    41c6:	3c 50 12 00 	add	#18,	r12	;#0x0012
    41ca:	81 4c 08 00 	mov	r12,	8(r1)	;
    41ce:	20 3c       	jmp	$+66     	;abs 0x4210

000041d0 <.L18>:
    41d0:	14 41 02 00 	mov	2(r1),	r4	;
    41d4:	05 4e       	mov	r14,	r5	;
    41d6:	0c 46       	mov	r6,	r12	;
    41d8:	0d 44       	mov	r4,	r13	;
    41da:	b0 12 26 4a 	call	#18982		;#0x4a26
    41de:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    41e2:	8e 4c 00 00 	mov	r12,	0(r14)	;
    41e6:	8e 4d 02 00 	mov	r13,	2(r14)	;
    41ea:	0c 47       	mov	r7,	r12	;
    41ec:	0d 45       	mov	r5,	r13	;
    41ee:	b0 12 26 4a 	call	#18982		;#0x4a26
    41f2:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    41f6:	8e 4c 04 00 	mov	r12,	4(r14)	;
    41fa:	8e 4d 06 00 	mov	r13,	6(r14)	;
    41fe:	a1 52 06 00 	add	#4,	6(r1)	;r2 As==10
    4202:	3e 52       	add	#8,	r14	;r2 As==11
    4204:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    4208:	91 91 0e 00 	cmp	14(r1),	6(r1)	;0x0000e
    420c:	06 00 
    420e:	53 24       	jz	$+168    	;abs 0x42b6

00004210 <.L14>:
    4210:	1e 41 06 00 	mov	6(r1),	r14	;
    4214:	a1 4e 04 00 	mov	@r14,	4(r1)	;
    4218:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    421c:	2a 53       	incd	r10		;
    421e:	47 43       	clr.b	r7		;
    4220:	45 43       	clr.b	r5		;
    4222:	46 43       	clr.b	r6		;
    4224:	44 43       	clr.b	r4		;
    4226:	81 44 02 00 	mov	r4,	2(r1)	;
    422a:	04 4e       	mov	r14,	r4	;
    422c:	81 45 00 00 	mov	r5,	0(r1)	;

00004230 <.L13>:
    4230:	35 40 bc 4a 	mov	#19132,	r5	;#0x4abc
    4234:	1d 41 04 00 	mov	4(r1),	r13	;
    4238:	1c 4a fe ff 	mov	-2(r10),r12	;
    423c:	85 12       	call	r5		;
    423e:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4242:	0d 7d       	subc	r13,	r13	;
    4244:	3d e3       	inv	r13		;
    4246:	06 5c       	add	r12,	r6	;
    4248:	1e 41 02 00 	mov	2(r1),	r14	;
    424c:	0e 6d       	addc	r13,	r14	;
    424e:	81 4e 02 00 	mov	r14,	2(r1)	;
    4252:	1d 4a fe ff 	mov	-2(r10),r13	;
    4256:	1c 44 02 00 	mov	2(r4),	r12	;
    425a:	85 12       	call	r5		;
    425c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4260:	0d 7d       	subc	r13,	r13	;
    4262:	3d e3       	inv	r13		;
    4264:	07 5c       	add	r12,	r7	;
    4266:	2e 41       	mov	@r1,	r14	;
    4268:	0e 6d       	addc	r13,	r14	;
    426a:	81 4e 00 00 	mov	r14,	0(r1)	;
    426e:	91 44 04 00 	mov	4(r4),	4(r1)	;
    4272:	04 00 
    4274:	2d 4a       	mov	@r10,	r13	;
    4276:	1c 44 02 00 	mov	2(r4),	r12	;
    427a:	85 12       	call	r5		;
    427c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4280:	0d 7d       	subc	r13,	r13	;
    4282:	3d e3       	inv	r13		;
    4284:	06 5c       	add	r12,	r6	;
    4286:	1e 41 02 00 	mov	2(r1),	r14	;
    428a:	0e 6d       	addc	r13,	r14	;
    428c:	81 4e 02 00 	mov	r14,	2(r1)	;
    4290:	2d 4a       	mov	@r10,	r13	;
    4292:	1c 44 04 00 	mov	4(r4),	r12	;
    4296:	85 12       	call	r5		;
    4298:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    429c:	0d 7d       	subc	r13,	r13	;
    429e:	3d e3       	inv	r13		;
    42a0:	07 5c       	add	r12,	r7	;
    42a2:	2e 41       	mov	@r1,	r14	;
    42a4:	0e 6d       	addc	r13,	r14	;
    42a6:	81 4e 00 00 	mov	r14,	0(r1)	;
    42aa:	24 52       	add	#4,	r4	;r2 As==10
    42ac:	2a 52       	add	#4,	r10	;r2 As==10
    42ae:	1a 91 08 00 	cmp	8(r1),	r10	;
    42b2:	be 23       	jnz	$-130    	;abs 0x4230
    42b4:	8d 3f       	jmp	$-228    	;abs 0x41d0

000042b6 <.L17>:
    42b6:	31 50 10 00 	add	#16,	r1	;#0x0010
    42ba:	34 41       	pop	r4		;
    42bc:	35 41       	pop	r5		;
    42be:	36 41       	pop	r6		;
    42c0:	37 41       	pop	r7		;
    42c2:	3a 41       	pop	r10		;
    42c4:	30 41       	ret			

000042c6 <latsynth>:
    42c6:	0a 12       	push	r10		;
    42c8:	07 12       	push	r7		;
    42ca:	06 12       	push	r6		;
    42cc:	05 12       	push	r5		;
    42ce:	04 12       	push	r4		;
    42d0:	31 80 06 00 	sub	#6,	r1	;
    42d4:	81 4c 04 00 	mov	r12,	4(r1)	;
    42d8:	06 4d       	mov	r13,	r6	;
    42da:	0a 4e       	mov	r14,	r10	;
    42dc:	07 4f       	mov	r15,	r7	;
    42de:	05 4e       	mov	r14,	r5	;
    42e0:	0c 4e       	mov	r14,	r12	;
    42e2:	3c 50 ff 7f 	add	#32767,	r12	;#0x7fff
    42e6:	0c 5c       	rla	r12		;
    42e8:	1e 41 04 00 	mov	4(r1),	r14	;
    42ec:	0e 5c       	add	r12,	r14	;
    42ee:	0c 5d       	add	r13,	r12	;
    42f0:	2d 4c       	mov	@r12,	r13	;
    42f2:	2c 4e       	mov	@r14,	r12	;
    42f4:	b0 12 bc 4a 	call	#19132		;#0x4abc
    42f8:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    42fc:	0d 7d       	subc	r13,	r13	;
    42fe:	3d e3       	inv	r13		;
    4300:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    4304:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    4308:	0e 8c       	sub	r12,	r14	;
    430a:	0f 7d       	subc	r13,	r15	;
    430c:	81 4e 00 00 	mov	r14,	0(r1)	;
    4310:	81 4f 02 00 	mov	r15,	2(r1)	;
    4314:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    4318:	37 63       	addc	#-1,	r7	;r3 As==11
    431a:	07 93       	cmp	#0,	r7	;r3 As==00
    431c:	32 38       	jl	$+102    	;abs 0x4382
    431e:	04 4a       	mov	r10,	r4	;
    4320:	04 54       	rla	r4		;
    4322:	1a 41 04 00 	mov	4(r1),	r10	;
    4326:	0a 54       	add	r4,	r10	;
    4328:	06 54       	add	r4,	r6	;
    432a:	1c 41 04 00 	mov	4(r1),	r12	;
    432e:	2c 53       	incd	r12		;
    4330:	04 5c       	add	r12,	r4	;
    4332:	05 55       	rla	r5		;
    4334:	04 85       	sub	r5,	r4	;

00004336 <.L22>:
    4336:	25 4a       	mov	@r10,	r5	;
    4338:	27 46       	mov	@r6,	r7	;
    433a:	0d 47       	mov	r7,	r13	;
    433c:	0c 45       	mov	r5,	r12	;
    433e:	b0 12 bc 4a 	call	#19132		;#0x4abc
    4342:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4346:	0d 7d       	subc	r13,	r13	;
    4348:	3d e3       	inv	r13		;
    434a:	81 8c 00 00 	sub	r12,	0(r1)	;
    434e:	81 7d 02 00 	subc	r13,	2(r1)	;
    4352:	1c 41 02 00 	mov	2(r1),	r12	;
    4356:	b0 12 fc 49 	call	#18940		;#0x49fc
    435a:	0d 4c       	mov	r12,	r13	;
    435c:	1c 41 02 00 	mov	2(r1),	r12	;
    4360:	0e 47       	mov	r7,	r14	;
    4362:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    4366:	0f 7f       	subc	r15,	r15	;
    4368:	3f e3       	inv	r15		;
    436a:	b0 12 70 4a 	call	#19056		;#0x4a70
    436e:	07 4d       	mov	r13,	r7	;
    4370:	05 57       	add	r7,	r5	;
    4372:	8a 45 02 00 	mov	r5,	2(r10)	;
    4376:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    437a:	36 50 fe ff 	add	#-2,	r6	;#0xfffe
    437e:	0a 94       	cmp	r4,	r10	;
    4380:	da 23       	jnz	$-74     	;abs 0x4336

00004382 <.L20>:
    4382:	1c 41 02 00 	mov	2(r1),	r12	;
    4386:	1f 41 04 00 	mov	4(r1),	r15	;
    438a:	8f 4c 00 00 	mov	r12,	0(r15)	;
    438e:	2c 41       	mov	@r1,	r12	;
    4390:	1d 41 02 00 	mov	2(r1),	r13	;
    4394:	31 50 06 00 	add	#6,	r1	;
    4398:	34 41       	pop	r4		;
    439a:	35 41       	pop	r5		;
    439c:	36 41       	pop	r6		;
    439e:	37 41       	pop	r7		;
    43a0:	3a 41       	pop	r10		;
    43a2:	30 41       	ret			

000043a4 <iir1>:
    43a4:	0a 12       	push	r10		;
    43a6:	07 12       	push	r7		;
    43a8:	06 12       	push	r6		;
    43aa:	05 12       	push	r5		;
    43ac:	04 12       	push	r4		;
    43ae:	31 80 14 00 	sub	#20,	r1	;#0x0014
    43b2:	05 4c       	mov	r12,	r5	;
    43b4:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
    43b8:	04 4f       	mov	r15,	r4	;
    43ba:	2d 4d       	mov	@r13,	r13	;
    43bc:	06 4d       	mov	r13,	r6	;
    43be:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    43c2:	07 77       	subc	r7,	r7	;
    43c4:	37 e3       	inv	r7		;
    43c6:	0a 4c       	mov	r12,	r10	;
    43c8:	3a 50 20 00 	add	#32,	r10	;#0x0020
    43cc:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    43d0:	81 46 00 00 	mov	r6,	0(r1)	;
    43d4:	81 47 02 00 	mov	r7,	2(r1)	;

000043d8 <.L25>:
    43d8:	a1 44 04 00 	mov	@r4,	4(r1)	;
    43dc:	91 44 02 00 	mov	2(r4),	6(r1)	;
    43e0:	06 00 
    43e2:	91 44 04 00 	mov	4(r4),	8(r1)	;
    43e6:	08 00 
    43e8:	91 44 06 00 	mov	6(r4),	10(r1)	; 0x000a
    43ec:	0a 00 
    43ee:	37 40 70 4a 	mov	#19056,	r7	;#0x4a70
    43f2:	1e 41 04 00 	mov	4(r1),	r14	;
    43f6:	1f 41 06 00 	mov	6(r1),	r15	;
    43fa:	1b 45 04 00 	mov	4(r5),	r11	;
    43fe:	0c 4b       	mov	r11,	r12	;
    4400:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4404:	0d 7d       	subc	r13,	r13	;
    4406:	3d e3       	inv	r13		;
    4408:	87 12       	call	r7		;
    440a:	0a 4c       	mov	r12,	r10	;
    440c:	06 4d       	mov	r13,	r6	;
    440e:	1e 41 08 00 	mov	8(r1),	r14	;
    4412:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    4416:	1b 45 06 00 	mov	6(r5),	r11	;
    441a:	0c 4b       	mov	r11,	r12	;
    441c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4420:	0d 7d       	subc	r13,	r13	;
    4422:	3d e3       	inv	r13		;
    4424:	87 12       	call	r7		;
    4426:	0c 5a       	add	r10,	r12	;
    4428:	0d 66       	addc	r6,	r13	;
    442a:	b0 12 26 4a 	call	#18982		;#0x4a26
    442e:	0a 4c       	mov	r12,	r10	;
    4430:	2a 51       	add	@r1,	r10	;
    4432:	1d 61 02 00 	addc	2(r1),	r13	;
    4436:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    443a:	1e 41 04 00 	mov	4(r1),	r14	;
    443e:	1f 41 06 00 	mov	6(r1),	r15	;
    4442:	26 45       	mov	@r5,	r6	;
    4444:	0c 46       	mov	r6,	r12	;
    4446:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    444a:	0d 7d       	subc	r13,	r13	;
    444c:	3d e3       	inv	r13		;
    444e:	87 12       	call	r7		;
    4450:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    4454:	06 4d       	mov	r13,	r6	;
    4456:	1e 41 08 00 	mov	8(r1),	r14	;
    445a:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    445e:	1b 45 02 00 	mov	2(r5),	r11	;
    4462:	0c 4b       	mov	r11,	r12	;
    4464:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4468:	0d 7d       	subc	r13,	r13	;
    446a:	3d e3       	inv	r13		;
    446c:	87 12       	call	r7		;
    446e:	1c 51 0e 00 	add	14(r1),	r12	;0x0000e
    4472:	0d 66       	addc	r6,	r13	;
    4474:	b0 12 26 4a 	call	#18982		;#0x4a26
    4478:	0c 5a       	add	r10,	r12	;
    447a:	81 4c 00 00 	mov	r12,	0(r1)	;
    447e:	1d 61 0c 00 	addc	12(r1),	r13	;0x0000c
    4482:	81 4d 02 00 	mov	r13,	2(r1)	;
    4486:	94 41 04 00 	mov	4(r1),	4(r4)	;
    448a:	04 00 
    448c:	94 41 06 00 	mov	6(r1),	6(r4)	;
    4490:	06 00 
    4492:	84 4a 00 00 	mov	r10,	0(r4)	;
    4496:	94 41 0c 00 	mov	12(r1),	2(r4)	;0x0000c
    449a:	02 00 
    449c:	35 52       	add	#8,	r5	;r2 As==11
    449e:	34 52       	add	#8,	r4	;r2 As==11
    44a0:	81 95 10 00 	cmp	r5,	16(r1)	; 0x0010
    44a4:	99 23       	jnz	$-204    	;abs 0x43d8
    44a6:	26 41       	mov	@r1,	r6	;
    44a8:	17 41 02 00 	mov	2(r1),	r7	;
    44ac:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    44b0:	8a 46 00 00 	mov	r6,	0(r10)	;
    44b4:	8a 47 02 00 	mov	r7,	2(r10)	;
    44b8:	31 50 14 00 	add	#20,	r1	;#0x0014
    44bc:	34 41       	pop	r4		;
    44be:	35 41       	pop	r5		;
    44c0:	36 41       	pop	r6		;
    44c2:	37 41       	pop	r7		;
    44c4:	3a 41       	pop	r10		;
    44c6:	30 41       	ret			

000044c8 <jpegdct>:
    44c8:	0a 12       	push	r10		;
    44ca:	07 12       	push	r7		;
    44cc:	06 12       	push	r6		;
    44ce:	05 12       	push	r5		;
    44d0:	04 12       	push	r4		;
    44d2:	31 80 6a 00 	sub	#106,	r1	;#0x006a
    44d6:	81 4c 38 00 	mov	r12,	56(r1)	; 0x0038
    44da:	06 4d       	mov	r13,	r6	;
    44dc:	a1 43 24 00 	mov	#2,	36(r1)	;r3 As==10, 0x0024
    44e0:	b1 40 0e 00 	mov	#14,	38(r1)	;#0x000e, 0x0026
    44e4:	26 00 
    44e6:	81 43 34 00 	mov	#0,	52(r1)	;r3 As==00, 0x0034
    44ea:	91 43 36 00 	mov	#1,	54(r1)	;r3 As==01, 0x0036
    44ee:	07 41       	mov	r1,	r7	;
    44f0:	37 50 4a 00 	add	#74,	r7	;#0x004a
    44f4:	81 47 00 00 	mov	r7,	0(r1)	;
    44f8:	86 3d       	jmp	$+782    	;abs 0x4806

000044fa <.L41>:
    44fa:	16 41 02 00 	mov	2(r1),	r6	;
    44fe:	1e 41 3a 00 	mov	58(r1),	r14	;0x0003a
    4502:	1f 41 3c 00 	mov	60(r1),	r15	;0x0003c
    4506:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    450a:	1d 41 48 00 	mov	72(r1),	r13	;0x00048
    450e:	07 4e       	mov	r14,	r7	;
    4510:	07 5c       	add	r12,	r7	;
    4512:	81 47 0c 00 	mov	r7,	12(r1)	; 0x000c
    4516:	0a 4f       	mov	r15,	r10	;
    4518:	0a 6d       	addc	r13,	r10	;
    451a:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    451e:	0a 4e       	mov	r14,	r10	;
    4520:	0b 4f       	mov	r15,	r11	;
    4522:	0a 8c       	sub	r12,	r10	;
    4524:	0b 7d       	subc	r13,	r11	;
    4526:	81 4a 02 00 	mov	r10,	2(r1)	;
    452a:	81 4b 04 00 	mov	r11,	4(r1)	;
    452e:	1e 41 3e 00 	mov	62(r1),	r14	;0x0003e
    4532:	1f 41 40 00 	mov	64(r1),	r15	;0x00040
    4536:	1c 41 42 00 	mov	66(r1),	r12	;0x00042
    453a:	1d 41 44 00 	mov	68(r1),	r13	;0x00044
    453e:	0b 4e       	mov	r14,	r11	;
    4540:	0b 5c       	add	r12,	r11	;
    4542:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010
    4546:	07 4f       	mov	r15,	r7	;
    4548:	07 6d       	addc	r13,	r7	;
    454a:	81 47 12 00 	mov	r7,	18(r1)	; 0x0012
    454e:	0a 4e       	mov	r14,	r10	;
    4550:	0b 4f       	mov	r15,	r11	;
    4552:	0a 8c       	sub	r12,	r10	;
    4554:	0b 7d       	subc	r13,	r11	;
    4556:	81 4a 06 00 	mov	r10,	6(r1)	;
    455a:	81 4b 08 00 	mov	r11,	8(r1)	;
    455e:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4562:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    4566:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    456a:	0d 67       	addc	r7,	r13	;
    456c:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    4570:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    4574:	17 41 0a 00 	mov	10(r1),	r7	;0x0000a
    4578:	87 4c 00 00 	mov	r12,	0(r7)	;
    457c:	05 47       	mov	r7,	r5	;
    457e:	15 51 28 00 	add	40(r1),	r5	;0x00028
    4582:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4586:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    458a:	1c 81 10 00 	sub	16(r1),	r12	;0x00010
    458e:	1d 71 12 00 	subc	18(r1),	r13	;0x00012
    4592:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    4596:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    459a:	85 4c 00 00 	mov	r12,	0(r5)	;
    459e:	34 40 bc 4a 	mov	#19132,	r4	;#0x4abc
    45a2:	1d 46 14 00 	mov	20(r6),	r13	;0x00014
    45a6:	0c 4a       	mov	r10,	r12	;
    45a8:	1c 51 02 00 	add	2(r1),	r12	;
    45ac:	84 12       	call	r4		;
    45ae:	0a 4c       	mov	r12,	r10	;
    45b0:	15 51 22 00 	add	34(r1),	r5	;0x00022
    45b4:	37 40 70 4a 	mov	#19056,	r7	;#0x4a70
    45b8:	1e 41 02 00 	mov	2(r1),	r14	;
    45bc:	1f 41 04 00 	mov	4(r1),	r15	;
    45c0:	1b 46 12 00 	mov	18(r6),	r11	;0x00012
    45c4:	0c 4b       	mov	r11,	r12	;
    45c6:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    45ca:	0d 7d       	subc	r13,	r13	;
    45cc:	3d e3       	inv	r13		;
    45ce:	87 12       	call	r7		;
    45d0:	1e 41 2e 00 	mov	46(r1),	r14	;0x0002e
    45d4:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    45d8:	0c 5a       	add	r10,	r12	;
    45da:	85 4c 00 00 	mov	r12,	0(r5)	;
    45de:	15 51 28 00 	add	40(r1),	r5	;0x00028
    45e2:	1e 41 06 00 	mov	6(r1),	r14	;
    45e6:	1f 41 08 00 	mov	8(r1),	r15	;
    45ea:	1b 46 16 00 	mov	22(r6),	r11	;0x00016
    45ee:	0c 4b       	mov	r11,	r12	;
    45f0:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    45f4:	0d 7d       	subc	r13,	r13	;
    45f6:	3d e3       	inv	r13		;
    45f8:	87 12       	call	r7		;
    45fa:	1e 41 2e 00 	mov	46(r1),	r14	;0x0002e
    45fe:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    4602:	0a 5c       	add	r12,	r10	;
    4604:	85 4a 00 00 	mov	r10,	0(r5)	;
    4608:	91 41 4a 00 	mov	74(r1),	6(r1)	;0x0004a
    460c:	06 00 
    460e:	1e 41 06 00 	mov	6(r1),	r14	;
    4612:	91 41 56 00 	mov	86(r1),	20(r1)	;0x00056, 0x0014
    4616:	14 00 
    4618:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    461c:	1d 46 04 00 	mov	4(r6),	r13	;
    4620:	0c 5e       	add	r14,	r12	;
    4622:	84 12       	call	r4		;
    4624:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    4628:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    462c:	0d 7d       	subc	r13,	r13	;
    462e:	3d e3       	inv	r13		;
    4630:	81 4c 3a 00 	mov	r12,	58(r1)	; 0x003a
    4634:	81 4d 3c 00 	mov	r13,	60(r1)	; 0x003c
    4638:	91 41 4e 00 	mov	78(r1),	22(r1)	;0x0004e, 0x0016
    463c:	16 00 
    463e:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    4642:	91 41 52 00 	mov	82(r1),	24(r1)	;0x00052, 0x0018
    4646:	18 00 
    4648:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    464c:	2d 46       	mov	@r6,	r13	;
    464e:	0c 5e       	add	r14,	r12	;
    4650:	84 12       	call	r4		;
    4652:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    4656:	0a 4c       	mov	r12,	r10	;
    4658:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    465c:	0b 7b       	subc	r11,	r11	;
    465e:	3b e3       	inv	r11		;
    4660:	81 4a 3e 00 	mov	r10,	62(r1)	; 0x003e
    4664:	81 4b 40 00 	mov	r11,	64(r1)	; 0x0040
    4668:	17 41 06 00 	mov	6(r1),	r7	;
    466c:	17 51 18 00 	add	24(r1),	r7	;0x00018
    4670:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    4674:	1a 51 16 00 	add	22(r1),	r10	;0x00016
    4678:	1d 46 10 00 	mov	16(r6),	r13	;0x00010
    467c:	0c 47       	mov	r7,	r12	;
    467e:	0c 5a       	add	r10,	r12	;
    4680:	84 12       	call	r4		;
    4682:	0d 4c       	mov	r12,	r13	;
    4684:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    4688:	0e 7e       	subc	r14,	r14	;
    468a:	3e e3       	inv	r14		;
    468c:	81 4d 02 00 	mov	r13,	2(r1)	;
    4690:	81 4e 04 00 	mov	r14,	4(r1)	;
    4694:	0d 47       	mov	r7,	r13	;
    4696:	1c 46 02 00 	mov	2(r6),	r12	;
    469a:	84 12       	call	r4		;
    469c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    46a0:	0d 7d       	subc	r13,	r13	;
    46a2:	3d e3       	inv	r13		;
    46a4:	07 4c       	mov	r12,	r7	;
    46a6:	17 51 02 00 	add	2(r1),	r7	;
    46aa:	1c 41 04 00 	mov	4(r1),	r12	;
    46ae:	0c 6d       	addc	r13,	r12	;
    46b0:	81 47 42 00 	mov	r7,	66(r1)	; 0x0042
    46b4:	81 4c 44 00 	mov	r12,	68(r1)	; 0x0044
    46b8:	0d 4a       	mov	r10,	r13	;
    46ba:	1c 46 06 00 	mov	6(r6),	r12	;
    46be:	84 12       	call	r4		;
    46c0:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    46c4:	0d 7d       	subc	r13,	r13	;
    46c6:	3d e3       	inv	r13		;
    46c8:	0a 4c       	mov	r12,	r10	;
    46ca:	1a 51 02 00 	add	2(r1),	r10	;
    46ce:	1c 41 04 00 	mov	4(r1),	r12	;
    46d2:	0c 6d       	addc	r13,	r12	;
    46d4:	81 4a 46 00 	mov	r10,	70(r1)	; 0x0046
    46d8:	81 4c 48 00 	mov	r12,	72(r1)	; 0x0048
    46dc:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    46e0:	1e 51 26 00 	add	38(r1),	r14	;0x00026
    46e4:	81 4e 02 00 	mov	r14,	2(r1)	;
    46e8:	1d 46 08 00 	mov	8(r6),	r13	;
    46ec:	1c 41 06 00 	mov	6(r1),	r12	;
    46f0:	84 12       	call	r4		;
    46f2:	1c 51 1c 00 	add	28(r1),	r12	;0x0001c
    46f6:	0c 57       	add	r7,	r12	;
    46f8:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    46fc:	b0 12 20 4a 	call	#18976		;#0x4a20
    4700:	1b 41 02 00 	mov	2(r1),	r11	;
    4704:	8b 4c 00 00 	mov	r12,	0(r11)	;
    4708:	15 81 24 00 	sub	36(r1),	r5	;0x00024
    470c:	1d 46 0c 00 	mov	12(r6),	r13	;0x0000c
    4710:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4714:	84 12       	call	r4		;
    4716:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    471a:	0c 5a       	add	r10,	r12	;
    471c:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4720:	b0 12 20 4a 	call	#18976		;#0x4a20
    4724:	85 4c 00 00 	mov	r12,	0(r5)	;
    4728:	15 51 22 00 	add	34(r1),	r5	;0x00022
    472c:	1d 46 0a 00 	mov	10(r6),	r13	;0x0000a
    4730:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4734:	84 12       	call	r4		;
    4736:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    473a:	0c 57       	add	r7,	r12	;
    473c:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4740:	b0 12 20 4a 	call	#18976		;#0x4a20
    4744:	85 4c 00 00 	mov	r12,	0(r5)	;
    4748:	15 51 22 00 	add	34(r1),	r5	;0x00022
    474c:	1d 46 0e 00 	mov	14(r6),	r13	;0x0000e
    4750:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4754:	84 12       	call	r4		;
    4756:	1c 51 1c 00 	add	28(r1),	r12	;0x0001c
    475a:	0c 5a       	add	r10,	r12	;
    475c:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4760:	b0 12 20 4a 	call	#18976		;#0x4a20
    4764:	85 4c 00 00 	mov	r12,	0(r5)	;
    4768:	91 51 32 00 	rla	50(r1)		;#0x00032
    476c:	0a 00 
    476e:	b1 53 20 00 	add	#-1,	32(r1)	;r3 As==11, 0x0020
    4772:	81 93 20 00 	cmp	#0,	32(r1)	;r3 As==00, 0x0020
    4776:	2d 24       	jz	$+92     	;abs 0x47d2

00004778 <.L39>:
    4778:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    477c:	0e 4f       	mov	r15,	r14	;
    477e:	1e 51 26 00 	add	38(r1),	r14	;0x00026
    4782:	0c 41       	mov	r1,	r12	;
    4784:	3c 50 3a 00 	add	#58,	r12	;#0x003a
    4788:	0d 4c       	mov	r12,	r13	;
    478a:	15 41 24 00 	mov	36(r1),	r5	;0x00024
    478e:	81 46 02 00 	mov	r6,	2(r1)	;

00004792 <.L36>:
    4792:	26 4f       	mov	@r15,	r6	;
    4794:	27 4e       	mov	@r14,	r7	;
    4796:	04 46       	mov	r6,	r4	;
    4798:	04 57       	add	r7,	r4	;
    479a:	0a 44       	mov	r4,	r10	;
    479c:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    47a0:	0b 7b       	subc	r11,	r11	;
    47a2:	3b e3       	inv	r11		;
    47a4:	8c 4a 00 00 	mov	r10,	0(r12)	;
    47a8:	8c 4b 02 00 	mov	r11,	2(r12)	;
    47ac:	2c 52       	add	#4,	r12	;r2 As==10
    47ae:	0a 46       	mov	r6,	r10	;
    47b0:	0a 87       	sub	r7,	r10	;
    47b2:	06 4a       	mov	r10,	r6	;
    47b4:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    47b8:	07 77       	subc	r7,	r7	;
    47ba:	37 e3       	inv	r7		;
    47bc:	8d 46 1c 00 	mov	r6,	28(r13)	; 0x001c
    47c0:	8d 47 1e 00 	mov	r7,	30(r13)	; 0x001e
    47c4:	0f 55       	add	r5,	r15	;
    47c6:	0e 85       	sub	r5,	r14	;
    47c8:	3d 50 fc ff 	add	#-4,	r13	;#0xfffc
    47cc:	2c 91       	cmp	@r1,	r12	;
    47ce:	e1 23       	jnz	$-60     	;abs 0x4792
    47d0:	94 3e       	jmp	$-726    	;abs 0x44fa

000047d2 <.L37>:
    47d2:	b1 50 07 00 	add	#7,	54(r1)	; 0x0036
    47d6:	36 00 
    47d8:	b1 50 03 00 	add	#3,	52(r1)	; 0x0034
    47dc:	34 00 
    47de:	4c 43       	clr.b	r12		;
    47e0:	1c 81 24 00 	sub	36(r1),	r12	;0x00024
    47e4:	0c 5c       	rla	r12		;
    47e6:	0c 5c       	rla	r12		;
    47e8:	0c 5c       	rla	r12		;
    47ea:	3c 50 10 00 	add	#16,	r12	;#0x0010
    47ee:	81 5c 38 00 	add	r12,	56(r1)	; 0x0038
    47f2:	b1 50 62 00 	add	#98,	38(r1)	;#0x0062, 0x0026
    47f6:	26 00 
    47f8:	b1 50 0e 00 	add	#14,	36(r1)	;#0x000e, 0x0024
    47fc:	24 00 
    47fe:	b1 90 0f 00 	cmp	#15,	54(r1)	;#0x000f, 0x0036
    4802:	36 00 
    4804:	34 24       	jz	$+106    	;abs 0x486e

00004806 <.L35>:
    4806:	17 41 34 00 	mov	52(r1),	r7	;0x00034
    480a:	37 50 0d 00 	add	#13,	r7	;#0x000d
    480e:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    4812:	1a 41 24 00 	mov	36(r1),	r10	;0x00024
    4816:	0a 5a       	rla	r10		;
    4818:	0a 5a       	rla	r10		;
    481a:	81 4a 28 00 	mov	r10,	40(r1)	; 0x0028
    481e:	77 40 12 00 	mov.b	#18,	r7	;#0x0012
    4822:	17 81 24 00 	sub	36(r1),	r7	;0x00024
    4826:	81 47 32 00 	mov	r7,	50(r1)	; 0x0032
    482a:	91 41 38 00 	mov	56(r1),	10(r1)	;0x00038, 0x000a
    482e:	0a 00 
    4830:	b1 42 20 00 	mov	#8,	32(r1)	;r2 As==11, 0x0020
    4834:	1b 41 34 00 	mov	52(r1),	r11	;0x00034
    4838:	0a 4b       	mov	r11,	r10	;
    483a:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    483e:	0b 7b       	subc	r11,	r11	;
    4840:	3b e3       	inv	r11		;
    4842:	81 4a 2a 00 	mov	r10,	42(r1)	; 0x002a
    4846:	81 4b 2c 00 	mov	r11,	44(r1)	; 0x002c
    484a:	4c 43       	clr.b	r12		;
    484c:	1c 81 24 00 	sub	36(r1),	r12	;0x00024
    4850:	0c 5c       	rla	r12		;
    4852:	81 4c 22 00 	mov	r12,	34(r1)	; 0x0022
    4856:	1b 41 1a 00 	mov	26(r1),	r11	;0x0001a
    485a:	0a 4b       	mov	r11,	r10	;
    485c:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4860:	0b 7b       	subc	r11,	r11	;
    4862:	3b e3       	inv	r11		;
    4864:	81 4a 2e 00 	mov	r10,	46(r1)	; 0x002e
    4868:	81 4b 30 00 	mov	r11,	48(r1)	; 0x0030
    486c:	85 3f       	jmp	$-244    	;abs 0x4778

0000486e <.L34>:
    486e:	31 50 6a 00 	add	#106,	r1	;#0x006a
    4872:	34 41       	pop	r4		;
    4874:	35 41       	pop	r5		;
    4876:	36 41       	pop	r6		;
    4878:	37 41       	pop	r7		;
    487a:	3a 41       	pop	r10		;
    487c:	30 41       	ret			

0000487e <benchmark_main>:
    487e:	0a 12       	push	r10		;
    4880:	07 12       	push	r7		;
    4882:	06 12       	push	r6		;
    4884:	05 12       	push	r5		;
    4886:	04 12       	push	r4		;
    4888:	31 80 06 00 	sub	#6,	r1	;
    488c:	3a 40 34 40 	mov	#16436,	r10	;#0x4034
    4890:	8a 12       	call	r10		;
    4892:	44 4c       	mov.b	r12,	r4	;
    4894:	8a 12       	call	r10		;
    4896:	46 4c       	mov.b	r12,	r6	;
    4898:	8a 12       	call	r10		;
    489a:	47 4c       	mov.b	r12,	r7	;
    489c:	8a 12       	call	r10		;
    489e:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    48a2:	81 4c 04 00 	mov	r12,	4(r1)	;
    48a6:	3a 40 ca 02 	mov	#714,	r10	;#0x02ca
    48aa:	3b 40 4a 02 	mov	#586,	r11	;#0x024a
    48ae:	35 40 4a 03 	mov	#842,	r5	;#0x034a
    48b2:	0d 4a       	mov	r10,	r13	;
    48b4:	4e 43       	clr.b	r14		;
    48b6:	4f 43       	clr.b	r15		;

000048b8 <.L43>:
    48b8:	0c 4e       	mov	r14,	r12	;
    48ba:	7c f0 07 00 	and.b	#7,	r12	;
    48be:	0c 5c       	rla	r12		;
    48c0:	9d 4c 0e 4b 	mov	19214(r12),0(r13)	;0x04b0e
    48c4:	00 00 
    48c6:	2d 53       	incd	r13		;
    48c8:	9b 4c fe 4a 	mov	19198(r12),0(r11)	;0x04afe
    48cc:	00 00 
    48ce:	2b 53       	incd	r11		;
    48d0:	1e 53       	inc	r14		;
    48d2:	0f 63       	adc	r15		;
    48d4:	0d 95       	cmp	r5,	r13	;
    48d6:	f0 23       	jnz	$-30     	;abs 0x48b8
    48d8:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    48dc:	8c 44 00 00 	mov	r4,	0(r12)	;
    48e0:	8c 46 02 00 	mov	r6,	2(r12)	;
    48e4:	3c 40 4a 02 	mov	#586,	r12	;#0x024a
    48e8:	8c 47 00 00 	mov	r7,	0(r12)	;
    48ec:	9c 41 04 00 	mov	4(r1),	2(r12)	;
    48f0:	02 00 
    48f2:	7e 40 03 00 	mov.b	#3,	r14	;
    48f6:	0d 4c       	mov	r12,	r13	;
    48f8:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    48fc:	b0 12 50 40 	call	#16464		;#0x4050
    4900:	b1 40 00 02 	mov	#512,	0(r1)	;#0x0200
    4904:	00 00 
    4906:	7e 40 03 00 	mov.b	#3,	r14	;
    490a:	4f 43       	clr.b	r15		;
    490c:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4910:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4914:	b0 12 8a 40 	call	#16522		;#0x408a
    4918:	04 4c       	mov	r12,	r4	;
    491a:	82 4c 48 02 	mov	r12,	&0x0248	;
    491e:	3e 40 00 02 	mov	#512,	r14	;#0x0200
    4922:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4926:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    492a:	b0 12 26 41 	call	#16678		;#0x4126
    492e:	3e 40 00 02 	mov	#512,	r14	;#0x0200
    4932:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4936:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    493a:	b0 12 a2 41 	call	#16802		;#0x41a2
    493e:	b1 40 aa aa 	mov	#-21846,0(r1)	;#0xaaaa
    4942:	00 00 
    4944:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    4948:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
    494c:	4f 43       	clr.b	r15		;
    494e:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4952:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4956:	b0 12 c6 42 	call	#17094		;#0x42c6
    495a:	06 4c       	mov	r12,	r6	;
    495c:	07 4d       	mov	r13,	r7	;
    495e:	82 4c 44 02 	mov	r12,	&0x0244	;
    4962:	82 4d 46 02 	mov	r13,	&0x0246	;
    4966:	3f 40 00 02 	mov	#512,	r15	;#0x0200
    496a:	3e 40 20 02 	mov	#544,	r14	;#0x0220
    496e:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4972:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4976:	b0 12 a4 43 	call	#17316		;#0x43a4
    497a:	82 46 40 02 	mov	r6,	&0x0240	;
    497e:	82 47 42 02 	mov	r7,	&0x0242	;
    4982:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4986:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    498a:	b0 12 c8 44 	call	#17608		;#0x44c8
    498e:	37 40 3e 40 	mov	#16446,	r7	;#0x403e
    4992:	0c 44       	mov	r4,	r12	;
    4994:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4998:	0d 7d       	subc	r13,	r13	;
    499a:	3d e3       	inv	r13		;
    499c:	87 12       	call	r7		;
    499e:	1c 42 44 02 	mov	&0x0244,r12	;0x0244
    49a2:	1d 42 46 02 	mov	&0x0246,r13	;0x0246
    49a6:	87 12       	call	r7		;
    49a8:	1c 42 40 02 	mov	&0x0240,r12	;0x0240
    49ac:	1d 42 42 02 	mov	&0x0242,r13	;0x0242
    49b0:	87 12       	call	r7		;
    49b2:	4c 43       	clr.b	r12		;
    49b4:	4d 43       	clr.b	r13		;

000049b6 <.L44>:
    49b6:	37 4a       	mov	@r10+,	r7	;
    49b8:	0e 47       	mov	r7,	r14	;
    49ba:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    49be:	0f 7f       	subc	r15,	r15	;
    49c0:	3f e3       	inv	r15		;
    49c2:	0c 5e       	add	r14,	r12	;
    49c4:	0d 6f       	addc	r15,	r13	;
    49c6:	0a 95       	cmp	r5,	r10	;
    49c8:	f6 23       	jnz	$-18     	;abs 0x49b6
    49ca:	b0 12 3e 40 	call	#16446		;#0x403e
    49ce:	3d 40 00 02 	mov	#512,	r13	;#0x0200
    49d2:	3c 40 40 02 	mov	#576,	r12	;#0x0240
    49d6:	4e 43       	clr.b	r14		;
    49d8:	4f 43       	clr.b	r15		;

000049da <.L45>:
    49da:	3e 5d       	add	@r13+,	r14	;
    49dc:	3f 6d       	addc	@r13+,	r15	;
    49de:	0c 9d       	cmp	r13,	r12	;
    49e0:	fc 23       	jnz	$-6      	;abs 0x49da
    49e2:	0c 4e       	mov	r14,	r12	;
    49e4:	0d 4f       	mov	r15,	r13	;
    49e6:	b0 12 3e 40 	call	#16446		;#0x403e
    49ea:	4c 43       	clr.b	r12		;
    49ec:	31 50 06 00 	add	#6,	r1	;
    49f0:	34 41       	pop	r4		;
    49f2:	35 41       	pop	r5		;
    49f4:	36 41       	pop	r6		;
    49f6:	37 41       	pop	r7		;
    49f8:	3a 41       	pop	r10		;
    49fa:	30 41       	ret			

000049fc <__mspabi_srai_15>:
    49fc:	0c 11       	rra	r12		;

000049fe <__mspabi_srai_14>:
    49fe:	0c 11       	rra	r12		;

00004a00 <__mspabi_srai_13>:
    4a00:	0c 11       	rra	r12		;

00004a02 <__mspabi_srai_12>:
    4a02:	0c 11       	rra	r12		;

00004a04 <__mspabi_srai_11>:
    4a04:	0c 11       	rra	r12		;

00004a06 <__mspabi_srai_10>:
    4a06:	0c 11       	rra	r12		;

00004a08 <__mspabi_srai_9>:
    4a08:	0c 11       	rra	r12		;

00004a0a <__mspabi_srai_8>:
    4a0a:	0c 11       	rra	r12		;

00004a0c <__mspabi_srai_7>:
    4a0c:	0c 11       	rra	r12		;

00004a0e <__mspabi_srai_6>:
    4a0e:	0c 11       	rra	r12		;

00004a10 <__mspabi_srai_5>:
    4a10:	0c 11       	rra	r12		;

00004a12 <__mspabi_srai_4>:
    4a12:	0c 11       	rra	r12		;

00004a14 <__mspabi_srai_3>:
    4a14:	0c 11       	rra	r12		;

00004a16 <__mspabi_srai_2>:
    4a16:	0c 11       	rra	r12		;

00004a18 <__mspabi_srai_1>:
    4a18:	0c 11       	rra	r12		;
    4a1a:	30 41       	ret			

00004a1c <.L1^B1>:
    4a1c:	3d 53       	add	#-1,	r13	;r3 As==11
    4a1e:	0c 11       	rra	r12		;

00004a20 <__mspabi_srai>:
    4a20:	0d 93       	cmp	#0,	r13	;r3 As==00
    4a22:	fc 23       	jnz	$-6      	;abs 0x4a1c
    4a24:	30 41       	ret			

00004a26 <__mspabi_sral_15>:
    4a26:	0d 11       	rra	r13		;
    4a28:	0c 10       	rrc	r12		;

00004a2a <__mspabi_sral_14>:
    4a2a:	0d 11       	rra	r13		;
    4a2c:	0c 10       	rrc	r12		;

00004a2e <__mspabi_sral_13>:
    4a2e:	0d 11       	rra	r13		;
    4a30:	0c 10       	rrc	r12		;

00004a32 <__mspabi_sral_12>:
    4a32:	0d 11       	rra	r13		;
    4a34:	0c 10       	rrc	r12		;

00004a36 <__mspabi_sral_11>:
    4a36:	0d 11       	rra	r13		;
    4a38:	0c 10       	rrc	r12		;

00004a3a <__mspabi_sral_10>:
    4a3a:	0d 11       	rra	r13		;
    4a3c:	0c 10       	rrc	r12		;

00004a3e <__mspabi_sral_9>:
    4a3e:	0d 11       	rra	r13		;
    4a40:	0c 10       	rrc	r12		;

00004a42 <__mspabi_sral_8>:
    4a42:	0d 11       	rra	r13		;
    4a44:	0c 10       	rrc	r12		;

00004a46 <__mspabi_sral_7>:
    4a46:	0d 11       	rra	r13		;
    4a48:	0c 10       	rrc	r12		;

00004a4a <__mspabi_sral_6>:
    4a4a:	0d 11       	rra	r13		;
    4a4c:	0c 10       	rrc	r12		;

00004a4e <__mspabi_sral_5>:
    4a4e:	0d 11       	rra	r13		;
    4a50:	0c 10       	rrc	r12		;

00004a52 <__mspabi_sral_4>:
    4a52:	0d 11       	rra	r13		;
    4a54:	0c 10       	rrc	r12		;

00004a56 <__mspabi_sral_3>:
    4a56:	0d 11       	rra	r13		;
    4a58:	0c 10       	rrc	r12		;

00004a5a <__mspabi_sral_2>:
    4a5a:	0d 11       	rra	r13		;
    4a5c:	0c 10       	rrc	r12		;

00004a5e <__mspabi_sral_1>:
    4a5e:	0d 11       	rra	r13		;
    4a60:	0c 10       	rrc	r12		;
    4a62:	30 41       	ret			

00004a64 <.L1^B2>:
    4a64:	3e 53       	add	#-1,	r14	;r3 As==11
    4a66:	0d 11       	rra	r13		;
    4a68:	0c 10       	rrc	r12		;

00004a6a <__mspabi_sral>:
    4a6a:	0e 93       	cmp	#0,	r14	;r3 As==00
    4a6c:	fb 23       	jnz	$-8      	;abs 0x4a64
    4a6e:	30 41       	ret			

00004a70 <__mspabi_mpyl>:
    4a70:	0a 12       	push	r10		;

00004a72 <.LCFI10>:
    4a72:	09 12       	push	r9		;

00004a74 <.LCFI11>:
    4a74:	08 12       	push	r8		;

00004a76 <.LCFI12>:
    4a76:	07 12       	push	r7		;

00004a78 <.LCFI13>:
    4a78:	06 12       	push	r6		;

00004a7a <.LCFI14>:
    4a7a:	0a 4c       	mov	r12,	r10	;
    4a7c:	0b 4d       	mov	r13,	r11	;

00004a7e <.LVL27>:
    4a7e:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004a82 <.Loc.30.2>:
    4a82:	4c 43       	clr.b	r12		;

00004a84 <.LVL28>:
    4a84:	4d 43       	clr.b	r13		;

00004a86 <.L6>:
    4a86:	09 4e       	mov	r14,	r9	;
    4a88:	09 df       	bis	r15,	r9	;
    4a8a:	09 93       	cmp	#0,	r9	;r3 As==00
    4a8c:	05 24       	jz	$+12     	;abs 0x4a98
    4a8e:	49 48       	mov.b	r8,	r9	;
    4a90:	79 53       	add.b	#-1,	r9	;r3 As==11
    4a92:	48 49       	mov.b	r9,	r8	;

00004a94 <.LVL30>:
    4a94:	49 93       	cmp.b	#0,	r9	;r3 As==00
    4a96:	02 20       	jnz	$+6      	;abs 0x4a9c

00004a98 <.L5>:
    4a98:	30 40 28 40 	br	#0x4028		;

00004a9c <.L10>:
    4a9c:	09 4e       	mov	r14,	r9	;
    4a9e:	59 f3       	and.b	#1,	r9	;r3 As==01

00004aa0 <.Loc.36.2>:
    4aa0:	09 93       	cmp	#0,	r9	;r3 As==00
    4aa2:	02 24       	jz	$+6      	;abs 0x4aa8

00004aa4 <.Loc.37.2>:
    4aa4:	0c 5a       	add	r10,	r12	;

00004aa6 <.LVL31>:
    4aa6:	0d 6b       	addc	r11,	r13	;

00004aa8 <.L7>:
    4aa8:	06 4a       	mov	r10,	r6	;
    4aaa:	07 4b       	mov	r11,	r7	;
    4aac:	06 5a       	add	r10,	r6	;
    4aae:	07 6b       	addc	r11,	r7	;
    4ab0:	0a 46       	mov	r6,	r10	;

00004ab2 <.LVL33>:
    4ab2:	0b 47       	mov	r7,	r11	;

00004ab4 <.LVL34>:
    4ab4:	12 c3       	clrc			
    4ab6:	0f 10       	rrc	r15		;
    4ab8:	0e 10       	rrc	r14		;

00004aba <.LVL35>:
    4aba:	e5 3f       	jmp	$-52     	;abs 0x4a86

00004abc <__mspabi_mpyi>:
    4abc:	0a 12       	push	r10		;

00004abe <L0^A>:
    4abe:	0e 4c       	mov	r12,	r14	;

00004ac0 <.LVL1>:
    4ac0:	4f 43       	clr.b	r15		;

00004ac2 <.Loc.11.1>:
    4ac2:	0d 93       	cmp	#0,	r13	;r3 As==00
    4ac4:	04 34       	jge	$+10     	;abs 0x4ace

00004ac6 <.Loc.13.1>:
    4ac6:	4c 43       	clr.b	r12		;

00004ac8 <.LVL2>:
    4ac8:	0c 8d       	sub	r13,	r12	;
    4aca:	0d 4c       	mov	r12,	r13	;

00004acc <.LVL3>:
    4acc:	5f 43       	mov.b	#1,	r15	;r3 As==01

00004ace <.L2>:
    4ace:	7a 40 11 00 	mov.b	#17,	r10	;#0x0011

00004ad2 <.Loc.9.1>:
    4ad2:	4c 43       	clr.b	r12		;

00004ad4 <.L3>:
    4ad4:	0d 93       	cmp	#0,	r13	;r3 As==00
    4ad6:	04 20       	jnz	$+10     	;abs 0x4ae0

00004ad8 <.L9>:
    4ad8:	0f 93       	cmp	#0,	r15	;r3 As==00
    4ada:	0d 20       	jnz	$+28     	;abs 0x4af6

00004adc <.L1>:
    4adc:	3a 41       	pop	r10		;

00004ade <.LCFI1>:
    4ade:	30 41       	ret			

00004ae0 <.L5>:
    4ae0:	4b 4a       	mov.b	r10,	r11	;
    4ae2:	7b 53       	add.b	#-1,	r11	;r3 As==11
    4ae4:	4a 4b       	mov.b	r11,	r10	;

00004ae6 <.LVL9>:
    4ae6:	4b 93       	cmp.b	#0,	r11	;r3 As==00
    4ae8:	f7 27       	jz	$-16     	;abs 0x4ad8

00004aea <.Loc.19.1>:
    4aea:	1d b3       	bit	#1,	r13	;r3 As==01
    4aec:	01 24       	jz	$+4      	;abs 0x4af0

00004aee <.Loc.20.1>:
    4aee:	0c 5e       	add	r14,	r12	;

00004af0 <.L4>:
    4af0:	0e 5e       	rla	r14		;

00004af2 <.Loc.22.1>:
    4af2:	0d 11       	rra	r13		;

00004af4 <.Loc.17.1>:
    4af4:	ef 3f       	jmp	$-32     	;abs 0x4ad4

00004af6 <.L6>:
    4af6:	4d 43       	clr.b	r13		;

00004af8 <.LVL13>:
    4af8:	0d 8c       	sub	r12,	r13	;
    4afa:	0c 4d       	mov	r13,	r12	;

00004afc <.LVL14>:
    4afc:	ef 3f       	jmp	$-32     	;abs 0x4adc
