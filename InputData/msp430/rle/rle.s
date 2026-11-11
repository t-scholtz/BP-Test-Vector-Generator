
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/rle/rle.elf:     file format elf32-msp430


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
    4038:	b0 12 6e 43 	call	#17262		;#0x436e
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <rle_encode_block>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    404e:	81 4c 04 00 	mov	r12,	4(r1)	;
    4052:	81 4d 06 00 	mov	r13,	6(r1)	;
    4056:	36 43       	mov	#-1,	r6	;r3 As==11
    4058:	34 43       	mov	#-1,	r4	;r3 As==11
    405a:	4c 43       	clr.b	r12		;
    405c:	4d 43       	clr.b	r13		;
    405e:	81 4c 00 00 	mov	r12,	0(r1)	;
    4062:	81 4d 02 00 	mov	r13,	2(r1)	;

00004066 <.L13>:
    4066:	2a 41       	mov	@r1,	r10	;
    4068:	0a 5a       	rla	r10		;
    406a:	0a 5a       	rla	r10		;
    406c:	1a 51 04 00 	add	4(r1),	r10	;
    4070:	0f 4c       	mov	r12,	r15	;
    4072:	0f 5f       	rla	r15		;
    4074:	0f 5f       	rla	r15		;
    4076:	1f 51 06 00 	add	6(r1),	r15	;
    407a:	17 3c       	jmp	$+48     	;abs 0x40aa

0000407c <.L14>:
    407c:	91 53 00 00 	inc	0(r1)		;
    4080:	81 63 02 00 	adc	2(r1)		;
    4084:	2e 4a       	mov	@r10,	r14	;
    4086:	17 4a 02 00 	mov	2(r10),	r7	;
    408a:	2a 52       	add	#4,	r10	;r2 As==10
    408c:	05 4c       	mov	r12,	r5	;
    408e:	15 53       	inc	r5		;
    4090:	0b 4d       	mov	r13,	r11	;
    4092:	0b 63       	adc	r11		;
    4094:	8f 4e 00 00 	mov	r14,	0(r15)	;
    4098:	8f 47 02 00 	mov	r7,	2(r15)	;
    409c:	2f 52       	add	#4,	r15	;r2 As==10
    409e:	06 9e       	cmp	r14,	r6	;
    40a0:	18 24       	jz	$+50     	;abs 0x40d2

000040a2 <.L17>:
    40a2:	06 4e       	mov	r14,	r6	;
    40a4:	04 47       	mov	r7,	r4	;
    40a6:	0c 45       	mov	r5,	r12	;
    40a8:	0d 4b       	mov	r11,	r13	;

000040aa <.L3>:
    40aa:	4e 43       	clr.b	r14		;
    40ac:	1e 91 02 00 	cmp	2(r1),	r14	;
    40b0:	08 38       	jl	$+18     	;abs 0x40c2
    40b2:	1e 41 02 00 	mov	2(r1),	r14	;
    40b6:	0e 93       	cmp	#0,	r14	;r3 As==00
    40b8:	e1 23       	jnz	$-60     	;abs 0x407c
    40ba:	77 40 03 00 	mov.b	#3,	r7	;
    40be:	27 91       	cmp	@r1,	r7	;
    40c0:	dd 2f       	jc	$-68     	;abs 0x407c

000040c2 <.L1>:
    40c2:	31 50 0c 00 	add	#12,	r1	;#0x000c
    40c6:	34 41       	pop	r4		;
    40c8:	35 41       	pop	r5		;
    40ca:	36 41       	pop	r6		;
    40cc:	37 41       	pop	r7		;
    40ce:	3a 41       	pop	r10		;
    40d0:	30 41       	ret			

000040d2 <.L23>:
    40d2:	04 97       	cmp	r7,	r4	;
    40d4:	e6 23       	jnz	$-50     	;abs 0x40a2
    40d6:	2f 41       	mov	@r1,	r15	;
    40d8:	0f 5f       	rla	r15		;
    40da:	0f 5f       	rla	r15		;
    40dc:	1f 51 04 00 	add	4(r1),	r15	;
    40e0:	4a 43       	clr.b	r10		;
    40e2:	81 4c 08 00 	mov	r12,	8(r1)	;
    40e6:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    40ea:	0b 47       	mov	r7,	r11	;
    40ec:	26 41       	mov	@r1,	r6	;
    40ee:	17 41 02 00 	mov	2(r1),	r7	;
    40f2:	07 3c       	jmp	$+16     	;abs 0x4102

