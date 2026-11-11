
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/activity_rec/activity_rec.elf:     file format elf32-msp430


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
    4038:	b0 12 a2 45 	call	#17826		;#0x45a2
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <isqrt>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	21 82       	sub	#4,	r1	;r2 As==10
    404c:	0a 4c       	mov	r12,	r10	;
    404e:	0b 43       	clr	r11		;
    4050:	81 4a 00 00 	mov	r10,	0(r1)	;
    4054:	81 4b 02 00 	mov	r11,	2(r1)	;
    4058:	75 42       	mov.b	#8,	r5	;r2 As==11
    405a:	3c 40 00 40 	mov	#16384,	r12	;#0x4000
    405e:	4d 43       	clr.b	r13		;
    4060:	46 43       	clr.b	r6		;
    4062:	47 43       	clr.b	r7		;
    4064:	0a 45       	mov	r5,	r10	;
    4066:	18 3c       	jmp	$+50     	;abs 0x4098

00004068 <.L6>:
    4068:	81 8e 00 00 	sub	r14,	0(r1)	;
    406c:	81 7f 02 00 	subc	r15,	2(r1)	;
    4070:	04 46       	mov	r6,	r4	;
    4072:	05 47       	mov	r7,	r5	;
    4074:	12 c3       	clrc			
    4076:	05 10       	rrc	r5		;
    4078:	04 10       	rrc	r4		;
    407a:	06 44       	mov	r4,	r6	;
    407c:	06 5c       	add	r12,	r6	;
    407e:	07 45       	mov	r5,	r7	;
    4080:	07 6d       	addc	r13,	r7	;

00004082 <.L4>:
    4082:	12 c3       	clrc			
    4084:	0d 10       	rrc	r13		;
    4086:	0c 10       	rrc	r12		;
    4088:	12 c3       	clrc			
    408a:	0d 10       	rrc	r13		;
    408c:	0c 10       	rrc	r12		;
    408e:	44 4a       	mov.b	r10,	r4	;
    4090:	74 53       	add.b	#-1,	r4	;r3 As==11
    4092:	4a 44       	mov.b	r4,	r10	;
    4094:	44 93       	cmp.b	#0,	r4	;r3 As==00
    4096:	12 24       	jz	$+38     	;abs 0x40bc

00004098 <.L5>:
    4098:	0e 46       	mov	r6,	r14	;
    409a:	0e 5c       	add	r12,	r14	;
    409c:	0f 47       	mov	r7,	r15	;
    409e:	0f 6d       	addc	r13,	r15	;
    40a0:	15 41 02 00 	mov	2(r1),	r5	;
    40a4:	05 9f       	cmp	r15,	r5	;
    40a6:	06 28       	jnc	$+14     	;abs 0x40b4
    40a8:	1f 91 02 00 	cmp	2(r1),	r15	;
    40ac:	dd 23       	jnz	$-68     	;abs 0x4068
    40ae:	25 41       	mov	@r1,	r5	;
    40b0:	05 9e       	cmp	r14,	r5	;
    40b2:	da 2f       	jc	$-74     	;abs 0x4068

000040b4 <.L2>:
    40b4:	12 c3       	clrc			
    40b6:	07 10       	rrc	r7		;
    40b8:	06 10       	rrc	r6		;
    40ba:	e3 3f       	jmp	$-56     	;abs 0x4082

000040bc <.L8>:
    40bc:	0c 46       	mov	r6,	r12	;
    40be:	21 52       	add	#4,	r1	;r2 As==10
    40c0:	34 41       	pop	r4		;
    40c2:	35 41       	pop	r5		;
    40c4:	36 41       	pop	r6		;
    40c6:	37 41       	pop	r7		;
    40c8:	3a 41       	pop	r10		;
    40ca:	30 41       	ret			

000040cc <accel_sample>:
    40cc:	0a 12       	push	r10		;
    40ce:	07 12       	push	r7		;
    40d0:	06 12       	push	r6		;
    40d2:	0a 4d       	mov	r13,	r10	;
    40d4:	36 40 4e 46 	mov	#17998,	r6	;#0x464e
    40d8:	7d 40 55 00 	mov.b	#85,	r13	;#0x0055
    40dc:	86 12       	call	r6		;
    40de:	0e 4c       	mov	r12,	r14	;
    40e0:	0e 5e       	rla	r14		;
    40e2:	0e 5e       	rla	r14		;
    40e4:	0e 5e       	rla	r14		;
    40e6:	0e 5e       	rla	r14		;
    40e8:	7d 40 55 00 	mov.b	#85,	r13	;#0x0055
    40ec:	0c 5e       	add	r14,	r12	;
    40ee:	86 12       	call	r6		;
    40f0:	07 4c       	mov	r12,	r7	;
    40f2:	0c 5c       	rla	r12		;
    40f4:	0c 5c       	rla	r12		;
    40f6:	0c 5c       	rla	r12		;
    40f8:	0c 5c       	rla	r12		;
    40fa:	7d 40 55 00 	mov.b	#85,	r13	;#0x0055
    40fe:	0c 57       	add	r7,	r12	;
    4100:	86 12       	call	r6		;
    4102:	ca 47 00 00 	mov.b	r7,	0(r10)	;
    4106:	ca 4c 01 00 	mov.b	r12,	1(r10)	;
    410a:	0e 4c       	mov	r12,	r14	;
    410c:	0e 5e       	rla	r14		;
    410e:	0e 5e       	rla	r14		;
    4110:	0e 5e       	rla	r14		;
    4112:	0e 5e       	rla	r14		;
    4114:	7d 40 55 00 	mov.b	#85,	r13	;#0x0055
    4118:	0c 5e       	add	r14,	r12	;
    411a:	86 12       	call	r6		;
    411c:	ca 4c 02 00 	mov.b	r12,	2(r10)	;
    4120:	36 41       	pop	r6		;
    4122:	37 41       	pop	r7		;
    4124:	3a 41       	pop	r10		;
    4126:	30 41       	ret			

