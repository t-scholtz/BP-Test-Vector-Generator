Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 9a 43 	call	#17306		;#0x439a
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <rle_encode_block>:
    401e:	0a 12       	push	r10		;
    4020:	08 12       	push	r8		;
    4022:	07 12       	push	r7		;
    4024:	06 12       	push	r6		;
    4026:	05 12       	push	r5		;
    4028:	04 12       	push	r4		;
    402a:	31 80 06 00 	sub	#6,	r1	;
    402e:	81 4c 02 00 	mov	r12,	2(r1)	;
    4032:	81 4d 04 00 	mov	r13,	4(r1)	;
    4036:	37 43       	mov	#-1,	r7	;r3 As==11
    4038:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    403c:	4c 43       	clr.b	r12		;
    403e:	4d 43       	clr.b	r13		;
    4040:	04 4c       	mov	r12,	r4	;
    4042:	05 4d       	mov	r13,	r5	;

00004044 <.L13>:
    4044:	0a 44       	mov	r4,	r10	;
    4046:	0a 5a       	rla	r10		;
    4048:	0a 5a       	rla	r10		;
    404a:	1a 51 02 00 	add	2(r1),	r10	;
    404e:	0f 4c       	mov	r12,	r15	;
    4050:	0f 5f       	rla	r15		;
    4052:	0f 5f       	rla	r15		;
    4054:	1f 51 04 00 	add	4(r1),	r15	;
    4058:	16 3c       	jmp	$+46     	;abs 0x4086

0000405a <.L14>:
    405a:	14 53       	inc	r4		;
    405c:	05 63       	adc	r5		;
    405e:	2e 4a       	mov	@r10,	r14	;
    4060:	18 4a 02 00 	mov	2(r10),	r8	;
    4064:	2a 52       	add	#4,	r10	;r2 As==10
    4066:	06 4c       	mov	r12,	r6	;
    4068:	16 53       	inc	r6		;
    406a:	0b 4d       	mov	r13,	r11	;
    406c:	0b 63       	adc	r11		;
    406e:	8f 4e 00 00 	mov	r14,	0(r15)	;
    4072:	8f 48 02 00 	mov	r8,	2(r15)	;
    4076:	2f 52       	add	#4,	r15	;r2 As==10
    4078:	07 9e       	cmp	r14,	r7	;
    407a:	17 24       	jz	$+48     	;abs 0x40aa

0000407c <.L17>:
    407c:	07 4e       	mov	r14,	r7	;
    407e:	81 48 00 00 	mov	r8,	0(r1)	;
    4082:	0c 46       	mov	r6,	r12	;
    4084:	0d 4b       	mov	r11,	r13	;

00004086 <.L3>:
    4086:	4e 43       	clr.b	r14		;
    4088:	0e 95       	cmp	r5,	r14	;
    408a:	06 38       	jl	$+14     	;abs 0x4098
    408c:	05 93       	cmp	#0,	r5	;r3 As==00
    408e:	e5 23       	jnz	$-52     	;abs 0x405a
    4090:	7b 40 03 00 	mov.b	#3,	r11	;
    4094:	0b 94       	cmp	r4,	r11	;
    4096:	e1 2f       	jc	$-60     	;abs 0x405a

00004098 <.L1>:
    4098:	31 50 06 00 	add	#6,	r1	;
    409c:	34 41       	pop	r4		;
    409e:	35 41       	pop	r5		;
    40a0:	36 41       	pop	r6		;
    40a2:	37 41       	pop	r7		;
    40a4:	38 41       	pop	r8		;
    40a6:	3a 41       	pop	r10		;
    40a8:	30 41       	ret			

000040aa <.L23>:
    40aa:	81 98 00 00 	cmp	r8,	0(r1)	;
    40ae:	e6 23       	jnz	$-50     	;abs 0x407c
    40b0:	0f 44       	mov	r4,	r15	;
    40b2:	0f 5f       	rla	r15		;
    40b4:	0f 5f       	rla	r15		;
    40b6:	1f 51 02 00 	add	2(r1),	r15	;
    40ba:	47 43       	clr.b	r7		;
    40bc:	07 3c       	jmp	$+16     	;abs 0x40cc

