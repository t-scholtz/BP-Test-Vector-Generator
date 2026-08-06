Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 26 44 	call	#17446		;#0x4426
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

00004034 <ludcmp>:
    4034:	0a 12       	push	r10		;
    4036:	08 12       	push	r8		;
    4038:	07 12       	push	r7		;
    403a:	06 12       	push	r6		;
    403c:	05 12       	push	r5		;
    403e:	04 12       	push	r4		;
    4040:	31 80 aa 01 	sub	#426,	r1	;#0x01aa
    4044:	81 4d 02 00 	mov	r13,	2(r1)	;
    4048:	91 42 50 02 	mov	&0x0250,20(r1)	;0x0250, 0x0014
    404c:	14 00 
    404e:	91 42 52 02 	mov	&0x0252,22(r1)	;0x0252, 0x0016
    4052:	16 00 
    4054:	0c 4d       	mov	r13,	r12	;
    4056:	3c 53       	add	#-1,	r12	;r3 As==11
    4058:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    405c:	4e 43       	clr.b	r14		;
    405e:	0e 9d       	cmp	r13,	r14	;
    4060:	3e 35       	jge	$+638    	;abs 0x42de
    4062:	b1 40 f0 02 	mov	#752,	16(r1)	;#0x02f0, 0x0010
    4066:	10 00 
    4068:	b1 40 a0 02 	mov	#672,	12(r1)	;#0x02a0, 0x000c
    406c:	0c 00 
    406e:	34 40 a0 02 	mov	#672,	r4	;#0x02a0
    4072:	b1 40 f0 02 	mov	#752,	8(r1)	;#0x02f0
    4076:	08 00 
    4078:	b1 40 b0 ff 	mov	#-80,	18(r1)	;#0xffb0, 0x0012
    407c:	12 00 
    407e:	81 43 06 00 	mov	#0,	6(r1)	;r3 As==00
    4082:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a

00004086 <.L6>:
    4086:	91 53 0a 00 	inc	10(r1)		;
    408a:	08 44       	mov	r4,	r8	;
    408c:	91 41 0a 00 	mov	10(r1),	0(r1)	;0x0000a
    4090:	00 00 
    4092:	3c 40 f0 02 	mov	#752,	r12	;#0x02f0
    4096:	1c 81 0c 00 	sub	12(r1),	r12	;0x0000c
    409a:	81 4c 04 00 	mov	r12,	4(r1)	;
    409e:	91 91 0a 00 	cmp	10(r1),	2(r1)	;0x0000a
    40a2:	02 00 
    40a4:	13 34       	jge	$+40     	;abs 0x40cc
    40a6:	4e 3d       	jmp	$+670    	;abs 0x4344

000040a8 <.L7>:
    40a8:	2e 44       	mov	@r4,	r14	;
    40aa:	1f 44 02 00 	mov	2(r4),	r15	;
    40ae:	0c 46       	mov	r6,	r12	;
    40b0:	0d 47       	mov	r7,	r13	;
    40b2:	b0 12 c0 44 	call	#17600		;#0x44c0
    40b6:	88 4c 50 00 	mov	r12,	80(r8)	; 0x0050
    40ba:	88 4d 52 00 	mov	r13,	82(r8)	; 0x0052
    40be:	91 53 00 00 	inc	0(r1)		;
    40c2:	38 50 50 00 	add	#80,	r8	;#0x0050
    40c6:	a1 91 02 00 	cmp	@r1,	2(r1)	;
    40ca:	1a 38       	jl	$+54     	;abs 0x4100

000040cc <.L3>:
    40cc:	16 48 50 00 	mov	80(r8),	r6	;0x00050
    40d0:	17 48 52 00 	mov	82(r8),	r7	;0x00052
    40d4:	81 93 06 00 	cmp	#0,	6(r1)	;r3 As==00
    40d8:	e7 27       	jz	$-48     	;abs 0x40a8
    40da:	1a 41 04 00 	mov	4(r1),	r10	;
    40de:	0a 58       	add	r8,	r10	;
    40e0:	15 41 0c 00 	mov	12(r1),	r5	;0x0000c

