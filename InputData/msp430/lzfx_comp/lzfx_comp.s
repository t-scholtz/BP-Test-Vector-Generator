
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/lzfx_comp/lzfx_comp.elf:     file format elf32-msp430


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
    4038:	b0 12 f0 43 	call	#17392		;#0x43f0
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <memset>:
    4040:	0e 93       	cmp	#0,	r14	;r3 As==00
    4042:	07 24       	jz	$+16     	;abs 0x4052
    4044:	0e 5c       	add	r12,	r14	;
    4046:	0f 4c       	mov	r12,	r15	;

00004048 <.L14>:
    4048:	1f 53       	inc	r15		;
    404a:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    404e:	0e 9f       	cmp	r15,	r14	;
    4050:	fb 23       	jnz	$-8      	;abs 0x4048

00004052 <.L13>:
    4052:	30 41       	ret			

00004054 <lzfx_compress>:
    4054:	0a 12       	push	r10		;
    4056:	07 12       	push	r7		;
    4058:	06 12       	push	r6		;
    405a:	05 12       	push	r5		;
    405c:	04 12       	push	r4		;
    405e:	31 80 16 00 	sub	#22,	r1	;#0x0016
    4062:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    4066:	81 4f 0e 00 	mov	r15,	14(r1)	; 0x000e
    406a:	0d 5c       	add	r12,	r13	;
    406c:	81 4d 04 00 	mov	r13,	4(r1)	;
    4070:	81 93 22 00 	cmp	#0,	34(r1)	;r3 As==00, 0x0022
    4074:	a1 25       	jz	$+836    	;abs 0x43b8
    4076:	0d 4f       	mov	r15,	r13	;
    4078:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    407c:	2d 5c       	add	@r12,	r13	;
    407e:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4082:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4086:	9c 25       	jz	$+826    	;abs 0x43c0
    4088:	0f 93       	cmp	#0,	r15	;r3 As==00
    408a:	9e 25       	jz	$+830    	;abs 0x43c8
    408c:	3e 40 00 04 	mov	#1024,	r14	;#0x0400
    4090:	4d 43       	clr.b	r13		;
    4092:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4096:	b0 12 40 40 	call	#16448		;#0x4040
    409a:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    409e:	15 53       	inc	r5		;
    40a0:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    40a4:	6c 4e       	mov.b	@r14,	r12	;
    40a6:	b0 12 d6 44 	call	#17622		;#0x44d6
    40aa:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    40ae:	5d 4d 01 00 	mov.b	1(r13),	r13	;
    40b2:	0c dd       	bis	r13,	r12	;
    40b4:	06 4c       	mov	r12,	r6	;
    40b6:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    40ba:	07 77       	subc	r7,	r7	;
    40bc:	37 e3       	inv	r7		;
    40be:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    40c2:	2c 53       	incd	r12		;
    40c4:	1c 91 04 00 	cmp	4(r1),	r12	;
    40c8:	26 2d       	jc	$+590    	;abs 0x4316
    40ca:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    40ce:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    40d2:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    40d6:	66 3c       	jmp	$+206    	;abs 0x41a4

000040d8 <.L42>:
    40d8:	0c 93       	cmp	#0,	r12	;r3 As==00
    40da:	05 20       	jnz	$+12     	;abs 0x40e6
    40dc:	7c 40 03 00 	mov.b	#3,	r12	;
    40e0:	1c 91 14 00 	cmp	20(r1),	r12	;0x00014
    40e4:	d5 28       	jnc	$+428    	;abs 0x4290

000040e6 <.L30>:
    40e6:	54 43       	mov.b	#1,	r4	;r3 As==01
    40e8:	06 3c       	jmp	$+14     	;abs 0x40f6

000040ea <.L43>:
    40ea:	0c 93       	cmp	#0,	r12	;r3 As==00
    40ec:	04 20       	jnz	$+10     	;abs 0x40f6
    40ee:	7d 40 06 00 	mov.b	#6,	r13	;
    40f2:	0d 94       	cmp	r4,	r13	;
    40f4:	ec 28       	jnc	$+474    	;abs 0x42ce

000040f6 <.L9>:
    40f6:	1c 41 06 00 	mov	6(r1),	r12	;
    40fa:	1d 41 08 00 	mov	8(r1),	r13	;
    40fe:	b0 12 8e 45 	call	#17806		;#0x458e
    4102:	05 4c       	mov	r12,	r5	;
    4104:	4c 44       	mov.b	r4,	r12	;
    4106:	b0 12 dc 44 	call	#17628		;#0x44dc
    410a:	45 5c       	add.b	r12,	r5	;
    410c:	2e 41       	mov	@r1,	r14	;
    410e:	ce 45 00 00 	mov.b	r5,	0(r14)	;
    4112:	05 4e       	mov	r14,	r5	;
    4114:	25 53       	incd	r5		;
    4116:	de 41 06 00 	mov.b	6(r1),	1(r14)	;
    411a:	01 00 