000040f4 <.L20>:
    40f4:	44 4a       	mov.b	r10,	r4	;
    40f6:	54 53       	inc.b	r4		;
    40f8:	4a 44       	mov.b	r4,	r10	;
    40fa:	16 53       	inc	r6		;
    40fc:	07 63       	adc	r7		;
    40fe:	74 93       	cmp.b	#-1,	r4	;r3 As==11
    4100:	2c 24       	jz	$+90     	;abs 0x415a

00004102 <.L4>:
    4102:	26 92       	cmp	#4,	r6	;r2 As==10
    4104:	11 24       	jz	$+36     	;abs 0x4128

00004106 <.L18>:
    4106:	24 4f       	mov	@r15,	r4	;
    4108:	1d 4f 02 00 	mov	2(r15),	r13	;
    410c:	2f 52       	add	#4,	r15	;r2 As==10
    410e:	04 9e       	cmp	r14,	r4	;
    4110:	4a 20       	jnz	$+150    	;abs 0x41a6
    4112:	0d 9b       	cmp	r11,	r13	;
    4114:	ef 27       	jz	$-32     	;abs 0x40f4
    4116:	81 46 00 00 	mov	r6,	0(r1)	;
    411a:	81 47 02 00 	mov	r7,	2(r1)	;
    411e:	1c 41 08 00 	mov	8(r1),	r12	;
    4122:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    4126:	47 3c       	jmp	$+144    	;abs 0x41b6

00004128 <.L24>:
    4128:	07 93       	cmp	#0,	r7	;r3 As==00
    412a:	ed 23       	jnz	$-36     	;abs 0x4106
    412c:	81 46 00 00 	mov	r6,	0(r1)	;
    4130:	81 47 02 00 	mov	r7,	2(r1)	;
    4134:	1c 41 08 00 	mov	8(r1),	r12	;
    4138:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    413c:	0f 4c       	mov	r12,	r15	;
    413e:	2f 53       	incd	r15		;
    4140:	0e 4d       	mov	r13,	r14	;
    4142:	0e 63       	adc	r14		;
    4144:	05 55       	rla	r5		;
    4146:	05 55       	rla	r5		;
    4148:	15 51 06 00 	add	6(r1),	r5	;
    414c:	4c 4a       	mov.b	r10,	r12	;
    414e:	0d 43       	clr	r13		;
    4150:	85 4c 00 00 	mov	r12,	0(r5)	;
    4154:	85 4d 02 00 	mov	r13,	2(r5)	;
    4158:	18 3c       	jmp	$+50     	;abs 0x418a

0000415a <.L5>:
    415a:	81 46 00 00 	mov	r6,	0(r1)	;
    415e:	81 47 02 00 	mov	r7,	2(r1)	;
    4162:	1c 41 08 00 	mov	8(r1),	r12	;
    4166:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    416a:	0f 4c       	mov	r12,	r15	;
    416c:	2f 53       	incd	r15		;
    416e:	0e 4d       	mov	r13,	r14	;
    4170:	0e 63       	adc	r14		;
    4172:	05 55       	rla	r5		;
    4174:	05 55       	rla	r5		;
    4176:	15 51 06 00 	add	6(r1),	r5	;
    417a:	b5 40 ff 00 	mov	#255,	0(r5)	;#0x00ff
    417e:	00 00 
    4180:	85 43 02 00 	mov	#0,	2(r5)	;r3 As==00
    4184:	46 43       	clr.b	r6		;
    4186:	06 97       	cmp	r7,	r6	;
    4188:	05 34       	jge	$+12     	;abs 0x4194

0000418a <.L16>:
    418a:	0c 4f       	mov	r15,	r12	;
    418c:	0d 4e       	mov	r14,	r13	;
    418e:	36 43       	mov	#-1,	r6	;r3 As==11
    4190:	34 43       	mov	#-1,	r4	;r3 As==11
    4192:	69 3f       	jmp	$-300    	;abs 0x4066