000040e4 <.L8>:
    40e4:	2e 45       	mov	@r5,	r14	;
    40e6:	1f 45 02 00 	mov	2(r5),	r15	;
    40ea:	3c 4a       	mov	@r10+,	r12	;
    40ec:	3d 4a       	mov	@r10+,	r13	;
    40ee:	b0 12 0c 45 	call	#17676		;#0x450c
    40f2:	06 8c       	sub	r12,	r6	;
    40f4:	07 7d       	subc	r13,	r7	;
    40f6:	35 50 50 00 	add	#80,	r5	;#0x0050
    40fa:	05 94       	cmp	r4,	r5	;
    40fc:	f3 23       	jnz	$-24     	;abs 0x40e4
    40fe:	d4 3f       	jmp	$-86     	;abs 0x40a8

00004100 <.L41>:
    4100:	34 50 54 00 	add	#84,	r4	;#0x0054
    4104:	81 44 0e 00 	mov	r4,	14(r1)	; 0x000e
    4108:	05 44       	mov	r4,	r5	;
    410a:	08 44       	mov	r4,	r8	;
    410c:	91 41 0a 00 	mov	10(r1),	0(r1)	;0x0000a
    4110:	00 00 
    4112:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    4116:	3e 50 fc ff 	add	#-4,	r14	;#0xfffc
    411a:	81 4e 04 00 	mov	r14,	4(r1)	;

0000411e <.L10>:
    411e:	36 45       	mov	@r5+,	r6	;
    4120:	37 45       	mov	@r5+,	r7	;
    4122:	14 41 04 00 	mov	4(r1),	r4	;
    4126:	04 55       	add	r5,	r4	;
    4128:	1a 41 08 00 	mov	8(r1),	r10	;

0000412c <.L9>:
    412c:	2e 44       	mov	@r4,	r14	;
    412e:	1f 44 02 00 	mov	2(r4),	r15	;
    4132:	3c 4a       	mov	@r10+,	r12	;
    4134:	3d 4a       	mov	@r10+,	r13	;
    4136:	b0 12 0c 45 	call	#17676		;#0x450c
    413a:	06 8c       	sub	r12,	r6	;
    413c:	07 7d       	subc	r13,	r7	;
    413e:	34 50 50 00 	add	#80,	r4	;#0x0050
    4142:	04 98       	cmp	r8,	r4	;
    4144:	f3 23       	jnz	$-24     	;abs 0x412c
    4146:	85 46 fc ff 	mov	r6,	-4(r5)	; 0xfffc
    414a:	85 47 fe ff 	mov	r7,	-2(r5)	; 0xfffe
    414e:	91 53 00 00 	inc	0(r1)		;
    4152:	08 44       	mov	r4,	r8	;
    4154:	28 52       	add	#4,	r8	;r2 As==10
    4156:	a1 91 02 00 	cmp	@r1,	2(r1)	;
    415a:	e1 37       	jge	$-60     	;abs 0x411e
    415c:	91 53 06 00 	inc	6(r1)		;
    4160:	b1 50 50 00 	add	#80,	8(r1)	;#0x0050
    4164:	08 00 
    4166:	14 41 0e 00 	mov	14(r1),	r4	;0x0000e
    416a:	b1 50 b0 ff 	add	#-80,	18(r1)	;#0xffb0, 0x0012
    416e:	12 00 
    4170:	a1 52 0c 00 	add	#4,	12(r1)	;r2 As==10, 0x000c
    4174:	91 91 0a 00 	cmp	10(r1),	2(r1)	;0x0000a
    4178:	02 00 
    417a:	85 23       	jnz	$-244    	;abs 0x4086
    417c:	91 41 14 00 	mov	20(r1),	26(r1)	;0x00014, 0x001a
    4180:	1a 00 
    4182:	91 41 16 00 	mov	22(r1),	28(r1)	;0x00016, 0x001c
    4186:	1c 00 
    4188:	b1 40 54 02 	mov	#596,	0(r1)	;#0x0254
    418c:	00 00 
    418e:	08 41       	mov	r1,	r8	;
    4190:	38 50 1e 00 	add	#30,	r8	;#0x001e
    4194:	55 43       	mov.b	#1,	r5	;r3 As==01

