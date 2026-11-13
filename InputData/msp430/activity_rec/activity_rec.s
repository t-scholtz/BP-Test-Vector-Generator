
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
    4038:	b0 12 a4 46 	call	#18084		;#0x46a4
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
    40d4:	36 40 90 47 	mov	#18320,	r6	;#0x4790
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
    412c:	06 12       	push	r6		;
    412e:	21 82       	sub	#4,	r1	;r2 As==10
    4130:	0a 4c       	mov	r12,	r10	;
    4132:	06 4c       	mov	r12,	r6	;
    4134:	36 50 09 00 	add	#9,	r6	;

00004138 <.L12>:
    4138:	0d 41       	mov	r1,	r13	;
    413a:	1d 53       	inc	r13		;
    413c:	1c 42 02 02 	mov	&0x0202,r12	;0x0202
    4140:	b0 12 cc 40 	call	#16588		;#0x40cc
    4144:	92 53 02 02 	inc	&0x0202		;
    4148:	82 63 04 02 	adc	&0x0204		;
    414c:	5c 41 01 00 	mov.b	1(r1),	r12	;
    4150:	8c 11       	sxt	r12		;
    4152:	37 40 2e 40 	mov	#16430,	r7	;#0x402e
    4156:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    415a:	0d 7d       	subc	r13,	r13	;
    415c:	3d e3       	inv	r13		;
    415e:	87 12       	call	r7		;
    4160:	5c 41 02 00 	mov.b	2(r1),	r12	;
    4164:	8c 11       	sxt	r12		;
    4166:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    416a:	0d 7d       	subc	r13,	r13	;
    416c:	3d e3       	inv	r13		;
    416e:	87 12       	call	r7		;
    4170:	5c 41 03 00 	mov.b	3(r1),	r12	;
    4174:	8c 11       	sxt	r12		;
    4176:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    417a:	0d 7d       	subc	r13,	r13	;
    417c:	3d e3       	inv	r13		;
    417e:	87 12       	call	r7		;
    4180:	da 41 01 00 	mov.b	1(r1),	0(r10)	;
    4184:	00 00 
    4186:	da 41 02 00 	mov.b	2(r1),	1(r10)	;
    418a:	01 00 
    418c:	da 41 03 00 	mov.b	3(r1),	2(r10)	;
    4190:	02 00 
    4192:	3a 50 03 00 	add	#3,	r10	;
    4196:	0a 96       	cmp	r6,	r10	;
    4198:	cf 23       	jnz	$-96     	;abs 0x4138
    419a:	21 52       	add	#4,	r1	;r2 As==10
    419c:	36 41       	pop	r6		;
    419e:	37 41       	pop	r7		;
    41a0:	3a 41       	pop	r10		;
    41a2:	30 41       	ret			

000041a4 <transform>:
    41a4:	0a 12       	push	r10		;
    41a6:	07 12       	push	r7		;
    41a8:	06 12       	push	r6		;
    41aa:	05 12       	push	r5		;
    41ac:	05 4c       	mov	r12,	r5	;
    41ae:	7c 40 54 00 	mov.b	#84,	r12	;#0x0054
    41b2:	4d 43       	clr.b	r13		;
    41b4:	b0 12 2e 40 	call	#16430		;#0x402e
    41b8:	07 45       	mov	r5,	r7	;
    41ba:	35 50 09 00 	add	#9,	r5	;
    41be:	40 3c       	jmp	$+130    	;abs 0x4240

000041c0 <.L15>:
    41c0:	36 40 2e 40 	mov	#16430,	r6	;#0x402e
    41c4:	7c 40 54 00 	mov.b	#84,	r12	;#0x0054
    41c8:	4d 43       	clr.b	r13		;
    41ca:	86 12       	call	r6		;
    41cc:	6c 4a       	mov.b	@r10,	r12	;
    41ce:	8c 11       	sxt	r12		;
    41d0:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    41d4:	0d 7d       	subc	r13,	r13	;
    41d6:	3d e3       	inv	r13		;
    41d8:	86 12       	call	r6		;
    41da:	5c 4a 01 00 	mov.b	1(r10),	r12	;
    41de:	8c 11       	sxt	r12		;
    41e0:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    41e4:	0d 7d       	subc	r13,	r13	;
    41e6:	3d e3       	inv	r13		;
    41e8:	86 12       	call	r6		;
    41ea:	5c 4a 02 00 	mov.b	2(r10),	r12	;
    41ee:	8c 11       	sxt	r12		;
    41f0:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    41f4:	0d 7d       	subc	r13,	r13	;
    41f6:	3d e3       	inv	r13		;
    41f8:	86 12       	call	r6		;
    41fa:	6c 4a       	mov.b	@r10,	r12	;
    41fc:	8c 11       	sxt	r12		;
    41fe:	7d 40 0a 00 	mov.b	#10,	r13	;#0x000a
    4202:	6d 9a       	cmp.b	@r10,	r13	;
    4204:	01 38       	jl	$+4      	;abs 0x4208
    4206:	4c 43       	clr.b	r12		;

00004208 <.L17>:
    4208:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    420c:	5c 4a 01 00 	mov.b	1(r10),	r12	;
    4210:	8c 11       	sxt	r12		;
    4212:	7d 40 0a 00 	mov.b	#10,	r13	;#0x000a
    4216:	5d 9a 01 00 	cmp.b	1(r10),	r13	;
    421a:	01 38       	jl	$+4      	;abs 0x421e
    421c:	4c 43       	clr.b	r12		;

0000421e <.L18>:
    421e:	ca 4c 01 00 	mov.b	r12,	1(r10)	;
    4222:	5c 4a 02 00 	mov.b	2(r10),	r12	;
    4226:	8c 11       	sxt	r12		;
    4228:	7d 40 0a 00 	mov.b	#10,	r13	;#0x000a
    422c:	5d 9a 02 00 	cmp.b	2(r10),	r13	;
    4230:	01 38       	jl	$+4      	;abs 0x4234
    4232:	4c 43       	clr.b	r12		;