00004194 <.L25>:
    4194:	1a 41 02 00 	mov	2(r1),	r10	;
    4198:	0a 93       	cmp	#0,	r10	;r3 As==00
    419a:	1a 20       	jnz	$+54     	;abs 0x41d0
    419c:	77 40 03 00 	mov.b	#3,	r7	;
    41a0:	27 91       	cmp	@r1,	r7	;
    41a2:	f3 2b       	jnc	$-24     	;abs 0x418a
    41a4:	15 3c       	jmp	$+44     	;abs 0x41d0

000041a6 <.L21>:
    41a6:	81 46 00 00 	mov	r6,	0(r1)	;
    41aa:	81 47 02 00 	mov	r7,	2(r1)	;
    41ae:	1c 41 08 00 	mov	8(r1),	r12	;
    41b2:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a

000041b6 <.L10>:
    41b6:	0f 4c       	mov	r12,	r15	;
    41b8:	2f 53       	incd	r15		;
    41ba:	0e 45       	mov	r5,	r14	;
    41bc:	0e 5e       	rla	r14		;
    41be:	0e 5e       	rla	r14		;
    41c0:	1e 51 06 00 	add	6(r1),	r14	;
    41c4:	46 4a       	mov.b	r10,	r6	;
    41c6:	07 43       	clr	r7		;
    41c8:	8e 46 00 00 	mov	r6,	0(r14)	;
    41cc:	8e 47 02 00 	mov	r7,	2(r14)	;

000041d0 <.L11>:
    41d0:	2e 41       	mov	@r1,	r14	;
    41d2:	0e 5e       	rla	r14		;
    41d4:	0e 5e       	rla	r14		;
    41d6:	1e 51 04 00 	add	4(r1),	r14	;
    41da:	26 4e       	mov	@r14,	r6	;
    41dc:	14 4e 02 00 	mov	2(r14),	r4	;
    41e0:	3c 50 03 00 	add	#3,	r12	;
    41e4:	0d 63       	adc	r13		;
    41e6:	0e 4f       	mov	r15,	r14	;
    41e8:	0e 5e       	rla	r14		;
    41ea:	0e 5e       	rla	r14		;
    41ec:	1e 51 06 00 	add	6(r1),	r14	;
    41f0:	8e 46 00 00 	mov	r6,	0(r14)	;
    41f4:	8e 44 02 00 	mov	r4,	2(r14)	;
    41f8:	91 53 00 00 	inc	0(r1)		;
    41fc:	81 63 02 00 	adc	2(r1)		;
    4200:	32 3f       	jmp	$-410    	;abs 0x4066

00004202 <rle_decode_block>:
    4202:	0a 12       	push	r10		;
    4204:	07 12       	push	r7		;
    4206:	06 12       	push	r6		;
    4208:	05 12       	push	r5		;
    420a:	04 12       	push	r4		;
    420c:	31 80 0e 00 	sub	#14,	r1	;#0x000e
    4210:	81 4c 06 00 	mov	r12,	6(r1)	;
    4214:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    4218:	81 4e 04 00 	mov	r14,	4(r1)	;
    421c:	81 4f 08 00 	mov	r15,	8(r1)	;
    4220:	4b 43       	clr.b	r11		;
    4222:	0b 9e       	cmp	r14,	r11	;
    4224:	0a 34       	jge	$+22     	;abs 0x423a

00004226 <.L42>:
    4226:	36 43       	mov	#-1,	r6	;r3 As==11
    4228:	b1 43 0a 00 	mov	#-1,	10(r1)	;r3 As==11, 0x000a
    422c:	4d 43       	clr.b	r13		;
    422e:	4a 43       	clr.b	r10		;
    4230:	81 4d 00 00 	mov	r13,	0(r1)	;
    4234:	81 4a 02 00 	mov	r10,	2(r1)	;
    4238:	6a 3c       	jmp	$+214    	;abs 0x430e

0000423a <.L53>:
    423a:	0e 93       	cmp	#0,	r14	;r3 As==00
    423c:	02 20       	jnz	$+6      	;abs 0x4242
    423e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4240:	f2 23       	jnz	$-26     	;abs 0x4226

00004242 <.L37>:
    4242:	44 43       	clr.b	r4		;
    4244:	45 43       	clr.b	r5		;
    4246:	09 3c       	jmp	$+20     	;abs 0x425a