00004196 <.L14>:
    4196:	2c 41       	mov	@r1,	r12	;
    4198:	a1 52 00 00 	add	#4,	0(r1)	;r2 As==10
    419c:	36 4c       	mov	@r12+,	r6	;
    419e:	37 4c       	mov	@r12+,	r7	;
    41a0:	04 41       	mov	r1,	r4	;
    41a2:	34 50 1e 00 	add	#30,	r4	;#0x001e
    41a6:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    41aa:	1e 41 14 00 	mov	20(r1),	r14	;0x00014
    41ae:	1f 41 16 00 	mov	22(r1),	r15	;0x00016
    41b2:	02 3c       	jmp	$+6      	;abs 0x41b8

000041b4 <.L42>:
    41b4:	3e 44       	mov	@r4+,	r14	;
    41b6:	3f 44       	mov	@r4+,	r15	;

000041b8 <.L13>:
    41b8:	3c 4a       	mov	@r10+,	r12	;
    41ba:	3d 4a       	mov	@r10+,	r13	;
    41bc:	b0 12 0c 45 	call	#17676		;#0x450c
    41c0:	06 8c       	sub	r12,	r6	;
    41c2:	07 7d       	subc	r13,	r7	;
    41c4:	04 98       	cmp	r8,	r4	;
    41c6:	f6 23       	jnz	$-18     	;abs 0x41b4
    41c8:	84 46 00 00 	mov	r6,	0(r4)	;
    41cc:	84 47 02 00 	mov	r7,	2(r4)	;
    41d0:	08 44       	mov	r4,	r8	;
    41d2:	28 52       	add	#4,	r8	;r2 As==10
    41d4:	15 53       	inc	r5		;
    41d6:	b1 50 50 00 	add	#80,	16(r1)	;#0x0050, 0x0010
    41da:	10 00 
    41dc:	81 95 0a 00 	cmp	r5,	10(r1)	; 0x000a
    41e0:	da 37       	jge	$-74     	;abs 0x4196
    41e2:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    41e6:	0c 5c       	rla	r12		;
    41e8:	0c 5c       	rla	r12		;
    41ea:	0a 4c       	mov	r12,	r10	;
    41ec:	3d 40 aa 01 	mov	#426,	r13	;#0x01aa
    41f0:	0d 51       	add	r1,	r13	;
    41f2:	0d 5c       	add	r12,	r13	;
    41f4:	1c 51 0a 00 	add	10(r1),	r12	;0x0000a
    41f8:	0c 5c       	rla	r12		;
    41fa:	0c 5c       	rla	r12		;
    41fc:	1c 51 0a 00 	add	10(r1),	r12	;0x0000a
    4200:	0c 5c       	rla	r12		;
    4202:	0c 5c       	rla	r12		;
    4204:	1e 4c a0 02 	mov	672(r12),r14	;0x002a0
    4208:	1f 4c a2 02 	mov	674(r12),r15	;0x002a2
    420c:	1c 4d 70 fe 	mov	-400(r13),r12	;0xfffffe70
    4210:	1d 4d 72 fe 	mov	-398(r13),r13	;0xfffffe72
    4214:	b0 12 c0 44 	call	#17600		;#0x44c0
    4218:	8a 4c 00 02 	mov	r12,	512(r10); 0x0200
    421c:	8a 4d 02 02 	mov	r13,	514(r10); 0x0202

00004220 <.L19>:
    4220:	15 41 02 00 	mov	2(r1),	r5	;
    4224:	04 45       	mov	r5,	r4	;
    4226:	34 50 ff 3f 	add	#16383,	r4	;#0x3fff
    422a:	04 54       	rla	r4		;
    422c:	04 54       	rla	r4		;
    422e:	7e 40 1a 00 	mov.b	#26,	r14	;#0x001a
    4232:	0e 51       	add	r1,	r14	;
    4234:	0e 54       	add	r4,	r14	;
    4236:	81 4e 04 00 	mov	r14,	4(r1)	;
    423a:	34 50 04 02 	add	#516,	r4	;#0x0204
    423e:	81 44 08 00 	mov	r4,	8(r1)	;
    4242:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4246:	0c 5c       	rla	r12		;
    4248:	0c 5c       	rla	r12		;
    424a:	1c 51 18 00 	add	24(r1),	r12	;0x00018
    424e:	0c 5c       	rla	r12		;
    4250:	0c 5c       	rla	r12		;
    4252:	1c 51 18 00 	add	24(r1),	r12	;0x00018
    4256:	0c 5c       	rla	r12		;
    4258:	0c 5c       	rla	r12		;
    425a:	3c 50 a4 02 	add	#676,	r12	;#0x02a4
    425e:	81 4c 06 00 	mov	r12,	6(r1)	;
    4262:	81 45 00 00 	mov	r5,	0(r1)	;
    4266:	04 45       	mov	r5,	r4	;