0000411c <.L17>:
    411c:	15 53       	inc	r5		;
    411e:	14 53       	inc	r4		;
    4120:	0a 54       	add	r4,	r10	;
    4122:	0c 4a       	mov	r10,	r12	;
    4124:	3c 50 03 00 	add	#3,	r12	;
    4128:	1c 91 04 00 	cmp	4(r1),	r12	;
    412c:	20 2c       	jc	$+66     	;abs 0x416e
    412e:	6c 4a       	mov.b	@r10,	r12	;
    4130:	b0 12 d6 44 	call	#17622		;#0x44d6
    4134:	5d 4a 01 00 	mov.b	1(r10),	r13	;
    4138:	0c dd       	bis	r13,	r12	;
    413a:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    413e:	0d 7d       	subc	r13,	r13	;
    4140:	3d e3       	inv	r13		;
    4142:	b0 12 04 45 	call	#17668		;#0x4504
    4146:	56 4a 02 00 	mov.b	2(r10),	r6	;
    414a:	06 dc       	bis	r12,	r6	;
    414c:	07 4d       	mov	r13,	r7	;
    414e:	0c 46       	mov	r6,	r12	;
    4150:	b0 12 64 45 	call	#17764		;#0x4564
    4154:	0c 86       	sub	r6,	r12	;
    4156:	0d 77       	subc	r7,	r13	;
    4158:	3c f0 ff 01 	and	#511,	r12	;#0x01ff
    415c:	0c 5c       	rla	r12		;
    415e:	8c 4a 00 02 	mov	r10,	512(r12); 0x0200
    4162:	1a 53       	inc	r10		;
    4164:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4168:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    416c:	16 3c       	jmp	$+46     	;abs 0x419a

0000416e <.L40>:
    416e:	1a 53       	inc	r10		;
    4170:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4174:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    4178:	d4 3c       	jmp	$+426    	;abs 0x4322

0000417a <.L4>:
    417a:	15 91 0a 00 	cmp	10(r1),	r5	;0x0000a
    417e:	2b 2d       	jc	$+600    	;abs 0x43d6
    4180:	91 53 00 00 	inc	0(r1)		;
    4184:	81 63 02 00 	adc	2(r1)		;
    4188:	0d 45       	mov	r5,	r13	;
    418a:	1d 53       	inc	r13		;
    418c:	f5 4a 00 00 	mov.b	@r10+,	0(r5)	;
    4190:	2c 41       	mov	@r1,	r12	;
    4192:	3c 90 20 00 	cmp	#32,	r12	;#0x0020
    4196:	b2 24       	jz	$+358    	;abs 0x42fc

00004198 <.L32>:
    4198:	05 4d       	mov	r13,	r5	;

0000419a <.L19>:
    419a:	0c 4a       	mov	r10,	r12	;
    419c:	2c 53       	incd	r12		;
    419e:	1c 91 04 00 	cmp	4(r1),	r12	;
    41a2:	bf 2c       	jc	$+384    	;abs 0x4322

000041a4 <.L20>:
    41a4:	0c 46       	mov	r6,	r12	;
    41a6:	0d 47       	mov	r7,	r13	;
    41a8:	b0 12 04 45 	call	#17668		;#0x4504
    41ac:	56 4a 02 00 	mov.b	2(r10),	r6	;
    41b0:	06 dc       	bis	r12,	r6	;
    41b2:	07 4d       	mov	r13,	r7	;
    41b4:	0c 46       	mov	r6,	r12	;
    41b6:	b0 12 64 45 	call	#17764		;#0x4564
    41ba:	0c 86       	sub	r6,	r12	;
    41bc:	3c f0 ff 01 	and	#511,	r12	;#0x01ff
    41c0:	0c 5c       	rla	r12		;
    41c2:	14 4c 00 02 	mov	512(r12),r4	;0x00200
    41c6:	8c 4a 00 02 	mov	r10,	512(r12); 0x0200
    41ca:	04 9a       	cmp	r10,	r4	;
    41cc:	d6 2f       	jc	$-82     	;abs 0x417a
    41ce:	0c 4a       	mov	r10,	r12	;
    41d0:	0c 84       	sub	r4,	r12	;
    41d2:	3c 53       	add	#-1,	r12	;r3 As==11
    41d4:	0d 4c       	mov	r12,	r13	;
    41d6:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    41da:	0e 7e       	subc	r14,	r14	;
    41dc:	3e e3       	inv	r14		;
    41de:	81 4d 06 00 	mov	r13,	6(r1)	;
    41e2:	81 4e 08 00 	mov	r14,	8(r1)	;
    41e6:	0e 93       	cmp	#0,	r14	;r3 As==00
    41e8:	c8 23       	jnz	$-110    	;abs 0x417a
    41ea:	1d 41 08 00 	mov	8(r1),	r13	;
    41ee:	0d 93       	cmp	#0,	r13	;r3 As==00
    41f0:	04 20       	jnz	$+10     	;abs 0x41fa
    41f2:	3e 40 ff 1f 	mov	#8191,	r14	;#0x1fff
    41f6:	0e 9c       	cmp	r12,	r14	;
    41f8:	c0 2b       	jnc	$-126    	;abs 0x417a

