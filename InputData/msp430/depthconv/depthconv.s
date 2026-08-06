Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 4a 45 	call	#17738		;#0x454a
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

00004034 <DepthwiseConvPerChannel.isra.0.constprop.0>:
    4034:	0a 12       	push	r10		;
    4036:	08 12       	push	r8		;
    4038:	07 12       	push	r7		;
    403a:	06 12       	push	r6		;
    403c:	05 12       	push	r5		;
    403e:	04 12       	push	r4		;
    4040:	31 80 24 00 	sub	#36,	r1	;#0x0024
    4044:	81 4f 12 00 	mov	r15,	18(r1)	; 0x0012
    4048:	91 4c 02 00 	mov	2(r12),	24(r1)	; 0x0018
    404c:	18 00 
    404e:	1f 4c 04 00 	mov	4(r12),	r15	;
    4052:	91 4c 1c 00 	mov	28(r12),26(r1)	;0x0001c, 0x001a
    4056:	1a 00 
    4058:	91 4c 1e 00 	mov	30(r12),28(r1)	;0x0001e, 0x001c
    405c:	1c 00 
    405e:	91 41 38 00 	mov	56(r1),	16(r1)	;0x00038, 0x0010
    4062:	10 00 
    4064:	81 4d 08 00 	mov	r13,	8(r1)	;
    4068:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    406c:	91 41 3c 00 	mov	60(r1),	12(r1)	;0x0003c, 0x000c
    4070:	0c 00 
    4072:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    4076:	4c 43       	clr.b	r12		;
    4078:	0c 8f       	sub	r15,	r12	;
    407a:	81 4c 22 00 	mov	r12,	34(r1)	; 0x0022

0000407e <.L12>:
    407e:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    4082:	44 43       	clr.b	r4		;
    4084:	45 43       	clr.b	r5		;
    4086:	06 44       	mov	r4,	r6	;
    4088:	07 45       	mov	r5,	r7	;
    408a:	1d 41 32 00 	mov	50(r1),	r13	;0x00032
    408e:	1d 51 02 00 	add	2(r1),	r13	;
    4092:	81 4d 04 00 	mov	r13,	4(r1)	;
    4096:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    409a:	1e 51 02 00 	add	2(r1),	r14	;
    409e:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    40a2:	05 3c       	jmp	$+12     	;abs 0x40ae

000040a4 <.L14>:
    40a4:	1a 53       	inc	r10		;
    40a6:	14 53       	inc	r4		;
    40a8:	05 63       	adc	r5		;
    40aa:	24 92       	cmp	#4,	r4	;r2 As==10
    40ac:	4f 24       	jz	$+160    	;abs 0x414c

000040ae <.L17>:
    40ae:	81 93 18 00 	cmp	#0,	24(r1)	;r3 As==00, 0x0018
    40b2:	f8 23       	jnz	$-14     	;abs 0x40a4
    40b4:	7c 40 03 00 	mov.b	#3,	r12	;
    40b8:	0c 9a       	cmp	r10,	r12	;
    40ba:	f4 2b       	jnc	$-22     	;abs 0x40a4
    40bc:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    40c0:	1e 4d 08 00 	mov	8(r13),	r14	;
    40c4:	1f 4d 0a 00 	mov	10(r13),r15	;0x0000a
    40c8:	0c 4a       	mov	r10,	r12	;
    40ca:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40ce:	0d 7d       	subc	r13,	r13	;
    40d0:	3d e3       	inv	r13		;
    40d2:	b0 12 a0 46 	call	#18080		;#0x46a0
    40d6:	0d 4c       	mov	r12,	r13	;
    40d8:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    40dc:	1c 4e 0c 00 	mov	12(r14),r12	;0x0000c
    40e0:	b0 12 ec 46 	call	#18156		;#0x46ec
    40e4:	1c 51 04 00 	add	4(r1),	r12	;
    40e8:	6c 4c       	mov.b	@r12,	r12	;
    40ea:	8c 11       	sxt	r12		;
    40ec:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    40f0:	0d 7d       	subc	r13,	r13	;
    40f2:	3d e3       	inv	r13		;
    40f4:	08 4c       	mov	r12,	r8	;
    40f6:	38 50 80 00 	add	#128,	r8	;#0x0080
    40fa:	0b 4d       	mov	r13,	r11	;
    40fc:	0b 63       	adc	r11		;
    40fe:	1c 41 34 00 	mov	52(r1),	r12	;0x00034
    4102:	1e 4c 08 00 	mov	8(r12),	r14	;
    4106:	1f 4c 0a 00 	mov	10(r12),r15	;0x0000a
    410a:	0c 44       	mov	r4,	r12	;
    410c:	0d 45       	mov	r5,	r13	;
    410e:	81 4b 00 00 	mov	r11,	0(r1)	;
    4112:	b0 12 a0 46 	call	#18080		;#0x46a0
    4116:	0d 4c       	mov	r12,	r13	;
    4118:	1e 41 34 00 	mov	52(r1),	r14	;0x00034
    411c:	1c 4e 0c 00 	mov	12(r14),r12	;0x0000c
    4120:	b0 12 ec 46 	call	#18156		;#0x46ec
    4124:	1c 51 0a 00 	add	10(r1),	r12	;0x0000a
    4128:	6e 4c       	mov.b	@r12,	r14	;
    412a:	8e 11       	sxt	r14		;
    412c:	3e b0 00 80 	bit	#-32768,r14	;#0x8000
    4130:	0f 7f       	subc	r15,	r15	;
    4132:	3f e3       	inv	r15		;
    4134:	0c 48       	mov	r8,	r12	;
    4136:	2b 41       	mov	@r1,	r11	;
    4138:	0d 4b       	mov	r11,	r13	;
    413a:	b0 12 a0 46 	call	#18080		;#0x46a0
    413e:	06 5c       	add	r12,	r6	;
    4140:	07 6d       	addc	r13,	r7	;
    4142:	1a 53       	inc	r10		;
    4144:	14 53       	inc	r4		;
    4146:	05 63       	adc	r5		;
    4148:	24 92       	cmp	#4,	r4	;r2 As==10
    414a:	b1 23       	jnz	$-156    	;abs 0x40ae