00004248 <.L59>:
    4248:	1f 91 0a 00 	cmp	10(r1),	r15	;0x0000a
    424c:	7c 20       	jnz	$+250    	;abs 0x4346
    424e:	1b 91 04 00 	cmp	4(r1),	r11	;
    4252:	10 38       	jl	$+34     	;abs 0x4274
    4254:	81 9b 04 00 	cmp	r11,	4(r1)	;
    4258:	0a 24       	jz	$+22     	;abs 0x426e

0000425a <.L26>:
    425a:	0c 44       	mov	r4,	r12	;
    425c:	0d 45       	mov	r5,	r13	;
    425e:	31 50 0e 00 	add	#14,	r1	;#0x000e
    4262:	34 41       	pop	r4		;
    4264:	35 41       	pop	r5		;
    4266:	36 41       	pop	r6		;
    4268:	37 41       	pop	r7		;
    426a:	3a 41       	pop	r10		;
    426c:	30 41       	ret			

0000426e <.L54>:
    426e:	17 91 0c 00 	cmp	12(r1),	r7	;0x0000c
    4272:	f3 2f       	jc	$-24     	;abs 0x425a

00004274 <.L43>:
    4274:	a1 53 00 00 	incd	0(r1)		;
    4278:	81 63 02 00 	adc	2(r1)		;
    427c:	07 57       	rla	r7		;
    427e:	07 57       	rla	r7		;
    4280:	17 51 06 00 	add	6(r1),	r7	;
    4284:	26 47       	mov	@r7,	r6	;
    4286:	17 47 02 00 	mov	2(r7),	r7	;
    428a:	4c 43       	clr.b	r12		;
    428c:	0c 97       	cmp	r7,	r12	;
    428e:	21 34       	jge	$+68     	;abs 0x42d2

00004290 <.L44>:
    4290:	4c 43       	clr.b	r12		;
    4292:	0c 95       	cmp	r5,	r12	;
    4294:	2c 38       	jl	$+90     	;abs 0x42ee
    4296:	05 93       	cmp	#0,	r5	;r3 As==00
    4298:	26 24       	jz	$+78     	;abs 0x42e6

0000429a <.L45>:
    429a:	0c 44       	mov	r4,	r12	;
    429c:	0c 5c       	rla	r12		;
    429e:	0c 5c       	rla	r12		;
    42a0:	1c 51 08 00 	add	8(r1),	r12	;
    42a4:	1d 53       	inc	r13		;
    42a6:	0a 63       	adc	r10		;
    42a8:	0d 56       	add	r6,	r13	;
    42aa:	0a 67       	addc	r7,	r10	;

000042ac <.L48>:
    42ac:	14 53       	inc	r4		;
    42ae:	05 63       	adc	r5		;
    42b0:	8c 4e 00 00 	mov	r14,	0(r12)	;
    42b4:	8c 4f 02 00 	mov	r15,	2(r12)	;
    42b8:	2c 52       	add	#4,	r12	;r2 As==10
    42ba:	04 9d       	cmp	r13,	r4	;
    42bc:	1e 24       	jz	$+62     	;abs 0x42fa

000042be <.L46>:
    42be:	24 92       	cmp	#4,	r4	;r2 As==10
    42c0:	f5 23       	jnz	$-20     	;abs 0x42ac
    42c2:	05 93       	cmp	#0,	r5	;r3 As==00
    42c4:	f3 23       	jnz	$-24     	;abs 0x42ac
    42c6:	0d 44       	mov	r4,	r13	;
    42c8:	0a 45       	mov	r5,	r10	;
    42ca:	36 43       	mov	#-1,	r6	;r3 As==11
    42cc:	b1 43 0a 00 	mov	#-1,	10(r1)	;r3 As==11, 0x000a
    42d0:	19 3c       	jmp	$+52     	;abs 0x4304

000042d2 <.L55>:
    42d2:	07 93       	cmp	#0,	r7	;r3 As==00
    42d4:	02 20       	jnz	$+6      	;abs 0x42da
    42d6:	06 93       	cmp	#0,	r6	;r3 As==00
    42d8:	db 23       	jnz	$-72     	;abs 0x4290

000042da <.L39>:
    42da:	0d 44       	mov	r4,	r13	;
    42dc:	0a 45       	mov	r5,	r10	;
    42de:	36 43       	mov	#-1,	r6	;r3 As==11
    42e0:	b1 43 0a 00 	mov	#-1,	10(r1)	;r3 As==11, 0x000a
    42e4:	0f 3c       	jmp	$+32     	;abs 0x4304

