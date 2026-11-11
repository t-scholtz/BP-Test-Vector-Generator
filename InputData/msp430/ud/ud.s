
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/ud/ud.elf:     file format elf32-msp430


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
    4048:	b0 12 50 40 	call	#16464		;#0x4050
    404c:	4c 43       	clr.b	r12		;
    404e:	30 41       	ret			

00004050 <benchmark_main>:
    4050:	0a 12       	push	r10		;
    4052:	07 12       	push	r7		;
    4054:	06 12       	push	r6		;
    4056:	05 12       	push	r5		;
    4058:	04 12       	push	r4		;
    405a:	31 80 30 00 	sub	#48,	r1	;#0x0030
    405e:	b1 40 34 02 	mov	#564,	8(r1)	;#0x0234
    4062:	08 00 
    4064:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4068:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    406c:	38 3c       	jmp	$+114    	;abs 0x40de

0000406e <.L39>:
    406e:	17 91 02 00 	cmp	2(r1),	r7	;
    4072:	1c 20       	jnz	$+58     	;abs 0x40ac
    4074:	0d 5d       	rla	r13		;
    4076:	8a 4d 00 00 	mov	r13,	0(r10)	;
    407a:	0c 6c       	rlc	r12		;
    407c:	8a 4c 02 00 	mov	r12,	2(r10)	;

00004080 <.L5>:
    4080:	34 5a       	add	@r10+,	r4	;
    4082:	35 6a       	addc	@r10+,	r5	;
    4084:	16 53       	inc	r6		;
    4086:	07 63       	adc	r7		;
    4088:	36 90 06 00 	cmp	#6,	r6	;
    408c:	14 24       	jz	$+42     	;abs 0x40b6

0000408e <.L35>:
    408e:	b0 12 34 40 	call	#16436		;#0x4034
    4092:	1d 41 04 00 	mov	4(r1),	r13	;
    4096:	0d 56       	add	r6,	r13	;
    4098:	1e 41 06 00 	mov	6(r1),	r14	;
    409c:	0e 67       	addc	r7,	r14	;
    409e:	7c f0 03 00 	and.b	#3,	r12	;
    40a2:	0d 5c       	add	r12,	r13	;
    40a4:	4c 43       	clr.b	r12		;
    40a6:	0c 6e       	addc	r14,	r12	;
    40a8:	26 91       	cmp	@r1,	r6	;
    40aa:	e1 27       	jz	$-60     	;abs 0x406e

000040ac <.L25>:
    40ac:	8a 4d 00 00 	mov	r13,	0(r10)	;
    40b0:	8a 4c 02 00 	mov	r12,	2(r10)	;
    40b4:	e5 3f       	jmp	$-52     	;abs 0x4080

000040b6 <.L38>:
    40b6:	07 93       	cmp	#0,	r7	;r3 As==00
    40b8:	ea 23       	jnz	$-42     	;abs 0x408e
    40ba:	2c 41       	mov	@r1,	r12	;
    40bc:	0c 5c       	rla	r12		;
    40be:	0c 5c       	rla	r12		;
    40c0:	8c 44 1c 02 	mov	r4,	540(r12); 0x021c
    40c4:	8c 45 1e 02 	mov	r5,	542(r12); 0x021e
    40c8:	91 53 00 00 	inc	0(r1)		;
    40cc:	81 63 02 00 	adc	2(r1)		;
    40d0:	b1 50 18 00 	add	#24,	8(r1)	;#0x0018
    40d4:	08 00 
    40d6:	b1 90 c4 02 	cmp	#708,	8(r1)	;#0x02c4
    40da:	08 00 
    40dc:	10 24       	jz	$+34     	;abs 0x40fe

000040de <.L2>:
    40de:	1a 41 08 00 	mov	8(r1),	r10	;
    40e2:	46 43       	clr.b	r6		;
    40e4:	47 43       	clr.b	r7		;
    40e6:	04 46       	mov	r6,	r4	;
    40e8:	05 47       	mov	r7,	r5	;
    40ea:	2c 41       	mov	@r1,	r12	;
    40ec:	2c 53       	incd	r12		;
    40ee:	81 4c 04 00 	mov	r12,	4(r1)	;
    40f2:	1e 41 02 00 	mov	2(r1),	r14	;
    40f6:	0e 63       	adc	r14		;
    40f8:	81 4e 06 00 	mov	r14,	6(r1)	;
    40fc:	c8 3f       	jmp	$-110    	;abs 0x408e

