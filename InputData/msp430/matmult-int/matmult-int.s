
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/matmult-int/matmult-int.elf:     file format elf32-msp430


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
    4048:	b0 12 64 40 	call	#16484		;#0x4064
    404c:	4c 43       	clr.b	r12		;
    404e:	30 41       	ret			

00004050 <memcpy>:
    4050:	0e 93       	cmp	#0,	r14	;r3 As==00
    4052:	07 24       	jz	$+16     	;abs 0x4062
    4054:	0f 4c       	mov	r12,	r15	;
    4056:	0e 5d       	add	r13,	r14	;

00004058 <.L3>:
    4058:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;
    405c:	1f 53       	inc	r15		;
    405e:	0d 9e       	cmp	r14,	r13	;
    4060:	fb 23       	jnz	$-8      	;abs 0x4058

00004062 <.L2>:
    4062:	30 41       	ret			

00004064 <benchmark_main>:
    4064:	0a 12       	push	r10		;
    4066:	07 12       	push	r7		;
    4068:	06 12       	push	r6		;
    406a:	05 12       	push	r5		;
    406c:	04 12       	push	r4		;
    406e:	31 80 10 00 	sub	#16,	r1	;#0x0010
    4072:	b0 12 34 40 	call	#16436		;#0x4034
    4076:	47 43       	clr.b	r7		;
    4078:	4a 4c       	mov.b	r12,	r10	;
    407a:	36 40 a4 03 	mov	#932,	r6	;#0x03a4
    407e:	81 44 06 00 	mov	r4,	6(r1)	;
    4082:	81 45 08 00 	mov	r5,	8(r1)	;
    4086:	05 46       	mov	r6,	r5	;

00004088 <.L2>:
    4088:	06 45       	mov	r5,	r6	;
    408a:	36 50 ec ff 	add	#-20,	r6	;#0xffec
    408e:	81 45 00 00 	mov	r5,	0(r1)	;

00004092 <.L3>:
    4092:	0c 4a       	mov	r10,	r12	;
    4094:	0d 47       	mov	r7,	r13	;
    4096:	b0 12 5a 43 	call	#17242		;#0x435a
    409a:	04 4c       	mov	r12,	r4	;
    409c:	04 5a       	add	r10,	r4	;
    409e:	05 4d       	mov	r13,	r5	;
    40a0:	05 67       	addc	r7,	r5	;
    40a2:	0e 44       	mov	r4,	r14	;
    40a4:	0f 45       	mov	r5,	r15	;
    40a6:	0e 5e       	rla	r14		;
    40a8:	0f 6f       	rlc	r15		;
    40aa:	0e 5e       	rla	r14		;
    40ac:	0f 6f       	rlc	r15		;
    40ae:	0c 4e       	mov	r14,	r12	;
    40b0:	0c 5a       	add	r10,	r12	;
    40b2:	0d 4f       	mov	r15,	r13	;
    40b4:	0d 67       	addc	r7,	r13	;
    40b6:	3e 40 9f 1f 	mov	#8095,	r14	;#0x1f9f
    40ba:	4f 43       	clr.b	r15		;
    40bc:	3c 50 51 00 	add	#81,	r12	;#0x0051
    40c0:	0d 63       	adc	r13		;
    40c2:	b0 12 d2 42 	call	#17106		;#0x42d2
    40c6:	0a 4c       	mov	r12,	r10	;
    40c8:	07 4d       	mov	r13,	r7	;
    40ca:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40ce:	0d 7d       	subc	r13,	r13	;
    40d0:	3d e3       	inv	r13		;
    40d2:	86 4c 00 00 	mov	r12,	0(r6)	;
    40d6:	86 4d 02 00 	mov	r13,	2(r6)	;
    40da:	26 52       	add	#4,	r6	;r2 As==10
    40dc:	26 91       	cmp	@r1,	r6	;
    40de:	d9 23       	jnz	$-76     	;abs 0x4092
    40e0:	81 44 02 00 	mov	r4,	2(r1)	;
    40e4:	81 45 04 00 	mov	r5,	4(r1)	;
    40e8:	25 41       	mov	@r1,	r5	;
    40ea:	35 50 14 00 	add	#20,	r5	;#0x0014
    40ee:	35 90 08 04 	cmp	#1032,	r5	;#0x0408
    40f2:	ca 23       	jnz	$-106    	;abs 0x4088
    40f4:	b1 40 dc 02 	mov	#732,	0(r1)	;#0x02dc
    40f8:	00 00 