00004234 <.L19>:
    4234:	ca 4c 02 00 	mov.b	r12,	2(r10)	;

00004238 <.L16>:
    4238:	37 50 03 00 	add	#3,	r7	;
    423c:	07 95       	cmp	r5,	r7	;
    423e:	0c 24       	jz	$+26     	;abs 0x4258

00004240 <.L20>:
    4240:	0a 47       	mov	r7,	r10	;
    4242:	7c 40 09 00 	mov.b	#9,	r12	;
    4246:	6c 97       	cmp.b	@r7,	r12	;
    4248:	bb 37       	jge	$-136    	;abs 0x41c0
    424a:	5c 97 01 00 	cmp.b	1(r7),	r12	;
    424e:	b8 37       	jge	$-142    	;abs 0x41c0
    4250:	5c 97 02 00 	cmp.b	2(r7),	r12	;
    4254:	f1 3b       	jl	$-28     	;abs 0x4238
    4256:	b4 3f       	jmp	$-150    	;abs 0x41c0

00004258 <.L25>:
    4258:	35 41       	pop	r5		;
    425a:	36 41       	pop	r6		;
    425c:	37 41       	pop	r7		;
    425e:	3a 41       	pop	r10		;
    4260:	30 41       	ret			

00004262 <featurize>:
    4262:	0a 12       	push	r10		;
    4264:	07 12       	push	r7		;
    4266:	06 12       	push	r6		;
    4268:	05 12       	push	r5		;
    426a:	04 12       	push	r4		;
    426c:	31 80 0a 00 	sub	#10,	r1	;#0x000a
    4270:	81 4c 06 00 	mov	r12,	6(r1)	;
    4274:	0b 4d       	mov	r13,	r11	;
    4276:	3b 50 09 00 	add	#9,	r11	;
    427a:	0e 4d       	mov	r13,	r14	;
    427c:	4f 43       	clr.b	r15		;
    427e:	4a 43       	clr.b	r10		;
    4280:	4c 43       	clr.b	r12		;

00004282 <.L27>:
    4282:	6c 5e       	add.b	@r14,	r12	;
    4284:	8c 11       	sxt	r12		;
    4286:	5a 5e 01 00 	add.b	1(r14),	r10	;
    428a:	8a 11       	sxt	r10		;
    428c:	5f 5e 02 00 	add.b	2(r14),	r15	;
    4290:	8f 11       	sxt	r15		;
    4292:	3e 50 03 00 	add	#3,	r14	;
    4296:	0e 9b       	cmp	r11,	r14	;
    4298:	f4 23       	jnz	$-22     	;abs 0x4282
    429a:	0c 11       	rra	r12		;
    429c:	0c 11       	rra	r12		;
    429e:	04 4a       	mov	r10,	r4	;
    42a0:	04 11       	rra	r4		;
    42a2:	04 11       	rra	r4		;
    42a4:	0f 11       	rra	r15		;
    42a6:	0f 11       	rra	r15		;
    42a8:	81 4f 02 00 	mov	r15,	2(r1)	;
    42ac:	4a 43       	clr.b	r10		;
    42ae:	47 43       	clr.b	r7		;
    42b0:	46 43       	clr.b	r6		;
    42b2:	c1 4c 04 00 	mov.b	r12,	4(r1)	;
    42b6:	c1 44 08 00 	mov.b	r4,	8(r1)	;
    42ba:	c1 4f 09 00 	mov.b	r15,	9(r1)	;
    42be:	15 3c       	jmp	$+44     	;abs 0x42ea

000042c0 <.L28>:
    42c0:	4f 4c       	mov.b	r12,	r15	;
    42c2:	4f 85       	sub.b	r5,	r15	;
    42c4:	3f f0 ff 00 	and	#255,	r15	;#0x00ff
    42c8:	1c 3c       	jmp	$+58     	;abs 0x4302

000042ca <.L30>:
    42ca:	4f 44       	mov.b	r4,	r15	;
    42cc:	4f 85       	sub.b	r5,	r15	;
    42ce:	3f f0 ff 00 	and	#255,	r15	;#0x00ff
    42d2:	28 3c       	jmp	$+82     	;abs 0x4324

000042d4 <.L32>:
    42d4:	1e 41 02 00 	mov	2(r1),	r14	;
    42d8:	4e 8f       	sub.b	r15,	r14	;
    42da:	3e f0 ff 00 	and	#255,	r14	;#0x00ff

000042de <.L33>:
    42de:	4a 5e       	add.b	r14,	r10	;
    42e0:	8a 11       	sxt	r10		;
    42e2:	3d 50 03 00 	add	#3,	r13	;
    42e6:	0d 9b       	cmp	r11,	r13	;
    42e8:	30 24       	jz	$+98     	;abs 0x434a

000042ea <.L34>:
    42ea:	36 f0 ff 00 	and	#255,	r6	;#0x00ff
    42ee:	0e 4d       	mov	r13,	r14	;
    42f0:	65 4d       	mov.b	@r13,	r5	;
    42f2:	85 11       	sxt	r5		;
    42f4:	e1 9d 04 00 	cmp.b	@r13,	4(r1)	;
    42f8:	e3 37       	jge	$-56     	;abs 0x42c0
    42fa:	4f 45       	mov.b	r5,	r15	;
    42fc:	4f 8c       	sub.b	r12,	r15	;
    42fe:	3f f0 ff 00 	and	#255,	r15	;#0x00ff