00004128 <acquire_window>:
    4128:	0a 12       	push	r10		;
    412a:	07 12       	push	r7		;
    412c:	21 82       	sub	#4,	r1	;r2 As==10
    412e:	0a 4c       	mov	r12,	r10	;
    4130:	07 4c       	mov	r12,	r7	;
    4132:	37 50 09 00 	add	#9,	r7	;

00004136 <.L12>:
    4136:	0d 41       	mov	r1,	r13	;
    4138:	1d 53       	inc	r13		;
    413a:	1c 42 02 02 	mov	&0x0202,r12	;0x0202
    413e:	b0 12 cc 40 	call	#16588		;#0x40cc
    4142:	92 53 02 02 	inc	&0x0202		;
    4146:	82 63 04 02 	adc	&0x0204		;
    414a:	da 41 01 00 	mov.b	1(r1),	0(r10)	;
    414e:	00 00 
    4150:	da 41 02 00 	mov.b	2(r1),	1(r10)	;
    4154:	01 00 
    4156:	da 41 03 00 	mov.b	3(r1),	2(r10)	;
    415a:	02 00 
    415c:	3a 50 03 00 	add	#3,	r10	;
    4160:	0a 97       	cmp	r7,	r10	;
    4162:	e9 23       	jnz	$-44     	;abs 0x4136
    4164:	21 52       	add	#4,	r1	;r2 As==10
    4166:	37 41       	pop	r7		;
    4168:	3a 41       	pop	r10		;
    416a:	30 41       	ret			

0000416c <transform>:
    416c:	0a 12       	push	r10		;
    416e:	0b 4c       	mov	r12,	r11	;
    4170:	3b 50 09 00 	add	#9,	r11	;
    4174:	4f 43       	clr.b	r15		;
    4176:	21 3c       	jmp	$+68     	;abs 0x41ba

00004178 <.L15>:
    4178:	7a 40 0a 00 	mov.b	#10,	r10	;#0x000a
    417c:	4a 9e       	cmp.b	r14,	r10	;
    417e:	01 38       	jl	$+4      	;abs 0x4182
    4180:	0e 4f       	mov	r15,	r14	;

00004182 <.L17>:
    4182:	cd 4e 00 00 	mov.b	r14,	0(r13)	;
    4186:	5e 4d 01 00 	mov.b	1(r13),	r14	;
    418a:	8e 11       	sxt	r14		;
    418c:	7a 40 0a 00 	mov.b	#10,	r10	;#0x000a
    4190:	5a 9d 01 00 	cmp.b	1(r13),	r10	;
    4194:	01 38       	jl	$+4      	;abs 0x4198
    4196:	0e 4f       	mov	r15,	r14	;

00004198 <.L18>:
    4198:	cd 4e 01 00 	mov.b	r14,	1(r13)	;
    419c:	5e 4d 02 00 	mov.b	2(r13),	r14	;
    41a0:	8e 11       	sxt	r14		;
    41a2:	7a 40 0a 00 	mov.b	#10,	r10	;#0x000a
    41a6:	5a 9d 02 00 	cmp.b	2(r13),	r10	;
    41aa:	01 38       	jl	$+4      	;abs 0x41ae
    41ac:	0e 4f       	mov	r15,	r14	;

000041ae <.L19>:
    41ae:	cd 4e 02 00 	mov.b	r14,	2(r13)	;

000041b2 <.L16>:
    41b2:	3c 50 03 00 	add	#3,	r12	;
    41b6:	0c 9b       	cmp	r11,	r12	;
    41b8:	0e 24       	jz	$+30     	;abs 0x41d6

000041ba <.L20>:
    41ba:	0d 4c       	mov	r12,	r13	;
    41bc:	6e 4c       	mov.b	@r12,	r14	;
    41be:	8e 11       	sxt	r14		;
    41c0:	7a 40 09 00 	mov.b	#9,	r10	;
    41c4:	6a 9c       	cmp.b	@r12,	r10	;
    41c6:	d8 37       	jge	$-78     	;abs 0x4178
    41c8:	5a 9c 01 00 	cmp.b	1(r12),	r10	;
    41cc:	d5 37       	jge	$-84     	;abs 0x4178
    41ce:	5a 9c 02 00 	cmp.b	2(r12),	r10	;
    41d2:	ef 3b       	jl	$-32     	;abs 0x41b2
    41d4:	d1 3f       	jmp	$-92     	;abs 0x4178

000041d6 <.L25>:
    41d6:	3a 41       	pop	r10		;
    41d8:	30 41       	ret			

000041da <featurize>:
    41da:	0a 12       	push	r10		;
    41dc:	07 12       	push	r7		;
    41de:	06 12       	push	r6		;
    41e0:	05 12       	push	r5		;
    41e2:	04 12       	push	r4		;
    41e4:	31 80 0a 00 	sub	#10,	r1	;#0x000a
    41e8:	81 4c 08 00 	mov	r12,	8(r1)	;
    41ec:	04 4d       	mov	r13,	r4	;
    41ee:	34 50 09 00 	add	#9,	r4	;
    41f2:	0e 4d       	mov	r13,	r14	;
    41f4:	4f 43       	clr.b	r15		;
    41f6:	4a 43       	clr.b	r10		;
    41f8:	4c 43       	clr.b	r12		;

