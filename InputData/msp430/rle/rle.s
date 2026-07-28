Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 4c 43 	call	#17228		;#0x434c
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
    402e:	81 4c 04 00 	mov	r12,	4(r1)	;
    4032:	81 4d 02 00 	mov	r13,	2(r1)	;
    4036:	37 43       	mov	#-1,	r7	;r3 As==11
    4038:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    403c:	4c 43       	clr.b	r12		;
    403e:	4d 43       	clr.b	r13		;
    4040:	04 4c       	mov	r12,	r4	;
    4042:	05 4d       	mov	r13,	r5	;

00004044 <.L12>:
    4044:	0a 44       	mov	r4,	r10	;
    4046:	0a 5a       	rla	r10		;
    4048:	0a 5a       	rla	r10		;
    404a:	1a 51 04 00 	add	4(r1),	r10	;
    404e:	0f 4c       	mov	r12,	r15	;
    4050:	0f 5f       	rla	r15		;
    4052:	0f 5f       	rla	r15		;
    4054:	1f 51 02 00 	add	2(r1),	r15	;
    4058:	18 3c       	jmp	$+50     	;abs 0x408a

0000405a <.L22>:
    405a:	05 93       	cmp	#0,	r5	;r3 As==00
    405c:	4d 24       	jz	$+156    	;abs 0x40f8

0000405e <.L10>:
    405e:	14 53       	inc	r4		;
    4060:	05 63       	adc	r5		;
    4062:	2e 4a       	mov	@r10,	r14	;
    4064:	18 4a 02 00 	mov	2(r10),	r8	;
    4068:	2a 52       	add	#4,	r10	;r2 As==10
    406a:	06 4c       	mov	r12,	r6	;
    406c:	16 53       	inc	r6		;
    406e:	0b 4d       	mov	r13,	r11	;
    4070:	0b 63       	adc	r11		;
    4072:	8f 4e 00 00 	mov	r14,	0(r15)	;
    4076:	8f 48 02 00 	mov	r8,	2(r15)	;
    407a:	2f 52       	add	#4,	r15	;r2 As==10
    407c:	07 9e       	cmp	r14,	r7	;
    407e:	11 24       	jz	$+36     	;abs 0x40a2

00004080 <.L13>:
    4080:	07 4e       	mov	r14,	r7	;
    4082:	81 48 00 00 	mov	r8,	0(r1)	;
    4086:	0c 46       	mov	r6,	r12	;
    4088:	0d 4b       	mov	r11,	r13	;

0000408a <.L3>:
    408a:	4b 43       	clr.b	r11		;
    408c:	0b 95       	cmp	r5,	r11	;
    408e:	e5 37       	jge	$-52     	;abs 0x405a

00004090 <.L1>:
    4090:	31 50 06 00 	add	#6,	r1	;
    4094:	34 41       	pop	r4		;
    4096:	35 41       	pop	r5		;
    4098:	36 41       	pop	r6		;
    409a:	37 41       	pop	r7		;
    409c:	38 41       	pop	r8		;
    409e:	3a 41       	pop	r10		;
    40a0:	30 41       	ret			

000040a2 <.L21>:
    40a2:	81 98 00 00 	cmp	r8,	0(r1)	;
    40a6:	ec 23       	jnz	$-38     	;abs 0x4080
    40a8:	0a 44       	mov	r4,	r10	;
    40aa:	0a 5a       	rla	r10		;
    40ac:	0a 5a       	rla	r10		;
    40ae:	1a 51 04 00 	add	4(r1),	r10	;
    40b2:	4f 43       	clr.b	r15		;
    40b4:	0d 3c       	jmp	$+28     	;abs 0x40d0

000040b6 <.L14>:
    40b6:	0b 4a       	mov	r10,	r11	;
    40b8:	2a 52       	add	#4,	r10	;r2 As==10
    40ba:	14 53       	inc	r4		;
    40bc:	05 63       	adc	r5		;
    40be:	8b 9e 00 00 	cmp	r14,	0(r11)	;
    40c2:	1f 20       	jnz	$+64     	;abs 0x4102
    40c4:	8b 98 02 00 	cmp	r8,	2(r11)	;
    40c8:	1c 20       	jnz	$+58     	;abs 0x4102
    40ca:	5f 53       	inc.b	r15		;
    40cc:	3f f0 ff 00 	and	#255,	r15	;#0x00ff