000040fa <.L4>:
    40fa:	26 41       	mov	@r1,	r6	;
    40fc:	36 50 ec ff 	add	#-20,	r6	;#0xffec

00004100 <.L5>:
    4100:	0c 4a       	mov	r10,	r12	;
    4102:	0d 47       	mov	r7,	r13	;
    4104:	b0 12 5a 43 	call	#17242		;#0x435a
    4108:	04 4c       	mov	r12,	r4	;
    410a:	04 5a       	add	r10,	r4	;
    410c:	05 4d       	mov	r13,	r5	;
    410e:	05 67       	addc	r7,	r5	;
    4110:	0e 44       	mov	r4,	r14	;
    4112:	0f 45       	mov	r5,	r15	;
    4114:	0e 5e       	rla	r14		;
    4116:	0f 6f       	rlc	r15		;
    4118:	0e 5e       	rla	r14		;
    411a:	0f 6f       	rlc	r15		;
    411c:	0c 4e       	mov	r14,	r12	;
    411e:	0c 5a       	add	r10,	r12	;
    4120:	0d 4f       	mov	r15,	r13	;
    4122:	0d 67       	addc	r7,	r13	;
    4124:	3e 40 9f 1f 	mov	#8095,	r14	;#0x1f9f
    4128:	4f 43       	clr.b	r15		;
    412a:	3c 50 51 00 	add	#81,	r12	;#0x0051
    412e:	0d 63       	adc	r13		;
    4130:	b0 12 d2 42 	call	#17106		;#0x42d2
    4134:	0a 4c       	mov	r12,	r10	;
    4136:	07 4d       	mov	r13,	r7	;
    4138:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    413c:	0d 7d       	subc	r13,	r13	;
    413e:	3d e3       	inv	r13		;
    4140:	86 4c 00 00 	mov	r12,	0(r6)	;
    4144:	86 4d 02 00 	mov	r13,	2(r6)	;
    4148:	26 52       	add	#4,	r6	;r2 As==10
    414a:	26 91       	cmp	@r1,	r6	;
    414c:	d9 23       	jnz	$-76     	;abs 0x4100
    414e:	b1 50 14 00 	add	#20,	0(r1)	;#0x0014
    4152:	00 00 
    4154:	b1 90 40 03 	cmp	#832,	0(r1)	;#0x0340
    4158:	00 00 
    415a:	cf 23       	jnz	$-96     	;abs 0x40fa
    415c:	82 4a f4 03 	mov	r10,	&0x03f4	;
    4160:	82 47 f6 03 	mov	r7,	&0x03f6	;
    4164:	3a 40 50 40 	mov	#16464,	r10	;#0x4050
    4168:	7e 40 64 00 	mov.b	#100,	r14	;#0x0064
    416c:	3d 40 90 03 	mov	#912,	r13	;#0x0390
    4170:	3c 40 2c 03 	mov	#812,	r12	;#0x032c
    4174:	8a 12       	call	r10		;
    4176:	7e 40 64 00 	mov.b	#100,	r14	;#0x0064
    417a:	3d 40 c8 02 	mov	#712,	r13	;#0x02c8
    417e:	3c 40 64 02 	mov	#612,	r12	;#0x0264
    4182:	8a 12       	call	r10		;
    4184:	b1 40 14 02 	mov	#532,	14(r1)	;#0x0214, 0x000e
    4188:	0e 00 
    418a:	b1 40 2c 03 	mov	#812,	12(r1)	;#0x032c, 0x000c
    418e:	0c 00 
    4190:	b1 40 40 03 	mov	#832,	0(r1)	;#0x0340
    4194:	00 00 
    4196:	b1 40 14 02 	mov	#532,	10(r1)	;#0x0214, 0x000a
    419a:	0a 00 
    419c:	35 3c       	jmp	$+108    	;abs 0x4208

0000419e <.L21>:
    419e:	1d 41 06 00 	mov	6(r1),	r13	;
    41a2:	8d 46 fc ff 	mov	r6,	-4(r13)	; 0xfffc
    41a6:	8d 47 fe ff 	mov	r7,	-2(r13)	; 0xfffe
    41aa:	a1 52 02 00 	add	#4,	2(r1)	;r2 As==10
    41ae:	14 91 0a 00 	cmp	10(r1),	r4	;0x0000a
    41b2:	1d 24       	jz	$+60     	;abs 0x41ee