000041fa <.L36>:
    41fa:	0c 4a       	mov	r10,	r12	;
    41fc:	2c 52       	add	#4,	r12	;r2 As==10
    41fe:	1c 91 04 00 	cmp	4(r1),	r12	;
    4202:	bb 2f       	jc	$-136    	;abs 0x417a
    4204:	81 94 0c 00 	cmp	r4,	12(r1)	; 0x000c
    4208:	b8 2f       	jc	$-142    	;abs 0x417a
    420a:	e4 9a 00 00 	cmp.b	@r10,	0(r4)	;
    420e:	b5 23       	jnz	$-148    	;abs 0x417a
    4210:	d4 9a 01 00 	cmp.b	1(r10),	1(r4)	;
    4214:	01 00 
    4216:	b1 23       	jnz	$-156    	;abs 0x417a
    4218:	d4 9a 02 00 	cmp.b	2(r10),	2(r4)	;
    421c:	02 00 
    421e:	ad 23       	jnz	$-164    	;abs 0x417a
    4220:	1c 41 04 00 	mov	4(r1),	r12	;
    4224:	0c 8a       	sub	r10,	r12	;
    4226:	3d 40 0a 01 	mov	#266,	r13	;#0x010a
    422a:	0d 9c       	cmp	r12,	r13	;
    422c:	02 34       	jge	$+6      	;abs 0x4232
    422e:	3c 40 0a 01 	mov	#266,	r12	;#0x010a

00004232 <.L6>:
    4232:	3c 50 fe ff 	add	#-2,	r12	;#0xfffe
    4236:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    423a:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    423e:	0d 7d       	subc	r13,	r13	;
    4240:	3d e3       	inv	r13		;
    4242:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    4246:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    424a:	2d 41       	mov	@r1,	r13	;
    424c:	1d d1 02 00 	bis	2(r1),	r13	;
    4250:	7c 40 03 00 	mov.b	#3,	r12	;
    4254:	0d 93       	cmp	#0,	r13	;r3 As==00
    4256:	01 24       	jz	$+4      	;abs 0x425a
    4258:	6c 42       	mov.b	#4,	r12	;r2 As==10

0000425a <.L7>:
    425a:	0c 55       	add	r5,	r12	;
    425c:	1c 91 0a 00 	cmp	10(r1),	r12	;0x0000a
    4260:	b7 2c       	jc	$+368    	;abs 0x43d0
    4262:	2c 41       	mov	@r1,	r12	;
    4264:	3c e3       	inv	r12		;
    4266:	0c 55       	add	r5,	r12	;
    4268:	6e 41       	mov.b	@r1,	r14	;
    426a:	7e 53       	add.b	#-1,	r14	;r3 As==11
    426c:	cc 4e 00 00 	mov.b	r14,	0(r12)	;
    4270:	2d 41       	mov	@r1,	r13	;
    4272:	1d d1 02 00 	bis	2(r1),	r13	;
    4276:	0c 43       	clr	r12		;
    4278:	0c 8d       	sub	r13,	r12	;
    427a:	0c dd       	bis	r13,	r12	;
    427c:	3c e3       	inv	r12		;
    427e:	b0 12 26 45 	call	#17702		;#0x4526
    4282:	05 8c       	sub	r12,	r5	;
    4284:	81 45 00 00 	mov	r5,	0(r1)	;
    4288:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    428c:	0c 93       	cmp	#0,	r12	;r3 As==00
    428e:	24 27       	jz	$-438    	;abs 0x40d8

