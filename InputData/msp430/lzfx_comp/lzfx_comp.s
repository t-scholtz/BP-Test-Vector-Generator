Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 90 45 	call	#17808		;#0x4590
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <benchmark_main>:
    4024:	0a 12       	push	r10		;
    4026:	04 12       	push	r4		;
    4028:	31 80 06 01 	sub	#262,	r1	;#0x0106
    402c:	b1 40 88 13 	mov	#5000,	2(r1)	;#0x1388
    4030:	02 00 
    4032:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    4036:	0a 41       	mov	r1,	r10	;
    4038:	3a 50 06 00 	add	#6,	r10	;
    403c:	04 41       	mov	r1,	r4	;
    403e:	34 50 06 01 	add	#262,	r4	;#0x0106

00004042 <.L2>:
    4042:	b0 12 98 45 	call	#17816		;#0x4598
    4046:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    404a:	1a 53       	inc	r10		;
    404c:	0a 94       	cmp	r4,	r10	;
    404e:	f9 23       	jnz	$-12     	;abs 0x4042
    4050:	6c 43       	mov.b	#2,	r12	;r3 As==10
    4052:	0c 51       	add	r1,	r12	;
    4054:	81 4c 00 00 	mov	r12,	0(r1)	;
    4058:	3f 40 00 02 	mov	#512,	r15	;#0x0200
    405c:	3d 40 00 01 	mov	#256,	r13	;#0x0100
    4060:	4e 43       	clr.b	r14		;
    4062:	0c 41       	mov	r1,	r12	;
    4064:	3c 50 06 00 	add	#6,	r12	;
    4068:	b0 12 82 40 	call	#16514		;#0x4082
    406c:	1c 41 02 00 	mov	2(r1),	r12	;
    4070:	b0 12 a2 45 	call	#17826		;#0x45a2
    4074:	4c 43       	clr.b	r12		;
    4076:	4d 43       	clr.b	r13		;
    4078:	31 50 06 01 	add	#262,	r1	;#0x0106
    407c:	34 41       	pop	r4		;
    407e:	3a 41       	pop	r10		;
    4080:	30 41       	ret			

00004082 <lzfx_compress>:
    4082:	0a 12       	push	r10		;
    4084:	08 12       	push	r8		;
    4086:	07 12       	push	r7		;
    4088:	06 12       	push	r6		;
    408a:	05 12       	push	r5		;
    408c:	04 12       	push	r4		;
    408e:	31 80 16 00 	sub	#22,	r1	;#0x0016
    4092:	81 4c 08 00 	mov	r12,	8(r1)	;
    4096:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    409a:	0d 5c       	add	r12,	r13	;
    409c:	81 4d 04 00 	mov	r13,	4(r1)	;
    40a0:	81 93 24 00 	cmp	#0,	36(r1)	;r3 As==00, 0x0024
    40a4:	02 20       	jnz	$+6      	;abs 0x40aa
    40a6:	30 40 1c 45 	br	#0x451c		;
    40aa:	15 41 24 00 	mov	36(r1),	r5	;0x00024
    40ae:	2f 55       	add	@r5,	r15	;
    40b0:	81 4f 06 00 	mov	r15,	6(r1)	;
    40b4:	0c 93       	cmp	#0,	r12	;r3 As==00
    40b6:	02 20       	jnz	$+6      	;abs 0x40bc
    40b8:	30 40 1c 45 	br	#0x451c		;
    40bc:	81 93 0a 00 	cmp	#0,	10(r1)	;r3 As==00, 0x000a
    40c0:	02 20       	jnz	$+6      	;abs 0x40c6
    40c2:	30 40 1c 45 	br	#0x451c		;
    40c6:	3e 40 00 04 	mov	#1024,	r14	;#0x0400
    40ca:	4d 43       	clr.b	r13		;
    40cc:	3c 40 88 15 	mov	#5512,	r12	;#0x1588
    40d0:	b0 12 ac 45 	call	#17836		;#0x45ac
    40d4:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    40d8:	1d 53       	inc	r13		;
    40da:	1a 41 08 00 	mov	8(r1),	r10	;
    40de:	6c 4a       	mov.b	@r10,	r12	;
    40e0:	0c 5c       	rla	r12		;
    40e2:	0c 5c       	rla	r12		;
    40e4:	0c 5c       	rla	r12		;
    40e6:	0c 5c       	rla	r12		;
    40e8:	0c 5c       	rla	r12		;
    40ea:	0c 5c       	rla	r12		;
    40ec:	0c 5c       	rla	r12		;
    40ee:	0c 5c       	rla	r12		;
    40f0:	5b 4a 01 00 	mov.b	1(r10),	r11	;
    40f4:	0c db       	bis	r11,	r12	;
    40f6:	06 4c       	mov	r12,	r6	;
    40f8:	36 b0 00 80 	bit	#-32768,r6	;#0x8000
    40fc:	07 77       	subc	r7,	r7	;
    40fe:	37 e3       	inv	r7		;
    4100:	0c 4a       	mov	r10,	r12	;
    4102:	2c 53       	incd	r12		;
    4104:	1c 91 04 00 	cmp	4(r1),	r12	;
    4108:	02 28       	jnc	$+6      	;abs 0x410e
    410a:	30 40 34 45 	br	#0x4534		;
    410e:	0c 4a       	mov	r10,	r12	;
    4110:	4e 43       	clr.b	r14		;
    4112:	4f 43       	clr.b	r15		;