0000414c <.L21>:
    414c:	05 93       	cmp	#0,	r5	;r3 As==00
    414e:	af 23       	jnz	$-160    	;abs 0x40ae
    4150:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    4154:	a1 52 10 00 	add	#4,	16(r1)	;r2 As==10, 0x0010
    4158:	b1 4c 04 00 	mov	@r12+,	4(r1)	;
    415c:	b1 4c 06 00 	mov	@r12+,	6(r1)	;
    4160:	1d 41 08 00 	mov	8(r1),	r13	;
    4164:	a1 4d 1e 00 	mov	@r13,	30(r1)	; 0x001e
    4168:	15 4d 02 00 	mov	2(r13),	r5	;
    416c:	2d 52       	add	#4,	r13	;r2 As==10
    416e:	81 4d 08 00 	mov	r13,	8(r1)	;
    4172:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    4176:	2c 4e       	mov	@r14,	r12	;
    4178:	2e 52       	add	#4,	r14	;r2 As==10
    417a:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    417e:	34 40 1f 00 	mov	#31,	r4	;#0x001f
    4182:	04 8c       	sub	r12,	r4	;
    4184:	58 43       	mov.b	#1,	r8	;r3 As==01
    4186:	49 43       	clr.b	r9		;
    4188:	4a 43       	clr.b	r10		;
    418a:	4b 43       	clr.b	r11		;
    418c:	7d 40 1e 00 	mov.b	#30,	r13	;#0x001e
    4190:	0d 8c       	sub	r12,	r13	;
    4192:	0c 4d       	mov	r13,	r12	;
    4194:	b0 12 80 45 	call	#17792		;#0x4580
    4198:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    419c:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    41a0:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016
    41a4:	81 4f 20 00 	mov	r15,	32(r1)	; 0x0020
    41a8:	18 41 04 00 	mov	4(r1),	r8	;
    41ac:	08 56       	add	r6,	r8	;
    41ae:	1a 41 06 00 	mov	6(r1),	r10	;
    41b2:	0a 67       	addc	r7,	r10	;
    41b4:	07 4a       	mov	r10,	r7	;
    41b6:	0a 11       	rra	r10		;
    41b8:	0a 11       	rra	r10		;
    41ba:	0a 11       	rra	r10		;
    41bc:	0a 11       	rra	r10		;
    41be:	0a 11       	rra	r10		;
    41c0:	0a 11       	rra	r10		;
    41c2:	0a 11       	rra	r10		;
    41c4:	0a 11       	rra	r10		;
    41c6:	0a 11       	rra	r10		;
    41c8:	0a 11       	rra	r10		;
    41ca:	0a 11       	rra	r10		;
    41cc:	0a 11       	rra	r10		;
    41ce:	0a 11       	rra	r10		;
    41d0:	0a 11       	rra	r10		;
    41d2:	0a 11       	rra	r10		;
    41d4:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    41d8:	0e 45       	mov	r5,	r14	;
    41da:	0e 11       	rra	r14		;
    41dc:	0e 11       	rra	r14		;
    41de:	0e 11       	rra	r14		;
    41e0:	0e 11       	rra	r14		;
    41e2:	0e 11       	rra	r14		;
    41e4:	0e 11       	rra	r14		;
    41e6:	0e 11       	rra	r14		;
    41e8:	0e 11       	rra	r14		;
    41ea:	0e 11       	rra	r14		;
    41ec:	0e 11       	rra	r14		;
    41ee:	0e 11       	rra	r14		;
    41f0:	0e 11       	rra	r14		;
    41f2:	0e 11       	rra	r14		;
    41f4:	0e 11       	rra	r14		;
    41f6:	0e 11       	rra	r14		;
    41f8:	0d 45       	mov	r5,	r13	;
    41fa:	0f 4e       	mov	r14,	r15	;
    41fc:	09 47       	mov	r7,	r9	;
    41fe:	0b 4a       	mov	r10,	r11	;
    4200:	b0 12 bc 45 	call	#17852		;#0x45bc
    4204:	0b 4f       	mov	r15,	r11	;
    4206:	18 41 0a 00 	mov	10(r1),	r8	;0x0000a
    420a:	08 5c       	add	r12,	r8	;
    420c:	57 43       	mov.b	#1,	r7	;r3 As==01
    420e:	18 91 0a 00 	cmp	10(r1),	r8	;0x0000a
    4212:	01 28       	jnc	$+4      	;abs 0x4216
    4214:	47 43       	clr.b	r7		;

00004216 <.L3>:
    4216:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    421a:	0f 5d       	add	r13,	r15	;
    421c:	5d 43       	mov.b	#1,	r13	;r3 As==01
    421e:	1f 91 14 00 	cmp	20(r1),	r15	;0x00014
    4222:	01 28       	jnc	$+4      	;abs 0x4226
    4224:	4d 43       	clr.b	r13		;

00004226 <.L4>:
    4226:	07 5f       	add	r15,	r7	;
    4228:	5c 43       	mov.b	#1,	r12	;r3 As==01
    422a:	07 9f       	cmp	r15,	r7	;
    422c:	01 28       	jnc	$+4      	;abs 0x4230
    422e:	4c 43       	clr.b	r12		;

00004230 <.L5>:
    4230:	0d dc       	bis	r12,	r13	;
    4232:	1e 51 16 00 	add	22(r1),	r14	;0x00016
    4236:	5f 43       	mov.b	#1,	r15	;r3 As==01
    4238:	1e 91 16 00 	cmp	22(r1),	r14	;0x00016
    423c:	01 28       	jnc	$+4      	;abs 0x4240
    423e:	4f 43       	clr.b	r15		;

00004240 <.L6>:
    4240:	0a 4d       	mov	r13,	r10	;
    4242:	0a 5e       	add	r14,	r10	;
    4244:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4246:	0a 9e       	cmp	r14,	r10	;
    4248:	01 28       	jnc	$+4      	;abs 0x424c
    424a:	4c 43       	clr.b	r12		;

0000424c <.L7>:
    424c:	0f dc       	bis	r12,	r15	;
    424e:	1b 51 20 00 	add	32(r1),	r11	;0x00020
    4252:	09 47       	mov	r7,	r9	;
    4254:	0b 5f       	add	r15,	r11	;
    4256:	0c 44       	mov	r4,	r12	;
    4258:	b0 12 9e 45 	call	#17822		;#0x459e
    425c:	04 4c       	mov	r12,	r4	;
    425e:	05 4d       	mov	r13,	r5	;
    4260:	14 51 1a 00 	add	26(r1),	r4	;0x0001a
    4264:	15 61 1c 00 	addc	28(r1),	r5	;0x0001c
    4268:	0c 44       	mov	r4,	r12	;
    426a:	0d 45       	mov	r5,	r13	;
    426c:	35 93       	cmp	#-1,	r5	;r3 As==11
    426e:	26 38       	jl	$+78     	;abs 0x42bc
    4270:	35 93       	cmp	#-1,	r5	;r3 As==11
    4272:	21 24       	jz	$+68     	;abs 0x42b6

00004274 <.L8>:
    4274:	4e 43       	clr.b	r14		;
    4276:	0e 9d       	cmp	r13,	r14	;
    4278:	06 38       	jl	$+14     	;abs 0x4286
    427a:	0d 93       	cmp	#0,	r13	;r3 As==00
    427c:	06 20       	jnz	$+14     	;abs 0x428a
    427e:	7d 40 7f 00 	mov.b	#127,	r13	;#0x007f
    4282:	0d 9c       	cmp	r12,	r13	;
    4284:	02 2c       	jc	$+6      	;abs 0x428a