000040fe <.L7>:
    40fe:	b1 40 4c 02 	mov	#588,	20(r1)	;#0x024c, 0x0014
    4102:	14 00 
    4104:	b1 40 ac 02 	mov	#684,	6(r1)	;#0x02ac
    4108:	06 00 
    410a:	b1 40 4c 02 	mov	#588,	10(r1)	;#0x024c, 0x000a
    410e:	0a 00 
    4110:	b1 40 34 02 	mov	#564,	16(r1)	;#0x0234, 0x0010
    4114:	10 00 
    4116:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    411a:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00
    411e:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    4122:	b1 40 4c 02 	mov	#588,	14(r1)	;#0x024c, 0x000e
    4126:	0e 00 
    4128:	77 3c       	jmp	$+240    	;abs 0x4218

0000412a <.L9>:
    412a:	2e 45       	mov	@r5,	r14	;
    412c:	1f 45 02 00 	mov	2(r5),	r15	;
    4130:	2c 41       	mov	@r1,	r12	;
    4132:	1d 41 02 00 	mov	2(r1),	r13	;
    4136:	b0 12 28 44 	call	#17448		;#0x4428
    413a:	86 4c 18 00 	mov	r12,	24(r6)	; 0x0018
    413e:	86 4d 1a 00 	mov	r13,	26(r6)	; 0x001a
    4142:	34 50 18 00 	add	#24,	r4	;#0x0018
    4146:	14 91 06 00 	cmp	6(r1),	r4	;
    414a:	22 24       	jz	$+70     	;abs 0x4190

0000414c <.L11>:
    414c:	06 44       	mov	r4,	r6	;
    414e:	91 44 18 00 	mov	24(r4),	0(r1)	;0x00018
    4152:	00 00 
    4154:	91 44 1a 00 	mov	26(r4),	2(r1)	;0x0001a
    4158:	02 00 
    415a:	4c 43       	clr.b	r12		;
    415c:	1c 91 08 00 	cmp	8(r1),	r12	;
    4160:	e4 37       	jge	$-54     	;abs 0x412a
    4162:	17 41 04 00 	mov	4(r1),	r7	;
    4166:	07 54       	add	r4,	r7	;
    4168:	1a 41 06 00 	mov	6(r1),	r10	;
    416c:	3a 50 88 ff 	add	#-120,	r10	;#0xff88

00004170 <.L10>:
    4170:	2e 4a       	mov	@r10,	r14	;
    4172:	1f 4a 02 00 	mov	2(r10),	r15	;
    4176:	3c 47       	mov	@r7+,	r12	;
    4178:	3d 47       	mov	@r7+,	r13	;
    417a:	b0 12 74 44 	call	#17524		;#0x4474
    417e:	81 8c 00 00 	sub	r12,	0(r1)	;
    4182:	81 7d 02 00 	subc	r13,	2(r1)	;
    4186:	3a 50 18 00 	add	#24,	r10	;#0x0018
    418a:	0a 95       	cmp	r5,	r10	;
    418c:	f1 23       	jnz	$-28     	;abs 0x4170
    418e:	cd 3f       	jmp	$-100    	;abs 0x412a

00004190 <.L40>:
    4190:	1e 41 10 00 	mov	16(r1),	r14	;0x00010
    4194:	3e 50 1c 00 	add	#28,	r14	;#0x001c
    4198:	81 4e 04 00 	mov	r14,	4(r1)	;
    419c:	1c 41 06 00 	mov	6(r1),	r12	;
    41a0:	3c 50 8c ff 	add	#-116,	r12	;#0xff8c
    41a4:	81 4c 00 00 	mov	r12,	0(r1)	;
    41a8:	04 4e       	mov	r14,	r4	;

000041aa <.L14>:
    41aa:	1e 41 04 00 	mov	4(r1),	r14	;
    41ae:	a1 52 04 00 	add	#4,	4(r1)	;r2 As==10
    41b2:	36 4e       	mov	@r14+,	r6	;
    41b4:	37 4e       	mov	@r14+,	r7	;
    41b6:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    41ba:	10 38       	jl	$+34     	;abs 0x41dc
    41bc:	2a 41       	mov	@r1,	r10	;
    41be:	15 41 0a 00 	mov	10(r1),	r5	;0x0000a