000040be <.L20>:
    40be:	4a 47       	mov.b	r7,	r10	;
    40c0:	5a 53       	inc.b	r10		;
    40c2:	47 4a       	mov.b	r10,	r7	;
    40c4:	14 53       	inc	r4		;
    40c6:	05 63       	adc	r5		;
    40c8:	7a 93       	cmp.b	#-1,	r10	;r3 As==11
    40ca:	40 24       	jz	$+130    	;abs 0x414c

000040cc <.L4>:
    40cc:	24 92       	cmp	#4,	r4	;r2 As==10
    40ce:	2d 24       	jz	$+92     	;abs 0x412a

000040d0 <.L18>:
    40d0:	2a 4f       	mov	@r15,	r10	;
    40d2:	1b 4f 02 00 	mov	2(r15),	r11	;
    40d6:	2f 52       	add	#4,	r15	;r2 As==10
    40d8:	0a 9e       	cmp	r14,	r10	;
    40da:	02 20       	jnz	$+6      	;abs 0x40e0
    40dc:	0b 98       	cmp	r8,	r11	;
    40de:	ef 27       	jz	$-32     	;abs 0x40be

000040e0 <.L10>:
    40e0:	0f 4c       	mov	r12,	r15	;
    40e2:	2f 53       	incd	r15		;
    40e4:	0e 46       	mov	r6,	r14	;
    40e6:	0e 5e       	rla	r14		;
    40e8:	0e 5e       	rla	r14		;
    40ea:	1e 51 04 00 	add	4(r1),	r14	;
    40ee:	4a 47       	mov.b	r7,	r10	;
    40f0:	0b 43       	clr	r11		;
    40f2:	8e 4a 00 00 	mov	r10,	0(r14)	;
    40f6:	8e 4b 02 00 	mov	r11,	2(r14)	;

000040fa <.L11>:
    40fa:	0e 44       	mov	r4,	r14	;
    40fc:	0e 5e       	rla	r14		;
    40fe:	0e 5e       	rla	r14		;
    4100:	1e 51 02 00 	add	2(r1),	r14	;
    4104:	27 4e       	mov	@r14,	r7	;
    4106:	91 4e 02 00 	mov	2(r14),	0(r1)	;
    410a:	00 00 
    410c:	3c 50 03 00 	add	#3,	r12	;
    4110:	0d 63       	adc	r13		;
    4112:	0e 4f       	mov	r15,	r14	;
    4114:	0e 5e       	rla	r14		;
    4116:	0e 5e       	rla	r14		;
    4118:	1e 51 04 00 	add	4(r1),	r14	;
    411c:	8e 47 00 00 	mov	r7,	0(r14)	;
    4120:	ae 41 02 00 	mov	@r1,	2(r14)	;
    4124:	14 53       	inc	r4		;
    4126:	05 63       	adc	r5		;
    4128:	8d 3f       	jmp	$-228    	;abs 0x4044

0000412a <.L24>:
    412a:	05 93       	cmp	#0,	r5	;r3 As==00
    412c:	d1 23       	jnz	$-92     	;abs 0x40d0
    412e:	0f 4c       	mov	r12,	r15	;
    4130:	2f 53       	incd	r15		;
    4132:	0e 4d       	mov	r13,	r14	;
    4134:	0e 63       	adc	r14		;
    4136:	06 56       	rla	r6		;
    4138:	06 56       	rla	r6		;
    413a:	16 51 04 00 	add	4(r1),	r6	;
    413e:	4c 47       	mov.b	r7,	r12	;
    4140:	0d 43       	clr	r13		;
    4142:	86 4c 00 00 	mov	r12,	0(r6)	;
    4146:	86 4d 02 00 	mov	r13,	2(r6)	;
    414a:	10 3c       	jmp	$+34     	;abs 0x416c