00004302 <.L29>:
    4302:	46 5f       	add.b	r15,	r6	;
    4304:	86 11       	sxt	r6		;
    4306:	37 f0 ff 00 	and	#255,	r7	;#0x00ff
    430a:	81 47 00 00 	mov	r7,	0(r1)	;
    430e:	55 4e 01 00 	mov.b	1(r14),	r5	;
    4312:	85 11       	sxt	r5		;
    4314:	d1 9e 01 00 	cmp.b	1(r14),	8(r1)	;
    4318:	08 00 
    431a:	d7 37       	jge	$-80     	;abs 0x42ca
    431c:	4f 45       	mov.b	r5,	r15	;
    431e:	4f 84       	sub.b	r4,	r15	;
    4320:	3f f0 ff 00 	and	#255,	r15	;#0x00ff

00004324 <.L31>:
    4324:	27 41       	mov	@r1,	r7	;
    4326:	47 5f       	add.b	r15,	r7	;
    4328:	87 11       	sxt	r7		;
    432a:	3a f0 ff 00 	and	#255,	r10	;#0x00ff
    432e:	5f 4e 02 00 	mov.b	2(r14),	r15	;
    4332:	8f 11       	sxt	r15		;
    4334:	d1 9e 02 00 	cmp.b	2(r14),	9(r1)	;
    4338:	09 00 
    433a:	cc 37       	jge	$-102    	;abs 0x42d4
    433c:	4e 4f       	mov.b	r15,	r14	;
    433e:	15 41 02 00 	mov	2(r1),	r5	;
    4342:	4e 85       	sub.b	r5,	r14	;
    4344:	3e f0 ff 00 	and	#255,	r14	;#0x00ff
    4348:	ca 3f       	jmp	$-106    	;abs 0x42de

0000434a <.L37>:
    434a:	06 11       	rra	r6		;
    434c:	06 11       	rra	r6		;
    434e:	07 11       	rra	r7		;
    4350:	07 11       	rra	r7		;
    4352:	81 47 04 00 	mov	r7,	4(r1)	;
    4356:	0a 11       	rra	r10		;
    4358:	0a 11       	rra	r10		;
    435a:	35 40 b8 47 	mov	#18360,	r5	;#0x47b8
    435e:	0d 4c       	mov	r12,	r13	;
    4360:	85 12       	call	r5		;
    4362:	07 4c       	mov	r12,	r7	;
    4364:	0d 44       	mov	r4,	r13	;
    4366:	0c 44       	mov	r4,	r12	;
    4368:	85 12       	call	r5		;
    436a:	07 5c       	add	r12,	r7	;
    436c:	1d 41 02 00 	mov	2(r1),	r13	;
    4370:	0c 4d       	mov	r13,	r12	;
    4372:	85 12       	call	r5		;
    4374:	34 40 40 40 	mov	#16448,	r4	;#0x4040
    4378:	0c 57       	add	r7,	r12	;
    437a:	84 12       	call	r4		;
    437c:	07 4c       	mov	r12,	r7	;
    437e:	1c 41 06 00 	mov	6(r1),	r12	;
    4382:	8c 47 00 00 	mov	r7,	0(r12)	;
    4386:	0d 46       	mov	r6,	r13	;
    4388:	0c 46       	mov	r6,	r12	;
    438a:	85 12       	call	r5		;
    438c:	06 4c       	mov	r12,	r6	;
    438e:	1d 41 04 00 	mov	4(r1),	r13	;
    4392:	0c 4d       	mov	r13,	r12	;
    4394:	85 12       	call	r5		;
    4396:	06 5c       	add	r12,	r6	;
    4398:	0d 4a       	mov	r10,	r13	;
    439a:	0c 4a       	mov	r10,	r12	;
    439c:	85 12       	call	r5		;
    439e:	0c 56       	add	r6,	r12	;
    43a0:	84 12       	call	r4		;
    43a2:	15 41 06 00 	mov	6(r1),	r5	;
    43a6:	85 4c 02 00 	mov	r12,	2(r5)	;
    43aa:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    43ae:	0c 47       	mov	r7,	r12	;
    43b0:	0d 43       	clr	r13		;
    43b2:	8a 12       	call	r10		;
    43b4:	17 45 02 00 	mov	2(r5),	r7	;
    43b8:	0c 47       	mov	r7,	r12	;
    43ba:	0d 43       	clr	r13		;
    43bc:	8a 12       	call	r10		;
    43be:	31 50 0a 00 	add	#10,	r1	;#0x000a
    43c2:	34 41       	pop	r4		;
    43c4:	35 41       	pop	r5		;
    43c6:	36 41       	pop	r6		;
    43c8:	37 41       	pop	r7		;
    43ca:	3a 41       	pop	r10		;
    43cc:	30 41       	ret			

000043ce <classify>:
    43ce:	0a 12       	push	r10		;
    43d0:	07 12       	push	r7		;
    43d2:	06 12       	push	r6		;
    43d4:	05 12       	push	r5		;
    43d6:	04 12       	push	r4		;
    43d8:	21 83       	decd	r1		;
    43da:	2f 4c       	mov	@r12,	r15	;
    43dc:	1e 4c 02 00 	mov	2(r12),	r14	;
    43e0:	0c 4d       	mov	r13,	r12	;
    43e2:	3d 50 0c 00 	add	#12,	r13	;#0x000c
    43e6:	81 4d 00 00 	mov	r13,	0(r1)	;
    43ea:	4b 43       	clr.b	r11		;
    43ec:	4a 43       	clr.b	r10		;
    43ee:	12 3c       	jmp	$+38     	;abs 0x4414

000043f0 <.L39>:
    43f0:	05 4f       	mov	r15,	r5	;
    43f2:	05 87       	sub	r7,	r5	;
    43f4:	15 3c       	jmp	$+44     	;abs 0x4420