000042e6 <.L56>:
    42e6:	7c 40 03 00 	mov.b	#3,	r12	;
    42ea:	0c 94       	cmp	r4,	r12	;
    42ec:	d6 2f       	jc	$-82     	;abs 0x429a

000042ee <.L40>:
    42ee:	0d 44       	mov	r4,	r13	;
    42f0:	0a 45       	mov	r5,	r10	;
    42f2:	36 43       	mov	#-1,	r6	;r3 As==11
    42f4:	b1 43 0a 00 	mov	#-1,	10(r1)	;r3 As==11, 0x000a
    42f8:	05 3c       	jmp	$+12     	;abs 0x4304

000042fa <.L57>:
    42fa:	05 9a       	cmp	r10,	r5	;
    42fc:	e0 23       	jnz	$-62     	;abs 0x42be
    42fe:	36 43       	mov	#-1,	r6	;r3 As==11
    4300:	b1 43 0a 00 	mov	#-1,	10(r1)	;r3 As==11, 0x000a

00004304 <.L29>:
    4304:	1c 41 02 00 	mov	2(r1),	r12	;
    4308:	1c 91 04 00 	cmp	4(r1),	r12	;
    430c:	26 34       	jge	$+78     	;abs 0x435a

0000430e <.L49>:
    430e:	27 41       	mov	@r1,	r7	;
    4310:	17 53       	inc	r7		;
    4312:	1b 41 02 00 	mov	2(r1),	r11	;
    4316:	0b 63       	adc	r11		;
    4318:	2c 41       	mov	@r1,	r12	;
    431a:	0c 5c       	rla	r12		;
    431c:	0c 5c       	rla	r12		;
    431e:	1c 51 06 00 	add	6(r1),	r12	;
    4322:	2e 4c       	mov	@r12,	r14	;
    4324:	1f 4c 02 00 	mov	2(r12),	r15	;
    4328:	04 4d       	mov	r13,	r4	;
    432a:	14 53       	inc	r4		;
    432c:	05 4a       	mov	r10,	r5	;
    432e:	05 63       	adc	r5		;
    4330:	0c 4d       	mov	r13,	r12	;
    4332:	0c 5c       	rla	r12		;
    4334:	0c 5c       	rla	r12		;
    4336:	1c 51 08 00 	add	8(r1),	r12	;
    433a:	8c 4e 00 00 	mov	r14,	0(r12)	;
    433e:	8c 4f 02 00 	mov	r15,	2(r12)	;
    4342:	0e 96       	cmp	r6,	r14	;
    4344:	81 27       	jz	$-252    	;abs 0x4248

00004346 <.L38>:
    4346:	06 4e       	mov	r14,	r6	;
    4348:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    434c:	0d 44       	mov	r4,	r13	;
    434e:	0a 45       	mov	r5,	r10	;
    4350:	81 47 00 00 	mov	r7,	0(r1)	;
    4354:	81 4b 02 00 	mov	r11,	2(r1)	;
    4358:	d5 3f       	jmp	$-84     	;abs 0x4304

0000435a <.L58>:
    435a:	81 9c 04 00 	cmp	r12,	4(r1)	;
    435e:	04 20       	jnz	$+10     	;abs 0x4368
    4360:	2c 41       	mov	@r1,	r12	;
    4362:	1c 91 0c 00 	cmp	12(r1),	r12	;0x0000c
    4366:	d3 2b       	jnc	$-88     	;abs 0x430e

00004368 <.L47>:
    4368:	04 4d       	mov	r13,	r4	;
    436a:	05 4a       	mov	r10,	r5	;
    436c:	76 3f       	jmp	$-274    	;abs 0x425a

0000436e <benchmark_main>:
    436e:	0a 12       	push	r10		;
    4370:	07 12       	push	r7		;
    4372:	06 12       	push	r6		;
    4374:	05 12       	push	r5		;
    4376:	04 12       	push	r4		;
    4378:	31 80 40 00 	sub	#64,	r1	;#0x0040
    437c:	0a 41       	mov	r1,	r10	;
    437e:	3a 50 30 00 	add	#48,	r10	;#0x0030
    4382:	04 41       	mov	r1,	r4	;
    4384:	34 50 40 00 	add	#64,	r4	;#0x0040