000041c2 <.L13>:
    41c2:	2e 4a       	mov	@r10,	r14	;
    41c4:	1f 4a 02 00 	mov	2(r10),	r15	;
    41c8:	3c 45       	mov	@r5+,	r12	;
    41ca:	3d 45       	mov	@r5+,	r13	;
    41cc:	b0 12 74 44 	call	#17524		;#0x4474
    41d0:	06 8c       	sub	r12,	r6	;
    41d2:	07 7d       	subc	r13,	r7	;
    41d4:	3a 50 18 00 	add	#24,	r10	;#0x0018
    41d8:	0a 94       	cmp	r4,	r10	;
    41da:	f3 23       	jnz	$-24     	;abs 0x41c2

000041dc <.L12>:
    41dc:	1c 41 04 00 	mov	4(r1),	r12	;
    41e0:	8c 46 fc ff 	mov	r6,	-4(r12)	; 0xfffc
    41e4:	8c 47 fe ff 	mov	r7,	-2(r12)	; 0xfffe
    41e8:	a1 52 00 00 	add	#4,	0(r1)	;r2 As==10
    41ec:	24 52       	add	#4,	r4	;r2 As==10
    41ee:	91 91 0e 00 	cmp	14(r1),	0(r1)	;0x0000e
    41f2:	00 00 
    41f4:	da 23       	jnz	$-74     	;abs 0x41aa
    41f6:	91 53 08 00 	inc	8(r1)		;
    41fa:	b1 50 1c 00 	add	#28,	16(r1)	;#0x001c, 0x0010
    41fe:	10 00 
    4200:	b1 50 18 00 	add	#24,	10(r1)	;#0x0018, 0x000a
    4204:	0a 00 
    4206:	a1 52 06 00 	add	#4,	6(r1)	;r2 As==10
    420a:	b1 50 fc ff 	add	#-4,	22(r1)	;#0xfffc, 0x0016
    420e:	16 00 
    4210:	b1 90 05 00 	cmp	#5,	18(r1)	; 0x0012
    4214:	12 00 
    4216:	14 24       	jz	$+42     	;abs 0x4240

00004218 <.L16>:
    4218:	91 53 12 00 	inc	18(r1)		;
    421c:	7c 40 05 00 	mov.b	#5,	r12	;
    4220:	1c 91 12 00 	cmp	18(r1),	r12	;0x00012
    4224:	b0 38       	jl	$+354    	;abs 0x4386
    4226:	14 41 10 00 	mov	16(r1),	r4	;0x00010
    422a:	91 41 08 00 	mov	8(r1),	12(r1)	; 0x000c
    422e:	0c 00 
    4230:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    4234:	3e 50 18 00 	add	#24,	r14	;#0x0018
    4238:	81 4e 04 00 	mov	r14,	4(r1)	;
    423c:	05 44       	mov	r4,	r5	;
    423e:	86 3f       	jmp	$-242    	;abs 0x414c

00004240 <.L41>:
    4240:	91 42 1c 02 	mov	&0x021c,24(r1)	;0x021c, 0x0018
    4244:	18 00 
    4246:	91 42 1e 02 	mov	&0x021e,26(r1)	;0x021e, 0x001a
    424a:	1a 00 
    424c:	b1 40 20 02 	mov	#544,	4(r1)	;#0x0220
    4250:	04 00 
    4252:	04 41       	mov	r1,	r4	;
    4254:	34 50 1c 00 	add	#28,	r4	;#0x001c
    4258:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01

0000425c <.L19>:
    425c:	1e 41 04 00 	mov	4(r1),	r14	;
    4260:	a1 52 04 00 	add	#4,	4(r1)	;r2 As==10
    4264:	36 4e       	mov	@r14+,	r6	;
    4266:	37 4e       	mov	@r14+,	r7	;
    4268:	4c 43       	clr.b	r12		;
    426a:	2c 91       	cmp	@r1,	r12	;
    426c:	0f 34       	jge	$+32     	;abs 0x428c
    426e:	0a 41       	mov	r1,	r10	;
    4270:	3a 50 18 00 	add	#24,	r10	;#0x0018
    4274:	15 41 14 00 	mov	20(r1),	r5	;0x00014

