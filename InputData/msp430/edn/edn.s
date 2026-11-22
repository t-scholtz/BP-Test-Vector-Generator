
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/edn/edn.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 2e 40 	call	#16430		;#0x402e
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <putchar_uart>:
    4024:	82 4c 06 00 	mov	r12,	&0x0006	;
    4028:	82 4d 08 00 	mov	r13,	&0x0008	;
    402c:	30 41       	ret			

0000402e <main>:
    402e:	b0 12 b4 48 	call	#18612		;#0x48b4
    4032:	4c 43       	clr.b	r12		;
    4034:	30 41       	ret			

00004036 <__mspabi_mpyl>:
    4036:	0a 12       	push	r10		;
    4038:	07 12       	push	r7		;
    403a:	06 12       	push	r6		;
    403c:	0a 4c       	mov	r12,	r10	;
    403e:	0b 4d       	mov	r13,	r11	;
    4040:	0c 4e       	mov	r14,	r12	;
    4042:	0c df       	bis	r15,	r12	;
    4044:	0c 93       	cmp	#0,	r12	;r3 As==00
    4046:	17 24       	jz	$+48     	;abs 0x4076
    4048:	46 43       	clr.b	r6		;
    404a:	47 43       	clr.b	r7		;
    404c:	0d 3c       	jmp	$+28     	;abs 0x4068

0000404e <.L30>:
    404e:	0c 4a       	mov	r10,	r12	;
    4050:	0d 4b       	mov	r11,	r13	;
    4052:	0c 5a       	add	r10,	r12	;
    4054:	0d 6b       	addc	r11,	r13	;
    4056:	0a 4c       	mov	r12,	r10	;
    4058:	0b 4d       	mov	r13,	r11	;
    405a:	12 c3       	clrc			
    405c:	0f 10       	rrc	r15		;
    405e:	0e 10       	rrc	r14		;
    4060:	0d 4e       	mov	r14,	r13	;
    4062:	0d df       	bis	r15,	r13	;
    4064:	0d 93       	cmp	#0,	r13	;r3 As==00
    4066:	09 24       	jz	$+20     	;abs 0x407a

00004068 <.L32>:
    4068:	0c 4e       	mov	r14,	r12	;
    406a:	5c f3       	and.b	#1,	r12	;r3 As==01
    406c:	0c 93       	cmp	#0,	r12	;r3 As==00
    406e:	ef 27       	jz	$-32     	;abs 0x404e
    4070:	06 5a       	add	r10,	r6	;
    4072:	07 6b       	addc	r11,	r7	;
    4074:	ec 3f       	jmp	$-38     	;abs 0x404e

00004076 <.L33>:
    4076:	06 4e       	mov	r14,	r6	;
    4078:	07 4f       	mov	r15,	r7	;

0000407a <.L27>:
    407a:	0c 46       	mov	r6,	r12	;
    407c:	0d 47       	mov	r7,	r13	;
    407e:	36 41       	pop	r6		;
    4080:	37 41       	pop	r7		;
    4082:	3a 41       	pop	r10		;
    4084:	30 41       	ret			

00004086 <vec_mpy1>:
    4086:	0a 12       	push	r10		;
    4088:	07 12       	push	r7		;
    408a:	06 12       	push	r6		;
    408c:	05 12       	push	r5		;
    408e:	04 12       	push	r4		;
    4090:	05 4c       	mov	r12,	r5	;
    4092:	04 4e       	mov	r14,	r4	;
    4094:	0a 4c       	mov	r12,	r10	;
    4096:	07 4d       	mov	r13,	r7	;
    4098:	35 50 20 00 	add	#32,	r5	;#0x0020

0000409c <.L2>:
    409c:	36 4a       	mov	@r10+,	r6	;
    409e:	0d 44       	mov	r4,	r13	;
    40a0:	3c 47       	mov	@r7+,	r12	;
    40a2:	b0 12 70 4a 	call	#19056		;#0x4a70
    40a6:	b0 12 fc 49 	call	#18940		;#0x49fc
    40aa:	0c 56       	add	r6,	r12	;
    40ac:	8a 4c fe ff 	mov	r12,	-2(r10)	; 0xfffe
    40b0:	0a 95       	cmp	r5,	r10	;
    40b2:	f4 23       	jnz	$-22     	;abs 0x409c
    40b4:	34 41       	pop	r4		;
    40b6:	35 41       	pop	r5		;
    40b8:	36 41       	pop	r6		;
    40ba:	37 41       	pop	r7		;
    40bc:	3a 41       	pop	r10		;
    40be:	30 41       	ret			

000040c0 <mac>:
    40c0:	0a 12       	push	r10		;
    40c2:	07 12       	push	r7		;
    40c4:	06 12       	push	r6		;
    40c6:	05 12       	push	r5		;
    40c8:	04 12       	push	r4		;
    40ca:	31 82       	sub	#8,	r1	;r2 As==11
    40cc:	04 4d       	mov	r13,	r4	;
    40ce:	81 4e 04 00 	mov	r14,	4(r1)	;
    40d2:	81 4f 06 00 	mov	r15,	6(r1)	;
    40d6:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    40da:	a1 4d 00 00 	mov	@r13,	0(r1)	;
    40de:	91 4d 02 00 	mov	2(r13),	2(r1)	;
    40e2:	02 00 
    40e4:	07 44       	mov	r4,	r7	;
    40e6:	05 4c       	mov	r12,	r5	;
    40e8:	34 50 20 00 	add	#32,	r4	;#0x0020

000040ec <.L5>:
    40ec:	3a 47       	mov	@r7+,	r10	;
    40ee:	36 40 70 4a 	mov	#19056,	r6	;#0x4a70
    40f2:	3d 45       	mov	@r5+,	r13	;
    40f4:	0c 4a       	mov	r10,	r12	;
    40f6:	86 12       	call	r6		;
    40f8:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40fc:	0d 7d       	subc	r13,	r13	;
    40fe:	3d e3       	inv	r13		;
    4100:	2e 41       	mov	@r1,	r14	;
    4102:	1f 41 02 00 	mov	2(r1),	r15	;
    4106:	0e 5c       	add	r12,	r14	;
    4108:	0f 6d       	addc	r13,	r15	;
    410a:	81 4e 00 00 	mov	r14,	0(r1)	;
    410e:	81 4f 02 00 	mov	r15,	2(r1)	;
    4112:	0d 4a       	mov	r10,	r13	;
    4114:	0c 4a       	mov	r10,	r12	;
    4116:	86 12       	call	r6		;
    4118:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    411c:	0d 7d       	subc	r13,	r13	;
    411e:	3d e3       	inv	r13		;
    4120:	1e 41 04 00 	mov	4(r1),	r14	;
    4124:	1f 41 06 00 	mov	6(r1),	r15	;
    4128:	0e 5c       	add	r12,	r14	;
    412a:	0f 6d       	addc	r13,	r15	;
    412c:	81 4e 04 00 	mov	r14,	4(r1)	;
    4130:	81 4f 06 00 	mov	r15,	6(r1)	;
    4134:	07 94       	cmp	r4,	r7	;
    4136:	da 23       	jnz	$-74     	;abs 0x40ec
    4138:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    413c:	af 41 00 00 	mov	@r1,	0(r15)	;
    4140:	9f 41 02 00 	mov	2(r1),	2(r15)	;
    4144:	02 00 
    4146:	1c 41 04 00 	mov	4(r1),	r12	;
    414a:	1d 41 06 00 	mov	6(r1),	r13	;
    414e:	31 52       	add	#8,	r1	;r2 As==11
    4150:	34 41       	pop	r4		;
    4152:	35 41       	pop	r5		;
    4154:	36 41       	pop	r6		;
    4156:	37 41       	pop	r7		;
    4158:	3a 41       	pop	r10		;
    415a:	30 41       	ret			