0000414c <.L5>:
    414c:	0f 4c       	mov	r12,	r15	;
    414e:	2f 53       	incd	r15		;
    4150:	0e 4d       	mov	r13,	r14	;
    4152:	0e 63       	adc	r14		;
    4154:	06 56       	rla	r6		;
    4156:	06 56       	rla	r6		;
    4158:	16 51 04 00 	add	4(r1),	r6	;
    415c:	b6 40 ff 00 	mov	#255,	0(r6)	;#0x00ff
    4160:	00 00 
    4162:	86 43 02 00 	mov	#0,	2(r6)	;r3 As==00
    4166:	4a 43       	clr.b	r10		;
    4168:	0a 95       	cmp	r5,	r10	;
    416a:	06 34       	jge	$+14     	;abs 0x4178

0000416c <.L16>:
    416c:	0c 4f       	mov	r15,	r12	;
    416e:	0d 4e       	mov	r14,	r13	;
    4170:	37 43       	mov	#-1,	r7	;r3 As==11
    4172:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    4176:	66 3f       	jmp	$-306    	;abs 0x4044

00004178 <.L25>:
    4178:	05 93       	cmp	#0,	r5	;r3 As==00
    417a:	bf 23       	jnz	$-128    	;abs 0x40fa
    417c:	78 40 03 00 	mov.b	#3,	r8	;
    4180:	08 94       	cmp	r4,	r8	;
    4182:	f4 2b       	jnc	$-22     	;abs 0x416c
    4184:	ba 3f       	jmp	$-138    	;abs 0x40fa

00004186 <rle_decode_block>:
    4186:	0a 12       	push	r10		;
    4188:	08 12       	push	r8		;
    418a:	07 12       	push	r7		;
    418c:	06 12       	push	r6		;
    418e:	05 12       	push	r5		;
    4190:	04 12       	push	r4		;
    4192:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    4196:	81 4c 04 00 	mov	r12,	4(r1)	;
    419a:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    419e:	81 4e 02 00 	mov	r14,	2(r1)	;
    41a2:	81 4f 06 00 	mov	r15,	6(r1)	;
    41a6:	4c 43       	clr.b	r12		;
    41a8:	0c 9e       	cmp	r14,	r12	;
    41aa:	09 34       	jge	$+20     	;abs 0x41be

000041ac <.L42>:
    41ac:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    41b0:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    41b4:	4d 43       	clr.b	r13		;
    41b6:	47 43       	clr.b	r7		;
    41b8:	04 4d       	mov	r13,	r4	;
    41ba:	05 4d       	mov	r13,	r5	;
    41bc:	6b 3c       	jmp	$+216    	;abs 0x4294

000041be <.L53>:
    41be:	0e 93       	cmp	#0,	r14	;r3 As==00
    41c0:	02 20       	jnz	$+6      	;abs 0x41c6
    41c2:	0d 93       	cmp	#0,	r13	;r3 As==00
    41c4:	f3 23       	jnz	$-24     	;abs 0x41ac

000041c6 <.L37>:
    41c6:	4a 43       	clr.b	r10		;
    41c8:	4b 43       	clr.b	r11		;
    41ca:	09 3c       	jmp	$+20     	;abs 0x41de

000041cc <.L59>:
    41cc:	1f 91 08 00 	cmp	8(r1),	r15	;
    41d0:	7c 20       	jnz	$+250    	;abs 0x42ca
    41d2:	16 91 02 00 	cmp	2(r1),	r6	;
    41d6:	11 38       	jl	$+36     	;abs 0x41fa
    41d8:	81 96 02 00 	cmp	r6,	2(r1)	;
    41dc:	0b 24       	jz	$+24     	;abs 0x41f4

000041de <.L26>:
    41de:	0c 4a       	mov	r10,	r12	;
    41e0:	0d 4b       	mov	r11,	r13	;
    41e2:	31 50 0c 00 	add	#12,	r1	;#0x000c
    41e6:	34 41       	pop	r4		;
    41e8:	35 41       	pop	r5		;
    41ea:	36 41       	pop	r6		;
    41ec:	37 41       	pop	r7		;
    41ee:	38 41       	pop	r8		;
    41f0:	3a 41       	pop	r10		;
    41f2:	30 41       	ret			