000040d0 <.L4>:
    40d0:	24 92       	cmp	#4,	r4	;r2 As==10
    40d2:	f1 23       	jnz	$-28     	;abs 0x40b6
    40d4:	05 93       	cmp	#0,	r5	;r3 As==00
    40d6:	ef 23       	jnz	$-32     	;abs 0x40b6
    40d8:	2c 53       	incd	r12		;
    40da:	0d 63       	adc	r13		;
    40dc:	06 56       	rla	r6		;
    40de:	06 56       	rla	r6		;
    40e0:	16 51 02 00 	add	2(r1),	r6	;
    40e4:	4a 4f       	mov.b	r15,	r10	;
    40e6:	0b 43       	clr	r11		;
    40e8:	86 4a 00 00 	mov	r10,	0(r6)	;
    40ec:	86 4b 02 00 	mov	r11,	2(r6)	;
    40f0:	37 43       	mov	#-1,	r7	;r3 As==11
    40f2:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    40f6:	a6 3f       	jmp	$-178    	;abs 0x4044

000040f8 <.L20>:
    40f8:	78 40 03 00 	mov.b	#3,	r8	;
    40fc:	08 94       	cmp	r4,	r8	;
    40fe:	af 2f       	jc	$-160    	;abs 0x405e
    4100:	c7 3f       	jmp	$-112    	;abs 0x4090

00004102 <.L9>:
    4102:	0a 4c       	mov	r12,	r10	;
    4104:	2a 53       	incd	r10		;
    4106:	0e 46       	mov	r6,	r14	;
    4108:	0e 5e       	rla	r14		;
    410a:	0e 5e       	rla	r14		;
    410c:	1e 51 02 00 	add	2(r1),	r14	;
    4110:	47 4f       	mov.b	r15,	r7	;
    4112:	08 43       	clr	r8		;
    4114:	8e 47 00 00 	mov	r7,	0(r14)	;
    4118:	8e 48 02 00 	mov	r8,	2(r14)	;
    411c:	27 4b       	mov	@r11,	r7	;
    411e:	91 4b 02 00 	mov	2(r11),	0(r1)	;
    4122:	00 00 
    4124:	3c 50 03 00 	add	#3,	r12	;
    4128:	0d 63       	adc	r13		;
    412a:	0e 4a       	mov	r10,	r14	;
    412c:	0e 5e       	rla	r14		;
    412e:	0e 5e       	rla	r14		;
    4130:	1e 51 02 00 	add	2(r1),	r14	;
    4134:	8e 47 00 00 	mov	r7,	0(r14)	;
    4138:	ae 41 02 00 	mov	@r1,	2(r14)	;
    413c:	83 3f       	jmp	$-248    	;abs 0x4044

0000413e <rle_decode_block>:
    413e:	0a 12       	push	r10		;
    4140:	08 12       	push	r8		;
    4142:	07 12       	push	r7		;
    4144:	06 12       	push	r6		;
    4146:	05 12       	push	r5		;
    4148:	04 12       	push	r4		;
    414a:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    414e:	81 4c 04 00 	mov	r12,	4(r1)	;
    4152:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4156:	81 4e 02 00 	mov	r14,	2(r1)	;
    415a:	81 4f 06 00 	mov	r15,	6(r1)	;
    415e:	4c 43       	clr.b	r12		;
    4160:	0c 9e       	cmp	r14,	r12	;
    4162:	79 34       	jge	$+244    	;abs 0x4256

00004164 <.L39>:
    4164:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    4168:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    416c:	44 43       	clr.b	r4		;
    416e:	45 43       	clr.b	r5		;
    4170:	06 44       	mov	r4,	r6	;
    4172:	07 45       	mov	r5,	r7	;
    4174:	0b 3c       	jmp	$+24     	;abs 0x418c

00004176 <.L35>:
    4176:	81 4d 00 00 	mov	r13,	0(r1)	;
    417a:	81 4e 08 00 	mov	r14,	8(r1)	;
    417e:	04 4a       	mov	r10,	r4	;
    4180:	05 4f       	mov	r15,	r5	;
    4182:	06 48       	mov	r8,	r6	;
    4184:	07 4b       	mov	r11,	r7	;

00004186 <.L26>:
    4186:	17 91 02 00 	cmp	2(r1),	r7	;
    418a:	84 34       	jge	$+266    	;abs 0x4294