00004114 <.L24>:
    4114:	0a 46       	mov	r6,	r10	;
    4116:	0b 47       	mov	r7,	r11	;
    4118:	0a 5a       	rla	r10		;
    411a:	0b 6b       	rlc	r11		;
    411c:	0a 5a       	rla	r10		;
    411e:	0b 6b       	rlc	r11		;
    4120:	0a 5a       	rla	r10		;
    4122:	0b 6b       	rlc	r11		;
    4124:	0a 5a       	rla	r10		;
    4126:	0b 6b       	rlc	r11		;
    4128:	0a 5a       	rla	r10		;
    412a:	0b 6b       	rlc	r11		;
    412c:	0a 5a       	rla	r10		;
    412e:	0b 6b       	rlc	r11		;
    4130:	0a 5a       	rla	r10		;
    4132:	0b 6b       	rlc	r11		;
    4134:	0a 5a       	rla	r10		;
    4136:	0b 6b       	rlc	r11		;
    4138:	56 4c 02 00 	mov.b	2(r12),	r6	;
    413c:	06 da       	bis	r10,	r6	;
    413e:	07 4b       	mov	r11,	r7	;
    4140:	0a 46       	mov	r6,	r10	;
    4142:	12 c3       	clrc			
    4144:	0b 10       	rrc	r11		;
    4146:	0a 10       	rrc	r10		;
    4148:	12 c3       	clrc			
    414a:	0b 10       	rrc	r11		;
    414c:	0a 10       	rrc	r10		;
    414e:	12 c3       	clrc			
    4150:	0b 10       	rrc	r11		;
    4152:	0a 10       	rrc	r10		;
    4154:	12 c3       	clrc			
    4156:	0b 10       	rrc	r11		;
    4158:	0a 10       	rrc	r10		;
    415a:	12 c3       	clrc			
    415c:	0b 10       	rrc	r11		;
    415e:	0a 10       	rrc	r10		;
    4160:	12 c3       	clrc			
    4162:	0b 10       	rrc	r11		;
    4164:	0a 10       	rrc	r10		;
    4166:	12 c3       	clrc			
    4168:	0b 10       	rrc	r11		;
    416a:	0a 10       	rrc	r10		;
    416c:	12 c3       	clrc			
    416e:	0b 10       	rrc	r11		;
    4170:	0a 10       	rrc	r10		;
    4172:	12 c3       	clrc			
    4174:	0b 10       	rrc	r11		;
    4176:	0a 10       	rrc	r10		;
    4178:	12 c3       	clrc			
    417a:	0b 10       	rrc	r11		;
    417c:	0a 10       	rrc	r10		;
    417e:	12 c3       	clrc			
    4180:	0b 10       	rrc	r11		;
    4182:	0a 10       	rrc	r10		;
    4184:	12 c3       	clrc			
    4186:	0b 10       	rrc	r11		;
    4188:	0a 10       	rrc	r10		;
    418a:	12 c3       	clrc			
    418c:	0b 10       	rrc	r11		;
    418e:	0a 10       	rrc	r10		;
    4190:	12 c3       	clrc			
    4192:	0b 10       	rrc	r11		;
    4194:	0a 10       	rrc	r10		;
    4196:	12 c3       	clrc			
    4198:	0b 10       	rrc	r11		;
    419a:	0a 10       	rrc	r10		;
    419c:	0a 86       	sub	r6,	r10	;
    419e:	3a f0 ff 01 	and	#511,	r10	;#0x01ff
    41a2:	0a 5a       	rla	r10		;
    41a4:	18 4a 88 15 	mov	5512(r10),r8	;0x01588
    41a8:	8a 4c 88 15 	mov	r12,	5512(r10); 0x1588
    41ac:	08 9c       	cmp	r12,	r8	;
    41ae:	1e 2c       	jc	$+62     	;abs 0x41ec
    41b0:	0a 4c       	mov	r12,	r10	;
    41b2:	0a 88       	sub	r8,	r10	;
    41b4:	04 4a       	mov	r10,	r4	;
    41b6:	34 53       	add	#-1,	r4	;r3 As==11
    41b8:	0a 44       	mov	r4,	r10	;
    41ba:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    41be:	0b 7b       	subc	r11,	r11	;
    41c0:	3b e3       	inv	r11		;
    41c2:	81 4a 00 00 	mov	r10,	0(r1)	;
    41c6:	81 4b 02 00 	mov	r11,	2(r1)	;
    41ca:	0b 93       	cmp	#0,	r11	;r3 As==00
    41cc:	0f 20       	jnz	$+32     	;abs 0x41ec
    41ce:	3b 40 ff 1f 	mov	#8191,	r11	;#0x1fff
    41d2:	0b 94       	cmp	r4,	r11	;
    41d4:	0b 28       	jnc	$+24     	;abs 0x41ec
    41d6:	05 4c       	mov	r12,	r5	;
    41d8:	25 52       	add	#4,	r5	;r2 As==10
    41da:	15 91 04 00 	cmp	4(r1),	r5	;
    41de:	06 2c       	jc	$+14     	;abs 0x41ec
    41e0:	81 98 08 00 	cmp	r8,	8(r1)	;
    41e4:	03 2c       	jc	$+8      	;abs 0x41ec
    41e6:	e8 9c 00 00 	cmp.b	@r12,	0(r8)	;
    41ea:	8b 24       	jz	$+280    	;abs 0x4302