0000415c <fir>:
    415c:	0a 12       	push	r10		;
    415e:	07 12       	push	r7		;
    4160:	06 12       	push	r6		;
    4162:	05 12       	push	r5		;
    4164:	04 12       	push	r4		;
    4166:	31 82       	sub	#8,	r1	;r2 As==11
    4168:	81 4d 04 00 	mov	r13,	4(r1)	;
    416c:	81 4e 02 00 	mov	r14,	2(r1)	;
    4170:	81 4c 00 00 	mov	r12,	0(r1)	;
    4174:	3c 50 10 00 	add	#16,	r12	;#0x0010
    4178:	81 4c 06 00 	mov	r12,	6(r1)	;
    417c:	04 4d       	mov	r13,	r4	;
    417e:	34 50 10 00 	add	#16,	r4	;#0x0010

00004182 <.L8>:
    4182:	1a 41 04 00 	mov	4(r1),	r10	;
    4186:	25 41       	mov	@r1,	r5	;
    4188:	46 43       	clr.b	r6		;
    418a:	47 43       	clr.b	r7		;

0000418c <.L9>:
    418c:	3d 4a       	mov	@r10+,	r13	;
    418e:	3c 45       	mov	@r5+,	r12	;
    4190:	b0 12 70 4a 	call	#19056		;#0x4a70
    4194:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4198:	0d 7d       	subc	r13,	r13	;
    419a:	3d e3       	inv	r13		;
    419c:	06 5c       	add	r12,	r6	;
    419e:	07 6d       	addc	r13,	r7	;
    41a0:	0a 94       	cmp	r4,	r10	;
    41a2:	f4 23       	jnz	$-22     	;abs 0x418c
    41a4:	0c 46       	mov	r6,	r12	;
    41a6:	0d 47       	mov	r7,	r13	;
    41a8:	b0 12 26 4a 	call	#18982		;#0x4a26
    41ac:	1e 41 02 00 	mov	2(r1),	r14	;
    41b0:	8e 4c 00 00 	mov	r12,	0(r14)	;
    41b4:	8e 4d 02 00 	mov	r13,	2(r14)	;
    41b8:	2e 52       	add	#4,	r14	;r2 As==10
    41ba:	81 4e 02 00 	mov	r14,	2(r1)	;
    41be:	a1 53 00 00 	incd	0(r1)		;
    41c2:	91 91 06 00 	cmp	6(r1),	0(r1)	;
    41c6:	00 00 
    41c8:	dc 23       	jnz	$-70     	;abs 0x4182
    41ca:	31 52       	add	#8,	r1	;r2 As==11
    41cc:	34 41       	pop	r4		;
    41ce:	35 41       	pop	r5		;
    41d0:	36 41       	pop	r6		;
    41d2:	37 41       	pop	r7		;
    41d4:	3a 41       	pop	r10		;
    41d6:	30 41       	ret			

000041d8 <fir_no_red_ld>:
    41d8:	0a 12       	push	r10		;
    41da:	07 12       	push	r7		;
    41dc:	06 12       	push	r6		;
    41de:	05 12       	push	r5		;
    41e0:	04 12       	push	r4		;
    41e2:	31 80 10 00 	sub	#16,	r1	;#0x0010
    41e6:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    41ea:	81 4c 06 00 	mov	r12,	6(r1)	;
    41ee:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    41f2:	3c 50 20 00 	add	#32,	r12	;#0x0020
    41f6:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    41fa:	0c 4d       	mov	r13,	r12	;
    41fc:	3c 50 12 00 	add	#18,	r12	;#0x0012
    4200:	81 4c 08 00 	mov	r12,	8(r1)	;
    4204:	20 3c       	jmp	$+66     	;abs 0x4246

00004206 <.L18>:
    4206:	14 41 02 00 	mov	2(r1),	r4	;
    420a:	05 4e       	mov	r14,	r5	;
    420c:	0c 46       	mov	r6,	r12	;
    420e:	0d 44       	mov	r4,	r13	;
    4210:	b0 12 26 4a 	call	#18982		;#0x4a26
    4214:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    4218:	8e 4c 00 00 	mov	r12,	0(r14)	;
    421c:	8e 4d 02 00 	mov	r13,	2(r14)	;
    4220:	0c 47       	mov	r7,	r12	;
    4222:	0d 45       	mov	r5,	r13	;
    4224:	b0 12 26 4a 	call	#18982		;#0x4a26
    4228:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    422c:	8e 4c 04 00 	mov	r12,	4(r14)	;
    4230:	8e 4d 06 00 	mov	r13,	6(r14)	;
    4234:	a1 52 06 00 	add	#4,	6(r1)	;r2 As==10
    4238:	3e 52       	add	#8,	r14	;r2 As==11
    423a:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    423e:	91 91 0e 00 	cmp	14(r1),	6(r1)	;0x0000e
    4242:	06 00 
    4244:	53 24       	jz	$+168    	;abs 0x42ec

00004246 <.L14>:
    4246:	1e 41 06 00 	mov	6(r1),	r14	;
    424a:	a1 4e 04 00 	mov	@r14,	4(r1)	;
    424e:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    4252:	2a 53       	incd	r10		;
    4254:	47 43       	clr.b	r7		;
    4256:	45 43       	clr.b	r5		;
    4258:	46 43       	clr.b	r6		;
    425a:	44 43       	clr.b	r4		;
    425c:	81 44 02 00 	mov	r4,	2(r1)	;
    4260:	04 4e       	mov	r14,	r4	;
    4262:	81 45 00 00 	mov	r5,	0(r1)	;