00004286 <.L11>:
    4286:	7c 40 7f 00 	mov.b	#127,	r12	;#0x007f

0000428a <.L10>:
    428a:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    428e:	ce 4c 00 00 	mov.b	r12,	0(r14)	;
    4292:	1e 53       	inc	r14		;
    4294:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    4298:	91 53 02 00 	inc	2(r1)		;
    429c:	b1 90 20 00 	cmp	#32,	2(r1)	;#0x0020
    42a0:	02 00 
    42a2:	ed 22       	jnz	$-548    	;abs 0x407e
    42a4:	31 50 24 00 	add	#36,	r1	;#0x0024
    42a8:	34 41       	pop	r4		;
    42aa:	35 41       	pop	r5		;
    42ac:	36 41       	pop	r6		;
    42ae:	37 41       	pop	r7		;
    42b0:	38 41       	pop	r8		;
    42b2:	3a 41       	pop	r10		;
    42b4:	30 41       	ret			

000042b6 <.L22>:
    42b6:	34 90 80 ff 	cmp	#-128,	r4	;#0xff80
    42ba:	dc 2f       	jc	$-70     	;abs 0x4274

000042bc <.L9>:
    42bc:	3c 40 80 ff 	mov	#-128,	r12	;#0xff80
    42c0:	3d 43       	mov	#-1,	r13	;r3 As==11
    42c2:	d8 3f       	jmp	$-78     	;abs 0x4274