000043f6 <.L41>:
    43f6:	07 4e       	mov	r14,	r7	;
    43f8:	07 86       	sub	r6,	r7	;
    43fa:	18 3c       	jmp	$+50     	;abs 0x442c

000043fc <.L43>:
    43fc:	06 4f       	mov	r15,	r6	;
    43fe:	06 84       	sub	r4,	r6	;
    4400:	1b 3c       	jmp	$+56     	;abs 0x4438

00004402 <.L45>:
    4402:	04 4e       	mov	r14,	r4	;
    4404:	04 8d       	sub	r13,	r4	;
    4406:	1e 3c       	jmp	$+62     	;abs 0x4444

00004408 <.L47>:
    4408:	1b 53       	inc	r11		;
    440a:	1f 3c       	jmp	$+64     	;abs 0x444a

0000440c <.L49>:
    440c:	1b 53       	inc	r11		;

0000440e <.L50>:
    440e:	2c 52       	add	#4,	r12	;r2 As==10
    4410:	2c 91       	cmp	@r1,	r12	;
    4412:	1f 24       	jz	$+64     	;abs 0x4452

00004414 <.L51>:
    4414:	0d 4c       	mov	r12,	r13	;
    4416:	27 4c       	mov	@r12,	r7	;
    4418:	0f 97       	cmp	r7,	r15	;
    441a:	ea 2f       	jc	$-42     	;abs 0x43f0
    441c:	05 47       	mov	r7,	r5	;
    441e:	05 8f       	sub	r15,	r5	;

00004420 <.L40>:
    4420:	16 4d 02 00 	mov	2(r13),	r6	;
    4424:	0e 96       	cmp	r6,	r14	;
    4426:	e7 2f       	jc	$-48     	;abs 0x43f6
    4428:	07 46       	mov	r6,	r7	;
    442a:	07 8e       	sub	r14,	r7	;

0000442c <.L42>:
    442c:	14 4d 0c 00 	mov	12(r13),r4	;0x0000c
    4430:	0f 94       	cmp	r4,	r15	;
    4432:	e4 2f       	jc	$-54     	;abs 0x43fc
    4434:	06 44       	mov	r4,	r6	;
    4436:	06 8f       	sub	r15,	r6	;

00004438 <.L44>:
    4438:	1d 4d 0e 00 	mov	14(r13),r13	;0x0000e
    443c:	0e 9d       	cmp	r13,	r14	;
    443e:	e1 2f       	jc	$-60     	;abs 0x4402
    4440:	04 4d       	mov	r13,	r4	;
    4442:	04 8e       	sub	r14,	r4	;

00004444 <.L46>:
    4444:	06 95       	cmp	r5,	r6	;
    4446:	e0 2f       	jc	$-62     	;abs 0x4408
    4448:	1a 53       	inc	r10		;

0000444a <.L48>:
    444a:	04 97       	cmp	r7,	r4	;
    444c:	df 2f       	jc	$-64     	;abs 0x440c
    444e:	1a 53       	inc	r10		;
    4450:	de 3f       	jmp	$-66     	;abs 0x440e

00004452 <.L54>:
    4452:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4454:	0b 9a       	cmp	r10,	r11	;
    4456:	01 38       	jl	$+4      	;abs 0x445a
    4458:	4c 43       	clr.b	r12		;

0000445a <.L52>:
    445a:	4a 4c       	mov.b	r12,	r10	;
    445c:	0d 43       	clr	r13		;
    445e:	b0 12 2e 40 	call	#16430		;#0x402e
    4462:	0c 4a       	mov	r10,	r12	;
    4464:	21 53       	incd	r1		;
    4466:	34 41       	pop	r4		;
    4468:	35 41       	pop	r5		;
    446a:	36 41       	pop	r6		;
    446c:	37 41       	pop	r7		;
    446e:	3a 41       	pop	r10		;
    4470:	30 41       	ret			

00004472 <record_stats>:
    4472:	9c 53 00 00 	inc	0(r12)		;
    4476:	0d 93       	cmp	#0,	r13	;r3 As==00
    4478:	05 24       	jz	$+12     	;abs 0x4484
    447a:	1d 93       	cmp	#1,	r13	;r3 As==01
    447c:	02 20       	jnz	$+6      	;abs 0x4482
    447e:	9c 53 02 00 	inc	2(r12)		;

00004482 <.L55>:
    4482:	30 41       	ret			

00004484 <.L56>:
    4484:	9c 53 04 00 	inc	4(r12)		;
    4488:	fc 3f       	jmp	$-6      	;abs 0x4482