000041ec <.L4>:
    41ec:	1d 91 06 00 	cmp	6(r1),	r13	;
    41f0:	7d 2c       	jc	$+252    	;abs 0x42ec
    41f2:	1e 53       	inc	r14		;
    41f4:	0f 63       	adc	r15		;
    41f6:	08 4c       	mov	r12,	r8	;
    41f8:	fd 48 00 00 	mov.b	@r8+,	0(r13)	;
    41fc:	3c 50 03 00 	add	#3,	r12	;
    4200:	3e 90 20 00 	cmp	#32,	r14	;#0x0020
    4204:	06 24       	jz	$+14     	;abs 0x4212

00004206 <.L40>:
    4206:	1d 53       	inc	r13		;
    4208:	1c 91 04 00 	cmp	4(r1),	r12	;
    420c:	0d 2c       	jc	$+28     	;abs 0x4228

0000420e <.L19>:
    420e:	0c 48       	mov	r8,	r12	;
    4210:	81 3f       	jmp	$-252    	;abs 0x4114

00004212 <.L49>:
    4212:	0f 93       	cmp	#0,	r15	;r3 As==00
    4214:	f8 23       	jnz	$-14     	;abs 0x4206
    4216:	fd 40 1f 00 	mov.b	#31,	-32(r13);#0x001f, 0xffe0
    421a:	e0 ff 
    421c:	2d 53       	incd	r13		;
    421e:	4e 43       	clr.b	r14		;
    4220:	4f 43       	clr.b	r15		;
    4222:	1c 91 04 00 	cmp	4(r1),	r12	;
    4226:	f3 2b       	jnc	$-24     	;abs 0x420e

00004228 <.L3>:
    4228:	0c 4d       	mov	r13,	r12	;
    422a:	3c 50 03 00 	add	#3,	r12	;
    422e:	81 9c 06 00 	cmp	r12,	6(r1)	;
    4232:	5c 28       	jnc	$+186    	;abs 0x42ec
    4234:	18 91 04 00 	cmp	4(r1),	r8	;
    4238:	0c 2c       	jc	$+26     	;abs 0x4252
    423a:	1a 41 04 00 	mov	4(r1),	r10	;

0000423e <.L29>:
    423e:	1e 53       	inc	r14		;
    4240:	0f 63       	adc	r15		;
    4242:	fd 48 00 00 	mov.b	@r8+,	0(r13)	;
    4246:	3e 90 20 00 	cmp	#32,	r14	;#0x0020
    424a:	45 24       	jz	$+140    	;abs 0x42d6