000042c4 <benchmark_main>:
    42c4:	0a 12       	push	r10		;
    42c6:	08 12       	push	r8		;
    42c8:	31 80 5a 03 	sub	#858,	r1	;#0x035a
    42cc:	7e 40 3a 00 	mov.b	#58,	r14	;#0x003a
    42d0:	4d 43       	clr.b	r13		;
    42d2:	0c 41       	mov	r1,	r12	;
    42d4:	3c 50 a0 00 	add	#160,	r12	;#0x00a0
    42d8:	b0 12 6e 45 	call	#17774		;#0x456e
    42dc:	91 43 aa 00 	mov	#1,	170(r1)	;r3 As==01, 0x00aa
    42e0:	91 43 ac 00 	mov	#1,	172(r1)	;r3 As==01, 0x00ac
    42e4:	91 43 ae 00 	mov	#1,	174(r1)	;r3 As==01, 0x00ae
    42e8:	91 43 b0 00 	mov	#1,	176(r1)	;r3 As==01, 0x00b0
    42ec:	91 43 b2 00 	mov	#1,	178(r1)	;r3 As==01, 0x00b2
    42f0:	b1 40 80 00 	mov	#128,	180(r1)	;#0x0080, 0x00b4
    42f4:	b4 00 
    42f6:	81 43 b6 00 	mov	#0,	182(r1)	;r3 As==00, 0x00b6
    42fa:	b1 40 80 ff 	mov	#-128,	198(r1)	;#0xff80, 0x00c6
    42fe:	c6 00 
    4300:	b1 43 c8 00 	mov	#-1,	200(r1)	;r3 As==11, 0x00c8
    4304:	b1 40 7f 00 	mov	#127,	202(r1)	;#0x007f, 0x00ca
    4308:	ca 00 
    430a:	81 43 cc 00 	mov	#0,	204(r1)	;r3 As==00, 0x00cc
    430e:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    4312:	3d 40 2e 47 	mov	#18222,	r13	;#0x472e
    4316:	0c 41       	mov	r1,	r12	;
    4318:	3c 50 da 00 	add	#218,	r12	;#0x00da
    431c:	b0 12 5c 45 	call	#17756		;#0x455c
    4320:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    4324:	3d 40 ae 47 	mov	#18350,	r13	;#0x47ae
    4328:	0c 41       	mov	r1,	r12	;
    432a:	3c 50 5a 01 	add	#346,	r12	;#0x015a
    432e:	b0 12 5c 45 	call	#17756		;#0x455c
    4332:	91 43 0c 00 	mov	#1,	12(r1)	;r3 As==01, 0x000c
    4336:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    433a:	a1 42 10 00 	mov	#4,	16(r1)	;r2 As==10, 0x0010
    433e:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    4342:	91 43 14 00 	mov	#1,	20(r1)	;r3 As==01, 0x0014
    4346:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    434a:	b1 40 20 00 	mov	#32,	24(r1)	;#0x0020, 0x0018
    434e:	18 00 
    4350:	81 43 1a 00 	mov	#0,	26(r1)	;r3 As==00, 0x001a
    4354:	81 43 1c 00 	mov	#0,	28(r1)	;r3 As==00, 0x001c
    4358:	81 43 1e 00 	mov	#0,	30(r1)	;r3 As==00, 0x001e
    435c:	81 43 20 00 	mov	#0,	32(r1)	;r3 As==00, 0x0020
    4360:	81 43 22 00 	mov	#0,	34(r1)	;r3 As==00, 0x0022
    4364:	a1 42 24 00 	mov	#4,	36(r1)	;r2 As==10, 0x0024
    4368:	81 43 26 00 	mov	#0,	38(r1)	;r3 As==00, 0x0026
    436c:	91 43 28 00 	mov	#1,	40(r1)	;r3 As==01, 0x0028
    4370:	81 43 2a 00 	mov	#0,	42(r1)	;r3 As==00, 0x002a
    4374:	a1 42 2c 00 	mov	#4,	44(r1)	;r2 As==10, 0x002c
    4378:	81 43 2e 00 	mov	#0,	46(r1)	;r3 As==00, 0x002e
    437c:	91 43 30 00 	mov	#1,	48(r1)	;r3 As==01, 0x0030
    4380:	81 43 32 00 	mov	#0,	50(r1)	;r3 As==00, 0x0032
    4384:	b1 40 20 00 	mov	#32,	52(r1)	;#0x0020, 0x0034
    4388:	34 00 
    438a:	81 43 36 00 	mov	#0,	54(r1)	;r3 As==00, 0x0036
    438e:	81 43 38 00 	mov	#0,	56(r1)	;r3 As==00, 0x0038
    4392:	81 43 3a 00 	mov	#0,	58(r1)	;r3 As==00, 0x003a
    4396:	91 43 3c 00 	mov	#1,	60(r1)	;r3 As==01, 0x003c
    439a:	81 43 3e 00 	mov	#0,	62(r1)	;r3 As==00, 0x003e
    439e:	a1 42 40 00 	mov	#4,	64(r1)	;r2 As==10, 0x0040
    43a2:	81 43 42 00 	mov	#0,	66(r1)	;r3 As==00, 0x0042
    43a6:	91 43 44 00 	mov	#1,	68(r1)	;r3 As==01, 0x0044
    43aa:	81 43 46 00 	mov	#0,	70(r1)	;r3 As==00, 0x0046
    43ae:	91 43 48 00 	mov	#1,	72(r1)	;r3 As==01, 0x0048
    43b2:	81 43 4a 00 	mov	#0,	74(r1)	;r3 As==00, 0x004a
    43b6:	91 43 4c 00 	mov	#1,	76(r1)	;r3 As==01, 0x004c
    43ba:	81 43 4e 00 	mov	#0,	78(r1)	;r3 As==00, 0x004e
    43be:	b1 40 20 00 	mov	#32,	80(r1)	;#0x0020, 0x0050
    43c2:	50 00 
    43c4:	81 43 52 00 	mov	#0,	82(r1)	;r3 As==00, 0x0052
    43c8:	91 43 54 00 	mov	#1,	84(r1)	;r3 As==01, 0x0054
    43cc:	81 43 56 00 	mov	#0,	86(r1)	;r3 As==00, 0x0056
    43d0:	a1 42 58 00 	mov	#4,	88(r1)	;r2 As==10, 0x0058
    43d4:	81 43 5a 00 	mov	#0,	90(r1)	;r3 As==00, 0x005a
    43d8:	a1 42 5c 00 	mov	#4,	92(r1)	;r2 As==10, 0x005c
    43dc:	81 43 5e 00 	mov	#0,	94(r1)	;r3 As==00, 0x005e
    43e0:	0a 41       	mov	r1,	r10	;
    43e2:	3a 50 5a 02 	add	#602,	r10	;#0x025a
    43e6:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    43ea:	3d 40 2e 48 	mov	#18478,	r13	;#0x482e
    43ee:	0c 4a       	mov	r10,	r12	;
    43f0:	b0 12 5c 45 	call	#17756		;#0x455c
    43f4:	08 41       	mov	r1,	r8	;
    43f6:	38 50 da 02 	add	#730,	r8	;#0x02da
    43fa:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    43fe:	3d 40 ae 48 	mov	#18606,	r13	;#0x48ae
    4402:	0c 48       	mov	r8,	r12	;
    4404:	b0 12 5c 45 	call	#17756		;#0x455c
    4408:	0f 41       	mov	r1,	r15	;
    440a:	3f 50 da 01 	add	#474,	r15	;#0x01da
    440e:	7e 40 80 00 	mov.b	#128,	r14	;#0x0080
    4412:	4d 43       	clr.b	r13		;
    4414:	0c 4f       	mov	r15,	r12	;
    4416:	b0 12 6e 45 	call	#17774		;#0x456e
    441a:	0f 4c       	mov	r12,	r15	;
    441c:	81 43 60 00 	mov	#0,	96(r1)	;r3 As==00, 0x0060
    4420:	81 43 62 00 	mov	#0,	98(r1)	;r3 As==00, 0x0062
    4424:	81 43 64 00 	mov	#0,	100(r1)	;r3 As==00, 0x0064
    4428:	81 43 66 00 	mov	#0,	102(r1)	;r3 As==00, 0x0066
    442c:	81 43 68 00 	mov	#0,	104(r1)	;r3 As==00, 0x0068
    4430:	81 43 6a 00 	mov	#0,	106(r1)	;r3 As==00, 0x006a
    4434:	81 43 6c 00 	mov	#0,	108(r1)	;r3 As==00, 0x006c
    4438:	81 43 6e 00 	mov	#0,	110(r1)	;r3 As==00, 0x006e
    443c:	81 43 70 00 	mov	#0,	112(r1)	;r3 As==00, 0x0070
    4440:	81 43 72 00 	mov	#0,	114(r1)	;r3 As==00, 0x0072
    4444:	81 43 74 00 	mov	#0,	116(r1)	;r3 As==00, 0x0074
    4448:	81 43 76 00 	mov	#0,	118(r1)	;r3 As==00, 0x0076
    444c:	81 43 78 00 	mov	#0,	120(r1)	;r3 As==00, 0x0078
    4450:	81 43 7a 00 	mov	#0,	122(r1)	;r3 As==00, 0x007a
    4454:	81 43 7c 00 	mov	#0,	124(r1)	;r3 As==00, 0x007c
    4458:	81 43 7e 00 	mov	#0,	126(r1)	;r3 As==00, 0x007e
    445c:	b1 40 c9 ea 	mov	#-5431,	128(r1)	;#0xeac9, 0x0080
    4460:	80 00 
    4462:	b1 40 e9 cc 	mov	#-13079,130(r1)	;#0xcce9, 0x0082
    4466:	82 00 
    4468:	b1 40 12 f2 	mov	#-3566,	132(r1)	;#0xf212, 0x0084
    446c:	84 00 
    446e:	b1 40 fb 36 	mov	#14075,	134(r1)	;#0x36fb, 0x0086
    4472:	86 00 
    4474:	b1 40 ba 04 	mov	#1210,	136(r1)	;#0x04ba, 0x0088
    4478:	88 00 
    447a:	b1 40 1b cd 	mov	#-13029,138(r1)	;#0xcd1b, 0x008a
    447e:	8a 00 
    4480:	b1 40 d6 29 	mov	#10710,	140(r1)	;#0x29d6, 0x008c
    4484:	8c 00 
    4486:	b1 40 fa 3b 	mov	#15354,	142(r1)	;#0x3bfa, 0x008e
    448a:	8e 00 
    448c:	b1 40 e2 53 	mov	#21474,	144(r1)	;#0x53e2, 0x0090
    4490:	90 00 
    4492:	b1 40 27 b6 	mov	#-18905,146(r1)	;#0xb627, 0x0092
    4496:	92 00 
    4498:	b1 40 d9 09 	mov	#2521,	148(r1)	;#0x09d9, 0x0094
    449c:	94 00 
    449e:	b1 40 19 3d 	mov	#15641,	150(r1)	;#0x3d19, 0x0096
    44a2:	96 00 
    44a4:	b1 40 14 1e 	mov	#7700,	152(r1)	;#0x1e14, 0x0098
    44a8:	98 00 
    44aa:	b1 40 f8 dd 	mov	#-8712,	154(r1)	;#0xddf8, 0x009a
    44ae:	9a 00 
    44b0:	b1 40 2b c5 	mov	#-15061,156(r1)	;#0xc52b, 0x009c
    44b4:	9c 00 
    44b6:	b1 40 1a 13 	mov	#4890,	158(r1)	;#0x131a, 0x009e
    44ba:	9e 00 
    44bc:	7c 40 60 00 	mov.b	#96,	r12	;#0x0060
    44c0:	0c 51       	add	r1,	r12	;
    44c2:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    44c6:	7c 40 44 00 	mov.b	#68,	r12	;#0x0044
    44ca:	0c 51       	add	r1,	r12	;
    44cc:	81 4c 08 00 	mov	r12,	8(r1)	;
    44d0:	81 4f 06 00 	mov	r15,	6(r1)	;
    44d4:	81 48 04 00 	mov	r8,	4(r1)	;
    44d8:	7c 40 28 00 	mov.b	#40,	r12	;#0x0028
    44dc:	0c 51       	add	r1,	r12	;
    44de:	81 4c 02 00 	mov	r12,	2(r1)	;
    44e2:	81 4a 00 00 	mov	r10,	0(r1)	;
    44e6:	0f 41       	mov	r1,	r15	;
    44e8:	3f 50 0c 00 	add	#12,	r15	;#0x000c
    44ec:	0e 41       	mov	r1,	r14	;
    44ee:	3e 50 5a 01 	add	#346,	r14	;#0x015a
    44f2:	0d 41       	mov	r1,	r13	;
    44f4:	3d 50 da 00 	add	#218,	r13	;#0x00da
    44f8:	3c 50 78 00 	add	#120,	r12	;#0x0078
    44fc:	b0 12 34 40 	call	#16436		;#0x4034
    4500:	0c 41       	mov	r1,	r12	;
    4502:	3c 50 60 00 	add	#96,	r12	;#0x0060
    4506:	0f 41       	mov	r1,	r15	;
    4508:	3f 50 81 00 	add	#129,	r15	;#0x0081
    450c:	0b 41       	mov	r1,	r11	;
    450e:	3b 50 80 00 	add	#128,	r11	;#0x0080
    4512:	3d 40 c9 ff 	mov	#-55,	r13	;#0xffc9
    4516:	04 3c       	jmp	$+10     	;abs 0x4520