00004266 <.L13>:
    4266:	35 40 70 4a 	mov	#19056,	r5	;#0x4a70
    426a:	1d 41 04 00 	mov	4(r1),	r13	;
    426e:	1c 4a fe ff 	mov	-2(r10),r12	;
    4272:	85 12       	call	r5		;
    4274:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4278:	0d 7d       	subc	r13,	r13	;
    427a:	3d e3       	inv	r13		;
    427c:	06 5c       	add	r12,	r6	;
    427e:	1e 41 02 00 	mov	2(r1),	r14	;
    4282:	0e 6d       	addc	r13,	r14	;
    4284:	81 4e 02 00 	mov	r14,	2(r1)	;
    4288:	1d 4a fe ff 	mov	-2(r10),r13	;
    428c:	1c 44 02 00 	mov	2(r4),	r12	;
    4290:	85 12       	call	r5		;
    4292:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4296:	0d 7d       	subc	r13,	r13	;
    4298:	3d e3       	inv	r13		;
    429a:	07 5c       	add	r12,	r7	;
    429c:	2e 41       	mov	@r1,	r14	;
    429e:	0e 6d       	addc	r13,	r14	;
    42a0:	81 4e 00 00 	mov	r14,	0(r1)	;
    42a4:	91 44 04 00 	mov	4(r4),	4(r1)	;
    42a8:	04 00 
    42aa:	2d 4a       	mov	@r10,	r13	;
    42ac:	1c 44 02 00 	mov	2(r4),	r12	;
    42b0:	85 12       	call	r5		;
    42b2:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    42b6:	0d 7d       	subc	r13,	r13	;
    42b8:	3d e3       	inv	r13		;
    42ba:	06 5c       	add	r12,	r6	;
    42bc:	1e 41 02 00 	mov	2(r1),	r14	;
    42c0:	0e 6d       	addc	r13,	r14	;
    42c2:	81 4e 02 00 	mov	r14,	2(r1)	;
    42c6:	2d 4a       	mov	@r10,	r13	;
    42c8:	1c 44 04 00 	mov	4(r4),	r12	;
    42cc:	85 12       	call	r5		;
    42ce:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    42d2:	0d 7d       	subc	r13,	r13	;
    42d4:	3d e3       	inv	r13		;
    42d6:	07 5c       	add	r12,	r7	;
    42d8:	2e 41       	mov	@r1,	r14	;
    42da:	0e 6d       	addc	r13,	r14	;
    42dc:	81 4e 00 00 	mov	r14,	0(r1)	;
    42e0:	24 52       	add	#4,	r4	;r2 As==10
    42e2:	2a 52       	add	#4,	r10	;r2 As==10
    42e4:	1a 91 08 00 	cmp	8(r1),	r10	;
    42e8:	be 23       	jnz	$-130    	;abs 0x4266
    42ea:	8d 3f       	jmp	$-228    	;abs 0x4206

000042ec <.L17>:
    42ec:	31 50 10 00 	add	#16,	r1	;#0x0010
    42f0:	34 41       	pop	r4		;
    42f2:	35 41       	pop	r5		;
    42f4:	36 41       	pop	r6		;
    42f6:	37 41       	pop	r7		;
    42f8:	3a 41       	pop	r10		;
    42fa:	30 41       	ret			

000042fc <latsynth>:
    42fc:	0a 12       	push	r10		;
    42fe:	07 12       	push	r7		;
    4300:	06 12       	push	r6		;
    4302:	05 12       	push	r5		;
    4304:	04 12       	push	r4		;
    4306:	31 80 06 00 	sub	#6,	r1	;
    430a:	81 4c 04 00 	mov	r12,	4(r1)	;
    430e:	06 4d       	mov	r13,	r6	;
    4310:	0a 4e       	mov	r14,	r10	;
    4312:	07 4f       	mov	r15,	r7	;
    4314:	05 4e       	mov	r14,	r5	;
    4316:	0c 4e       	mov	r14,	r12	;
    4318:	3c 50 ff 7f 	add	#32767,	r12	;#0x7fff
    431c:	0c 5c       	rla	r12		;
    431e:	1e 41 04 00 	mov	4(r1),	r14	;
    4322:	0e 5c       	add	r12,	r14	;
    4324:	0c 5d       	add	r13,	r12	;
    4326:	2d 4c       	mov	@r12,	r13	;
    4328:	2c 4e       	mov	@r14,	r12	;
    432a:	b0 12 70 4a 	call	#19056		;#0x4a70
    432e:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4332:	0d 7d       	subc	r13,	r13	;
    4334:	3d e3       	inv	r13		;
    4336:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    433a:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    433e:	0e 8c       	sub	r12,	r14	;
    4340:	0f 7d       	subc	r13,	r15	;
    4342:	81 4e 00 00 	mov	r14,	0(r1)	;
    4346:	81 4f 02 00 	mov	r15,	2(r1)	;
    434a:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    434e:	37 63       	addc	#-1,	r7	;r3 As==11
    4350:	07 93       	cmp	#0,	r7	;r3 As==00
    4352:	32 38       	jl	$+102    	;abs 0x43b8
    4354:	04 4a       	mov	r10,	r4	;
    4356:	04 54       	rla	r4		;
    4358:	1a 41 04 00 	mov	4(r1),	r10	;
    435c:	0a 54       	add	r4,	r10	;
    435e:	06 54       	add	r4,	r6	;
    4360:	1c 41 04 00 	mov	4(r1),	r12	;
    4364:	2c 53       	incd	r12		;
    4366:	04 5c       	add	r12,	r4	;
    4368:	05 55       	rla	r5		;
    436a:	04 85       	sub	r5,	r4	;

0000436c <.L22>:
    436c:	25 4a       	mov	@r10,	r5	;
    436e:	27 46       	mov	@r6,	r7	;
    4370:	0d 47       	mov	r7,	r13	;
    4372:	0c 45       	mov	r5,	r12	;
    4374:	b0 12 70 4a 	call	#19056		;#0x4a70
    4378:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    437c:	0d 7d       	subc	r13,	r13	;
    437e:	3d e3       	inv	r13		;
    4380:	81 8c 00 00 	sub	r12,	0(r1)	;
    4384:	81 7d 02 00 	subc	r13,	2(r1)	;
    4388:	1c 41 02 00 	mov	2(r1),	r12	;
    438c:	b0 12 fc 49 	call	#18940		;#0x49fc
    4390:	0d 4c       	mov	r12,	r13	;
    4392:	1c 41 02 00 	mov	2(r1),	r12	;
    4396:	0e 47       	mov	r7,	r14	;
    4398:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    439c:	0f 7f       	subc	r15,	r15	;
    439e:	3f e3       	inv	r15		;
    43a0:	b0 12 36 40 	call	#16438		;#0x4036
    43a4:	07 4d       	mov	r13,	r7	;
    43a6:	05 57       	add	r7,	r5	;
    43a8:	8a 45 02 00 	mov	r5,	2(r10)	;
    43ac:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    43b0:	36 50 fe ff 	add	#-2,	r6	;#0xfffe
    43b4:	0a 94       	cmp	r4,	r10	;
    43b6:	da 23       	jnz	$-74     	;abs 0x436c