00004388 <.L61>:
    4388:	b0 12 24 40 	call	#16420		;#0x4024
    438c:	8a 4c 00 00 	mov	r12,	0(r10)	;
    4390:	8a 4d 02 00 	mov	r13,	2(r10)	;
    4394:	2a 52       	add	#4,	r10	;r2 As==10
    4396:	0a 94       	cmp	r4,	r10	;
    4398:	f7 23       	jnz	$-16     	;abs 0x4388
    439a:	0d 41       	mov	r1,	r13	;
    439c:	3d 50 10 00 	add	#16,	r13	;#0x0010
    43a0:	0c 41       	mov	r1,	r12	;
    43a2:	3c 50 30 00 	add	#48,	r12	;#0x0030
    43a6:	b0 12 40 40 	call	#16448		;#0x4040
    43aa:	05 4c       	mov	r12,	r5	;
    43ac:	06 4d       	mov	r13,	r6	;
    43ae:	4c 43       	clr.b	r12		;
    43b0:	0c 9d       	cmp	r13,	r12	;
    43b2:	2b 34       	jge	$+88     	;abs 0x440a

000043b4 <.L68>:
    43b4:	0a 41       	mov	r1,	r10	;
    43b6:	3a 50 10 00 	add	#16,	r10	;#0x0010
    43ba:	07 45       	mov	r5,	r7	;
    43bc:	07 57       	rla	r7		;
    43be:	07 57       	rla	r7		;
    43c0:	07 5a       	add	r10,	r7	;

000043c2 <.L64>:
    43c2:	3c 4a       	mov	@r10+,	r12	;
    43c4:	3d 4a       	mov	@r10+,	r13	;
    43c6:	b0 12 2e 40 	call	#16430		;#0x402e
    43ca:	0a 97       	cmp	r7,	r10	;
    43cc:	fa 23       	jnz	$-10     	;abs 0x43c2

000043ce <.L62>:
    43ce:	0f 41       	mov	r1,	r15	;
    43d0:	0d 45       	mov	r5,	r13	;
    43d2:	0e 46       	mov	r6,	r14	;
    43d4:	0c 41       	mov	r1,	r12	;
    43d6:	3c 50 10 00 	add	#16,	r12	;#0x0010
    43da:	b0 12 02 42 	call	#16898		;#0x4202
    43de:	4e 43       	clr.b	r14		;
    43e0:	0e 9d       	cmp	r13,	r14	;
    43e2:	18 34       	jge	$+50     	;abs 0x4414

000043e4 <.L69>:
    43e4:	0a 41       	mov	r1,	r10	;
    43e6:	0c 5c       	rla	r12		;
    43e8:	0c 5c       	rla	r12		;
    43ea:	07 4c       	mov	r12,	r7	;
    43ec:	07 5a       	add	r10,	r7	;

000043ee <.L67>:
    43ee:	3c 4a       	mov	@r10+,	r12	;
    43f0:	3d 4a       	mov	@r10+,	r13	;
    43f2:	b0 12 2e 40 	call	#16430		;#0x402e
    43f6:	0a 97       	cmp	r7,	r10	;
    43f8:	fa 23       	jnz	$-10     	;abs 0x43ee

000043fa <.L60>:
    43fa:	31 50 40 00 	add	#64,	r1	;#0x0040
    43fe:	34 41       	pop	r4		;
    4400:	35 41       	pop	r5		;
    4402:	36 41       	pop	r6		;
    4404:	37 41       	pop	r7		;
    4406:	3a 41       	pop	r10		;
    4408:	30 41       	ret			

0000440a <.L73>:
    440a:	0d 93       	cmp	#0,	r13	;r3 As==00
    440c:	e0 23       	jnz	$-62     	;abs 0x43ce
    440e:	05 93       	cmp	#0,	r5	;r3 As==00
    4410:	d1 23       	jnz	$-92     	;abs 0x43b4
    4412:	dd 3f       	jmp	$-68     	;abs 0x43ce

00004414 <.L74>:
    4414:	0d 93       	cmp	#0,	r13	;r3 As==00
    4416:	f1 23       	jnz	$-28     	;abs 0x43fa
    4418:	0c 93       	cmp	#0,	r12	;r3 As==00
    441a:	e4 23       	jnz	$-54     	;abs 0x43e4
    441c:	ee 3f       	jmp	$-34     	;abs 0x43fa