00004518 <.L24>:
    4518:	0c 9b       	cmp	r11,	r12	;
    451a:	0e 24       	jz	$+30     	;abs 0x4538
    451c:	7d 4f       	mov.b	@r15+,	r13	;
    451e:	8d 11       	sxt	r13		;

00004520 <.L27>:
    4520:	7e 4c       	mov.b	@r12+,	r14	;
    4522:	4e 9d       	cmp.b	r13,	r14	;
    4524:	f9 27       	jz	$-12     	;abs 0x4518
    4526:	4c 43       	clr.b	r12		;
    4528:	4d 43       	clr.b	r13		;
    452a:	b0 12 52 45 	call	#17746		;#0x4552
    452e:	31 50 5a 03 	add	#858,	r1	;#0x035a
    4532:	38 41       	pop	r8		;
    4534:	3a 41       	pop	r10		;
    4536:	30 41       	ret			

00004538 <.L26>:
    4538:	5c 43       	mov.b	#1,	r12	;r3 As==01
    453a:	4d 43       	clr.b	r13		;
    453c:	b0 12 52 45 	call	#17746		;#0x4552
    4540:	31 50 5a 03 	add	#858,	r1	;#0x035a
    4544:	38 41       	pop	r8		;
    4546:	3a 41       	pop	r10		;
    4548:	30 41       	ret			

0000454a <main>:
    454a:	b0 12 c4 42 	call	#17092		;#0x42c4
    454e:	4c 43       	clr.b	r12		;
    4550:	30 41       	ret			

00004552 <putchar_uart>:
    4552:	82 4c 06 00 	mov	r12,	&0x0006	;
    4556:	82 4d 08 00 	mov	r13,	&0x0008	;
    455a:	30 41       	ret			

0000455c <memcpy>:
    455c:	0f 4c       	mov	r12,	r15	;
    455e:	0e 5d       	add	r13,	r14	;

00004560 <.L2>:
    4560:	0d 9e       	cmp	r14,	r13	;
    4562:	01 20       	jnz	$+4      	;abs 0x4566

00004564 <.Loc.111.1>:
    4564:	30 41       	ret			

00004566 <.L3>:
    4566:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

0000456a <.LVL4>:
    456a:	1f 53       	inc	r15		;
    456c:	f9 3f       	jmp	$-12     	;abs 0x4560

0000456e <memset>:
    456e:	0e 5c       	add	r12,	r14	;

00004570 <L0^A>:
    4570:	0f 4c       	mov	r12,	r15	;

00004572 <.L2>:
    4572:	0f 9e       	cmp	r14,	r15	;
    4574:	01 20       	jnz	$+4      	;abs 0x4578

00004576 <.Loc.104.1>:
    4576:	30 41       	ret			

00004578 <.L3>:
    4578:	1f 53       	inc	r15		;

0000457a <.LVL4>:
    457a:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    457e:	f9 3f       	jmp	$-12     	;abs 0x4572

00004580 <__mspabi_sllll>:
    4580:	0f 4b       	mov	r11,	r15	;

00004582 <L0^A>:
    4582:	0b 4c       	mov	r12,	r11	;
    4584:	0e 4a       	mov	r10,	r14	;
    4586:	0d 49       	mov	r9,	r13	;
    4588:	0c 48       	mov	r8,	r12	;
    458a:	0b 93       	cmp	#0,	r11	;r3 As==00
    458c:	01 20       	jnz	$+4      	;abs 0x4590
    458e:	30 41       	ret			

00004590 <.L1^B3>:
    4590:	0c 5c       	rla	r12		;
    4592:	0d 6d       	rlc	r13		;
    4594:	0e 6e       	rlc	r14		;
    4596:	0f 6f       	rlc	r15		;
    4598:	3b 53       	add	#-1,	r11	;r3 As==11
    459a:	fa 23       	jnz	$-10     	;abs 0x4590
    459c:	30 41       	ret			

0000459e <__mspabi_srall>:
    459e:	0f 4b       	mov	r11,	r15	;
    45a0:	0b 4c       	mov	r12,	r11	;
    45a2:	0e 4a       	mov	r10,	r14	;
    45a4:	0d 49       	mov	r9,	r13	;
    45a6:	0c 48       	mov	r8,	r12	;
    45a8:	0b 93       	cmp	#0,	r11	;r3 As==00
    45aa:	01 20       	jnz	$+4      	;abs 0x45ae
    45ac:	30 41       	ret			

000045ae <.L1^B3>:
    45ae:	0f 11       	rra	r15		;
    45b0:	0e 10       	rrc	r14		;
    45b2:	0d 10       	rrc	r13		;
    45b4:	0c 10       	rrc	r12		;
    45b6:	3b 53       	add	#-1,	r11	;r3 As==11
    45b8:	fa 23       	jnz	$-10     	;abs 0x45ae
    45ba:	30 41       	ret			

000045bc <__mspabi_mpyll>:
    45bc:	0a 12       	push	r10		;

000045be <.LCFI0>:
    45be:	09 12       	push	r9		;

000045c0 <.LCFI1>:
    45c0:	08 12       	push	r8		;

000045c2 <.LCFI2>:
    45c2:	07 12       	push	r7		;

000045c4 <.LCFI3>:
    45c4:	06 12       	push	r6		;