0000424c <.L41>:
    424c:	1d 53       	inc	r13		;
    424e:	0a 98       	cmp	r8,	r10	;
    4250:	f6 23       	jnz	$-18     	;abs 0x423e

00004252 <.L25>:
    4252:	0c 4e       	mov	r14,	r12	;
    4254:	3c e3       	inv	r12		;
    4256:	0c 5d       	add	r13,	r12	;
    4258:	4b 4e       	mov.b	r14,	r11	;
    425a:	7b 53       	add.b	#-1,	r11	;r3 As==11
    425c:	cc 4b 00 00 	mov.b	r11,	0(r12)	;
    4260:	0e df       	bis	r15,	r14	;
    4262:	0c 4e       	mov	r14,	r12	;
    4264:	3c 53       	add	#-1,	r12	;r3 As==11
    4266:	0c ce       	bic	r14,	r12	;
    4268:	12 c3       	clrc			
    426a:	0c 10       	rrc	r12		;
    426c:	12 c3       	clrc			
    426e:	0c 10       	rrc	r12		;
    4270:	12 c3       	clrc			
    4272:	0c 10       	rrc	r12		;
    4274:	12 c3       	clrc			
    4276:	0c 10       	rrc	r12		;
    4278:	12 c3       	clrc			
    427a:	0c 10       	rrc	r12		;
    427c:	12 c3       	clrc			
    427e:	0c 10       	rrc	r12		;
    4280:	12 c3       	clrc			
    4282:	0c 10       	rrc	r12		;
    4284:	12 c3       	clrc			
    4286:	0c 10       	rrc	r12		;
    4288:	12 c3       	clrc			
    428a:	0c 10       	rrc	r12		;
    428c:	12 c3       	clrc			
    428e:	0c 10       	rrc	r12		;
    4290:	12 c3       	clrc			
    4292:	0c 10       	rrc	r12		;
    4294:	12 c3       	clrc			
    4296:	0c 10       	rrc	r12		;
    4298:	12 c3       	clrc			
    429a:	0c 10       	rrc	r12		;
    429c:	12 c3       	clrc			
    429e:	0c 10       	rrc	r12		;
    42a0:	12 c3       	clrc			
    42a2:	0c 10       	rrc	r12		;
    42a4:	0d 8c       	sub	r12,	r13	;
    42a6:	1d 81 0a 00 	sub	10(r1),	r13	;0x0000a
    42aa:	0e 4d       	mov	r13,	r14	;
    42ac:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    42b0:	0f 7f       	subc	r15,	r15	;
    42b2:	3f e3       	inv	r15		;
    42b4:	15 41 24 00 	mov	36(r1),	r5	;0x00024
    42b8:	85 4e 00 00 	mov	r14,	0(r5)	;
    42bc:	85 4f 02 00 	mov	r15,	2(r5)	;
    42c0:	4c 43       	clr.b	r12		;
    42c2:	4d 43       	clr.b	r13		;
    42c4:	31 50 16 00 	add	#22,	r1	;#0x0016
    42c8:	34 41       	pop	r4		;
    42ca:	35 41       	pop	r5		;
    42cc:	36 41       	pop	r6		;
    42ce:	37 41       	pop	r7		;
    42d0:	38 41       	pop	r8		;
    42d2:	3a 41       	pop	r10		;
    42d4:	30 41       	ret			

000042d6 <.L50>:
    42d6:	0f 93       	cmp	#0,	r15	;r3 As==00
    42d8:	b9 23       	jnz	$-140    	;abs 0x424c
    42da:	fd 40 1f 00 	mov.b	#31,	-32(r13);#0x001f, 0xffe0
    42de:	e0 ff 
    42e0:	2d 53       	incd	r13		;
    42e2:	4e 43       	clr.b	r14		;
    42e4:	4f 43       	clr.b	r15		;
    42e6:	0a 98       	cmp	r8,	r10	;
    42e8:	aa 23       	jnz	$-170    	;abs 0x423e
    42ea:	b3 3f       	jmp	$-152    	;abs 0x4252