0000448a <print_stats>:
    448a:	0a 12       	push	r10		;
    448c:	07 12       	push	r7		;
    448e:	06 12       	push	r6		;
    4490:	05 12       	push	r5		;
    4492:	04 12       	push	r4		;
    4494:	21 82       	sub	#4,	r1	;r2 As==10
    4496:	0a 4c       	mov	r12,	r10	;
    4498:	16 4c 04 00 	mov	4(r12),	r6	;
    449c:	07 46       	mov	r6,	r7	;
    449e:	07 57       	rla	r7		;
    44a0:	07 56       	add	r6,	r7	;
    44a2:	0c 47       	mov	r7,	r12	;
    44a4:	b0 12 ac 47 	call	#18348		;#0x47ac
    44a8:	0c 57       	add	r7,	r12	;
    44aa:	35 40 88 47 	mov	#18312,	r5	;#0x4788
    44ae:	2d 4a       	mov	@r10,	r13	;
    44b0:	0c 56       	add	r6,	r12	;
    44b2:	85 12       	call	r5		;
    44b4:	04 4c       	mov	r12,	r4	;
    44b6:	17 4a 02 00 	mov	2(r10),	r7	;
    44ba:	0c 47       	mov	r7,	r12	;
    44bc:	0c 5c       	rla	r12		;
    44be:	0c 57       	add	r7,	r12	;
    44c0:	81 4c 00 00 	mov	r12,	0(r1)	;
    44c4:	b0 12 ac 47 	call	#18348		;#0x47ac
    44c8:	2c 51       	add	@r1,	r12	;
    44ca:	2d 4a       	mov	@r10,	r13	;
    44cc:	0c 57       	add	r7,	r12	;
    44ce:	85 12       	call	r5		;
    44d0:	05 4c       	mov	r12,	r5	;
    44d2:	07 56       	add	r6,	r7	;
    44d4:	81 47 00 00 	mov	r7,	0(r1)	;
    44d8:	37 40 2e 40 	mov	#16430,	r7	;#0x402e
    44dc:	0c 46       	mov	r6,	r12	;
    44de:	0d 43       	clr	r13		;
    44e0:	87 12       	call	r7		;
    44e2:	0c 44       	mov	r4,	r12	;
    44e4:	0d 43       	clr	r13		;
    44e6:	87 12       	call	r7		;
    44e8:	1e 4a 02 00 	mov	2(r10),	r14	;
    44ec:	0c 4e       	mov	r14,	r12	;
    44ee:	0d 43       	clr	r13		;
    44f0:	87 12       	call	r7		;
    44f2:	0c 45       	mov	r5,	r12	;
    44f4:	0d 43       	clr	r13		;
    44f6:	87 12       	call	r7		;
    44f8:	2a 4a       	mov	@r10,	r10	;
    44fa:	0c 4a       	mov	r10,	r12	;
    44fc:	0d 43       	clr	r13		;
    44fe:	87 12       	call	r7		;
    4500:	2e 41       	mov	@r1,	r14	;
    4502:	0c 4e       	mov	r14,	r12	;
    4504:	0d 43       	clr	r13		;
    4506:	87 12       	call	r7		;
    4508:	81 44 02 00 	mov	r4,	2(r1)	;
    450c:	81 45 02 00 	mov	r5,	2(r1)	;
    4510:	a1 41 02 00 	mov	@r1,	2(r1)	;
    4514:	1c 41 02 00 	mov	2(r1),	r12	;
    4518:	21 52       	add	#4,	r1	;r2 As==10
    451a:	34 41       	pop	r4		;
    451c:	35 41       	pop	r5		;
    451e:	36 41       	pop	r6		;
    4520:	37 41       	pop	r7		;
    4522:	3a 41       	pop	r10		;
    4524:	30 41       	ret			

00004526 <warmup_sensor>:
    4526:	0a 12       	push	r10		;
    4528:	21 82       	sub	#4,	r1	;r2 As==10
    452a:	7c 40 57 00 	mov.b	#87,	r12	;#0x0057
    452e:	4d 43       	clr.b	r13		;
    4530:	b0 12 2e 40 	call	#16430		;#0x402e
    4534:	3a 40 cc 40 	mov	#16588,	r10	;#0x40cc
    4538:	0d 41       	mov	r1,	r13	;
    453a:	1d 53       	inc	r13		;
    453c:	1c 42 02 02 	mov	&0x0202,r12	;0x0202
    4540:	8a 12       	call	r10		;
    4542:	1c 42 02 02 	mov	&0x0202,r12	;0x0202
    4546:	1c 53       	inc	r12		;
    4548:	1d 42 04 02 	mov	&0x0204,r13	;0x0204
    454c:	0d 63       	adc	r13		;
    454e:	82 4c 02 02 	mov	r12,	&0x0202	;
    4552:	82 4d 04 02 	mov	r13,	&0x0204	;
    4556:	0d 41       	mov	r1,	r13	;
    4558:	1d 53       	inc	r13		;
    455a:	8a 12       	call	r10		;
    455c:	92 53 02 02 	inc	&0x0202		;
    4560:	82 63 04 02 	adc	&0x0204		;
    4564:	21 52       	add	#4,	r1	;r2 As==10
    4566:	3a 41       	pop	r10		;
    4568:	30 41       	ret			

0000456a <train>:
    456a:	0a 12       	push	r10		;
    456c:	07 12       	push	r7		;
    456e:	31 80 0e 00 	sub	#14,	r1	;#0x000e
    4572:	07 4c       	mov	r12,	r7	;
    4574:	b0 12 26 45 	call	#17702		;#0x4526
    4578:	0a 47       	mov	r7,	r10	;
    457a:	37 50 0c 00 	add	#12,	r7	;#0x000c

0000457e <.L61>:
    457e:	0c 41       	mov	r1,	r12	;
    4580:	3c 50 05 00 	add	#5,	r12	;
    4584:	b0 12 28 41 	call	#16680		;#0x4128
    4588:	0c 41       	mov	r1,	r12	;
    458a:	3c 50 05 00 	add	#5,	r12	;
    458e:	b0 12 a4 41 	call	#16804		;#0x41a4
    4592:	0d 41       	mov	r1,	r13	;
    4594:	3d 50 05 00 	add	#5,	r13	;
    4598:	0c 41       	mov	r1,	r12	;
    459a:	b0 12 62 42 	call	#16994		;#0x4262
    459e:	aa 41 00 00 	mov	@r1,	0(r10)	;
    45a2:	9a 41 02 00 	mov	2(r1),	2(r10)	;
    45a6:	02 00 
    45a8:	2a 52       	add	#4,	r10	;r2 As==10
    45aa:	0a 97       	cmp	r7,	r10	;
    45ac:	e8 23       	jnz	$-46     	;abs 0x457e
    45ae:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    45b2:	2e 41       	mov	@r1,	r14	;
    45b4:	0c 4e       	mov	r14,	r12	;
    45b6:	0d 43       	clr	r13		;
    45b8:	8a 12       	call	r10		;
    45ba:	1e 41 02 00 	mov	2(r1),	r14	;
    45be:	0c 4e       	mov	r14,	r12	;
    45c0:	0d 43       	clr	r13		;
    45c2:	8a 12       	call	r10		;
    45c4:	31 50 0e 00 	add	#14,	r1	;#0x000e
    45c8:	37 41       	pop	r7		;
    45ca:	3a 41       	pop	r10		;
    45cc:	30 41       	ret			