000041fa <.L27>:
    41fa:	6c 5e       	add.b	@r14,	r12	;
    41fc:	8c 11       	sxt	r12		;
    41fe:	5a 5e 01 00 	add.b	1(r14),	r10	;
    4202:	8a 11       	sxt	r10		;
    4204:	5f 5e 02 00 	add.b	2(r14),	r15	;
    4208:	8f 11       	sxt	r15		;
    420a:	3e 50 03 00 	add	#3,	r14	;
    420e:	0e 94       	cmp	r4,	r14	;
    4210:	f4 23       	jnz	$-22     	;abs 0x41fa
    4212:	0c 11       	rra	r12		;
    4214:	0c 11       	rra	r12		;
    4216:	0a 11       	rra	r10		;
    4218:	0a 11       	rra	r10		;
    421a:	81 4a 02 00 	mov	r10,	2(r1)	;
    421e:	0f 11       	rra	r15		;
    4220:	0f 11       	rra	r15		;
    4222:	81 4f 04 00 	mov	r15,	4(r1)	;
    4226:	4a 43       	clr.b	r10		;
    4228:	47 43       	clr.b	r7		;
    422a:	46 43       	clr.b	r6		;
    422c:	4b 4c       	mov.b	r12,	r11	;
    422e:	15 41 02 00 	mov	2(r1),	r5	;
    4232:	c1 45 06 00 	mov.b	r5,	6(r1)	;
    4236:	c1 4f 07 00 	mov.b	r15,	7(r1)	;
    423a:	16 3c       	jmp	$+46     	;abs 0x4268

0000423c <.L28>:
    423c:	4f 4c       	mov.b	r12,	r15	;
    423e:	4f 85       	sub.b	r5,	r15	;
    4240:	3f f0 ff 00 	and	#255,	r15	;#0x00ff
    4244:	1c 3c       	jmp	$+58     	;abs 0x427e

00004246 <.L30>:
    4246:	1f 41 02 00 	mov	2(r1),	r15	;
    424a:	4f 85       	sub.b	r5,	r15	;
    424c:	3f f0 ff 00 	and	#255,	r15	;#0x00ff
    4250:	29 3c       	jmp	$+84     	;abs 0x42a4

00004252 <.L32>:
    4252:	1e 41 04 00 	mov	4(r1),	r14	;
    4256:	4e 8f       	sub.b	r15,	r14	;
    4258:	3e f0 ff 00 	and	#255,	r14	;#0x00ff

0000425c <.L33>:
    425c:	4a 5e       	add.b	r14,	r10	;
    425e:	8a 11       	sxt	r10		;
    4260:	3d 50 03 00 	add	#3,	r13	;
    4264:	0d 94       	cmp	r4,	r13	;
    4266:	31 24       	jz	$+100    	;abs 0x42ca

00004268 <.L34>:
    4268:	36 f0 ff 00 	and	#255,	r6	;#0x00ff
    426c:	0e 4d       	mov	r13,	r14	;
    426e:	65 4d       	mov.b	@r13,	r5	;
    4270:	85 11       	sxt	r5		;
    4272:	6b 9d       	cmp.b	@r13,	r11	;
    4274:	e3 37       	jge	$-56     	;abs 0x423c
    4276:	4f 45       	mov.b	r5,	r15	;
    4278:	4f 8c       	sub.b	r12,	r15	;
    427a:	3f f0 ff 00 	and	#255,	r15	;#0x00ff

0000427e <.L29>:
    427e:	46 5f       	add.b	r15,	r6	;
    4280:	86 11       	sxt	r6		;
    4282:	37 f0 ff 00 	and	#255,	r7	;#0x00ff
    4286:	81 47 00 00 	mov	r7,	0(r1)	;
    428a:	55 4e 01 00 	mov.b	1(r14),	r5	;
    428e:	85 11       	sxt	r5		;
    4290:	d1 9e 01 00 	cmp.b	1(r14),	6(r1)	;
    4294:	06 00 
    4296:	d7 37       	jge	$-80     	;abs 0x4246
    4298:	4f 45       	mov.b	r5,	r15	;
    429a:	17 41 02 00 	mov	2(r1),	r7	;
    429e:	4f 87       	sub.b	r7,	r15	;
    42a0:	3f f0 ff 00 	and	#255,	r15	;#0x00ff

000042a4 <.L31>:
    42a4:	27 41       	mov	@r1,	r7	;
    42a6:	47 5f       	add.b	r15,	r7	;
    42a8:	87 11       	sxt	r7		;
    42aa:	3a f0 ff 00 	and	#255,	r10	;#0x00ff
    42ae:	5f 4e 02 00 	mov.b	2(r14),	r15	;
    42b2:	8f 11       	sxt	r15		;
    42b4:	d1 9e 02 00 	cmp.b	2(r14),	7(r1)	;
    42b8:	07 00 
    42ba:	cb 37       	jge	$-104    	;abs 0x4252
    42bc:	4e 4f       	mov.b	r15,	r14	;
    42be:	15 41 04 00 	mov	4(r1),	r5	;
    42c2:	4e 85       	sub.b	r5,	r14	;
    42c4:	3e f0 ff 00 	and	#255,	r14	;#0x00ff
    42c8:	c9 3f       	jmp	$-108    	;abs 0x425c

