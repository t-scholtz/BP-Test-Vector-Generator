Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 52 43 	call	#17234		;#0x4352
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <rle_encode_block>:
    4024:	0a 12       	push	r10		;
    4026:	08 12       	push	r8		;
    4028:	07 12       	push	r7		;
    402a:	06 12       	push	r6		;
    402c:	05 12       	push	r5		;
    402e:	04 12       	push	r4		;
    4030:	31 80 06 00 	sub	#6,	r1	;
    4034:	81 4c 04 00 	mov	r12,	4(r1)	;
    4038:	81 4d 02 00 	mov	r13,	2(r1)	;
    403c:	37 43       	mov	#-1,	r7	;r3 As==11
    403e:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    4042:	4c 43       	clr.b	r12		;
    4044:	4d 43       	clr.b	r13		;
    4046:	04 4c       	mov	r12,	r4	;
    4048:	05 4d       	mov	r13,	r5	;

0000404a <.L12>:
    404a:	0a 44       	mov	r4,	r10	;
    404c:	0a 5a       	rla	r10		;
    404e:	0a 5a       	rla	r10		;
    4050:	1a 51 04 00 	add	4(r1),	r10	;
    4054:	0f 4c       	mov	r12,	r15	;
    4056:	0f 5f       	rla	r15		;
    4058:	0f 5f       	rla	r15		;
    405a:	1f 51 02 00 	add	2(r1),	r15	;
    405e:	18 3c       	jmp	$+50     	;abs 0x4090

00004060 <.L22>:
    4060:	05 93       	cmp	#0,	r5	;r3 As==00
    4062:	4d 24       	jz	$+156    	;abs 0x40fe

00004064 <.L10>:
    4064:	14 53       	inc	r4		;
    4066:	05 63       	adc	r5		;
    4068:	2e 4a       	mov	@r10,	r14	;
    406a:	18 4a 02 00 	mov	2(r10),	r8	;
    406e:	2a 52       	add	#4,	r10	;r2 As==10
    4070:	06 4c       	mov	r12,	r6	;
    4072:	16 53       	inc	r6		;
    4074:	0b 4d       	mov	r13,	r11	;
    4076:	0b 63       	adc	r11		;
    4078:	8f 4e 00 00 	mov	r14,	0(r15)	;
    407c:	8f 48 02 00 	mov	r8,	2(r15)	;
    4080:	2f 52       	add	#4,	r15	;r2 As==10
    4082:	07 9e       	cmp	r14,	r7	;
    4084:	11 24       	jz	$+36     	;abs 0x40a8

00004086 <.L13>:
    4086:	07 4e       	mov	r14,	r7	;
    4088:	81 48 00 00 	mov	r8,	0(r1)	;
    408c:	0c 46       	mov	r6,	r12	;
    408e:	0d 4b       	mov	r11,	r13	;

00004090 <.L3>:
    4090:	4b 43       	clr.b	r11		;
    4092:	0b 95       	cmp	r5,	r11	;
    4094:	e5 37       	jge	$-52     	;abs 0x4060

00004096 <.L1>:
    4096:	31 50 06 00 	add	#6,	r1	;
    409a:	34 41       	pop	r4		;
    409c:	35 41       	pop	r5		;
    409e:	36 41       	pop	r6		;
    40a0:	37 41       	pop	r7		;
    40a2:	38 41       	pop	r8		;
    40a4:	3a 41       	pop	r10		;
    40a6:	30 41       	ret			

000040a8 <.L21>:
    40a8:	81 98 00 00 	cmp	r8,	0(r1)	;
    40ac:	ec 23       	jnz	$-38     	;abs 0x4086
    40ae:	0a 44       	mov	r4,	r10	;
    40b0:	0a 5a       	rla	r10		;
    40b2:	0a 5a       	rla	r10		;
    40b4:	1a 51 04 00 	add	4(r1),	r10	;
    40b8:	4f 43       	clr.b	r15		;
    40ba:	0d 3c       	jmp	$+28     	;abs 0x40d6

000040bc <.L14>:
    40bc:	0b 4a       	mov	r10,	r11	;
    40be:	2a 52       	add	#4,	r10	;r2 As==10
    40c0:	14 53       	inc	r4		;
    40c2:	05 63       	adc	r5		;
    40c4:	8b 9e 00 00 	cmp	r14,	0(r11)	;
    40c8:	1f 20       	jnz	$+64     	;abs 0x4108
    40ca:	8b 98 02 00 	cmp	r8,	2(r11)	;
    40ce:	1c 20       	jnz	$+58     	;abs 0x4108
    40d0:	5f 53       	inc.b	r15		;
    40d2:	3f f0 ff 00 	and	#255,	r15	;#0x00ff