000042ec <.L20>:
    42ec:	3c 43       	mov	#-1,	r12	;r3 As==11
    42ee:	3d 43       	mov	#-1,	r13	;r3 As==11
    42f0:	31 50 16 00 	add	#22,	r1	;#0x0016
    42f4:	34 41       	pop	r4		;
    42f6:	35 41       	pop	r5		;
    42f8:	36 41       	pop	r6		;
    42fa:	37 41       	pop	r7		;
    42fc:	38 41       	pop	r8		;
    42fe:	3a 41       	pop	r10		;
    4300:	30 41       	ret			

00004302 <.L48>:
    4302:	d8 9c 01 00 	cmp.b	1(r12),	1(r8)	;
    4306:	01 00 
    4308:	71 23       	jnz	$-284    	;abs 0x41ec
    430a:	d8 9c 02 00 	cmp.b	2(r12),	2(r8)	;
    430e:	02 00 
    4310:	6d 23       	jnz	$-292    	;abs 0x41ec
    4312:	1a 41 04 00 	mov	4(r1),	r10	;
    4316:	0a 8c       	sub	r12,	r10	;
    4318:	35 40 0a 01 	mov	#266,	r5	;#0x010a
    431c:	05 9a       	cmp	r10,	r5	;
    431e:	02 34       	jge	$+6      	;abs 0x4324
    4320:	3a 40 0a 01 	mov	#266,	r10	;#0x010a

00004324 <.L6>:
    4324:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    4328:	81 4a 14 00 	mov	r10,	20(r1)	; 0x0014
    432c:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4330:	0b 7b       	subc	r11,	r11	;
    4332:	3b e3       	inv	r11		;
    4334:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    4338:	81 4b 0e 00 	mov	r11,	14(r1)	; 0x000e
    433c:	05 4e       	mov	r14,	r5	;
    433e:	05 df       	bis	r15,	r5	;
    4340:	7a 40 03 00 	mov.b	#3,	r10	;
    4344:	05 93       	cmp	#0,	r5	;r3 As==00
    4346:	01 24       	jz	$+4      	;abs 0x434a
    4348:	6a 42       	mov.b	#4,	r10	;r2 As==10

0000434a <.L7>:
    434a:	05 4a       	mov	r10,	r5	;
    434c:	05 5d       	add	r13,	r5	;
    434e:	15 91 06 00 	cmp	6(r1),	r5	;
    4352:	cc 2f       	jc	$-102    	;abs 0x42ec
    4354:	05 4e       	mov	r14,	r5	;
    4356:	35 e3       	inv	r5		;
    4358:	05 5d       	add	r13,	r5	;
    435a:	4a 4e       	mov.b	r14,	r10	;
    435c:	7a 53       	add.b	#-1,	r10	;r3 As==11
    435e:	c5 4a 00 00 	mov.b	r10,	0(r5)	;
    4362:	0e df       	bis	r15,	r14	;
    4364:	0f 4e       	mov	r14,	r15	;
    4366:	3f 53       	add	#-1,	r15	;r3 As==11
    4368:	0f ce       	bic	r14,	r15	;
    436a:	0e 4f       	mov	r15,	r14	;
    436c:	12 c3       	clrc			
    436e:	0e 10       	rrc	r14		;
    4370:	12 c3       	clrc			
    4372:	0e 10       	rrc	r14		;
    4374:	12 c3       	clrc			
    4376:	0e 10       	rrc	r14		;
    4378:	12 c3       	clrc			
    437a:	0e 10       	rrc	r14		;
    437c:	12 c3       	clrc			
    437e:	0e 10       	rrc	r14		;
    4380:	12 c3       	clrc			
    4382:	0e 10       	rrc	r14		;
    4384:	12 c3       	clrc			
    4386:	0e 10       	rrc	r14		;
    4388:	12 c3       	clrc			
    438a:	0e 10       	rrc	r14		;
    438c:	12 c3       	clrc			
    438e:	0e 10       	rrc	r14		;
    4390:	12 c3       	clrc			
    4392:	0e 10       	rrc	r14		;
    4394:	12 c3       	clrc			
    4396:	0e 10       	rrc	r14		;
    4398:	12 c3       	clrc			
    439a:	0e 10       	rrc	r14		;
    439c:	12 c3       	clrc			
    439e:	0e 10       	rrc	r14		;
    43a0:	12 c3       	clrc			
    43a2:	0e 10       	rrc	r14		;
    43a4:	12 c3       	clrc			
    43a6:	0e 10       	rrc	r14		;
    43a8:	0d 8e       	sub	r14,	r13	;
    43aa:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    43ae:	2a 41       	mov	@r1,	r10	;
    43b0:	1b 41 02 00 	mov	2(r1),	r11	;
    43b4:	12 c3       	clrc			
    43b6:	0b 10       	rrc	r11		;
    43b8:	0a 10       	rrc	r10		;
    43ba:	12 c3       	clrc			
    43bc:	0b 10       	rrc	r11		;
    43be:	0a 10       	rrc	r10		;
    43c0:	12 c3       	clrc			
    43c2:	0b 10       	rrc	r11		;
    43c4:	0a 10       	rrc	r10		;
    43c6:	12 c3       	clrc			
    43c8:	0b 10       	rrc	r11		;
    43ca:	0a 10       	rrc	r10		;
    43cc:	12 c3       	clrc			
    43ce:	0b 10       	rrc	r11		;
    43d0:	0a 10       	rrc	r10		;
    43d2:	12 c3       	clrc			
    43d4:	0b 10       	rrc	r11		;
    43d6:	0a 10       	rrc	r10		;
    43d8:	12 c3       	clrc			
    43da:	0b 10       	rrc	r11		;
    43dc:	0a 10       	rrc	r10		;
    43de:	12 c3       	clrc			
    43e0:	0b 10       	rrc	r11		;
    43e2:	0a 10       	rrc	r10		;
    43e4:	4b 4a       	mov.b	r10,	r11	;
    43e6:	34 f0 ff 00 	and	#255,	r4	;#0x00ff
    43ea:	81 44 12 00 	mov	r4,	18(r1)	; 0x0012
    43ee:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    43f2:	0d 93       	cmp	#0,	r13	;r3 As==00
    43f4:	c1 24       	jz	$+388    	;abs 0x4578