000041b4 <.L9>:
    41b4:	84 43 00 00 	mov	#0,	0(r4)	;r3 As==00
    41b8:	84 43 02 00 	mov	#0,	2(r4)	;r3 As==00
    41bc:	24 52       	add	#4,	r4	;r2 As==10
    41be:	81 44 06 00 	mov	r4,	6(r1)	;
    41c2:	16 44 fc ff 	mov	-4(r4),	r6	;
    41c6:	17 44 fe ff 	mov	-2(r4),	r7	;
    41ca:	15 41 02 00 	mov	2(r1),	r5	;
    41ce:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c

000041d2 <.L8>:
    41d2:	2e 45       	mov	@r5,	r14	;
    41d4:	1f 45 02 00 	mov	2(r5),	r15	;
    41d8:	3c 4a       	mov	@r10+,	r12	;
    41da:	3d 4a       	mov	@r10+,	r13	;
    41dc:	b0 12 7c 43 	call	#17276		;#0x437c
    41e0:	06 5c       	add	r12,	r6	;
    41e2:	07 6d       	addc	r13,	r7	;
    41e4:	35 50 14 00 	add	#20,	r5	;#0x0014
    41e8:	2a 91       	cmp	@r1,	r10	;
    41ea:	f3 23       	jnz	$-24     	;abs 0x41d2
    41ec:	d8 3f       	jmp	$-78     	;abs 0x419e

000041ee <.L20>:
    41ee:	b1 50 14 00 	add	#20,	10(r1)	;#0x0014, 0x000a
    41f2:	0a 00 
    41f4:	b1 50 14 00 	add	#20,	12(r1)	;#0x0014, 0x000c
    41f8:	0c 00 
    41fa:	b1 50 14 00 	add	#20,	0(r1)	;#0x0014
    41fe:	00 00 
    4200:	b1 90 90 03 	cmp	#912,	12(r1)	;#0x0390, 0x000c
    4204:	0c 00 
    4206:	08 24       	jz	$+18     	;abs 0x4218

00004208 <.L7>:
    4208:	14 41 0a 00 	mov	10(r1),	r4	;0x0000a
    420c:	34 50 ec ff 	add	#-20,	r4	;#0xffec
    4210:	b1 40 64 02 	mov	#612,	2(r1)	;#0x0264
    4214:	02 00 
    4216:	ce 3f       	jmp	$-98     	;abs 0x41b4

00004218 <.L22>:
    4218:	37 40 78 02 	mov	#632,	r7	;#0x0278
    421c:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e

00004220 <.L10>:
    4220:	0a 46       	mov	r6,	r10	;
    4222:	3a 50 ec ff 	add	#-20,	r10	;#0xffec

00004226 <.L11>:
    4226:	3c 4a       	mov	@r10+,	r12	;
    4228:	3d 4a       	mov	@r10+,	r13	;
    422a:	b0 12 3e 40 	call	#16446		;#0x403e
    422e:	06 9a       	cmp	r10,	r6	;
    4230:	fa 23       	jnz	$-10     	;abs 0x4226
    4232:	36 50 14 00 	add	#20,	r6	;#0x0014
    4236:	06 97       	cmp	r7,	r6	;
    4238:	f3 23       	jnz	$-24     	;abs 0x4220
    423a:	4c 43       	clr.b	r12		;
    423c:	31 50 10 00 	add	#16,	r1	;#0x0010
    4240:	34 41       	pop	r4		;
    4242:	35 41       	pop	r5		;
    4244:	36 41       	pop	r6		;
    4246:	37 41       	pop	r7		;
    4248:	3a 41       	pop	r10		;
    424a:	30 41       	ret			

0000424c <udivmodsi4>:
    424c:	0a 12       	push	r10		;

0000424e <.LCFI0>:
    424e:	09 12       	push	r9		;

00004250 <.LCFI1>:
    4250:	08 12       	push	r8		;

00004252 <.LCFI2>:
    4252:	07 12       	push	r7		;

00004254 <.LCFI3>:
    4254:	06 12       	push	r6		;

00004256 <.LCFI4>:
    4256:	0a 4c       	mov	r12,	r10	;
    4258:	0b 4d       	mov	r13,	r11	;