000042ca <.L37>:
    42ca:	06 11       	rra	r6		;
    42cc:	06 11       	rra	r6		;
    42ce:	07 11       	rra	r7		;
    42d0:	07 11       	rra	r7		;
    42d2:	0a 11       	rra	r10		;
    42d4:	0a 11       	rra	r10		;
    42d6:	35 40 76 46 	mov	#18038,	r5	;#0x4676
    42da:	0d 4c       	mov	r12,	r13	;
    42dc:	85 12       	call	r5		;
    42de:	04 4c       	mov	r12,	r4	;
    42e0:	1d 41 02 00 	mov	2(r1),	r13	;
    42e4:	0c 4d       	mov	r13,	r12	;
    42e6:	85 12       	call	r5		;
    42e8:	0c 54       	add	r4,	r12	;
    42ea:	81 4c 02 00 	mov	r12,	2(r1)	;
    42ee:	1d 41 04 00 	mov	4(r1),	r13	;
    42f2:	0c 4d       	mov	r13,	r12	;
    42f4:	85 12       	call	r5		;
    42f6:	34 40 40 40 	mov	#16448,	r4	;#0x4040
    42fa:	1c 51 02 00 	add	2(r1),	r12	;
    42fe:	84 12       	call	r4		;
    4300:	1d 41 08 00 	mov	8(r1),	r13	;
    4304:	8d 4c 00 00 	mov	r12,	0(r13)	;
    4308:	0d 46       	mov	r6,	r13	;
    430a:	0c 46       	mov	r6,	r12	;
    430c:	85 12       	call	r5		;
    430e:	06 4c       	mov	r12,	r6	;
    4310:	0d 47       	mov	r7,	r13	;
    4312:	0c 47       	mov	r7,	r12	;
    4314:	85 12       	call	r5		;
    4316:	06 5c       	add	r12,	r6	;
    4318:	0d 4a       	mov	r10,	r13	;
    431a:	0c 4a       	mov	r10,	r12	;
    431c:	85 12       	call	r5		;
    431e:	0c 56       	add	r6,	r12	;
    4320:	84 12       	call	r4		;
    4322:	15 41 08 00 	mov	8(r1),	r5	;
    4326:	85 4c 02 00 	mov	r12,	2(r5)	;
    432a:	31 50 0a 00 	add	#10,	r1	;#0x000a
    432e:	34 41       	pop	r4		;
    4330:	35 41       	pop	r5		;
    4332:	36 41       	pop	r6		;
    4334:	37 41       	pop	r7		;
    4336:	3a 41       	pop	r10		;
    4338:	30 41       	ret			

0000433a <classify>:
    433a:	0a 12       	push	r10		;
    433c:	07 12       	push	r7		;
    433e:	06 12       	push	r6		;
    4340:	05 12       	push	r5		;
    4342:	04 12       	push	r4		;
    4344:	21 83       	decd	r1		;
    4346:	2f 4c       	mov	@r12,	r15	;
    4348:	1e 4c 02 00 	mov	2(r12),	r14	;
    434c:	0c 4d       	mov	r13,	r12	;
    434e:	3d 50 10 00 	add	#16,	r13	;#0x0010
    4352:	81 4d 00 00 	mov	r13,	0(r1)	;
    4356:	4b 43       	clr.b	r11		;
    4358:	4a 43       	clr.b	r10		;
    435a:	12 3c       	jmp	$+38     	;abs 0x4380

0000435c <.L39>:
    435c:	05 4f       	mov	r15,	r5	;
    435e:	05 87       	sub	r7,	r5	;
    4360:	15 3c       	jmp	$+44     	;abs 0x438c

00004362 <.L41>:
    4362:	07 4e       	mov	r14,	r7	;
    4364:	07 86       	sub	r6,	r7	;
    4366:	18 3c       	jmp	$+50     	;abs 0x4398

00004368 <.L43>:
    4368:	06 4f       	mov	r15,	r6	;
    436a:	06 84       	sub	r4,	r6	;
    436c:	1b 3c       	jmp	$+56     	;abs 0x43a4

0000436e <.L45>:
    436e:	04 4e       	mov	r14,	r4	;
    4370:	04 8d       	sub	r13,	r4	;
    4372:	1e 3c       	jmp	$+62     	;abs 0x43b0

00004374 <.L47>:
    4374:	1b 53       	inc	r11		;
    4376:	1f 3c       	jmp	$+64     	;abs 0x43b6

00004378 <.L49>:
    4378:	1b 53       	inc	r11		;

0000437a <.L50>:
    437a:	2c 52       	add	#4,	r12	;r2 As==10
    437c:	2c 91       	cmp	@r1,	r12	;
    437e:	1f 24       	jz	$+64     	;abs 0x43be

00004380 <.L51>:
    4380:	0d 4c       	mov	r12,	r13	;
    4382:	27 4c       	mov	@r12,	r7	;
    4384:	0f 97       	cmp	r7,	r15	;
    4386:	ea 2f       	jc	$-42     	;abs 0x435c
    4388:	05 47       	mov	r7,	r5	;
    438a:	05 8f       	sub	r15,	r5	;

0000438c <.L40>:
    438c:	16 4d 02 00 	mov	2(r13),	r6	;
    4390:	0e 96       	cmp	r6,	r14	;
    4392:	e7 2f       	jc	$-48     	;abs 0x4362
    4394:	07 46       	mov	r6,	r7	;
    4396:	07 8e       	sub	r14,	r7	;

00004398 <.L42>:
    4398:	14 4d 10 00 	mov	16(r13),r4	;0x00010
    439c:	0f 94       	cmp	r4,	r15	;
    439e:	e4 2f       	jc	$-54     	;abs 0x4368
    43a0:	06 44       	mov	r4,	r6	;
    43a2:	06 8f       	sub	r15,	r6	;