0000418c <.L46>:
    418c:	08 46       	mov	r6,	r8	;
    418e:	18 53       	inc	r8		;
    4190:	0b 47       	mov	r7,	r11	;
    4192:	0b 63       	adc	r11		;
    4194:	0c 46       	mov	r6,	r12	;
    4196:	0c 5c       	rla	r12		;
    4198:	0c 5c       	rla	r12		;
    419a:	1c 51 04 00 	add	4(r1),	r12	;
    419e:	2d 4c       	mov	@r12,	r13	;
    41a0:	1e 4c 02 00 	mov	2(r12),	r14	;
    41a4:	0a 44       	mov	r4,	r10	;
    41a6:	1a 53       	inc	r10		;
    41a8:	0f 45       	mov	r5,	r15	;
    41aa:	0f 63       	adc	r15		;
    41ac:	0c 4a       	mov	r10,	r12	;
    41ae:	05 4f       	mov	r15,	r5	;
    41b0:	04 54       	rla	r4		;
    41b2:	04 54       	rla	r4		;
    41b4:	14 51 06 00 	add	6(r1),	r4	;
    41b8:	84 4d 00 00 	mov	r13,	0(r4)	;
    41bc:	84 4e 02 00 	mov	r14,	2(r4)	;
    41c0:	2d 91       	cmp	@r1,	r13	;
    41c2:	d9 23       	jnz	$-76     	;abs 0x4176
    41c4:	1e 91 08 00 	cmp	8(r1),	r14	;
    41c8:	d6 23       	jnz	$-82     	;abs 0x4176
    41ca:	1b 91 02 00 	cmp	2(r1),	r11	;
    41ce:	10 38       	jl	$+34     	;abs 0x41f0
    41d0:	81 9b 02 00 	cmp	r11,	2(r1)	;
    41d4:	0a 24       	jz	$+22     	;abs 0x41ea

000041d6 <.L49>:
    41d6:	0d 45       	mov	r5,	r13	;

000041d8 <.L23>:
    41d8:	31 50 0c 00 	add	#12,	r1	;#0x000c
    41dc:	34 41       	pop	r4		;
    41de:	35 41       	pop	r5		;
    41e0:	36 41       	pop	r6		;
    41e2:	37 41       	pop	r7		;
    41e4:	38 41       	pop	r8		;
    41e6:	3a 41       	pop	r10		;
    41e8:	30 41       	ret			

000041ea <.L52>:
    41ea:	18 91 0a 00 	cmp	10(r1),	r8	;0x0000a
    41ee:	f3 2f       	jc	$-24     	;abs 0x41d6

000041f0 <.L40>:
    41f0:	26 53       	incd	r6		;
    41f2:	07 63       	adc	r7		;
    41f4:	08 58       	rla	r8		;
    41f6:	08 58       	rla	r8		;
    41f8:	18 51 04 00 	add	4(r1),	r8	;
    41fc:	25 48       	mov	@r8,	r5	;
    41fe:	14 48 02 00 	mov	2(r8),	r4	;
    4202:	4c 43       	clr.b	r12		;
    4204:	0c 94       	cmp	r4,	r12	;
    4206:	36 34       	jge	$+110    	;abs 0x4274

00004208 <.L41>:
    4208:	4c 43       	clr.b	r12		;
    420a:	0c 9f       	cmp	r15,	r12	;
    420c:	37 38       	jl	$+112    	;abs 0x427c
    420e:	0f 93       	cmp	#0,	r15	;r3 As==00
    4210:	3c 24       	jz	$+122    	;abs 0x428a

00004212 <.L42>:
    4212:	0c 4a       	mov	r10,	r12	;
    4214:	0c 5c       	rla	r12		;
    4216:	0c 5c       	rla	r12		;
    4218:	1c 51 06 00 	add	6(r1),	r12	;
    421c:	08 4a       	mov	r10,	r8	;
    421e:	08 55       	add	r5,	r8	;
    4220:	0b 4f       	mov	r15,	r11	;
    4222:	0b 64       	addc	r4,	r11	;
    4224:	04 4a       	mov	r10,	r4	;
    4226:	05 4f       	mov	r15,	r5	;
    4228:	0a 48       	mov	r8,	r10	;
    422a:	02 3c       	jmp	$+6      	;abs 0x4230