000045c6 <.LCFI4>:
    45c6:	05 12       	push	r5		;

000045c8 <.LCFI5>:
    45c8:	04 12       	push	r4		;

000045ca <.LCFI6>:
    45ca:	31 80 12 00 	sub	#18,	r1	;#0x0012

000045ce <.LCFI7>:
    45ce:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    45d2:	81 4b 0c 00 	mov	r11,	12(r1)	; 0x000c
    45d6:	05 4d       	mov	r13,	r5	;
    45d8:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    45dc:	81 4f 10 00 	mov	r15,	16(r1)	; 0x0010

000045e0 <.Loc.55.1>:
    45e0:	04 48       	mov	r8,	r4	;
    45e2:	0a 48       	mov	r8,	r10	;

000045e4 <.Loc.63.1>:
    45e4:	07 4c       	mov	r12,	r7	;
    45e6:	81 4c 04 00 	mov	r12,	4(r1)	;

000045ea <.Loc.65.1>:
    45ea:	38 40 a0 46 	mov	#18080,	r8	;#0x46a0

000045ee <.LVL3>:
    45ee:	0e 4c       	mov	r12,	r14	;
    45f0:	4f 43       	clr.b	r15		;
    45f2:	0c 44       	mov	r4,	r12	;

000045f4 <.LVL4>:
    45f4:	4d 43       	clr.b	r13		;
    45f6:	88 12       	call	r8		;

000045f8 <.LVL5>:
    45f8:	81 4c 06 00 	mov	r12,	6(r1)	;
    45fc:	81 4d 08 00 	mov	r13,	8(r1)	;

00004600 <.LVL6>:
    4600:	0e 47       	mov	r7,	r14	;
    4602:	4f 43       	clr.b	r15		;
    4604:	0c 49       	mov	r9,	r12	;

00004606 <.LVL7>:
    4606:	4d 43       	clr.b	r13		;

00004608 <.LVL8>:
    4608:	88 12       	call	r8		;

0000460a <.LVL9>:
    460a:	06 4c       	mov	r12,	r6	;
    460c:	07 4d       	mov	r13,	r7	;

0000460e <.LVL10>:
    460e:	0e 45       	mov	r5,	r14	;
    4610:	4f 43       	clr.b	r15		;
    4612:	0c 49       	mov	r9,	r12	;
    4614:	4d 43       	clr.b	r13		;
    4616:	88 12       	call	r8		;

00004618 <.LVL11>:
    4618:	81 4c 00 00 	mov	r12,	0(r1)	;
    461c:	81 4d 02 00 	mov	r13,	2(r1)	;

00004620 <.LVL12>:
    4620:	0e 45       	mov	r5,	r14	;
    4622:	4f 43       	clr.b	r15		;
    4624:	0c 44       	mov	r4,	r12	;
    4626:	4d 43       	clr.b	r13		;
    4628:	88 12       	call	r8		;

0000462a <.LVL13>:
    462a:	0c 56       	add	r6,	r12	;
    462c:	0d 67       	addc	r7,	r13	;

0000462e <.Loc.70.1>:
    462e:	48 43       	clr.b	r8		;
    4630:	1f 41 08 00 	mov	8(r1),	r15	;

00004634 <.Loc.71.1>:
    4634:	0f 5c       	add	r12,	r15	;
    4636:	08 6d       	addc	r13,	r8	;

00004638 <.LVL15>:
    4638:	08 97       	cmp	r7,	r8	;
    463a:	04 28       	jnc	$+10     	;abs 0x4644
    463c:	07 98       	cmp	r8,	r7	;
    463e:	06 20       	jnz	$+14     	;abs 0x464c
    4640:	0f 96       	cmp	r6,	r15	;
    4642:	04 2c       	jc	$+10     	;abs 0x464c

00004644 <.L4>:
    4644:	81 53 00 00 	add	#0,	0(r1)	;r3 As==00
    4648:	91 63 02 00 	addc	#1,	2(r1)	;r3 As==01

0000464c <.L2>:
    464c:	46 43       	clr.b	r6		;

0000464e <.LVL17>:
    464e:	07 4f       	mov	r15,	r7	;

00004650 <.Loc.77.1>:
    4650:	4d 43       	clr.b	r13		;
    4652:	1c 41 06 00 	mov	6(r1),	r12	;

00004656 <.Loc.77.1>:
    4656:	06 5c       	add	r12,	r6	;
    4658:	07 6d       	addc	r13,	r7	;

0000465a <.Loc.79.1>:
    465a:	34 40 a0 46 	mov	#18080,	r4	;#0x46a0
    465e:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    4662:	1f 41 10 00 	mov	16(r1),	r15	;0x00010

00004666 <.LVL19>:
    4666:	0c 4a       	mov	r10,	r12	;
    4668:	0d 49       	mov	r9,	r13	;
    466a:	84 12       	call	r4		;

0000466c <.LVL20>:
    466c:	0a 4c       	mov	r12,	r10	;
    466e:	09 4d       	mov	r13,	r9	;

00004670 <.Loc.80.1>:
    4670:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    4674:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    4678:	1c 41 04 00 	mov	4(r1),	r12	;
    467c:	0d 45       	mov	r5,	r13	;
    467e:	84 12       	call	r4		;

00004680 <.LVL23>:
    4680:	0a 5c       	add	r12,	r10	;
    4682:	0f 49       	mov	r9,	r15	;
    4684:	0f 6d       	addc	r13,	r15	;
    4686:	0a 58       	add	r8,	r10	;
    4688:	49 43       	clr.b	r9		;
    468a:	0f 69       	addc	r9,	r15	;
    468c:	0e 4a       	mov	r10,	r14	;
    468e:	2e 51       	add	@r1,	r14	;
    4690:	1f 61 02 00 	addc	2(r1),	r15	;

00004694 <.Loc.81.1>:
    4694:	0c 46       	mov	r6,	r12	;
    4696:	0d 47       	mov	r7,	r13	;
    4698:	31 50 12 00 	add	#18,	r1	;#0x0012

0000469c <.LCFI8>:
    469c:	30 40 24 40 	br	#0x4024		;

000046a0 <__mspabi_mpyl>:
    46a0:	0a 12       	push	r10		;

000046a2 <.LCFI10>:
    46a2:	09 12       	push	r9		;

000046a4 <.LCFI11>:
    46a4:	08 12       	push	r8		;

000046a6 <.LCFI12>:
    46a6:	07 12       	push	r7		;

000046a8 <.LCFI13>:
    46a8:	06 12       	push	r6		;

000046aa <.LCFI14>:
    46aa:	0a 4c       	mov	r12,	r10	;
    46ac:	0b 4d       	mov	r13,	r11	;

000046ae <.LVL27>:
    46ae:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000046b2 <.Loc.30.2>:
    46b2:	4c 43       	clr.b	r12		;