000043a4 <.L44>:
    43a4:	1d 4d 12 00 	mov	18(r13),r13	;0x00012
    43a8:	0e 9d       	cmp	r13,	r14	;
    43aa:	e1 2f       	jc	$-60     	;abs 0x436e
    43ac:	04 4d       	mov	r13,	r4	;
    43ae:	04 8e       	sub	r14,	r4	;

000043b0 <.L46>:
    43b0:	06 95       	cmp	r5,	r6	;
    43b2:	e0 2f       	jc	$-62     	;abs 0x4374
    43b4:	1a 53       	inc	r10		;

000043b6 <.L48>:
    43b6:	04 97       	cmp	r7,	r4	;
    43b8:	df 2f       	jc	$-64     	;abs 0x4378
    43ba:	1a 53       	inc	r10		;
    43bc:	de 3f       	jmp	$-66     	;abs 0x437a

000043be <.L54>:
    43be:	5c 43       	mov.b	#1,	r12	;r3 As==01
    43c0:	0b 9a       	cmp	r10,	r11	;
    43c2:	01 38       	jl	$+4      	;abs 0x43c6
    43c4:	4c 43       	clr.b	r12		;

000043c6 <.L52>:
    43c6:	21 53       	incd	r1		;
    43c8:	34 41       	pop	r4		;
    43ca:	35 41       	pop	r5		;
    43cc:	36 41       	pop	r6		;
    43ce:	37 41       	pop	r7		;
    43d0:	3a 41       	pop	r10		;
    43d2:	30 41       	ret			

000043d4 <record_stats>:
    43d4:	9c 53 00 00 	inc	0(r12)		;
    43d8:	0d 93       	cmp	#0,	r13	;r3 As==00
    43da:	05 24       	jz	$+12     	;abs 0x43e6
    43dc:	1d 93       	cmp	#1,	r13	;r3 As==01
    43de:	02 20       	jnz	$+6      	;abs 0x43e4
    43e0:	9c 53 02 00 	inc	2(r12)		;

000043e4 <.L55>:
    43e4:	30 41       	ret			

000043e6 <.L56>:
    43e6:	9c 53 04 00 	inc	4(r12)		;
    43ea:	fc 3f       	jmp	$-6      	;abs 0x43e4

000043ec <print_stats>:
    43ec:	0a 12       	push	r10		;
    43ee:	07 12       	push	r7		;
    43f0:	06 12       	push	r6		;
    43f2:	05 12       	push	r5		;
    43f4:	04 12       	push	r4		;
    43f6:	21 82       	sub	#4,	r1	;r2 As==10
    43f8:	0a 4c       	mov	r12,	r10	;
    43fa:	16 4c 04 00 	mov	4(r12),	r6	;
    43fe:	07 46       	mov	r6,	r7	;
    4400:	07 57       	rla	r7		;
    4402:	07 56       	add	r6,	r7	;
    4404:	0c 47       	mov	r7,	r12	;
    4406:	b0 12 6a 46 	call	#18026		;#0x466a
    440a:	0c 57       	add	r7,	r12	;
    440c:	35 40 46 46 	mov	#17990,	r5	;#0x4646
    4410:	2d 4a       	mov	@r10,	r13	;
    4412:	0c 56       	add	r6,	r12	;
    4414:	85 12       	call	r5		;
    4416:	04 4c       	mov	r12,	r4	;
    4418:	17 4a 02 00 	mov	2(r10),	r7	;
    441c:	0c 47       	mov	r7,	r12	;
    441e:	0c 5c       	rla	r12		;
    4420:	0c 57       	add	r7,	r12	;
    4422:	81 4c 00 00 	mov	r12,	0(r1)	;
    4426:	b0 12 6a 46 	call	#18026		;#0x466a
    442a:	2c 51       	add	@r1,	r12	;
    442c:	2d 4a       	mov	@r10,	r13	;
    442e:	0c 57       	add	r7,	r12	;
    4430:	85 12       	call	r5		;
    4432:	05 4c       	mov	r12,	r5	;
    4434:	07 56       	add	r6,	r7	;
    4436:	81 47 00 00 	mov	r7,	0(r1)	;
    443a:	37 40 2e 40 	mov	#16430,	r7	;#0x402e
    443e:	0c 46       	mov	r6,	r12	;
    4440:	0d 43       	clr	r13		;
    4442:	87 12       	call	r7		;
    4444:	0c 44       	mov	r4,	r12	;
    4446:	0d 43       	clr	r13		;
    4448:	87 12       	call	r7		;
    444a:	1e 4a 02 00 	mov	2(r10),	r14	;
    444e:	0c 4e       	mov	r14,	r12	;
    4450:	0d 43       	clr	r13		;
    4452:	87 12       	call	r7		;
    4454:	0c 45       	mov	r5,	r12	;
    4456:	0d 43       	clr	r13		;
    4458:	87 12       	call	r7		;
    445a:	2a 4a       	mov	@r10,	r10	;
    445c:	0c 4a       	mov	r10,	r12	;
    445e:	0d 43       	clr	r13		;
    4460:	87 12       	call	r7		;
    4462:	2e 41       	mov	@r1,	r14	;
    4464:	0c 4e       	mov	r14,	r12	;
    4466:	0d 43       	clr	r13		;
    4468:	87 12       	call	r7		;
    446a:	81 44 02 00 	mov	r4,	2(r1)	;
    446e:	81 45 02 00 	mov	r5,	2(r1)	;
    4472:	a1 41 02 00 	mov	@r1,	2(r1)	;
    4476:	1c 41 02 00 	mov	2(r1),	r12	;
    447a:	21 52       	add	#4,	r1	;r2 As==10
    447c:	34 41       	pop	r4		;
    447e:	35 41       	pop	r5		;
    4480:	36 41       	pop	r6		;
    4482:	37 41       	pop	r7		;
    4484:	3a 41       	pop	r10		;
    4486:	30 41       	ret			