0000422c <.L43>:
    422c:	24 92       	cmp	#4,	r4	;r2 As==10
    422e:	10 24       	jz	$+34     	;abs 0x4250

00004230 <.L45>:
    4230:	14 53       	inc	r4		;
    4232:	05 63       	adc	r5		;
    4234:	8c 4d 00 00 	mov	r13,	0(r12)	;
    4238:	8c 4e 02 00 	mov	r14,	2(r12)	;
    423c:	2c 52       	add	#4,	r12	;r2 As==10
    423e:	0a 94       	cmp	r4,	r10	;
    4240:	f5 23       	jnz	$-20     	;abs 0x422c
    4242:	0b 95       	cmp	r5,	r11	;
    4244:	f3 23       	jnz	$-24     	;abs 0x422c

00004246 <.L47>:
    4246:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    424a:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    424e:	9b 3f       	jmp	$-200    	;abs 0x4186

00004250 <.L55>:
    4250:	05 93       	cmp	#0,	r5	;r3 As==00
    4252:	ee 23       	jnz	$-34     	;abs 0x4230
    4254:	f8 3f       	jmp	$-14     	;abs 0x4246

00004256 <.L50>:
    4256:	0e 93       	cmp	#0,	r14	;r3 As==00
    4258:	02 20       	jnz	$+6      	;abs 0x425e
    425a:	0d 93       	cmp	#0,	r13	;r3 As==00
    425c:	83 23       	jnz	$-248    	;abs 0x4164

0000425e <.L34>:
    425e:	4c 43       	clr.b	r12		;
    4260:	4d 43       	clr.b	r13		;
    4262:	31 50 0c 00 	add	#12,	r1	;#0x000c
    4266:	34 41       	pop	r4		;
    4268:	35 41       	pop	r5		;
    426a:	36 41       	pop	r6		;
    426c:	37 41       	pop	r7		;
    426e:	38 41       	pop	r8		;
    4270:	3a 41       	pop	r10		;
    4272:	30 41       	ret			

00004274 <.L53>:
    4274:	04 93       	cmp	#0,	r4	;r3 As==00
    4276:	02 20       	jnz	$+6      	;abs 0x427c
    4278:	05 93       	cmp	#0,	r5	;r3 As==00
    427a:	c6 23       	jnz	$-114    	;abs 0x4208

0000427c <.L37>:
    427c:	04 4a       	mov	r10,	r4	;
    427e:	05 4f       	mov	r15,	r5	;
    4280:	b1 43 00 00 	mov	#-1,	0(r1)	;r3 As==11
    4284:	b1 43 08 00 	mov	#-1,	8(r1)	;r3 As==11
    4288:	7e 3f       	jmp	$-258    	;abs 0x4186

0000428a <.L54>:
    428a:	7c 40 03 00 	mov.b	#3,	r12	;
    428e:	0c 9a       	cmp	r10,	r12	;
    4290:	c0 2f       	jc	$-126    	;abs 0x4212
    4292:	f4 3f       	jmp	$-22     	;abs 0x427c

00004294 <.L51>:
    4294:	81 97 02 00 	cmp	r7,	2(r1)	;
    4298:	03 20       	jnz	$+8      	;abs 0x42a0
    429a:	16 91 0a 00 	cmp	10(r1),	r6	;0x0000a
    429e:	76 2b       	jnc	$-274    	;abs 0x418c

000042a0 <.L44>:
    42a0:	0c 44       	mov	r4,	r12	;
    42a2:	0d 45       	mov	r5,	r13	;
    42a4:	99 3f       	jmp	$-204    	;abs 0x41d8

000042a6 <benchmark_main>:
    42a6:	0a 12       	push	r10		;
    42a8:	08 12       	push	r8		;
    42aa:	07 12       	push	r7		;
    42ac:	06 12       	push	r6		;
    42ae:	05 12       	push	r5		;
    42b0:	31 80 40 00 	sub	#64,	r1	;#0x0040
    42b4:	0a 41       	mov	r1,	r10	;
    42b6:	08 41       	mov	r1,	r8	;
    42b8:	38 50 10 00 	add	#16,	r8	;#0x0010