00004290 <.L37>:
    4290:	34 50 03 00 	add	#3,	r4	;
    4294:	05 4a       	mov	r10,	r5	;
    4296:	35 50 03 00 	add	#3,	r5	;
    429a:	7c 40 03 00 	mov.b	#3,	r12	;
    429e:	4d 43       	clr.b	r13		;
    42a0:	1b 41 12 00 	mov	18(r1),	r11	;0x00012

000042a4 <.L11>:
    42a4:	7e 45       	mov.b	@r5+,	r14	;
    42a6:	7f 44       	mov.b	@r4+,	r15	;
    42a8:	4f 9e       	cmp.b	r14,	r15	;
    42aa:	0a 20       	jnz	$+22     	;abs 0x42c0
    42ac:	1c 53       	inc	r12		;
    42ae:	0d 63       	adc	r13		;
    42b0:	1d 91 12 00 	cmp	18(r1),	r13	;0x00012
    42b4:	f7 2b       	jnc	$-16     	;abs 0x42a4
    42b6:	0b 9d       	cmp	r13,	r11	;
    42b8:	03 20       	jnz	$+8      	;abs 0x42c0
    42ba:	1c 91 10 00 	cmp	16(r1),	r12	;0x00010
    42be:	f2 2b       	jnc	$-26     	;abs 0x42a4

000042c0 <.L12>:
    42c0:	04 4c       	mov	r12,	r4	;
    42c2:	34 50 fe ff 	add	#-2,	r4	;#0xfffe
    42c6:	0c 4d       	mov	r13,	r12	;
    42c8:	3c 63       	addc	#-1,	r12	;r3 As==11
    42ca:	0c 93       	cmp	#0,	r12	;r3 As==00
    42cc:	0e 27       	jz	$-482    	;abs 0x40ea

000042ce <.L15>:
    42ce:	1c 41 06 00 	mov	6(r1),	r12	;
    42d2:	1d 41 08 00 	mov	8(r1),	r13	;
    42d6:	b0 12 8e 45 	call	#17806		;#0x458e
    42da:	7c 50 e0 ff 	add.b	#-32,	r12	;#0xffe0
    42de:	2d 41       	mov	@r1,	r13	;
    42e0:	cd 4c 00 00 	mov.b	r12,	0(r13)	;
    42e4:	4e 44       	mov.b	r4,	r14	;
    42e6:	7e 50 f9 ff 	add.b	#-7,	r14	;#0xfff9
    42ea:	cd 4e 01 00 	mov.b	r14,	1(r13)	;
    42ee:	05 4d       	mov	r13,	r5	;
    42f0:	35 50 03 00 	add	#3,	r5	;
    42f4:	dd 41 06 00 	mov.b	6(r1),	2(r13)	;
    42f8:	02 00 
    42fa:	10 3f       	jmp	$-478    	;abs 0x411c

000042fc <.L41>:
    42fc:	1c 41 02 00 	mov	2(r1),	r12	;
    4300:	0c 93       	cmp	#0,	r12	;r3 As==00
    4302:	4a 23       	jnz	$-362    	;abs 0x4198
    4304:	f5 40 1f 00 	mov.b	#31,	-32(r5)	;#0x001f, 0xffe0
    4308:	e0 ff 
    430a:	25 53       	incd	r5		;
    430c:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4310:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    4314:	42 3f       	jmp	$-378    	;abs 0x419a

00004316 <.L27>:
    4316:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    431a:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    431e:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00

00004322 <.L3>:
    4322:	0c 45       	mov	r5,	r12	;
    4324:	3c 50 03 00 	add	#3,	r12	;
    4328:	81 9c 0a 00 	cmp	r12,	10(r1)	; 0x000a
    432c:	5e 28       	jnc	$+190    	;abs 0x43ea
    432e:	1a 91 04 00 	cmp	4(r1),	r10	;
    4332:	40 2c       	jc	$+130    	;abs 0x43b4
    4334:	2c 41       	mov	@r1,	r12	;
    4336:	1d 41 02 00 	mov	2(r1),	r13	;
    433a:	1f 41 04 00 	mov	4(r1),	r15	;
    433e:	01 3c       	jmp	$+4      	;abs 0x4342

00004340 <.L35>:
    4340:	05 47       	mov	r7,	r5	;

00004342 <.L23>:
    4342:	1c 53       	inc	r12		;
    4344:	0d 63       	adc	r13		;
    4346:	07 45       	mov	r5,	r7	;
    4348:	17 53       	inc	r7		;
    434a:	f5 4a 00 00 	mov.b	@r10+,	0(r5)	;
    434e:	3c 90 20 00 	cmp	#32,	r12	;#0x0020
    4352:	27 24       	jz	$+80     	;abs 0x43a2