00004278 <.L18>:
    4278:	3e 4a       	mov	@r10+,	r14	;
    427a:	3f 4a       	mov	@r10+,	r15	;
    427c:	3c 45       	mov	@r5+,	r12	;
    427e:	3d 45       	mov	@r5+,	r13	;
    4280:	b0 12 74 44 	call	#17524		;#0x4474
    4284:	06 8c       	sub	r12,	r6	;
    4286:	07 7d       	subc	r13,	r7	;
    4288:	0a 94       	cmp	r4,	r10	;
    428a:	f6 23       	jnz	$-18     	;abs 0x4278

0000428c <.L17>:
    428c:	84 46 00 00 	mov	r6,	0(r4)	;
    4290:	84 47 02 00 	mov	r7,	2(r4)	;
    4294:	24 52       	add	#4,	r4	;r2 As==10
    4296:	91 53 00 00 	inc	0(r1)		;
    429a:	b1 50 18 00 	add	#24,	20(r1)	;#0x0018, 0x0014
    429e:	14 00 
    42a0:	b1 90 06 00 	cmp	#6,	0(r1)	;
    42a4:	00 00 
    42a6:	da 23       	jnz	$-74     	;abs 0x425c
    42a8:	1e 42 c0 02 	mov	&0x02c0,r14	;0x02c0
    42ac:	1f 42 c2 02 	mov	&0x02c2,r15	;0x02c2
    42b0:	1c 41 2c 00 	mov	44(r1),	r12	;0x0002c
    42b4:	1d 41 2e 00 	mov	46(r1),	r13	;0x0002e
    42b8:	b0 12 28 44 	call	#17448		;#0x4428
    42bc:	82 4c 18 02 	mov	r12,	&0x0218	;
    42c0:	82 4d 1a 02 	mov	r13,	&0x021a	;
    42c4:	0e 41       	mov	r1,	r14	;
    42c6:	3e 50 18 00 	add	#24,	r14	;#0x0018
    42ca:	81 4e 06 00 	mov	r14,	6(r1)	;
    42ce:	34 40 a8 02 	mov	#680,	r4	;#0x02a8
    42d2:	b1 40 18 02 	mov	#536,	4(r1)	;#0x0218
    42d6:	04 00 
    42d8:	b1 40 05 00 	mov	#5,	0(r1)	;
    42dc:	00 00 
    42de:	1c 3c       	jmp	$+58     	;abs 0x4318

000042e0 <.L20>:
    42e0:	1e 44 fc ff 	mov	-4(r4),	r14	;
    42e4:	1f 44 fe ff 	mov	-2(r4),	r15	;
    42e8:	0c 46       	mov	r6,	r12	;
    42ea:	0d 47       	mov	r7,	r13	;
    42ec:	b0 12 28 44 	call	#17448		;#0x4428
    42f0:	1e 41 04 00 	mov	4(r1),	r14	;
    42f4:	8e 4c fc ff 	mov	r12,	-4(r14)	; 0xfffc
    42f8:	8e 4d fe ff 	mov	r13,	-2(r14)	; 0xfffe
    42fc:	b1 53 00 00 	add	#-1,	0(r1)	;r3 As==11
    4300:	b1 50 fc ff 	add	#-4,	6(r1)	;#0xfffc
    4304:	06 00 
    4306:	34 50 e4 ff 	add	#-28,	r4	;#0xffe4
    430a:	3e 50 fc ff 	add	#-4,	r14	;#0xfffc
    430e:	81 4e 04 00 	mov	r14,	4(r1)	;
    4312:	81 93 00 00 	cmp	#0,	0(r1)	;r3 As==00
    4316:	1a 24       	jz	$+54     	;abs 0x434c

00004318 <.L22>:
    4318:	1c 41 06 00 	mov	6(r1),	r12	;
    431c:	16 4c 10 00 	mov	16(r12),r6	;0x00010
    4320:	17 4c 12 00 	mov	18(r12),r7	;0x00012
    4324:	7e 40 05 00 	mov.b	#5,	r14	;
    4328:	2e 91       	cmp	@r1,	r14	;
    432a:	da 3b       	jl	$-74     	;abs 0x42e0
    432c:	1a 41 04 00 	mov	4(r1),	r10	;
    4330:	05 44       	mov	r4,	r5	;