000042bc <.L57>:
    42bc:	b0 12 54 43 	call	#17236		;#0x4354
    42c0:	8a 4c 00 00 	mov	r12,	0(r10)	;
    42c4:	8a 4d 02 00 	mov	r13,	2(r10)	;
    42c8:	2a 52       	add	#4,	r10	;r2 As==10
    42ca:	0a 98       	cmp	r8,	r10	;
    42cc:	f7 23       	jnz	$-16     	;abs 0x42bc
    42ce:	0d 41       	mov	r1,	r13	;
    42d0:	3d 50 20 00 	add	#32,	r13	;#0x0020
    42d4:	0c 41       	mov	r1,	r12	;
    42d6:	b0 12 1e 40 	call	#16414		;#0x401e
    42da:	05 4c       	mov	r12,	r5	;
    42dc:	06 4d       	mov	r13,	r6	;
    42de:	4c 43       	clr.b	r12		;
    42e0:	0c 9d       	cmp	r13,	r12	;
    42e2:	2f 34       	jge	$+96     	;abs 0x4342

000042e4 <.L64>:
    42e4:	0a 41       	mov	r1,	r10	;
    42e6:	3a 50 20 00 	add	#32,	r10	;#0x0020
    42ea:	07 45       	mov	r5,	r7	;
    42ec:	07 57       	rla	r7		;
    42ee:	07 57       	rla	r7		;
    42f0:	07 5a       	add	r10,	r7	;

000042f2 <.L60>:
    42f2:	3c 4a       	mov	@r10+,	r12	;
    42f4:	3d 4a       	mov	@r10+,	r13	;
    42f6:	b0 12 5e 43 	call	#17246		;#0x435e
    42fa:	0a 97       	cmp	r7,	r10	;
    42fc:	fa 23       	jnz	$-10     	;abs 0x42f2

000042fe <.L58>:
    42fe:	0f 48       	mov	r8,	r15	;
    4300:	0d 45       	mov	r5,	r13	;
    4302:	0e 46       	mov	r6,	r14	;
    4304:	0c 41       	mov	r1,	r12	;
    4306:	3c 50 20 00 	add	#32,	r12	;#0x0020
    430a:	b0 12 3e 41 	call	#16702		;#0x413e
    430e:	4e 43       	clr.b	r14		;
    4310:	0e 9d       	cmp	r13,	r14	;
    4312:	12 34       	jge	$+38     	;abs 0x4338

00004314 <.L65>:
    4314:	0a 48       	mov	r8,	r10	;
    4316:	0c 5c       	rla	r12		;
    4318:	0c 5c       	rla	r12		;
    431a:	08 5c       	add	r12,	r8	;

0000431c <.L63>:
    431c:	3c 4a       	mov	@r10+,	r12	;
    431e:	3d 4a       	mov	@r10+,	r13	;
    4320:	b0 12 5e 43 	call	#17246		;#0x435e
    4324:	0a 98       	cmp	r8,	r10	;
    4326:	fa 23       	jnz	$-10     	;abs 0x431c

00004328 <.L56>:
    4328:	31 50 40 00 	add	#64,	r1	;#0x0040
    432c:	35 41       	pop	r5		;
    432e:	36 41       	pop	r6		;
    4330:	37 41       	pop	r7		;
    4332:	38 41       	pop	r8		;
    4334:	3a 41       	pop	r10		;
    4336:	30 41       	ret			

00004338 <.L70>:
    4338:	0d 93       	cmp	#0,	r13	;r3 As==00
    433a:	f6 23       	jnz	$-18     	;abs 0x4328
    433c:	0c 93       	cmp	#0,	r12	;r3 As==00
    433e:	ea 23       	jnz	$-42     	;abs 0x4314
    4340:	f3 3f       	jmp	$-24     	;abs 0x4328

00004342 <.L69>:
    4342:	0d 93       	cmp	#0,	r13	;r3 As==00
    4344:	dc 23       	jnz	$-70     	;abs 0x42fe
    4346:	05 93       	cmp	#0,	r5	;r3 As==00
    4348:	cd 23       	jnz	$-100    	;abs 0x42e4
    434a:	d9 3f       	jmp	$-76     	;abs 0x42fe

0000434c <main>:
    434c:	b0 12 a6 42 	call	#17062		;#0x42a6
    4350:	4c 43       	clr.b	r12		;
    4352:	30 41       	ret			

00004354 <getchar_uart>:
    4354:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4358:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    435c:	30 41       	ret			

0000435e <putchar_uart>:
    435e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4362:	82 4d 08 00 	mov	r13,	&0x0008	;
    4366:	30 41       	ret			