000043b8 <.L20>:
    43b8:	1c 41 02 00 	mov	2(r1),	r12	;
    43bc:	1f 41 04 00 	mov	4(r1),	r15	;
    43c0:	8f 4c 00 00 	mov	r12,	0(r15)	;
    43c4:	2c 41       	mov	@r1,	r12	;
    43c6:	1d 41 02 00 	mov	2(r1),	r13	;
    43ca:	31 50 06 00 	add	#6,	r1	;
    43ce:	34 41       	pop	r4		;
    43d0:	35 41       	pop	r5		;
    43d2:	36 41       	pop	r6		;
    43d4:	37 41       	pop	r7		;
    43d6:	3a 41       	pop	r10		;
    43d8:	30 41       	ret			

000043da <iir1>:
    43da:	0a 12       	push	r10		;
    43dc:	07 12       	push	r7		;
    43de:	06 12       	push	r6		;
    43e0:	05 12       	push	r5		;
    43e2:	04 12       	push	r4		;
    43e4:	31 80 14 00 	sub	#20,	r1	;#0x0014
    43e8:	05 4c       	mov	r12,	r5	;
    43ea:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
    43ee:	04 4f       	mov	r15,	r4	;
    43f0:	2d 4d       	mov	@r13,	r13	;
    43f2:	06 4d       	mov	r13,	r6	;
    43f4:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    43f8:	07 77       	subc	r7,	r7	;
    43fa:	37 e3       	inv	r7		;
    43fc:	0a 4c       	mov	r12,	r10	;
    43fe:	3a 50 20 00 	add	#32,	r10	;#0x0020
    4402:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    4406:	81 46 00 00 	mov	r6,	0(r1)	;
    440a:	81 47 02 00 	mov	r7,	2(r1)	;

0000440e <.L25>:
    440e:	a1 44 04 00 	mov	@r4,	4(r1)	;
    4412:	91 44 02 00 	mov	2(r4),	6(r1)	;
    4416:	06 00 
    4418:	91 44 04 00 	mov	4(r4),	8(r1)	;
    441c:	08 00 
    441e:	91 44 06 00 	mov	6(r4),	10(r1)	; 0x000a
    4422:	0a 00 
    4424:	37 40 36 40 	mov	#16438,	r7	;#0x4036
    4428:	1e 41 04 00 	mov	4(r1),	r14	;
    442c:	1f 41 06 00 	mov	6(r1),	r15	;
    4430:	1b 45 04 00 	mov	4(r5),	r11	;
    4434:	0c 4b       	mov	r11,	r12	;
    4436:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    443a:	0d 7d       	subc	r13,	r13	;
    443c:	3d e3       	inv	r13		;
    443e:	87 12       	call	r7		;
    4440:	0a 4c       	mov	r12,	r10	;
    4442:	06 4d       	mov	r13,	r6	;
    4444:	1e 41 08 00 	mov	8(r1),	r14	;
    4448:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    444c:	1b 45 06 00 	mov	6(r5),	r11	;
    4450:	0c 4b       	mov	r11,	r12	;
    4452:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4456:	0d 7d       	subc	r13,	r13	;
    4458:	3d e3       	inv	r13		;
    445a:	87 12       	call	r7		;
    445c:	0c 5a       	add	r10,	r12	;
    445e:	0d 66       	addc	r6,	r13	;
    4460:	b0 12 26 4a 	call	#18982		;#0x4a26
    4464:	0a 4c       	mov	r12,	r10	;
    4466:	2a 51       	add	@r1,	r10	;
    4468:	1d 61 02 00 	addc	2(r1),	r13	;
    446c:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    4470:	1e 41 04 00 	mov	4(r1),	r14	;
    4474:	1f 41 06 00 	mov	6(r1),	r15	;
    4478:	26 45       	mov	@r5,	r6	;
    447a:	0c 46       	mov	r6,	r12	;
    447c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4480:	0d 7d       	subc	r13,	r13	;
    4482:	3d e3       	inv	r13		;
    4484:	87 12       	call	r7		;
    4486:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    448a:	06 4d       	mov	r13,	r6	;
    448c:	1e 41 08 00 	mov	8(r1),	r14	;
    4490:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    4494:	1b 45 02 00 	mov	2(r5),	r11	;
    4498:	0c 4b       	mov	r11,	r12	;
    449a:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    449e:	0d 7d       	subc	r13,	r13	;
    44a0:	3d e3       	inv	r13		;
    44a2:	87 12       	call	r7		;
    44a4:	1c 51 0e 00 	add	14(r1),	r12	;0x0000e
    44a8:	0d 66       	addc	r6,	r13	;
    44aa:	b0 12 26 4a 	call	#18982		;#0x4a26
    44ae:	0c 5a       	add	r10,	r12	;
    44b0:	81 4c 00 00 	mov	r12,	0(r1)	;
    44b4:	1d 61 0c 00 	addc	12(r1),	r13	;0x0000c
    44b8:	81 4d 02 00 	mov	r13,	2(r1)	;
    44bc:	94 41 04 00 	mov	4(r1),	4(r4)	;
    44c0:	04 00 
    44c2:	94 41 06 00 	mov	6(r1),	6(r4)	;
    44c6:	06 00 
    44c8:	84 4a 00 00 	mov	r10,	0(r4)	;
    44cc:	94 41 0c 00 	mov	12(r1),	2(r4)	;0x0000c
    44d0:	02 00 
    44d2:	35 52       	add	#8,	r5	;r2 As==11
    44d4:	34 52       	add	#8,	r4	;r2 As==11
    44d6:	81 95 10 00 	cmp	r5,	16(r1)	; 0x0010
    44da:	99 23       	jnz	$-204    	;abs 0x440e
    44dc:	26 41       	mov	@r1,	r6	;
    44de:	17 41 02 00 	mov	2(r1),	r7	;
    44e2:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    44e6:	8a 46 00 00 	mov	r6,	0(r10)	;
    44ea:	8a 47 02 00 	mov	r7,	2(r10)	;
    44ee:	31 50 14 00 	add	#20,	r1	;#0x0014
    44f2:	34 41       	pop	r4		;
    44f4:	35 41       	pop	r5		;
    44f6:	36 41       	pop	r6		;
    44f8:	37 41       	pop	r7		;
    44fa:	3a 41       	pop	r10		;
    44fc:	30 41       	ret			