0000425a <.LVL1>:
    425a:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000425e <.LVL2>:
    425e:	58 43       	mov.b	#1,	r8	;r3 As==01
    4260:	49 43       	clr.b	r9		;

00004262 <.L2>:
    4262:	0f 9b       	cmp	r11,	r15	;
    4264:	04 28       	jnc	$+10     	;abs 0x426e
    4266:	0b 9f       	cmp	r15,	r11	;
    4268:	07 20       	jnz	$+16     	;abs 0x4278
    426a:	0e 9a       	cmp	r10,	r14	;
    426c:	05 2c       	jc	$+12     	;abs 0x4278

0000426e <.L15>:
    426e:	3c 53       	add	#-1,	r12	;r3 As==11

00004270 <.Loc.38.1>:
    4270:	0c 93       	cmp	#0,	r12	;r3 As==00
    4272:	2c 24       	jz	$+90     	;abs 0x42cc

00004274 <.Loc.38.1>:
    4274:	0f 93       	cmp	#0,	r15	;r3 As==00
    4276:	0c 34       	jge	$+26     	;abs 0x4290

00004278 <.L13>:
    4278:	4c 43       	clr.b	r12		;
    427a:	4d 43       	clr.b	r13		;

0000427c <.L8>:
    427c:	07 48       	mov	r8,	r7	;
    427e:	07 d9       	bis	r9,	r7	;
    4280:	07 93       	cmp	#0,	r7	;r3 As==00
    4282:	13 20       	jnz	$+40     	;abs 0x42aa

00004284 <.L5>:
    4284:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4288:	02 24       	jz	$+6      	;abs 0x428e
    428a:	0c 4a       	mov	r10,	r12	;
    428c:	0d 4b       	mov	r11,	r13	;

0000428e <.L1>:
    428e:	cc 3e       	jmp	$-614    	;abs 0x4028

00004290 <.L6>:
    4290:	06 4e       	mov	r14,	r6	;
    4292:	07 4f       	mov	r15,	r7	;
    4294:	06 5e       	add	r14,	r6	;
    4296:	07 6f       	addc	r15,	r7	;
    4298:	0e 46       	mov	r6,	r14	;

0000429a <.LVL7>:
    429a:	0f 47       	mov	r7,	r15	;

0000429c <.LVL8>:
    429c:	06 48       	mov	r8,	r6	;
    429e:	07 49       	mov	r9,	r7	;
    42a0:	06 58       	add	r8,	r6	;
    42a2:	07 69       	addc	r9,	r7	;
    42a4:	08 46       	mov	r6,	r8	;

000042a6 <.LVL9>:
    42a6:	09 47       	mov	r7,	r9	;

000042a8 <.LVL10>:
    42a8:	dc 3f       	jmp	$-70     	;abs 0x4262

000042aa <.L11>:
    42aa:	0b 9f       	cmp	r15,	r11	;
    42ac:	08 28       	jnc	$+18     	;abs 0x42be
    42ae:	0f 9b       	cmp	r11,	r15	;
    42b0:	02 20       	jnz	$+6      	;abs 0x42b6
    42b2:	0a 9e       	cmp	r14,	r10	;
    42b4:	04 28       	jnc	$+10     	;abs 0x42be

000042b6 <.L16>:
    42b6:	0a 8e       	sub	r14,	r10	;
    42b8:	0b 7f       	subc	r15,	r11	;

000042ba <.Loc.48.1>:
    42ba:	0c d8       	bis	r8,	r12	;

000042bc <.LVL13>:
    42bc:	0d d9       	bis	r9,	r13	;

000042be <.L9>:
    42be:	12 c3       	clrc			
    42c0:	09 10       	rrc	r9		;
    42c2:	08 10       	rrc	r8		;

000042c4 <.Loc.51.1>:
    42c4:	12 c3       	clrc			
    42c6:	0f 10       	rrc	r15		;
    42c8:	0e 10       	rrc	r14		;
    42ca:	d8 3f       	jmp	$-78     	;abs 0x427c

000042cc <.L14>:
    42cc:	4c 43       	clr.b	r12		;
    42ce:	4d 43       	clr.b	r13		;
    42d0:	d9 3f       	jmp	$-76     	;abs 0x4284