00004332 <.L21>:
    4332:	3e 4a       	mov	@r10+,	r14	;
    4334:	3f 4a       	mov	@r10+,	r15	;
    4336:	3c 45       	mov	@r5+,	r12	;
    4338:	3d 45       	mov	@r5+,	r13	;
    433a:	b0 12 74 44 	call	#17524		;#0x4474
    433e:	06 8c       	sub	r12,	r6	;
    4340:	07 7d       	subc	r13,	r7	;
    4342:	3c 40 1c 02 	mov	#540,	r12	;#0x021c
    4346:	0c 9a       	cmp	r10,	r12	;
    4348:	f4 23       	jnz	$-22     	;abs 0x4332
    434a:	ca 3f       	jmp	$-106    	;abs 0x42e0

0000434c <.L42>:
    434c:	82 43 00 02 	mov	#0,	&0x0200	;r3 As==00
    4350:	82 43 02 02 	mov	#0,	&0x0202	;r3 As==00
    4354:	1c 42 00 02 	mov	&0x0200,r12	;0x0200
    4358:	1d 42 02 02 	mov	&0x0202,r13	;0x0202
    435c:	b0 12 3e 40 	call	#16446		;#0x403e
    4360:	3a 40 04 02 	mov	#516,	r10	;#0x0204
    4364:	37 40 1c 02 	mov	#540,	r7	;#0x021c

00004368 <.L23>:
    4368:	3c 4a       	mov	@r10+,	r12	;
    436a:	3d 4a       	mov	@r10+,	r13	;
    436c:	b0 12 3e 40 	call	#16446		;#0x403e
    4370:	07 9a       	cmp	r10,	r7	;
    4372:	fa 23       	jnz	$-10     	;abs 0x4368
    4374:	4c 43       	clr.b	r12		;
    4376:	31 50 30 00 	add	#48,	r1	;#0x0030
    437a:	34 41       	pop	r4		;
    437c:	35 41       	pop	r5		;
    437e:	36 41       	pop	r6		;
    4380:	37 41       	pop	r7		;
    4382:	3a 41       	pop	r10		;
    4384:	30 41       	ret			

00004386 <.L8>:
    4386:	91 53 08 00 	inc	8(r1)		;
    438a:	b1 50 1c 00 	add	#28,	16(r1)	;#0x001c, 0x0010
    438e:	10 00 
    4390:	b1 50 18 00 	add	#24,	10(r1)	;#0x0018, 0x000a
    4394:	0a 00 
    4396:	a1 52 06 00 	add	#4,	6(r1)	;r2 As==10
    439a:	b1 50 fc ff 	add	#-4,	22(r1)	;#0xfffc, 0x0016
    439e:	16 00 
    43a0:	3b 3f       	jmp	$-392    	;abs 0x4218

000043a2 <udivmodsi4>:
    43a2:	0a 12       	push	r10		;

000043a4 <.LCFI0>:
    43a4:	09 12       	push	r9		;

000043a6 <.LCFI1>:
    43a6:	08 12       	push	r8		;

000043a8 <.LCFI2>:
    43a8:	07 12       	push	r7		;

000043aa <.LCFI3>:
    43aa:	06 12       	push	r6		;

000043ac <.LCFI4>:
    43ac:	0a 4c       	mov	r12,	r10	;
    43ae:	0b 4d       	mov	r13,	r11	;

000043b0 <.LVL1>:
    43b0:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

000043b4 <.LVL2>:
    43b4:	58 43       	mov.b	#1,	r8	;r3 As==01
    43b6:	49 43       	clr.b	r9		;

000043b8 <.L2>:
    43b8:	0f 9b       	cmp	r11,	r15	;
    43ba:	04 28       	jnc	$+10     	;abs 0x43c4
    43bc:	0b 9f       	cmp	r15,	r11	;
    43be:	07 20       	jnz	$+16     	;abs 0x43ce
    43c0:	0e 9a       	cmp	r10,	r14	;
    43c2:	05 2c       	jc	$+12     	;abs 0x43ce

000043c4 <.L15>:
    43c4:	3c 53       	add	#-1,	r12	;r3 As==11

000043c6 <.Loc.38.1>:
    43c6:	0c 93       	cmp	#0,	r12	;r3 As==00
    43c8:	2c 24       	jz	$+90     	;abs 0x4422