000044fe <jpegdct>:
    44fe:	0a 12       	push	r10		;
    4500:	07 12       	push	r7		;
    4502:	06 12       	push	r6		;
    4504:	05 12       	push	r5		;
    4506:	04 12       	push	r4		;
    4508:	31 80 6a 00 	sub	#106,	r1	;#0x006a
    450c:	81 4c 38 00 	mov	r12,	56(r1)	; 0x0038
    4510:	06 4d       	mov	r13,	r6	;
    4512:	a1 43 24 00 	mov	#2,	36(r1)	;r3 As==10, 0x0024
    4516:	b1 40 0e 00 	mov	#14,	38(r1)	;#0x000e, 0x0026
    451a:	26 00 
    451c:	81 43 34 00 	mov	#0,	52(r1)	;r3 As==00, 0x0034
    4520:	91 43 36 00 	mov	#1,	54(r1)	;r3 As==01, 0x0036
    4524:	07 41       	mov	r1,	r7	;
    4526:	37 50 4a 00 	add	#74,	r7	;#0x004a
    452a:	81 47 00 00 	mov	r7,	0(r1)	;
    452e:	86 3d       	jmp	$+782    	;abs 0x483c

00004530 <.L41>:
    4530:	16 41 02 00 	mov	2(r1),	r6	;
    4534:	1e 41 3a 00 	mov	58(r1),	r14	;0x0003a
    4538:	1f 41 3c 00 	mov	60(r1),	r15	;0x0003c
    453c:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    4540:	1d 41 48 00 	mov	72(r1),	r13	;0x00048
    4544:	07 4e       	mov	r14,	r7	;
    4546:	07 5c       	add	r12,	r7	;
    4548:	81 47 0c 00 	mov	r7,	12(r1)	; 0x000c
    454c:	0a 4f       	mov	r15,	r10	;
    454e:	0a 6d       	addc	r13,	r10	;
    4550:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    4554:	0a 4e       	mov	r14,	r10	;
    4556:	0b 4f       	mov	r15,	r11	;
    4558:	0a 8c       	sub	r12,	r10	;
    455a:	0b 7d       	subc	r13,	r11	;
    455c:	81 4a 02 00 	mov	r10,	2(r1)	;
    4560:	81 4b 04 00 	mov	r11,	4(r1)	;
    4564:	1e 41 3e 00 	mov	62(r1),	r14	;0x0003e
    4568:	1f 41 40 00 	mov	64(r1),	r15	;0x00040
    456c:	1c 41 42 00 	mov	66(r1),	r12	;0x00042
    4570:	1d 41 44 00 	mov	68(r1),	r13	;0x00044
    4574:	0b 4e       	mov	r14,	r11	;
    4576:	0b 5c       	add	r12,	r11	;
    4578:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010
    457c:	07 4f       	mov	r15,	r7	;
    457e:	07 6d       	addc	r13,	r7	;
    4580:	81 47 12 00 	mov	r7,	18(r1)	; 0x0012
    4584:	0a 4e       	mov	r14,	r10	;
    4586:	0b 4f       	mov	r15,	r11	;
    4588:	0a 8c       	sub	r12,	r10	;
    458a:	0b 7d       	subc	r13,	r11	;
    458c:	81 4a 06 00 	mov	r10,	6(r1)	;
    4590:	81 4b 08 00 	mov	r11,	8(r1)	;
    4594:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    4598:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    459c:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    45a0:	0d 67       	addc	r7,	r13	;
    45a2:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    45a6:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    45aa:	17 41 0a 00 	mov	10(r1),	r7	;0x0000a
    45ae:	87 4c 00 00 	mov	r12,	0(r7)	;
    45b2:	05 47       	mov	r7,	r5	;
    45b4:	15 51 28 00 	add	40(r1),	r5	;0x00028
    45b8:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    45bc:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    45c0:	1c 81 10 00 	sub	16(r1),	r12	;0x00010
    45c4:	1d 71 12 00 	subc	18(r1),	r13	;0x00012
    45c8:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    45cc:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    45d0:	85 4c 00 00 	mov	r12,	0(r5)	;
    45d4:	34 40 70 4a 	mov	#19056,	r4	;#0x4a70
    45d8:	1d 46 14 00 	mov	20(r6),	r13	;0x00014
    45dc:	0c 4a       	mov	r10,	r12	;
    45de:	1c 51 02 00 	add	2(r1),	r12	;
    45e2:	84 12       	call	r4		;
    45e4:	0a 4c       	mov	r12,	r10	;
    45e6:	15 51 22 00 	add	34(r1),	r5	;0x00022
    45ea:	37 40 36 40 	mov	#16438,	r7	;#0x4036
    45ee:	1e 41 02 00 	mov	2(r1),	r14	;
    45f2:	1f 41 04 00 	mov	4(r1),	r15	;
    45f6:	1b 46 12 00 	mov	18(r6),	r11	;0x00012
    45fa:	0c 4b       	mov	r11,	r12	;
    45fc:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4600:	0d 7d       	subc	r13,	r13	;
    4602:	3d e3       	inv	r13		;
    4604:	87 12       	call	r7		;
    4606:	1e 41 2e 00 	mov	46(r1),	r14	;0x0002e
    460a:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    460e:	0c 5a       	add	r10,	r12	;
    4610:	85 4c 00 00 	mov	r12,	0(r5)	;
    4614:	15 51 28 00 	add	40(r1),	r5	;0x00028
    4618:	1e 41 06 00 	mov	6(r1),	r14	;
    461c:	1f 41 08 00 	mov	8(r1),	r15	;
    4620:	1b 46 16 00 	mov	22(r6),	r11	;0x00016
    4624:	0c 4b       	mov	r11,	r12	;
    4626:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    462a:	0d 7d       	subc	r13,	r13	;
    462c:	3d e3       	inv	r13		;
    462e:	87 12       	call	r7		;
    4630:	1e 41 2e 00 	mov	46(r1),	r14	;0x0002e
    4634:	b0 12 6a 4a 	call	#19050		;#0x4a6a
    4638:	0a 5c       	add	r12,	r10	;
    463a:	85 4a 00 00 	mov	r10,	0(r5)	;
    463e:	91 41 4a 00 	mov	74(r1),	6(r1)	;0x0004a
    4642:	06 00 
    4644:	1e 41 06 00 	mov	6(r1),	r14	;
    4648:	91 41 56 00 	mov	86(r1),	20(r1)	;0x00056, 0x0014
    464c:	14 00 
    464e:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4652:	1d 46 04 00 	mov	4(r6),	r13	;
    4656:	0c 5e       	add	r14,	r12	;
    4658:	84 12       	call	r4		;
    465a:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    465e:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4662:	0d 7d       	subc	r13,	r13	;
    4664:	3d e3       	inv	r13		;
    4666:	81 4c 3a 00 	mov	r12,	58(r1)	; 0x003a
    466a:	81 4d 3c 00 	mov	r13,	60(r1)	; 0x003c
    466e:	91 41 4e 00 	mov	78(r1),	22(r1)	;0x0004e, 0x0016
    4672:	16 00 
    4674:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    4678:	91 41 52 00 	mov	82(r1),	24(r1)	;0x00052, 0x0018
    467c:	18 00 
    467e:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4682:	2d 46       	mov	@r6,	r13	;
    4684:	0c 5e       	add	r14,	r12	;
    4686:	84 12       	call	r4		;
    4688:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    468c:	0a 4c       	mov	r12,	r10	;
    468e:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4692:	0b 7b       	subc	r11,	r11	;
    4694:	3b e3       	inv	r11		;
    4696:	81 4a 3e 00 	mov	r10,	62(r1)	; 0x003e
    469a:	81 4b 40 00 	mov	r11,	64(r1)	; 0x0040
    469e:	17 41 06 00 	mov	6(r1),	r7	;
    46a2:	17 51 18 00 	add	24(r1),	r7	;0x00018
    46a6:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    46aa:	1a 51 16 00 	add	22(r1),	r10	;0x00016
    46ae:	1d 46 10 00 	mov	16(r6),	r13	;0x00010
    46b2:	0c 47       	mov	r7,	r12	;
    46b4:	0c 5a       	add	r10,	r12	;
    46b6:	84 12       	call	r4		;
    46b8:	0d 4c       	mov	r12,	r13	;
    46ba:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    46be:	0e 7e       	subc	r14,	r14	;
    46c0:	3e e3       	inv	r14		;
    46c2:	81 4d 02 00 	mov	r13,	2(r1)	;
    46c6:	81 4e 04 00 	mov	r14,	4(r1)	;
    46ca:	0d 47       	mov	r7,	r13	;
    46cc:	1c 46 02 00 	mov	2(r6),	r12	;
    46d0:	84 12       	call	r4		;
    46d2:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    46d6:	0d 7d       	subc	r13,	r13	;
    46d8:	3d e3       	inv	r13		;
    46da:	07 4c       	mov	r12,	r7	;
    46dc:	17 51 02 00 	add	2(r1),	r7	;
    46e0:	1c 41 04 00 	mov	4(r1),	r12	;
    46e4:	0c 6d       	addc	r13,	r12	;
    46e6:	81 47 42 00 	mov	r7,	66(r1)	; 0x0042
    46ea:	81 4c 44 00 	mov	r12,	68(r1)	; 0x0044
    46ee:	0d 4a       	mov	r10,	r13	;
    46f0:	1c 46 06 00 	mov	6(r6),	r12	;
    46f4:	84 12       	call	r4		;
    46f6:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    46fa:	0d 7d       	subc	r13,	r13	;
    46fc:	3d e3       	inv	r13		;
    46fe:	0a 4c       	mov	r12,	r10	;
    4700:	1a 51 02 00 	add	2(r1),	r10	;
    4704:	1c 41 04 00 	mov	4(r1),	r12	;
    4708:	0c 6d       	addc	r13,	r12	;
    470a:	81 4a 46 00 	mov	r10,	70(r1)	; 0x0046
    470e:	81 4c 48 00 	mov	r12,	72(r1)	; 0x0048
    4712:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    4716:	1e 51 26 00 	add	38(r1),	r14	;0x00026
    471a:	81 4e 02 00 	mov	r14,	2(r1)	;
    471e:	1d 46 08 00 	mov	8(r6),	r13	;
    4722:	1c 41 06 00 	mov	6(r1),	r12	;
    4726:	84 12       	call	r4		;
    4728:	1c 51 1c 00 	add	28(r1),	r12	;0x0001c
    472c:	0c 57       	add	r7,	r12	;
    472e:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4732:	b0 12 20 4a 	call	#18976		;#0x4a20
    4736:	1b 41 02 00 	mov	2(r1),	r11	;
    473a:	8b 4c 00 00 	mov	r12,	0(r11)	;
    473e:	15 81 24 00 	sub	36(r1),	r5	;0x00024
    4742:	1d 46 0c 00 	mov	12(r6),	r13	;0x0000c
    4746:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    474a:	84 12       	call	r4		;
    474c:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    4750:	0c 5a       	add	r10,	r12	;
    4752:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4756:	b0 12 20 4a 	call	#18976		;#0x4a20
    475a:	85 4c 00 00 	mov	r12,	0(r5)	;
    475e:	15 51 22 00 	add	34(r1),	r5	;0x00022
    4762:	1d 46 0a 00 	mov	10(r6),	r13	;0x0000a
    4766:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    476a:	84 12       	call	r4		;
    476c:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    4770:	0c 57       	add	r7,	r12	;
    4772:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4776:	b0 12 20 4a 	call	#18976		;#0x4a20
    477a:	85 4c 00 00 	mov	r12,	0(r5)	;
    477e:	15 51 22 00 	add	34(r1),	r5	;0x00022
    4782:	1d 46 0e 00 	mov	14(r6),	r13	;0x0000e
    4786:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    478a:	84 12       	call	r4		;
    478c:	1c 51 1c 00 	add	28(r1),	r12	;0x0001c
    4790:	0c 5a       	add	r10,	r12	;
    4792:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4796:	b0 12 20 4a 	call	#18976		;#0x4a20
    479a:	85 4c 00 00 	mov	r12,	0(r5)	;
    479e:	91 51 32 00 	rla	50(r1)		;#0x00032
    47a2:	0a 00 
    47a4:	b1 53 20 00 	add	#-1,	32(r1)	;r3 As==11, 0x0020
    47a8:	81 93 20 00 	cmp	#0,	32(r1)	;r3 As==00, 0x0020
    47ac:	2d 24       	jz	$+92     	;abs 0x4808