000042d2 <__mspabi_remli>:
    42d2:	0a 12       	push	r10		;

000042d4 <.LCFI12>:
    42d4:	09 12       	push	r9		;

000042d6 <.LCFI13>:
    42d6:	08 12       	push	r8		;

000042d8 <.LCFI14>:
    42d8:	07 12       	push	r7		;

000042da <L0^A>:
    42da:	06 12       	push	r6		;

000042dc <.LCFI16>:
    42dc:	21 83       	decd	r1		;

000042de <.LCFI17>:
    42de:	08 4c       	mov	r12,	r8	;
    42e0:	09 4d       	mov	r13,	r9	;
    42e2:	0a 4e       	mov	r14,	r10	;
    42e4:	06 4f       	mov	r15,	r6	;

000042e6 <.LVL31>:
    42e6:	47 43       	clr.b	r7		;

000042e8 <.Loc.90.1>:
    42e8:	0d 93       	cmp	#0,	r13	;r3 As==00
    42ea:	07 34       	jge	$+16     	;abs 0x42fa

000042ec <.Loc.92.1>:
    42ec:	4c 43       	clr.b	r12		;

000042ee <.LVL32>:
    42ee:	4d 43       	clr.b	r13		;
    42f0:	0c 88       	sub	r8,	r12	;
    42f2:	0d 79       	subc	r9,	r13	;
    42f4:	08 4c       	mov	r12,	r8	;
    42f6:	09 4d       	mov	r13,	r9	;

000042f8 <.LVL33>:
    42f8:	57 43       	mov.b	#1,	r7	;r3 As==01

000042fa <.L31>:
    42fa:	0c 4a       	mov	r10,	r12	;
    42fc:	0d 46       	mov	r6,	r13	;
    42fe:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4302:	b0 12 76 43 	call	#17270		;#0x4376
    4306:	0e 4c       	mov	r12,	r14	;
    4308:	0e ea       	xor	r10,	r14	;
    430a:	0f 4d       	mov	r13,	r15	;
    430c:	0f e6       	xor	r6,	r15	;
    430e:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    4312:	0e 8c       	sub	r12,	r14	;
    4314:	0f 7d       	subc	r13,	r15	;
    4316:	0c 48       	mov	r8,	r12	;
    4318:	0d 49       	mov	r9,	r13	;
    431a:	b0 12 4c 42 	call	#16972		;#0x424c

0000431e <.LVL36>:
    431e:	07 93       	cmp	#0,	r7	;r3 As==00
    4320:	06 24       	jz	$+14     	;abs 0x432e

00004322 <.LVL37>:
    4322:	4e 43       	clr.b	r14		;
    4324:	4f 43       	clr.b	r15		;
    4326:	0e 8c       	sub	r12,	r14	;
    4328:	0f 7d       	subc	r13,	r15	;
    432a:	0c 4e       	mov	r14,	r12	;

0000432c <.LVL38>:
    432c:	0d 4f       	mov	r15,	r13	;

0000432e <.L30>:
    432e:	21 53       	incd	r1		;

00004330 <.LCFI18>:
    4330:	7b 3e       	jmp	$-776    	;abs 0x4028

00004332 <__mspabi_slll_15>:
    4332:	0c 5c       	rla	r12		;

00004334 <L0^A>:
    4334:	0d 6d       	rlc	r13		;

00004336 <__mspabi_slll_14>:
    4336:	0c 5c       	rla	r12		;
    4338:	0d 6d       	rlc	r13		;

0000433a <__mspabi_slll_13>:
    433a:	0c 5c       	rla	r12		;
    433c:	0d 6d       	rlc	r13		;

0000433e <__mspabi_slll_12>:
    433e:	0c 5c       	rla	r12		;
    4340:	0d 6d       	rlc	r13		;

00004342 <__mspabi_slll_11>:
    4342:	0c 5c       	rla	r12		;
    4344:	0d 6d       	rlc	r13		;

00004346 <__mspabi_slll_10>:
    4346:	0c 5c       	rla	r12		;
    4348:	0d 6d       	rlc	r13		;

0000434a <__mspabi_slll_9>:
    434a:	0c 5c       	rla	r12		;
    434c:	0d 6d       	rlc	r13		;

0000434e <__mspabi_slll_8>:
    434e:	0c 5c       	rla	r12		;
    4350:	0d 6d       	rlc	r13		;