00004354 <.L22>:
    4354:	0f 9a       	cmp	r10,	r15	;
    4356:	f4 23       	jnz	$-22     	;abs 0x4340
    4358:	81 4c 00 00 	mov	r12,	0(r1)	;
    435c:	81 4d 02 00 	mov	r13,	2(r1)	;

00004360 <.L21>:
    4360:	2c 41       	mov	@r1,	r12	;
    4362:	3c e3       	inv	r12		;
    4364:	0c 57       	add	r7,	r12	;
    4366:	6e 41       	mov.b	@r1,	r14	;
    4368:	7e 53       	add.b	#-1,	r14	;r3 As==11
    436a:	cc 4e 00 00 	mov.b	r14,	0(r12)	;
    436e:	2c 41       	mov	@r1,	r12	;
    4370:	1c d1 02 00 	bis	2(r1),	r12	;
    4374:	0d 43       	clr	r13		;
    4376:	0d 8c       	sub	r12,	r13	;
    4378:	0c dd       	bis	r13,	r12	;
    437a:	3c e3       	inv	r12		;
    437c:	b0 12 26 45 	call	#17702		;#0x4526
    4380:	07 8c       	sub	r12,	r7	;
    4382:	17 81 0e 00 	sub	14(r1),	r7	;0x0000e
    4386:	0c 47       	mov	r7,	r12	;
    4388:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    438c:	0d 7d       	subc	r13,	r13	;
    438e:	3d e3       	inv	r13		;
    4390:	1e 41 22 00 	mov	34(r1),	r14	;0x00022
    4394:	8e 4c 00 00 	mov	r12,	0(r14)	;
    4398:	8e 4d 02 00 	mov	r13,	2(r14)	;
    439c:	4c 43       	clr.b	r12		;
    439e:	4d 43       	clr.b	r13		;
    43a0:	1c 3c       	jmp	$+58     	;abs 0x43da

000043a2 <.L45>:
    43a2:	0d 93       	cmp	#0,	r13	;r3 As==00
    43a4:	d7 23       	jnz	$-80     	;abs 0x4354
    43a6:	f5 40 1f 00 	mov.b	#31,	-32(r5)	;#0x001f, 0xffe0
    43aa:	e0 ff 
    43ac:	17 53       	inc	r7		;
    43ae:	4c 43       	clr.b	r12		;
    43b0:	4d 43       	clr.b	r13		;
    43b2:	d0 3f       	jmp	$-94     	;abs 0x4354

000043b4 <.L44>:
    43b4:	07 45       	mov	r5,	r7	;
    43b6:	d4 3f       	jmp	$-86     	;abs 0x4360

000043b8 <.L24>:
    43b8:	3c 40 fd ff 	mov	#-3,	r12	;#0xfffd
    43bc:	3d 43       	mov	#-1,	r13	;r3 As==11
    43be:	0d 3c       	jmp	$+28     	;abs 0x43da

000043c0 <.L25>:
    43c0:	3c 40 fd ff 	mov	#-3,	r12	;#0xfffd
    43c4:	3d 43       	mov	#-1,	r13	;r3 As==11
    43c6:	09 3c       	jmp	$+20     	;abs 0x43da

000043c8 <.L26>:
    43c8:	3c 40 fd ff 	mov	#-3,	r12	;#0xfffd
    43cc:	3d 43       	mov	#-1,	r13	;r3 As==11
    43ce:	05 3c       	jmp	$+12     	;abs 0x43da

000043d0 <.L29>:
    43d0:	3c 43       	mov	#-1,	r12	;r3 As==11
    43d2:	3d 43       	mov	#-1,	r13	;r3 As==11
    43d4:	02 3c       	jmp	$+6      	;abs 0x43da

000043d6 <.L31>:
    43d6:	3c 43       	mov	#-1,	r12	;r3 As==11
    43d8:	3d 43       	mov	#-1,	r13	;r3 As==11

000043da <.L1>:
    43da:	31 50 16 00 	add	#22,	r1	;#0x0016
    43de:	34 41       	pop	r4		;
    43e0:	35 41       	pop	r5		;
    43e2:	36 41       	pop	r6		;
    43e4:	37 41       	pop	r7		;
    43e6:	3a 41       	pop	r10		;
    43e8:	30 41       	ret			

000043ea <.L33>:
    43ea:	3c 43       	mov	#-1,	r12	;r3 As==11
    43ec:	3d 43       	mov	#-1,	r13	;r3 As==11
    43ee:	f5 3f       	jmp	$-20     	;abs 0x43da