00004488 <warmup_sensor>:
    4488:	0a 12       	push	r10		;
    448a:	21 82       	sub	#4,	r1	;r2 As==10
    448c:	7a 40 03 00 	mov.b	#3,	r10	;

00004490 <.L60>:
    4490:	0d 41       	mov	r1,	r13	;
    4492:	1d 53       	inc	r13		;
    4494:	1c 42 02 02 	mov	&0x0202,r12	;0x0202
    4498:	b0 12 cc 40 	call	#16588		;#0x40cc
    449c:	92 53 02 02 	inc	&0x0202		;
    44a0:	82 63 04 02 	adc	&0x0204		;
    44a4:	3a 53       	add	#-1,	r10	;r3 As==11
    44a6:	0a 93       	cmp	#0,	r10	;r3 As==00
    44a8:	f3 23       	jnz	$-24     	;abs 0x4490
    44aa:	21 52       	add	#4,	r1	;r2 As==10
    44ac:	3a 41       	pop	r10		;
    44ae:	30 41       	ret			

000044b0 <train>:
    44b0:	0a 12       	push	r10		;
    44b2:	07 12       	push	r7		;
    44b4:	31 80 0e 00 	sub	#14,	r1	;#0x000e
    44b8:	07 4c       	mov	r12,	r7	;
    44ba:	b0 12 88 44 	call	#17544		;#0x4488
    44be:	0a 47       	mov	r7,	r10	;
    44c0:	37 50 10 00 	add	#16,	r7	;#0x0010

000044c4 <.L63>:
    44c4:	0c 41       	mov	r1,	r12	;
    44c6:	3c 50 05 00 	add	#5,	r12	;
    44ca:	b0 12 28 41 	call	#16680		;#0x4128
    44ce:	0c 41       	mov	r1,	r12	;
    44d0:	3c 50 05 00 	add	#5,	r12	;
    44d4:	b0 12 6c 41 	call	#16748		;#0x416c
    44d8:	0d 41       	mov	r1,	r13	;
    44da:	3d 50 05 00 	add	#5,	r13	;
    44de:	0c 41       	mov	r1,	r12	;
    44e0:	b0 12 da 41 	call	#16858		;#0x41da
    44e4:	aa 41 00 00 	mov	@r1,	0(r10)	;
    44e8:	9a 41 02 00 	mov	2(r1),	2(r10)	;
    44ec:	02 00 
    44ee:	2a 52       	add	#4,	r10	;r2 As==10
    44f0:	0a 97       	cmp	r7,	r10	;
    44f2:	e8 23       	jnz	$-46     	;abs 0x44c4
    44f4:	31 50 0e 00 	add	#14,	r1	;#0x000e
    44f8:	37 41       	pop	r7		;
    44fa:	3a 41       	pop	r10		;
    44fc:	30 41       	ret			

000044fe <recognize>:
    44fe:	0a 12       	push	r10		;
    4500:	07 12       	push	r7		;
    4502:	31 80 14 00 	sub	#20,	r1	;#0x0014
    4506:	07 4c       	mov	r12,	r7	;
    4508:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    450c:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    4510:	81 43 10 00 	mov	#0,	16(r1)	;r3 As==00, 0x0010
    4514:	6a 42       	mov.b	#4,	r10	;r2 As==10

00004516 <.L66>:
    4516:	0c 41       	mov	r1,	r12	;
    4518:	3c 50 05 00 	add	#5,	r12	;
    451c:	b0 12 28 41 	call	#16680		;#0x4128
    4520:	0c 41       	mov	r1,	r12	;
    4522:	3c 50 05 00 	add	#5,	r12	;
    4526:	b0 12 6c 41 	call	#16748		;#0x416c
    452a:	0d 41       	mov	r1,	r13	;
    452c:	3d 50 05 00 	add	#5,	r13	;
    4530:	0c 41       	mov	r1,	r12	;
    4532:	b0 12 da 41 	call	#16858		;#0x41da
    4536:	0d 47       	mov	r7,	r13	;
    4538:	0c 41       	mov	r1,	r12	;
    453a:	b0 12 3a 43 	call	#17210		;#0x433a
    453e:	0d 4c       	mov	r12,	r13	;
    4540:	0c 41       	mov	r1,	r12	;
    4542:	3c 50 0e 00 	add	#14,	r12	;#0x000e
    4546:	b0 12 d4 43 	call	#17364		;#0x43d4
    454a:	3a 53       	add	#-1,	r10	;r3 As==11
    454c:	0a 93       	cmp	#0,	r10	;r3 As==00
    454e:	e3 23       	jnz	$-56     	;abs 0x4516
    4550:	0c 41       	mov	r1,	r12	;
    4552:	3c 50 0e 00 	add	#14,	r12	;#0x000e
    4556:	b0 12 ec 43 	call	#17388		;#0x43ec
    455a:	31 50 14 00 	add	#20,	r1	;#0x0014
    455e:	37 41       	pop	r7		;
    4560:	3a 41       	pop	r10		;
    4562:	30 41       	ret			

00004564 <select_mode>:
    4564:	1e 42 06 02 	mov	&0x0206,r14	;0x0206
    4568:	1e 53       	inc	r14		;
    456a:	82 4e 06 02 	mov	r14,	&0x0206	;
    456e:	6d 43       	mov.b	#2,	r13	;r3 As==10
    4570:	0d 9e       	cmp	r14,	r13	;
    4572:	01 28       	jnc	$+4      	;abs 0x4576
    4574:	5d 43       	mov.b	#1,	r13	;r3 As==01