00004268 <.L18>:
    4268:	1c 41 04 00 	mov	4(r1),	r12	;
    426c:	26 4c       	mov	@r12,	r6	;
    426e:	17 4c 02 00 	mov	2(r12),	r7	;
    4272:	25 41       	mov	@r1,	r5	;
    4274:	04 95       	cmp	r5,	r4	;
    4276:	0f 38       	jl	$+32     	;abs 0x4296
    4278:	18 41 08 00 	mov	8(r1),	r8	;
    427c:	1a 41 06 00 	mov	6(r1),	r10	;

00004280 <.L17>:
    4280:	3e 48       	mov	@r8+,	r14	;
    4282:	3f 48       	mov	@r8+,	r15	;
    4284:	3c 4a       	mov	@r10+,	r12	;
    4286:	3d 4a       	mov	@r10+,	r13	;
    4288:	b0 12 0c 45 	call	#17676		;#0x450c
    428c:	06 8c       	sub	r12,	r6	;
    428e:	07 7d       	subc	r13,	r7	;
    4290:	15 53       	inc	r5		;
    4292:	04 95       	cmp	r5,	r4	;
    4294:	f5 37       	jge	$-20     	;abs 0x4280

00004296 <.L16>:
    4296:	1c 41 06 00 	mov	6(r1),	r12	;
    429a:	1e 4c fc ff 	mov	-4(r12),r14	;
    429e:	1f 4c fe ff 	mov	-2(r12),r15	;
    42a2:	0c 46       	mov	r6,	r12	;
    42a4:	0d 47       	mov	r7,	r13	;
    42a6:	b0 12 c0 44 	call	#17600		;#0x44c0
    42aa:	1e 41 08 00 	mov	8(r1),	r14	;
    42ae:	8e 4c fc ff 	mov	r12,	-4(r14)	; 0xfffc
    42b2:	8e 4d fe ff 	mov	r13,	-2(r14)	; 0xfffe
    42b6:	b1 50 fc ff 	add	#-4,	4(r1)	;#0xfffc
    42ba:	04 00 
    42bc:	2c 41       	mov	@r1,	r12	;
    42be:	3c 53       	add	#-1,	r12	;r3 As==11
    42c0:	3e 50 fc ff 	add	#-4,	r14	;#0xfffc
    42c4:	81 4e 08 00 	mov	r14,	8(r1)	;
    42c8:	b1 50 ac ff 	add	#-84,	6(r1)	;#0xffac
    42cc:	06 00 
    42ce:	25 41       	mov	@r1,	r5	;
    42d0:	35 50 fe ff 	add	#-2,	r5	;#0xfffe
    42d4:	05 93       	cmp	#0,	r5	;r3 As==00
    42d6:	2b 38       	jl	$+88     	;abs 0x432e
    42d8:	81 4c 00 00 	mov	r12,	0(r1)	;
    42dc:	c5 3f       	jmp	$-116    	;abs 0x4268

000042de <.L2>:
    42de:	91 41 14 00 	mov	20(r1),	26(r1)	;0x00014, 0x001a
    42e2:	1a 00 
    42e4:	91 41 16 00 	mov	22(r1),	28(r1)	;0x00016, 0x001c
    42e8:	1c 00 
    42ea:	1c 41 02 00 	mov	2(r1),	r12	;
    42ee:	0c 5c       	rla	r12		;
    42f0:	0c 5c       	rla	r12		;
    42f2:	0a 4c       	mov	r12,	r10	;
    42f4:	3d 40 aa 01 	mov	#426,	r13	;#0x01aa
    42f8:	0d 51       	add	r1,	r13	;
    42fa:	0d 5c       	add	r12,	r13	;
    42fc:	1c 51 02 00 	add	2(r1),	r12	;
    4300:	0c 5c       	rla	r12		;
    4302:	0c 5c       	rla	r12		;
    4304:	1c 51 02 00 	add	2(r1),	r12	;
    4308:	0c 5c       	rla	r12		;
    430a:	0c 5c       	rla	r12		;
    430c:	1e 4c a0 02 	mov	672(r12),r14	;0x002a0
    4310:	1f 4c a2 02 	mov	674(r12),r15	;0x002a2
    4314:	1c 4d 70 fe 	mov	-400(r13),r12	;0xfffffe70
    4318:	1d 4d 72 fe 	mov	-398(r13),r13	;0xfffffe72
    431c:	b0 12 c0 44 	call	#17600		;#0x44c0
    4320:	8a 4c 00 02 	mov	r12,	512(r10); 0x0200
    4324:	8a 4d 02 02 	mov	r13,	514(r10); 0x0202
    4328:	81 93 18 00 	cmp	#0,	24(r1)	;r3 As==00, 0x0018
    432c:	79 37       	jge	$-268    	;abs 0x4220