000043f0 <benchmark_main>:
    43f0:	0a 12       	push	r10		;
    43f2:	07 12       	push	r7		;
    43f4:	05 12       	push	r5		;
    43f6:	04 12       	push	r4		;
    43f8:	31 80 0e 01 	sub	#270,	r1	;#0x010e
    43fc:	b1 40 c8 00 	mov	#200,	2(r1)	;#0x00c8
    4400:	02 00 
    4402:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    4406:	3a 40 40 40 	mov	#16448,	r10	;#0x4040
    440a:	7e 40 c8 00 	mov.b	#200,	r14	;#0x00c8
    440e:	4d 43       	clr.b	r13		;
    4410:	0c 41       	mov	r1,	r12	;
    4412:	3c 50 06 00 	add	#6,	r12	;
    4416:	8a 12       	call	r10		;
    4418:	b1 40 c8 00 	mov	#200,	2(r1)	;#0x00c8
    441c:	02 00 
    441e:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    4422:	7e 40 40 00 	mov.b	#64,	r14	;#0x0040
    4426:	4d 43       	clr.b	r13		;
    4428:	0c 41       	mov	r1,	r12	;
    442a:	3c 50 ce 00 	add	#206,	r12	;#0x00ce
    442e:	8a 12       	call	r10		;
    4430:	0a 41       	mov	r1,	r10	;
    4432:	3a 50 ce 00 	add	#206,	r10	;#0x00ce
    4436:	04 41       	mov	r1,	r4	;
    4438:	34 50 0e 01 	add	#270,	r4	;#0x010e

0000443c <.L2>:
    443c:	b0 12 24 40 	call	#16420		;#0x4024
    4440:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    4444:	1a 53       	inc	r10		;
    4446:	0a 94       	cmp	r4,	r10	;
    4448:	f9 23       	jnz	$-12     	;abs 0x443c
    444a:	6c 43       	mov.b	#2,	r12	;r3 As==10
    444c:	0c 51       	add	r1,	r12	;
    444e:	81 4c 00 00 	mov	r12,	0(r1)	;
    4452:	0f 41       	mov	r1,	r15	;
    4454:	3f 50 06 00 	add	#6,	r15	;
    4458:	7d 40 40 00 	mov.b	#64,	r13	;#0x0040
    445c:	4e 43       	clr.b	r14		;
    445e:	0c 41       	mov	r1,	r12	;
    4460:	3c 50 ce 00 	add	#206,	r12	;#0x00ce
    4464:	b0 12 54 40 	call	#16468		;#0x4054
    4468:	0e 4c       	mov	r12,	r14	;
    446a:	0e dd       	bis	r13,	r14	;
    446c:	0e 93       	cmp	#0,	r14	;r3 As==00
    446e:	1a 20       	jnz	$+54     	;abs 0x44a4
    4470:	1c 41 02 00 	mov	2(r1),	r12	;
    4474:	1c d1 04 00 	bis	4(r1),	r12	;
    4478:	0c 93       	cmp	#0,	r12	;r3 As==00
    447a:	16 24       	jz	$+46     	;abs 0x44a8
    447c:	0a 41       	mov	r1,	r10	;
    447e:	3a 50 06 00 	add	#6,	r10	;
    4482:	07 41       	mov	r1,	r7	;
    4484:	37 50 ce 00 	add	#206,	r7	;#0x00ce
    4488:	44 43       	clr.b	r4		;
    448a:	45 43       	clr.b	r5		;

0000448c <.L7>:
    448c:	7c 4a       	mov.b	@r10+,	r12	;
    448e:	0d 43       	clr	r13		;
    4490:	b0 12 2e 40 	call	#16430		;#0x402e
    4494:	14 53       	inc	r4		;
    4496:	05 63       	adc	r5		;
    4498:	15 91 04 00 	cmp	4(r1),	r5	;
    449c:	0e 2c       	jc	$+30     	;abs 0x44ba

0000449e <.L8>:
    449e:	0a 97       	cmp	r7,	r10	;
    44a0:	f5 23       	jnz	$-20     	;abs 0x448c
    44a2:	02 3c       	jmp	$+6      	;abs 0x44a8

000044a4 <.L3>:
    44a4:	b0 12 2e 40 	call	#16430		;#0x402e

000044a8 <.L5>:
    44a8:	4c 43       	clr.b	r12		;
    44aa:	4d 43       	clr.b	r13		;
    44ac:	31 50 0e 01 	add	#270,	r1	;#0x010e
    44b0:	34 41       	pop	r4		;
    44b2:	35 41       	pop	r5		;
    44b4:	37 41       	pop	r7		;
    44b6:	3a 41       	pop	r10		;
    44b8:	30 41       	ret			