000041f4 <.L54>:
    41f4:	18 91 0a 00 	cmp	10(r1),	r8	;0x0000a
    41f8:	f2 2f       	jc	$-26     	;abs 0x41de

000041fa <.L43>:
    41fa:	24 53       	incd	r4		;
    41fc:	05 63       	adc	r5		;
    41fe:	08 58       	rla	r8		;
    4200:	08 58       	rla	r8		;
    4202:	18 51 04 00 	add	4(r1),	r8	;
    4206:	26 48       	mov	@r8,	r6	;
    4208:	18 48 02 00 	mov	2(r8),	r8	;
    420c:	4c 43       	clr.b	r12		;
    420e:	0c 98       	cmp	r8,	r12	;
    4210:	22 34       	jge	$+70     	;abs 0x4256

00004212 <.L44>:
    4212:	4c 43       	clr.b	r12		;
    4214:	0c 9b       	cmp	r11,	r12	;
    4216:	2e 38       	jl	$+94     	;abs 0x4274
    4218:	0b 93       	cmp	#0,	r11	;r3 As==00
    421a:	28 24       	jz	$+82     	;abs 0x426c

0000421c <.L45>:
    421c:	0c 4a       	mov	r10,	r12	;
    421e:	0c 5c       	rla	r12		;
    4220:	0c 5c       	rla	r12		;
    4222:	1c 51 06 00 	add	6(r1),	r12	;
    4226:	1d 53       	inc	r13		;
    4228:	07 63       	adc	r7		;
    422a:	0d 56       	add	r6,	r13	;
    422c:	07 68       	addc	r8,	r7	;

0000422e <.L48>:
    422e:	1a 53       	inc	r10		;
    4230:	0b 63       	adc	r11		;
    4232:	8c 4e 00 00 	mov	r14,	0(r12)	;
    4236:	8c 4f 02 00 	mov	r15,	2(r12)	;
    423a:	2c 52       	add	#4,	r12	;r2 As==10
    423c:	0a 9d       	cmp	r13,	r10	;
    423e:	21 24       	jz	$+68     	;abs 0x4282

00004240 <.L46>:
    4240:	2a 92       	cmp	#4,	r10	;r2 As==10
    4242:	f5 23       	jnz	$-20     	;abs 0x422e
    4244:	0b 93       	cmp	#0,	r11	;r3 As==00
    4246:	f3 23       	jnz	$-24     	;abs 0x422e
    4248:	0d 4a       	mov	r10,	r13	;
    424a:	07 4b       	mov	r11,	r7	;
    424c:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    4250:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    4254:	1c 3c       	jmp	$+58     	;abs 0x428e

00004256 <.L55>:
    4256:	08 93       	cmp	#0,	r8	;r3 As==00
    4258:	02 20       	jnz	$+6      	;abs 0x425e
    425a:	06 93       	cmp	#0,	r6	;r3 As==00
    425c:	da 23       	jnz	$-74     	;abs 0x4212

0000425e <.L39>:
    425e:	0d 4a       	mov	r10,	r13	;
    4260:	07 4b       	mov	r11,	r7	;
    4262:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    4266:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    426a:	11 3c       	jmp	$+36     	;abs 0x428e

0000426c <.L56>:
    426c:	7c 40 03 00 	mov.b	#3,	r12	;
    4270:	0c 9a       	cmp	r10,	r12	;
    4272:	d4 2f       	jc	$-86     	;abs 0x421c

00004274 <.L40>:
    4274:	0d 4a       	mov	r10,	r13	;
    4276:	07 4b       	mov	r11,	r7	;
    4278:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    427c:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    4280:	06 3c       	jmp	$+14     	;abs 0x428e

00004282 <.L57>:
    4282:	0b 97       	cmp	r7,	r11	;
    4284:	dd 23       	jnz	$-68     	;abs 0x4240
    4286:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    428a:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11