000047ae <.L39>:
    47ae:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    47b2:	0e 4f       	mov	r15,	r14	;
    47b4:	1e 51 26 00 	add	38(r1),	r14	;0x00026
    47b8:	0c 41       	mov	r1,	r12	;
    47ba:	3c 50 3a 00 	add	#58,	r12	;#0x003a
    47be:	0d 4c       	mov	r12,	r13	;
    47c0:	15 41 24 00 	mov	36(r1),	r5	;0x00024
    47c4:	81 46 02 00 	mov	r6,	2(r1)	;

000047c8 <.L36>:
    47c8:	26 4f       	mov	@r15,	r6	;
    47ca:	27 4e       	mov	@r14,	r7	;
    47cc:	04 46       	mov	r6,	r4	;
    47ce:	04 57       	add	r7,	r4	;
    47d0:	0a 44       	mov	r4,	r10	;
    47d2:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    47d6:	0b 7b       	subc	r11,	r11	;
    47d8:	3b e3       	inv	r11		;
    47da:	8c 4a 00 00 	mov	r10,	0(r12)	;
    47de:	8c 4b 02 00 	mov	r11,	2(r12)	;
    47e2:	2c 52       	add	#4,	r12	;r2 As==10
    47e4:	0a 46       	mov	r6,	r10	;
    47e6:	0a 87       	sub	r7,	r10	;
    47e8:	06 4a       	mov	r10,	r6	;
    47ea:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    47ee:	07 77       	subc	r7,	r7	;
    47f0:	37 e3       	inv	r7		;
    47f2:	8d 46 1c 00 	mov	r6,	28(r13)	; 0x001c
    47f6:	8d 47 1e 00 	mov	r7,	30(r13)	; 0x001e
    47fa:	0f 55       	add	r5,	r15	;
    47fc:	0e 85       	sub	r5,	r14	;
    47fe:	3d 50 fc ff 	add	#-4,	r13	;#0xfffc
    4802:	2c 91       	cmp	@r1,	r12	;
    4804:	e1 23       	jnz	$-60     	;abs 0x47c8
    4806:	94 3e       	jmp	$-726    	;abs 0x4530