000044ba <.L11>:
    44ba:	81 95 04 00 	cmp	r5,	4(r1)	;
    44be:	f4 23       	jnz	$-22     	;abs 0x44a8
    44c0:	14 91 02 00 	cmp	2(r1),	r4	;
    44c4:	ec 2b       	jnc	$-38     	;abs 0x449e
    44c6:	f0 3f       	jmp	$-30     	;abs 0x44a8

000044c8 <__mspabi_slli_15>:
    44c8:	0c 5c       	rla	r12		;

000044ca <__mspabi_slli_14>:
    44ca:	0c 5c       	rla	r12		;

000044cc <__mspabi_slli_13>:
    44cc:	0c 5c       	rla	r12		;

000044ce <__mspabi_slli_12>:
    44ce:	0c 5c       	rla	r12		;

000044d0 <__mspabi_slli_11>:
    44d0:	0c 5c       	rla	r12		;

000044d2 <__mspabi_slli_10>:
    44d2:	0c 5c       	rla	r12		;

000044d4 <__mspabi_slli_9>:
    44d4:	0c 5c       	rla	r12		;

000044d6 <__mspabi_slli_8>:
    44d6:	0c 5c       	rla	r12		;

000044d8 <__mspabi_slli_7>:
    44d8:	0c 5c       	rla	r12		;

000044da <__mspabi_slli_6>:
    44da:	0c 5c       	rla	r12		;

000044dc <__mspabi_slli_5>:
    44dc:	0c 5c       	rla	r12		;

000044de <__mspabi_slli_4>:
    44de:	0c 5c       	rla	r12		;

000044e0 <__mspabi_slli_3>:
    44e0:	0c 5c       	rla	r12		;

000044e2 <__mspabi_slli_2>:
    44e2:	0c 5c       	rla	r12		;

000044e4 <__mspabi_slli_1>:
    44e4:	0c 5c       	rla	r12		;
    44e6:	30 41       	ret			

000044e8 <__mspabi_slll_15>:
    44e8:	0c 5c       	rla	r12		;
    44ea:	0d 6d       	rlc	r13		;

000044ec <__mspabi_slll_14>:
    44ec:	0c 5c       	rla	r12		;
    44ee:	0d 6d       	rlc	r13		;

000044f0 <__mspabi_slll_13>:
    44f0:	0c 5c       	rla	r12		;
    44f2:	0d 6d       	rlc	r13		;

000044f4 <__mspabi_slll_12>:
    44f4:	0c 5c       	rla	r12		;
    44f6:	0d 6d       	rlc	r13		;

000044f8 <__mspabi_slll_11>:
    44f8:	0c 5c       	rla	r12		;
    44fa:	0d 6d       	rlc	r13		;

000044fc <__mspabi_slll_10>:
    44fc:	0c 5c       	rla	r12		;
    44fe:	0d 6d       	rlc	r13		;

00004500 <__mspabi_slll_9>:
    4500:	0c 5c       	rla	r12		;
    4502:	0d 6d       	rlc	r13		;

00004504 <__mspabi_slll_8>:
    4504:	0c 5c       	rla	r12		;
    4506:	0d 6d       	rlc	r13		;

00004508 <__mspabi_slll_7>:
    4508:	0c 5c       	rla	r12		;
    450a:	0d 6d       	rlc	r13		;

0000450c <__mspabi_slll_6>:
    450c:	0c 5c       	rla	r12		;
    450e:	0d 6d       	rlc	r13		;

00004510 <__mspabi_slll_5>:
    4510:	0c 5c       	rla	r12		;
    4512:	0d 6d       	rlc	r13		;

00004514 <__mspabi_slll_4>:
    4514:	0c 5c       	rla	r12		;
    4516:	0d 6d       	rlc	r13		;

00004518 <__mspabi_slll_3>:
    4518:	0c 5c       	rla	r12		;
    451a:	0d 6d       	rlc	r13		;

0000451c <__mspabi_slll_2>:
    451c:	0c 5c       	rla	r12		;
    451e:	0d 6d       	rlc	r13		;

00004520 <__mspabi_slll_1>:
    4520:	0c 5c       	rla	r12		;
    4522:	0d 6d       	rlc	r13		;
    4524:	30 41       	ret			

00004526 <__mspabi_srli_15>:
    4526:	12 c3       	clrc			
    4528:	0c 10       	rrc	r12		;

0000452a <__mspabi_srli_14>:
    452a:	12 c3       	clrc			
    452c:	0c 10       	rrc	r12		;