000040d6 <.L4>:
    40d6:	24 92       	cmp	#4,	r4	;r2 As==10
    40d8:	f1 23       	jnz	$-28     	;abs 0x40bc
    40da:	05 93       	cmp	#0,	r5	;r3 As==00
    40dc:	ef 23       	jnz	$-32     	;abs 0x40bc
    40de:	2c 53       	incd	r12		;
    40e0:	0d 63       	adc	r13		;
    40e2:	06 56       	rla	r6		;
    40e4:	06 56       	rla	r6		;
    40e6:	16 51 02 00 	add	2(r1),	r6	;
    40ea:	4a 4f       	mov.b	r15,	r10	;
    40ec:	0b 43       	clr	r11		;
    40ee:	86 4a 00 00 	mov	r10,	0(r6)	;
    40f2:	86 4b 02 00 	mov	r11,	2(r6)	;
    40f6:	37 43       	mov	#-1,	r7	;r3 As==11
    40f8:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    40fc:	a6 3f       	jmp	$-178    	;abs 0x404a

000040fe <.L20>:
    40fe:	78 40 03 00 	mov.b	#3,	r8	;
    4102:	08 94       	cmp	r4,	r8	;
    4104:	af 2f       	jc	$-160    	;abs 0x4064
    4106:	c7 3f       	jmp	$-112    	;abs 0x4096

00004108 <.L9>:
    4108:	0a 4c       	mov	r12,	r10	;
    410a:	2a 53       	incd	r10		;
    410c:	0e 46       	mov	r6,	r14	;
    410e:	0e 5e       	rla	r14		;
    4110:	0e 5e       	rla	r14		;
    4112:	1e 51 02 00 	add	2(r1),	r14	;
    4116:	47 4f       	mov.b	r15,	r7	;
    4118:	08 43       	clr	r8		;
    411a:	8e 47 00 00 	mov	r7,	0(r14)	;
    411e:	8e 48 02 00 	mov	r8,	2(r14)	;
    4122:	27 4b       	mov	@r11,	r7	;
    4124:	91 4b 02 00 	mov	2(r11),	0(r1)	;
    4128:	00 00 
    412a:	3c 50 03 00 	add	#3,	r12	;
    412e:	0d 63       	adc	r13		;
    4130:	0e 4a       	mov	r10,	r14	;
    4132:	0e 5e       	rla	r14		;
    4134:	0e 5e       	rla	r14		;
    4136:	1e 51 02 00 	add	2(r1),	r14	;
    413a:	8e 47 00 00 	mov	r7,	0(r14)	;
    413e:	ae 41 02 00 	mov	@r1,	2(r14)	;
    4142:	83 3f       	jmp	$-248    	;abs 0x404a

00004144 <rle_decode_block>:
    4144:	0a 12       	push	r10		;
    4146:	08 12       	push	r8		;
    4148:	07 12       	push	r7		;
    414a:	06 12       	push	r6		;
    414c:	05 12       	push	r5		;
    414e:	04 12       	push	r4		;
    4150:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    4154:	81 4c 04 00 	mov	r12,	4(r1)	;
    4158:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    415c:	81 4e 02 00 	mov	r14,	2(r1)	;
    4160:	81 4f 06 00 	mov	r15,	6(r1)	;
    4164:	4c 43       	clr.b	r12		;
    4166:	0c 9e       	cmp	r14,	r12	;
    4168:	79 34       	jge	$+244    	;abs 0x425c

0000416a <.L39>:
    416a:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    416e:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    4172:	44 43       	clr.b	r4		;
    4174:	45 43       	clr.b	r5		;
    4176:	06 44       	mov	r4,	r6	;
    4178:	07 45       	mov	r5,	r7	;
    417a:	0b 3c       	jmp	$+24     	;abs 0x4192

0000417c <.L35>:
    417c:	81 4d 00 00 	mov	r13,	0(r1)	;
    4180:	81 4e 08 00 	mov	r14,	8(r1)	;
    4184:	04 4a       	mov	r10,	r4	;
    4186:	05 4f       	mov	r15,	r5	;
    4188:	06 48       	mov	r8,	r6	;
    418a:	07 4b       	mov	r11,	r7	;