000043f6 <.L38>:
    43f6:	38 50 03 00 	add	#3,	r8	;
    43fa:	0d 4c       	mov	r12,	r13	;
    43fc:	3d 50 03 00 	add	#3,	r13	;
    4400:	7e 40 03 00 	mov.b	#3,	r14	;
    4404:	4f 43       	clr.b	r15		;
    4406:	14 41 0e 00 	mov	14(r1),	r4	;0x0000e
    440a:	05 3c       	jmp	$+12     	;abs 0x4416

0000440c <.L15>:
    440c:	1e 53       	inc	r14		;
    440e:	0f 63       	adc	r15		;
    4410:	1f 91 0e 00 	cmp	14(r1),	r15	;0x0000e
    4414:	94 2c       	jc	$+298    	;abs 0x453e

00004416 <.L12>:
    4416:	7a 4d       	mov.b	@r13+,	r10	;
    4418:	75 48       	mov.b	@r8+,	r5	;
    441a:	45 9a       	cmp.b	r10,	r5	;
    441c:	f7 27       	jz	$-16     	;abs 0x440c

0000441e <.L13>:
    441e:	0a 4e       	mov	r14,	r10	;
    4420:	3a 50 fe ff 	add	#-2,	r10	;#0xfffe
    4424:	3f 63       	addc	#-1,	r15	;r3 As==11
    4426:	4d 4a       	mov.b	r10,	r13	;
    4428:	3e 53       	add	#-1,	r14	;r3 As==11
    442a:	0f 93       	cmp	#0,	r15	;r3 As==00
    442c:	8e 24       	jz	$+286    	;abs 0x454a

0000442e <.L16>:
    442e:	7b 50 e0 ff 	add.b	#-32,	r11	;#0xffe0
    4432:	1f 41 10 00 	mov	16(r1),	r15	;0x00010
    4436:	cf 4b 00 00 	mov.b	r11,	0(r15)	;
    443a:	7d 50 f9 ff 	add.b	#-7,	r13	;#0xfff9
    443e:	cf 4d 01 00 	mov.b	r13,	1(r15)	;
    4442:	0d 4f       	mov	r15,	r13	;
    4444:	3d 50 03 00 	add	#3,	r13	;
    4448:	15 41 12 00 	mov	18(r1),	r5	;0x00012
    444c:	cf 45 02 00 	mov.b	r5,	2(r15)	;