00004808 <.L37>:
    4808:	b1 50 07 00 	add	#7,	54(r1)	; 0x0036
    480c:	36 00 
    480e:	b1 50 03 00 	add	#3,	52(r1)	; 0x0034
    4812:	34 00 
    4814:	4c 43       	clr.b	r12		;
    4816:	1c 81 24 00 	sub	36(r1),	r12	;0x00024
    481a:	0c 5c       	rla	r12		;
    481c:	0c 5c       	rla	r12		;
    481e:	0c 5c       	rla	r12		;
    4820:	3c 50 10 00 	add	#16,	r12	;#0x0010
    4824:	81 5c 38 00 	add	r12,	56(r1)	; 0x0038
    4828:	b1 50 62 00 	add	#98,	38(r1)	;#0x0062, 0x0026
    482c:	26 00 
    482e:	b1 50 0e 00 	add	#14,	36(r1)	;#0x000e, 0x0024
    4832:	24 00 
    4834:	b1 90 0f 00 	cmp	#15,	54(r1)	;#0x000f, 0x0036
    4838:	36 00 
    483a:	34 24       	jz	$+106    	;abs 0x48a4

0000483c <.L35>:
    483c:	17 41 34 00 	mov	52(r1),	r7	;0x00034
    4840:	37 50 0d 00 	add	#13,	r7	;#0x000d
    4844:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    4848:	1a 41 24 00 	mov	36(r1),	r10	;0x00024
    484c:	0a 5a       	rla	r10		;
    484e:	0a 5a       	rla	r10		;
    4850:	81 4a 28 00 	mov	r10,	40(r1)	; 0x0028
    4854:	77 40 12 00 	mov.b	#18,	r7	;#0x0012
    4858:	17 81 24 00 	sub	36(r1),	r7	;0x00024
    485c:	81 47 32 00 	mov	r7,	50(r1)	; 0x0032
    4860:	91 41 38 00 	mov	56(r1),	10(r1)	;0x00038, 0x000a
    4864:	0a 00 
    4866:	b1 42 20 00 	mov	#8,	32(r1)	;r2 As==11, 0x0020
    486a:	1b 41 34 00 	mov	52(r1),	r11	;0x00034
    486e:	0a 4b       	mov	r11,	r10	;
    4870:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4874:	0b 7b       	subc	r11,	r11	;
    4876:	3b e3       	inv	r11		;
    4878:	81 4a 2a 00 	mov	r10,	42(r1)	; 0x002a
    487c:	81 4b 2c 00 	mov	r11,	44(r1)	; 0x002c
    4880:	4c 43       	clr.b	r12		;
    4882:	1c 81 24 00 	sub	36(r1),	r12	;0x00024
    4886:	0c 5c       	rla	r12		;
    4888:	81 4c 22 00 	mov	r12,	34(r1)	; 0x0022
    488c:	1b 41 1a 00 	mov	26(r1),	r11	;0x0001a
    4890:	0a 4b       	mov	r11,	r10	;
    4892:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4896:	0b 7b       	subc	r11,	r11	;
    4898:	3b e3       	inv	r11		;
    489a:	81 4a 2e 00 	mov	r10,	46(r1)	; 0x002e
    489e:	81 4b 30 00 	mov	r11,	48(r1)	; 0x0030
    48a2:	85 3f       	jmp	$-244    	;abs 0x47ae

000048a4 <.L34>:
    48a4:	31 50 6a 00 	add	#106,	r1	;#0x006a
    48a8:	34 41       	pop	r4		;
    48aa:	35 41       	pop	r5		;
    48ac:	36 41       	pop	r6		;
    48ae:	37 41       	pop	r7		;
    48b0:	3a 41       	pop	r10		;
    48b2:	30 41       	ret			

000048b4 <benchmark_main>:
    48b4:	0a 12       	push	r10		;
    48b6:	07 12       	push	r7		;
    48b8:	06 12       	push	r6		;
    48ba:	05 12       	push	r5		;
    48bc:	04 12       	push	r4		;
    48be:	21 82       	sub	#4,	r1	;r2 As==10
    48c0:	3a 40 ca 02 	mov	#714,	r10	;#0x02ca
    48c4:	37 40 4a 02 	mov	#586,	r7	;#0x024a
    48c8:	35 40 4a 03 	mov	#842,	r5	;#0x034a
    48cc:	0d 4a       	mov	r10,	r13	;
    48ce:	4e 43       	clr.b	r14		;
    48d0:	4f 43       	clr.b	r15		;