0000418c <.L26>:
    418c:	17 91 02 00 	cmp	2(r1),	r7	;
    4190:	84 34       	jge	$+266    	;abs 0x429a

00004192 <.L46>:
    4192:	08 46       	mov	r6,	r8	;
    4194:	18 53       	inc	r8		;
    4196:	0b 47       	mov	r7,	r11	;
    4198:	0b 63       	adc	r11		;
    419a:	0c 46       	mov	r6,	r12	;
    419c:	0c 5c       	rla	r12		;
    419e:	0c 5c       	rla	r12		;
    41a0:	1c 51 04 00 	add	4(r1),	r12	;
    41a4:	2d 4c       	mov	@r12,	r13	;
    41a6:	1e 4c 02 00 	mov	2(r12),	r14	;
    41aa:	0a 44       	mov	r4,	r10	;
    41ac:	1a 53       	inc	r10		;
    41ae:	0f 45       	mov	r5,	r15	;
    41b0:	0f 63       	adc	r15		;
    41b2:	0c 4a       	mov	r10,	r12	;
    41b4:	05 4f       	mov	r15,	r5	;
    41b6:	04 54       	rla	r4		;
    41b8:	04 54       	rla	r4		;
    41ba:	14 51 06 00 	add	6(r1),	r4	;
    41be:	84 4d 00 00 	mov	r13,	0(r4)	;
    41c2:	84 4e 02 00 	mov	r14,	2(r4)	;
    41c6:	2d 91       	cmp	@r1,	r13	;
    41c8:	d9 23       	jnz	$-76     	;abs 0x417c
    41ca:	1e 91 08 00 	cmp	8(r1),	r14	;
    41ce:	d6 23       	jnz	$-82     	;abs 0x417c
    41d0:	1b 91 02 00 	cmp	2(r1),	r11	;
    41d4:	10 38       	jl	$+34     	;abs 0x41f6
    41d6:	81 9b 02 00 	cmp	r11,	2(r1)	;
    41da:	0a 24       	jz	$+22     	;abs 0x41f0

000041dc <.L49>:
    41dc:	0d 45       	mov	r5,	r13	;

000041de <.L23>:
    41de:	31 50 0c 00 	add	#12,	r1	;#0x000c
    41e2:	34 41       	pop	r4		;
    41e4:	35 41       	pop	r5		;
    41e6:	36 41       	pop	r6		;
    41e8:	37 41       	pop	r7		;
    41ea:	38 41       	pop	r8		;
    41ec:	3a 41       	pop	r10		;
    41ee:	30 41       	ret			

000041f0 <.L52>:
    41f0:	18 91 0a 00 	cmp	10(r1),	r8	;0x0000a
    41f4:	f3 2f       	jc	$-24     	;abs 0x41dc

000041f6 <.L40>:
    41f6:	26 53       	incd	r6		;
    41f8:	07 63       	adc	r7		;
    41fa:	08 58       	rla	r8		;
    41fc:	08 58       	rla	r8		;
    41fe:	18 51 04 00 	add	4(r1),	r8	;
    4202:	25 48       	mov	@r8,	r5	;
    4204:	14 48 02 00 	mov	2(r8),	r4	;
    4208:	4c 43       	clr.b	r12		;
    420a:	0c 94       	cmp	r4,	r12	;
    420c:	36 34       	jge	$+110    	;abs 0x427a

0000420e <.L41>:
    420e:	4c 43       	clr.b	r12		;
    4210:	0c 9f       	cmp	r15,	r12	;
    4212:	37 38       	jl	$+112    	;abs 0x4282
    4214:	0f 93       	cmp	#0,	r15	;r3 As==00
    4216:	3c 24       	jz	$+122    	;abs 0x4290

00004218 <.L42>:
    4218:	0c 4a       	mov	r10,	r12	;
    421a:	0c 5c       	rla	r12		;
    421c:	0c 5c       	rla	r12		;
    421e:	1c 51 06 00 	add	6(r1),	r12	;
    4222:	08 4a       	mov	r10,	r8	;
    4224:	08 55       	add	r5,	r8	;
    4226:	0b 4f       	mov	r15,	r11	;
    4228:	0b 64       	addc	r4,	r11	;
    422a:	04 4a       	mov	r10,	r4	;
    422c:	05 4f       	mov	r15,	r5	;
    422e:	0a 48       	mov	r8,	r10	;
    4230:	02 3c       	jmp	$+6      	;abs 0x4236