0000432e <.L37>:
    432e:	4c 43       	clr.b	r12		;
    4330:	4d 43       	clr.b	r13		;
    4332:	31 50 aa 01 	add	#426,	r1	;#0x01aa
    4336:	34 41       	pop	r4		;
    4338:	35 41       	pop	r5		;
    433a:	36 41       	pop	r6		;
    433c:	37 41       	pop	r7		;
    433e:	38 41       	pop	r8		;
    4340:	3a 41       	pop	r10		;
    4342:	30 41       	ret			

00004344 <.L40>:
    4344:	91 53 06 00 	inc	6(r1)		;
    4348:	b1 50 50 00 	add	#80,	8(r1)	;#0x0050
    434c:	08 00 
    434e:	34 50 54 00 	add	#84,	r4	;#0x0054
    4352:	b1 50 b0 ff 	add	#-80,	18(r1)	;#0xffb0, 0x0012
    4356:	12 00 
    4358:	a1 52 0c 00 	add	#4,	12(r1)	;r2 As==10, 0x000c
    435c:	94 3e       	jmp	$-726    	;abs 0x4086

0000435e <benchmark_main>:
    435e:	0a 12       	push	r10		;
    4360:	08 12       	push	r8		;
    4362:	07 12       	push	r7		;
    4364:	06 12       	push	r6		;
    4366:	05 12       	push	r5		;
    4368:	04 12       	push	r4		;
    436a:	31 80 06 00 	sub	#6,	r1	;
    436e:	34 40 50 02 	mov	#592,	r4	;#0x0250
    4372:	35 40 a0 02 	mov	#672,	r5	;#0x02a0
    4376:	a1 43 02 00 	mov	#2,	2(r1)	;r3 As==10
    437a:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    437e:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00

00004382 <.L44>:
    4382:	28 41       	mov	@r1,	r8	;
    4384:	91 53 00 00 	inc	0(r1)		;
    4388:	0f 45       	mov	r5,	r15	;
    438a:	1c 41 02 00 	mov	2(r1),	r12	;
    438e:	1d 41 04 00 	mov	4(r1),	r13	;
    4392:	4e 43       	clr.b	r14		;
    4394:	46 43       	clr.b	r6		;
    4396:	47 43       	clr.b	r7		;
    4398:	0d 3c       	jmp	$+28     	;abs 0x43b4

0000439a <.L53>:
    439a:	8f 4c 00 00 	mov	r12,	0(r15)	;
    439e:	8f 4d 02 00 	mov	r13,	2(r15)	;
    43a2:	06 5a       	add	r10,	r6	;
    43a4:	07 6b       	addc	r11,	r7	;
    43a6:	1e 53       	inc	r14		;
    43a8:	1c 53       	inc	r12		;
    43aa:	0d 63       	adc	r13		;
    43ac:	2f 52       	add	#4,	r15	;r2 As==10
    43ae:	3e 90 06 00 	cmp	#6,	r14	;
    43b2:	13 24       	jz	$+40     	;abs 0x43da