000045ce <recognize>:
    45ce:	0a 12       	push	r10		;
    45d0:	07 12       	push	r7		;
    45d2:	31 80 14 00 	sub	#20,	r1	;#0x0014
    45d6:	07 4c       	mov	r12,	r7	;
    45d8:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    45dc:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    45e0:	81 43 10 00 	mov	#0,	16(r1)	;r3 As==00, 0x0010
    45e4:	6a 42       	mov.b	#4,	r10	;r2 As==10

000045e6 <.L64>:
    45e6:	0c 41       	mov	r1,	r12	;
    45e8:	3c 50 05 00 	add	#5,	r12	;
    45ec:	b0 12 28 41 	call	#16680		;#0x4128
    45f0:	0c 41       	mov	r1,	r12	;
    45f2:	3c 50 05 00 	add	#5,	r12	;
    45f6:	b0 12 a4 41 	call	#16804		;#0x41a4
    45fa:	0d 41       	mov	r1,	r13	;
    45fc:	3d 50 05 00 	add	#5,	r13	;
    4600:	0c 41       	mov	r1,	r12	;
    4602:	b0 12 62 42 	call	#16994		;#0x4262
    4606:	0d 47       	mov	r7,	r13	;
    4608:	0c 41       	mov	r1,	r12	;
    460a:	b0 12 ce 43 	call	#17358		;#0x43ce
    460e:	0d 4c       	mov	r12,	r13	;
    4610:	0c 41       	mov	r1,	r12	;
    4612:	3c 50 0e 00 	add	#14,	r12	;#0x000e
    4616:	b0 12 72 44 	call	#17522		;#0x4472
    461a:	3a 53       	add	#-1,	r10	;r3 As==11
    461c:	0a 93       	cmp	#0,	r10	;r3 As==00
    461e:	e3 23       	jnz	$-56     	;abs 0x45e6
    4620:	0c 41       	mov	r1,	r12	;
    4622:	3c 50 0e 00 	add	#14,	r12	;#0x000e
    4626:	b0 12 8a 44 	call	#17546		;#0x448a
    462a:	31 50 14 00 	add	#20,	r1	;#0x0014
    462e:	37 41       	pop	r7		;
    4630:	3a 41       	pop	r10		;
    4632:	30 41       	ret			

00004634 <select_mode>:
    4634:	0a 12       	push	r10		;
    4636:	07 12       	push	r7		;
    4638:	07 4c       	mov	r12,	r7	;
    463a:	1c 42 06 02 	mov	&0x0206,r12	;0x0206
    463e:	1c 53       	inc	r12		;
    4640:	82 4c 06 02 	mov	r12,	&0x0206	;
    4644:	0d 43       	clr	r13		;
    4646:	b0 12 2e 40 	call	#16430		;#0x402e
    464a:	1c 42 06 02 	mov	&0x0206,r12	;0x0206
    464e:	6d 43       	mov.b	#2,	r13	;r3 As==10
    4650:	0d 9c       	cmp	r12,	r13	;
    4652:	1c 2c       	jc	$+58     	;abs 0x468c
    4654:	6d 42       	mov.b	#4,	r13	;r2 As==10
    4656:	6a 43       	mov.b	#2,	r10	;r3 As==10
    4658:	0d 9c       	cmp	r12,	r13	;
    465a:	19 2c       	jc	$+52     	;abs 0x468e
    465c:	7d 40 06 00 	mov.b	#6,	r13	;
    4660:	0d 9c       	cmp	r12,	r13	;
    4662:	0b 28       	jnc	$+24     	;abs 0x467a
    4664:	4a 43       	clr.b	r10		;

00004666 <.L72>:
    4666:	c7 4a 00 00 	mov.b	r10,	0(r7)	;

0000466a <.L70>:
    466a:	4c 4a       	mov.b	r10,	r12	;
    466c:	0d 43       	clr	r13		;
    466e:	b0 12 2e 40 	call	#16430		;#0x402e
    4672:	0c 4a       	mov	r10,	r12	;

00004674 <.L66>:
    4674:	37 41       	pop	r7		;
    4676:	3a 41       	pop	r10		;
    4678:	30 41       	ret			

0000467a <.L73>:
    467a:	7c 40 44 00 	mov.b	#68,	r12	;#0x0044
    467e:	4d 43       	clr.b	r13		;
    4680:	b0 12 2e 40 	call	#16430		;#0x402e
    4684:	d2 43 00 02 	mov.b	#1,	&0x0200	;r3 As==01
    4688:	4c 43       	clr.b	r12		;
    468a:	f4 3f       	jmp	$-22     	;abs 0x4674

0000468c <.L74>:
    468c:	5a 43       	mov.b	#1,	r10	;r3 As==01

0000468e <.L67>:
    468e:	4c 4a       	mov.b	r10,	r12	;
    4690:	7c 53       	add.b	#-1,	r12	;r3 As==11
    4692:	5d 43       	mov.b	#1,	r13	;r3 As==01
    4694:	4d 9c       	cmp.b	r12,	r13	;
    4696:	e7 2b       	jnc	$-48     	;abs 0x4666
    4698:	c7 9a 00 00 	cmp.b	r10,	0(r7)	;
    469c:	e4 23       	jnz	$-54     	;abs 0x4666
    469e:	7a 40 03 00 	mov.b	#3,	r10	;
    46a2:	e3 3f       	jmp	$-56     	;abs 0x466a