0000428e <.L29>:
    428e:	15 91 02 00 	cmp	2(r1),	r5	;
    4292:	24 34       	jge	$+74     	;abs 0x42dc

00004294 <.L49>:
    4294:	08 44       	mov	r4,	r8	;
    4296:	18 53       	inc	r8		;
    4298:	06 45       	mov	r5,	r6	;
    429a:	06 63       	adc	r6		;
    429c:	0c 44       	mov	r4,	r12	;
    429e:	0c 5c       	rla	r12		;
    42a0:	0c 5c       	rla	r12		;
    42a2:	1c 51 04 00 	add	4(r1),	r12	;
    42a6:	2e 4c       	mov	@r12,	r14	;
    42a8:	1f 4c 02 00 	mov	2(r12),	r15	;
    42ac:	0a 4d       	mov	r13,	r10	;
    42ae:	1a 53       	inc	r10		;
    42b0:	0b 47       	mov	r7,	r11	;
    42b2:	0b 63       	adc	r11		;
    42b4:	0c 4d       	mov	r13,	r12	;
    42b6:	0c 5c       	rla	r12		;
    42b8:	0c 5c       	rla	r12		;
    42ba:	1c 51 06 00 	add	6(r1),	r12	;
    42be:	8c 4e 00 00 	mov	r14,	0(r12)	;
    42c2:	8c 4f 02 00 	mov	r15,	2(r12)	;
    42c6:	2e 91       	cmp	@r1,	r14	;
    42c8:	81 27       	jz	$-252    	;abs 0x41cc

000042ca <.L38>:
    42ca:	81 4e 00 00 	mov	r14,	0(r1)	;
    42ce:	81 4f 08 00 	mov	r15,	8(r1)	;
    42d2:	0d 4a       	mov	r10,	r13	;
    42d4:	07 4b       	mov	r11,	r7	;
    42d6:	04 48       	mov	r8,	r4	;
    42d8:	05 46       	mov	r6,	r5	;
    42da:	d9 3f       	jmp	$-76     	;abs 0x428e

000042dc <.L58>:
    42dc:	81 95 02 00 	cmp	r5,	2(r1)	;
    42e0:	03 20       	jnz	$+8      	;abs 0x42e8
    42e2:	14 91 0a 00 	cmp	10(r1),	r4	;0x0000a
    42e6:	d6 2b       	jnc	$-82     	;abs 0x4294

000042e8 <.L47>:
    42e8:	0a 4d       	mov	r13,	r10	;
    42ea:	0b 47       	mov	r7,	r11	;
    42ec:	78 3f       	jmp	$-270    	;abs 0x41de

000042ee <benchmark_main>:
    42ee:	0a 12       	push	r10		;
    42f0:	08 12       	push	r8		;
    42f2:	07 12       	push	r7		;
    42f4:	04 12       	push	r4		;
    42f6:	31 80 40 00 	sub	#64,	r1	;#0x0040
    42fa:	0a 41       	mov	r1,	r10	;
    42fc:	3a 50 30 00 	add	#48,	r10	;#0x0030
    4300:	04 41       	mov	r1,	r4	;
    4302:	34 50 40 00 	add	#64,	r4	;#0x0040

00004306 <.L61>:
    4306:	b0 12 a2 43 	call	#17314		;#0x43a2
    430a:	8a 4c 00 00 	mov	r12,	0(r10)	;
    430e:	8a 4d 02 00 	mov	r13,	2(r10)	;
    4312:	2a 52       	add	#4,	r10	;r2 As==10
    4314:	0a 94       	cmp	r4,	r10	;
    4316:	f7 23       	jnz	$-16     	;abs 0x4306
    4318:	0d 41       	mov	r1,	r13	;
    431a:	3d 50 10 00 	add	#16,	r13	;#0x0010
    431e:	0c 41       	mov	r1,	r12	;
    4320:	3c 50 30 00 	add	#48,	r12	;#0x0030
    4324:	b0 12 1e 40 	call	#16414		;#0x401e
    4328:	04 4c       	mov	r12,	r4	;
    432a:	07 4d       	mov	r13,	r7	;
    432c:	4c 43       	clr.b	r12		;
    432e:	0c 9d       	cmp	r13,	r12	;
    4330:	2a 34       	jge	$+86     	;abs 0x4386