00004450 <.L18>:
    4450:	1d 53       	inc	r13		;
    4452:	0c 5e       	add	r14,	r12	;
    4454:	08 4c       	mov	r12,	r8	;
    4456:	18 53       	inc	r8		;
    4458:	0e 4c       	mov	r12,	r14	;
    445a:	3e 50 03 00 	add	#3,	r14	;
    445e:	1e 91 04 00 	cmp	4(r1),	r14	;
    4462:	93 2c       	jc	$+296    	;abs 0x458a
    4464:	6e 4c       	mov.b	@r12,	r14	;
    4466:	0e 5e       	rla	r14		;
    4468:	0e 5e       	rla	r14		;
    446a:	0e 5e       	rla	r14		;
    446c:	0e 5e       	rla	r14		;
    446e:	0e 5e       	rla	r14		;
    4470:	0e 5e       	rla	r14		;
    4472:	0e 5e       	rla	r14		;
    4474:	0e 5e       	rla	r14		;
    4476:	5a 4c 01 00 	mov.b	1(r12),	r10	;
    447a:	0e da       	bis	r10,	r14	;
    447c:	0f 4a       	mov	r10,	r15	;
    447e:	0f 5f       	rla	r15		;
    4480:	0f 5f       	rla	r15		;
    4482:	0f 5f       	rla	r15		;
    4484:	0f 5f       	rla	r15		;
    4486:	0f 5f       	rla	r15		;
    4488:	0f 5f       	rla	r15		;
    448a:	0f 5f       	rla	r15		;
    448c:	0f 5f       	rla	r15		;
    448e:	56 4c 02 00 	mov.b	2(r12),	r6	;
    4492:	06 df       	bis	r15,	r6	;
    4494:	07 4e       	mov	r14,	r7	;
    4496:	07 11       	rra	r7		;
    4498:	07 11       	rra	r7		;
    449a:	07 11       	rra	r7		;
    449c:	07 11       	rra	r7		;
    449e:	07 11       	rra	r7		;
    44a0:	07 11       	rra	r7		;
    44a2:	07 11       	rra	r7		;
    44a4:	07 11       	rra	r7		;
    44a6:	0e 46       	mov	r6,	r14	;
    44a8:	0f 47       	mov	r7,	r15	;
    44aa:	12 c3       	clrc			
    44ac:	0f 10       	rrc	r15		;
    44ae:	0e 10       	rrc	r14		;
    44b0:	12 c3       	clrc			
    44b2:	0f 10       	rrc	r15		;
    44b4:	0e 10       	rrc	r14		;
    44b6:	12 c3       	clrc			
    44b8:	0f 10       	rrc	r15		;
    44ba:	0e 10       	rrc	r14		;
    44bc:	12 c3       	clrc			
    44be:	0f 10       	rrc	r15		;
    44c0:	0e 10       	rrc	r14		;
    44c2:	12 c3       	clrc			
    44c4:	0f 10       	rrc	r15		;
    44c6:	0e 10       	rrc	r14		;
    44c8:	12 c3       	clrc			
    44ca:	0f 10       	rrc	r15		;
    44cc:	0e 10       	rrc	r14		;
    44ce:	12 c3       	clrc			
    44d0:	0f 10       	rrc	r15		;
    44d2:	0e 10       	rrc	r14		;
    44d4:	12 c3       	clrc			
    44d6:	0f 10       	rrc	r15		;
    44d8:	0e 10       	rrc	r14		;
    44da:	12 c3       	clrc			
    44dc:	0f 10       	rrc	r15		;
    44de:	0e 10       	rrc	r14		;
    44e0:	12 c3       	clrc			
    44e2:	0f 10       	rrc	r15		;
    44e4:	0e 10       	rrc	r14		;
    44e6:	12 c3       	clrc			
    44e8:	0f 10       	rrc	r15		;
    44ea:	0e 10       	rrc	r14		;
    44ec:	12 c3       	clrc			
    44ee:	0f 10       	rrc	r15		;
    44f0:	0e 10       	rrc	r14		;
    44f2:	12 c3       	clrc			
    44f4:	0f 10       	rrc	r15		;
    44f6:	0e 10       	rrc	r14		;
    44f8:	12 c3       	clrc			
    44fa:	0f 10       	rrc	r15		;
    44fc:	0e 10       	rrc	r14		;
    44fe:	12 c3       	clrc			
    4500:	0f 10       	rrc	r15		;
    4502:	0e 10       	rrc	r14		;
    4504:	0e 86       	sub	r6,	r14	;
    4506:	0f 77       	subc	r7,	r15	;
    4508:	3e f0 ff 01 	and	#511,	r14	;#0x01ff
    450c:	0e 5e       	rla	r14		;
    450e:	8e 4c 88 15 	mov	r12,	5512(r14); 0x1588
    4512:	4e 43       	clr.b	r14		;
    4514:	4f 43       	clr.b	r15		;
    4516:	0c 48       	mov	r8,	r12	;
    4518:	30 40 14 41 	br	#0x4114		;