000046a4 <benchmark_main>:
    46a4:	07 12       	push	r7		;
    46a6:	06 12       	push	r6		;
    46a8:	05 12       	push	r5		;
    46aa:	04 12       	push	r4		;
    46ac:	31 80 1a 00 	sub	#26,	r1	;#0x001a
    46b0:	b0 12 24 40 	call	#16420		;#0x4024
    46b4:	7c f0 03 00 	and.b	#3,	r12	;
    46b8:	c1 4c 19 00 	mov.b	r12,	25(r1)	; 0x0019
    46bc:	82 43 06 02 	mov	#0,	&0x0206	;r3 As==00
    46c0:	92 43 02 02 	mov	#1,	&0x0202	;r3 As==01
    46c4:	82 43 04 02 	mov	#0,	&0x0204	;r3 As==00
    46c8:	c2 43 00 02 	mov.b	#0,	&0x0200	;r3 As==00
    46cc:	76 40 4d 00 	mov.b	#77,	r6	;#0x004d
    46d0:	47 43       	clr.b	r7		;
    46d2:	74 40 53 00 	mov.b	#83,	r4	;#0x0053
    46d6:	45 43       	clr.b	r5		;
    46d8:	0a 3c       	jmp	$+22     	;abs 0x46ee

000046da <.L79>:
    46da:	0c 44       	mov	r4,	r12	;
    46dc:	0d 45       	mov	r5,	r13	;
    46de:	b0 12 2e 40 	call	#16430		;#0x402e
    46e2:	0c 41       	mov	r1,	r12	;
    46e4:	b0 12 6a 45 	call	#17770		;#0x456a

000046e8 <.L82>:
    46e8:	c2 93 00 02 	cmp.b	#0,	&0x0200	;r3 As==00
    46ec:	27 20       	jnz	$+80     	;abs 0x473c

000046ee <.L83>:
    46ee:	0c 41       	mov	r1,	r12	;
    46f0:	3c 50 19 00 	add	#25,	r12	;#0x0019
    46f4:	b0 12 34 46 	call	#17972		;#0x4634
    46f8:	c2 93 00 02 	cmp.b	#0,	&0x0200	;r3 As==00
    46fc:	1f 20       	jnz	$+64     	;abs 0x473c
    46fe:	1c 93       	cmp	#1,	r12	;r3 As==01
    4700:	0a 24       	jz	$+22     	;abs 0x4716
    4702:	2c 93       	cmp	#2,	r12	;r3 As==10
    4704:	ea 27       	jz	$-42     	;abs 0x46da
    4706:	0c 93       	cmp	#0,	r12	;r3 As==00
    4708:	10 24       	jz	$+34     	;abs 0x472a
    470a:	7c 40 49 00 	mov.b	#73,	r12	;#0x0049
    470e:	4d 43       	clr.b	r13		;
    4710:	b0 12 2e 40 	call	#16430		;#0x402e
    4714:	e9 3f       	jmp	$-44     	;abs 0x46e8

00004716 <.L78>:
    4716:	0c 46       	mov	r6,	r12	;
    4718:	0d 47       	mov	r7,	r13	;
    471a:	b0 12 2e 40 	call	#16430		;#0x402e
    471e:	0c 41       	mov	r1,	r12	;
    4720:	3c 50 0c 00 	add	#12,	r12	;#0x000c
    4724:	b0 12 6a 45 	call	#17770		;#0x456a
    4728:	df 3f       	jmp	$-64     	;abs 0x46e8

0000472a <.L86>:
    472a:	7c 40 52 00 	mov.b	#82,	r12	;#0x0052
    472e:	4d 43       	clr.b	r13		;
    4730:	b0 12 2e 40 	call	#16430		;#0x402e
    4734:	0c 41       	mov	r1,	r12	;
    4736:	b0 12 ce 45 	call	#17870		;#0x45ce
    473a:	d6 3f       	jmp	$-82     	;abs 0x46e8

0000473c <.L77>:
    473c:	4c 43       	clr.b	r12		;
    473e:	31 50 1a 00 	add	#26,	r1	;#0x001a
    4742:	34 41       	pop	r4		;
    4744:	35 41       	pop	r5		;
    4746:	36 41       	pop	r6		;
    4748:	37 41       	pop	r7		;
    474a:	30 41       	ret			

0000474c <udivmodhi4>:
    474c:	0f 4c       	mov	r12,	r15	;

0000474e <.LVL1>:
    474e:	7c 40 11 00 	mov.b	#17,	r12	;#0x0011

00004752 <.LVL2>:
    4752:	5b 43       	mov.b	#1,	r11	;r3 As==01

00004754 <.L2>:
    4754:	0d 9f       	cmp	r15,	r13	;
    4756:	05 2c       	jc	$+12     	;abs 0x4762
    4758:	3c 53       	add	#-1,	r12	;r3 As==11

0000475a <.Loc.38.1>:
    475a:	0c 93       	cmp	#0,	r12	;r3 As==00
    475c:	05 24       	jz	$+12     	;abs 0x4768

0000475e <.Loc.38.1>:
    475e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4760:	07 34       	jge	$+16     	;abs 0x4770

00004762 <.L10>:
    4762:	4c 43       	clr.b	r12		;

00004764 <.L6>:
    4764:	0b 93       	cmp	#0,	r11	;r3 As==00
    4766:	07 20       	jnz	$+16     	;abs 0x4776

00004768 <.L4>:
    4768:	0e 93       	cmp	#0,	r14	;r3 As==00
    476a:	01 24       	jz	$+4      	;abs 0x476e
    476c:	0c 4f       	mov	r15,	r12	;

0000476e <.L1>:
    476e:	30 41       	ret			

00004770 <.L5>:
    4770:	0d 5d       	rla	r13		;