000046b4 <.LVL28>:
    46b4:	4d 43       	clr.b	r13		;

000046b6 <.L6>:
    46b6:	09 4e       	mov	r14,	r9	;
    46b8:	09 df       	bis	r15,	r9	;
    46ba:	09 93       	cmp	#0,	r9	;r3 As==00
    46bc:	05 24       	jz	$+12     	;abs 0x46c8
    46be:	49 48       	mov.b	r8,	r9	;
    46c0:	79 53       	add.b	#-1,	r9	;r3 As==11
    46c2:	48 49       	mov.b	r9,	r8	;

000046c4 <.LVL30>:
    46c4:	49 93       	cmp.b	#0,	r9	;r3 As==00
    46c6:	02 20       	jnz	$+6      	;abs 0x46cc

000046c8 <.L5>:
    46c8:	30 40 28 40 	br	#0x4028		;

000046cc <.L10>:
    46cc:	09 4e       	mov	r14,	r9	;
    46ce:	59 f3       	and.b	#1,	r9	;r3 As==01

000046d0 <.Loc.36.2>:
    46d0:	09 93       	cmp	#0,	r9	;r3 As==00
    46d2:	02 24       	jz	$+6      	;abs 0x46d8

000046d4 <.Loc.37.2>:
    46d4:	0c 5a       	add	r10,	r12	;

000046d6 <.LVL31>:
    46d6:	0d 6b       	addc	r11,	r13	;

000046d8 <.L7>:
    46d8:	06 4a       	mov	r10,	r6	;
    46da:	07 4b       	mov	r11,	r7	;
    46dc:	06 5a       	add	r10,	r6	;
    46de:	07 6b       	addc	r11,	r7	;
    46e0:	0a 46       	mov	r6,	r10	;

000046e2 <.LVL33>:
    46e2:	0b 47       	mov	r7,	r11	;

000046e4 <.LVL34>:
    46e4:	12 c3       	clrc			
    46e6:	0f 10       	rrc	r15		;
    46e8:	0e 10       	rrc	r14		;

000046ea <.LVL35>:
    46ea:	e5 3f       	jmp	$-52     	;abs 0x46b6

000046ec <__mspabi_mpyi>:
    46ec:	0a 12       	push	r10		;

000046ee <L0^A>:
    46ee:	0e 4c       	mov	r12,	r14	;

000046f0 <.LVL1>:
    46f0:	4f 43       	clr.b	r15		;

000046f2 <.Loc.11.1>:
    46f2:	0d 93       	cmp	#0,	r13	;r3 As==00
    46f4:	04 34       	jge	$+10     	;abs 0x46fe

000046f6 <.Loc.13.1>:
    46f6:	4c 43       	clr.b	r12		;

000046f8 <.LVL2>:
    46f8:	0c 8d       	sub	r13,	r12	;
    46fa:	0d 4c       	mov	r12,	r13	;

000046fc <.LVL3>:
    46fc:	5f 43       	mov.b	#1,	r15	;r3 As==01

000046fe <.L2>:
    46fe:	7a 40 11 00 	mov.b	#17,	r10	;#0x0011

00004702 <.Loc.9.1>:
    4702:	4c 43       	clr.b	r12		;

00004704 <.L3>:
    4704:	0d 93       	cmp	#0,	r13	;r3 As==00
    4706:	04 20       	jnz	$+10     	;abs 0x4710

00004708 <.L9>:
    4708:	0f 93       	cmp	#0,	r15	;r3 As==00
    470a:	0d 20       	jnz	$+28     	;abs 0x4726

0000470c <.L1>:
    470c:	3a 41       	pop	r10		;

0000470e <.LCFI1>:
    470e:	30 41       	ret			

00004710 <.L5>:
    4710:	4b 4a       	mov.b	r10,	r11	;
    4712:	7b 53       	add.b	#-1,	r11	;r3 As==11
    4714:	4a 4b       	mov.b	r11,	r10	;

00004716 <.LVL9>:
    4716:	4b 93       	cmp.b	#0,	r11	;r3 As==00
    4718:	f7 27       	jz	$-16     	;abs 0x4708

0000471a <.Loc.19.1>:
    471a:	1d b3       	bit	#1,	r13	;r3 As==01
    471c:	01 24       	jz	$+4      	;abs 0x4720

0000471e <.Loc.20.1>:
    471e:	0c 5e       	add	r14,	r12	;

00004720 <.L4>:
    4720:	0e 5e       	rla	r14		;

00004722 <.Loc.22.1>:
    4722:	0d 11       	rra	r13		;

00004724 <.Loc.17.1>:
    4724:	ef 3f       	jmp	$-32     	;abs 0x4704

00004726 <.L6>:
    4726:	4d 43       	clr.b	r13		;

00004728 <.LVL13>:
    4728:	0d 8c       	sub	r12,	r13	;
    472a:	0c 4d       	mov	r13,	r12	;

0000472c <.LVL14>:
    472c:	ef 3f       	jmp	$-32     	;abs 0x470c

Disassembly of section .rodata:

0000472e <.rodata>:
    472e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4732:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4736:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    473a:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    473e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4742:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4746:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    474a:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    474e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4752:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4756:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    475a:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    475e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4762:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4766:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    476a:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    476e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4772:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4776:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    477a:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    477e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4782:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4786:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    478a:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    478e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4792:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    4796:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    479a:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    479e:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    47a2:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    47a6:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    47aa:	b6 4a b7 44 	mov	@r10+,	17591(r6); 0x44b7
    47ae:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47b2:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47b6:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47ba:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47be:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47c2:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47c6:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47ca:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47ce:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47d2:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47d6:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47da:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47de:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47e2:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47e6:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47ea:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47ee:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47f2:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47f6:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47fa:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    47fe:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    4802:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    4806:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    480a:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    480e:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    4812:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    4816:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    481a:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    481e:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    4822:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    4826:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    482a:	f8 ff ff ff 	and.b	@r15+,	-1(r8)	; 0xffff
    482e:	3c 39       	jl	$+634    	;abs 0x4aa8
    4830:	3e 44       	mov	@r4+,	r14	;
    4832:	38 22       	jnz	$-910    	;abs 0x44a4
    4834:	22 2a       	jnc	$-954    	;abs 0x447a
    4836:	3f 39       	jl	$+640    	;abs 0x4ab6
    4838:	1c 1a 24 18 	.word	0x1a1c, 0x1824;	????
    483c:	07 19 1f 00 	rpt #8 { movax	@r0+,	r15	;
    4840:	1d 23       	jnz	$-452    	;abs 0x467c
    4842:	01 0b       	mova	@r11,	r1	;
    4844:	01 1e 1b 12 	pushx.?	70412(r11)	;1130c, Warning: reserved use of A/L and B/W bits detected
    4848:	0c 13 
    484a:	09 08       	mova	@r8,	r9	;
    484c:	fe fd 3b 3d 	and.b	@r13+,	15675(r14); 0x3d3b
    4850:	3c 3f       	jmp	$-390    	;abs 0x46ca
    4852:	34 1e 1e 2c 	rpt #5 { jcx.?	$+62     	;abs 0x4892, Warning: reserved use of A/L and B/W bits detected
    4856:	3f 39       	jl	$+640    	;abs 0x4ad6
    4858:	18 16       	popm.a	#2,	r9	;20-bit words
    485a:	1d 17       	popm	#2,	r14	;16-bit words
    485c:	f7 1b 23 0c 	movax	&795164,r3	;0xc221c
    4860:	1c 22 
    4862:	fe 12       	.word	0x12fe;	????
    4864:	0a 1c 19 1a 	.word	0x1c0a, 0x1a19;	????
    4868:	18 0d       	mova	@r13+,	r8	;
    486a:	06 0f       	mova	@r15,	r6	;
    486c:	fc fb 31 39 	and.b	@r11+,	14641(r12); 0x3931
    4870:	3d 3b       	jl	$-388    	;abs 0x46ec
    4872:	2a 25       	jz	$+598    	;abs 0x4ac8
    4874:	26 2d       	jc	$+590    	;abs 0x4ac2
    4876:	3e 35       	jge	$+638    	;abs 0x4af4
    4878:	13 11       	rra	#1		;r3 As==01
    487a:	22 19 f7 20 	rpt #3 { jnzx.?	$+496    	;abs 0x4a6c, Warning: reserved use of A/L and B/W bits detected
    487e:	27 08 1d 23 	mova	&533277,r7	;0x8231d
    4882:	00 19 11 1a 	.word	0x1900, 0x1a11;	????
    4886:	18 1b 18 08 	rpt #9 { movax	@r8+,	r8	;
    488a:	09 17       	popm	#1,	r9	;16-bit words
    488c:	f8 fd 41 3c 	and.b	@r13+,	15425(r8); 0x3c41
    4890:	36 37       	jge	$-402    	;abs 0x46fe
    4892:	29 1b 1b 26 	rpt #10 { jzx.?	$-968    	;abs 0x44cc, Warning: reserved use of A/L and B/W bits detected
    4896:	36 2e       	jc	$-914    	;abs 0x4504
    4898:	12 16       	popm.a	#2,	r3	;20-bit words
    489a:	26 1e 00 1d 	.word	0x1e26, 0x1d00;	????
    489e:	25 0a 1e 23 	mova	&664350,r5	;0xa231e
    48a2:	04 24       	jz	$+10     	;abs 0x48ac
    48a4:	1b 21       	jnz	$+568    	;abs 0x4adc
    48a6:	1f 16       	popm.a	#2,	r16	;20-bit words
    48a8:	11 09       	mova	@r9+,	r1	;
    48aa:	13 23       	jnz	$-472    	;abs 0x46d2
    48ac:	fe 01       	suba	r1,	r14	;
    48ae:	cf c5 2b ba 	bic.b	r5,	-17877(r15); 0xba2b
    48b2:	e5 2f       	jc	$-52     	;abs 0x487e
    48b4:	01 5c       	add	r12,	r1	;
    48b6:	cd 29       	jnc	$+924    	;abs 0x4c52
    48b8:	2e cd       	bic	@r13,	r14	;
    48ba:	d6 2c       	jc	$+430    	;abs 0x4a68
    48bc:	37 34       	jge	$+112    	;abs 0x492c
    48be:	c5 3f       	jmp	$-116    	;abs 0x484a
    48c0:	44 c4       	bic.b	r4,	r4	;
    48c2:	b7 38       	jl	$+368    	;abs 0x4a32
    48c4:	3c 30       	jn	$+122    	;abs 0x493e
    48c6:	4c 36       	jge	$-870    	;abs 0x4560
    48c8:	bf d2 3f a9 	bis	#8,	-22209(r15);r2 As==11, 0xa93f
    48cc:	3d 4b       	mov	@r11+,	r13	;
    48ce:	83 ef 9e ee 	xor	r15,	-4450(r3); 0xee9e
    48d2:	e3 3d       	jmp	$+968    	;abs 0x4c9a
    48d4:	e0 2a       	jnc	$-574    	;abs 0x4696
    48d6:	b3 cf 27 c9 	bic	@r15+,	-14041(r3); 0xc927
    48da:	f5 2b       	jnc	$-20     	;abs 0x48c6
    48dc:	ee 47 fd 7f 	mov.b	@r7,	32765(r14); 0x7ffd
    48e0:	27 ba       	bit	@r10,	r7	;
    48e2:	bd f0 c1 37 	and	#14273,	9684(r13);#0x37c1, 0x25d4
    48e6:	d4 25 
    48e8:	26 e0       	xor	@r0,	r6	;
    48ea:	e9 25       	jz	$+980    	;abs 0x4cbe
    48ec:	1f 2d       	jc	$+576    	;abs 0x4b2c
    48ee:	52 34       	jge	$+166    	;abs 0x4994
    48f0:	c7 ca 32 ad 	bic.b	r10,	-21198(r7); 0xad32
    48f4:	3a 3f       	jmp	$-394    	;abs 0x476a
    48f6:	a6 b2 a0 06 	bit	#4,	1696(r6);r2 As==10, 0x06a0
    48fa:	f9 49 f3 14 	mov.b	@r9+,	5363(r9); 0x14f3
    48fe:	c9 3c       	jmp	$+404    	;abs 0x4a92
    4900:	3d d6       	bis	@r6+,	r13	;
    4902:	c6 34       	jge	$+398    	;abs 0x4a90
    4904:	28 2b       	jnc	$-430    	;abs 0x4756
    4906:	28 29       	jnc	$+594    	;abs 0x4b58
    4908:	d6 cc 28 ce 	bic.b	-12760(r12),6442(r6);0xffffce28, 0x192a
    490c:	2a 19 
    490e:	d5 e1 36 0e 	xor.b	3638(r1),-16834(r5);0x00e36, 0xbe3e
    4912:	3e be 
    4914:	d2 d1 2e 65 	bis.b	25902(r1),&0xc25e	;0x0652e
    4918:	5e c2 
    491a:	c2 e3 ce 25 	xor.b	#0,	&0x25ce	;r3 As==00
    491e:	1e 29       	jnc	$+574    	;abs 0x4b5c
    4920:	cf d3 32 c9 	bis.b	#0,	-14030(r15);r3 As==00, 0xc932
    4924:	2e 26       	jz	$-930    	;abs 0x4582
    4926:	f5 da 2a 0d 	bis.b	@r10+,	3370(r5); 0x0d2a
    492a:	40 aa       	dadd.b	r10,	r0	;
    492c:	e0 bb 00 00 	bit.b	@r11,	0x0000	; PC rel. 0x492e