0000451c <.L32>:
    451c:	3c 40 fd ff 	mov	#-3,	r12	;#0xfffd
    4520:	3d 43       	mov	#-1,	r13	;r3 As==11
    4522:	31 50 16 00 	add	#22,	r1	;#0x0016
    4526:	34 41       	pop	r4		;
    4528:	35 41       	pop	r5		;
    452a:	36 41       	pop	r6		;
    452c:	37 41       	pop	r7		;
    452e:	38 41       	pop	r8		;
    4530:	3a 41       	pop	r10		;
    4532:	30 41       	ret			

00004534 <.L33>:
    4534:	18 41 08 00 	mov	8(r1),	r8	;
    4538:	4e 43       	clr.b	r14		;
    453a:	4f 43       	clr.b	r15		;
    453c:	75 3e       	jmp	$-788    	;abs 0x4228

0000453e <.L52>:
    453e:	04 9f       	cmp	r15,	r4	;
    4540:	6e 23       	jnz	$-290    	;abs 0x441e
    4542:	1e 91 0c 00 	cmp	12(r1),	r14	;0x0000c
    4546:	67 2b       	jnc	$-304    	;abs 0x4416
    4548:	6a 3f       	jmp	$-298    	;abs 0x441e

0000454a <.L53>:
    454a:	7f 40 06 00 	mov.b	#6,	r15	;
    454e:	0f 9a       	cmp	r10,	r15	;
    4550:	6e 2b       	jnc	$-290    	;abs 0x442e
    4552:	0d 5d       	rla	r13		;
    4554:	0d 5d       	rla	r13		;
    4556:	0d 5d       	rla	r13		;
    4558:	0d 5d       	rla	r13		;
    455a:	0d 5d       	rla	r13		;
    455c:	3d f0 ff 00 	and	#255,	r13	;#0x00ff

00004560 <.L10>:
    4560:	4d 5b       	add.b	r11,	r13	;
    4562:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    4566:	c5 4d 00 00 	mov.b	r13,	0(r5)	;
    456a:	0d 45       	mov	r5,	r13	;
    456c:	2d 53       	incd	r13		;
    456e:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    4572:	c5 4a 01 00 	mov.b	r10,	1(r5)	;
    4576:	6c 3f       	jmp	$-294    	;abs 0x4450

00004578 <.L51>:
    4578:	7d 40 03 00 	mov.b	#3,	r13	;
    457c:	1d 91 14 00 	cmp	20(r1),	r13	;0x00014
    4580:	3a 2b       	jnc	$-394    	;abs 0x43f6
    4582:	6e 43       	mov.b	#2,	r14	;r3 As==10
    4584:	7d 40 20 00 	mov.b	#32,	r13	;#0x0020
    4588:	eb 3f       	jmp	$-40     	;abs 0x4560

0000458a <.L36>:
    458a:	4e 43       	clr.b	r14		;
    458c:	4f 43       	clr.b	r15		;
    458e:	4c 3e       	jmp	$-870    	;abs 0x4228

00004590 <main>:
    4590:	b0 12 24 40 	call	#16420		;#0x4024
    4594:	4c 43       	clr.b	r12		;
    4596:	30 41       	ret			

00004598 <getchar_uart>:
    4598:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    459c:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    45a0:	30 41       	ret			

000045a2 <putchar_uart>:
    45a2:	82 4c 06 00 	mov	r12,	&0x0006	;
    45a6:	82 4d 08 00 	mov	r13,	&0x0008	;
    45aa:	30 41       	ret			

000045ac <memset>:
    45ac:	0e 5c       	add	r12,	r14	;

000045ae <.LVL2>:
    45ae:	0f 4c       	mov	r12,	r15	;

000045b0 <.L2>:
    45b0:	0f 9e       	cmp	r14,	r15	;
    45b2:	01 20       	jnz	$+4      	;abs 0x45b6

000045b4 <.Loc.104.1>:
    45b4:	30 41       	ret			

000045b6 <.L3>:
    45b6:	1f 53       	inc	r15		;

000045b8 <.LVL4>:
    45b8:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    45bc:	f9 3f       	jmp	$-12     	;abs 0x45b0