000048d2 <.L43>:
    48d2:	0c 4e       	mov	r14,	r12	;
    48d4:	7c f0 07 00 	and.b	#7,	r12	;
    48d8:	0c 5c       	rla	r12		;
    48da:	9d 4c c2 4a 	mov	19138(r12),0(r13)	;0x04ac2
    48de:	00 00 
    48e0:	2d 53       	incd	r13		;
    48e2:	97 4c b2 4a 	mov	19122(r12),0(r7)	;0x04ab2
    48e6:	00 00 
    48e8:	27 53       	incd	r7		;
    48ea:	1e 53       	inc	r14		;
    48ec:	0f 63       	adc	r15		;
    48ee:	0d 95       	cmp	r5,	r13	;
    48f0:	f0 23       	jnz	$-30     	;abs 0x48d2
    48f2:	7e 40 03 00 	mov.b	#3,	r14	;
    48f6:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    48fa:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    48fe:	b0 12 86 40 	call	#16518		;#0x4086
    4902:	b1 40 00 02 	mov	#512,	0(r1)	;#0x0200
    4906:	00 00 
    4908:	7e 40 03 00 	mov.b	#3,	r14	;
    490c:	4f 43       	clr.b	r15		;
    490e:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4912:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4916:	b0 12 c0 40 	call	#16576		;#0x40c0
    491a:	04 4c       	mov	r12,	r4	;
    491c:	82 4c 48 02 	mov	r12,	&0x0248	;
    4920:	3e 40 00 02 	mov	#512,	r14	;#0x0200
    4924:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4928:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    492c:	b0 12 5c 41 	call	#16732		;#0x415c
    4930:	3e 40 00 02 	mov	#512,	r14	;#0x0200
    4934:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4938:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    493c:	b0 12 d8 41 	call	#16856		;#0x41d8
    4940:	b1 40 aa aa 	mov	#-21846,0(r1)	;#0xaaaa
    4944:	00 00 
    4946:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    494a:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
    494e:	4f 43       	clr.b	r15		;
    4950:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4954:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4958:	b0 12 fc 42 	call	#17148		;#0x42fc
    495c:	06 4c       	mov	r12,	r6	;
    495e:	07 4d       	mov	r13,	r7	;
    4960:	82 4c 44 02 	mov	r12,	&0x0244	;
    4964:	82 4d 46 02 	mov	r13,	&0x0246	;
    4968:	3f 40 00 02 	mov	#512,	r15	;#0x0200
    496c:	3e 40 20 02 	mov	#544,	r14	;#0x0220
    4970:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4974:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    4978:	b0 12 da 43 	call	#17370		;#0x43da
    497c:	82 46 40 02 	mov	r6,	&0x0240	;
    4980:	82 47 42 02 	mov	r7,	&0x0242	;
    4984:	3d 40 4a 02 	mov	#586,	r13	;#0x024a
    4988:	3c 40 ca 02 	mov	#714,	r12	;#0x02ca
    498c:	b0 12 fe 44 	call	#17662		;#0x44fe
    4990:	37 40 24 40 	mov	#16420,	r7	;#0x4024
    4994:	0c 44       	mov	r4,	r12	;
    4996:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    499a:	0d 7d       	subc	r13,	r13	;
    499c:	3d e3       	inv	r13		;
    499e:	87 12       	call	r7		;
    49a0:	1c 42 44 02 	mov	&0x0244,r12	;0x0244
    49a4:	1d 42 46 02 	mov	&0x0246,r13	;0x0246
    49a8:	87 12       	call	r7		;
    49aa:	1c 42 40 02 	mov	&0x0240,r12	;0x0240
    49ae:	1d 42 42 02 	mov	&0x0242,r13	;0x0242
    49b2:	87 12       	call	r7		;
    49b4:	4c 43       	clr.b	r12		;
    49b6:	4d 43       	clr.b	r13		;

000049b8 <.L44>:
    49b8:	37 4a       	mov	@r10+,	r7	;
    49ba:	0e 47       	mov	r7,	r14	;
    49bc:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    49c0:	0f 7f       	subc	r15,	r15	;
    49c2:	3f e3       	inv	r15		;
    49c4:	0c 5e       	add	r14,	r12	;
    49c6:	0d 6f       	addc	r15,	r13	;
    49c8:	0a 95       	cmp	r5,	r10	;
    49ca:	f6 23       	jnz	$-18     	;abs 0x49b8
    49cc:	b0 12 24 40 	call	#16420		;#0x4024
    49d0:	3d 40 00 02 	mov	#512,	r13	;#0x0200
    49d4:	3c 40 40 02 	mov	#576,	r12	;#0x0240
    49d8:	4e 43       	clr.b	r14		;
    49da:	4f 43       	clr.b	r15		;

000049dc <.L45>:
    49dc:	3e 5d       	add	@r13+,	r14	;
    49de:	3f 6d       	addc	@r13+,	r15	;
    49e0:	0c 9d       	cmp	r13,	r12	;
    49e2:	fc 23       	jnz	$-6      	;abs 0x49dc
    49e4:	0c 4e       	mov	r14,	r12	;
    49e6:	0d 4f       	mov	r15,	r13	;
    49e8:	b0 12 24 40 	call	#16420		;#0x4024
    49ec:	4c 43       	clr.b	r12		;
    49ee:	21 52       	add	#4,	r1	;r2 As==10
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

00004a70 <__mspabi_mpyi>:
    4a70:	0a 12       	push	r10		;

00004a72 <.LCFI0>:
    4a72:	0e 4c       	mov	r12,	r14	;

00004a74 <.LVL1>:
    4a74:	4f 43       	clr.b	r15		;

00004a76 <.Loc.11.1>:
    4a76:	0d 93       	cmp	#0,	r13	;r3 As==00
    4a78:	04 34       	jge	$+10     	;abs 0x4a82

00004a7a <.Loc.13.1>:
    4a7a:	4c 43       	clr.b	r12		;

00004a7c <.LVL2>:
    4a7c:	0c 8d       	sub	r13,	r12	;
    4a7e:	0d 4c       	mov	r12,	r13	;

00004a80 <.LVL3>:
    4a80:	5f 43       	mov.b	#1,	r15	;r3 As==01

00004a82 <.L2>:
    4a82:	7a 40 11 00 	mov.b	#17,	r10	;#0x0011

00004a86 <.Loc.9.1>:
    4a86:	4c 43       	clr.b	r12		;

00004a88 <.L3>:
    4a88:	0d 93       	cmp	#0,	r13	;r3 As==00
    4a8a:	04 20       	jnz	$+10     	;abs 0x4a94

00004a8c <.L9>:
    4a8c:	0f 93       	cmp	#0,	r15	;r3 As==00
    4a8e:	0d 20       	jnz	$+28     	;abs 0x4aaa

00004a90 <.L1>:
    4a90:	3a 41       	pop	r10		;

00004a92 <.LCFI1>:
    4a92:	30 41       	ret			

00004a94 <.L5>:
    4a94:	4b 4a       	mov.b	r10,	r11	;
    4a96:	7b 53       	add.b	#-1,	r11	;r3 As==11
    4a98:	4a 4b       	mov.b	r11,	r10	;

00004a9a <.LVL9>:
    4a9a:	4b 93       	cmp.b	#0,	r11	;r3 As==00
    4a9c:	f7 27       	jz	$-16     	;abs 0x4a8c

00004a9e <.Loc.19.1>:
    4a9e:	1d b3       	bit	#1,	r13	;r3 As==01
    4aa0:	01 24       	jz	$+4      	;abs 0x4aa4

00004aa2 <.Loc.20.1>:
    4aa2:	0c 5e       	add	r14,	r12	;

00004aa4 <.L4>:
    4aa4:	0e 5e       	rla	r14		;

00004aa6 <.Loc.22.1>:
    4aa6:	0d 11       	rra	r13		;

00004aa8 <.Loc.17.1>:
    4aa8:	ef 3f       	jmp	$-32     	;abs 0x4a88

00004aaa <.L6>:
    4aaa:	4d 43       	clr.b	r13		;

00004aac <.LVL13>:
    4aac:	0d 8c       	sub	r12,	r13	;
    4aae:	0c 4d       	mov	r13,	r12	;

00004ab0 <.LVL14>:
    4ab0:	ef 3f       	jmp	$-32     	;abs 0x4a90