00004576 <.L69>:
    4576:	6f 42       	mov.b	#4,	r15	;r2 As==10
    4578:	0f 9e       	cmp	r14,	r15	;
    457a:	0a 28       	jnc	$+22     	;abs 0x4590
    457c:	cc 9d 00 00 	cmp.b	r13,	0(r12)	;
    4580:	0c 20       	jnz	$+26     	;abs 0x459a
    4582:	7d 40 03 00 	mov.b	#3,	r13	;
    4586:	0b 3c       	jmp	$+24     	;abs 0x459e

00004588 <.L75>:
    4588:	d2 43 00 02 	mov.b	#1,	&0x0200	;r3 As==01
    458c:	4c 43       	clr.b	r12		;
    458e:	08 3c       	jmp	$+18     	;abs 0x45a0

00004590 <.L70>:
    4590:	7d 40 06 00 	mov.b	#6,	r13	;
    4594:	0d 9e       	cmp	r14,	r13	;
    4596:	f8 2b       	jnc	$-14     	;abs 0x4588
    4598:	4d 43       	clr.b	r13		;

0000459a <.L74>:
    459a:	cc 4d 00 00 	mov.b	r13,	0(r12)	;

0000459e <.L73>:
    459e:	0c 4d       	mov	r13,	r12	;

000045a0 <.L68>:
    45a0:	30 41       	ret			

000045a2 <benchmark_main>:
    45a2:	31 80 22 00 	sub	#34,	r1	;#0x0022
    45a6:	f1 40 03 00 	mov.b	#3,	33(r1)	; 0x0021
    45aa:	21 00 
    45ac:	82 43 06 02 	mov	#0,	&0x0206	;r3 As==00
    45b0:	b0 12 24 40 	call	#16420		;#0x4024
    45b4:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    45b8:	82 4c 02 02 	mov	r12,	&0x0202	;
    45bc:	82 43 04 02 	mov	#0,	&0x0204	;r3 As==00
    45c0:	c2 43 00 02 	mov.b	#0,	&0x0200	;r3 As==00
    45c4:	03 3c       	jmp	$+8      	;abs 0x45cc

000045c6 <.L83>:
    45c6:	0c 41       	mov	r1,	r12	;
    45c8:	b0 12 b0 44 	call	#17584		;#0x44b0

000045cc <.L85>:
    45cc:	c2 93 00 02 	cmp.b	#0,	&0x0200	;r3 As==00
    45d0:	18 20       	jnz	$+50     	;abs 0x4602
    45d2:	0c 41       	mov	r1,	r12	;
    45d4:	3c 50 21 00 	add	#33,	r12	;#0x0021
    45d8:	b0 12 64 45 	call	#17764		;#0x4564
    45dc:	c2 93 00 02 	cmp.b	#0,	&0x0200	;r3 As==00
    45e0:	10 20       	jnz	$+34     	;abs 0x4602
    45e2:	1c 93       	cmp	#1,	r12	;r3 As==01
    45e4:	08 24       	jz	$+18     	;abs 0x45f6
    45e6:	2c 93       	cmp	#2,	r12	;r3 As==10
    45e8:	ee 27       	jz	$-34     	;abs 0x45c6
    45ea:	0c 93       	cmp	#0,	r12	;r3 As==00
    45ec:	ef 23       	jnz	$-32     	;abs 0x45cc
    45ee:	0c 41       	mov	r1,	r12	;
    45f0:	b0 12 fe 44 	call	#17662		;#0x44fe
    45f4:	eb 3f       	jmp	$-40     	;abs 0x45cc

000045f6 <.L82>:
    45f6:	0c 41       	mov	r1,	r12	;
    45f8:	3c 50 10 00 	add	#16,	r12	;#0x0010
    45fc:	b0 12 b0 44 	call	#17584		;#0x44b0
    4600:	e5 3f       	jmp	$-52     	;abs 0x45cc

00004602 <.L81>:
    4602:	4c 43       	clr.b	r12		;
    4604:	31 50 22 00 	add	#34,	r1	;#0x0022
    4608:	30 41       	ret			

0000460a <udivmodhi4>:
    460a:	0f 4c       	mov	r12,	r15	;

0000460c <.LVL1>:
    460c:	7c 40 11 00 	mov.b	#17,	r12	;#0x0011

00004610 <.LVL2>:
    4610:	5b 43       	mov.b	#1,	r11	;r3 As==01

00004612 <.L2>:
    4612:	0d 9f       	cmp	r15,	r13	;
    4614:	05 2c       	jc	$+12     	;abs 0x4620
    4616:	3c 53       	add	#-1,	r12	;r3 As==11

00004618 <.Loc.38.1>:
    4618:	0c 93       	cmp	#0,	r12	;r3 As==00
    461a:	05 24       	jz	$+12     	;abs 0x4626

0000461c <.Loc.38.1>:
    461c:	0d 93       	cmp	#0,	r13	;r3 As==00
    461e:	07 34       	jge	$+16     	;abs 0x462e

00004620 <.L10>:
    4620:	4c 43       	clr.b	r12		;

00004622 <.L6>:
    4622:	0b 93       	cmp	#0,	r11	;r3 As==00
    4624:	07 20       	jnz	$+16     	;abs 0x4634

00004626 <.L4>:
    4626:	0e 93       	cmp	#0,	r14	;r3 As==00
    4628:	01 24       	jz	$+4      	;abs 0x462c
    462a:	0c 4f       	mov	r15,	r12	;

0000462c <.L1>:
    462c:	30 41       	ret			