00004232 <.L43>:
    4232:	24 92       	cmp	#4,	r4	;r2 As==10
    4234:	10 24       	jz	$+34     	;abs 0x4256

00004236 <.L45>:
    4236:	14 53       	inc	r4		;
    4238:	05 63       	adc	r5		;
    423a:	8c 4d 00 00 	mov	r13,	0(r12)	;
    423e:	8c 4e 02 00 	mov	r14,	2(r12)	;
    4242:	2c 52       	add	#4,	r12	;r2 As==10
    4244:	0a 94       	cmp	r4,	r10	;
    4246:	f5 23       	jnz	$-20     	;abs 0x4232
    4248:	0b 95       	cmp	r5,	r11	;
    424a:	f3 23       	jnz	$-24     	;abs 0x4232

0000424c <.L47>:
    424c:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    4250:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    4254:	9b 3f       	jmp	$-200    	;abs 0x418c

00004256 <.L55>:
    4256:	05 93       	cmp	#0,	r5	;r3 As==00
    4258:	ee 23       	jnz	$-34     	;abs 0x4236
    425a:	f8 3f       	jmp	$-14     	;abs 0x424c

0000425c <.L50>:
    425c:	0e 93       	cmp	#0,	r14	;r3 As==00
    425e:	02 20       	jnz	$+6      	;abs 0x4264
    4260:	0d 93       	cmp	#0,	r13	;r3 As==00
    4262:	83 23       	jnz	$-248    	;abs 0x416a

00004264 <.L34>:
    4264:	4c 43       	clr.b	r12		;
    4266:	4d 43       	clr.b	r13		;
    4268:	31 50 0c 00 	add	#12,	r1	;#0x000c
    426c:	34 41       	pop	r4		;
    426e:	35 41       	pop	r5		;
    4270:	36 41       	pop	r6		;
    4272:	37 41       	pop	r7		;
    4274:	38 41       	pop	r8		;
    4276:	3a 41       	pop	r10		;
    4278:	30 41       	ret			

0000427a <.L53>:
    427a:	04 93       	cmp	#0,	r4	;r3 As==00
    427c:	02 20       	jnz	$+6      	;abs 0x4282
    427e:	05 93       	cmp	#0,	r5	;r3 As==00
    4280:	c6 23       	jnz	$-114    	;abs 0x420e

00004282 <.L37>:
    4282:	04 4a       	mov	r10,	r4	;
    4284:	05 4f       	mov	r15,	r5	;
    4286:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    428a:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    428e:	7e 3f       	jmp	$-258    	;abs 0x418c

00004290 <.L54>:
    4290:	7c 40 03 00 	mov.b	#3,	r12	;
    4294:	0c 9a       	cmp	r10,	r12	;
    4296:	c0 2f       	jc	$-126    	;abs 0x4218
    4298:	f4 3f       	jmp	$-22     	;abs 0x4282

0000429a <.L51>:
    429a:	81 97 02 00 	cmp	r7,	2(r1)	;
    429e:	03 20       	jnz	$+8      	;abs 0x42a6
    42a0:	16 91 0a 00 	cmp	10(r1),	r6	;0x0000a
    42a4:	76 2b       	jnc	$-274    	;abs 0x4192

000042a6 <.L44>:
    42a6:	0c 44       	mov	r4,	r12	;
    42a8:	0d 45       	mov	r5,	r13	;
    42aa:	99 3f       	jmp	$-204    	;abs 0x41de

000042ac <benchmark_main>:
    42ac:	0a 12       	push	r10		;
    42ae:	08 12       	push	r8		;
    42b0:	07 12       	push	r7		;
    42b2:	06 12       	push	r6		;
    42b4:	05 12       	push	r5		;
    42b6:	31 80 40 00 	sub	#64,	r1	;#0x0040
    42ba:	0a 41       	mov	r1,	r10	;
    42bc:	08 41       	mov	r1,	r8	;
    42be:	38 50 10 00 	add	#16,	r8	;#0x0010