0000452e <__mspabi_srli_13>:
    452e:	12 c3       	clrc			
    4530:	0c 10       	rrc	r12		;

00004532 <__mspabi_srli_12>:
    4532:	12 c3       	clrc			
    4534:	0c 10       	rrc	r12		;

00004536 <__mspabi_srli_11>:
    4536:	12 c3       	clrc			
    4538:	0c 10       	rrc	r12		;

0000453a <__mspabi_srli_10>:
    453a:	12 c3       	clrc			
    453c:	0c 10       	rrc	r12		;

0000453e <__mspabi_srli_9>:
    453e:	12 c3       	clrc			
    4540:	0c 10       	rrc	r12		;

00004542 <__mspabi_srli_8>:
    4542:	12 c3       	clrc			
    4544:	0c 10       	rrc	r12		;

00004546 <__mspabi_srli_7>:
    4546:	12 c3       	clrc			
    4548:	0c 10       	rrc	r12		;

0000454a <__mspabi_srli_6>:
    454a:	12 c3       	clrc			
    454c:	0c 10       	rrc	r12		;

0000454e <__mspabi_srli_5>:
    454e:	12 c3       	clrc			
    4550:	0c 10       	rrc	r12		;

00004552 <__mspabi_srli_4>:
    4552:	12 c3       	clrc			
    4554:	0c 10       	rrc	r12		;

00004556 <__mspabi_srli_3>:
    4556:	12 c3       	clrc			
    4558:	0c 10       	rrc	r12		;

0000455a <__mspabi_srli_2>:
    455a:	12 c3       	clrc			
    455c:	0c 10       	rrc	r12		;

0000455e <__mspabi_srli_1>:
    455e:	12 c3       	clrc			
    4560:	0c 10       	rrc	r12		;
    4562:	30 41       	ret			

00004564 <__mspabi_srll_15>:
    4564:	12 c3       	clrc			
    4566:	0d 10       	rrc	r13		;
    4568:	0c 10       	rrc	r12		;

0000456a <__mspabi_srll_14>:
    456a:	12 c3       	clrc			
    456c:	0d 10       	rrc	r13		;
    456e:	0c 10       	rrc	r12		;

00004570 <__mspabi_srll_13>:
    4570:	12 c3       	clrc			
    4572:	0d 10       	rrc	r13		;
    4574:	0c 10       	rrc	r12		;

00004576 <__mspabi_srll_12>:
    4576:	12 c3       	clrc			
    4578:	0d 10       	rrc	r13		;
    457a:	0c 10       	rrc	r12		;

0000457c <__mspabi_srll_11>:
    457c:	12 c3       	clrc			
    457e:	0d 10       	rrc	r13		;
    4580:	0c 10       	rrc	r12		;

00004582 <__mspabi_srll_10>:
    4582:	12 c3       	clrc			
    4584:	0d 10       	rrc	r13		;
    4586:	0c 10       	rrc	r12		;

00004588 <__mspabi_srll_9>:
    4588:	12 c3       	clrc			
    458a:	0d 10       	rrc	r13		;
    458c:	0c 10       	rrc	r12		;

0000458e <__mspabi_srll_8>:
    458e:	12 c3       	clrc			
    4590:	0d 10       	rrc	r13		;
    4592:	0c 10       	rrc	r12		;

00004594 <__mspabi_srll_7>:
    4594:	12 c3       	clrc			
    4596:	0d 10       	rrc	r13		;
    4598:	0c 10       	rrc	r12		;

0000459a <__mspabi_srll_6>:
    459a:	12 c3       	clrc			
    459c:	0d 10       	rrc	r13		;
    459e:	0c 10       	rrc	r12		;

000045a0 <__mspabi_srll_5>:
    45a0:	12 c3       	clrc			
    45a2:	0d 10       	rrc	r13		;
    45a4:	0c 10       	rrc	r12		;

000045a6 <__mspabi_srll_4>:
    45a6:	12 c3       	clrc			
    45a8:	0d 10       	rrc	r13		;
    45aa:	0c 10       	rrc	r12		;

000045ac <__mspabi_srll_3>:
    45ac:	12 c3       	clrc			
    45ae:	0d 10       	rrc	r13		;
    45b0:	0c 10       	rrc	r12		;

000045b2 <__mspabi_srll_2>:
    45b2:	12 c3       	clrc			
    45b4:	0d 10       	rrc	r13		;
    45b6:	0c 10       	rrc	r12		;

000045b8 <__mspabi_srll_1>:
    45b8:	12 c3       	clrc			
    45ba:	0d 10       	rrc	r13		;
    45bc:	0c 10       	rrc	r12		;
    45be:	30 41       	ret			