00004352 <__mspabi_slll_7>:
    4352:	0c 5c       	rla	r12		;
    4354:	0d 6d       	rlc	r13		;

00004356 <__mspabi_slll_6>:
    4356:	0c 5c       	rla	r12		;
    4358:	0d 6d       	rlc	r13		;

0000435a <__mspabi_slll_5>:
    435a:	0c 5c       	rla	r12		;
    435c:	0d 6d       	rlc	r13		;

0000435e <__mspabi_slll_4>:
    435e:	0c 5c       	rla	r12		;
    4360:	0d 6d       	rlc	r13		;

00004362 <__mspabi_slll_3>:
    4362:	0c 5c       	rla	r12		;
    4364:	0d 6d       	rlc	r13		;

00004366 <__mspabi_slll_2>:
    4366:	0c 5c       	rla	r12		;
    4368:	0d 6d       	rlc	r13		;

0000436a <__mspabi_slll_1>:
    436a:	0c 5c       	rla	r12		;
    436c:	0d 6d       	rlc	r13		;
    436e:	30 41       	ret			

00004370 <.L1^B2>:
    4370:	3e 53       	add	#-1,	r14	;r3 As==11
    4372:	0d 11       	rra	r13		;
    4374:	0c 10       	rrc	r12		;

00004376 <__mspabi_sral>:
    4376:	0e 93       	cmp	#0,	r14	;r3 As==00
    4378:	fb 23       	jnz	$-8      	;abs 0x4370
    437a:	30 41       	ret			

0000437c <__mspabi_mpyl>:
    437c:	0a 12       	push	r10		;

0000437e <.LCFI10>:
    437e:	09 12       	push	r9		;

00004380 <.LCFI11>:
    4380:	08 12       	push	r8		;

00004382 <.LCFI12>:
    4382:	07 12       	push	r7		;

00004384 <.LCFI13>:
    4384:	06 12       	push	r6		;

00004386 <.LCFI14>:
    4386:	0a 4c       	mov	r12,	r10	;
    4388:	0b 4d       	mov	r13,	r11	;

0000438a <.LVL27>:
    438a:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

0000438e <.Loc.30.2>:
    438e:	4c 43       	clr.b	r12		;

00004390 <.LVL28>:
    4390:	4d 43       	clr.b	r13		;

00004392 <.L6>:
    4392:	09 4e       	mov	r14,	r9	;
    4394:	09 df       	bis	r15,	r9	;
    4396:	09 93       	cmp	#0,	r9	;r3 As==00
    4398:	05 24       	jz	$+12     	;abs 0x43a4
    439a:	49 48       	mov.b	r8,	r9	;
    439c:	79 53       	add.b	#-1,	r9	;r3 As==11
    439e:	48 49       	mov.b	r9,	r8	;

000043a0 <.LVL30>:
    43a0:	49 93       	cmp.b	#0,	r9	;r3 As==00
    43a2:	01 20       	jnz	$+4      	;abs 0x43a6

000043a4 <.L5>:
    43a4:	41 3e       	jmp	$-892    	;abs 0x4028

000043a6 <.L10>:
    43a6:	09 4e       	mov	r14,	r9	;
    43a8:	59 f3       	and.b	#1,	r9	;r3 As==01

000043aa <.Loc.36.2>:
    43aa:	09 93       	cmp	#0,	r9	;r3 As==00
    43ac:	02 24       	jz	$+6      	;abs 0x43b2

000043ae <.Loc.37.2>:
    43ae:	0c 5a       	add	r10,	r12	;

000043b0 <.LVL31>:
    43b0:	0d 6b       	addc	r11,	r13	;

000043b2 <.L7>:
    43b2:	06 4a       	mov	r10,	r6	;
    43b4:	07 4b       	mov	r11,	r7	;
    43b6:	06 5a       	add	r10,	r6	;
    43b8:	07 6b       	addc	r11,	r7	;
    43ba:	0a 46       	mov	r6,	r10	;

000043bc <.LVL33>:
    43bc:	0b 47       	mov	r7,	r11	;

000043be <.LVL34>:
    43be:	12 c3       	clrc			
    43c0:	0f 10       	rrc	r15		;
    43c2:	0e 10       	rrc	r14		;

000043c4 <.LVL35>:
    43c4:	e6 3f       	jmp	$-50     	;abs 0x4392