00004332 <.L68>:
    4332:	0a 41       	mov	r1,	r10	;
    4334:	3a 50 10 00 	add	#16,	r10	;#0x0010
    4338:	08 44       	mov	r4,	r8	;
    433a:	08 58       	rla	r8		;
    433c:	08 58       	rla	r8		;
    433e:	08 5a       	add	r10,	r8	;

00004340 <.L64>:
    4340:	3c 4a       	mov	@r10+,	r12	;
    4342:	3d 4a       	mov	@r10+,	r13	;
    4344:	b0 12 ac 43 	call	#17324		;#0x43ac
    4348:	0a 98       	cmp	r8,	r10	;
    434a:	fa 23       	jnz	$-10     	;abs 0x4340

0000434c <.L62>:
    434c:	0f 41       	mov	r1,	r15	;
    434e:	0d 44       	mov	r4,	r13	;
    4350:	0e 47       	mov	r7,	r14	;
    4352:	0c 41       	mov	r1,	r12	;
    4354:	3c 50 10 00 	add	#16,	r12	;#0x0010
    4358:	b0 12 86 41 	call	#16774		;#0x4186
    435c:	4e 43       	clr.b	r14		;
    435e:	0e 9d       	cmp	r13,	r14	;
    4360:	17 34       	jge	$+48     	;abs 0x4390

00004362 <.L69>:
    4362:	0a 41       	mov	r1,	r10	;
    4364:	0c 5c       	rla	r12		;
    4366:	0c 5c       	rla	r12		;
    4368:	08 4c       	mov	r12,	r8	;
    436a:	08 5a       	add	r10,	r8	;

0000436c <.L67>:
    436c:	3c 4a       	mov	@r10+,	r12	;
    436e:	3d 4a       	mov	@r10+,	r13	;
    4370:	b0 12 ac 43 	call	#17324		;#0x43ac
    4374:	0a 98       	cmp	r8,	r10	;
    4376:	fa 23       	jnz	$-10     	;abs 0x436c

00004378 <.L60>:
    4378:	31 50 40 00 	add	#64,	r1	;#0x0040
    437c:	34 41       	pop	r4		;
    437e:	37 41       	pop	r7		;
    4380:	38 41       	pop	r8		;
    4382:	3a 41       	pop	r10		;
    4384:	30 41       	ret			

00004386 <.L73>:
    4386:	0d 93       	cmp	#0,	r13	;r3 As==00
    4388:	e1 23       	jnz	$-60     	;abs 0x434c
    438a:	04 93       	cmp	#0,	r4	;r3 As==00
    438c:	d2 23       	jnz	$-90     	;abs 0x4332
    438e:	de 3f       	jmp	$-66     	;abs 0x434c

00004390 <.L74>:
    4390:	0d 93       	cmp	#0,	r13	;r3 As==00
    4392:	f2 23       	jnz	$-26     	;abs 0x4378
    4394:	0c 93       	cmp	#0,	r12	;r3 As==00
    4396:	e5 23       	jnz	$-52     	;abs 0x4362
    4398:	ef 3f       	jmp	$-32     	;abs 0x4378

0000439a <main>:
    439a:	b0 12 ee 42 	call	#17134		;#0x42ee
    439e:	4c 43       	clr.b	r12		;
    43a0:	30 41       	ret			

000043a2 <getchar_uart>:
    43a2:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    43a6:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    43aa:	30 41       	ret			

000043ac <putchar_uart>:
    43ac:	82 4c 06 00 	mov	r12,	&0x0006	;
    43b0:	82 4d 08 00 	mov	r13,	&0x0008	;
    43b4:	30 41       	ret			