000043ca <.Loc.38.1>:
    43ca:	0f 93       	cmp	#0,	r15	;r3 As==00
    43cc:	0c 34       	jge	$+26     	;abs 0x43e6

000043ce <.L13>:
    43ce:	4c 43       	clr.b	r12		;
    43d0:	4d 43       	clr.b	r13		;

000043d2 <.L8>:
    43d2:	07 48       	mov	r8,	r7	;
    43d4:	07 d9       	bis	r9,	r7	;
    43d6:	07 93       	cmp	#0,	r7	;r3 As==00
    43d8:	13 20       	jnz	$+40     	;abs 0x4400

000043da <.L5>:
    43da:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    43de:	02 24       	jz	$+6      	;abs 0x43e4
    43e0:	0c 4a       	mov	r10,	r12	;
    43e2:	0d 4b       	mov	r11,	r13	;

000043e4 <.L1>:
    43e4:	21 3e       	jmp	$-956    	;abs 0x4028

000043e6 <.L6>:
    43e6:	06 4e       	mov	r14,	r6	;
    43e8:	07 4f       	mov	r15,	r7	;
    43ea:	06 5e       	add	r14,	r6	;
    43ec:	07 6f       	addc	r15,	r7	;
    43ee:	0e 46       	mov	r6,	r14	;

000043f0 <.LVL7>:
    43f0:	0f 47       	mov	r7,	r15	;

000043f2 <.LVL8>:
    43f2:	06 48       	mov	r8,	r6	;
    43f4:	07 49       	mov	r9,	r7	;
    43f6:	06 58       	add	r8,	r6	;
    43f8:	07 69       	addc	r9,	r7	;
    43fa:	08 46       	mov	r6,	r8	;

000043fc <.LVL9>:
    43fc:	09 47       	mov	r7,	r9	;

000043fe <.LVL10>:
    43fe:	dc 3f       	jmp	$-70     	;abs 0x43b8

00004400 <.L11>:
    4400:	0b 9f       	cmp	r15,	r11	;
    4402:	08 28       	jnc	$+18     	;abs 0x4414
    4404:	0f 9b       	cmp	r11,	r15	;
    4406:	02 20       	jnz	$+6      	;abs 0x440c
    4408:	0a 9e       	cmp	r14,	r10	;
    440a:	04 28       	jnc	$+10     	;abs 0x4414

0000440c <.L16>:
    440c:	0a 8e       	sub	r14,	r10	;
    440e:	0b 7f       	subc	r15,	r11	;

00004410 <.Loc.48.1>:
    4410:	0c d8       	bis	r8,	r12	;

00004412 <.LVL13>:
    4412:	0d d9       	bis	r9,	r13	;

00004414 <.L9>:
    4414:	12 c3       	clrc			
    4416:	09 10       	rrc	r9		;
    4418:	08 10       	rrc	r8		;

0000441a <.Loc.51.1>:
    441a:	12 c3       	clrc			
    441c:	0f 10       	rrc	r15		;
    441e:	0e 10       	rrc	r14		;
    4420:	d8 3f       	jmp	$-78     	;abs 0x43d2

00004422 <.L14>:
    4422:	4c 43       	clr.b	r12		;
    4424:	4d 43       	clr.b	r13		;
    4426:	d9 3f       	jmp	$-76     	;abs 0x43da

00004428 <__mspabi_divli>:
    4428:	0a 12       	push	r10		;

0000442a <.LCFI6>:
    442a:	09 12       	push	r9		;

0000442c <.LCFI7>:
    442c:	08 12       	push	r8		;

0000442e <.LCFI8>:
    442e:	21 83       	decd	r1		;

00004430 <L0^A>:
    4430:	4a 43       	clr.b	r10		;

00004432 <.Loc.64.1>:
    4432:	0d 93       	cmp	#0,	r13	;r3 As==00
    4434:	07 34       	jge	$+16     	;abs 0x4444

00004436 <.Loc.66.1>:
    4436:	48 43       	clr.b	r8		;
    4438:	49 43       	clr.b	r9		;
    443a:	08 8c       	sub	r12,	r8	;
    443c:	09 7d       	subc	r13,	r9	;
    443e:	0c 48       	mov	r8,	r12	;

00004440 <.LVL20>:
    4440:	0d 49       	mov	r9,	r13	;