00004772 <.Loc.41.1>:
    4772:	0b 5b       	rla	r11		;
    4774:	ef 3f       	jmp	$-32     	;abs 0x4754

00004776 <.L8>:
    4776:	0f 9d       	cmp	r13,	r15	;
    4778:	02 28       	jnc	$+6      	;abs 0x477e

0000477a <.Loc.47.1>:
    477a:	0f 8d       	sub	r13,	r15	;

0000477c <.Loc.48.1>:
    477c:	0c db       	bis	r11,	r12	;

0000477e <.L7>:
    477e:	12 c3       	clrc			
    4780:	0b 10       	rrc	r11		;

00004782 <.Loc.51.1>:
    4782:	12 c3       	clrc			
    4784:	0d 10       	rrc	r13		;
    4786:	ee 3f       	jmp	$-34     	;abs 0x4764

00004788 <__mspabi_divu>:
    4788:	4e 43       	clr.b	r14		;
    478a:	
0000478c <L0^A>:
    478c:	4c 47       	mov.b	r7,	r12	;

0000478e <.LVL35>:
    478e:	30 41       	ret			

00004790 <__mspabi_remu>:
    4790:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4792:	b0 12 4c 47 	call	#18252		;#0x474c

00004796 <.LVL37>:
    4796:	30 41       	ret			

00004798 <__mspabi_slli_15>:
    4798:	0c 5c       	rla	r12		;

0000479a <__mspabi_slli_14>:
    479a:	0c 5c       	rla	r12		;

0000479c <__mspabi_slli_13>:
    479c:	0c 5c       	rla	r12		;

0000479e <__mspabi_slli_12>:
    479e:	0c 5c       	rla	r12		;

000047a0 <__mspabi_slli_11>:
    47a0:	0c 5c       	rla	r12		;

000047a2 <__mspabi_slli_10>:
    47a2:	0c 5c       	rla	r12		;

000047a4 <__mspabi_slli_9>:
    47a4:	0c 5c       	rla	r12		;

000047a6 <__mspabi_slli_8>:
    47a6:	0c 5c       	rla	r12		;

000047a8 <__mspabi_slli_7>:
    47a8:	0c 5c       	rla	r12		;

000047aa <__mspabi_slli_6>:
    47aa:	0c 5c       	rla	r12		;

000047ac <__mspabi_slli_5>:
    47ac:	0c 5c       	rla	r12		;

000047ae <__mspabi_slli_4>:
    47ae:	0c 5c       	rla	r12		;

000047b0 <__mspabi_slli_3>:
    47b0:	0c 5c       	rla	r12		;

000047b2 <__mspabi_slli_2>:
    47b2:	0c 5c       	rla	r12		;

000047b4 <__mspabi_slli_1>:
    47b4:	0c 5c       	rla	r12		;
    47b6:	30 41       	ret			

000047b8 <__mspabi_mpyi>:
    47b8:	0a 12       	push	r10		;

000047ba <.LCFI0>:
    47ba:	0e 4c       	mov	r12,	r14	;

000047bc <.LVL1>:
    47bc:	4f 43       	clr.b	r15		;

000047be <.Loc.11.1>:
    47be:	0d 93       	cmp	#0,	r13	;r3 As==00
    47c0:	04 34       	jge	$+10     	;abs 0x47ca

000047c2 <.Loc.13.1>:
    47c2:	4c 43       	clr.b	r12		;

000047c4 <.LVL2>:
    47c4:	0c 8d       	sub	r13,	r12	;
    47c6:	0d 4c       	mov	r12,	r13	;

000047c8 <.LVL3>:
    47c8:	5f 43       	mov.b	#1,	r15	;r3 As==01

000047ca <.L2>:
    47ca:	7a 40 11 00 	mov.b	#17,	r10	;#0x0011

000047ce <.Loc.9.1>:
    47ce:	4c 43       	clr.b	r12		;

000047d0 <.L3>:
    47d0:	0d 93       	cmp	#0,	r13	;r3 As==00
    47d2:	04 20       	jnz	$+10     	;abs 0x47dc

000047d4 <.L9>:
    47d4:	0f 93       	cmp	#0,	r15	;r3 As==00
    47d6:	0d 20       	jnz	$+28     	;abs 0x47f2

000047d8 <.L1>:
    47d8:	3a 41       	pop	r10		;

000047da <.LCFI1>:
    47da:	30 41       	ret			

000047dc <.L5>:
    47dc:	4b 4a       	mov.b	r10,	r11	;
    47de:	7b 53       	add.b	#-1,	r11	;r3 As==11
    47e0:	4a 4b       	mov.b	r11,	r10	;

000047e2 <.LVL9>:
    47e2:	4b 93       	cmp.b	#0,	r11	;r3 As==00
    47e4:	f7 27       	jz	$-16     	;abs 0x47d4

000047e6 <.Loc.19.1>:
    47e6:	1d b3       	bit	#1,	r13	;r3 As==01
    47e8:	01 24       	jz	$+4      	;abs 0x47ec

000047ea <.Loc.20.1>:
    47ea:	0c 5e       	add	r14,	r12	;

000047ec <.L4>:
    47ec:	0e 5e       	rla	r14		;

000047ee <.Loc.22.1>:
    47ee:	0d 11       	rra	r13		;

000047f0 <.Loc.17.1>:
    47f0:	ef 3f       	jmp	$-32     	;abs 0x47d0

000047f2 <.L6>:
    47f2:	4d 43       	clr.b	r13		;

000047f4 <.LVL13>:
    47f4:	0d 8c       	sub	r12,	r13	;
    47f6:	0c 4d       	mov	r13,	r12	;

000047f8 <.LVL14>:
    47f8:	ef 3f       	jmp	$-32     	;abs 0x47d8
