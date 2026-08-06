Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 36 c0 	call	#-16330	;#0xc036
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <print_char_array.isra.0.constprop.0>:
    4024:	0a 12       	push	r10		;
    4026:	08 12       	push	r8		;
    4028:	08 4c       	mov	r12,	r8	;
    402a:	7c 48       	mov.b	@r8+,	r12	;
    402c:	b0 12 48 c0 	call	#-16312	;#0xc048
    4030:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004032 <.L3>:
    4032:	3a b0 1f 00 	bit	#31,	r10	;#0x001f
    4036:	0a 24       	jz	$+22     	;abs 0x404c

00004038 <.L2>:
    4038:	7c 48       	mov.b	@r8+,	r12	;
    403a:	b0 12 48 c0 	call	#-16312	;#0xc048
    403e:	1a 53       	inc	r10		;
    4040:	3a 90 80 00 	cmp	#128,	r10	;#0x0080
    4044:	f6 23       	jnz	$-18     	;abs 0x4032
    4046:	38 41       	pop	r8		;
    4048:	3a 41       	pop	r10		;
    404a:	30 41       	ret			

0000404c <.L7>:
    404c:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    4050:	b0 12 48 c0 	call	#-16312	;#0xc048
    4054:	f1 3f       	jmp	$-28     	;abs 0x4038

00004056 <ChaCha20_init>:
    4056:	21 83       	decd	r1		;
    4058:	91 41 02 00 	mov	2(r1),	0(r1)	;
    405c:	00 00 
    405e:	0a 12       	push	r10		;
    4060:	81 4f 04 00 	mov	r15,	4(r1)	;
    4064:	bc 40 65 78 	mov	#30821,	0(r12)	;#0x7865
    4068:	00 00 
    406a:	bc 40 70 61 	mov	#24944,	2(r12)	;#0x6170
    406e:	02 00 
    4070:	bc 40 6e 64 	mov	#25710,	4(r12)	;#0x646e
    4074:	04 00 
    4076:	bc 40 20 33 	mov	#13088,	6(r12)	;#0x3320
    407a:	06 00 
    407c:	bc 40 32 2d 	mov	#11570,	8(r12)	;#0x2d32
    4080:	08 00 
    4082:	bc 40 62 79 	mov	#31074,	10(r12)	;#0x7962, 0x000a
    4086:	0a 00 
    4088:	bc 40 74 65 	mov	#25972,	12(r12)	;#0x6574, 0x000c
    408c:	0c 00 
    408e:	bc 40 20 6b 	mov	#27424,	14(r12)	;#0x6b20, 0x000e
    4092:	0e 00 
    4094:	5b 4d 01 00 	mov.b	1(r13),	r11	;
    4098:	0b 5b       	rla	r11		;
    409a:	0b 5b       	rla	r11		;
    409c:	0b 5b       	rla	r11		;
    409e:	0b 5b       	rla	r11		;
    40a0:	0b 5b       	rla	r11		;
    40a2:	0b 5b       	rla	r11		;
    40a4:	0b 5b       	rla	r11		;
    40a6:	0b 5b       	rla	r11		;
    40a8:	5f 4d 03 00 	mov.b	3(r13),	r15	;
    40ac:	0f 5f       	rla	r15		;
    40ae:	0f 5f       	rla	r15		;
    40b0:	0f 5f       	rla	r15		;
    40b2:	0f 5f       	rla	r15		;
    40b4:	0f 5f       	rla	r15		;
    40b6:	0f 5f       	rla	r15		;
    40b8:	0f 5f       	rla	r15		;
    40ba:	0f 5f       	rla	r15		;
    40bc:	5a 4d 02 00 	mov.b	2(r13),	r10	;
    40c0:	0f da       	bis	r10,	r15	;
    40c2:	6a 4d       	mov.b	@r13,	r10	;
    40c4:	0a db       	bis	r11,	r10	;
    40c6:	8c 4a 10 00 	mov	r10,	16(r12)	; 0x0010
    40ca:	8c 4f 12 00 	mov	r15,	18(r12)	; 0x0012
    40ce:	5b 4d 05 00 	mov.b	5(r13),	r11	;
    40d2:	0b 5b       	rla	r11		;
    40d4:	0b 5b       	rla	r11		;
    40d6:	0b 5b       	rla	r11		;
    40d8:	0b 5b       	rla	r11		;
    40da:	0b 5b       	rla	r11		;
    40dc:	0b 5b       	rla	r11		;
    40de:	0b 5b       	rla	r11		;
    40e0:	0b 5b       	rla	r11		;
    40e2:	5f 4d 07 00 	mov.b	7(r13),	r15	;
    40e6:	0f 5f       	rla	r15		;
    40e8:	0f 5f       	rla	r15		;
    40ea:	0f 5f       	rla	r15		;
    40ec:	0f 5f       	rla	r15		;
    40ee:	0f 5f       	rla	r15		;
    40f0:	0f 5f       	rla	r15		;
    40f2:	0f 5f       	rla	r15		;
    40f4:	0f 5f       	rla	r15		;
    40f6:	5a 4d 06 00 	mov.b	6(r13),	r10	;
    40fa:	0f da       	bis	r10,	r15	;
    40fc:	5a 4d 04 00 	mov.b	4(r13),	r10	;
    4100:	0a db       	bis	r11,	r10	;
    4102:	8c 4a 14 00 	mov	r10,	20(r12)	; 0x0014
    4106:	8c 4f 16 00 	mov	r15,	22(r12)	; 0x0016
    410a:	5b 4d 09 00 	mov.b	9(r13),	r11	;
    410e:	0b 5b       	rla	r11		;
    4110:	0b 5b       	rla	r11		;
    4112:	0b 5b       	rla	r11		;
    4114:	0b 5b       	rla	r11		;
    4116:	0b 5b       	rla	r11		;
    4118:	0b 5b       	rla	r11		;
    411a:	0b 5b       	rla	r11		;
    411c:	0b 5b       	rla	r11		;
    411e:	5f 4d 0b 00 	mov.b	11(r13),r15	;0x0000b
    4122:	0f 5f       	rla	r15		;
    4124:	0f 5f       	rla	r15		;
    4126:	0f 5f       	rla	r15		;
    4128:	0f 5f       	rla	r15		;
    412a:	0f 5f       	rla	r15		;
    412c:	0f 5f       	rla	r15		;
    412e:	0f 5f       	rla	r15		;
    4130:	0f 5f       	rla	r15		;
    4132:	5a 4d 0a 00 	mov.b	10(r13),r10	;0x0000a
    4136:	0f da       	bis	r10,	r15	;
    4138:	5a 4d 08 00 	mov.b	8(r13),	r10	;
    413c:	0a db       	bis	r11,	r10	;
    413e:	8c 4a 18 00 	mov	r10,	24(r12)	; 0x0018
    4142:	8c 4f 1a 00 	mov	r15,	26(r12)	; 0x001a
    4146:	5b 4d 0d 00 	mov.b	13(r13),r11	;0x0000d
    414a:	0b 5b       	rla	r11		;
    414c:	0b 5b       	rla	r11		;
    414e:	0b 5b       	rla	r11		;
    4150:	0b 5b       	rla	r11		;
    4152:	0b 5b       	rla	r11		;
    4154:	0b 5b       	rla	r11		;
    4156:	0b 5b       	rla	r11		;
    4158:	0b 5b       	rla	r11		;
    415a:	5f 4d 0f 00 	mov.b	15(r13),r15	;0x0000f
    415e:	0f 5f       	rla	r15		;
    4160:	0f 5f       	rla	r15		;
    4162:	0f 5f       	rla	r15		;
    4164:	0f 5f       	rla	r15		;
    4166:	0f 5f       	rla	r15		;
    4168:	0f 5f       	rla	r15		;
    416a:	0f 5f       	rla	r15		;
    416c:	0f 5f       	rla	r15		;
    416e:	5a 4d 0e 00 	mov.b	14(r13),r10	;0x0000e
    4172:	0f da       	bis	r10,	r15	;
    4174:	5a 4d 0c 00 	mov.b	12(r13),r10	;0x0000c
    4178:	0a db       	bis	r11,	r10	;
    417a:	8c 4a 1c 00 	mov	r10,	28(r12)	; 0x001c
    417e:	8c 4f 1e 00 	mov	r15,	30(r12)	; 0x001e
    4182:	5b 4d 11 00 	mov.b	17(r13),r11	;0x00011
    4186:	0b 5b       	rla	r11		;
    4188:	0b 5b       	rla	r11		;
    418a:	0b 5b       	rla	r11		;
    418c:	0b 5b       	rla	r11		;
    418e:	0b 5b       	rla	r11		;
    4190:	0b 5b       	rla	r11		;
    4192:	0b 5b       	rla	r11		;
    4194:	0b 5b       	rla	r11		;
    4196:	5f 4d 13 00 	mov.b	19(r13),r15	;0x00013
    419a:	0f 5f       	rla	r15		;
    419c:	0f 5f       	rla	r15		;
    419e:	0f 5f       	rla	r15		;
    41a0:	0f 5f       	rla	r15		;
    41a2:	0f 5f       	rla	r15		;
    41a4:	0f 5f       	rla	r15		;
    41a6:	0f 5f       	rla	r15		;
    41a8:	0f 5f       	rla	r15		;
    41aa:	5a 4d 12 00 	mov.b	18(r13),r10	;0x00012
    41ae:	0f da       	bis	r10,	r15	;
    41b0:	5a 4d 10 00 	mov.b	16(r13),r10	;0x00010
    41b4:	0a db       	bis	r11,	r10	;
    41b6:	8c 4a 20 00 	mov	r10,	32(r12)	; 0x0020
    41ba:	8c 4f 22 00 	mov	r15,	34(r12)	; 0x0022
    41be:	5b 4d 15 00 	mov.b	21(r13),r11	;0x00015
    41c2:	0b 5b       	rla	r11		;
    41c4:	0b 5b       	rla	r11		;
    41c6:	0b 5b       	rla	r11		;
    41c8:	0b 5b       	rla	r11		;
    41ca:	0b 5b       	rla	r11		;
    41cc:	0b 5b       	rla	r11		;
    41ce:	0b 5b       	rla	r11		;
    41d0:	0b 5b       	rla	r11		;
    41d2:	5f 4d 17 00 	mov.b	23(r13),r15	;0x00017
    41d6:	0f 5f       	rla	r15		;
    41d8:	0f 5f       	rla	r15		;
    41da:	0f 5f       	rla	r15		;
    41dc:	0f 5f       	rla	r15		;
    41de:	0f 5f       	rla	r15		;
    41e0:	0f 5f       	rla	r15		;
    41e2:	0f 5f       	rla	r15		;
    41e4:	0f 5f       	rla	r15		;
    41e6:	5a 4d 16 00 	mov.b	22(r13),r10	;0x00016
    41ea:	0f da       	bis	r10,	r15	;
    41ec:	5a 4d 14 00 	mov.b	20(r13),r10	;0x00014
    41f0:	0a db       	bis	r11,	r10	;
    41f2:	8c 4a 24 00 	mov	r10,	36(r12)	; 0x0024
    41f6:	8c 4f 26 00 	mov	r15,	38(r12)	; 0x0026
    41fa:	5b 4d 19 00 	mov.b	25(r13),r11	;0x00019
    41fe:	0b 5b       	rla	r11		;
    4200:	0b 5b       	rla	r11		;
    4202:	0b 5b       	rla	r11		;
    4204:	0b 5b       	rla	r11		;
    4206:	0b 5b       	rla	r11		;
    4208:	0b 5b       	rla	r11		;
    420a:	0b 5b       	rla	r11		;
    420c:	0b 5b       	rla	r11		;
    420e:	5f 4d 1b 00 	mov.b	27(r13),r15	;0x0001b
    4212:	0f 5f       	rla	r15		;
    4214:	0f 5f       	rla	r15		;
    4216:	0f 5f       	rla	r15		;
    4218:	0f 5f       	rla	r15		;
    421a:	0f 5f       	rla	r15		;
    421c:	0f 5f       	rla	r15		;
    421e:	0f 5f       	rla	r15		;
    4220:	0f 5f       	rla	r15		;
    4222:	5a 4d 1a 00 	mov.b	26(r13),r10	;0x0001a
    4226:	0f da       	bis	r10,	r15	;
    4228:	5a 4d 18 00 	mov.b	24(r13),r10	;0x00018
    422c:	0a db       	bis	r11,	r10	;
    422e:	8c 4a 28 00 	mov	r10,	40(r12)	; 0x0028
    4232:	8c 4f 2a 00 	mov	r15,	42(r12)	; 0x002a
    4236:	5b 4d 1d 00 	mov.b	29(r13),r11	;0x0001d
    423a:	0b 5b       	rla	r11		;
    423c:	0b 5b       	rla	r11		;
    423e:	0b 5b       	rla	r11		;
    4240:	0b 5b       	rla	r11		;
    4242:	0b 5b       	rla	r11		;
    4244:	0b 5b       	rla	r11		;
    4246:	0b 5b       	rla	r11		;
    4248:	0b 5b       	rla	r11		;
    424a:	5f 4d 1f 00 	mov.b	31(r13),r15	;0x0001f
    424e:	0f 5f       	rla	r15		;
    4250:	0f 5f       	rla	r15		;
    4252:	0f 5f       	rla	r15		;
    4254:	0f 5f       	rla	r15		;
    4256:	0f 5f       	rla	r15		;
    4258:	0f 5f       	rla	r15		;
    425a:	0f 5f       	rla	r15		;
    425c:	0f 5f       	rla	r15		;
    425e:	5a 4d 1e 00 	mov.b	30(r13),r10	;0x0001e
    4262:	0f da       	bis	r10,	r15	;
    4264:	5d 4d 1c 00 	mov.b	28(r13),r13	;0x0001c
    4268:	0d db       	bis	r11,	r13	;
    426a:	8c 4d 2c 00 	mov	r13,	44(r12)	; 0x002c
    426e:	8c 4f 2e 00 	mov	r15,	46(r12)	; 0x002e
    4272:	9c 41 04 00 	mov	4(r1),	48(r12)	; 0x0030
    4276:	30 00 
    4278:	9c 41 06 00 	mov	6(r1),	50(r12)	; 0x0032
    427c:	32 00 
    427e:	5f 4e 01 00 	mov.b	1(r14),	r15	;
    4282:	0f 5f       	rla	r15		;
    4284:	0f 5f       	rla	r15		;
    4286:	0f 5f       	rla	r15		;
    4288:	0f 5f       	rla	r15		;
    428a:	0f 5f       	rla	r15		;
    428c:	0f 5f       	rla	r15		;
    428e:	0f 5f       	rla	r15		;
    4290:	0f 5f       	rla	r15		;
    4292:	5d 4e 03 00 	mov.b	3(r14),	r13	;
    4296:	0d 5d       	rla	r13		;
    4298:	0d 5d       	rla	r13		;
    429a:	0d 5d       	rla	r13		;
    429c:	0d 5d       	rla	r13		;
    429e:	0d 5d       	rla	r13		;
    42a0:	0d 5d       	rla	r13		;
    42a2:	0d 5d       	rla	r13		;
    42a4:	0d 5d       	rla	r13		;
    42a6:	5a 4e 02 00 	mov.b	2(r14),	r10	;
    42aa:	0d da       	bis	r10,	r13	;
    42ac:	6a 4e       	mov.b	@r14,	r10	;
    42ae:	0a df       	bis	r15,	r10	;
    42b0:	8c 4a 34 00 	mov	r10,	52(r12)	; 0x0034
    42b4:	8c 4d 36 00 	mov	r13,	54(r12)	; 0x0036
    42b8:	5f 4e 05 00 	mov.b	5(r14),	r15	;
    42bc:	0f 5f       	rla	r15		;
    42be:	0f 5f       	rla	r15		;
    42c0:	0f 5f       	rla	r15		;
    42c2:	0f 5f       	rla	r15		;
    42c4:	0f 5f       	rla	r15		;
    42c6:	0f 5f       	rla	r15		;
    42c8:	0f 5f       	rla	r15		;
    42ca:	0f 5f       	rla	r15		;
    42cc:	5d 4e 07 00 	mov.b	7(r14),	r13	;
    42d0:	0d 5d       	rla	r13		;
    42d2:	0d 5d       	rla	r13		;
    42d4:	0d 5d       	rla	r13		;
    42d6:	0d 5d       	rla	r13		;
    42d8:	0d 5d       	rla	r13		;
    42da:	0d 5d       	rla	r13		;
    42dc:	0d 5d       	rla	r13		;
    42de:	0d 5d       	rla	r13		;
    42e0:	5a 4e 06 00 	mov.b	6(r14),	r10	;
    42e4:	0d da       	bis	r10,	r13	;
    42e6:	5a 4e 04 00 	mov.b	4(r14),	r10	;
    42ea:	0a df       	bis	r15,	r10	;
    42ec:	8c 4a 38 00 	mov	r10,	56(r12)	; 0x0038
    42f0:	8c 4d 3a 00 	mov	r13,	58(r12)	; 0x003a
    42f4:	5f 4e 09 00 	mov.b	9(r14),	r15	;
    42f8:	0f 5f       	rla	r15		;
    42fa:	0f 5f       	rla	r15		;
    42fc:	0f 5f       	rla	r15		;
    42fe:	0f 5f       	rla	r15		;
    4300:	0f 5f       	rla	r15		;
    4302:	0f 5f       	rla	r15		;
    4304:	0f 5f       	rla	r15		;
    4306:	0f 5f       	rla	r15		;
    4308:	5d 4e 0b 00 	mov.b	11(r14),r13	;0x0000b
    430c:	0d 5d       	rla	r13		;
    430e:	0d 5d       	rla	r13		;
    4310:	0d 5d       	rla	r13		;
    4312:	0d 5d       	rla	r13		;
    4314:	0d 5d       	rla	r13		;
    4316:	0d 5d       	rla	r13		;
    4318:	0d 5d       	rla	r13		;
    431a:	0d 5d       	rla	r13		;
    431c:	5a 4e 0a 00 	mov.b	10(r14),r10	;0x0000a
    4320:	0d da       	bis	r10,	r13	;
    4322:	5e 4e 08 00 	mov.b	8(r14),	r14	;
    4326:	0e df       	bis	r15,	r14	;
    4328:	8c 4e 3c 00 	mov	r14,	60(r12)	; 0x003c
    432c:	8c 4d 3e 00 	mov	r13,	62(r12)	; 0x003e
    4330:	3a 41       	pop	r10		;
    4332:	a1 41 02 00 	mov	@r1,	2(r1)	;
    4336:	21 53       	incd	r1		;
    4338:	30 41       	ret			

0000433a <ChaCha20_xor>:
    433a:	0a 12       	push	r10		;
    433c:	08 12       	push	r8		;
    433e:	07 12       	push	r7		;
    4340:	06 12       	push	r6		;
    4342:	05 12       	push	r5		;
    4344:	04 12       	push	r4		;
    4346:	31 80 98 00 	sub	#152,	r1	;#0x0098
    434a:	81 4c 40 00 	mov	r12,	64(r1)	; 0x0040
    434e:	81 4d 52 00 	mov	r13,	82(r1)	; 0x0052
    4352:	81 4e 54 00 	mov	r14,	84(r1)	; 0x0054
    4356:	81 4f 4c 00 	mov	r15,	76(r1)	; 0x004c
    435a:	0f 93       	cmp	#0,	r15	;r3 As==00
    435c:	02 20       	jnz	$+6      	;abs 0x4362
    435e:	30 40 fa be 	br	#0xbefa		;
    4362:	81 43 46 00 	mov	#0,	70(r1)	;r3 As==00, 0x0046
    4366:	0d 41       	mov	r1,	r13	;
    4368:	3d 50 98 00 	add	#152,	r13	;#0x0098
    436c:	07 4f       	mov	r15,	r7	;
    436e:	17 51 52 00 	add	82(r1),	r7	;0x00052
    4372:	81 47 56 00 	mov	r7,	86(r1)	; 0x0056
    4376:	81 4d 4a 00 	mov	r13,	74(r1)	; 0x004a

0000437a <.L10>:
    437a:	91 41 40 00 	mov	64(r1),	78(r1)	;0x00040, 0x004e
    437e:	4e 00 
    4380:	08 41       	mov	r1,	r8	;
    4382:	38 50 58 00 	add	#88,	r8	;#0x0058
    4386:	81 48 50 00 	mov	r8,	80(r1)	; 0x0050
    438a:	0c 48       	mov	r8,	r12	;
    438c:	1d 41 40 00 	mov	64(r1),	r13	;0x00040
    4390:	1e 41 4a 00 	mov	74(r1),	r14	;0x0004a

00004394 <.L11>:
    4394:	bc 4d 00 00 	mov	@r13+,	0(r12)	;
    4398:	bc 4d 02 00 	mov	@r13+,	2(r12)	;
    439c:	2c 52       	add	#4,	r12	;r2 As==10
    439e:	0c 9e       	cmp	r14,	r12	;
    43a0:	f9 23       	jnz	$-12     	;abs 0x4394
    43a2:	18 41 68 00 	mov	104(r1),r8	;0x00068
    43a6:	1c 41 6a 00 	mov	106(r1),r12	;0x0006a
    43aa:	06 48       	mov	r8,	r6	;
    43ac:	16 51 58 00 	add	88(r1),	r6	;0x00058
    43b0:	15 41 5a 00 	mov	90(r1),	r5	;0x0005a
    43b4:	05 6c       	addc	r12,	r5	;
    43b6:	1e 41 8a 00 	mov	138(r1),r14	;0x0008a
    43ba:	0e e5       	xor	r5,	r14	;
    43bc:	1f 41 88 00 	mov	136(r1),r15	;0x00088
    43c0:	0f e6       	xor	r6,	r15	;
    43c2:	0b 4e       	mov	r14,	r11	;
    43c4:	1b 51 78 00 	add	120(r1),r11	;0x00078
    43c8:	14 41 7a 00 	mov	122(r1),r4	;0x0007a
    43cc:	04 6f       	addc	r15,	r4	;
    43ce:	08 eb       	xor	r11,	r8	;
    43d0:	0c e4       	xor	r4,	r12	;
    43d2:	07 48       	mov	r8,	r7	;
    43d4:	12 c3       	clrc			
    43d6:	07 10       	rrc	r7		;
    43d8:	12 c3       	clrc			
    43da:	07 10       	rrc	r7		;
    43dc:	12 c3       	clrc			
    43de:	07 10       	rrc	r7		;
    43e0:	12 c3       	clrc			
    43e2:	07 10       	rrc	r7		;
    43e4:	0d 4c       	mov	r12,	r13	;
    43e6:	0d 5d       	rla	r13		;
    43e8:	0d 5d       	rla	r13		;
    43ea:	0d 5d       	rla	r13		;
    43ec:	0d 5d       	rla	r13		;
    43ee:	0d 5d       	rla	r13		;
    43f0:	0d 5d       	rla	r13		;
    43f2:	0d 5d       	rla	r13		;
    43f4:	0d 5d       	rla	r13		;
    43f6:	0d 5d       	rla	r13		;
    43f8:	0d 5d       	rla	r13		;
    43fa:	0d 5d       	rla	r13		;
    43fc:	0d 5d       	rla	r13		;
    43fe:	0d d7       	bis	r7,	r13	;
    4400:	12 c3       	clrc			
    4402:	0c 10       	rrc	r12		;
    4404:	12 c3       	clrc			
    4406:	0c 10       	rrc	r12		;
    4408:	12 c3       	clrc			
    440a:	0c 10       	rrc	r12		;
    440c:	12 c3       	clrc			
    440e:	0c 10       	rrc	r12		;
    4410:	08 58       	rla	r8		;
    4412:	08 58       	rla	r8		;
    4414:	08 58       	rla	r8		;
    4416:	08 58       	rla	r8		;
    4418:	08 58       	rla	r8		;
    441a:	08 58       	rla	r8		;
    441c:	08 58       	rla	r8		;
    441e:	08 58       	rla	r8		;
    4420:	08 58       	rla	r8		;
    4422:	08 58       	rla	r8		;
    4424:	08 58       	rla	r8		;
    4426:	08 58       	rla	r8		;
    4428:	0c d8       	bis	r8,	r12	;
    442a:	06 5c       	add	r12,	r6	;
    442c:	81 46 00 00 	mov	r6,	0(r1)	;
    4430:	05 6d       	addc	r13,	r5	;
    4432:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    4436:	0e e6       	xor	r6,	r14	;
    4438:	0f e5       	xor	r5,	r15	;
    443a:	08 4e       	mov	r14,	r8	;
    443c:	12 c3       	clrc			
    443e:	08 10       	rrc	r8		;
    4440:	12 c3       	clrc			
    4442:	08 10       	rrc	r8		;
    4444:	12 c3       	clrc			
    4446:	08 10       	rrc	r8		;
    4448:	12 c3       	clrc			
    444a:	08 10       	rrc	r8		;
    444c:	12 c3       	clrc			
    444e:	08 10       	rrc	r8		;
    4450:	12 c3       	clrc			
    4452:	08 10       	rrc	r8		;
    4454:	12 c3       	clrc			
    4456:	08 10       	rrc	r8		;
    4458:	12 c3       	clrc			
    445a:	08 10       	rrc	r8		;
    445c:	0a 4f       	mov	r15,	r10	;
    445e:	0a 5a       	rla	r10		;
    4460:	0a 5a       	rla	r10		;
    4462:	0a 5a       	rla	r10		;
    4464:	0a 5a       	rla	r10		;
    4466:	0a 5a       	rla	r10		;
    4468:	0a 5a       	rla	r10		;
    446a:	0a 5a       	rla	r10		;
    446c:	0a 5a       	rla	r10		;
    446e:	08 da       	bis	r10,	r8	;
    4470:	81 48 2a 00 	mov	r8,	42(r1)	; 0x002a
    4474:	12 c3       	clrc			
    4476:	0f 10       	rrc	r15		;
    4478:	12 c3       	clrc			
    447a:	0f 10       	rrc	r15		;
    447c:	12 c3       	clrc			
    447e:	0f 10       	rrc	r15		;
    4480:	12 c3       	clrc			
    4482:	0f 10       	rrc	r15		;
    4484:	12 c3       	clrc			
    4486:	0f 10       	rrc	r15		;
    4488:	12 c3       	clrc			
    448a:	0f 10       	rrc	r15		;
    448c:	12 c3       	clrc			
    448e:	0f 10       	rrc	r15		;
    4490:	12 c3       	clrc			
    4492:	0f 10       	rrc	r15		;
    4494:	0e 5e       	rla	r14		;
    4496:	0e 5e       	rla	r14		;
    4498:	0e 5e       	rla	r14		;
    449a:	0e 5e       	rla	r14		;
    449c:	0e 5e       	rla	r14		;
    449e:	0e 5e       	rla	r14		;
    44a0:	0e 5e       	rla	r14		;
    44a2:	0e 5e       	rla	r14		;
    44a4:	0f de       	bis	r14,	r15	;
    44a6:	81 4f 04 00 	mov	r15,	4(r1)	;
    44aa:	0b 5f       	add	r15,	r11	;
    44ac:	81 4b 06 00 	mov	r11,	6(r1)	;
    44b0:	08 64       	addc	r4,	r8	;
    44b2:	81 48 12 00 	mov	r8,	18(r1)	; 0x0012
    44b6:	0c eb       	xor	r11,	r12	;
    44b8:	0d e8       	xor	r8,	r13	;
    44ba:	0f 4c       	mov	r12,	r15	;
    44bc:	12 c3       	clrc			
    44be:	0f 10       	rrc	r15		;
    44c0:	12 c3       	clrc			
    44c2:	0f 10       	rrc	r15		;
    44c4:	12 c3       	clrc			
    44c6:	0f 10       	rrc	r15		;
    44c8:	12 c3       	clrc			
    44ca:	0f 10       	rrc	r15		;
    44cc:	12 c3       	clrc			
    44ce:	0f 10       	rrc	r15		;
    44d0:	12 c3       	clrc			
    44d2:	0f 10       	rrc	r15		;
    44d4:	12 c3       	clrc			
    44d6:	0f 10       	rrc	r15		;
    44d8:	12 c3       	clrc			
    44da:	0f 10       	rrc	r15		;
    44dc:	12 c3       	clrc			
    44de:	0f 10       	rrc	r15		;
    44e0:	0e 4d       	mov	r13,	r14	;
    44e2:	0e 5e       	rla	r14		;
    44e4:	0e 5e       	rla	r14		;
    44e6:	0e 5e       	rla	r14		;
    44e8:	0e 5e       	rla	r14		;
    44ea:	0e 5e       	rla	r14		;
    44ec:	0e 5e       	rla	r14		;
    44ee:	0e 5e       	rla	r14		;
    44f0:	0f de       	bis	r14,	r15	;
    44f2:	81 4f 18 00 	mov	r15,	24(r1)	; 0x0018
    44f6:	12 c3       	clrc			
    44f8:	0d 10       	rrc	r13		;
    44fa:	12 c3       	clrc			
    44fc:	0d 10       	rrc	r13		;
    44fe:	12 c3       	clrc			
    4500:	0d 10       	rrc	r13		;
    4502:	12 c3       	clrc			
    4504:	0d 10       	rrc	r13		;
    4506:	12 c3       	clrc			
    4508:	0d 10       	rrc	r13		;
    450a:	12 c3       	clrc			
    450c:	0d 10       	rrc	r13		;
    450e:	12 c3       	clrc			
    4510:	0d 10       	rrc	r13		;
    4512:	12 c3       	clrc			
    4514:	0d 10       	rrc	r13		;
    4516:	12 c3       	clrc			
    4518:	0d 10       	rrc	r13		;
    451a:	0c 5c       	rla	r12		;
    451c:	0c 5c       	rla	r12		;
    451e:	0c 5c       	rla	r12		;
    4520:	0c 5c       	rla	r12		;
    4522:	0c 5c       	rla	r12		;
    4524:	0c 5c       	rla	r12		;
    4526:	0c 5c       	rla	r12		;
    4528:	0d dc       	bis	r12,	r13	;
    452a:	81 4d 02 00 	mov	r13,	2(r1)	;
    452e:	1c 41 6c 00 	mov	108(r1),r12	;0x0006c
    4532:	1d 41 6e 00 	mov	110(r1),r13	;0x0006e
    4536:	08 4c       	mov	r12,	r8	;
    4538:	18 51 5c 00 	add	92(r1),	r8	;0x0005c
    453c:	17 41 5e 00 	mov	94(r1),	r7	;0x0005e
    4540:	07 6d       	addc	r13,	r7	;
    4542:	1a 41 8e 00 	mov	142(r1),r10	;0x0008e
    4546:	0a e7       	xor	r7,	r10	;
    4548:	16 41 8c 00 	mov	140(r1),r6	;0x0008c
    454c:	06 e8       	xor	r8,	r6	;
    454e:	0e 4a       	mov	r10,	r14	;
    4550:	1e 51 7c 00 	add	124(r1),r14	;0x0007c
    4554:	14 41 7e 00 	mov	126(r1),r4	;0x0007e
    4558:	04 66       	addc	r6,	r4	;
    455a:	0c ee       	xor	r14,	r12	;
    455c:	0d e4       	xor	r4,	r13	;
    455e:	05 4c       	mov	r12,	r5	;
    4560:	12 c3       	clrc			
    4562:	05 10       	rrc	r5		;
    4564:	12 c3       	clrc			
    4566:	05 10       	rrc	r5		;
    4568:	12 c3       	clrc			
    456a:	05 10       	rrc	r5		;
    456c:	12 c3       	clrc			
    456e:	05 10       	rrc	r5		;
    4570:	0f 4d       	mov	r13,	r15	;
    4572:	0f 5f       	rla	r15		;
    4574:	0f 5f       	rla	r15		;
    4576:	0f 5f       	rla	r15		;
    4578:	0f 5f       	rla	r15		;
    457a:	0f 5f       	rla	r15		;
    457c:	0f 5f       	rla	r15		;
    457e:	0f 5f       	rla	r15		;
    4580:	0f 5f       	rla	r15		;
    4582:	0f 5f       	rla	r15		;
    4584:	0f 5f       	rla	r15		;
    4586:	0f 5f       	rla	r15		;
    4588:	0f 5f       	rla	r15		;
    458a:	0f d5       	bis	r5,	r15	;
    458c:	12 c3       	clrc			
    458e:	0d 10       	rrc	r13		;
    4590:	12 c3       	clrc			
    4592:	0d 10       	rrc	r13		;
    4594:	12 c3       	clrc			
    4596:	0d 10       	rrc	r13		;
    4598:	12 c3       	clrc			
    459a:	0d 10       	rrc	r13		;
    459c:	0c 5c       	rla	r12		;
    459e:	0c 5c       	rla	r12		;
    45a0:	0c 5c       	rla	r12		;
    45a2:	0c 5c       	rla	r12		;
    45a4:	0c 5c       	rla	r12		;
    45a6:	0c 5c       	rla	r12		;
    45a8:	0c 5c       	rla	r12		;
    45aa:	0c 5c       	rla	r12		;
    45ac:	0c 5c       	rla	r12		;
    45ae:	0c 5c       	rla	r12		;
    45b0:	0c 5c       	rla	r12		;
    45b2:	0c 5c       	rla	r12		;
    45b4:	0d dc       	bis	r12,	r13	;
    45b6:	08 5d       	add	r13,	r8	;
    45b8:	81 48 08 00 	mov	r8,	8(r1)	;
    45bc:	07 6f       	addc	r15,	r7	;
    45be:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    45c2:	0a e8       	xor	r8,	r10	;
    45c4:	06 e7       	xor	r7,	r6	;
    45c6:	08 4a       	mov	r10,	r8	;
    45c8:	12 c3       	clrc			
    45ca:	08 10       	rrc	r8		;
    45cc:	12 c3       	clrc			
    45ce:	08 10       	rrc	r8		;
    45d0:	12 c3       	clrc			
    45d2:	08 10       	rrc	r8		;
    45d4:	12 c3       	clrc			
    45d6:	08 10       	rrc	r8		;
    45d8:	12 c3       	clrc			
    45da:	08 10       	rrc	r8		;
    45dc:	12 c3       	clrc			
    45de:	08 10       	rrc	r8		;
    45e0:	12 c3       	clrc			
    45e2:	08 10       	rrc	r8		;
    45e4:	12 c3       	clrc			
    45e6:	08 10       	rrc	r8		;
    45e8:	0c 46       	mov	r6,	r12	;
    45ea:	0c 5c       	rla	r12		;
    45ec:	0c 5c       	rla	r12		;
    45ee:	0c 5c       	rla	r12		;
    45f0:	0c 5c       	rla	r12		;
    45f2:	0c 5c       	rla	r12		;
    45f4:	0c 5c       	rla	r12		;
    45f6:	0c 5c       	rla	r12		;
    45f8:	0c 5c       	rla	r12		;
    45fa:	08 dc       	bis	r12,	r8	;
    45fc:	81 48 1c 00 	mov	r8,	28(r1)	; 0x001c
    4600:	12 c3       	clrc			
    4602:	06 10       	rrc	r6		;
    4604:	12 c3       	clrc			
    4606:	06 10       	rrc	r6		;
    4608:	12 c3       	clrc			
    460a:	06 10       	rrc	r6		;
    460c:	12 c3       	clrc			
    460e:	06 10       	rrc	r6		;
    4610:	12 c3       	clrc			
    4612:	06 10       	rrc	r6		;
    4614:	12 c3       	clrc			
    4616:	06 10       	rrc	r6		;
    4618:	12 c3       	clrc			
    461a:	06 10       	rrc	r6		;
    461c:	12 c3       	clrc			
    461e:	06 10       	rrc	r6		;
    4620:	0a 5a       	rla	r10		;
    4622:	0a 5a       	rla	r10		;
    4624:	0a 5a       	rla	r10		;
    4626:	0a 5a       	rla	r10		;
    4628:	0a 5a       	rla	r10		;
    462a:	0a 5a       	rla	r10		;
    462c:	0a 5a       	rla	r10		;
    462e:	0a 5a       	rla	r10		;
    4630:	06 da       	bis	r10,	r6	;
    4632:	81 46 0a 00 	mov	r6,	10(r1)	; 0x000a
    4636:	0e 56       	add	r6,	r14	;
    4638:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    463c:	08 64       	addc	r4,	r8	;
    463e:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    4642:	0d ee       	xor	r14,	r13	;
    4644:	0f e8       	xor	r8,	r15	;
    4646:	0c 4d       	mov	r13,	r12	;
    4648:	12 c3       	clrc			
    464a:	0c 10       	rrc	r12		;
    464c:	12 c3       	clrc			
    464e:	0c 10       	rrc	r12		;
    4650:	12 c3       	clrc			
    4652:	0c 10       	rrc	r12		;
    4654:	12 c3       	clrc			
    4656:	0c 10       	rrc	r12		;
    4658:	12 c3       	clrc			
    465a:	0c 10       	rrc	r12		;
    465c:	12 c3       	clrc			
    465e:	0c 10       	rrc	r12		;
    4660:	12 c3       	clrc			
    4662:	0c 10       	rrc	r12		;
    4664:	12 c3       	clrc			
    4666:	0c 10       	rrc	r12		;
    4668:	12 c3       	clrc			
    466a:	0c 10       	rrc	r12		;
    466c:	07 4f       	mov	r15,	r7	;
    466e:	07 57       	rla	r7		;
    4670:	07 57       	rla	r7		;
    4672:	07 57       	rla	r7		;
    4674:	07 57       	rla	r7		;
    4676:	07 57       	rla	r7		;
    4678:	07 57       	rla	r7		;
    467a:	07 57       	rla	r7		;
    467c:	0c d7       	bis	r7,	r12	;
    467e:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    4682:	12 c3       	clrc			
    4684:	0f 10       	rrc	r15		;
    4686:	12 c3       	clrc			
    4688:	0f 10       	rrc	r15		;
    468a:	12 c3       	clrc			
    468c:	0f 10       	rrc	r15		;
    468e:	12 c3       	clrc			
    4690:	0f 10       	rrc	r15		;
    4692:	12 c3       	clrc			
    4694:	0f 10       	rrc	r15		;
    4696:	12 c3       	clrc			
    4698:	0f 10       	rrc	r15		;
    469a:	12 c3       	clrc			
    469c:	0f 10       	rrc	r15		;
    469e:	12 c3       	clrc			
    46a0:	0f 10       	rrc	r15		;
    46a2:	12 c3       	clrc			
    46a4:	0f 10       	rrc	r15		;
    46a6:	0d 5d       	rla	r13		;
    46a8:	0d 5d       	rla	r13		;
    46aa:	0d 5d       	rla	r13		;
    46ac:	0d 5d       	rla	r13		;
    46ae:	0d 5d       	rla	r13		;
    46b0:	0d 5d       	rla	r13		;
    46b2:	0d 5d       	rla	r13		;
    46b4:	0f dd       	bis	r13,	r15	;
    46b6:	81 4f 0e 00 	mov	r15,	14(r1)	; 0x000e
    46ba:	1a 41 70 00 	mov	112(r1),r10	;0x00070
    46be:	1c 41 72 00 	mov	114(r1),r12	;0x00072
    46c2:	0b 4a       	mov	r10,	r11	;
    46c4:	1b 51 60 00 	add	96(r1),	r11	;0x00060
    46c8:	16 41 62 00 	mov	98(r1),	r6	;0x00062
    46cc:	06 6c       	addc	r12,	r6	;
    46ce:	1e 41 92 00 	mov	146(r1),r14	;0x00092
    46d2:	0e e6       	xor	r6,	r14	;
    46d4:	17 41 90 00 	mov	144(r1),r7	;0x00090
    46d8:	07 eb       	xor	r11,	r7	;
    46da:	0f 4e       	mov	r14,	r15	;
    46dc:	1f 51 80 00 	add	128(r1),r15	;0x00080
    46e0:	15 41 82 00 	mov	130(r1),r5	;0x00082
    46e4:	05 67       	addc	r7,	r5	;
    46e6:	0a ef       	xor	r15,	r10	;
    46e8:	0c e5       	xor	r5,	r12	;
    46ea:	08 4a       	mov	r10,	r8	;
    46ec:	12 c3       	clrc			
    46ee:	08 10       	rrc	r8		;
    46f0:	12 c3       	clrc			
    46f2:	08 10       	rrc	r8		;
    46f4:	12 c3       	clrc			
    46f6:	08 10       	rrc	r8		;
    46f8:	12 c3       	clrc			
    46fa:	08 10       	rrc	r8		;
    46fc:	0d 4c       	mov	r12,	r13	;
    46fe:	0d 5d       	rla	r13		;
    4700:	0d 5d       	rla	r13		;
    4702:	0d 5d       	rla	r13		;
    4704:	0d 5d       	rla	r13		;
    4706:	0d 5d       	rla	r13		;
    4708:	0d 5d       	rla	r13		;
    470a:	0d 5d       	rla	r13		;
    470c:	0d 5d       	rla	r13		;
    470e:	0d 5d       	rla	r13		;
    4710:	0d 5d       	rla	r13		;
    4712:	0d 5d       	rla	r13		;
    4714:	0d 5d       	rla	r13		;
    4716:	0d d8       	bis	r8,	r13	;
    4718:	12 c3       	clrc			
    471a:	0c 10       	rrc	r12		;
    471c:	12 c3       	clrc			
    471e:	0c 10       	rrc	r12		;
    4720:	12 c3       	clrc			
    4722:	0c 10       	rrc	r12		;
    4724:	12 c3       	clrc			
    4726:	0c 10       	rrc	r12		;
    4728:	0a 5a       	rla	r10		;
    472a:	0a 5a       	rla	r10		;
    472c:	0a 5a       	rla	r10		;
    472e:	0a 5a       	rla	r10		;
    4730:	0a 5a       	rla	r10		;
    4732:	0a 5a       	rla	r10		;
    4734:	0a 5a       	rla	r10		;
    4736:	0a 5a       	rla	r10		;
    4738:	0a 5a       	rla	r10		;
    473a:	0a 5a       	rla	r10		;
    473c:	0a 5a       	rla	r10		;
    473e:	0a 5a       	rla	r10		;
    4740:	0c da       	bis	r10,	r12	;
    4742:	0b 5c       	add	r12,	r11	;
    4744:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010
    4748:	06 6d       	addc	r13,	r6	;
    474a:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    474e:	0e eb       	xor	r11,	r14	;
    4750:	07 e6       	xor	r6,	r7	;
    4752:	08 4e       	mov	r14,	r8	;
    4754:	12 c3       	clrc			
    4756:	08 10       	rrc	r8		;
    4758:	12 c3       	clrc			
    475a:	08 10       	rrc	r8		;
    475c:	12 c3       	clrc			
    475e:	08 10       	rrc	r8		;
    4760:	12 c3       	clrc			
    4762:	08 10       	rrc	r8		;
    4764:	12 c3       	clrc			
    4766:	08 10       	rrc	r8		;
    4768:	12 c3       	clrc			
    476a:	08 10       	rrc	r8		;
    476c:	12 c3       	clrc			
    476e:	08 10       	rrc	r8		;
    4770:	12 c3       	clrc			
    4772:	08 10       	rrc	r8		;
    4774:	0a 47       	mov	r7,	r10	;
    4776:	0a 5a       	rla	r10		;
    4778:	0a 5a       	rla	r10		;
    477a:	0a 5a       	rla	r10		;
    477c:	0a 5a       	rla	r10		;
    477e:	0a 5a       	rla	r10		;
    4780:	0a 5a       	rla	r10		;
    4782:	0a 5a       	rla	r10		;
    4784:	0a 5a       	rla	r10		;
    4786:	08 da       	bis	r10,	r8	;
    4788:	81 48 28 00 	mov	r8,	40(r1)	; 0x0028
    478c:	12 c3       	clrc			
    478e:	07 10       	rrc	r7		;
    4790:	12 c3       	clrc			
    4792:	07 10       	rrc	r7		;
    4794:	12 c3       	clrc			
    4796:	07 10       	rrc	r7		;
    4798:	12 c3       	clrc			
    479a:	07 10       	rrc	r7		;
    479c:	12 c3       	clrc			
    479e:	07 10       	rrc	r7		;
    47a0:	12 c3       	clrc			
    47a2:	07 10       	rrc	r7		;
    47a4:	12 c3       	clrc			
    47a6:	07 10       	rrc	r7		;
    47a8:	12 c3       	clrc			
    47aa:	07 10       	rrc	r7		;
    47ac:	0e 5e       	rla	r14		;
    47ae:	0e 5e       	rla	r14		;
    47b0:	0e 5e       	rla	r14		;
    47b2:	0e 5e       	rla	r14		;
    47b4:	0e 5e       	rla	r14		;
    47b6:	0e 5e       	rla	r14		;
    47b8:	0e 5e       	rla	r14		;
    47ba:	0e 5e       	rla	r14		;
    47bc:	07 de       	bis	r14,	r7	;
    47be:	81 47 2e 00 	mov	r7,	46(r1)	; 0x002e
    47c2:	0f 57       	add	r7,	r15	;
    47c4:	05 68       	addc	r8,	r5	;
    47c6:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    47ca:	0c ef       	xor	r15,	r12	;
    47cc:	0d e5       	xor	r5,	r13	;
    47ce:	0e 4c       	mov	r12,	r14	;
    47d0:	12 c3       	clrc			
    47d2:	0e 10       	rrc	r14		;
    47d4:	12 c3       	clrc			
    47d6:	0e 10       	rrc	r14		;
    47d8:	12 c3       	clrc			
    47da:	0e 10       	rrc	r14		;
    47dc:	12 c3       	clrc			
    47de:	0e 10       	rrc	r14		;
    47e0:	12 c3       	clrc			
    47e2:	0e 10       	rrc	r14		;
    47e4:	12 c3       	clrc			
    47e6:	0e 10       	rrc	r14		;
    47e8:	12 c3       	clrc			
    47ea:	0e 10       	rrc	r14		;
    47ec:	12 c3       	clrc			
    47ee:	0e 10       	rrc	r14		;
    47f0:	12 c3       	clrc			
    47f2:	0e 10       	rrc	r14		;
    47f4:	06 4d       	mov	r13,	r6	;
    47f6:	06 56       	rla	r6		;
    47f8:	06 56       	rla	r6		;
    47fa:	06 56       	rla	r6		;
    47fc:	06 56       	rla	r6		;
    47fe:	06 56       	rla	r6		;
    4800:	06 56       	rla	r6		;
    4802:	06 56       	rla	r6		;
    4804:	0e d6       	bis	r6,	r14	;
    4806:	81 4e 32 00 	mov	r14,	50(r1)	; 0x0032
    480a:	12 c3       	clrc			
    480c:	0d 10       	rrc	r13		;
    480e:	12 c3       	clrc			
    4810:	0d 10       	rrc	r13		;
    4812:	12 c3       	clrc			
    4814:	0d 10       	rrc	r13		;
    4816:	12 c3       	clrc			
    4818:	0d 10       	rrc	r13		;
    481a:	12 c3       	clrc			
    481c:	0d 10       	rrc	r13		;
    481e:	12 c3       	clrc			
    4820:	0d 10       	rrc	r13		;
    4822:	12 c3       	clrc			
    4824:	0d 10       	rrc	r13		;
    4826:	12 c3       	clrc			
    4828:	0d 10       	rrc	r13		;
    482a:	12 c3       	clrc			
    482c:	0d 10       	rrc	r13		;
    482e:	0c 5c       	rla	r12		;
    4830:	0c 5c       	rla	r12		;
    4832:	0c 5c       	rla	r12		;
    4834:	0c 5c       	rla	r12		;
    4836:	0c 5c       	rla	r12		;
    4838:	0c 5c       	rla	r12		;
    483a:	0c 5c       	rla	r12		;
    483c:	0d dc       	bis	r12,	r13	;
    483e:	81 4d 1e 00 	mov	r13,	30(r1)	; 0x001e
    4842:	17 41 74 00 	mov	116(r1),r7	;0x00074
    4846:	1d 41 76 00 	mov	118(r1),r13	;0x00076
    484a:	06 47       	mov	r7,	r6	;
    484c:	16 51 64 00 	add	100(r1),r6	;0x00064
    4850:	14 41 66 00 	mov	102(r1),r4	;0x00066
    4854:	04 6d       	addc	r13,	r4	;
    4856:	18 41 96 00 	mov	150(r1),r8	;0x00096
    485a:	08 e4       	xor	r4,	r8	;
    485c:	1c 41 94 00 	mov	148(r1),r12	;0x00094
    4860:	0c e6       	xor	r6,	r12	;
    4862:	0e 48       	mov	r8,	r14	;
    4864:	1e 51 84 00 	add	132(r1),r14	;0x00084
    4868:	15 41 86 00 	mov	134(r1),r5	;0x00086
    486c:	05 6c       	addc	r12,	r5	;
    486e:	07 ee       	xor	r14,	r7	;
    4870:	0d e5       	xor	r5,	r13	;
    4872:	0b 47       	mov	r7,	r11	;
    4874:	12 c3       	clrc			
    4876:	0b 10       	rrc	r11		;
    4878:	12 c3       	clrc			
    487a:	0b 10       	rrc	r11		;
    487c:	12 c3       	clrc			
    487e:	0b 10       	rrc	r11		;
    4880:	12 c3       	clrc			
    4882:	0b 10       	rrc	r11		;
    4884:	0a 4d       	mov	r13,	r10	;
    4886:	0a 5a       	rla	r10		;
    4888:	0a 5a       	rla	r10		;
    488a:	0a 5a       	rla	r10		;
    488c:	0a 5a       	rla	r10		;
    488e:	0a 5a       	rla	r10		;
    4890:	0a 5a       	rla	r10		;
    4892:	0a 5a       	rla	r10		;
    4894:	0a 5a       	rla	r10		;
    4896:	0a 5a       	rla	r10		;
    4898:	0a 5a       	rla	r10		;
    489a:	0a 5a       	rla	r10		;
    489c:	0a 5a       	rla	r10		;
    489e:	0a db       	bis	r11,	r10	;
    48a0:	12 c3       	clrc			
    48a2:	0d 10       	rrc	r13		;
    48a4:	12 c3       	clrc			
    48a6:	0d 10       	rrc	r13		;
    48a8:	12 c3       	clrc			
    48aa:	0d 10       	rrc	r13		;
    48ac:	12 c3       	clrc			
    48ae:	0d 10       	rrc	r13		;
    48b0:	07 57       	rla	r7		;
    48b2:	07 57       	rla	r7		;
    48b4:	07 57       	rla	r7		;
    48b6:	07 57       	rla	r7		;
    48b8:	07 57       	rla	r7		;
    48ba:	07 57       	rla	r7		;
    48bc:	07 57       	rla	r7		;
    48be:	07 57       	rla	r7		;
    48c0:	07 57       	rla	r7		;
    48c2:	07 57       	rla	r7		;
    48c4:	07 57       	rla	r7		;
    48c6:	07 57       	rla	r7		;
    48c8:	0d d7       	bis	r7,	r13	;
    48ca:	06 5d       	add	r13,	r6	;
    48cc:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    48d0:	04 6a       	addc	r10,	r4	;
    48d2:	81 44 38 00 	mov	r4,	56(r1)	; 0x0038
    48d6:	07 46       	mov	r6,	r7	;
    48d8:	07 e8       	xor	r8,	r7	;
    48da:	0c e4       	xor	r4,	r12	;
    48dc:	04 47       	mov	r7,	r4	;
    48de:	12 c3       	clrc			
    48e0:	04 10       	rrc	r4		;
    48e2:	12 c3       	clrc			
    48e4:	04 10       	rrc	r4		;
    48e6:	12 c3       	clrc			
    48e8:	04 10       	rrc	r4		;
    48ea:	12 c3       	clrc			
    48ec:	04 10       	rrc	r4		;
    48ee:	12 c3       	clrc			
    48f0:	04 10       	rrc	r4		;
    48f2:	12 c3       	clrc			
    48f4:	04 10       	rrc	r4		;
    48f6:	12 c3       	clrc			
    48f8:	04 10       	rrc	r4		;
    48fa:	12 c3       	clrc			
    48fc:	04 10       	rrc	r4		;
    48fe:	08 4c       	mov	r12,	r8	;
    4900:	08 58       	rla	r8		;
    4902:	08 58       	rla	r8		;
    4904:	08 58       	rla	r8		;
    4906:	08 58       	rla	r8		;
    4908:	08 58       	rla	r8		;
    490a:	08 58       	rla	r8		;
    490c:	08 58       	rla	r8		;
    490e:	08 58       	rla	r8		;
    4910:	04 d8       	bis	r8,	r4	;
    4912:	12 c3       	clrc			
    4914:	0c 10       	rrc	r12		;
    4916:	12 c3       	clrc			
    4918:	0c 10       	rrc	r12		;
    491a:	12 c3       	clrc			
    491c:	0c 10       	rrc	r12		;
    491e:	12 c3       	clrc			
    4920:	0c 10       	rrc	r12		;
    4922:	12 c3       	clrc			
    4924:	0c 10       	rrc	r12		;
    4926:	12 c3       	clrc			
    4928:	0c 10       	rrc	r12		;
    492a:	12 c3       	clrc			
    492c:	0c 10       	rrc	r12		;
    492e:	12 c3       	clrc			
    4930:	0c 10       	rrc	r12		;
    4932:	08 47       	mov	r7,	r8	;
    4934:	08 58       	rla	r8		;
    4936:	08 58       	rla	r8		;
    4938:	08 58       	rla	r8		;
    493a:	08 58       	rla	r8		;
    493c:	08 58       	rla	r8		;
    493e:	08 58       	rla	r8		;
    4940:	08 58       	rla	r8		;
    4942:	08 58       	rla	r8		;
    4944:	0c d8       	bis	r8,	r12	;
    4946:	0e 5c       	add	r12,	r14	;
    4948:	05 64       	addc	r4,	r5	;
    494a:	0d ee       	xor	r14,	r13	;
    494c:	0a e5       	xor	r5,	r10	;
    494e:	07 4d       	mov	r13,	r7	;
    4950:	12 c3       	clrc			
    4952:	07 10       	rrc	r7		;
    4954:	12 c3       	clrc			
    4956:	07 10       	rrc	r7		;
    4958:	12 c3       	clrc			
    495a:	07 10       	rrc	r7		;
    495c:	12 c3       	clrc			
    495e:	07 10       	rrc	r7		;
    4960:	12 c3       	clrc			
    4962:	07 10       	rrc	r7		;
    4964:	12 c3       	clrc			
    4966:	07 10       	rrc	r7		;
    4968:	12 c3       	clrc			
    496a:	07 10       	rrc	r7		;
    496c:	12 c3       	clrc			
    496e:	07 10       	rrc	r7		;
    4970:	12 c3       	clrc			
    4972:	07 10       	rrc	r7		;
    4974:	08 4a       	mov	r10,	r8	;
    4976:	08 58       	rla	r8		;
    4978:	08 58       	rla	r8		;
    497a:	08 58       	rla	r8		;
    497c:	08 58       	rla	r8		;
    497e:	08 58       	rla	r8		;
    4980:	08 58       	rla	r8		;
    4982:	08 58       	rla	r8		;
    4984:	07 d8       	bis	r8,	r7	;
    4986:	81 47 3a 00 	mov	r7,	58(r1)	; 0x003a
    498a:	12 c3       	clrc			
    498c:	0a 10       	rrc	r10		;
    498e:	12 c3       	clrc			
    4990:	0a 10       	rrc	r10		;
    4992:	12 c3       	clrc			
    4994:	0a 10       	rrc	r10		;
    4996:	12 c3       	clrc			
    4998:	0a 10       	rrc	r10		;
    499a:	12 c3       	clrc			
    499c:	0a 10       	rrc	r10		;
    499e:	12 c3       	clrc			
    49a0:	0a 10       	rrc	r10		;
    49a2:	12 c3       	clrc			
    49a4:	0a 10       	rrc	r10		;
    49a6:	12 c3       	clrc			
    49a8:	0a 10       	rrc	r10		;
    49aa:	12 c3       	clrc			
    49ac:	0a 10       	rrc	r10		;
    49ae:	0d 5d       	rla	r13		;
    49b0:	0d 5d       	rla	r13		;
    49b2:	0d 5d       	rla	r13		;
    49b4:	0d 5d       	rla	r13		;
    49b6:	0d 5d       	rla	r13		;
    49b8:	0d 5d       	rla	r13		;
    49ba:	0d 5d       	rla	r13		;
    49bc:	0a dd       	bis	r13,	r10	;
    49be:	81 4a 20 00 	mov	r10,	32(r1)	; 0x0020
    49c2:	26 41       	mov	@r1,	r6	;
    49c4:	16 51 0e 00 	add	14(r1),	r6	;0x0000e
    49c8:	1b 41 14 00 	mov	20(r1),	r11	;0x00014
    49cc:	1b 61 16 00 	addc	22(r1),	r11	;0x00016
    49d0:	08 44       	mov	r4,	r8	;
    49d2:	08 eb       	xor	r11,	r8	;
    49d4:	0c e6       	xor	r6,	r12	;
    49d6:	0f 58       	add	r8,	r15	;
    49d8:	14 41 2c 00 	mov	44(r1),	r4	;0x0002c
    49dc:	04 6c       	addc	r12,	r4	;
    49de:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    49e2:	0d ef       	xor	r15,	r13	;
    49e4:	17 41 16 00 	mov	22(r1),	r7	;0x00016
    49e8:	07 e4       	xor	r4,	r7	;
    49ea:	0a 4d       	mov	r13,	r10	;
    49ec:	12 c3       	clrc			
    49ee:	0a 10       	rrc	r10		;
    49f0:	12 c3       	clrc			
    49f2:	0a 10       	rrc	r10		;
    49f4:	12 c3       	clrc			
    49f6:	0a 10       	rrc	r10		;
    49f8:	12 c3       	clrc			
    49fa:	0a 10       	rrc	r10		;
    49fc:	81 4a 00 00 	mov	r10,	0(r1)	;
    4a00:	0a 47       	mov	r7,	r10	;
    4a02:	0a 5a       	rla	r10		;
    4a04:	0a 5a       	rla	r10		;
    4a06:	0a 5a       	rla	r10		;
    4a08:	0a 5a       	rla	r10		;
    4a0a:	0a 5a       	rla	r10		;
    4a0c:	0a 5a       	rla	r10		;
    4a0e:	0a 5a       	rla	r10		;
    4a10:	0a 5a       	rla	r10		;
    4a12:	0a 5a       	rla	r10		;
    4a14:	0a 5a       	rla	r10		;
    4a16:	0a 5a       	rla	r10		;
    4a18:	0a 5a       	rla	r10		;
    4a1a:	2a d1       	bis	@r1,	r10	;
    4a1c:	12 c3       	clrc			
    4a1e:	07 10       	rrc	r7		;
    4a20:	12 c3       	clrc			
    4a22:	07 10       	rrc	r7		;
    4a24:	12 c3       	clrc			
    4a26:	07 10       	rrc	r7		;
    4a28:	12 c3       	clrc			
    4a2a:	07 10       	rrc	r7		;
    4a2c:	0d 5d       	rla	r13		;
    4a2e:	0d 5d       	rla	r13		;
    4a30:	0d 5d       	rla	r13		;
    4a32:	0d 5d       	rla	r13		;
    4a34:	0d 5d       	rla	r13		;
    4a36:	0d 5d       	rla	r13		;
    4a38:	0d 5d       	rla	r13		;
    4a3a:	0d 5d       	rla	r13		;
    4a3c:	0d 5d       	rla	r13		;
    4a3e:	0d 5d       	rla	r13		;
    4a40:	0d 5d       	rla	r13		;
    4a42:	0d 5d       	rla	r13		;
    4a44:	07 dd       	bis	r13,	r7	;
    4a46:	06 57       	add	r7,	r6	;
    4a48:	81 46 0e 00 	mov	r6,	14(r1)	; 0x000e
    4a4c:	0b 6a       	addc	r10,	r11	;
    4a4e:	81 4b 00 00 	mov	r11,	0(r1)	;
    4a52:	08 e6       	xor	r6,	r8	;
    4a54:	0c eb       	xor	r11,	r12	;
    4a56:	06 48       	mov	r8,	r6	;
    4a58:	12 c3       	clrc			
    4a5a:	06 10       	rrc	r6		;
    4a5c:	12 c3       	clrc			
    4a5e:	06 10       	rrc	r6		;
    4a60:	12 c3       	clrc			
    4a62:	06 10       	rrc	r6		;
    4a64:	12 c3       	clrc			
    4a66:	06 10       	rrc	r6		;
    4a68:	12 c3       	clrc			
    4a6a:	06 10       	rrc	r6		;
    4a6c:	12 c3       	clrc			
    4a6e:	06 10       	rrc	r6		;
    4a70:	12 c3       	clrc			
    4a72:	06 10       	rrc	r6		;
    4a74:	12 c3       	clrc			
    4a76:	06 10       	rrc	r6		;
    4a78:	0d 4c       	mov	r12,	r13	;
    4a7a:	0d 5d       	rla	r13		;
    4a7c:	0d 5d       	rla	r13		;
    4a7e:	0d 5d       	rla	r13		;
    4a80:	0d 5d       	rla	r13		;
    4a82:	0d 5d       	rla	r13		;
    4a84:	0d 5d       	rla	r13		;
    4a86:	0d 5d       	rla	r13		;
    4a88:	0d 5d       	rla	r13		;
    4a8a:	06 dd       	bis	r13,	r6	;
    4a8c:	81 46 34 00 	mov	r6,	52(r1)	; 0x0034
    4a90:	12 c3       	clrc			
    4a92:	0c 10       	rrc	r12		;
    4a94:	12 c3       	clrc			
    4a96:	0c 10       	rrc	r12		;
    4a98:	12 c3       	clrc			
    4a9a:	0c 10       	rrc	r12		;
    4a9c:	12 c3       	clrc			
    4a9e:	0c 10       	rrc	r12		;
    4aa0:	12 c3       	clrc			
    4aa2:	0c 10       	rrc	r12		;
    4aa4:	12 c3       	clrc			
    4aa6:	0c 10       	rrc	r12		;
    4aa8:	12 c3       	clrc			
    4aaa:	0c 10       	rrc	r12		;
    4aac:	12 c3       	clrc			
    4aae:	0c 10       	rrc	r12		;
    4ab0:	08 58       	rla	r8		;
    4ab2:	08 58       	rla	r8		;
    4ab4:	08 58       	rla	r8		;
    4ab6:	08 58       	rla	r8		;
    4ab8:	08 58       	rla	r8		;
    4aba:	08 58       	rla	r8		;
    4abc:	08 58       	rla	r8		;
    4abe:	08 58       	rla	r8		;
    4ac0:	0c d8       	bis	r8,	r12	;
    4ac2:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    4ac6:	0f 5c       	add	r12,	r15	;
    4ac8:	81 4f 16 00 	mov	r15,	22(r1)	; 0x0016
    4acc:	0c 46       	mov	r6,	r12	;
    4ace:	0c 64       	addc	r4,	r12	;
    4ad0:	81 4c 30 00 	mov	r12,	48(r1)	; 0x0030
    4ad4:	07 ef       	xor	r15,	r7	;
    4ad6:	0a ec       	xor	r12,	r10	;
    4ad8:	0c 47       	mov	r7,	r12	;
    4ada:	12 c3       	clrc			
    4adc:	0c 10       	rrc	r12		;
    4ade:	12 c3       	clrc			
    4ae0:	0c 10       	rrc	r12		;
    4ae2:	12 c3       	clrc			
    4ae4:	0c 10       	rrc	r12		;
    4ae6:	12 c3       	clrc			
    4ae8:	0c 10       	rrc	r12		;
    4aea:	12 c3       	clrc			
    4aec:	0c 10       	rrc	r12		;
    4aee:	12 c3       	clrc			
    4af0:	0c 10       	rrc	r12		;
    4af2:	12 c3       	clrc			
    4af4:	0c 10       	rrc	r12		;
    4af6:	12 c3       	clrc			
    4af8:	0c 10       	rrc	r12		;
    4afa:	12 c3       	clrc			
    4afc:	0c 10       	rrc	r12		;
    4afe:	04 4a       	mov	r10,	r4	;
    4b00:	04 54       	rla	r4		;
    4b02:	04 54       	rla	r4		;
    4b04:	04 54       	rla	r4		;
    4b06:	04 54       	rla	r4		;
    4b08:	04 54       	rla	r4		;
    4b0a:	04 54       	rla	r4		;
    4b0c:	04 54       	rla	r4		;
    4b0e:	0c d4       	bis	r4,	r12	;
    4b10:	81 4c 36 00 	mov	r12,	54(r1)	; 0x0036
    4b14:	12 c3       	clrc			
    4b16:	0a 10       	rrc	r10		;
    4b18:	12 c3       	clrc			
    4b1a:	0a 10       	rrc	r10		;
    4b1c:	12 c3       	clrc			
    4b1e:	0a 10       	rrc	r10		;
    4b20:	12 c3       	clrc			
    4b22:	0a 10       	rrc	r10		;
    4b24:	12 c3       	clrc			
    4b26:	0a 10       	rrc	r10		;
    4b28:	12 c3       	clrc			
    4b2a:	0a 10       	rrc	r10		;
    4b2c:	12 c3       	clrc			
    4b2e:	0a 10       	rrc	r10		;
    4b30:	12 c3       	clrc			
    4b32:	0a 10       	rrc	r10		;
    4b34:	12 c3       	clrc			
    4b36:	0a 10       	rrc	r10		;
    4b38:	07 57       	rla	r7		;
    4b3a:	07 57       	rla	r7		;
    4b3c:	07 57       	rla	r7		;
    4b3e:	07 57       	rla	r7		;
    4b40:	07 57       	rla	r7		;
    4b42:	07 57       	rla	r7		;
    4b44:	07 57       	rla	r7		;
    4b46:	0a d7       	bis	r7,	r10	;
    4b48:	81 4a 2c 00 	mov	r10,	44(r1)	; 0x002c
    4b4c:	18 41 08 00 	mov	8(r1),	r8	;
    4b50:	18 51 1e 00 	add	30(r1),	r8	;0x0001e
    4b54:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    4b58:	17 61 32 00 	addc	50(r1),	r7	;0x00032
    4b5c:	1f 41 2a 00 	mov	42(r1),	r15	;0x0002a
    4b60:	0f e7       	xor	r7,	r15	;
    4b62:	1a 41 04 00 	mov	4(r1),	r10	;
    4b66:	0a e8       	xor	r8,	r10	;
    4b68:	0e 5f       	add	r15,	r14	;
    4b6a:	05 6a       	addc	r10,	r5	;
    4b6c:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    4b70:	0c ee       	xor	r14,	r12	;
    4b72:	16 41 32 00 	mov	50(r1),	r6	;0x00032
    4b76:	06 e5       	xor	r5,	r6	;
    4b78:	04 4c       	mov	r12,	r4	;
    4b7a:	12 c3       	clrc			
    4b7c:	04 10       	rrc	r4		;
    4b7e:	12 c3       	clrc			
    4b80:	04 10       	rrc	r4		;
    4b82:	12 c3       	clrc			
    4b84:	04 10       	rrc	r4		;
    4b86:	12 c3       	clrc			
    4b88:	04 10       	rrc	r4		;
    4b8a:	0d 46       	mov	r6,	r13	;
    4b8c:	0d 5d       	rla	r13		;
    4b8e:	0d 5d       	rla	r13		;
    4b90:	0d 5d       	rla	r13		;
    4b92:	0d 5d       	rla	r13		;
    4b94:	0d 5d       	rla	r13		;
    4b96:	0d 5d       	rla	r13		;
    4b98:	0d 5d       	rla	r13		;
    4b9a:	0d 5d       	rla	r13		;
    4b9c:	0d 5d       	rla	r13		;
    4b9e:	0d 5d       	rla	r13		;
    4ba0:	0d 5d       	rla	r13		;
    4ba2:	0d 5d       	rla	r13		;
    4ba4:	0d d4       	bis	r4,	r13	;
    4ba6:	12 c3       	clrc			
    4ba8:	06 10       	rrc	r6		;
    4baa:	12 c3       	clrc			
    4bac:	06 10       	rrc	r6		;
    4bae:	12 c3       	clrc			
    4bb0:	06 10       	rrc	r6		;
    4bb2:	12 c3       	clrc			
    4bb4:	06 10       	rrc	r6		;
    4bb6:	0c 5c       	rla	r12		;
    4bb8:	0c 5c       	rla	r12		;
    4bba:	0c 5c       	rla	r12		;
    4bbc:	0c 5c       	rla	r12		;
    4bbe:	0c 5c       	rla	r12		;
    4bc0:	0c 5c       	rla	r12		;
    4bc2:	0c 5c       	rla	r12		;
    4bc4:	0c 5c       	rla	r12		;
    4bc6:	0c 5c       	rla	r12		;
    4bc8:	0c 5c       	rla	r12		;
    4bca:	0c 5c       	rla	r12		;
    4bcc:	0c 5c       	rla	r12		;
    4bce:	0c d6       	bis	r6,	r12	;
    4bd0:	08 5c       	add	r12,	r8	;
    4bd2:	81 48 04 00 	mov	r8,	4(r1)	;
    4bd6:	07 6d       	addc	r13,	r7	;
    4bd8:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    4bdc:	0f e8       	xor	r8,	r15	;
    4bde:	0a e7       	xor	r7,	r10	;
    4be0:	07 4f       	mov	r15,	r7	;
    4be2:	12 c3       	clrc			
    4be4:	07 10       	rrc	r7		;
    4be6:	12 c3       	clrc			
    4be8:	07 10       	rrc	r7		;
    4bea:	12 c3       	clrc			
    4bec:	07 10       	rrc	r7		;
    4bee:	12 c3       	clrc			
    4bf0:	07 10       	rrc	r7		;
    4bf2:	12 c3       	clrc			
    4bf4:	07 10       	rrc	r7		;
    4bf6:	12 c3       	clrc			
    4bf8:	07 10       	rrc	r7		;
    4bfa:	12 c3       	clrc			
    4bfc:	07 10       	rrc	r7		;
    4bfe:	12 c3       	clrc			
    4c00:	07 10       	rrc	r7		;
    4c02:	08 4a       	mov	r10,	r8	;
    4c04:	08 58       	rla	r8		;
    4c06:	08 58       	rla	r8		;
    4c08:	08 58       	rla	r8		;
    4c0a:	08 58       	rla	r8		;
    4c0c:	08 58       	rla	r8		;
    4c0e:	08 58       	rla	r8		;
    4c10:	08 58       	rla	r8		;
    4c12:	08 58       	rla	r8		;
    4c14:	07 d8       	bis	r8,	r7	;
    4c16:	81 47 32 00 	mov	r7,	50(r1)	; 0x0032
    4c1a:	12 c3       	clrc			
    4c1c:	0a 10       	rrc	r10		;
    4c1e:	12 c3       	clrc			
    4c20:	0a 10       	rrc	r10		;
    4c22:	12 c3       	clrc			
    4c24:	0a 10       	rrc	r10		;
    4c26:	12 c3       	clrc			
    4c28:	0a 10       	rrc	r10		;
    4c2a:	12 c3       	clrc			
    4c2c:	0a 10       	rrc	r10		;
    4c2e:	12 c3       	clrc			
    4c30:	0a 10       	rrc	r10		;
    4c32:	12 c3       	clrc			
    4c34:	0a 10       	rrc	r10		;
    4c36:	12 c3       	clrc			
    4c38:	0a 10       	rrc	r10		;
    4c3a:	0f 5f       	rla	r15		;
    4c3c:	0f 5f       	rla	r15		;
    4c3e:	0f 5f       	rla	r15		;
    4c40:	0f 5f       	rla	r15		;
    4c42:	0f 5f       	rla	r15		;
    4c44:	0f 5f       	rla	r15		;
    4c46:	0f 5f       	rla	r15		;
    4c48:	0f 5f       	rla	r15		;
    4c4a:	0a df       	bis	r15,	r10	;
    4c4c:	81 4a 08 00 	mov	r10,	8(r1)	;
    4c50:	0e 5a       	add	r10,	r14	;
    4c52:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    4c56:	05 67       	addc	r7,	r5	;
    4c58:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    4c5c:	0c ee       	xor	r14,	r12	;
    4c5e:	0d e5       	xor	r5,	r13	;
    4c60:	0f 4c       	mov	r12,	r15	;
    4c62:	12 c3       	clrc			
    4c64:	0f 10       	rrc	r15		;
    4c66:	12 c3       	clrc			
    4c68:	0f 10       	rrc	r15		;
    4c6a:	12 c3       	clrc			
    4c6c:	0f 10       	rrc	r15		;
    4c6e:	12 c3       	clrc			
    4c70:	0f 10       	rrc	r15		;
    4c72:	12 c3       	clrc			
    4c74:	0f 10       	rrc	r15		;
    4c76:	12 c3       	clrc			
    4c78:	0f 10       	rrc	r15		;
    4c7a:	12 c3       	clrc			
    4c7c:	0f 10       	rrc	r15		;
    4c7e:	12 c3       	clrc			
    4c80:	0f 10       	rrc	r15		;
    4c82:	12 c3       	clrc			
    4c84:	0f 10       	rrc	r15		;
    4c86:	0e 4d       	mov	r13,	r14	;
    4c88:	0e 5e       	rla	r14		;
    4c8a:	0e 5e       	rla	r14		;
    4c8c:	0e 5e       	rla	r14		;
    4c8e:	0e 5e       	rla	r14		;
    4c90:	0e 5e       	rla	r14		;
    4c92:	0e 5e       	rla	r14		;
    4c94:	0e 5e       	rla	r14		;
    4c96:	0f de       	bis	r14,	r15	;
    4c98:	81 4f 3e 00 	mov	r15,	62(r1)	; 0x003e
    4c9c:	12 c3       	clrc			
    4c9e:	0d 10       	rrc	r13		;
    4ca0:	12 c3       	clrc			
    4ca2:	0d 10       	rrc	r13		;
    4ca4:	12 c3       	clrc			
    4ca6:	0d 10       	rrc	r13		;
    4ca8:	12 c3       	clrc			
    4caa:	0d 10       	rrc	r13		;
    4cac:	12 c3       	clrc			
    4cae:	0d 10       	rrc	r13		;
    4cb0:	12 c3       	clrc			
    4cb2:	0d 10       	rrc	r13		;
    4cb4:	12 c3       	clrc			
    4cb6:	0d 10       	rrc	r13		;
    4cb8:	12 c3       	clrc			
    4cba:	0d 10       	rrc	r13		;
    4cbc:	12 c3       	clrc			
    4cbe:	0d 10       	rrc	r13		;
    4cc0:	0c 5c       	rla	r12		;
    4cc2:	0c 5c       	rla	r12		;
    4cc4:	0c 5c       	rla	r12		;
    4cc6:	0c 5c       	rla	r12		;
    4cc8:	0c 5c       	rla	r12		;
    4cca:	0c 5c       	rla	r12		;
    4ccc:	0c 5c       	rla	r12		;
    4cce:	0d dc       	bis	r12,	r13	;
    4cd0:	81 4d 2a 00 	mov	r13,	42(r1)	; 0x002a
    4cd4:	1b 41 10 00 	mov	16(r1),	r11	;0x00010
    4cd8:	1b 51 20 00 	add	32(r1),	r11	;0x00020
    4cdc:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    4ce0:	16 61 3a 00 	addc	58(r1),	r6	;0x0003a
    4ce4:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
    4ce8:	0e e6       	xor	r6,	r14	;
    4cea:	15 41 0a 00 	mov	10(r1),	r5	;0x0000a
    4cee:	05 eb       	xor	r11,	r5	;
    4cf0:	1f 41 06 00 	mov	6(r1),	r15	;
    4cf4:	0f 5e       	add	r14,	r15	;
    4cf6:	14 41 12 00 	mov	18(r1),	r4	;0x00012
    4cfa:	04 65       	addc	r5,	r4	;
    4cfc:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    4d00:	0a ef       	xor	r15,	r10	;
    4d02:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    4d06:	07 e4       	xor	r4,	r7	;
    4d08:	0d 4a       	mov	r10,	r13	;
    4d0a:	12 c3       	clrc			
    4d0c:	0d 10       	rrc	r13		;
    4d0e:	12 c3       	clrc			
    4d10:	0d 10       	rrc	r13		;
    4d12:	12 c3       	clrc			
    4d14:	0d 10       	rrc	r13		;
    4d16:	12 c3       	clrc			
    4d18:	0d 10       	rrc	r13		;
    4d1a:	0c 47       	mov	r7,	r12	;
    4d1c:	0c 5c       	rla	r12		;
    4d1e:	0c 5c       	rla	r12		;
    4d20:	0c 5c       	rla	r12		;
    4d22:	0c 5c       	rla	r12		;
    4d24:	0c 5c       	rla	r12		;
    4d26:	0c 5c       	rla	r12		;
    4d28:	0c 5c       	rla	r12		;
    4d2a:	0c 5c       	rla	r12		;
    4d2c:	0c 5c       	rla	r12		;
    4d2e:	0c 5c       	rla	r12		;
    4d30:	0c 5c       	rla	r12		;
    4d32:	0c 5c       	rla	r12		;
    4d34:	0c dd       	bis	r13,	r12	;
    4d36:	12 c3       	clrc			
    4d38:	07 10       	rrc	r7		;
    4d3a:	12 c3       	clrc			
    4d3c:	07 10       	rrc	r7		;
    4d3e:	12 c3       	clrc			
    4d40:	07 10       	rrc	r7		;
    4d42:	12 c3       	clrc			
    4d44:	07 10       	rrc	r7		;
    4d46:	0a 5a       	rla	r10		;
    4d48:	0a 5a       	rla	r10		;
    4d4a:	0a 5a       	rla	r10		;
    4d4c:	0a 5a       	rla	r10		;
    4d4e:	0a 5a       	rla	r10		;
    4d50:	0a 5a       	rla	r10		;
    4d52:	0a 5a       	rla	r10		;
    4d54:	0a 5a       	rla	r10		;
    4d56:	0a 5a       	rla	r10		;
    4d58:	0a 5a       	rla	r10		;
    4d5a:	0a 5a       	rla	r10		;
    4d5c:	0a 5a       	rla	r10		;
    4d5e:	07 da       	bis	r10,	r7	;
    4d60:	0b 57       	add	r7,	r11	;
    4d62:	81 4b 06 00 	mov	r11,	6(r1)	;
    4d66:	06 6c       	addc	r12,	r6	;
    4d68:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    4d6c:	0e eb       	xor	r11,	r14	;
    4d6e:	05 e6       	xor	r6,	r5	;
    4d70:	0a 4e       	mov	r14,	r10	;
    4d72:	12 c3       	clrc			
    4d74:	0a 10       	rrc	r10		;
    4d76:	12 c3       	clrc			
    4d78:	0a 10       	rrc	r10		;
    4d7a:	12 c3       	clrc			
    4d7c:	0a 10       	rrc	r10		;
    4d7e:	12 c3       	clrc			
    4d80:	0a 10       	rrc	r10		;
    4d82:	12 c3       	clrc			
    4d84:	0a 10       	rrc	r10		;
    4d86:	12 c3       	clrc			
    4d88:	0a 10       	rrc	r10		;
    4d8a:	12 c3       	clrc			
    4d8c:	0a 10       	rrc	r10		;
    4d8e:	12 c3       	clrc			
    4d90:	0a 10       	rrc	r10		;
    4d92:	0d 45       	mov	r5,	r13	;
    4d94:	0d 5d       	rla	r13		;
    4d96:	0d 5d       	rla	r13		;
    4d98:	0d 5d       	rla	r13		;
    4d9a:	0d 5d       	rla	r13		;
    4d9c:	0d 5d       	rla	r13		;
    4d9e:	0d 5d       	rla	r13		;
    4da0:	0d 5d       	rla	r13		;
    4da2:	0d 5d       	rla	r13		;
    4da4:	0a dd       	bis	r13,	r10	;
    4da6:	81 4a 20 00 	mov	r10,	32(r1)	; 0x0020
    4daa:	12 c3       	clrc			
    4dac:	05 10       	rrc	r5		;
    4dae:	12 c3       	clrc			
    4db0:	05 10       	rrc	r5		;
    4db2:	12 c3       	clrc			
    4db4:	05 10       	rrc	r5		;
    4db6:	12 c3       	clrc			
    4db8:	05 10       	rrc	r5		;
    4dba:	12 c3       	clrc			
    4dbc:	05 10       	rrc	r5		;
    4dbe:	12 c3       	clrc			
    4dc0:	05 10       	rrc	r5		;
    4dc2:	12 c3       	clrc			
    4dc4:	05 10       	rrc	r5		;
    4dc6:	12 c3       	clrc			
    4dc8:	05 10       	rrc	r5		;
    4dca:	0e 5e       	rla	r14		;
    4dcc:	0e 5e       	rla	r14		;
    4dce:	0e 5e       	rla	r14		;
    4dd0:	0e 5e       	rla	r14		;
    4dd2:	0e 5e       	rla	r14		;
    4dd4:	0e 5e       	rla	r14		;
    4dd6:	0e 5e       	rla	r14		;
    4dd8:	0e 5e       	rla	r14		;
    4dda:	05 de       	bis	r14,	r5	;
    4ddc:	81 45 0a 00 	mov	r5,	10(r1)	; 0x000a
    4de0:	0f 55       	add	r5,	r15	;
    4de2:	04 6a       	addc	r10,	r4	;
    4de4:	07 ef       	xor	r15,	r7	;
    4de6:	0c e4       	xor	r4,	r12	;
    4de8:	0e 47       	mov	r7,	r14	;
    4dea:	12 c3       	clrc			
    4dec:	0e 10       	rrc	r14		;
    4dee:	12 c3       	clrc			
    4df0:	0e 10       	rrc	r14		;
    4df2:	12 c3       	clrc			
    4df4:	0e 10       	rrc	r14		;
    4df6:	12 c3       	clrc			
    4df8:	0e 10       	rrc	r14		;
    4dfa:	12 c3       	clrc			
    4dfc:	0e 10       	rrc	r14		;
    4dfe:	12 c3       	clrc			
    4e00:	0e 10       	rrc	r14		;
    4e02:	12 c3       	clrc			
    4e04:	0e 10       	rrc	r14		;
    4e06:	12 c3       	clrc			
    4e08:	0e 10       	rrc	r14		;
    4e0a:	12 c3       	clrc			
    4e0c:	0e 10       	rrc	r14		;
    4e0e:	0d 4c       	mov	r12,	r13	;
    4e10:	0d 5d       	rla	r13		;
    4e12:	0d 5d       	rla	r13		;
    4e14:	0d 5d       	rla	r13		;
    4e16:	0d 5d       	rla	r13		;
    4e18:	0d 5d       	rla	r13		;
    4e1a:	0d 5d       	rla	r13		;
    4e1c:	0d 5d       	rla	r13		;
    4e1e:	0e dd       	bis	r13,	r14	;
    4e20:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    4e24:	12 c3       	clrc			
    4e26:	0c 10       	rrc	r12		;
    4e28:	12 c3       	clrc			
    4e2a:	0c 10       	rrc	r12		;
    4e2c:	12 c3       	clrc			
    4e2e:	0c 10       	rrc	r12		;
    4e30:	12 c3       	clrc			
    4e32:	0c 10       	rrc	r12		;
    4e34:	12 c3       	clrc			
    4e36:	0c 10       	rrc	r12		;
    4e38:	12 c3       	clrc			
    4e3a:	0c 10       	rrc	r12		;
    4e3c:	12 c3       	clrc			
    4e3e:	0c 10       	rrc	r12		;
    4e40:	12 c3       	clrc			
    4e42:	0c 10       	rrc	r12		;
    4e44:	12 c3       	clrc			
    4e46:	0c 10       	rrc	r12		;
    4e48:	07 57       	rla	r7		;
    4e4a:	07 57       	rla	r7		;
    4e4c:	07 57       	rla	r7		;
    4e4e:	07 57       	rla	r7		;
    4e50:	07 57       	rla	r7		;
    4e52:	07 57       	rla	r7		;
    4e54:	07 57       	rla	r7		;
    4e56:	0c d7       	bis	r7,	r12	;
    4e58:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    4e5c:	16 41 02 00 	mov	2(r1),	r6	;
    4e60:	16 51 26 00 	add	38(r1),	r6	;0x00026
    4e64:	1b 41 18 00 	mov	24(r1),	r11	;0x00018
    4e68:	1b 61 38 00 	addc	56(r1),	r11	;0x00038
    4e6c:	1a 41 28 00 	mov	40(r1),	r10	;0x00028
    4e70:	0a eb       	xor	r11,	r10	;
    4e72:	18 41 2e 00 	mov	46(r1),	r8	;0x0002e
    4e76:	08 e6       	xor	r6,	r8	;
    4e78:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    4e7c:	0e 5a       	add	r10,	r14	;
    4e7e:	15 41 22 00 	mov	34(r1),	r5	;0x00022
    4e82:	05 68       	addc	r8,	r5	;
    4e84:	17 41 02 00 	mov	2(r1),	r7	;
    4e88:	07 ee       	xor	r14,	r7	;
    4e8a:	1d 41 18 00 	mov	24(r1),	r13	;0x00018
    4e8e:	0d e5       	xor	r5,	r13	;
    4e90:	0c 47       	mov	r7,	r12	;
    4e92:	12 c3       	clrc			
    4e94:	0c 10       	rrc	r12		;
    4e96:	12 c3       	clrc			
    4e98:	0c 10       	rrc	r12		;
    4e9a:	12 c3       	clrc			
    4e9c:	0c 10       	rrc	r12		;
    4e9e:	12 c3       	clrc			
    4ea0:	0c 10       	rrc	r12		;
    4ea2:	81 4c 02 00 	mov	r12,	2(r1)	;
    4ea6:	0c 4d       	mov	r13,	r12	;
    4ea8:	0c 5c       	rla	r12		;
    4eaa:	0c 5c       	rla	r12		;
    4eac:	0c 5c       	rla	r12		;
    4eae:	0c 5c       	rla	r12		;
    4eb0:	0c 5c       	rla	r12		;
    4eb2:	0c 5c       	rla	r12		;
    4eb4:	0c 5c       	rla	r12		;
    4eb6:	0c 5c       	rla	r12		;
    4eb8:	0c 5c       	rla	r12		;
    4eba:	0c 5c       	rla	r12		;
    4ebc:	0c 5c       	rla	r12		;
    4ebe:	0c 5c       	rla	r12		;
    4ec0:	1c d1 02 00 	bis	2(r1),	r12	;
    4ec4:	12 c3       	clrc			
    4ec6:	0d 10       	rrc	r13		;
    4ec8:	12 c3       	clrc			
    4eca:	0d 10       	rrc	r13		;
    4ecc:	12 c3       	clrc			
    4ece:	0d 10       	rrc	r13		;
    4ed0:	12 c3       	clrc			
    4ed2:	0d 10       	rrc	r13		;
    4ed4:	07 57       	rla	r7		;
    4ed6:	07 57       	rla	r7		;
    4ed8:	07 57       	rla	r7		;
    4eda:	07 57       	rla	r7		;
    4edc:	07 57       	rla	r7		;
    4ede:	07 57       	rla	r7		;
    4ee0:	07 57       	rla	r7		;
    4ee2:	07 57       	rla	r7		;
    4ee4:	07 57       	rla	r7		;
    4ee6:	07 57       	rla	r7		;
    4ee8:	07 57       	rla	r7		;
    4eea:	07 57       	rla	r7		;
    4eec:	0d d7       	bis	r7,	r13	;
    4eee:	06 5d       	add	r13,	r6	;
    4ef0:	81 46 02 00 	mov	r6,	2(r1)	;
    4ef4:	0b 6c       	addc	r12,	r11	;
    4ef6:	81 4b 18 00 	mov	r11,	24(r1)	; 0x0018
    4efa:	0a e6       	xor	r6,	r10	;
    4efc:	08 eb       	xor	r11,	r8	;
    4efe:	06 4a       	mov	r10,	r6	;
    4f00:	12 c3       	clrc			
    4f02:	06 10       	rrc	r6		;
    4f04:	12 c3       	clrc			
    4f06:	06 10       	rrc	r6		;
    4f08:	12 c3       	clrc			
    4f0a:	06 10       	rrc	r6		;
    4f0c:	12 c3       	clrc			
    4f0e:	06 10       	rrc	r6		;
    4f10:	12 c3       	clrc			
    4f12:	06 10       	rrc	r6		;
    4f14:	12 c3       	clrc			
    4f16:	06 10       	rrc	r6		;
    4f18:	12 c3       	clrc			
    4f1a:	06 10       	rrc	r6		;
    4f1c:	12 c3       	clrc			
    4f1e:	06 10       	rrc	r6		;
    4f20:	07 48       	mov	r8,	r7	;
    4f22:	07 57       	rla	r7		;
    4f24:	07 57       	rla	r7		;
    4f26:	07 57       	rla	r7		;
    4f28:	07 57       	rla	r7		;
    4f2a:	07 57       	rla	r7		;
    4f2c:	07 57       	rla	r7		;
    4f2e:	07 57       	rla	r7		;
    4f30:	07 57       	rla	r7		;
    4f32:	06 d7       	bis	r7,	r6	;
    4f34:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    4f38:	12 c3       	clrc			
    4f3a:	08 10       	rrc	r8		;
    4f3c:	12 c3       	clrc			
    4f3e:	08 10       	rrc	r8		;
    4f40:	12 c3       	clrc			
    4f42:	08 10       	rrc	r8		;
    4f44:	12 c3       	clrc			
    4f46:	08 10       	rrc	r8		;
    4f48:	12 c3       	clrc			
    4f4a:	08 10       	rrc	r8		;
    4f4c:	12 c3       	clrc			
    4f4e:	08 10       	rrc	r8		;
    4f50:	12 c3       	clrc			
    4f52:	08 10       	rrc	r8		;
    4f54:	12 c3       	clrc			
    4f56:	08 10       	rrc	r8		;
    4f58:	0a 5a       	rla	r10		;
    4f5a:	0a 5a       	rla	r10		;
    4f5c:	0a 5a       	rla	r10		;
    4f5e:	0a 5a       	rla	r10		;
    4f60:	0a 5a       	rla	r10		;
    4f62:	0a 5a       	rla	r10		;
    4f64:	0a 5a       	rla	r10		;
    4f66:	0a 5a       	rla	r10		;
    4f68:	08 da       	bis	r10,	r8	;
    4f6a:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    4f6e:	0e 58       	add	r8,	r14	;
    4f70:	05 66       	addc	r6,	r5	;
    4f72:	0d ee       	xor	r14,	r13	;
    4f74:	0c e5       	xor	r5,	r12	;
    4f76:	08 4d       	mov	r13,	r8	;
    4f78:	12 c3       	clrc			
    4f7a:	08 10       	rrc	r8		;
    4f7c:	12 c3       	clrc			
    4f7e:	08 10       	rrc	r8		;
    4f80:	12 c3       	clrc			
    4f82:	08 10       	rrc	r8		;
    4f84:	12 c3       	clrc			
    4f86:	08 10       	rrc	r8		;
    4f88:	12 c3       	clrc			
    4f8a:	08 10       	rrc	r8		;
    4f8c:	12 c3       	clrc			
    4f8e:	08 10       	rrc	r8		;
    4f90:	12 c3       	clrc			
    4f92:	08 10       	rrc	r8		;
    4f94:	12 c3       	clrc			
    4f96:	08 10       	rrc	r8		;
    4f98:	12 c3       	clrc			
    4f9a:	08 10       	rrc	r8		;
    4f9c:	0a 4c       	mov	r12,	r10	;
    4f9e:	0a 5a       	rla	r10		;
    4fa0:	0a 5a       	rla	r10		;
    4fa2:	0a 5a       	rla	r10		;
    4fa4:	0a 5a       	rla	r10		;
    4fa6:	0a 5a       	rla	r10		;
    4fa8:	0a 5a       	rla	r10		;
    4faa:	0a 5a       	rla	r10		;
    4fac:	0a d8       	bis	r8,	r10	;
    4fae:	12 c3       	clrc			
    4fb0:	0c 10       	rrc	r12		;
    4fb2:	12 c3       	clrc			
    4fb4:	0c 10       	rrc	r12		;
    4fb6:	12 c3       	clrc			
    4fb8:	0c 10       	rrc	r12		;
    4fba:	12 c3       	clrc			
    4fbc:	0c 10       	rrc	r12		;
    4fbe:	12 c3       	clrc			
    4fc0:	0c 10       	rrc	r12		;
    4fc2:	12 c3       	clrc			
    4fc4:	0c 10       	rrc	r12		;
    4fc6:	12 c3       	clrc			
    4fc8:	0c 10       	rrc	r12		;
    4fca:	12 c3       	clrc			
    4fcc:	0c 10       	rrc	r12		;
    4fce:	12 c3       	clrc			
    4fd0:	0c 10       	rrc	r12		;
    4fd2:	0d 5d       	rla	r13		;
    4fd4:	0d 5d       	rla	r13		;
    4fd6:	0d 5d       	rla	r13		;
    4fd8:	0d 5d       	rla	r13		;
    4fda:	0d 5d       	rla	r13		;
    4fdc:	0d 5d       	rla	r13		;
    4fde:	0d 5d       	rla	r13		;
    4fe0:	0c dd       	bis	r13,	r12	;
    4fe2:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    4fe6:	06 5c       	add	r12,	r6	;
    4fe8:	2d 41       	mov	@r1,	r13	;
    4fea:	0d 6a       	addc	r10,	r13	;
    4fec:	81 4d 00 00 	mov	r13,	0(r1)	;
    4ff0:	18 41 32 00 	mov	50(r1),	r8	;0x00032
    4ff4:	08 ed       	xor	r13,	r8	;
    4ff6:	17 41 08 00 	mov	8(r1),	r7	;
    4ffa:	07 e6       	xor	r6,	r7	;
    4ffc:	0f 58       	add	r8,	r15	;
    4ffe:	04 67       	addc	r7,	r4	;
    5000:	0c ef       	xor	r15,	r12	;
    5002:	0d 4a       	mov	r10,	r13	;
    5004:	0d e4       	xor	r4,	r13	;
    5006:	0b 4c       	mov	r12,	r11	;
    5008:	12 c3       	clrc			
    500a:	0b 10       	rrc	r11		;
    500c:	12 c3       	clrc			
    500e:	0b 10       	rrc	r11		;
    5010:	12 c3       	clrc			
    5012:	0b 10       	rrc	r11		;
    5014:	12 c3       	clrc			
    5016:	0b 10       	rrc	r11		;
    5018:	0a 4d       	mov	r13,	r10	;
    501a:	0a 5a       	rla	r10		;
    501c:	0a 5a       	rla	r10		;
    501e:	0a 5a       	rla	r10		;
    5020:	0a 5a       	rla	r10		;
    5022:	0a 5a       	rla	r10		;
    5024:	0a 5a       	rla	r10		;
    5026:	0a 5a       	rla	r10		;
    5028:	0a 5a       	rla	r10		;
    502a:	0a 5a       	rla	r10		;
    502c:	0a 5a       	rla	r10		;
    502e:	0a 5a       	rla	r10		;
    5030:	0a 5a       	rla	r10		;
    5032:	0b da       	bis	r10,	r11	;
    5034:	0a 4d       	mov	r13,	r10	;
    5036:	12 c3       	clrc			
    5038:	0a 10       	rrc	r10		;
    503a:	12 c3       	clrc			
    503c:	0a 10       	rrc	r10		;
    503e:	12 c3       	clrc			
    5040:	0a 10       	rrc	r10		;
    5042:	12 c3       	clrc			
    5044:	0a 10       	rrc	r10		;
    5046:	0c 5c       	rla	r12		;
    5048:	0c 5c       	rla	r12		;
    504a:	0c 5c       	rla	r12		;
    504c:	0c 5c       	rla	r12		;
    504e:	0c 5c       	rla	r12		;
    5050:	0c 5c       	rla	r12		;
    5052:	0c 5c       	rla	r12		;
    5054:	0c 5c       	rla	r12		;
    5056:	0c 5c       	rla	r12		;
    5058:	0c 5c       	rla	r12		;
    505a:	0c 5c       	rla	r12		;
    505c:	0c 5c       	rla	r12		;
    505e:	0c da       	bis	r10,	r12	;
    5060:	06 5c       	add	r12,	r6	;
    5062:	81 46 08 00 	mov	r6,	8(r1)	;
    5066:	2a 41       	mov	@r1,	r10	;
    5068:	0a 6b       	addc	r11,	r10	;
    506a:	81 4a 00 00 	mov	r10,	0(r1)	;
    506e:	08 e6       	xor	r6,	r8	;
    5070:	07 ea       	xor	r10,	r7	;
    5072:	0a 48       	mov	r8,	r10	;
    5074:	12 c3       	clrc			
    5076:	0a 10       	rrc	r10		;
    5078:	12 c3       	clrc			
    507a:	0a 10       	rrc	r10		;
    507c:	12 c3       	clrc			
    507e:	0a 10       	rrc	r10		;
    5080:	12 c3       	clrc			
    5082:	0a 10       	rrc	r10		;
    5084:	12 c3       	clrc			
    5086:	0a 10       	rrc	r10		;
    5088:	12 c3       	clrc			
    508a:	0a 10       	rrc	r10		;
    508c:	12 c3       	clrc			
    508e:	0a 10       	rrc	r10		;
    5090:	12 c3       	clrc			
    5092:	0a 10       	rrc	r10		;
    5094:	0d 47       	mov	r7,	r13	;
    5096:	0d 5d       	rla	r13		;
    5098:	0d 5d       	rla	r13		;
    509a:	0d 5d       	rla	r13		;
    509c:	0d 5d       	rla	r13		;
    509e:	0d 5d       	rla	r13		;
    50a0:	0d 5d       	rla	r13		;
    50a2:	0d 5d       	rla	r13		;
    50a4:	0d 5d       	rla	r13		;
    50a6:	0a dd       	bis	r13,	r10	;
    50a8:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    50ac:	12 c3       	clrc			
    50ae:	07 10       	rrc	r7		;
    50b0:	12 c3       	clrc			
    50b2:	07 10       	rrc	r7		;
    50b4:	12 c3       	clrc			
    50b6:	07 10       	rrc	r7		;
    50b8:	12 c3       	clrc			
    50ba:	07 10       	rrc	r7		;
    50bc:	12 c3       	clrc			
    50be:	07 10       	rrc	r7		;
    50c0:	12 c3       	clrc			
    50c2:	07 10       	rrc	r7		;
    50c4:	12 c3       	clrc			
    50c6:	07 10       	rrc	r7		;
    50c8:	12 c3       	clrc			
    50ca:	07 10       	rrc	r7		;
    50cc:	08 58       	rla	r8		;
    50ce:	08 58       	rla	r8		;
    50d0:	08 58       	rla	r8		;
    50d2:	08 58       	rla	r8		;
    50d4:	08 58       	rla	r8		;
    50d6:	08 58       	rla	r8		;
    50d8:	08 58       	rla	r8		;
    50da:	08 58       	rla	r8		;
    50dc:	07 d8       	bis	r8,	r7	;
    50de:	81 47 0e 00 	mov	r7,	14(r1)	; 0x000e
    50e2:	0f 57       	add	r7,	r15	;
    50e4:	81 4f 2e 00 	mov	r15,	46(r1)	; 0x002e
    50e8:	0a 64       	addc	r4,	r10	;
    50ea:	81 4a 28 00 	mov	r10,	40(r1)	; 0x0028
    50ee:	0c ef       	xor	r15,	r12	;
    50f0:	0b ea       	xor	r10,	r11	;
    50f2:	0f 4c       	mov	r12,	r15	;
    50f4:	12 c3       	clrc			
    50f6:	0f 10       	rrc	r15		;
    50f8:	12 c3       	clrc			
    50fa:	0f 10       	rrc	r15		;
    50fc:	12 c3       	clrc			
    50fe:	0f 10       	rrc	r15		;
    5100:	12 c3       	clrc			
    5102:	0f 10       	rrc	r15		;
    5104:	12 c3       	clrc			
    5106:	0f 10       	rrc	r15		;
    5108:	12 c3       	clrc			
    510a:	0f 10       	rrc	r15		;
    510c:	12 c3       	clrc			
    510e:	0f 10       	rrc	r15		;
    5110:	12 c3       	clrc			
    5112:	0f 10       	rrc	r15		;
    5114:	12 c3       	clrc			
    5116:	0f 10       	rrc	r15		;
    5118:	0d 4b       	mov	r11,	r13	;
    511a:	0d 5d       	rla	r13		;
    511c:	0d 5d       	rla	r13		;
    511e:	0d 5d       	rla	r13		;
    5120:	0d 5d       	rla	r13		;
    5122:	0d 5d       	rla	r13		;
    5124:	0d 5d       	rla	r13		;
    5126:	0d 5d       	rla	r13		;
    5128:	0f dd       	bis	r13,	r15	;
    512a:	81 4f 32 00 	mov	r15,	50(r1)	; 0x0032
    512e:	12 c3       	clrc			
    5130:	0b 10       	rrc	r11		;
    5132:	12 c3       	clrc			
    5134:	0b 10       	rrc	r11		;
    5136:	12 c3       	clrc			
    5138:	0b 10       	rrc	r11		;
    513a:	12 c3       	clrc			
    513c:	0b 10       	rrc	r11		;
    513e:	12 c3       	clrc			
    5140:	0b 10       	rrc	r11		;
    5142:	12 c3       	clrc			
    5144:	0b 10       	rrc	r11		;
    5146:	12 c3       	clrc			
    5148:	0b 10       	rrc	r11		;
    514a:	12 c3       	clrc			
    514c:	0b 10       	rrc	r11		;
    514e:	12 c3       	clrc			
    5150:	0b 10       	rrc	r11		;
    5152:	0c 5c       	rla	r12		;
    5154:	0c 5c       	rla	r12		;
    5156:	0c 5c       	rla	r12		;
    5158:	0c 5c       	rla	r12		;
    515a:	0c 5c       	rla	r12		;
    515c:	0c 5c       	rla	r12		;
    515e:	0c 5c       	rla	r12		;
    5160:	0b dc       	bis	r12,	r11	;
    5162:	81 4b 26 00 	mov	r11,	38(r1)	; 0x0026
    5166:	18 41 2c 00 	mov	44(r1),	r8	;0x0002c
    516a:	18 51 04 00 	add	4(r1),	r8	;
    516e:	17 41 36 00 	mov	54(r1),	r7	;0x00036
    5172:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    5176:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    517a:	0c e7       	xor	r7,	r12	;
    517c:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    5180:	06 e8       	xor	r8,	r6	;
    5182:	0e 5c       	add	r12,	r14	;
    5184:	05 66       	addc	r6,	r5	;
    5186:	1a 41 2c 00 	mov	44(r1),	r10	;0x0002c
    518a:	0a ee       	xor	r14,	r10	;
    518c:	14 41 36 00 	mov	54(r1),	r4	;0x00036
    5190:	04 e5       	xor	r5,	r4	;
    5192:	0f 4a       	mov	r10,	r15	;
    5194:	12 c3       	clrc			
    5196:	0f 10       	rrc	r15		;
    5198:	12 c3       	clrc			
    519a:	0f 10       	rrc	r15		;
    519c:	12 c3       	clrc			
    519e:	0f 10       	rrc	r15		;
    51a0:	12 c3       	clrc			
    51a2:	0f 10       	rrc	r15		;
    51a4:	0d 44       	mov	r4,	r13	;
    51a6:	0d 5d       	rla	r13		;
    51a8:	0d 5d       	rla	r13		;
    51aa:	0d 5d       	rla	r13		;
    51ac:	0d 5d       	rla	r13		;
    51ae:	0d 5d       	rla	r13		;
    51b0:	0d 5d       	rla	r13		;
    51b2:	0d 5d       	rla	r13		;
    51b4:	0d 5d       	rla	r13		;
    51b6:	0d 5d       	rla	r13		;
    51b8:	0d 5d       	rla	r13		;
    51ba:	0d 5d       	rla	r13		;
    51bc:	0d 5d       	rla	r13		;
    51be:	0f dd       	bis	r13,	r15	;
    51c0:	12 c3       	clrc			
    51c2:	04 10       	rrc	r4		;
    51c4:	12 c3       	clrc			
    51c6:	04 10       	rrc	r4		;
    51c8:	12 c3       	clrc			
    51ca:	04 10       	rrc	r4		;
    51cc:	12 c3       	clrc			
    51ce:	04 10       	rrc	r4		;
    51d0:	0a 5a       	rla	r10		;
    51d2:	0a 5a       	rla	r10		;
    51d4:	0a 5a       	rla	r10		;
    51d6:	0a 5a       	rla	r10		;
    51d8:	0a 5a       	rla	r10		;
    51da:	0a 5a       	rla	r10		;
    51dc:	0a 5a       	rla	r10		;
    51de:	0a 5a       	rla	r10		;
    51e0:	0a 5a       	rla	r10		;
    51e2:	0a 5a       	rla	r10		;
    51e4:	0a 5a       	rla	r10		;
    51e6:	0a 5a       	rla	r10		;
    51e8:	04 da       	bis	r10,	r4	;
    51ea:	08 54       	add	r4,	r8	;
    51ec:	81 48 04 00 	mov	r8,	4(r1)	;
    51f0:	07 6f       	addc	r15,	r7	;
    51f2:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    51f6:	0c e8       	xor	r8,	r12	;
    51f8:	06 e7       	xor	r7,	r6	;
    51fa:	0a 4c       	mov	r12,	r10	;
    51fc:	12 c3       	clrc			
    51fe:	0a 10       	rrc	r10		;
    5200:	12 c3       	clrc			
    5202:	0a 10       	rrc	r10		;
    5204:	12 c3       	clrc			
    5206:	0a 10       	rrc	r10		;
    5208:	12 c3       	clrc			
    520a:	0a 10       	rrc	r10		;
    520c:	12 c3       	clrc			
    520e:	0a 10       	rrc	r10		;
    5210:	12 c3       	clrc			
    5212:	0a 10       	rrc	r10		;
    5214:	12 c3       	clrc			
    5216:	0a 10       	rrc	r10		;
    5218:	12 c3       	clrc			
    521a:	0a 10       	rrc	r10		;
    521c:	0d 46       	mov	r6,	r13	;
    521e:	0d 5d       	rla	r13		;
    5220:	0d 5d       	rla	r13		;
    5222:	0d 5d       	rla	r13		;
    5224:	0d 5d       	rla	r13		;
    5226:	0d 5d       	rla	r13		;
    5228:	0d 5d       	rla	r13		;
    522a:	0d 5d       	rla	r13		;
    522c:	0d 5d       	rla	r13		;
    522e:	0a dd       	bis	r13,	r10	;
    5230:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    5234:	12 c3       	clrc			
    5236:	06 10       	rrc	r6		;
    5238:	12 c3       	clrc			
    523a:	06 10       	rrc	r6		;
    523c:	12 c3       	clrc			
    523e:	06 10       	rrc	r6		;
    5240:	12 c3       	clrc			
    5242:	06 10       	rrc	r6		;
    5244:	12 c3       	clrc			
    5246:	06 10       	rrc	r6		;
    5248:	12 c3       	clrc			
    524a:	06 10       	rrc	r6		;
    524c:	12 c3       	clrc			
    524e:	06 10       	rrc	r6		;
    5250:	12 c3       	clrc			
    5252:	06 10       	rrc	r6		;
    5254:	0c 5c       	rla	r12		;
    5256:	0c 5c       	rla	r12		;
    5258:	0c 5c       	rla	r12		;
    525a:	0c 5c       	rla	r12		;
    525c:	0c 5c       	rla	r12		;
    525e:	0c 5c       	rla	r12		;
    5260:	0c 5c       	rla	r12		;
    5262:	0c 5c       	rla	r12		;
    5264:	06 dc       	bis	r12,	r6	;
    5266:	81 46 0a 00 	mov	r6,	10(r1)	; 0x000a
    526a:	0e 56       	add	r6,	r14	;
    526c:	81 4e 20 00 	mov	r14,	32(r1)	; 0x0020
    5270:	05 6a       	addc	r10,	r5	;
    5272:	81 45 3a 00 	mov	r5,	58(r1)	; 0x003a
    5276:	04 ee       	xor	r14,	r4	;
    5278:	0f e5       	xor	r5,	r15	;
    527a:	0c 44       	mov	r4,	r12	;
    527c:	12 c3       	clrc			
    527e:	0c 10       	rrc	r12		;
    5280:	12 c3       	clrc			
    5282:	0c 10       	rrc	r12		;
    5284:	12 c3       	clrc			
    5286:	0c 10       	rrc	r12		;
    5288:	12 c3       	clrc			
    528a:	0c 10       	rrc	r12		;
    528c:	12 c3       	clrc			
    528e:	0c 10       	rrc	r12		;
    5290:	12 c3       	clrc			
    5292:	0c 10       	rrc	r12		;
    5294:	12 c3       	clrc			
    5296:	0c 10       	rrc	r12		;
    5298:	12 c3       	clrc			
    529a:	0c 10       	rrc	r12		;
    529c:	12 c3       	clrc			
    529e:	0c 10       	rrc	r12		;
    52a0:	07 4f       	mov	r15,	r7	;
    52a2:	07 57       	rla	r7		;
    52a4:	07 57       	rla	r7		;
    52a6:	07 57       	rla	r7		;
    52a8:	07 57       	rla	r7		;
    52aa:	07 57       	rla	r7		;
    52ac:	07 57       	rla	r7		;
    52ae:	07 57       	rla	r7		;
    52b0:	0c d7       	bis	r7,	r12	;
    52b2:	81 4c 36 00 	mov	r12,	54(r1)	; 0x0036
    52b6:	12 c3       	clrc			
    52b8:	0f 10       	rrc	r15		;
    52ba:	12 c3       	clrc			
    52bc:	0f 10       	rrc	r15		;
    52be:	12 c3       	clrc			
    52c0:	0f 10       	rrc	r15		;
    52c2:	12 c3       	clrc			
    52c4:	0f 10       	rrc	r15		;
    52c6:	12 c3       	clrc			
    52c8:	0f 10       	rrc	r15		;
    52ca:	12 c3       	clrc			
    52cc:	0f 10       	rrc	r15		;
    52ce:	12 c3       	clrc			
    52d0:	0f 10       	rrc	r15		;
    52d2:	12 c3       	clrc			
    52d4:	0f 10       	rrc	r15		;
    52d6:	12 c3       	clrc			
    52d8:	0f 10       	rrc	r15		;
    52da:	04 54       	rla	r4		;
    52dc:	04 54       	rla	r4		;
    52de:	04 54       	rla	r4		;
    52e0:	04 54       	rla	r4		;
    52e2:	04 54       	rla	r4		;
    52e4:	04 54       	rla	r4		;
    52e6:	04 54       	rla	r4		;
    52e8:	0f d4       	bis	r4,	r15	;
    52ea:	81 4f 2c 00 	mov	r15,	44(r1)	; 0x002c
    52ee:	18 41 2a 00 	mov	42(r1),	r8	;0x0002a
    52f2:	18 51 06 00 	add	6(r1),	r8	;
    52f6:	16 41 3e 00 	mov	62(r1),	r6	;0x0003e
    52fa:	16 61 12 00 	addc	18(r1),	r6	;0x00012
    52fe:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    5302:	07 e6       	xor	r6,	r7	;
    5304:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    5308:	0a e8       	xor	r8,	r10	;
    530a:	1f 41 16 00 	mov	22(r1),	r15	;0x00016
    530e:	0f 57       	add	r7,	r15	;
    5310:	14 41 30 00 	mov	48(r1),	r4	;0x00030
    5314:	04 6a       	addc	r10,	r4	;
    5316:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    531a:	0e ef       	xor	r15,	r14	;
    531c:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    5320:	0c e4       	xor	r4,	r12	;
    5322:	05 4e       	mov	r14,	r5	;
    5324:	12 c3       	clrc			
    5326:	05 10       	rrc	r5		;
    5328:	12 c3       	clrc			
    532a:	05 10       	rrc	r5		;
    532c:	12 c3       	clrc			
    532e:	05 10       	rrc	r5		;
    5330:	12 c3       	clrc			
    5332:	05 10       	rrc	r5		;
    5334:	0d 4c       	mov	r12,	r13	;
    5336:	0d 5d       	rla	r13		;
    5338:	0d 5d       	rla	r13		;
    533a:	0d 5d       	rla	r13		;
    533c:	0d 5d       	rla	r13		;
    533e:	0d 5d       	rla	r13		;
    5340:	0d 5d       	rla	r13		;
    5342:	0d 5d       	rla	r13		;
    5344:	0d 5d       	rla	r13		;
    5346:	0d 5d       	rla	r13		;
    5348:	0d 5d       	rla	r13		;
    534a:	0d 5d       	rla	r13		;
    534c:	0d 5d       	rla	r13		;
    534e:	0d d5       	bis	r5,	r13	;
    5350:	12 c3       	clrc			
    5352:	0c 10       	rrc	r12		;
    5354:	12 c3       	clrc			
    5356:	0c 10       	rrc	r12		;
    5358:	12 c3       	clrc			
    535a:	0c 10       	rrc	r12		;
    535c:	12 c3       	clrc			
    535e:	0c 10       	rrc	r12		;
    5360:	0e 5e       	rla	r14		;
    5362:	0e 5e       	rla	r14		;
    5364:	0e 5e       	rla	r14		;
    5366:	0e 5e       	rla	r14		;
    5368:	0e 5e       	rla	r14		;
    536a:	0e 5e       	rla	r14		;
    536c:	0e 5e       	rla	r14		;
    536e:	0e 5e       	rla	r14		;
    5370:	0e 5e       	rla	r14		;
    5372:	0e 5e       	rla	r14		;
    5374:	0e 5e       	rla	r14		;
    5376:	0e 5e       	rla	r14		;
    5378:	0c de       	bis	r14,	r12	;
    537a:	08 5c       	add	r12,	r8	;
    537c:	81 48 06 00 	mov	r8,	6(r1)	;
    5380:	06 6d       	addc	r13,	r6	;
    5382:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    5386:	07 e8       	xor	r8,	r7	;
    5388:	0a e6       	xor	r6,	r10	;
    538a:	08 47       	mov	r7,	r8	;
    538c:	12 c3       	clrc			
    538e:	08 10       	rrc	r8		;
    5390:	12 c3       	clrc			
    5392:	08 10       	rrc	r8		;
    5394:	12 c3       	clrc			
    5396:	08 10       	rrc	r8		;
    5398:	12 c3       	clrc			
    539a:	08 10       	rrc	r8		;
    539c:	12 c3       	clrc			
    539e:	08 10       	rrc	r8		;
    53a0:	12 c3       	clrc			
    53a2:	08 10       	rrc	r8		;
    53a4:	12 c3       	clrc			
    53a6:	08 10       	rrc	r8		;
    53a8:	12 c3       	clrc			
    53aa:	08 10       	rrc	r8		;
    53ac:	0e 4a       	mov	r10,	r14	;
    53ae:	0e 5e       	rla	r14		;
    53b0:	0e 5e       	rla	r14		;
    53b2:	0e 5e       	rla	r14		;
    53b4:	0e 5e       	rla	r14		;
    53b6:	0e 5e       	rla	r14		;
    53b8:	0e 5e       	rla	r14		;
    53ba:	0e 5e       	rla	r14		;
    53bc:	0e 5e       	rla	r14		;
    53be:	08 de       	bis	r14,	r8	;
    53c0:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    53c4:	12 c3       	clrc			
    53c6:	0a 10       	rrc	r10		;
    53c8:	12 c3       	clrc			
    53ca:	0a 10       	rrc	r10		;
    53cc:	12 c3       	clrc			
    53ce:	0a 10       	rrc	r10		;
    53d0:	12 c3       	clrc			
    53d2:	0a 10       	rrc	r10		;
    53d4:	12 c3       	clrc			
    53d6:	0a 10       	rrc	r10		;
    53d8:	12 c3       	clrc			
    53da:	0a 10       	rrc	r10		;
    53dc:	12 c3       	clrc			
    53de:	0a 10       	rrc	r10		;
    53e0:	12 c3       	clrc			
    53e2:	0a 10       	rrc	r10		;
    53e4:	07 57       	rla	r7		;
    53e6:	07 57       	rla	r7		;
    53e8:	07 57       	rla	r7		;
    53ea:	07 57       	rla	r7		;
    53ec:	07 57       	rla	r7		;
    53ee:	07 57       	rla	r7		;
    53f0:	07 57       	rla	r7		;
    53f2:	07 57       	rla	r7		;
    53f4:	0a d7       	bis	r7,	r10	;
    53f6:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    53fa:	0f 5a       	add	r10,	r15	;
    53fc:	08 64       	addc	r4,	r8	;
    53fe:	81 48 2a 00 	mov	r8,	42(r1)	; 0x002a
    5402:	0c ef       	xor	r15,	r12	;
    5404:	0d e8       	xor	r8,	r13	;
    5406:	0a 4c       	mov	r12,	r10	;
    5408:	12 c3       	clrc			
    540a:	0a 10       	rrc	r10		;
    540c:	12 c3       	clrc			
    540e:	0a 10       	rrc	r10		;
    5410:	12 c3       	clrc			
    5412:	0a 10       	rrc	r10		;
    5414:	12 c3       	clrc			
    5416:	0a 10       	rrc	r10		;
    5418:	12 c3       	clrc			
    541a:	0a 10       	rrc	r10		;
    541c:	12 c3       	clrc			
    541e:	0a 10       	rrc	r10		;
    5420:	12 c3       	clrc			
    5422:	0a 10       	rrc	r10		;
    5424:	12 c3       	clrc			
    5426:	0a 10       	rrc	r10		;
    5428:	12 c3       	clrc			
    542a:	0a 10       	rrc	r10		;
    542c:	0e 4d       	mov	r13,	r14	;
    542e:	0e 5e       	rla	r14		;
    5430:	0e 5e       	rla	r14		;
    5432:	0e 5e       	rla	r14		;
    5434:	0e 5e       	rla	r14		;
    5436:	0e 5e       	rla	r14		;
    5438:	0e 5e       	rla	r14		;
    543a:	0e 5e       	rla	r14		;
    543c:	0a de       	bis	r14,	r10	;
    543e:	81 4a 30 00 	mov	r10,	48(r1)	; 0x0030
    5442:	12 c3       	clrc			
    5444:	0d 10       	rrc	r13		;
    5446:	12 c3       	clrc			
    5448:	0d 10       	rrc	r13		;
    544a:	12 c3       	clrc			
    544c:	0d 10       	rrc	r13		;
    544e:	12 c3       	clrc			
    5450:	0d 10       	rrc	r13		;
    5452:	12 c3       	clrc			
    5454:	0d 10       	rrc	r13		;
    5456:	12 c3       	clrc			
    5458:	0d 10       	rrc	r13		;
    545a:	12 c3       	clrc			
    545c:	0d 10       	rrc	r13		;
    545e:	12 c3       	clrc			
    5460:	0d 10       	rrc	r13		;
    5462:	12 c3       	clrc			
    5464:	0d 10       	rrc	r13		;
    5466:	0c 5c       	rla	r12		;
    5468:	0c 5c       	rla	r12		;
    546a:	0c 5c       	rla	r12		;
    546c:	0c 5c       	rla	r12		;
    546e:	0c 5c       	rla	r12		;
    5470:	0c 5c       	rla	r12		;
    5472:	0c 5c       	rla	r12		;
    5474:	0d dc       	bis	r12,	r13	;
    5476:	81 4d 16 00 	mov	r13,	22(r1)	; 0x0016
    547a:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    547e:	16 51 02 00 	add	2(r1),	r6	;
    5482:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    5486:	1c 61 18 00 	addc	24(r1),	r12	;0x00018
    548a:	04 4c       	mov	r12,	r4	;
    548c:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    5490:	0a ec       	xor	r12,	r10	;
    5492:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    5496:	0c e6       	xor	r6,	r12	;
    5498:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    549c:	0e 5a       	add	r10,	r14	;
    549e:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    54a2:	05 6c       	addc	r12,	r5	;
    54a4:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    54a8:	07 ee       	xor	r14,	r7	;
    54aa:	1d 41 1c 00 	mov	28(r1),	r13	;0x0001c
    54ae:	0d e5       	xor	r5,	r13	;
    54b0:	0b 47       	mov	r7,	r11	;
    54b2:	12 c3       	clrc			
    54b4:	0b 10       	rrc	r11		;
    54b6:	12 c3       	clrc			
    54b8:	0b 10       	rrc	r11		;
    54ba:	12 c3       	clrc			
    54bc:	0b 10       	rrc	r11		;
    54be:	12 c3       	clrc			
    54c0:	0b 10       	rrc	r11		;
    54c2:	08 4d       	mov	r13,	r8	;
    54c4:	08 58       	rla	r8		;
    54c6:	08 58       	rla	r8		;
    54c8:	08 58       	rla	r8		;
    54ca:	08 58       	rla	r8		;
    54cc:	08 58       	rla	r8		;
    54ce:	08 58       	rla	r8		;
    54d0:	08 58       	rla	r8		;
    54d2:	08 58       	rla	r8		;
    54d4:	08 58       	rla	r8		;
    54d6:	08 58       	rla	r8		;
    54d8:	08 58       	rla	r8		;
    54da:	08 58       	rla	r8		;
    54dc:	08 db       	bis	r11,	r8	;
    54de:	12 c3       	clrc			
    54e0:	0d 10       	rrc	r13		;
    54e2:	12 c3       	clrc			
    54e4:	0d 10       	rrc	r13		;
    54e6:	12 c3       	clrc			
    54e8:	0d 10       	rrc	r13		;
    54ea:	12 c3       	clrc			
    54ec:	0d 10       	rrc	r13		;
    54ee:	07 57       	rla	r7		;
    54f0:	07 57       	rla	r7		;
    54f2:	07 57       	rla	r7		;
    54f4:	07 57       	rla	r7		;
    54f6:	07 57       	rla	r7		;
    54f8:	07 57       	rla	r7		;
    54fa:	07 57       	rla	r7		;
    54fc:	07 57       	rla	r7		;
    54fe:	07 57       	rla	r7		;
    5500:	07 57       	rla	r7		;
    5502:	07 57       	rla	r7		;
    5504:	07 57       	rla	r7		;
    5506:	0d d7       	bis	r7,	r13	;
    5508:	06 5d       	add	r13,	r6	;
    550a:	81 46 02 00 	mov	r6,	2(r1)	;
    550e:	04 68       	addc	r8,	r4	;
    5510:	81 44 18 00 	mov	r4,	24(r1)	; 0x0018
    5514:	07 46       	mov	r6,	r7	;
    5516:	07 ea       	xor	r10,	r7	;
    5518:	0c e4       	xor	r4,	r12	;
    551a:	04 47       	mov	r7,	r4	;
    551c:	12 c3       	clrc			
    551e:	04 10       	rrc	r4		;
    5520:	12 c3       	clrc			
    5522:	04 10       	rrc	r4		;
    5524:	12 c3       	clrc			
    5526:	04 10       	rrc	r4		;
    5528:	12 c3       	clrc			
    552a:	04 10       	rrc	r4		;
    552c:	12 c3       	clrc			
    552e:	04 10       	rrc	r4		;
    5530:	12 c3       	clrc			
    5532:	04 10       	rrc	r4		;
    5534:	12 c3       	clrc			
    5536:	04 10       	rrc	r4		;
    5538:	12 c3       	clrc			
    553a:	04 10       	rrc	r4		;
    553c:	0a 4c       	mov	r12,	r10	;
    553e:	0a 5a       	rla	r10		;
    5540:	0a 5a       	rla	r10		;
    5542:	0a 5a       	rla	r10		;
    5544:	0a 5a       	rla	r10		;
    5546:	0a 5a       	rla	r10		;
    5548:	0a 5a       	rla	r10		;
    554a:	0a 5a       	rla	r10		;
    554c:	0a 5a       	rla	r10		;
    554e:	04 da       	bis	r10,	r4	;
    5550:	12 c3       	clrc			
    5552:	0c 10       	rrc	r12		;
    5554:	12 c3       	clrc			
    5556:	0c 10       	rrc	r12		;
    5558:	12 c3       	clrc			
    555a:	0c 10       	rrc	r12		;
    555c:	12 c3       	clrc			
    555e:	0c 10       	rrc	r12		;
    5560:	12 c3       	clrc			
    5562:	0c 10       	rrc	r12		;
    5564:	12 c3       	clrc			
    5566:	0c 10       	rrc	r12		;
    5568:	12 c3       	clrc			
    556a:	0c 10       	rrc	r12		;
    556c:	12 c3       	clrc			
    556e:	0c 10       	rrc	r12		;
    5570:	0a 47       	mov	r7,	r10	;
    5572:	0a 5a       	rla	r10		;
    5574:	0a 5a       	rla	r10		;
    5576:	0a 5a       	rla	r10		;
    5578:	0a 5a       	rla	r10		;
    557a:	0a 5a       	rla	r10		;
    557c:	0a 5a       	rla	r10		;
    557e:	0a 5a       	rla	r10		;
    5580:	0a 5a       	rla	r10		;
    5582:	0c da       	bis	r10,	r12	;
    5584:	0e 5c       	add	r12,	r14	;
    5586:	05 64       	addc	r4,	r5	;
    5588:	0d ee       	xor	r14,	r13	;
    558a:	08 e5       	xor	r5,	r8	;
    558c:	07 4d       	mov	r13,	r7	;
    558e:	12 c3       	clrc			
    5590:	07 10       	rrc	r7		;
    5592:	12 c3       	clrc			
    5594:	07 10       	rrc	r7		;
    5596:	12 c3       	clrc			
    5598:	07 10       	rrc	r7		;
    559a:	12 c3       	clrc			
    559c:	07 10       	rrc	r7		;
    559e:	12 c3       	clrc			
    55a0:	07 10       	rrc	r7		;
    55a2:	12 c3       	clrc			
    55a4:	07 10       	rrc	r7		;
    55a6:	12 c3       	clrc			
    55a8:	07 10       	rrc	r7		;
    55aa:	12 c3       	clrc			
    55ac:	07 10       	rrc	r7		;
    55ae:	12 c3       	clrc			
    55b0:	07 10       	rrc	r7		;
    55b2:	0a 48       	mov	r8,	r10	;
    55b4:	0a 5a       	rla	r10		;
    55b6:	0a 5a       	rla	r10		;
    55b8:	0a 5a       	rla	r10		;
    55ba:	0a 5a       	rla	r10		;
    55bc:	0a 5a       	rla	r10		;
    55be:	0a 5a       	rla	r10		;
    55c0:	0a 5a       	rla	r10		;
    55c2:	07 da       	bis	r10,	r7	;
    55c4:	81 47 1c 00 	mov	r7,	28(r1)	; 0x001c
    55c8:	12 c3       	clrc			
    55ca:	08 10       	rrc	r8		;
    55cc:	12 c3       	clrc			
    55ce:	08 10       	rrc	r8		;
    55d0:	12 c3       	clrc			
    55d2:	08 10       	rrc	r8		;
    55d4:	12 c3       	clrc			
    55d6:	08 10       	rrc	r8		;
    55d8:	12 c3       	clrc			
    55da:	08 10       	rrc	r8		;
    55dc:	12 c3       	clrc			
    55de:	08 10       	rrc	r8		;
    55e0:	12 c3       	clrc			
    55e2:	08 10       	rrc	r8		;
    55e4:	12 c3       	clrc			
    55e6:	08 10       	rrc	r8		;
    55e8:	12 c3       	clrc			
    55ea:	08 10       	rrc	r8		;
    55ec:	0d 5d       	rla	r13		;
    55ee:	0d 5d       	rla	r13		;
    55f0:	0d 5d       	rla	r13		;
    55f2:	0d 5d       	rla	r13		;
    55f4:	0d 5d       	rla	r13		;
    55f6:	0d 5d       	rla	r13		;
    55f8:	0d 5d       	rla	r13		;
    55fa:	08 dd       	bis	r13,	r8	;
    55fc:	81 48 10 00 	mov	r8,	16(r1)	; 0x0010
    5600:	16 41 08 00 	mov	8(r1),	r6	;
    5604:	16 51 2c 00 	add	44(r1),	r6	;0x0002c
    5608:	2b 41       	mov	@r1,	r11	;
    560a:	1b 61 36 00 	addc	54(r1),	r11	;0x00036
    560e:	0a 44       	mov	r4,	r10	;
    5610:	0a eb       	xor	r11,	r10	;
    5612:	0c e6       	xor	r6,	r12	;
    5614:	0f 5a       	add	r10,	r15	;
    5616:	14 41 2a 00 	mov	42(r1),	r4	;0x0002a
    561a:	04 6c       	addc	r12,	r4	;
    561c:	1d 41 2c 00 	mov	44(r1),	r13	;0x0002c
    5620:	0d ef       	xor	r15,	r13	;
    5622:	17 41 36 00 	mov	54(r1),	r7	;0x00036
    5626:	07 e4       	xor	r4,	r7	;
    5628:	08 4d       	mov	r13,	r8	;
    562a:	12 c3       	clrc			
    562c:	08 10       	rrc	r8		;
    562e:	12 c3       	clrc			
    5630:	08 10       	rrc	r8		;
    5632:	12 c3       	clrc			
    5634:	08 10       	rrc	r8		;
    5636:	12 c3       	clrc			
    5638:	08 10       	rrc	r8		;
    563a:	81 48 00 00 	mov	r8,	0(r1)	;
    563e:	08 47       	mov	r7,	r8	;
    5640:	08 58       	rla	r8		;
    5642:	08 58       	rla	r8		;
    5644:	08 58       	rla	r8		;
    5646:	08 58       	rla	r8		;
    5648:	08 58       	rla	r8		;
    564a:	08 58       	rla	r8		;
    564c:	08 58       	rla	r8		;
    564e:	08 58       	rla	r8		;
    5650:	08 58       	rla	r8		;
    5652:	08 58       	rla	r8		;
    5654:	08 58       	rla	r8		;
    5656:	08 58       	rla	r8		;
    5658:	28 d1       	bis	@r1,	r8	;
    565a:	12 c3       	clrc			
    565c:	07 10       	rrc	r7		;
    565e:	12 c3       	clrc			
    5660:	07 10       	rrc	r7		;
    5662:	12 c3       	clrc			
    5664:	07 10       	rrc	r7		;
    5666:	12 c3       	clrc			
    5668:	07 10       	rrc	r7		;
    566a:	0d 5d       	rla	r13		;
    566c:	0d 5d       	rla	r13		;
    566e:	0d 5d       	rla	r13		;
    5670:	0d 5d       	rla	r13		;
    5672:	0d 5d       	rla	r13		;
    5674:	0d 5d       	rla	r13		;
    5676:	0d 5d       	rla	r13		;
    5678:	0d 5d       	rla	r13		;
    567a:	0d 5d       	rla	r13		;
    567c:	0d 5d       	rla	r13		;
    567e:	0d 5d       	rla	r13		;
    5680:	0d 5d       	rla	r13		;
    5682:	07 dd       	bis	r13,	r7	;
    5684:	06 57       	add	r7,	r6	;
    5686:	81 46 08 00 	mov	r6,	8(r1)	;
    568a:	0b 68       	addc	r8,	r11	;
    568c:	81 4b 00 00 	mov	r11,	0(r1)	;
    5690:	0a e6       	xor	r6,	r10	;
    5692:	0c eb       	xor	r11,	r12	;
    5694:	06 4a       	mov	r10,	r6	;
    5696:	12 c3       	clrc			
    5698:	06 10       	rrc	r6		;
    569a:	12 c3       	clrc			
    569c:	06 10       	rrc	r6		;
    569e:	12 c3       	clrc			
    56a0:	06 10       	rrc	r6		;
    56a2:	12 c3       	clrc			
    56a4:	06 10       	rrc	r6		;
    56a6:	12 c3       	clrc			
    56a8:	06 10       	rrc	r6		;
    56aa:	12 c3       	clrc			
    56ac:	06 10       	rrc	r6		;
    56ae:	12 c3       	clrc			
    56b0:	06 10       	rrc	r6		;
    56b2:	12 c3       	clrc			
    56b4:	06 10       	rrc	r6		;
    56b6:	0d 4c       	mov	r12,	r13	;
    56b8:	0d 5d       	rla	r13		;
    56ba:	0d 5d       	rla	r13		;
    56bc:	0d 5d       	rla	r13		;
    56be:	0d 5d       	rla	r13		;
    56c0:	0d 5d       	rla	r13		;
    56c2:	0d 5d       	rla	r13		;
    56c4:	0d 5d       	rla	r13		;
    56c6:	0d 5d       	rla	r13		;
    56c8:	06 dd       	bis	r13,	r6	;
    56ca:	81 46 34 00 	mov	r6,	52(r1)	; 0x0034
    56ce:	12 c3       	clrc			
    56d0:	0c 10       	rrc	r12		;
    56d2:	12 c3       	clrc			
    56d4:	0c 10       	rrc	r12		;
    56d6:	12 c3       	clrc			
    56d8:	0c 10       	rrc	r12		;
    56da:	12 c3       	clrc			
    56dc:	0c 10       	rrc	r12		;
    56de:	12 c3       	clrc			
    56e0:	0c 10       	rrc	r12		;
    56e2:	12 c3       	clrc			
    56e4:	0c 10       	rrc	r12		;
    56e6:	12 c3       	clrc			
    56e8:	0c 10       	rrc	r12		;
    56ea:	12 c3       	clrc			
    56ec:	0c 10       	rrc	r12		;
    56ee:	0a 5a       	rla	r10		;
    56f0:	0a 5a       	rla	r10		;
    56f2:	0a 5a       	rla	r10		;
    56f4:	0a 5a       	rla	r10		;
    56f6:	0a 5a       	rla	r10		;
    56f8:	0a 5a       	rla	r10		;
    56fa:	0a 5a       	rla	r10		;
    56fc:	0a 5a       	rla	r10		;
    56fe:	0c da       	bis	r10,	r12	;
    5700:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    5704:	0f 5c       	add	r12,	r15	;
    5706:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    570a:	0a 46       	mov	r6,	r10	;
    570c:	0a 64       	addc	r4,	r10	;
    570e:	81 4a 36 00 	mov	r10,	54(r1)	; 0x0036
    5712:	07 ef       	xor	r15,	r7	;
    5714:	08 ea       	xor	r10,	r8	;
    5716:	0c 47       	mov	r7,	r12	;
    5718:	12 c3       	clrc			
    571a:	0c 10       	rrc	r12		;
    571c:	12 c3       	clrc			
    571e:	0c 10       	rrc	r12		;
    5720:	12 c3       	clrc			
    5722:	0c 10       	rrc	r12		;
    5724:	12 c3       	clrc			
    5726:	0c 10       	rrc	r12		;
    5728:	12 c3       	clrc			
    572a:	0c 10       	rrc	r12		;
    572c:	12 c3       	clrc			
    572e:	0c 10       	rrc	r12		;
    5730:	12 c3       	clrc			
    5732:	0c 10       	rrc	r12		;
    5734:	12 c3       	clrc			
    5736:	0c 10       	rrc	r12		;
    5738:	12 c3       	clrc			
    573a:	0c 10       	rrc	r12		;
    573c:	06 48       	mov	r8,	r6	;
    573e:	06 56       	rla	r6		;
    5740:	06 56       	rla	r6		;
    5742:	06 56       	rla	r6		;
    5744:	06 56       	rla	r6		;
    5746:	06 56       	rla	r6		;
    5748:	06 56       	rla	r6		;
    574a:	06 56       	rla	r6		;
    574c:	0c d6       	bis	r6,	r12	;
    574e:	81 4c 3c 00 	mov	r12,	60(r1)	; 0x003c
    5752:	12 c3       	clrc			
    5754:	08 10       	rrc	r8		;
    5756:	12 c3       	clrc			
    5758:	08 10       	rrc	r8		;
    575a:	12 c3       	clrc			
    575c:	08 10       	rrc	r8		;
    575e:	12 c3       	clrc			
    5760:	08 10       	rrc	r8		;
    5762:	12 c3       	clrc			
    5764:	08 10       	rrc	r8		;
    5766:	12 c3       	clrc			
    5768:	08 10       	rrc	r8		;
    576a:	12 c3       	clrc			
    576c:	08 10       	rrc	r8		;
    576e:	12 c3       	clrc			
    5770:	08 10       	rrc	r8		;
    5772:	12 c3       	clrc			
    5774:	08 10       	rrc	r8		;
    5776:	07 57       	rla	r7		;
    5778:	07 57       	rla	r7		;
    577a:	07 57       	rla	r7		;
    577c:	07 57       	rla	r7		;
    577e:	07 57       	rla	r7		;
    5780:	07 57       	rla	r7		;
    5782:	07 57       	rla	r7		;
    5784:	08 d7       	bis	r7,	r8	;
    5786:	81 48 2c 00 	mov	r8,	44(r1)	; 0x002c
    578a:	1f 41 04 00 	mov	4(r1),	r15	;
    578e:	1f 51 16 00 	add	22(r1),	r15	;0x00016
    5792:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    5796:	17 61 30 00 	addc	48(r1),	r7	;0x00030
    579a:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    579e:	0d e7       	xor	r7,	r13	;
    57a0:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    57a4:	08 ef       	xor	r15,	r8	;
    57a6:	0e 5d       	add	r13,	r14	;
    57a8:	05 68       	addc	r8,	r5	;
    57aa:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    57ae:	0c ee       	xor	r14,	r12	;
    57b0:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    57b4:	0a e5       	xor	r5,	r10	;
    57b6:	04 4c       	mov	r12,	r4	;
    57b8:	12 c3       	clrc			
    57ba:	04 10       	rrc	r4		;
    57bc:	12 c3       	clrc			
    57be:	04 10       	rrc	r4		;
    57c0:	12 c3       	clrc			
    57c2:	04 10       	rrc	r4		;
    57c4:	12 c3       	clrc			
    57c6:	04 10       	rrc	r4		;
    57c8:	06 4a       	mov	r10,	r6	;
    57ca:	06 56       	rla	r6		;
    57cc:	06 56       	rla	r6		;
    57ce:	06 56       	rla	r6		;
    57d0:	06 56       	rla	r6		;
    57d2:	06 56       	rla	r6		;
    57d4:	06 56       	rla	r6		;
    57d6:	06 56       	rla	r6		;
    57d8:	06 56       	rla	r6		;
    57da:	06 56       	rla	r6		;
    57dc:	06 56       	rla	r6		;
    57de:	06 56       	rla	r6		;
    57e0:	06 56       	rla	r6		;
    57e2:	06 d4       	bis	r4,	r6	;
    57e4:	12 c3       	clrc			
    57e6:	0a 10       	rrc	r10		;
    57e8:	12 c3       	clrc			
    57ea:	0a 10       	rrc	r10		;
    57ec:	12 c3       	clrc			
    57ee:	0a 10       	rrc	r10		;
    57f0:	12 c3       	clrc			
    57f2:	0a 10       	rrc	r10		;
    57f4:	0c 5c       	rla	r12		;
    57f6:	0c 5c       	rla	r12		;
    57f8:	0c 5c       	rla	r12		;
    57fa:	0c 5c       	rla	r12		;
    57fc:	0c 5c       	rla	r12		;
    57fe:	0c 5c       	rla	r12		;
    5800:	0c 5c       	rla	r12		;
    5802:	0c 5c       	rla	r12		;
    5804:	0c 5c       	rla	r12		;
    5806:	0c 5c       	rla	r12		;
    5808:	0c 5c       	rla	r12		;
    580a:	0c 5c       	rla	r12		;
    580c:	0c da       	bis	r10,	r12	;
    580e:	0f 5c       	add	r12,	r15	;
    5810:	81 4f 04 00 	mov	r15,	4(r1)	;
    5814:	07 66       	addc	r6,	r7	;
    5816:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    581a:	0d ef       	xor	r15,	r13	;
    581c:	08 e7       	xor	r7,	r8	;
    581e:	0a 4d       	mov	r13,	r10	;
    5820:	12 c3       	clrc			
    5822:	0a 10       	rrc	r10		;
    5824:	12 c3       	clrc			
    5826:	0a 10       	rrc	r10		;
    5828:	12 c3       	clrc			
    582a:	0a 10       	rrc	r10		;
    582c:	12 c3       	clrc			
    582e:	0a 10       	rrc	r10		;
    5830:	12 c3       	clrc			
    5832:	0a 10       	rrc	r10		;
    5834:	12 c3       	clrc			
    5836:	0a 10       	rrc	r10		;
    5838:	12 c3       	clrc			
    583a:	0a 10       	rrc	r10		;
    583c:	12 c3       	clrc			
    583e:	0a 10       	rrc	r10		;
    5840:	0f 48       	mov	r8,	r15	;
    5842:	0f 5f       	rla	r15		;
    5844:	0f 5f       	rla	r15		;
    5846:	0f 5f       	rla	r15		;
    5848:	0f 5f       	rla	r15		;
    584a:	0f 5f       	rla	r15		;
    584c:	0f 5f       	rla	r15		;
    584e:	0f 5f       	rla	r15		;
    5850:	0f 5f       	rla	r15		;
    5852:	0a df       	bis	r15,	r10	;
    5854:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    5858:	12 c3       	clrc			
    585a:	08 10       	rrc	r8		;
    585c:	12 c3       	clrc			
    585e:	08 10       	rrc	r8		;
    5860:	12 c3       	clrc			
    5862:	08 10       	rrc	r8		;
    5864:	12 c3       	clrc			
    5866:	08 10       	rrc	r8		;
    5868:	12 c3       	clrc			
    586a:	08 10       	rrc	r8		;
    586c:	12 c3       	clrc			
    586e:	08 10       	rrc	r8		;
    5870:	12 c3       	clrc			
    5872:	08 10       	rrc	r8		;
    5874:	12 c3       	clrc			
    5876:	08 10       	rrc	r8		;
    5878:	0d 5d       	rla	r13		;
    587a:	0d 5d       	rla	r13		;
    587c:	0d 5d       	rla	r13		;
    587e:	0d 5d       	rla	r13		;
    5880:	0d 5d       	rla	r13		;
    5882:	0d 5d       	rla	r13		;
    5884:	0d 5d       	rla	r13		;
    5886:	0d 5d       	rla	r13		;
    5888:	08 dd       	bis	r13,	r8	;
    588a:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    588e:	0e 58       	add	r8,	r14	;
    5890:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016
    5894:	05 6a       	addc	r10,	r5	;
    5896:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    589a:	0c ee       	xor	r14,	r12	;
    589c:	06 e5       	xor	r5,	r6	;
    589e:	0e 4c       	mov	r12,	r14	;
    58a0:	12 c3       	clrc			
    58a2:	0e 10       	rrc	r14		;
    58a4:	12 c3       	clrc			
    58a6:	0e 10       	rrc	r14		;
    58a8:	12 c3       	clrc			
    58aa:	0e 10       	rrc	r14		;
    58ac:	12 c3       	clrc			
    58ae:	0e 10       	rrc	r14		;
    58b0:	12 c3       	clrc			
    58b2:	0e 10       	rrc	r14		;
    58b4:	12 c3       	clrc			
    58b6:	0e 10       	rrc	r14		;
    58b8:	12 c3       	clrc			
    58ba:	0e 10       	rrc	r14		;
    58bc:	12 c3       	clrc			
    58be:	0e 10       	rrc	r14		;
    58c0:	12 c3       	clrc			
    58c2:	0e 10       	rrc	r14		;
    58c4:	0d 46       	mov	r6,	r13	;
    58c6:	0d 5d       	rla	r13		;
    58c8:	0d 5d       	rla	r13		;
    58ca:	0d 5d       	rla	r13		;
    58cc:	0d 5d       	rla	r13		;
    58ce:	0d 5d       	rla	r13		;
    58d0:	0d 5d       	rla	r13		;
    58d2:	0d 5d       	rla	r13		;
    58d4:	0e dd       	bis	r13,	r14	;
    58d6:	81 4e 3e 00 	mov	r14,	62(r1)	; 0x003e
    58da:	12 c3       	clrc			
    58dc:	06 10       	rrc	r6		;
    58de:	12 c3       	clrc			
    58e0:	06 10       	rrc	r6		;
    58e2:	12 c3       	clrc			
    58e4:	06 10       	rrc	r6		;
    58e6:	12 c3       	clrc			
    58e8:	06 10       	rrc	r6		;
    58ea:	12 c3       	clrc			
    58ec:	06 10       	rrc	r6		;
    58ee:	12 c3       	clrc			
    58f0:	06 10       	rrc	r6		;
    58f2:	12 c3       	clrc			
    58f4:	06 10       	rrc	r6		;
    58f6:	12 c3       	clrc			
    58f8:	06 10       	rrc	r6		;
    58fa:	12 c3       	clrc			
    58fc:	06 10       	rrc	r6		;
    58fe:	0c 5c       	rla	r12		;
    5900:	0c 5c       	rla	r12		;
    5902:	0c 5c       	rla	r12		;
    5904:	0c 5c       	rla	r12		;
    5906:	0c 5c       	rla	r12		;
    5908:	0c 5c       	rla	r12		;
    590a:	0c 5c       	rla	r12		;
    590c:	06 dc       	bis	r12,	r6	;
    590e:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    5912:	18 41 06 00 	mov	6(r1),	r8	;
    5916:	18 51 10 00 	add	16(r1),	r8	;0x00010
    591a:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    591e:	1e 61 1c 00 	addc	28(r1),	r14	;0x0001c
    5922:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    5926:	05 ee       	xor	r14,	r5	;
    5928:	1b 41 0a 00 	mov	10(r1),	r11	;0x0000a
    592c:	0b e8       	xor	r8,	r11	;
    592e:	1f 41 2e 00 	mov	46(r1),	r15	;0x0002e
    5932:	0f 55       	add	r5,	r15	;
    5934:	14 41 28 00 	mov	40(r1),	r4	;0x00028
    5938:	04 6b       	addc	r11,	r4	;
    593a:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    593e:	0d ef       	xor	r15,	r13	;
    5940:	17 41 1c 00 	mov	28(r1),	r7	;0x0001c
    5944:	07 e4       	xor	r4,	r7	;
    5946:	0a 4d       	mov	r13,	r10	;
    5948:	12 c3       	clrc			
    594a:	0a 10       	rrc	r10		;
    594c:	12 c3       	clrc			
    594e:	0a 10       	rrc	r10		;
    5950:	12 c3       	clrc			
    5952:	0a 10       	rrc	r10		;
    5954:	12 c3       	clrc			
    5956:	0a 10       	rrc	r10		;
    5958:	0c 47       	mov	r7,	r12	;
    595a:	0c 5c       	rla	r12		;
    595c:	0c 5c       	rla	r12		;
    595e:	0c 5c       	rla	r12		;
    5960:	0c 5c       	rla	r12		;
    5962:	0c 5c       	rla	r12		;
    5964:	0c 5c       	rla	r12		;
    5966:	0c 5c       	rla	r12		;
    5968:	0c 5c       	rla	r12		;
    596a:	0c 5c       	rla	r12		;
    596c:	0c 5c       	rla	r12		;
    596e:	0c 5c       	rla	r12		;
    5970:	0c 5c       	rla	r12		;
    5972:	0c da       	bis	r10,	r12	;
    5974:	12 c3       	clrc			
    5976:	07 10       	rrc	r7		;
    5978:	12 c3       	clrc			
    597a:	07 10       	rrc	r7		;
    597c:	12 c3       	clrc			
    597e:	07 10       	rrc	r7		;
    5980:	12 c3       	clrc			
    5982:	07 10       	rrc	r7		;
    5984:	0d 5d       	rla	r13		;
    5986:	0d 5d       	rla	r13		;
    5988:	0d 5d       	rla	r13		;
    598a:	0d 5d       	rla	r13		;
    598c:	0d 5d       	rla	r13		;
    598e:	0d 5d       	rla	r13		;
    5990:	0d 5d       	rla	r13		;
    5992:	0d 5d       	rla	r13		;
    5994:	0d 5d       	rla	r13		;
    5996:	0d 5d       	rla	r13		;
    5998:	0d 5d       	rla	r13		;
    599a:	0d 5d       	rla	r13		;
    599c:	07 dd       	bis	r13,	r7	;
    599e:	08 57       	add	r7,	r8	;
    59a0:	81 48 06 00 	mov	r8,	6(r1)	;
    59a4:	0e 6c       	addc	r12,	r14	;
    59a6:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    59aa:	05 e8       	xor	r8,	r5	;
    59ac:	0b ee       	xor	r14,	r11	;
    59ae:	0e 45       	mov	r5,	r14	;
    59b0:	12 c3       	clrc			
    59b2:	0e 10       	rrc	r14		;
    59b4:	12 c3       	clrc			
    59b6:	0e 10       	rrc	r14		;
    59b8:	12 c3       	clrc			
    59ba:	0e 10       	rrc	r14		;
    59bc:	12 c3       	clrc			
    59be:	0e 10       	rrc	r14		;
    59c0:	12 c3       	clrc			
    59c2:	0e 10       	rrc	r14		;
    59c4:	12 c3       	clrc			
    59c6:	0e 10       	rrc	r14		;
    59c8:	12 c3       	clrc			
    59ca:	0e 10       	rrc	r14		;
    59cc:	12 c3       	clrc			
    59ce:	0e 10       	rrc	r14		;
    59d0:	0d 4b       	mov	r11,	r13	;
    59d2:	0d 5d       	rla	r13		;
    59d4:	0d 5d       	rla	r13		;
    59d6:	0d 5d       	rla	r13		;
    59d8:	0d 5d       	rla	r13		;
    59da:	0d 5d       	rla	r13		;
    59dc:	0d 5d       	rla	r13		;
    59de:	0d 5d       	rla	r13		;
    59e0:	0d 5d       	rla	r13		;
    59e2:	0e dd       	bis	r13,	r14	;
    59e4:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
    59e8:	12 c3       	clrc			
    59ea:	0b 10       	rrc	r11		;
    59ec:	12 c3       	clrc			
    59ee:	0b 10       	rrc	r11		;
    59f0:	12 c3       	clrc			
    59f2:	0b 10       	rrc	r11		;
    59f4:	12 c3       	clrc			
    59f6:	0b 10       	rrc	r11		;
    59f8:	12 c3       	clrc			
    59fa:	0b 10       	rrc	r11		;
    59fc:	12 c3       	clrc			
    59fe:	0b 10       	rrc	r11		;
    5a00:	12 c3       	clrc			
    5a02:	0b 10       	rrc	r11		;
    5a04:	12 c3       	clrc			
    5a06:	0b 10       	rrc	r11		;
    5a08:	05 55       	rla	r5		;
    5a0a:	05 55       	rla	r5		;
    5a0c:	05 55       	rla	r5		;
    5a0e:	05 55       	rla	r5		;
    5a10:	05 55       	rla	r5		;
    5a12:	05 55       	rla	r5		;
    5a14:	05 55       	rla	r5		;
    5a16:	05 55       	rla	r5		;
    5a18:	0b d5       	bis	r5,	r11	;
    5a1a:	81 4b 0a 00 	mov	r11,	10(r1)	; 0x000a
    5a1e:	0f 5b       	add	r11,	r15	;
    5a20:	04 6e       	addc	r14,	r4	;
    5a22:	07 ef       	xor	r15,	r7	;
    5a24:	0c e4       	xor	r4,	r12	;
    5a26:	0e 47       	mov	r7,	r14	;
    5a28:	12 c3       	clrc			
    5a2a:	0e 10       	rrc	r14		;
    5a2c:	12 c3       	clrc			
    5a2e:	0e 10       	rrc	r14		;
    5a30:	12 c3       	clrc			
    5a32:	0e 10       	rrc	r14		;
    5a34:	12 c3       	clrc			
    5a36:	0e 10       	rrc	r14		;
    5a38:	12 c3       	clrc			
    5a3a:	0e 10       	rrc	r14		;
    5a3c:	12 c3       	clrc			
    5a3e:	0e 10       	rrc	r14		;
    5a40:	12 c3       	clrc			
    5a42:	0e 10       	rrc	r14		;
    5a44:	12 c3       	clrc			
    5a46:	0e 10       	rrc	r14		;
    5a48:	12 c3       	clrc			
    5a4a:	0e 10       	rrc	r14		;
    5a4c:	0d 4c       	mov	r12,	r13	;
    5a4e:	0d 5d       	rla	r13		;
    5a50:	0d 5d       	rla	r13		;
    5a52:	0d 5d       	rla	r13		;
    5a54:	0d 5d       	rla	r13		;
    5a56:	0d 5d       	rla	r13		;
    5a58:	0d 5d       	rla	r13		;
    5a5a:	0d 5d       	rla	r13		;
    5a5c:	0e dd       	bis	r13,	r14	;
    5a5e:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    5a62:	12 c3       	clrc			
    5a64:	0c 10       	rrc	r12		;
    5a66:	12 c3       	clrc			
    5a68:	0c 10       	rrc	r12		;
    5a6a:	12 c3       	clrc			
    5a6c:	0c 10       	rrc	r12		;
    5a6e:	12 c3       	clrc			
    5a70:	0c 10       	rrc	r12		;
    5a72:	12 c3       	clrc			
    5a74:	0c 10       	rrc	r12		;
    5a76:	12 c3       	clrc			
    5a78:	0c 10       	rrc	r12		;
    5a7a:	12 c3       	clrc			
    5a7c:	0c 10       	rrc	r12		;
    5a7e:	12 c3       	clrc			
    5a80:	0c 10       	rrc	r12		;
    5a82:	12 c3       	clrc			
    5a84:	0c 10       	rrc	r12		;
    5a86:	07 57       	rla	r7		;
    5a88:	07 57       	rla	r7		;
    5a8a:	07 57       	rla	r7		;
    5a8c:	07 57       	rla	r7		;
    5a8e:	07 57       	rla	r7		;
    5a90:	07 57       	rla	r7		;
    5a92:	07 57       	rla	r7		;
    5a94:	0c d7       	bis	r7,	r12	;
    5a96:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    5a9a:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    5a9e:	16 51 02 00 	add	2(r1),	r6	;
    5aa2:	1b 41 32 00 	mov	50(r1),	r11	;0x00032
    5aa6:	1b 61 18 00 	addc	24(r1),	r11	;0x00018
    5aaa:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    5aae:	0a eb       	xor	r11,	r10	;
    5ab0:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    5ab4:	08 e6       	xor	r6,	r8	;
    5ab6:	1e 41 20 00 	mov	32(r1),	r14	;0x00020
    5aba:	0e 5a       	add	r10,	r14	;
    5abc:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    5ac0:	05 68       	addc	r8,	r5	;
    5ac2:	17 41 26 00 	mov	38(r1),	r7	;0x00026
    5ac6:	07 ee       	xor	r14,	r7	;
    5ac8:	1d 41 32 00 	mov	50(r1),	r13	;0x00032
    5acc:	0d e5       	xor	r5,	r13	;
    5ace:	0c 47       	mov	r7,	r12	;
    5ad0:	12 c3       	clrc			
    5ad2:	0c 10       	rrc	r12		;
    5ad4:	12 c3       	clrc			
    5ad6:	0c 10       	rrc	r12		;
    5ad8:	12 c3       	clrc			
    5ada:	0c 10       	rrc	r12		;
    5adc:	12 c3       	clrc			
    5ade:	0c 10       	rrc	r12		;
    5ae0:	81 4c 02 00 	mov	r12,	2(r1)	;
    5ae4:	0c 4d       	mov	r13,	r12	;
    5ae6:	0c 5c       	rla	r12		;
    5ae8:	0c 5c       	rla	r12		;
    5aea:	0c 5c       	rla	r12		;
    5aec:	0c 5c       	rla	r12		;
    5aee:	0c 5c       	rla	r12		;
    5af0:	0c 5c       	rla	r12		;
    5af2:	0c 5c       	rla	r12		;
    5af4:	0c 5c       	rla	r12		;
    5af6:	0c 5c       	rla	r12		;
    5af8:	0c 5c       	rla	r12		;
    5afa:	0c 5c       	rla	r12		;
    5afc:	0c 5c       	rla	r12		;
    5afe:	1c d1 02 00 	bis	2(r1),	r12	;
    5b02:	12 c3       	clrc			
    5b04:	0d 10       	rrc	r13		;
    5b06:	12 c3       	clrc			
    5b08:	0d 10       	rrc	r13		;
    5b0a:	12 c3       	clrc			
    5b0c:	0d 10       	rrc	r13		;
    5b0e:	12 c3       	clrc			
    5b10:	0d 10       	rrc	r13		;
    5b12:	07 57       	rla	r7		;
    5b14:	07 57       	rla	r7		;
    5b16:	07 57       	rla	r7		;
    5b18:	07 57       	rla	r7		;
    5b1a:	07 57       	rla	r7		;
    5b1c:	07 57       	rla	r7		;
    5b1e:	07 57       	rla	r7		;
    5b20:	07 57       	rla	r7		;
    5b22:	07 57       	rla	r7		;
    5b24:	07 57       	rla	r7		;
    5b26:	07 57       	rla	r7		;
    5b28:	07 57       	rla	r7		;
    5b2a:	0d d7       	bis	r7,	r13	;
    5b2c:	06 5d       	add	r13,	r6	;
    5b2e:	81 46 02 00 	mov	r6,	2(r1)	;
    5b32:	0b 6c       	addc	r12,	r11	;
    5b34:	81 4b 18 00 	mov	r11,	24(r1)	; 0x0018
    5b38:	0a e6       	xor	r6,	r10	;
    5b3a:	08 eb       	xor	r11,	r8	;
    5b3c:	06 4a       	mov	r10,	r6	;
    5b3e:	12 c3       	clrc			
    5b40:	06 10       	rrc	r6		;
    5b42:	12 c3       	clrc			
    5b44:	06 10       	rrc	r6		;
    5b46:	12 c3       	clrc			
    5b48:	06 10       	rrc	r6		;
    5b4a:	12 c3       	clrc			
    5b4c:	06 10       	rrc	r6		;
    5b4e:	12 c3       	clrc			
    5b50:	06 10       	rrc	r6		;
    5b52:	12 c3       	clrc			
    5b54:	06 10       	rrc	r6		;
    5b56:	12 c3       	clrc			
    5b58:	06 10       	rrc	r6		;
    5b5a:	12 c3       	clrc			
    5b5c:	06 10       	rrc	r6		;
    5b5e:	07 48       	mov	r8,	r7	;
    5b60:	07 57       	rla	r7		;
    5b62:	07 57       	rla	r7		;
    5b64:	07 57       	rla	r7		;
    5b66:	07 57       	rla	r7		;
    5b68:	07 57       	rla	r7		;
    5b6a:	07 57       	rla	r7		;
    5b6c:	07 57       	rla	r7		;
    5b6e:	07 57       	rla	r7		;
    5b70:	06 d7       	bis	r7,	r6	;
    5b72:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    5b76:	12 c3       	clrc			
    5b78:	08 10       	rrc	r8		;
    5b7a:	12 c3       	clrc			
    5b7c:	08 10       	rrc	r8		;
    5b7e:	12 c3       	clrc			
    5b80:	08 10       	rrc	r8		;
    5b82:	12 c3       	clrc			
    5b84:	08 10       	rrc	r8		;
    5b86:	12 c3       	clrc			
    5b88:	08 10       	rrc	r8		;
    5b8a:	12 c3       	clrc			
    5b8c:	08 10       	rrc	r8		;
    5b8e:	12 c3       	clrc			
    5b90:	08 10       	rrc	r8		;
    5b92:	12 c3       	clrc			
    5b94:	08 10       	rrc	r8		;
    5b96:	0a 5a       	rla	r10		;
    5b98:	0a 5a       	rla	r10		;
    5b9a:	0a 5a       	rla	r10		;
    5b9c:	0a 5a       	rla	r10		;
    5b9e:	0a 5a       	rla	r10		;
    5ba0:	0a 5a       	rla	r10		;
    5ba2:	0a 5a       	rla	r10		;
    5ba4:	0a 5a       	rla	r10		;
    5ba6:	08 da       	bis	r10,	r8	;
    5ba8:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    5bac:	0e 58       	add	r8,	r14	;
    5bae:	05 66       	addc	r6,	r5	;
    5bb0:	0d ee       	xor	r14,	r13	;
    5bb2:	0c e5       	xor	r5,	r12	;
    5bb4:	08 4d       	mov	r13,	r8	;
    5bb6:	12 c3       	clrc			
    5bb8:	08 10       	rrc	r8		;
    5bba:	12 c3       	clrc			
    5bbc:	08 10       	rrc	r8		;
    5bbe:	12 c3       	clrc			
    5bc0:	08 10       	rrc	r8		;
    5bc2:	12 c3       	clrc			
    5bc4:	08 10       	rrc	r8		;
    5bc6:	12 c3       	clrc			
    5bc8:	08 10       	rrc	r8		;
    5bca:	12 c3       	clrc			
    5bcc:	08 10       	rrc	r8		;
    5bce:	12 c3       	clrc			
    5bd0:	08 10       	rrc	r8		;
    5bd2:	12 c3       	clrc			
    5bd4:	08 10       	rrc	r8		;
    5bd6:	12 c3       	clrc			
    5bd8:	08 10       	rrc	r8		;
    5bda:	0a 4c       	mov	r12,	r10	;
    5bdc:	0a 5a       	rla	r10		;
    5bde:	0a 5a       	rla	r10		;
    5be0:	0a 5a       	rla	r10		;
    5be2:	0a 5a       	rla	r10		;
    5be4:	0a 5a       	rla	r10		;
    5be6:	0a 5a       	rla	r10		;
    5be8:	0a 5a       	rla	r10		;
    5bea:	0a d8       	bis	r8,	r10	;
    5bec:	12 c3       	clrc			
    5bee:	0c 10       	rrc	r12		;
    5bf0:	12 c3       	clrc			
    5bf2:	0c 10       	rrc	r12		;
    5bf4:	12 c3       	clrc			
    5bf6:	0c 10       	rrc	r12		;
    5bf8:	12 c3       	clrc			
    5bfa:	0c 10       	rrc	r12		;
    5bfc:	12 c3       	clrc			
    5bfe:	0c 10       	rrc	r12		;
    5c00:	12 c3       	clrc			
    5c02:	0c 10       	rrc	r12		;
    5c04:	12 c3       	clrc			
    5c06:	0c 10       	rrc	r12		;
    5c08:	12 c3       	clrc			
    5c0a:	0c 10       	rrc	r12		;
    5c0c:	12 c3       	clrc			
    5c0e:	0c 10       	rrc	r12		;
    5c10:	0d 5d       	rla	r13		;
    5c12:	0d 5d       	rla	r13		;
    5c14:	0d 5d       	rla	r13		;
    5c16:	0d 5d       	rla	r13		;
    5c18:	0d 5d       	rla	r13		;
    5c1a:	0d 5d       	rla	r13		;
    5c1c:	0d 5d       	rla	r13		;
    5c1e:	0c dd       	bis	r13,	r12	;
    5c20:	16 41 08 00 	mov	8(r1),	r6	;
    5c24:	06 5c       	add	r12,	r6	;
    5c26:	2d 41       	mov	@r1,	r13	;
    5c28:	0d 6a       	addc	r10,	r13	;
    5c2a:	81 4d 00 00 	mov	r13,	0(r1)	;
    5c2e:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    5c32:	08 ed       	xor	r13,	r8	;
    5c34:	17 41 0e 00 	mov	14(r1),	r7	;0x0000e
    5c38:	07 e6       	xor	r6,	r7	;
    5c3a:	0f 58       	add	r8,	r15	;
    5c3c:	04 67       	addc	r7,	r4	;
    5c3e:	0c ef       	xor	r15,	r12	;
    5c40:	0d 4a       	mov	r10,	r13	;
    5c42:	0d e4       	xor	r4,	r13	;
    5c44:	0b 4c       	mov	r12,	r11	;
    5c46:	12 c3       	clrc			
    5c48:	0b 10       	rrc	r11		;
    5c4a:	12 c3       	clrc			
    5c4c:	0b 10       	rrc	r11		;
    5c4e:	12 c3       	clrc			
    5c50:	0b 10       	rrc	r11		;
    5c52:	12 c3       	clrc			
    5c54:	0b 10       	rrc	r11		;
    5c56:	0a 4d       	mov	r13,	r10	;
    5c58:	0a 5a       	rla	r10		;
    5c5a:	0a 5a       	rla	r10		;
    5c5c:	0a 5a       	rla	r10		;
    5c5e:	0a 5a       	rla	r10		;
    5c60:	0a 5a       	rla	r10		;
    5c62:	0a 5a       	rla	r10		;
    5c64:	0a 5a       	rla	r10		;
    5c66:	0a 5a       	rla	r10		;
    5c68:	0a 5a       	rla	r10		;
    5c6a:	0a 5a       	rla	r10		;
    5c6c:	0a 5a       	rla	r10		;
    5c6e:	0a 5a       	rla	r10		;
    5c70:	0b da       	bis	r10,	r11	;
    5c72:	0a 4d       	mov	r13,	r10	;
    5c74:	12 c3       	clrc			
    5c76:	0a 10       	rrc	r10		;
    5c78:	12 c3       	clrc			
    5c7a:	0a 10       	rrc	r10		;
    5c7c:	12 c3       	clrc			
    5c7e:	0a 10       	rrc	r10		;
    5c80:	12 c3       	clrc			
    5c82:	0a 10       	rrc	r10		;
    5c84:	0c 5c       	rla	r12		;
    5c86:	0c 5c       	rla	r12		;
    5c88:	0c 5c       	rla	r12		;
    5c8a:	0c 5c       	rla	r12		;
    5c8c:	0c 5c       	rla	r12		;
    5c8e:	0c 5c       	rla	r12		;
    5c90:	0c 5c       	rla	r12		;
    5c92:	0c 5c       	rla	r12		;
    5c94:	0c 5c       	rla	r12		;
    5c96:	0c 5c       	rla	r12		;
    5c98:	0c 5c       	rla	r12		;
    5c9a:	0c 5c       	rla	r12		;
    5c9c:	0c da       	bis	r10,	r12	;
    5c9e:	06 5c       	add	r12,	r6	;
    5ca0:	81 46 08 00 	mov	r6,	8(r1)	;
    5ca4:	2a 41       	mov	@r1,	r10	;
    5ca6:	0a 6b       	addc	r11,	r10	;
    5ca8:	81 4a 00 00 	mov	r10,	0(r1)	;
    5cac:	08 e6       	xor	r6,	r8	;
    5cae:	07 ea       	xor	r10,	r7	;
    5cb0:	0a 48       	mov	r8,	r10	;
    5cb2:	12 c3       	clrc			
    5cb4:	0a 10       	rrc	r10		;
    5cb6:	12 c3       	clrc			
    5cb8:	0a 10       	rrc	r10		;
    5cba:	12 c3       	clrc			
    5cbc:	0a 10       	rrc	r10		;
    5cbe:	12 c3       	clrc			
    5cc0:	0a 10       	rrc	r10		;
    5cc2:	12 c3       	clrc			
    5cc4:	0a 10       	rrc	r10		;
    5cc6:	12 c3       	clrc			
    5cc8:	0a 10       	rrc	r10		;
    5cca:	12 c3       	clrc			
    5ccc:	0a 10       	rrc	r10		;
    5cce:	12 c3       	clrc			
    5cd0:	0a 10       	rrc	r10		;
    5cd2:	0d 47       	mov	r7,	r13	;
    5cd4:	0d 5d       	rla	r13		;
    5cd6:	0d 5d       	rla	r13		;
    5cd8:	0d 5d       	rla	r13		;
    5cda:	0d 5d       	rla	r13		;
    5cdc:	0d 5d       	rla	r13		;
    5cde:	0d 5d       	rla	r13		;
    5ce0:	0d 5d       	rla	r13		;
    5ce2:	0d 5d       	rla	r13		;
    5ce4:	0a dd       	bis	r13,	r10	;
    5ce6:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    5cea:	12 c3       	clrc			
    5cec:	07 10       	rrc	r7		;
    5cee:	12 c3       	clrc			
    5cf0:	07 10       	rrc	r7		;
    5cf2:	12 c3       	clrc			
    5cf4:	07 10       	rrc	r7		;
    5cf6:	12 c3       	clrc			
    5cf8:	07 10       	rrc	r7		;
    5cfa:	12 c3       	clrc			
    5cfc:	07 10       	rrc	r7		;
    5cfe:	12 c3       	clrc			
    5d00:	07 10       	rrc	r7		;
    5d02:	12 c3       	clrc			
    5d04:	07 10       	rrc	r7		;
    5d06:	12 c3       	clrc			
    5d08:	07 10       	rrc	r7		;
    5d0a:	08 58       	rla	r8		;
    5d0c:	08 58       	rla	r8		;
    5d0e:	08 58       	rla	r8		;
    5d10:	08 58       	rla	r8		;
    5d12:	08 58       	rla	r8		;
    5d14:	08 58       	rla	r8		;
    5d16:	08 58       	rla	r8		;
    5d18:	08 58       	rla	r8		;
    5d1a:	07 d8       	bis	r8,	r7	;
    5d1c:	81 47 0e 00 	mov	r7,	14(r1)	; 0x000e
    5d20:	0f 57       	add	r7,	r15	;
    5d22:	81 4f 2e 00 	mov	r15,	46(r1)	; 0x002e
    5d26:	0a 64       	addc	r4,	r10	;
    5d28:	81 4a 32 00 	mov	r10,	50(r1)	; 0x0032
    5d2c:	0c ef       	xor	r15,	r12	;
    5d2e:	0b ea       	xor	r10,	r11	;
    5d30:	0f 4c       	mov	r12,	r15	;
    5d32:	12 c3       	clrc			
    5d34:	0f 10       	rrc	r15		;
    5d36:	12 c3       	clrc			
    5d38:	0f 10       	rrc	r15		;
    5d3a:	12 c3       	clrc			
    5d3c:	0f 10       	rrc	r15		;
    5d3e:	12 c3       	clrc			
    5d40:	0f 10       	rrc	r15		;
    5d42:	12 c3       	clrc			
    5d44:	0f 10       	rrc	r15		;
    5d46:	12 c3       	clrc			
    5d48:	0f 10       	rrc	r15		;
    5d4a:	12 c3       	clrc			
    5d4c:	0f 10       	rrc	r15		;
    5d4e:	12 c3       	clrc			
    5d50:	0f 10       	rrc	r15		;
    5d52:	12 c3       	clrc			
    5d54:	0f 10       	rrc	r15		;
    5d56:	0d 4b       	mov	r11,	r13	;
    5d58:	0d 5d       	rla	r13		;
    5d5a:	0d 5d       	rla	r13		;
    5d5c:	0d 5d       	rla	r13		;
    5d5e:	0d 5d       	rla	r13		;
    5d60:	0d 5d       	rla	r13		;
    5d62:	0d 5d       	rla	r13		;
    5d64:	0d 5d       	rla	r13		;
    5d66:	0f dd       	bis	r13,	r15	;
    5d68:	81 4f 38 00 	mov	r15,	56(r1)	; 0x0038
    5d6c:	12 c3       	clrc			
    5d6e:	0b 10       	rrc	r11		;
    5d70:	12 c3       	clrc			
    5d72:	0b 10       	rrc	r11		;
    5d74:	12 c3       	clrc			
    5d76:	0b 10       	rrc	r11		;
    5d78:	12 c3       	clrc			
    5d7a:	0b 10       	rrc	r11		;
    5d7c:	12 c3       	clrc			
    5d7e:	0b 10       	rrc	r11		;
    5d80:	12 c3       	clrc			
    5d82:	0b 10       	rrc	r11		;
    5d84:	12 c3       	clrc			
    5d86:	0b 10       	rrc	r11		;
    5d88:	12 c3       	clrc			
    5d8a:	0b 10       	rrc	r11		;
    5d8c:	12 c3       	clrc			
    5d8e:	0b 10       	rrc	r11		;
    5d90:	0c 5c       	rla	r12		;
    5d92:	0c 5c       	rla	r12		;
    5d94:	0c 5c       	rla	r12		;
    5d96:	0c 5c       	rla	r12		;
    5d98:	0c 5c       	rla	r12		;
    5d9a:	0c 5c       	rla	r12		;
    5d9c:	0c 5c       	rla	r12		;
    5d9e:	0b dc       	bis	r12,	r11	;
    5da0:	81 4b 26 00 	mov	r11,	38(r1)	; 0x0026
    5da4:	1f 41 2c 00 	mov	44(r1),	r15	;0x0002c
    5da8:	1f 51 04 00 	add	4(r1),	r15	;
    5dac:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    5db0:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    5db4:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    5db8:	0c e7       	xor	r7,	r12	;
    5dba:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    5dbe:	0a ef       	xor	r15,	r10	;
    5dc0:	0e 5c       	add	r12,	r14	;
    5dc2:	05 6a       	addc	r10,	r5	;
    5dc4:	18 41 2c 00 	mov	44(r1),	r8	;0x0002c
    5dc8:	08 ee       	xor	r14,	r8	;
    5dca:	16 41 3c 00 	mov	60(r1),	r6	;0x0003c
    5dce:	06 e5       	xor	r5,	r6	;
    5dd0:	04 48       	mov	r8,	r4	;
    5dd2:	12 c3       	clrc			
    5dd4:	04 10       	rrc	r4		;
    5dd6:	12 c3       	clrc			
    5dd8:	04 10       	rrc	r4		;
    5dda:	12 c3       	clrc			
    5ddc:	04 10       	rrc	r4		;
    5dde:	12 c3       	clrc			
    5de0:	04 10       	rrc	r4		;
    5de2:	0d 46       	mov	r6,	r13	;
    5de4:	0d 5d       	rla	r13		;
    5de6:	0d 5d       	rla	r13		;
    5de8:	0d 5d       	rla	r13		;
    5dea:	0d 5d       	rla	r13		;
    5dec:	0d 5d       	rla	r13		;
    5dee:	0d 5d       	rla	r13		;
    5df0:	0d 5d       	rla	r13		;
    5df2:	0d 5d       	rla	r13		;
    5df4:	0d 5d       	rla	r13		;
    5df6:	0d 5d       	rla	r13		;
    5df8:	0d 5d       	rla	r13		;
    5dfa:	0d 5d       	rla	r13		;
    5dfc:	04 dd       	bis	r13,	r4	;
    5dfe:	12 c3       	clrc			
    5e00:	06 10       	rrc	r6		;
    5e02:	12 c3       	clrc			
    5e04:	06 10       	rrc	r6		;
    5e06:	12 c3       	clrc			
    5e08:	06 10       	rrc	r6		;
    5e0a:	12 c3       	clrc			
    5e0c:	06 10       	rrc	r6		;
    5e0e:	08 58       	rla	r8		;
    5e10:	08 58       	rla	r8		;
    5e12:	08 58       	rla	r8		;
    5e14:	08 58       	rla	r8		;
    5e16:	08 58       	rla	r8		;
    5e18:	08 58       	rla	r8		;
    5e1a:	08 58       	rla	r8		;
    5e1c:	08 58       	rla	r8		;
    5e1e:	08 58       	rla	r8		;
    5e20:	08 58       	rla	r8		;
    5e22:	08 58       	rla	r8		;
    5e24:	08 58       	rla	r8		;
    5e26:	06 d8       	bis	r8,	r6	;
    5e28:	0f 56       	add	r6,	r15	;
    5e2a:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    5e2e:	07 64       	addc	r4,	r7	;
    5e30:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    5e34:	0c ef       	xor	r15,	r12	;
    5e36:	0a e7       	xor	r7,	r10	;
    5e38:	0f 4c       	mov	r12,	r15	;
    5e3a:	12 c3       	clrc			
    5e3c:	0f 10       	rrc	r15		;
    5e3e:	12 c3       	clrc			
    5e40:	0f 10       	rrc	r15		;
    5e42:	12 c3       	clrc			
    5e44:	0f 10       	rrc	r15		;
    5e46:	12 c3       	clrc			
    5e48:	0f 10       	rrc	r15		;
    5e4a:	12 c3       	clrc			
    5e4c:	0f 10       	rrc	r15		;
    5e4e:	12 c3       	clrc			
    5e50:	0f 10       	rrc	r15		;
    5e52:	12 c3       	clrc			
    5e54:	0f 10       	rrc	r15		;
    5e56:	12 c3       	clrc			
    5e58:	0f 10       	rrc	r15		;
    5e5a:	0d 4a       	mov	r10,	r13	;
    5e5c:	0d 5d       	rla	r13		;
    5e5e:	0d 5d       	rla	r13		;
    5e60:	0d 5d       	rla	r13		;
    5e62:	0d 5d       	rla	r13		;
    5e64:	0d 5d       	rla	r13		;
    5e66:	0d 5d       	rla	r13		;
    5e68:	0d 5d       	rla	r13		;
    5e6a:	0d 5d       	rla	r13		;
    5e6c:	0f dd       	bis	r13,	r15	;
    5e6e:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    5e72:	12 c3       	clrc			
    5e74:	0a 10       	rrc	r10		;
    5e76:	12 c3       	clrc			
    5e78:	0a 10       	rrc	r10		;
    5e7a:	12 c3       	clrc			
    5e7c:	0a 10       	rrc	r10		;
    5e7e:	12 c3       	clrc			
    5e80:	0a 10       	rrc	r10		;
    5e82:	12 c3       	clrc			
    5e84:	0a 10       	rrc	r10		;
    5e86:	12 c3       	clrc			
    5e88:	0a 10       	rrc	r10		;
    5e8a:	12 c3       	clrc			
    5e8c:	0a 10       	rrc	r10		;
    5e8e:	12 c3       	clrc			
    5e90:	0a 10       	rrc	r10		;
    5e92:	0c 5c       	rla	r12		;
    5e94:	0c 5c       	rla	r12		;
    5e96:	0c 5c       	rla	r12		;
    5e98:	0c 5c       	rla	r12		;
    5e9a:	0c 5c       	rla	r12		;
    5e9c:	0c 5c       	rla	r12		;
    5e9e:	0c 5c       	rla	r12		;
    5ea0:	0c 5c       	rla	r12		;
    5ea2:	0a dc       	bis	r12,	r10	;
    5ea4:	81 4a 20 00 	mov	r10,	32(r1)	; 0x0020
    5ea8:	0e 5a       	add	r10,	r14	;
    5eaa:	81 4e 2c 00 	mov	r14,	44(r1)	; 0x002c
    5eae:	05 6f       	addc	r15,	r5	;
    5eb0:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    5eb4:	06 ee       	xor	r14,	r6	;
    5eb6:	04 e5       	xor	r5,	r4	;
    5eb8:	0c 46       	mov	r6,	r12	;
    5eba:	12 c3       	clrc			
    5ebc:	0c 10       	rrc	r12		;
    5ebe:	12 c3       	clrc			
    5ec0:	0c 10       	rrc	r12		;
    5ec2:	12 c3       	clrc			
    5ec4:	0c 10       	rrc	r12		;
    5ec6:	12 c3       	clrc			
    5ec8:	0c 10       	rrc	r12		;
    5eca:	12 c3       	clrc			
    5ecc:	0c 10       	rrc	r12		;
    5ece:	12 c3       	clrc			
    5ed0:	0c 10       	rrc	r12		;
    5ed2:	12 c3       	clrc			
    5ed4:	0c 10       	rrc	r12		;
    5ed6:	12 c3       	clrc			
    5ed8:	0c 10       	rrc	r12		;
    5eda:	12 c3       	clrc			
    5edc:	0c 10       	rrc	r12		;
    5ede:	07 44       	mov	r4,	r7	;
    5ee0:	07 57       	rla	r7		;
    5ee2:	07 57       	rla	r7		;
    5ee4:	07 57       	rla	r7		;
    5ee6:	07 57       	rla	r7		;
    5ee8:	07 57       	rla	r7		;
    5eea:	07 57       	rla	r7		;
    5eec:	07 57       	rla	r7		;
    5eee:	0c d7       	bis	r7,	r12	;
    5ef0:	81 4c 48 00 	mov	r12,	72(r1)	; 0x0048
    5ef4:	12 c3       	clrc			
    5ef6:	04 10       	rrc	r4		;
    5ef8:	12 c3       	clrc			
    5efa:	04 10       	rrc	r4		;
    5efc:	12 c3       	clrc			
    5efe:	04 10       	rrc	r4		;
    5f00:	12 c3       	clrc			
    5f02:	04 10       	rrc	r4		;
    5f04:	12 c3       	clrc			
    5f06:	04 10       	rrc	r4		;
    5f08:	12 c3       	clrc			
    5f0a:	04 10       	rrc	r4		;
    5f0c:	12 c3       	clrc			
    5f0e:	04 10       	rrc	r4		;
    5f10:	12 c3       	clrc			
    5f12:	04 10       	rrc	r4		;
    5f14:	12 c3       	clrc			
    5f16:	04 10       	rrc	r4		;
    5f18:	06 56       	rla	r6		;
    5f1a:	06 56       	rla	r6		;
    5f1c:	06 56       	rla	r6		;
    5f1e:	06 56       	rla	r6		;
    5f20:	06 56       	rla	r6		;
    5f22:	06 56       	rla	r6		;
    5f24:	06 56       	rla	r6		;
    5f26:	06 d4       	bis	r4,	r6	;
    5f28:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    5f2c:	18 41 2a 00 	mov	42(r1),	r8	;0x0002a
    5f30:	18 51 06 00 	add	6(r1),	r8	;
    5f34:	1e 41 3e 00 	mov	62(r1),	r14	;0x0003e
    5f38:	1e 61 1c 00 	addc	28(r1),	r14	;0x0001c
    5f3c:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    5f40:	07 ee       	xor	r14,	r7	;
    5f42:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    5f46:	0a e8       	xor	r8,	r10	;
    5f48:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    5f4c:	0f 57       	add	r7,	r15	;
    5f4e:	14 41 36 00 	mov	54(r1),	r4	;0x00036
    5f52:	04 6a       	addc	r10,	r4	;
    5f54:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    5f58:	06 ef       	xor	r15,	r6	;
    5f5a:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    5f5e:	0c e4       	xor	r4,	r12	;
    5f60:	05 46       	mov	r6,	r5	;
    5f62:	12 c3       	clrc			
    5f64:	05 10       	rrc	r5		;
    5f66:	12 c3       	clrc			
    5f68:	05 10       	rrc	r5		;
    5f6a:	12 c3       	clrc			
    5f6c:	05 10       	rrc	r5		;
    5f6e:	12 c3       	clrc			
    5f70:	05 10       	rrc	r5		;
    5f72:	0d 4c       	mov	r12,	r13	;
    5f74:	0d 5d       	rla	r13		;
    5f76:	0d 5d       	rla	r13		;
    5f78:	0d 5d       	rla	r13		;
    5f7a:	0d 5d       	rla	r13		;
    5f7c:	0d 5d       	rla	r13		;
    5f7e:	0d 5d       	rla	r13		;
    5f80:	0d 5d       	rla	r13		;
    5f82:	0d 5d       	rla	r13		;
    5f84:	0d 5d       	rla	r13		;
    5f86:	0d 5d       	rla	r13		;
    5f88:	0d 5d       	rla	r13		;
    5f8a:	0d 5d       	rla	r13		;
    5f8c:	0d d5       	bis	r5,	r13	;
    5f8e:	12 c3       	clrc			
    5f90:	0c 10       	rrc	r12		;
    5f92:	12 c3       	clrc			
    5f94:	0c 10       	rrc	r12		;
    5f96:	12 c3       	clrc			
    5f98:	0c 10       	rrc	r12		;
    5f9a:	12 c3       	clrc			
    5f9c:	0c 10       	rrc	r12		;
    5f9e:	06 56       	rla	r6		;
    5fa0:	06 56       	rla	r6		;
    5fa2:	06 56       	rla	r6		;
    5fa4:	06 56       	rla	r6		;
    5fa6:	06 56       	rla	r6		;
    5fa8:	06 56       	rla	r6		;
    5faa:	06 56       	rla	r6		;
    5fac:	06 56       	rla	r6		;
    5fae:	06 56       	rla	r6		;
    5fb0:	06 56       	rla	r6		;
    5fb2:	06 56       	rla	r6		;
    5fb4:	06 56       	rla	r6		;
    5fb6:	0c d6       	bis	r6,	r12	;
    5fb8:	08 5c       	add	r12,	r8	;
    5fba:	81 48 06 00 	mov	r8,	6(r1)	;
    5fbe:	0e 6d       	addc	r13,	r14	;
    5fc0:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    5fc4:	07 e8       	xor	r8,	r7	;
    5fc6:	0a ee       	xor	r14,	r10	;
    5fc8:	08 47       	mov	r7,	r8	;
    5fca:	12 c3       	clrc			
    5fcc:	08 10       	rrc	r8		;
    5fce:	12 c3       	clrc			
    5fd0:	08 10       	rrc	r8		;
    5fd2:	12 c3       	clrc			
    5fd4:	08 10       	rrc	r8		;
    5fd6:	12 c3       	clrc			
    5fd8:	08 10       	rrc	r8		;
    5fda:	12 c3       	clrc			
    5fdc:	08 10       	rrc	r8		;
    5fde:	12 c3       	clrc			
    5fe0:	08 10       	rrc	r8		;
    5fe2:	12 c3       	clrc			
    5fe4:	08 10       	rrc	r8		;
    5fe6:	12 c3       	clrc			
    5fe8:	08 10       	rrc	r8		;
    5fea:	0e 4a       	mov	r10,	r14	;
    5fec:	0e 5e       	rla	r14		;
    5fee:	0e 5e       	rla	r14		;
    5ff0:	0e 5e       	rla	r14		;
    5ff2:	0e 5e       	rla	r14		;
    5ff4:	0e 5e       	rla	r14		;
    5ff6:	0e 5e       	rla	r14		;
    5ff8:	0e 5e       	rla	r14		;
    5ffa:	0e 5e       	rla	r14		;
    5ffc:	08 de       	bis	r14,	r8	;
    5ffe:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    6002:	12 c3       	clrc			
    6004:	0a 10       	rrc	r10		;
    6006:	12 c3       	clrc			
    6008:	0a 10       	rrc	r10		;
    600a:	12 c3       	clrc			
    600c:	0a 10       	rrc	r10		;
    600e:	12 c3       	clrc			
    6010:	0a 10       	rrc	r10		;
    6012:	12 c3       	clrc			
    6014:	0a 10       	rrc	r10		;
    6016:	12 c3       	clrc			
    6018:	0a 10       	rrc	r10		;
    601a:	12 c3       	clrc			
    601c:	0a 10       	rrc	r10		;
    601e:	12 c3       	clrc			
    6020:	0a 10       	rrc	r10		;
    6022:	07 57       	rla	r7		;
    6024:	07 57       	rla	r7		;
    6026:	07 57       	rla	r7		;
    6028:	07 57       	rla	r7		;
    602a:	07 57       	rla	r7		;
    602c:	07 57       	rla	r7		;
    602e:	07 57       	rla	r7		;
    6030:	07 57       	rla	r7		;
    6032:	0a d7       	bis	r7,	r10	;
    6034:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    6038:	0f 5a       	add	r10,	r15	;
    603a:	08 64       	addc	r4,	r8	;
    603c:	81 48 2a 00 	mov	r8,	42(r1)	; 0x002a
    6040:	0c ef       	xor	r15,	r12	;
    6042:	0d e8       	xor	r8,	r13	;
    6044:	0a 4c       	mov	r12,	r10	;
    6046:	12 c3       	clrc			
    6048:	0a 10       	rrc	r10		;
    604a:	12 c3       	clrc			
    604c:	0a 10       	rrc	r10		;
    604e:	12 c3       	clrc			
    6050:	0a 10       	rrc	r10		;
    6052:	12 c3       	clrc			
    6054:	0a 10       	rrc	r10		;
    6056:	12 c3       	clrc			
    6058:	0a 10       	rrc	r10		;
    605a:	12 c3       	clrc			
    605c:	0a 10       	rrc	r10		;
    605e:	12 c3       	clrc			
    6060:	0a 10       	rrc	r10		;
    6062:	12 c3       	clrc			
    6064:	0a 10       	rrc	r10		;
    6066:	12 c3       	clrc			
    6068:	0a 10       	rrc	r10		;
    606a:	0e 4d       	mov	r13,	r14	;
    606c:	0e 5e       	rla	r14		;
    606e:	0e 5e       	rla	r14		;
    6070:	0e 5e       	rla	r14		;
    6072:	0e 5e       	rla	r14		;
    6074:	0e 5e       	rla	r14		;
    6076:	0e 5e       	rla	r14		;
    6078:	0e 5e       	rla	r14		;
    607a:	0a de       	bis	r14,	r10	;
    607c:	81 4a 36 00 	mov	r10,	54(r1)	; 0x0036
    6080:	12 c3       	clrc			
    6082:	0d 10       	rrc	r13		;
    6084:	12 c3       	clrc			
    6086:	0d 10       	rrc	r13		;
    6088:	12 c3       	clrc			
    608a:	0d 10       	rrc	r13		;
    608c:	12 c3       	clrc			
    608e:	0d 10       	rrc	r13		;
    6090:	12 c3       	clrc			
    6092:	0d 10       	rrc	r13		;
    6094:	12 c3       	clrc			
    6096:	0d 10       	rrc	r13		;
    6098:	12 c3       	clrc			
    609a:	0d 10       	rrc	r13		;
    609c:	12 c3       	clrc			
    609e:	0d 10       	rrc	r13		;
    60a0:	12 c3       	clrc			
    60a2:	0d 10       	rrc	r13		;
    60a4:	0c 5c       	rla	r12		;
    60a6:	0c 5c       	rla	r12		;
    60a8:	0c 5c       	rla	r12		;
    60aa:	0c 5c       	rla	r12		;
    60ac:	0c 5c       	rla	r12		;
    60ae:	0c 5c       	rla	r12		;
    60b0:	0c 5c       	rla	r12		;
    60b2:	0d dc       	bis	r12,	r13	;
    60b4:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    60b8:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    60bc:	16 51 02 00 	add	2(r1),	r6	;
    60c0:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    60c4:	1c 61 18 00 	addc	24(r1),	r12	;0x00018
    60c8:	04 4c       	mov	r12,	r4	;
    60ca:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    60ce:	0a ec       	xor	r12,	r10	;
    60d0:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    60d4:	0c e6       	xor	r6,	r12	;
    60d6:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    60da:	0e 5a       	add	r10,	r14	;
    60dc:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    60e0:	05 6c       	addc	r12,	r5	;
    60e2:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    60e6:	07 ee       	xor	r14,	r7	;
    60e8:	1d 41 28 00 	mov	40(r1),	r13	;0x00028
    60ec:	0d e5       	xor	r5,	r13	;
    60ee:	0b 47       	mov	r7,	r11	;
    60f0:	12 c3       	clrc			
    60f2:	0b 10       	rrc	r11		;
    60f4:	12 c3       	clrc			
    60f6:	0b 10       	rrc	r11		;
    60f8:	12 c3       	clrc			
    60fa:	0b 10       	rrc	r11		;
    60fc:	12 c3       	clrc			
    60fe:	0b 10       	rrc	r11		;
    6100:	08 4d       	mov	r13,	r8	;
    6102:	08 58       	rla	r8		;
    6104:	08 58       	rla	r8		;
    6106:	08 58       	rla	r8		;
    6108:	08 58       	rla	r8		;
    610a:	08 58       	rla	r8		;
    610c:	08 58       	rla	r8		;
    610e:	08 58       	rla	r8		;
    6110:	08 58       	rla	r8		;
    6112:	08 58       	rla	r8		;
    6114:	08 58       	rla	r8		;
    6116:	08 58       	rla	r8		;
    6118:	08 58       	rla	r8		;
    611a:	08 db       	bis	r11,	r8	;
    611c:	12 c3       	clrc			
    611e:	0d 10       	rrc	r13		;
    6120:	12 c3       	clrc			
    6122:	0d 10       	rrc	r13		;
    6124:	12 c3       	clrc			
    6126:	0d 10       	rrc	r13		;
    6128:	12 c3       	clrc			
    612a:	0d 10       	rrc	r13		;
    612c:	07 57       	rla	r7		;
    612e:	07 57       	rla	r7		;
    6130:	07 57       	rla	r7		;
    6132:	07 57       	rla	r7		;
    6134:	07 57       	rla	r7		;
    6136:	07 57       	rla	r7		;
    6138:	07 57       	rla	r7		;
    613a:	07 57       	rla	r7		;
    613c:	07 57       	rla	r7		;
    613e:	07 57       	rla	r7		;
    6140:	07 57       	rla	r7		;
    6142:	07 57       	rla	r7		;
    6144:	0d d7       	bis	r7,	r13	;
    6146:	06 5d       	add	r13,	r6	;
    6148:	81 46 02 00 	mov	r6,	2(r1)	;
    614c:	04 68       	addc	r8,	r4	;
    614e:	81 44 04 00 	mov	r4,	4(r1)	;
    6152:	07 46       	mov	r6,	r7	;
    6154:	07 ea       	xor	r10,	r7	;
    6156:	0c e4       	xor	r4,	r12	;
    6158:	04 47       	mov	r7,	r4	;
    615a:	12 c3       	clrc			
    615c:	04 10       	rrc	r4		;
    615e:	12 c3       	clrc			
    6160:	04 10       	rrc	r4		;
    6162:	12 c3       	clrc			
    6164:	04 10       	rrc	r4		;
    6166:	12 c3       	clrc			
    6168:	04 10       	rrc	r4		;
    616a:	12 c3       	clrc			
    616c:	04 10       	rrc	r4		;
    616e:	12 c3       	clrc			
    6170:	04 10       	rrc	r4		;
    6172:	12 c3       	clrc			
    6174:	04 10       	rrc	r4		;
    6176:	12 c3       	clrc			
    6178:	04 10       	rrc	r4		;
    617a:	0a 4c       	mov	r12,	r10	;
    617c:	0a 5a       	rla	r10		;
    617e:	0a 5a       	rla	r10		;
    6180:	0a 5a       	rla	r10		;
    6182:	0a 5a       	rla	r10		;
    6184:	0a 5a       	rla	r10		;
    6186:	0a 5a       	rla	r10		;
    6188:	0a 5a       	rla	r10		;
    618a:	0a 5a       	rla	r10		;
    618c:	04 da       	bis	r10,	r4	;
    618e:	12 c3       	clrc			
    6190:	0c 10       	rrc	r12		;
    6192:	12 c3       	clrc			
    6194:	0c 10       	rrc	r12		;
    6196:	12 c3       	clrc			
    6198:	0c 10       	rrc	r12		;
    619a:	12 c3       	clrc			
    619c:	0c 10       	rrc	r12		;
    619e:	12 c3       	clrc			
    61a0:	0c 10       	rrc	r12		;
    61a2:	12 c3       	clrc			
    61a4:	0c 10       	rrc	r12		;
    61a6:	12 c3       	clrc			
    61a8:	0c 10       	rrc	r12		;
    61aa:	12 c3       	clrc			
    61ac:	0c 10       	rrc	r12		;
    61ae:	0a 47       	mov	r7,	r10	;
    61b0:	0a 5a       	rla	r10		;
    61b2:	0a 5a       	rla	r10		;
    61b4:	0a 5a       	rla	r10		;
    61b6:	0a 5a       	rla	r10		;
    61b8:	0a 5a       	rla	r10		;
    61ba:	0a 5a       	rla	r10		;
    61bc:	0a 5a       	rla	r10		;
    61be:	0a 5a       	rla	r10		;
    61c0:	0c da       	bis	r10,	r12	;
    61c2:	0e 5c       	add	r12,	r14	;
    61c4:	05 64       	addc	r4,	r5	;
    61c6:	0d ee       	xor	r14,	r13	;
    61c8:	08 e5       	xor	r5,	r8	;
    61ca:	07 4d       	mov	r13,	r7	;
    61cc:	12 c3       	clrc			
    61ce:	07 10       	rrc	r7		;
    61d0:	12 c3       	clrc			
    61d2:	07 10       	rrc	r7		;
    61d4:	12 c3       	clrc			
    61d6:	07 10       	rrc	r7		;
    61d8:	12 c3       	clrc			
    61da:	07 10       	rrc	r7		;
    61dc:	12 c3       	clrc			
    61de:	07 10       	rrc	r7		;
    61e0:	12 c3       	clrc			
    61e2:	07 10       	rrc	r7		;
    61e4:	12 c3       	clrc			
    61e6:	07 10       	rrc	r7		;
    61e8:	12 c3       	clrc			
    61ea:	07 10       	rrc	r7		;
    61ec:	12 c3       	clrc			
    61ee:	07 10       	rrc	r7		;
    61f0:	0a 48       	mov	r8,	r10	;
    61f2:	0a 5a       	rla	r10		;
    61f4:	0a 5a       	rla	r10		;
    61f6:	0a 5a       	rla	r10		;
    61f8:	0a 5a       	rla	r10		;
    61fa:	0a 5a       	rla	r10		;
    61fc:	0a 5a       	rla	r10		;
    61fe:	0a 5a       	rla	r10		;
    6200:	07 da       	bis	r10,	r7	;
    6202:	81 47 18 00 	mov	r7,	24(r1)	; 0x0018
    6206:	12 c3       	clrc			
    6208:	08 10       	rrc	r8		;
    620a:	12 c3       	clrc			
    620c:	08 10       	rrc	r8		;
    620e:	12 c3       	clrc			
    6210:	08 10       	rrc	r8		;
    6212:	12 c3       	clrc			
    6214:	08 10       	rrc	r8		;
    6216:	12 c3       	clrc			
    6218:	08 10       	rrc	r8		;
    621a:	12 c3       	clrc			
    621c:	08 10       	rrc	r8		;
    621e:	12 c3       	clrc			
    6220:	08 10       	rrc	r8		;
    6222:	12 c3       	clrc			
    6224:	08 10       	rrc	r8		;
    6226:	12 c3       	clrc			
    6228:	08 10       	rrc	r8		;
    622a:	0d 5d       	rla	r13		;
    622c:	0d 5d       	rla	r13		;
    622e:	0d 5d       	rla	r13		;
    6230:	0d 5d       	rla	r13		;
    6232:	0d 5d       	rla	r13		;
    6234:	0d 5d       	rla	r13		;
    6236:	0d 5d       	rla	r13		;
    6238:	08 dd       	bis	r13,	r8	;
    623a:	81 48 10 00 	mov	r8,	16(r1)	; 0x0010
    623e:	16 41 08 00 	mov	8(r1),	r6	;
    6242:	16 51 12 00 	add	18(r1),	r6	;0x00012
    6246:	2b 41       	mov	@r1,	r11	;
    6248:	1b 61 48 00 	addc	72(r1),	r11	;0x00048
    624c:	0a 44       	mov	r4,	r10	;
    624e:	0a eb       	xor	r11,	r10	;
    6250:	0c e6       	xor	r6,	r12	;
    6252:	0f 5a       	add	r10,	r15	;
    6254:	14 41 2a 00 	mov	42(r1),	r4	;0x0002a
    6258:	04 6c       	addc	r12,	r4	;
    625a:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    625e:	0d ef       	xor	r15,	r13	;
    6260:	17 41 48 00 	mov	72(r1),	r7	;0x00048
    6264:	07 e4       	xor	r4,	r7	;
    6266:	08 4d       	mov	r13,	r8	;
    6268:	12 c3       	clrc			
    626a:	08 10       	rrc	r8		;
    626c:	12 c3       	clrc			
    626e:	08 10       	rrc	r8		;
    6270:	12 c3       	clrc			
    6272:	08 10       	rrc	r8		;
    6274:	12 c3       	clrc			
    6276:	08 10       	rrc	r8		;
    6278:	81 48 00 00 	mov	r8,	0(r1)	;
    627c:	08 47       	mov	r7,	r8	;
    627e:	08 58       	rla	r8		;
    6280:	08 58       	rla	r8		;
    6282:	08 58       	rla	r8		;
    6284:	08 58       	rla	r8		;
    6286:	08 58       	rla	r8		;
    6288:	08 58       	rla	r8		;
    628a:	08 58       	rla	r8		;
    628c:	08 58       	rla	r8		;
    628e:	08 58       	rla	r8		;
    6290:	08 58       	rla	r8		;
    6292:	08 58       	rla	r8		;
    6294:	08 58       	rla	r8		;
    6296:	28 d1       	bis	@r1,	r8	;
    6298:	12 c3       	clrc			
    629a:	07 10       	rrc	r7		;
    629c:	12 c3       	clrc			
    629e:	07 10       	rrc	r7		;
    62a0:	12 c3       	clrc			
    62a2:	07 10       	rrc	r7		;
    62a4:	12 c3       	clrc			
    62a6:	07 10       	rrc	r7		;
    62a8:	0d 5d       	rla	r13		;
    62aa:	0d 5d       	rla	r13		;
    62ac:	0d 5d       	rla	r13		;
    62ae:	0d 5d       	rla	r13		;
    62b0:	0d 5d       	rla	r13		;
    62b2:	0d 5d       	rla	r13		;
    62b4:	0d 5d       	rla	r13		;
    62b6:	0d 5d       	rla	r13		;
    62b8:	0d 5d       	rla	r13		;
    62ba:	0d 5d       	rla	r13		;
    62bc:	0d 5d       	rla	r13		;
    62be:	0d 5d       	rla	r13		;
    62c0:	07 dd       	bis	r13,	r7	;
    62c2:	06 57       	add	r7,	r6	;
    62c4:	81 46 08 00 	mov	r6,	8(r1)	;
    62c8:	0b 68       	addc	r8,	r11	;
    62ca:	81 4b 00 00 	mov	r11,	0(r1)	;
    62ce:	0a e6       	xor	r6,	r10	;
    62d0:	0c eb       	xor	r11,	r12	;
    62d2:	06 4a       	mov	r10,	r6	;
    62d4:	12 c3       	clrc			
    62d6:	06 10       	rrc	r6		;
    62d8:	12 c3       	clrc			
    62da:	06 10       	rrc	r6		;
    62dc:	12 c3       	clrc			
    62de:	06 10       	rrc	r6		;
    62e0:	12 c3       	clrc			
    62e2:	06 10       	rrc	r6		;
    62e4:	12 c3       	clrc			
    62e6:	06 10       	rrc	r6		;
    62e8:	12 c3       	clrc			
    62ea:	06 10       	rrc	r6		;
    62ec:	12 c3       	clrc			
    62ee:	06 10       	rrc	r6		;
    62f0:	12 c3       	clrc			
    62f2:	06 10       	rrc	r6		;
    62f4:	0d 4c       	mov	r12,	r13	;
    62f6:	0d 5d       	rla	r13		;
    62f8:	0d 5d       	rla	r13		;
    62fa:	0d 5d       	rla	r13		;
    62fc:	0d 5d       	rla	r13		;
    62fe:	0d 5d       	rla	r13		;
    6300:	0d 5d       	rla	r13		;
    6302:	0d 5d       	rla	r13		;
    6304:	0d 5d       	rla	r13		;
    6306:	06 dd       	bis	r13,	r6	;
    6308:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    630c:	12 c3       	clrc			
    630e:	0c 10       	rrc	r12		;
    6310:	12 c3       	clrc			
    6312:	0c 10       	rrc	r12		;
    6314:	12 c3       	clrc			
    6316:	0c 10       	rrc	r12		;
    6318:	12 c3       	clrc			
    631a:	0c 10       	rrc	r12		;
    631c:	12 c3       	clrc			
    631e:	0c 10       	rrc	r12		;
    6320:	12 c3       	clrc			
    6322:	0c 10       	rrc	r12		;
    6324:	12 c3       	clrc			
    6326:	0c 10       	rrc	r12		;
    6328:	12 c3       	clrc			
    632a:	0c 10       	rrc	r12		;
    632c:	0a 5a       	rla	r10		;
    632e:	0a 5a       	rla	r10		;
    6330:	0a 5a       	rla	r10		;
    6332:	0a 5a       	rla	r10		;
    6334:	0a 5a       	rla	r10		;
    6336:	0a 5a       	rla	r10		;
    6338:	0a 5a       	rla	r10		;
    633a:	0a 5a       	rla	r10		;
    633c:	0c da       	bis	r10,	r12	;
    633e:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    6342:	0f 5c       	add	r12,	r15	;
    6344:	81 4f 16 00 	mov	r15,	22(r1)	; 0x0016
    6348:	0a 46       	mov	r6,	r10	;
    634a:	0a 64       	addc	r4,	r10	;
    634c:	81 4a 34 00 	mov	r10,	52(r1)	; 0x0034
    6350:	07 ef       	xor	r15,	r7	;
    6352:	08 ea       	xor	r10,	r8	;
    6354:	0c 47       	mov	r7,	r12	;
    6356:	12 c3       	clrc			
    6358:	0c 10       	rrc	r12		;
    635a:	12 c3       	clrc			
    635c:	0c 10       	rrc	r12		;
    635e:	12 c3       	clrc			
    6360:	0c 10       	rrc	r12		;
    6362:	12 c3       	clrc			
    6364:	0c 10       	rrc	r12		;
    6366:	12 c3       	clrc			
    6368:	0c 10       	rrc	r12		;
    636a:	12 c3       	clrc			
    636c:	0c 10       	rrc	r12		;
    636e:	12 c3       	clrc			
    6370:	0c 10       	rrc	r12		;
    6372:	12 c3       	clrc			
    6374:	0c 10       	rrc	r12		;
    6376:	12 c3       	clrc			
    6378:	0c 10       	rrc	r12		;
    637a:	06 48       	mov	r8,	r6	;
    637c:	06 56       	rla	r6		;
    637e:	06 56       	rla	r6		;
    6380:	06 56       	rla	r6		;
    6382:	06 56       	rla	r6		;
    6384:	06 56       	rla	r6		;
    6386:	06 56       	rla	r6		;
    6388:	06 56       	rla	r6		;
    638a:	0c d6       	bis	r6,	r12	;
    638c:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012
    6390:	12 c3       	clrc			
    6392:	08 10       	rrc	r8		;
    6394:	12 c3       	clrc			
    6396:	08 10       	rrc	r8		;
    6398:	12 c3       	clrc			
    639a:	08 10       	rrc	r8		;
    639c:	12 c3       	clrc			
    639e:	08 10       	rrc	r8		;
    63a0:	12 c3       	clrc			
    63a2:	08 10       	rrc	r8		;
    63a4:	12 c3       	clrc			
    63a6:	08 10       	rrc	r8		;
    63a8:	12 c3       	clrc			
    63aa:	08 10       	rrc	r8		;
    63ac:	12 c3       	clrc			
    63ae:	08 10       	rrc	r8		;
    63b0:	12 c3       	clrc			
    63b2:	08 10       	rrc	r8		;
    63b4:	07 57       	rla	r7		;
    63b6:	07 57       	rla	r7		;
    63b8:	07 57       	rla	r7		;
    63ba:	07 57       	rla	r7		;
    63bc:	07 57       	rla	r7		;
    63be:	07 57       	rla	r7		;
    63c0:	07 57       	rla	r7		;
    63c2:	08 d7       	bis	r7,	r8	;
    63c4:	81 48 2a 00 	mov	r8,	42(r1)	; 0x002a
    63c8:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    63cc:	1f 51 14 00 	add	20(r1),	r15	;0x00014
    63d0:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    63d4:	17 61 36 00 	addc	54(r1),	r7	;0x00036
    63d8:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    63dc:	0d e7       	xor	r7,	r13	;
    63de:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    63e2:	08 ef       	xor	r15,	r8	;
    63e4:	0e 5d       	add	r13,	r14	;
    63e6:	05 68       	addc	r8,	r5	;
    63e8:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    63ec:	0c ee       	xor	r14,	r12	;
    63ee:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    63f2:	0a e5       	xor	r5,	r10	;
    63f4:	04 4c       	mov	r12,	r4	;
    63f6:	12 c3       	clrc			
    63f8:	04 10       	rrc	r4		;
    63fa:	12 c3       	clrc			
    63fc:	04 10       	rrc	r4		;
    63fe:	12 c3       	clrc			
    6400:	04 10       	rrc	r4		;
    6402:	12 c3       	clrc			
    6404:	04 10       	rrc	r4		;
    6406:	06 4a       	mov	r10,	r6	;
    6408:	06 56       	rla	r6		;
    640a:	06 56       	rla	r6		;
    640c:	06 56       	rla	r6		;
    640e:	06 56       	rla	r6		;
    6410:	06 56       	rla	r6		;
    6412:	06 56       	rla	r6		;
    6414:	06 56       	rla	r6		;
    6416:	06 56       	rla	r6		;
    6418:	06 56       	rla	r6		;
    641a:	06 56       	rla	r6		;
    641c:	06 56       	rla	r6		;
    641e:	06 56       	rla	r6		;
    6420:	06 d4       	bis	r4,	r6	;
    6422:	12 c3       	clrc			
    6424:	0a 10       	rrc	r10		;
    6426:	12 c3       	clrc			
    6428:	0a 10       	rrc	r10		;
    642a:	12 c3       	clrc			
    642c:	0a 10       	rrc	r10		;
    642e:	12 c3       	clrc			
    6430:	0a 10       	rrc	r10		;
    6432:	0c 5c       	rla	r12		;
    6434:	0c 5c       	rla	r12		;
    6436:	0c 5c       	rla	r12		;
    6438:	0c 5c       	rla	r12		;
    643a:	0c 5c       	rla	r12		;
    643c:	0c 5c       	rla	r12		;
    643e:	0c 5c       	rla	r12		;
    6440:	0c 5c       	rla	r12		;
    6442:	0c 5c       	rla	r12		;
    6444:	0c 5c       	rla	r12		;
    6446:	0c 5c       	rla	r12		;
    6448:	0c 5c       	rla	r12		;
    644a:	0c da       	bis	r10,	r12	;
    644c:	0f 5c       	add	r12,	r15	;
    644e:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    6452:	07 66       	addc	r6,	r7	;
    6454:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    6458:	0d ef       	xor	r15,	r13	;
    645a:	08 e7       	xor	r7,	r8	;
    645c:	0a 4d       	mov	r13,	r10	;
    645e:	12 c3       	clrc			
    6460:	0a 10       	rrc	r10		;
    6462:	12 c3       	clrc			
    6464:	0a 10       	rrc	r10		;
    6466:	12 c3       	clrc			
    6468:	0a 10       	rrc	r10		;
    646a:	12 c3       	clrc			
    646c:	0a 10       	rrc	r10		;
    646e:	12 c3       	clrc			
    6470:	0a 10       	rrc	r10		;
    6472:	12 c3       	clrc			
    6474:	0a 10       	rrc	r10		;
    6476:	12 c3       	clrc			
    6478:	0a 10       	rrc	r10		;
    647a:	12 c3       	clrc			
    647c:	0a 10       	rrc	r10		;
    647e:	0f 48       	mov	r8,	r15	;
    6480:	0f 5f       	rla	r15		;
    6482:	0f 5f       	rla	r15		;
    6484:	0f 5f       	rla	r15		;
    6486:	0f 5f       	rla	r15		;
    6488:	0f 5f       	rla	r15		;
    648a:	0f 5f       	rla	r15		;
    648c:	0f 5f       	rla	r15		;
    648e:	0f 5f       	rla	r15		;
    6490:	0a df       	bis	r15,	r10	;
    6492:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    6496:	12 c3       	clrc			
    6498:	08 10       	rrc	r8		;
    649a:	12 c3       	clrc			
    649c:	08 10       	rrc	r8		;
    649e:	12 c3       	clrc			
    64a0:	08 10       	rrc	r8		;
    64a2:	12 c3       	clrc			
    64a4:	08 10       	rrc	r8		;
    64a6:	12 c3       	clrc			
    64a8:	08 10       	rrc	r8		;
    64aa:	12 c3       	clrc			
    64ac:	08 10       	rrc	r8		;
    64ae:	12 c3       	clrc			
    64b0:	08 10       	rrc	r8		;
    64b2:	12 c3       	clrc			
    64b4:	08 10       	rrc	r8		;
    64b6:	0d 5d       	rla	r13		;
    64b8:	0d 5d       	rla	r13		;
    64ba:	0d 5d       	rla	r13		;
    64bc:	0d 5d       	rla	r13		;
    64be:	0d 5d       	rla	r13		;
    64c0:	0d 5d       	rla	r13		;
    64c2:	0d 5d       	rla	r13		;
    64c4:	0d 5d       	rla	r13		;
    64c6:	0b 48       	mov	r8,	r11	;
    64c8:	0b dd       	bis	r13,	r11	;
    64ca:	0e 5b       	add	r11,	r14	;
    64cc:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    64d0:	05 6a       	addc	r10,	r5	;
    64d2:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    64d6:	0c ee       	xor	r14,	r12	;
    64d8:	06 e5       	xor	r5,	r6	;
    64da:	0e 4c       	mov	r12,	r14	;
    64dc:	12 c3       	clrc			
    64de:	0e 10       	rrc	r14		;
    64e0:	12 c3       	clrc			
    64e2:	0e 10       	rrc	r14		;
    64e4:	12 c3       	clrc			
    64e6:	0e 10       	rrc	r14		;
    64e8:	12 c3       	clrc			
    64ea:	0e 10       	rrc	r14		;
    64ec:	12 c3       	clrc			
    64ee:	0e 10       	rrc	r14		;
    64f0:	12 c3       	clrc			
    64f2:	0e 10       	rrc	r14		;
    64f4:	12 c3       	clrc			
    64f6:	0e 10       	rrc	r14		;
    64f8:	12 c3       	clrc			
    64fa:	0e 10       	rrc	r14		;
    64fc:	12 c3       	clrc			
    64fe:	0e 10       	rrc	r14		;
    6500:	0d 46       	mov	r6,	r13	;
    6502:	0d 5d       	rla	r13		;
    6504:	0d 5d       	rla	r13		;
    6506:	0d 5d       	rla	r13		;
    6508:	0d 5d       	rla	r13		;
    650a:	0d 5d       	rla	r13		;
    650c:	0d 5d       	rla	r13		;
    650e:	0d 5d       	rla	r13		;
    6510:	0e dd       	bis	r13,	r14	;
    6512:	81 4e 36 00 	mov	r14,	54(r1)	; 0x0036
    6516:	12 c3       	clrc			
    6518:	06 10       	rrc	r6		;
    651a:	12 c3       	clrc			
    651c:	06 10       	rrc	r6		;
    651e:	12 c3       	clrc			
    6520:	06 10       	rrc	r6		;
    6522:	12 c3       	clrc			
    6524:	06 10       	rrc	r6		;
    6526:	12 c3       	clrc			
    6528:	06 10       	rrc	r6		;
    652a:	12 c3       	clrc			
    652c:	06 10       	rrc	r6		;
    652e:	12 c3       	clrc			
    6530:	06 10       	rrc	r6		;
    6532:	12 c3       	clrc			
    6534:	06 10       	rrc	r6		;
    6536:	12 c3       	clrc			
    6538:	06 10       	rrc	r6		;
    653a:	0c 5c       	rla	r12		;
    653c:	0c 5c       	rla	r12		;
    653e:	0c 5c       	rla	r12		;
    6540:	0c 5c       	rla	r12		;
    6542:	0c 5c       	rla	r12		;
    6544:	0c 5c       	rla	r12		;
    6546:	0c 5c       	rla	r12		;
    6548:	06 dc       	bis	r12,	r6	;
    654a:	81 46 14 00 	mov	r6,	20(r1)	; 0x0014
    654e:	18 41 06 00 	mov	6(r1),	r8	;
    6552:	18 51 10 00 	add	16(r1),	r8	;0x00010
    6556:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
    655a:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    655e:	16 41 3a 00 	mov	58(r1),	r6	;0x0003a
    6562:	06 ee       	xor	r14,	r6	;
    6564:	15 41 20 00 	mov	32(r1),	r5	;0x00020
    6568:	05 e8       	xor	r8,	r5	;
    656a:	1f 41 2e 00 	mov	46(r1),	r15	;0x0002e
    656e:	0f 56       	add	r6,	r15	;
    6570:	14 41 32 00 	mov	50(r1),	r4	;0x00032
    6574:	04 65       	addc	r5,	r4	;
    6576:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    657a:	0d ef       	xor	r15,	r13	;
    657c:	17 41 18 00 	mov	24(r1),	r7	;0x00018
    6580:	07 e4       	xor	r4,	r7	;
    6582:	0a 4d       	mov	r13,	r10	;
    6584:	12 c3       	clrc			
    6586:	0a 10       	rrc	r10		;
    6588:	12 c3       	clrc			
    658a:	0a 10       	rrc	r10		;
    658c:	12 c3       	clrc			
    658e:	0a 10       	rrc	r10		;
    6590:	12 c3       	clrc			
    6592:	0a 10       	rrc	r10		;
    6594:	0c 47       	mov	r7,	r12	;
    6596:	0c 5c       	rla	r12		;
    6598:	0c 5c       	rla	r12		;
    659a:	0c 5c       	rla	r12		;
    659c:	0c 5c       	rla	r12		;
    659e:	0c 5c       	rla	r12		;
    65a0:	0c 5c       	rla	r12		;
    65a2:	0c 5c       	rla	r12		;
    65a4:	0c 5c       	rla	r12		;
    65a6:	0c 5c       	rla	r12		;
    65a8:	0c 5c       	rla	r12		;
    65aa:	0c 5c       	rla	r12		;
    65ac:	0c 5c       	rla	r12		;
    65ae:	0c da       	bis	r10,	r12	;
    65b0:	12 c3       	clrc			
    65b2:	07 10       	rrc	r7		;
    65b4:	12 c3       	clrc			
    65b6:	07 10       	rrc	r7		;
    65b8:	12 c3       	clrc			
    65ba:	07 10       	rrc	r7		;
    65bc:	12 c3       	clrc			
    65be:	07 10       	rrc	r7		;
    65c0:	0d 5d       	rla	r13		;
    65c2:	0d 5d       	rla	r13		;
    65c4:	0d 5d       	rla	r13		;
    65c6:	0d 5d       	rla	r13		;
    65c8:	0d 5d       	rla	r13		;
    65ca:	0d 5d       	rla	r13		;
    65cc:	0d 5d       	rla	r13		;
    65ce:	0d 5d       	rla	r13		;
    65d0:	0d 5d       	rla	r13		;
    65d2:	0d 5d       	rla	r13		;
    65d4:	0d 5d       	rla	r13		;
    65d6:	0d 5d       	rla	r13		;
    65d8:	07 dd       	bis	r13,	r7	;
    65da:	08 57       	add	r7,	r8	;
    65dc:	81 48 06 00 	mov	r8,	6(r1)	;
    65e0:	0e 6c       	addc	r12,	r14	;
    65e2:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    65e6:	06 e8       	xor	r8,	r6	;
    65e8:	05 ee       	xor	r14,	r5	;
    65ea:	0e 46       	mov	r6,	r14	;
    65ec:	12 c3       	clrc			
    65ee:	0e 10       	rrc	r14		;
    65f0:	12 c3       	clrc			
    65f2:	0e 10       	rrc	r14		;
    65f4:	12 c3       	clrc			
    65f6:	0e 10       	rrc	r14		;
    65f8:	12 c3       	clrc			
    65fa:	0e 10       	rrc	r14		;
    65fc:	12 c3       	clrc			
    65fe:	0e 10       	rrc	r14		;
    6600:	12 c3       	clrc			
    6602:	0e 10       	rrc	r14		;
    6604:	12 c3       	clrc			
    6606:	0e 10       	rrc	r14		;
    6608:	12 c3       	clrc			
    660a:	0e 10       	rrc	r14		;
    660c:	0d 45       	mov	r5,	r13	;
    660e:	0d 5d       	rla	r13		;
    6610:	0d 5d       	rla	r13		;
    6612:	0d 5d       	rla	r13		;
    6614:	0d 5d       	rla	r13		;
    6616:	0d 5d       	rla	r13		;
    6618:	0d 5d       	rla	r13		;
    661a:	0d 5d       	rla	r13		;
    661c:	0d 5d       	rla	r13		;
    661e:	0e dd       	bis	r13,	r14	;
    6620:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    6624:	12 c3       	clrc			
    6626:	05 10       	rrc	r5		;
    6628:	12 c3       	clrc			
    662a:	05 10       	rrc	r5		;
    662c:	12 c3       	clrc			
    662e:	05 10       	rrc	r5		;
    6630:	12 c3       	clrc			
    6632:	05 10       	rrc	r5		;
    6634:	12 c3       	clrc			
    6636:	05 10       	rrc	r5		;
    6638:	12 c3       	clrc			
    663a:	05 10       	rrc	r5		;
    663c:	12 c3       	clrc			
    663e:	05 10       	rrc	r5		;
    6640:	12 c3       	clrc			
    6642:	05 10       	rrc	r5		;
    6644:	06 56       	rla	r6		;
    6646:	06 56       	rla	r6		;
    6648:	06 56       	rla	r6		;
    664a:	06 56       	rla	r6		;
    664c:	06 56       	rla	r6		;
    664e:	06 56       	rla	r6		;
    6650:	06 56       	rla	r6		;
    6652:	06 56       	rla	r6		;
    6654:	05 d6       	bis	r6,	r5	;
    6656:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    665a:	0f 55       	add	r5,	r15	;
    665c:	04 6e       	addc	r14,	r4	;
    665e:	07 ef       	xor	r15,	r7	;
    6660:	0c e4       	xor	r4,	r12	;
    6662:	0e 47       	mov	r7,	r14	;
    6664:	12 c3       	clrc			
    6666:	0e 10       	rrc	r14		;
    6668:	12 c3       	clrc			
    666a:	0e 10       	rrc	r14		;
    666c:	12 c3       	clrc			
    666e:	0e 10       	rrc	r14		;
    6670:	12 c3       	clrc			
    6672:	0e 10       	rrc	r14		;
    6674:	12 c3       	clrc			
    6676:	0e 10       	rrc	r14		;
    6678:	12 c3       	clrc			
    667a:	0e 10       	rrc	r14		;
    667c:	12 c3       	clrc			
    667e:	0e 10       	rrc	r14		;
    6680:	12 c3       	clrc			
    6682:	0e 10       	rrc	r14		;
    6684:	12 c3       	clrc			
    6686:	0e 10       	rrc	r14		;
    6688:	0d 4c       	mov	r12,	r13	;
    668a:	0d 5d       	rla	r13		;
    668c:	0d 5d       	rla	r13		;
    668e:	0d 5d       	rla	r13		;
    6690:	0d 5d       	rla	r13		;
    6692:	0d 5d       	rla	r13		;
    6694:	0d 5d       	rla	r13		;
    6696:	0d 5d       	rla	r13		;
    6698:	0e dd       	bis	r13,	r14	;
    669a:	81 4e 32 00 	mov	r14,	50(r1)	; 0x0032
    669e:	12 c3       	clrc			
    66a0:	0c 10       	rrc	r12		;
    66a2:	12 c3       	clrc			
    66a4:	0c 10       	rrc	r12		;
    66a6:	12 c3       	clrc			
    66a8:	0c 10       	rrc	r12		;
    66aa:	12 c3       	clrc			
    66ac:	0c 10       	rrc	r12		;
    66ae:	12 c3       	clrc			
    66b0:	0c 10       	rrc	r12		;
    66b2:	12 c3       	clrc			
    66b4:	0c 10       	rrc	r12		;
    66b6:	12 c3       	clrc			
    66b8:	0c 10       	rrc	r12		;
    66ba:	12 c3       	clrc			
    66bc:	0c 10       	rrc	r12		;
    66be:	12 c3       	clrc			
    66c0:	0c 10       	rrc	r12		;
    66c2:	07 57       	rla	r7		;
    66c4:	07 57       	rla	r7		;
    66c6:	07 57       	rla	r7		;
    66c8:	07 57       	rla	r7		;
    66ca:	07 57       	rla	r7		;
    66cc:	07 57       	rla	r7		;
    66ce:	07 57       	rla	r7		;
    66d0:	0c d7       	bis	r7,	r12	;
    66d2:	81 4c 2e 00 	mov	r12,	46(r1)	; 0x002e
    66d6:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    66da:	16 51 02 00 	add	2(r1),	r6	;
    66de:	1c 41 38 00 	mov	56(r1),	r12	;0x00038
    66e2:	1c 61 04 00 	addc	4(r1),	r12	;
    66e6:	81 4c 04 00 	mov	r12,	4(r1)	;
    66ea:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    66ee:	0a ec       	xor	r12,	r10	;
    66f0:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    66f4:	08 e6       	xor	r6,	r8	;
    66f6:	1e 41 2c 00 	mov	44(r1),	r14	;0x0002c
    66fa:	0e 5a       	add	r10,	r14	;
    66fc:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    6700:	05 68       	addc	r8,	r5	;
    6702:	17 41 26 00 	mov	38(r1),	r7	;0x00026
    6706:	07 ee       	xor	r14,	r7	;
    6708:	1d 41 38 00 	mov	56(r1),	r13	;0x00038
    670c:	0d e5       	xor	r5,	r13	;
    670e:	0c 47       	mov	r7,	r12	;
    6710:	12 c3       	clrc			
    6712:	0c 10       	rrc	r12		;
    6714:	12 c3       	clrc			
    6716:	0c 10       	rrc	r12		;
    6718:	12 c3       	clrc			
    671a:	0c 10       	rrc	r12		;
    671c:	12 c3       	clrc			
    671e:	0c 10       	rrc	r12		;
    6720:	81 4c 02 00 	mov	r12,	2(r1)	;
    6724:	0c 4d       	mov	r13,	r12	;
    6726:	0c 5c       	rla	r12		;
    6728:	0c 5c       	rla	r12		;
    672a:	0c 5c       	rla	r12		;
    672c:	0c 5c       	rla	r12		;
    672e:	0c 5c       	rla	r12		;
    6730:	0c 5c       	rla	r12		;
    6732:	0c 5c       	rla	r12		;
    6734:	0c 5c       	rla	r12		;
    6736:	0c 5c       	rla	r12		;
    6738:	0c 5c       	rla	r12		;
    673a:	0c 5c       	rla	r12		;
    673c:	0c 5c       	rla	r12		;
    673e:	1c d1 02 00 	bis	2(r1),	r12	;
    6742:	12 c3       	clrc			
    6744:	0d 10       	rrc	r13		;
    6746:	12 c3       	clrc			
    6748:	0d 10       	rrc	r13		;
    674a:	12 c3       	clrc			
    674c:	0d 10       	rrc	r13		;
    674e:	12 c3       	clrc			
    6750:	0d 10       	rrc	r13		;
    6752:	07 57       	rla	r7		;
    6754:	07 57       	rla	r7		;
    6756:	07 57       	rla	r7		;
    6758:	07 57       	rla	r7		;
    675a:	07 57       	rla	r7		;
    675c:	07 57       	rla	r7		;
    675e:	07 57       	rla	r7		;
    6760:	07 57       	rla	r7		;
    6762:	07 57       	rla	r7		;
    6764:	07 57       	rla	r7		;
    6766:	07 57       	rla	r7		;
    6768:	07 57       	rla	r7		;
    676a:	0d d7       	bis	r7,	r13	;
    676c:	06 5d       	add	r13,	r6	;
    676e:	81 46 02 00 	mov	r6,	2(r1)	;
    6772:	17 41 04 00 	mov	4(r1),	r7	;
    6776:	07 6c       	addc	r12,	r7	;
    6778:	81 47 04 00 	mov	r7,	4(r1)	;
    677c:	0a e6       	xor	r6,	r10	;
    677e:	08 e7       	xor	r7,	r8	;
    6780:	06 4a       	mov	r10,	r6	;
    6782:	12 c3       	clrc			
    6784:	06 10       	rrc	r6		;
    6786:	12 c3       	clrc			
    6788:	06 10       	rrc	r6		;
    678a:	12 c3       	clrc			
    678c:	06 10       	rrc	r6		;
    678e:	12 c3       	clrc			
    6790:	06 10       	rrc	r6		;
    6792:	12 c3       	clrc			
    6794:	06 10       	rrc	r6		;
    6796:	12 c3       	clrc			
    6798:	06 10       	rrc	r6		;
    679a:	12 c3       	clrc			
    679c:	06 10       	rrc	r6		;
    679e:	12 c3       	clrc			
    67a0:	06 10       	rrc	r6		;
    67a2:	07 48       	mov	r8,	r7	;
    67a4:	07 57       	rla	r7		;
    67a6:	07 57       	rla	r7		;
    67a8:	07 57       	rla	r7		;
    67aa:	07 57       	rla	r7		;
    67ac:	07 57       	rla	r7		;
    67ae:	07 57       	rla	r7		;
    67b0:	07 57       	rla	r7		;
    67b2:	07 57       	rla	r7		;
    67b4:	06 d7       	bis	r7,	r6	;
    67b6:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    67ba:	12 c3       	clrc			
    67bc:	08 10       	rrc	r8		;
    67be:	12 c3       	clrc			
    67c0:	08 10       	rrc	r8		;
    67c2:	12 c3       	clrc			
    67c4:	08 10       	rrc	r8		;
    67c6:	12 c3       	clrc			
    67c8:	08 10       	rrc	r8		;
    67ca:	12 c3       	clrc			
    67cc:	08 10       	rrc	r8		;
    67ce:	12 c3       	clrc			
    67d0:	08 10       	rrc	r8		;
    67d2:	12 c3       	clrc			
    67d4:	08 10       	rrc	r8		;
    67d6:	12 c3       	clrc			
    67d8:	08 10       	rrc	r8		;
    67da:	0a 5a       	rla	r10		;
    67dc:	0a 5a       	rla	r10		;
    67de:	0a 5a       	rla	r10		;
    67e0:	0a 5a       	rla	r10		;
    67e2:	0a 5a       	rla	r10		;
    67e4:	0a 5a       	rla	r10		;
    67e6:	0a 5a       	rla	r10		;
    67e8:	0a 5a       	rla	r10		;
    67ea:	08 da       	bis	r10,	r8	;
    67ec:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    67f0:	0e 58       	add	r8,	r14	;
    67f2:	05 66       	addc	r6,	r5	;
    67f4:	0d ee       	xor	r14,	r13	;
    67f6:	0c e5       	xor	r5,	r12	;
    67f8:	08 4d       	mov	r13,	r8	;
    67fa:	12 c3       	clrc			
    67fc:	08 10       	rrc	r8		;
    67fe:	12 c3       	clrc			
    6800:	08 10       	rrc	r8		;
    6802:	12 c3       	clrc			
    6804:	08 10       	rrc	r8		;
    6806:	12 c3       	clrc			
    6808:	08 10       	rrc	r8		;
    680a:	12 c3       	clrc			
    680c:	08 10       	rrc	r8		;
    680e:	12 c3       	clrc			
    6810:	08 10       	rrc	r8		;
    6812:	12 c3       	clrc			
    6814:	08 10       	rrc	r8		;
    6816:	12 c3       	clrc			
    6818:	08 10       	rrc	r8		;
    681a:	12 c3       	clrc			
    681c:	08 10       	rrc	r8		;
    681e:	0a 4c       	mov	r12,	r10	;
    6820:	0a 5a       	rla	r10		;
    6822:	0a 5a       	rla	r10		;
    6824:	0a 5a       	rla	r10		;
    6826:	0a 5a       	rla	r10		;
    6828:	0a 5a       	rla	r10		;
    682a:	0a 5a       	rla	r10		;
    682c:	0a 5a       	rla	r10		;
    682e:	0a d8       	bis	r8,	r10	;
    6830:	12 c3       	clrc			
    6832:	0c 10       	rrc	r12		;
    6834:	12 c3       	clrc			
    6836:	0c 10       	rrc	r12		;
    6838:	12 c3       	clrc			
    683a:	0c 10       	rrc	r12		;
    683c:	12 c3       	clrc			
    683e:	0c 10       	rrc	r12		;
    6840:	12 c3       	clrc			
    6842:	0c 10       	rrc	r12		;
    6844:	12 c3       	clrc			
    6846:	0c 10       	rrc	r12		;
    6848:	12 c3       	clrc			
    684a:	0c 10       	rrc	r12		;
    684c:	12 c3       	clrc			
    684e:	0c 10       	rrc	r12		;
    6850:	12 c3       	clrc			
    6852:	0c 10       	rrc	r12		;
    6854:	0d 5d       	rla	r13		;
    6856:	0d 5d       	rla	r13		;
    6858:	0d 5d       	rla	r13		;
    685a:	0d 5d       	rla	r13		;
    685c:	0d 5d       	rla	r13		;
    685e:	0d 5d       	rla	r13		;
    6860:	0d 5d       	rla	r13		;
    6862:	0c dd       	bis	r13,	r12	;
    6864:	16 41 08 00 	mov	8(r1),	r6	;
    6868:	06 5c       	add	r12,	r6	;
    686a:	28 41       	mov	@r1,	r8	;
    686c:	08 6a       	addc	r10,	r8	;
    686e:	81 48 00 00 	mov	r8,	0(r1)	;
    6872:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    6876:	28 e1       	xor	@r1,	r8	;
    6878:	07 4b       	mov	r11,	r7	;
    687a:	07 e6       	xor	r6,	r7	;
    687c:	0f 58       	add	r8,	r15	;
    687e:	04 67       	addc	r7,	r4	;
    6880:	0c ef       	xor	r15,	r12	;
    6882:	0d 4a       	mov	r10,	r13	;
    6884:	0d e4       	xor	r4,	r13	;
    6886:	0b 4c       	mov	r12,	r11	;
    6888:	12 c3       	clrc			
    688a:	0b 10       	rrc	r11		;
    688c:	12 c3       	clrc			
    688e:	0b 10       	rrc	r11		;
    6890:	12 c3       	clrc			
    6892:	0b 10       	rrc	r11		;
    6894:	12 c3       	clrc			
    6896:	0b 10       	rrc	r11		;
    6898:	0a 4d       	mov	r13,	r10	;
    689a:	0a 5a       	rla	r10		;
    689c:	0a 5a       	rla	r10		;
    689e:	0a 5a       	rla	r10		;
    68a0:	0a 5a       	rla	r10		;
    68a2:	0a 5a       	rla	r10		;
    68a4:	0a 5a       	rla	r10		;
    68a6:	0a 5a       	rla	r10		;
    68a8:	0a 5a       	rla	r10		;
    68aa:	0a 5a       	rla	r10		;
    68ac:	0a 5a       	rla	r10		;
    68ae:	0a 5a       	rla	r10		;
    68b0:	0a 5a       	rla	r10		;
    68b2:	0b da       	bis	r10,	r11	;
    68b4:	0a 4d       	mov	r13,	r10	;
    68b6:	12 c3       	clrc			
    68b8:	0a 10       	rrc	r10		;
    68ba:	12 c3       	clrc			
    68bc:	0a 10       	rrc	r10		;
    68be:	12 c3       	clrc			
    68c0:	0a 10       	rrc	r10		;
    68c2:	12 c3       	clrc			
    68c4:	0a 10       	rrc	r10		;
    68c6:	0c 5c       	rla	r12		;
    68c8:	0c 5c       	rla	r12		;
    68ca:	0c 5c       	rla	r12		;
    68cc:	0c 5c       	rla	r12		;
    68ce:	0c 5c       	rla	r12		;
    68d0:	0c 5c       	rla	r12		;
    68d2:	0c 5c       	rla	r12		;
    68d4:	0c 5c       	rla	r12		;
    68d6:	0c 5c       	rla	r12		;
    68d8:	0c 5c       	rla	r12		;
    68da:	0c 5c       	rla	r12		;
    68dc:	0c 5c       	rla	r12		;
    68de:	0c da       	bis	r10,	r12	;
    68e0:	06 5c       	add	r12,	r6	;
    68e2:	81 46 08 00 	mov	r6,	8(r1)	;
    68e6:	2a 41       	mov	@r1,	r10	;
    68e8:	0a 6b       	addc	r11,	r10	;
    68ea:	81 4a 00 00 	mov	r10,	0(r1)	;
    68ee:	08 e6       	xor	r6,	r8	;
    68f0:	07 ea       	xor	r10,	r7	;
    68f2:	0a 48       	mov	r8,	r10	;
    68f4:	12 c3       	clrc			
    68f6:	0a 10       	rrc	r10		;
    68f8:	12 c3       	clrc			
    68fa:	0a 10       	rrc	r10		;
    68fc:	12 c3       	clrc			
    68fe:	0a 10       	rrc	r10		;
    6900:	12 c3       	clrc			
    6902:	0a 10       	rrc	r10		;
    6904:	12 c3       	clrc			
    6906:	0a 10       	rrc	r10		;
    6908:	12 c3       	clrc			
    690a:	0a 10       	rrc	r10		;
    690c:	12 c3       	clrc			
    690e:	0a 10       	rrc	r10		;
    6910:	12 c3       	clrc			
    6912:	0a 10       	rrc	r10		;
    6914:	0d 47       	mov	r7,	r13	;
    6916:	0d 5d       	rla	r13		;
    6918:	0d 5d       	rla	r13		;
    691a:	0d 5d       	rla	r13		;
    691c:	0d 5d       	rla	r13		;
    691e:	0d 5d       	rla	r13		;
    6920:	0d 5d       	rla	r13		;
    6922:	0d 5d       	rla	r13		;
    6924:	0d 5d       	rla	r13		;
    6926:	0a dd       	bis	r13,	r10	;
    6928:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    692c:	12 c3       	clrc			
    692e:	07 10       	rrc	r7		;
    6930:	12 c3       	clrc			
    6932:	07 10       	rrc	r7		;
    6934:	12 c3       	clrc			
    6936:	07 10       	rrc	r7		;
    6938:	12 c3       	clrc			
    693a:	07 10       	rrc	r7		;
    693c:	12 c3       	clrc			
    693e:	07 10       	rrc	r7		;
    6940:	12 c3       	clrc			
    6942:	07 10       	rrc	r7		;
    6944:	12 c3       	clrc			
    6946:	07 10       	rrc	r7		;
    6948:	12 c3       	clrc			
    694a:	07 10       	rrc	r7		;
    694c:	08 58       	rla	r8		;
    694e:	08 58       	rla	r8		;
    6950:	08 58       	rla	r8		;
    6952:	08 58       	rla	r8		;
    6954:	08 58       	rla	r8		;
    6956:	08 58       	rla	r8		;
    6958:	08 58       	rla	r8		;
    695a:	08 58       	rla	r8		;
    695c:	07 d8       	bis	r8,	r7	;
    695e:	81 47 26 00 	mov	r7,	38(r1)	; 0x0026
    6962:	0f 57       	add	r7,	r15	;
    6964:	81 4f 20 00 	mov	r15,	32(r1)	; 0x0020
    6968:	0a 64       	addc	r4,	r10	;
    696a:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    696e:	0c ef       	xor	r15,	r12	;
    6970:	0b ea       	xor	r10,	r11	;
    6972:	0f 4c       	mov	r12,	r15	;
    6974:	12 c3       	clrc			
    6976:	0f 10       	rrc	r15		;
    6978:	12 c3       	clrc			
    697a:	0f 10       	rrc	r15		;
    697c:	12 c3       	clrc			
    697e:	0f 10       	rrc	r15		;
    6980:	12 c3       	clrc			
    6982:	0f 10       	rrc	r15		;
    6984:	12 c3       	clrc			
    6986:	0f 10       	rrc	r15		;
    6988:	12 c3       	clrc			
    698a:	0f 10       	rrc	r15		;
    698c:	12 c3       	clrc			
    698e:	0f 10       	rrc	r15		;
    6990:	12 c3       	clrc			
    6992:	0f 10       	rrc	r15		;
    6994:	12 c3       	clrc			
    6996:	0f 10       	rrc	r15		;
    6998:	0d 4b       	mov	r11,	r13	;
    699a:	0d 5d       	rla	r13		;
    699c:	0d 5d       	rla	r13		;
    699e:	0d 5d       	rla	r13		;
    69a0:	0d 5d       	rla	r13		;
    69a2:	0d 5d       	rla	r13		;
    69a4:	0d 5d       	rla	r13		;
    69a6:	0d 5d       	rla	r13		;
    69a8:	0f dd       	bis	r13,	r15	;
    69aa:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    69ae:	12 c3       	clrc			
    69b0:	0b 10       	rrc	r11		;
    69b2:	12 c3       	clrc			
    69b4:	0b 10       	rrc	r11		;
    69b6:	12 c3       	clrc			
    69b8:	0b 10       	rrc	r11		;
    69ba:	12 c3       	clrc			
    69bc:	0b 10       	rrc	r11		;
    69be:	12 c3       	clrc			
    69c0:	0b 10       	rrc	r11		;
    69c2:	12 c3       	clrc			
    69c4:	0b 10       	rrc	r11		;
    69c6:	12 c3       	clrc			
    69c8:	0b 10       	rrc	r11		;
    69ca:	12 c3       	clrc			
    69cc:	0b 10       	rrc	r11		;
    69ce:	12 c3       	clrc			
    69d0:	0b 10       	rrc	r11		;
    69d2:	0c 5c       	rla	r12		;
    69d4:	0c 5c       	rla	r12		;
    69d6:	0c 5c       	rla	r12		;
    69d8:	0c 5c       	rla	r12		;
    69da:	0c 5c       	rla	r12		;
    69dc:	0c 5c       	rla	r12		;
    69de:	0c 5c       	rla	r12		;
    69e0:	0b dc       	bis	r12,	r11	;
    69e2:	81 4b 2c 00 	mov	r11,	44(r1)	; 0x002c
    69e6:	1f 41 2a 00 	mov	42(r1),	r15	;0x0002a
    69ea:	1f 51 0a 00 	add	10(r1),	r15	;0x0000a
    69ee:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    69f2:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    69f6:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    69fa:	0c e7       	xor	r7,	r12	;
    69fc:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    6a00:	0a ef       	xor	r15,	r10	;
    6a02:	0e 5c       	add	r12,	r14	;
    6a04:	05 6a       	addc	r10,	r5	;
    6a06:	18 41 2a 00 	mov	42(r1),	r8	;0x0002a
    6a0a:	08 ee       	xor	r14,	r8	;
    6a0c:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    6a10:	06 e5       	xor	r5,	r6	;
    6a12:	04 48       	mov	r8,	r4	;
    6a14:	12 c3       	clrc			
    6a16:	04 10       	rrc	r4		;
    6a18:	12 c3       	clrc			
    6a1a:	04 10       	rrc	r4		;
    6a1c:	12 c3       	clrc			
    6a1e:	04 10       	rrc	r4		;
    6a20:	12 c3       	clrc			
    6a22:	04 10       	rrc	r4		;
    6a24:	0d 46       	mov	r6,	r13	;
    6a26:	0d 5d       	rla	r13		;
    6a28:	0d 5d       	rla	r13		;
    6a2a:	0d 5d       	rla	r13		;
    6a2c:	0d 5d       	rla	r13		;
    6a2e:	0d 5d       	rla	r13		;
    6a30:	0d 5d       	rla	r13		;
    6a32:	0d 5d       	rla	r13		;
    6a34:	0d 5d       	rla	r13		;
    6a36:	0d 5d       	rla	r13		;
    6a38:	0d 5d       	rla	r13		;
    6a3a:	0d 5d       	rla	r13		;
    6a3c:	0d 5d       	rla	r13		;
    6a3e:	04 dd       	bis	r13,	r4	;
    6a40:	12 c3       	clrc			
    6a42:	06 10       	rrc	r6		;
    6a44:	12 c3       	clrc			
    6a46:	06 10       	rrc	r6		;
    6a48:	12 c3       	clrc			
    6a4a:	06 10       	rrc	r6		;
    6a4c:	12 c3       	clrc			
    6a4e:	06 10       	rrc	r6		;
    6a50:	08 58       	rla	r8		;
    6a52:	08 58       	rla	r8		;
    6a54:	08 58       	rla	r8		;
    6a56:	08 58       	rla	r8		;
    6a58:	08 58       	rla	r8		;
    6a5a:	08 58       	rla	r8		;
    6a5c:	08 58       	rla	r8		;
    6a5e:	08 58       	rla	r8		;
    6a60:	08 58       	rla	r8		;
    6a62:	08 58       	rla	r8		;
    6a64:	08 58       	rla	r8		;
    6a66:	08 58       	rla	r8		;
    6a68:	06 d8       	bis	r8,	r6	;
    6a6a:	0f 56       	add	r6,	r15	;
    6a6c:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    6a70:	07 64       	addc	r4,	r7	;
    6a72:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    6a76:	0c ef       	xor	r15,	r12	;
    6a78:	0a e7       	xor	r7,	r10	;
    6a7a:	0f 4c       	mov	r12,	r15	;
    6a7c:	12 c3       	clrc			
    6a7e:	0f 10       	rrc	r15		;
    6a80:	12 c3       	clrc			
    6a82:	0f 10       	rrc	r15		;
    6a84:	12 c3       	clrc			
    6a86:	0f 10       	rrc	r15		;
    6a88:	12 c3       	clrc			
    6a8a:	0f 10       	rrc	r15		;
    6a8c:	12 c3       	clrc			
    6a8e:	0f 10       	rrc	r15		;
    6a90:	12 c3       	clrc			
    6a92:	0f 10       	rrc	r15		;
    6a94:	12 c3       	clrc			
    6a96:	0f 10       	rrc	r15		;
    6a98:	12 c3       	clrc			
    6a9a:	0f 10       	rrc	r15		;
    6a9c:	0d 4a       	mov	r10,	r13	;
    6a9e:	0d 5d       	rla	r13		;
    6aa0:	0d 5d       	rla	r13		;
    6aa2:	0d 5d       	rla	r13		;
    6aa4:	0d 5d       	rla	r13		;
    6aa6:	0d 5d       	rla	r13		;
    6aa8:	0d 5d       	rla	r13		;
    6aaa:	0d 5d       	rla	r13		;
    6aac:	0d 5d       	rla	r13		;
    6aae:	0f dd       	bis	r13,	r15	;
    6ab0:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    6ab4:	12 c3       	clrc			
    6ab6:	0a 10       	rrc	r10		;
    6ab8:	12 c3       	clrc			
    6aba:	0a 10       	rrc	r10		;
    6abc:	12 c3       	clrc			
    6abe:	0a 10       	rrc	r10		;
    6ac0:	12 c3       	clrc			
    6ac2:	0a 10       	rrc	r10		;
    6ac4:	12 c3       	clrc			
    6ac6:	0a 10       	rrc	r10		;
    6ac8:	12 c3       	clrc			
    6aca:	0a 10       	rrc	r10		;
    6acc:	12 c3       	clrc			
    6ace:	0a 10       	rrc	r10		;
    6ad0:	12 c3       	clrc			
    6ad2:	0a 10       	rrc	r10		;
    6ad4:	0c 5c       	rla	r12		;
    6ad6:	0c 5c       	rla	r12		;
    6ad8:	0c 5c       	rla	r12		;
    6ada:	0c 5c       	rla	r12		;
    6adc:	0c 5c       	rla	r12		;
    6ade:	0c 5c       	rla	r12		;
    6ae0:	0c 5c       	rla	r12		;
    6ae2:	0c 5c       	rla	r12		;
    6ae4:	0a dc       	bis	r12,	r10	;
    6ae6:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    6aea:	0e 5a       	add	r10,	r14	;
    6aec:	81 4e 2a 00 	mov	r14,	42(r1)	; 0x002a
    6af0:	05 6f       	addc	r15,	r5	;
    6af2:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    6af6:	06 ee       	xor	r14,	r6	;
    6af8:	04 e5       	xor	r5,	r4	;
    6afa:	0c 46       	mov	r6,	r12	;
    6afc:	12 c3       	clrc			
    6afe:	0c 10       	rrc	r12		;
    6b00:	12 c3       	clrc			
    6b02:	0c 10       	rrc	r12		;
    6b04:	12 c3       	clrc			
    6b06:	0c 10       	rrc	r12		;
    6b08:	12 c3       	clrc			
    6b0a:	0c 10       	rrc	r12		;
    6b0c:	12 c3       	clrc			
    6b0e:	0c 10       	rrc	r12		;
    6b10:	12 c3       	clrc			
    6b12:	0c 10       	rrc	r12		;
    6b14:	12 c3       	clrc			
    6b16:	0c 10       	rrc	r12		;
    6b18:	12 c3       	clrc			
    6b1a:	0c 10       	rrc	r12		;
    6b1c:	12 c3       	clrc			
    6b1e:	0c 10       	rrc	r12		;
    6b20:	07 44       	mov	r4,	r7	;
    6b22:	07 57       	rla	r7		;
    6b24:	07 57       	rla	r7		;
    6b26:	07 57       	rla	r7		;
    6b28:	07 57       	rla	r7		;
    6b2a:	07 57       	rla	r7		;
    6b2c:	07 57       	rla	r7		;
    6b2e:	07 57       	rla	r7		;
    6b30:	0c d7       	bis	r7,	r12	;
    6b32:	81 4c 3e 00 	mov	r12,	62(r1)	; 0x003e
    6b36:	12 c3       	clrc			
    6b38:	04 10       	rrc	r4		;
    6b3a:	12 c3       	clrc			
    6b3c:	04 10       	rrc	r4		;
    6b3e:	12 c3       	clrc			
    6b40:	04 10       	rrc	r4		;
    6b42:	12 c3       	clrc			
    6b44:	04 10       	rrc	r4		;
    6b46:	12 c3       	clrc			
    6b48:	04 10       	rrc	r4		;
    6b4a:	12 c3       	clrc			
    6b4c:	04 10       	rrc	r4		;
    6b4e:	12 c3       	clrc			
    6b50:	04 10       	rrc	r4		;
    6b52:	12 c3       	clrc			
    6b54:	04 10       	rrc	r4		;
    6b56:	12 c3       	clrc			
    6b58:	04 10       	rrc	r4		;
    6b5a:	06 56       	rla	r6		;
    6b5c:	06 56       	rla	r6		;
    6b5e:	06 56       	rla	r6		;
    6b60:	06 56       	rla	r6		;
    6b62:	06 56       	rla	r6		;
    6b64:	06 56       	rla	r6		;
    6b66:	06 56       	rla	r6		;
    6b68:	06 d4       	bis	r4,	r6	;
    6b6a:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    6b6e:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    6b72:	18 51 06 00 	add	6(r1),	r8	;
    6b76:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    6b7a:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    6b7e:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    6b82:	07 ee       	xor	r14,	r7	;
    6b84:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    6b88:	0a e8       	xor	r8,	r10	;
    6b8a:	1f 41 16 00 	mov	22(r1),	r15	;0x00016
    6b8e:	0f 57       	add	r7,	r15	;
    6b90:	14 41 34 00 	mov	52(r1),	r4	;0x00034
    6b94:	04 6a       	addc	r10,	r4	;
    6b96:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    6b9a:	06 ef       	xor	r15,	r6	;
    6b9c:	1c 41 36 00 	mov	54(r1),	r12	;0x00036
    6ba0:	0c e4       	xor	r4,	r12	;
    6ba2:	05 46       	mov	r6,	r5	;
    6ba4:	12 c3       	clrc			
    6ba6:	05 10       	rrc	r5		;
    6ba8:	12 c3       	clrc			
    6baa:	05 10       	rrc	r5		;
    6bac:	12 c3       	clrc			
    6bae:	05 10       	rrc	r5		;
    6bb0:	12 c3       	clrc			
    6bb2:	05 10       	rrc	r5		;
    6bb4:	0d 4c       	mov	r12,	r13	;
    6bb6:	0d 5d       	rla	r13		;
    6bb8:	0d 5d       	rla	r13		;
    6bba:	0d 5d       	rla	r13		;
    6bbc:	0d 5d       	rla	r13		;
    6bbe:	0d 5d       	rla	r13		;
    6bc0:	0d 5d       	rla	r13		;
    6bc2:	0d 5d       	rla	r13		;
    6bc4:	0d 5d       	rla	r13		;
    6bc6:	0d 5d       	rla	r13		;
    6bc8:	0d 5d       	rla	r13		;
    6bca:	0d 5d       	rla	r13		;
    6bcc:	0d 5d       	rla	r13		;
    6bce:	0d d5       	bis	r5,	r13	;
    6bd0:	12 c3       	clrc			
    6bd2:	0c 10       	rrc	r12		;
    6bd4:	12 c3       	clrc			
    6bd6:	0c 10       	rrc	r12		;
    6bd8:	12 c3       	clrc			
    6bda:	0c 10       	rrc	r12		;
    6bdc:	12 c3       	clrc			
    6bde:	0c 10       	rrc	r12		;
    6be0:	06 56       	rla	r6		;
    6be2:	06 56       	rla	r6		;
    6be4:	06 56       	rla	r6		;
    6be6:	06 56       	rla	r6		;
    6be8:	06 56       	rla	r6		;
    6bea:	06 56       	rla	r6		;
    6bec:	06 56       	rla	r6		;
    6bee:	06 56       	rla	r6		;
    6bf0:	06 56       	rla	r6		;
    6bf2:	06 56       	rla	r6		;
    6bf4:	06 56       	rla	r6		;
    6bf6:	06 56       	rla	r6		;
    6bf8:	0c d6       	bis	r6,	r12	;
    6bfa:	08 5c       	add	r12,	r8	;
    6bfc:	81 48 06 00 	mov	r8,	6(r1)	;
    6c00:	0e 6d       	addc	r13,	r14	;
    6c02:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    6c06:	07 e8       	xor	r8,	r7	;
    6c08:	0a ee       	xor	r14,	r10	;
    6c0a:	08 47       	mov	r7,	r8	;
    6c0c:	12 c3       	clrc			
    6c0e:	08 10       	rrc	r8		;
    6c10:	12 c3       	clrc			
    6c12:	08 10       	rrc	r8		;
    6c14:	12 c3       	clrc			
    6c16:	08 10       	rrc	r8		;
    6c18:	12 c3       	clrc			
    6c1a:	08 10       	rrc	r8		;
    6c1c:	12 c3       	clrc			
    6c1e:	08 10       	rrc	r8		;
    6c20:	12 c3       	clrc			
    6c22:	08 10       	rrc	r8		;
    6c24:	12 c3       	clrc			
    6c26:	08 10       	rrc	r8		;
    6c28:	12 c3       	clrc			
    6c2a:	08 10       	rrc	r8		;
    6c2c:	0e 4a       	mov	r10,	r14	;
    6c2e:	0e 5e       	rla	r14		;
    6c30:	0e 5e       	rla	r14		;
    6c32:	0e 5e       	rla	r14		;
    6c34:	0e 5e       	rla	r14		;
    6c36:	0e 5e       	rla	r14		;
    6c38:	0e 5e       	rla	r14		;
    6c3a:	0e 5e       	rla	r14		;
    6c3c:	0e 5e       	rla	r14		;
    6c3e:	08 de       	bis	r14,	r8	;
    6c40:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    6c44:	12 c3       	clrc			
    6c46:	0a 10       	rrc	r10		;
    6c48:	12 c3       	clrc			
    6c4a:	0a 10       	rrc	r10		;
    6c4c:	12 c3       	clrc			
    6c4e:	0a 10       	rrc	r10		;
    6c50:	12 c3       	clrc			
    6c52:	0a 10       	rrc	r10		;
    6c54:	12 c3       	clrc			
    6c56:	0a 10       	rrc	r10		;
    6c58:	12 c3       	clrc			
    6c5a:	0a 10       	rrc	r10		;
    6c5c:	12 c3       	clrc			
    6c5e:	0a 10       	rrc	r10		;
    6c60:	12 c3       	clrc			
    6c62:	0a 10       	rrc	r10		;
    6c64:	07 57       	rla	r7		;
    6c66:	07 57       	rla	r7		;
    6c68:	07 57       	rla	r7		;
    6c6a:	07 57       	rla	r7		;
    6c6c:	07 57       	rla	r7		;
    6c6e:	07 57       	rla	r7		;
    6c70:	07 57       	rla	r7		;
    6c72:	07 57       	rla	r7		;
    6c74:	0a d7       	bis	r7,	r10	;
    6c76:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    6c7a:	0f 5a       	add	r10,	r15	;
    6c7c:	08 64       	addc	r4,	r8	;
    6c7e:	81 48 16 00 	mov	r8,	22(r1)	; 0x0016
    6c82:	0c ef       	xor	r15,	r12	;
    6c84:	0d e8       	xor	r8,	r13	;
    6c86:	0a 4c       	mov	r12,	r10	;
    6c88:	12 c3       	clrc			
    6c8a:	0a 10       	rrc	r10		;
    6c8c:	12 c3       	clrc			
    6c8e:	0a 10       	rrc	r10		;
    6c90:	12 c3       	clrc			
    6c92:	0a 10       	rrc	r10		;
    6c94:	12 c3       	clrc			
    6c96:	0a 10       	rrc	r10		;
    6c98:	12 c3       	clrc			
    6c9a:	0a 10       	rrc	r10		;
    6c9c:	12 c3       	clrc			
    6c9e:	0a 10       	rrc	r10		;
    6ca0:	12 c3       	clrc			
    6ca2:	0a 10       	rrc	r10		;
    6ca4:	12 c3       	clrc			
    6ca6:	0a 10       	rrc	r10		;
    6ca8:	12 c3       	clrc			
    6caa:	0a 10       	rrc	r10		;
    6cac:	0e 4d       	mov	r13,	r14	;
    6cae:	0e 5e       	rla	r14		;
    6cb0:	0e 5e       	rla	r14		;
    6cb2:	0e 5e       	rla	r14		;
    6cb4:	0e 5e       	rla	r14		;
    6cb6:	0e 5e       	rla	r14		;
    6cb8:	0e 5e       	rla	r14		;
    6cba:	0e 5e       	rla	r14		;
    6cbc:	0a de       	bis	r14,	r10	;
    6cbe:	81 4a 34 00 	mov	r10,	52(r1)	; 0x0034
    6cc2:	12 c3       	clrc			
    6cc4:	0d 10       	rrc	r13		;
    6cc6:	12 c3       	clrc			
    6cc8:	0d 10       	rrc	r13		;
    6cca:	12 c3       	clrc			
    6ccc:	0d 10       	rrc	r13		;
    6cce:	12 c3       	clrc			
    6cd0:	0d 10       	rrc	r13		;
    6cd2:	12 c3       	clrc			
    6cd4:	0d 10       	rrc	r13		;
    6cd6:	12 c3       	clrc			
    6cd8:	0d 10       	rrc	r13		;
    6cda:	12 c3       	clrc			
    6cdc:	0d 10       	rrc	r13		;
    6cde:	12 c3       	clrc			
    6ce0:	0d 10       	rrc	r13		;
    6ce2:	12 c3       	clrc			
    6ce4:	0d 10       	rrc	r13		;
    6ce6:	0c 5c       	rla	r12		;
    6ce8:	0c 5c       	rla	r12		;
    6cea:	0c 5c       	rla	r12		;
    6cec:	0c 5c       	rla	r12		;
    6cee:	0c 5c       	rla	r12		;
    6cf0:	0c 5c       	rla	r12		;
    6cf2:	0c 5c       	rla	r12		;
    6cf4:	0d dc       	bis	r12,	r13	;
    6cf6:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    6cfa:	16 41 2e 00 	mov	46(r1),	r6	;0x0002e
    6cfe:	16 51 02 00 	add	2(r1),	r6	;
    6d02:	1c 41 32 00 	mov	50(r1),	r12	;0x00032
    6d06:	1c 61 04 00 	addc	4(r1),	r12	;
    6d0a:	04 4c       	mov	r12,	r4	;
    6d0c:	1a 41 28 00 	mov	40(r1),	r10	;0x00028
    6d10:	0a ec       	xor	r12,	r10	;
    6d12:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    6d16:	0c e6       	xor	r6,	r12	;
    6d18:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    6d1c:	0e 5a       	add	r10,	r14	;
    6d1e:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    6d22:	05 6c       	addc	r12,	r5	;
    6d24:	17 41 2e 00 	mov	46(r1),	r7	;0x0002e
    6d28:	07 ee       	xor	r14,	r7	;
    6d2a:	1d 41 32 00 	mov	50(r1),	r13	;0x00032
    6d2e:	0d e5       	xor	r5,	r13	;
    6d30:	0b 47       	mov	r7,	r11	;
    6d32:	12 c3       	clrc			
    6d34:	0b 10       	rrc	r11		;
    6d36:	12 c3       	clrc			
    6d38:	0b 10       	rrc	r11		;
    6d3a:	12 c3       	clrc			
    6d3c:	0b 10       	rrc	r11		;
    6d3e:	12 c3       	clrc			
    6d40:	0b 10       	rrc	r11		;
    6d42:	08 4d       	mov	r13,	r8	;
    6d44:	08 58       	rla	r8		;
    6d46:	08 58       	rla	r8		;
    6d48:	08 58       	rla	r8		;
    6d4a:	08 58       	rla	r8		;
    6d4c:	08 58       	rla	r8		;
    6d4e:	08 58       	rla	r8		;
    6d50:	08 58       	rla	r8		;
    6d52:	08 58       	rla	r8		;
    6d54:	08 58       	rla	r8		;
    6d56:	08 58       	rla	r8		;
    6d58:	08 58       	rla	r8		;
    6d5a:	08 58       	rla	r8		;
    6d5c:	08 db       	bis	r11,	r8	;
    6d5e:	12 c3       	clrc			
    6d60:	0d 10       	rrc	r13		;
    6d62:	12 c3       	clrc			
    6d64:	0d 10       	rrc	r13		;
    6d66:	12 c3       	clrc			
    6d68:	0d 10       	rrc	r13		;
    6d6a:	12 c3       	clrc			
    6d6c:	0d 10       	rrc	r13		;
    6d6e:	07 57       	rla	r7		;
    6d70:	07 57       	rla	r7		;
    6d72:	07 57       	rla	r7		;
    6d74:	07 57       	rla	r7		;
    6d76:	07 57       	rla	r7		;
    6d78:	07 57       	rla	r7		;
    6d7a:	07 57       	rla	r7		;
    6d7c:	07 57       	rla	r7		;
    6d7e:	07 57       	rla	r7		;
    6d80:	07 57       	rla	r7		;
    6d82:	07 57       	rla	r7		;
    6d84:	07 57       	rla	r7		;
    6d86:	0d d7       	bis	r7,	r13	;
    6d88:	06 5d       	add	r13,	r6	;
    6d8a:	81 46 02 00 	mov	r6,	2(r1)	;
    6d8e:	04 68       	addc	r8,	r4	;
    6d90:	81 44 04 00 	mov	r4,	4(r1)	;
    6d94:	07 46       	mov	r6,	r7	;
    6d96:	07 ea       	xor	r10,	r7	;
    6d98:	0c e4       	xor	r4,	r12	;
    6d9a:	04 47       	mov	r7,	r4	;
    6d9c:	12 c3       	clrc			
    6d9e:	04 10       	rrc	r4		;
    6da0:	12 c3       	clrc			
    6da2:	04 10       	rrc	r4		;
    6da4:	12 c3       	clrc			
    6da6:	04 10       	rrc	r4		;
    6da8:	12 c3       	clrc			
    6daa:	04 10       	rrc	r4		;
    6dac:	12 c3       	clrc			
    6dae:	04 10       	rrc	r4		;
    6db0:	12 c3       	clrc			
    6db2:	04 10       	rrc	r4		;
    6db4:	12 c3       	clrc			
    6db6:	04 10       	rrc	r4		;
    6db8:	12 c3       	clrc			
    6dba:	04 10       	rrc	r4		;
    6dbc:	0a 4c       	mov	r12,	r10	;
    6dbe:	0a 5a       	rla	r10		;
    6dc0:	0a 5a       	rla	r10		;
    6dc2:	0a 5a       	rla	r10		;
    6dc4:	0a 5a       	rla	r10		;
    6dc6:	0a 5a       	rla	r10		;
    6dc8:	0a 5a       	rla	r10		;
    6dca:	0a 5a       	rla	r10		;
    6dcc:	0a 5a       	rla	r10		;
    6dce:	04 da       	bis	r10,	r4	;
    6dd0:	12 c3       	clrc			
    6dd2:	0c 10       	rrc	r12		;
    6dd4:	12 c3       	clrc			
    6dd6:	0c 10       	rrc	r12		;
    6dd8:	12 c3       	clrc			
    6dda:	0c 10       	rrc	r12		;
    6ddc:	12 c3       	clrc			
    6dde:	0c 10       	rrc	r12		;
    6de0:	12 c3       	clrc			
    6de2:	0c 10       	rrc	r12		;
    6de4:	12 c3       	clrc			
    6de6:	0c 10       	rrc	r12		;
    6de8:	12 c3       	clrc			
    6dea:	0c 10       	rrc	r12		;
    6dec:	12 c3       	clrc			
    6dee:	0c 10       	rrc	r12		;
    6df0:	0a 47       	mov	r7,	r10	;
    6df2:	0a 5a       	rla	r10		;
    6df4:	0a 5a       	rla	r10		;
    6df6:	0a 5a       	rla	r10		;
    6df8:	0a 5a       	rla	r10		;
    6dfa:	0a 5a       	rla	r10		;
    6dfc:	0a 5a       	rla	r10		;
    6dfe:	0a 5a       	rla	r10		;
    6e00:	0a 5a       	rla	r10		;
    6e02:	0c da       	bis	r10,	r12	;
    6e04:	0e 5c       	add	r12,	r14	;
    6e06:	05 64       	addc	r4,	r5	;
    6e08:	0d ee       	xor	r14,	r13	;
    6e0a:	08 e5       	xor	r5,	r8	;
    6e0c:	07 4d       	mov	r13,	r7	;
    6e0e:	12 c3       	clrc			
    6e10:	07 10       	rrc	r7		;
    6e12:	12 c3       	clrc			
    6e14:	07 10       	rrc	r7		;
    6e16:	12 c3       	clrc			
    6e18:	07 10       	rrc	r7		;
    6e1a:	12 c3       	clrc			
    6e1c:	07 10       	rrc	r7		;
    6e1e:	12 c3       	clrc			
    6e20:	07 10       	rrc	r7		;
    6e22:	12 c3       	clrc			
    6e24:	07 10       	rrc	r7		;
    6e26:	12 c3       	clrc			
    6e28:	07 10       	rrc	r7		;
    6e2a:	12 c3       	clrc			
    6e2c:	07 10       	rrc	r7		;
    6e2e:	12 c3       	clrc			
    6e30:	07 10       	rrc	r7		;
    6e32:	0a 48       	mov	r8,	r10	;
    6e34:	0a 5a       	rla	r10		;
    6e36:	0a 5a       	rla	r10		;
    6e38:	0a 5a       	rla	r10		;
    6e3a:	0a 5a       	rla	r10		;
    6e3c:	0a 5a       	rla	r10		;
    6e3e:	0a 5a       	rla	r10		;
    6e40:	0a 5a       	rla	r10		;
    6e42:	07 da       	bis	r10,	r7	;
    6e44:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    6e48:	12 c3       	clrc			
    6e4a:	08 10       	rrc	r8		;
    6e4c:	12 c3       	clrc			
    6e4e:	08 10       	rrc	r8		;
    6e50:	12 c3       	clrc			
    6e52:	08 10       	rrc	r8		;
    6e54:	12 c3       	clrc			
    6e56:	08 10       	rrc	r8		;
    6e58:	12 c3       	clrc			
    6e5a:	08 10       	rrc	r8		;
    6e5c:	12 c3       	clrc			
    6e5e:	08 10       	rrc	r8		;
    6e60:	12 c3       	clrc			
    6e62:	08 10       	rrc	r8		;
    6e64:	12 c3       	clrc			
    6e66:	08 10       	rrc	r8		;
    6e68:	12 c3       	clrc			
    6e6a:	08 10       	rrc	r8		;
    6e6c:	0d 5d       	rla	r13		;
    6e6e:	0d 5d       	rla	r13		;
    6e70:	0d 5d       	rla	r13		;
    6e72:	0d 5d       	rla	r13		;
    6e74:	0d 5d       	rla	r13		;
    6e76:	0d 5d       	rla	r13		;
    6e78:	0d 5d       	rla	r13		;
    6e7a:	08 dd       	bis	r13,	r8	;
    6e7c:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    6e80:	16 41 08 00 	mov	8(r1),	r6	;
    6e84:	16 51 12 00 	add	18(r1),	r6	;0x00012
    6e88:	2b 41       	mov	@r1,	r11	;
    6e8a:	1b 61 3e 00 	addc	62(r1),	r11	;0x0003e
    6e8e:	0a 44       	mov	r4,	r10	;
    6e90:	0a eb       	xor	r11,	r10	;
    6e92:	0c e6       	xor	r6,	r12	;
    6e94:	0f 5a       	add	r10,	r15	;
    6e96:	14 41 16 00 	mov	22(r1),	r4	;0x00016
    6e9a:	04 6c       	addc	r12,	r4	;
    6e9c:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    6ea0:	0d ef       	xor	r15,	r13	;
    6ea2:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    6ea6:	07 e4       	xor	r4,	r7	;
    6ea8:	08 4d       	mov	r13,	r8	;
    6eaa:	12 c3       	clrc			
    6eac:	08 10       	rrc	r8		;
    6eae:	12 c3       	clrc			
    6eb0:	08 10       	rrc	r8		;
    6eb2:	12 c3       	clrc			
    6eb4:	08 10       	rrc	r8		;
    6eb6:	12 c3       	clrc			
    6eb8:	08 10       	rrc	r8		;
    6eba:	81 48 00 00 	mov	r8,	0(r1)	;
    6ebe:	08 47       	mov	r7,	r8	;
    6ec0:	08 58       	rla	r8		;
    6ec2:	08 58       	rla	r8		;
    6ec4:	08 58       	rla	r8		;
    6ec6:	08 58       	rla	r8		;
    6ec8:	08 58       	rla	r8		;
    6eca:	08 58       	rla	r8		;
    6ecc:	08 58       	rla	r8		;
    6ece:	08 58       	rla	r8		;
    6ed0:	08 58       	rla	r8		;
    6ed2:	08 58       	rla	r8		;
    6ed4:	08 58       	rla	r8		;
    6ed6:	08 58       	rla	r8		;
    6ed8:	28 d1       	bis	@r1,	r8	;
    6eda:	12 c3       	clrc			
    6edc:	07 10       	rrc	r7		;
    6ede:	12 c3       	clrc			
    6ee0:	07 10       	rrc	r7		;
    6ee2:	12 c3       	clrc			
    6ee4:	07 10       	rrc	r7		;
    6ee6:	12 c3       	clrc			
    6ee8:	07 10       	rrc	r7		;
    6eea:	0d 5d       	rla	r13		;
    6eec:	0d 5d       	rla	r13		;
    6eee:	0d 5d       	rla	r13		;
    6ef0:	0d 5d       	rla	r13		;
    6ef2:	0d 5d       	rla	r13		;
    6ef4:	0d 5d       	rla	r13		;
    6ef6:	0d 5d       	rla	r13		;
    6ef8:	0d 5d       	rla	r13		;
    6efa:	0d 5d       	rla	r13		;
    6efc:	0d 5d       	rla	r13		;
    6efe:	0d 5d       	rla	r13		;
    6f00:	0d 5d       	rla	r13		;
    6f02:	07 dd       	bis	r13,	r7	;
    6f04:	06 57       	add	r7,	r6	;
    6f06:	81 46 08 00 	mov	r6,	8(r1)	;
    6f0a:	0b 68       	addc	r8,	r11	;
    6f0c:	81 4b 00 00 	mov	r11,	0(r1)	;
    6f10:	0a e6       	xor	r6,	r10	;
    6f12:	0c eb       	xor	r11,	r12	;
    6f14:	06 4a       	mov	r10,	r6	;
    6f16:	12 c3       	clrc			
    6f18:	06 10       	rrc	r6		;
    6f1a:	12 c3       	clrc			
    6f1c:	06 10       	rrc	r6		;
    6f1e:	12 c3       	clrc			
    6f20:	06 10       	rrc	r6		;
    6f22:	12 c3       	clrc			
    6f24:	06 10       	rrc	r6		;
    6f26:	12 c3       	clrc			
    6f28:	06 10       	rrc	r6		;
    6f2a:	12 c3       	clrc			
    6f2c:	06 10       	rrc	r6		;
    6f2e:	12 c3       	clrc			
    6f30:	06 10       	rrc	r6		;
    6f32:	12 c3       	clrc			
    6f34:	06 10       	rrc	r6		;
    6f36:	0d 4c       	mov	r12,	r13	;
    6f38:	0d 5d       	rla	r13		;
    6f3a:	0d 5d       	rla	r13		;
    6f3c:	0d 5d       	rla	r13		;
    6f3e:	0d 5d       	rla	r13		;
    6f40:	0d 5d       	rla	r13		;
    6f42:	0d 5d       	rla	r13		;
    6f44:	0d 5d       	rla	r13		;
    6f46:	0d 5d       	rla	r13		;
    6f48:	06 dd       	bis	r13,	r6	;
    6f4a:	81 46 32 00 	mov	r6,	50(r1)	; 0x0032
    6f4e:	12 c3       	clrc			
    6f50:	0c 10       	rrc	r12		;
    6f52:	12 c3       	clrc			
    6f54:	0c 10       	rrc	r12		;
    6f56:	12 c3       	clrc			
    6f58:	0c 10       	rrc	r12		;
    6f5a:	12 c3       	clrc			
    6f5c:	0c 10       	rrc	r12		;
    6f5e:	12 c3       	clrc			
    6f60:	0c 10       	rrc	r12		;
    6f62:	12 c3       	clrc			
    6f64:	0c 10       	rrc	r12		;
    6f66:	12 c3       	clrc			
    6f68:	0c 10       	rrc	r12		;
    6f6a:	12 c3       	clrc			
    6f6c:	0c 10       	rrc	r12		;
    6f6e:	0a 5a       	rla	r10		;
    6f70:	0a 5a       	rla	r10		;
    6f72:	0a 5a       	rla	r10		;
    6f74:	0a 5a       	rla	r10		;
    6f76:	0a 5a       	rla	r10		;
    6f78:	0a 5a       	rla	r10		;
    6f7a:	0a 5a       	rla	r10		;
    6f7c:	0a 5a       	rla	r10		;
    6f7e:	0c da       	bis	r10,	r12	;
    6f80:	81 4c 2e 00 	mov	r12,	46(r1)	; 0x002e
    6f84:	0f 5c       	add	r12,	r15	;
    6f86:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    6f8a:	0a 46       	mov	r6,	r10	;
    6f8c:	0a 64       	addc	r4,	r10	;
    6f8e:	81 4a 30 00 	mov	r10,	48(r1)	; 0x0030
    6f92:	07 ef       	xor	r15,	r7	;
    6f94:	08 ea       	xor	r10,	r8	;
    6f96:	0c 47       	mov	r7,	r12	;
    6f98:	12 c3       	clrc			
    6f9a:	0c 10       	rrc	r12		;
    6f9c:	12 c3       	clrc			
    6f9e:	0c 10       	rrc	r12		;
    6fa0:	12 c3       	clrc			
    6fa2:	0c 10       	rrc	r12		;
    6fa4:	12 c3       	clrc			
    6fa6:	0c 10       	rrc	r12		;
    6fa8:	12 c3       	clrc			
    6faa:	0c 10       	rrc	r12		;
    6fac:	12 c3       	clrc			
    6fae:	0c 10       	rrc	r12		;
    6fb0:	12 c3       	clrc			
    6fb2:	0c 10       	rrc	r12		;
    6fb4:	12 c3       	clrc			
    6fb6:	0c 10       	rrc	r12		;
    6fb8:	12 c3       	clrc			
    6fba:	0c 10       	rrc	r12		;
    6fbc:	06 48       	mov	r8,	r6	;
    6fbe:	06 56       	rla	r6		;
    6fc0:	06 56       	rla	r6		;
    6fc2:	06 56       	rla	r6		;
    6fc4:	06 56       	rla	r6		;
    6fc6:	06 56       	rla	r6		;
    6fc8:	06 56       	rla	r6		;
    6fca:	06 56       	rla	r6		;
    6fcc:	0c d6       	bis	r6,	r12	;
    6fce:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012
    6fd2:	12 c3       	clrc			
    6fd4:	08 10       	rrc	r8		;
    6fd6:	12 c3       	clrc			
    6fd8:	08 10       	rrc	r8		;
    6fda:	12 c3       	clrc			
    6fdc:	08 10       	rrc	r8		;
    6fde:	12 c3       	clrc			
    6fe0:	08 10       	rrc	r8		;
    6fe2:	12 c3       	clrc			
    6fe4:	08 10       	rrc	r8		;
    6fe6:	12 c3       	clrc			
    6fe8:	08 10       	rrc	r8		;
    6fea:	12 c3       	clrc			
    6fec:	08 10       	rrc	r8		;
    6fee:	12 c3       	clrc			
    6ff0:	08 10       	rrc	r8		;
    6ff2:	12 c3       	clrc			
    6ff4:	08 10       	rrc	r8		;
    6ff6:	07 57       	rla	r7		;
    6ff8:	07 57       	rla	r7		;
    6ffa:	07 57       	rla	r7		;
    6ffc:	07 57       	rla	r7		;
    6ffe:	07 57       	rla	r7		;
    7000:	07 57       	rla	r7		;
    7002:	07 57       	rla	r7		;
    7004:	08 d7       	bis	r7,	r8	;
    7006:	81 48 16 00 	mov	r8,	22(r1)	; 0x0016
    700a:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    700e:	1f 51 14 00 	add	20(r1),	r15	;0x00014
    7012:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    7016:	17 61 34 00 	addc	52(r1),	r7	;0x00034
    701a:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    701e:	0d e7       	xor	r7,	r13	;
    7020:	18 41 26 00 	mov	38(r1),	r8	;0x00026
    7024:	08 ef       	xor	r15,	r8	;
    7026:	0e 5d       	add	r13,	r14	;
    7028:	05 68       	addc	r8,	r5	;
    702a:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    702e:	0c ee       	xor	r14,	r12	;
    7030:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    7034:	0a e5       	xor	r5,	r10	;
    7036:	04 4c       	mov	r12,	r4	;
    7038:	12 c3       	clrc			
    703a:	04 10       	rrc	r4		;
    703c:	12 c3       	clrc			
    703e:	04 10       	rrc	r4		;
    7040:	12 c3       	clrc			
    7042:	04 10       	rrc	r4		;
    7044:	12 c3       	clrc			
    7046:	04 10       	rrc	r4		;
    7048:	06 4a       	mov	r10,	r6	;
    704a:	06 56       	rla	r6		;
    704c:	06 56       	rla	r6		;
    704e:	06 56       	rla	r6		;
    7050:	06 56       	rla	r6		;
    7052:	06 56       	rla	r6		;
    7054:	06 56       	rla	r6		;
    7056:	06 56       	rla	r6		;
    7058:	06 56       	rla	r6		;
    705a:	06 56       	rla	r6		;
    705c:	06 56       	rla	r6		;
    705e:	06 56       	rla	r6		;
    7060:	06 56       	rla	r6		;
    7062:	06 d4       	bis	r4,	r6	;
    7064:	12 c3       	clrc			
    7066:	0a 10       	rrc	r10		;
    7068:	12 c3       	clrc			
    706a:	0a 10       	rrc	r10		;
    706c:	12 c3       	clrc			
    706e:	0a 10       	rrc	r10		;
    7070:	12 c3       	clrc			
    7072:	0a 10       	rrc	r10		;
    7074:	0c 5c       	rla	r12		;
    7076:	0c 5c       	rla	r12		;
    7078:	0c 5c       	rla	r12		;
    707a:	0c 5c       	rla	r12		;
    707c:	0c 5c       	rla	r12		;
    707e:	0c 5c       	rla	r12		;
    7080:	0c 5c       	rla	r12		;
    7082:	0c 5c       	rla	r12		;
    7084:	0c 5c       	rla	r12		;
    7086:	0c 5c       	rla	r12		;
    7088:	0c 5c       	rla	r12		;
    708a:	0c 5c       	rla	r12		;
    708c:	0c da       	bis	r10,	r12	;
    708e:	0f 5c       	add	r12,	r15	;
    7090:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    7094:	07 66       	addc	r6,	r7	;
    7096:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    709a:	0d ef       	xor	r15,	r13	;
    709c:	08 e7       	xor	r7,	r8	;
    709e:	0a 4d       	mov	r13,	r10	;
    70a0:	12 c3       	clrc			
    70a2:	0a 10       	rrc	r10		;
    70a4:	12 c3       	clrc			
    70a6:	0a 10       	rrc	r10		;
    70a8:	12 c3       	clrc			
    70aa:	0a 10       	rrc	r10		;
    70ac:	12 c3       	clrc			
    70ae:	0a 10       	rrc	r10		;
    70b0:	12 c3       	clrc			
    70b2:	0a 10       	rrc	r10		;
    70b4:	12 c3       	clrc			
    70b6:	0a 10       	rrc	r10		;
    70b8:	12 c3       	clrc			
    70ba:	0a 10       	rrc	r10		;
    70bc:	12 c3       	clrc			
    70be:	0a 10       	rrc	r10		;
    70c0:	0f 48       	mov	r8,	r15	;
    70c2:	0f 5f       	rla	r15		;
    70c4:	0f 5f       	rla	r15		;
    70c6:	0f 5f       	rla	r15		;
    70c8:	0f 5f       	rla	r15		;
    70ca:	0f 5f       	rla	r15		;
    70cc:	0f 5f       	rla	r15		;
    70ce:	0f 5f       	rla	r15		;
    70d0:	0f 5f       	rla	r15		;
    70d2:	0a df       	bis	r15,	r10	;
    70d4:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    70d8:	12 c3       	clrc			
    70da:	08 10       	rrc	r8		;
    70dc:	12 c3       	clrc			
    70de:	08 10       	rrc	r8		;
    70e0:	12 c3       	clrc			
    70e2:	08 10       	rrc	r8		;
    70e4:	12 c3       	clrc			
    70e6:	08 10       	rrc	r8		;
    70e8:	12 c3       	clrc			
    70ea:	08 10       	rrc	r8		;
    70ec:	12 c3       	clrc			
    70ee:	08 10       	rrc	r8		;
    70f0:	12 c3       	clrc			
    70f2:	08 10       	rrc	r8		;
    70f4:	12 c3       	clrc			
    70f6:	08 10       	rrc	r8		;
    70f8:	0d 5d       	rla	r13		;
    70fa:	0d 5d       	rla	r13		;
    70fc:	0d 5d       	rla	r13		;
    70fe:	0d 5d       	rla	r13		;
    7100:	0d 5d       	rla	r13		;
    7102:	0d 5d       	rla	r13		;
    7104:	0d 5d       	rla	r13		;
    7106:	0d 5d       	rla	r13		;
    7108:	0b 48       	mov	r8,	r11	;
    710a:	0b dd       	bis	r13,	r11	;
    710c:	0e 5b       	add	r11,	r14	;
    710e:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    7112:	05 6a       	addc	r10,	r5	;
    7114:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    7118:	0c ee       	xor	r14,	r12	;
    711a:	06 e5       	xor	r5,	r6	;
    711c:	0e 4c       	mov	r12,	r14	;
    711e:	12 c3       	clrc			
    7120:	0e 10       	rrc	r14		;
    7122:	12 c3       	clrc			
    7124:	0e 10       	rrc	r14		;
    7126:	12 c3       	clrc			
    7128:	0e 10       	rrc	r14		;
    712a:	12 c3       	clrc			
    712c:	0e 10       	rrc	r14		;
    712e:	12 c3       	clrc			
    7130:	0e 10       	rrc	r14		;
    7132:	12 c3       	clrc			
    7134:	0e 10       	rrc	r14		;
    7136:	12 c3       	clrc			
    7138:	0e 10       	rrc	r14		;
    713a:	12 c3       	clrc			
    713c:	0e 10       	rrc	r14		;
    713e:	12 c3       	clrc			
    7140:	0e 10       	rrc	r14		;
    7142:	0d 46       	mov	r6,	r13	;
    7144:	0d 5d       	rla	r13		;
    7146:	0d 5d       	rla	r13		;
    7148:	0d 5d       	rla	r13		;
    714a:	0d 5d       	rla	r13		;
    714c:	0d 5d       	rla	r13		;
    714e:	0d 5d       	rla	r13		;
    7150:	0d 5d       	rla	r13		;
    7152:	0e dd       	bis	r13,	r14	;
    7154:	81 4e 36 00 	mov	r14,	54(r1)	; 0x0036
    7158:	12 c3       	clrc			
    715a:	06 10       	rrc	r6		;
    715c:	12 c3       	clrc			
    715e:	06 10       	rrc	r6		;
    7160:	12 c3       	clrc			
    7162:	06 10       	rrc	r6		;
    7164:	12 c3       	clrc			
    7166:	06 10       	rrc	r6		;
    7168:	12 c3       	clrc			
    716a:	06 10       	rrc	r6		;
    716c:	12 c3       	clrc			
    716e:	06 10       	rrc	r6		;
    7170:	12 c3       	clrc			
    7172:	06 10       	rrc	r6		;
    7174:	12 c3       	clrc			
    7176:	06 10       	rrc	r6		;
    7178:	12 c3       	clrc			
    717a:	06 10       	rrc	r6		;
    717c:	0c 5c       	rla	r12		;
    717e:	0c 5c       	rla	r12		;
    7180:	0c 5c       	rla	r12		;
    7182:	0c 5c       	rla	r12		;
    7184:	0c 5c       	rla	r12		;
    7186:	0c 5c       	rla	r12		;
    7188:	0c 5c       	rla	r12		;
    718a:	06 dc       	bis	r12,	r6	;
    718c:	81 46 14 00 	mov	r6,	20(r1)	; 0x0014
    7190:	18 41 06 00 	mov	6(r1),	r8	;
    7194:	18 51 0e 00 	add	14(r1),	r8	;0x0000e
    7198:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    719c:	1e 61 28 00 	addc	40(r1),	r14	;0x00028
    71a0:	16 41 1c 00 	mov	28(r1),	r6	;0x0001c
    71a4:	06 ee       	xor	r14,	r6	;
    71a6:	15 41 10 00 	mov	16(r1),	r5	;0x00010
    71aa:	05 e8       	xor	r8,	r5	;
    71ac:	1f 41 20 00 	mov	32(r1),	r15	;0x00020
    71b0:	0f 56       	add	r6,	r15	;
    71b2:	14 41 38 00 	mov	56(r1),	r4	;0x00038
    71b6:	04 65       	addc	r5,	r4	;
    71b8:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    71bc:	0d ef       	xor	r15,	r13	;
    71be:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    71c2:	07 e4       	xor	r4,	r7	;
    71c4:	0a 4d       	mov	r13,	r10	;
    71c6:	12 c3       	clrc			
    71c8:	0a 10       	rrc	r10		;
    71ca:	12 c3       	clrc			
    71cc:	0a 10       	rrc	r10		;
    71ce:	12 c3       	clrc			
    71d0:	0a 10       	rrc	r10		;
    71d2:	12 c3       	clrc			
    71d4:	0a 10       	rrc	r10		;
    71d6:	0c 47       	mov	r7,	r12	;
    71d8:	0c 5c       	rla	r12		;
    71da:	0c 5c       	rla	r12		;
    71dc:	0c 5c       	rla	r12		;
    71de:	0c 5c       	rla	r12		;
    71e0:	0c 5c       	rla	r12		;
    71e2:	0c 5c       	rla	r12		;
    71e4:	0c 5c       	rla	r12		;
    71e6:	0c 5c       	rla	r12		;
    71e8:	0c 5c       	rla	r12		;
    71ea:	0c 5c       	rla	r12		;
    71ec:	0c 5c       	rla	r12		;
    71ee:	0c 5c       	rla	r12		;
    71f0:	0c da       	bis	r10,	r12	;
    71f2:	12 c3       	clrc			
    71f4:	07 10       	rrc	r7		;
    71f6:	12 c3       	clrc			
    71f8:	07 10       	rrc	r7		;
    71fa:	12 c3       	clrc			
    71fc:	07 10       	rrc	r7		;
    71fe:	12 c3       	clrc			
    7200:	07 10       	rrc	r7		;
    7202:	0d 5d       	rla	r13		;
    7204:	0d 5d       	rla	r13		;
    7206:	0d 5d       	rla	r13		;
    7208:	0d 5d       	rla	r13		;
    720a:	0d 5d       	rla	r13		;
    720c:	0d 5d       	rla	r13		;
    720e:	0d 5d       	rla	r13		;
    7210:	0d 5d       	rla	r13		;
    7212:	0d 5d       	rla	r13		;
    7214:	0d 5d       	rla	r13		;
    7216:	0d 5d       	rla	r13		;
    7218:	0d 5d       	rla	r13		;
    721a:	07 dd       	bis	r13,	r7	;
    721c:	08 57       	add	r7,	r8	;
    721e:	81 48 06 00 	mov	r8,	6(r1)	;
    7222:	0e 6c       	addc	r12,	r14	;
    7224:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    7228:	06 e8       	xor	r8,	r6	;
    722a:	05 ee       	xor	r14,	r5	;
    722c:	0e 46       	mov	r6,	r14	;
    722e:	12 c3       	clrc			
    7230:	0e 10       	rrc	r14		;
    7232:	12 c3       	clrc			
    7234:	0e 10       	rrc	r14		;
    7236:	12 c3       	clrc			
    7238:	0e 10       	rrc	r14		;
    723a:	12 c3       	clrc			
    723c:	0e 10       	rrc	r14		;
    723e:	12 c3       	clrc			
    7240:	0e 10       	rrc	r14		;
    7242:	12 c3       	clrc			
    7244:	0e 10       	rrc	r14		;
    7246:	12 c3       	clrc			
    7248:	0e 10       	rrc	r14		;
    724a:	12 c3       	clrc			
    724c:	0e 10       	rrc	r14		;
    724e:	0d 45       	mov	r5,	r13	;
    7250:	0d 5d       	rla	r13		;
    7252:	0d 5d       	rla	r13		;
    7254:	0d 5d       	rla	r13		;
    7256:	0d 5d       	rla	r13		;
    7258:	0d 5d       	rla	r13		;
    725a:	0d 5d       	rla	r13		;
    725c:	0d 5d       	rla	r13		;
    725e:	0d 5d       	rla	r13		;
    7260:	0e dd       	bis	r13,	r14	;
    7262:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    7266:	12 c3       	clrc			
    7268:	05 10       	rrc	r5		;
    726a:	12 c3       	clrc			
    726c:	05 10       	rrc	r5		;
    726e:	12 c3       	clrc			
    7270:	05 10       	rrc	r5		;
    7272:	12 c3       	clrc			
    7274:	05 10       	rrc	r5		;
    7276:	12 c3       	clrc			
    7278:	05 10       	rrc	r5		;
    727a:	12 c3       	clrc			
    727c:	05 10       	rrc	r5		;
    727e:	12 c3       	clrc			
    7280:	05 10       	rrc	r5		;
    7282:	12 c3       	clrc			
    7284:	05 10       	rrc	r5		;
    7286:	06 56       	rla	r6		;
    7288:	06 56       	rla	r6		;
    728a:	06 56       	rla	r6		;
    728c:	06 56       	rla	r6		;
    728e:	06 56       	rla	r6		;
    7290:	06 56       	rla	r6		;
    7292:	06 56       	rla	r6		;
    7294:	06 56       	rla	r6		;
    7296:	05 d6       	bis	r6,	r5	;
    7298:	81 45 0e 00 	mov	r5,	14(r1)	; 0x000e
    729c:	0f 55       	add	r5,	r15	;
    729e:	04 6e       	addc	r14,	r4	;
    72a0:	07 ef       	xor	r15,	r7	;
    72a2:	0c e4       	xor	r4,	r12	;
    72a4:	0e 47       	mov	r7,	r14	;
    72a6:	12 c3       	clrc			
    72a8:	0e 10       	rrc	r14		;
    72aa:	12 c3       	clrc			
    72ac:	0e 10       	rrc	r14		;
    72ae:	12 c3       	clrc			
    72b0:	0e 10       	rrc	r14		;
    72b2:	12 c3       	clrc			
    72b4:	0e 10       	rrc	r14		;
    72b6:	12 c3       	clrc			
    72b8:	0e 10       	rrc	r14		;
    72ba:	12 c3       	clrc			
    72bc:	0e 10       	rrc	r14		;
    72be:	12 c3       	clrc			
    72c0:	0e 10       	rrc	r14		;
    72c2:	12 c3       	clrc			
    72c4:	0e 10       	rrc	r14		;
    72c6:	12 c3       	clrc			
    72c8:	0e 10       	rrc	r14		;
    72ca:	0d 4c       	mov	r12,	r13	;
    72cc:	0d 5d       	rla	r13		;
    72ce:	0d 5d       	rla	r13		;
    72d0:	0d 5d       	rla	r13		;
    72d2:	0d 5d       	rla	r13		;
    72d4:	0d 5d       	rla	r13		;
    72d6:	0d 5d       	rla	r13		;
    72d8:	0d 5d       	rla	r13		;
    72da:	0e dd       	bis	r13,	r14	;
    72dc:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    72e0:	12 c3       	clrc			
    72e2:	0c 10       	rrc	r12		;
    72e4:	12 c3       	clrc			
    72e6:	0c 10       	rrc	r12		;
    72e8:	12 c3       	clrc			
    72ea:	0c 10       	rrc	r12		;
    72ec:	12 c3       	clrc			
    72ee:	0c 10       	rrc	r12		;
    72f0:	12 c3       	clrc			
    72f2:	0c 10       	rrc	r12		;
    72f4:	12 c3       	clrc			
    72f6:	0c 10       	rrc	r12		;
    72f8:	12 c3       	clrc			
    72fa:	0c 10       	rrc	r12		;
    72fc:	12 c3       	clrc			
    72fe:	0c 10       	rrc	r12		;
    7300:	12 c3       	clrc			
    7302:	0c 10       	rrc	r12		;
    7304:	07 57       	rla	r7		;
    7306:	07 57       	rla	r7		;
    7308:	07 57       	rla	r7		;
    730a:	07 57       	rla	r7		;
    730c:	07 57       	rla	r7		;
    730e:	07 57       	rla	r7		;
    7310:	07 57       	rla	r7		;
    7312:	0c d7       	bis	r7,	r12	;
    7314:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    7318:	16 41 2c 00 	mov	44(r1),	r6	;0x0002c
    731c:	16 51 02 00 	add	2(r1),	r6	;
    7320:	1c 41 3a 00 	mov	58(r1),	r12	;0x0003a
    7324:	1c 61 04 00 	addc	4(r1),	r12	;
    7328:	81 4c 04 00 	mov	r12,	4(r1)	;
    732c:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    7330:	0a ec       	xor	r12,	r10	;
    7332:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    7336:	08 e6       	xor	r6,	r8	;
    7338:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    733c:	0e 5a       	add	r10,	r14	;
    733e:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    7342:	05 68       	addc	r8,	r5	;
    7344:	17 41 2c 00 	mov	44(r1),	r7	;0x0002c
    7348:	07 ee       	xor	r14,	r7	;
    734a:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    734e:	0d e5       	xor	r5,	r13	;
    7350:	0c 47       	mov	r7,	r12	;
    7352:	12 c3       	clrc			
    7354:	0c 10       	rrc	r12		;
    7356:	12 c3       	clrc			
    7358:	0c 10       	rrc	r12		;
    735a:	12 c3       	clrc			
    735c:	0c 10       	rrc	r12		;
    735e:	12 c3       	clrc			
    7360:	0c 10       	rrc	r12		;
    7362:	81 4c 02 00 	mov	r12,	2(r1)	;
    7366:	0c 4d       	mov	r13,	r12	;
    7368:	0c 5c       	rla	r12		;
    736a:	0c 5c       	rla	r12		;
    736c:	0c 5c       	rla	r12		;
    736e:	0c 5c       	rla	r12		;
    7370:	0c 5c       	rla	r12		;
    7372:	0c 5c       	rla	r12		;
    7374:	0c 5c       	rla	r12		;
    7376:	0c 5c       	rla	r12		;
    7378:	0c 5c       	rla	r12		;
    737a:	0c 5c       	rla	r12		;
    737c:	0c 5c       	rla	r12		;
    737e:	0c 5c       	rla	r12		;
    7380:	1c d1 02 00 	bis	2(r1),	r12	;
    7384:	12 c3       	clrc			
    7386:	0d 10       	rrc	r13		;
    7388:	12 c3       	clrc			
    738a:	0d 10       	rrc	r13		;
    738c:	12 c3       	clrc			
    738e:	0d 10       	rrc	r13		;
    7390:	12 c3       	clrc			
    7392:	0d 10       	rrc	r13		;
    7394:	07 57       	rla	r7		;
    7396:	07 57       	rla	r7		;
    7398:	07 57       	rla	r7		;
    739a:	07 57       	rla	r7		;
    739c:	07 57       	rla	r7		;
    739e:	07 57       	rla	r7		;
    73a0:	07 57       	rla	r7		;
    73a2:	07 57       	rla	r7		;
    73a4:	07 57       	rla	r7		;
    73a6:	07 57       	rla	r7		;
    73a8:	07 57       	rla	r7		;
    73aa:	07 57       	rla	r7		;
    73ac:	0d d7       	bis	r7,	r13	;
    73ae:	06 5d       	add	r13,	r6	;
    73b0:	81 46 02 00 	mov	r6,	2(r1)	;
    73b4:	17 41 04 00 	mov	4(r1),	r7	;
    73b8:	07 6c       	addc	r12,	r7	;
    73ba:	81 47 04 00 	mov	r7,	4(r1)	;
    73be:	0a e6       	xor	r6,	r10	;
    73c0:	08 e7       	xor	r7,	r8	;
    73c2:	06 4a       	mov	r10,	r6	;
    73c4:	12 c3       	clrc			
    73c6:	06 10       	rrc	r6		;
    73c8:	12 c3       	clrc			
    73ca:	06 10       	rrc	r6		;
    73cc:	12 c3       	clrc			
    73ce:	06 10       	rrc	r6		;
    73d0:	12 c3       	clrc			
    73d2:	06 10       	rrc	r6		;
    73d4:	12 c3       	clrc			
    73d6:	06 10       	rrc	r6		;
    73d8:	12 c3       	clrc			
    73da:	06 10       	rrc	r6		;
    73dc:	12 c3       	clrc			
    73de:	06 10       	rrc	r6		;
    73e0:	12 c3       	clrc			
    73e2:	06 10       	rrc	r6		;
    73e4:	07 48       	mov	r8,	r7	;
    73e6:	07 57       	rla	r7		;
    73e8:	07 57       	rla	r7		;
    73ea:	07 57       	rla	r7		;
    73ec:	07 57       	rla	r7		;
    73ee:	07 57       	rla	r7		;
    73f0:	07 57       	rla	r7		;
    73f2:	07 57       	rla	r7		;
    73f4:	07 57       	rla	r7		;
    73f6:	06 d7       	bis	r7,	r6	;
    73f8:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    73fc:	12 c3       	clrc			
    73fe:	08 10       	rrc	r8		;
    7400:	12 c3       	clrc			
    7402:	08 10       	rrc	r8		;
    7404:	12 c3       	clrc			
    7406:	08 10       	rrc	r8		;
    7408:	12 c3       	clrc			
    740a:	08 10       	rrc	r8		;
    740c:	12 c3       	clrc			
    740e:	08 10       	rrc	r8		;
    7410:	12 c3       	clrc			
    7412:	08 10       	rrc	r8		;
    7414:	12 c3       	clrc			
    7416:	08 10       	rrc	r8		;
    7418:	12 c3       	clrc			
    741a:	08 10       	rrc	r8		;
    741c:	0a 5a       	rla	r10		;
    741e:	0a 5a       	rla	r10		;
    7420:	0a 5a       	rla	r10		;
    7422:	0a 5a       	rla	r10		;
    7424:	0a 5a       	rla	r10		;
    7426:	0a 5a       	rla	r10		;
    7428:	0a 5a       	rla	r10		;
    742a:	0a 5a       	rla	r10		;
    742c:	08 da       	bis	r10,	r8	;
    742e:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    7432:	0e 58       	add	r8,	r14	;
    7434:	05 66       	addc	r6,	r5	;
    7436:	0d ee       	xor	r14,	r13	;
    7438:	0c e5       	xor	r5,	r12	;
    743a:	08 4d       	mov	r13,	r8	;
    743c:	12 c3       	clrc			
    743e:	08 10       	rrc	r8		;
    7440:	12 c3       	clrc			
    7442:	08 10       	rrc	r8		;
    7444:	12 c3       	clrc			
    7446:	08 10       	rrc	r8		;
    7448:	12 c3       	clrc			
    744a:	08 10       	rrc	r8		;
    744c:	12 c3       	clrc			
    744e:	08 10       	rrc	r8		;
    7450:	12 c3       	clrc			
    7452:	08 10       	rrc	r8		;
    7454:	12 c3       	clrc			
    7456:	08 10       	rrc	r8		;
    7458:	12 c3       	clrc			
    745a:	08 10       	rrc	r8		;
    745c:	12 c3       	clrc			
    745e:	08 10       	rrc	r8		;
    7460:	0a 4c       	mov	r12,	r10	;
    7462:	0a 5a       	rla	r10		;
    7464:	0a 5a       	rla	r10		;
    7466:	0a 5a       	rla	r10		;
    7468:	0a 5a       	rla	r10		;
    746a:	0a 5a       	rla	r10		;
    746c:	0a 5a       	rla	r10		;
    746e:	0a 5a       	rla	r10		;
    7470:	0a d8       	bis	r8,	r10	;
    7472:	12 c3       	clrc			
    7474:	0c 10       	rrc	r12		;
    7476:	12 c3       	clrc			
    7478:	0c 10       	rrc	r12		;
    747a:	12 c3       	clrc			
    747c:	0c 10       	rrc	r12		;
    747e:	12 c3       	clrc			
    7480:	0c 10       	rrc	r12		;
    7482:	12 c3       	clrc			
    7484:	0c 10       	rrc	r12		;
    7486:	12 c3       	clrc			
    7488:	0c 10       	rrc	r12		;
    748a:	12 c3       	clrc			
    748c:	0c 10       	rrc	r12		;
    748e:	12 c3       	clrc			
    7490:	0c 10       	rrc	r12		;
    7492:	12 c3       	clrc			
    7494:	0c 10       	rrc	r12		;
    7496:	0d 5d       	rla	r13		;
    7498:	0d 5d       	rla	r13		;
    749a:	0d 5d       	rla	r13		;
    749c:	0d 5d       	rla	r13		;
    749e:	0d 5d       	rla	r13		;
    74a0:	0d 5d       	rla	r13		;
    74a2:	0d 5d       	rla	r13		;
    74a4:	0c dd       	bis	r13,	r12	;
    74a6:	16 41 08 00 	mov	8(r1),	r6	;
    74aa:	06 5c       	add	r12,	r6	;
    74ac:	28 41       	mov	@r1,	r8	;
    74ae:	08 6a       	addc	r10,	r8	;
    74b0:	81 48 00 00 	mov	r8,	0(r1)	;
    74b4:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    74b8:	28 e1       	xor	@r1,	r8	;
    74ba:	07 4b       	mov	r11,	r7	;
    74bc:	07 e6       	xor	r6,	r7	;
    74be:	0f 58       	add	r8,	r15	;
    74c0:	04 67       	addc	r7,	r4	;
    74c2:	0c ef       	xor	r15,	r12	;
    74c4:	0d 4a       	mov	r10,	r13	;
    74c6:	0d e4       	xor	r4,	r13	;
    74c8:	0b 4c       	mov	r12,	r11	;
    74ca:	12 c3       	clrc			
    74cc:	0b 10       	rrc	r11		;
    74ce:	12 c3       	clrc			
    74d0:	0b 10       	rrc	r11		;
    74d2:	12 c3       	clrc			
    74d4:	0b 10       	rrc	r11		;
    74d6:	12 c3       	clrc			
    74d8:	0b 10       	rrc	r11		;
    74da:	0a 4d       	mov	r13,	r10	;
    74dc:	0a 5a       	rla	r10		;
    74de:	0a 5a       	rla	r10		;
    74e0:	0a 5a       	rla	r10		;
    74e2:	0a 5a       	rla	r10		;
    74e4:	0a 5a       	rla	r10		;
    74e6:	0a 5a       	rla	r10		;
    74e8:	0a 5a       	rla	r10		;
    74ea:	0a 5a       	rla	r10		;
    74ec:	0a 5a       	rla	r10		;
    74ee:	0a 5a       	rla	r10		;
    74f0:	0a 5a       	rla	r10		;
    74f2:	0a 5a       	rla	r10		;
    74f4:	0b da       	bis	r10,	r11	;
    74f6:	0a 4d       	mov	r13,	r10	;
    74f8:	12 c3       	clrc			
    74fa:	0a 10       	rrc	r10		;
    74fc:	12 c3       	clrc			
    74fe:	0a 10       	rrc	r10		;
    7500:	12 c3       	clrc			
    7502:	0a 10       	rrc	r10		;
    7504:	12 c3       	clrc			
    7506:	0a 10       	rrc	r10		;
    7508:	0c 5c       	rla	r12		;
    750a:	0c 5c       	rla	r12		;
    750c:	0c 5c       	rla	r12		;
    750e:	0c 5c       	rla	r12		;
    7510:	0c 5c       	rla	r12		;
    7512:	0c 5c       	rla	r12		;
    7514:	0c 5c       	rla	r12		;
    7516:	0c 5c       	rla	r12		;
    7518:	0c 5c       	rla	r12		;
    751a:	0c 5c       	rla	r12		;
    751c:	0c 5c       	rla	r12		;
    751e:	0c 5c       	rla	r12		;
    7520:	0c da       	bis	r10,	r12	;
    7522:	06 5c       	add	r12,	r6	;
    7524:	81 46 08 00 	mov	r6,	8(r1)	;
    7528:	2a 41       	mov	@r1,	r10	;
    752a:	0a 6b       	addc	r11,	r10	;
    752c:	81 4a 00 00 	mov	r10,	0(r1)	;
    7530:	08 e6       	xor	r6,	r8	;
    7532:	07 ea       	xor	r10,	r7	;
    7534:	0a 48       	mov	r8,	r10	;
    7536:	12 c3       	clrc			
    7538:	0a 10       	rrc	r10		;
    753a:	12 c3       	clrc			
    753c:	0a 10       	rrc	r10		;
    753e:	12 c3       	clrc			
    7540:	0a 10       	rrc	r10		;
    7542:	12 c3       	clrc			
    7544:	0a 10       	rrc	r10		;
    7546:	12 c3       	clrc			
    7548:	0a 10       	rrc	r10		;
    754a:	12 c3       	clrc			
    754c:	0a 10       	rrc	r10		;
    754e:	12 c3       	clrc			
    7550:	0a 10       	rrc	r10		;
    7552:	12 c3       	clrc			
    7554:	0a 10       	rrc	r10		;
    7556:	0d 47       	mov	r7,	r13	;
    7558:	0d 5d       	rla	r13		;
    755a:	0d 5d       	rla	r13		;
    755c:	0d 5d       	rla	r13		;
    755e:	0d 5d       	rla	r13		;
    7560:	0d 5d       	rla	r13		;
    7562:	0d 5d       	rla	r13		;
    7564:	0d 5d       	rla	r13		;
    7566:	0d 5d       	rla	r13		;
    7568:	0a dd       	bis	r13,	r10	;
    756a:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    756e:	12 c3       	clrc			
    7570:	07 10       	rrc	r7		;
    7572:	12 c3       	clrc			
    7574:	07 10       	rrc	r7		;
    7576:	12 c3       	clrc			
    7578:	07 10       	rrc	r7		;
    757a:	12 c3       	clrc			
    757c:	07 10       	rrc	r7		;
    757e:	12 c3       	clrc			
    7580:	07 10       	rrc	r7		;
    7582:	12 c3       	clrc			
    7584:	07 10       	rrc	r7		;
    7586:	12 c3       	clrc			
    7588:	07 10       	rrc	r7		;
    758a:	12 c3       	clrc			
    758c:	07 10       	rrc	r7		;
    758e:	08 58       	rla	r8		;
    7590:	08 58       	rla	r8		;
    7592:	08 58       	rla	r8		;
    7594:	08 58       	rla	r8		;
    7596:	08 58       	rla	r8		;
    7598:	08 58       	rla	r8		;
    759a:	08 58       	rla	r8		;
    759c:	08 58       	rla	r8		;
    759e:	07 d8       	bis	r8,	r7	;
    75a0:	81 47 20 00 	mov	r7,	32(r1)	; 0x0020
    75a4:	0f 57       	add	r7,	r15	;
    75a6:	81 4f 2c 00 	mov	r15,	44(r1)	; 0x002c
    75aa:	0a 64       	addc	r4,	r10	;
    75ac:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    75b0:	0c ef       	xor	r15,	r12	;
    75b2:	0b ea       	xor	r10,	r11	;
    75b4:	0f 4c       	mov	r12,	r15	;
    75b6:	12 c3       	clrc			
    75b8:	0f 10       	rrc	r15		;
    75ba:	12 c3       	clrc			
    75bc:	0f 10       	rrc	r15		;
    75be:	12 c3       	clrc			
    75c0:	0f 10       	rrc	r15		;
    75c2:	12 c3       	clrc			
    75c4:	0f 10       	rrc	r15		;
    75c6:	12 c3       	clrc			
    75c8:	0f 10       	rrc	r15		;
    75ca:	12 c3       	clrc			
    75cc:	0f 10       	rrc	r15		;
    75ce:	12 c3       	clrc			
    75d0:	0f 10       	rrc	r15		;
    75d2:	12 c3       	clrc			
    75d4:	0f 10       	rrc	r15		;
    75d6:	12 c3       	clrc			
    75d8:	0f 10       	rrc	r15		;
    75da:	0d 4b       	mov	r11,	r13	;
    75dc:	0d 5d       	rla	r13		;
    75de:	0d 5d       	rla	r13		;
    75e0:	0d 5d       	rla	r13		;
    75e2:	0d 5d       	rla	r13		;
    75e4:	0d 5d       	rla	r13		;
    75e6:	0d 5d       	rla	r13		;
    75e8:	0d 5d       	rla	r13		;
    75ea:	0f dd       	bis	r13,	r15	;
    75ec:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    75f0:	12 c3       	clrc			
    75f2:	0b 10       	rrc	r11		;
    75f4:	12 c3       	clrc			
    75f6:	0b 10       	rrc	r11		;
    75f8:	12 c3       	clrc			
    75fa:	0b 10       	rrc	r11		;
    75fc:	12 c3       	clrc			
    75fe:	0b 10       	rrc	r11		;
    7600:	12 c3       	clrc			
    7602:	0b 10       	rrc	r11		;
    7604:	12 c3       	clrc			
    7606:	0b 10       	rrc	r11		;
    7608:	12 c3       	clrc			
    760a:	0b 10       	rrc	r11		;
    760c:	12 c3       	clrc			
    760e:	0b 10       	rrc	r11		;
    7610:	12 c3       	clrc			
    7612:	0b 10       	rrc	r11		;
    7614:	0c 5c       	rla	r12		;
    7616:	0c 5c       	rla	r12		;
    7618:	0c 5c       	rla	r12		;
    761a:	0c 5c       	rla	r12		;
    761c:	0c 5c       	rla	r12		;
    761e:	0c 5c       	rla	r12		;
    7620:	0c 5c       	rla	r12		;
    7622:	0b dc       	bis	r12,	r11	;
    7624:	81 4b 2a 00 	mov	r11,	42(r1)	; 0x002a
    7628:	1f 41 16 00 	mov	22(r1),	r15	;0x00016
    762c:	1f 51 0a 00 	add	10(r1),	r15	;0x0000a
    7630:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    7634:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    7638:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    763c:	0c e7       	xor	r7,	r12	;
    763e:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e
    7642:	0a ef       	xor	r15,	r10	;
    7644:	0e 5c       	add	r12,	r14	;
    7646:	05 6a       	addc	r10,	r5	;
    7648:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    764c:	08 ee       	xor	r14,	r8	;
    764e:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    7652:	06 e5       	xor	r5,	r6	;
    7654:	04 48       	mov	r8,	r4	;
    7656:	12 c3       	clrc			
    7658:	04 10       	rrc	r4		;
    765a:	12 c3       	clrc			
    765c:	04 10       	rrc	r4		;
    765e:	12 c3       	clrc			
    7660:	04 10       	rrc	r4		;
    7662:	12 c3       	clrc			
    7664:	04 10       	rrc	r4		;
    7666:	0d 46       	mov	r6,	r13	;
    7668:	0d 5d       	rla	r13		;
    766a:	0d 5d       	rla	r13		;
    766c:	0d 5d       	rla	r13		;
    766e:	0d 5d       	rla	r13		;
    7670:	0d 5d       	rla	r13		;
    7672:	0d 5d       	rla	r13		;
    7674:	0d 5d       	rla	r13		;
    7676:	0d 5d       	rla	r13		;
    7678:	0d 5d       	rla	r13		;
    767a:	0d 5d       	rla	r13		;
    767c:	0d 5d       	rla	r13		;
    767e:	0d 5d       	rla	r13		;
    7680:	04 dd       	bis	r13,	r4	;
    7682:	12 c3       	clrc			
    7684:	06 10       	rrc	r6		;
    7686:	12 c3       	clrc			
    7688:	06 10       	rrc	r6		;
    768a:	12 c3       	clrc			
    768c:	06 10       	rrc	r6		;
    768e:	12 c3       	clrc			
    7690:	06 10       	rrc	r6		;
    7692:	08 58       	rla	r8		;
    7694:	08 58       	rla	r8		;
    7696:	08 58       	rla	r8		;
    7698:	08 58       	rla	r8		;
    769a:	08 58       	rla	r8		;
    769c:	08 58       	rla	r8		;
    769e:	08 58       	rla	r8		;
    76a0:	08 58       	rla	r8		;
    76a2:	08 58       	rla	r8		;
    76a4:	08 58       	rla	r8		;
    76a6:	08 58       	rla	r8		;
    76a8:	08 58       	rla	r8		;
    76aa:	06 d8       	bis	r8,	r6	;
    76ac:	0f 56       	add	r6,	r15	;
    76ae:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    76b2:	07 64       	addc	r4,	r7	;
    76b4:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    76b8:	0c ef       	xor	r15,	r12	;
    76ba:	0a e7       	xor	r7,	r10	;
    76bc:	0f 4c       	mov	r12,	r15	;
    76be:	12 c3       	clrc			
    76c0:	0f 10       	rrc	r15		;
    76c2:	12 c3       	clrc			
    76c4:	0f 10       	rrc	r15		;
    76c6:	12 c3       	clrc			
    76c8:	0f 10       	rrc	r15		;
    76ca:	12 c3       	clrc			
    76cc:	0f 10       	rrc	r15		;
    76ce:	12 c3       	clrc			
    76d0:	0f 10       	rrc	r15		;
    76d2:	12 c3       	clrc			
    76d4:	0f 10       	rrc	r15		;
    76d6:	12 c3       	clrc			
    76d8:	0f 10       	rrc	r15		;
    76da:	12 c3       	clrc			
    76dc:	0f 10       	rrc	r15		;
    76de:	0d 4a       	mov	r10,	r13	;
    76e0:	0d 5d       	rla	r13		;
    76e2:	0d 5d       	rla	r13		;
    76e4:	0d 5d       	rla	r13		;
    76e6:	0d 5d       	rla	r13		;
    76e8:	0d 5d       	rla	r13		;
    76ea:	0d 5d       	rla	r13		;
    76ec:	0d 5d       	rla	r13		;
    76ee:	0d 5d       	rla	r13		;
    76f0:	0f dd       	bis	r13,	r15	;
    76f2:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    76f6:	12 c3       	clrc			
    76f8:	0a 10       	rrc	r10		;
    76fa:	12 c3       	clrc			
    76fc:	0a 10       	rrc	r10		;
    76fe:	12 c3       	clrc			
    7700:	0a 10       	rrc	r10		;
    7702:	12 c3       	clrc			
    7704:	0a 10       	rrc	r10		;
    7706:	12 c3       	clrc			
    7708:	0a 10       	rrc	r10		;
    770a:	12 c3       	clrc			
    770c:	0a 10       	rrc	r10		;
    770e:	12 c3       	clrc			
    7710:	0a 10       	rrc	r10		;
    7712:	12 c3       	clrc			
    7714:	0a 10       	rrc	r10		;
    7716:	0c 5c       	rla	r12		;
    7718:	0c 5c       	rla	r12		;
    771a:	0c 5c       	rla	r12		;
    771c:	0c 5c       	rla	r12		;
    771e:	0c 5c       	rla	r12		;
    7720:	0c 5c       	rla	r12		;
    7722:	0c 5c       	rla	r12		;
    7724:	0c 5c       	rla	r12		;
    7726:	0a dc       	bis	r12,	r10	;
    7728:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    772c:	0e 5a       	add	r10,	r14	;
    772e:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016
    7732:	05 6f       	addc	r15,	r5	;
    7734:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    7738:	06 ee       	xor	r14,	r6	;
    773a:	04 e5       	xor	r5,	r4	;
    773c:	0c 46       	mov	r6,	r12	;
    773e:	12 c3       	clrc			
    7740:	0c 10       	rrc	r12		;
    7742:	12 c3       	clrc			
    7744:	0c 10       	rrc	r12		;
    7746:	12 c3       	clrc			
    7748:	0c 10       	rrc	r12		;
    774a:	12 c3       	clrc			
    774c:	0c 10       	rrc	r12		;
    774e:	12 c3       	clrc			
    7750:	0c 10       	rrc	r12		;
    7752:	12 c3       	clrc			
    7754:	0c 10       	rrc	r12		;
    7756:	12 c3       	clrc			
    7758:	0c 10       	rrc	r12		;
    775a:	12 c3       	clrc			
    775c:	0c 10       	rrc	r12		;
    775e:	12 c3       	clrc			
    7760:	0c 10       	rrc	r12		;
    7762:	07 44       	mov	r4,	r7	;
    7764:	07 57       	rla	r7		;
    7766:	07 57       	rla	r7		;
    7768:	07 57       	rla	r7		;
    776a:	07 57       	rla	r7		;
    776c:	07 57       	rla	r7		;
    776e:	07 57       	rla	r7		;
    7770:	07 57       	rla	r7		;
    7772:	0c d7       	bis	r7,	r12	;
    7774:	81 4c 3e 00 	mov	r12,	62(r1)	; 0x003e
    7778:	12 c3       	clrc			
    777a:	04 10       	rrc	r4		;
    777c:	12 c3       	clrc			
    777e:	04 10       	rrc	r4		;
    7780:	12 c3       	clrc			
    7782:	04 10       	rrc	r4		;
    7784:	12 c3       	clrc			
    7786:	04 10       	rrc	r4		;
    7788:	12 c3       	clrc			
    778a:	04 10       	rrc	r4		;
    778c:	12 c3       	clrc			
    778e:	04 10       	rrc	r4		;
    7790:	12 c3       	clrc			
    7792:	04 10       	rrc	r4		;
    7794:	12 c3       	clrc			
    7796:	04 10       	rrc	r4		;
    7798:	12 c3       	clrc			
    779a:	04 10       	rrc	r4		;
    779c:	06 56       	rla	r6		;
    779e:	06 56       	rla	r6		;
    77a0:	06 56       	rla	r6		;
    77a2:	06 56       	rla	r6		;
    77a4:	06 56       	rla	r6		;
    77a6:	06 56       	rla	r6		;
    77a8:	06 56       	rla	r6		;
    77aa:	06 d4       	bis	r4,	r6	;
    77ac:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    77b0:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    77b4:	18 51 06 00 	add	6(r1),	r8	;
    77b8:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    77bc:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    77c0:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    77c4:	07 ee       	xor	r14,	r7	;
    77c6:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    77ca:	0a e8       	xor	r8,	r10	;
    77cc:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    77d0:	0f 57       	add	r7,	r15	;
    77d2:	14 41 30 00 	mov	48(r1),	r4	;0x00030
    77d6:	04 6a       	addc	r10,	r4	;
    77d8:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    77dc:	06 ef       	xor	r15,	r6	;
    77de:	1c 41 36 00 	mov	54(r1),	r12	;0x00036
    77e2:	0c e4       	xor	r4,	r12	;
    77e4:	05 46       	mov	r6,	r5	;
    77e6:	12 c3       	clrc			
    77e8:	05 10       	rrc	r5		;
    77ea:	12 c3       	clrc			
    77ec:	05 10       	rrc	r5		;
    77ee:	12 c3       	clrc			
    77f0:	05 10       	rrc	r5		;
    77f2:	12 c3       	clrc			
    77f4:	05 10       	rrc	r5		;
    77f6:	0d 4c       	mov	r12,	r13	;
    77f8:	0d 5d       	rla	r13		;
    77fa:	0d 5d       	rla	r13		;
    77fc:	0d 5d       	rla	r13		;
    77fe:	0d 5d       	rla	r13		;
    7800:	0d 5d       	rla	r13		;
    7802:	0d 5d       	rla	r13		;
    7804:	0d 5d       	rla	r13		;
    7806:	0d 5d       	rla	r13		;
    7808:	0d 5d       	rla	r13		;
    780a:	0d 5d       	rla	r13		;
    780c:	0d 5d       	rla	r13		;
    780e:	0d 5d       	rla	r13		;
    7810:	0d d5       	bis	r5,	r13	;
    7812:	12 c3       	clrc			
    7814:	0c 10       	rrc	r12		;
    7816:	12 c3       	clrc			
    7818:	0c 10       	rrc	r12		;
    781a:	12 c3       	clrc			
    781c:	0c 10       	rrc	r12		;
    781e:	12 c3       	clrc			
    7820:	0c 10       	rrc	r12		;
    7822:	06 56       	rla	r6		;
    7824:	06 56       	rla	r6		;
    7826:	06 56       	rla	r6		;
    7828:	06 56       	rla	r6		;
    782a:	06 56       	rla	r6		;
    782c:	06 56       	rla	r6		;
    782e:	06 56       	rla	r6		;
    7830:	06 56       	rla	r6		;
    7832:	06 56       	rla	r6		;
    7834:	06 56       	rla	r6		;
    7836:	06 56       	rla	r6		;
    7838:	06 56       	rla	r6		;
    783a:	0c d6       	bis	r6,	r12	;
    783c:	08 5c       	add	r12,	r8	;
    783e:	81 48 06 00 	mov	r8,	6(r1)	;
    7842:	0e 6d       	addc	r13,	r14	;
    7844:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    7848:	07 e8       	xor	r8,	r7	;
    784a:	0a ee       	xor	r14,	r10	;
    784c:	08 47       	mov	r7,	r8	;
    784e:	12 c3       	clrc			
    7850:	08 10       	rrc	r8		;
    7852:	12 c3       	clrc			
    7854:	08 10       	rrc	r8		;
    7856:	12 c3       	clrc			
    7858:	08 10       	rrc	r8		;
    785a:	12 c3       	clrc			
    785c:	08 10       	rrc	r8		;
    785e:	12 c3       	clrc			
    7860:	08 10       	rrc	r8		;
    7862:	12 c3       	clrc			
    7864:	08 10       	rrc	r8		;
    7866:	12 c3       	clrc			
    7868:	08 10       	rrc	r8		;
    786a:	12 c3       	clrc			
    786c:	08 10       	rrc	r8		;
    786e:	0e 4a       	mov	r10,	r14	;
    7870:	0e 5e       	rla	r14		;
    7872:	0e 5e       	rla	r14		;
    7874:	0e 5e       	rla	r14		;
    7876:	0e 5e       	rla	r14		;
    7878:	0e 5e       	rla	r14		;
    787a:	0e 5e       	rla	r14		;
    787c:	0e 5e       	rla	r14		;
    787e:	0e 5e       	rla	r14		;
    7880:	08 de       	bis	r14,	r8	;
    7882:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    7886:	12 c3       	clrc			
    7888:	0a 10       	rrc	r10		;
    788a:	12 c3       	clrc			
    788c:	0a 10       	rrc	r10		;
    788e:	12 c3       	clrc			
    7890:	0a 10       	rrc	r10		;
    7892:	12 c3       	clrc			
    7894:	0a 10       	rrc	r10		;
    7896:	12 c3       	clrc			
    7898:	0a 10       	rrc	r10		;
    789a:	12 c3       	clrc			
    789c:	0a 10       	rrc	r10		;
    789e:	12 c3       	clrc			
    78a0:	0a 10       	rrc	r10		;
    78a2:	12 c3       	clrc			
    78a4:	0a 10       	rrc	r10		;
    78a6:	07 57       	rla	r7		;
    78a8:	07 57       	rla	r7		;
    78aa:	07 57       	rla	r7		;
    78ac:	07 57       	rla	r7		;
    78ae:	07 57       	rla	r7		;
    78b0:	07 57       	rla	r7		;
    78b2:	07 57       	rla	r7		;
    78b4:	07 57       	rla	r7		;
    78b6:	0a d7       	bis	r7,	r10	;
    78b8:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    78bc:	0f 5a       	add	r10,	r15	;
    78be:	08 64       	addc	r4,	r8	;
    78c0:	81 48 14 00 	mov	r8,	20(r1)	; 0x0014
    78c4:	0c ef       	xor	r15,	r12	;
    78c6:	0d e8       	xor	r8,	r13	;
    78c8:	0a 4c       	mov	r12,	r10	;
    78ca:	12 c3       	clrc			
    78cc:	0a 10       	rrc	r10		;
    78ce:	12 c3       	clrc			
    78d0:	0a 10       	rrc	r10		;
    78d2:	12 c3       	clrc			
    78d4:	0a 10       	rrc	r10		;
    78d6:	12 c3       	clrc			
    78d8:	0a 10       	rrc	r10		;
    78da:	12 c3       	clrc			
    78dc:	0a 10       	rrc	r10		;
    78de:	12 c3       	clrc			
    78e0:	0a 10       	rrc	r10		;
    78e2:	12 c3       	clrc			
    78e4:	0a 10       	rrc	r10		;
    78e6:	12 c3       	clrc			
    78e8:	0a 10       	rrc	r10		;
    78ea:	12 c3       	clrc			
    78ec:	0a 10       	rrc	r10		;
    78ee:	0e 4d       	mov	r13,	r14	;
    78f0:	0e 5e       	rla	r14		;
    78f2:	0e 5e       	rla	r14		;
    78f4:	0e 5e       	rla	r14		;
    78f6:	0e 5e       	rla	r14		;
    78f8:	0e 5e       	rla	r14		;
    78fa:	0e 5e       	rla	r14		;
    78fc:	0e 5e       	rla	r14		;
    78fe:	0a de       	bis	r14,	r10	;
    7900:	81 4a 30 00 	mov	r10,	48(r1)	; 0x0030
    7904:	12 c3       	clrc			
    7906:	0d 10       	rrc	r13		;
    7908:	12 c3       	clrc			
    790a:	0d 10       	rrc	r13		;
    790c:	12 c3       	clrc			
    790e:	0d 10       	rrc	r13		;
    7910:	12 c3       	clrc			
    7912:	0d 10       	rrc	r13		;
    7914:	12 c3       	clrc			
    7916:	0d 10       	rrc	r13		;
    7918:	12 c3       	clrc			
    791a:	0d 10       	rrc	r13		;
    791c:	12 c3       	clrc			
    791e:	0d 10       	rrc	r13		;
    7920:	12 c3       	clrc			
    7922:	0d 10       	rrc	r13		;
    7924:	12 c3       	clrc			
    7926:	0d 10       	rrc	r13		;
    7928:	0c 5c       	rla	r12		;
    792a:	0c 5c       	rla	r12		;
    792c:	0c 5c       	rla	r12		;
    792e:	0c 5c       	rla	r12		;
    7930:	0c 5c       	rla	r12		;
    7932:	0c 5c       	rla	r12		;
    7934:	0c 5c       	rla	r12		;
    7936:	0d dc       	bis	r12,	r13	;
    7938:	81 4d 1e 00 	mov	r13,	30(r1)	; 0x001e
    793c:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    7940:	16 51 02 00 	add	2(r1),	r6	;
    7944:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    7948:	1c 61 04 00 	addc	4(r1),	r12	;
    794c:	04 4c       	mov	r12,	r4	;
    794e:	1a 41 32 00 	mov	50(r1),	r10	;0x00032
    7952:	0a ec       	xor	r12,	r10	;
    7954:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    7958:	0c e6       	xor	r6,	r12	;
    795a:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    795e:	0e 5a       	add	r10,	r14	;
    7960:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    7964:	05 6c       	addc	r12,	r5	;
    7966:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    796a:	07 ee       	xor	r14,	r7	;
    796c:	1d 41 28 00 	mov	40(r1),	r13	;0x00028
    7970:	0d e5       	xor	r5,	r13	;
    7972:	0b 47       	mov	r7,	r11	;
    7974:	12 c3       	clrc			
    7976:	0b 10       	rrc	r11		;
    7978:	12 c3       	clrc			
    797a:	0b 10       	rrc	r11		;
    797c:	12 c3       	clrc			
    797e:	0b 10       	rrc	r11		;
    7980:	12 c3       	clrc			
    7982:	0b 10       	rrc	r11		;
    7984:	08 4d       	mov	r13,	r8	;
    7986:	08 58       	rla	r8		;
    7988:	08 58       	rla	r8		;
    798a:	08 58       	rla	r8		;
    798c:	08 58       	rla	r8		;
    798e:	08 58       	rla	r8		;
    7990:	08 58       	rla	r8		;
    7992:	08 58       	rla	r8		;
    7994:	08 58       	rla	r8		;
    7996:	08 58       	rla	r8		;
    7998:	08 58       	rla	r8		;
    799a:	08 58       	rla	r8		;
    799c:	08 58       	rla	r8		;
    799e:	08 db       	bis	r11,	r8	;
    79a0:	12 c3       	clrc			
    79a2:	0d 10       	rrc	r13		;
    79a4:	12 c3       	clrc			
    79a6:	0d 10       	rrc	r13		;
    79a8:	12 c3       	clrc			
    79aa:	0d 10       	rrc	r13		;
    79ac:	12 c3       	clrc			
    79ae:	0d 10       	rrc	r13		;
    79b0:	07 57       	rla	r7		;
    79b2:	07 57       	rla	r7		;
    79b4:	07 57       	rla	r7		;
    79b6:	07 57       	rla	r7		;
    79b8:	07 57       	rla	r7		;
    79ba:	07 57       	rla	r7		;
    79bc:	07 57       	rla	r7		;
    79be:	07 57       	rla	r7		;
    79c0:	07 57       	rla	r7		;
    79c2:	07 57       	rla	r7		;
    79c4:	07 57       	rla	r7		;
    79c6:	07 57       	rla	r7		;
    79c8:	0d d7       	bis	r7,	r13	;
    79ca:	06 5d       	add	r13,	r6	;
    79cc:	81 46 02 00 	mov	r6,	2(r1)	;
    79d0:	04 68       	addc	r8,	r4	;
    79d2:	81 44 04 00 	mov	r4,	4(r1)	;
    79d6:	07 46       	mov	r6,	r7	;
    79d8:	07 ea       	xor	r10,	r7	;
    79da:	0c e4       	xor	r4,	r12	;
    79dc:	04 47       	mov	r7,	r4	;
    79de:	12 c3       	clrc			
    79e0:	04 10       	rrc	r4		;
    79e2:	12 c3       	clrc			
    79e4:	04 10       	rrc	r4		;
    79e6:	12 c3       	clrc			
    79e8:	04 10       	rrc	r4		;
    79ea:	12 c3       	clrc			
    79ec:	04 10       	rrc	r4		;
    79ee:	12 c3       	clrc			
    79f0:	04 10       	rrc	r4		;
    79f2:	12 c3       	clrc			
    79f4:	04 10       	rrc	r4		;
    79f6:	12 c3       	clrc			
    79f8:	04 10       	rrc	r4		;
    79fa:	12 c3       	clrc			
    79fc:	04 10       	rrc	r4		;
    79fe:	0a 4c       	mov	r12,	r10	;
    7a00:	0a 5a       	rla	r10		;
    7a02:	0a 5a       	rla	r10		;
    7a04:	0a 5a       	rla	r10		;
    7a06:	0a 5a       	rla	r10		;
    7a08:	0a 5a       	rla	r10		;
    7a0a:	0a 5a       	rla	r10		;
    7a0c:	0a 5a       	rla	r10		;
    7a0e:	0a 5a       	rla	r10		;
    7a10:	04 da       	bis	r10,	r4	;
    7a12:	12 c3       	clrc			
    7a14:	0c 10       	rrc	r12		;
    7a16:	12 c3       	clrc			
    7a18:	0c 10       	rrc	r12		;
    7a1a:	12 c3       	clrc			
    7a1c:	0c 10       	rrc	r12		;
    7a1e:	12 c3       	clrc			
    7a20:	0c 10       	rrc	r12		;
    7a22:	12 c3       	clrc			
    7a24:	0c 10       	rrc	r12		;
    7a26:	12 c3       	clrc			
    7a28:	0c 10       	rrc	r12		;
    7a2a:	12 c3       	clrc			
    7a2c:	0c 10       	rrc	r12		;
    7a2e:	12 c3       	clrc			
    7a30:	0c 10       	rrc	r12		;
    7a32:	0a 47       	mov	r7,	r10	;
    7a34:	0a 5a       	rla	r10		;
    7a36:	0a 5a       	rla	r10		;
    7a38:	0a 5a       	rla	r10		;
    7a3a:	0a 5a       	rla	r10		;
    7a3c:	0a 5a       	rla	r10		;
    7a3e:	0a 5a       	rla	r10		;
    7a40:	0a 5a       	rla	r10		;
    7a42:	0a 5a       	rla	r10		;
    7a44:	0c da       	bis	r10,	r12	;
    7a46:	0e 5c       	add	r12,	r14	;
    7a48:	05 64       	addc	r4,	r5	;
    7a4a:	0d ee       	xor	r14,	r13	;
    7a4c:	08 e5       	xor	r5,	r8	;
    7a4e:	07 4d       	mov	r13,	r7	;
    7a50:	12 c3       	clrc			
    7a52:	07 10       	rrc	r7		;
    7a54:	12 c3       	clrc			
    7a56:	07 10       	rrc	r7		;
    7a58:	12 c3       	clrc			
    7a5a:	07 10       	rrc	r7		;
    7a5c:	12 c3       	clrc			
    7a5e:	07 10       	rrc	r7		;
    7a60:	12 c3       	clrc			
    7a62:	07 10       	rrc	r7		;
    7a64:	12 c3       	clrc			
    7a66:	07 10       	rrc	r7		;
    7a68:	12 c3       	clrc			
    7a6a:	07 10       	rrc	r7		;
    7a6c:	12 c3       	clrc			
    7a6e:	07 10       	rrc	r7		;
    7a70:	12 c3       	clrc			
    7a72:	07 10       	rrc	r7		;
    7a74:	0a 48       	mov	r8,	r10	;
    7a76:	0a 5a       	rla	r10		;
    7a78:	0a 5a       	rla	r10		;
    7a7a:	0a 5a       	rla	r10		;
    7a7c:	0a 5a       	rla	r10		;
    7a7e:	0a 5a       	rla	r10		;
    7a80:	0a 5a       	rla	r10		;
    7a82:	0a 5a       	rla	r10		;
    7a84:	07 da       	bis	r10,	r7	;
    7a86:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    7a8a:	12 c3       	clrc			
    7a8c:	08 10       	rrc	r8		;
    7a8e:	12 c3       	clrc			
    7a90:	08 10       	rrc	r8		;
    7a92:	12 c3       	clrc			
    7a94:	08 10       	rrc	r8		;
    7a96:	12 c3       	clrc			
    7a98:	08 10       	rrc	r8		;
    7a9a:	12 c3       	clrc			
    7a9c:	08 10       	rrc	r8		;
    7a9e:	12 c3       	clrc			
    7aa0:	08 10       	rrc	r8		;
    7aa2:	12 c3       	clrc			
    7aa4:	08 10       	rrc	r8		;
    7aa6:	12 c3       	clrc			
    7aa8:	08 10       	rrc	r8		;
    7aaa:	12 c3       	clrc			
    7aac:	08 10       	rrc	r8		;
    7aae:	0d 5d       	rla	r13		;
    7ab0:	0d 5d       	rla	r13		;
    7ab2:	0d 5d       	rla	r13		;
    7ab4:	0d 5d       	rla	r13		;
    7ab6:	0d 5d       	rla	r13		;
    7ab8:	0d 5d       	rla	r13		;
    7aba:	0d 5d       	rla	r13		;
    7abc:	08 dd       	bis	r13,	r8	;
    7abe:	81 48 10 00 	mov	r8,	16(r1)	; 0x0010
    7ac2:	16 41 08 00 	mov	8(r1),	r6	;
    7ac6:	16 51 12 00 	add	18(r1),	r6	;0x00012
    7aca:	2b 41       	mov	@r1,	r11	;
    7acc:	1b 61 3e 00 	addc	62(r1),	r11	;0x0003e
    7ad0:	0a 44       	mov	r4,	r10	;
    7ad2:	0a eb       	xor	r11,	r10	;
    7ad4:	0c e6       	xor	r6,	r12	;
    7ad6:	0f 5a       	add	r10,	r15	;
    7ad8:	14 41 14 00 	mov	20(r1),	r4	;0x00014
    7adc:	04 6c       	addc	r12,	r4	;
    7ade:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    7ae2:	0d ef       	xor	r15,	r13	;
    7ae4:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    7ae8:	07 e4       	xor	r4,	r7	;
    7aea:	08 4d       	mov	r13,	r8	;
    7aec:	12 c3       	clrc			
    7aee:	08 10       	rrc	r8		;
    7af0:	12 c3       	clrc			
    7af2:	08 10       	rrc	r8		;
    7af4:	12 c3       	clrc			
    7af6:	08 10       	rrc	r8		;
    7af8:	12 c3       	clrc			
    7afa:	08 10       	rrc	r8		;
    7afc:	81 48 00 00 	mov	r8,	0(r1)	;
    7b00:	08 47       	mov	r7,	r8	;
    7b02:	08 58       	rla	r8		;
    7b04:	08 58       	rla	r8		;
    7b06:	08 58       	rla	r8		;
    7b08:	08 58       	rla	r8		;
    7b0a:	08 58       	rla	r8		;
    7b0c:	08 58       	rla	r8		;
    7b0e:	08 58       	rla	r8		;
    7b10:	08 58       	rla	r8		;
    7b12:	08 58       	rla	r8		;
    7b14:	08 58       	rla	r8		;
    7b16:	08 58       	rla	r8		;
    7b18:	08 58       	rla	r8		;
    7b1a:	28 d1       	bis	@r1,	r8	;
    7b1c:	12 c3       	clrc			
    7b1e:	07 10       	rrc	r7		;
    7b20:	12 c3       	clrc			
    7b22:	07 10       	rrc	r7		;
    7b24:	12 c3       	clrc			
    7b26:	07 10       	rrc	r7		;
    7b28:	12 c3       	clrc			
    7b2a:	07 10       	rrc	r7		;
    7b2c:	0d 5d       	rla	r13		;
    7b2e:	0d 5d       	rla	r13		;
    7b30:	0d 5d       	rla	r13		;
    7b32:	0d 5d       	rla	r13		;
    7b34:	0d 5d       	rla	r13		;
    7b36:	0d 5d       	rla	r13		;
    7b38:	0d 5d       	rla	r13		;
    7b3a:	0d 5d       	rla	r13		;
    7b3c:	0d 5d       	rla	r13		;
    7b3e:	0d 5d       	rla	r13		;
    7b40:	0d 5d       	rla	r13		;
    7b42:	0d 5d       	rla	r13		;
    7b44:	07 dd       	bis	r13,	r7	;
    7b46:	06 57       	add	r7,	r6	;
    7b48:	81 46 08 00 	mov	r6,	8(r1)	;
    7b4c:	0b 68       	addc	r8,	r11	;
    7b4e:	81 4b 00 00 	mov	r11,	0(r1)	;
    7b52:	0a e6       	xor	r6,	r10	;
    7b54:	0c eb       	xor	r11,	r12	;
    7b56:	06 4a       	mov	r10,	r6	;
    7b58:	12 c3       	clrc			
    7b5a:	06 10       	rrc	r6		;
    7b5c:	12 c3       	clrc			
    7b5e:	06 10       	rrc	r6		;
    7b60:	12 c3       	clrc			
    7b62:	06 10       	rrc	r6		;
    7b64:	12 c3       	clrc			
    7b66:	06 10       	rrc	r6		;
    7b68:	12 c3       	clrc			
    7b6a:	06 10       	rrc	r6		;
    7b6c:	12 c3       	clrc			
    7b6e:	06 10       	rrc	r6		;
    7b70:	12 c3       	clrc			
    7b72:	06 10       	rrc	r6		;
    7b74:	12 c3       	clrc			
    7b76:	06 10       	rrc	r6		;
    7b78:	0d 4c       	mov	r12,	r13	;
    7b7a:	0d 5d       	rla	r13		;
    7b7c:	0d 5d       	rla	r13		;
    7b7e:	0d 5d       	rla	r13		;
    7b80:	0d 5d       	rla	r13		;
    7b82:	0d 5d       	rla	r13		;
    7b84:	0d 5d       	rla	r13		;
    7b86:	0d 5d       	rla	r13		;
    7b88:	0d 5d       	rla	r13		;
    7b8a:	06 dd       	bis	r13,	r6	;
    7b8c:	81 46 32 00 	mov	r6,	50(r1)	; 0x0032
    7b90:	12 c3       	clrc			
    7b92:	0c 10       	rrc	r12		;
    7b94:	12 c3       	clrc			
    7b96:	0c 10       	rrc	r12		;
    7b98:	12 c3       	clrc			
    7b9a:	0c 10       	rrc	r12		;
    7b9c:	12 c3       	clrc			
    7b9e:	0c 10       	rrc	r12		;
    7ba0:	12 c3       	clrc			
    7ba2:	0c 10       	rrc	r12		;
    7ba4:	12 c3       	clrc			
    7ba6:	0c 10       	rrc	r12		;
    7ba8:	12 c3       	clrc			
    7baa:	0c 10       	rrc	r12		;
    7bac:	12 c3       	clrc			
    7bae:	0c 10       	rrc	r12		;
    7bb0:	0a 5a       	rla	r10		;
    7bb2:	0a 5a       	rla	r10		;
    7bb4:	0a 5a       	rla	r10		;
    7bb6:	0a 5a       	rla	r10		;
    7bb8:	0a 5a       	rla	r10		;
    7bba:	0a 5a       	rla	r10		;
    7bbc:	0a 5a       	rla	r10		;
    7bbe:	0a 5a       	rla	r10		;
    7bc0:	0c da       	bis	r10,	r12	;
    7bc2:	81 4c 2e 00 	mov	r12,	46(r1)	; 0x002e
    7bc6:	0f 5c       	add	r12,	r15	;
    7bc8:	81 4f 26 00 	mov	r15,	38(r1)	; 0x0026
    7bcc:	0a 46       	mov	r6,	r10	;
    7bce:	0a 64       	addc	r4,	r10	;
    7bd0:	81 4a 34 00 	mov	r10,	52(r1)	; 0x0034
    7bd4:	07 ef       	xor	r15,	r7	;
    7bd6:	08 ea       	xor	r10,	r8	;
    7bd8:	0c 47       	mov	r7,	r12	;
    7bda:	12 c3       	clrc			
    7bdc:	0c 10       	rrc	r12		;
    7bde:	12 c3       	clrc			
    7be0:	0c 10       	rrc	r12		;
    7be2:	12 c3       	clrc			
    7be4:	0c 10       	rrc	r12		;
    7be6:	12 c3       	clrc			
    7be8:	0c 10       	rrc	r12		;
    7bea:	12 c3       	clrc			
    7bec:	0c 10       	rrc	r12		;
    7bee:	12 c3       	clrc			
    7bf0:	0c 10       	rrc	r12		;
    7bf2:	12 c3       	clrc			
    7bf4:	0c 10       	rrc	r12		;
    7bf6:	12 c3       	clrc			
    7bf8:	0c 10       	rrc	r12		;
    7bfa:	12 c3       	clrc			
    7bfc:	0c 10       	rrc	r12		;
    7bfe:	06 48       	mov	r8,	r6	;
    7c00:	06 56       	rla	r6		;
    7c02:	06 56       	rla	r6		;
    7c04:	06 56       	rla	r6		;
    7c06:	06 56       	rla	r6		;
    7c08:	06 56       	rla	r6		;
    7c0a:	06 56       	rla	r6		;
    7c0c:	06 56       	rla	r6		;
    7c0e:	0c d6       	bis	r6,	r12	;
    7c10:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012
    7c14:	12 c3       	clrc			
    7c16:	08 10       	rrc	r8		;
    7c18:	12 c3       	clrc			
    7c1a:	08 10       	rrc	r8		;
    7c1c:	12 c3       	clrc			
    7c1e:	08 10       	rrc	r8		;
    7c20:	12 c3       	clrc			
    7c22:	08 10       	rrc	r8		;
    7c24:	12 c3       	clrc			
    7c26:	08 10       	rrc	r8		;
    7c28:	12 c3       	clrc			
    7c2a:	08 10       	rrc	r8		;
    7c2c:	12 c3       	clrc			
    7c2e:	08 10       	rrc	r8		;
    7c30:	12 c3       	clrc			
    7c32:	08 10       	rrc	r8		;
    7c34:	12 c3       	clrc			
    7c36:	08 10       	rrc	r8		;
    7c38:	07 57       	rla	r7		;
    7c3a:	07 57       	rla	r7		;
    7c3c:	07 57       	rla	r7		;
    7c3e:	07 57       	rla	r7		;
    7c40:	07 57       	rla	r7		;
    7c42:	07 57       	rla	r7		;
    7c44:	07 57       	rla	r7		;
    7c46:	08 d7       	bis	r7,	r8	;
    7c48:	81 48 14 00 	mov	r8,	20(r1)	; 0x0014
    7c4c:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    7c50:	1f 51 1e 00 	add	30(r1),	r15	;0x0001e
    7c54:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    7c58:	17 61 30 00 	addc	48(r1),	r7	;0x00030
    7c5c:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    7c60:	0d e7       	xor	r7,	r13	;
    7c62:	18 41 20 00 	mov	32(r1),	r8	;0x00020
    7c66:	08 ef       	xor	r15,	r8	;
    7c68:	0e 5d       	add	r13,	r14	;
    7c6a:	05 68       	addc	r8,	r5	;
    7c6c:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    7c70:	0c ee       	xor	r14,	r12	;
    7c72:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    7c76:	0a e5       	xor	r5,	r10	;
    7c78:	04 4c       	mov	r12,	r4	;
    7c7a:	12 c3       	clrc			
    7c7c:	04 10       	rrc	r4		;
    7c7e:	12 c3       	clrc			
    7c80:	04 10       	rrc	r4		;
    7c82:	12 c3       	clrc			
    7c84:	04 10       	rrc	r4		;
    7c86:	12 c3       	clrc			
    7c88:	04 10       	rrc	r4		;
    7c8a:	06 4a       	mov	r10,	r6	;
    7c8c:	06 56       	rla	r6		;
    7c8e:	06 56       	rla	r6		;
    7c90:	06 56       	rla	r6		;
    7c92:	06 56       	rla	r6		;
    7c94:	06 56       	rla	r6		;
    7c96:	06 56       	rla	r6		;
    7c98:	06 56       	rla	r6		;
    7c9a:	06 56       	rla	r6		;
    7c9c:	06 56       	rla	r6		;
    7c9e:	06 56       	rla	r6		;
    7ca0:	06 56       	rla	r6		;
    7ca2:	06 56       	rla	r6		;
    7ca4:	06 d4       	bis	r4,	r6	;
    7ca6:	12 c3       	clrc			
    7ca8:	0a 10       	rrc	r10		;
    7caa:	12 c3       	clrc			
    7cac:	0a 10       	rrc	r10		;
    7cae:	12 c3       	clrc			
    7cb0:	0a 10       	rrc	r10		;
    7cb2:	12 c3       	clrc			
    7cb4:	0a 10       	rrc	r10		;
    7cb6:	0c 5c       	rla	r12		;
    7cb8:	0c 5c       	rla	r12		;
    7cba:	0c 5c       	rla	r12		;
    7cbc:	0c 5c       	rla	r12		;
    7cbe:	0c 5c       	rla	r12		;
    7cc0:	0c 5c       	rla	r12		;
    7cc2:	0c 5c       	rla	r12		;
    7cc4:	0c 5c       	rla	r12		;
    7cc6:	0c 5c       	rla	r12		;
    7cc8:	0c 5c       	rla	r12		;
    7cca:	0c 5c       	rla	r12		;
    7ccc:	0c 5c       	rla	r12		;
    7cce:	0c da       	bis	r10,	r12	;
    7cd0:	0f 5c       	add	r12,	r15	;
    7cd2:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    7cd6:	07 66       	addc	r6,	r7	;
    7cd8:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    7cdc:	0d ef       	xor	r15,	r13	;
    7cde:	08 e7       	xor	r7,	r8	;
    7ce0:	0a 4d       	mov	r13,	r10	;
    7ce2:	12 c3       	clrc			
    7ce4:	0a 10       	rrc	r10		;
    7ce6:	12 c3       	clrc			
    7ce8:	0a 10       	rrc	r10		;
    7cea:	12 c3       	clrc			
    7cec:	0a 10       	rrc	r10		;
    7cee:	12 c3       	clrc			
    7cf0:	0a 10       	rrc	r10		;
    7cf2:	12 c3       	clrc			
    7cf4:	0a 10       	rrc	r10		;
    7cf6:	12 c3       	clrc			
    7cf8:	0a 10       	rrc	r10		;
    7cfa:	12 c3       	clrc			
    7cfc:	0a 10       	rrc	r10		;
    7cfe:	12 c3       	clrc			
    7d00:	0a 10       	rrc	r10		;
    7d02:	0f 48       	mov	r8,	r15	;
    7d04:	0f 5f       	rla	r15		;
    7d06:	0f 5f       	rla	r15		;
    7d08:	0f 5f       	rla	r15		;
    7d0a:	0f 5f       	rla	r15		;
    7d0c:	0f 5f       	rla	r15		;
    7d0e:	0f 5f       	rla	r15		;
    7d10:	0f 5f       	rla	r15		;
    7d12:	0f 5f       	rla	r15		;
    7d14:	0a df       	bis	r15,	r10	;
    7d16:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    7d1a:	12 c3       	clrc			
    7d1c:	08 10       	rrc	r8		;
    7d1e:	12 c3       	clrc			
    7d20:	08 10       	rrc	r8		;
    7d22:	12 c3       	clrc			
    7d24:	08 10       	rrc	r8		;
    7d26:	12 c3       	clrc			
    7d28:	08 10       	rrc	r8		;
    7d2a:	12 c3       	clrc			
    7d2c:	08 10       	rrc	r8		;
    7d2e:	12 c3       	clrc			
    7d30:	08 10       	rrc	r8		;
    7d32:	12 c3       	clrc			
    7d34:	08 10       	rrc	r8		;
    7d36:	12 c3       	clrc			
    7d38:	08 10       	rrc	r8		;
    7d3a:	0d 5d       	rla	r13		;
    7d3c:	0d 5d       	rla	r13		;
    7d3e:	0d 5d       	rla	r13		;
    7d40:	0d 5d       	rla	r13		;
    7d42:	0d 5d       	rla	r13		;
    7d44:	0d 5d       	rla	r13		;
    7d46:	0d 5d       	rla	r13		;
    7d48:	0d 5d       	rla	r13		;
    7d4a:	0b 48       	mov	r8,	r11	;
    7d4c:	0b dd       	bis	r13,	r11	;
    7d4e:	0e 5b       	add	r11,	r14	;
    7d50:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    7d54:	05 6a       	addc	r10,	r5	;
    7d56:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    7d5a:	0c ee       	xor	r14,	r12	;
    7d5c:	06 e5       	xor	r5,	r6	;
    7d5e:	0e 4c       	mov	r12,	r14	;
    7d60:	12 c3       	clrc			
    7d62:	0e 10       	rrc	r14		;
    7d64:	12 c3       	clrc			
    7d66:	0e 10       	rrc	r14		;
    7d68:	12 c3       	clrc			
    7d6a:	0e 10       	rrc	r14		;
    7d6c:	12 c3       	clrc			
    7d6e:	0e 10       	rrc	r14		;
    7d70:	12 c3       	clrc			
    7d72:	0e 10       	rrc	r14		;
    7d74:	12 c3       	clrc			
    7d76:	0e 10       	rrc	r14		;
    7d78:	12 c3       	clrc			
    7d7a:	0e 10       	rrc	r14		;
    7d7c:	12 c3       	clrc			
    7d7e:	0e 10       	rrc	r14		;
    7d80:	12 c3       	clrc			
    7d82:	0e 10       	rrc	r14		;
    7d84:	0d 46       	mov	r6,	r13	;
    7d86:	0d 5d       	rla	r13		;
    7d88:	0d 5d       	rla	r13		;
    7d8a:	0d 5d       	rla	r13		;
    7d8c:	0d 5d       	rla	r13		;
    7d8e:	0d 5d       	rla	r13		;
    7d90:	0d 5d       	rla	r13		;
    7d92:	0d 5d       	rla	r13		;
    7d94:	0e dd       	bis	r13,	r14	;
    7d96:	81 4e 36 00 	mov	r14,	54(r1)	; 0x0036
    7d9a:	12 c3       	clrc			
    7d9c:	06 10       	rrc	r6		;
    7d9e:	12 c3       	clrc			
    7da0:	06 10       	rrc	r6		;
    7da2:	12 c3       	clrc			
    7da4:	06 10       	rrc	r6		;
    7da6:	12 c3       	clrc			
    7da8:	06 10       	rrc	r6		;
    7daa:	12 c3       	clrc			
    7dac:	06 10       	rrc	r6		;
    7dae:	12 c3       	clrc			
    7db0:	06 10       	rrc	r6		;
    7db2:	12 c3       	clrc			
    7db4:	06 10       	rrc	r6		;
    7db6:	12 c3       	clrc			
    7db8:	06 10       	rrc	r6		;
    7dba:	12 c3       	clrc			
    7dbc:	06 10       	rrc	r6		;
    7dbe:	0c 5c       	rla	r12		;
    7dc0:	0c 5c       	rla	r12		;
    7dc2:	0c 5c       	rla	r12		;
    7dc4:	0c 5c       	rla	r12		;
    7dc6:	0c 5c       	rla	r12		;
    7dc8:	0c 5c       	rla	r12		;
    7dca:	0c 5c       	rla	r12		;
    7dcc:	06 dc       	bis	r12,	r6	;
    7dce:	81 46 20 00 	mov	r6,	32(r1)	; 0x0020
    7dd2:	18 41 06 00 	mov	6(r1),	r8	;
    7dd6:	18 51 10 00 	add	16(r1),	r8	;0x00010
    7dda:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    7dde:	1e 61 28 00 	addc	40(r1),	r14	;0x00028
    7de2:	16 41 1c 00 	mov	28(r1),	r6	;0x0001c
    7de6:	06 ee       	xor	r14,	r6	;
    7de8:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    7dec:	05 e8       	xor	r8,	r5	;
    7dee:	1f 41 2c 00 	mov	44(r1),	r15	;0x0002c
    7df2:	0f 56       	add	r6,	r15	;
    7df4:	14 41 38 00 	mov	56(r1),	r4	;0x00038
    7df8:	04 65       	addc	r5,	r4	;
    7dfa:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    7dfe:	0d ef       	xor	r15,	r13	;
    7e00:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    7e04:	07 e4       	xor	r4,	r7	;
    7e06:	0a 4d       	mov	r13,	r10	;
    7e08:	12 c3       	clrc			
    7e0a:	0a 10       	rrc	r10		;
    7e0c:	12 c3       	clrc			
    7e0e:	0a 10       	rrc	r10		;
    7e10:	12 c3       	clrc			
    7e12:	0a 10       	rrc	r10		;
    7e14:	12 c3       	clrc			
    7e16:	0a 10       	rrc	r10		;
    7e18:	0c 47       	mov	r7,	r12	;
    7e1a:	0c 5c       	rla	r12		;
    7e1c:	0c 5c       	rla	r12		;
    7e1e:	0c 5c       	rla	r12		;
    7e20:	0c 5c       	rla	r12		;
    7e22:	0c 5c       	rla	r12		;
    7e24:	0c 5c       	rla	r12		;
    7e26:	0c 5c       	rla	r12		;
    7e28:	0c 5c       	rla	r12		;
    7e2a:	0c 5c       	rla	r12		;
    7e2c:	0c 5c       	rla	r12		;
    7e2e:	0c 5c       	rla	r12		;
    7e30:	0c 5c       	rla	r12		;
    7e32:	0c da       	bis	r10,	r12	;
    7e34:	12 c3       	clrc			
    7e36:	07 10       	rrc	r7		;
    7e38:	12 c3       	clrc			
    7e3a:	07 10       	rrc	r7		;
    7e3c:	12 c3       	clrc			
    7e3e:	07 10       	rrc	r7		;
    7e40:	12 c3       	clrc			
    7e42:	07 10       	rrc	r7		;
    7e44:	0d 5d       	rla	r13		;
    7e46:	0d 5d       	rla	r13		;
    7e48:	0d 5d       	rla	r13		;
    7e4a:	0d 5d       	rla	r13		;
    7e4c:	0d 5d       	rla	r13		;
    7e4e:	0d 5d       	rla	r13		;
    7e50:	0d 5d       	rla	r13		;
    7e52:	0d 5d       	rla	r13		;
    7e54:	0d 5d       	rla	r13		;
    7e56:	0d 5d       	rla	r13		;
    7e58:	0d 5d       	rla	r13		;
    7e5a:	0d 5d       	rla	r13		;
    7e5c:	07 dd       	bis	r13,	r7	;
    7e5e:	08 57       	add	r7,	r8	;
    7e60:	81 48 06 00 	mov	r8,	6(r1)	;
    7e64:	0e 6c       	addc	r12,	r14	;
    7e66:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    7e6a:	06 e8       	xor	r8,	r6	;
    7e6c:	05 ee       	xor	r14,	r5	;
    7e6e:	0e 46       	mov	r6,	r14	;
    7e70:	12 c3       	clrc			
    7e72:	0e 10       	rrc	r14		;
    7e74:	12 c3       	clrc			
    7e76:	0e 10       	rrc	r14		;
    7e78:	12 c3       	clrc			
    7e7a:	0e 10       	rrc	r14		;
    7e7c:	12 c3       	clrc			
    7e7e:	0e 10       	rrc	r14		;
    7e80:	12 c3       	clrc			
    7e82:	0e 10       	rrc	r14		;
    7e84:	12 c3       	clrc			
    7e86:	0e 10       	rrc	r14		;
    7e88:	12 c3       	clrc			
    7e8a:	0e 10       	rrc	r14		;
    7e8c:	12 c3       	clrc			
    7e8e:	0e 10       	rrc	r14		;
    7e90:	0d 45       	mov	r5,	r13	;
    7e92:	0d 5d       	rla	r13		;
    7e94:	0d 5d       	rla	r13		;
    7e96:	0d 5d       	rla	r13		;
    7e98:	0d 5d       	rla	r13		;
    7e9a:	0d 5d       	rla	r13		;
    7e9c:	0d 5d       	rla	r13		;
    7e9e:	0d 5d       	rla	r13		;
    7ea0:	0d 5d       	rla	r13		;
    7ea2:	0e dd       	bis	r13,	r14	;
    7ea4:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    7ea8:	12 c3       	clrc			
    7eaa:	05 10       	rrc	r5		;
    7eac:	12 c3       	clrc			
    7eae:	05 10       	rrc	r5		;
    7eb0:	12 c3       	clrc			
    7eb2:	05 10       	rrc	r5		;
    7eb4:	12 c3       	clrc			
    7eb6:	05 10       	rrc	r5		;
    7eb8:	12 c3       	clrc			
    7eba:	05 10       	rrc	r5		;
    7ebc:	12 c3       	clrc			
    7ebe:	05 10       	rrc	r5		;
    7ec0:	12 c3       	clrc			
    7ec2:	05 10       	rrc	r5		;
    7ec4:	12 c3       	clrc			
    7ec6:	05 10       	rrc	r5		;
    7ec8:	06 56       	rla	r6		;
    7eca:	06 56       	rla	r6		;
    7ecc:	06 56       	rla	r6		;
    7ece:	06 56       	rla	r6		;
    7ed0:	06 56       	rla	r6		;
    7ed2:	06 56       	rla	r6		;
    7ed4:	06 56       	rla	r6		;
    7ed6:	06 56       	rla	r6		;
    7ed8:	05 d6       	bis	r6,	r5	;
    7eda:	81 45 0e 00 	mov	r5,	14(r1)	; 0x000e
    7ede:	0f 55       	add	r5,	r15	;
    7ee0:	04 6e       	addc	r14,	r4	;
    7ee2:	07 ef       	xor	r15,	r7	;
    7ee4:	0c e4       	xor	r4,	r12	;
    7ee6:	0e 47       	mov	r7,	r14	;
    7ee8:	12 c3       	clrc			
    7eea:	0e 10       	rrc	r14		;
    7eec:	12 c3       	clrc			
    7eee:	0e 10       	rrc	r14		;
    7ef0:	12 c3       	clrc			
    7ef2:	0e 10       	rrc	r14		;
    7ef4:	12 c3       	clrc			
    7ef6:	0e 10       	rrc	r14		;
    7ef8:	12 c3       	clrc			
    7efa:	0e 10       	rrc	r14		;
    7efc:	12 c3       	clrc			
    7efe:	0e 10       	rrc	r14		;
    7f00:	12 c3       	clrc			
    7f02:	0e 10       	rrc	r14		;
    7f04:	12 c3       	clrc			
    7f06:	0e 10       	rrc	r14		;
    7f08:	12 c3       	clrc			
    7f0a:	0e 10       	rrc	r14		;
    7f0c:	0d 4c       	mov	r12,	r13	;
    7f0e:	0d 5d       	rla	r13		;
    7f10:	0d 5d       	rla	r13		;
    7f12:	0d 5d       	rla	r13		;
    7f14:	0d 5d       	rla	r13		;
    7f16:	0d 5d       	rla	r13		;
    7f18:	0d 5d       	rla	r13		;
    7f1a:	0d 5d       	rla	r13		;
    7f1c:	0e dd       	bis	r13,	r14	;
    7f1e:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    7f22:	12 c3       	clrc			
    7f24:	0c 10       	rrc	r12		;
    7f26:	12 c3       	clrc			
    7f28:	0c 10       	rrc	r12		;
    7f2a:	12 c3       	clrc			
    7f2c:	0c 10       	rrc	r12		;
    7f2e:	12 c3       	clrc			
    7f30:	0c 10       	rrc	r12		;
    7f32:	12 c3       	clrc			
    7f34:	0c 10       	rrc	r12		;
    7f36:	12 c3       	clrc			
    7f38:	0c 10       	rrc	r12		;
    7f3a:	12 c3       	clrc			
    7f3c:	0c 10       	rrc	r12		;
    7f3e:	12 c3       	clrc			
    7f40:	0c 10       	rrc	r12		;
    7f42:	12 c3       	clrc			
    7f44:	0c 10       	rrc	r12		;
    7f46:	07 57       	rla	r7		;
    7f48:	07 57       	rla	r7		;
    7f4a:	07 57       	rla	r7		;
    7f4c:	07 57       	rla	r7		;
    7f4e:	07 57       	rla	r7		;
    7f50:	07 57       	rla	r7		;
    7f52:	07 57       	rla	r7		;
    7f54:	0c d7       	bis	r7,	r12	;
    7f56:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    7f5a:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    7f5e:	16 51 02 00 	add	2(r1),	r6	;
    7f62:	1c 41 3a 00 	mov	58(r1),	r12	;0x0003a
    7f66:	1c 61 04 00 	addc	4(r1),	r12	;
    7f6a:	81 4c 04 00 	mov	r12,	4(r1)	;
    7f6e:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    7f72:	0a ec       	xor	r12,	r10	;
    7f74:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    7f78:	08 e6       	xor	r6,	r8	;
    7f7a:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    7f7e:	0e 5a       	add	r10,	r14	;
    7f80:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    7f84:	05 68       	addc	r8,	r5	;
    7f86:	17 41 2a 00 	mov	42(r1),	r7	;0x0002a
    7f8a:	07 ee       	xor	r14,	r7	;
    7f8c:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    7f90:	0d e5       	xor	r5,	r13	;
    7f92:	0c 47       	mov	r7,	r12	;
    7f94:	12 c3       	clrc			
    7f96:	0c 10       	rrc	r12		;
    7f98:	12 c3       	clrc			
    7f9a:	0c 10       	rrc	r12		;
    7f9c:	12 c3       	clrc			
    7f9e:	0c 10       	rrc	r12		;
    7fa0:	12 c3       	clrc			
    7fa2:	0c 10       	rrc	r12		;
    7fa4:	81 4c 02 00 	mov	r12,	2(r1)	;
    7fa8:	0c 4d       	mov	r13,	r12	;
    7faa:	0c 5c       	rla	r12		;
    7fac:	0c 5c       	rla	r12		;
    7fae:	0c 5c       	rla	r12		;
    7fb0:	0c 5c       	rla	r12		;
    7fb2:	0c 5c       	rla	r12		;
    7fb4:	0c 5c       	rla	r12		;
    7fb6:	0c 5c       	rla	r12		;
    7fb8:	0c 5c       	rla	r12		;
    7fba:	0c 5c       	rla	r12		;
    7fbc:	0c 5c       	rla	r12		;
    7fbe:	0c 5c       	rla	r12		;
    7fc0:	0c 5c       	rla	r12		;
    7fc2:	1c d1 02 00 	bis	2(r1),	r12	;
    7fc6:	12 c3       	clrc			
    7fc8:	0d 10       	rrc	r13		;
    7fca:	12 c3       	clrc			
    7fcc:	0d 10       	rrc	r13		;
    7fce:	12 c3       	clrc			
    7fd0:	0d 10       	rrc	r13		;
    7fd2:	12 c3       	clrc			
    7fd4:	0d 10       	rrc	r13		;
    7fd6:	07 57       	rla	r7		;
    7fd8:	07 57       	rla	r7		;
    7fda:	07 57       	rla	r7		;
    7fdc:	07 57       	rla	r7		;
    7fde:	07 57       	rla	r7		;
    7fe0:	07 57       	rla	r7		;
    7fe2:	07 57       	rla	r7		;
    7fe4:	07 57       	rla	r7		;
    7fe6:	07 57       	rla	r7		;
    7fe8:	07 57       	rla	r7		;
    7fea:	07 57       	rla	r7		;
    7fec:	07 57       	rla	r7		;
    7fee:	0d d7       	bis	r7,	r13	;
    7ff0:	06 5d       	add	r13,	r6	;
    7ff2:	81 46 02 00 	mov	r6,	2(r1)	;
    7ff6:	17 41 04 00 	mov	4(r1),	r7	;
    7ffa:	07 6c       	addc	r12,	r7	;
    7ffc:	81 47 04 00 	mov	r7,	4(r1)	;
    8000:	0a e6       	xor	r6,	r10	;
    8002:	08 e7       	xor	r7,	r8	;
    8004:	06 4a       	mov	r10,	r6	;
    8006:	12 c3       	clrc			
    8008:	06 10       	rrc	r6		;
    800a:	12 c3       	clrc			
    800c:	06 10       	rrc	r6		;
    800e:	12 c3       	clrc			
    8010:	06 10       	rrc	r6		;
    8012:	12 c3       	clrc			
    8014:	06 10       	rrc	r6		;
    8016:	12 c3       	clrc			
    8018:	06 10       	rrc	r6		;
    801a:	12 c3       	clrc			
    801c:	06 10       	rrc	r6		;
    801e:	12 c3       	clrc			
    8020:	06 10       	rrc	r6		;
    8022:	12 c3       	clrc			
    8024:	06 10       	rrc	r6		;
    8026:	07 48       	mov	r8,	r7	;
    8028:	07 57       	rla	r7		;
    802a:	07 57       	rla	r7		;
    802c:	07 57       	rla	r7		;
    802e:	07 57       	rla	r7		;
    8030:	07 57       	rla	r7		;
    8032:	07 57       	rla	r7		;
    8034:	07 57       	rla	r7		;
    8036:	07 57       	rla	r7		;
    8038:	06 d7       	bis	r7,	r6	;
    803a:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    803e:	12 c3       	clrc			
    8040:	08 10       	rrc	r8		;
    8042:	12 c3       	clrc			
    8044:	08 10       	rrc	r8		;
    8046:	12 c3       	clrc			
    8048:	08 10       	rrc	r8		;
    804a:	12 c3       	clrc			
    804c:	08 10       	rrc	r8		;
    804e:	12 c3       	clrc			
    8050:	08 10       	rrc	r8		;
    8052:	12 c3       	clrc			
    8054:	08 10       	rrc	r8		;
    8056:	12 c3       	clrc			
    8058:	08 10       	rrc	r8		;
    805a:	12 c3       	clrc			
    805c:	08 10       	rrc	r8		;
    805e:	0a 5a       	rla	r10		;
    8060:	0a 5a       	rla	r10		;
    8062:	0a 5a       	rla	r10		;
    8064:	0a 5a       	rla	r10		;
    8066:	0a 5a       	rla	r10		;
    8068:	0a 5a       	rla	r10		;
    806a:	0a 5a       	rla	r10		;
    806c:	0a 5a       	rla	r10		;
    806e:	08 da       	bis	r10,	r8	;
    8070:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    8074:	0e 58       	add	r8,	r14	;
    8076:	05 66       	addc	r6,	r5	;
    8078:	0d ee       	xor	r14,	r13	;
    807a:	0c e5       	xor	r5,	r12	;
    807c:	08 4d       	mov	r13,	r8	;
    807e:	12 c3       	clrc			
    8080:	08 10       	rrc	r8		;
    8082:	12 c3       	clrc			
    8084:	08 10       	rrc	r8		;
    8086:	12 c3       	clrc			
    8088:	08 10       	rrc	r8		;
    808a:	12 c3       	clrc			
    808c:	08 10       	rrc	r8		;
    808e:	12 c3       	clrc			
    8090:	08 10       	rrc	r8		;
    8092:	12 c3       	clrc			
    8094:	08 10       	rrc	r8		;
    8096:	12 c3       	clrc			
    8098:	08 10       	rrc	r8		;
    809a:	12 c3       	clrc			
    809c:	08 10       	rrc	r8		;
    809e:	12 c3       	clrc			
    80a0:	08 10       	rrc	r8		;
    80a2:	0a 4c       	mov	r12,	r10	;
    80a4:	0a 5a       	rla	r10		;
    80a6:	0a 5a       	rla	r10		;
    80a8:	0a 5a       	rla	r10		;
    80aa:	0a 5a       	rla	r10		;
    80ac:	0a 5a       	rla	r10		;
    80ae:	0a 5a       	rla	r10		;
    80b0:	0a 5a       	rla	r10		;
    80b2:	0a d8       	bis	r8,	r10	;
    80b4:	12 c3       	clrc			
    80b6:	0c 10       	rrc	r12		;
    80b8:	12 c3       	clrc			
    80ba:	0c 10       	rrc	r12		;
    80bc:	12 c3       	clrc			
    80be:	0c 10       	rrc	r12		;
    80c0:	12 c3       	clrc			
    80c2:	0c 10       	rrc	r12		;
    80c4:	12 c3       	clrc			
    80c6:	0c 10       	rrc	r12		;
    80c8:	12 c3       	clrc			
    80ca:	0c 10       	rrc	r12		;
    80cc:	12 c3       	clrc			
    80ce:	0c 10       	rrc	r12		;
    80d0:	12 c3       	clrc			
    80d2:	0c 10       	rrc	r12		;
    80d4:	12 c3       	clrc			
    80d6:	0c 10       	rrc	r12		;
    80d8:	0d 5d       	rla	r13		;
    80da:	0d 5d       	rla	r13		;
    80dc:	0d 5d       	rla	r13		;
    80de:	0d 5d       	rla	r13		;
    80e0:	0d 5d       	rla	r13		;
    80e2:	0d 5d       	rla	r13		;
    80e4:	0d 5d       	rla	r13		;
    80e6:	0c dd       	bis	r13,	r12	;
    80e8:	16 41 08 00 	mov	8(r1),	r6	;
    80ec:	06 5c       	add	r12,	r6	;
    80ee:	28 41       	mov	@r1,	r8	;
    80f0:	08 6a       	addc	r10,	r8	;
    80f2:	81 48 00 00 	mov	r8,	0(r1)	;
    80f6:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    80fa:	28 e1       	xor	@r1,	r8	;
    80fc:	07 4b       	mov	r11,	r7	;
    80fe:	07 e6       	xor	r6,	r7	;
    8100:	0f 58       	add	r8,	r15	;
    8102:	04 67       	addc	r7,	r4	;
    8104:	0c ef       	xor	r15,	r12	;
    8106:	0d 4a       	mov	r10,	r13	;
    8108:	0d e4       	xor	r4,	r13	;
    810a:	0b 4c       	mov	r12,	r11	;
    810c:	12 c3       	clrc			
    810e:	0b 10       	rrc	r11		;
    8110:	12 c3       	clrc			
    8112:	0b 10       	rrc	r11		;
    8114:	12 c3       	clrc			
    8116:	0b 10       	rrc	r11		;
    8118:	12 c3       	clrc			
    811a:	0b 10       	rrc	r11		;
    811c:	0a 4d       	mov	r13,	r10	;
    811e:	0a 5a       	rla	r10		;
    8120:	0a 5a       	rla	r10		;
    8122:	0a 5a       	rla	r10		;
    8124:	0a 5a       	rla	r10		;
    8126:	0a 5a       	rla	r10		;
    8128:	0a 5a       	rla	r10		;
    812a:	0a 5a       	rla	r10		;
    812c:	0a 5a       	rla	r10		;
    812e:	0a 5a       	rla	r10		;
    8130:	0a 5a       	rla	r10		;
    8132:	0a 5a       	rla	r10		;
    8134:	0a 5a       	rla	r10		;
    8136:	0b da       	bis	r10,	r11	;
    8138:	0a 4d       	mov	r13,	r10	;
    813a:	12 c3       	clrc			
    813c:	0a 10       	rrc	r10		;
    813e:	12 c3       	clrc			
    8140:	0a 10       	rrc	r10		;
    8142:	12 c3       	clrc			
    8144:	0a 10       	rrc	r10		;
    8146:	12 c3       	clrc			
    8148:	0a 10       	rrc	r10		;
    814a:	0c 5c       	rla	r12		;
    814c:	0c 5c       	rla	r12		;
    814e:	0c 5c       	rla	r12		;
    8150:	0c 5c       	rla	r12		;
    8152:	0c 5c       	rla	r12		;
    8154:	0c 5c       	rla	r12		;
    8156:	0c 5c       	rla	r12		;
    8158:	0c 5c       	rla	r12		;
    815a:	0c 5c       	rla	r12		;
    815c:	0c 5c       	rla	r12		;
    815e:	0c 5c       	rla	r12		;
    8160:	0c 5c       	rla	r12		;
    8162:	0c da       	bis	r10,	r12	;
    8164:	06 5c       	add	r12,	r6	;
    8166:	81 46 08 00 	mov	r6,	8(r1)	;
    816a:	2a 41       	mov	@r1,	r10	;
    816c:	0a 6b       	addc	r11,	r10	;
    816e:	81 4a 00 00 	mov	r10,	0(r1)	;
    8172:	08 e6       	xor	r6,	r8	;
    8174:	07 ea       	xor	r10,	r7	;
    8176:	0a 48       	mov	r8,	r10	;
    8178:	12 c3       	clrc			
    817a:	0a 10       	rrc	r10		;
    817c:	12 c3       	clrc			
    817e:	0a 10       	rrc	r10		;
    8180:	12 c3       	clrc			
    8182:	0a 10       	rrc	r10		;
    8184:	12 c3       	clrc			
    8186:	0a 10       	rrc	r10		;
    8188:	12 c3       	clrc			
    818a:	0a 10       	rrc	r10		;
    818c:	12 c3       	clrc			
    818e:	0a 10       	rrc	r10		;
    8190:	12 c3       	clrc			
    8192:	0a 10       	rrc	r10		;
    8194:	12 c3       	clrc			
    8196:	0a 10       	rrc	r10		;
    8198:	0d 47       	mov	r7,	r13	;
    819a:	0d 5d       	rla	r13		;
    819c:	0d 5d       	rla	r13		;
    819e:	0d 5d       	rla	r13		;
    81a0:	0d 5d       	rla	r13		;
    81a2:	0d 5d       	rla	r13		;
    81a4:	0d 5d       	rla	r13		;
    81a6:	0d 5d       	rla	r13		;
    81a8:	0d 5d       	rla	r13		;
    81aa:	0a dd       	bis	r13,	r10	;
    81ac:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    81b0:	12 c3       	clrc			
    81b2:	07 10       	rrc	r7		;
    81b4:	12 c3       	clrc			
    81b6:	07 10       	rrc	r7		;
    81b8:	12 c3       	clrc			
    81ba:	07 10       	rrc	r7		;
    81bc:	12 c3       	clrc			
    81be:	07 10       	rrc	r7		;
    81c0:	12 c3       	clrc			
    81c2:	07 10       	rrc	r7		;
    81c4:	12 c3       	clrc			
    81c6:	07 10       	rrc	r7		;
    81c8:	12 c3       	clrc			
    81ca:	07 10       	rrc	r7		;
    81cc:	12 c3       	clrc			
    81ce:	07 10       	rrc	r7		;
    81d0:	08 58       	rla	r8		;
    81d2:	08 58       	rla	r8		;
    81d4:	08 58       	rla	r8		;
    81d6:	08 58       	rla	r8		;
    81d8:	08 58       	rla	r8		;
    81da:	08 58       	rla	r8		;
    81dc:	08 58       	rla	r8		;
    81de:	08 58       	rla	r8		;
    81e0:	07 d8       	bis	r8,	r7	;
    81e2:	81 47 16 00 	mov	r7,	22(r1)	; 0x0016
    81e6:	0f 57       	add	r7,	r15	;
    81e8:	81 4f 2c 00 	mov	r15,	44(r1)	; 0x002c
    81ec:	0a 64       	addc	r4,	r10	;
    81ee:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    81f2:	0c ef       	xor	r15,	r12	;
    81f4:	0b ea       	xor	r10,	r11	;
    81f6:	0f 4c       	mov	r12,	r15	;
    81f8:	12 c3       	clrc			
    81fa:	0f 10       	rrc	r15		;
    81fc:	12 c3       	clrc			
    81fe:	0f 10       	rrc	r15		;
    8200:	12 c3       	clrc			
    8202:	0f 10       	rrc	r15		;
    8204:	12 c3       	clrc			
    8206:	0f 10       	rrc	r15		;
    8208:	12 c3       	clrc			
    820a:	0f 10       	rrc	r15		;
    820c:	12 c3       	clrc			
    820e:	0f 10       	rrc	r15		;
    8210:	12 c3       	clrc			
    8212:	0f 10       	rrc	r15		;
    8214:	12 c3       	clrc			
    8216:	0f 10       	rrc	r15		;
    8218:	12 c3       	clrc			
    821a:	0f 10       	rrc	r15		;
    821c:	0d 4b       	mov	r11,	r13	;
    821e:	0d 5d       	rla	r13		;
    8220:	0d 5d       	rla	r13		;
    8222:	0d 5d       	rla	r13		;
    8224:	0d 5d       	rla	r13		;
    8226:	0d 5d       	rla	r13		;
    8228:	0d 5d       	rla	r13		;
    822a:	0d 5d       	rla	r13		;
    822c:	0f dd       	bis	r13,	r15	;
    822e:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    8232:	12 c3       	clrc			
    8234:	0b 10       	rrc	r11		;
    8236:	12 c3       	clrc			
    8238:	0b 10       	rrc	r11		;
    823a:	12 c3       	clrc			
    823c:	0b 10       	rrc	r11		;
    823e:	12 c3       	clrc			
    8240:	0b 10       	rrc	r11		;
    8242:	12 c3       	clrc			
    8244:	0b 10       	rrc	r11		;
    8246:	12 c3       	clrc			
    8248:	0b 10       	rrc	r11		;
    824a:	12 c3       	clrc			
    824c:	0b 10       	rrc	r11		;
    824e:	12 c3       	clrc			
    8250:	0b 10       	rrc	r11		;
    8252:	12 c3       	clrc			
    8254:	0b 10       	rrc	r11		;
    8256:	0c 5c       	rla	r12		;
    8258:	0c 5c       	rla	r12		;
    825a:	0c 5c       	rla	r12		;
    825c:	0c 5c       	rla	r12		;
    825e:	0c 5c       	rla	r12		;
    8260:	0c 5c       	rla	r12		;
    8262:	0c 5c       	rla	r12		;
    8264:	0b dc       	bis	r12,	r11	;
    8266:	81 4b 2a 00 	mov	r11,	42(r1)	; 0x002a
    826a:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    826e:	1f 51 0a 00 	add	10(r1),	r15	;0x0000a
    8272:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    8276:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    827a:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    827e:	0c e7       	xor	r7,	r12	;
    8280:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e
    8284:	0a ef       	xor	r15,	r10	;
    8286:	0e 5c       	add	r12,	r14	;
    8288:	05 6a       	addc	r10,	r5	;
    828a:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    828e:	08 ee       	xor	r14,	r8	;
    8290:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    8294:	06 e5       	xor	r5,	r6	;
    8296:	04 48       	mov	r8,	r4	;
    8298:	12 c3       	clrc			
    829a:	04 10       	rrc	r4		;
    829c:	12 c3       	clrc			
    829e:	04 10       	rrc	r4		;
    82a0:	12 c3       	clrc			
    82a2:	04 10       	rrc	r4		;
    82a4:	12 c3       	clrc			
    82a6:	04 10       	rrc	r4		;
    82a8:	0d 46       	mov	r6,	r13	;
    82aa:	0d 5d       	rla	r13		;
    82ac:	0d 5d       	rla	r13		;
    82ae:	0d 5d       	rla	r13		;
    82b0:	0d 5d       	rla	r13		;
    82b2:	0d 5d       	rla	r13		;
    82b4:	0d 5d       	rla	r13		;
    82b6:	0d 5d       	rla	r13		;
    82b8:	0d 5d       	rla	r13		;
    82ba:	0d 5d       	rla	r13		;
    82bc:	0d 5d       	rla	r13		;
    82be:	0d 5d       	rla	r13		;
    82c0:	0d 5d       	rla	r13		;
    82c2:	04 dd       	bis	r13,	r4	;
    82c4:	12 c3       	clrc			
    82c6:	06 10       	rrc	r6		;
    82c8:	12 c3       	clrc			
    82ca:	06 10       	rrc	r6		;
    82cc:	12 c3       	clrc			
    82ce:	06 10       	rrc	r6		;
    82d0:	12 c3       	clrc			
    82d2:	06 10       	rrc	r6		;
    82d4:	08 58       	rla	r8		;
    82d6:	08 58       	rla	r8		;
    82d8:	08 58       	rla	r8		;
    82da:	08 58       	rla	r8		;
    82dc:	08 58       	rla	r8		;
    82de:	08 58       	rla	r8		;
    82e0:	08 58       	rla	r8		;
    82e2:	08 58       	rla	r8		;
    82e4:	08 58       	rla	r8		;
    82e6:	08 58       	rla	r8		;
    82e8:	08 58       	rla	r8		;
    82ea:	08 58       	rla	r8		;
    82ec:	06 d8       	bis	r8,	r6	;
    82ee:	0f 56       	add	r6,	r15	;
    82f0:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    82f4:	07 64       	addc	r4,	r7	;
    82f6:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    82fa:	0c ef       	xor	r15,	r12	;
    82fc:	0a e7       	xor	r7,	r10	;
    82fe:	0f 4c       	mov	r12,	r15	;
    8300:	12 c3       	clrc			
    8302:	0f 10       	rrc	r15		;
    8304:	12 c3       	clrc			
    8306:	0f 10       	rrc	r15		;
    8308:	12 c3       	clrc			
    830a:	0f 10       	rrc	r15		;
    830c:	12 c3       	clrc			
    830e:	0f 10       	rrc	r15		;
    8310:	12 c3       	clrc			
    8312:	0f 10       	rrc	r15		;
    8314:	12 c3       	clrc			
    8316:	0f 10       	rrc	r15		;
    8318:	12 c3       	clrc			
    831a:	0f 10       	rrc	r15		;
    831c:	12 c3       	clrc			
    831e:	0f 10       	rrc	r15		;
    8320:	0d 4a       	mov	r10,	r13	;
    8322:	0d 5d       	rla	r13		;
    8324:	0d 5d       	rla	r13		;
    8326:	0d 5d       	rla	r13		;
    8328:	0d 5d       	rla	r13		;
    832a:	0d 5d       	rla	r13		;
    832c:	0d 5d       	rla	r13		;
    832e:	0d 5d       	rla	r13		;
    8330:	0d 5d       	rla	r13		;
    8332:	0f dd       	bis	r13,	r15	;
    8334:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    8338:	12 c3       	clrc			
    833a:	0a 10       	rrc	r10		;
    833c:	12 c3       	clrc			
    833e:	0a 10       	rrc	r10		;
    8340:	12 c3       	clrc			
    8342:	0a 10       	rrc	r10		;
    8344:	12 c3       	clrc			
    8346:	0a 10       	rrc	r10		;
    8348:	12 c3       	clrc			
    834a:	0a 10       	rrc	r10		;
    834c:	12 c3       	clrc			
    834e:	0a 10       	rrc	r10		;
    8350:	12 c3       	clrc			
    8352:	0a 10       	rrc	r10		;
    8354:	12 c3       	clrc			
    8356:	0a 10       	rrc	r10		;
    8358:	0c 5c       	rla	r12		;
    835a:	0c 5c       	rla	r12		;
    835c:	0c 5c       	rla	r12		;
    835e:	0c 5c       	rla	r12		;
    8360:	0c 5c       	rla	r12		;
    8362:	0c 5c       	rla	r12		;
    8364:	0c 5c       	rla	r12		;
    8366:	0c 5c       	rla	r12		;
    8368:	0a dc       	bis	r12,	r10	;
    836a:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    836e:	0e 5a       	add	r10,	r14	;
    8370:	81 4e 14 00 	mov	r14,	20(r1)	; 0x0014
    8374:	05 6f       	addc	r15,	r5	;
    8376:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    837a:	06 ee       	xor	r14,	r6	;
    837c:	04 e5       	xor	r5,	r4	;
    837e:	0c 46       	mov	r6,	r12	;
    8380:	12 c3       	clrc			
    8382:	0c 10       	rrc	r12		;
    8384:	12 c3       	clrc			
    8386:	0c 10       	rrc	r12		;
    8388:	12 c3       	clrc			
    838a:	0c 10       	rrc	r12		;
    838c:	12 c3       	clrc			
    838e:	0c 10       	rrc	r12		;
    8390:	12 c3       	clrc			
    8392:	0c 10       	rrc	r12		;
    8394:	12 c3       	clrc			
    8396:	0c 10       	rrc	r12		;
    8398:	12 c3       	clrc			
    839a:	0c 10       	rrc	r12		;
    839c:	12 c3       	clrc			
    839e:	0c 10       	rrc	r12		;
    83a0:	12 c3       	clrc			
    83a2:	0c 10       	rrc	r12		;
    83a4:	07 44       	mov	r4,	r7	;
    83a6:	07 57       	rla	r7		;
    83a8:	07 57       	rla	r7		;
    83aa:	07 57       	rla	r7		;
    83ac:	07 57       	rla	r7		;
    83ae:	07 57       	rla	r7		;
    83b0:	07 57       	rla	r7		;
    83b2:	07 57       	rla	r7		;
    83b4:	0c d7       	bis	r7,	r12	;
    83b6:	81 4c 3e 00 	mov	r12,	62(r1)	; 0x003e
    83ba:	12 c3       	clrc			
    83bc:	04 10       	rrc	r4		;
    83be:	12 c3       	clrc			
    83c0:	04 10       	rrc	r4		;
    83c2:	12 c3       	clrc			
    83c4:	04 10       	rrc	r4		;
    83c6:	12 c3       	clrc			
    83c8:	04 10       	rrc	r4		;
    83ca:	12 c3       	clrc			
    83cc:	04 10       	rrc	r4		;
    83ce:	12 c3       	clrc			
    83d0:	04 10       	rrc	r4		;
    83d2:	12 c3       	clrc			
    83d4:	04 10       	rrc	r4		;
    83d6:	12 c3       	clrc			
    83d8:	04 10       	rrc	r4		;
    83da:	12 c3       	clrc			
    83dc:	04 10       	rrc	r4		;
    83de:	06 56       	rla	r6		;
    83e0:	06 56       	rla	r6		;
    83e2:	06 56       	rla	r6		;
    83e4:	06 56       	rla	r6		;
    83e6:	06 56       	rla	r6		;
    83e8:	06 56       	rla	r6		;
    83ea:	06 56       	rla	r6		;
    83ec:	06 d4       	bis	r4,	r6	;
    83ee:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    83f2:	18 41 20 00 	mov	32(r1),	r8	;0x00020
    83f6:	18 51 06 00 	add	6(r1),	r8	;
    83fa:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    83fe:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    8402:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    8406:	07 ee       	xor	r14,	r7	;
    8408:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    840c:	0a e8       	xor	r8,	r10	;
    840e:	1f 41 26 00 	mov	38(r1),	r15	;0x00026
    8412:	0f 57       	add	r7,	r15	;
    8414:	14 41 34 00 	mov	52(r1),	r4	;0x00034
    8418:	04 6a       	addc	r10,	r4	;
    841a:	16 41 20 00 	mov	32(r1),	r6	;0x00020
    841e:	06 ef       	xor	r15,	r6	;
    8420:	1c 41 36 00 	mov	54(r1),	r12	;0x00036
    8424:	0c e4       	xor	r4,	r12	;
    8426:	05 46       	mov	r6,	r5	;
    8428:	12 c3       	clrc			
    842a:	05 10       	rrc	r5		;
    842c:	12 c3       	clrc			
    842e:	05 10       	rrc	r5		;
    8430:	12 c3       	clrc			
    8432:	05 10       	rrc	r5		;
    8434:	12 c3       	clrc			
    8436:	05 10       	rrc	r5		;
    8438:	0d 4c       	mov	r12,	r13	;
    843a:	0d 5d       	rla	r13		;
    843c:	0d 5d       	rla	r13		;
    843e:	0d 5d       	rla	r13		;
    8440:	0d 5d       	rla	r13		;
    8442:	0d 5d       	rla	r13		;
    8444:	0d 5d       	rla	r13		;
    8446:	0d 5d       	rla	r13		;
    8448:	0d 5d       	rla	r13		;
    844a:	0d 5d       	rla	r13		;
    844c:	0d 5d       	rla	r13		;
    844e:	0d 5d       	rla	r13		;
    8450:	0d 5d       	rla	r13		;
    8452:	0d d5       	bis	r5,	r13	;
    8454:	12 c3       	clrc			
    8456:	0c 10       	rrc	r12		;
    8458:	12 c3       	clrc			
    845a:	0c 10       	rrc	r12		;
    845c:	12 c3       	clrc			
    845e:	0c 10       	rrc	r12		;
    8460:	12 c3       	clrc			
    8462:	0c 10       	rrc	r12		;
    8464:	06 56       	rla	r6		;
    8466:	06 56       	rla	r6		;
    8468:	06 56       	rla	r6		;
    846a:	06 56       	rla	r6		;
    846c:	06 56       	rla	r6		;
    846e:	06 56       	rla	r6		;
    8470:	06 56       	rla	r6		;
    8472:	06 56       	rla	r6		;
    8474:	06 56       	rla	r6		;
    8476:	06 56       	rla	r6		;
    8478:	06 56       	rla	r6		;
    847a:	06 56       	rla	r6		;
    847c:	0c d6       	bis	r6,	r12	;
    847e:	08 5c       	add	r12,	r8	;
    8480:	81 48 06 00 	mov	r8,	6(r1)	;
    8484:	0e 6d       	addc	r13,	r14	;
    8486:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    848a:	07 e8       	xor	r8,	r7	;
    848c:	0a ee       	xor	r14,	r10	;
    848e:	08 47       	mov	r7,	r8	;
    8490:	12 c3       	clrc			
    8492:	08 10       	rrc	r8		;
    8494:	12 c3       	clrc			
    8496:	08 10       	rrc	r8		;
    8498:	12 c3       	clrc			
    849a:	08 10       	rrc	r8		;
    849c:	12 c3       	clrc			
    849e:	08 10       	rrc	r8		;
    84a0:	12 c3       	clrc			
    84a2:	08 10       	rrc	r8		;
    84a4:	12 c3       	clrc			
    84a6:	08 10       	rrc	r8		;
    84a8:	12 c3       	clrc			
    84aa:	08 10       	rrc	r8		;
    84ac:	12 c3       	clrc			
    84ae:	08 10       	rrc	r8		;
    84b0:	0e 4a       	mov	r10,	r14	;
    84b2:	0e 5e       	rla	r14		;
    84b4:	0e 5e       	rla	r14		;
    84b6:	0e 5e       	rla	r14		;
    84b8:	0e 5e       	rla	r14		;
    84ba:	0e 5e       	rla	r14		;
    84bc:	0e 5e       	rla	r14		;
    84be:	0e 5e       	rla	r14		;
    84c0:	0e 5e       	rla	r14		;
    84c2:	08 de       	bis	r14,	r8	;
    84c4:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    84c8:	12 c3       	clrc			
    84ca:	0a 10       	rrc	r10		;
    84cc:	12 c3       	clrc			
    84ce:	0a 10       	rrc	r10		;
    84d0:	12 c3       	clrc			
    84d2:	0a 10       	rrc	r10		;
    84d4:	12 c3       	clrc			
    84d6:	0a 10       	rrc	r10		;
    84d8:	12 c3       	clrc			
    84da:	0a 10       	rrc	r10		;
    84dc:	12 c3       	clrc			
    84de:	0a 10       	rrc	r10		;
    84e0:	12 c3       	clrc			
    84e2:	0a 10       	rrc	r10		;
    84e4:	12 c3       	clrc			
    84e6:	0a 10       	rrc	r10		;
    84e8:	07 57       	rla	r7		;
    84ea:	07 57       	rla	r7		;
    84ec:	07 57       	rla	r7		;
    84ee:	07 57       	rla	r7		;
    84f0:	07 57       	rla	r7		;
    84f2:	07 57       	rla	r7		;
    84f4:	07 57       	rla	r7		;
    84f6:	07 57       	rla	r7		;
    84f8:	0a d7       	bis	r7,	r10	;
    84fa:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    84fe:	0f 5a       	add	r10,	r15	;
    8500:	08 64       	addc	r4,	r8	;
    8502:	81 48 20 00 	mov	r8,	32(r1)	; 0x0020
    8506:	0c ef       	xor	r15,	r12	;
    8508:	0d e8       	xor	r8,	r13	;
    850a:	0a 4c       	mov	r12,	r10	;
    850c:	12 c3       	clrc			
    850e:	0a 10       	rrc	r10		;
    8510:	12 c3       	clrc			
    8512:	0a 10       	rrc	r10		;
    8514:	12 c3       	clrc			
    8516:	0a 10       	rrc	r10		;
    8518:	12 c3       	clrc			
    851a:	0a 10       	rrc	r10		;
    851c:	12 c3       	clrc			
    851e:	0a 10       	rrc	r10		;
    8520:	12 c3       	clrc			
    8522:	0a 10       	rrc	r10		;
    8524:	12 c3       	clrc			
    8526:	0a 10       	rrc	r10		;
    8528:	12 c3       	clrc			
    852a:	0a 10       	rrc	r10		;
    852c:	12 c3       	clrc			
    852e:	0a 10       	rrc	r10		;
    8530:	0e 4d       	mov	r13,	r14	;
    8532:	0e 5e       	rla	r14		;
    8534:	0e 5e       	rla	r14		;
    8536:	0e 5e       	rla	r14		;
    8538:	0e 5e       	rla	r14		;
    853a:	0e 5e       	rla	r14		;
    853c:	0e 5e       	rla	r14		;
    853e:	0e 5e       	rla	r14		;
    8540:	0a de       	bis	r14,	r10	;
    8542:	81 4a 34 00 	mov	r10,	52(r1)	; 0x0034
    8546:	12 c3       	clrc			
    8548:	0d 10       	rrc	r13		;
    854a:	12 c3       	clrc			
    854c:	0d 10       	rrc	r13		;
    854e:	12 c3       	clrc			
    8550:	0d 10       	rrc	r13		;
    8552:	12 c3       	clrc			
    8554:	0d 10       	rrc	r13		;
    8556:	12 c3       	clrc			
    8558:	0d 10       	rrc	r13		;
    855a:	12 c3       	clrc			
    855c:	0d 10       	rrc	r13		;
    855e:	12 c3       	clrc			
    8560:	0d 10       	rrc	r13		;
    8562:	12 c3       	clrc			
    8564:	0d 10       	rrc	r13		;
    8566:	12 c3       	clrc			
    8568:	0d 10       	rrc	r13		;
    856a:	0c 5c       	rla	r12		;
    856c:	0c 5c       	rla	r12		;
    856e:	0c 5c       	rla	r12		;
    8570:	0c 5c       	rla	r12		;
    8572:	0c 5c       	rla	r12		;
    8574:	0c 5c       	rla	r12		;
    8576:	0c 5c       	rla	r12		;
    8578:	0d dc       	bis	r12,	r13	;
    857a:	81 4d 26 00 	mov	r13,	38(r1)	; 0x0026
    857e:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    8582:	16 51 02 00 	add	2(r1),	r6	;
    8586:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    858a:	1c 61 04 00 	addc	4(r1),	r12	;
    858e:	04 4c       	mov	r12,	r4	;
    8590:	1a 41 32 00 	mov	50(r1),	r10	;0x00032
    8594:	0a ec       	xor	r12,	r10	;
    8596:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    859a:	0c e6       	xor	r6,	r12	;
    859c:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    85a0:	0e 5a       	add	r10,	r14	;
    85a2:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    85a6:	05 6c       	addc	r12,	r5	;
    85a8:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    85ac:	07 ee       	xor	r14,	r7	;
    85ae:	1d 41 28 00 	mov	40(r1),	r13	;0x00028
    85b2:	0d e5       	xor	r5,	r13	;
    85b4:	0b 47       	mov	r7,	r11	;
    85b6:	12 c3       	clrc			
    85b8:	0b 10       	rrc	r11		;
    85ba:	12 c3       	clrc			
    85bc:	0b 10       	rrc	r11		;
    85be:	12 c3       	clrc			
    85c0:	0b 10       	rrc	r11		;
    85c2:	12 c3       	clrc			
    85c4:	0b 10       	rrc	r11		;
    85c6:	08 4d       	mov	r13,	r8	;
    85c8:	08 58       	rla	r8		;
    85ca:	08 58       	rla	r8		;
    85cc:	08 58       	rla	r8		;
    85ce:	08 58       	rla	r8		;
    85d0:	08 58       	rla	r8		;
    85d2:	08 58       	rla	r8		;
    85d4:	08 58       	rla	r8		;
    85d6:	08 58       	rla	r8		;
    85d8:	08 58       	rla	r8		;
    85da:	08 58       	rla	r8		;
    85dc:	08 58       	rla	r8		;
    85de:	08 58       	rla	r8		;
    85e0:	08 db       	bis	r11,	r8	;
    85e2:	12 c3       	clrc			
    85e4:	0d 10       	rrc	r13		;
    85e6:	12 c3       	clrc			
    85e8:	0d 10       	rrc	r13		;
    85ea:	12 c3       	clrc			
    85ec:	0d 10       	rrc	r13		;
    85ee:	12 c3       	clrc			
    85f0:	0d 10       	rrc	r13		;
    85f2:	07 57       	rla	r7		;
    85f4:	07 57       	rla	r7		;
    85f6:	07 57       	rla	r7		;
    85f8:	07 57       	rla	r7		;
    85fa:	07 57       	rla	r7		;
    85fc:	07 57       	rla	r7		;
    85fe:	07 57       	rla	r7		;
    8600:	07 57       	rla	r7		;
    8602:	07 57       	rla	r7		;
    8604:	07 57       	rla	r7		;
    8606:	07 57       	rla	r7		;
    8608:	07 57       	rla	r7		;
    860a:	0d d7       	bis	r7,	r13	;
    860c:	06 5d       	add	r13,	r6	;
    860e:	81 46 02 00 	mov	r6,	2(r1)	;
    8612:	04 68       	addc	r8,	r4	;
    8614:	81 44 04 00 	mov	r4,	4(r1)	;
    8618:	07 46       	mov	r6,	r7	;
    861a:	07 ea       	xor	r10,	r7	;
    861c:	0c e4       	xor	r4,	r12	;
    861e:	04 47       	mov	r7,	r4	;
    8620:	12 c3       	clrc			
    8622:	04 10       	rrc	r4		;
    8624:	12 c3       	clrc			
    8626:	04 10       	rrc	r4		;
    8628:	12 c3       	clrc			
    862a:	04 10       	rrc	r4		;
    862c:	12 c3       	clrc			
    862e:	04 10       	rrc	r4		;
    8630:	12 c3       	clrc			
    8632:	04 10       	rrc	r4		;
    8634:	12 c3       	clrc			
    8636:	04 10       	rrc	r4		;
    8638:	12 c3       	clrc			
    863a:	04 10       	rrc	r4		;
    863c:	12 c3       	clrc			
    863e:	04 10       	rrc	r4		;
    8640:	0a 4c       	mov	r12,	r10	;
    8642:	0a 5a       	rla	r10		;
    8644:	0a 5a       	rla	r10		;
    8646:	0a 5a       	rla	r10		;
    8648:	0a 5a       	rla	r10		;
    864a:	0a 5a       	rla	r10		;
    864c:	0a 5a       	rla	r10		;
    864e:	0a 5a       	rla	r10		;
    8650:	0a 5a       	rla	r10		;
    8652:	04 da       	bis	r10,	r4	;
    8654:	12 c3       	clrc			
    8656:	0c 10       	rrc	r12		;
    8658:	12 c3       	clrc			
    865a:	0c 10       	rrc	r12		;
    865c:	12 c3       	clrc			
    865e:	0c 10       	rrc	r12		;
    8660:	12 c3       	clrc			
    8662:	0c 10       	rrc	r12		;
    8664:	12 c3       	clrc			
    8666:	0c 10       	rrc	r12		;
    8668:	12 c3       	clrc			
    866a:	0c 10       	rrc	r12		;
    866c:	12 c3       	clrc			
    866e:	0c 10       	rrc	r12		;
    8670:	12 c3       	clrc			
    8672:	0c 10       	rrc	r12		;
    8674:	0a 47       	mov	r7,	r10	;
    8676:	0a 5a       	rla	r10		;
    8678:	0a 5a       	rla	r10		;
    867a:	0a 5a       	rla	r10		;
    867c:	0a 5a       	rla	r10		;
    867e:	0a 5a       	rla	r10		;
    8680:	0a 5a       	rla	r10		;
    8682:	0a 5a       	rla	r10		;
    8684:	0a 5a       	rla	r10		;
    8686:	0c da       	bis	r10,	r12	;
    8688:	0e 5c       	add	r12,	r14	;
    868a:	05 64       	addc	r4,	r5	;
    868c:	0d ee       	xor	r14,	r13	;
    868e:	08 e5       	xor	r5,	r8	;
    8690:	07 4d       	mov	r13,	r7	;
    8692:	12 c3       	clrc			
    8694:	07 10       	rrc	r7		;
    8696:	12 c3       	clrc			
    8698:	07 10       	rrc	r7		;
    869a:	12 c3       	clrc			
    869c:	07 10       	rrc	r7		;
    869e:	12 c3       	clrc			
    86a0:	07 10       	rrc	r7		;
    86a2:	12 c3       	clrc			
    86a4:	07 10       	rrc	r7		;
    86a6:	12 c3       	clrc			
    86a8:	07 10       	rrc	r7		;
    86aa:	12 c3       	clrc			
    86ac:	07 10       	rrc	r7		;
    86ae:	12 c3       	clrc			
    86b0:	07 10       	rrc	r7		;
    86b2:	12 c3       	clrc			
    86b4:	07 10       	rrc	r7		;
    86b6:	0a 48       	mov	r8,	r10	;
    86b8:	0a 5a       	rla	r10		;
    86ba:	0a 5a       	rla	r10		;
    86bc:	0a 5a       	rla	r10		;
    86be:	0a 5a       	rla	r10		;
    86c0:	0a 5a       	rla	r10		;
    86c2:	0a 5a       	rla	r10		;
    86c4:	0a 5a       	rla	r10		;
    86c6:	07 da       	bis	r10,	r7	;
    86c8:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    86cc:	12 c3       	clrc			
    86ce:	08 10       	rrc	r8		;
    86d0:	12 c3       	clrc			
    86d2:	08 10       	rrc	r8		;
    86d4:	12 c3       	clrc			
    86d6:	08 10       	rrc	r8		;
    86d8:	12 c3       	clrc			
    86da:	08 10       	rrc	r8		;
    86dc:	12 c3       	clrc			
    86de:	08 10       	rrc	r8		;
    86e0:	12 c3       	clrc			
    86e2:	08 10       	rrc	r8		;
    86e4:	12 c3       	clrc			
    86e6:	08 10       	rrc	r8		;
    86e8:	12 c3       	clrc			
    86ea:	08 10       	rrc	r8		;
    86ec:	12 c3       	clrc			
    86ee:	08 10       	rrc	r8		;
    86f0:	0d 5d       	rla	r13		;
    86f2:	0d 5d       	rla	r13		;
    86f4:	0d 5d       	rla	r13		;
    86f6:	0d 5d       	rla	r13		;
    86f8:	0d 5d       	rla	r13		;
    86fa:	0d 5d       	rla	r13		;
    86fc:	0d 5d       	rla	r13		;
    86fe:	08 dd       	bis	r13,	r8	;
    8700:	81 48 10 00 	mov	r8,	16(r1)	; 0x0010
    8704:	16 41 08 00 	mov	8(r1),	r6	;
    8708:	16 51 12 00 	add	18(r1),	r6	;0x00012
    870c:	2b 41       	mov	@r1,	r11	;
    870e:	1b 61 3e 00 	addc	62(r1),	r11	;0x0003e
    8712:	0a 44       	mov	r4,	r10	;
    8714:	0a eb       	xor	r11,	r10	;
    8716:	0c e6       	xor	r6,	r12	;
    8718:	0f 5a       	add	r10,	r15	;
    871a:	14 41 20 00 	mov	32(r1),	r4	;0x00020
    871e:	04 6c       	addc	r12,	r4	;
    8720:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    8724:	0d ef       	xor	r15,	r13	;
    8726:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    872a:	07 e4       	xor	r4,	r7	;
    872c:	08 4d       	mov	r13,	r8	;
    872e:	12 c3       	clrc			
    8730:	08 10       	rrc	r8		;
    8732:	12 c3       	clrc			
    8734:	08 10       	rrc	r8		;
    8736:	12 c3       	clrc			
    8738:	08 10       	rrc	r8		;
    873a:	12 c3       	clrc			
    873c:	08 10       	rrc	r8		;
    873e:	81 48 00 00 	mov	r8,	0(r1)	;
    8742:	08 47       	mov	r7,	r8	;
    8744:	08 58       	rla	r8		;
    8746:	08 58       	rla	r8		;
    8748:	08 58       	rla	r8		;
    874a:	08 58       	rla	r8		;
    874c:	08 58       	rla	r8		;
    874e:	08 58       	rla	r8		;
    8750:	08 58       	rla	r8		;
    8752:	08 58       	rla	r8		;
    8754:	08 58       	rla	r8		;
    8756:	08 58       	rla	r8		;
    8758:	08 58       	rla	r8		;
    875a:	08 58       	rla	r8		;
    875c:	28 d1       	bis	@r1,	r8	;
    875e:	12 c3       	clrc			
    8760:	07 10       	rrc	r7		;
    8762:	12 c3       	clrc			
    8764:	07 10       	rrc	r7		;
    8766:	12 c3       	clrc			
    8768:	07 10       	rrc	r7		;
    876a:	12 c3       	clrc			
    876c:	07 10       	rrc	r7		;
    876e:	0d 5d       	rla	r13		;
    8770:	0d 5d       	rla	r13		;
    8772:	0d 5d       	rla	r13		;
    8774:	0d 5d       	rla	r13		;
    8776:	0d 5d       	rla	r13		;
    8778:	0d 5d       	rla	r13		;
    877a:	0d 5d       	rla	r13		;
    877c:	0d 5d       	rla	r13		;
    877e:	0d 5d       	rla	r13		;
    8780:	0d 5d       	rla	r13		;
    8782:	0d 5d       	rla	r13		;
    8784:	0d 5d       	rla	r13		;
    8786:	07 dd       	bis	r13,	r7	;
    8788:	06 57       	add	r7,	r6	;
    878a:	81 46 08 00 	mov	r6,	8(r1)	;
    878e:	0b 68       	addc	r8,	r11	;
    8790:	81 4b 00 00 	mov	r11,	0(r1)	;
    8794:	0a e6       	xor	r6,	r10	;
    8796:	0c eb       	xor	r11,	r12	;
    8798:	06 4a       	mov	r10,	r6	;
    879a:	12 c3       	clrc			
    879c:	06 10       	rrc	r6		;
    879e:	12 c3       	clrc			
    87a0:	06 10       	rrc	r6		;
    87a2:	12 c3       	clrc			
    87a4:	06 10       	rrc	r6		;
    87a6:	12 c3       	clrc			
    87a8:	06 10       	rrc	r6		;
    87aa:	12 c3       	clrc			
    87ac:	06 10       	rrc	r6		;
    87ae:	12 c3       	clrc			
    87b0:	06 10       	rrc	r6		;
    87b2:	12 c3       	clrc			
    87b4:	06 10       	rrc	r6		;
    87b6:	12 c3       	clrc			
    87b8:	06 10       	rrc	r6		;
    87ba:	0d 4c       	mov	r12,	r13	;
    87bc:	0d 5d       	rla	r13		;
    87be:	0d 5d       	rla	r13		;
    87c0:	0d 5d       	rla	r13		;
    87c2:	0d 5d       	rla	r13		;
    87c4:	0d 5d       	rla	r13		;
    87c6:	0d 5d       	rla	r13		;
    87c8:	0d 5d       	rla	r13		;
    87ca:	0d 5d       	rla	r13		;
    87cc:	06 dd       	bis	r13,	r6	;
    87ce:	81 46 32 00 	mov	r6,	50(r1)	; 0x0032
    87d2:	12 c3       	clrc			
    87d4:	0c 10       	rrc	r12		;
    87d6:	12 c3       	clrc			
    87d8:	0c 10       	rrc	r12		;
    87da:	12 c3       	clrc			
    87dc:	0c 10       	rrc	r12		;
    87de:	12 c3       	clrc			
    87e0:	0c 10       	rrc	r12		;
    87e2:	12 c3       	clrc			
    87e4:	0c 10       	rrc	r12		;
    87e6:	12 c3       	clrc			
    87e8:	0c 10       	rrc	r12		;
    87ea:	12 c3       	clrc			
    87ec:	0c 10       	rrc	r12		;
    87ee:	12 c3       	clrc			
    87f0:	0c 10       	rrc	r12		;
    87f2:	0a 5a       	rla	r10		;
    87f4:	0a 5a       	rla	r10		;
    87f6:	0a 5a       	rla	r10		;
    87f8:	0a 5a       	rla	r10		;
    87fa:	0a 5a       	rla	r10		;
    87fc:	0a 5a       	rla	r10		;
    87fe:	0a 5a       	rla	r10		;
    8800:	0a 5a       	rla	r10		;
    8802:	0c da       	bis	r10,	r12	;
    8804:	81 4c 2e 00 	mov	r12,	46(r1)	; 0x002e
    8808:	0f 5c       	add	r12,	r15	;
    880a:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    880e:	0a 46       	mov	r6,	r10	;
    8810:	0a 64       	addc	r4,	r10	;
    8812:	81 4a 30 00 	mov	r10,	48(r1)	; 0x0030
    8816:	07 ef       	xor	r15,	r7	;
    8818:	08 ea       	xor	r10,	r8	;
    881a:	0c 47       	mov	r7,	r12	;
    881c:	12 c3       	clrc			
    881e:	0c 10       	rrc	r12		;
    8820:	12 c3       	clrc			
    8822:	0c 10       	rrc	r12		;
    8824:	12 c3       	clrc			
    8826:	0c 10       	rrc	r12		;
    8828:	12 c3       	clrc			
    882a:	0c 10       	rrc	r12		;
    882c:	12 c3       	clrc			
    882e:	0c 10       	rrc	r12		;
    8830:	12 c3       	clrc			
    8832:	0c 10       	rrc	r12		;
    8834:	12 c3       	clrc			
    8836:	0c 10       	rrc	r12		;
    8838:	12 c3       	clrc			
    883a:	0c 10       	rrc	r12		;
    883c:	12 c3       	clrc			
    883e:	0c 10       	rrc	r12		;
    8840:	06 48       	mov	r8,	r6	;
    8842:	06 56       	rla	r6		;
    8844:	06 56       	rla	r6		;
    8846:	06 56       	rla	r6		;
    8848:	06 56       	rla	r6		;
    884a:	06 56       	rla	r6		;
    884c:	06 56       	rla	r6		;
    884e:	06 56       	rla	r6		;
    8850:	0c d6       	bis	r6,	r12	;
    8852:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012
    8856:	12 c3       	clrc			
    8858:	08 10       	rrc	r8		;
    885a:	12 c3       	clrc			
    885c:	08 10       	rrc	r8		;
    885e:	12 c3       	clrc			
    8860:	08 10       	rrc	r8		;
    8862:	12 c3       	clrc			
    8864:	08 10       	rrc	r8		;
    8866:	12 c3       	clrc			
    8868:	08 10       	rrc	r8		;
    886a:	12 c3       	clrc			
    886c:	08 10       	rrc	r8		;
    886e:	12 c3       	clrc			
    8870:	08 10       	rrc	r8		;
    8872:	12 c3       	clrc			
    8874:	08 10       	rrc	r8		;
    8876:	12 c3       	clrc			
    8878:	08 10       	rrc	r8		;
    887a:	07 57       	rla	r7		;
    887c:	07 57       	rla	r7		;
    887e:	07 57       	rla	r7		;
    8880:	07 57       	rla	r7		;
    8882:	07 57       	rla	r7		;
    8884:	07 57       	rla	r7		;
    8886:	07 57       	rla	r7		;
    8888:	08 d7       	bis	r7,	r8	;
    888a:	81 48 20 00 	mov	r8,	32(r1)	; 0x0020
    888e:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    8892:	1f 51 26 00 	add	38(r1),	r15	;0x00026
    8896:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    889a:	17 61 34 00 	addc	52(r1),	r7	;0x00034
    889e:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    88a2:	0d e7       	xor	r7,	r13	;
    88a4:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    88a8:	08 ef       	xor	r15,	r8	;
    88aa:	0e 5d       	add	r13,	r14	;
    88ac:	05 68       	addc	r8,	r5	;
    88ae:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    88b2:	0c ee       	xor	r14,	r12	;
    88b4:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    88b8:	0a e5       	xor	r5,	r10	;
    88ba:	04 4c       	mov	r12,	r4	;
    88bc:	12 c3       	clrc			
    88be:	04 10       	rrc	r4		;
    88c0:	12 c3       	clrc			
    88c2:	04 10       	rrc	r4		;
    88c4:	12 c3       	clrc			
    88c6:	04 10       	rrc	r4		;
    88c8:	12 c3       	clrc			
    88ca:	04 10       	rrc	r4		;
    88cc:	06 4a       	mov	r10,	r6	;
    88ce:	06 56       	rla	r6		;
    88d0:	06 56       	rla	r6		;
    88d2:	06 56       	rla	r6		;
    88d4:	06 56       	rla	r6		;
    88d6:	06 56       	rla	r6		;
    88d8:	06 56       	rla	r6		;
    88da:	06 56       	rla	r6		;
    88dc:	06 56       	rla	r6		;
    88de:	06 56       	rla	r6		;
    88e0:	06 56       	rla	r6		;
    88e2:	06 56       	rla	r6		;
    88e4:	06 56       	rla	r6		;
    88e6:	06 d4       	bis	r4,	r6	;
    88e8:	12 c3       	clrc			
    88ea:	0a 10       	rrc	r10		;
    88ec:	12 c3       	clrc			
    88ee:	0a 10       	rrc	r10		;
    88f0:	12 c3       	clrc			
    88f2:	0a 10       	rrc	r10		;
    88f4:	12 c3       	clrc			
    88f6:	0a 10       	rrc	r10		;
    88f8:	0c 5c       	rla	r12		;
    88fa:	0c 5c       	rla	r12		;
    88fc:	0c 5c       	rla	r12		;
    88fe:	0c 5c       	rla	r12		;
    8900:	0c 5c       	rla	r12		;
    8902:	0c 5c       	rla	r12		;
    8904:	0c 5c       	rla	r12		;
    8906:	0c 5c       	rla	r12		;
    8908:	0c 5c       	rla	r12		;
    890a:	0c 5c       	rla	r12		;
    890c:	0c 5c       	rla	r12		;
    890e:	0c 5c       	rla	r12		;
    8910:	0c da       	bis	r10,	r12	;
    8912:	0f 5c       	add	r12,	r15	;
    8914:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    8918:	07 66       	addc	r6,	r7	;
    891a:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    891e:	0d ef       	xor	r15,	r13	;
    8920:	08 e7       	xor	r7,	r8	;
    8922:	0a 4d       	mov	r13,	r10	;
    8924:	12 c3       	clrc			
    8926:	0a 10       	rrc	r10		;
    8928:	12 c3       	clrc			
    892a:	0a 10       	rrc	r10		;
    892c:	12 c3       	clrc			
    892e:	0a 10       	rrc	r10		;
    8930:	12 c3       	clrc			
    8932:	0a 10       	rrc	r10		;
    8934:	12 c3       	clrc			
    8936:	0a 10       	rrc	r10		;
    8938:	12 c3       	clrc			
    893a:	0a 10       	rrc	r10		;
    893c:	12 c3       	clrc			
    893e:	0a 10       	rrc	r10		;
    8940:	12 c3       	clrc			
    8942:	0a 10       	rrc	r10		;
    8944:	0f 48       	mov	r8,	r15	;
    8946:	0f 5f       	rla	r15		;
    8948:	0f 5f       	rla	r15		;
    894a:	0f 5f       	rla	r15		;
    894c:	0f 5f       	rla	r15		;
    894e:	0f 5f       	rla	r15		;
    8950:	0f 5f       	rla	r15		;
    8952:	0f 5f       	rla	r15		;
    8954:	0f 5f       	rla	r15		;
    8956:	0a df       	bis	r15,	r10	;
    8958:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    895c:	12 c3       	clrc			
    895e:	08 10       	rrc	r8		;
    8960:	12 c3       	clrc			
    8962:	08 10       	rrc	r8		;
    8964:	12 c3       	clrc			
    8966:	08 10       	rrc	r8		;
    8968:	12 c3       	clrc			
    896a:	08 10       	rrc	r8		;
    896c:	12 c3       	clrc			
    896e:	08 10       	rrc	r8		;
    8970:	12 c3       	clrc			
    8972:	08 10       	rrc	r8		;
    8974:	12 c3       	clrc			
    8976:	08 10       	rrc	r8		;
    8978:	12 c3       	clrc			
    897a:	08 10       	rrc	r8		;
    897c:	0d 5d       	rla	r13		;
    897e:	0d 5d       	rla	r13		;
    8980:	0d 5d       	rla	r13		;
    8982:	0d 5d       	rla	r13		;
    8984:	0d 5d       	rla	r13		;
    8986:	0d 5d       	rla	r13		;
    8988:	0d 5d       	rla	r13		;
    898a:	0d 5d       	rla	r13		;
    898c:	0b 48       	mov	r8,	r11	;
    898e:	0b dd       	bis	r13,	r11	;
    8990:	0e 5b       	add	r11,	r14	;
    8992:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    8996:	05 6a       	addc	r10,	r5	;
    8998:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    899c:	0c ee       	xor	r14,	r12	;
    899e:	06 e5       	xor	r5,	r6	;
    89a0:	0e 4c       	mov	r12,	r14	;
    89a2:	12 c3       	clrc			
    89a4:	0e 10       	rrc	r14		;
    89a6:	12 c3       	clrc			
    89a8:	0e 10       	rrc	r14		;
    89aa:	12 c3       	clrc			
    89ac:	0e 10       	rrc	r14		;
    89ae:	12 c3       	clrc			
    89b0:	0e 10       	rrc	r14		;
    89b2:	12 c3       	clrc			
    89b4:	0e 10       	rrc	r14		;
    89b6:	12 c3       	clrc			
    89b8:	0e 10       	rrc	r14		;
    89ba:	12 c3       	clrc			
    89bc:	0e 10       	rrc	r14		;
    89be:	12 c3       	clrc			
    89c0:	0e 10       	rrc	r14		;
    89c2:	12 c3       	clrc			
    89c4:	0e 10       	rrc	r14		;
    89c6:	0d 46       	mov	r6,	r13	;
    89c8:	0d 5d       	rla	r13		;
    89ca:	0d 5d       	rla	r13		;
    89cc:	0d 5d       	rla	r13		;
    89ce:	0d 5d       	rla	r13		;
    89d0:	0d 5d       	rla	r13		;
    89d2:	0d 5d       	rla	r13		;
    89d4:	0d 5d       	rla	r13		;
    89d6:	0e dd       	bis	r13,	r14	;
    89d8:	81 4e 36 00 	mov	r14,	54(r1)	; 0x0036
    89dc:	12 c3       	clrc			
    89de:	06 10       	rrc	r6		;
    89e0:	12 c3       	clrc			
    89e2:	06 10       	rrc	r6		;
    89e4:	12 c3       	clrc			
    89e6:	06 10       	rrc	r6		;
    89e8:	12 c3       	clrc			
    89ea:	06 10       	rrc	r6		;
    89ec:	12 c3       	clrc			
    89ee:	06 10       	rrc	r6		;
    89f0:	12 c3       	clrc			
    89f2:	06 10       	rrc	r6		;
    89f4:	12 c3       	clrc			
    89f6:	06 10       	rrc	r6		;
    89f8:	12 c3       	clrc			
    89fa:	06 10       	rrc	r6		;
    89fc:	12 c3       	clrc			
    89fe:	06 10       	rrc	r6		;
    8a00:	0c 5c       	rla	r12		;
    8a02:	0c 5c       	rla	r12		;
    8a04:	0c 5c       	rla	r12		;
    8a06:	0c 5c       	rla	r12		;
    8a08:	0c 5c       	rla	r12		;
    8a0a:	0c 5c       	rla	r12		;
    8a0c:	0c 5c       	rla	r12		;
    8a0e:	06 dc       	bis	r12,	r6	;
    8a10:	81 46 16 00 	mov	r6,	22(r1)	; 0x0016
    8a14:	18 41 06 00 	mov	6(r1),	r8	;
    8a18:	18 51 10 00 	add	16(r1),	r8	;0x00010
    8a1c:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    8a20:	1e 61 28 00 	addc	40(r1),	r14	;0x00028
    8a24:	16 41 1c 00 	mov	28(r1),	r6	;0x0001c
    8a28:	06 ee       	xor	r14,	r6	;
    8a2a:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    8a2e:	05 e8       	xor	r8,	r5	;
    8a30:	1f 41 2c 00 	mov	44(r1),	r15	;0x0002c
    8a34:	0f 56       	add	r6,	r15	;
    8a36:	14 41 38 00 	mov	56(r1),	r4	;0x00038
    8a3a:	04 65       	addc	r5,	r4	;
    8a3c:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    8a40:	0d ef       	xor	r15,	r13	;
    8a42:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    8a46:	07 e4       	xor	r4,	r7	;
    8a48:	0a 4d       	mov	r13,	r10	;
    8a4a:	12 c3       	clrc			
    8a4c:	0a 10       	rrc	r10		;
    8a4e:	12 c3       	clrc			
    8a50:	0a 10       	rrc	r10		;
    8a52:	12 c3       	clrc			
    8a54:	0a 10       	rrc	r10		;
    8a56:	12 c3       	clrc			
    8a58:	0a 10       	rrc	r10		;
    8a5a:	0c 47       	mov	r7,	r12	;
    8a5c:	0c 5c       	rla	r12		;
    8a5e:	0c 5c       	rla	r12		;
    8a60:	0c 5c       	rla	r12		;
    8a62:	0c 5c       	rla	r12		;
    8a64:	0c 5c       	rla	r12		;
    8a66:	0c 5c       	rla	r12		;
    8a68:	0c 5c       	rla	r12		;
    8a6a:	0c 5c       	rla	r12		;
    8a6c:	0c 5c       	rla	r12		;
    8a6e:	0c 5c       	rla	r12		;
    8a70:	0c 5c       	rla	r12		;
    8a72:	0c 5c       	rla	r12		;
    8a74:	0c da       	bis	r10,	r12	;
    8a76:	12 c3       	clrc			
    8a78:	07 10       	rrc	r7		;
    8a7a:	12 c3       	clrc			
    8a7c:	07 10       	rrc	r7		;
    8a7e:	12 c3       	clrc			
    8a80:	07 10       	rrc	r7		;
    8a82:	12 c3       	clrc			
    8a84:	07 10       	rrc	r7		;
    8a86:	0d 5d       	rla	r13		;
    8a88:	0d 5d       	rla	r13		;
    8a8a:	0d 5d       	rla	r13		;
    8a8c:	0d 5d       	rla	r13		;
    8a8e:	0d 5d       	rla	r13		;
    8a90:	0d 5d       	rla	r13		;
    8a92:	0d 5d       	rla	r13		;
    8a94:	0d 5d       	rla	r13		;
    8a96:	0d 5d       	rla	r13		;
    8a98:	0d 5d       	rla	r13		;
    8a9a:	0d 5d       	rla	r13		;
    8a9c:	0d 5d       	rla	r13		;
    8a9e:	07 dd       	bis	r13,	r7	;
    8aa0:	08 57       	add	r7,	r8	;
    8aa2:	81 48 06 00 	mov	r8,	6(r1)	;
    8aa6:	0e 6c       	addc	r12,	r14	;
    8aa8:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    8aac:	06 e8       	xor	r8,	r6	;
    8aae:	05 ee       	xor	r14,	r5	;
    8ab0:	0e 46       	mov	r6,	r14	;
    8ab2:	12 c3       	clrc			
    8ab4:	0e 10       	rrc	r14		;
    8ab6:	12 c3       	clrc			
    8ab8:	0e 10       	rrc	r14		;
    8aba:	12 c3       	clrc			
    8abc:	0e 10       	rrc	r14		;
    8abe:	12 c3       	clrc			
    8ac0:	0e 10       	rrc	r14		;
    8ac2:	12 c3       	clrc			
    8ac4:	0e 10       	rrc	r14		;
    8ac6:	12 c3       	clrc			
    8ac8:	0e 10       	rrc	r14		;
    8aca:	12 c3       	clrc			
    8acc:	0e 10       	rrc	r14		;
    8ace:	12 c3       	clrc			
    8ad0:	0e 10       	rrc	r14		;
    8ad2:	0d 45       	mov	r5,	r13	;
    8ad4:	0d 5d       	rla	r13		;
    8ad6:	0d 5d       	rla	r13		;
    8ad8:	0d 5d       	rla	r13		;
    8ada:	0d 5d       	rla	r13		;
    8adc:	0d 5d       	rla	r13		;
    8ade:	0d 5d       	rla	r13		;
    8ae0:	0d 5d       	rla	r13		;
    8ae2:	0d 5d       	rla	r13		;
    8ae4:	0e dd       	bis	r13,	r14	;
    8ae6:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    8aea:	12 c3       	clrc			
    8aec:	05 10       	rrc	r5		;
    8aee:	12 c3       	clrc			
    8af0:	05 10       	rrc	r5		;
    8af2:	12 c3       	clrc			
    8af4:	05 10       	rrc	r5		;
    8af6:	12 c3       	clrc			
    8af8:	05 10       	rrc	r5		;
    8afa:	12 c3       	clrc			
    8afc:	05 10       	rrc	r5		;
    8afe:	12 c3       	clrc			
    8b00:	05 10       	rrc	r5		;
    8b02:	12 c3       	clrc			
    8b04:	05 10       	rrc	r5		;
    8b06:	12 c3       	clrc			
    8b08:	05 10       	rrc	r5		;
    8b0a:	06 56       	rla	r6		;
    8b0c:	06 56       	rla	r6		;
    8b0e:	06 56       	rla	r6		;
    8b10:	06 56       	rla	r6		;
    8b12:	06 56       	rla	r6		;
    8b14:	06 56       	rla	r6		;
    8b16:	06 56       	rla	r6		;
    8b18:	06 56       	rla	r6		;
    8b1a:	05 d6       	bis	r6,	r5	;
    8b1c:	81 45 0e 00 	mov	r5,	14(r1)	; 0x000e
    8b20:	0f 55       	add	r5,	r15	;
    8b22:	04 6e       	addc	r14,	r4	;
    8b24:	07 ef       	xor	r15,	r7	;
    8b26:	0c e4       	xor	r4,	r12	;
    8b28:	0e 47       	mov	r7,	r14	;
    8b2a:	12 c3       	clrc			
    8b2c:	0e 10       	rrc	r14		;
    8b2e:	12 c3       	clrc			
    8b30:	0e 10       	rrc	r14		;
    8b32:	12 c3       	clrc			
    8b34:	0e 10       	rrc	r14		;
    8b36:	12 c3       	clrc			
    8b38:	0e 10       	rrc	r14		;
    8b3a:	12 c3       	clrc			
    8b3c:	0e 10       	rrc	r14		;
    8b3e:	12 c3       	clrc			
    8b40:	0e 10       	rrc	r14		;
    8b42:	12 c3       	clrc			
    8b44:	0e 10       	rrc	r14		;
    8b46:	12 c3       	clrc			
    8b48:	0e 10       	rrc	r14		;
    8b4a:	12 c3       	clrc			
    8b4c:	0e 10       	rrc	r14		;
    8b4e:	0d 4c       	mov	r12,	r13	;
    8b50:	0d 5d       	rla	r13		;
    8b52:	0d 5d       	rla	r13		;
    8b54:	0d 5d       	rla	r13		;
    8b56:	0d 5d       	rla	r13		;
    8b58:	0d 5d       	rla	r13		;
    8b5a:	0d 5d       	rla	r13		;
    8b5c:	0d 5d       	rla	r13		;
    8b5e:	0e dd       	bis	r13,	r14	;
    8b60:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    8b64:	12 c3       	clrc			
    8b66:	0c 10       	rrc	r12		;
    8b68:	12 c3       	clrc			
    8b6a:	0c 10       	rrc	r12		;
    8b6c:	12 c3       	clrc			
    8b6e:	0c 10       	rrc	r12		;
    8b70:	12 c3       	clrc			
    8b72:	0c 10       	rrc	r12		;
    8b74:	12 c3       	clrc			
    8b76:	0c 10       	rrc	r12		;
    8b78:	12 c3       	clrc			
    8b7a:	0c 10       	rrc	r12		;
    8b7c:	12 c3       	clrc			
    8b7e:	0c 10       	rrc	r12		;
    8b80:	12 c3       	clrc			
    8b82:	0c 10       	rrc	r12		;
    8b84:	12 c3       	clrc			
    8b86:	0c 10       	rrc	r12		;
    8b88:	07 57       	rla	r7		;
    8b8a:	07 57       	rla	r7		;
    8b8c:	07 57       	rla	r7		;
    8b8e:	07 57       	rla	r7		;
    8b90:	07 57       	rla	r7		;
    8b92:	07 57       	rla	r7		;
    8b94:	07 57       	rla	r7		;
    8b96:	0c d7       	bis	r7,	r12	;
    8b98:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    8b9c:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    8ba0:	16 51 02 00 	add	2(r1),	r6	;
    8ba4:	1c 41 3a 00 	mov	58(r1),	r12	;0x0003a
    8ba8:	1c 61 04 00 	addc	4(r1),	r12	;
    8bac:	81 4c 04 00 	mov	r12,	4(r1)	;
    8bb0:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    8bb4:	0a ec       	xor	r12,	r10	;
    8bb6:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    8bba:	08 e6       	xor	r6,	r8	;
    8bbc:	1e 41 14 00 	mov	20(r1),	r14	;0x00014
    8bc0:	0e 5a       	add	r10,	r14	;
    8bc2:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    8bc6:	05 68       	addc	r8,	r5	;
    8bc8:	17 41 2a 00 	mov	42(r1),	r7	;0x0002a
    8bcc:	07 ee       	xor	r14,	r7	;
    8bce:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    8bd2:	0d e5       	xor	r5,	r13	;
    8bd4:	0c 47       	mov	r7,	r12	;
    8bd6:	12 c3       	clrc			
    8bd8:	0c 10       	rrc	r12		;
    8bda:	12 c3       	clrc			
    8bdc:	0c 10       	rrc	r12		;
    8bde:	12 c3       	clrc			
    8be0:	0c 10       	rrc	r12		;
    8be2:	12 c3       	clrc			
    8be4:	0c 10       	rrc	r12		;
    8be6:	81 4c 02 00 	mov	r12,	2(r1)	;
    8bea:	0c 4d       	mov	r13,	r12	;
    8bec:	0c 5c       	rla	r12		;
    8bee:	0c 5c       	rla	r12		;
    8bf0:	0c 5c       	rla	r12		;
    8bf2:	0c 5c       	rla	r12		;
    8bf4:	0c 5c       	rla	r12		;
    8bf6:	0c 5c       	rla	r12		;
    8bf8:	0c 5c       	rla	r12		;
    8bfa:	0c 5c       	rla	r12		;
    8bfc:	0c 5c       	rla	r12		;
    8bfe:	0c 5c       	rla	r12		;
    8c00:	0c 5c       	rla	r12		;
    8c02:	0c 5c       	rla	r12		;
    8c04:	1c d1 02 00 	bis	2(r1),	r12	;
    8c08:	12 c3       	clrc			
    8c0a:	0d 10       	rrc	r13		;
    8c0c:	12 c3       	clrc			
    8c0e:	0d 10       	rrc	r13		;
    8c10:	12 c3       	clrc			
    8c12:	0d 10       	rrc	r13		;
    8c14:	12 c3       	clrc			
    8c16:	0d 10       	rrc	r13		;
    8c18:	07 57       	rla	r7		;
    8c1a:	07 57       	rla	r7		;
    8c1c:	07 57       	rla	r7		;
    8c1e:	07 57       	rla	r7		;
    8c20:	07 57       	rla	r7		;
    8c22:	07 57       	rla	r7		;
    8c24:	07 57       	rla	r7		;
    8c26:	07 57       	rla	r7		;
    8c28:	07 57       	rla	r7		;
    8c2a:	07 57       	rla	r7		;
    8c2c:	07 57       	rla	r7		;
    8c2e:	07 57       	rla	r7		;
    8c30:	0d d7       	bis	r7,	r13	;
    8c32:	06 5d       	add	r13,	r6	;
    8c34:	81 46 02 00 	mov	r6,	2(r1)	;
    8c38:	17 41 04 00 	mov	4(r1),	r7	;
    8c3c:	07 6c       	addc	r12,	r7	;
    8c3e:	81 47 04 00 	mov	r7,	4(r1)	;
    8c42:	0a e6       	xor	r6,	r10	;
    8c44:	08 e7       	xor	r7,	r8	;
    8c46:	06 4a       	mov	r10,	r6	;
    8c48:	12 c3       	clrc			
    8c4a:	06 10       	rrc	r6		;
    8c4c:	12 c3       	clrc			
    8c4e:	06 10       	rrc	r6		;
    8c50:	12 c3       	clrc			
    8c52:	06 10       	rrc	r6		;
    8c54:	12 c3       	clrc			
    8c56:	06 10       	rrc	r6		;
    8c58:	12 c3       	clrc			
    8c5a:	06 10       	rrc	r6		;
    8c5c:	12 c3       	clrc			
    8c5e:	06 10       	rrc	r6		;
    8c60:	12 c3       	clrc			
    8c62:	06 10       	rrc	r6		;
    8c64:	12 c3       	clrc			
    8c66:	06 10       	rrc	r6		;
    8c68:	07 48       	mov	r8,	r7	;
    8c6a:	07 57       	rla	r7		;
    8c6c:	07 57       	rla	r7		;
    8c6e:	07 57       	rla	r7		;
    8c70:	07 57       	rla	r7		;
    8c72:	07 57       	rla	r7		;
    8c74:	07 57       	rla	r7		;
    8c76:	07 57       	rla	r7		;
    8c78:	07 57       	rla	r7		;
    8c7a:	06 d7       	bis	r7,	r6	;
    8c7c:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    8c80:	12 c3       	clrc			
    8c82:	08 10       	rrc	r8		;
    8c84:	12 c3       	clrc			
    8c86:	08 10       	rrc	r8		;
    8c88:	12 c3       	clrc			
    8c8a:	08 10       	rrc	r8		;
    8c8c:	12 c3       	clrc			
    8c8e:	08 10       	rrc	r8		;
    8c90:	12 c3       	clrc			
    8c92:	08 10       	rrc	r8		;
    8c94:	12 c3       	clrc			
    8c96:	08 10       	rrc	r8		;
    8c98:	12 c3       	clrc			
    8c9a:	08 10       	rrc	r8		;
    8c9c:	12 c3       	clrc			
    8c9e:	08 10       	rrc	r8		;
    8ca0:	0a 5a       	rla	r10		;
    8ca2:	0a 5a       	rla	r10		;
    8ca4:	0a 5a       	rla	r10		;
    8ca6:	0a 5a       	rla	r10		;
    8ca8:	0a 5a       	rla	r10		;
    8caa:	0a 5a       	rla	r10		;
    8cac:	0a 5a       	rla	r10		;
    8cae:	0a 5a       	rla	r10		;
    8cb0:	08 da       	bis	r10,	r8	;
    8cb2:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    8cb6:	0e 58       	add	r8,	r14	;
    8cb8:	05 66       	addc	r6,	r5	;
    8cba:	0d ee       	xor	r14,	r13	;
    8cbc:	0c e5       	xor	r5,	r12	;
    8cbe:	08 4d       	mov	r13,	r8	;
    8cc0:	12 c3       	clrc			
    8cc2:	08 10       	rrc	r8		;
    8cc4:	12 c3       	clrc			
    8cc6:	08 10       	rrc	r8		;
    8cc8:	12 c3       	clrc			
    8cca:	08 10       	rrc	r8		;
    8ccc:	12 c3       	clrc			
    8cce:	08 10       	rrc	r8		;
    8cd0:	12 c3       	clrc			
    8cd2:	08 10       	rrc	r8		;
    8cd4:	12 c3       	clrc			
    8cd6:	08 10       	rrc	r8		;
    8cd8:	12 c3       	clrc			
    8cda:	08 10       	rrc	r8		;
    8cdc:	12 c3       	clrc			
    8cde:	08 10       	rrc	r8		;
    8ce0:	12 c3       	clrc			
    8ce2:	08 10       	rrc	r8		;
    8ce4:	0a 4c       	mov	r12,	r10	;
    8ce6:	0a 5a       	rla	r10		;
    8ce8:	0a 5a       	rla	r10		;
    8cea:	0a 5a       	rla	r10		;
    8cec:	0a 5a       	rla	r10		;
    8cee:	0a 5a       	rla	r10		;
    8cf0:	0a 5a       	rla	r10		;
    8cf2:	0a 5a       	rla	r10		;
    8cf4:	0a d8       	bis	r8,	r10	;
    8cf6:	12 c3       	clrc			
    8cf8:	0c 10       	rrc	r12		;
    8cfa:	12 c3       	clrc			
    8cfc:	0c 10       	rrc	r12		;
    8cfe:	12 c3       	clrc			
    8d00:	0c 10       	rrc	r12		;
    8d02:	12 c3       	clrc			
    8d04:	0c 10       	rrc	r12		;
    8d06:	12 c3       	clrc			
    8d08:	0c 10       	rrc	r12		;
    8d0a:	12 c3       	clrc			
    8d0c:	0c 10       	rrc	r12		;
    8d0e:	12 c3       	clrc			
    8d10:	0c 10       	rrc	r12		;
    8d12:	12 c3       	clrc			
    8d14:	0c 10       	rrc	r12		;
    8d16:	12 c3       	clrc			
    8d18:	0c 10       	rrc	r12		;
    8d1a:	0d 5d       	rla	r13		;
    8d1c:	0d 5d       	rla	r13		;
    8d1e:	0d 5d       	rla	r13		;
    8d20:	0d 5d       	rla	r13		;
    8d22:	0d 5d       	rla	r13		;
    8d24:	0d 5d       	rla	r13		;
    8d26:	0d 5d       	rla	r13		;
    8d28:	0c dd       	bis	r13,	r12	;
    8d2a:	16 41 08 00 	mov	8(r1),	r6	;
    8d2e:	06 5c       	add	r12,	r6	;
    8d30:	28 41       	mov	@r1,	r8	;
    8d32:	08 6a       	addc	r10,	r8	;
    8d34:	81 48 00 00 	mov	r8,	0(r1)	;
    8d38:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    8d3c:	28 e1       	xor	@r1,	r8	;
    8d3e:	07 4b       	mov	r11,	r7	;
    8d40:	07 e6       	xor	r6,	r7	;
    8d42:	0f 58       	add	r8,	r15	;
    8d44:	04 67       	addc	r7,	r4	;
    8d46:	0c ef       	xor	r15,	r12	;
    8d48:	0d 4a       	mov	r10,	r13	;
    8d4a:	0d e4       	xor	r4,	r13	;
    8d4c:	0b 4c       	mov	r12,	r11	;
    8d4e:	12 c3       	clrc			
    8d50:	0b 10       	rrc	r11		;
    8d52:	12 c3       	clrc			
    8d54:	0b 10       	rrc	r11		;
    8d56:	12 c3       	clrc			
    8d58:	0b 10       	rrc	r11		;
    8d5a:	12 c3       	clrc			
    8d5c:	0b 10       	rrc	r11		;
    8d5e:	0a 4d       	mov	r13,	r10	;
    8d60:	0a 5a       	rla	r10		;
    8d62:	0a 5a       	rla	r10		;
    8d64:	0a 5a       	rla	r10		;
    8d66:	0a 5a       	rla	r10		;
    8d68:	0a 5a       	rla	r10		;
    8d6a:	0a 5a       	rla	r10		;
    8d6c:	0a 5a       	rla	r10		;
    8d6e:	0a 5a       	rla	r10		;
    8d70:	0a 5a       	rla	r10		;
    8d72:	0a 5a       	rla	r10		;
    8d74:	0a 5a       	rla	r10		;
    8d76:	0a 5a       	rla	r10		;
    8d78:	0b da       	bis	r10,	r11	;
    8d7a:	0a 4d       	mov	r13,	r10	;
    8d7c:	12 c3       	clrc			
    8d7e:	0a 10       	rrc	r10		;
    8d80:	12 c3       	clrc			
    8d82:	0a 10       	rrc	r10		;
    8d84:	12 c3       	clrc			
    8d86:	0a 10       	rrc	r10		;
    8d88:	12 c3       	clrc			
    8d8a:	0a 10       	rrc	r10		;
    8d8c:	0c 5c       	rla	r12		;
    8d8e:	0c 5c       	rla	r12		;
    8d90:	0c 5c       	rla	r12		;
    8d92:	0c 5c       	rla	r12		;
    8d94:	0c 5c       	rla	r12		;
    8d96:	0c 5c       	rla	r12		;
    8d98:	0c 5c       	rla	r12		;
    8d9a:	0c 5c       	rla	r12		;
    8d9c:	0c 5c       	rla	r12		;
    8d9e:	0c 5c       	rla	r12		;
    8da0:	0c 5c       	rla	r12		;
    8da2:	0c 5c       	rla	r12		;
    8da4:	0c da       	bis	r10,	r12	;
    8da6:	06 5c       	add	r12,	r6	;
    8da8:	81 46 08 00 	mov	r6,	8(r1)	;
    8dac:	2a 41       	mov	@r1,	r10	;
    8dae:	0a 6b       	addc	r11,	r10	;
    8db0:	81 4a 00 00 	mov	r10,	0(r1)	;
    8db4:	08 e6       	xor	r6,	r8	;
    8db6:	07 ea       	xor	r10,	r7	;
    8db8:	0a 48       	mov	r8,	r10	;
    8dba:	12 c3       	clrc			
    8dbc:	0a 10       	rrc	r10		;
    8dbe:	12 c3       	clrc			
    8dc0:	0a 10       	rrc	r10		;
    8dc2:	12 c3       	clrc			
    8dc4:	0a 10       	rrc	r10		;
    8dc6:	12 c3       	clrc			
    8dc8:	0a 10       	rrc	r10		;
    8dca:	12 c3       	clrc			
    8dcc:	0a 10       	rrc	r10		;
    8dce:	12 c3       	clrc			
    8dd0:	0a 10       	rrc	r10		;
    8dd2:	12 c3       	clrc			
    8dd4:	0a 10       	rrc	r10		;
    8dd6:	12 c3       	clrc			
    8dd8:	0a 10       	rrc	r10		;
    8dda:	0d 47       	mov	r7,	r13	;
    8ddc:	0d 5d       	rla	r13		;
    8dde:	0d 5d       	rla	r13		;
    8de0:	0d 5d       	rla	r13		;
    8de2:	0d 5d       	rla	r13		;
    8de4:	0d 5d       	rla	r13		;
    8de6:	0d 5d       	rla	r13		;
    8de8:	0d 5d       	rla	r13		;
    8dea:	0d 5d       	rla	r13		;
    8dec:	0a dd       	bis	r13,	r10	;
    8dee:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    8df2:	12 c3       	clrc			
    8df4:	07 10       	rrc	r7		;
    8df6:	12 c3       	clrc			
    8df8:	07 10       	rrc	r7		;
    8dfa:	12 c3       	clrc			
    8dfc:	07 10       	rrc	r7		;
    8dfe:	12 c3       	clrc			
    8e00:	07 10       	rrc	r7		;
    8e02:	12 c3       	clrc			
    8e04:	07 10       	rrc	r7		;
    8e06:	12 c3       	clrc			
    8e08:	07 10       	rrc	r7		;
    8e0a:	12 c3       	clrc			
    8e0c:	07 10       	rrc	r7		;
    8e0e:	12 c3       	clrc			
    8e10:	07 10       	rrc	r7		;
    8e12:	08 58       	rla	r8		;
    8e14:	08 58       	rla	r8		;
    8e16:	08 58       	rla	r8		;
    8e18:	08 58       	rla	r8		;
    8e1a:	08 58       	rla	r8		;
    8e1c:	08 58       	rla	r8		;
    8e1e:	08 58       	rla	r8		;
    8e20:	08 58       	rla	r8		;
    8e22:	07 d8       	bis	r8,	r7	;
    8e24:	81 47 14 00 	mov	r7,	20(r1)	; 0x0014
    8e28:	0f 57       	add	r7,	r15	;
    8e2a:	81 4f 2c 00 	mov	r15,	44(r1)	; 0x002c
    8e2e:	0a 64       	addc	r4,	r10	;
    8e30:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    8e34:	0c ef       	xor	r15,	r12	;
    8e36:	0b ea       	xor	r10,	r11	;
    8e38:	0f 4c       	mov	r12,	r15	;
    8e3a:	12 c3       	clrc			
    8e3c:	0f 10       	rrc	r15		;
    8e3e:	12 c3       	clrc			
    8e40:	0f 10       	rrc	r15		;
    8e42:	12 c3       	clrc			
    8e44:	0f 10       	rrc	r15		;
    8e46:	12 c3       	clrc			
    8e48:	0f 10       	rrc	r15		;
    8e4a:	12 c3       	clrc			
    8e4c:	0f 10       	rrc	r15		;
    8e4e:	12 c3       	clrc			
    8e50:	0f 10       	rrc	r15		;
    8e52:	12 c3       	clrc			
    8e54:	0f 10       	rrc	r15		;
    8e56:	12 c3       	clrc			
    8e58:	0f 10       	rrc	r15		;
    8e5a:	12 c3       	clrc			
    8e5c:	0f 10       	rrc	r15		;
    8e5e:	0d 4b       	mov	r11,	r13	;
    8e60:	0d 5d       	rla	r13		;
    8e62:	0d 5d       	rla	r13		;
    8e64:	0d 5d       	rla	r13		;
    8e66:	0d 5d       	rla	r13		;
    8e68:	0d 5d       	rla	r13		;
    8e6a:	0d 5d       	rla	r13		;
    8e6c:	0d 5d       	rla	r13		;
    8e6e:	0f dd       	bis	r13,	r15	;
    8e70:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    8e74:	12 c3       	clrc			
    8e76:	0b 10       	rrc	r11		;
    8e78:	12 c3       	clrc			
    8e7a:	0b 10       	rrc	r11		;
    8e7c:	12 c3       	clrc			
    8e7e:	0b 10       	rrc	r11		;
    8e80:	12 c3       	clrc			
    8e82:	0b 10       	rrc	r11		;
    8e84:	12 c3       	clrc			
    8e86:	0b 10       	rrc	r11		;
    8e88:	12 c3       	clrc			
    8e8a:	0b 10       	rrc	r11		;
    8e8c:	12 c3       	clrc			
    8e8e:	0b 10       	rrc	r11		;
    8e90:	12 c3       	clrc			
    8e92:	0b 10       	rrc	r11		;
    8e94:	12 c3       	clrc			
    8e96:	0b 10       	rrc	r11		;
    8e98:	0c 5c       	rla	r12		;
    8e9a:	0c 5c       	rla	r12		;
    8e9c:	0c 5c       	rla	r12		;
    8e9e:	0c 5c       	rla	r12		;
    8ea0:	0c 5c       	rla	r12		;
    8ea2:	0c 5c       	rla	r12		;
    8ea4:	0c 5c       	rla	r12		;
    8ea6:	0b dc       	bis	r12,	r11	;
    8ea8:	81 4b 2a 00 	mov	r11,	42(r1)	; 0x002a
    8eac:	1f 41 20 00 	mov	32(r1),	r15	;0x00020
    8eb0:	1f 51 0a 00 	add	10(r1),	r15	;0x0000a
    8eb4:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    8eb8:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    8ebc:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    8ec0:	0c e7       	xor	r7,	r12	;
    8ec2:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e
    8ec6:	0a ef       	xor	r15,	r10	;
    8ec8:	0e 5c       	add	r12,	r14	;
    8eca:	05 6a       	addc	r10,	r5	;
    8ecc:	18 41 20 00 	mov	32(r1),	r8	;0x00020
    8ed0:	08 ee       	xor	r14,	r8	;
    8ed2:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    8ed6:	06 e5       	xor	r5,	r6	;
    8ed8:	04 48       	mov	r8,	r4	;
    8eda:	12 c3       	clrc			
    8edc:	04 10       	rrc	r4		;
    8ede:	12 c3       	clrc			
    8ee0:	04 10       	rrc	r4		;
    8ee2:	12 c3       	clrc			
    8ee4:	04 10       	rrc	r4		;
    8ee6:	12 c3       	clrc			
    8ee8:	04 10       	rrc	r4		;
    8eea:	0d 46       	mov	r6,	r13	;
    8eec:	0d 5d       	rla	r13		;
    8eee:	0d 5d       	rla	r13		;
    8ef0:	0d 5d       	rla	r13		;
    8ef2:	0d 5d       	rla	r13		;
    8ef4:	0d 5d       	rla	r13		;
    8ef6:	0d 5d       	rla	r13		;
    8ef8:	0d 5d       	rla	r13		;
    8efa:	0d 5d       	rla	r13		;
    8efc:	0d 5d       	rla	r13		;
    8efe:	0d 5d       	rla	r13		;
    8f00:	0d 5d       	rla	r13		;
    8f02:	0d 5d       	rla	r13		;
    8f04:	04 dd       	bis	r13,	r4	;
    8f06:	12 c3       	clrc			
    8f08:	06 10       	rrc	r6		;
    8f0a:	12 c3       	clrc			
    8f0c:	06 10       	rrc	r6		;
    8f0e:	12 c3       	clrc			
    8f10:	06 10       	rrc	r6		;
    8f12:	12 c3       	clrc			
    8f14:	06 10       	rrc	r6		;
    8f16:	08 58       	rla	r8		;
    8f18:	08 58       	rla	r8		;
    8f1a:	08 58       	rla	r8		;
    8f1c:	08 58       	rla	r8		;
    8f1e:	08 58       	rla	r8		;
    8f20:	08 58       	rla	r8		;
    8f22:	08 58       	rla	r8		;
    8f24:	08 58       	rla	r8		;
    8f26:	08 58       	rla	r8		;
    8f28:	08 58       	rla	r8		;
    8f2a:	08 58       	rla	r8		;
    8f2c:	08 58       	rla	r8		;
    8f2e:	06 d8       	bis	r8,	r6	;
    8f30:	0f 56       	add	r6,	r15	;
    8f32:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    8f36:	07 64       	addc	r4,	r7	;
    8f38:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    8f3c:	0c ef       	xor	r15,	r12	;
    8f3e:	0a e7       	xor	r7,	r10	;
    8f40:	0f 4c       	mov	r12,	r15	;
    8f42:	12 c3       	clrc			
    8f44:	0f 10       	rrc	r15		;
    8f46:	12 c3       	clrc			
    8f48:	0f 10       	rrc	r15		;
    8f4a:	12 c3       	clrc			
    8f4c:	0f 10       	rrc	r15		;
    8f4e:	12 c3       	clrc			
    8f50:	0f 10       	rrc	r15		;
    8f52:	12 c3       	clrc			
    8f54:	0f 10       	rrc	r15		;
    8f56:	12 c3       	clrc			
    8f58:	0f 10       	rrc	r15		;
    8f5a:	12 c3       	clrc			
    8f5c:	0f 10       	rrc	r15		;
    8f5e:	12 c3       	clrc			
    8f60:	0f 10       	rrc	r15		;
    8f62:	0d 4a       	mov	r10,	r13	;
    8f64:	0d 5d       	rla	r13		;
    8f66:	0d 5d       	rla	r13		;
    8f68:	0d 5d       	rla	r13		;
    8f6a:	0d 5d       	rla	r13		;
    8f6c:	0d 5d       	rla	r13		;
    8f6e:	0d 5d       	rla	r13		;
    8f70:	0d 5d       	rla	r13		;
    8f72:	0d 5d       	rla	r13		;
    8f74:	0f dd       	bis	r13,	r15	;
    8f76:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    8f7a:	12 c3       	clrc			
    8f7c:	0a 10       	rrc	r10		;
    8f7e:	12 c3       	clrc			
    8f80:	0a 10       	rrc	r10		;
    8f82:	12 c3       	clrc			
    8f84:	0a 10       	rrc	r10		;
    8f86:	12 c3       	clrc			
    8f88:	0a 10       	rrc	r10		;
    8f8a:	12 c3       	clrc			
    8f8c:	0a 10       	rrc	r10		;
    8f8e:	12 c3       	clrc			
    8f90:	0a 10       	rrc	r10		;
    8f92:	12 c3       	clrc			
    8f94:	0a 10       	rrc	r10		;
    8f96:	12 c3       	clrc			
    8f98:	0a 10       	rrc	r10		;
    8f9a:	0c 5c       	rla	r12		;
    8f9c:	0c 5c       	rla	r12		;
    8f9e:	0c 5c       	rla	r12		;
    8fa0:	0c 5c       	rla	r12		;
    8fa2:	0c 5c       	rla	r12		;
    8fa4:	0c 5c       	rla	r12		;
    8fa6:	0c 5c       	rla	r12		;
    8fa8:	0c 5c       	rla	r12		;
    8faa:	0a dc       	bis	r12,	r10	;
    8fac:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    8fb0:	0e 5a       	add	r10,	r14	;
    8fb2:	81 4e 20 00 	mov	r14,	32(r1)	; 0x0020
    8fb6:	05 6f       	addc	r15,	r5	;
    8fb8:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    8fbc:	06 ee       	xor	r14,	r6	;
    8fbe:	04 e5       	xor	r5,	r4	;
    8fc0:	0c 46       	mov	r6,	r12	;
    8fc2:	12 c3       	clrc			
    8fc4:	0c 10       	rrc	r12		;
    8fc6:	12 c3       	clrc			
    8fc8:	0c 10       	rrc	r12		;
    8fca:	12 c3       	clrc			
    8fcc:	0c 10       	rrc	r12		;
    8fce:	12 c3       	clrc			
    8fd0:	0c 10       	rrc	r12		;
    8fd2:	12 c3       	clrc			
    8fd4:	0c 10       	rrc	r12		;
    8fd6:	12 c3       	clrc			
    8fd8:	0c 10       	rrc	r12		;
    8fda:	12 c3       	clrc			
    8fdc:	0c 10       	rrc	r12		;
    8fde:	12 c3       	clrc			
    8fe0:	0c 10       	rrc	r12		;
    8fe2:	12 c3       	clrc			
    8fe4:	0c 10       	rrc	r12		;
    8fe6:	07 44       	mov	r4,	r7	;
    8fe8:	07 57       	rla	r7		;
    8fea:	07 57       	rla	r7		;
    8fec:	07 57       	rla	r7		;
    8fee:	07 57       	rla	r7		;
    8ff0:	07 57       	rla	r7		;
    8ff2:	07 57       	rla	r7		;
    8ff4:	07 57       	rla	r7		;
    8ff6:	0c d7       	bis	r7,	r12	;
    8ff8:	81 4c 3e 00 	mov	r12,	62(r1)	; 0x003e
    8ffc:	12 c3       	clrc			
    8ffe:	04 10       	rrc	r4		;
    9000:	12 c3       	clrc			
    9002:	04 10       	rrc	r4		;
    9004:	12 c3       	clrc			
    9006:	04 10       	rrc	r4		;
    9008:	12 c3       	clrc			
    900a:	04 10       	rrc	r4		;
    900c:	12 c3       	clrc			
    900e:	04 10       	rrc	r4		;
    9010:	12 c3       	clrc			
    9012:	04 10       	rrc	r4		;
    9014:	12 c3       	clrc			
    9016:	04 10       	rrc	r4		;
    9018:	12 c3       	clrc			
    901a:	04 10       	rrc	r4		;
    901c:	12 c3       	clrc			
    901e:	04 10       	rrc	r4		;
    9020:	06 56       	rla	r6		;
    9022:	06 56       	rla	r6		;
    9024:	06 56       	rla	r6		;
    9026:	06 56       	rla	r6		;
    9028:	06 56       	rla	r6		;
    902a:	06 56       	rla	r6		;
    902c:	06 56       	rla	r6		;
    902e:	06 d4       	bis	r4,	r6	;
    9030:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    9034:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    9038:	18 51 06 00 	add	6(r1),	r8	;
    903c:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    9040:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    9044:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    9048:	07 ee       	xor	r14,	r7	;
    904a:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    904e:	0a e8       	xor	r8,	r10	;
    9050:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    9054:	0f 57       	add	r7,	r15	;
    9056:	14 41 30 00 	mov	48(r1),	r4	;0x00030
    905a:	04 6a       	addc	r10,	r4	;
    905c:	16 41 16 00 	mov	22(r1),	r6	;0x00016
    9060:	06 ef       	xor	r15,	r6	;
    9062:	1c 41 36 00 	mov	54(r1),	r12	;0x00036
    9066:	0c e4       	xor	r4,	r12	;
    9068:	05 46       	mov	r6,	r5	;
    906a:	12 c3       	clrc			
    906c:	05 10       	rrc	r5		;
    906e:	12 c3       	clrc			
    9070:	05 10       	rrc	r5		;
    9072:	12 c3       	clrc			
    9074:	05 10       	rrc	r5		;
    9076:	12 c3       	clrc			
    9078:	05 10       	rrc	r5		;
    907a:	0d 4c       	mov	r12,	r13	;
    907c:	0d 5d       	rla	r13		;
    907e:	0d 5d       	rla	r13		;
    9080:	0d 5d       	rla	r13		;
    9082:	0d 5d       	rla	r13		;
    9084:	0d 5d       	rla	r13		;
    9086:	0d 5d       	rla	r13		;
    9088:	0d 5d       	rla	r13		;
    908a:	0d 5d       	rla	r13		;
    908c:	0d 5d       	rla	r13		;
    908e:	0d 5d       	rla	r13		;
    9090:	0d 5d       	rla	r13		;
    9092:	0d 5d       	rla	r13		;
    9094:	0d d5       	bis	r5,	r13	;
    9096:	12 c3       	clrc			
    9098:	0c 10       	rrc	r12		;
    909a:	12 c3       	clrc			
    909c:	0c 10       	rrc	r12		;
    909e:	12 c3       	clrc			
    90a0:	0c 10       	rrc	r12		;
    90a2:	12 c3       	clrc			
    90a4:	0c 10       	rrc	r12		;
    90a6:	06 56       	rla	r6		;
    90a8:	06 56       	rla	r6		;
    90aa:	06 56       	rla	r6		;
    90ac:	06 56       	rla	r6		;
    90ae:	06 56       	rla	r6		;
    90b0:	06 56       	rla	r6		;
    90b2:	06 56       	rla	r6		;
    90b4:	06 56       	rla	r6		;
    90b6:	06 56       	rla	r6		;
    90b8:	06 56       	rla	r6		;
    90ba:	06 56       	rla	r6		;
    90bc:	06 56       	rla	r6		;
    90be:	0c d6       	bis	r6,	r12	;
    90c0:	08 5c       	add	r12,	r8	;
    90c2:	81 48 06 00 	mov	r8,	6(r1)	;
    90c6:	0e 6d       	addc	r13,	r14	;
    90c8:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    90cc:	07 e8       	xor	r8,	r7	;
    90ce:	0a ee       	xor	r14,	r10	;
    90d0:	08 47       	mov	r7,	r8	;
    90d2:	12 c3       	clrc			
    90d4:	08 10       	rrc	r8		;
    90d6:	12 c3       	clrc			
    90d8:	08 10       	rrc	r8		;
    90da:	12 c3       	clrc			
    90dc:	08 10       	rrc	r8		;
    90de:	12 c3       	clrc			
    90e0:	08 10       	rrc	r8		;
    90e2:	12 c3       	clrc			
    90e4:	08 10       	rrc	r8		;
    90e6:	12 c3       	clrc			
    90e8:	08 10       	rrc	r8		;
    90ea:	12 c3       	clrc			
    90ec:	08 10       	rrc	r8		;
    90ee:	12 c3       	clrc			
    90f0:	08 10       	rrc	r8		;
    90f2:	0e 4a       	mov	r10,	r14	;
    90f4:	0e 5e       	rla	r14		;
    90f6:	0e 5e       	rla	r14		;
    90f8:	0e 5e       	rla	r14		;
    90fa:	0e 5e       	rla	r14		;
    90fc:	0e 5e       	rla	r14		;
    90fe:	0e 5e       	rla	r14		;
    9100:	0e 5e       	rla	r14		;
    9102:	0e 5e       	rla	r14		;
    9104:	08 de       	bis	r14,	r8	;
    9106:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    910a:	12 c3       	clrc			
    910c:	0a 10       	rrc	r10		;
    910e:	12 c3       	clrc			
    9110:	0a 10       	rrc	r10		;
    9112:	12 c3       	clrc			
    9114:	0a 10       	rrc	r10		;
    9116:	12 c3       	clrc			
    9118:	0a 10       	rrc	r10		;
    911a:	12 c3       	clrc			
    911c:	0a 10       	rrc	r10		;
    911e:	12 c3       	clrc			
    9120:	0a 10       	rrc	r10		;
    9122:	12 c3       	clrc			
    9124:	0a 10       	rrc	r10		;
    9126:	12 c3       	clrc			
    9128:	0a 10       	rrc	r10		;
    912a:	07 57       	rla	r7		;
    912c:	07 57       	rla	r7		;
    912e:	07 57       	rla	r7		;
    9130:	07 57       	rla	r7		;
    9132:	07 57       	rla	r7		;
    9134:	07 57       	rla	r7		;
    9136:	07 57       	rla	r7		;
    9138:	07 57       	rla	r7		;
    913a:	0a d7       	bis	r7,	r10	;
    913c:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    9140:	0f 5a       	add	r10,	r15	;
    9142:	08 64       	addc	r4,	r8	;
    9144:	81 48 16 00 	mov	r8,	22(r1)	; 0x0016
    9148:	0c ef       	xor	r15,	r12	;
    914a:	0d e8       	xor	r8,	r13	;
    914c:	0a 4c       	mov	r12,	r10	;
    914e:	12 c3       	clrc			
    9150:	0a 10       	rrc	r10		;
    9152:	12 c3       	clrc			
    9154:	0a 10       	rrc	r10		;
    9156:	12 c3       	clrc			
    9158:	0a 10       	rrc	r10		;
    915a:	12 c3       	clrc			
    915c:	0a 10       	rrc	r10		;
    915e:	12 c3       	clrc			
    9160:	0a 10       	rrc	r10		;
    9162:	12 c3       	clrc			
    9164:	0a 10       	rrc	r10		;
    9166:	12 c3       	clrc			
    9168:	0a 10       	rrc	r10		;
    916a:	12 c3       	clrc			
    916c:	0a 10       	rrc	r10		;
    916e:	12 c3       	clrc			
    9170:	0a 10       	rrc	r10		;
    9172:	0e 4d       	mov	r13,	r14	;
    9174:	0e 5e       	rla	r14		;
    9176:	0e 5e       	rla	r14		;
    9178:	0e 5e       	rla	r14		;
    917a:	0e 5e       	rla	r14		;
    917c:	0e 5e       	rla	r14		;
    917e:	0e 5e       	rla	r14		;
    9180:	0e 5e       	rla	r14		;
    9182:	0a de       	bis	r14,	r10	;
    9184:	81 4a 30 00 	mov	r10,	48(r1)	; 0x0030
    9188:	12 c3       	clrc			
    918a:	0d 10       	rrc	r13		;
    918c:	12 c3       	clrc			
    918e:	0d 10       	rrc	r13		;
    9190:	12 c3       	clrc			
    9192:	0d 10       	rrc	r13		;
    9194:	12 c3       	clrc			
    9196:	0d 10       	rrc	r13		;
    9198:	12 c3       	clrc			
    919a:	0d 10       	rrc	r13		;
    919c:	12 c3       	clrc			
    919e:	0d 10       	rrc	r13		;
    91a0:	12 c3       	clrc			
    91a2:	0d 10       	rrc	r13		;
    91a4:	12 c3       	clrc			
    91a6:	0d 10       	rrc	r13		;
    91a8:	12 c3       	clrc			
    91aa:	0d 10       	rrc	r13		;
    91ac:	0c 5c       	rla	r12		;
    91ae:	0c 5c       	rla	r12		;
    91b0:	0c 5c       	rla	r12		;
    91b2:	0c 5c       	rla	r12		;
    91b4:	0c 5c       	rla	r12		;
    91b6:	0c 5c       	rla	r12		;
    91b8:	0c 5c       	rla	r12		;
    91ba:	0d dc       	bis	r12,	r13	;
    91bc:	81 4d 1e 00 	mov	r13,	30(r1)	; 0x001e
    91c0:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    91c4:	16 51 02 00 	add	2(r1),	r6	;
    91c8:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    91cc:	1c 61 04 00 	addc	4(r1),	r12	;
    91d0:	04 4c       	mov	r12,	r4	;
    91d2:	1a 41 32 00 	mov	50(r1),	r10	;0x00032
    91d6:	0a ec       	xor	r12,	r10	;
    91d8:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    91dc:	0c e6       	xor	r6,	r12	;
    91de:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    91e2:	0e 5a       	add	r10,	r14	;
    91e4:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    91e8:	05 6c       	addc	r12,	r5	;
    91ea:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    91ee:	07 ee       	xor	r14,	r7	;
    91f0:	1d 41 28 00 	mov	40(r1),	r13	;0x00028
    91f4:	0d e5       	xor	r5,	r13	;
    91f6:	0b 47       	mov	r7,	r11	;
    91f8:	12 c3       	clrc			
    91fa:	0b 10       	rrc	r11		;
    91fc:	12 c3       	clrc			
    91fe:	0b 10       	rrc	r11		;
    9200:	12 c3       	clrc			
    9202:	0b 10       	rrc	r11		;
    9204:	12 c3       	clrc			
    9206:	0b 10       	rrc	r11		;
    9208:	08 4d       	mov	r13,	r8	;
    920a:	08 58       	rla	r8		;
    920c:	08 58       	rla	r8		;
    920e:	08 58       	rla	r8		;
    9210:	08 58       	rla	r8		;
    9212:	08 58       	rla	r8		;
    9214:	08 58       	rla	r8		;
    9216:	08 58       	rla	r8		;
    9218:	08 58       	rla	r8		;
    921a:	08 58       	rla	r8		;
    921c:	08 58       	rla	r8		;
    921e:	08 58       	rla	r8		;
    9220:	08 58       	rla	r8		;
    9222:	08 db       	bis	r11,	r8	;
    9224:	12 c3       	clrc			
    9226:	0d 10       	rrc	r13		;
    9228:	12 c3       	clrc			
    922a:	0d 10       	rrc	r13		;
    922c:	12 c3       	clrc			
    922e:	0d 10       	rrc	r13		;
    9230:	12 c3       	clrc			
    9232:	0d 10       	rrc	r13		;
    9234:	07 57       	rla	r7		;
    9236:	07 57       	rla	r7		;
    9238:	07 57       	rla	r7		;
    923a:	07 57       	rla	r7		;
    923c:	07 57       	rla	r7		;
    923e:	07 57       	rla	r7		;
    9240:	07 57       	rla	r7		;
    9242:	07 57       	rla	r7		;
    9244:	07 57       	rla	r7		;
    9246:	07 57       	rla	r7		;
    9248:	07 57       	rla	r7		;
    924a:	07 57       	rla	r7		;
    924c:	0d d7       	bis	r7,	r13	;
    924e:	06 5d       	add	r13,	r6	;
    9250:	81 46 02 00 	mov	r6,	2(r1)	;
    9254:	04 68       	addc	r8,	r4	;
    9256:	81 44 04 00 	mov	r4,	4(r1)	;
    925a:	07 46       	mov	r6,	r7	;
    925c:	07 ea       	xor	r10,	r7	;
    925e:	0c e4       	xor	r4,	r12	;
    9260:	04 47       	mov	r7,	r4	;
    9262:	12 c3       	clrc			
    9264:	04 10       	rrc	r4		;
    9266:	12 c3       	clrc			
    9268:	04 10       	rrc	r4		;
    926a:	12 c3       	clrc			
    926c:	04 10       	rrc	r4		;
    926e:	12 c3       	clrc			
    9270:	04 10       	rrc	r4		;
    9272:	12 c3       	clrc			
    9274:	04 10       	rrc	r4		;
    9276:	12 c3       	clrc			
    9278:	04 10       	rrc	r4		;
    927a:	12 c3       	clrc			
    927c:	04 10       	rrc	r4		;
    927e:	12 c3       	clrc			
    9280:	04 10       	rrc	r4		;
    9282:	0a 4c       	mov	r12,	r10	;
    9284:	0a 5a       	rla	r10		;
    9286:	0a 5a       	rla	r10		;
    9288:	0a 5a       	rla	r10		;
    928a:	0a 5a       	rla	r10		;
    928c:	0a 5a       	rla	r10		;
    928e:	0a 5a       	rla	r10		;
    9290:	0a 5a       	rla	r10		;
    9292:	0a 5a       	rla	r10		;
    9294:	04 da       	bis	r10,	r4	;
    9296:	12 c3       	clrc			
    9298:	0c 10       	rrc	r12		;
    929a:	12 c3       	clrc			
    929c:	0c 10       	rrc	r12		;
    929e:	12 c3       	clrc			
    92a0:	0c 10       	rrc	r12		;
    92a2:	12 c3       	clrc			
    92a4:	0c 10       	rrc	r12		;
    92a6:	12 c3       	clrc			
    92a8:	0c 10       	rrc	r12		;
    92aa:	12 c3       	clrc			
    92ac:	0c 10       	rrc	r12		;
    92ae:	12 c3       	clrc			
    92b0:	0c 10       	rrc	r12		;
    92b2:	12 c3       	clrc			
    92b4:	0c 10       	rrc	r12		;
    92b6:	0a 47       	mov	r7,	r10	;
    92b8:	0a 5a       	rla	r10		;
    92ba:	0a 5a       	rla	r10		;
    92bc:	0a 5a       	rla	r10		;
    92be:	0a 5a       	rla	r10		;
    92c0:	0a 5a       	rla	r10		;
    92c2:	0a 5a       	rla	r10		;
    92c4:	0a 5a       	rla	r10		;
    92c6:	0a 5a       	rla	r10		;
    92c8:	0c da       	bis	r10,	r12	;
    92ca:	0e 5c       	add	r12,	r14	;
    92cc:	05 64       	addc	r4,	r5	;
    92ce:	0d ee       	xor	r14,	r13	;
    92d0:	08 e5       	xor	r5,	r8	;
    92d2:	07 4d       	mov	r13,	r7	;
    92d4:	12 c3       	clrc			
    92d6:	07 10       	rrc	r7		;
    92d8:	12 c3       	clrc			
    92da:	07 10       	rrc	r7		;
    92dc:	12 c3       	clrc			
    92de:	07 10       	rrc	r7		;
    92e0:	12 c3       	clrc			
    92e2:	07 10       	rrc	r7		;
    92e4:	12 c3       	clrc			
    92e6:	07 10       	rrc	r7		;
    92e8:	12 c3       	clrc			
    92ea:	07 10       	rrc	r7		;
    92ec:	12 c3       	clrc			
    92ee:	07 10       	rrc	r7		;
    92f0:	12 c3       	clrc			
    92f2:	07 10       	rrc	r7		;
    92f4:	12 c3       	clrc			
    92f6:	07 10       	rrc	r7		;
    92f8:	0a 48       	mov	r8,	r10	;
    92fa:	0a 5a       	rla	r10		;
    92fc:	0a 5a       	rla	r10		;
    92fe:	0a 5a       	rla	r10		;
    9300:	0a 5a       	rla	r10		;
    9302:	0a 5a       	rla	r10		;
    9304:	0a 5a       	rla	r10		;
    9306:	0a 5a       	rla	r10		;
    9308:	07 da       	bis	r10,	r7	;
    930a:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    930e:	12 c3       	clrc			
    9310:	08 10       	rrc	r8		;
    9312:	12 c3       	clrc			
    9314:	08 10       	rrc	r8		;
    9316:	12 c3       	clrc			
    9318:	08 10       	rrc	r8		;
    931a:	12 c3       	clrc			
    931c:	08 10       	rrc	r8		;
    931e:	12 c3       	clrc			
    9320:	08 10       	rrc	r8		;
    9322:	12 c3       	clrc			
    9324:	08 10       	rrc	r8		;
    9326:	12 c3       	clrc			
    9328:	08 10       	rrc	r8		;
    932a:	12 c3       	clrc			
    932c:	08 10       	rrc	r8		;
    932e:	12 c3       	clrc			
    9330:	08 10       	rrc	r8		;
    9332:	0d 5d       	rla	r13		;
    9334:	0d 5d       	rla	r13		;
    9336:	0d 5d       	rla	r13		;
    9338:	0d 5d       	rla	r13		;
    933a:	0d 5d       	rla	r13		;
    933c:	0d 5d       	rla	r13		;
    933e:	0d 5d       	rla	r13		;
    9340:	08 dd       	bis	r13,	r8	;
    9342:	81 48 10 00 	mov	r8,	16(r1)	; 0x0010
    9346:	16 41 08 00 	mov	8(r1),	r6	;
    934a:	16 51 12 00 	add	18(r1),	r6	;0x00012
    934e:	2b 41       	mov	@r1,	r11	;
    9350:	1b 61 3e 00 	addc	62(r1),	r11	;0x0003e
    9354:	0a 44       	mov	r4,	r10	;
    9356:	0a eb       	xor	r11,	r10	;
    9358:	0c e6       	xor	r6,	r12	;
    935a:	0f 5a       	add	r10,	r15	;
    935c:	14 41 16 00 	mov	22(r1),	r4	;0x00016
    9360:	04 6c       	addc	r12,	r4	;
    9362:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    9366:	0d ef       	xor	r15,	r13	;
    9368:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    936c:	07 e4       	xor	r4,	r7	;
    936e:	08 4d       	mov	r13,	r8	;
    9370:	12 c3       	clrc			
    9372:	08 10       	rrc	r8		;
    9374:	12 c3       	clrc			
    9376:	08 10       	rrc	r8		;
    9378:	12 c3       	clrc			
    937a:	08 10       	rrc	r8		;
    937c:	12 c3       	clrc			
    937e:	08 10       	rrc	r8		;
    9380:	81 48 00 00 	mov	r8,	0(r1)	;
    9384:	08 47       	mov	r7,	r8	;
    9386:	08 58       	rla	r8		;
    9388:	08 58       	rla	r8		;
    938a:	08 58       	rla	r8		;
    938c:	08 58       	rla	r8		;
    938e:	08 58       	rla	r8		;
    9390:	08 58       	rla	r8		;
    9392:	08 58       	rla	r8		;
    9394:	08 58       	rla	r8		;
    9396:	08 58       	rla	r8		;
    9398:	08 58       	rla	r8		;
    939a:	08 58       	rla	r8		;
    939c:	08 58       	rla	r8		;
    939e:	28 d1       	bis	@r1,	r8	;
    93a0:	12 c3       	clrc			
    93a2:	07 10       	rrc	r7		;
    93a4:	12 c3       	clrc			
    93a6:	07 10       	rrc	r7		;
    93a8:	12 c3       	clrc			
    93aa:	07 10       	rrc	r7		;
    93ac:	12 c3       	clrc			
    93ae:	07 10       	rrc	r7		;
    93b0:	0d 5d       	rla	r13		;
    93b2:	0d 5d       	rla	r13		;
    93b4:	0d 5d       	rla	r13		;
    93b6:	0d 5d       	rla	r13		;
    93b8:	0d 5d       	rla	r13		;
    93ba:	0d 5d       	rla	r13		;
    93bc:	0d 5d       	rla	r13		;
    93be:	0d 5d       	rla	r13		;
    93c0:	0d 5d       	rla	r13		;
    93c2:	0d 5d       	rla	r13		;
    93c4:	0d 5d       	rla	r13		;
    93c6:	0d 5d       	rla	r13		;
    93c8:	07 dd       	bis	r13,	r7	;
    93ca:	06 57       	add	r7,	r6	;
    93cc:	81 46 08 00 	mov	r6,	8(r1)	;
    93d0:	0b 68       	addc	r8,	r11	;
    93d2:	81 4b 00 00 	mov	r11,	0(r1)	;
    93d6:	0a e6       	xor	r6,	r10	;
    93d8:	0c eb       	xor	r11,	r12	;
    93da:	06 4a       	mov	r10,	r6	;
    93dc:	12 c3       	clrc			
    93de:	06 10       	rrc	r6		;
    93e0:	12 c3       	clrc			
    93e2:	06 10       	rrc	r6		;
    93e4:	12 c3       	clrc			
    93e6:	06 10       	rrc	r6		;
    93e8:	12 c3       	clrc			
    93ea:	06 10       	rrc	r6		;
    93ec:	12 c3       	clrc			
    93ee:	06 10       	rrc	r6		;
    93f0:	12 c3       	clrc			
    93f2:	06 10       	rrc	r6		;
    93f4:	12 c3       	clrc			
    93f6:	06 10       	rrc	r6		;
    93f8:	12 c3       	clrc			
    93fa:	06 10       	rrc	r6		;
    93fc:	0d 4c       	mov	r12,	r13	;
    93fe:	0d 5d       	rla	r13		;
    9400:	0d 5d       	rla	r13		;
    9402:	0d 5d       	rla	r13		;
    9404:	0d 5d       	rla	r13		;
    9406:	0d 5d       	rla	r13		;
    9408:	0d 5d       	rla	r13		;
    940a:	0d 5d       	rla	r13		;
    940c:	0d 5d       	rla	r13		;
    940e:	06 dd       	bis	r13,	r6	;
    9410:	81 46 32 00 	mov	r6,	50(r1)	; 0x0032
    9414:	12 c3       	clrc			
    9416:	0c 10       	rrc	r12		;
    9418:	12 c3       	clrc			
    941a:	0c 10       	rrc	r12		;
    941c:	12 c3       	clrc			
    941e:	0c 10       	rrc	r12		;
    9420:	12 c3       	clrc			
    9422:	0c 10       	rrc	r12		;
    9424:	12 c3       	clrc			
    9426:	0c 10       	rrc	r12		;
    9428:	12 c3       	clrc			
    942a:	0c 10       	rrc	r12		;
    942c:	12 c3       	clrc			
    942e:	0c 10       	rrc	r12		;
    9430:	12 c3       	clrc			
    9432:	0c 10       	rrc	r12		;
    9434:	0a 5a       	rla	r10		;
    9436:	0a 5a       	rla	r10		;
    9438:	0a 5a       	rla	r10		;
    943a:	0a 5a       	rla	r10		;
    943c:	0a 5a       	rla	r10		;
    943e:	0a 5a       	rla	r10		;
    9440:	0a 5a       	rla	r10		;
    9442:	0a 5a       	rla	r10		;
    9444:	0c da       	bis	r10,	r12	;
    9446:	81 4c 2e 00 	mov	r12,	46(r1)	; 0x002e
    944a:	0f 5c       	add	r12,	r15	;
    944c:	81 4f 26 00 	mov	r15,	38(r1)	; 0x0026
    9450:	0a 46       	mov	r6,	r10	;
    9452:	0a 64       	addc	r4,	r10	;
    9454:	81 4a 34 00 	mov	r10,	52(r1)	; 0x0034
    9458:	07 ef       	xor	r15,	r7	;
    945a:	08 ea       	xor	r10,	r8	;
    945c:	0c 47       	mov	r7,	r12	;
    945e:	12 c3       	clrc			
    9460:	0c 10       	rrc	r12		;
    9462:	12 c3       	clrc			
    9464:	0c 10       	rrc	r12		;
    9466:	12 c3       	clrc			
    9468:	0c 10       	rrc	r12		;
    946a:	12 c3       	clrc			
    946c:	0c 10       	rrc	r12		;
    946e:	12 c3       	clrc			
    9470:	0c 10       	rrc	r12		;
    9472:	12 c3       	clrc			
    9474:	0c 10       	rrc	r12		;
    9476:	12 c3       	clrc			
    9478:	0c 10       	rrc	r12		;
    947a:	12 c3       	clrc			
    947c:	0c 10       	rrc	r12		;
    947e:	12 c3       	clrc			
    9480:	0c 10       	rrc	r12		;
    9482:	06 48       	mov	r8,	r6	;
    9484:	06 56       	rla	r6		;
    9486:	06 56       	rla	r6		;
    9488:	06 56       	rla	r6		;
    948a:	06 56       	rla	r6		;
    948c:	06 56       	rla	r6		;
    948e:	06 56       	rla	r6		;
    9490:	06 56       	rla	r6		;
    9492:	0c d6       	bis	r6,	r12	;
    9494:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012
    9498:	12 c3       	clrc			
    949a:	08 10       	rrc	r8		;
    949c:	12 c3       	clrc			
    949e:	08 10       	rrc	r8		;
    94a0:	12 c3       	clrc			
    94a2:	08 10       	rrc	r8		;
    94a4:	12 c3       	clrc			
    94a6:	08 10       	rrc	r8		;
    94a8:	12 c3       	clrc			
    94aa:	08 10       	rrc	r8		;
    94ac:	12 c3       	clrc			
    94ae:	08 10       	rrc	r8		;
    94b0:	12 c3       	clrc			
    94b2:	08 10       	rrc	r8		;
    94b4:	12 c3       	clrc			
    94b6:	08 10       	rrc	r8		;
    94b8:	12 c3       	clrc			
    94ba:	08 10       	rrc	r8		;
    94bc:	07 57       	rla	r7		;
    94be:	07 57       	rla	r7		;
    94c0:	07 57       	rla	r7		;
    94c2:	07 57       	rla	r7		;
    94c4:	07 57       	rla	r7		;
    94c6:	07 57       	rla	r7		;
    94c8:	07 57       	rla	r7		;
    94ca:	08 d7       	bis	r7,	r8	;
    94cc:	81 48 16 00 	mov	r8,	22(r1)	; 0x0016
    94d0:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    94d4:	1f 51 1e 00 	add	30(r1),	r15	;0x0001e
    94d8:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    94dc:	17 61 30 00 	addc	48(r1),	r7	;0x00030
    94e0:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    94e4:	0d e7       	xor	r7,	r13	;
    94e6:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    94ea:	08 ef       	xor	r15,	r8	;
    94ec:	0e 5d       	add	r13,	r14	;
    94ee:	05 68       	addc	r8,	r5	;
    94f0:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    94f4:	0c ee       	xor	r14,	r12	;
    94f6:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    94fa:	0a e5       	xor	r5,	r10	;
    94fc:	04 4c       	mov	r12,	r4	;
    94fe:	12 c3       	clrc			
    9500:	04 10       	rrc	r4		;
    9502:	12 c3       	clrc			
    9504:	04 10       	rrc	r4		;
    9506:	12 c3       	clrc			
    9508:	04 10       	rrc	r4		;
    950a:	12 c3       	clrc			
    950c:	04 10       	rrc	r4		;
    950e:	06 4a       	mov	r10,	r6	;
    9510:	06 56       	rla	r6		;
    9512:	06 56       	rla	r6		;
    9514:	06 56       	rla	r6		;
    9516:	06 56       	rla	r6		;
    9518:	06 56       	rla	r6		;
    951a:	06 56       	rla	r6		;
    951c:	06 56       	rla	r6		;
    951e:	06 56       	rla	r6		;
    9520:	06 56       	rla	r6		;
    9522:	06 56       	rla	r6		;
    9524:	06 56       	rla	r6		;
    9526:	06 56       	rla	r6		;
    9528:	06 d4       	bis	r4,	r6	;
    952a:	12 c3       	clrc			
    952c:	0a 10       	rrc	r10		;
    952e:	12 c3       	clrc			
    9530:	0a 10       	rrc	r10		;
    9532:	12 c3       	clrc			
    9534:	0a 10       	rrc	r10		;
    9536:	12 c3       	clrc			
    9538:	0a 10       	rrc	r10		;
    953a:	0c 5c       	rla	r12		;
    953c:	0c 5c       	rla	r12		;
    953e:	0c 5c       	rla	r12		;
    9540:	0c 5c       	rla	r12		;
    9542:	0c 5c       	rla	r12		;
    9544:	0c 5c       	rla	r12		;
    9546:	0c 5c       	rla	r12		;
    9548:	0c 5c       	rla	r12		;
    954a:	0c 5c       	rla	r12		;
    954c:	0c 5c       	rla	r12		;
    954e:	0c 5c       	rla	r12		;
    9550:	0c 5c       	rla	r12		;
    9552:	0c da       	bis	r10,	r12	;
    9554:	0f 5c       	add	r12,	r15	;
    9556:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    955a:	07 66       	addc	r6,	r7	;
    955c:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    9560:	0d ef       	xor	r15,	r13	;
    9562:	08 e7       	xor	r7,	r8	;
    9564:	0a 4d       	mov	r13,	r10	;
    9566:	12 c3       	clrc			
    9568:	0a 10       	rrc	r10		;
    956a:	12 c3       	clrc			
    956c:	0a 10       	rrc	r10		;
    956e:	12 c3       	clrc			
    9570:	0a 10       	rrc	r10		;
    9572:	12 c3       	clrc			
    9574:	0a 10       	rrc	r10		;
    9576:	12 c3       	clrc			
    9578:	0a 10       	rrc	r10		;
    957a:	12 c3       	clrc			
    957c:	0a 10       	rrc	r10		;
    957e:	12 c3       	clrc			
    9580:	0a 10       	rrc	r10		;
    9582:	12 c3       	clrc			
    9584:	0a 10       	rrc	r10		;
    9586:	0f 48       	mov	r8,	r15	;
    9588:	0f 5f       	rla	r15		;
    958a:	0f 5f       	rla	r15		;
    958c:	0f 5f       	rla	r15		;
    958e:	0f 5f       	rla	r15		;
    9590:	0f 5f       	rla	r15		;
    9592:	0f 5f       	rla	r15		;
    9594:	0f 5f       	rla	r15		;
    9596:	0f 5f       	rla	r15		;
    9598:	0a df       	bis	r15,	r10	;
    959a:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    959e:	12 c3       	clrc			
    95a0:	08 10       	rrc	r8		;
    95a2:	12 c3       	clrc			
    95a4:	08 10       	rrc	r8		;
    95a6:	12 c3       	clrc			
    95a8:	08 10       	rrc	r8		;
    95aa:	12 c3       	clrc			
    95ac:	08 10       	rrc	r8		;
    95ae:	12 c3       	clrc			
    95b0:	08 10       	rrc	r8		;
    95b2:	12 c3       	clrc			
    95b4:	08 10       	rrc	r8		;
    95b6:	12 c3       	clrc			
    95b8:	08 10       	rrc	r8		;
    95ba:	12 c3       	clrc			
    95bc:	08 10       	rrc	r8		;
    95be:	0d 5d       	rla	r13		;
    95c0:	0d 5d       	rla	r13		;
    95c2:	0d 5d       	rla	r13		;
    95c4:	0d 5d       	rla	r13		;
    95c6:	0d 5d       	rla	r13		;
    95c8:	0d 5d       	rla	r13		;
    95ca:	0d 5d       	rla	r13		;
    95cc:	0d 5d       	rla	r13		;
    95ce:	0b 48       	mov	r8,	r11	;
    95d0:	0b dd       	bis	r13,	r11	;
    95d2:	0e 5b       	add	r11,	r14	;
    95d4:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    95d8:	05 6a       	addc	r10,	r5	;
    95da:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    95de:	0c ee       	xor	r14,	r12	;
    95e0:	06 e5       	xor	r5,	r6	;
    95e2:	0e 4c       	mov	r12,	r14	;
    95e4:	12 c3       	clrc			
    95e6:	0e 10       	rrc	r14		;
    95e8:	12 c3       	clrc			
    95ea:	0e 10       	rrc	r14		;
    95ec:	12 c3       	clrc			
    95ee:	0e 10       	rrc	r14		;
    95f0:	12 c3       	clrc			
    95f2:	0e 10       	rrc	r14		;
    95f4:	12 c3       	clrc			
    95f6:	0e 10       	rrc	r14		;
    95f8:	12 c3       	clrc			
    95fa:	0e 10       	rrc	r14		;
    95fc:	12 c3       	clrc			
    95fe:	0e 10       	rrc	r14		;
    9600:	12 c3       	clrc			
    9602:	0e 10       	rrc	r14		;
    9604:	12 c3       	clrc			
    9606:	0e 10       	rrc	r14		;
    9608:	0d 46       	mov	r6,	r13	;
    960a:	0d 5d       	rla	r13		;
    960c:	0d 5d       	rla	r13		;
    960e:	0d 5d       	rla	r13		;
    9610:	0d 5d       	rla	r13		;
    9612:	0d 5d       	rla	r13		;
    9614:	0d 5d       	rla	r13		;
    9616:	0d 5d       	rla	r13		;
    9618:	0e dd       	bis	r13,	r14	;
    961a:	81 4e 36 00 	mov	r14,	54(r1)	; 0x0036
    961e:	12 c3       	clrc			
    9620:	06 10       	rrc	r6		;
    9622:	12 c3       	clrc			
    9624:	06 10       	rrc	r6		;
    9626:	12 c3       	clrc			
    9628:	06 10       	rrc	r6		;
    962a:	12 c3       	clrc			
    962c:	06 10       	rrc	r6		;
    962e:	12 c3       	clrc			
    9630:	06 10       	rrc	r6		;
    9632:	12 c3       	clrc			
    9634:	06 10       	rrc	r6		;
    9636:	12 c3       	clrc			
    9638:	06 10       	rrc	r6		;
    963a:	12 c3       	clrc			
    963c:	06 10       	rrc	r6		;
    963e:	12 c3       	clrc			
    9640:	06 10       	rrc	r6		;
    9642:	0c 5c       	rla	r12		;
    9644:	0c 5c       	rla	r12		;
    9646:	0c 5c       	rla	r12		;
    9648:	0c 5c       	rla	r12		;
    964a:	0c 5c       	rla	r12		;
    964c:	0c 5c       	rla	r12		;
    964e:	0c 5c       	rla	r12		;
    9650:	06 dc       	bis	r12,	r6	;
    9652:	81 46 14 00 	mov	r6,	20(r1)	; 0x0014
    9656:	18 41 06 00 	mov	6(r1),	r8	;
    965a:	18 51 10 00 	add	16(r1),	r8	;0x00010
    965e:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    9662:	1e 61 28 00 	addc	40(r1),	r14	;0x00028
    9666:	16 41 1c 00 	mov	28(r1),	r6	;0x0001c
    966a:	06 ee       	xor	r14,	r6	;
    966c:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    9670:	05 e8       	xor	r8,	r5	;
    9672:	1f 41 2c 00 	mov	44(r1),	r15	;0x0002c
    9676:	0f 56       	add	r6,	r15	;
    9678:	14 41 38 00 	mov	56(r1),	r4	;0x00038
    967c:	04 65       	addc	r5,	r4	;
    967e:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    9682:	0d ef       	xor	r15,	r13	;
    9684:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    9688:	07 e4       	xor	r4,	r7	;
    968a:	0a 4d       	mov	r13,	r10	;
    968c:	12 c3       	clrc			
    968e:	0a 10       	rrc	r10		;
    9690:	12 c3       	clrc			
    9692:	0a 10       	rrc	r10		;
    9694:	12 c3       	clrc			
    9696:	0a 10       	rrc	r10		;
    9698:	12 c3       	clrc			
    969a:	0a 10       	rrc	r10		;
    969c:	0c 47       	mov	r7,	r12	;
    969e:	0c 5c       	rla	r12		;
    96a0:	0c 5c       	rla	r12		;
    96a2:	0c 5c       	rla	r12		;
    96a4:	0c 5c       	rla	r12		;
    96a6:	0c 5c       	rla	r12		;
    96a8:	0c 5c       	rla	r12		;
    96aa:	0c 5c       	rla	r12		;
    96ac:	0c 5c       	rla	r12		;
    96ae:	0c 5c       	rla	r12		;
    96b0:	0c 5c       	rla	r12		;
    96b2:	0c 5c       	rla	r12		;
    96b4:	0c 5c       	rla	r12		;
    96b6:	0c da       	bis	r10,	r12	;
    96b8:	12 c3       	clrc			
    96ba:	07 10       	rrc	r7		;
    96bc:	12 c3       	clrc			
    96be:	07 10       	rrc	r7		;
    96c0:	12 c3       	clrc			
    96c2:	07 10       	rrc	r7		;
    96c4:	12 c3       	clrc			
    96c6:	07 10       	rrc	r7		;
    96c8:	0d 5d       	rla	r13		;
    96ca:	0d 5d       	rla	r13		;
    96cc:	0d 5d       	rla	r13		;
    96ce:	0d 5d       	rla	r13		;
    96d0:	0d 5d       	rla	r13		;
    96d2:	0d 5d       	rla	r13		;
    96d4:	0d 5d       	rla	r13		;
    96d6:	0d 5d       	rla	r13		;
    96d8:	0d 5d       	rla	r13		;
    96da:	0d 5d       	rla	r13		;
    96dc:	0d 5d       	rla	r13		;
    96de:	0d 5d       	rla	r13		;
    96e0:	07 dd       	bis	r13,	r7	;
    96e2:	08 57       	add	r7,	r8	;
    96e4:	81 48 06 00 	mov	r8,	6(r1)	;
    96e8:	0e 6c       	addc	r12,	r14	;
    96ea:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    96ee:	06 e8       	xor	r8,	r6	;
    96f0:	05 ee       	xor	r14,	r5	;
    96f2:	0e 46       	mov	r6,	r14	;
    96f4:	12 c3       	clrc			
    96f6:	0e 10       	rrc	r14		;
    96f8:	12 c3       	clrc			
    96fa:	0e 10       	rrc	r14		;
    96fc:	12 c3       	clrc			
    96fe:	0e 10       	rrc	r14		;
    9700:	12 c3       	clrc			
    9702:	0e 10       	rrc	r14		;
    9704:	12 c3       	clrc			
    9706:	0e 10       	rrc	r14		;
    9708:	12 c3       	clrc			
    970a:	0e 10       	rrc	r14		;
    970c:	12 c3       	clrc			
    970e:	0e 10       	rrc	r14		;
    9710:	12 c3       	clrc			
    9712:	0e 10       	rrc	r14		;
    9714:	0d 45       	mov	r5,	r13	;
    9716:	0d 5d       	rla	r13		;
    9718:	0d 5d       	rla	r13		;
    971a:	0d 5d       	rla	r13		;
    971c:	0d 5d       	rla	r13		;
    971e:	0d 5d       	rla	r13		;
    9720:	0d 5d       	rla	r13		;
    9722:	0d 5d       	rla	r13		;
    9724:	0d 5d       	rla	r13		;
    9726:	0e dd       	bis	r13,	r14	;
    9728:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    972c:	12 c3       	clrc			
    972e:	05 10       	rrc	r5		;
    9730:	12 c3       	clrc			
    9732:	05 10       	rrc	r5		;
    9734:	12 c3       	clrc			
    9736:	05 10       	rrc	r5		;
    9738:	12 c3       	clrc			
    973a:	05 10       	rrc	r5		;
    973c:	12 c3       	clrc			
    973e:	05 10       	rrc	r5		;
    9740:	12 c3       	clrc			
    9742:	05 10       	rrc	r5		;
    9744:	12 c3       	clrc			
    9746:	05 10       	rrc	r5		;
    9748:	12 c3       	clrc			
    974a:	05 10       	rrc	r5		;
    974c:	06 56       	rla	r6		;
    974e:	06 56       	rla	r6		;
    9750:	06 56       	rla	r6		;
    9752:	06 56       	rla	r6		;
    9754:	06 56       	rla	r6		;
    9756:	06 56       	rla	r6		;
    9758:	06 56       	rla	r6		;
    975a:	06 56       	rla	r6		;
    975c:	05 d6       	bis	r6,	r5	;
    975e:	81 45 0e 00 	mov	r5,	14(r1)	; 0x000e
    9762:	0f 55       	add	r5,	r15	;
    9764:	04 6e       	addc	r14,	r4	;
    9766:	07 ef       	xor	r15,	r7	;
    9768:	0c e4       	xor	r4,	r12	;
    976a:	0e 47       	mov	r7,	r14	;
    976c:	12 c3       	clrc			
    976e:	0e 10       	rrc	r14		;
    9770:	12 c3       	clrc			
    9772:	0e 10       	rrc	r14		;
    9774:	12 c3       	clrc			
    9776:	0e 10       	rrc	r14		;
    9778:	12 c3       	clrc			
    977a:	0e 10       	rrc	r14		;
    977c:	12 c3       	clrc			
    977e:	0e 10       	rrc	r14		;
    9780:	12 c3       	clrc			
    9782:	0e 10       	rrc	r14		;
    9784:	12 c3       	clrc			
    9786:	0e 10       	rrc	r14		;
    9788:	12 c3       	clrc			
    978a:	0e 10       	rrc	r14		;
    978c:	12 c3       	clrc			
    978e:	0e 10       	rrc	r14		;
    9790:	0d 4c       	mov	r12,	r13	;
    9792:	0d 5d       	rla	r13		;
    9794:	0d 5d       	rla	r13		;
    9796:	0d 5d       	rla	r13		;
    9798:	0d 5d       	rla	r13		;
    979a:	0d 5d       	rla	r13		;
    979c:	0d 5d       	rla	r13		;
    979e:	0d 5d       	rla	r13		;
    97a0:	0e dd       	bis	r13,	r14	;
    97a2:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    97a6:	12 c3       	clrc			
    97a8:	0c 10       	rrc	r12		;
    97aa:	12 c3       	clrc			
    97ac:	0c 10       	rrc	r12		;
    97ae:	12 c3       	clrc			
    97b0:	0c 10       	rrc	r12		;
    97b2:	12 c3       	clrc			
    97b4:	0c 10       	rrc	r12		;
    97b6:	12 c3       	clrc			
    97b8:	0c 10       	rrc	r12		;
    97ba:	12 c3       	clrc			
    97bc:	0c 10       	rrc	r12		;
    97be:	12 c3       	clrc			
    97c0:	0c 10       	rrc	r12		;
    97c2:	12 c3       	clrc			
    97c4:	0c 10       	rrc	r12		;
    97c6:	12 c3       	clrc			
    97c8:	0c 10       	rrc	r12		;
    97ca:	07 57       	rla	r7		;
    97cc:	07 57       	rla	r7		;
    97ce:	07 57       	rla	r7		;
    97d0:	07 57       	rla	r7		;
    97d2:	07 57       	rla	r7		;
    97d4:	07 57       	rla	r7		;
    97d6:	07 57       	rla	r7		;
    97d8:	0c d7       	bis	r7,	r12	;
    97da:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    97de:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    97e2:	16 51 02 00 	add	2(r1),	r6	;
    97e6:	1c 41 3a 00 	mov	58(r1),	r12	;0x0003a
    97ea:	1c 61 04 00 	addc	4(r1),	r12	;
    97ee:	81 4c 04 00 	mov	r12,	4(r1)	;
    97f2:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    97f6:	0a ec       	xor	r12,	r10	;
    97f8:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    97fc:	08 e6       	xor	r6,	r8	;
    97fe:	1e 41 20 00 	mov	32(r1),	r14	;0x00020
    9802:	0e 5a       	add	r10,	r14	;
    9804:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    9808:	05 68       	addc	r8,	r5	;
    980a:	17 41 2a 00 	mov	42(r1),	r7	;0x0002a
    980e:	07 ee       	xor	r14,	r7	;
    9810:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    9814:	0d e5       	xor	r5,	r13	;
    9816:	0c 47       	mov	r7,	r12	;
    9818:	12 c3       	clrc			
    981a:	0c 10       	rrc	r12		;
    981c:	12 c3       	clrc			
    981e:	0c 10       	rrc	r12		;
    9820:	12 c3       	clrc			
    9822:	0c 10       	rrc	r12		;
    9824:	12 c3       	clrc			
    9826:	0c 10       	rrc	r12		;
    9828:	81 4c 02 00 	mov	r12,	2(r1)	;
    982c:	0c 4d       	mov	r13,	r12	;
    982e:	0c 5c       	rla	r12		;
    9830:	0c 5c       	rla	r12		;
    9832:	0c 5c       	rla	r12		;
    9834:	0c 5c       	rla	r12		;
    9836:	0c 5c       	rla	r12		;
    9838:	0c 5c       	rla	r12		;
    983a:	0c 5c       	rla	r12		;
    983c:	0c 5c       	rla	r12		;
    983e:	0c 5c       	rla	r12		;
    9840:	0c 5c       	rla	r12		;
    9842:	0c 5c       	rla	r12		;
    9844:	0c 5c       	rla	r12		;
    9846:	1c d1 02 00 	bis	2(r1),	r12	;
    984a:	12 c3       	clrc			
    984c:	0d 10       	rrc	r13		;
    984e:	12 c3       	clrc			
    9850:	0d 10       	rrc	r13		;
    9852:	12 c3       	clrc			
    9854:	0d 10       	rrc	r13		;
    9856:	12 c3       	clrc			
    9858:	0d 10       	rrc	r13		;
    985a:	07 57       	rla	r7		;
    985c:	07 57       	rla	r7		;
    985e:	07 57       	rla	r7		;
    9860:	07 57       	rla	r7		;
    9862:	07 57       	rla	r7		;
    9864:	07 57       	rla	r7		;
    9866:	07 57       	rla	r7		;
    9868:	07 57       	rla	r7		;
    986a:	07 57       	rla	r7		;
    986c:	07 57       	rla	r7		;
    986e:	07 57       	rla	r7		;
    9870:	07 57       	rla	r7		;
    9872:	0d d7       	bis	r7,	r13	;
    9874:	06 5d       	add	r13,	r6	;
    9876:	81 46 02 00 	mov	r6,	2(r1)	;
    987a:	17 41 04 00 	mov	4(r1),	r7	;
    987e:	07 6c       	addc	r12,	r7	;
    9880:	81 47 04 00 	mov	r7,	4(r1)	;
    9884:	0a e6       	xor	r6,	r10	;
    9886:	08 e7       	xor	r7,	r8	;
    9888:	06 4a       	mov	r10,	r6	;
    988a:	12 c3       	clrc			
    988c:	06 10       	rrc	r6		;
    988e:	12 c3       	clrc			
    9890:	06 10       	rrc	r6		;
    9892:	12 c3       	clrc			
    9894:	06 10       	rrc	r6		;
    9896:	12 c3       	clrc			
    9898:	06 10       	rrc	r6		;
    989a:	12 c3       	clrc			
    989c:	06 10       	rrc	r6		;
    989e:	12 c3       	clrc			
    98a0:	06 10       	rrc	r6		;
    98a2:	12 c3       	clrc			
    98a4:	06 10       	rrc	r6		;
    98a6:	12 c3       	clrc			
    98a8:	06 10       	rrc	r6		;
    98aa:	07 48       	mov	r8,	r7	;
    98ac:	07 57       	rla	r7		;
    98ae:	07 57       	rla	r7		;
    98b0:	07 57       	rla	r7		;
    98b2:	07 57       	rla	r7		;
    98b4:	07 57       	rla	r7		;
    98b6:	07 57       	rla	r7		;
    98b8:	07 57       	rla	r7		;
    98ba:	07 57       	rla	r7		;
    98bc:	06 d7       	bis	r7,	r6	;
    98be:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    98c2:	12 c3       	clrc			
    98c4:	08 10       	rrc	r8		;
    98c6:	12 c3       	clrc			
    98c8:	08 10       	rrc	r8		;
    98ca:	12 c3       	clrc			
    98cc:	08 10       	rrc	r8		;
    98ce:	12 c3       	clrc			
    98d0:	08 10       	rrc	r8		;
    98d2:	12 c3       	clrc			
    98d4:	08 10       	rrc	r8		;
    98d6:	12 c3       	clrc			
    98d8:	08 10       	rrc	r8		;
    98da:	12 c3       	clrc			
    98dc:	08 10       	rrc	r8		;
    98de:	12 c3       	clrc			
    98e0:	08 10       	rrc	r8		;
    98e2:	0a 5a       	rla	r10		;
    98e4:	0a 5a       	rla	r10		;
    98e6:	0a 5a       	rla	r10		;
    98e8:	0a 5a       	rla	r10		;
    98ea:	0a 5a       	rla	r10		;
    98ec:	0a 5a       	rla	r10		;
    98ee:	0a 5a       	rla	r10		;
    98f0:	0a 5a       	rla	r10		;
    98f2:	08 da       	bis	r10,	r8	;
    98f4:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    98f8:	0e 58       	add	r8,	r14	;
    98fa:	05 66       	addc	r6,	r5	;
    98fc:	0d ee       	xor	r14,	r13	;
    98fe:	0c e5       	xor	r5,	r12	;
    9900:	08 4d       	mov	r13,	r8	;
    9902:	12 c3       	clrc			
    9904:	08 10       	rrc	r8		;
    9906:	12 c3       	clrc			
    9908:	08 10       	rrc	r8		;
    990a:	12 c3       	clrc			
    990c:	08 10       	rrc	r8		;
    990e:	12 c3       	clrc			
    9910:	08 10       	rrc	r8		;
    9912:	12 c3       	clrc			
    9914:	08 10       	rrc	r8		;
    9916:	12 c3       	clrc			
    9918:	08 10       	rrc	r8		;
    991a:	12 c3       	clrc			
    991c:	08 10       	rrc	r8		;
    991e:	12 c3       	clrc			
    9920:	08 10       	rrc	r8		;
    9922:	12 c3       	clrc			
    9924:	08 10       	rrc	r8		;
    9926:	0a 4c       	mov	r12,	r10	;
    9928:	0a 5a       	rla	r10		;
    992a:	0a 5a       	rla	r10		;
    992c:	0a 5a       	rla	r10		;
    992e:	0a 5a       	rla	r10		;
    9930:	0a 5a       	rla	r10		;
    9932:	0a 5a       	rla	r10		;
    9934:	0a 5a       	rla	r10		;
    9936:	0a d8       	bis	r8,	r10	;
    9938:	12 c3       	clrc			
    993a:	0c 10       	rrc	r12		;
    993c:	12 c3       	clrc			
    993e:	0c 10       	rrc	r12		;
    9940:	12 c3       	clrc			
    9942:	0c 10       	rrc	r12		;
    9944:	12 c3       	clrc			
    9946:	0c 10       	rrc	r12		;
    9948:	12 c3       	clrc			
    994a:	0c 10       	rrc	r12		;
    994c:	12 c3       	clrc			
    994e:	0c 10       	rrc	r12		;
    9950:	12 c3       	clrc			
    9952:	0c 10       	rrc	r12		;
    9954:	12 c3       	clrc			
    9956:	0c 10       	rrc	r12		;
    9958:	12 c3       	clrc			
    995a:	0c 10       	rrc	r12		;
    995c:	0d 5d       	rla	r13		;
    995e:	0d 5d       	rla	r13		;
    9960:	0d 5d       	rla	r13		;
    9962:	0d 5d       	rla	r13		;
    9964:	0d 5d       	rla	r13		;
    9966:	0d 5d       	rla	r13		;
    9968:	0d 5d       	rla	r13		;
    996a:	0c dd       	bis	r13,	r12	;
    996c:	16 41 08 00 	mov	8(r1),	r6	;
    9970:	06 5c       	add	r12,	r6	;
    9972:	28 41       	mov	@r1,	r8	;
    9974:	08 6a       	addc	r10,	r8	;
    9976:	81 48 00 00 	mov	r8,	0(r1)	;
    997a:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    997e:	28 e1       	xor	@r1,	r8	;
    9980:	07 4b       	mov	r11,	r7	;
    9982:	07 e6       	xor	r6,	r7	;
    9984:	0f 58       	add	r8,	r15	;
    9986:	04 67       	addc	r7,	r4	;
    9988:	0c ef       	xor	r15,	r12	;
    998a:	0d 4a       	mov	r10,	r13	;
    998c:	0d e4       	xor	r4,	r13	;
    998e:	0b 4c       	mov	r12,	r11	;
    9990:	12 c3       	clrc			
    9992:	0b 10       	rrc	r11		;
    9994:	12 c3       	clrc			
    9996:	0b 10       	rrc	r11		;
    9998:	12 c3       	clrc			
    999a:	0b 10       	rrc	r11		;
    999c:	12 c3       	clrc			
    999e:	0b 10       	rrc	r11		;
    99a0:	0a 4d       	mov	r13,	r10	;
    99a2:	0a 5a       	rla	r10		;
    99a4:	0a 5a       	rla	r10		;
    99a6:	0a 5a       	rla	r10		;
    99a8:	0a 5a       	rla	r10		;
    99aa:	0a 5a       	rla	r10		;
    99ac:	0a 5a       	rla	r10		;
    99ae:	0a 5a       	rla	r10		;
    99b0:	0a 5a       	rla	r10		;
    99b2:	0a 5a       	rla	r10		;
    99b4:	0a 5a       	rla	r10		;
    99b6:	0a 5a       	rla	r10		;
    99b8:	0a 5a       	rla	r10		;
    99ba:	0b da       	bis	r10,	r11	;
    99bc:	0a 4d       	mov	r13,	r10	;
    99be:	12 c3       	clrc			
    99c0:	0a 10       	rrc	r10		;
    99c2:	12 c3       	clrc			
    99c4:	0a 10       	rrc	r10		;
    99c6:	12 c3       	clrc			
    99c8:	0a 10       	rrc	r10		;
    99ca:	12 c3       	clrc			
    99cc:	0a 10       	rrc	r10		;
    99ce:	0c 5c       	rla	r12		;
    99d0:	0c 5c       	rla	r12		;
    99d2:	0c 5c       	rla	r12		;
    99d4:	0c 5c       	rla	r12		;
    99d6:	0c 5c       	rla	r12		;
    99d8:	0c 5c       	rla	r12		;
    99da:	0c 5c       	rla	r12		;
    99dc:	0c 5c       	rla	r12		;
    99de:	0c 5c       	rla	r12		;
    99e0:	0c 5c       	rla	r12		;
    99e2:	0c 5c       	rla	r12		;
    99e4:	0c 5c       	rla	r12		;
    99e6:	0c da       	bis	r10,	r12	;
    99e8:	06 5c       	add	r12,	r6	;
    99ea:	81 46 08 00 	mov	r6,	8(r1)	;
    99ee:	2a 41       	mov	@r1,	r10	;
    99f0:	0a 6b       	addc	r11,	r10	;
    99f2:	81 4a 00 00 	mov	r10,	0(r1)	;
    99f6:	08 e6       	xor	r6,	r8	;
    99f8:	07 ea       	xor	r10,	r7	;
    99fa:	0a 48       	mov	r8,	r10	;
    99fc:	12 c3       	clrc			
    99fe:	0a 10       	rrc	r10		;
    9a00:	12 c3       	clrc			
    9a02:	0a 10       	rrc	r10		;
    9a04:	12 c3       	clrc			
    9a06:	0a 10       	rrc	r10		;
    9a08:	12 c3       	clrc			
    9a0a:	0a 10       	rrc	r10		;
    9a0c:	12 c3       	clrc			
    9a0e:	0a 10       	rrc	r10		;
    9a10:	12 c3       	clrc			
    9a12:	0a 10       	rrc	r10		;
    9a14:	12 c3       	clrc			
    9a16:	0a 10       	rrc	r10		;
    9a18:	12 c3       	clrc			
    9a1a:	0a 10       	rrc	r10		;
    9a1c:	0d 47       	mov	r7,	r13	;
    9a1e:	0d 5d       	rla	r13		;
    9a20:	0d 5d       	rla	r13		;
    9a22:	0d 5d       	rla	r13		;
    9a24:	0d 5d       	rla	r13		;
    9a26:	0d 5d       	rla	r13		;
    9a28:	0d 5d       	rla	r13		;
    9a2a:	0d 5d       	rla	r13		;
    9a2c:	0d 5d       	rla	r13		;
    9a2e:	0a dd       	bis	r13,	r10	;
    9a30:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    9a34:	12 c3       	clrc			
    9a36:	07 10       	rrc	r7		;
    9a38:	12 c3       	clrc			
    9a3a:	07 10       	rrc	r7		;
    9a3c:	12 c3       	clrc			
    9a3e:	07 10       	rrc	r7		;
    9a40:	12 c3       	clrc			
    9a42:	07 10       	rrc	r7		;
    9a44:	12 c3       	clrc			
    9a46:	07 10       	rrc	r7		;
    9a48:	12 c3       	clrc			
    9a4a:	07 10       	rrc	r7		;
    9a4c:	12 c3       	clrc			
    9a4e:	07 10       	rrc	r7		;
    9a50:	12 c3       	clrc			
    9a52:	07 10       	rrc	r7		;
    9a54:	08 58       	rla	r8		;
    9a56:	08 58       	rla	r8		;
    9a58:	08 58       	rla	r8		;
    9a5a:	08 58       	rla	r8		;
    9a5c:	08 58       	rla	r8		;
    9a5e:	08 58       	rla	r8		;
    9a60:	08 58       	rla	r8		;
    9a62:	08 58       	rla	r8		;
    9a64:	07 d8       	bis	r8,	r7	;
    9a66:	81 47 20 00 	mov	r7,	32(r1)	; 0x0020
    9a6a:	0f 57       	add	r7,	r15	;
    9a6c:	81 4f 2c 00 	mov	r15,	44(r1)	; 0x002c
    9a70:	0a 64       	addc	r4,	r10	;
    9a72:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    9a76:	0c ef       	xor	r15,	r12	;
    9a78:	0b ea       	xor	r10,	r11	;
    9a7a:	0f 4c       	mov	r12,	r15	;
    9a7c:	12 c3       	clrc			
    9a7e:	0f 10       	rrc	r15		;
    9a80:	12 c3       	clrc			
    9a82:	0f 10       	rrc	r15		;
    9a84:	12 c3       	clrc			
    9a86:	0f 10       	rrc	r15		;
    9a88:	12 c3       	clrc			
    9a8a:	0f 10       	rrc	r15		;
    9a8c:	12 c3       	clrc			
    9a8e:	0f 10       	rrc	r15		;
    9a90:	12 c3       	clrc			
    9a92:	0f 10       	rrc	r15		;
    9a94:	12 c3       	clrc			
    9a96:	0f 10       	rrc	r15		;
    9a98:	12 c3       	clrc			
    9a9a:	0f 10       	rrc	r15		;
    9a9c:	12 c3       	clrc			
    9a9e:	0f 10       	rrc	r15		;
    9aa0:	0d 4b       	mov	r11,	r13	;
    9aa2:	0d 5d       	rla	r13		;
    9aa4:	0d 5d       	rla	r13		;
    9aa6:	0d 5d       	rla	r13		;
    9aa8:	0d 5d       	rla	r13		;
    9aaa:	0d 5d       	rla	r13		;
    9aac:	0d 5d       	rla	r13		;
    9aae:	0d 5d       	rla	r13		;
    9ab0:	0f dd       	bis	r13,	r15	;
    9ab2:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    9ab6:	12 c3       	clrc			
    9ab8:	0b 10       	rrc	r11		;
    9aba:	12 c3       	clrc			
    9abc:	0b 10       	rrc	r11		;
    9abe:	12 c3       	clrc			
    9ac0:	0b 10       	rrc	r11		;
    9ac2:	12 c3       	clrc			
    9ac4:	0b 10       	rrc	r11		;
    9ac6:	12 c3       	clrc			
    9ac8:	0b 10       	rrc	r11		;
    9aca:	12 c3       	clrc			
    9acc:	0b 10       	rrc	r11		;
    9ace:	12 c3       	clrc			
    9ad0:	0b 10       	rrc	r11		;
    9ad2:	12 c3       	clrc			
    9ad4:	0b 10       	rrc	r11		;
    9ad6:	12 c3       	clrc			
    9ad8:	0b 10       	rrc	r11		;
    9ada:	0c 5c       	rla	r12		;
    9adc:	0c 5c       	rla	r12		;
    9ade:	0c 5c       	rla	r12		;
    9ae0:	0c 5c       	rla	r12		;
    9ae2:	0c 5c       	rla	r12		;
    9ae4:	0c 5c       	rla	r12		;
    9ae6:	0c 5c       	rla	r12		;
    9ae8:	0b dc       	bis	r12,	r11	;
    9aea:	81 4b 2a 00 	mov	r11,	42(r1)	; 0x002a
    9aee:	1f 41 16 00 	mov	22(r1),	r15	;0x00016
    9af2:	1f 51 0a 00 	add	10(r1),	r15	;0x0000a
    9af6:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    9afa:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    9afe:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    9b02:	0c e7       	xor	r7,	r12	;
    9b04:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e
    9b08:	0a ef       	xor	r15,	r10	;
    9b0a:	0e 5c       	add	r12,	r14	;
    9b0c:	05 6a       	addc	r10,	r5	;
    9b0e:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    9b12:	08 ee       	xor	r14,	r8	;
    9b14:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    9b18:	06 e5       	xor	r5,	r6	;
    9b1a:	04 48       	mov	r8,	r4	;
    9b1c:	12 c3       	clrc			
    9b1e:	04 10       	rrc	r4		;
    9b20:	12 c3       	clrc			
    9b22:	04 10       	rrc	r4		;
    9b24:	12 c3       	clrc			
    9b26:	04 10       	rrc	r4		;
    9b28:	12 c3       	clrc			
    9b2a:	04 10       	rrc	r4		;
    9b2c:	0d 46       	mov	r6,	r13	;
    9b2e:	0d 5d       	rla	r13		;
    9b30:	0d 5d       	rla	r13		;
    9b32:	0d 5d       	rla	r13		;
    9b34:	0d 5d       	rla	r13		;
    9b36:	0d 5d       	rla	r13		;
    9b38:	0d 5d       	rla	r13		;
    9b3a:	0d 5d       	rla	r13		;
    9b3c:	0d 5d       	rla	r13		;
    9b3e:	0d 5d       	rla	r13		;
    9b40:	0d 5d       	rla	r13		;
    9b42:	0d 5d       	rla	r13		;
    9b44:	0d 5d       	rla	r13		;
    9b46:	04 dd       	bis	r13,	r4	;
    9b48:	12 c3       	clrc			
    9b4a:	06 10       	rrc	r6		;
    9b4c:	12 c3       	clrc			
    9b4e:	06 10       	rrc	r6		;
    9b50:	12 c3       	clrc			
    9b52:	06 10       	rrc	r6		;
    9b54:	12 c3       	clrc			
    9b56:	06 10       	rrc	r6		;
    9b58:	08 58       	rla	r8		;
    9b5a:	08 58       	rla	r8		;
    9b5c:	08 58       	rla	r8		;
    9b5e:	08 58       	rla	r8		;
    9b60:	08 58       	rla	r8		;
    9b62:	08 58       	rla	r8		;
    9b64:	08 58       	rla	r8		;
    9b66:	08 58       	rla	r8		;
    9b68:	08 58       	rla	r8		;
    9b6a:	08 58       	rla	r8		;
    9b6c:	08 58       	rla	r8		;
    9b6e:	08 58       	rla	r8		;
    9b70:	06 d8       	bis	r8,	r6	;
    9b72:	0f 56       	add	r6,	r15	;
    9b74:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    9b78:	07 64       	addc	r4,	r7	;
    9b7a:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    9b7e:	0c ef       	xor	r15,	r12	;
    9b80:	0a e7       	xor	r7,	r10	;
    9b82:	0f 4c       	mov	r12,	r15	;
    9b84:	12 c3       	clrc			
    9b86:	0f 10       	rrc	r15		;
    9b88:	12 c3       	clrc			
    9b8a:	0f 10       	rrc	r15		;
    9b8c:	12 c3       	clrc			
    9b8e:	0f 10       	rrc	r15		;
    9b90:	12 c3       	clrc			
    9b92:	0f 10       	rrc	r15		;
    9b94:	12 c3       	clrc			
    9b96:	0f 10       	rrc	r15		;
    9b98:	12 c3       	clrc			
    9b9a:	0f 10       	rrc	r15		;
    9b9c:	12 c3       	clrc			
    9b9e:	0f 10       	rrc	r15		;
    9ba0:	12 c3       	clrc			
    9ba2:	0f 10       	rrc	r15		;
    9ba4:	0d 4a       	mov	r10,	r13	;
    9ba6:	0d 5d       	rla	r13		;
    9ba8:	0d 5d       	rla	r13		;
    9baa:	0d 5d       	rla	r13		;
    9bac:	0d 5d       	rla	r13		;
    9bae:	0d 5d       	rla	r13		;
    9bb0:	0d 5d       	rla	r13		;
    9bb2:	0d 5d       	rla	r13		;
    9bb4:	0d 5d       	rla	r13		;
    9bb6:	0f dd       	bis	r13,	r15	;
    9bb8:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    9bbc:	12 c3       	clrc			
    9bbe:	0a 10       	rrc	r10		;
    9bc0:	12 c3       	clrc			
    9bc2:	0a 10       	rrc	r10		;
    9bc4:	12 c3       	clrc			
    9bc6:	0a 10       	rrc	r10		;
    9bc8:	12 c3       	clrc			
    9bca:	0a 10       	rrc	r10		;
    9bcc:	12 c3       	clrc			
    9bce:	0a 10       	rrc	r10		;
    9bd0:	12 c3       	clrc			
    9bd2:	0a 10       	rrc	r10		;
    9bd4:	12 c3       	clrc			
    9bd6:	0a 10       	rrc	r10		;
    9bd8:	12 c3       	clrc			
    9bda:	0a 10       	rrc	r10		;
    9bdc:	0c 5c       	rla	r12		;
    9bde:	0c 5c       	rla	r12		;
    9be0:	0c 5c       	rla	r12		;
    9be2:	0c 5c       	rla	r12		;
    9be4:	0c 5c       	rla	r12		;
    9be6:	0c 5c       	rla	r12		;
    9be8:	0c 5c       	rla	r12		;
    9bea:	0c 5c       	rla	r12		;
    9bec:	0a dc       	bis	r12,	r10	;
    9bee:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    9bf2:	0e 5a       	add	r10,	r14	;
    9bf4:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016
    9bf8:	05 6f       	addc	r15,	r5	;
    9bfa:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    9bfe:	06 ee       	xor	r14,	r6	;
    9c00:	04 e5       	xor	r5,	r4	;
    9c02:	0c 46       	mov	r6,	r12	;
    9c04:	12 c3       	clrc			
    9c06:	0c 10       	rrc	r12		;
    9c08:	12 c3       	clrc			
    9c0a:	0c 10       	rrc	r12		;
    9c0c:	12 c3       	clrc			
    9c0e:	0c 10       	rrc	r12		;
    9c10:	12 c3       	clrc			
    9c12:	0c 10       	rrc	r12		;
    9c14:	12 c3       	clrc			
    9c16:	0c 10       	rrc	r12		;
    9c18:	12 c3       	clrc			
    9c1a:	0c 10       	rrc	r12		;
    9c1c:	12 c3       	clrc			
    9c1e:	0c 10       	rrc	r12		;
    9c20:	12 c3       	clrc			
    9c22:	0c 10       	rrc	r12		;
    9c24:	12 c3       	clrc			
    9c26:	0c 10       	rrc	r12		;
    9c28:	07 44       	mov	r4,	r7	;
    9c2a:	07 57       	rla	r7		;
    9c2c:	07 57       	rla	r7		;
    9c2e:	07 57       	rla	r7		;
    9c30:	07 57       	rla	r7		;
    9c32:	07 57       	rla	r7		;
    9c34:	07 57       	rla	r7		;
    9c36:	07 57       	rla	r7		;
    9c38:	0c d7       	bis	r7,	r12	;
    9c3a:	81 4c 3e 00 	mov	r12,	62(r1)	; 0x003e
    9c3e:	12 c3       	clrc			
    9c40:	04 10       	rrc	r4		;
    9c42:	12 c3       	clrc			
    9c44:	04 10       	rrc	r4		;
    9c46:	12 c3       	clrc			
    9c48:	04 10       	rrc	r4		;
    9c4a:	12 c3       	clrc			
    9c4c:	04 10       	rrc	r4		;
    9c4e:	12 c3       	clrc			
    9c50:	04 10       	rrc	r4		;
    9c52:	12 c3       	clrc			
    9c54:	04 10       	rrc	r4		;
    9c56:	12 c3       	clrc			
    9c58:	04 10       	rrc	r4		;
    9c5a:	12 c3       	clrc			
    9c5c:	04 10       	rrc	r4		;
    9c5e:	12 c3       	clrc			
    9c60:	04 10       	rrc	r4		;
    9c62:	06 56       	rla	r6		;
    9c64:	06 56       	rla	r6		;
    9c66:	06 56       	rla	r6		;
    9c68:	06 56       	rla	r6		;
    9c6a:	06 56       	rla	r6		;
    9c6c:	06 56       	rla	r6		;
    9c6e:	06 56       	rla	r6		;
    9c70:	06 d4       	bis	r4,	r6	;
    9c72:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    9c76:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    9c7a:	18 51 06 00 	add	6(r1),	r8	;
    9c7e:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    9c82:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    9c86:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    9c8a:	07 ee       	xor	r14,	r7	;
    9c8c:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    9c90:	0a e8       	xor	r8,	r10	;
    9c92:	1f 41 26 00 	mov	38(r1),	r15	;0x00026
    9c96:	0f 57       	add	r7,	r15	;
    9c98:	14 41 34 00 	mov	52(r1),	r4	;0x00034
    9c9c:	04 6a       	addc	r10,	r4	;
    9c9e:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    9ca2:	06 ef       	xor	r15,	r6	;
    9ca4:	1c 41 36 00 	mov	54(r1),	r12	;0x00036
    9ca8:	0c e4       	xor	r4,	r12	;
    9caa:	05 46       	mov	r6,	r5	;
    9cac:	12 c3       	clrc			
    9cae:	05 10       	rrc	r5		;
    9cb0:	12 c3       	clrc			
    9cb2:	05 10       	rrc	r5		;
    9cb4:	12 c3       	clrc			
    9cb6:	05 10       	rrc	r5		;
    9cb8:	12 c3       	clrc			
    9cba:	05 10       	rrc	r5		;
    9cbc:	0d 4c       	mov	r12,	r13	;
    9cbe:	0d 5d       	rla	r13		;
    9cc0:	0d 5d       	rla	r13		;
    9cc2:	0d 5d       	rla	r13		;
    9cc4:	0d 5d       	rla	r13		;
    9cc6:	0d 5d       	rla	r13		;
    9cc8:	0d 5d       	rla	r13		;
    9cca:	0d 5d       	rla	r13		;
    9ccc:	0d 5d       	rla	r13		;
    9cce:	0d 5d       	rla	r13		;
    9cd0:	0d 5d       	rla	r13		;
    9cd2:	0d 5d       	rla	r13		;
    9cd4:	0d 5d       	rla	r13		;
    9cd6:	0d d5       	bis	r5,	r13	;
    9cd8:	12 c3       	clrc			
    9cda:	0c 10       	rrc	r12		;
    9cdc:	12 c3       	clrc			
    9cde:	0c 10       	rrc	r12		;
    9ce0:	12 c3       	clrc			
    9ce2:	0c 10       	rrc	r12		;
    9ce4:	12 c3       	clrc			
    9ce6:	0c 10       	rrc	r12		;
    9ce8:	06 56       	rla	r6		;
    9cea:	06 56       	rla	r6		;
    9cec:	06 56       	rla	r6		;
    9cee:	06 56       	rla	r6		;
    9cf0:	06 56       	rla	r6		;
    9cf2:	06 56       	rla	r6		;
    9cf4:	06 56       	rla	r6		;
    9cf6:	06 56       	rla	r6		;
    9cf8:	06 56       	rla	r6		;
    9cfa:	06 56       	rla	r6		;
    9cfc:	06 56       	rla	r6		;
    9cfe:	06 56       	rla	r6		;
    9d00:	0c d6       	bis	r6,	r12	;
    9d02:	08 5c       	add	r12,	r8	;
    9d04:	81 48 06 00 	mov	r8,	6(r1)	;
    9d08:	0e 6d       	addc	r13,	r14	;
    9d0a:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    9d0e:	07 e8       	xor	r8,	r7	;
    9d10:	0a ee       	xor	r14,	r10	;
    9d12:	08 47       	mov	r7,	r8	;
    9d14:	12 c3       	clrc			
    9d16:	08 10       	rrc	r8		;
    9d18:	12 c3       	clrc			
    9d1a:	08 10       	rrc	r8		;
    9d1c:	12 c3       	clrc			
    9d1e:	08 10       	rrc	r8		;
    9d20:	12 c3       	clrc			
    9d22:	08 10       	rrc	r8		;
    9d24:	12 c3       	clrc			
    9d26:	08 10       	rrc	r8		;
    9d28:	12 c3       	clrc			
    9d2a:	08 10       	rrc	r8		;
    9d2c:	12 c3       	clrc			
    9d2e:	08 10       	rrc	r8		;
    9d30:	12 c3       	clrc			
    9d32:	08 10       	rrc	r8		;
    9d34:	0e 4a       	mov	r10,	r14	;
    9d36:	0e 5e       	rla	r14		;
    9d38:	0e 5e       	rla	r14		;
    9d3a:	0e 5e       	rla	r14		;
    9d3c:	0e 5e       	rla	r14		;
    9d3e:	0e 5e       	rla	r14		;
    9d40:	0e 5e       	rla	r14		;
    9d42:	0e 5e       	rla	r14		;
    9d44:	0e 5e       	rla	r14		;
    9d46:	08 de       	bis	r14,	r8	;
    9d48:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    9d4c:	12 c3       	clrc			
    9d4e:	0a 10       	rrc	r10		;
    9d50:	12 c3       	clrc			
    9d52:	0a 10       	rrc	r10		;
    9d54:	12 c3       	clrc			
    9d56:	0a 10       	rrc	r10		;
    9d58:	12 c3       	clrc			
    9d5a:	0a 10       	rrc	r10		;
    9d5c:	12 c3       	clrc			
    9d5e:	0a 10       	rrc	r10		;
    9d60:	12 c3       	clrc			
    9d62:	0a 10       	rrc	r10		;
    9d64:	12 c3       	clrc			
    9d66:	0a 10       	rrc	r10		;
    9d68:	12 c3       	clrc			
    9d6a:	0a 10       	rrc	r10		;
    9d6c:	07 57       	rla	r7		;
    9d6e:	07 57       	rla	r7		;
    9d70:	07 57       	rla	r7		;
    9d72:	07 57       	rla	r7		;
    9d74:	07 57       	rla	r7		;
    9d76:	07 57       	rla	r7		;
    9d78:	07 57       	rla	r7		;
    9d7a:	07 57       	rla	r7		;
    9d7c:	0a d7       	bis	r7,	r10	;
    9d7e:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    9d82:	0f 5a       	add	r10,	r15	;
    9d84:	08 64       	addc	r4,	r8	;
    9d86:	81 48 14 00 	mov	r8,	20(r1)	; 0x0014
    9d8a:	0c ef       	xor	r15,	r12	;
    9d8c:	0d e8       	xor	r8,	r13	;
    9d8e:	0a 4c       	mov	r12,	r10	;
    9d90:	12 c3       	clrc			
    9d92:	0a 10       	rrc	r10		;
    9d94:	12 c3       	clrc			
    9d96:	0a 10       	rrc	r10		;
    9d98:	12 c3       	clrc			
    9d9a:	0a 10       	rrc	r10		;
    9d9c:	12 c3       	clrc			
    9d9e:	0a 10       	rrc	r10		;
    9da0:	12 c3       	clrc			
    9da2:	0a 10       	rrc	r10		;
    9da4:	12 c3       	clrc			
    9da6:	0a 10       	rrc	r10		;
    9da8:	12 c3       	clrc			
    9daa:	0a 10       	rrc	r10		;
    9dac:	12 c3       	clrc			
    9dae:	0a 10       	rrc	r10		;
    9db0:	12 c3       	clrc			
    9db2:	0a 10       	rrc	r10		;
    9db4:	0e 4d       	mov	r13,	r14	;
    9db6:	0e 5e       	rla	r14		;
    9db8:	0e 5e       	rla	r14		;
    9dba:	0e 5e       	rla	r14		;
    9dbc:	0e 5e       	rla	r14		;
    9dbe:	0e 5e       	rla	r14		;
    9dc0:	0e 5e       	rla	r14		;
    9dc2:	0e 5e       	rla	r14		;
    9dc4:	0a de       	bis	r14,	r10	;
    9dc6:	81 4a 34 00 	mov	r10,	52(r1)	; 0x0034
    9dca:	12 c3       	clrc			
    9dcc:	0d 10       	rrc	r13		;
    9dce:	12 c3       	clrc			
    9dd0:	0d 10       	rrc	r13		;
    9dd2:	12 c3       	clrc			
    9dd4:	0d 10       	rrc	r13		;
    9dd6:	12 c3       	clrc			
    9dd8:	0d 10       	rrc	r13		;
    9dda:	12 c3       	clrc			
    9ddc:	0d 10       	rrc	r13		;
    9dde:	12 c3       	clrc			
    9de0:	0d 10       	rrc	r13		;
    9de2:	12 c3       	clrc			
    9de4:	0d 10       	rrc	r13		;
    9de6:	12 c3       	clrc			
    9de8:	0d 10       	rrc	r13		;
    9dea:	12 c3       	clrc			
    9dec:	0d 10       	rrc	r13		;
    9dee:	0c 5c       	rla	r12		;
    9df0:	0c 5c       	rla	r12		;
    9df2:	0c 5c       	rla	r12		;
    9df4:	0c 5c       	rla	r12		;
    9df6:	0c 5c       	rla	r12		;
    9df8:	0c 5c       	rla	r12		;
    9dfa:	0c 5c       	rla	r12		;
    9dfc:	0d dc       	bis	r12,	r13	;
    9dfe:	81 4d 26 00 	mov	r13,	38(r1)	; 0x0026
    9e02:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    9e06:	16 51 02 00 	add	2(r1),	r6	;
    9e0a:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    9e0e:	1c 61 04 00 	addc	4(r1),	r12	;
    9e12:	04 4c       	mov	r12,	r4	;
    9e14:	1a 41 32 00 	mov	50(r1),	r10	;0x00032
    9e18:	0a ec       	xor	r12,	r10	;
    9e1a:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    9e1e:	0c e6       	xor	r6,	r12	;
    9e20:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    9e24:	0e 5a       	add	r10,	r14	;
    9e26:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    9e2a:	05 6c       	addc	r12,	r5	;
    9e2c:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    9e30:	07 ee       	xor	r14,	r7	;
    9e32:	1d 41 28 00 	mov	40(r1),	r13	;0x00028
    9e36:	0d e5       	xor	r5,	r13	;
    9e38:	0b 47       	mov	r7,	r11	;
    9e3a:	12 c3       	clrc			
    9e3c:	0b 10       	rrc	r11		;
    9e3e:	12 c3       	clrc			
    9e40:	0b 10       	rrc	r11		;
    9e42:	12 c3       	clrc			
    9e44:	0b 10       	rrc	r11		;
    9e46:	12 c3       	clrc			
    9e48:	0b 10       	rrc	r11		;
    9e4a:	08 4d       	mov	r13,	r8	;
    9e4c:	08 58       	rla	r8		;
    9e4e:	08 58       	rla	r8		;
    9e50:	08 58       	rla	r8		;
    9e52:	08 58       	rla	r8		;
    9e54:	08 58       	rla	r8		;
    9e56:	08 58       	rla	r8		;
    9e58:	08 58       	rla	r8		;
    9e5a:	08 58       	rla	r8		;
    9e5c:	08 58       	rla	r8		;
    9e5e:	08 58       	rla	r8		;
    9e60:	08 58       	rla	r8		;
    9e62:	08 58       	rla	r8		;
    9e64:	08 db       	bis	r11,	r8	;
    9e66:	12 c3       	clrc			
    9e68:	0d 10       	rrc	r13		;
    9e6a:	12 c3       	clrc			
    9e6c:	0d 10       	rrc	r13		;
    9e6e:	12 c3       	clrc			
    9e70:	0d 10       	rrc	r13		;
    9e72:	12 c3       	clrc			
    9e74:	0d 10       	rrc	r13		;
    9e76:	07 57       	rla	r7		;
    9e78:	07 57       	rla	r7		;
    9e7a:	07 57       	rla	r7		;
    9e7c:	07 57       	rla	r7		;
    9e7e:	07 57       	rla	r7		;
    9e80:	07 57       	rla	r7		;
    9e82:	07 57       	rla	r7		;
    9e84:	07 57       	rla	r7		;
    9e86:	07 57       	rla	r7		;
    9e88:	07 57       	rla	r7		;
    9e8a:	07 57       	rla	r7		;
    9e8c:	07 57       	rla	r7		;
    9e8e:	0d d7       	bis	r7,	r13	;
    9e90:	06 5d       	add	r13,	r6	;
    9e92:	81 46 02 00 	mov	r6,	2(r1)	;
    9e96:	04 68       	addc	r8,	r4	;
    9e98:	81 44 04 00 	mov	r4,	4(r1)	;
    9e9c:	07 46       	mov	r6,	r7	;
    9e9e:	07 ea       	xor	r10,	r7	;
    9ea0:	0c e4       	xor	r4,	r12	;
    9ea2:	04 47       	mov	r7,	r4	;
    9ea4:	12 c3       	clrc			
    9ea6:	04 10       	rrc	r4		;
    9ea8:	12 c3       	clrc			
    9eaa:	04 10       	rrc	r4		;
    9eac:	12 c3       	clrc			
    9eae:	04 10       	rrc	r4		;
    9eb0:	12 c3       	clrc			
    9eb2:	04 10       	rrc	r4		;
    9eb4:	12 c3       	clrc			
    9eb6:	04 10       	rrc	r4		;
    9eb8:	12 c3       	clrc			
    9eba:	04 10       	rrc	r4		;
    9ebc:	12 c3       	clrc			
    9ebe:	04 10       	rrc	r4		;
    9ec0:	12 c3       	clrc			
    9ec2:	04 10       	rrc	r4		;
    9ec4:	0a 4c       	mov	r12,	r10	;
    9ec6:	0a 5a       	rla	r10		;
    9ec8:	0a 5a       	rla	r10		;
    9eca:	0a 5a       	rla	r10		;
    9ecc:	0a 5a       	rla	r10		;
    9ece:	0a 5a       	rla	r10		;
    9ed0:	0a 5a       	rla	r10		;
    9ed2:	0a 5a       	rla	r10		;
    9ed4:	0a 5a       	rla	r10		;
    9ed6:	04 da       	bis	r10,	r4	;
    9ed8:	12 c3       	clrc			
    9eda:	0c 10       	rrc	r12		;
    9edc:	12 c3       	clrc			
    9ede:	0c 10       	rrc	r12		;
    9ee0:	12 c3       	clrc			
    9ee2:	0c 10       	rrc	r12		;
    9ee4:	12 c3       	clrc			
    9ee6:	0c 10       	rrc	r12		;
    9ee8:	12 c3       	clrc			
    9eea:	0c 10       	rrc	r12		;
    9eec:	12 c3       	clrc			
    9eee:	0c 10       	rrc	r12		;
    9ef0:	12 c3       	clrc			
    9ef2:	0c 10       	rrc	r12		;
    9ef4:	12 c3       	clrc			
    9ef6:	0c 10       	rrc	r12		;
    9ef8:	0a 47       	mov	r7,	r10	;
    9efa:	0a 5a       	rla	r10		;
    9efc:	0a 5a       	rla	r10		;
    9efe:	0a 5a       	rla	r10		;
    9f00:	0a 5a       	rla	r10		;
    9f02:	0a 5a       	rla	r10		;
    9f04:	0a 5a       	rla	r10		;
    9f06:	0a 5a       	rla	r10		;
    9f08:	0a 5a       	rla	r10		;
    9f0a:	0c da       	bis	r10,	r12	;
    9f0c:	0e 5c       	add	r12,	r14	;
    9f0e:	05 64       	addc	r4,	r5	;
    9f10:	0d ee       	xor	r14,	r13	;
    9f12:	08 e5       	xor	r5,	r8	;
    9f14:	07 4d       	mov	r13,	r7	;
    9f16:	12 c3       	clrc			
    9f18:	07 10       	rrc	r7		;
    9f1a:	12 c3       	clrc			
    9f1c:	07 10       	rrc	r7		;
    9f1e:	12 c3       	clrc			
    9f20:	07 10       	rrc	r7		;
    9f22:	12 c3       	clrc			
    9f24:	07 10       	rrc	r7		;
    9f26:	12 c3       	clrc			
    9f28:	07 10       	rrc	r7		;
    9f2a:	12 c3       	clrc			
    9f2c:	07 10       	rrc	r7		;
    9f2e:	12 c3       	clrc			
    9f30:	07 10       	rrc	r7		;
    9f32:	12 c3       	clrc			
    9f34:	07 10       	rrc	r7		;
    9f36:	12 c3       	clrc			
    9f38:	07 10       	rrc	r7		;
    9f3a:	0a 48       	mov	r8,	r10	;
    9f3c:	0a 5a       	rla	r10		;
    9f3e:	0a 5a       	rla	r10		;
    9f40:	0a 5a       	rla	r10		;
    9f42:	0a 5a       	rla	r10		;
    9f44:	0a 5a       	rla	r10		;
    9f46:	0a 5a       	rla	r10		;
    9f48:	0a 5a       	rla	r10		;
    9f4a:	07 da       	bis	r10,	r7	;
    9f4c:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    9f50:	12 c3       	clrc			
    9f52:	08 10       	rrc	r8		;
    9f54:	12 c3       	clrc			
    9f56:	08 10       	rrc	r8		;
    9f58:	12 c3       	clrc			
    9f5a:	08 10       	rrc	r8		;
    9f5c:	12 c3       	clrc			
    9f5e:	08 10       	rrc	r8		;
    9f60:	12 c3       	clrc			
    9f62:	08 10       	rrc	r8		;
    9f64:	12 c3       	clrc			
    9f66:	08 10       	rrc	r8		;
    9f68:	12 c3       	clrc			
    9f6a:	08 10       	rrc	r8		;
    9f6c:	12 c3       	clrc			
    9f6e:	08 10       	rrc	r8		;
    9f70:	12 c3       	clrc			
    9f72:	08 10       	rrc	r8		;
    9f74:	0d 5d       	rla	r13		;
    9f76:	0d 5d       	rla	r13		;
    9f78:	0d 5d       	rla	r13		;
    9f7a:	0d 5d       	rla	r13		;
    9f7c:	0d 5d       	rla	r13		;
    9f7e:	0d 5d       	rla	r13		;
    9f80:	0d 5d       	rla	r13		;
    9f82:	08 dd       	bis	r13,	r8	;
    9f84:	81 48 10 00 	mov	r8,	16(r1)	; 0x0010
    9f88:	16 41 08 00 	mov	8(r1),	r6	;
    9f8c:	16 51 12 00 	add	18(r1),	r6	;0x00012
    9f90:	2b 41       	mov	@r1,	r11	;
    9f92:	1b 61 3e 00 	addc	62(r1),	r11	;0x0003e
    9f96:	0a 44       	mov	r4,	r10	;
    9f98:	0a eb       	xor	r11,	r10	;
    9f9a:	0c e6       	xor	r6,	r12	;
    9f9c:	0f 5a       	add	r10,	r15	;
    9f9e:	14 41 14 00 	mov	20(r1),	r4	;0x00014
    9fa2:	04 6c       	addc	r12,	r4	;
    9fa4:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    9fa8:	0d ef       	xor	r15,	r13	;
    9faa:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    9fae:	07 e4       	xor	r4,	r7	;
    9fb0:	08 4d       	mov	r13,	r8	;
    9fb2:	12 c3       	clrc			
    9fb4:	08 10       	rrc	r8		;
    9fb6:	12 c3       	clrc			
    9fb8:	08 10       	rrc	r8		;
    9fba:	12 c3       	clrc			
    9fbc:	08 10       	rrc	r8		;
    9fbe:	12 c3       	clrc			
    9fc0:	08 10       	rrc	r8		;
    9fc2:	81 48 00 00 	mov	r8,	0(r1)	;
    9fc6:	08 47       	mov	r7,	r8	;
    9fc8:	08 58       	rla	r8		;
    9fca:	08 58       	rla	r8		;
    9fcc:	08 58       	rla	r8		;
    9fce:	08 58       	rla	r8		;
    9fd0:	08 58       	rla	r8		;
    9fd2:	08 58       	rla	r8		;
    9fd4:	08 58       	rla	r8		;
    9fd6:	08 58       	rla	r8		;
    9fd8:	08 58       	rla	r8		;
    9fda:	08 58       	rla	r8		;
    9fdc:	08 58       	rla	r8		;
    9fde:	08 58       	rla	r8		;
    9fe0:	28 d1       	bis	@r1,	r8	;
    9fe2:	12 c3       	clrc			
    9fe4:	07 10       	rrc	r7		;
    9fe6:	12 c3       	clrc			
    9fe8:	07 10       	rrc	r7		;
    9fea:	12 c3       	clrc			
    9fec:	07 10       	rrc	r7		;
    9fee:	12 c3       	clrc			
    9ff0:	07 10       	rrc	r7		;
    9ff2:	0d 5d       	rla	r13		;
    9ff4:	0d 5d       	rla	r13		;
    9ff6:	0d 5d       	rla	r13		;
    9ff8:	0d 5d       	rla	r13		;
    9ffa:	0d 5d       	rla	r13		;
    9ffc:	0d 5d       	rla	r13		;
    9ffe:	0d 5d       	rla	r13		;
    a000:	0d 5d       	rla	r13		;
    a002:	0d 5d       	rla	r13		;
    a004:	0d 5d       	rla	r13		;
    a006:	0d 5d       	rla	r13		;
    a008:	0d 5d       	rla	r13		;
    a00a:	07 dd       	bis	r13,	r7	;
    a00c:	06 57       	add	r7,	r6	;
    a00e:	81 46 08 00 	mov	r6,	8(r1)	;
    a012:	0b 68       	addc	r8,	r11	;
    a014:	81 4b 00 00 	mov	r11,	0(r1)	;
    a018:	0a e6       	xor	r6,	r10	;
    a01a:	0c eb       	xor	r11,	r12	;
    a01c:	06 4a       	mov	r10,	r6	;
    a01e:	12 c3       	clrc			
    a020:	06 10       	rrc	r6		;
    a022:	12 c3       	clrc			
    a024:	06 10       	rrc	r6		;
    a026:	12 c3       	clrc			
    a028:	06 10       	rrc	r6		;
    a02a:	12 c3       	clrc			
    a02c:	06 10       	rrc	r6		;
    a02e:	12 c3       	clrc			
    a030:	06 10       	rrc	r6		;
    a032:	12 c3       	clrc			
    a034:	06 10       	rrc	r6		;
    a036:	12 c3       	clrc			
    a038:	06 10       	rrc	r6		;
    a03a:	12 c3       	clrc			
    a03c:	06 10       	rrc	r6		;
    a03e:	0d 4c       	mov	r12,	r13	;
    a040:	0d 5d       	rla	r13		;
    a042:	0d 5d       	rla	r13		;
    a044:	0d 5d       	rla	r13		;
    a046:	0d 5d       	rla	r13		;
    a048:	0d 5d       	rla	r13		;
    a04a:	0d 5d       	rla	r13		;
    a04c:	0d 5d       	rla	r13		;
    a04e:	0d 5d       	rla	r13		;
    a050:	06 dd       	bis	r13,	r6	;
    a052:	81 46 32 00 	mov	r6,	50(r1)	; 0x0032
    a056:	12 c3       	clrc			
    a058:	0c 10       	rrc	r12		;
    a05a:	12 c3       	clrc			
    a05c:	0c 10       	rrc	r12		;
    a05e:	12 c3       	clrc			
    a060:	0c 10       	rrc	r12		;
    a062:	12 c3       	clrc			
    a064:	0c 10       	rrc	r12		;
    a066:	12 c3       	clrc			
    a068:	0c 10       	rrc	r12		;
    a06a:	12 c3       	clrc			
    a06c:	0c 10       	rrc	r12		;
    a06e:	12 c3       	clrc			
    a070:	0c 10       	rrc	r12		;
    a072:	12 c3       	clrc			
    a074:	0c 10       	rrc	r12		;
    a076:	0a 5a       	rla	r10		;
    a078:	0a 5a       	rla	r10		;
    a07a:	0a 5a       	rla	r10		;
    a07c:	0a 5a       	rla	r10		;
    a07e:	0a 5a       	rla	r10		;
    a080:	0a 5a       	rla	r10		;
    a082:	0a 5a       	rla	r10		;
    a084:	0a 5a       	rla	r10		;
    a086:	0c da       	bis	r10,	r12	;
    a088:	81 4c 2e 00 	mov	r12,	46(r1)	; 0x002e
    a08c:	0f 5c       	add	r12,	r15	;
    a08e:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    a092:	0a 46       	mov	r6,	r10	;
    a094:	0a 64       	addc	r4,	r10	;
    a096:	81 4a 30 00 	mov	r10,	48(r1)	; 0x0030
    a09a:	07 ef       	xor	r15,	r7	;
    a09c:	08 ea       	xor	r10,	r8	;
    a09e:	0c 47       	mov	r7,	r12	;
    a0a0:	12 c3       	clrc			
    a0a2:	0c 10       	rrc	r12		;
    a0a4:	12 c3       	clrc			
    a0a6:	0c 10       	rrc	r12		;
    a0a8:	12 c3       	clrc			
    a0aa:	0c 10       	rrc	r12		;
    a0ac:	12 c3       	clrc			
    a0ae:	0c 10       	rrc	r12		;
    a0b0:	12 c3       	clrc			
    a0b2:	0c 10       	rrc	r12		;
    a0b4:	12 c3       	clrc			
    a0b6:	0c 10       	rrc	r12		;
    a0b8:	12 c3       	clrc			
    a0ba:	0c 10       	rrc	r12		;
    a0bc:	12 c3       	clrc			
    a0be:	0c 10       	rrc	r12		;
    a0c0:	12 c3       	clrc			
    a0c2:	0c 10       	rrc	r12		;
    a0c4:	06 48       	mov	r8,	r6	;
    a0c6:	06 56       	rla	r6		;
    a0c8:	06 56       	rla	r6		;
    a0ca:	06 56       	rla	r6		;
    a0cc:	06 56       	rla	r6		;
    a0ce:	06 56       	rla	r6		;
    a0d0:	06 56       	rla	r6		;
    a0d2:	06 56       	rla	r6		;
    a0d4:	0c d6       	bis	r6,	r12	;
    a0d6:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012
    a0da:	12 c3       	clrc			
    a0dc:	08 10       	rrc	r8		;
    a0de:	12 c3       	clrc			
    a0e0:	08 10       	rrc	r8		;
    a0e2:	12 c3       	clrc			
    a0e4:	08 10       	rrc	r8		;
    a0e6:	12 c3       	clrc			
    a0e8:	08 10       	rrc	r8		;
    a0ea:	12 c3       	clrc			
    a0ec:	08 10       	rrc	r8		;
    a0ee:	12 c3       	clrc			
    a0f0:	08 10       	rrc	r8		;
    a0f2:	12 c3       	clrc			
    a0f4:	08 10       	rrc	r8		;
    a0f6:	12 c3       	clrc			
    a0f8:	08 10       	rrc	r8		;
    a0fa:	12 c3       	clrc			
    a0fc:	08 10       	rrc	r8		;
    a0fe:	07 57       	rla	r7		;
    a100:	07 57       	rla	r7		;
    a102:	07 57       	rla	r7		;
    a104:	07 57       	rla	r7		;
    a106:	07 57       	rla	r7		;
    a108:	07 57       	rla	r7		;
    a10a:	07 57       	rla	r7		;
    a10c:	08 d7       	bis	r7,	r8	;
    a10e:	81 48 14 00 	mov	r8,	20(r1)	; 0x0014
    a112:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    a116:	1f 51 26 00 	add	38(r1),	r15	;0x00026
    a11a:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    a11e:	17 61 34 00 	addc	52(r1),	r7	;0x00034
    a122:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    a126:	0d e7       	xor	r7,	r13	;
    a128:	18 41 20 00 	mov	32(r1),	r8	;0x00020
    a12c:	08 ef       	xor	r15,	r8	;
    a12e:	0e 5d       	add	r13,	r14	;
    a130:	05 68       	addc	r8,	r5	;
    a132:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    a136:	0c ee       	xor	r14,	r12	;
    a138:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    a13c:	0a e5       	xor	r5,	r10	;
    a13e:	04 4c       	mov	r12,	r4	;
    a140:	12 c3       	clrc			
    a142:	04 10       	rrc	r4		;
    a144:	12 c3       	clrc			
    a146:	04 10       	rrc	r4		;
    a148:	12 c3       	clrc			
    a14a:	04 10       	rrc	r4		;
    a14c:	12 c3       	clrc			
    a14e:	04 10       	rrc	r4		;
    a150:	06 4a       	mov	r10,	r6	;
    a152:	06 56       	rla	r6		;
    a154:	06 56       	rla	r6		;
    a156:	06 56       	rla	r6		;
    a158:	06 56       	rla	r6		;
    a15a:	06 56       	rla	r6		;
    a15c:	06 56       	rla	r6		;
    a15e:	06 56       	rla	r6		;
    a160:	06 56       	rla	r6		;
    a162:	06 56       	rla	r6		;
    a164:	06 56       	rla	r6		;
    a166:	06 56       	rla	r6		;
    a168:	06 56       	rla	r6		;
    a16a:	06 d4       	bis	r4,	r6	;
    a16c:	12 c3       	clrc			
    a16e:	0a 10       	rrc	r10		;
    a170:	12 c3       	clrc			
    a172:	0a 10       	rrc	r10		;
    a174:	12 c3       	clrc			
    a176:	0a 10       	rrc	r10		;
    a178:	12 c3       	clrc			
    a17a:	0a 10       	rrc	r10		;
    a17c:	0c 5c       	rla	r12		;
    a17e:	0c 5c       	rla	r12		;
    a180:	0c 5c       	rla	r12		;
    a182:	0c 5c       	rla	r12		;
    a184:	0c 5c       	rla	r12		;
    a186:	0c 5c       	rla	r12		;
    a188:	0c 5c       	rla	r12		;
    a18a:	0c 5c       	rla	r12		;
    a18c:	0c 5c       	rla	r12		;
    a18e:	0c 5c       	rla	r12		;
    a190:	0c 5c       	rla	r12		;
    a192:	0c 5c       	rla	r12		;
    a194:	0c da       	bis	r10,	r12	;
    a196:	0f 5c       	add	r12,	r15	;
    a198:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    a19c:	07 66       	addc	r6,	r7	;
    a19e:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    a1a2:	0d ef       	xor	r15,	r13	;
    a1a4:	08 e7       	xor	r7,	r8	;
    a1a6:	0a 4d       	mov	r13,	r10	;
    a1a8:	12 c3       	clrc			
    a1aa:	0a 10       	rrc	r10		;
    a1ac:	12 c3       	clrc			
    a1ae:	0a 10       	rrc	r10		;
    a1b0:	12 c3       	clrc			
    a1b2:	0a 10       	rrc	r10		;
    a1b4:	12 c3       	clrc			
    a1b6:	0a 10       	rrc	r10		;
    a1b8:	12 c3       	clrc			
    a1ba:	0a 10       	rrc	r10		;
    a1bc:	12 c3       	clrc			
    a1be:	0a 10       	rrc	r10		;
    a1c0:	12 c3       	clrc			
    a1c2:	0a 10       	rrc	r10		;
    a1c4:	12 c3       	clrc			
    a1c6:	0a 10       	rrc	r10		;
    a1c8:	0f 48       	mov	r8,	r15	;
    a1ca:	0f 5f       	rla	r15		;
    a1cc:	0f 5f       	rla	r15		;
    a1ce:	0f 5f       	rla	r15		;
    a1d0:	0f 5f       	rla	r15		;
    a1d2:	0f 5f       	rla	r15		;
    a1d4:	0f 5f       	rla	r15		;
    a1d6:	0f 5f       	rla	r15		;
    a1d8:	0f 5f       	rla	r15		;
    a1da:	0a df       	bis	r15,	r10	;
    a1dc:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    a1e0:	12 c3       	clrc			
    a1e2:	08 10       	rrc	r8		;
    a1e4:	12 c3       	clrc			
    a1e6:	08 10       	rrc	r8		;
    a1e8:	12 c3       	clrc			
    a1ea:	08 10       	rrc	r8		;
    a1ec:	12 c3       	clrc			
    a1ee:	08 10       	rrc	r8		;
    a1f0:	12 c3       	clrc			
    a1f2:	08 10       	rrc	r8		;
    a1f4:	12 c3       	clrc			
    a1f6:	08 10       	rrc	r8		;
    a1f8:	12 c3       	clrc			
    a1fa:	08 10       	rrc	r8		;
    a1fc:	12 c3       	clrc			
    a1fe:	08 10       	rrc	r8		;
    a200:	0d 5d       	rla	r13		;
    a202:	0d 5d       	rla	r13		;
    a204:	0d 5d       	rla	r13		;
    a206:	0d 5d       	rla	r13		;
    a208:	0d 5d       	rla	r13		;
    a20a:	0d 5d       	rla	r13		;
    a20c:	0d 5d       	rla	r13		;
    a20e:	0d 5d       	rla	r13		;
    a210:	0b 48       	mov	r8,	r11	;
    a212:	0b dd       	bis	r13,	r11	;
    a214:	0e 5b       	add	r11,	r14	;
    a216:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    a21a:	05 6a       	addc	r10,	r5	;
    a21c:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    a220:	0c ee       	xor	r14,	r12	;
    a222:	06 e5       	xor	r5,	r6	;
    a224:	0e 4c       	mov	r12,	r14	;
    a226:	12 c3       	clrc			
    a228:	0e 10       	rrc	r14		;
    a22a:	12 c3       	clrc			
    a22c:	0e 10       	rrc	r14		;
    a22e:	12 c3       	clrc			
    a230:	0e 10       	rrc	r14		;
    a232:	12 c3       	clrc			
    a234:	0e 10       	rrc	r14		;
    a236:	12 c3       	clrc			
    a238:	0e 10       	rrc	r14		;
    a23a:	12 c3       	clrc			
    a23c:	0e 10       	rrc	r14		;
    a23e:	12 c3       	clrc			
    a240:	0e 10       	rrc	r14		;
    a242:	12 c3       	clrc			
    a244:	0e 10       	rrc	r14		;
    a246:	12 c3       	clrc			
    a248:	0e 10       	rrc	r14		;
    a24a:	0d 46       	mov	r6,	r13	;
    a24c:	0d 5d       	rla	r13		;
    a24e:	0d 5d       	rla	r13		;
    a250:	0d 5d       	rla	r13		;
    a252:	0d 5d       	rla	r13		;
    a254:	0d 5d       	rla	r13		;
    a256:	0d 5d       	rla	r13		;
    a258:	0d 5d       	rla	r13		;
    a25a:	0e dd       	bis	r13,	r14	;
    a25c:	81 4e 36 00 	mov	r14,	54(r1)	; 0x0036
    a260:	12 c3       	clrc			
    a262:	06 10       	rrc	r6		;
    a264:	12 c3       	clrc			
    a266:	06 10       	rrc	r6		;
    a268:	12 c3       	clrc			
    a26a:	06 10       	rrc	r6		;
    a26c:	12 c3       	clrc			
    a26e:	06 10       	rrc	r6		;
    a270:	12 c3       	clrc			
    a272:	06 10       	rrc	r6		;
    a274:	12 c3       	clrc			
    a276:	06 10       	rrc	r6		;
    a278:	12 c3       	clrc			
    a27a:	06 10       	rrc	r6		;
    a27c:	12 c3       	clrc			
    a27e:	06 10       	rrc	r6		;
    a280:	12 c3       	clrc			
    a282:	06 10       	rrc	r6		;
    a284:	0c 5c       	rla	r12		;
    a286:	0c 5c       	rla	r12		;
    a288:	0c 5c       	rla	r12		;
    a28a:	0c 5c       	rla	r12		;
    a28c:	0c 5c       	rla	r12		;
    a28e:	0c 5c       	rla	r12		;
    a290:	0c 5c       	rla	r12		;
    a292:	06 dc       	bis	r12,	r6	;
    a294:	81 46 20 00 	mov	r6,	32(r1)	; 0x0020
    a298:	18 41 06 00 	mov	6(r1),	r8	;
    a29c:	18 51 10 00 	add	16(r1),	r8	;0x00010
    a2a0:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    a2a4:	1e 61 28 00 	addc	40(r1),	r14	;0x00028
    a2a8:	16 41 1c 00 	mov	28(r1),	r6	;0x0001c
    a2ac:	06 ee       	xor	r14,	r6	;
    a2ae:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    a2b2:	05 e8       	xor	r8,	r5	;
    a2b4:	1f 41 2c 00 	mov	44(r1),	r15	;0x0002c
    a2b8:	0f 56       	add	r6,	r15	;
    a2ba:	14 41 38 00 	mov	56(r1),	r4	;0x00038
    a2be:	04 65       	addc	r5,	r4	;
    a2c0:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    a2c4:	0d ef       	xor	r15,	r13	;
    a2c6:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    a2ca:	07 e4       	xor	r4,	r7	;
    a2cc:	0a 4d       	mov	r13,	r10	;
    a2ce:	12 c3       	clrc			
    a2d0:	0a 10       	rrc	r10		;
    a2d2:	12 c3       	clrc			
    a2d4:	0a 10       	rrc	r10		;
    a2d6:	12 c3       	clrc			
    a2d8:	0a 10       	rrc	r10		;
    a2da:	12 c3       	clrc			
    a2dc:	0a 10       	rrc	r10		;
    a2de:	0c 47       	mov	r7,	r12	;
    a2e0:	0c 5c       	rla	r12		;
    a2e2:	0c 5c       	rla	r12		;
    a2e4:	0c 5c       	rla	r12		;
    a2e6:	0c 5c       	rla	r12		;
    a2e8:	0c 5c       	rla	r12		;
    a2ea:	0c 5c       	rla	r12		;
    a2ec:	0c 5c       	rla	r12		;
    a2ee:	0c 5c       	rla	r12		;
    a2f0:	0c 5c       	rla	r12		;
    a2f2:	0c 5c       	rla	r12		;
    a2f4:	0c 5c       	rla	r12		;
    a2f6:	0c 5c       	rla	r12		;
    a2f8:	0c da       	bis	r10,	r12	;
    a2fa:	12 c3       	clrc			
    a2fc:	07 10       	rrc	r7		;
    a2fe:	12 c3       	clrc			
    a300:	07 10       	rrc	r7		;
    a302:	12 c3       	clrc			
    a304:	07 10       	rrc	r7		;
    a306:	12 c3       	clrc			
    a308:	07 10       	rrc	r7		;
    a30a:	0d 5d       	rla	r13		;
    a30c:	0d 5d       	rla	r13		;
    a30e:	0d 5d       	rla	r13		;
    a310:	0d 5d       	rla	r13		;
    a312:	0d 5d       	rla	r13		;
    a314:	0d 5d       	rla	r13		;
    a316:	0d 5d       	rla	r13		;
    a318:	0d 5d       	rla	r13		;
    a31a:	0d 5d       	rla	r13		;
    a31c:	0d 5d       	rla	r13		;
    a31e:	0d 5d       	rla	r13		;
    a320:	0d 5d       	rla	r13		;
    a322:	07 dd       	bis	r13,	r7	;
    a324:	08 57       	add	r7,	r8	;
    a326:	81 48 06 00 	mov	r8,	6(r1)	;
    a32a:	0e 6c       	addc	r12,	r14	;
    a32c:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    a330:	06 e8       	xor	r8,	r6	;
    a332:	05 ee       	xor	r14,	r5	;
    a334:	0e 46       	mov	r6,	r14	;
    a336:	12 c3       	clrc			
    a338:	0e 10       	rrc	r14		;
    a33a:	12 c3       	clrc			
    a33c:	0e 10       	rrc	r14		;
    a33e:	12 c3       	clrc			
    a340:	0e 10       	rrc	r14		;
    a342:	12 c3       	clrc			
    a344:	0e 10       	rrc	r14		;
    a346:	12 c3       	clrc			
    a348:	0e 10       	rrc	r14		;
    a34a:	12 c3       	clrc			
    a34c:	0e 10       	rrc	r14		;
    a34e:	12 c3       	clrc			
    a350:	0e 10       	rrc	r14		;
    a352:	12 c3       	clrc			
    a354:	0e 10       	rrc	r14		;
    a356:	0d 45       	mov	r5,	r13	;
    a358:	0d 5d       	rla	r13		;
    a35a:	0d 5d       	rla	r13		;
    a35c:	0d 5d       	rla	r13		;
    a35e:	0d 5d       	rla	r13		;
    a360:	0d 5d       	rla	r13		;
    a362:	0d 5d       	rla	r13		;
    a364:	0d 5d       	rla	r13		;
    a366:	0d 5d       	rla	r13		;
    a368:	0e dd       	bis	r13,	r14	;
    a36a:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    a36e:	12 c3       	clrc			
    a370:	05 10       	rrc	r5		;
    a372:	12 c3       	clrc			
    a374:	05 10       	rrc	r5		;
    a376:	12 c3       	clrc			
    a378:	05 10       	rrc	r5		;
    a37a:	12 c3       	clrc			
    a37c:	05 10       	rrc	r5		;
    a37e:	12 c3       	clrc			
    a380:	05 10       	rrc	r5		;
    a382:	12 c3       	clrc			
    a384:	05 10       	rrc	r5		;
    a386:	12 c3       	clrc			
    a388:	05 10       	rrc	r5		;
    a38a:	12 c3       	clrc			
    a38c:	05 10       	rrc	r5		;
    a38e:	06 56       	rla	r6		;
    a390:	06 56       	rla	r6		;
    a392:	06 56       	rla	r6		;
    a394:	06 56       	rla	r6		;
    a396:	06 56       	rla	r6		;
    a398:	06 56       	rla	r6		;
    a39a:	06 56       	rla	r6		;
    a39c:	06 56       	rla	r6		;
    a39e:	05 d6       	bis	r6,	r5	;
    a3a0:	81 45 0e 00 	mov	r5,	14(r1)	; 0x000e
    a3a4:	0f 55       	add	r5,	r15	;
    a3a6:	04 6e       	addc	r14,	r4	;
    a3a8:	07 ef       	xor	r15,	r7	;
    a3aa:	0c e4       	xor	r4,	r12	;
    a3ac:	0e 47       	mov	r7,	r14	;
    a3ae:	12 c3       	clrc			
    a3b0:	0e 10       	rrc	r14		;
    a3b2:	12 c3       	clrc			
    a3b4:	0e 10       	rrc	r14		;
    a3b6:	12 c3       	clrc			
    a3b8:	0e 10       	rrc	r14		;
    a3ba:	12 c3       	clrc			
    a3bc:	0e 10       	rrc	r14		;
    a3be:	12 c3       	clrc			
    a3c0:	0e 10       	rrc	r14		;
    a3c2:	12 c3       	clrc			
    a3c4:	0e 10       	rrc	r14		;
    a3c6:	12 c3       	clrc			
    a3c8:	0e 10       	rrc	r14		;
    a3ca:	12 c3       	clrc			
    a3cc:	0e 10       	rrc	r14		;
    a3ce:	12 c3       	clrc			
    a3d0:	0e 10       	rrc	r14		;
    a3d2:	0d 4c       	mov	r12,	r13	;
    a3d4:	0d 5d       	rla	r13		;
    a3d6:	0d 5d       	rla	r13		;
    a3d8:	0d 5d       	rla	r13		;
    a3da:	0d 5d       	rla	r13		;
    a3dc:	0d 5d       	rla	r13		;
    a3de:	0d 5d       	rla	r13		;
    a3e0:	0d 5d       	rla	r13		;
    a3e2:	0e dd       	bis	r13,	r14	;
    a3e4:	81 4e 28 00 	mov	r14,	40(r1)	; 0x0028
    a3e8:	12 c3       	clrc			
    a3ea:	0c 10       	rrc	r12		;
    a3ec:	12 c3       	clrc			
    a3ee:	0c 10       	rrc	r12		;
    a3f0:	12 c3       	clrc			
    a3f2:	0c 10       	rrc	r12		;
    a3f4:	12 c3       	clrc			
    a3f6:	0c 10       	rrc	r12		;
    a3f8:	12 c3       	clrc			
    a3fa:	0c 10       	rrc	r12		;
    a3fc:	12 c3       	clrc			
    a3fe:	0c 10       	rrc	r12		;
    a400:	12 c3       	clrc			
    a402:	0c 10       	rrc	r12		;
    a404:	12 c3       	clrc			
    a406:	0c 10       	rrc	r12		;
    a408:	12 c3       	clrc			
    a40a:	0c 10       	rrc	r12		;
    a40c:	07 57       	rla	r7		;
    a40e:	07 57       	rla	r7		;
    a410:	07 57       	rla	r7		;
    a412:	07 57       	rla	r7		;
    a414:	07 57       	rla	r7		;
    a416:	07 57       	rla	r7		;
    a418:	07 57       	rla	r7		;
    a41a:	0c d7       	bis	r7,	r12	;
    a41c:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    a420:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    a424:	16 51 02 00 	add	2(r1),	r6	;
    a428:	1c 41 3a 00 	mov	58(r1),	r12	;0x0003a
    a42c:	1c 61 04 00 	addc	4(r1),	r12	;
    a430:	81 4c 04 00 	mov	r12,	4(r1)	;
    a434:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    a438:	0a ec       	xor	r12,	r10	;
    a43a:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    a43e:	08 e6       	xor	r6,	r8	;
    a440:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    a444:	0e 5a       	add	r10,	r14	;
    a446:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    a44a:	05 68       	addc	r8,	r5	;
    a44c:	17 41 2a 00 	mov	42(r1),	r7	;0x0002a
    a450:	07 ee       	xor	r14,	r7	;
    a452:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    a456:	0d e5       	xor	r5,	r13	;
    a458:	0c 47       	mov	r7,	r12	;
    a45a:	12 c3       	clrc			
    a45c:	0c 10       	rrc	r12		;
    a45e:	12 c3       	clrc			
    a460:	0c 10       	rrc	r12		;
    a462:	12 c3       	clrc			
    a464:	0c 10       	rrc	r12		;
    a466:	12 c3       	clrc			
    a468:	0c 10       	rrc	r12		;
    a46a:	81 4c 02 00 	mov	r12,	2(r1)	;
    a46e:	0c 4d       	mov	r13,	r12	;
    a470:	0c 5c       	rla	r12		;
    a472:	0c 5c       	rla	r12		;
    a474:	0c 5c       	rla	r12		;
    a476:	0c 5c       	rla	r12		;
    a478:	0c 5c       	rla	r12		;
    a47a:	0c 5c       	rla	r12		;
    a47c:	0c 5c       	rla	r12		;
    a47e:	0c 5c       	rla	r12		;
    a480:	0c 5c       	rla	r12		;
    a482:	0c 5c       	rla	r12		;
    a484:	0c 5c       	rla	r12		;
    a486:	0c 5c       	rla	r12		;
    a488:	1c d1 02 00 	bis	2(r1),	r12	;
    a48c:	12 c3       	clrc			
    a48e:	0d 10       	rrc	r13		;
    a490:	12 c3       	clrc			
    a492:	0d 10       	rrc	r13		;
    a494:	12 c3       	clrc			
    a496:	0d 10       	rrc	r13		;
    a498:	12 c3       	clrc			
    a49a:	0d 10       	rrc	r13		;
    a49c:	07 57       	rla	r7		;
    a49e:	07 57       	rla	r7		;
    a4a0:	07 57       	rla	r7		;
    a4a2:	07 57       	rla	r7		;
    a4a4:	07 57       	rla	r7		;
    a4a6:	07 57       	rla	r7		;
    a4a8:	07 57       	rla	r7		;
    a4aa:	07 57       	rla	r7		;
    a4ac:	07 57       	rla	r7		;
    a4ae:	07 57       	rla	r7		;
    a4b0:	07 57       	rla	r7		;
    a4b2:	07 57       	rla	r7		;
    a4b4:	0d d7       	bis	r7,	r13	;
    a4b6:	06 5d       	add	r13,	r6	;
    a4b8:	81 46 02 00 	mov	r6,	2(r1)	;
    a4bc:	17 41 04 00 	mov	4(r1),	r7	;
    a4c0:	07 6c       	addc	r12,	r7	;
    a4c2:	81 47 04 00 	mov	r7,	4(r1)	;
    a4c6:	0a e6       	xor	r6,	r10	;
    a4c8:	08 e7       	xor	r7,	r8	;
    a4ca:	06 4a       	mov	r10,	r6	;
    a4cc:	12 c3       	clrc			
    a4ce:	06 10       	rrc	r6		;
    a4d0:	12 c3       	clrc			
    a4d2:	06 10       	rrc	r6		;
    a4d4:	12 c3       	clrc			
    a4d6:	06 10       	rrc	r6		;
    a4d8:	12 c3       	clrc			
    a4da:	06 10       	rrc	r6		;
    a4dc:	12 c3       	clrc			
    a4de:	06 10       	rrc	r6		;
    a4e0:	12 c3       	clrc			
    a4e2:	06 10       	rrc	r6		;
    a4e4:	12 c3       	clrc			
    a4e6:	06 10       	rrc	r6		;
    a4e8:	12 c3       	clrc			
    a4ea:	06 10       	rrc	r6		;
    a4ec:	07 48       	mov	r8,	r7	;
    a4ee:	07 57       	rla	r7		;
    a4f0:	07 57       	rla	r7		;
    a4f2:	07 57       	rla	r7		;
    a4f4:	07 57       	rla	r7		;
    a4f6:	07 57       	rla	r7		;
    a4f8:	07 57       	rla	r7		;
    a4fa:	07 57       	rla	r7		;
    a4fc:	07 57       	rla	r7		;
    a4fe:	06 d7       	bis	r7,	r6	;
    a500:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    a504:	12 c3       	clrc			
    a506:	08 10       	rrc	r8		;
    a508:	12 c3       	clrc			
    a50a:	08 10       	rrc	r8		;
    a50c:	12 c3       	clrc			
    a50e:	08 10       	rrc	r8		;
    a510:	12 c3       	clrc			
    a512:	08 10       	rrc	r8		;
    a514:	12 c3       	clrc			
    a516:	08 10       	rrc	r8		;
    a518:	12 c3       	clrc			
    a51a:	08 10       	rrc	r8		;
    a51c:	12 c3       	clrc			
    a51e:	08 10       	rrc	r8		;
    a520:	12 c3       	clrc			
    a522:	08 10       	rrc	r8		;
    a524:	0a 5a       	rla	r10		;
    a526:	0a 5a       	rla	r10		;
    a528:	0a 5a       	rla	r10		;
    a52a:	0a 5a       	rla	r10		;
    a52c:	0a 5a       	rla	r10		;
    a52e:	0a 5a       	rla	r10		;
    a530:	0a 5a       	rla	r10		;
    a532:	0a 5a       	rla	r10		;
    a534:	08 da       	bis	r10,	r8	;
    a536:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    a53a:	0e 58       	add	r8,	r14	;
    a53c:	05 66       	addc	r6,	r5	;
    a53e:	0d ee       	xor	r14,	r13	;
    a540:	0c e5       	xor	r5,	r12	;
    a542:	08 4d       	mov	r13,	r8	;
    a544:	12 c3       	clrc			
    a546:	08 10       	rrc	r8		;
    a548:	12 c3       	clrc			
    a54a:	08 10       	rrc	r8		;
    a54c:	12 c3       	clrc			
    a54e:	08 10       	rrc	r8		;
    a550:	12 c3       	clrc			
    a552:	08 10       	rrc	r8		;
    a554:	12 c3       	clrc			
    a556:	08 10       	rrc	r8		;
    a558:	12 c3       	clrc			
    a55a:	08 10       	rrc	r8		;
    a55c:	12 c3       	clrc			
    a55e:	08 10       	rrc	r8		;
    a560:	12 c3       	clrc			
    a562:	08 10       	rrc	r8		;
    a564:	12 c3       	clrc			
    a566:	08 10       	rrc	r8		;
    a568:	0a 4c       	mov	r12,	r10	;
    a56a:	0a 5a       	rla	r10		;
    a56c:	0a 5a       	rla	r10		;
    a56e:	0a 5a       	rla	r10		;
    a570:	0a 5a       	rla	r10		;
    a572:	0a 5a       	rla	r10		;
    a574:	0a 5a       	rla	r10		;
    a576:	0a 5a       	rla	r10		;
    a578:	0a d8       	bis	r8,	r10	;
    a57a:	12 c3       	clrc			
    a57c:	0c 10       	rrc	r12		;
    a57e:	12 c3       	clrc			
    a580:	0c 10       	rrc	r12		;
    a582:	12 c3       	clrc			
    a584:	0c 10       	rrc	r12		;
    a586:	12 c3       	clrc			
    a588:	0c 10       	rrc	r12		;
    a58a:	12 c3       	clrc			
    a58c:	0c 10       	rrc	r12		;
    a58e:	12 c3       	clrc			
    a590:	0c 10       	rrc	r12		;
    a592:	12 c3       	clrc			
    a594:	0c 10       	rrc	r12		;
    a596:	12 c3       	clrc			
    a598:	0c 10       	rrc	r12		;
    a59a:	12 c3       	clrc			
    a59c:	0c 10       	rrc	r12		;
    a59e:	0d 5d       	rla	r13		;
    a5a0:	0d 5d       	rla	r13		;
    a5a2:	0d 5d       	rla	r13		;
    a5a4:	0d 5d       	rla	r13		;
    a5a6:	0d 5d       	rla	r13		;
    a5a8:	0d 5d       	rla	r13		;
    a5aa:	0d 5d       	rla	r13		;
    a5ac:	0c dd       	bis	r13,	r12	;
    a5ae:	16 41 08 00 	mov	8(r1),	r6	;
    a5b2:	06 5c       	add	r12,	r6	;
    a5b4:	28 41       	mov	@r1,	r8	;
    a5b6:	08 6a       	addc	r10,	r8	;
    a5b8:	81 48 00 00 	mov	r8,	0(r1)	;
    a5bc:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    a5c0:	28 e1       	xor	@r1,	r8	;
    a5c2:	07 4b       	mov	r11,	r7	;
    a5c4:	07 e6       	xor	r6,	r7	;
    a5c6:	0f 58       	add	r8,	r15	;
    a5c8:	04 67       	addc	r7,	r4	;
    a5ca:	0c ef       	xor	r15,	r12	;
    a5cc:	0d 4a       	mov	r10,	r13	;
    a5ce:	0d e4       	xor	r4,	r13	;
    a5d0:	0b 4c       	mov	r12,	r11	;
    a5d2:	12 c3       	clrc			
    a5d4:	0b 10       	rrc	r11		;
    a5d6:	12 c3       	clrc			
    a5d8:	0b 10       	rrc	r11		;
    a5da:	12 c3       	clrc			
    a5dc:	0b 10       	rrc	r11		;
    a5de:	12 c3       	clrc			
    a5e0:	0b 10       	rrc	r11		;
    a5e2:	0a 4d       	mov	r13,	r10	;
    a5e4:	0a 5a       	rla	r10		;
    a5e6:	0a 5a       	rla	r10		;
    a5e8:	0a 5a       	rla	r10		;
    a5ea:	0a 5a       	rla	r10		;
    a5ec:	0a 5a       	rla	r10		;
    a5ee:	0a 5a       	rla	r10		;
    a5f0:	0a 5a       	rla	r10		;
    a5f2:	0a 5a       	rla	r10		;
    a5f4:	0a 5a       	rla	r10		;
    a5f6:	0a 5a       	rla	r10		;
    a5f8:	0a 5a       	rla	r10		;
    a5fa:	0a 5a       	rla	r10		;
    a5fc:	0b da       	bis	r10,	r11	;
    a5fe:	0a 4d       	mov	r13,	r10	;
    a600:	12 c3       	clrc			
    a602:	0a 10       	rrc	r10		;
    a604:	12 c3       	clrc			
    a606:	0a 10       	rrc	r10		;
    a608:	12 c3       	clrc			
    a60a:	0a 10       	rrc	r10		;
    a60c:	12 c3       	clrc			
    a60e:	0a 10       	rrc	r10		;
    a610:	0c 5c       	rla	r12		;
    a612:	0c 5c       	rla	r12		;
    a614:	0c 5c       	rla	r12		;
    a616:	0c 5c       	rla	r12		;
    a618:	0c 5c       	rla	r12		;
    a61a:	0c 5c       	rla	r12		;
    a61c:	0c 5c       	rla	r12		;
    a61e:	0c 5c       	rla	r12		;
    a620:	0c 5c       	rla	r12		;
    a622:	0c 5c       	rla	r12		;
    a624:	0c 5c       	rla	r12		;
    a626:	0c 5c       	rla	r12		;
    a628:	0c da       	bis	r10,	r12	;
    a62a:	06 5c       	add	r12,	r6	;
    a62c:	81 46 08 00 	mov	r6,	8(r1)	;
    a630:	2a 41       	mov	@r1,	r10	;
    a632:	0a 6b       	addc	r11,	r10	;
    a634:	81 4a 00 00 	mov	r10,	0(r1)	;
    a638:	08 e6       	xor	r6,	r8	;
    a63a:	07 ea       	xor	r10,	r7	;
    a63c:	0a 48       	mov	r8,	r10	;
    a63e:	12 c3       	clrc			
    a640:	0a 10       	rrc	r10		;
    a642:	12 c3       	clrc			
    a644:	0a 10       	rrc	r10		;
    a646:	12 c3       	clrc			
    a648:	0a 10       	rrc	r10		;
    a64a:	12 c3       	clrc			
    a64c:	0a 10       	rrc	r10		;
    a64e:	12 c3       	clrc			
    a650:	0a 10       	rrc	r10		;
    a652:	12 c3       	clrc			
    a654:	0a 10       	rrc	r10		;
    a656:	12 c3       	clrc			
    a658:	0a 10       	rrc	r10		;
    a65a:	12 c3       	clrc			
    a65c:	0a 10       	rrc	r10		;
    a65e:	0d 47       	mov	r7,	r13	;
    a660:	0d 5d       	rla	r13		;
    a662:	0d 5d       	rla	r13		;
    a664:	0d 5d       	rla	r13		;
    a666:	0d 5d       	rla	r13		;
    a668:	0d 5d       	rla	r13		;
    a66a:	0d 5d       	rla	r13		;
    a66c:	0d 5d       	rla	r13		;
    a66e:	0d 5d       	rla	r13		;
    a670:	0a dd       	bis	r13,	r10	;
    a672:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    a676:	12 c3       	clrc			
    a678:	07 10       	rrc	r7		;
    a67a:	12 c3       	clrc			
    a67c:	07 10       	rrc	r7		;
    a67e:	12 c3       	clrc			
    a680:	07 10       	rrc	r7		;
    a682:	12 c3       	clrc			
    a684:	07 10       	rrc	r7		;
    a686:	12 c3       	clrc			
    a688:	07 10       	rrc	r7		;
    a68a:	12 c3       	clrc			
    a68c:	07 10       	rrc	r7		;
    a68e:	12 c3       	clrc			
    a690:	07 10       	rrc	r7		;
    a692:	12 c3       	clrc			
    a694:	07 10       	rrc	r7		;
    a696:	08 58       	rla	r8		;
    a698:	08 58       	rla	r8		;
    a69a:	08 58       	rla	r8		;
    a69c:	08 58       	rla	r8		;
    a69e:	08 58       	rla	r8		;
    a6a0:	08 58       	rla	r8		;
    a6a2:	08 58       	rla	r8		;
    a6a4:	08 58       	rla	r8		;
    a6a6:	07 d8       	bis	r8,	r7	;
    a6a8:	81 47 16 00 	mov	r7,	22(r1)	; 0x0016
    a6ac:	0f 57       	add	r7,	r15	;
    a6ae:	81 4f 2c 00 	mov	r15,	44(r1)	; 0x002c
    a6b2:	0a 64       	addc	r4,	r10	;
    a6b4:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    a6b8:	0c ef       	xor	r15,	r12	;
    a6ba:	0b ea       	xor	r10,	r11	;
    a6bc:	0f 4c       	mov	r12,	r15	;
    a6be:	12 c3       	clrc			
    a6c0:	0f 10       	rrc	r15		;
    a6c2:	12 c3       	clrc			
    a6c4:	0f 10       	rrc	r15		;
    a6c6:	12 c3       	clrc			
    a6c8:	0f 10       	rrc	r15		;
    a6ca:	12 c3       	clrc			
    a6cc:	0f 10       	rrc	r15		;
    a6ce:	12 c3       	clrc			
    a6d0:	0f 10       	rrc	r15		;
    a6d2:	12 c3       	clrc			
    a6d4:	0f 10       	rrc	r15		;
    a6d6:	12 c3       	clrc			
    a6d8:	0f 10       	rrc	r15		;
    a6da:	12 c3       	clrc			
    a6dc:	0f 10       	rrc	r15		;
    a6de:	12 c3       	clrc			
    a6e0:	0f 10       	rrc	r15		;
    a6e2:	0d 4b       	mov	r11,	r13	;
    a6e4:	0d 5d       	rla	r13		;
    a6e6:	0d 5d       	rla	r13		;
    a6e8:	0d 5d       	rla	r13		;
    a6ea:	0d 5d       	rla	r13		;
    a6ec:	0d 5d       	rla	r13		;
    a6ee:	0d 5d       	rla	r13		;
    a6f0:	0d 5d       	rla	r13		;
    a6f2:	0f dd       	bis	r13,	r15	;
    a6f4:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    a6f8:	12 c3       	clrc			
    a6fa:	0b 10       	rrc	r11		;
    a6fc:	12 c3       	clrc			
    a6fe:	0b 10       	rrc	r11		;
    a700:	12 c3       	clrc			
    a702:	0b 10       	rrc	r11		;
    a704:	12 c3       	clrc			
    a706:	0b 10       	rrc	r11		;
    a708:	12 c3       	clrc			
    a70a:	0b 10       	rrc	r11		;
    a70c:	12 c3       	clrc			
    a70e:	0b 10       	rrc	r11		;
    a710:	12 c3       	clrc			
    a712:	0b 10       	rrc	r11		;
    a714:	12 c3       	clrc			
    a716:	0b 10       	rrc	r11		;
    a718:	12 c3       	clrc			
    a71a:	0b 10       	rrc	r11		;
    a71c:	0c 5c       	rla	r12		;
    a71e:	0c 5c       	rla	r12		;
    a720:	0c 5c       	rla	r12		;
    a722:	0c 5c       	rla	r12		;
    a724:	0c 5c       	rla	r12		;
    a726:	0c 5c       	rla	r12		;
    a728:	0c 5c       	rla	r12		;
    a72a:	0b dc       	bis	r12,	r11	;
    a72c:	81 4b 2a 00 	mov	r11,	42(r1)	; 0x002a
    a730:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    a734:	1f 51 0a 00 	add	10(r1),	r15	;0x0000a
    a738:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    a73c:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    a740:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    a744:	0c e7       	xor	r7,	r12	;
    a746:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e
    a74a:	0a ef       	xor	r15,	r10	;
    a74c:	0e 5c       	add	r12,	r14	;
    a74e:	05 6a       	addc	r10,	r5	;
    a750:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    a754:	08 ee       	xor	r14,	r8	;
    a756:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    a75a:	06 e5       	xor	r5,	r6	;
    a75c:	04 48       	mov	r8,	r4	;
    a75e:	12 c3       	clrc			
    a760:	04 10       	rrc	r4		;
    a762:	12 c3       	clrc			
    a764:	04 10       	rrc	r4		;
    a766:	12 c3       	clrc			
    a768:	04 10       	rrc	r4		;
    a76a:	12 c3       	clrc			
    a76c:	04 10       	rrc	r4		;
    a76e:	0d 46       	mov	r6,	r13	;
    a770:	0d 5d       	rla	r13		;
    a772:	0d 5d       	rla	r13		;
    a774:	0d 5d       	rla	r13		;
    a776:	0d 5d       	rla	r13		;
    a778:	0d 5d       	rla	r13		;
    a77a:	0d 5d       	rla	r13		;
    a77c:	0d 5d       	rla	r13		;
    a77e:	0d 5d       	rla	r13		;
    a780:	0d 5d       	rla	r13		;
    a782:	0d 5d       	rla	r13		;
    a784:	0d 5d       	rla	r13		;
    a786:	0d 5d       	rla	r13		;
    a788:	04 dd       	bis	r13,	r4	;
    a78a:	12 c3       	clrc			
    a78c:	06 10       	rrc	r6		;
    a78e:	12 c3       	clrc			
    a790:	06 10       	rrc	r6		;
    a792:	12 c3       	clrc			
    a794:	06 10       	rrc	r6		;
    a796:	12 c3       	clrc			
    a798:	06 10       	rrc	r6		;
    a79a:	08 58       	rla	r8		;
    a79c:	08 58       	rla	r8		;
    a79e:	08 58       	rla	r8		;
    a7a0:	08 58       	rla	r8		;
    a7a2:	08 58       	rla	r8		;
    a7a4:	08 58       	rla	r8		;
    a7a6:	08 58       	rla	r8		;
    a7a8:	08 58       	rla	r8		;
    a7aa:	08 58       	rla	r8		;
    a7ac:	08 58       	rla	r8		;
    a7ae:	08 58       	rla	r8		;
    a7b0:	08 58       	rla	r8		;
    a7b2:	06 d8       	bis	r8,	r6	;
    a7b4:	0f 56       	add	r6,	r15	;
    a7b6:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    a7ba:	07 64       	addc	r4,	r7	;
    a7bc:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    a7c0:	0c ef       	xor	r15,	r12	;
    a7c2:	0a e7       	xor	r7,	r10	;
    a7c4:	0f 4c       	mov	r12,	r15	;
    a7c6:	12 c3       	clrc			
    a7c8:	0f 10       	rrc	r15		;
    a7ca:	12 c3       	clrc			
    a7cc:	0f 10       	rrc	r15		;
    a7ce:	12 c3       	clrc			
    a7d0:	0f 10       	rrc	r15		;
    a7d2:	12 c3       	clrc			
    a7d4:	0f 10       	rrc	r15		;
    a7d6:	12 c3       	clrc			
    a7d8:	0f 10       	rrc	r15		;
    a7da:	12 c3       	clrc			
    a7dc:	0f 10       	rrc	r15		;
    a7de:	12 c3       	clrc			
    a7e0:	0f 10       	rrc	r15		;
    a7e2:	12 c3       	clrc			
    a7e4:	0f 10       	rrc	r15		;
    a7e6:	0d 4a       	mov	r10,	r13	;
    a7e8:	0d 5d       	rla	r13		;
    a7ea:	0d 5d       	rla	r13		;
    a7ec:	0d 5d       	rla	r13		;
    a7ee:	0d 5d       	rla	r13		;
    a7f0:	0d 5d       	rla	r13		;
    a7f2:	0d 5d       	rla	r13		;
    a7f4:	0d 5d       	rla	r13		;
    a7f6:	0d 5d       	rla	r13		;
    a7f8:	0f dd       	bis	r13,	r15	;
    a7fa:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    a7fe:	12 c3       	clrc			
    a800:	0a 10       	rrc	r10		;
    a802:	12 c3       	clrc			
    a804:	0a 10       	rrc	r10		;
    a806:	12 c3       	clrc			
    a808:	0a 10       	rrc	r10		;
    a80a:	12 c3       	clrc			
    a80c:	0a 10       	rrc	r10		;
    a80e:	12 c3       	clrc			
    a810:	0a 10       	rrc	r10		;
    a812:	12 c3       	clrc			
    a814:	0a 10       	rrc	r10		;
    a816:	12 c3       	clrc			
    a818:	0a 10       	rrc	r10		;
    a81a:	12 c3       	clrc			
    a81c:	0a 10       	rrc	r10		;
    a81e:	0c 5c       	rla	r12		;
    a820:	0c 5c       	rla	r12		;
    a822:	0c 5c       	rla	r12		;
    a824:	0c 5c       	rla	r12		;
    a826:	0c 5c       	rla	r12		;
    a828:	0c 5c       	rla	r12		;
    a82a:	0c 5c       	rla	r12		;
    a82c:	0c 5c       	rla	r12		;
    a82e:	0a dc       	bis	r12,	r10	;
    a830:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    a834:	0e 5a       	add	r10,	r14	;
    a836:	81 4e 14 00 	mov	r14,	20(r1)	; 0x0014
    a83a:	05 6f       	addc	r15,	r5	;
    a83c:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    a840:	06 ee       	xor	r14,	r6	;
    a842:	04 e5       	xor	r5,	r4	;
    a844:	0c 46       	mov	r6,	r12	;
    a846:	12 c3       	clrc			
    a848:	0c 10       	rrc	r12		;
    a84a:	12 c3       	clrc			
    a84c:	0c 10       	rrc	r12		;
    a84e:	12 c3       	clrc			
    a850:	0c 10       	rrc	r12		;
    a852:	12 c3       	clrc			
    a854:	0c 10       	rrc	r12		;
    a856:	12 c3       	clrc			
    a858:	0c 10       	rrc	r12		;
    a85a:	12 c3       	clrc			
    a85c:	0c 10       	rrc	r12		;
    a85e:	12 c3       	clrc			
    a860:	0c 10       	rrc	r12		;
    a862:	12 c3       	clrc			
    a864:	0c 10       	rrc	r12		;
    a866:	12 c3       	clrc			
    a868:	0c 10       	rrc	r12		;
    a86a:	07 44       	mov	r4,	r7	;
    a86c:	07 57       	rla	r7		;
    a86e:	07 57       	rla	r7		;
    a870:	07 57       	rla	r7		;
    a872:	07 57       	rla	r7		;
    a874:	07 57       	rla	r7		;
    a876:	07 57       	rla	r7		;
    a878:	07 57       	rla	r7		;
    a87a:	0c d7       	bis	r7,	r12	;
    a87c:	81 4c 3e 00 	mov	r12,	62(r1)	; 0x003e
    a880:	12 c3       	clrc			
    a882:	04 10       	rrc	r4		;
    a884:	12 c3       	clrc			
    a886:	04 10       	rrc	r4		;
    a888:	12 c3       	clrc			
    a88a:	04 10       	rrc	r4		;
    a88c:	12 c3       	clrc			
    a88e:	04 10       	rrc	r4		;
    a890:	12 c3       	clrc			
    a892:	04 10       	rrc	r4		;
    a894:	12 c3       	clrc			
    a896:	04 10       	rrc	r4		;
    a898:	12 c3       	clrc			
    a89a:	04 10       	rrc	r4		;
    a89c:	12 c3       	clrc			
    a89e:	04 10       	rrc	r4		;
    a8a0:	12 c3       	clrc			
    a8a2:	04 10       	rrc	r4		;
    a8a4:	06 56       	rla	r6		;
    a8a6:	06 56       	rla	r6		;
    a8a8:	06 56       	rla	r6		;
    a8aa:	06 56       	rla	r6		;
    a8ac:	06 56       	rla	r6		;
    a8ae:	06 56       	rla	r6		;
    a8b0:	06 56       	rla	r6		;
    a8b2:	06 d4       	bis	r4,	r6	;
    a8b4:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    a8b8:	18 41 20 00 	mov	32(r1),	r8	;0x00020
    a8bc:	18 51 06 00 	add	6(r1),	r8	;
    a8c0:	1e 41 36 00 	mov	54(r1),	r14	;0x00036
    a8c4:	1e 61 18 00 	addc	24(r1),	r14	;0x00018
    a8c8:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    a8cc:	07 ee       	xor	r14,	r7	;
    a8ce:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    a8d2:	0a e8       	xor	r8,	r10	;
    a8d4:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    a8d8:	0f 57       	add	r7,	r15	;
    a8da:	14 41 30 00 	mov	48(r1),	r4	;0x00030
    a8de:	04 6a       	addc	r10,	r4	;
    a8e0:	16 41 20 00 	mov	32(r1),	r6	;0x00020
    a8e4:	06 ef       	xor	r15,	r6	;
    a8e6:	1c 41 36 00 	mov	54(r1),	r12	;0x00036
    a8ea:	0c e4       	xor	r4,	r12	;
    a8ec:	05 46       	mov	r6,	r5	;
    a8ee:	12 c3       	clrc			
    a8f0:	05 10       	rrc	r5		;
    a8f2:	12 c3       	clrc			
    a8f4:	05 10       	rrc	r5		;
    a8f6:	12 c3       	clrc			
    a8f8:	05 10       	rrc	r5		;
    a8fa:	12 c3       	clrc			
    a8fc:	05 10       	rrc	r5		;
    a8fe:	0d 4c       	mov	r12,	r13	;
    a900:	0d 5d       	rla	r13		;
    a902:	0d 5d       	rla	r13		;
    a904:	0d 5d       	rla	r13		;
    a906:	0d 5d       	rla	r13		;
    a908:	0d 5d       	rla	r13		;
    a90a:	0d 5d       	rla	r13		;
    a90c:	0d 5d       	rla	r13		;
    a90e:	0d 5d       	rla	r13		;
    a910:	0d 5d       	rla	r13		;
    a912:	0d 5d       	rla	r13		;
    a914:	0d 5d       	rla	r13		;
    a916:	0d 5d       	rla	r13		;
    a918:	0d d5       	bis	r5,	r13	;
    a91a:	12 c3       	clrc			
    a91c:	0c 10       	rrc	r12		;
    a91e:	12 c3       	clrc			
    a920:	0c 10       	rrc	r12		;
    a922:	12 c3       	clrc			
    a924:	0c 10       	rrc	r12		;
    a926:	12 c3       	clrc			
    a928:	0c 10       	rrc	r12		;
    a92a:	06 56       	rla	r6		;
    a92c:	06 56       	rla	r6		;
    a92e:	06 56       	rla	r6		;
    a930:	06 56       	rla	r6		;
    a932:	06 56       	rla	r6		;
    a934:	06 56       	rla	r6		;
    a936:	06 56       	rla	r6		;
    a938:	06 56       	rla	r6		;
    a93a:	06 56       	rla	r6		;
    a93c:	06 56       	rla	r6		;
    a93e:	06 56       	rla	r6		;
    a940:	06 56       	rla	r6		;
    a942:	0c d6       	bis	r6,	r12	;
    a944:	08 5c       	add	r12,	r8	;
    a946:	81 48 06 00 	mov	r8,	6(r1)	;
    a94a:	0e 6d       	addc	r13,	r14	;
    a94c:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    a950:	07 e8       	xor	r8,	r7	;
    a952:	0a ee       	xor	r14,	r10	;
    a954:	08 47       	mov	r7,	r8	;
    a956:	12 c3       	clrc			
    a958:	08 10       	rrc	r8		;
    a95a:	12 c3       	clrc			
    a95c:	08 10       	rrc	r8		;
    a95e:	12 c3       	clrc			
    a960:	08 10       	rrc	r8		;
    a962:	12 c3       	clrc			
    a964:	08 10       	rrc	r8		;
    a966:	12 c3       	clrc			
    a968:	08 10       	rrc	r8		;
    a96a:	12 c3       	clrc			
    a96c:	08 10       	rrc	r8		;
    a96e:	12 c3       	clrc			
    a970:	08 10       	rrc	r8		;
    a972:	12 c3       	clrc			
    a974:	08 10       	rrc	r8		;
    a976:	0e 4a       	mov	r10,	r14	;
    a978:	0e 5e       	rla	r14		;
    a97a:	0e 5e       	rla	r14		;
    a97c:	0e 5e       	rla	r14		;
    a97e:	0e 5e       	rla	r14		;
    a980:	0e 5e       	rla	r14		;
    a982:	0e 5e       	rla	r14		;
    a984:	0e 5e       	rla	r14		;
    a986:	0e 5e       	rla	r14		;
    a988:	08 de       	bis	r14,	r8	;
    a98a:	81 48 22 00 	mov	r8,	34(r1)	; 0x0022
    a98e:	12 c3       	clrc			
    a990:	0a 10       	rrc	r10		;
    a992:	12 c3       	clrc			
    a994:	0a 10       	rrc	r10		;
    a996:	12 c3       	clrc			
    a998:	0a 10       	rrc	r10		;
    a99a:	12 c3       	clrc			
    a99c:	0a 10       	rrc	r10		;
    a99e:	12 c3       	clrc			
    a9a0:	0a 10       	rrc	r10		;
    a9a2:	12 c3       	clrc			
    a9a4:	0a 10       	rrc	r10		;
    a9a6:	12 c3       	clrc			
    a9a8:	0a 10       	rrc	r10		;
    a9aa:	12 c3       	clrc			
    a9ac:	0a 10       	rrc	r10		;
    a9ae:	07 57       	rla	r7		;
    a9b0:	07 57       	rla	r7		;
    a9b2:	07 57       	rla	r7		;
    a9b4:	07 57       	rla	r7		;
    a9b6:	07 57       	rla	r7		;
    a9b8:	07 57       	rla	r7		;
    a9ba:	07 57       	rla	r7		;
    a9bc:	07 57       	rla	r7		;
    a9be:	0a d7       	bis	r7,	r10	;
    a9c0:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    a9c4:	0f 5a       	add	r10,	r15	;
    a9c6:	08 64       	addc	r4,	r8	;
    a9c8:	81 48 20 00 	mov	r8,	32(r1)	; 0x0020
    a9cc:	0c ef       	xor	r15,	r12	;
    a9ce:	0d e8       	xor	r8,	r13	;
    a9d0:	0a 4c       	mov	r12,	r10	;
    a9d2:	12 c3       	clrc			
    a9d4:	0a 10       	rrc	r10		;
    a9d6:	12 c3       	clrc			
    a9d8:	0a 10       	rrc	r10		;
    a9da:	12 c3       	clrc			
    a9dc:	0a 10       	rrc	r10		;
    a9de:	12 c3       	clrc			
    a9e0:	0a 10       	rrc	r10		;
    a9e2:	12 c3       	clrc			
    a9e4:	0a 10       	rrc	r10		;
    a9e6:	12 c3       	clrc			
    a9e8:	0a 10       	rrc	r10		;
    a9ea:	12 c3       	clrc			
    a9ec:	0a 10       	rrc	r10		;
    a9ee:	12 c3       	clrc			
    a9f0:	0a 10       	rrc	r10		;
    a9f2:	12 c3       	clrc			
    a9f4:	0a 10       	rrc	r10		;
    a9f6:	0e 4d       	mov	r13,	r14	;
    a9f8:	0e 5e       	rla	r14		;
    a9fa:	0e 5e       	rla	r14		;
    a9fc:	0e 5e       	rla	r14		;
    a9fe:	0e 5e       	rla	r14		;
    aa00:	0e 5e       	rla	r14		;
    aa02:	0e 5e       	rla	r14		;
    aa04:	0e 5e       	rla	r14		;
    aa06:	0a de       	bis	r14,	r10	;
    aa08:	81 4a 30 00 	mov	r10,	48(r1)	; 0x0030
    aa0c:	12 c3       	clrc			
    aa0e:	0d 10       	rrc	r13		;
    aa10:	12 c3       	clrc			
    aa12:	0d 10       	rrc	r13		;
    aa14:	12 c3       	clrc			
    aa16:	0d 10       	rrc	r13		;
    aa18:	12 c3       	clrc			
    aa1a:	0d 10       	rrc	r13		;
    aa1c:	12 c3       	clrc			
    aa1e:	0d 10       	rrc	r13		;
    aa20:	12 c3       	clrc			
    aa22:	0d 10       	rrc	r13		;
    aa24:	12 c3       	clrc			
    aa26:	0d 10       	rrc	r13		;
    aa28:	12 c3       	clrc			
    aa2a:	0d 10       	rrc	r13		;
    aa2c:	12 c3       	clrc			
    aa2e:	0d 10       	rrc	r13		;
    aa30:	0c 5c       	rla	r12		;
    aa32:	0c 5c       	rla	r12		;
    aa34:	0c 5c       	rla	r12		;
    aa36:	0c 5c       	rla	r12		;
    aa38:	0c 5c       	rla	r12		;
    aa3a:	0c 5c       	rla	r12		;
    aa3c:	0c 5c       	rla	r12		;
    aa3e:	0d dc       	bis	r12,	r13	;
    aa40:	81 4d 1e 00 	mov	r13,	30(r1)	; 0x001e
    aa44:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    aa48:	16 51 02 00 	add	2(r1),	r6	;
    aa4c:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    aa50:	1c 61 04 00 	addc	4(r1),	r12	;
    aa54:	04 4c       	mov	r12,	r4	;
    aa56:	1a 41 32 00 	mov	50(r1),	r10	;0x00032
    aa5a:	0a ec       	xor	r12,	r10	;
    aa5c:	1c 41 2e 00 	mov	46(r1),	r12	;0x0002e
    aa60:	0c e6       	xor	r6,	r12	;
    aa62:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    aa66:	0e 5a       	add	r10,	r14	;
    aa68:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    aa6c:	05 6c       	addc	r12,	r5	;
    aa6e:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    aa72:	07 ee       	xor	r14,	r7	;
    aa74:	1d 41 28 00 	mov	40(r1),	r13	;0x00028
    aa78:	0d e5       	xor	r5,	r13	;
    aa7a:	0b 47       	mov	r7,	r11	;
    aa7c:	12 c3       	clrc			
    aa7e:	0b 10       	rrc	r11		;
    aa80:	12 c3       	clrc			
    aa82:	0b 10       	rrc	r11		;
    aa84:	12 c3       	clrc			
    aa86:	0b 10       	rrc	r11		;
    aa88:	12 c3       	clrc			
    aa8a:	0b 10       	rrc	r11		;
    aa8c:	08 4d       	mov	r13,	r8	;
    aa8e:	08 58       	rla	r8		;
    aa90:	08 58       	rla	r8		;
    aa92:	08 58       	rla	r8		;
    aa94:	08 58       	rla	r8		;
    aa96:	08 58       	rla	r8		;
    aa98:	08 58       	rla	r8		;
    aa9a:	08 58       	rla	r8		;
    aa9c:	08 58       	rla	r8		;
    aa9e:	08 58       	rla	r8		;
    aaa0:	08 58       	rla	r8		;
    aaa2:	08 58       	rla	r8		;
    aaa4:	08 58       	rla	r8		;
    aaa6:	08 db       	bis	r11,	r8	;
    aaa8:	12 c3       	clrc			
    aaaa:	0d 10       	rrc	r13		;
    aaac:	12 c3       	clrc			
    aaae:	0d 10       	rrc	r13		;
    aab0:	12 c3       	clrc			
    aab2:	0d 10       	rrc	r13		;
    aab4:	12 c3       	clrc			
    aab6:	0d 10       	rrc	r13		;
    aab8:	07 57       	rla	r7		;
    aaba:	07 57       	rla	r7		;
    aabc:	07 57       	rla	r7		;
    aabe:	07 57       	rla	r7		;
    aac0:	07 57       	rla	r7		;
    aac2:	07 57       	rla	r7		;
    aac4:	07 57       	rla	r7		;
    aac6:	07 57       	rla	r7		;
    aac8:	07 57       	rla	r7		;
    aaca:	07 57       	rla	r7		;
    aacc:	07 57       	rla	r7		;
    aace:	07 57       	rla	r7		;
    aad0:	0d d7       	bis	r7,	r13	;
    aad2:	06 5d       	add	r13,	r6	;
    aad4:	81 46 04 00 	mov	r6,	4(r1)	;
    aad8:	04 68       	addc	r8,	r4	;
    aada:	81 44 28 00 	mov	r4,	40(r1)	; 0x0028
    aade:	07 46       	mov	r6,	r7	;
    aae0:	07 ea       	xor	r10,	r7	;
    aae2:	0c e4       	xor	r4,	r12	;
    aae4:	04 47       	mov	r7,	r4	;
    aae6:	12 c3       	clrc			
    aae8:	04 10       	rrc	r4		;
    aaea:	12 c3       	clrc			
    aaec:	04 10       	rrc	r4		;
    aaee:	12 c3       	clrc			
    aaf0:	04 10       	rrc	r4		;
    aaf2:	12 c3       	clrc			
    aaf4:	04 10       	rrc	r4		;
    aaf6:	12 c3       	clrc			
    aaf8:	04 10       	rrc	r4		;
    aafa:	12 c3       	clrc			
    aafc:	04 10       	rrc	r4		;
    aafe:	12 c3       	clrc			
    ab00:	04 10       	rrc	r4		;
    ab02:	12 c3       	clrc			
    ab04:	04 10       	rrc	r4		;
    ab06:	0a 4c       	mov	r12,	r10	;
    ab08:	0a 5a       	rla	r10		;
    ab0a:	0a 5a       	rla	r10		;
    ab0c:	0a 5a       	rla	r10		;
    ab0e:	0a 5a       	rla	r10		;
    ab10:	0a 5a       	rla	r10		;
    ab12:	0a 5a       	rla	r10		;
    ab14:	0a 5a       	rla	r10		;
    ab16:	0a 5a       	rla	r10		;
    ab18:	04 da       	bis	r10,	r4	;
    ab1a:	12 c3       	clrc			
    ab1c:	0c 10       	rrc	r12		;
    ab1e:	12 c3       	clrc			
    ab20:	0c 10       	rrc	r12		;
    ab22:	12 c3       	clrc			
    ab24:	0c 10       	rrc	r12		;
    ab26:	12 c3       	clrc			
    ab28:	0c 10       	rrc	r12		;
    ab2a:	12 c3       	clrc			
    ab2c:	0c 10       	rrc	r12		;
    ab2e:	12 c3       	clrc			
    ab30:	0c 10       	rrc	r12		;
    ab32:	12 c3       	clrc			
    ab34:	0c 10       	rrc	r12		;
    ab36:	12 c3       	clrc			
    ab38:	0c 10       	rrc	r12		;
    ab3a:	0a 47       	mov	r7,	r10	;
    ab3c:	0a 5a       	rla	r10		;
    ab3e:	0a 5a       	rla	r10		;
    ab40:	0a 5a       	rla	r10		;
    ab42:	0a 5a       	rla	r10		;
    ab44:	0a 5a       	rla	r10		;
    ab46:	0a 5a       	rla	r10		;
    ab48:	0a 5a       	rla	r10		;
    ab4a:	0a 5a       	rla	r10		;
    ab4c:	0c da       	bis	r10,	r12	;
    ab4e:	0e 5c       	add	r12,	r14	;
    ab50:	05 64       	addc	r4,	r5	;
    ab52:	0d ee       	xor	r14,	r13	;
    ab54:	08 e5       	xor	r5,	r8	;
    ab56:	07 4d       	mov	r13,	r7	;
    ab58:	12 c3       	clrc			
    ab5a:	07 10       	rrc	r7		;
    ab5c:	12 c3       	clrc			
    ab5e:	07 10       	rrc	r7		;
    ab60:	12 c3       	clrc			
    ab62:	07 10       	rrc	r7		;
    ab64:	12 c3       	clrc			
    ab66:	07 10       	rrc	r7		;
    ab68:	12 c3       	clrc			
    ab6a:	07 10       	rrc	r7		;
    ab6c:	12 c3       	clrc			
    ab6e:	07 10       	rrc	r7		;
    ab70:	12 c3       	clrc			
    ab72:	07 10       	rrc	r7		;
    ab74:	12 c3       	clrc			
    ab76:	07 10       	rrc	r7		;
    ab78:	12 c3       	clrc			
    ab7a:	07 10       	rrc	r7		;
    ab7c:	0a 48       	mov	r8,	r10	;
    ab7e:	0a 5a       	rla	r10		;
    ab80:	0a 5a       	rla	r10		;
    ab82:	0a 5a       	rla	r10		;
    ab84:	0a 5a       	rla	r10		;
    ab86:	0a 5a       	rla	r10		;
    ab88:	0a 5a       	rla	r10		;
    ab8a:	0a 5a       	rla	r10		;
    ab8c:	07 da       	bis	r10,	r7	;
    ab8e:	81 47 32 00 	mov	r7,	50(r1)	; 0x0032
    ab92:	12 c3       	clrc			
    ab94:	08 10       	rrc	r8		;
    ab96:	12 c3       	clrc			
    ab98:	08 10       	rrc	r8		;
    ab9a:	12 c3       	clrc			
    ab9c:	08 10       	rrc	r8		;
    ab9e:	12 c3       	clrc			
    aba0:	08 10       	rrc	r8		;
    aba2:	12 c3       	clrc			
    aba4:	08 10       	rrc	r8		;
    aba6:	12 c3       	clrc			
    aba8:	08 10       	rrc	r8		;
    abaa:	12 c3       	clrc			
    abac:	08 10       	rrc	r8		;
    abae:	12 c3       	clrc			
    abb0:	08 10       	rrc	r8		;
    abb2:	12 c3       	clrc			
    abb4:	08 10       	rrc	r8		;
    abb6:	0d 5d       	rla	r13		;
    abb8:	0d 5d       	rla	r13		;
    abba:	0d 5d       	rla	r13		;
    abbc:	0d 5d       	rla	r13		;
    abbe:	0d 5d       	rla	r13		;
    abc0:	0d 5d       	rla	r13		;
    abc2:	0d 5d       	rla	r13		;
    abc4:	08 dd       	bis	r13,	r8	;
    abc6:	81 48 02 00 	mov	r8,	2(r1)	;
    abca:	16 41 08 00 	mov	8(r1),	r6	;
    abce:	16 51 12 00 	add	18(r1),	r6	;0x00012
    abd2:	2b 41       	mov	@r1,	r11	;
    abd4:	1b 61 3e 00 	addc	62(r1),	r11	;0x0003e
    abd8:	0a 44       	mov	r4,	r10	;
    abda:	0a eb       	xor	r11,	r10	;
    abdc:	0c e6       	xor	r6,	r12	;
    abde:	0f 5a       	add	r10,	r15	;
    abe0:	14 41 20 00 	mov	32(r1),	r4	;0x00020
    abe4:	04 6c       	addc	r12,	r4	;
    abe6:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    abea:	0d ef       	xor	r15,	r13	;
    abec:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    abf0:	07 e4       	xor	r4,	r7	;
    abf2:	08 4d       	mov	r13,	r8	;
    abf4:	12 c3       	clrc			
    abf6:	08 10       	rrc	r8		;
    abf8:	12 c3       	clrc			
    abfa:	08 10       	rrc	r8		;
    abfc:	12 c3       	clrc			
    abfe:	08 10       	rrc	r8		;
    ac00:	12 c3       	clrc			
    ac02:	08 10       	rrc	r8		;
    ac04:	81 48 00 00 	mov	r8,	0(r1)	;
    ac08:	08 47       	mov	r7,	r8	;
    ac0a:	08 58       	rla	r8		;
    ac0c:	08 58       	rla	r8		;
    ac0e:	08 58       	rla	r8		;
    ac10:	08 58       	rla	r8		;
    ac12:	08 58       	rla	r8		;
    ac14:	08 58       	rla	r8		;
    ac16:	08 58       	rla	r8		;
    ac18:	08 58       	rla	r8		;
    ac1a:	08 58       	rla	r8		;
    ac1c:	08 58       	rla	r8		;
    ac1e:	08 58       	rla	r8		;
    ac20:	08 58       	rla	r8		;
    ac22:	28 d1       	bis	@r1,	r8	;
    ac24:	12 c3       	clrc			
    ac26:	07 10       	rrc	r7		;
    ac28:	12 c3       	clrc			
    ac2a:	07 10       	rrc	r7		;
    ac2c:	12 c3       	clrc			
    ac2e:	07 10       	rrc	r7		;
    ac30:	12 c3       	clrc			
    ac32:	07 10       	rrc	r7		;
    ac34:	0d 5d       	rla	r13		;
    ac36:	0d 5d       	rla	r13		;
    ac38:	0d 5d       	rla	r13		;
    ac3a:	0d 5d       	rla	r13		;
    ac3c:	0d 5d       	rla	r13		;
    ac3e:	0d 5d       	rla	r13		;
    ac40:	0d 5d       	rla	r13		;
    ac42:	0d 5d       	rla	r13		;
    ac44:	0d 5d       	rla	r13		;
    ac46:	0d 5d       	rla	r13		;
    ac48:	0d 5d       	rla	r13		;
    ac4a:	0d 5d       	rla	r13		;
    ac4c:	07 dd       	bis	r13,	r7	;
    ac4e:	06 57       	add	r7,	r6	;
    ac50:	81 46 08 00 	mov	r6,	8(r1)	;
    ac54:	0b 68       	addc	r8,	r11	;
    ac56:	81 4b 00 00 	mov	r11,	0(r1)	;
    ac5a:	0a e6       	xor	r6,	r10	;
    ac5c:	0c eb       	xor	r11,	r12	;
    ac5e:	06 4a       	mov	r10,	r6	;
    ac60:	12 c3       	clrc			
    ac62:	06 10       	rrc	r6		;
    ac64:	12 c3       	clrc			
    ac66:	06 10       	rrc	r6		;
    ac68:	12 c3       	clrc			
    ac6a:	06 10       	rrc	r6		;
    ac6c:	12 c3       	clrc			
    ac6e:	06 10       	rrc	r6		;
    ac70:	12 c3       	clrc			
    ac72:	06 10       	rrc	r6		;
    ac74:	12 c3       	clrc			
    ac76:	06 10       	rrc	r6		;
    ac78:	12 c3       	clrc			
    ac7a:	06 10       	rrc	r6		;
    ac7c:	12 c3       	clrc			
    ac7e:	06 10       	rrc	r6		;
    ac80:	0d 4c       	mov	r12,	r13	;
    ac82:	0d 5d       	rla	r13		;
    ac84:	0d 5d       	rla	r13		;
    ac86:	0d 5d       	rla	r13		;
    ac88:	0d 5d       	rla	r13		;
    ac8a:	0d 5d       	rla	r13		;
    ac8c:	0d 5d       	rla	r13		;
    ac8e:	0d 5d       	rla	r13		;
    ac90:	0d 5d       	rla	r13		;
    ac92:	06 dd       	bis	r13,	r6	;
    ac94:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    ac98:	12 c3       	clrc			
    ac9a:	0c 10       	rrc	r12		;
    ac9c:	12 c3       	clrc			
    ac9e:	0c 10       	rrc	r12		;
    aca0:	12 c3       	clrc			
    aca2:	0c 10       	rrc	r12		;
    aca4:	12 c3       	clrc			
    aca6:	0c 10       	rrc	r12		;
    aca8:	12 c3       	clrc			
    acaa:	0c 10       	rrc	r12		;
    acac:	12 c3       	clrc			
    acae:	0c 10       	rrc	r12		;
    acb0:	12 c3       	clrc			
    acb2:	0c 10       	rrc	r12		;
    acb4:	12 c3       	clrc			
    acb6:	0c 10       	rrc	r12		;
    acb8:	0a 5a       	rla	r10		;
    acba:	0a 5a       	rla	r10		;
    acbc:	0a 5a       	rla	r10		;
    acbe:	0a 5a       	rla	r10		;
    acc0:	0a 5a       	rla	r10		;
    acc2:	0a 5a       	rla	r10		;
    acc4:	0a 5a       	rla	r10		;
    acc6:	0a 5a       	rla	r10		;
    acc8:	0c da       	bis	r10,	r12	;
    acca:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    acce:	0f 5c       	add	r12,	r15	;
    acd0:	81 4f 2e 00 	mov	r15,	46(r1)	; 0x002e
    acd4:	0a 46       	mov	r6,	r10	;
    acd6:	0a 64       	addc	r4,	r10	;
    acd8:	81 4a 34 00 	mov	r10,	52(r1)	; 0x0034
    acdc:	07 ef       	xor	r15,	r7	;
    acde:	08 ea       	xor	r10,	r8	;
    ace0:	0d 47       	mov	r7,	r13	;
    ace2:	12 c3       	clrc			
    ace4:	0d 10       	rrc	r13		;
    ace6:	12 c3       	clrc			
    ace8:	0d 10       	rrc	r13		;
    acea:	12 c3       	clrc			
    acec:	0d 10       	rrc	r13		;
    acee:	12 c3       	clrc			
    acf0:	0d 10       	rrc	r13		;
    acf2:	12 c3       	clrc			
    acf4:	0d 10       	rrc	r13		;
    acf6:	12 c3       	clrc			
    acf8:	0d 10       	rrc	r13		;
    acfa:	12 c3       	clrc			
    acfc:	0d 10       	rrc	r13		;
    acfe:	12 c3       	clrc			
    ad00:	0d 10       	rrc	r13		;
    ad02:	12 c3       	clrc			
    ad04:	0d 10       	rrc	r13		;
    ad06:	0c 48       	mov	r8,	r12	;
    ad08:	0c 5c       	rla	r12		;
    ad0a:	0c 5c       	rla	r12		;
    ad0c:	0c 5c       	rla	r12		;
    ad0e:	0c 5c       	rla	r12		;
    ad10:	0c 5c       	rla	r12		;
    ad12:	0c 5c       	rla	r12		;
    ad14:	0c 5c       	rla	r12		;
    ad16:	0d dc       	bis	r12,	r13	;
    ad18:	81 4d 36 00 	mov	r13,	54(r1)	; 0x0036
    ad1c:	12 c3       	clrc			
    ad1e:	08 10       	rrc	r8		;
    ad20:	12 c3       	clrc			
    ad22:	08 10       	rrc	r8		;
    ad24:	12 c3       	clrc			
    ad26:	08 10       	rrc	r8		;
    ad28:	12 c3       	clrc			
    ad2a:	08 10       	rrc	r8		;
    ad2c:	12 c3       	clrc			
    ad2e:	08 10       	rrc	r8		;
    ad30:	12 c3       	clrc			
    ad32:	08 10       	rrc	r8		;
    ad34:	12 c3       	clrc			
    ad36:	08 10       	rrc	r8		;
    ad38:	12 c3       	clrc			
    ad3a:	08 10       	rrc	r8		;
    ad3c:	12 c3       	clrc			
    ad3e:	08 10       	rrc	r8		;
    ad40:	07 57       	rla	r7		;
    ad42:	07 57       	rla	r7		;
    ad44:	07 57       	rla	r7		;
    ad46:	07 57       	rla	r7		;
    ad48:	07 57       	rla	r7		;
    ad4a:	07 57       	rla	r7		;
    ad4c:	07 57       	rla	r7		;
    ad4e:	08 d7       	bis	r7,	r8	;
    ad50:	81 48 26 00 	mov	r8,	38(r1)	; 0x0026
    ad54:	1f 41 0a 00 	mov	10(r1),	r15	;0x0000a
    ad58:	1f 51 1e 00 	add	30(r1),	r15	;0x0001e
    ad5c:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    ad60:	17 61 30 00 	addc	48(r1),	r7	;0x00030
    ad64:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    ad68:	0d e7       	xor	r7,	r13	;
    ad6a:	18 41 16 00 	mov	22(r1),	r8	;0x00016
    ad6e:	08 ef       	xor	r15,	r8	;
    ad70:	0e 5d       	add	r13,	r14	;
    ad72:	05 68       	addc	r8,	r5	;
    ad74:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    ad78:	0c ee       	xor	r14,	r12	;
    ad7a:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    ad7e:	0a e5       	xor	r5,	r10	;
    ad80:	04 4c       	mov	r12,	r4	;
    ad82:	12 c3       	clrc			
    ad84:	04 10       	rrc	r4		;
    ad86:	12 c3       	clrc			
    ad88:	04 10       	rrc	r4		;
    ad8a:	12 c3       	clrc			
    ad8c:	04 10       	rrc	r4		;
    ad8e:	12 c3       	clrc			
    ad90:	04 10       	rrc	r4		;
    ad92:	06 4a       	mov	r10,	r6	;
    ad94:	06 56       	rla	r6		;
    ad96:	06 56       	rla	r6		;
    ad98:	06 56       	rla	r6		;
    ad9a:	06 56       	rla	r6		;
    ad9c:	06 56       	rla	r6		;
    ad9e:	06 56       	rla	r6		;
    ada0:	06 56       	rla	r6		;
    ada2:	06 56       	rla	r6		;
    ada4:	06 56       	rla	r6		;
    ada6:	06 56       	rla	r6		;
    ada8:	06 56       	rla	r6		;
    adaa:	06 56       	rla	r6		;
    adac:	06 d4       	bis	r4,	r6	;
    adae:	12 c3       	clrc			
    adb0:	0a 10       	rrc	r10		;
    adb2:	12 c3       	clrc			
    adb4:	0a 10       	rrc	r10		;
    adb6:	12 c3       	clrc			
    adb8:	0a 10       	rrc	r10		;
    adba:	12 c3       	clrc			
    adbc:	0a 10       	rrc	r10		;
    adbe:	0c 5c       	rla	r12		;
    adc0:	0c 5c       	rla	r12		;
    adc2:	0c 5c       	rla	r12		;
    adc4:	0c 5c       	rla	r12		;
    adc6:	0c 5c       	rla	r12		;
    adc8:	0c 5c       	rla	r12		;
    adca:	0c 5c       	rla	r12		;
    adcc:	0c 5c       	rla	r12		;
    adce:	0c 5c       	rla	r12		;
    add0:	0c 5c       	rla	r12		;
    add2:	0c 5c       	rla	r12		;
    add4:	0c 5c       	rla	r12		;
    add6:	0c da       	bis	r10,	r12	;
    add8:	0f 5c       	add	r12,	r15	;
    adda:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    adde:	07 66       	addc	r6,	r7	;
    ade0:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    ade4:	0d ef       	xor	r15,	r13	;
    ade6:	08 e7       	xor	r7,	r8	;
    ade8:	0a 4d       	mov	r13,	r10	;
    adea:	12 c3       	clrc			
    adec:	0a 10       	rrc	r10		;
    adee:	12 c3       	clrc			
    adf0:	0a 10       	rrc	r10		;
    adf2:	12 c3       	clrc			
    adf4:	0a 10       	rrc	r10		;
    adf6:	12 c3       	clrc			
    adf8:	0a 10       	rrc	r10		;
    adfa:	12 c3       	clrc			
    adfc:	0a 10       	rrc	r10		;
    adfe:	12 c3       	clrc			
    ae00:	0a 10       	rrc	r10		;
    ae02:	12 c3       	clrc			
    ae04:	0a 10       	rrc	r10		;
    ae06:	12 c3       	clrc			
    ae08:	0a 10       	rrc	r10		;
    ae0a:	0f 48       	mov	r8,	r15	;
    ae0c:	0f 5f       	rla	r15		;
    ae0e:	0f 5f       	rla	r15		;
    ae10:	0f 5f       	rla	r15		;
    ae12:	0f 5f       	rla	r15		;
    ae14:	0f 5f       	rla	r15		;
    ae16:	0f 5f       	rla	r15		;
    ae18:	0f 5f       	rla	r15		;
    ae1a:	0f 5f       	rla	r15		;
    ae1c:	0a df       	bis	r15,	r10	;
    ae1e:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    ae22:	12 c3       	clrc			
    ae24:	08 10       	rrc	r8		;
    ae26:	12 c3       	clrc			
    ae28:	08 10       	rrc	r8		;
    ae2a:	12 c3       	clrc			
    ae2c:	08 10       	rrc	r8		;
    ae2e:	12 c3       	clrc			
    ae30:	08 10       	rrc	r8		;
    ae32:	12 c3       	clrc			
    ae34:	08 10       	rrc	r8		;
    ae36:	12 c3       	clrc			
    ae38:	08 10       	rrc	r8		;
    ae3a:	12 c3       	clrc			
    ae3c:	08 10       	rrc	r8		;
    ae3e:	12 c3       	clrc			
    ae40:	08 10       	rrc	r8		;
    ae42:	0d 5d       	rla	r13		;
    ae44:	0d 5d       	rla	r13		;
    ae46:	0d 5d       	rla	r13		;
    ae48:	0d 5d       	rla	r13		;
    ae4a:	0d 5d       	rla	r13		;
    ae4c:	0d 5d       	rla	r13		;
    ae4e:	0d 5d       	rla	r13		;
    ae50:	0d 5d       	rla	r13		;
    ae52:	08 dd       	bis	r13,	r8	;
    ae54:	81 48 1e 00 	mov	r8,	30(r1)	; 0x001e
    ae58:	0e 58       	add	r8,	r14	;
    ae5a:	81 4e 20 00 	mov	r14,	32(r1)	; 0x0020
    ae5e:	05 6a       	addc	r10,	r5	;
    ae60:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    ae64:	0c ee       	xor	r14,	r12	;
    ae66:	06 e5       	xor	r5,	r6	;
    ae68:	0e 4c       	mov	r12,	r14	;
    ae6a:	12 c3       	clrc			
    ae6c:	0e 10       	rrc	r14		;
    ae6e:	12 c3       	clrc			
    ae70:	0e 10       	rrc	r14		;
    ae72:	12 c3       	clrc			
    ae74:	0e 10       	rrc	r14		;
    ae76:	12 c3       	clrc			
    ae78:	0e 10       	rrc	r14		;
    ae7a:	12 c3       	clrc			
    ae7c:	0e 10       	rrc	r14		;
    ae7e:	12 c3       	clrc			
    ae80:	0e 10       	rrc	r14		;
    ae82:	12 c3       	clrc			
    ae84:	0e 10       	rrc	r14		;
    ae86:	12 c3       	clrc			
    ae88:	0e 10       	rrc	r14		;
    ae8a:	12 c3       	clrc			
    ae8c:	0e 10       	rrc	r14		;
    ae8e:	0d 46       	mov	r6,	r13	;
    ae90:	0d 5d       	rla	r13		;
    ae92:	0d 5d       	rla	r13		;
    ae94:	0d 5d       	rla	r13		;
    ae96:	0d 5d       	rla	r13		;
    ae98:	0d 5d       	rla	r13		;
    ae9a:	0d 5d       	rla	r13		;
    ae9c:	0d 5d       	rla	r13		;
    ae9e:	0e dd       	bis	r13,	r14	;
    aea0:	81 4e 3e 00 	mov	r14,	62(r1)	; 0x003e
    aea4:	12 c3       	clrc			
    aea6:	06 10       	rrc	r6		;
    aea8:	12 c3       	clrc			
    aeaa:	06 10       	rrc	r6		;
    aeac:	12 c3       	clrc			
    aeae:	06 10       	rrc	r6		;
    aeb0:	12 c3       	clrc			
    aeb2:	06 10       	rrc	r6		;
    aeb4:	12 c3       	clrc			
    aeb6:	06 10       	rrc	r6		;
    aeb8:	12 c3       	clrc			
    aeba:	06 10       	rrc	r6		;
    aebc:	12 c3       	clrc			
    aebe:	06 10       	rrc	r6		;
    aec0:	12 c3       	clrc			
    aec2:	06 10       	rrc	r6		;
    aec4:	12 c3       	clrc			
    aec6:	06 10       	rrc	r6		;
    aec8:	0c 5c       	rla	r12		;
    aeca:	0c 5c       	rla	r12		;
    aecc:	0c 5c       	rla	r12		;
    aece:	0c 5c       	rla	r12		;
    aed0:	0c 5c       	rla	r12		;
    aed2:	0c 5c       	rla	r12		;
    aed4:	0c 5c       	rla	r12		;
    aed6:	06 dc       	bis	r12,	r6	;
    aed8:	81 46 16 00 	mov	r6,	22(r1)	; 0x0016
    aedc:	1e 41 06 00 	mov	6(r1),	r14	;
    aee0:	1e 51 02 00 	add	2(r1),	r14	;
    aee4:	1b 41 18 00 	mov	24(r1),	r11	;0x00018
    aee8:	1b 61 32 00 	addc	50(r1),	r11	;0x00032
    aeec:	16 41 1c 00 	mov	28(r1),	r6	;0x0001c
    aef0:	06 eb       	xor	r11,	r6	;
    aef2:	15 41 0e 00 	mov	14(r1),	r5	;0x0000e
    aef6:	05 ee       	xor	r14,	r5	;
    aef8:	1f 41 2c 00 	mov	44(r1),	r15	;0x0002c
    aefc:	0f 56       	add	r6,	r15	;
    aefe:	14 41 38 00 	mov	56(r1),	r4	;0x00038
    af02:	04 65       	addc	r5,	r4	;
    af04:	18 41 02 00 	mov	2(r1),	r8	;
    af08:	08 ef       	xor	r15,	r8	;
    af0a:	17 41 32 00 	mov	50(r1),	r7	;0x00032
    af0e:	07 e4       	xor	r4,	r7	;
    af10:	0d 48       	mov	r8,	r13	;
    af12:	12 c3       	clrc			
    af14:	0d 10       	rrc	r13		;
    af16:	12 c3       	clrc			
    af18:	0d 10       	rrc	r13		;
    af1a:	12 c3       	clrc			
    af1c:	0d 10       	rrc	r13		;
    af1e:	12 c3       	clrc			
    af20:	0d 10       	rrc	r13		;
    af22:	0c 47       	mov	r7,	r12	;
    af24:	0c 5c       	rla	r12		;
    af26:	0c 5c       	rla	r12		;
    af28:	0c 5c       	rla	r12		;
    af2a:	0c 5c       	rla	r12		;
    af2c:	0c 5c       	rla	r12		;
    af2e:	0c 5c       	rla	r12		;
    af30:	0c 5c       	rla	r12		;
    af32:	0c 5c       	rla	r12		;
    af34:	0c 5c       	rla	r12		;
    af36:	0c 5c       	rla	r12		;
    af38:	0c 5c       	rla	r12		;
    af3a:	0c 5c       	rla	r12		;
    af3c:	0c dd       	bis	r13,	r12	;
    af3e:	12 c3       	clrc			
    af40:	07 10       	rrc	r7		;
    af42:	12 c3       	clrc			
    af44:	07 10       	rrc	r7		;
    af46:	12 c3       	clrc			
    af48:	07 10       	rrc	r7		;
    af4a:	12 c3       	clrc			
    af4c:	07 10       	rrc	r7		;
    af4e:	08 58       	rla	r8		;
    af50:	08 58       	rla	r8		;
    af52:	08 58       	rla	r8		;
    af54:	08 58       	rla	r8		;
    af56:	08 58       	rla	r8		;
    af58:	08 58       	rla	r8		;
    af5a:	08 58       	rla	r8		;
    af5c:	08 58       	rla	r8		;
    af5e:	08 58       	rla	r8		;
    af60:	08 58       	rla	r8		;
    af62:	08 58       	rla	r8		;
    af64:	08 58       	rla	r8		;
    af66:	07 d8       	bis	r8,	r7	;
    af68:	0e 57       	add	r7,	r14	;
    af6a:	81 4e 06 00 	mov	r14,	6(r1)	;
    af6e:	0b 6c       	addc	r12,	r11	;
    af70:	81 4b 18 00 	mov	r11,	24(r1)	; 0x0018
    af74:	06 ee       	xor	r14,	r6	;
    af76:	05 eb       	xor	r11,	r5	;
    af78:	0d 46       	mov	r6,	r13	;
    af7a:	12 c3       	clrc			
    af7c:	0d 10       	rrc	r13		;
    af7e:	12 c3       	clrc			
    af80:	0d 10       	rrc	r13		;
    af82:	12 c3       	clrc			
    af84:	0d 10       	rrc	r13		;
    af86:	12 c3       	clrc			
    af88:	0d 10       	rrc	r13		;
    af8a:	12 c3       	clrc			
    af8c:	0d 10       	rrc	r13		;
    af8e:	12 c3       	clrc			
    af90:	0d 10       	rrc	r13		;
    af92:	12 c3       	clrc			
    af94:	0d 10       	rrc	r13		;
    af96:	12 c3       	clrc			
    af98:	0d 10       	rrc	r13		;
    af9a:	0a 45       	mov	r5,	r10	;
    af9c:	0a 5a       	rla	r10		;
    af9e:	0a 5a       	rla	r10		;
    afa0:	0a 5a       	rla	r10		;
    afa2:	0a 5a       	rla	r10		;
    afa4:	0a 5a       	rla	r10		;
    afa6:	0a 5a       	rla	r10		;
    afa8:	0a 5a       	rla	r10		;
    afaa:	0a 5a       	rla	r10		;
    afac:	0d da       	bis	r10,	r13	;
    afae:	81 4d 1c 00 	mov	r13,	28(r1)	; 0x001c
    afb2:	12 c3       	clrc			
    afb4:	05 10       	rrc	r5		;
    afb6:	12 c3       	clrc			
    afb8:	05 10       	rrc	r5		;
    afba:	12 c3       	clrc			
    afbc:	05 10       	rrc	r5		;
    afbe:	12 c3       	clrc			
    afc0:	05 10       	rrc	r5		;
    afc2:	12 c3       	clrc			
    afc4:	05 10       	rrc	r5		;
    afc6:	12 c3       	clrc			
    afc8:	05 10       	rrc	r5		;
    afca:	12 c3       	clrc			
    afcc:	05 10       	rrc	r5		;
    afce:	12 c3       	clrc			
    afd0:	05 10       	rrc	r5		;
    afd2:	06 56       	rla	r6		;
    afd4:	06 56       	rla	r6		;
    afd6:	06 56       	rla	r6		;
    afd8:	06 56       	rla	r6		;
    afda:	06 56       	rla	r6		;
    afdc:	06 56       	rla	r6		;
    afde:	06 56       	rla	r6		;
    afe0:	06 56       	rla	r6		;
    afe2:	05 d6       	bis	r6,	r5	;
    afe4:	81 45 02 00 	mov	r5,	2(r1)	;
    afe8:	0f 55       	add	r5,	r15	;
    afea:	04 6d       	addc	r13,	r4	;
    afec:	07 ef       	xor	r15,	r7	;
    afee:	0c e4       	xor	r4,	r12	;
    aff0:	0e 47       	mov	r7,	r14	;
    aff2:	12 c3       	clrc			
    aff4:	0e 10       	rrc	r14		;
    aff6:	12 c3       	clrc			
    aff8:	0e 10       	rrc	r14		;
    affa:	12 c3       	clrc			
    affc:	0e 10       	rrc	r14		;
    affe:	12 c3       	clrc			
    b000:	0e 10       	rrc	r14		;
    b002:	12 c3       	clrc			
    b004:	0e 10       	rrc	r14		;
    b006:	12 c3       	clrc			
    b008:	0e 10       	rrc	r14		;
    b00a:	12 c3       	clrc			
    b00c:	0e 10       	rrc	r14		;
    b00e:	12 c3       	clrc			
    b010:	0e 10       	rrc	r14		;
    b012:	12 c3       	clrc			
    b014:	0e 10       	rrc	r14		;
    b016:	0d 4c       	mov	r12,	r13	;
    b018:	0d 5d       	rla	r13		;
    b01a:	0d 5d       	rla	r13		;
    b01c:	0d 5d       	rla	r13		;
    b01e:	0d 5d       	rla	r13		;
    b020:	0d 5d       	rla	r13		;
    b022:	0d 5d       	rla	r13		;
    b024:	0d 5d       	rla	r13		;
    b026:	0e dd       	bis	r13,	r14	;
    b028:	81 4e 32 00 	mov	r14,	50(r1)	; 0x0032
    b02c:	12 c3       	clrc			
    b02e:	0c 10       	rrc	r12		;
    b030:	12 c3       	clrc			
    b032:	0c 10       	rrc	r12		;
    b034:	12 c3       	clrc			
    b036:	0c 10       	rrc	r12		;
    b038:	12 c3       	clrc			
    b03a:	0c 10       	rrc	r12		;
    b03c:	12 c3       	clrc			
    b03e:	0c 10       	rrc	r12		;
    b040:	12 c3       	clrc			
    b042:	0c 10       	rrc	r12		;
    b044:	12 c3       	clrc			
    b046:	0c 10       	rrc	r12		;
    b048:	12 c3       	clrc			
    b04a:	0c 10       	rrc	r12		;
    b04c:	12 c3       	clrc			
    b04e:	0c 10       	rrc	r12		;
    b050:	07 57       	rla	r7		;
    b052:	07 57       	rla	r7		;
    b054:	07 57       	rla	r7		;
    b056:	07 57       	rla	r7		;
    b058:	07 57       	rla	r7		;
    b05a:	07 57       	rla	r7		;
    b05c:	07 57       	rla	r7		;
    b05e:	0c d7       	bis	r7,	r12	;
    b060:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    b064:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    b068:	16 51 04 00 	add	4(r1),	r6	;
    b06c:	1b 41 3a 00 	mov	58(r1),	r11	;0x0003a
    b070:	1b 61 28 00 	addc	40(r1),	r11	;0x00028
    b074:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    b078:	0a eb       	xor	r11,	r10	;
    b07a:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    b07e:	08 e6       	xor	r6,	r8	;
    b080:	1e 41 14 00 	mov	20(r1),	r14	;0x00014
    b084:	0e 5a       	add	r10,	r14	;
    b086:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    b08a:	05 68       	addc	r8,	r5	;
    b08c:	17 41 2a 00 	mov	42(r1),	r7	;0x0002a
    b090:	07 ee       	xor	r14,	r7	;
    b092:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    b096:	0d e5       	xor	r5,	r13	;
    b098:	0c 47       	mov	r7,	r12	;
    b09a:	12 c3       	clrc			
    b09c:	0c 10       	rrc	r12		;
    b09e:	12 c3       	clrc			
    b0a0:	0c 10       	rrc	r12		;
    b0a2:	12 c3       	clrc			
    b0a4:	0c 10       	rrc	r12		;
    b0a6:	12 c3       	clrc			
    b0a8:	0c 10       	rrc	r12		;
    b0aa:	81 4c 04 00 	mov	r12,	4(r1)	;
    b0ae:	0c 4d       	mov	r13,	r12	;
    b0b0:	0c 5c       	rla	r12		;
    b0b2:	0c 5c       	rla	r12		;
    b0b4:	0c 5c       	rla	r12		;
    b0b6:	0c 5c       	rla	r12		;
    b0b8:	0c 5c       	rla	r12		;
    b0ba:	0c 5c       	rla	r12		;
    b0bc:	0c 5c       	rla	r12		;
    b0be:	0c 5c       	rla	r12		;
    b0c0:	0c 5c       	rla	r12		;
    b0c2:	0c 5c       	rla	r12		;
    b0c4:	0c 5c       	rla	r12		;
    b0c6:	0c 5c       	rla	r12		;
    b0c8:	1c d1 04 00 	bis	4(r1),	r12	;
    b0cc:	12 c3       	clrc			
    b0ce:	0d 10       	rrc	r13		;
    b0d0:	12 c3       	clrc			
    b0d2:	0d 10       	rrc	r13		;
    b0d4:	12 c3       	clrc			
    b0d6:	0d 10       	rrc	r13		;
    b0d8:	12 c3       	clrc			
    b0da:	0d 10       	rrc	r13		;
    b0dc:	07 57       	rla	r7		;
    b0de:	07 57       	rla	r7		;
    b0e0:	07 57       	rla	r7		;
    b0e2:	07 57       	rla	r7		;
    b0e4:	07 57       	rla	r7		;
    b0e6:	07 57       	rla	r7		;
    b0e8:	07 57       	rla	r7		;
    b0ea:	07 57       	rla	r7		;
    b0ec:	07 57       	rla	r7		;
    b0ee:	07 57       	rla	r7		;
    b0f0:	07 57       	rla	r7		;
    b0f2:	07 57       	rla	r7		;
    b0f4:	0d d7       	bis	r7,	r13	;
    b0f6:	06 5d       	add	r13,	r6	;
    b0f8:	81 46 04 00 	mov	r6,	4(r1)	;
    b0fc:	0b 6c       	addc	r12,	r11	;
    b0fe:	81 4b 22 00 	mov	r11,	34(r1)	; 0x0022
    b102:	0a e6       	xor	r6,	r10	;
    b104:	08 eb       	xor	r11,	r8	;
    b106:	06 4a       	mov	r10,	r6	;
    b108:	12 c3       	clrc			
    b10a:	06 10       	rrc	r6		;
    b10c:	12 c3       	clrc			
    b10e:	06 10       	rrc	r6		;
    b110:	12 c3       	clrc			
    b112:	06 10       	rrc	r6		;
    b114:	12 c3       	clrc			
    b116:	06 10       	rrc	r6		;
    b118:	12 c3       	clrc			
    b11a:	06 10       	rrc	r6		;
    b11c:	12 c3       	clrc			
    b11e:	06 10       	rrc	r6		;
    b120:	12 c3       	clrc			
    b122:	06 10       	rrc	r6		;
    b124:	12 c3       	clrc			
    b126:	06 10       	rrc	r6		;
    b128:	07 48       	mov	r8,	r7	;
    b12a:	07 57       	rla	r7		;
    b12c:	07 57       	rla	r7		;
    b12e:	07 57       	rla	r7		;
    b130:	07 57       	rla	r7		;
    b132:	07 57       	rla	r7		;
    b134:	07 57       	rla	r7		;
    b136:	07 57       	rla	r7		;
    b138:	07 57       	rla	r7		;
    b13a:	06 d7       	bis	r7,	r6	;
    b13c:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    b140:	12 c3       	clrc			
    b142:	08 10       	rrc	r8		;
    b144:	12 c3       	clrc			
    b146:	08 10       	rrc	r8		;
    b148:	12 c3       	clrc			
    b14a:	08 10       	rrc	r8		;
    b14c:	12 c3       	clrc			
    b14e:	08 10       	rrc	r8		;
    b150:	12 c3       	clrc			
    b152:	08 10       	rrc	r8		;
    b154:	12 c3       	clrc			
    b156:	08 10       	rrc	r8		;
    b158:	12 c3       	clrc			
    b15a:	08 10       	rrc	r8		;
    b15c:	12 c3       	clrc			
    b15e:	08 10       	rrc	r8		;
    b160:	0a 5a       	rla	r10		;
    b162:	0a 5a       	rla	r10		;
    b164:	0a 5a       	rla	r10		;
    b166:	0a 5a       	rla	r10		;
    b168:	0a 5a       	rla	r10		;
    b16a:	0a 5a       	rla	r10		;
    b16c:	0a 5a       	rla	r10		;
    b16e:	0a 5a       	rla	r10		;
    b170:	08 da       	bis	r10,	r8	;
    b172:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    b176:	0e 58       	add	r8,	r14	;
    b178:	05 66       	addc	r6,	r5	;
    b17a:	0d ee       	xor	r14,	r13	;
    b17c:	0c e5       	xor	r5,	r12	;
    b17e:	08 4d       	mov	r13,	r8	;
    b180:	12 c3       	clrc			
    b182:	08 10       	rrc	r8		;
    b184:	12 c3       	clrc			
    b186:	08 10       	rrc	r8		;
    b188:	12 c3       	clrc			
    b18a:	08 10       	rrc	r8		;
    b18c:	12 c3       	clrc			
    b18e:	08 10       	rrc	r8		;
    b190:	12 c3       	clrc			
    b192:	08 10       	rrc	r8		;
    b194:	12 c3       	clrc			
    b196:	08 10       	rrc	r8		;
    b198:	12 c3       	clrc			
    b19a:	08 10       	rrc	r8		;
    b19c:	12 c3       	clrc			
    b19e:	08 10       	rrc	r8		;
    b1a0:	12 c3       	clrc			
    b1a2:	08 10       	rrc	r8		;
    b1a4:	0a 4c       	mov	r12,	r10	;
    b1a6:	0a 5a       	rla	r10		;
    b1a8:	0a 5a       	rla	r10		;
    b1aa:	0a 5a       	rla	r10		;
    b1ac:	0a 5a       	rla	r10		;
    b1ae:	0a 5a       	rla	r10		;
    b1b0:	0a 5a       	rla	r10		;
    b1b2:	0a 5a       	rla	r10		;
    b1b4:	0a d8       	bis	r8,	r10	;
    b1b6:	12 c3       	clrc			
    b1b8:	0c 10       	rrc	r12		;
    b1ba:	12 c3       	clrc			
    b1bc:	0c 10       	rrc	r12		;
    b1be:	12 c3       	clrc			
    b1c0:	0c 10       	rrc	r12		;
    b1c2:	12 c3       	clrc			
    b1c4:	0c 10       	rrc	r12		;
    b1c6:	12 c3       	clrc			
    b1c8:	0c 10       	rrc	r12		;
    b1ca:	12 c3       	clrc			
    b1cc:	0c 10       	rrc	r12		;
    b1ce:	12 c3       	clrc			
    b1d0:	0c 10       	rrc	r12		;
    b1d2:	12 c3       	clrc			
    b1d4:	0c 10       	rrc	r12		;
    b1d6:	12 c3       	clrc			
    b1d8:	0c 10       	rrc	r12		;
    b1da:	0d 5d       	rla	r13		;
    b1dc:	0d 5d       	rla	r13		;
    b1de:	0d 5d       	rla	r13		;
    b1e0:	0d 5d       	rla	r13		;
    b1e2:	0d 5d       	rla	r13		;
    b1e4:	0d 5d       	rla	r13		;
    b1e6:	0d 5d       	rla	r13		;
    b1e8:	0c dd       	bis	r13,	r12	;
    b1ea:	16 41 08 00 	mov	8(r1),	r6	;
    b1ee:	06 5c       	add	r12,	r6	;
    b1f0:	2d 41       	mov	@r1,	r13	;
    b1f2:	0d 6a       	addc	r10,	r13	;
    b1f4:	81 4d 00 00 	mov	r13,	0(r1)	;
    b1f8:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    b1fc:	08 ed       	xor	r13,	r8	;
    b1fe:	17 41 1e 00 	mov	30(r1),	r7	;0x0001e
    b202:	07 e6       	xor	r6,	r7	;
    b204:	0f 58       	add	r8,	r15	;
    b206:	04 67       	addc	r7,	r4	;
    b208:	0c ef       	xor	r15,	r12	;
    b20a:	0d 4a       	mov	r10,	r13	;
    b20c:	0d e4       	xor	r4,	r13	;
    b20e:	0b 4c       	mov	r12,	r11	;
    b210:	12 c3       	clrc			
    b212:	0b 10       	rrc	r11		;
    b214:	12 c3       	clrc			
    b216:	0b 10       	rrc	r11		;
    b218:	12 c3       	clrc			
    b21a:	0b 10       	rrc	r11		;
    b21c:	12 c3       	clrc			
    b21e:	0b 10       	rrc	r11		;
    b220:	0a 4d       	mov	r13,	r10	;
    b222:	0a 5a       	rla	r10		;
    b224:	0a 5a       	rla	r10		;
    b226:	0a 5a       	rla	r10		;
    b228:	0a 5a       	rla	r10		;
    b22a:	0a 5a       	rla	r10		;
    b22c:	0a 5a       	rla	r10		;
    b22e:	0a 5a       	rla	r10		;
    b230:	0a 5a       	rla	r10		;
    b232:	0a 5a       	rla	r10		;
    b234:	0a 5a       	rla	r10		;
    b236:	0a 5a       	rla	r10		;
    b238:	0a 5a       	rla	r10		;
    b23a:	0b da       	bis	r10,	r11	;
    b23c:	0a 4d       	mov	r13,	r10	;
    b23e:	12 c3       	clrc			
    b240:	0a 10       	rrc	r10		;
    b242:	12 c3       	clrc			
    b244:	0a 10       	rrc	r10		;
    b246:	12 c3       	clrc			
    b248:	0a 10       	rrc	r10		;
    b24a:	12 c3       	clrc			
    b24c:	0a 10       	rrc	r10		;
    b24e:	0c 5c       	rla	r12		;
    b250:	0c 5c       	rla	r12		;
    b252:	0c 5c       	rla	r12		;
    b254:	0c 5c       	rla	r12		;
    b256:	0c 5c       	rla	r12		;
    b258:	0c 5c       	rla	r12		;
    b25a:	0c 5c       	rla	r12		;
    b25c:	0c 5c       	rla	r12		;
    b25e:	0c 5c       	rla	r12		;
    b260:	0c 5c       	rla	r12		;
    b262:	0c 5c       	rla	r12		;
    b264:	0c 5c       	rla	r12		;
    b266:	0c da       	bis	r10,	r12	;
    b268:	06 5c       	add	r12,	r6	;
    b26a:	81 46 08 00 	mov	r6,	8(r1)	;
    b26e:	2a 41       	mov	@r1,	r10	;
    b270:	0a 6b       	addc	r11,	r10	;
    b272:	81 4a 00 00 	mov	r10,	0(r1)	;
    b276:	08 e6       	xor	r6,	r8	;
    b278:	07 ea       	xor	r10,	r7	;
    b27a:	0a 48       	mov	r8,	r10	;
    b27c:	12 c3       	clrc			
    b27e:	0a 10       	rrc	r10		;
    b280:	12 c3       	clrc			
    b282:	0a 10       	rrc	r10		;
    b284:	12 c3       	clrc			
    b286:	0a 10       	rrc	r10		;
    b288:	12 c3       	clrc			
    b28a:	0a 10       	rrc	r10		;
    b28c:	12 c3       	clrc			
    b28e:	0a 10       	rrc	r10		;
    b290:	12 c3       	clrc			
    b292:	0a 10       	rrc	r10		;
    b294:	12 c3       	clrc			
    b296:	0a 10       	rrc	r10		;
    b298:	12 c3       	clrc			
    b29a:	0a 10       	rrc	r10		;
    b29c:	0d 47       	mov	r7,	r13	;
    b29e:	0d 5d       	rla	r13		;
    b2a0:	0d 5d       	rla	r13		;
    b2a2:	0d 5d       	rla	r13		;
    b2a4:	0d 5d       	rla	r13		;
    b2a6:	0d 5d       	rla	r13		;
    b2a8:	0d 5d       	rla	r13		;
    b2aa:	0d 5d       	rla	r13		;
    b2ac:	0d 5d       	rla	r13		;
    b2ae:	0a dd       	bis	r13,	r10	;
    b2b0:	81 4a 24 00 	mov	r10,	36(r1)	; 0x0024
    b2b4:	12 c3       	clrc			
    b2b6:	07 10       	rrc	r7		;
    b2b8:	12 c3       	clrc			
    b2ba:	07 10       	rrc	r7		;
    b2bc:	12 c3       	clrc			
    b2be:	07 10       	rrc	r7		;
    b2c0:	12 c3       	clrc			
    b2c2:	07 10       	rrc	r7		;
    b2c4:	12 c3       	clrc			
    b2c6:	07 10       	rrc	r7		;
    b2c8:	12 c3       	clrc			
    b2ca:	07 10       	rrc	r7		;
    b2cc:	12 c3       	clrc			
    b2ce:	07 10       	rrc	r7		;
    b2d0:	12 c3       	clrc			
    b2d2:	07 10       	rrc	r7		;
    b2d4:	08 58       	rla	r8		;
    b2d6:	08 58       	rla	r8		;
    b2d8:	08 58       	rla	r8		;
    b2da:	08 58       	rla	r8		;
    b2dc:	08 58       	rla	r8		;
    b2de:	08 58       	rla	r8		;
    b2e0:	08 58       	rla	r8		;
    b2e2:	08 58       	rla	r8		;
    b2e4:	07 d8       	bis	r8,	r7	;
    b2e6:	81 47 1e 00 	mov	r7,	30(r1)	; 0x001e
    b2ea:	0f 57       	add	r7,	r15	;
    b2ec:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    b2f0:	0a 64       	addc	r4,	r10	;
    b2f2:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    b2f6:	0c ef       	xor	r15,	r12	;
    b2f8:	0b ea       	xor	r10,	r11	;
    b2fa:	0f 4c       	mov	r12,	r15	;
    b2fc:	12 c3       	clrc			
    b2fe:	0f 10       	rrc	r15		;
    b300:	12 c3       	clrc			
    b302:	0f 10       	rrc	r15		;
    b304:	12 c3       	clrc			
    b306:	0f 10       	rrc	r15		;
    b308:	12 c3       	clrc			
    b30a:	0f 10       	rrc	r15		;
    b30c:	12 c3       	clrc			
    b30e:	0f 10       	rrc	r15		;
    b310:	12 c3       	clrc			
    b312:	0f 10       	rrc	r15		;
    b314:	12 c3       	clrc			
    b316:	0f 10       	rrc	r15		;
    b318:	12 c3       	clrc			
    b31a:	0f 10       	rrc	r15		;
    b31c:	12 c3       	clrc			
    b31e:	0f 10       	rrc	r15		;
    b320:	0d 4b       	mov	r11,	r13	;
    b322:	0d 5d       	rla	r13		;
    b324:	0d 5d       	rla	r13		;
    b326:	0d 5d       	rla	r13		;
    b328:	0d 5d       	rla	r13		;
    b32a:	0d 5d       	rla	r13		;
    b32c:	0d 5d       	rla	r13		;
    b32e:	0d 5d       	rla	r13		;
    b330:	0f dd       	bis	r13,	r15	;
    b332:	81 4f 3a 00 	mov	r15,	58(r1)	; 0x003a
    b336:	12 c3       	clrc			
    b338:	0b 10       	rrc	r11		;
    b33a:	12 c3       	clrc			
    b33c:	0b 10       	rrc	r11		;
    b33e:	12 c3       	clrc			
    b340:	0b 10       	rrc	r11		;
    b342:	12 c3       	clrc			
    b344:	0b 10       	rrc	r11		;
    b346:	12 c3       	clrc			
    b348:	0b 10       	rrc	r11		;
    b34a:	12 c3       	clrc			
    b34c:	0b 10       	rrc	r11		;
    b34e:	12 c3       	clrc			
    b350:	0b 10       	rrc	r11		;
    b352:	12 c3       	clrc			
    b354:	0b 10       	rrc	r11		;
    b356:	12 c3       	clrc			
    b358:	0b 10       	rrc	r11		;
    b35a:	0c 5c       	rla	r12		;
    b35c:	0c 5c       	rla	r12		;
    b35e:	0c 5c       	rla	r12		;
    b360:	0c 5c       	rla	r12		;
    b362:	0c 5c       	rla	r12		;
    b364:	0c 5c       	rla	r12		;
    b366:	0c 5c       	rla	r12		;
    b368:	0b dc       	bis	r12,	r11	;
    b36a:	81 4b 2c 00 	mov	r11,	44(r1)	; 0x002c
    b36e:	1f 41 26 00 	mov	38(r1),	r15	;0x00026
    b372:	1f 51 0a 00 	add	10(r1),	r15	;0x0000a
    b376:	17 41 36 00 	mov	54(r1),	r7	;0x00036
    b37a:	17 61 1a 00 	addc	26(r1),	r7	;0x0001a
    b37e:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    b382:	0a e7       	xor	r7,	r10	;
    b384:	16 41 02 00 	mov	2(r1),	r6	;
    b388:	06 ef       	xor	r15,	r6	;
    b38a:	0e 5a       	add	r10,	r14	;
    b38c:	05 66       	addc	r6,	r5	;
    b38e:	1d 41 26 00 	mov	38(r1),	r13	;0x00026
    b392:	0d ee       	xor	r14,	r13	;
    b394:	18 41 36 00 	mov	54(r1),	r8	;0x00036
    b398:	08 e5       	xor	r5,	r8	;
    b39a:	04 4d       	mov	r13,	r4	;
    b39c:	12 c3       	clrc			
    b39e:	04 10       	rrc	r4		;
    b3a0:	12 c3       	clrc			
    b3a2:	04 10       	rrc	r4		;
    b3a4:	12 c3       	clrc			
    b3a6:	04 10       	rrc	r4		;
    b3a8:	12 c3       	clrc			
    b3aa:	04 10       	rrc	r4		;
    b3ac:	0c 48       	mov	r8,	r12	;
    b3ae:	0c 5c       	rla	r12		;
    b3b0:	0c 5c       	rla	r12		;
    b3b2:	0c 5c       	rla	r12		;
    b3b4:	0c 5c       	rla	r12		;
    b3b6:	0c 5c       	rla	r12		;
    b3b8:	0c 5c       	rla	r12		;
    b3ba:	0c 5c       	rla	r12		;
    b3bc:	0c 5c       	rla	r12		;
    b3be:	0c 5c       	rla	r12		;
    b3c0:	0c 5c       	rla	r12		;
    b3c2:	0c 5c       	rla	r12		;
    b3c4:	0c 5c       	rla	r12		;
    b3c6:	0c d4       	bis	r4,	r12	;
    b3c8:	12 c3       	clrc			
    b3ca:	08 10       	rrc	r8		;
    b3cc:	12 c3       	clrc			
    b3ce:	08 10       	rrc	r8		;
    b3d0:	12 c3       	clrc			
    b3d2:	08 10       	rrc	r8		;
    b3d4:	12 c3       	clrc			
    b3d6:	08 10       	rrc	r8		;
    b3d8:	0d 5d       	rla	r13		;
    b3da:	0d 5d       	rla	r13		;
    b3dc:	0d 5d       	rla	r13		;
    b3de:	0d 5d       	rla	r13		;
    b3e0:	0d 5d       	rla	r13		;
    b3e2:	0d 5d       	rla	r13		;
    b3e4:	0d 5d       	rla	r13		;
    b3e6:	0d 5d       	rla	r13		;
    b3e8:	0d 5d       	rla	r13		;
    b3ea:	0d 5d       	rla	r13		;
    b3ec:	0d 5d       	rla	r13		;
    b3ee:	0d 5d       	rla	r13		;
    b3f0:	08 dd       	bis	r13,	r8	;
    b3f2:	0f 58       	add	r8,	r15	;
    b3f4:	81 4f 02 00 	mov	r15,	2(r1)	;
    b3f8:	07 6c       	addc	r12,	r7	;
    b3fa:	81 47 1a 00 	mov	r7,	26(r1)	; 0x001a
    b3fe:	0a ef       	xor	r15,	r10	;
    b400:	06 e7       	xor	r7,	r6	;
    b402:	0f 4a       	mov	r10,	r15	;
    b404:	12 c3       	clrc			
    b406:	0f 10       	rrc	r15		;
    b408:	12 c3       	clrc			
    b40a:	0f 10       	rrc	r15		;
    b40c:	12 c3       	clrc			
    b40e:	0f 10       	rrc	r15		;
    b410:	12 c3       	clrc			
    b412:	0f 10       	rrc	r15		;
    b414:	12 c3       	clrc			
    b416:	0f 10       	rrc	r15		;
    b418:	12 c3       	clrc			
    b41a:	0f 10       	rrc	r15		;
    b41c:	12 c3       	clrc			
    b41e:	0f 10       	rrc	r15		;
    b420:	12 c3       	clrc			
    b422:	0f 10       	rrc	r15		;
    b424:	0d 46       	mov	r6,	r13	;
    b426:	0d 5d       	rla	r13		;
    b428:	0d 5d       	rla	r13		;
    b42a:	0d 5d       	rla	r13		;
    b42c:	0d 5d       	rla	r13		;
    b42e:	0d 5d       	rla	r13		;
    b430:	0d 5d       	rla	r13		;
    b432:	0d 5d       	rla	r13		;
    b434:	0d 5d       	rla	r13		;
    b436:	0f dd       	bis	r13,	r15	;
    b438:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    b43c:	12 c3       	clrc			
    b43e:	06 10       	rrc	r6		;
    b440:	12 c3       	clrc			
    b442:	06 10       	rrc	r6		;
    b444:	12 c3       	clrc			
    b446:	06 10       	rrc	r6		;
    b448:	12 c3       	clrc			
    b44a:	06 10       	rrc	r6		;
    b44c:	12 c3       	clrc			
    b44e:	06 10       	rrc	r6		;
    b450:	12 c3       	clrc			
    b452:	06 10       	rrc	r6		;
    b454:	12 c3       	clrc			
    b456:	06 10       	rrc	r6		;
    b458:	12 c3       	clrc			
    b45a:	06 10       	rrc	r6		;
    b45c:	0a 5a       	rla	r10		;
    b45e:	0a 5a       	rla	r10		;
    b460:	0a 5a       	rla	r10		;
    b462:	0a 5a       	rla	r10		;
    b464:	0a 5a       	rla	r10		;
    b466:	0a 5a       	rla	r10		;
    b468:	0a 5a       	rla	r10		;
    b46a:	0a 5a       	rla	r10		;
    b46c:	06 da       	bis	r10,	r6	;
    b46e:	81 46 0a 00 	mov	r6,	10(r1)	; 0x000a
    b472:	0e 56       	add	r6,	r14	;
    b474:	81 4e 26 00 	mov	r14,	38(r1)	; 0x0026
    b478:	05 6f       	addc	r15,	r5	;
    b47a:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    b47e:	08 ee       	xor	r14,	r8	;
    b480:	0c e5       	xor	r5,	r12	;
    b482:	0e 48       	mov	r8,	r14	;
    b484:	12 c3       	clrc			
    b486:	0e 10       	rrc	r14		;
    b488:	12 c3       	clrc			
    b48a:	0e 10       	rrc	r14		;
    b48c:	12 c3       	clrc			
    b48e:	0e 10       	rrc	r14		;
    b490:	12 c3       	clrc			
    b492:	0e 10       	rrc	r14		;
    b494:	12 c3       	clrc			
    b496:	0e 10       	rrc	r14		;
    b498:	12 c3       	clrc			
    b49a:	0e 10       	rrc	r14		;
    b49c:	12 c3       	clrc			
    b49e:	0e 10       	rrc	r14		;
    b4a0:	12 c3       	clrc			
    b4a2:	0e 10       	rrc	r14		;
    b4a4:	12 c3       	clrc			
    b4a6:	0e 10       	rrc	r14		;
    b4a8:	0d 4c       	mov	r12,	r13	;
    b4aa:	0d 5d       	rla	r13		;
    b4ac:	0d 5d       	rla	r13		;
    b4ae:	0d 5d       	rla	r13		;
    b4b0:	0d 5d       	rla	r13		;
    b4b2:	0d 5d       	rla	r13		;
    b4b4:	0d 5d       	rla	r13		;
    b4b6:	0d 5d       	rla	r13		;
    b4b8:	0e dd       	bis	r13,	r14	;
    b4ba:	81 4e 3c 00 	mov	r14,	60(r1)	; 0x003c
    b4be:	12 c3       	clrc			
    b4c0:	0c 10       	rrc	r12		;
    b4c2:	12 c3       	clrc			
    b4c4:	0c 10       	rrc	r12		;
    b4c6:	12 c3       	clrc			
    b4c8:	0c 10       	rrc	r12		;
    b4ca:	12 c3       	clrc			
    b4cc:	0c 10       	rrc	r12		;
    b4ce:	12 c3       	clrc			
    b4d0:	0c 10       	rrc	r12		;
    b4d2:	12 c3       	clrc			
    b4d4:	0c 10       	rrc	r12		;
    b4d6:	12 c3       	clrc			
    b4d8:	0c 10       	rrc	r12		;
    b4da:	12 c3       	clrc			
    b4dc:	0c 10       	rrc	r12		;
    b4de:	12 c3       	clrc			
    b4e0:	0c 10       	rrc	r12		;
    b4e2:	08 58       	rla	r8		;
    b4e4:	08 58       	rla	r8		;
    b4e6:	08 58       	rla	r8		;
    b4e8:	08 58       	rla	r8		;
    b4ea:	08 58       	rla	r8		;
    b4ec:	08 58       	rla	r8		;
    b4ee:	08 58       	rla	r8		;
    b4f0:	0c d8       	bis	r8,	r12	;
    b4f2:	81 4c 2a 00 	mov	r12,	42(r1)	; 0x002a
    b4f6:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    b4fa:	1e 51 06 00 	add	6(r1),	r14	;
    b4fe:	1a 41 3e 00 	mov	62(r1),	r10	;0x0003e
    b502:	1a 61 18 00 	addc	24(r1),	r10	;0x00018
    b506:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    b50a:	07 ea       	xor	r10,	r7	;
    b50c:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    b510:	08 ee       	xor	r14,	r8	;
    b512:	1f 41 2e 00 	mov	46(r1),	r15	;0x0002e
    b516:	0f 57       	add	r7,	r15	;
    b518:	14 41 34 00 	mov	52(r1),	r4	;0x00034
    b51c:	04 68       	addc	r8,	r4	;
    b51e:	16 41 16 00 	mov	22(r1),	r6	;0x00016
    b522:	06 ef       	xor	r15,	r6	;
    b524:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    b528:	0c e4       	xor	r4,	r12	;
    b52a:	05 46       	mov	r6,	r5	;
    b52c:	12 c3       	clrc			
    b52e:	05 10       	rrc	r5		;
    b530:	12 c3       	clrc			
    b532:	05 10       	rrc	r5		;
    b534:	12 c3       	clrc			
    b536:	05 10       	rrc	r5		;
    b538:	12 c3       	clrc			
    b53a:	05 10       	rrc	r5		;
    b53c:	0d 4c       	mov	r12,	r13	;
    b53e:	0d 5d       	rla	r13		;
    b540:	0d 5d       	rla	r13		;
    b542:	0d 5d       	rla	r13		;
    b544:	0d 5d       	rla	r13		;
    b546:	0d 5d       	rla	r13		;
    b548:	0d 5d       	rla	r13		;
    b54a:	0d 5d       	rla	r13		;
    b54c:	0d 5d       	rla	r13		;
    b54e:	0d 5d       	rla	r13		;
    b550:	0d 5d       	rla	r13		;
    b552:	0d 5d       	rla	r13		;
    b554:	0d 5d       	rla	r13		;
    b556:	0d d5       	bis	r5,	r13	;
    b558:	12 c3       	clrc			
    b55a:	0c 10       	rrc	r12		;
    b55c:	12 c3       	clrc			
    b55e:	0c 10       	rrc	r12		;
    b560:	12 c3       	clrc			
    b562:	0c 10       	rrc	r12		;
    b564:	12 c3       	clrc			
    b566:	0c 10       	rrc	r12		;
    b568:	06 56       	rla	r6		;
    b56a:	06 56       	rla	r6		;
    b56c:	06 56       	rla	r6		;
    b56e:	06 56       	rla	r6		;
    b570:	06 56       	rla	r6		;
    b572:	06 56       	rla	r6		;
    b574:	06 56       	rla	r6		;
    b576:	06 56       	rla	r6		;
    b578:	06 56       	rla	r6		;
    b57a:	06 56       	rla	r6		;
    b57c:	06 56       	rla	r6		;
    b57e:	06 56       	rla	r6		;
    b580:	0c d6       	bis	r6,	r12	;
    b582:	0e 5c       	add	r12,	r14	;
    b584:	81 4e 06 00 	mov	r14,	6(r1)	;
    b588:	0a 6d       	addc	r13,	r10	;
    b58a:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    b58e:	07 ee       	xor	r14,	r7	;
    b590:	08 ea       	xor	r10,	r8	;
    b592:	0a 47       	mov	r7,	r10	;
    b594:	12 c3       	clrc			
    b596:	0a 10       	rrc	r10		;
    b598:	12 c3       	clrc			
    b59a:	0a 10       	rrc	r10		;
    b59c:	12 c3       	clrc			
    b59e:	0a 10       	rrc	r10		;
    b5a0:	12 c3       	clrc			
    b5a2:	0a 10       	rrc	r10		;
    b5a4:	12 c3       	clrc			
    b5a6:	0a 10       	rrc	r10		;
    b5a8:	12 c3       	clrc			
    b5aa:	0a 10       	rrc	r10		;
    b5ac:	12 c3       	clrc			
    b5ae:	0a 10       	rrc	r10		;
    b5b0:	12 c3       	clrc			
    b5b2:	0a 10       	rrc	r10		;
    b5b4:	0e 48       	mov	r8,	r14	;
    b5b6:	0e 5e       	rla	r14		;
    b5b8:	0e 5e       	rla	r14		;
    b5ba:	0e 5e       	rla	r14		;
    b5bc:	0e 5e       	rla	r14		;
    b5be:	0e 5e       	rla	r14		;
    b5c0:	0e 5e       	rla	r14		;
    b5c2:	0e 5e       	rla	r14		;
    b5c4:	0e 5e       	rla	r14		;
    b5c6:	0a de       	bis	r14,	r10	;
    b5c8:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    b5cc:	12 c3       	clrc			
    b5ce:	08 10       	rrc	r8		;
    b5d0:	12 c3       	clrc			
    b5d2:	08 10       	rrc	r8		;
    b5d4:	12 c3       	clrc			
    b5d6:	08 10       	rrc	r8		;
    b5d8:	12 c3       	clrc			
    b5da:	08 10       	rrc	r8		;
    b5dc:	12 c3       	clrc			
    b5de:	08 10       	rrc	r8		;
    b5e0:	12 c3       	clrc			
    b5e2:	08 10       	rrc	r8		;
    b5e4:	12 c3       	clrc			
    b5e6:	08 10       	rrc	r8		;
    b5e8:	12 c3       	clrc			
    b5ea:	08 10       	rrc	r8		;
    b5ec:	07 57       	rla	r7		;
    b5ee:	07 57       	rla	r7		;
    b5f0:	07 57       	rla	r7		;
    b5f2:	07 57       	rla	r7		;
    b5f4:	07 57       	rla	r7		;
    b5f6:	07 57       	rla	r7		;
    b5f8:	07 57       	rla	r7		;
    b5fa:	07 57       	rla	r7		;
    b5fc:	08 d7       	bis	r7,	r8	;
    b5fe:	81 48 0c 00 	mov	r8,	12(r1)	; 0x000c
    b602:	0f 58       	add	r8,	r15	;
    b604:	04 6a       	addc	r10,	r4	;
    b606:	0c ef       	xor	r15,	r12	;
    b608:	0d e4       	xor	r4,	r13	;
    b60a:	0a 4c       	mov	r12,	r10	;
    b60c:	12 c3       	clrc			
    b60e:	0a 10       	rrc	r10		;
    b610:	12 c3       	clrc			
    b612:	0a 10       	rrc	r10		;
    b614:	12 c3       	clrc			
    b616:	0a 10       	rrc	r10		;
    b618:	12 c3       	clrc			
    b61a:	0a 10       	rrc	r10		;
    b61c:	12 c3       	clrc			
    b61e:	0a 10       	rrc	r10		;
    b620:	12 c3       	clrc			
    b622:	0a 10       	rrc	r10		;
    b624:	12 c3       	clrc			
    b626:	0a 10       	rrc	r10		;
    b628:	12 c3       	clrc			
    b62a:	0a 10       	rrc	r10		;
    b62c:	12 c3       	clrc			
    b62e:	0a 10       	rrc	r10		;
    b630:	0e 4d       	mov	r13,	r14	;
    b632:	0e 5e       	rla	r14		;
    b634:	0e 5e       	rla	r14		;
    b636:	0e 5e       	rla	r14		;
    b638:	0e 5e       	rla	r14		;
    b63a:	0e 5e       	rla	r14		;
    b63c:	0e 5e       	rla	r14		;
    b63e:	0e 5e       	rla	r14		;
    b640:	0a de       	bis	r14,	r10	;
    b642:	81 4a 28 00 	mov	r10,	40(r1)	; 0x0028
    b646:	12 c3       	clrc			
    b648:	0d 10       	rrc	r13		;
    b64a:	12 c3       	clrc			
    b64c:	0d 10       	rrc	r13		;
    b64e:	12 c3       	clrc			
    b650:	0d 10       	rrc	r13		;
    b652:	12 c3       	clrc			
    b654:	0d 10       	rrc	r13		;
    b656:	12 c3       	clrc			
    b658:	0d 10       	rrc	r13		;
    b65a:	12 c3       	clrc			
    b65c:	0d 10       	rrc	r13		;
    b65e:	12 c3       	clrc			
    b660:	0d 10       	rrc	r13		;
    b662:	12 c3       	clrc			
    b664:	0d 10       	rrc	r13		;
    b666:	12 c3       	clrc			
    b668:	0d 10       	rrc	r13		;
    b66a:	0c 5c       	rla	r12		;
    b66c:	0c 5c       	rla	r12		;
    b66e:	0c 5c       	rla	r12		;
    b670:	0c 5c       	rla	r12		;
    b672:	0c 5c       	rla	r12		;
    b674:	0c 5c       	rla	r12		;
    b676:	0c 5c       	rla	r12		;
    b678:	0d dc       	bis	r12,	r13	;
    b67a:	81 4d 2e 00 	mov	r13,	46(r1)	; 0x002e
    b67e:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    b682:	16 51 04 00 	add	4(r1),	r6	;
    b686:	1b 41 32 00 	mov	50(r1),	r11	;0x00032
    b68a:	1b 61 22 00 	addc	34(r1),	r11	;0x00022
    b68e:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    b692:	0a eb       	xor	r11,	r10	;
    b694:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    b698:	0c e6       	xor	r6,	r12	;
    b69a:	1e 41 20 00 	mov	32(r1),	r14	;0x00020
    b69e:	0e 5a       	add	r10,	r14	;
    b6a0:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    b6a4:	05 6c       	addc	r12,	r5	;
    b6a6:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    b6aa:	0d ee       	xor	r14,	r13	;
    b6ac:	17 41 32 00 	mov	50(r1),	r7	;0x00032
    b6b0:	07 e5       	xor	r5,	r7	;
    b6b2:	08 4d       	mov	r13,	r8	;
    b6b4:	12 c3       	clrc			
    b6b6:	08 10       	rrc	r8		;
    b6b8:	12 c3       	clrc			
    b6ba:	08 10       	rrc	r8		;
    b6bc:	12 c3       	clrc			
    b6be:	08 10       	rrc	r8		;
    b6c0:	12 c3       	clrc			
    b6c2:	08 10       	rrc	r8		;
    b6c4:	81 48 04 00 	mov	r8,	4(r1)	;
    b6c8:	08 47       	mov	r7,	r8	;
    b6ca:	08 58       	rla	r8		;
    b6cc:	08 58       	rla	r8		;
    b6ce:	08 58       	rla	r8		;
    b6d0:	08 58       	rla	r8		;
    b6d2:	08 58       	rla	r8		;
    b6d4:	08 58       	rla	r8		;
    b6d6:	08 58       	rla	r8		;
    b6d8:	08 58       	rla	r8		;
    b6da:	08 58       	rla	r8		;
    b6dc:	08 58       	rla	r8		;
    b6de:	08 58       	rla	r8		;
    b6e0:	08 58       	rla	r8		;
    b6e2:	18 d1 04 00 	bis	4(r1),	r8	;
    b6e6:	12 c3       	clrc			
    b6e8:	07 10       	rrc	r7		;
    b6ea:	12 c3       	clrc			
    b6ec:	07 10       	rrc	r7		;
    b6ee:	12 c3       	clrc			
    b6f0:	07 10       	rrc	r7		;
    b6f2:	12 c3       	clrc			
    b6f4:	07 10       	rrc	r7		;
    b6f6:	0d 5d       	rla	r13		;
    b6f8:	0d 5d       	rla	r13		;
    b6fa:	0d 5d       	rla	r13		;
    b6fc:	0d 5d       	rla	r13		;
    b6fe:	0d 5d       	rla	r13		;
    b700:	0d 5d       	rla	r13		;
    b702:	0d 5d       	rla	r13		;
    b704:	0d 5d       	rla	r13		;
    b706:	0d 5d       	rla	r13		;
    b708:	0d 5d       	rla	r13		;
    b70a:	0d 5d       	rla	r13		;
    b70c:	0d 5d       	rla	r13		;
    b70e:	07 dd       	bis	r13,	r7	;
    b710:	06 57       	add	r7,	r6	;
    b712:	81 46 04 00 	mov	r6,	4(r1)	;
    b716:	0b 68       	addc	r8,	r11	;
    b718:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010
    b71c:	0a e6       	xor	r6,	r10	;
    b71e:	0c eb       	xor	r11,	r12	;
    b720:	06 4a       	mov	r10,	r6	;
    b722:	12 c3       	clrc			
    b724:	06 10       	rrc	r6		;
    b726:	12 c3       	clrc			
    b728:	06 10       	rrc	r6		;
    b72a:	12 c3       	clrc			
    b72c:	06 10       	rrc	r6		;
    b72e:	12 c3       	clrc			
    b730:	06 10       	rrc	r6		;
    b732:	12 c3       	clrc			
    b734:	06 10       	rrc	r6		;
    b736:	12 c3       	clrc			
    b738:	06 10       	rrc	r6		;
    b73a:	12 c3       	clrc			
    b73c:	06 10       	rrc	r6		;
    b73e:	12 c3       	clrc			
    b740:	06 10       	rrc	r6		;
    b742:	0d 4c       	mov	r12,	r13	;
    b744:	0d 5d       	rla	r13		;
    b746:	0d 5d       	rla	r13		;
    b748:	0d 5d       	rla	r13		;
    b74a:	0d 5d       	rla	r13		;
    b74c:	0d 5d       	rla	r13		;
    b74e:	0d 5d       	rla	r13		;
    b750:	0d 5d       	rla	r13		;
    b752:	0d 5d       	rla	r13		;
    b754:	06 dd       	bis	r13,	r6	;
    b756:	12 c3       	clrc			
    b758:	0c 10       	rrc	r12		;
    b75a:	12 c3       	clrc			
    b75c:	0c 10       	rrc	r12		;
    b75e:	12 c3       	clrc			
    b760:	0c 10       	rrc	r12		;
    b762:	12 c3       	clrc			
    b764:	0c 10       	rrc	r12		;
    b766:	12 c3       	clrc			
    b768:	0c 10       	rrc	r12		;
    b76a:	12 c3       	clrc			
    b76c:	0c 10       	rrc	r12		;
    b76e:	12 c3       	clrc			
    b770:	0c 10       	rrc	r12		;
    b772:	12 c3       	clrc			
    b774:	0c 10       	rrc	r12		;
    b776:	0a 5a       	rla	r10		;
    b778:	0a 5a       	rla	r10		;
    b77a:	0a 5a       	rla	r10		;
    b77c:	0a 5a       	rla	r10		;
    b77e:	0a 5a       	rla	r10		;
    b780:	0a 5a       	rla	r10		;
    b782:	0a 5a       	rla	r10		;
    b784:	0a 5a       	rla	r10		;
    b786:	0c da       	bis	r10,	r12	;
    b788:	0b 4e       	mov	r14,	r11	;
    b78a:	0b 5c       	add	r12,	r11	;
    b78c:	05 66       	addc	r6,	r5	;
    b78e:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    b792:	07 eb       	xor	r11,	r7	;
    b794:	08 e5       	xor	r5,	r8	;
    b796:	0e 47       	mov	r7,	r14	;
    b798:	12 c3       	clrc			
    b79a:	0e 10       	rrc	r14		;
    b79c:	12 c3       	clrc			
    b79e:	0e 10       	rrc	r14		;
    b7a0:	12 c3       	clrc			
    b7a2:	0e 10       	rrc	r14		;
    b7a4:	12 c3       	clrc			
    b7a6:	0e 10       	rrc	r14		;
    b7a8:	12 c3       	clrc			
    b7aa:	0e 10       	rrc	r14		;
    b7ac:	12 c3       	clrc			
    b7ae:	0e 10       	rrc	r14		;
    b7b0:	12 c3       	clrc			
    b7b2:	0e 10       	rrc	r14		;
    b7b4:	12 c3       	clrc			
    b7b6:	0e 10       	rrc	r14		;
    b7b8:	12 c3       	clrc			
    b7ba:	0e 10       	rrc	r14		;
    b7bc:	0d 48       	mov	r8,	r13	;
    b7be:	0d 5d       	rla	r13		;
    b7c0:	0d 5d       	rla	r13		;
    b7c2:	0d 5d       	rla	r13		;
    b7c4:	0d 5d       	rla	r13		;
    b7c6:	0d 5d       	rla	r13		;
    b7c8:	0d 5d       	rla	r13		;
    b7ca:	0d 5d       	rla	r13		;
    b7cc:	0e dd       	bis	r13,	r14	;
    b7ce:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
    b7d2:	12 c3       	clrc			
    b7d4:	08 10       	rrc	r8		;
    b7d6:	12 c3       	clrc			
    b7d8:	08 10       	rrc	r8		;
    b7da:	12 c3       	clrc			
    b7dc:	08 10       	rrc	r8		;
    b7de:	12 c3       	clrc			
    b7e0:	08 10       	rrc	r8		;
    b7e2:	12 c3       	clrc			
    b7e4:	08 10       	rrc	r8		;
    b7e6:	12 c3       	clrc			
    b7e8:	08 10       	rrc	r8		;
    b7ea:	12 c3       	clrc			
    b7ec:	08 10       	rrc	r8		;
    b7ee:	12 c3       	clrc			
    b7f0:	08 10       	rrc	r8		;
    b7f2:	12 c3       	clrc			
    b7f4:	08 10       	rrc	r8		;
    b7f6:	07 57       	rla	r7		;
    b7f8:	07 57       	rla	r7		;
    b7fa:	07 57       	rla	r7		;
    b7fc:	07 57       	rla	r7		;
    b7fe:	07 57       	rla	r7		;
    b800:	07 57       	rla	r7		;
    b802:	07 57       	rla	r7		;
    b804:	08 d7       	bis	r7,	r8	;
    b806:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    b80a:	1a 41 08 00 	mov	8(r1),	r10	;
    b80e:	1a 51 2a 00 	add	42(r1),	r10	;0x0002a
    b812:	25 41       	mov	@r1,	r5	;
    b814:	15 61 3c 00 	addc	60(r1),	r5	;0x0003c
    b818:	06 e5       	xor	r5,	r6	;
    b81a:	0c ea       	xor	r10,	r12	;
    b81c:	0f 56       	add	r6,	r15	;
    b81e:	04 6c       	addc	r12,	r4	;
    b820:	1e 41 2a 00 	mov	42(r1),	r14	;0x0002a
    b824:	0e ef       	xor	r15,	r14	;
    b826:	18 41 3c 00 	mov	60(r1),	r8	;0x0003c
    b82a:	08 e4       	xor	r4,	r8	;
    b82c:	07 4e       	mov	r14,	r7	;
    b82e:	12 c3       	clrc			
    b830:	07 10       	rrc	r7		;
    b832:	12 c3       	clrc			
    b834:	07 10       	rrc	r7		;
    b836:	12 c3       	clrc			
    b838:	07 10       	rrc	r7		;
    b83a:	12 c3       	clrc			
    b83c:	07 10       	rrc	r7		;
    b83e:	0d 48       	mov	r8,	r13	;
    b840:	0d 5d       	rla	r13		;
    b842:	0d 5d       	rla	r13		;
    b844:	0d 5d       	rla	r13		;
    b846:	0d 5d       	rla	r13		;
    b848:	0d 5d       	rla	r13		;
    b84a:	0d 5d       	rla	r13		;
    b84c:	0d 5d       	rla	r13		;
    b84e:	0d 5d       	rla	r13		;
    b850:	0d 5d       	rla	r13		;
    b852:	0d 5d       	rla	r13		;
    b854:	0d 5d       	rla	r13		;
    b856:	0d 5d       	rla	r13		;
    b858:	07 dd       	bis	r13,	r7	;
    b85a:	12 c3       	clrc			
    b85c:	08 10       	rrc	r8		;
    b85e:	12 c3       	clrc			
    b860:	08 10       	rrc	r8		;
    b862:	12 c3       	clrc			
    b864:	08 10       	rrc	r8		;
    b866:	12 c3       	clrc			
    b868:	08 10       	rrc	r8		;
    b86a:	0e 5e       	rla	r14		;
    b86c:	0e 5e       	rla	r14		;
    b86e:	0e 5e       	rla	r14		;
    b870:	0e 5e       	rla	r14		;
    b872:	0e 5e       	rla	r14		;
    b874:	0e 5e       	rla	r14		;
    b876:	0e 5e       	rla	r14		;
    b878:	0e 5e       	rla	r14		;
    b87a:	0e 5e       	rla	r14		;
    b87c:	0e 5e       	rla	r14		;
    b87e:	0e 5e       	rla	r14		;
    b880:	0e 5e       	rla	r14		;
    b882:	08 de       	bis	r14,	r8	;
    b884:	0a 58       	add	r8,	r10	;
    b886:	81 4a 42 00 	mov	r10,	66(r1)	; 0x0042
    b88a:	05 67       	addc	r7,	r5	;
    b88c:	81 45 44 00 	mov	r5,	68(r1)	; 0x0044
    b890:	91 41 42 00 	mov	66(r1),	88(r1)	;0x00042, 0x0058
    b894:	58 00 
    b896:	91 41 44 00 	mov	68(r1),	90(r1)	;0x00044, 0x005a
    b89a:	5a 00 
    b89c:	06 ea       	xor	r10,	r6	;
    b89e:	0c e5       	xor	r5,	r12	;
    b8a0:	0d 46       	mov	r6,	r13	;
    b8a2:	12 c3       	clrc			
    b8a4:	0d 10       	rrc	r13		;
    b8a6:	12 c3       	clrc			
    b8a8:	0d 10       	rrc	r13		;
    b8aa:	12 c3       	clrc			
    b8ac:	0d 10       	rrc	r13		;
    b8ae:	12 c3       	clrc			
    b8b0:	0d 10       	rrc	r13		;
    b8b2:	12 c3       	clrc			
    b8b4:	0d 10       	rrc	r13		;
    b8b6:	12 c3       	clrc			
    b8b8:	0d 10       	rrc	r13		;
    b8ba:	12 c3       	clrc			
    b8bc:	0d 10       	rrc	r13		;
    b8be:	12 c3       	clrc			
    b8c0:	0d 10       	rrc	r13		;
    b8c2:	0e 4c       	mov	r12,	r14	;
    b8c4:	0e 5e       	rla	r14		;
    b8c6:	0e 5e       	rla	r14		;
    b8c8:	0e 5e       	rla	r14		;
    b8ca:	0e 5e       	rla	r14		;
    b8cc:	0e 5e       	rla	r14		;
    b8ce:	0e 5e       	rla	r14		;
    b8d0:	0e 5e       	rla	r14		;
    b8d2:	0e 5e       	rla	r14		;
    b8d4:	0d de       	bis	r14,	r13	;
    b8d6:	12 c3       	clrc			
    b8d8:	0c 10       	rrc	r12		;
    b8da:	12 c3       	clrc			
    b8dc:	0c 10       	rrc	r12		;
    b8de:	12 c3       	clrc			
    b8e0:	0c 10       	rrc	r12		;
    b8e2:	12 c3       	clrc			
    b8e4:	0c 10       	rrc	r12		;
    b8e6:	12 c3       	clrc			
    b8e8:	0c 10       	rrc	r12		;
    b8ea:	12 c3       	clrc			
    b8ec:	0c 10       	rrc	r12		;
    b8ee:	12 c3       	clrc			
    b8f0:	0c 10       	rrc	r12		;
    b8f2:	12 c3       	clrc			
    b8f4:	0c 10       	rrc	r12		;
    b8f6:	06 56       	rla	r6		;
    b8f8:	06 56       	rla	r6		;
    b8fa:	06 56       	rla	r6		;
    b8fc:	06 56       	rla	r6		;
    b8fe:	06 56       	rla	r6		;
    b900:	06 56       	rla	r6		;
    b902:	06 56       	rla	r6		;
    b904:	06 56       	rla	r6		;
    b906:	0c d6       	bis	r6,	r12	;
    b908:	81 4c 94 00 	mov	r12,	148(r1)	; 0x0094
    b90c:	81 4d 96 00 	mov	r13,	150(r1)	; 0x0096
    b910:	0c 5f       	add	r15,	r12	;
    b912:	0d 64       	addc	r4,	r13	;
    b914:	81 4c 80 00 	mov	r12,	128(r1)	; 0x0080
    b918:	81 4d 82 00 	mov	r13,	130(r1)	; 0x0082
    b91c:	08 ec       	xor	r12,	r8	;
    b91e:	07 ed       	xor	r13,	r7	;
    b920:	05 48       	mov	r8,	r5	;
    b922:	12 c3       	clrc			
    b924:	05 10       	rrc	r5		;
    b926:	12 c3       	clrc			
    b928:	05 10       	rrc	r5		;
    b92a:	12 c3       	clrc			
    b92c:	05 10       	rrc	r5		;
    b92e:	12 c3       	clrc			
    b930:	05 10       	rrc	r5		;
    b932:	12 c3       	clrc			
    b934:	05 10       	rrc	r5		;
    b936:	12 c3       	clrc			
    b938:	05 10       	rrc	r5		;
    b93a:	12 c3       	clrc			
    b93c:	05 10       	rrc	r5		;
    b93e:	12 c3       	clrc			
    b940:	05 10       	rrc	r5		;
    b942:	12 c3       	clrc			
    b944:	05 10       	rrc	r5		;
    b946:	0a 47       	mov	r7,	r10	;
    b948:	0a 5a       	rla	r10		;
    b94a:	0a 5a       	rla	r10		;
    b94c:	0a 5a       	rla	r10		;
    b94e:	0a 5a       	rla	r10		;
    b950:	0a 5a       	rla	r10		;
    b952:	0a 5a       	rla	r10		;
    b954:	0a 5a       	rla	r10		;
    b956:	12 c3       	clrc			
    b958:	07 10       	rrc	r7		;
    b95a:	12 c3       	clrc			
    b95c:	07 10       	rrc	r7		;
    b95e:	12 c3       	clrc			
    b960:	07 10       	rrc	r7		;
    b962:	12 c3       	clrc			
    b964:	07 10       	rrc	r7		;
    b966:	12 c3       	clrc			
    b968:	07 10       	rrc	r7		;
    b96a:	12 c3       	clrc			
    b96c:	07 10       	rrc	r7		;
    b96e:	12 c3       	clrc			
    b970:	07 10       	rrc	r7		;
    b972:	12 c3       	clrc			
    b974:	07 10       	rrc	r7		;
    b976:	12 c3       	clrc			
    b978:	07 10       	rrc	r7		;
    b97a:	08 58       	rla	r8		;
    b97c:	08 58       	rla	r8		;
    b97e:	08 58       	rla	r8		;
    b980:	08 58       	rla	r8		;
    b982:	08 58       	rla	r8		;
    b984:	08 58       	rla	r8		;
    b986:	08 58       	rla	r8		;
    b988:	07 d8       	bis	r8,	r7	;
    b98a:	81 47 6c 00 	mov	r7,	108(r1)	; 0x006c
    b98e:	05 da       	bis	r10,	r5	;
    b990:	81 45 6e 00 	mov	r5,	110(r1)	; 0x006e
    b994:	1f 41 02 00 	mov	2(r1),	r15	;
    b998:	1f 51 2e 00 	add	46(r1),	r15	;0x0002e
    b99c:	17 41 1a 00 	mov	26(r1),	r7	;0x0001a
    b9a0:	17 61 28 00 	addc	40(r1),	r7	;0x00028
    b9a4:	1d 41 24 00 	mov	36(r1),	r13	;0x00024
    b9a8:	0d e7       	xor	r7,	r13	;
    b9aa:	18 41 1e 00 	mov	30(r1),	r8	;0x0001e
    b9ae:	08 ef       	xor	r15,	r8	;
    b9b0:	0e 4b       	mov	r11,	r14	;
    b9b2:	0e 5d       	add	r13,	r14	;
    b9b4:	15 41 20 00 	mov	32(r1),	r5	;0x00020
    b9b8:	05 68       	addc	r8,	r5	;
    b9ba:	1a 41 2e 00 	mov	46(r1),	r10	;0x0002e
    b9be:	0a ee       	xor	r14,	r10	;
    b9c0:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    b9c4:	06 e5       	xor	r5,	r6	;
    b9c6:	04 4a       	mov	r10,	r4	;
    b9c8:	12 c3       	clrc			
    b9ca:	04 10       	rrc	r4		;
    b9cc:	12 c3       	clrc			
    b9ce:	04 10       	rrc	r4		;
    b9d0:	12 c3       	clrc			
    b9d2:	04 10       	rrc	r4		;
    b9d4:	12 c3       	clrc			
    b9d6:	04 10       	rrc	r4		;
    b9d8:	0c 46       	mov	r6,	r12	;
    b9da:	0c 5c       	rla	r12		;
    b9dc:	0c 5c       	rla	r12		;
    b9de:	0c 5c       	rla	r12		;
    b9e0:	0c 5c       	rla	r12		;
    b9e2:	0c 5c       	rla	r12		;
    b9e4:	0c 5c       	rla	r12		;
    b9e6:	0c 5c       	rla	r12		;
    b9e8:	0c 5c       	rla	r12		;
    b9ea:	0c 5c       	rla	r12		;
    b9ec:	0c 5c       	rla	r12		;
    b9ee:	0c 5c       	rla	r12		;
    b9f0:	0c 5c       	rla	r12		;
    b9f2:	0c d4       	bis	r4,	r12	;
    b9f4:	12 c3       	clrc			
    b9f6:	06 10       	rrc	r6		;
    b9f8:	12 c3       	clrc			
    b9fa:	06 10       	rrc	r6		;
    b9fc:	12 c3       	clrc			
    b9fe:	06 10       	rrc	r6		;
    ba00:	12 c3       	clrc			
    ba02:	06 10       	rrc	r6		;
    ba04:	0a 5a       	rla	r10		;
    ba06:	0a 5a       	rla	r10		;
    ba08:	0a 5a       	rla	r10		;
    ba0a:	0a 5a       	rla	r10		;
    ba0c:	0a 5a       	rla	r10		;
    ba0e:	0a 5a       	rla	r10		;
    ba10:	0a 5a       	rla	r10		;
    ba12:	0a 5a       	rla	r10		;
    ba14:	0a 5a       	rla	r10		;
    ba16:	0a 5a       	rla	r10		;
    ba18:	0a 5a       	rla	r10		;
    ba1a:	0a 5a       	rla	r10		;
    ba1c:	06 da       	bis	r10,	r6	;
    ba1e:	0f 56       	add	r6,	r15	;
    ba20:	07 6c       	addc	r12,	r7	;
    ba22:	81 4f 5c 00 	mov	r15,	92(r1)	; 0x005c
    ba26:	81 47 5e 00 	mov	r7,	94(r1)	; 0x005e
    ba2a:	0f ed       	xor	r13,	r15	;
    ba2c:	08 e7       	xor	r7,	r8	;
    ba2e:	0d 4f       	mov	r15,	r13	;
    ba30:	12 c3       	clrc			
    ba32:	0d 10       	rrc	r13		;
    ba34:	12 c3       	clrc			
    ba36:	0d 10       	rrc	r13		;
    ba38:	12 c3       	clrc			
    ba3a:	0d 10       	rrc	r13		;
    ba3c:	12 c3       	clrc			
    ba3e:	0d 10       	rrc	r13		;
    ba40:	12 c3       	clrc			
    ba42:	0d 10       	rrc	r13		;
    ba44:	12 c3       	clrc			
    ba46:	0d 10       	rrc	r13		;
    ba48:	12 c3       	clrc			
    ba4a:	0d 10       	rrc	r13		;
    ba4c:	12 c3       	clrc			
    ba4e:	0d 10       	rrc	r13		;
    ba50:	04 48       	mov	r8,	r4	;
    ba52:	04 54       	rla	r4		;
    ba54:	04 54       	rla	r4		;
    ba56:	04 54       	rla	r4		;
    ba58:	04 54       	rla	r4		;
    ba5a:	04 54       	rla	r4		;
    ba5c:	04 54       	rla	r4		;
    ba5e:	04 54       	rla	r4		;
    ba60:	04 54       	rla	r4		;
    ba62:	04 dd       	bis	r13,	r4	;
    ba64:	12 c3       	clrc			
    ba66:	08 10       	rrc	r8		;
    ba68:	12 c3       	clrc			
    ba6a:	08 10       	rrc	r8		;
    ba6c:	12 c3       	clrc			
    ba6e:	08 10       	rrc	r8		;
    ba70:	12 c3       	clrc			
    ba72:	08 10       	rrc	r8		;
    ba74:	12 c3       	clrc			
    ba76:	08 10       	rrc	r8		;
    ba78:	12 c3       	clrc			
    ba7a:	08 10       	rrc	r8		;
    ba7c:	12 c3       	clrc			
    ba7e:	08 10       	rrc	r8		;
    ba80:	12 c3       	clrc			
    ba82:	08 10       	rrc	r8		;
    ba84:	0f 5f       	rla	r15		;
    ba86:	0f 5f       	rla	r15		;
    ba88:	0f 5f       	rla	r15		;
    ba8a:	0f 5f       	rla	r15		;
    ba8c:	0f 5f       	rla	r15		;
    ba8e:	0f 5f       	rla	r15		;
    ba90:	0f 5f       	rla	r15		;
    ba92:	0f 5f       	rla	r15		;
    ba94:	0f d8       	bis	r8,	r15	;
    ba96:	81 4f 88 00 	mov	r15,	136(r1)	; 0x0088
    ba9a:	81 44 8a 00 	mov	r4,	138(r1)	; 0x008a
    ba9e:	0f 5e       	add	r14,	r15	;
    baa0:	04 65       	addc	r5,	r4	;
    baa2:	81 4f 84 00 	mov	r15,	132(r1)	; 0x0084
    baa6:	81 44 86 00 	mov	r4,	134(r1)	; 0x0086
    baaa:	06 ef       	xor	r15,	r6	;
    baac:	0c e4       	xor	r4,	r12	;
    baae:	08 46       	mov	r6,	r8	;
    bab0:	12 c3       	clrc			
    bab2:	08 10       	rrc	r8		;
    bab4:	12 c3       	clrc			
    bab6:	08 10       	rrc	r8		;
    bab8:	12 c3       	clrc			
    baba:	08 10       	rrc	r8		;
    babc:	12 c3       	clrc			
    babe:	08 10       	rrc	r8		;
    bac0:	12 c3       	clrc			
    bac2:	08 10       	rrc	r8		;
    bac4:	12 c3       	clrc			
    bac6:	08 10       	rrc	r8		;
    bac8:	12 c3       	clrc			
    baca:	08 10       	rrc	r8		;
    bacc:	12 c3       	clrc			
    bace:	08 10       	rrc	r8		;
    bad0:	12 c3       	clrc			
    bad2:	08 10       	rrc	r8		;
    bad4:	07 4c       	mov	r12,	r7	;
    bad6:	07 57       	rla	r7		;
    bad8:	07 57       	rla	r7		;
    bada:	07 57       	rla	r7		;
    badc:	07 57       	rla	r7		;
    bade:	07 57       	rla	r7		;
    bae0:	07 57       	rla	r7		;
    bae2:	07 57       	rla	r7		;
    bae4:	12 c3       	clrc			
    bae6:	0c 10       	rrc	r12		;
    bae8:	12 c3       	clrc			
    baea:	0c 10       	rrc	r12		;
    baec:	12 c3       	clrc			
    baee:	0c 10       	rrc	r12		;
    baf0:	12 c3       	clrc			
    baf2:	0c 10       	rrc	r12		;
    baf4:	12 c3       	clrc			
    baf6:	0c 10       	rrc	r12		;
    baf8:	12 c3       	clrc			
    bafa:	0c 10       	rrc	r12		;
    bafc:	12 c3       	clrc			
    bafe:	0c 10       	rrc	r12		;
    bb00:	12 c3       	clrc			
    bb02:	0c 10       	rrc	r12		;
    bb04:	12 c3       	clrc			
    bb06:	0c 10       	rrc	r12		;
    bb08:	06 56       	rla	r6		;
    bb0a:	06 56       	rla	r6		;
    bb0c:	06 56       	rla	r6		;
    bb0e:	06 56       	rla	r6		;
    bb10:	06 56       	rla	r6		;
    bb12:	06 56       	rla	r6		;
    bb14:	06 56       	rla	r6		;
    bb16:	0c d6       	bis	r6,	r12	;
    bb18:	81 4c 70 00 	mov	r12,	112(r1)	; 0x0070
    bb1c:	08 d7       	bis	r7,	r8	;
    bb1e:	81 48 72 00 	mov	r8,	114(r1)	; 0x0072
    bb22:	1c 41 06 00 	mov	6(r1),	r12	;
    bb26:	1c 51 0e 00 	add	14(r1),	r12	;0x0000e
    bb2a:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    bb2e:	1a 61 12 00 	addc	18(r1),	r10	;0x00012
    bb32:	1b 41 1c 00 	mov	28(r1),	r11	;0x0001c
    bb36:	0b ea       	xor	r10,	r11	;
    bb38:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    bb3c:	06 ec       	xor	r12,	r6	;
    bb3e:	1f 41 14 00 	mov	20(r1),	r15	;0x00014
    bb42:	0f 5b       	add	r11,	r15	;
    bb44:	14 41 38 00 	mov	56(r1),	r4	;0x00038
    bb48:	04 66       	addc	r6,	r4	;
    bb4a:	18 41 0e 00 	mov	14(r1),	r8	;0x0000e
    bb4e:	08 ef       	xor	r15,	r8	;
    bb50:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    bb54:	0d e4       	xor	r4,	r13	;
    bb56:	0e 48       	mov	r8,	r14	;
    bb58:	12 c3       	clrc			
    bb5a:	0e 10       	rrc	r14		;
    bb5c:	12 c3       	clrc			
    bb5e:	0e 10       	rrc	r14		;
    bb60:	12 c3       	clrc			
    bb62:	0e 10       	rrc	r14		;
    bb64:	12 c3       	clrc			
    bb66:	0e 10       	rrc	r14		;
    bb68:	05 4d       	mov	r13,	r5	;
    bb6a:	05 55       	rla	r5		;
    bb6c:	05 55       	rla	r5		;
    bb6e:	05 55       	rla	r5		;
    bb70:	05 55       	rla	r5		;
    bb72:	05 55       	rla	r5		;
    bb74:	05 55       	rla	r5		;
    bb76:	05 55       	rla	r5		;
    bb78:	05 55       	rla	r5		;
    bb7a:	05 55       	rla	r5		;
    bb7c:	05 55       	rla	r5		;
    bb7e:	05 55       	rla	r5		;
    bb80:	05 55       	rla	r5		;
    bb82:	05 de       	bis	r14,	r5	;
    bb84:	12 c3       	clrc			
    bb86:	0d 10       	rrc	r13		;
    bb88:	12 c3       	clrc			
    bb8a:	0d 10       	rrc	r13		;
    bb8c:	12 c3       	clrc			
    bb8e:	0d 10       	rrc	r13		;
    bb90:	12 c3       	clrc			
    bb92:	0d 10       	rrc	r13		;
    bb94:	08 58       	rla	r8		;
    bb96:	08 58       	rla	r8		;
    bb98:	08 58       	rla	r8		;
    bb9a:	08 58       	rla	r8		;
    bb9c:	08 58       	rla	r8		;
    bb9e:	08 58       	rla	r8		;
    bba0:	08 58       	rla	r8		;
    bba2:	08 58       	rla	r8		;
    bba4:	08 58       	rla	r8		;
    bba6:	08 58       	rla	r8		;
    bba8:	08 58       	rla	r8		;
    bbaa:	08 58       	rla	r8		;
    bbac:	0d d8       	bis	r8,	r13	;
    bbae:	0c 5d       	add	r13,	r12	;
    bbb0:	0a 65       	addc	r5,	r10	;
    bbb2:	81 4c 60 00 	mov	r12,	96(r1)	; 0x0060
    bbb6:	81 4a 62 00 	mov	r10,	98(r1)	; 0x0062
    bbba:	0c eb       	xor	r11,	r12	;
    bbbc:	06 ea       	xor	r10,	r6	;
    bbbe:	0a 4c       	mov	r12,	r10	;
    bbc0:	12 c3       	clrc			
    bbc2:	0a 10       	rrc	r10		;
    bbc4:	12 c3       	clrc			
    bbc6:	0a 10       	rrc	r10		;
    bbc8:	12 c3       	clrc			
    bbca:	0a 10       	rrc	r10		;
    bbcc:	12 c3       	clrc			
    bbce:	0a 10       	rrc	r10		;
    bbd0:	12 c3       	clrc			
    bbd2:	0a 10       	rrc	r10		;
    bbd4:	12 c3       	clrc			
    bbd6:	0a 10       	rrc	r10		;
    bbd8:	12 c3       	clrc			
    bbda:	0a 10       	rrc	r10		;
    bbdc:	12 c3       	clrc			
    bbde:	0a 10       	rrc	r10		;
    bbe0:	0e 46       	mov	r6,	r14	;
    bbe2:	0e 5e       	rla	r14		;
    bbe4:	0e 5e       	rla	r14		;
    bbe6:	0e 5e       	rla	r14		;
    bbe8:	0e 5e       	rla	r14		;
    bbea:	0e 5e       	rla	r14		;
    bbec:	0e 5e       	rla	r14		;
    bbee:	0e 5e       	rla	r14		;
    bbf0:	0e 5e       	rla	r14		;
    bbf2:	0e da       	bis	r10,	r14	;
    bbf4:	12 c3       	clrc			
    bbf6:	06 10       	rrc	r6		;
    bbf8:	12 c3       	clrc			
    bbfa:	06 10       	rrc	r6		;
    bbfc:	12 c3       	clrc			
    bbfe:	06 10       	rrc	r6		;
    bc00:	12 c3       	clrc			
    bc02:	06 10       	rrc	r6		;
    bc04:	12 c3       	clrc			
    bc06:	06 10       	rrc	r6		;
    bc08:	12 c3       	clrc			
    bc0a:	06 10       	rrc	r6		;
    bc0c:	12 c3       	clrc			
    bc0e:	06 10       	rrc	r6		;
    bc10:	12 c3       	clrc			
    bc12:	06 10       	rrc	r6		;
    bc14:	0c 5c       	rla	r12		;
    bc16:	0c 5c       	rla	r12		;
    bc18:	0c 5c       	rla	r12		;
    bc1a:	0c 5c       	rla	r12		;
    bc1c:	0c 5c       	rla	r12		;
    bc1e:	0c 5c       	rla	r12		;
    bc20:	0c 5c       	rla	r12		;
    bc22:	0c 5c       	rla	r12		;
    bc24:	0c d6       	bis	r6,	r12	;
    bc26:	81 4c 8c 00 	mov	r12,	140(r1)	; 0x008c
    bc2a:	81 4e 8e 00 	mov	r14,	142(r1)	; 0x008e
    bc2e:	0c 5f       	add	r15,	r12	;
    bc30:	0e 64       	addc	r4,	r14	;
    bc32:	81 4c 78 00 	mov	r12,	120(r1)	; 0x0078
    bc36:	81 4e 7a 00 	mov	r14,	122(r1)	; 0x007a
    bc3a:	0d ec       	xor	r12,	r13	;
    bc3c:	05 ee       	xor	r14,	r5	;
    bc3e:	0b 4d       	mov	r13,	r11	;
    bc40:	12 c3       	clrc			
    bc42:	0b 10       	rrc	r11		;
    bc44:	12 c3       	clrc			
    bc46:	0b 10       	rrc	r11		;
    bc48:	12 c3       	clrc			
    bc4a:	0b 10       	rrc	r11		;
    bc4c:	12 c3       	clrc			
    bc4e:	0b 10       	rrc	r11		;
    bc50:	12 c3       	clrc			
    bc52:	0b 10       	rrc	r11		;
    bc54:	12 c3       	clrc			
    bc56:	0b 10       	rrc	r11		;
    bc58:	12 c3       	clrc			
    bc5a:	0b 10       	rrc	r11		;
    bc5c:	12 c3       	clrc			
    bc5e:	0b 10       	rrc	r11		;
    bc60:	12 c3       	clrc			
    bc62:	0b 10       	rrc	r11		;
    bc64:	07 45       	mov	r5,	r7	;
    bc66:	07 57       	rla	r7		;
    bc68:	07 57       	rla	r7		;
    bc6a:	07 57       	rla	r7		;
    bc6c:	07 57       	rla	r7		;
    bc6e:	07 57       	rla	r7		;
    bc70:	07 57       	rla	r7		;
    bc72:	07 57       	rla	r7		;
    bc74:	12 c3       	clrc			
    bc76:	05 10       	rrc	r5		;
    bc78:	12 c3       	clrc			
    bc7a:	05 10       	rrc	r5		;
    bc7c:	12 c3       	clrc			
    bc7e:	05 10       	rrc	r5		;
    bc80:	12 c3       	clrc			
    bc82:	05 10       	rrc	r5		;
    bc84:	12 c3       	clrc			
    bc86:	05 10       	rrc	r5		;
    bc88:	12 c3       	clrc			
    bc8a:	05 10       	rrc	r5		;
    bc8c:	12 c3       	clrc			
    bc8e:	05 10       	rrc	r5		;
    bc90:	12 c3       	clrc			
    bc92:	05 10       	rrc	r5		;
    bc94:	12 c3       	clrc			
    bc96:	05 10       	rrc	r5		;
    bc98:	0d 5d       	rla	r13		;
    bc9a:	0d 5d       	rla	r13		;
    bc9c:	0d 5d       	rla	r13		;
    bc9e:	0d 5d       	rla	r13		;
    bca0:	0d 5d       	rla	r13		;
    bca2:	0d 5d       	rla	r13		;
    bca4:	0d 5d       	rla	r13		;
    bca6:	05 dd       	bis	r13,	r5	;
    bca8:	81 45 74 00 	mov	r5,	116(r1)	; 0x0074
    bcac:	0b d7       	bis	r7,	r11	;
    bcae:	81 4b 76 00 	mov	r11,	118(r1)	; 0x0076
    bcb2:	16 41 2c 00 	mov	44(r1),	r6	;0x0002c
    bcb6:	16 51 04 00 	add	4(r1),	r6	;
    bcba:	1a 41 3a 00 	mov	58(r1),	r10	;0x0003a
    bcbe:	1a 61 10 00 	addc	16(r1),	r10	;0x00010
    bcc2:	04 4a       	mov	r10,	r4	;
    bcc4:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    bcc8:	0a e4       	xor	r4,	r10	;
    bcca:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    bcce:	08 e6       	xor	r6,	r8	;
    bcd0:	1e 41 26 00 	mov	38(r1),	r14	;0x00026
    bcd4:	0e 5a       	add	r10,	r14	;
    bcd6:	15 41 36 00 	mov	54(r1),	r5	;0x00036
    bcda:	05 68       	addc	r8,	r5	;
    bcdc:	1b 41 2c 00 	mov	44(r1),	r11	;0x0002c
    bce0:	0b ee       	xor	r14,	r11	;
    bce2:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    bce6:	0d e5       	xor	r5,	r13	;
    bce8:	0f 4b       	mov	r11,	r15	;
    bcea:	12 c3       	clrc			
    bcec:	0f 10       	rrc	r15		;
    bcee:	12 c3       	clrc			
    bcf0:	0f 10       	rrc	r15		;
    bcf2:	12 c3       	clrc			
    bcf4:	0f 10       	rrc	r15		;
    bcf6:	12 c3       	clrc			
    bcf8:	0f 10       	rrc	r15		;
    bcfa:	0c 4d       	mov	r13,	r12	;
    bcfc:	0c 5c       	rla	r12		;
    bcfe:	0c 5c       	rla	r12		;
    bd00:	0c 5c       	rla	r12		;
    bd02:	0c 5c       	rla	r12		;
    bd04:	0c 5c       	rla	r12		;
    bd06:	0c 5c       	rla	r12		;
    bd08:	0c 5c       	rla	r12		;
    bd0a:	0c 5c       	rla	r12		;
    bd0c:	0c 5c       	rla	r12		;
    bd0e:	0c 5c       	rla	r12		;
    bd10:	0c 5c       	rla	r12		;
    bd12:	0c 5c       	rla	r12		;
    bd14:	0c df       	bis	r15,	r12	;
    bd16:	12 c3       	clrc			
    bd18:	0d 10       	rrc	r13		;
    bd1a:	12 c3       	clrc			
    bd1c:	0d 10       	rrc	r13		;
    bd1e:	12 c3       	clrc			
    bd20:	0d 10       	rrc	r13		;
    bd22:	12 c3       	clrc			
    bd24:	0d 10       	rrc	r13		;
    bd26:	0b 5b       	rla	r11		;
    bd28:	0b 5b       	rla	r11		;
    bd2a:	0b 5b       	rla	r11		;
    bd2c:	0b 5b       	rla	r11		;
    bd2e:	0b 5b       	rla	r11		;
    bd30:	0b 5b       	rla	r11		;
    bd32:	0b 5b       	rla	r11		;
    bd34:	0b 5b       	rla	r11		;
    bd36:	0b 5b       	rla	r11		;
    bd38:	0b 5b       	rla	r11		;
    bd3a:	0b 5b       	rla	r11		;
    bd3c:	0b 5b       	rla	r11		;
    bd3e:	0d db       	bis	r11,	r13	;
    bd40:	06 5d       	add	r13,	r6	;
    bd42:	04 6c       	addc	r12,	r4	;
    bd44:	81 46 64 00 	mov	r6,	100(r1)	; 0x0064
    bd48:	81 44 66 00 	mov	r4,	102(r1)	; 0x0066
    bd4c:	06 ea       	xor	r10,	r6	;
    bd4e:	08 e4       	xor	r4,	r8	;
    bd50:	0a 46       	mov	r6,	r10	;
    bd52:	12 c3       	clrc			
    bd54:	0a 10       	rrc	r10		;
    bd56:	12 c3       	clrc			
    bd58:	0a 10       	rrc	r10		;
    bd5a:	12 c3       	clrc			
    bd5c:	0a 10       	rrc	r10		;
    bd5e:	12 c3       	clrc			
    bd60:	0a 10       	rrc	r10		;
    bd62:	12 c3       	clrc			
    bd64:	0a 10       	rrc	r10		;
    bd66:	12 c3       	clrc			
    bd68:	0a 10       	rrc	r10		;
    bd6a:	12 c3       	clrc			
    bd6c:	0a 10       	rrc	r10		;
    bd6e:	12 c3       	clrc			
    bd70:	0a 10       	rrc	r10		;
    bd72:	0f 48       	mov	r8,	r15	;
    bd74:	0f 5f       	rla	r15		;
    bd76:	0f 5f       	rla	r15		;
    bd78:	0f 5f       	rla	r15		;
    bd7a:	0f 5f       	rla	r15		;
    bd7c:	0f 5f       	rla	r15		;
    bd7e:	0f 5f       	rla	r15		;
    bd80:	0f 5f       	rla	r15		;
    bd82:	0f 5f       	rla	r15		;
    bd84:	0f da       	bis	r10,	r15	;
    bd86:	12 c3       	clrc			
    bd88:	08 10       	rrc	r8		;
    bd8a:	12 c3       	clrc			
    bd8c:	08 10       	rrc	r8		;
    bd8e:	12 c3       	clrc			
    bd90:	08 10       	rrc	r8		;
    bd92:	12 c3       	clrc			
    bd94:	08 10       	rrc	r8		;
    bd96:	12 c3       	clrc			
    bd98:	08 10       	rrc	r8		;
    bd9a:	12 c3       	clrc			
    bd9c:	08 10       	rrc	r8		;
    bd9e:	12 c3       	clrc			
    bda0:	08 10       	rrc	r8		;
    bda2:	12 c3       	clrc			
    bda4:	08 10       	rrc	r8		;
    bda6:	06 56       	rla	r6		;
    bda8:	06 56       	rla	r6		;
    bdaa:	06 56       	rla	r6		;
    bdac:	06 56       	rla	r6		;
    bdae:	06 56       	rla	r6		;
    bdb0:	06 56       	rla	r6		;
    bdb2:	06 56       	rla	r6		;
    bdb4:	06 56       	rla	r6		;
    bdb6:	08 d6       	bis	r6,	r8	;
    bdb8:	81 48 90 00 	mov	r8,	144(r1)	; 0x0090
    bdbc:	81 4f 92 00 	mov	r15,	146(r1)	; 0x0092
    bdc0:	08 5e       	add	r14,	r8	;
    bdc2:	05 6f       	addc	r15,	r5	;
    bdc4:	81 48 7c 00 	mov	r8,	124(r1)	; 0x007c
    bdc8:	81 45 7e 00 	mov	r5,	126(r1)	; 0x007e
    bdcc:	0d e8       	xor	r8,	r13	;
    bdce:	0c e5       	xor	r5,	r12	;
    bdd0:	07 4d       	mov	r13,	r7	;
    bdd2:	12 c3       	clrc			
    bdd4:	07 10       	rrc	r7		;
    bdd6:	12 c3       	clrc			
    bdd8:	07 10       	rrc	r7		;
    bdda:	12 c3       	clrc			
    bddc:	07 10       	rrc	r7		;
    bdde:	12 c3       	clrc			
    bde0:	07 10       	rrc	r7		;
    bde2:	12 c3       	clrc			
    bde4:	07 10       	rrc	r7		;
    bde6:	12 c3       	clrc			
    bde8:	07 10       	rrc	r7		;
    bdea:	12 c3       	clrc			
    bdec:	07 10       	rrc	r7		;
    bdee:	12 c3       	clrc			
    bdf0:	07 10       	rrc	r7		;
    bdf2:	12 c3       	clrc			
    bdf4:	07 10       	rrc	r7		;
    bdf6:	0a 4c       	mov	r12,	r10	;
    bdf8:	0a 5a       	rla	r10		;
    bdfa:	0a 5a       	rla	r10		;
    bdfc:	0a 5a       	rla	r10		;
    bdfe:	0a 5a       	rla	r10		;
    be00:	0a 5a       	rla	r10		;
    be02:	0a 5a       	rla	r10		;
    be04:	0a 5a       	rla	r10		;
    be06:	12 c3       	clrc			
    be08:	0c 10       	rrc	r12		;
    be0a:	12 c3       	clrc			
    be0c:	0c 10       	rrc	r12		;
    be0e:	12 c3       	clrc			
    be10:	0c 10       	rrc	r12		;
    be12:	12 c3       	clrc			
    be14:	0c 10       	rrc	r12		;
    be16:	12 c3       	clrc			
    be18:	0c 10       	rrc	r12		;
    be1a:	12 c3       	clrc			
    be1c:	0c 10       	rrc	r12		;
    be1e:	12 c3       	clrc			
    be20:	0c 10       	rrc	r12		;
    be22:	12 c3       	clrc			
    be24:	0c 10       	rrc	r12		;
    be26:	12 c3       	clrc			
    be28:	0c 10       	rrc	r12		;
    be2a:	0d 5d       	rla	r13		;
    be2c:	0d 5d       	rla	r13		;
    be2e:	0d 5d       	rla	r13		;
    be30:	0d 5d       	rla	r13		;
    be32:	0d 5d       	rla	r13		;
    be34:	0d 5d       	rla	r13		;
    be36:	0d 5d       	rla	r13		;
    be38:	0c dd       	bis	r13,	r12	;
    be3a:	81 4c 68 00 	mov	r12,	104(r1)	; 0x0068
    be3e:	07 da       	bis	r10,	r7	;
    be40:	81 47 6a 00 	mov	r7,	106(r1)	; 0x006a
    be44:	0c 41       	mov	r1,	r12	;
    be46:	3c 50 58 00 	add	#88,	r12	;#0x0058
    be4a:	1e 41 42 00 	mov	66(r1),	r14	;0x00042
    be4e:	1f 41 44 00 	mov	68(r1),	r15	;0x00044
    be52:	1d 41 4e 00 	mov	78(r1),	r13	;0x0004e
    be56:	1a 41 4a 00 	mov	74(r1),	r10	;0x0004a
    be5a:	03 3c       	jmp	$+8      	;abs 0xbe62

0000be5c <.L24>:
    be5c:	2e 4c       	mov	@r12,	r14	;
    be5e:	1f 4c 02 00 	mov	2(r12),	r15	;

0000be62 <.L13>:
    be62:	07 4e       	mov	r14,	r7	;
    be64:	08 4f       	mov	r15,	r8	;
    be66:	37 5d       	add	@r13+,	r7	;
    be68:	38 6d       	addc	@r13+,	r8	;
    be6a:	8c 47 00 00 	mov	r7,	0(r12)	;
    be6e:	8c 48 02 00 	mov	r8,	2(r12)	;
    be72:	2c 52       	add	#4,	r12	;r2 As==10
    be74:	0c 9a       	cmp	r10,	r12	;
    be76:	f2 23       	jnz	$-26     	;abs 0xbe5c
    be78:	81 4e 42 00 	mov	r14,	66(r1)	; 0x0042
    be7c:	81 4f 44 00 	mov	r15,	68(r1)	; 0x0044
    be80:	18 41 40 00 	mov	64(r1),	r8	;0x00040
    be84:	1c 48 30 00 	mov	48(r8),	r12	;0x00030
    be88:	1c 53       	inc	r12		;
    be8a:	1d 48 32 00 	mov	50(r8),	r13	;0x00032
    be8e:	0d 63       	adc	r13		;
    be90:	88 4c 30 00 	mov	r12,	48(r8)	; 0x0030
    be94:	88 4d 32 00 	mov	r13,	50(r8)	; 0x0032
    be98:	0c dd       	bis	r13,	r12	;
    be9a:	0c 93       	cmp	#0,	r12	;r3 As==00
    be9c:	04 20       	jnz	$+10     	;abs 0xbea6
    be9e:	98 53 34 00 	inc	52(r8)		;
    bea2:	88 63 36 00 	adc	54(r8)		;

0000bea6 <.L14>:
    bea6:	1d 41 46 00 	mov	70(r1),	r13	;0x00046
    beaa:	3d 50 40 00 	add	#64,	r13	;#0x0040
    beae:	81 9d 46 00 	cmp	r13,	70(r1)	; 0x0046
    beb2:	1c 2c       	jc	$+58     	;abs 0xbeec
    beb4:	91 91 4c 00 	cmp	76(r1),	70(r1)	;0x0004c, 0x0046
    beb8:	46 00 
    beba:	18 2c       	jc	$+50     	;abs 0xbeec
    bebc:	1c 41 46 00 	mov	70(r1),	r12	;0x00046
    bec0:	1c 51 52 00 	add	82(r1),	r12	;0x00052
    bec4:	1e 41 54 00 	mov	84(r1),	r14	;0x00054
    bec8:	1e 51 46 00 	add	70(r1),	r14	;0x00046
    becc:	1f 41 50 00 	mov	80(r1),	r15	;0x00050
    bed0:	1a 41 4a 00 	mov	74(r1),	r10	;0x0004a
    bed4:	18 41 56 00 	mov	86(r1),	r8	;0x00056
    bed8:	02 3c       	jmp	$+6      	;abs 0xbede

0000beda <.L19>:
    beda:	0c 98       	cmp	r8,	r12	;
    bedc:	07 24       	jz	$+16     	;abs 0xbeec

0000bede <.L18>:
    bede:	77 4c       	mov.b	@r12+,	r7	;
    bee0:	77 ef       	xor.b	@r15+,	r7	;
    bee2:	ce 47 00 00 	mov.b	r7,	0(r14)	;
    bee6:	1e 53       	inc	r14		;
    bee8:	0f 9a       	cmp	r10,	r15	;
    beea:	f7 23       	jnz	$-16     	;abs 0xbeda

0000beec <.L17>:
    beec:	1d 91 4c 00 	cmp	76(r1),	r13	;0x0004c
    bef0:	04 2c       	jc	$+10     	;abs 0xbefa
    bef2:	81 4d 46 00 	mov	r13,	70(r1)	; 0x0046
    bef6:	30 40 7a 43 	br	#0x437a		;

0000befa <.L9>:
    befa:	31 50 98 00 	add	#152,	r1	;#0x0098
    befe:	34 41       	pop	r4		;
    bf00:	35 41       	pop	r5		;
    bf02:	36 41       	pop	r6		;
    bf04:	37 41       	pop	r7		;
    bf06:	38 41       	pop	r8		;
    bf08:	3a 41       	pop	r10		;
    bf0a:	30 41       	ret			

0000bf0c <benchmark_main>:
    bf0c:	0a 12       	push	r10		;
    bf0e:	04 12       	push	r4		;
    bf10:	31 80 6e 01 	sub	#366,	r1	;#0x016e
    bf14:	b1 40 00 01 	mov	#256,	14(r1)	;#0x0100, 0x000e
    bf18:	0e 00 
    bf1a:	b1 40 02 03 	mov	#770,	16(r1)	;#0x0302, 0x0010
    bf1e:	10 00 
    bf20:	b1 40 04 05 	mov	#1284,	18(r1)	;#0x0504, 0x0012
    bf24:	12 00 
    bf26:	b1 40 06 07 	mov	#1798,	20(r1)	;#0x0706, 0x0014
    bf2a:	14 00 
    bf2c:	b1 40 08 09 	mov	#2312,	22(r1)	;#0x0908, 0x0016
    bf30:	16 00 
    bf32:	b1 40 0a 0b 	mov	#2826,	24(r1)	;#0x0b0a, 0x0018
    bf36:	18 00 
    bf38:	b1 40 0c 0d 	mov	#3340,	26(r1)	;#0x0d0c, 0x001a
    bf3c:	1a 00 
    bf3e:	b1 40 0e 0f 	mov	#3854,	28(r1)	;#0x0f0e, 0x001c
    bf42:	1c 00 
    bf44:	b1 40 10 11 	mov	#4368,	30(r1)	;#0x1110, 0x001e
    bf48:	1e 00 
    bf4a:	b1 40 12 13 	mov	#4882,	32(r1)	;#0x1312, 0x0020
    bf4e:	20 00 
    bf50:	b1 40 14 15 	mov	#5396,	34(r1)	;#0x1514, 0x0022
    bf54:	22 00 
    bf56:	b1 40 16 17 	mov	#5910,	36(r1)	;#0x1716, 0x0024
    bf5a:	24 00 
    bf5c:	b1 40 18 19 	mov	#6424,	38(r1)	;#0x1918, 0x0026
    bf60:	26 00 
    bf62:	b1 40 1a 1b 	mov	#6938,	40(r1)	;#0x1b1a, 0x0028
    bf66:	28 00 
    bf68:	b1 40 1c 1d 	mov	#7452,	42(r1)	;#0x1d1c, 0x002a
    bf6c:	2a 00 
    bf6e:	b1 40 1e 1f 	mov	#7966,	44(r1)	;#0x1f1e, 0x002c
    bf72:	2c 00 
    bf74:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    bf78:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    bf7c:	81 43 06 00 	mov	#0,	6(r1)	;r3 As==00
    bf80:	b1 40 00 4a 	mov	#18944,	8(r1)	;#0x4a00
    bf84:	08 00 
    bf86:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    bf8a:	81 43 0c 00 	mov	#0,	12(r1)	;r3 As==00, 0x000c
    bf8e:	0a 41       	mov	r1,	r10	;
    bf90:	3a 50 6e 00 	add	#110,	r10	;#0x006e
    bf94:	04 41       	mov	r1,	r4	;
    bf96:	34 50 6e 01 	add	#366,	r4	;#0x016e

0000bf9a <.L26>:
    bf9a:	b0 12 3e c0 	call	#-16322	;#0xc03e
    bf9e:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    bfa2:	1a 53       	inc	r10		;
    bfa4:	04 9a       	cmp	r10,	r4	;
    bfa6:	f9 23       	jnz	$-12     	;abs 0xbf9a
    bfa8:	0c 41       	mov	r1,	r12	;
    bfaa:	3c 50 6e 00 	add	#110,	r12	;#0x006e
    bfae:	b0 12 24 40 	call	#16420		;#0x4024
    bfb2:	0c 41       	mov	r1,	r12	;
    bfb4:	3c 50 ee 00 	add	#238,	r12	;#0x00ee
    bfb8:	b0 12 24 40 	call	#16420		;#0x4024
    bfbc:	3f 40 00 01 	mov	#256,	r15	;#0x0100
    bfc0:	0e 41       	mov	r1,	r14	;
    bfc2:	3e 50 6e 00 	add	#110,	r14	;#0x006e
    bfc6:	0d 4e       	mov	r14,	r13	;
    bfc8:	0c 41       	mov	r1,	r12	;
    bfca:	3c 50 2e 00 	add	#46,	r12	;#0x002e
    bfce:	b0 12 3a 43 	call	#17210		;#0x433a
    bfd2:	0c 41       	mov	r1,	r12	;
    bfd4:	3c 50 6e 00 	add	#110,	r12	;#0x006e
    bfd8:	b0 12 24 40 	call	#16420		;#0x4024
    bfdc:	0c 41       	mov	r1,	r12	;
    bfde:	3c 50 ee 00 	add	#238,	r12	;#0x00ee
    bfe2:	b0 12 24 40 	call	#16420		;#0x4024
    bfe6:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    bfea:	5f 43       	mov.b	#1,	r15	;r3 As==01
    bfec:	0e 41       	mov	r1,	r14	;
    bfee:	2e 53       	incd	r14		;
    bff0:	0d 41       	mov	r1,	r13	;
    bff2:	3d 50 0e 00 	add	#14,	r13	;#0x000e
    bff6:	0c 41       	mov	r1,	r12	;
    bff8:	3c 50 2e 00 	add	#46,	r12	;#0x002e
    bffc:	b0 12 56 40 	call	#16470		;#0x4056
    c000:	3f 40 00 01 	mov	#256,	r15	;#0x0100
    c004:	0e 41       	mov	r1,	r14	;
    c006:	3e 50 6e 00 	add	#110,	r14	;#0x006e
    c00a:	0d 4e       	mov	r14,	r13	;
    c00c:	0c 41       	mov	r1,	r12	;
    c00e:	3c 50 2e 00 	add	#46,	r12	;#0x002e
    c012:	b0 12 3a 43 	call	#17210		;#0x433a
    c016:	0c 41       	mov	r1,	r12	;
    c018:	3c 50 6e 00 	add	#110,	r12	;#0x006e
    c01c:	b0 12 24 40 	call	#16420		;#0x4024
    c020:	0c 41       	mov	r1,	r12	;
    c022:	3c 50 ee 00 	add	#238,	r12	;#0x00ee
    c026:	b0 12 24 40 	call	#16420		;#0x4024
    c02a:	4c 43       	clr.b	r12		;
    c02c:	31 50 6e 01 	add	#366,	r1	;#0x016e
    c030:	34 41       	pop	r4		;
    c032:	3a 41       	pop	r10		;
    c034:	30 41       	ret			

0000c036 <main>:
    c036:	b0 12 0c bf 	call	#-16628	;#0xbf0c
    c03a:	4c 43       	clr.b	r12		;
    c03c:	30 41       	ret			

0000c03e <getchar_uart>:
    c03e:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    c042:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    c046:	30 41       	ret			

0000c048 <putchar_uart>:
    c048:	82 4c 06 00 	mov	r12,	&0x0006	;
    c04c:	82 4d 08 00 	mov	r13,	&0x0008	;
    c050:	30 41       	ret			