00004442 <.LVL21>:
    4442:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004444 <.L21>:
    4444:	0f 93       	cmp	#0,	r15	;r3 As==00
    4446:	07 34       	jge	$+16     	;abs 0x4456

00004448 <.Loc.72.1>:
    4448:	48 43       	clr.b	r8		;
    444a:	49 43       	clr.b	r9		;
    444c:	08 8e       	sub	r14,	r8	;
    444e:	09 7f       	subc	r15,	r9	;
    4450:	0e 48       	mov	r8,	r14	;

00004452 <.LVL23>:
    4452:	0f 49       	mov	r9,	r15	;

00004454 <.LVL24>:
    4454:	1a e3       	xor	#1,	r10	;r3 As==01

00004456 <.L23>:
    4456:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    445a:	b0 12 a2 43 	call	#17314		;#0x43a2

0000445e <.LVL26>:
    445e:	0a 93       	cmp	#0,	r10	;r3 As==00
    4460:	06 24       	jz	$+14     	;abs 0x446e

00004462 <.LVL27>:
    4462:	49 43       	clr.b	r9		;
    4464:	4a 43       	clr.b	r10		;
    4466:	09 8c       	sub	r12,	r9	;
    4468:	0a 7d       	subc	r13,	r10	;
    446a:	0c 49       	mov	r9,	r12	;

0000446c <.LVL28>:
    446c:	0d 4a       	mov	r10,	r13	;

0000446e <.L20>:
    446e:	21 53       	incd	r1		;

00004470 <.LCFI10>:
    4470:	30 40 2c 40 	br	#0x402c		;

00004474 <__mspabi_mpyl>:
    4474:	0a 12       	push	r10		;

00004476 <.LCFI10>:
    4476:	09 12       	push	r9		;

00004478 <.LCFI11>:
    4478:	08 12       	push	r8		;

0000447a <.LCFI12>:
    447a:	07 12       	push	r7		;

0000447c <.LCFI13>:
    447c:	06 12       	push	r6		;

0000447e <.LCFI14>:
    447e:	0a 4c       	mov	r12,	r10	;
    4480:	0b 4d       	mov	r13,	r11	;

00004482 <.LVL27>:
    4482:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004486 <.Loc.30.2>:
    4486:	4c 43       	clr.b	r12		;

00004488 <.LVL28>:
    4488:	4d 43       	clr.b	r13		;

0000448a <.L6>:
    448a:	09 4e       	mov	r14,	r9	;
    448c:	09 df       	bis	r15,	r9	;
    448e:	09 93       	cmp	#0,	r9	;r3 As==00
    4490:	05 24       	jz	$+12     	;abs 0x449c
    4492:	49 48       	mov.b	r8,	r9	;
    4494:	79 53       	add.b	#-1,	r9	;r3 As==11
    4496:	48 49       	mov.b	r9,	r8	;

00004498 <.LVL30>:
    4498:	49 93       	cmp.b	#0,	r9	;r3 As==00
    449a:	02 20       	jnz	$+6      	;abs 0x44a0

0000449c <.L5>:
    449c:	30 40 28 40 	br	#0x4028		;

000044a0 <.L10>:
    44a0:	09 4e       	mov	r14,	r9	;
    44a2:	59 f3       	and.b	#1,	r9	;r3 As==01

000044a4 <.Loc.36.2>:
    44a4:	09 93       	cmp	#0,	r9	;r3 As==00
    44a6:	02 24       	jz	$+6      	;abs 0x44ac

000044a8 <.Loc.37.2>:
    44a8:	0c 5a       	add	r10,	r12	;

000044aa <.LVL31>:
    44aa:	0d 6b       	addc	r11,	r13	;

000044ac <.L7>:
    44ac:	06 4a       	mov	r10,	r6	;
    44ae:	07 4b       	mov	r11,	r7	;
    44b0:	06 5a       	add	r10,	r6	;
    44b2:	07 6b       	addc	r11,	r7	;
    44b4:	0a 46       	mov	r6,	r10	;

000044b6 <.LVL33>:
    44b6:	0b 47       	mov	r7,	r11	;

000044b8 <.LVL34>:
    44b8:	12 c3       	clrc			
    44ba:	0f 10       	rrc	r15		;
    44bc:	0e 10       	rrc	r14		;

000044be <.LVL35>:
    44be:	e5 3f       	jmp	$-52     	;abs 0x448a