000043b4 <.L47>:
    43b4:	0a 4c       	mov	r12,	r10	;
    43b6:	0b 4d       	mov	r13,	r11	;
    43b8:	0e 98       	cmp	r8,	r14	;
    43ba:	ef 23       	jnz	$-32     	;abs 0x439a
    43bc:	0a 5c       	add	r12,	r10	;
    43be:	0b 6d       	addc	r13,	r11	;
    43c0:	8f 4a 00 00 	mov	r10,	0(r15)	;
    43c4:	8f 4b 02 00 	mov	r11,	2(r15)	;
    43c8:	06 5a       	add	r10,	r6	;
    43ca:	07 6b       	addc	r11,	r7	;
    43cc:	1e 53       	inc	r14		;
    43ce:	1c 53       	inc	r12		;
    43d0:	0d 63       	adc	r13		;
    43d2:	2f 52       	add	#4,	r15	;r2 As==10
    43d4:	3e 90 06 00 	cmp	#6,	r14	;
    43d8:	ed 23       	jnz	$-36     	;abs 0x43b4

000043da <.L52>:
    43da:	84 46 00 00 	mov	r6,	0(r4)	;
    43de:	84 47 02 00 	mov	r7,	2(r4)	;
    43e2:	24 52       	add	#4,	r4	;r2 As==10
    43e4:	91 53 02 00 	inc	2(r1)		;
    43e8:	81 63 04 00 	adc	4(r1)		;
    43ec:	35 50 50 00 	add	#80,	r5	;#0x0050
    43f0:	35 90 80 04 	cmp	#1152,	r5	;#0x0480
    43f4:	c6 23       	jnz	$-114    	;abs 0x4382
    43f6:	7d 40 05 00 	mov.b	#5,	r13	;
    43fa:	7c 40 14 00 	mov.b	#20,	r12	;#0x0014
    43fe:	b0 12 34 40 	call	#16436		;#0x4034
    4402:	3a 40 00 02 	mov	#512,	r10	;#0x0200

00004406 <.L49>:
    4406:	3c 4a       	mov	@r10+,	r12	;
    4408:	3d 4a       	mov	@r10+,	r13	;
    440a:	b0 12 2e 44 	call	#17454		;#0x442e
    440e:	3a 90 54 02 	cmp	#596,	r10	;#0x0254
    4412:	f9 23       	jnz	$-12     	;abs 0x4406
    4414:	31 50 06 00 	add	#6,	r1	;
    4418:	34 41       	pop	r4		;
    441a:	35 41       	pop	r5		;
    441c:	36 41       	pop	r6		;
    441e:	37 41       	pop	r7		;
    4420:	38 41       	pop	r8		;
    4422:	3a 41       	pop	r10		;
    4424:	30 41       	ret			

00004426 <main>:
    4426:	b0 12 5e 43 	call	#17246		;#0x435e
    442a:	4c 43       	clr.b	r12		;
    442c:	30 41       	ret			

0000442e <putchar_uart>:
    442e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4432:	82 4d 08 00 	mov	r13,	&0x0008	;
    4436:	30 41       	ret			

00004438 <udivmodsi4>:
    4438:	0a 12       	push	r10		;

0000443a <.LCFI0>:
    443a:	09 12       	push	r9		;

0000443c <.LCFI1>:
    443c:	08 12       	push	r8		;

0000443e <.LCFI2>:
    443e:	07 12       	push	r7		;

00004440 <.LCFI3>:
    4440:	06 12       	push	r6		;

00004442 <.LCFI4>:
    4442:	0a 4c       	mov	r12,	r10	;
    4444:	0b 4d       	mov	r13,	r11	;

00004446 <.LVL1>:
    4446:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000444a <.LVL2>:
    444a:	58 43       	mov.b	#1,	r8	;r3 As==01
    444c:	49 43       	clr.b	r9		;

0000444e <.L2>:
    444e:	0f 9b       	cmp	r11,	r15	;
    4450:	04 28       	jnc	$+10     	;abs 0x445a
    4452:	0b 9f       	cmp	r15,	r11	;
    4454:	07 20       	jnz	$+16     	;abs 0x4464
    4456:	0e 9a       	cmp	r10,	r14	;
    4458:	05 2c       	jc	$+12     	;abs 0x4464

0000445a <.L15>:
    445a:	3c 53       	add	#-1,	r12	;r3 As==11

0000445c <.Loc.38.1>:
    445c:	0c 93       	cmp	#0,	r12	;r3 As==00
    445e:	2d 24       	jz	$+92     	;abs 0x44ba

00004460 <.Loc.38.1>:
    4460:	0f 93       	cmp	#0,	r15	;r3 As==00
    4462:	0d 34       	jge	$+28     	;abs 0x447e