000042c2 <.L57>:
    42c2:	b0 12 5a 43 	call	#17242		;#0x435a
    42c6:	8a 4c 00 00 	mov	r12,	0(r10)	;
    42ca:	8a 4d 02 00 	mov	r13,	2(r10)	;
    42ce:	2a 52       	add	#4,	r10	;r2 As==10
    42d0:	0a 98       	cmp	r8,	r10	;
    42d2:	f7 23       	jnz	$-16     	;abs 0x42c2
    42d4:	0d 41       	mov	r1,	r13	;
    42d6:	3d 50 20 00 	add	#32,	r13	;#0x0020
    42da:	0c 41       	mov	r1,	r12	;
    42dc:	b0 12 24 40 	call	#16420		;#0x4024
    42e0:	05 4c       	mov	r12,	r5	;
    42e2:	06 4d       	mov	r13,	r6	;
    42e4:	4c 43       	clr.b	r12		;
    42e6:	0c 9d       	cmp	r13,	r12	;
    42e8:	2f 34       	jge	$+96     	;abs 0x4348

000042ea <.L64>:
    42ea:	0a 41       	mov	r1,	r10	;
    42ec:	3a 50 20 00 	add	#32,	r10	;#0x0020
    42f0:	07 45       	mov	r5,	r7	;
    42f2:	07 57       	rla	r7		;
    42f4:	07 57       	rla	r7		;
    42f6:	07 5a       	add	r10,	r7	;

000042f8 <.L60>:
    42f8:	3c 4a       	mov	@r10+,	r12	;
    42fa:	3d 4a       	mov	@r10+,	r13	;
    42fc:	b0 12 64 43 	call	#17252		;#0x4364
    4300:	0a 97       	cmp	r7,	r10	;
    4302:	fa 23       	jnz	$-10     	;abs 0x42f8

00004304 <.L58>:
    4304:	0f 48       	mov	r8,	r15	;
    4306:	0d 45       	mov	r5,	r13	;
    4308:	0e 46       	mov	r6,	r14	;
    430a:	0c 41       	mov	r1,	r12	;
    430c:	3c 50 20 00 	add	#32,	r12	;#0x0020
    4310:	b0 12 44 41 	call	#16708		;#0x4144
    4314:	4e 43       	clr.b	r14		;
    4316:	0e 9d       	cmp	r13,	r14	;
    4318:	12 34       	jge	$+38     	;abs 0x433e

0000431a <.L65>:
    431a:	0a 48       	mov	r8,	r10	;
    431c:	0c 5c       	rla	r12		;
    431e:	0c 5c       	rla	r12		;
    4320:	08 5c       	add	r12,	r8	;

00004322 <.L63>:
    4322:	3c 4a       	mov	@r10+,	r12	;
    4324:	3d 4a       	mov	@r10+,	r13	;
    4326:	b0 12 64 43 	call	#17252		;#0x4364
    432a:	0a 98       	cmp	r8,	r10	;
    432c:	fa 23       	jnz	$-10     	;abs 0x4322

0000432e <.L56>:
    432e:	31 50 40 00 	add	#64,	r1	;#0x0040
    4332:	35 41       	pop	r5		;
    4334:	36 41       	pop	r6		;
    4336:	37 41       	pop	r7		;
    4338:	38 41       	pop	r8		;
    433a:	3a 41       	pop	r10		;
    433c:	30 41       	ret			

0000433e <.L70>:
    433e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4340:	f6 23       	jnz	$-18     	;abs 0x432e
    4342:	0c 93       	cmp	#0,	r12	;r3 As==00
    4344:	ea 23       	jnz	$-42     	;abs 0x431a
    4346:	f3 3f       	jmp	$-24     	;abs 0x432e

00004348 <.L69>:
    4348:	0d 93       	cmp	#0,	r13	;r3 As==00
    434a:	dc 23       	jnz	$-70     	;abs 0x4304
    434c:	05 93       	cmp	#0,	r5	;r3 As==00
    434e:	cd 23       	jnz	$-100    	;abs 0x42ea
    4350:	d9 3f       	jmp	$-76     	;abs 0x4304

00004352 <main>:
    4352:	b0 12 ac 42 	call	#17068		;#0x42ac
    4356:	4c 43       	clr.b	r12		;
    4358:	30 41       	ret			

0000435a <getchar_uart>:
    435a:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    435e:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4362:	30 41       	ret			

00004364 <putchar_uart>:
    4364:	82 4c 06 00 	mov	r12,	&0x0006	;
    4368:	82 4d 08 00 	mov	r13,	&0x0008	;
    436c:	30 41       	ret			