0000462e <.L5>:
    462e:	0d 5d       	rla	r13		;

00004630 <.Loc.41.1>:
    4630:	0b 5b       	rla	r11		;
    4632:	ef 3f       	jmp	$-32     	;abs 0x4612

00004634 <.L8>:
    4634:	0f 9d       	cmp	r13,	r15	;
    4636:	02 28       	jnc	$+6      	;abs 0x463c

00004638 <.Loc.47.1>:
    4638:	0f 8d       	sub	r13,	r15	;

0000463a <.Loc.48.1>:
    463a:	0c db       	bis	r11,	r12	;

0000463c <.L7>:
    463c:	12 c3       	clrc			
    463e:	0b 10       	rrc	r11		;

00004640 <.Loc.51.1>:
    4640:	12 c3       	clrc			
    4642:	0d 10       	rrc	r13		;
    4644:	ee 3f       	jmp	$-34     	;abs 0x4622

00004646 <__mspabi_divu>:
    4646:	4e 43       	clr.b	r14		;
    4648:	
0000464a <L0^A>:
    464a:	0a 46       	mov	r6,	r10	;

0000464c <.LVL35>:
    464c:	30 41       	ret			

0000464e <__mspabi_remu>:
    464e:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4650:	b0 12 0a 46 	call	#17930		;#0x460a

00004654 <.LVL37>:
    4654:	30 41       	ret			

00004656 <__mspabi_slli_15>:
    4656:	0c 5c       	rla	r12		;

00004658 <__mspabi_slli_14>:
    4658:	0c 5c       	rla	r12		;

0000465a <__mspabi_slli_13>:
    465a:	0c 5c       	rla	r12		;

0000465c <__mspabi_slli_12>:
    465c:	0c 5c       	rla	r12		;

0000465e <__mspabi_slli_11>:
    465e:	0c 5c       	rla	r12		;

00004660 <__mspabi_slli_10>:
    4660:	0c 5c       	rla	r12		;

00004662 <__mspabi_slli_9>:
    4662:	0c 5c       	rla	r12		;

00004664 <__mspabi_slli_8>:
    4664:	0c 5c       	rla	r12		;

00004666 <__mspabi_slli_7>:
    4666:	0c 5c       	rla	r12		;

00004668 <__mspabi_slli_6>:
    4668:	0c 5c       	rla	r12		;

0000466a <__mspabi_slli_5>:
    466a:	0c 5c       	rla	r12		;

0000466c <__mspabi_slli_4>:
    466c:	0c 5c       	rla	r12		;

0000466e <__mspabi_slli_3>:
    466e:	0c 5c       	rla	r12		;

00004670 <__mspabi_slli_2>:
    4670:	0c 5c       	rla	r12		;

00004672 <__mspabi_slli_1>:
    4672:	0c 5c       	rla	r12		;
    4674:	30 41       	ret			

00004676 <__mspabi_mpyi>:
    4676:	0a 12       	push	r10		;

00004678 <.LCFI0>:
    4678:	0e 4c       	mov	r12,	r14	;

0000467a <.LVL1>:
    467a:	4f 43       	clr.b	r15		;

0000467c <.Loc.11.1>:
    467c:	0d 93       	cmp	#0,	r13	;r3 As==00
    467e:	04 34       	jge	$+10     	;abs 0x4688

00004680 <.Loc.13.1>:
    4680:	4c 43       	clr.b	r12		;

00004682 <.LVL2>:
    4682:	0c 8d       	sub	r13,	r12	;
    4684:	0d 4c       	mov	r12,	r13	;

00004686 <.LVL3>:
    4686:	5f 43       	mov.b	#1,	r15	;r3 As==01

00004688 <.L2>:
    4688:	7a 40 11 00 	mov.b	#17,	r10	;#0x0011

0000468c <.Loc.9.1>:
    468c:	4c 43       	clr.b	r12		;

0000468e <.L3>:
    468e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4690:	04 20       	jnz	$+10     	;abs 0x469a

00004692 <.L9>:
    4692:	0f 93       	cmp	#0,	r15	;r3 As==00
    4694:	0d 20       	jnz	$+28     	;abs 0x46b0

00004696 <.L1>:
    4696:	3a 41       	pop	r10		;

00004698 <.LCFI1>:
    4698:	30 41       	ret			

0000469a <.L5>:
    469a:	4b 4a       	mov.b	r10,	r11	;
    469c:	7b 53       	add.b	#-1,	r11	;r3 As==11
    469e:	4a 4b       	mov.b	r11,	r10	;

000046a0 <.LVL9>:
    46a0:	4b 93       	cmp.b	#0,	r11	;r3 As==00
    46a2:	f7 27       	jz	$-16     	;abs 0x4692

000046a4 <.Loc.19.1>:
    46a4:	1d b3       	bit	#1,	r13	;r3 As==01
    46a6:	01 24       	jz	$+4      	;abs 0x46aa

000046a8 <.Loc.20.1>:
    46a8:	0c 5e       	add	r14,	r12	;

000046aa <.L4>:
    46aa:	0e 5e       	rla	r14		;

000046ac <.Loc.22.1>:
    46ac:	0d 11       	rra	r13		;

000046ae <.Loc.17.1>:
    46ae:	ef 3f       	jmp	$-32     	;abs 0x468e

000046b0 <.L6>:
    46b0:	4d 43       	clr.b	r13		;

000046b2 <.LVL13>:
    46b2:	0d 8c       	sub	r12,	r13	;
    46b4:	0c 4d       	mov	r13,	r12	;

000046b6 <.LVL14>:
    46b6:	ef 3f       	jmp	$-32     	;abs 0x4696