00004464 <.L13>:
    4464:	4c 43       	clr.b	r12		;
    4466:	4d 43       	clr.b	r13		;

00004468 <.L8>:
    4468:	07 48       	mov	r8,	r7	;
    446a:	07 d9       	bis	r9,	r7	;
    446c:	07 93       	cmp	#0,	r7	;r3 As==00
    446e:	14 20       	jnz	$+42     	;abs 0x4498

00004470 <.L5>:
    4470:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4474:	02 24       	jz	$+6      	;abs 0x447a
    4476:	0c 4a       	mov	r10,	r12	;
    4478:	0d 4b       	mov	r11,	r13	;

0000447a <.L1>:
    447a:	30 40 28 40 	br	#0x4028		;

0000447e <.L6>:
    447e:	06 4e       	mov	r14,	r6	;
    4480:	07 4f       	mov	r15,	r7	;
    4482:	06 5e       	add	r14,	r6	;
    4484:	07 6f       	addc	r15,	r7	;
    4486:	0e 46       	mov	r6,	r14	;

00004488 <.LVL7>:
    4488:	0f 47       	mov	r7,	r15	;

0000448a <.LVL8>:
    448a:	06 48       	mov	r8,	r6	;
    448c:	07 49       	mov	r9,	r7	;
    448e:	06 58       	add	r8,	r6	;
    4490:	07 69       	addc	r9,	r7	;
    4492:	08 46       	mov	r6,	r8	;

00004494 <.LVL9>:
    4494:	09 47       	mov	r7,	r9	;

00004496 <.LVL10>:
    4496:	db 3f       	jmp	$-72     	;abs 0x444e

00004498 <.L11>:
    4498:	0b 9f       	cmp	r15,	r11	;
    449a:	08 28       	jnc	$+18     	;abs 0x44ac
    449c:	0f 9b       	cmp	r11,	r15	;
    449e:	02 20       	jnz	$+6      	;abs 0x44a4
    44a0:	0a 9e       	cmp	r14,	r10	;
    44a2:	04 28       	jnc	$+10     	;abs 0x44ac

000044a4 <.L16>:
    44a4:	0a 8e       	sub	r14,	r10	;
    44a6:	0b 7f       	subc	r15,	r11	;

000044a8 <.Loc.48.1>:
    44a8:	0c d8       	bis	r8,	r12	;

000044aa <.LVL13>:
    44aa:	0d d9       	bis	r9,	r13	;

000044ac <.L9>:
    44ac:	12 c3       	clrc			
    44ae:	09 10       	rrc	r9		;
    44b0:	08 10       	rrc	r8		;

000044b2 <.Loc.51.1>:
    44b2:	12 c3       	clrc			
    44b4:	0f 10       	rrc	r15		;
    44b6:	0e 10       	rrc	r14		;
    44b8:	d7 3f       	jmp	$-80     	;abs 0x4468

000044ba <.L14>:
    44ba:	4c 43       	clr.b	r12		;
    44bc:	4d 43       	clr.b	r13		;
    44be:	d8 3f       	jmp	$-78     	;abs 0x4470

000044c0 <__mspabi_divli>:
    44c0:	0a 12       	push	r10		;

000044c2 <.LCFI6>:
    44c2:	09 12       	push	r9		;

000044c4 <.LCFI7>:
    44c4:	08 12       	push	r8		;

000044c6 <L0^A>:
    44c6:	21 83       	decd	r1		;

000044c8 <.LCFI9>:
    44c8:	4a 43       	clr.b	r10		;

000044ca <.Loc.64.1>:
    44ca:	0d 93       	cmp	#0,	r13	;r3 As==00
    44cc:	07 34       	jge	$+16     	;abs 0x44dc

000044ce <.Loc.66.1>:
    44ce:	48 43       	clr.b	r8		;
    44d0:	49 43       	clr.b	r9		;
    44d2:	08 8c       	sub	r12,	r8	;
    44d4:	09 7d       	subc	r13,	r9	;
    44d6:	0c 48       	mov	r8,	r12	;

000044d8 <.LVL20>:
    44d8:	0d 49       	mov	r9,	r13	;

000044da <.LVL21>:
    44da:	5a 43       	mov.b	#1,	r10	;r3 As==01

000044dc <.L21>:
    44dc:	0f 93       	cmp	#0,	r15	;r3 As==00
    44de:	07 34       	jge	$+16     	;abs 0x44ee

000044e0 <.Loc.72.1>:
    44e0:	48 43       	clr.b	r8		;
    44e2:	49 43       	clr.b	r9		;
    44e4:	08 8e       	sub	r14,	r8	;
    44e6:	09 7f       	subc	r15,	r9	;
    44e8:	0e 48       	mov	r8,	r14	;

000044ea <.LVL23>:
    44ea:	0f 49       	mov	r9,	r15	;

000044ec <.LVL24>:
    44ec:	1a e3       	xor	#1,	r10	;r3 As==01

000044ee <.L23>:
    44ee:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    44f2:	b0 12 38 44 	call	#17464		;#0x4438

000044f6 <.LVL26>:
    44f6:	0a 93       	cmp	#0,	r10	;r3 As==00
    44f8:	06 24       	jz	$+14     	;abs 0x4506

000044fa <.LVL27>:
    44fa:	49 43       	clr.b	r9		;
    44fc:	4a 43       	clr.b	r10		;
    44fe:	09 8c       	sub	r12,	r9	;
    4500:	0a 7d       	subc	r13,	r10	;
    4502:	0c 49       	mov	r9,	r12	;

00004504 <.LVL28>:
    4504:	0d 4a       	mov	r10,	r13	;

00004506 <.L20>:
    4506:	21 53       	incd	r1		;

00004508 <.LCFI10>:
    4508:	30 40 2c 40 	br	#0x402c		;

0000450c <__mspabi_mpyl>:
    450c:	0a 12       	push	r10		;

0000450e <.LCFI10>:
    450e:	09 12       	push	r9		;

00004510 <.LCFI11>:
    4510:	08 12       	push	r8		;

00004512 <.LCFI12>:
    4512:	07 12       	push	r7		;

00004514 <.LCFI13>:
    4514:	06 12       	push	r6		;

00004516 <.LCFI14>:
    4516:	0a 4c       	mov	r12,	r10	;
    4518:	0b 4d       	mov	r13,	r11	;

0000451a <.LVL27>:
    451a:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

0000451e <.Loc.30.2>:
    451e:	4c 43       	clr.b	r12		;

00004520 <.LVL28>:
    4520:	4d 43       	clr.b	r13		;

00004522 <.L6>:
    4522:	09 4e       	mov	r14,	r9	;
    4524:	09 df       	bis	r15,	r9	;
    4526:	09 93       	cmp	#0,	r9	;r3 As==00
    4528:	05 24       	jz	$+12     	;abs 0x4534
    452a:	49 48       	mov.b	r8,	r9	;
    452c:	79 53       	add.b	#-1,	r9	;r3 As==11
    452e:	48 49       	mov.b	r9,	r8	;

00004530 <.LVL30>:
    4530:	49 93       	cmp.b	#0,	r9	;r3 As==00
    4532:	02 20       	jnz	$+6      	;abs 0x4538

00004534 <.L5>:
    4534:	30 40 28 40 	br	#0x4028		;

00004538 <.L10>:
    4538:	09 4e       	mov	r14,	r9	;
    453a:	59 f3       	and.b	#1,	r9	;r3 As==01

0000453c <.Loc.36.2>:
    453c:	09 93       	cmp	#0,	r9	;r3 As==00
    453e:	02 24       	jz	$+6      	;abs 0x4544

00004540 <.Loc.37.2>:
    4540:	0c 5a       	add	r10,	r12	;

00004542 <.LVL31>:
    4542:	0d 6b       	addc	r11,	r13	;

00004544 <.L7>:
    4544:	06 4a       	mov	r10,	r6	;
    4546:	07 4b       	mov	r11,	r7	;
    4548:	06 5a       	add	r10,	r6	;
    454a:	07 6b       	addc	r11,	r7	;
    454c:	0a 46       	mov	r6,	r10	;

0000454e <.LVL33>:
    454e:	0b 47       	mov	r7,	r11	;

00004550 <.LVL34>:
    4550:	12 c3       	clrc			
    4552:	0f 10       	rrc	r15		;
    4554:	0e 10       	rrc	r14		;

00004556 <.LVL35>:
    4556:	e5 3f       	jmp	$-52     	;abs 0x4522

