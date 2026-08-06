Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 6a 57 	call	#22378		;#0x576a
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

00004034 <print_hash>:
    4034:	0a 12       	push	r10		;
    4036:	08 12       	push	r8		;
    4038:	0a 4c       	mov	r12,	r10	;
    403a:	08 4c       	mov	r12,	r8	;
    403c:	38 50 10 00 	add	#16,	r8	;#0x0010

00004040 <.L2>:
    4040:	7c 4a       	mov.b	@r10+,	r12	;
    4042:	b0 12 7c 57 	call	#22396		;#0x577c
    4046:	0a 98       	cmp	r8,	r10	;
    4048:	fb 23       	jnz	$-8      	;abs 0x4040
    404a:	4c 43       	clr.b	r12		;
    404c:	b0 12 7c 57 	call	#22396		;#0x577c
    4050:	38 41       	pop	r8		;
    4052:	3a 41       	pop	r10		;
    4054:	30 41       	ret			

00004056 <benchmark_main>:
    4056:	0a 12       	push	r10		;
    4058:	04 12       	push	r4		;
    405a:	31 80 16 02 	sub	#534,	r1	;#0x0216
    405e:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4062:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    4066:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    406a:	81 43 06 00 	mov	#0,	6(r1)	;r3 As==00
    406e:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00
    4072:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    4076:	81 43 0c 00 	mov	#0,	12(r1)	;r3 As==00, 0x000c
    407a:	81 43 0e 00 	mov	#0,	14(r1)	;r3 As==00, 0x000e
    407e:	7e 40 e6 00 	mov.b	#230,	r14	;#0x00e6
    4082:	4d 43       	clr.b	r13		;
    4084:	0c 41       	mov	r1,	r12	;
    4086:	3c 50 30 00 	add	#48,	r12	;#0x0030
    408a:	b0 12 98 57 	call	#22424		;#0x5798
    408e:	b1 40 85 d6 	mov	#-10619,16(r1)	;#0xd685, 0x0010
    4092:	10 00 
    4094:	b1 40 be 78 	mov	#30910,	18(r1)	;#0x78be, 0x0012
    4098:	12 00 
    409a:	b1 40 57 55 	mov	#21847,	20(r1)	;#0x5557, 0x0014
    409e:	14 00 
    40a0:	b1 40 6d 33 	mov	#13165,	22(r1)	;#0x336d, 0x0016
    40a4:	16 00 
    40a6:	b1 40 7f 44 	mov	#17535,	24(r1)	;#0x447f, 0x0018
    40aa:	18 00 
    40ac:	b1 40 52 fe 	mov	#-430,	26(r1)	;#0xfe52, 0x001a
    40b0:	1a 00 
    40b2:	b1 40 42 d5 	mov	#-10942,28(r1)	;#0xd542, 0x001c
    40b6:	1c 00 
    40b8:	b1 40 06 a8 	mov	#-22522,30(r1)	;#0xa806, 0x001e
    40bc:	1e 00 
    40be:	b1 40 01 03 	mov	#769,	32(r1)	;#0x0301, 0x0020
    40c2:	20 00 
    40c4:	b1 40 80 8a 	mov	#-30080,34(r1)	;#0x8a80, 0x0022
    40c8:	22 00 
    40ca:	b1 40 fb 0d 	mov	#3579,	36(r1)	;#0x0dfb, 0x0024
    40ce:	24 00 
    40d0:	b1 40 b2 fd 	mov	#-590,	38(r1)	;#0xfdb2, 0x0026
    40d4:	26 00 
    40d6:	b1 40 4a bf 	mov	#-16566,40(r1)	;#0xbf4a, 0x0028
    40da:	28 00 
    40dc:	b1 40 f6 af 	mov	#-20490,42(r1)	;#0xaff6, 0x002a
    40e0:	2a 00 
    40e2:	b1 40 41 49 	mov	#18753,	44(r1)	;#0x4941, 0x002c
    40e6:	2c 00 
    40e8:	b1 40 f5 1b 	mov	#7157,	46(r1)	;#0x1bf5, 0x002e
    40ec:	2e 00 
    40ee:	0a 41       	mov	r1,	r10	;
    40f0:	3a 50 16 01 	add	#278,	r10	;#0x0116
    40f4:	04 41       	mov	r1,	r4	;
    40f6:	34 50 16 02 	add	#534,	r4	;#0x0216

000040fa <.L6>:
    40fa:	b0 12 72 57 	call	#22386		;#0x5772
    40fe:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    4102:	1a 53       	inc	r10		;
    4104:	0a 94       	cmp	r4,	r10	;
    4106:	f9 23       	jnz	$-12     	;abs 0x40fa
    4108:	0d 41       	mov	r1,	r13	;
    410a:	3d 50 10 00 	add	#16,	r13	;#0x0010
    410e:	0c 41       	mov	r1,	r12	;
    4110:	3c 50 30 00 	add	#48,	r12	;#0x0030
    4114:	b0 12 14 4f 	call	#20244		;#0x4f14
    4118:	0c 41       	mov	r1,	r12	;
    411a:	3c 50 16 01 	add	#278,	r12	;#0x0116
    411e:	b0 12 aa 57 	call	#22442		;#0x57aa
    4122:	0e 4c       	mov	r12,	r14	;
    4124:	0d 41       	mov	r1,	r13	;
    4126:	3d 50 16 01 	add	#278,	r13	;#0x0116
    412a:	0c 41       	mov	r1,	r12	;
    412c:	3c 50 30 00 	add	#48,	r12	;#0x0030
    4130:	b0 12 40 51 	call	#20800		;#0x5140
    4134:	0d 41       	mov	r1,	r13	;
    4136:	0c 41       	mov	r1,	r12	;
    4138:	3c 50 30 00 	add	#48,	r12	;#0x0030
    413c:	b0 12 fc 51 	call	#20988		;#0x51fc
    4140:	0c 41       	mov	r1,	r12	;
    4142:	b0 12 34 40 	call	#16436		;#0x4034
    4146:	4c 43       	clr.b	r12		;
    4148:	4d 43       	clr.b	r13		;
    414a:	31 50 16 02 	add	#534,	r1	;#0x0216
    414e:	34 41       	pop	r4		;
    4150:	3a 41       	pop	r10		;
    4152:	30 41       	ret			

00004154 <poly1305_blocks>:
    4154:	21 83       	decd	r1		;
    4156:	91 41 02 00 	mov	2(r1),	0(r1)	;
    415a:	00 00 
    415c:	0a 12       	push	r10		;
    415e:	08 12       	push	r8		;
    4160:	07 12       	push	r7		;
    4162:	06 12       	push	r6		;
    4164:	05 12       	push	r5		;
    4166:	04 12       	push	r4		;
    4168:	31 80 74 00 	sub	#116,	r1	;#0x0074
    416c:	81 4c 32 00 	mov	r12,	50(r1)	; 0x0032
    4170:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    4174:	81 4f 82 00 	mov	r15,	130(r1)	; 0x0082
    4178:	91 4c 14 00 	mov	20(r12),90(r1)	;0x00014, 0x005a
    417c:	5a 00 
    417e:	91 4c 16 00 	mov	22(r12),92(r1)	;0x00016, 0x005c
    4182:	5c 00 
    4184:	06 4c       	mov	r12,	r6	;
    4186:	1c 4c 18 00 	mov	24(r12),r12	;0x00018
    418a:	1d 46 1a 00 	mov	26(r6),	r13	;0x0001a
    418e:	08 46       	mov	r6,	r8	;
    4190:	16 46 1c 00 	mov	28(r6),	r6	;0x0001c
    4194:	17 48 1e 00 	mov	30(r8),	r7	;0x0001e
    4198:	14 48 20 00 	mov	32(r8),	r4	;0x00020
    419c:	15 48 22 00 	mov	34(r8),	r5	;0x00022
    41a0:	0a 4c       	mov	r12,	r10	;
    41a2:	0b 4d       	mov	r13,	r11	;
    41a4:	12 c3       	clrc			
    41a6:	0b 10       	rrc	r11		;
    41a8:	0a 10       	rrc	r10		;
    41aa:	12 c3       	clrc			
    41ac:	0b 10       	rrc	r11		;
    41ae:	0a 10       	rrc	r10		;
    41b0:	08 4a       	mov	r10,	r8	;
    41b2:	08 5c       	add	r12,	r8	;
    41b4:	81 48 5e 00 	mov	r8,	94(r1)	; 0x005e
    41b8:	0f 4b       	mov	r11,	r15	;
    41ba:	0f 6d       	addc	r13,	r15	;
    41bc:	81 4f 60 00 	mov	r15,	96(r1)	; 0x0060
    41c0:	0a 46       	mov	r6,	r10	;
    41c2:	0b 47       	mov	r7,	r11	;
    41c4:	12 c3       	clrc			
    41c6:	0b 10       	rrc	r11		;
    41c8:	0a 10       	rrc	r10		;
    41ca:	12 c3       	clrc			
    41cc:	0b 10       	rrc	r11		;
    41ce:	0a 10       	rrc	r10		;
    41d0:	08 4a       	mov	r10,	r8	;
    41d2:	08 56       	add	r6,	r8	;
    41d4:	81 48 62 00 	mov	r8,	98(r1)	; 0x0062
    41d8:	0f 4b       	mov	r11,	r15	;
    41da:	0f 67       	addc	r7,	r15	;
    41dc:	81 4f 64 00 	mov	r15,	100(r1)	; 0x0064
    41e0:	0a 44       	mov	r4,	r10	;
    41e2:	0b 45       	mov	r5,	r11	;
    41e4:	12 c3       	clrc			
    41e6:	0b 10       	rrc	r11		;
    41e8:	0a 10       	rrc	r10		;
    41ea:	12 c3       	clrc			
    41ec:	0b 10       	rrc	r11		;
    41ee:	0a 10       	rrc	r10		;
    41f0:	08 44       	mov	r4,	r8	;
    41f2:	08 5a       	add	r10,	r8	;
    41f4:	81 48 66 00 	mov	r8,	102(r1)	; 0x0066
    41f8:	08 45       	mov	r5,	r8	;
    41fa:	08 6b       	addc	r11,	r8	;
    41fc:	81 48 68 00 	mov	r8,	104(r1)	; 0x0068
    4200:	1f 41 32 00 	mov	50(r1),	r15	;0x00032
    4204:	a1 4f 20 00 	mov	@r15,	32(r1)	; 0x0020
    4208:	91 4f 02 00 	mov	2(r15),	36(r1)	; 0x0024
    420c:	24 00 
    420e:	91 4f 04 00 	mov	4(r15),	20(r1)	; 0x0014
    4212:	14 00 
    4214:	91 4f 06 00 	mov	6(r15),	38(r1)	; 0x0026
    4218:	26 00 
    421a:	91 4f 08 00 	mov	8(r15),	12(r1)	; 0x000c
    421e:	0c 00 
    4220:	91 4f 0a 00 	mov	10(r15),40(r1)	;0x0000a, 0x0028
    4224:	28 00 
    4226:	91 4f 0c 00 	mov	12(r15),14(r1)	;0x0000c, 0x000e
    422a:	0e 00 
    422c:	91 4f 0e 00 	mov	14(r15),2(r1)	;0x0000e
    4230:	02 00 
    4232:	91 4f 10 00 	mov	16(r15),24(r1)	;0x00010, 0x0018
    4236:	18 00 
    4238:	91 4f 12 00 	mov	18(r15),34(r1)	;0x00012, 0x0022
    423c:	22 00 
    423e:	78 40 0f 00 	mov.b	#15,	r8	;#0x000f
    4242:	08 9e       	cmp	r14,	r8	;
    4244:	02 28       	jnc	$+6      	;abs 0x424a
    4246:	30 40 bc 4e 	br	#0x4ebc		;
    424a:	91 41 5a 00 	mov	90(r1),	44(r1)	;0x0005a, 0x002c
    424e:	2c 00 
    4250:	91 41 5c 00 	mov	92(r1),	46(r1)	;0x0005c, 0x002e
    4254:	2e 00 
    4256:	91 41 66 00 	mov	102(r1),52(r1)	;0x00066, 0x0034
    425a:	34 00 
    425c:	91 41 68 00 	mov	104(r1),54(r1)	;0x00068, 0x0036
    4260:	36 00 
    4262:	91 41 5e 00 	mov	94(r1),	108(r1)	;0x0005e, 0x006c
    4266:	6c 00 
    4268:	91 41 60 00 	mov	96(r1),	110(r1)	;0x00060, 0x006e
    426c:	6e 00 
    426e:	91 41 62 00 	mov	98(r1),	72(r1)	;0x00062, 0x0048
    4272:	48 00 
    4274:	91 41 64 00 	mov	100(r1),74(r1)	;0x00064, 0x004a
    4278:	4a 00 
    427a:	81 4c 38 00 	mov	r12,	56(r1)	; 0x0038
    427e:	81 4d 3a 00 	mov	r13,	58(r1)	; 0x003a
    4282:	81 46 4c 00 	mov	r6,	76(r1)	; 0x004c
    4286:	81 47 4e 00 	mov	r7,	78(r1)	; 0x004e
    428a:	81 44 70 00 	mov	r4,	112(r1)	; 0x0070
    428e:	81 45 72 00 	mov	r5,	114(r1)	; 0x0072
    4292:	3e 50 f0 ff 	add	#-16,	r14	;#0xfff0
    4296:	3e f0 f0 ff 	and	#-16,	r14	;#0xfff0
    429a:	3e 50 10 00 	add	#16,	r14	;#0x0010
    429e:	1e 51 12 00 	add	18(r1),	r14	;0x00012
    42a2:	81 4e 6a 00 	mov	r14,	106(r1)	; 0x006a
    42a6:	55 43       	mov.b	#1,	r5	;r3 As==01
    42a8:	44 43       	clr.b	r4		;

000042aa <.L128>:
    42aa:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    42ae:	5c 46 01 00 	mov.b	1(r6),	r12	;
    42b2:	0c 5c       	rla	r12		;
    42b4:	0c 5c       	rla	r12		;
    42b6:	0c 5c       	rla	r12		;
    42b8:	0c 5c       	rla	r12		;
    42ba:	0c 5c       	rla	r12		;
    42bc:	0c 5c       	rla	r12		;
    42be:	0c 5c       	rla	r12		;
    42c0:	0c 5c       	rla	r12		;
    42c2:	68 46       	mov.b	@r6,	r8	;
    42c4:	08 dc       	bis	r12,	r8	;
    42c6:	81 48 2a 00 	mov	r8,	42(r1)	; 0x002a
    42ca:	5c 46 03 00 	mov.b	3(r6),	r12	;
    42ce:	0c 5c       	rla	r12		;
    42d0:	0c 5c       	rla	r12		;
    42d2:	0c 5c       	rla	r12		;
    42d4:	0c 5c       	rla	r12		;
    42d6:	0c 5c       	rla	r12		;
    42d8:	0c 5c       	rla	r12		;
    42da:	0c 5c       	rla	r12		;
    42dc:	0c 5c       	rla	r12		;
    42de:	5d 46 02 00 	mov.b	2(r6),	r13	;
    42e2:	0c dd       	bis	r13,	r12	;
    42e4:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    42e8:	1e 41 20 00 	mov	32(r1),	r14	;0x00020
    42ec:	1f 41 24 00 	mov	36(r1),	r15	;0x00024
    42f0:	08 5e       	add	r14,	r8	;
    42f2:	0d 45       	mov	r5,	r13	;
    42f4:	08 9e       	cmp	r14,	r8	;
    42f6:	01 28       	jnc	$+4      	;abs 0x42fa
    42f8:	0d 44       	mov	r4,	r13	;

000042fa <.L3>:
    42fa:	0c 5f       	add	r15,	r12	;
    42fc:	5e 43       	mov.b	#1,	r14	;r3 As==01
    42fe:	0c 9f       	cmp	r15,	r12	;
    4300:	01 28       	jnc	$+4      	;abs 0x4304
    4302:	4e 43       	clr.b	r14		;

00004304 <.L4>:
    4304:	0d 5c       	add	r12,	r13	;
    4306:	0a 45       	mov	r5,	r10	;
    4308:	0d 9c       	cmp	r12,	r13	;
    430a:	01 28       	jnc	$+4      	;abs 0x430e
    430c:	0a 44       	mov	r4,	r10	;

0000430e <.L5>:
    430e:	09 4d       	mov	r13,	r9	;
    4310:	0a de       	bis	r14,	r10	;
    4312:	0b 44       	mov	r4,	r11	;
    4314:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4318:	b0 12 ca 57 	call	#22474		;#0x57ca
    431c:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    4320:	5a 46 05 00 	mov.b	5(r6),	r10	;
    4324:	0a 5a       	rla	r10		;
    4326:	0a 5a       	rla	r10		;
    4328:	0a 5a       	rla	r10		;
    432a:	0a 5a       	rla	r10		;
    432c:	0a 5a       	rla	r10		;
    432e:	0a 5a       	rla	r10		;
    4330:	0a 5a       	rla	r10		;
    4332:	0a 5a       	rla	r10		;
    4334:	57 46 07 00 	mov.b	7(r6),	r7	;
    4338:	07 57       	rla	r7		;
    433a:	07 57       	rla	r7		;
    433c:	07 57       	rla	r7		;
    433e:	07 57       	rla	r7		;
    4340:	07 57       	rla	r7		;
    4342:	07 57       	rla	r7		;
    4344:	07 57       	rla	r7		;
    4346:	07 57       	rla	r7		;
    4348:	58 46 06 00 	mov.b	6(r6),	r8	;
    434c:	07 d8       	bis	r8,	r7	;
    434e:	58 46 04 00 	mov.b	4(r6),	r8	;
    4352:	08 da       	bis	r10,	r8	;
    4354:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    4358:	1b 41 26 00 	mov	38(r1),	r11	;0x00026
    435c:	06 58       	add	r8,	r6	;
    435e:	0a 45       	mov	r5,	r10	;
    4360:	06 98       	cmp	r8,	r6	;
    4362:	01 28       	jnc	$+4      	;abs 0x4366
    4364:	0a 44       	mov	r4,	r10	;

00004366 <.L8>:
    4366:	0b 57       	add	r7,	r11	;
    4368:	58 43       	mov.b	#1,	r8	;r3 As==01
    436a:	0b 97       	cmp	r7,	r11	;
    436c:	01 28       	jnc	$+4      	;abs 0x4370
    436e:	48 43       	clr.b	r8		;

00004370 <.L9>:
    4370:	0a 5b       	add	r11,	r10	;
    4372:	07 45       	mov	r5,	r7	;
    4374:	0a 9b       	cmp	r11,	r10	;
    4376:	01 28       	jnc	$+4      	;abs 0x437a
    4378:	07 44       	mov	r4,	r7	;

0000437a <.L10>:
    437a:	08 d7       	bis	r7,	r8	;
    437c:	06 5c       	add	r12,	r6	;
    437e:	81 46 14 00 	mov	r6,	20(r1)	; 0x0014
    4382:	07 45       	mov	r5,	r7	;
    4384:	06 9c       	cmp	r12,	r6	;
    4386:	01 28       	jnc	$+4      	;abs 0x438a
    4388:	07 44       	mov	r4,	r7	;

0000438a <.L13>:
    438a:	0a 5d       	add	r13,	r10	;
    438c:	5c 43       	mov.b	#1,	r12	;r3 As==01
    438e:	0a 9d       	cmp	r13,	r10	;
    4390:	01 28       	jnc	$+4      	;abs 0x4394
    4392:	4c 43       	clr.b	r12		;

00004394 <.L14>:
    4394:	07 5a       	add	r10,	r7	;
    4396:	81 47 0a 00 	mov	r7,	10(r1)	; 0x000a
    439a:	0d 45       	mov	r5,	r13	;
    439c:	07 9a       	cmp	r10,	r7	;
    439e:	01 28       	jnc	$+4      	;abs 0x43a2
    43a0:	0d 44       	mov	r4,	r13	;

000043a2 <.L15>:
    43a2:	0c dd       	bis	r13,	r12	;
    43a4:	08 5e       	add	r14,	r8	;
    43a6:	5b 43       	mov.b	#1,	r11	;r3 As==01
    43a8:	08 9e       	cmp	r14,	r8	;
    43aa:	01 28       	jnc	$+4      	;abs 0x43ae
    43ac:	4b 43       	clr.b	r11		;

000043ae <.L16>:
    43ae:	0a 4c       	mov	r12,	r10	;
    43b0:	0a 58       	add	r8,	r10	;
    43b2:	0c 45       	mov	r5,	r12	;
    43b4:	0a 98       	cmp	r8,	r10	;
    43b6:	01 28       	jnc	$+4      	;abs 0x43ba
    43b8:	0c 44       	mov	r4,	r12	;

000043ba <.L17>:
    43ba:	0b dc       	bis	r12,	r11	;
    43bc:	0b 5f       	add	r15,	r11	;
    43be:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    43c2:	5c 46 09 00 	mov.b	9(r6),	r12	;
    43c6:	0c 5c       	rla	r12		;
    43c8:	0c 5c       	rla	r12		;
    43ca:	0c 5c       	rla	r12		;
    43cc:	0c 5c       	rla	r12		;
    43ce:	0c 5c       	rla	r12		;
    43d0:	0c 5c       	rla	r12		;
    43d2:	0c 5c       	rla	r12		;
    43d4:	0c 5c       	rla	r12		;
    43d6:	5e 46 0b 00 	mov.b	11(r6),	r14	;0x0000b
    43da:	0e 5e       	rla	r14		;
    43dc:	0e 5e       	rla	r14		;
    43de:	0e 5e       	rla	r14		;
    43e0:	0e 5e       	rla	r14		;
    43e2:	0e 5e       	rla	r14		;
    43e4:	0e 5e       	rla	r14		;
    43e6:	0e 5e       	rla	r14		;
    43e8:	0e 5e       	rla	r14		;
    43ea:	58 46 0a 00 	mov.b	10(r6),	r8	;0x0000a
    43ee:	0e d8       	bis	r8,	r14	;
    43f0:	5d 46 08 00 	mov.b	8(r6),	r13	;
    43f4:	0d dc       	bis	r12,	r13	;
    43f6:	16 41 0c 00 	mov	12(r1),	r6	;0x0000c
    43fa:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    43fe:	06 5d       	add	r13,	r6	;
    4400:	81 46 0c 00 	mov	r6,	12(r1)	; 0x000c
    4404:	07 45       	mov	r5,	r7	;
    4406:	06 9d       	cmp	r13,	r6	;
    4408:	01 28       	jnc	$+4      	;abs 0x440c
    440a:	07 44       	mov	r4,	r7	;

0000440c <.L18>:
    440c:	0c 5e       	add	r14,	r12	;
    440e:	56 43       	mov.b	#1,	r6	;r3 As==01
    4410:	0c 9e       	cmp	r14,	r12	;
    4412:	01 28       	jnc	$+4      	;abs 0x4416
    4414:	46 43       	clr.b	r6		;

00004416 <.L19>:
    4416:	07 5c       	add	r12,	r7	;
    4418:	0d 45       	mov	r5,	r13	;
    441a:	07 9c       	cmp	r12,	r7	;
    441c:	01 28       	jnc	$+4      	;abs 0x4420
    441e:	0d 44       	mov	r4,	r13	;

00004420 <.L20>:
    4420:	06 dd       	bis	r13,	r6	;
    4422:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    4426:	19 41 0a 00 	mov	10(r1),	r9	;0x0000a
    442a:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    442e:	b0 12 ca 57 	call	#22474		;#0x57ca
    4432:	1c 51 0c 00 	add	12(r1),	r12	;0x0000c
    4436:	81 4c 26 00 	mov	r12,	38(r1)	; 0x0026
    443a:	0c 45       	mov	r5,	r12	;
    443c:	91 91 0c 00 	cmp	12(r1),	38(r1)	;0x0000c, 0x0026
    4440:	26 00 
    4442:	01 28       	jnc	$+4      	;abs 0x4446
    4444:	0c 44       	mov	r4,	r12	;

00004446 <.L23>:
    4446:	0d 57       	add	r7,	r13	;
    4448:	5a 43       	mov.b	#1,	r10	;r3 As==01
    444a:	0d 97       	cmp	r7,	r13	;
    444c:	01 28       	jnc	$+4      	;abs 0x4450
    444e:	4a 43       	clr.b	r10		;

00004450 <.L24>:
    4450:	0c 5d       	add	r13,	r12	;
    4452:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    4456:	0c 45       	mov	r5,	r12	;
    4458:	81 9d 0c 00 	cmp	r13,	12(r1)	; 0x000c
    445c:	01 28       	jnc	$+4      	;abs 0x4460
    445e:	0c 44       	mov	r4,	r12	;

00004460 <.L25>:
    4460:	0a dc       	bis	r12,	r10	;
    4462:	0e 56       	add	r6,	r14	;
    4464:	5b 43       	mov.b	#1,	r11	;r3 As==01
    4466:	0e 96       	cmp	r6,	r14	;
    4468:	01 28       	jnc	$+4      	;abs 0x446c
    446a:	4b 43       	clr.b	r11		;

0000446c <.L26>:
    446c:	0a 5e       	add	r14,	r10	;
    446e:	0c 45       	mov	r5,	r12	;
    4470:	0a 9e       	cmp	r14,	r10	;
    4472:	01 28       	jnc	$+4      	;abs 0x4476
    4474:	0c 44       	mov	r4,	r12	;

00004476 <.L27>:
    4476:	0b dc       	bis	r12,	r11	;
    4478:	0b 5f       	add	r15,	r11	;
    447a:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    447e:	5c 46 0d 00 	mov.b	13(r6),	r12	;0x0000d
    4482:	0c 5c       	rla	r12		;
    4484:	0c 5c       	rla	r12		;
    4486:	0c 5c       	rla	r12		;
    4488:	0c 5c       	rla	r12		;
    448a:	0c 5c       	rla	r12		;
    448c:	0c 5c       	rla	r12		;
    448e:	0c 5c       	rla	r12		;
    4490:	0c 5c       	rla	r12		;
    4492:	5e 46 0f 00 	mov.b	15(r6),	r14	;0x0000f
    4496:	0e 5e       	rla	r14		;
    4498:	0e 5e       	rla	r14		;
    449a:	0e 5e       	rla	r14		;
    449c:	0e 5e       	rla	r14		;
    449e:	0e 5e       	rla	r14		;
    44a0:	0e 5e       	rla	r14		;
    44a2:	0e 5e       	rla	r14		;
    44a4:	0e 5e       	rla	r14		;
    44a6:	58 46 0e 00 	mov.b	14(r6),	r8	;0x0000e
    44aa:	0e d8       	bis	r8,	r14	;
    44ac:	5d 46 0c 00 	mov.b	12(r6),	r13	;0x0000c
    44b0:	0d dc       	bis	r12,	r13	;
    44b2:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e
    44b6:	1c 41 02 00 	mov	2(r1),	r12	;
    44ba:	06 5d       	add	r13,	r6	;
    44bc:	81 46 0e 00 	mov	r6,	14(r1)	; 0x000e
    44c0:	07 45       	mov	r5,	r7	;
    44c2:	06 9d       	cmp	r13,	r6	;
    44c4:	01 28       	jnc	$+4      	;abs 0x44c8
    44c6:	07 44       	mov	r4,	r7	;

000044c8 <.L28>:
    44c8:	0c 5e       	add	r14,	r12	;
    44ca:	56 43       	mov.b	#1,	r6	;r3 As==01
    44cc:	0c 9e       	cmp	r14,	r12	;
    44ce:	01 28       	jnc	$+4      	;abs 0x44d2
    44d0:	46 43       	clr.b	r6		;

000044d2 <.L29>:
    44d2:	07 5c       	add	r12,	r7	;
    44d4:	0d 45       	mov	r5,	r13	;
    44d6:	07 9c       	cmp	r12,	r7	;
    44d8:	01 28       	jnc	$+4      	;abs 0x44dc
    44da:	0d 44       	mov	r4,	r13	;

000044dc <.L30>:
    44dc:	06 dd       	bis	r13,	r6	;
    44de:	18 41 26 00 	mov	38(r1),	r8	;0x00026
    44e2:	19 41 0c 00 	mov	12(r1),	r9	;0x0000c
    44e6:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    44ea:	b0 12 ca 57 	call	#22474		;#0x57ca
    44ee:	1c 51 0e 00 	add	14(r1),	r12	;0x0000e
    44f2:	81 4c 28 00 	mov	r12,	40(r1)	; 0x0028
    44f6:	0c 45       	mov	r5,	r12	;
    44f8:	91 91 0e 00 	cmp	14(r1),	40(r1)	;0x0000e, 0x0028
    44fc:	28 00 
    44fe:	01 28       	jnc	$+4      	;abs 0x4502
    4500:	0c 44       	mov	r4,	r12	;

00004502 <.L33>:
    4502:	0d 57       	add	r7,	r13	;
    4504:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4506:	0d 97       	cmp	r7,	r13	;
    4508:	01 28       	jnc	$+4      	;abs 0x450c
    450a:	4a 43       	clr.b	r10		;

0000450c <.L34>:
    450c:	0c 5d       	add	r13,	r12	;
    450e:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    4512:	0c 45       	mov	r5,	r12	;
    4514:	81 9d 0e 00 	cmp	r13,	14(r1)	; 0x000e
    4518:	01 28       	jnc	$+4      	;abs 0x451c
    451a:	0c 44       	mov	r4,	r12	;

0000451c <.L35>:
    451c:	0a dc       	bis	r12,	r10	;
    451e:	0e 56       	add	r6,	r14	;
    4520:	5b 43       	mov.b	#1,	r11	;r3 As==01
    4522:	0e 96       	cmp	r6,	r14	;
    4524:	01 28       	jnc	$+4      	;abs 0x4528
    4526:	4b 43       	clr.b	r11		;

00004528 <.L36>:
    4528:	0a 5e       	add	r14,	r10	;
    452a:	0c 45       	mov	r5,	r12	;
    452c:	0a 9e       	cmp	r14,	r10	;
    452e:	01 28       	jnc	$+4      	;abs 0x4532
    4530:	0c 44       	mov	r4,	r12	;

00004532 <.L37>:
    4532:	0b dc       	bis	r12,	r11	;
    4534:	18 41 28 00 	mov	40(r1),	r8	;0x00028
    4538:	19 41 0e 00 	mov	14(r1),	r9	;0x0000e
    453c:	0b 5f       	add	r15,	r11	;
    453e:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4542:	b0 12 ca 57 	call	#22474		;#0x57ca
    4546:	81 4c 02 00 	mov	r12,	2(r1)	;
    454a:	81 4d 04 00 	mov	r13,	4(r1)	;
    454e:	81 4e 06 00 	mov	r14,	6(r1)	;
    4552:	81 4f 08 00 	mov	r15,	8(r1)	;
    4556:	1c 41 82 00 	mov	130(r1),r12	;0x00082
    455a:	1d 41 84 00 	mov	132(r1),r13	;0x00084
    455e:	1c 51 02 00 	add	2(r1),	r12	;
    4562:	1d 61 04 00 	addc	4(r1),	r13	;
    4566:	16 41 18 00 	mov	24(r1),	r6	;0x00018
    456a:	06 5c       	add	r12,	r6	;
    456c:	81 46 18 00 	mov	r6,	24(r1)	; 0x0018
    4570:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    4574:	06 6d       	addc	r13,	r6	;
    4576:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    457a:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    457e:	1c 51 20 00 	add	32(r1),	r12	;0x00020
    4582:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    4586:	1d 61 24 00 	addc	36(r1),	r13	;0x00024
    458a:	81 4c 2a 00 	mov	r12,	42(r1)	; 0x002a
    458e:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    4592:	0e 44       	mov	r4,	r14	;
    4594:	0f 44       	mov	r4,	r15	;
    4596:	18 41 2c 00 	mov	44(r1),	r8	;0x0002c
    459a:	19 41 2e 00 	mov	46(r1),	r9	;0x0002e
    459e:	4a 43       	clr.b	r10		;
    45a0:	4b 43       	clr.b	r11		;
    45a2:	b0 12 ea 57 	call	#22506		;#0x57ea
    45a6:	06 4c       	mov	r12,	r6	;
    45a8:	07 4d       	mov	r13,	r7	;
    45aa:	81 4e 02 00 	mov	r14,	2(r1)	;
    45ae:	81 4f 10 00 	mov	r15,	16(r1)	; 0x0010
    45b2:	1c 41 34 00 	mov	52(r1),	r12	;0x00034
    45b6:	1d 41 36 00 	mov	54(r1),	r13	;0x00036
    45ba:	4e 43       	clr.b	r14		;
    45bc:	4f 43       	clr.b	r15		;
    45be:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    45c2:	19 41 0a 00 	mov	10(r1),	r9	;0x0000a
    45c6:	0a 44       	mov	r4,	r10	;
    45c8:	0b 44       	mov	r4,	r11	;
    45ca:	b0 12 ea 57 	call	#22506		;#0x57ea
    45ce:	0c 56       	add	r6,	r12	;
    45d0:	81 4c 24 00 	mov	r12,	36(r1)	; 0x0024
    45d4:	0c 45       	mov	r5,	r12	;
    45d6:	81 96 24 00 	cmp	r6,	36(r1)	; 0x0024
    45da:	01 28       	jnc	$+4      	;abs 0x45de
    45dc:	0c 44       	mov	r4,	r12	;

000045de <.L38>:
    45de:	0d 57       	add	r7,	r13	;
    45e0:	5a 43       	mov.b	#1,	r10	;r3 As==01
    45e2:	0d 97       	cmp	r7,	r13	;
    45e4:	01 28       	jnc	$+4      	;abs 0x45e8
    45e6:	4a 43       	clr.b	r10		;

000045e8 <.L39>:
    45e8:	06 4c       	mov	r12,	r6	;
    45ea:	06 5d       	add	r13,	r6	;
    45ec:	0c 45       	mov	r5,	r12	;
    45ee:	06 9d       	cmp	r13,	r6	;
    45f0:	01 28       	jnc	$+4      	;abs 0x45f4
    45f2:	0c 44       	mov	r4,	r12	;

000045f4 <.L40>:
    45f4:	0a dc       	bis	r12,	r10	;
    45f6:	1e 51 02 00 	add	2(r1),	r14	;
    45fa:	5c 43       	mov.b	#1,	r12	;r3 As==01
    45fc:	1e 91 02 00 	cmp	2(r1),	r14	;
    4600:	01 28       	jnc	$+4      	;abs 0x4604
    4602:	4c 43       	clr.b	r12		;

00004604 <.L41>:
    4604:	0a 5e       	add	r14,	r10	;
    4606:	81 4a 02 00 	mov	r10,	2(r1)	;
    460a:	0d 45       	mov	r5,	r13	;
    460c:	0a 9e       	cmp	r14,	r10	;
    460e:	01 28       	jnc	$+4      	;abs 0x4612
    4610:	0d 44       	mov	r4,	r13	;

00004612 <.L42>:
    4612:	0c dd       	bis	r13,	r12	;
    4614:	17 41 10 00 	mov	16(r1),	r7	;0x00010
    4618:	07 5f       	add	r15,	r7	;
    461a:	07 5c       	add	r12,	r7	;
    461c:	1c 41 48 00 	mov	72(r1),	r12	;0x00048
    4620:	1d 41 4a 00 	mov	74(r1),	r13	;0x0004a
    4624:	4e 43       	clr.b	r14		;
    4626:	4f 43       	clr.b	r15		;
    4628:	18 41 26 00 	mov	38(r1),	r8	;0x00026
    462c:	19 41 0c 00 	mov	12(r1),	r9	;0x0000c
    4630:	0a 44       	mov	r4,	r10	;
    4632:	0b 44       	mov	r4,	r11	;
    4634:	b0 12 ea 57 	call	#22506		;#0x57ea
    4638:	1c 51 24 00 	add	36(r1),	r12	;0x00024
    463c:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    4640:	0c 45       	mov	r5,	r12	;
    4642:	91 91 24 00 	cmp	36(r1),	16(r1)	;0x00024, 0x0010
    4646:	10 00 
    4648:	01 28       	jnc	$+4      	;abs 0x464c
    464a:	0c 44       	mov	r4,	r12	;

0000464c <.L43>:
    464c:	0d 56       	add	r6,	r13	;
    464e:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4650:	0d 96       	cmp	r6,	r13	;
    4652:	01 28       	jnc	$+4      	;abs 0x4656
    4654:	4a 43       	clr.b	r10		;

00004656 <.L44>:
    4656:	06 4c       	mov	r12,	r6	;
    4658:	06 5d       	add	r13,	r6	;
    465a:	0c 45       	mov	r5,	r12	;
    465c:	06 9d       	cmp	r13,	r6	;
    465e:	01 28       	jnc	$+4      	;abs 0x4662
    4660:	0c 44       	mov	r4,	r12	;

00004662 <.L45>:
    4662:	0a dc       	bis	r12,	r10	;
    4664:	1e 51 02 00 	add	2(r1),	r14	;
    4668:	5c 43       	mov.b	#1,	r12	;r3 As==01
    466a:	1e 91 02 00 	cmp	2(r1),	r14	;
    466e:	01 28       	jnc	$+4      	;abs 0x4672
    4670:	4c 43       	clr.b	r12		;

00004672 <.L46>:
    4672:	0a 5e       	add	r14,	r10	;
    4674:	81 4a 02 00 	mov	r10,	2(r1)	;
    4678:	0d 45       	mov	r5,	r13	;
    467a:	0a 9e       	cmp	r14,	r10	;
    467c:	01 28       	jnc	$+4      	;abs 0x4680
    467e:	0d 44       	mov	r4,	r13	;

00004680 <.L47>:
    4680:	0c dd       	bis	r13,	r12	;
    4682:	07 5f       	add	r15,	r7	;
    4684:	07 5c       	add	r12,	r7	;
    4686:	1c 41 6c 00 	mov	108(r1),r12	;0x0006c
    468a:	1d 41 6e 00 	mov	110(r1),r13	;0x0006e
    468e:	4e 43       	clr.b	r14		;
    4690:	4f 43       	clr.b	r15		;
    4692:	18 41 28 00 	mov	40(r1),	r8	;0x00028
    4696:	19 41 0e 00 	mov	14(r1),	r9	;0x0000e
    469a:	0a 44       	mov	r4,	r10	;
    469c:	0b 44       	mov	r4,	r11	;
    469e:	b0 12 ea 57 	call	#22506		;#0x57ea
    46a2:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    46a6:	81 4c 30 00 	mov	r12,	48(r1)	; 0x0030
    46aa:	0c 45       	mov	r5,	r12	;
    46ac:	91 91 10 00 	cmp	16(r1),	48(r1)	;0x00010, 0x0030
    46b0:	30 00 
    46b2:	01 28       	jnc	$+4      	;abs 0x46b6
    46b4:	0c 44       	mov	r4,	r12	;

000046b6 <.L48>:
    46b6:	0d 56       	add	r6,	r13	;
    46b8:	5a 43       	mov.b	#1,	r10	;r3 As==01
    46ba:	0d 96       	cmp	r6,	r13	;
    46bc:	01 28       	jnc	$+4      	;abs 0x46c0
    46be:	4a 43       	clr.b	r10		;

000046c0 <.L49>:
    46c0:	0c 5d       	add	r13,	r12	;
    46c2:	81 4c 24 00 	mov	r12,	36(r1)	; 0x0024
    46c6:	0c 45       	mov	r5,	r12	;
    46c8:	81 9d 24 00 	cmp	r13,	36(r1)	; 0x0024
    46cc:	01 28       	jnc	$+4      	;abs 0x46d0
    46ce:	0c 44       	mov	r4,	r12	;

000046d0 <.L50>:
    46d0:	0a dc       	bis	r12,	r10	;
    46d2:	1e 51 02 00 	add	2(r1),	r14	;
    46d6:	5c 43       	mov.b	#1,	r12	;r3 As==01
    46d8:	1e 91 02 00 	cmp	2(r1),	r14	;
    46dc:	01 28       	jnc	$+4      	;abs 0x46e0
    46de:	4c 43       	clr.b	r12		;

000046e0 <.L51>:
    46e0:	0a 5e       	add	r14,	r10	;
    46e2:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    46e6:	0d 45       	mov	r5,	r13	;
    46e8:	0a 9e       	cmp	r14,	r10	;
    46ea:	01 28       	jnc	$+4      	;abs 0x46ee
    46ec:	0d 44       	mov	r4,	r13	;

000046ee <.L52>:
    46ee:	0c dd       	bis	r13,	r12	;
    46f0:	0f 57       	add	r7,	r15	;
    46f2:	0c 5f       	add	r15,	r12	;
    46f4:	81 4c 54 00 	mov	r12,	84(r1)	; 0x0054
    46f8:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    46fc:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    4700:	0e 44       	mov	r4,	r14	;
    4702:	0f 44       	mov	r4,	r15	;
    4704:	18 41 4c 00 	mov	76(r1),	r8	;0x0004c
    4708:	19 41 4e 00 	mov	78(r1),	r9	;0x0004e
    470c:	4a 43       	clr.b	r10		;
    470e:	4b 43       	clr.b	r11		;
    4710:	b0 12 ea 57 	call	#22506		;#0x57ea
    4714:	06 4c       	mov	r12,	r6	;
    4716:	07 4d       	mov	r13,	r7	;
    4718:	81 4e 02 00 	mov	r14,	2(r1)	;
    471c:	81 4f 16 00 	mov	r15,	22(r1)	; 0x0016
    4720:	1c 41 38 00 	mov	56(r1),	r12	;0x00038
    4724:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    4728:	4e 43       	clr.b	r14		;
    472a:	4f 43       	clr.b	r15		;
    472c:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    4730:	19 41 0a 00 	mov	10(r1),	r9	;0x0000a
    4734:	0a 44       	mov	r4,	r10	;
    4736:	0b 44       	mov	r4,	r11	;
    4738:	b0 12 ea 57 	call	#22506		;#0x57ea
    473c:	0c 56       	add	r6,	r12	;
    473e:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    4742:	0c 45       	mov	r5,	r12	;
    4744:	81 96 10 00 	cmp	r6,	16(r1)	; 0x0010
    4748:	01 28       	jnc	$+4      	;abs 0x474c
    474a:	0c 44       	mov	r4,	r12	;

0000474c <.L53>:
    474c:	0d 57       	add	r7,	r13	;
    474e:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4750:	0d 97       	cmp	r7,	r13	;
    4752:	01 28       	jnc	$+4      	;abs 0x4756
    4754:	4a 43       	clr.b	r10		;

00004756 <.L54>:
    4756:	06 4c       	mov	r12,	r6	;
    4758:	06 5d       	add	r13,	r6	;
    475a:	0c 45       	mov	r5,	r12	;
    475c:	06 9d       	cmp	r13,	r6	;
    475e:	01 28       	jnc	$+4      	;abs 0x4762
    4760:	0c 44       	mov	r4,	r12	;

00004762 <.L55>:
    4762:	0a dc       	bis	r12,	r10	;
    4764:	1e 51 02 00 	add	2(r1),	r14	;
    4768:	5c 43       	mov.b	#1,	r12	;r3 As==01
    476a:	1e 91 02 00 	cmp	2(r1),	r14	;
    476e:	01 28       	jnc	$+4      	;abs 0x4772
    4770:	4c 43       	clr.b	r12		;

00004772 <.L56>:
    4772:	0a 5e       	add	r14,	r10	;
    4774:	81 4a 02 00 	mov	r10,	2(r1)	;
    4778:	0d 45       	mov	r5,	r13	;
    477a:	0a 9e       	cmp	r14,	r10	;
    477c:	01 28       	jnc	$+4      	;abs 0x4780
    477e:	0d 44       	mov	r4,	r13	;

00004780 <.L57>:
    4780:	0c dd       	bis	r13,	r12	;
    4782:	17 41 16 00 	mov	22(r1),	r7	;0x00016
    4786:	07 5f       	add	r15,	r7	;
    4788:	07 5c       	add	r12,	r7	;
    478a:	1c 41 2c 00 	mov	44(r1),	r12	;0x0002c
    478e:	1d 41 2e 00 	mov	46(r1),	r13	;0x0002e
    4792:	4e 43       	clr.b	r14		;
    4794:	4f 43       	clr.b	r15		;
    4796:	18 41 26 00 	mov	38(r1),	r8	;0x00026
    479a:	19 41 0c 00 	mov	12(r1),	r9	;0x0000c
    479e:	0a 44       	mov	r4,	r10	;
    47a0:	0b 44       	mov	r4,	r11	;
    47a2:	b0 12 ea 57 	call	#22506		;#0x57ea
    47a6:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    47aa:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    47ae:	0c 45       	mov	r5,	r12	;
    47b0:	91 91 10 00 	cmp	16(r1),	22(r1)	;0x00010, 0x0016
    47b4:	16 00 
    47b6:	01 28       	jnc	$+4      	;abs 0x47ba
    47b8:	0c 44       	mov	r4,	r12	;

000047ba <.L58>:
    47ba:	0d 56       	add	r6,	r13	;
    47bc:	5a 43       	mov.b	#1,	r10	;r3 As==01
    47be:	0d 96       	cmp	r6,	r13	;
    47c0:	01 28       	jnc	$+4      	;abs 0x47c4
    47c2:	4a 43       	clr.b	r10		;

000047c4 <.L59>:
    47c4:	06 4c       	mov	r12,	r6	;
    47c6:	06 5d       	add	r13,	r6	;
    47c8:	0c 45       	mov	r5,	r12	;
    47ca:	06 9d       	cmp	r13,	r6	;
    47cc:	01 28       	jnc	$+4      	;abs 0x47d0
    47ce:	0c 44       	mov	r4,	r12	;

000047d0 <.L60>:
    47d0:	0a dc       	bis	r12,	r10	;
    47d2:	1e 51 02 00 	add	2(r1),	r14	;
    47d6:	5c 43       	mov.b	#1,	r12	;r3 As==01
    47d8:	1e 91 02 00 	cmp	2(r1),	r14	;
    47dc:	01 28       	jnc	$+4      	;abs 0x47e0
    47de:	4c 43       	clr.b	r12		;

000047e0 <.L61>:
    47e0:	0a 5e       	add	r14,	r10	;
    47e2:	81 4a 02 00 	mov	r10,	2(r1)	;
    47e6:	0d 45       	mov	r5,	r13	;
    47e8:	0a 9e       	cmp	r14,	r10	;
    47ea:	01 28       	jnc	$+4      	;abs 0x47ee
    47ec:	0d 44       	mov	r4,	r13	;

000047ee <.L62>:
    47ee:	0c dd       	bis	r13,	r12	;
    47f0:	07 5f       	add	r15,	r7	;
    47f2:	07 5c       	add	r12,	r7	;
    47f4:	1c 41 34 00 	mov	52(r1),	r12	;0x00034
    47f8:	1d 41 36 00 	mov	54(r1),	r13	;0x00036
    47fc:	4e 43       	clr.b	r14		;
    47fe:	4f 43       	clr.b	r15		;
    4800:	18 41 28 00 	mov	40(r1),	r8	;0x00028
    4804:	19 41 0e 00 	mov	14(r1),	r9	;0x0000e
    4808:	0a 44       	mov	r4,	r10	;
    480a:	0b 44       	mov	r4,	r11	;
    480c:	b0 12 ea 57 	call	#22506		;#0x57ea
    4810:	1b 41 16 00 	mov	22(r1),	r11	;0x00016
    4814:	0b 5c       	add	r12,	r11	;
    4816:	08 45       	mov	r5,	r8	;
    4818:	1b 91 16 00 	cmp	22(r1),	r11	;0x00016
    481c:	01 28       	jnc	$+4      	;abs 0x4820
    481e:	08 44       	mov	r4,	r8	;

00004820 <.L63>:
    4820:	0d 56       	add	r6,	r13	;
    4822:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4824:	0d 96       	cmp	r6,	r13	;
    4826:	01 28       	jnc	$+4      	;abs 0x482a
    4828:	4a 43       	clr.b	r10		;

0000482a <.L64>:
    482a:	08 5d       	add	r13,	r8	;
    482c:	0c 45       	mov	r5,	r12	;
    482e:	08 9d       	cmp	r13,	r8	;
    4830:	01 28       	jnc	$+4      	;abs 0x4834
    4832:	0c 44       	mov	r4,	r12	;

00004834 <.L65>:
    4834:	0a dc       	bis	r12,	r10	;
    4836:	1e 51 02 00 	add	2(r1),	r14	;
    483a:	5c 43       	mov.b	#1,	r12	;r3 As==01
    483c:	1e 91 02 00 	cmp	2(r1),	r14	;
    4840:	01 28       	jnc	$+4      	;abs 0x4844
    4842:	4c 43       	clr.b	r12		;

00004844 <.L66>:
    4844:	0a 5e       	add	r14,	r10	;
    4846:	0d 45       	mov	r5,	r13	;
    4848:	0a 9e       	cmp	r14,	r10	;
    484a:	01 28       	jnc	$+4      	;abs 0x484e
    484c:	0d 44       	mov	r4,	r13	;

0000484e <.L67>:
    484e:	0c dd       	bis	r13,	r12	;
    4850:	07 5f       	add	r15,	r7	;
    4852:	07 5c       	add	r12,	r7	;
    4854:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    4858:	1f 41 22 00 	mov	34(r1),	r15	;0x00022
    485c:	1c 41 62 00 	mov	98(r1),	r12	;0x00062
    4860:	1d 41 64 00 	mov	100(r1),r13	;0x00064
    4864:	81 4b 00 00 	mov	r11,	0(r1)	;
    4868:	b0 12 ce 58 	call	#22734		;#0x58ce
    486c:	0f 4d       	mov	r13,	r15	;
    486e:	0d 4c       	mov	r12,	r13	;
    4870:	0c 4f       	mov	r15,	r12	;
    4872:	2b 41       	mov	@r1,	r11	;
    4874:	0d 5b       	add	r11,	r13	;
    4876:	81 4d 44 00 	mov	r13,	68(r1)	; 0x0044
    487a:	0e 45       	mov	r5,	r14	;
    487c:	0d 9b       	cmp	r11,	r13	;
    487e:	01 28       	jnc	$+4      	;abs 0x4882
    4880:	0e 44       	mov	r4,	r14	;

00004882 <.L68>:
    4882:	0c 58       	add	r8,	r12	;
    4884:	5d 43       	mov.b	#1,	r13	;r3 As==01
    4886:	0c 98       	cmp	r8,	r12	;
    4888:	01 28       	jnc	$+4      	;abs 0x488c
    488a:	4d 43       	clr.b	r13		;

0000488c <.L69>:
    488c:	0e 5c       	add	r12,	r14	;
    488e:	81 4e 3e 00 	mov	r14,	62(r1)	; 0x003e
    4892:	0e 45       	mov	r5,	r14	;
    4894:	81 9c 3e 00 	cmp	r12,	62(r1)	; 0x003e
    4898:	01 28       	jnc	$+4      	;abs 0x489c
    489a:	0e 44       	mov	r4,	r14	;

0000489c <.L70>:
    489c:	0d de       	bis	r14,	r13	;
    489e:	4b 43       	clr.b	r11		;
    48a0:	0d 5a       	add	r10,	r13	;
    48a2:	81 4d 40 00 	mov	r13,	64(r1)	; 0x0040
    48a6:	0c 45       	mov	r5,	r12	;
    48a8:	0d 9a       	cmp	r10,	r13	;
    48aa:	01 28       	jnc	$+4      	;abs 0x48ae
    48ac:	0c 44       	mov	r4,	r12	;

000048ae <.L72>:
    48ae:	0b dc       	bis	r12,	r11	;
    48b0:	0b 57       	add	r7,	r11	;
    48b2:	81 4b 56 00 	mov	r11,	86(r1)	; 0x0056
    48b6:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    48ba:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    48be:	0e 44       	mov	r4,	r14	;
    48c0:	0f 44       	mov	r4,	r15	;
    48c2:	18 41 70 00 	mov	112(r1),r8	;0x00070
    48c6:	19 41 72 00 	mov	114(r1),r9	;0x00072
    48ca:	4a 43       	clr.b	r10		;
    48cc:	4b 43       	clr.b	r11		;
    48ce:	b0 12 ea 57 	call	#22506		;#0x57ea
    48d2:	06 4c       	mov	r12,	r6	;
    48d4:	07 4d       	mov	r13,	r7	;
    48d6:	81 4e 02 00 	mov	r14,	2(r1)	;
    48da:	81 4f 16 00 	mov	r15,	22(r1)	; 0x0016
    48de:	1c 41 4c 00 	mov	76(r1),	r12	;0x0004c
    48e2:	1d 41 4e 00 	mov	78(r1),	r13	;0x0004e
    48e6:	4e 43       	clr.b	r14		;
    48e8:	4f 43       	clr.b	r15		;
    48ea:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    48ee:	19 41 0a 00 	mov	10(r1),	r9	;0x0000a
    48f2:	0a 44       	mov	r4,	r10	;
    48f4:	0b 44       	mov	r4,	r11	;
    48f6:	b0 12 ea 57 	call	#22506		;#0x57ea
    48fa:	0c 56       	add	r6,	r12	;
    48fc:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    4900:	0c 45       	mov	r5,	r12	;
    4902:	81 96 10 00 	cmp	r6,	16(r1)	; 0x0010
    4906:	01 28       	jnc	$+4      	;abs 0x490a
    4908:	0c 44       	mov	r4,	r12	;

0000490a <.L73>:
    490a:	0d 57       	add	r7,	r13	;
    490c:	5a 43       	mov.b	#1,	r10	;r3 As==01
    490e:	0d 97       	cmp	r7,	r13	;
    4910:	01 28       	jnc	$+4      	;abs 0x4914
    4912:	4a 43       	clr.b	r10		;

00004914 <.L74>:
    4914:	06 4c       	mov	r12,	r6	;
    4916:	06 5d       	add	r13,	r6	;
    4918:	0c 45       	mov	r5,	r12	;
    491a:	06 9d       	cmp	r13,	r6	;
    491c:	01 28       	jnc	$+4      	;abs 0x4920
    491e:	0c 44       	mov	r4,	r12	;

00004920 <.L75>:
    4920:	0a dc       	bis	r12,	r10	;
    4922:	1e 51 02 00 	add	2(r1),	r14	;
    4926:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4928:	1e 91 02 00 	cmp	2(r1),	r14	;
    492c:	01 28       	jnc	$+4      	;abs 0x4930
    492e:	4c 43       	clr.b	r12		;

00004930 <.L76>:
    4930:	0a 5e       	add	r14,	r10	;
    4932:	81 4a 02 00 	mov	r10,	2(r1)	;
    4936:	0d 45       	mov	r5,	r13	;
    4938:	0a 9e       	cmp	r14,	r10	;
    493a:	01 28       	jnc	$+4      	;abs 0x493e
    493c:	0d 44       	mov	r4,	r13	;

0000493e <.L77>:
    493e:	0c dd       	bis	r13,	r12	;
    4940:	17 41 16 00 	mov	22(r1),	r7	;0x00016
    4944:	07 5f       	add	r15,	r7	;
    4946:	07 5c       	add	r12,	r7	;
    4948:	1c 41 38 00 	mov	56(r1),	r12	;0x00038
    494c:	1d 41 3a 00 	mov	58(r1),	r13	;0x0003a
    4950:	4e 43       	clr.b	r14		;
    4952:	4f 43       	clr.b	r15		;
    4954:	18 41 26 00 	mov	38(r1),	r8	;0x00026
    4958:	19 41 0c 00 	mov	12(r1),	r9	;0x0000c
    495c:	0a 44       	mov	r4,	r10	;
    495e:	0b 44       	mov	r4,	r11	;
    4960:	b0 12 ea 57 	call	#22506		;#0x57ea
    4964:	1c 51 10 00 	add	16(r1),	r12	;0x00010
    4968:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    496c:	0c 45       	mov	r5,	r12	;
    496e:	91 91 10 00 	cmp	16(r1),	22(r1)	;0x00010, 0x0016
    4972:	16 00 
    4974:	01 28       	jnc	$+4      	;abs 0x4978
    4976:	0c 44       	mov	r4,	r12	;

00004978 <.L78>:
    4978:	0d 56       	add	r6,	r13	;
    497a:	5a 43       	mov.b	#1,	r10	;r3 As==01
    497c:	0d 96       	cmp	r6,	r13	;
    497e:	01 28       	jnc	$+4      	;abs 0x4982
    4980:	4a 43       	clr.b	r10		;

00004982 <.L79>:
    4982:	06 4c       	mov	r12,	r6	;
    4984:	06 5d       	add	r13,	r6	;
    4986:	0c 45       	mov	r5,	r12	;
    4988:	06 9d       	cmp	r13,	r6	;
    498a:	01 28       	jnc	$+4      	;abs 0x498e
    498c:	0c 44       	mov	r4,	r12	;

0000498e <.L80>:
    498e:	0a dc       	bis	r12,	r10	;
    4990:	1e 51 02 00 	add	2(r1),	r14	;
    4994:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4996:	1e 91 02 00 	cmp	2(r1),	r14	;
    499a:	01 28       	jnc	$+4      	;abs 0x499e
    499c:	4c 43       	clr.b	r12		;

0000499e <.L81>:
    499e:	0a 5e       	add	r14,	r10	;
    49a0:	81 4a 02 00 	mov	r10,	2(r1)	;
    49a4:	0d 45       	mov	r5,	r13	;
    49a6:	0a 9e       	cmp	r14,	r10	;
    49a8:	01 28       	jnc	$+4      	;abs 0x49ac
    49aa:	0d 44       	mov	r4,	r13	;

000049ac <.L82>:
    49ac:	0c dd       	bis	r13,	r12	;
    49ae:	07 5f       	add	r15,	r7	;
    49b0:	07 5c       	add	r12,	r7	;
    49b2:	1c 41 2c 00 	mov	44(r1),	r12	;0x0002c
    49b6:	1d 41 2e 00 	mov	46(r1),	r13	;0x0002e
    49ba:	4e 43       	clr.b	r14		;
    49bc:	4f 43       	clr.b	r15		;
    49be:	18 41 28 00 	mov	40(r1),	r8	;0x00028
    49c2:	19 41 0e 00 	mov	14(r1),	r9	;0x0000e
    49c6:	0a 44       	mov	r4,	r10	;
    49c8:	0b 44       	mov	r4,	r11	;
    49ca:	b0 12 ea 57 	call	#22506		;#0x57ea
    49ce:	1b 41 16 00 	mov	22(r1),	r11	;0x00016
    49d2:	0b 5c       	add	r12,	r11	;
    49d4:	08 45       	mov	r5,	r8	;
    49d6:	1b 91 16 00 	cmp	22(r1),	r11	;0x00016
    49da:	01 28       	jnc	$+4      	;abs 0x49de
    49dc:	08 44       	mov	r4,	r8	;

000049de <.L83>:
    49de:	0d 56       	add	r6,	r13	;
    49e0:	5a 43       	mov.b	#1,	r10	;r3 As==01
    49e2:	0d 96       	cmp	r6,	r13	;
    49e4:	01 28       	jnc	$+4      	;abs 0x49e8
    49e6:	4a 43       	clr.b	r10		;

000049e8 <.L84>:
    49e8:	08 5d       	add	r13,	r8	;
    49ea:	0c 45       	mov	r5,	r12	;
    49ec:	08 9d       	cmp	r13,	r8	;
    49ee:	01 28       	jnc	$+4      	;abs 0x49f2
    49f0:	0c 44       	mov	r4,	r12	;

000049f2 <.L85>:
    49f2:	0a dc       	bis	r12,	r10	;
    49f4:	1e 51 02 00 	add	2(r1),	r14	;
    49f8:	5c 43       	mov.b	#1,	r12	;r3 As==01
    49fa:	1e 91 02 00 	cmp	2(r1),	r14	;
    49fe:	01 28       	jnc	$+4      	;abs 0x4a02
    4a00:	4c 43       	clr.b	r12		;

00004a02 <.L86>:
    4a02:	0a 5e       	add	r14,	r10	;
    4a04:	0d 45       	mov	r5,	r13	;
    4a06:	0a 9e       	cmp	r14,	r10	;
    4a08:	01 28       	jnc	$+4      	;abs 0x4a0c
    4a0a:	0d 44       	mov	r4,	r13	;

00004a0c <.L87>:
    4a0c:	0c dd       	bis	r13,	r12	;
    4a0e:	07 5f       	add	r15,	r7	;
    4a10:	07 5c       	add	r12,	r7	;
    4a12:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    4a16:	1f 41 22 00 	mov	34(r1),	r15	;0x00022
    4a1a:	1c 41 66 00 	mov	102(r1),r12	;0x00066
    4a1e:	1d 41 68 00 	mov	104(r1),r13	;0x00068
    4a22:	81 4b 00 00 	mov	r11,	0(r1)	;
    4a26:	b0 12 ce 58 	call	#22734		;#0x58ce
    4a2a:	0f 4d       	mov	r13,	r15	;
    4a2c:	0d 4c       	mov	r12,	r13	;
    4a2e:	0c 4f       	mov	r15,	r12	;
    4a30:	2b 41       	mov	@r1,	r11	;
    4a32:	0d 5b       	add	r11,	r13	;
    4a34:	81 4d 46 00 	mov	r13,	70(r1)	; 0x0046
    4a38:	0e 45       	mov	r5,	r14	;
    4a3a:	0d 9b       	cmp	r11,	r13	;
    4a3c:	01 28       	jnc	$+4      	;abs 0x4a40
    4a3e:	0e 44       	mov	r4,	r14	;

00004a40 <.L88>:
    4a40:	0c 58       	add	r8,	r12	;
    4a42:	5d 43       	mov.b	#1,	r13	;r3 As==01
    4a44:	0c 98       	cmp	r8,	r12	;
    4a46:	01 28       	jnc	$+4      	;abs 0x4a4a
    4a48:	4d 43       	clr.b	r13		;

00004a4a <.L89>:
    4a4a:	0e 5c       	add	r12,	r14	;
    4a4c:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016
    4a50:	0e 45       	mov	r5,	r14	;
    4a52:	81 9c 16 00 	cmp	r12,	22(r1)	; 0x0016
    4a56:	01 28       	jnc	$+4      	;abs 0x4a5a
    4a58:	0e 44       	mov	r4,	r14	;

00004a5a <.L90>:
    4a5a:	0d de       	bis	r14,	r13	;
    4a5c:	4b 43       	clr.b	r11		;
    4a5e:	0d 5a       	add	r10,	r13	;
    4a60:	81 4d 42 00 	mov	r13,	66(r1)	; 0x0042
    4a64:	0c 45       	mov	r5,	r12	;
    4a66:	0d 9a       	cmp	r10,	r13	;
    4a68:	01 28       	jnc	$+4      	;abs 0x4a6c
    4a6a:	0c 44       	mov	r4,	r12	;

00004a6c <.L92>:
    4a6c:	0b dc       	bis	r12,	r11	;
    4a6e:	0b 57       	add	r7,	r11	;
    4a70:	81 4b 58 00 	mov	r11,	88(r1)	; 0x0058
    4a74:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    4a78:	1f 41 22 00 	mov	34(r1),	r15	;0x00022
    4a7c:	1c 41 5a 00 	mov	90(r1),	r12	;0x0005a
    4a80:	1d 41 5c 00 	mov	92(r1),	r13	;0x0005c
    4a84:	b0 12 ce 58 	call	#22734		;#0x58ce
    4a88:	81 4c 50 00 	mov	r12,	80(r1)	; 0x0050
    4a8c:	81 4d 52 00 	mov	r13,	82(r1)	; 0x0052
    4a90:	91 41 30 00 	mov	48(r1),	2(r1)	;0x00030
    4a94:	02 00 
    4a96:	91 41 24 00 	mov	36(r1),	16(r1)	;0x00024, 0x0010
    4a9a:	10 00 
    4a9c:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    4aa0:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    4aa4:	0e 44       	mov	r4,	r14	;
    4aa6:	0f 44       	mov	r4,	r15	;
    4aa8:	18 41 38 00 	mov	56(r1),	r8	;0x00038
    4aac:	19 41 3a 00 	mov	58(r1),	r9	;0x0003a
    4ab0:	4a 43       	clr.b	r10		;
    4ab2:	4b 43       	clr.b	r11		;
    4ab4:	b0 12 ea 57 	call	#22506		;#0x57ea
    4ab8:	06 4c       	mov	r12,	r6	;
    4aba:	07 4d       	mov	r13,	r7	;
    4abc:	81 4e 20 00 	mov	r14,	32(r1)	; 0x0020
    4ac0:	81 4f 2a 00 	mov	r15,	42(r1)	; 0x002a
    4ac4:	1c 41 2c 00 	mov	44(r1),	r12	;0x0002c
    4ac8:	1d 41 2e 00 	mov	46(r1),	r13	;0x0002e
    4acc:	4e 43       	clr.b	r14		;
    4ace:	4f 43       	clr.b	r15		;
    4ad0:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    4ad4:	19 41 0a 00 	mov	10(r1),	r9	;0x0000a
    4ad8:	0a 44       	mov	r4,	r10	;
    4ada:	0b 44       	mov	r4,	r11	;
    4adc:	b0 12 ea 57 	call	#22506		;#0x57ea
    4ae0:	0c 56       	add	r6,	r12	;
    4ae2:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    4ae6:	0c 45       	mov	r5,	r12	;
    4ae8:	81 96 14 00 	cmp	r6,	20(r1)	; 0x0014
    4aec:	01 28       	jnc	$+4      	;abs 0x4af0
    4aee:	0c 44       	mov	r4,	r12	;

00004af0 <.L93>:
    4af0:	0d 57       	add	r7,	r13	;
    4af2:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4af4:	0d 97       	cmp	r7,	r13	;
    4af6:	01 28       	jnc	$+4      	;abs 0x4afa
    4af8:	4a 43       	clr.b	r10		;

00004afa <.L94>:
    4afa:	06 4c       	mov	r12,	r6	;
    4afc:	06 5d       	add	r13,	r6	;
    4afe:	0c 45       	mov	r5,	r12	;
    4b00:	06 9d       	cmp	r13,	r6	;
    4b02:	01 28       	jnc	$+4      	;abs 0x4b06
    4b04:	0c 44       	mov	r4,	r12	;

00004b06 <.L95>:
    4b06:	0a dc       	bis	r12,	r10	;
    4b08:	1e 51 20 00 	add	32(r1),	r14	;0x00020
    4b0c:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4b0e:	1e 91 20 00 	cmp	32(r1),	r14	;0x00020
    4b12:	01 28       	jnc	$+4      	;abs 0x4b16
    4b14:	4c 43       	clr.b	r12		;

00004b16 <.L96>:
    4b16:	0a 5e       	add	r14,	r10	;
    4b18:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4b1c:	0d 45       	mov	r5,	r13	;
    4b1e:	0a 9e       	cmp	r14,	r10	;
    4b20:	01 28       	jnc	$+4      	;abs 0x4b24
    4b22:	0d 44       	mov	r4,	r13	;

00004b24 <.L97>:
    4b24:	0c dd       	bis	r13,	r12	;
    4b26:	17 41 2a 00 	mov	42(r1),	r7	;0x0002a
    4b2a:	07 5f       	add	r15,	r7	;
    4b2c:	07 5c       	add	r12,	r7	;
    4b2e:	1c 41 34 00 	mov	52(r1),	r12	;0x00034
    4b32:	1d 41 36 00 	mov	54(r1),	r13	;0x00036
    4b36:	4e 43       	clr.b	r14		;
    4b38:	4f 43       	clr.b	r15		;
    4b3a:	18 41 26 00 	mov	38(r1),	r8	;0x00026
    4b3e:	19 41 0c 00 	mov	12(r1),	r9	;0x0000c
    4b42:	0a 44       	mov	r4,	r10	;
    4b44:	0b 44       	mov	r4,	r11	;
    4b46:	b0 12 ea 57 	call	#22506		;#0x57ea
    4b4a:	1c 51 14 00 	add	20(r1),	r12	;0x00014
    4b4e:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    4b52:	0c 45       	mov	r5,	r12	;
    4b54:	91 91 14 00 	cmp	20(r1),	12(r1)	;0x00014, 0x000c
    4b58:	0c 00 
    4b5a:	01 28       	jnc	$+4      	;abs 0x4b5e
    4b5c:	0c 44       	mov	r4,	r12	;

00004b5e <.L98>:
    4b5e:	0d 56       	add	r6,	r13	;
    4b60:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4b62:	0d 96       	cmp	r6,	r13	;
    4b64:	01 28       	jnc	$+4      	;abs 0x4b68
    4b66:	4a 43       	clr.b	r10		;

00004b68 <.L99>:
    4b68:	06 4c       	mov	r12,	r6	;
    4b6a:	06 5d       	add	r13,	r6	;
    4b6c:	0c 45       	mov	r5,	r12	;
    4b6e:	06 9d       	cmp	r13,	r6	;
    4b70:	01 28       	jnc	$+4      	;abs 0x4b74
    4b72:	0c 44       	mov	r4,	r12	;

00004b74 <.L100>:
    4b74:	0a dc       	bis	r12,	r10	;
    4b76:	1e 51 0a 00 	add	10(r1),	r14	;0x0000a
    4b7a:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4b7c:	1e 91 0a 00 	cmp	10(r1),	r14	;0x0000a
    4b80:	01 28       	jnc	$+4      	;abs 0x4b84
    4b82:	4c 43       	clr.b	r12		;

00004b84 <.L101>:
    4b84:	0a 5e       	add	r14,	r10	;
    4b86:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4b8a:	0d 45       	mov	r5,	r13	;
    4b8c:	0a 9e       	cmp	r14,	r10	;
    4b8e:	01 28       	jnc	$+4      	;abs 0x4b92
    4b90:	0d 44       	mov	r4,	r13	;

00004b92 <.L102>:
    4b92:	0c dd       	bis	r13,	r12	;
    4b94:	07 5f       	add	r15,	r7	;
    4b96:	07 5c       	add	r12,	r7	;
    4b98:	1c 41 48 00 	mov	72(r1),	r12	;0x00048
    4b9c:	1d 41 4a 00 	mov	74(r1),	r13	;0x0004a
    4ba0:	4e 43       	clr.b	r14		;
    4ba2:	4f 43       	clr.b	r15		;
    4ba4:	18 41 28 00 	mov	40(r1),	r8	;0x00028
    4ba8:	19 41 0e 00 	mov	14(r1),	r9	;0x0000e
    4bac:	0a 44       	mov	r4,	r10	;
    4bae:	0b 44       	mov	r4,	r11	;
    4bb0:	b0 12 ea 57 	call	#22506		;#0x57ea
    4bb4:	1c 51 0c 00 	add	12(r1),	r12	;0x0000c
    4bb8:	81 4c 0e 00 	mov	r12,	14(r1)	; 0x000e
    4bbc:	0c 45       	mov	r5,	r12	;
    4bbe:	91 91 0c 00 	cmp	12(r1),	14(r1)	;0x0000c, 0x000e
    4bc2:	0e 00 
    4bc4:	01 28       	jnc	$+4      	;abs 0x4bc8
    4bc6:	0c 44       	mov	r4,	r12	;

00004bc8 <.L103>:
    4bc8:	0d 56       	add	r6,	r13	;
    4bca:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4bcc:	0d 96       	cmp	r6,	r13	;
    4bce:	01 28       	jnc	$+4      	;abs 0x4bd2
    4bd0:	4a 43       	clr.b	r10		;

00004bd2 <.L104>:
    4bd2:	06 4c       	mov	r12,	r6	;
    4bd4:	06 5d       	add	r13,	r6	;
    4bd6:	0c 45       	mov	r5,	r12	;
    4bd8:	06 9d       	cmp	r13,	r6	;
    4bda:	01 28       	jnc	$+4      	;abs 0x4bde
    4bdc:	0c 44       	mov	r4,	r12	;

00004bde <.L105>:
    4bde:	0a dc       	bis	r12,	r10	;
    4be0:	1e 51 0a 00 	add	10(r1),	r14	;0x0000a
    4be4:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4be6:	1e 91 0a 00 	cmp	10(r1),	r14	;0x0000a
    4bea:	01 28       	jnc	$+4      	;abs 0x4bee
    4bec:	4c 43       	clr.b	r12		;

00004bee <.L106>:
    4bee:	0a 5e       	add	r14,	r10	;
    4bf0:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4bf4:	0d 45       	mov	r5,	r13	;
    4bf6:	0a 9e       	cmp	r14,	r10	;
    4bf8:	01 28       	jnc	$+4      	;abs 0x4bfc
    4bfa:	0d 44       	mov	r4,	r13	;

00004bfc <.L107>:
    4bfc:	0c dd       	bis	r13,	r12	;
    4bfe:	07 5f       	add	r15,	r7	;
    4c00:	07 5c       	add	r12,	r7	;
    4c02:	18 41 30 00 	mov	48(r1),	r8	;0x00030
    4c06:	19 41 24 00 	mov	36(r1),	r9	;0x00024
    4c0a:	1a 41 3c 00 	mov	60(r1),	r10	;0x0003c
    4c0e:	1b 41 54 00 	mov	84(r1),	r11	;0x00054
    4c12:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4c16:	b0 12 ca 57 	call	#22474		;#0x57ca
    4c1a:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e
    4c1e:	0a 5c       	add	r12,	r10	;
    4c20:	08 45       	mov	r5,	r8	;
    4c22:	1a 91 0e 00 	cmp	14(r1),	r10	;0x0000e
    4c26:	01 28       	jnc	$+4      	;abs 0x4c2a
    4c28:	08 44       	mov	r4,	r8	;

00004c2a <.L108>:
    4c2a:	0d 56       	add	r6,	r13	;
    4c2c:	5b 43       	mov.b	#1,	r11	;r3 As==01
    4c2e:	0d 96       	cmp	r6,	r13	;
    4c30:	01 28       	jnc	$+4      	;abs 0x4c34
    4c32:	4b 43       	clr.b	r11		;

00004c34 <.L109>:
    4c34:	08 5d       	add	r13,	r8	;
    4c36:	0c 45       	mov	r5,	r12	;
    4c38:	08 9d       	cmp	r13,	r8	;
    4c3a:	01 28       	jnc	$+4      	;abs 0x4c3e
    4c3c:	0c 44       	mov	r4,	r12	;

00004c3e <.L110>:
    4c3e:	0b dc       	bis	r12,	r11	;
    4c40:	1e 51 0a 00 	add	10(r1),	r14	;0x0000a
    4c44:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4c46:	1e 91 0a 00 	cmp	10(r1),	r14	;0x0000a
    4c4a:	01 28       	jnc	$+4      	;abs 0x4c4e
    4c4c:	4c 43       	clr.b	r12		;

00004c4e <.L111>:
    4c4e:	06 4b       	mov	r11,	r6	;
    4c50:	06 5e       	add	r14,	r6	;
    4c52:	0d 45       	mov	r5,	r13	;
    4c54:	06 9e       	cmp	r14,	r6	;
    4c56:	01 28       	jnc	$+4      	;abs 0x4c5a
    4c58:	0d 44       	mov	r4,	r13	;

00004c5a <.L112>:
    4c5a:	0c dd       	bis	r13,	r12	;
    4c5c:	07 5f       	add	r15,	r7	;
    4c5e:	07 5c       	add	r12,	r7	;
    4c60:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    4c64:	1f 41 22 00 	mov	34(r1),	r15	;0x00022
    4c68:	1c 41 5e 00 	mov	94(r1),	r12	;0x0005e
    4c6c:	1d 41 60 00 	mov	96(r1),	r13	;0x00060
    4c70:	b0 12 ce 58 	call	#22734		;#0x58ce
    4c74:	0f 4d       	mov	r13,	r15	;
    4c76:	0d 4c       	mov	r12,	r13	;
    4c78:	0c 4f       	mov	r15,	r12	;
    4c7a:	0d 5a       	add	r10,	r13	;
    4c7c:	0e 45       	mov	r5,	r14	;
    4c7e:	0d 9a       	cmp	r10,	r13	;
    4c80:	01 28       	jnc	$+4      	;abs 0x4c84
    4c82:	0e 44       	mov	r4,	r14	;

00004c84 <.L113>:
    4c84:	0c 58       	add	r8,	r12	;
    4c86:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4c88:	0c 98       	cmp	r8,	r12	;
    4c8a:	01 28       	jnc	$+4      	;abs 0x4c8e
    4c8c:	4a 43       	clr.b	r10		;

00004c8e <.L114>:
    4c8e:	0e 5c       	add	r12,	r14	;
    4c90:	0f 45       	mov	r5,	r15	;
    4c92:	0e 9c       	cmp	r12,	r14	;
    4c94:	01 28       	jnc	$+4      	;abs 0x4c98
    4c96:	0f 44       	mov	r4,	r15	;

00004c98 <.L115>:
    4c98:	0a df       	bis	r15,	r10	;
    4c9a:	4b 43       	clr.b	r11		;
    4c9c:	0a 56       	add	r6,	r10	;
    4c9e:	0c 45       	mov	r5,	r12	;
    4ca0:	0a 96       	cmp	r6,	r10	;
    4ca2:	01 28       	jnc	$+4      	;abs 0x4ca6
    4ca4:	0c 44       	mov	r4,	r12	;

00004ca6 <.L117>:
    4ca6:	0b dc       	bis	r12,	r11	;
    4ca8:	81 4d 22 00 	mov	r13,	34(r1)	; 0x0022
    4cac:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    4cb0:	08 4d       	mov	r13,	r8	;
    4cb2:	09 4e       	mov	r14,	r9	;
    4cb4:	0b 57       	add	r7,	r11	;
    4cb6:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4cba:	b0 12 ca 57 	call	#22474		;#0x57ca
    4cbe:	16 41 44 00 	mov	68(r1),	r6	;0x00044
    4cc2:	06 5c       	add	r12,	r6	;
    4cc4:	08 45       	mov	r5,	r8	;
    4cc6:	06 9c       	cmp	r12,	r6	;
    4cc8:	01 28       	jnc	$+4      	;abs 0x4ccc
    4cca:	08 44       	mov	r4,	r8	;

00004ccc <.L118>:
    4ccc:	1c 41 3e 00 	mov	62(r1),	r12	;0x0003e
    4cd0:	0c 5d       	add	r13,	r12	;
    4cd2:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4cd4:	0c 9d       	cmp	r13,	r12	;
    4cd6:	01 28       	jnc	$+4      	;abs 0x4cda
    4cd8:	4a 43       	clr.b	r10		;

00004cda <.L119>:
    4cda:	08 5c       	add	r12,	r8	;
    4cdc:	0d 45       	mov	r5,	r13	;
    4cde:	08 9c       	cmp	r12,	r8	;
    4ce0:	01 28       	jnc	$+4      	;abs 0x4ce4
    4ce2:	0d 44       	mov	r4,	r13	;

00004ce4 <.L120>:
    4ce4:	0a dd       	bis	r13,	r10	;
    4ce6:	1d 41 40 00 	mov	64(r1),	r13	;0x00040
    4cea:	0d 5e       	add	r14,	r13	;
    4cec:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4cee:	0d 9e       	cmp	r14,	r13	;
    4cf0:	01 28       	jnc	$+4      	;abs 0x4cf4
    4cf2:	4c 43       	clr.b	r12		;

00004cf4 <.L121>:
    4cf4:	0a 5d       	add	r13,	r10	;
    4cf6:	0e 45       	mov	r5,	r14	;
    4cf8:	0a 9d       	cmp	r13,	r10	;
    4cfa:	01 28       	jnc	$+4      	;abs 0x4cfe
    4cfc:	0e 44       	mov	r4,	r14	;

00004cfe <.L122>:
    4cfe:	0c de       	bis	r14,	r12	;
    4d00:	1b 41 56 00 	mov	86(r1),	r11	;0x00056
    4d04:	0b 5f       	add	r15,	r11	;
    4d06:	81 46 0a 00 	mov	r6,	10(r1)	; 0x000a
    4d0a:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    4d0e:	08 46       	mov	r6,	r8	;
    4d10:	19 41 0e 00 	mov	14(r1),	r9	;0x0000e
    4d14:	0b 5c       	add	r12,	r11	;
    4d16:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4d1a:	b0 12 ca 57 	call	#22474		;#0x57ca
    4d1e:	1b 41 46 00 	mov	70(r1),	r11	;0x00046
    4d22:	0b 5c       	add	r12,	r11	;
    4d24:	08 45       	mov	r5,	r8	;
    4d26:	0b 9c       	cmp	r12,	r11	;
    4d28:	01 28       	jnc	$+4      	;abs 0x4d2c
    4d2a:	08 44       	mov	r4,	r8	;

00004d2c <.L123>:
    4d2c:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4d30:	0c 5d       	add	r13,	r12	;
    4d32:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4d34:	0c 9d       	cmp	r13,	r12	;
    4d36:	01 28       	jnc	$+4      	;abs 0x4d3a
    4d38:	4a 43       	clr.b	r10		;

00004d3a <.L124>:
    4d3a:	08 5c       	add	r12,	r8	;
    4d3c:	0d 45       	mov	r5,	r13	;
    4d3e:	08 9c       	cmp	r12,	r8	;
    4d40:	01 28       	jnc	$+4      	;abs 0x4d44
    4d42:	0d 44       	mov	r4,	r13	;

00004d44 <.L125>:
    4d44:	0a dd       	bis	r13,	r10	;
    4d46:	1d 41 42 00 	mov	66(r1),	r13	;0x00042
    4d4a:	0d 5e       	add	r14,	r13	;
    4d4c:	5c 43       	mov.b	#1,	r12	;r3 As==01
    4d4e:	0d 9e       	cmp	r14,	r13	;
    4d50:	01 28       	jnc	$+4      	;abs 0x4d54
    4d52:	4c 43       	clr.b	r12		;

00004d54 <.L126>:
    4d54:	0a 5d       	add	r13,	r10	;
    4d56:	0e 45       	mov	r5,	r14	;
    4d58:	0a 9d       	cmp	r13,	r10	;
    4d5a:	01 28       	jnc	$+4      	;abs 0x4d5e
    4d5c:	0e 44       	mov	r4,	r14	;

00004d5e <.L127>:
    4d5e:	0c de       	bis	r14,	r12	;
    4d60:	1f 51 58 00 	add	88(r1),	r15	;0x00058
    4d64:	07 4b       	mov	r11,	r7	;
    4d66:	06 48       	mov	r8,	r6	;
    4d68:	08 4b       	mov	r11,	r8	;
    4d6a:	09 46       	mov	r6,	r9	;
    4d6c:	0b 4c       	mov	r12,	r11	;
    4d6e:	0b 5f       	add	r15,	r11	;
    4d70:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4d74:	b0 12 ca 57 	call	#22474		;#0x57ca
    4d78:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    4d7c:	81 4d 1a 00 	mov	r13,	26(r1)	; 0x001a
    4d80:	81 4e 1c 00 	mov	r14,	28(r1)	; 0x001c
    4d84:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    4d88:	1a 41 50 00 	mov	80(r1),	r10	;0x00050
    4d8c:	1b 41 52 00 	mov	82(r1),	r11	;0x00052
    4d90:	1a 51 18 00 	add	24(r1),	r10	;0x00018
    4d94:	1b 61 1a 00 	addc	26(r1),	r11	;0x0001a
    4d98:	0e 4a       	mov	r10,	r14	;
    4d9a:	0f 4b       	mov	r11,	r15	;
    4d9c:	12 c3       	clrc			
    4d9e:	0f 10       	rrc	r15		;
    4da0:	0e 10       	rrc	r14		;
    4da2:	12 c3       	clrc			
    4da4:	0f 10       	rrc	r15		;
    4da6:	0e 10       	rrc	r14		;
    4da8:	0c 4a       	mov	r10,	r12	;
    4daa:	3c f0 fc ff 	and	#-4,	r12	;#0xfffc
    4dae:	0e 5c       	add	r12,	r14	;
    4db0:	4d 43       	clr.b	r13		;
    4db2:	0d 6f       	addc	r15,	r13	;
    4db4:	7a f0 03 00 	and.b	#3,	r10	;
    4db8:	18 41 02 00 	mov	2(r1),	r8	;
    4dbc:	08 5e       	add	r14,	r8	;
    4dbe:	81 48 20 00 	mov	r8,	32(r1)	; 0x0020
    4dc2:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    4dc6:	0c 6d       	addc	r13,	r12	;
    4dc8:	81 4c 24 00 	mov	r12,	36(r1)	; 0x0024
    4dcc:	0c 48       	mov	r8,	r12	;
    4dce:	0c ee       	xor	r14,	r12	;
    4dd0:	1f 41 24 00 	mov	36(r1),	r15	;0x00024
    4dd4:	0f ed       	xor	r13,	r15	;
    4dd6:	1e e1 02 00 	xor	2(r1),	r14	;
    4dda:	1d e1 10 00 	xor	16(r1),	r13	;0x00010
    4dde:	0c de       	bis	r14,	r12	;
    4de0:	0d df       	bis	r15,	r13	;
    4de2:	0c e8       	xor	r8,	r12	;
    4de4:	1d e1 24 00 	xor	36(r1),	r13	;0x00024
    4de8:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4dec:	b0 12 c4 57 	call	#22468		;#0x57c4
    4df0:	0e 4c       	mov	r12,	r14	;
    4df2:	1f 41 22 00 	mov	34(r1),	r15	;0x00022
    4df6:	0f 5c       	add	r12,	r15	;
    4df8:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    4dfc:	18 41 0c 00 	mov	12(r1),	r8	;0x0000c
    4e00:	08 6d       	addc	r13,	r8	;
    4e02:	81 48 26 00 	mov	r8,	38(r1)	; 0x0026
    4e06:	08 4f       	mov	r15,	r8	;
    4e08:	08 ec       	xor	r12,	r8	;
    4e0a:	1f 41 26 00 	mov	38(r1),	r15	;0x00026
    4e0e:	0f ed       	xor	r13,	r15	;
    4e10:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4e14:	0c ee       	xor	r14,	r12	;
    4e16:	1d e1 0c 00 	xor	12(r1),	r13	;0x0000c
    4e1a:	0c d8       	bis	r8,	r12	;
    4e1c:	0d df       	bis	r15,	r13	;
    4e1e:	1c e1 14 00 	xor	20(r1),	r12	;0x00014
    4e22:	1d e1 26 00 	xor	38(r1),	r13	;0x00026
    4e26:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4e2a:	b0 12 c4 57 	call	#22468		;#0x57c4
    4e2e:	0e 4c       	mov	r12,	r14	;
    4e30:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4e34:	0c 5e       	add	r14,	r12	;
    4e36:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    4e3a:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    4e3e:	0f 6d       	addc	r13,	r15	;
    4e40:	81 4f 28 00 	mov	r15,	40(r1)	; 0x0028
    4e44:	08 4c       	mov	r12,	r8	;
    4e46:	08 ee       	xor	r14,	r8	;
    4e48:	0f ed       	xor	r13,	r15	;
    4e4a:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4e4e:	0c ee       	xor	r14,	r12	;
    4e50:	1d e1 0e 00 	xor	14(r1),	r13	;0x0000e
    4e54:	0c d8       	bis	r8,	r12	;
    4e56:	0d df       	bis	r15,	r13	;
    4e58:	1c e1 0c 00 	xor	12(r1),	r12	;0x0000c
    4e5c:	1d e1 28 00 	xor	40(r1),	r13	;0x00028
    4e60:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4e64:	b0 12 c4 57 	call	#22468		;#0x57c4
    4e68:	0e 4c       	mov	r12,	r14	;
    4e6a:	0f 4d       	mov	r13,	r15	;
    4e6c:	08 47       	mov	r7,	r8	;
    4e6e:	08 5c       	add	r12,	r8	;
    4e70:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    4e74:	0c 46       	mov	r6,	r12	;
    4e76:	0c 6d       	addc	r13,	r12	;
    4e78:	81 4c 02 00 	mov	r12,	2(r1)	;
    4e7c:	0c 48       	mov	r8,	r12	;
    4e7e:	0c ee       	xor	r14,	r12	;
    4e80:	1d 41 02 00 	mov	2(r1),	r13	;
    4e84:	0d ef       	xor	r15,	r13	;
    4e86:	07 ee       	xor	r14,	r7	;
    4e88:	06 ef       	xor	r15,	r6	;
    4e8a:	0c d7       	bis	r7,	r12	;
    4e8c:	0d d6       	bis	r6,	r13	;
    4e8e:	0c e8       	xor	r8,	r12	;
    4e90:	1d e1 02 00 	xor	2(r1),	r13	;
    4e94:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4e98:	b0 12 c4 57 	call	#22468		;#0x57c4
    4e9c:	0c 5a       	add	r10,	r12	;
    4e9e:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    4ea2:	4c 43       	clr.b	r12		;
    4ea4:	0d 6c       	addc	r12,	r13	;
    4ea6:	81 4d 22 00 	mov	r13,	34(r1)	; 0x0022
    4eaa:	b1 50 10 00 	add	#16,	18(r1)	;#0x0010, 0x0012
    4eae:	12 00 
    4eb0:	91 91 6a 00 	cmp	106(r1),18(r1)	;0x0006a, 0x0012
    4eb4:	12 00 
    4eb6:	02 24       	jz	$+6      	;abs 0x4ebc
    4eb8:	30 40 aa 42 	br	#0x42aa		;

00004ebc <.L2>:
    4ebc:	16 41 32 00 	mov	50(r1),	r6	;0x00032
    4ec0:	96 41 20 00 	mov	32(r1),	0(r6)	;0x00020
    4ec4:	00 00 
    4ec6:	96 41 24 00 	mov	36(r1),	2(r6)	;0x00024
    4eca:	02 00 
    4ecc:	96 41 14 00 	mov	20(r1),	4(r6)	;0x00014
    4ed0:	04 00 
    4ed2:	96 41 26 00 	mov	38(r1),	6(r6)	;0x00026
    4ed6:	06 00 
    4ed8:	96 41 0c 00 	mov	12(r1),	8(r6)	;0x0000c
    4edc:	08 00 
    4ede:	96 41 28 00 	mov	40(r1),	10(r6)	;0x00028, 0x000a
    4ee2:	0a 00 
    4ee4:	96 41 0e 00 	mov	14(r1),	12(r6)	;0x0000e, 0x000c
    4ee8:	0c 00 
    4eea:	96 41 02 00 	mov	2(r1),	14(r6)	; 0x000e
    4eee:	0e 00 
    4ef0:	96 41 18 00 	mov	24(r1),	16(r6)	;0x00018, 0x0010
    4ef4:	10 00 
    4ef6:	96 41 22 00 	mov	34(r1),	18(r6)	;0x00022, 0x0012
    4efa:	12 00 
    4efc:	31 50 74 00 	add	#116,	r1	;#0x0074
    4f00:	34 41       	pop	r4		;
    4f02:	35 41       	pop	r5		;
    4f04:	36 41       	pop	r6		;
    4f06:	37 41       	pop	r7		;
    4f08:	38 41       	pop	r8		;
    4f0a:	3a 41       	pop	r10		;
    4f0c:	a1 41 02 00 	mov	@r1,	2(r1)	;
    4f10:	21 53       	incd	r1		;
    4f12:	30 41       	ret			

00004f14 <Poly1305_Init>:
    4f14:	0a 12       	push	r10		;
    4f16:	5f 4d 11 00 	mov.b	17(r13),r15	;0x00011
    4f1a:	0f 5f       	rla	r15		;
    4f1c:	0f 5f       	rla	r15		;
    4f1e:	0f 5f       	rla	r15		;
    4f20:	0f 5f       	rla	r15		;
    4f22:	0f 5f       	rla	r15		;
    4f24:	0f 5f       	rla	r15		;
    4f26:	0f 5f       	rla	r15		;
    4f28:	0f 5f       	rla	r15		;
    4f2a:	5e 4d 13 00 	mov.b	19(r13),r14	;0x00013
    4f2e:	0e 5e       	rla	r14		;
    4f30:	0e 5e       	rla	r14		;
    4f32:	0e 5e       	rla	r14		;
    4f34:	0e 5e       	rla	r14		;
    4f36:	0e 5e       	rla	r14		;
    4f38:	0e 5e       	rla	r14		;
    4f3a:	0e 5e       	rla	r14		;
    4f3c:	0e 5e       	rla	r14		;
    4f3e:	5a 4d 12 00 	mov.b	18(r13),r10	;0x00012
    4f42:	0e da       	bis	r10,	r14	;
    4f44:	5a 4d 10 00 	mov.b	16(r13),r10	;0x00010
    4f48:	0a df       	bis	r15,	r10	;
    4f4a:	8c 4a c0 00 	mov	r10,	192(r12); 0x00c0
    4f4e:	8c 4e c2 00 	mov	r14,	194(r12); 0x00c2
    4f52:	5f 4d 15 00 	mov.b	21(r13),r15	;0x00015
    4f56:	0f 5f       	rla	r15		;
    4f58:	0f 5f       	rla	r15		;
    4f5a:	0f 5f       	rla	r15		;
    4f5c:	0f 5f       	rla	r15		;
    4f5e:	0f 5f       	rla	r15		;
    4f60:	0f 5f       	rla	r15		;
    4f62:	0f 5f       	rla	r15		;
    4f64:	0f 5f       	rla	r15		;
    4f66:	5e 4d 17 00 	mov.b	23(r13),r14	;0x00017
    4f6a:	0e 5e       	rla	r14		;
    4f6c:	0e 5e       	rla	r14		;
    4f6e:	0e 5e       	rla	r14		;
    4f70:	0e 5e       	rla	r14		;
    4f72:	0e 5e       	rla	r14		;
    4f74:	0e 5e       	rla	r14		;
    4f76:	0e 5e       	rla	r14		;
    4f78:	0e 5e       	rla	r14		;
    4f7a:	5a 4d 16 00 	mov.b	22(r13),r10	;0x00016
    4f7e:	0e da       	bis	r10,	r14	;
    4f80:	5a 4d 14 00 	mov.b	20(r13),r10	;0x00014
    4f84:	0a df       	bis	r15,	r10	;
    4f86:	8c 4a c4 00 	mov	r10,	196(r12); 0x00c4
    4f8a:	8c 4e c6 00 	mov	r14,	198(r12); 0x00c6
    4f8e:	5f 4d 19 00 	mov.b	25(r13),r15	;0x00019
    4f92:	0f 5f       	rla	r15		;
    4f94:	0f 5f       	rla	r15		;
    4f96:	0f 5f       	rla	r15		;
    4f98:	0f 5f       	rla	r15		;
    4f9a:	0f 5f       	rla	r15		;
    4f9c:	0f 5f       	rla	r15		;
    4f9e:	0f 5f       	rla	r15		;
    4fa0:	0f 5f       	rla	r15		;
    4fa2:	5e 4d 1b 00 	mov.b	27(r13),r14	;0x0001b
    4fa6:	0e 5e       	rla	r14		;
    4fa8:	0e 5e       	rla	r14		;
    4faa:	0e 5e       	rla	r14		;
    4fac:	0e 5e       	rla	r14		;
    4fae:	0e 5e       	rla	r14		;
    4fb0:	0e 5e       	rla	r14		;
    4fb2:	0e 5e       	rla	r14		;
    4fb4:	0e 5e       	rla	r14		;
    4fb6:	5a 4d 1a 00 	mov.b	26(r13),r10	;0x0001a
    4fba:	0e da       	bis	r10,	r14	;
    4fbc:	5a 4d 18 00 	mov.b	24(r13),r10	;0x00018
    4fc0:	0a df       	bis	r15,	r10	;
    4fc2:	8c 4a c8 00 	mov	r10,	200(r12); 0x00c8
    4fc6:	8c 4e ca 00 	mov	r14,	202(r12); 0x00ca
    4fca:	5f 4d 1d 00 	mov.b	29(r13),r15	;0x0001d
    4fce:	0f 5f       	rla	r15		;
    4fd0:	0f 5f       	rla	r15		;
    4fd2:	0f 5f       	rla	r15		;
    4fd4:	0f 5f       	rla	r15		;
    4fd6:	0f 5f       	rla	r15		;
    4fd8:	0f 5f       	rla	r15		;
    4fda:	0f 5f       	rla	r15		;
    4fdc:	0f 5f       	rla	r15		;
    4fde:	5e 4d 1f 00 	mov.b	31(r13),r14	;0x0001f
    4fe2:	0e 5e       	rla	r14		;
    4fe4:	0e 5e       	rla	r14		;
    4fe6:	0e 5e       	rla	r14		;
    4fe8:	0e 5e       	rla	r14		;
    4fea:	0e 5e       	rla	r14		;
    4fec:	0e 5e       	rla	r14		;
    4fee:	0e 5e       	rla	r14		;
    4ff0:	0e 5e       	rla	r14		;
    4ff2:	5a 4d 1e 00 	mov.b	30(r13),r10	;0x0001e
    4ff6:	0e da       	bis	r10,	r14	;
    4ff8:	5a 4d 1c 00 	mov.b	28(r13),r10	;0x0001c
    4ffc:	0a df       	bis	r15,	r10	;
    4ffe:	8c 4a cc 00 	mov	r10,	204(r12); 0x00cc
    5002:	8c 4e ce 00 	mov	r14,	206(r12); 0x00ce
    5006:	8c 43 00 00 	mov	#0,	0(r12)	;r3 As==00
    500a:	8c 43 02 00 	mov	#0,	2(r12)	;r3 As==00
    500e:	8c 43 04 00 	mov	#0,	4(r12)	;r3 As==00
    5012:	8c 43 06 00 	mov	#0,	6(r12)	;r3 As==00
    5016:	8c 43 08 00 	mov	#0,	8(r12)	;r3 As==00
    501a:	8c 43 0a 00 	mov	#0,	10(r12)	;r3 As==00, 0x000a
    501e:	8c 43 0c 00 	mov	#0,	12(r12)	;r3 As==00, 0x000c
    5022:	8c 43 0e 00 	mov	#0,	14(r12)	;r3 As==00, 0x000e
    5026:	8c 43 10 00 	mov	#0,	16(r12)	;r3 As==00, 0x0010
    502a:	8c 43 12 00 	mov	#0,	18(r12)	;r3 As==00, 0x0012
    502e:	5f 4d 01 00 	mov.b	1(r13),	r15	;
    5032:	0f 5f       	rla	r15		;
    5034:	0f 5f       	rla	r15		;
    5036:	0f 5f       	rla	r15		;
    5038:	0f 5f       	rla	r15		;
    503a:	0f 5f       	rla	r15		;
    503c:	0f 5f       	rla	r15		;
    503e:	0f 5f       	rla	r15		;
    5040:	0f 5f       	rla	r15		;
    5042:	5e 4d 03 00 	mov.b	3(r13),	r14	;
    5046:	0e 5e       	rla	r14		;
    5048:	0e 5e       	rla	r14		;
    504a:	0e 5e       	rla	r14		;
    504c:	0e 5e       	rla	r14		;
    504e:	0e 5e       	rla	r14		;
    5050:	0e 5e       	rla	r14		;
    5052:	0e 5e       	rla	r14		;
    5054:	0e 5e       	rla	r14		;
    5056:	5a 4d 02 00 	mov.b	2(r13),	r10	;
    505a:	0e da       	bis	r10,	r14	;
    505c:	6a 4d       	mov.b	@r13,	r10	;
    505e:	0a df       	bis	r15,	r10	;
    5060:	8c 4a 14 00 	mov	r10,	20(r12)	; 0x0014
    5064:	3e f0 ff 0f 	and	#4095,	r14	;#0x0fff
    5068:	8c 4e 16 00 	mov	r14,	22(r12)	; 0x0016
    506c:	5f 4d 05 00 	mov.b	5(r13),	r15	;
    5070:	0f 5f       	rla	r15		;
    5072:	0f 5f       	rla	r15		;
    5074:	0f 5f       	rla	r15		;
    5076:	0f 5f       	rla	r15		;
    5078:	0f 5f       	rla	r15		;
    507a:	0f 5f       	rla	r15		;
    507c:	0f 5f       	rla	r15		;
    507e:	0f 5f       	rla	r15		;
    5080:	5e 4d 04 00 	mov.b	4(r13),	r14	;
    5084:	0f de       	bis	r14,	r15	;
    5086:	5e 4d 07 00 	mov.b	7(r13),	r14	;
    508a:	0e 5e       	rla	r14		;
    508c:	0e 5e       	rla	r14		;
    508e:	0e 5e       	rla	r14		;
    5090:	0e 5e       	rla	r14		;
    5092:	0e 5e       	rla	r14		;
    5094:	0e 5e       	rla	r14		;
    5096:	0e 5e       	rla	r14		;
    5098:	0e 5e       	rla	r14		;
    509a:	5a 4d 06 00 	mov.b	6(r13),	r10	;
    509e:	0e da       	bis	r10,	r14	;
    50a0:	3f f0 fc ff 	and	#-4,	r15	;#0xfffc
    50a4:	8c 4f 18 00 	mov	r15,	24(r12)	; 0x0018
    50a8:	3e f0 ff 0f 	and	#4095,	r14	;#0x0fff
    50ac:	8c 4e 1a 00 	mov	r14,	26(r12)	; 0x001a
    50b0:	5f 4d 09 00 	mov.b	9(r13),	r15	;
    50b4:	0f 5f       	rla	r15		;
    50b6:	0f 5f       	rla	r15		;
    50b8:	0f 5f       	rla	r15		;
    50ba:	0f 5f       	rla	r15		;
    50bc:	0f 5f       	rla	r15		;
    50be:	0f 5f       	rla	r15		;
    50c0:	0f 5f       	rla	r15		;
    50c2:	0f 5f       	rla	r15		;
    50c4:	5e 4d 08 00 	mov.b	8(r13),	r14	;
    50c8:	0f de       	bis	r14,	r15	;
    50ca:	5e 4d 0b 00 	mov.b	11(r13),r14	;0x0000b
    50ce:	0e 5e       	rla	r14		;
    50d0:	0e 5e       	rla	r14		;
    50d2:	0e 5e       	rla	r14		;
    50d4:	0e 5e       	rla	r14		;
    50d6:	0e 5e       	rla	r14		;
    50d8:	0e 5e       	rla	r14		;
    50da:	0e 5e       	rla	r14		;
    50dc:	0e 5e       	rla	r14		;
    50de:	5a 4d 0a 00 	mov.b	10(r13),r10	;0x0000a
    50e2:	0e da       	bis	r10,	r14	;
    50e4:	3f f0 fc ff 	and	#-4,	r15	;#0xfffc
    50e8:	8c 4f 1c 00 	mov	r15,	28(r12)	; 0x001c
    50ec:	3e f0 ff 0f 	and	#4095,	r14	;#0x0fff
    50f0:	8c 4e 1e 00 	mov	r14,	30(r12)	; 0x001e
    50f4:	5f 4d 0d 00 	mov.b	13(r13),r15	;0x0000d
    50f8:	0f 5f       	rla	r15		;
    50fa:	0f 5f       	rla	r15		;
    50fc:	0f 5f       	rla	r15		;
    50fe:	0f 5f       	rla	r15		;
    5100:	0f 5f       	rla	r15		;
    5102:	0f 5f       	rla	r15		;
    5104:	0f 5f       	rla	r15		;
    5106:	0f 5f       	rla	r15		;
    5108:	5e 4d 0c 00 	mov.b	12(r13),r14	;0x0000c
    510c:	0f de       	bis	r14,	r15	;
    510e:	5e 4d 0f 00 	mov.b	15(r13),r14	;0x0000f
    5112:	0e 5e       	rla	r14		;
    5114:	0e 5e       	rla	r14		;
    5116:	0e 5e       	rla	r14		;
    5118:	0e 5e       	rla	r14		;
    511a:	0e 5e       	rla	r14		;
    511c:	0e 5e       	rla	r14		;
    511e:	0e 5e       	rla	r14		;
    5120:	0e 5e       	rla	r14		;
    5122:	5d 4d 0e 00 	mov.b	14(r13),r13	;0x0000e
    5126:	0d de       	bis	r14,	r13	;
    5128:	3f f0 fc ff 	and	#-4,	r15	;#0xfffc
    512c:	8c 4f 20 00 	mov	r15,	32(r12)	; 0x0020
    5130:	3d f0 ff 0f 	and	#4095,	r13	;#0x0fff
    5134:	8c 4d 22 00 	mov	r13,	34(r12)	; 0x0022
    5138:	8c 43 e0 00 	mov	#0,	224(r12);r3 As==00, 0x00e0
    513c:	3a 41       	pop	r10		;
    513e:	30 41       	ret			

00005140 <Poly1305_Update>:
    5140:	0a 12       	push	r10		;
    5142:	08 12       	push	r8		;
    5144:	07 12       	push	r7		;
    5146:	06 12       	push	r6		;
    5148:	05 12       	push	r5		;
    514a:	04 12       	push	r4		;
    514c:	21 83       	decd	r1		;
    514e:	07 4c       	mov	r12,	r7	;
    5150:	06 4d       	mov	r13,	r6	;
    5152:	0a 4e       	mov	r14,	r10	;
    5154:	18 4c e0 00 	mov	224(r12),r8	;0x000e0
    5158:	08 93       	cmp	#0,	r8	;r3 As==00
    515a:	1c 24       	jz	$+58     	;abs 0x5194
    515c:	35 40 10 00 	mov	#16,	r5	;#0x0010
    5160:	05 88       	sub	r8,	r5	;
    5162:	04 4c       	mov	r12,	r4	;
    5164:	34 50 d0 00 	add	#208,	r4	;#0x00d0
    5168:	0c 44       	mov	r4,	r12	;
    516a:	0c 58       	add	r8,	r12	;
    516c:	0e 95       	cmp	r5,	r14	;
    516e:	39 28       	jnc	$+116    	;abs 0x51e2
    5170:	3e 40 10 00 	mov	#16,	r14	;#0x0010
    5174:	0e 88       	sub	r8,	r14	;
    5176:	b0 12 86 57 	call	#22406		;#0x5786
    517a:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    517e:	5f 43       	mov.b	#1,	r15	;r3 As==01
    5180:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
    5184:	0d 44       	mov	r4,	r13	;
    5186:	0c 47       	mov	r7,	r12	;
    5188:	b0 12 54 41 	call	#16724		;#0x4154
    518c:	06 55       	add	r5,	r6	;
    518e:	3a 50 f0 ff 	add	#-16,	r10	;#0xfff0
    5192:	0a 58       	add	r8,	r10	;

00005194 <.L134>:
    5194:	08 4a       	mov	r10,	r8	;
    5196:	78 f0 0f 00 	and.b	#15,	r8	;#0x000f
    519a:	3a f0 f0 ff 	and	#-16,	r10	;#0xfff0
    519e:	7c 40 0f 00 	mov.b	#15,	r12	;#0x000f
    51a2:	0c 9a       	cmp	r10,	r12	;
    51a4:	14 28       	jnc	$+42     	;abs 0x51ce

000051a6 <.L137>:
    51a6:	08 93       	cmp	#0,	r8	;r3 As==00
    51a8:	0a 20       	jnz	$+22     	;abs 0x51be

000051aa <.L138>:
    51aa:	87 48 e0 00 	mov	r8,	224(r7)	; 0x00e0
    51ae:	21 53       	incd	r1		;
    51b0:	34 41       	pop	r4		;
    51b2:	35 41       	pop	r5		;
    51b4:	36 41       	pop	r6		;
    51b6:	37 41       	pop	r7		;
    51b8:	38 41       	pop	r8		;
    51ba:	3a 41       	pop	r10		;
    51bc:	30 41       	ret			

000051be <.L146>:
    51be:	0e 48       	mov	r8,	r14	;
    51c0:	0d 46       	mov	r6,	r13	;
    51c2:	0c 47       	mov	r7,	r12	;
    51c4:	3c 50 d0 00 	add	#208,	r12	;#0x00d0
    51c8:	b0 12 86 57 	call	#22406		;#0x5786
    51cc:	ee 3f       	jmp	$-34     	;abs 0x51aa

000051ce <.L145>:
    51ce:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    51d2:	5f 43       	mov.b	#1,	r15	;r3 As==01
    51d4:	0e 4a       	mov	r10,	r14	;
    51d6:	0d 46       	mov	r6,	r13	;
    51d8:	0c 47       	mov	r7,	r12	;
    51da:	b0 12 54 41 	call	#16724		;#0x4154
    51de:	06 5a       	add	r10,	r6	;
    51e0:	e2 3f       	jmp	$-58     	;abs 0x51a6

000051e2 <.L135>:
    51e2:	b0 12 86 57 	call	#22406		;#0x5786
    51e6:	08 5a       	add	r10,	r8	;
    51e8:	87 48 e0 00 	mov	r8,	224(r7)	; 0x00e0
    51ec:	21 53       	incd	r1		;
    51ee:	34 41       	pop	r4		;
    51f0:	35 41       	pop	r5		;
    51f2:	36 41       	pop	r6		;
    51f4:	37 41       	pop	r7		;
    51f6:	38 41       	pop	r8		;
    51f8:	3a 41       	pop	r10		;
    51fa:	30 41       	ret			

000051fc <Poly1305_Final>:
    51fc:	0a 12       	push	r10		;
    51fe:	08 12       	push	r8		;
    5200:	07 12       	push	r7		;
    5202:	06 12       	push	r6		;
    5204:	05 12       	push	r5		;
    5206:	04 12       	push	r4		;
    5208:	31 80 2e 00 	sub	#46,	r1	;#0x002e
    520c:	05 4c       	mov	r12,	r5	;
    520e:	06 4d       	mov	r13,	r6	;
    5210:	1c 4c e0 00 	mov	224(r12),r12	;0x000e0
    5214:	0c 93       	cmp	#0,	r12	;r3 As==00
    5216:	20 24       	jz	$+66     	;abs 0x5258
    5218:	0d 45       	mov	r5,	r13	;
    521a:	0d 5c       	add	r12,	r13	;
    521c:	dd 43 d0 00 	mov.b	#1,	208(r13);r3 As==01, 0x00d0
    5220:	0d 4c       	mov	r12,	r13	;
    5222:	1d 53       	inc	r13		;
    5224:	7a 40 0f 00 	mov.b	#15,	r10	;#0x000f
    5228:	0a 9d       	cmp	r13,	r10	;
    522a:	0b 28       	jnc	$+24     	;abs 0x5242
    522c:	3c 50 d1 00 	add	#209,	r12	;#0x00d1
    5230:	0c 55       	add	r5,	r12	;
    5232:	0d 45       	mov	r5,	r13	;
    5234:	3d 50 e0 00 	add	#224,	r13	;#0x00e0

00005238 <.L150>:
    5238:	cc 43 00 00 	mov.b	#0,	0(r12)	;r3 As==00
    523c:	1c 53       	inc	r12		;
    523e:	0d 9c       	cmp	r12,	r13	;
    5240:	fb 23       	jnz	$-8      	;abs 0x5238

00005242 <.L149>:
    5242:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    5246:	4f 43       	clr.b	r15		;
    5248:	7e 40 10 00 	mov.b	#16,	r14	;#0x0010
    524c:	0d 45       	mov	r5,	r13	;
    524e:	3d 50 d0 00 	add	#208,	r13	;#0x00d0
    5252:	0c 45       	mov	r5,	r12	;
    5254:	b0 12 54 41 	call	#16724		;#0x4154

00005258 <.L148>:
    5258:	24 45       	mov	@r5,	r4	;
    525a:	17 45 02 00 	mov	2(r5),	r7	;
    525e:	91 45 04 00 	mov	4(r5),	34(r1)	; 0x0022
    5262:	22 00 
    5264:	91 45 06 00 	mov	6(r5),	18(r1)	; 0x0012
    5268:	12 00 
    526a:	91 45 08 00 	mov	8(r5),	20(r1)	; 0x0014
    526e:	14 00 
    5270:	91 45 0a 00 	mov	10(r5),	10(r1)	;0x0000a, 0x000a
    5274:	0a 00 
    5276:	91 45 0c 00 	mov	12(r5),	28(r1)	;0x0000c, 0x001c
    527a:	1c 00 
    527c:	91 45 0e 00 	mov	14(r5),	26(r1)	;0x0000e, 0x001a
    5280:	1a 00 
    5282:	0c 44       	mov	r4,	r12	;
    5284:	3c 50 05 00 	add	#5,	r12	;
    5288:	81 4c 2a 00 	mov	r12,	42(r1)	; 0x002a
    528c:	0d 47       	mov	r7,	r13	;
    528e:	0d 63       	adc	r13		;
    5290:	81 4d 2c 00 	mov	r13,	44(r1)	; 0x002c
    5294:	0d 47       	mov	r7,	r13	;
    5296:	08 4c       	mov	r12,	r8	;
    5298:	5c 43       	mov.b	#1,	r12	;r3 As==01
    529a:	34 90 fb ff 	cmp	#-5,	r4	;#0xfffb
    529e:	01 2c       	jc	$+4      	;abs 0x52a2
    52a0:	4c 43       	clr.b	r12		;

000052a2 <.L151>:
    52a2:	0c 5d       	add	r13,	r12	;
    52a4:	5a 43       	mov.b	#1,	r10	;r3 As==01
    52a6:	0c 9d       	cmp	r13,	r12	;
    52a8:	01 28       	jnc	$+4      	;abs 0x52ac
    52aa:	4a 43       	clr.b	r10		;

000052ac <.L153>:
    52ac:	09 4c       	mov	r12,	r9	;
    52ae:	0a d3       	bis	#0,	r10	;r3 As==00
    52b0:	4b 43       	clr.b	r11		;
    52b2:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    52b6:	b0 12 ca 57 	call	#22474		;#0x57ca
    52ba:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    52be:	0c 5a       	add	r10,	r12	;
    52c0:	58 43       	mov.b	#1,	r8	;r3 As==01
    52c2:	0c 9a       	cmp	r10,	r12	;
    52c4:	01 28       	jnc	$+4      	;abs 0x52c8
    52c6:	48 43       	clr.b	r8		;

000052c8 <.L156>:
    52c8:	1d 51 12 00 	add	18(r1),	r13	;0x00012
    52cc:	5a 43       	mov.b	#1,	r10	;r3 As==01
    52ce:	1d 91 12 00 	cmp	18(r1),	r13	;0x00012
    52d2:	01 28       	jnc	$+4      	;abs 0x52d6
    52d4:	4a 43       	clr.b	r10		;

000052d6 <.L157>:
    52d6:	08 5d       	add	r13,	r8	;
    52d8:	81 48 0e 00 	mov	r8,	14(r1)	; 0x000e
    52dc:	58 43       	mov.b	#1,	r8	;r3 As==01
    52de:	81 9d 0e 00 	cmp	r13,	14(r1)	; 0x000e
    52e2:	01 28       	jnc	$+4      	;abs 0x52e6
    52e4:	48 43       	clr.b	r8		;

000052e6 <.L158>:
    52e6:	0a d8       	bis	r8,	r10	;
    52e8:	4b 43       	clr.b	r11		;
    52ea:	0a 5e       	add	r14,	r10	;
    52ec:	5d 43       	mov.b	#1,	r13	;r3 As==01
    52ee:	0a 9e       	cmp	r14,	r10	;
    52f0:	01 28       	jnc	$+4      	;abs 0x52f4
    52f2:	4d 43       	clr.b	r13		;

000052f4 <.L160>:
    52f4:	0b dd       	bis	r13,	r11	;
    52f6:	08 4c       	mov	r12,	r8	;
    52f8:	81 4c 24 00 	mov	r12,	36(r1)	; 0x0024
    52fc:	19 41 0e 00 	mov	14(r1),	r9	;0x0000e
    5300:	0b 5f       	add	r15,	r11	;
    5302:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    5306:	b0 12 ca 57 	call	#22474		;#0x57ca
    530a:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    530e:	0c 58       	add	r8,	r12	;
    5310:	5a 43       	mov.b	#1,	r10	;r3 As==01
    5312:	0c 98       	cmp	r8,	r12	;
    5314:	01 28       	jnc	$+4      	;abs 0x5318
    5316:	4a 43       	clr.b	r10		;

00005318 <.L161>:
    5318:	1d 51 0a 00 	add	10(r1),	r13	;0x0000a
    531c:	58 43       	mov.b	#1,	r8	;r3 As==01
    531e:	1d 91 0a 00 	cmp	10(r1),	r13	;0x0000a
    5322:	01 28       	jnc	$+4      	;abs 0x5326
    5324:	48 43       	clr.b	r8		;

00005326 <.L162>:
    5326:	0a 5d       	add	r13,	r10	;
    5328:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    532c:	5a 43       	mov.b	#1,	r10	;r3 As==01
    532e:	81 9d 1e 00 	cmp	r13,	30(r1)	; 0x001e
    5332:	01 28       	jnc	$+4      	;abs 0x5336
    5334:	4a 43       	clr.b	r10		;

00005336 <.L163>:
    5336:	08 da       	bis	r10,	r8	;
    5338:	4b 43       	clr.b	r11		;
    533a:	0a 48       	mov	r8,	r10	;
    533c:	0a 5e       	add	r14,	r10	;
    533e:	5d 43       	mov.b	#1,	r13	;r3 As==01
    5340:	0a 9e       	cmp	r14,	r10	;
    5342:	01 28       	jnc	$+4      	;abs 0x5346
    5344:	4d 43       	clr.b	r13		;

00005346 <.L165>:
    5346:	0b dd       	bis	r13,	r11	;
    5348:	08 4c       	mov	r12,	r8	;
    534a:	81 4c 26 00 	mov	r12,	38(r1)	; 0x0026
    534e:	19 41 1e 00 	mov	30(r1),	r9	;0x0001e
    5352:	0b 5f       	add	r15,	r11	;
    5354:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    5358:	b0 12 ca 57 	call	#22474		;#0x57ca
    535c:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    5360:	0c 5a       	add	r10,	r12	;
    5362:	58 43       	mov.b	#1,	r8	;r3 As==01
    5364:	0c 9a       	cmp	r10,	r12	;
    5366:	01 28       	jnc	$+4      	;abs 0x536a
    5368:	48 43       	clr.b	r8		;

0000536a <.L166>:
    536a:	1d 51 1a 00 	add	26(r1),	r13	;0x0001a
    536e:	5a 43       	mov.b	#1,	r10	;r3 As==01
    5370:	1d 91 1a 00 	cmp	26(r1),	r13	;0x0001a
    5374:	01 28       	jnc	$+4      	;abs 0x5378
    5376:	4a 43       	clr.b	r10		;

00005378 <.L167>:
    5378:	08 5d       	add	r13,	r8	;
    537a:	81 48 20 00 	mov	r8,	32(r1)	; 0x0020
    537e:	58 43       	mov.b	#1,	r8	;r3 As==01
    5380:	81 9d 20 00 	cmp	r13,	32(r1)	; 0x0020
    5384:	01 28       	jnc	$+4      	;abs 0x5388
    5386:	48 43       	clr.b	r8		;

00005388 <.L168>:
    5388:	0a d8       	bis	r8,	r10	;
    538a:	4b 43       	clr.b	r11		;
    538c:	0a 5e       	add	r14,	r10	;
    538e:	5d 43       	mov.b	#1,	r13	;r3 As==01
    5390:	0a 9e       	cmp	r14,	r10	;
    5392:	01 28       	jnc	$+4      	;abs 0x5396
    5394:	4d 43       	clr.b	r13		;

00005396 <.L170>:
    5396:	0b dd       	bis	r13,	r11	;
    5398:	08 4c       	mov	r12,	r8	;
    539a:	81 4c 28 00 	mov	r12,	40(r1)	; 0x0028
    539e:	19 41 20 00 	mov	32(r1),	r9	;0x00020
    53a2:	0b 5f       	add	r15,	r11	;
    53a4:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    53a8:	b0 12 ca 57 	call	#22474		;#0x57ca
    53ac:	81 4c 02 00 	mov	r12,	2(r1)	;
    53b0:	81 4d 04 00 	mov	r13,	4(r1)	;
    53b4:	81 4e 06 00 	mov	r14,	6(r1)	;
    53b8:	81 4f 08 00 	mov	r15,	8(r1)	;
    53bc:	1c 45 10 00 	mov	16(r5),	r12	;0x00010
    53c0:	1d 45 12 00 	mov	18(r5),	r13	;0x00012
    53c4:	1c 51 02 00 	add	2(r1),	r12	;
    53c8:	1d 61 04 00 	addc	4(r1),	r13	;
    53cc:	12 c3       	clrc			
    53ce:	0d 10       	rrc	r13		;
    53d0:	0c 10       	rrc	r12		;
    53d2:	12 c3       	clrc			
    53d4:	0d 10       	rrc	r13		;
    53d6:	0c 10       	rrc	r12		;
    53d8:	4e 43       	clr.b	r14		;
    53da:	4f 43       	clr.b	r15		;
    53dc:	0e 8c       	sub	r12,	r14	;
    53de:	0f 7d       	subc	r13,	r15	;
    53e0:	81 4e 02 00 	mov	r14,	2(r1)	;
    53e4:	81 4f 04 00 	mov	r15,	4(r1)	;
    53e8:	0a 4c       	mov	r12,	r10	;
    53ea:	3a 53       	add	#-1,	r10	;r3 As==11
    53ec:	0f 4d       	mov	r13,	r15	;
    53ee:	3f 63       	addc	#-1,	r15	;r3 As==11
    53f0:	0d 44       	mov	r4,	r13	;
    53f2:	0d fa       	and	r10,	r13	;
    53f4:	0b 47       	mov	r7,	r11	;
    53f6:	0b ff       	and	r15,	r11	;
    53f8:	17 41 2a 00 	mov	42(r1),	r7	;0x0002a
    53fc:	07 fe       	and	r14,	r7	;
    53fe:	1e 41 2c 00 	mov	44(r1),	r14	;0x0002c
    5402:	1e f1 04 00 	and	4(r1),	r14	;
    5406:	0c 47       	mov	r7,	r12	;
    5408:	0c dd       	bis	r13,	r12	;
    540a:	08 4e       	mov	r14,	r8	;
    540c:	08 db       	bis	r11,	r8	;
    540e:	14 41 22 00 	mov	34(r1),	r4	;0x00022
    5412:	04 fa       	and	r10,	r4	;
    5414:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    5418:	07 ff       	and	r15,	r7	;
    541a:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    541e:	0d fa       	and	r10,	r13	;
    5420:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    5424:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    5428:	0d ff       	and	r15,	r13	;
    542a:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    542e:	1a f1 1c 00 	and	28(r1),	r10	;0x0001c
    5432:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    5436:	1f f1 1a 00 	and	26(r1),	r15	;0x0001a
    543a:	81 4f 1a 00 	mov	r15,	26(r1)	; 0x001a
    543e:	1d 45 c0 00 	mov	192(r5),r13	;0x000c0
    5442:	1f 45 c2 00 	mov	194(r5),r15	;0x000c2
    5446:	0a 4c       	mov	r12,	r10	;
    5448:	0a 5d       	add	r13,	r10	;
    544a:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    544e:	08 6f       	addc	r15,	r8	;
    5450:	81 48 18 00 	mov	r8,	24(r1)	; 0x0018
    5454:	0a 4c       	mov	r12,	r10	;
    5456:	0e db       	bis	r11,	r14	;
    5458:	08 4d       	mov	r13,	r8	;
    545a:	0c 4f       	mov	r15,	r12	;
    545c:	08 5a       	add	r10,	r8	;
    545e:	5d 43       	mov.b	#1,	r13	;r3 As==01
    5460:	08 9a       	cmp	r10,	r8	;
    5462:	01 28       	jnc	$+4      	;abs 0x5466
    5464:	4d 43       	clr.b	r13		;

00005466 <.L171>:
    5466:	0c 5e       	add	r14,	r12	;
    5468:	5f 43       	mov.b	#1,	r15	;r3 As==01
    546a:	0c 9e       	cmp	r14,	r12	;
    546c:	01 28       	jnc	$+4      	;abs 0x5470
    546e:	4f 43       	clr.b	r15		;

00005470 <.L172>:
    5470:	0d 5c       	add	r12,	r13	;
    5472:	5a 43       	mov.b	#1,	r10	;r3 As==01
    5474:	0d 9c       	cmp	r12,	r13	;
    5476:	01 28       	jnc	$+4      	;abs 0x547a
    5478:	4a 43       	clr.b	r10		;

0000547a <.L173>:
    547a:	09 4d       	mov	r13,	r9	;
    547c:	0a df       	bis	r15,	r10	;
    547e:	4b 43       	clr.b	r11		;
    5480:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    5484:	b0 12 ca 57 	call	#22474		;#0x57ca
    5488:	18 41 24 00 	mov	36(r1),	r8	;0x00024
    548c:	18 f1 02 00 	and	2(r1),	r8	;
    5490:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e
    5494:	1a f1 04 00 	and	4(r1),	r10	;
    5498:	07 da       	bis	r10,	r7	;
    549a:	0a 48       	mov	r8,	r10	;
    549c:	0a d4       	bis	r4,	r10	;
    549e:	04 4a       	mov	r10,	r4	;
    54a0:	1a 45 c4 00 	mov	196(r5),r10	;0x000c4
    54a4:	18 45 c6 00 	mov	198(r5),r8	;0x000c6
    54a8:	0a 54       	add	r4,	r10	;
    54aa:	5b 43       	mov.b	#1,	r11	;r3 As==01
    54ac:	0a 94       	cmp	r4,	r10	;
    54ae:	01 28       	jnc	$+4      	;abs 0x54b2
    54b0:	4b 43       	clr.b	r11		;

000054b2 <.L176>:
    54b2:	08 57       	add	r7,	r8	;
    54b4:	54 43       	mov.b	#1,	r4	;r3 As==01
    54b6:	08 97       	cmp	r7,	r8	;
    54b8:	01 28       	jnc	$+4      	;abs 0x54bc
    54ba:	44 43       	clr.b	r4		;

000054bc <.L177>:
    54bc:	0b 58       	add	r8,	r11	;
    54be:	57 43       	mov.b	#1,	r7	;r3 As==01
    54c0:	0b 98       	cmp	r8,	r11	;
    54c2:	01 28       	jnc	$+4      	;abs 0x54c6
    54c4:	47 43       	clr.b	r7		;

000054c6 <.L178>:
    54c6:	04 d7       	bis	r7,	r4	;
    54c8:	0c 5a       	add	r10,	r12	;
    54ca:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012
    54ce:	5c 43       	mov.b	#1,	r12	;r3 As==01
    54d0:	81 9a 12 00 	cmp	r10,	18(r1)	; 0x0012
    54d4:	01 28       	jnc	$+4      	;abs 0x54d8
    54d6:	4c 43       	clr.b	r12		;

000054d8 <.L181>:
    54d8:	0d 5b       	add	r11,	r13	;
    54da:	5a 43       	mov.b	#1,	r10	;r3 As==01
    54dc:	0d 9b       	cmp	r11,	r13	;
    54de:	01 28       	jnc	$+4      	;abs 0x54e2
    54e0:	4a 43       	clr.b	r10		;

000054e2 <.L182>:
    54e2:	0c 5d       	add	r13,	r12	;
    54e4:	58 43       	mov.b	#1,	r8	;r3 As==01
    54e6:	0c 9d       	cmp	r13,	r12	;
    54e8:	01 28       	jnc	$+4      	;abs 0x54ec
    54ea:	48 43       	clr.b	r8		;

000054ec <.L183>:
    54ec:	0a d8       	bis	r8,	r10	;
    54ee:	0e 54       	add	r4,	r14	;
    54f0:	5b 43       	mov.b	#1,	r11	;r3 As==01
    54f2:	0e 94       	cmp	r4,	r14	;
    54f4:	01 28       	jnc	$+4      	;abs 0x54f8
    54f6:	4b 43       	clr.b	r11		;

000054f8 <.L184>:
    54f8:	0a 5e       	add	r14,	r10	;
    54fa:	5d 43       	mov.b	#1,	r13	;r3 As==01
    54fc:	0a 9e       	cmp	r14,	r10	;
    54fe:	01 28       	jnc	$+4      	;abs 0x5502
    5500:	4d 43       	clr.b	r13		;

00005502 <.L185>:
    5502:	0b dd       	bis	r13,	r11	;
    5504:	91 41 12 00 	mov	18(r1),	14(r1)	;0x00012, 0x000e
    5508:	0e 00 
    550a:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    550e:	18 41 12 00 	mov	18(r1),	r8	;0x00012
    5512:	09 4c       	mov	r12,	r9	;
    5514:	0b 5f       	add	r15,	r11	;
    5516:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    551a:	b0 12 ca 57 	call	#22474		;#0x57ca
    551e:	07 4c       	mov	r12,	r7	;
    5520:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    5524:	1c f1 02 00 	and	2(r1),	r12	;
    5528:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    552c:	1a f1 04 00 	and	4(r1),	r10	;
    5530:	1a d1 0a 00 	bis	10(r1),	r10	;0x0000a
    5534:	14 41 14 00 	mov	20(r1),	r4	;0x00014
    5538:	04 dc       	bis	r12,	r4	;
    553a:	18 45 c8 00 	mov	200(r5),r8	;0x000c8
    553e:	1c 45 ca 00 	mov	202(r5),r12	;0x000ca
    5542:	08 54       	add	r4,	r8	;
    5544:	5b 43       	mov.b	#1,	r11	;r3 As==01
    5546:	08 94       	cmp	r4,	r8	;
    5548:	01 28       	jnc	$+4      	;abs 0x554c
    554a:	4b 43       	clr.b	r11		;

0000554c <.L186>:
    554c:	0c 5a       	add	r10,	r12	;
    554e:	54 43       	mov.b	#1,	r4	;r3 As==01
    5550:	0c 9a       	cmp	r10,	r12	;
    5552:	01 28       	jnc	$+4      	;abs 0x5556
    5554:	44 43       	clr.b	r4		;

00005556 <.L187>:
    5556:	0b 5c       	add	r12,	r11	;
    5558:	5a 43       	mov.b	#1,	r10	;r3 As==01
    555a:	0b 9c       	cmp	r12,	r11	;
    555c:	01 28       	jnc	$+4      	;abs 0x5560
    555e:	4a 43       	clr.b	r10		;

00005560 <.L188>:
    5560:	04 da       	bis	r10,	r4	;
    5562:	07 58       	add	r8,	r7	;
    5564:	5c 43       	mov.b	#1,	r12	;r3 As==01
    5566:	07 98       	cmp	r8,	r7	;
    5568:	01 28       	jnc	$+4      	;abs 0x556c
    556a:	4c 43       	clr.b	r12		;

0000556c <.L191>:
    556c:	0d 5b       	add	r11,	r13	;
    556e:	5a 43       	mov.b	#1,	r10	;r3 As==01
    5570:	0d 9b       	cmp	r11,	r13	;
    5572:	01 28       	jnc	$+4      	;abs 0x5576
    5574:	4a 43       	clr.b	r10		;

00005576 <.L192>:
    5576:	0c 5d       	add	r13,	r12	;
    5578:	58 43       	mov.b	#1,	r8	;r3 As==01
    557a:	0c 9d       	cmp	r13,	r12	;
    557c:	01 28       	jnc	$+4      	;abs 0x5580
    557e:	48 43       	clr.b	r8		;

00005580 <.L193>:
    5580:	0a d8       	bis	r8,	r10	;
    5582:	0e 54       	add	r4,	r14	;
    5584:	5b 43       	mov.b	#1,	r11	;r3 As==01
    5586:	0e 94       	cmp	r4,	r14	;
    5588:	01 28       	jnc	$+4      	;abs 0x558c
    558a:	4b 43       	clr.b	r11		;

0000558c <.L194>:
    558c:	0a 5e       	add	r14,	r10	;
    558e:	5d 43       	mov.b	#1,	r13	;r3 As==01
    5590:	0a 9e       	cmp	r14,	r10	;
    5592:	01 28       	jnc	$+4      	;abs 0x5596
    5594:	4d 43       	clr.b	r13		;

00005596 <.L195>:
    5596:	0b dd       	bis	r13,	r11	;
    5598:	81 47 0a 00 	mov	r7,	10(r1)	; 0x000a
    559c:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    55a0:	08 47       	mov	r7,	r8	;
    55a2:	09 4c       	mov	r12,	r9	;
    55a4:	0b 5f       	add	r15,	r11	;
    55a6:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    55aa:	b0 12 ca 57 	call	#22474		;#0x57ca
    55ae:	0a 4c       	mov	r12,	r10	;
    55b0:	1c 41 28 00 	mov	40(r1),	r12	;0x00028
    55b4:	1c f1 02 00 	and	2(r1),	r12	;
    55b8:	1f 41 20 00 	mov	32(r1),	r15	;0x00020
    55bc:	1f f1 04 00 	and	4(r1),	r15	;
    55c0:	1f d1 1a 00 	bis	26(r1),	r15	;0x0001a
    55c4:	1e 41 1c 00 	mov	28(r1),	r14	;0x0001c
    55c8:	0e dc       	bis	r12,	r14	;
    55ca:	1c 45 cc 00 	mov	204(r5),r12	;0x000cc
    55ce:	15 45 ce 00 	mov	206(r5),r5	;0x000ce
    55d2:	0c 5e       	add	r14,	r12	;
    55d4:	58 43       	mov.b	#1,	r8	;r3 As==01
    55d6:	0c 9e       	cmp	r14,	r12	;
    55d8:	01 28       	jnc	$+4      	;abs 0x55dc
    55da:	48 43       	clr.b	r8		;

000055dc <.L196>:
    55dc:	0f 55       	add	r5,	r15	;
    55de:	0f 58       	add	r8,	r15	;
    55e0:	0a 5c       	add	r12,	r10	;
    55e2:	58 43       	mov.b	#1,	r8	;r3 As==01
    55e4:	0a 9c       	cmp	r12,	r10	;
    55e6:	01 28       	jnc	$+4      	;abs 0x55ea
    55e8:	48 43       	clr.b	r8		;

000055ea <.L201>:
    55ea:	0d 5f       	add	r15,	r13	;
    55ec:	08 5d       	add	r13,	r8	;
    55ee:	d6 41 16 00 	mov.b	22(r1),	0(r6)	;0x00016
    55f2:	00 00 
    55f4:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    55f8:	1d 41 18 00 	mov	24(r1),	r13	;0x00018
    55fc:	12 c3       	clrc			
    55fe:	0d 10       	rrc	r13		;
    5600:	0c 10       	rrc	r12		;
    5602:	12 c3       	clrc			
    5604:	0d 10       	rrc	r13		;
    5606:	0c 10       	rrc	r12		;
    5608:	12 c3       	clrc			
    560a:	0d 10       	rrc	r13		;
    560c:	0c 10       	rrc	r12		;
    560e:	12 c3       	clrc			
    5610:	0d 10       	rrc	r13		;
    5612:	0c 10       	rrc	r12		;
    5614:	12 c3       	clrc			
    5616:	0d 10       	rrc	r13		;
    5618:	0c 10       	rrc	r12		;
    561a:	12 c3       	clrc			
    561c:	0d 10       	rrc	r13		;
    561e:	0c 10       	rrc	r12		;
    5620:	12 c3       	clrc			
    5622:	0d 10       	rrc	r13		;
    5624:	0c 10       	rrc	r12		;
    5626:	12 c3       	clrc			
    5628:	0d 10       	rrc	r13		;
    562a:	0c 10       	rrc	r12		;
    562c:	c6 4c 01 00 	mov.b	r12,	1(r6)	;
    5630:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    5634:	c6 4c 02 00 	mov.b	r12,	2(r6)	;
    5638:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    563c:	1d 41 18 00 	mov	24(r1),	r13	;0x00018
    5640:	7e 40 18 00 	mov.b	#24,	r14	;#0x0018
    5644:	b0 12 c4 57 	call	#22468		;#0x57c4
    5648:	c6 4c 03 00 	mov.b	r12,	3(r6)	;
    564c:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    5650:	c6 4e 04 00 	mov.b	r14,	4(r6)	;
    5654:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    5658:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    565c:	12 c3       	clrc			
    565e:	0d 10       	rrc	r13		;
    5660:	0c 10       	rrc	r12		;
    5662:	12 c3       	clrc			
    5664:	0d 10       	rrc	r13		;
    5666:	0c 10       	rrc	r12		;
    5668:	12 c3       	clrc			
    566a:	0d 10       	rrc	r13		;
    566c:	0c 10       	rrc	r12		;
    566e:	12 c3       	clrc			
    5670:	0d 10       	rrc	r13		;
    5672:	0c 10       	rrc	r12		;
    5674:	12 c3       	clrc			
    5676:	0d 10       	rrc	r13		;
    5678:	0c 10       	rrc	r12		;
    567a:	12 c3       	clrc			
    567c:	0d 10       	rrc	r13		;
    567e:	0c 10       	rrc	r12		;
    5680:	12 c3       	clrc			
    5682:	0d 10       	rrc	r13		;
    5684:	0c 10       	rrc	r12		;
    5686:	12 c3       	clrc			
    5688:	0d 10       	rrc	r13		;
    568a:	0c 10       	rrc	r12		;
    568c:	c6 4c 05 00 	mov.b	r12,	5(r6)	;
    5690:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    5694:	c6 4c 06 00 	mov.b	r12,	6(r6)	;
    5698:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    569c:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    56a0:	7e 40 18 00 	mov.b	#24,	r14	;#0x0018
    56a4:	b0 12 c4 57 	call	#22468		;#0x57c4
    56a8:	c6 4c 07 00 	mov.b	r12,	7(r6)	;
    56ac:	c6 47 08 00 	mov.b	r7,	8(r6)	;
    56b0:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    56b4:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    56b8:	12 c3       	clrc			
    56ba:	0d 10       	rrc	r13		;
    56bc:	0c 10       	rrc	r12		;
    56be:	12 c3       	clrc			
    56c0:	0d 10       	rrc	r13		;
    56c2:	0c 10       	rrc	r12		;
    56c4:	12 c3       	clrc			
    56c6:	0d 10       	rrc	r13		;
    56c8:	0c 10       	rrc	r12		;
    56ca:	12 c3       	clrc			
    56cc:	0d 10       	rrc	r13		;
    56ce:	0c 10       	rrc	r12		;
    56d0:	12 c3       	clrc			
    56d2:	0d 10       	rrc	r13		;
    56d4:	0c 10       	rrc	r12		;
    56d6:	12 c3       	clrc			
    56d8:	0d 10       	rrc	r13		;
    56da:	0c 10       	rrc	r12		;
    56dc:	12 c3       	clrc			
    56de:	0d 10       	rrc	r13		;
    56e0:	0c 10       	rrc	r12		;
    56e2:	12 c3       	clrc			
    56e4:	0d 10       	rrc	r13		;
    56e6:	0c 10       	rrc	r12		;
    56e8:	c6 4c 09 00 	mov.b	r12,	9(r6)	;
    56ec:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    56f0:	c6 4c 0a 00 	mov.b	r12,	10(r6)	; 0x000a
    56f4:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    56f8:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    56fc:	7e 40 18 00 	mov.b	#24,	r14	;#0x0018
    5700:	b0 12 c4 57 	call	#22468		;#0x57c4
    5704:	c6 4c 0b 00 	mov.b	r12,	11(r6)	; 0x000b
    5708:	c6 4a 0c 00 	mov.b	r10,	12(r6)	; 0x000c
    570c:	0c 4a       	mov	r10,	r12	;
    570e:	0d 48       	mov	r8,	r13	;
    5710:	12 c3       	clrc			
    5712:	0d 10       	rrc	r13		;
    5714:	0c 10       	rrc	r12		;
    5716:	12 c3       	clrc			
    5718:	0d 10       	rrc	r13		;
    571a:	0c 10       	rrc	r12		;
    571c:	12 c3       	clrc			
    571e:	0d 10       	rrc	r13		;
    5720:	0c 10       	rrc	r12		;
    5722:	12 c3       	clrc			
    5724:	0d 10       	rrc	r13		;
    5726:	0c 10       	rrc	r12		;
    5728:	12 c3       	clrc			
    572a:	0d 10       	rrc	r13		;
    572c:	0c 10       	rrc	r12		;
    572e:	12 c3       	clrc			
    5730:	0d 10       	rrc	r13		;
    5732:	0c 10       	rrc	r12		;
    5734:	12 c3       	clrc			
    5736:	0d 10       	rrc	r13		;
    5738:	0c 10       	rrc	r12		;
    573a:	12 c3       	clrc			
    573c:	0d 10       	rrc	r13		;
    573e:	0c 10       	rrc	r12		;
    5740:	c6 4c 0d 00 	mov.b	r12,	13(r6)	; 0x000d
    5744:	c6 48 0e 00 	mov.b	r8,	14(r6)	; 0x000e
    5748:	0c 4a       	mov	r10,	r12	;
    574a:	0d 48       	mov	r8,	r13	;
    574c:	7e 40 18 00 	mov.b	#24,	r14	;#0x0018
    5750:	b0 12 c4 57 	call	#22468		;#0x57c4
    5754:	c6 4c 0f 00 	mov.b	r12,	15(r6)	; 0x000f
    5758:	31 50 2e 00 	add	#46,	r1	;#0x002e
    575c:	34 41       	pop	r4		;
    575e:	35 41       	pop	r5		;
    5760:	36 41       	pop	r6		;
    5762:	37 41       	pop	r7		;
    5764:	38 41       	pop	r8		;
    5766:	3a 41       	pop	r10		;
    5768:	30 41       	ret			

0000576a <main>:
    576a:	b0 12 56 40 	call	#16470		;#0x4056
    576e:	4c 43       	clr.b	r12		;
    5770:	30 41       	ret			

00005772 <getchar_uart>:
    5772:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    5776:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    577a:	30 41       	ret			

0000577c <putchar_uart>:
    577c:	82 4c 06 00 	mov	r12,	&0x0006	;
    5780:	82 4d 08 00 	mov	r13,	&0x0008	;
    5784:	30 41       	ret			

00005786 <memcpy>:
    5786:	0f 4c       	mov	r12,	r15	;
    5788:	0e 5d       	add	r13,	r14	;

0000578a <.L2>:
    578a:	0d 9e       	cmp	r14,	r13	;
    578c:	01 20       	jnz	$+4      	;abs 0x5790

0000578e <.Loc.111.1>:
    578e:	30 41       	ret			

00005790 <.L3>:
    5790:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00005794 <.LVL4>:
    5794:	1f 53       	inc	r15		;
    5796:	f9 3f       	jmp	$-12     	;abs 0x578a

00005798 <memset>:
    5798:	0e 5c       	add	r12,	r14	;

0000579a <L0^A>:
    579a:	0f 4c       	mov	r12,	r15	;

0000579c <.L2>:
    579c:	0f 9e       	cmp	r14,	r15	;
    579e:	01 20       	jnz	$+4      	;abs 0x57a2

000057a0 <.Loc.104.1>:
    57a0:	30 41       	ret			

000057a2 <.L3>:
    57a2:	1f 53       	inc	r15		;

000057a4 <.LVL4>:
    57a4:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    57a8:	f9 3f       	jmp	$-12     	;abs 0x579c

000057aa <strlen>:
    57aa:	0d 4c       	mov	r12,	r13	;

000057ac <L0^A>:
    57ac:	0e 4d       	mov	r13,	r14	;

000057ae <.LVL3>:
    57ae:	1d 53       	inc	r13		;

000057b0 <.LVL4>:
    57b0:	ce 93 00 00 	cmp.b	#0,	0(r14)	;r3 As==00
    57b4:	fb 23       	jnz	$-8      	;abs 0x57ac

000057b6 <.Loc.87.1>:
    57b6:	0e 8c       	sub	r12,	r14	;

000057b8 <.LVL5>:
    57b8:	0c 4e       	mov	r14,	r12	;

000057ba <.LVL6>:
    57ba:	30 41       	ret			

000057bc <L0^A>:
    57bc:	3e 53       	add	#-1,	r14	;r3 As==11
    57be:	12 c3       	clrc			
    57c0:	0d 10       	rrc	r13		;
    57c2:	0c 10       	rrc	r12		;

000057c4 <__mspabi_srll>:
    57c4:	0e 93       	cmp	#0,	r14	;r3 As==00
    57c6:	fa 23       	jnz	$-10     	;abs 0x57bc
    57c8:	30 41       	ret			

000057ca <__mspabi_srlll>:
    57ca:	0f 4b       	mov	r11,	r15	;
    57cc:	0b 4c       	mov	r12,	r11	;
    57ce:	0e 4a       	mov	r10,	r14	;
    57d0:	0d 49       	mov	r9,	r13	;
    57d2:	0c 48       	mov	r8,	r12	;
    57d4:	0b 93       	cmp	#0,	r11	;r3 As==00
    57d6:	01 20       	jnz	$+4      	;abs 0x57da
    57d8:	30 41       	ret			

000057da <.L1^B3>:
    57da:	12 c3       	clrc			
    57dc:	0f 10       	rrc	r15		;
    57de:	0e 10       	rrc	r14		;
    57e0:	0d 10       	rrc	r13		;
    57e2:	0c 10       	rrc	r12		;
    57e4:	3b 53       	add	#-1,	r11	;r3 As==11
    57e6:	f9 23       	jnz	$-12     	;abs 0x57da
    57e8:	30 41       	ret			

000057ea <__mspabi_mpyll>:
    57ea:	0a 12       	push	r10		;

000057ec <.LCFI0>:
    57ec:	09 12       	push	r9		;

000057ee <.LCFI1>:
    57ee:	08 12       	push	r8		;

000057f0 <.LCFI2>:
    57f0:	07 12       	push	r7		;

000057f2 <.LCFI3>:
    57f2:	06 12       	push	r6		;

000057f4 <.LCFI4>:
    57f4:	05 12       	push	r5		;

000057f6 <.LCFI5>:
    57f6:	04 12       	push	r4		;

000057f8 <.LCFI6>:
    57f8:	31 80 12 00 	sub	#18,	r1	;#0x0012

000057fc <.LCFI7>:
    57fc:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    5800:	81 4b 0c 00 	mov	r11,	12(r1)	; 0x000c
    5804:	05 4d       	mov	r13,	r5	;
    5806:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    580a:	81 4f 10 00 	mov	r15,	16(r1)	; 0x0010

0000580e <.Loc.55.1>:
    580e:	04 48       	mov	r8,	r4	;
    5810:	0a 48       	mov	r8,	r10	;

00005812 <.Loc.63.1>:
    5812:	07 4c       	mov	r12,	r7	;
    5814:	81 4c 04 00 	mov	r12,	4(r1)	;

00005818 <.Loc.65.1>:
    5818:	38 40 ce 58 	mov	#22734,	r8	;#0x58ce

0000581c <.LVL3>:
    581c:	0e 4c       	mov	r12,	r14	;
    581e:	4f 43       	clr.b	r15		;
    5820:	0c 44       	mov	r4,	r12	;

00005822 <.LVL4>:
    5822:	4d 43       	clr.b	r13		;
    5824:	88 12       	call	r8		;

00005826 <.LVL5>:
    5826:	81 4c 06 00 	mov	r12,	6(r1)	;
    582a:	81 4d 08 00 	mov	r13,	8(r1)	;

0000582e <.LVL6>:
    582e:	0e 47       	mov	r7,	r14	;
    5830:	4f 43       	clr.b	r15		;
    5832:	0c 49       	mov	r9,	r12	;

00005834 <.LVL7>:
    5834:	4d 43       	clr.b	r13		;

00005836 <.LVL8>:
    5836:	88 12       	call	r8		;

00005838 <.LVL9>:
    5838:	06 4c       	mov	r12,	r6	;
    583a:	07 4d       	mov	r13,	r7	;

0000583c <.LVL10>:
    583c:	0e 45       	mov	r5,	r14	;
    583e:	4f 43       	clr.b	r15		;
    5840:	0c 49       	mov	r9,	r12	;
    5842:	4d 43       	clr.b	r13		;
    5844:	88 12       	call	r8		;

00005846 <.LVL11>:
    5846:	81 4c 00 00 	mov	r12,	0(r1)	;
    584a:	81 4d 02 00 	mov	r13,	2(r1)	;

0000584e <.LVL12>:
    584e:	0e 45       	mov	r5,	r14	;
    5850:	4f 43       	clr.b	r15		;
    5852:	0c 44       	mov	r4,	r12	;
    5854:	4d 43       	clr.b	r13		;
    5856:	88 12       	call	r8		;

00005858 <.LVL13>:
    5858:	0c 56       	add	r6,	r12	;
    585a:	0d 67       	addc	r7,	r13	;

0000585c <.Loc.70.1>:
    585c:	48 43       	clr.b	r8		;
    585e:	1f 41 08 00 	mov	8(r1),	r15	;

00005862 <.Loc.71.1>:
    5862:	0f 5c       	add	r12,	r15	;
    5864:	08 6d       	addc	r13,	r8	;

00005866 <.LVL15>:
    5866:	08 97       	cmp	r7,	r8	;
    5868:	04 28       	jnc	$+10     	;abs 0x5872
    586a:	07 98       	cmp	r8,	r7	;
    586c:	06 20       	jnz	$+14     	;abs 0x587a
    586e:	0f 96       	cmp	r6,	r15	;
    5870:	04 2c       	jc	$+10     	;abs 0x587a

00005872 <.L4>:
    5872:	81 53 00 00 	add	#0,	0(r1)	;r3 As==00
    5876:	91 63 02 00 	addc	#1,	2(r1)	;r3 As==01

0000587a <.L2>:
    587a:	46 43       	clr.b	r6		;

0000587c <.LVL17>:
    587c:	07 4f       	mov	r15,	r7	;

0000587e <.Loc.77.1>:
    587e:	4d 43       	clr.b	r13		;
    5880:	1c 41 06 00 	mov	6(r1),	r12	;

00005884 <.Loc.77.1>:
    5884:	06 5c       	add	r12,	r6	;
    5886:	07 6d       	addc	r13,	r7	;

00005888 <.Loc.79.1>:
    5888:	34 40 ce 58 	mov	#22734,	r4	;#0x58ce
    588c:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    5890:	1f 41 10 00 	mov	16(r1),	r15	;0x00010

00005894 <.LVL19>:
    5894:	0c 4a       	mov	r10,	r12	;
    5896:	0d 49       	mov	r9,	r13	;
    5898:	84 12       	call	r4		;

0000589a <.LVL20>:
    589a:	0a 4c       	mov	r12,	r10	;
    589c:	09 4d       	mov	r13,	r9	;

0000589e <.Loc.80.1>:
    589e:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    58a2:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    58a6:	1c 41 04 00 	mov	4(r1),	r12	;
    58aa:	0d 45       	mov	r5,	r13	;
    58ac:	84 12       	call	r4		;

000058ae <.LVL23>:
    58ae:	0a 5c       	add	r12,	r10	;
    58b0:	0f 49       	mov	r9,	r15	;
    58b2:	0f 6d       	addc	r13,	r15	;
    58b4:	0a 58       	add	r8,	r10	;
    58b6:	49 43       	clr.b	r9		;
    58b8:	0f 69       	addc	r9,	r15	;
    58ba:	0e 4a       	mov	r10,	r14	;
    58bc:	2e 51       	add	@r1,	r14	;
    58be:	1f 61 02 00 	addc	2(r1),	r15	;

000058c2 <.Loc.81.1>:
    58c2:	0c 46       	mov	r6,	r12	;
    58c4:	0d 47       	mov	r7,	r13	;
    58c6:	31 50 12 00 	add	#18,	r1	;#0x0012

000058ca <.LCFI8>:
    58ca:	30 40 24 40 	br	#0x4024		;

000058ce <__mspabi_mpyl>:
    58ce:	0a 12       	push	r10		;

000058d0 <.LCFI10>:
    58d0:	09 12       	push	r9		;

000058d2 <.LCFI11>:
    58d2:	08 12       	push	r8		;

000058d4 <.LCFI12>:
    58d4:	07 12       	push	r7		;

000058d6 <.LCFI13>:
    58d6:	06 12       	push	r6		;

000058d8 <.LCFI14>:
    58d8:	0a 4c       	mov	r12,	r10	;
    58da:	0b 4d       	mov	r13,	r11	;

000058dc <.LVL27>:
    58dc:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000058e0 <.Loc.30.2>:
    58e0:	4c 43       	clr.b	r12		;

000058e2 <.LVL28>:
    58e2:	4d 43       	clr.b	r13		;

000058e4 <.L6>:
    58e4:	09 4e       	mov	r14,	r9	;
    58e6:	09 df       	bis	r15,	r9	;
    58e8:	09 93       	cmp	#0,	r9	;r3 As==00
    58ea:	05 24       	jz	$+12     	;abs 0x58f6
    58ec:	49 48       	mov.b	r8,	r9	;
    58ee:	79 53       	add.b	#-1,	r9	;r3 As==11
    58f0:	48 49       	mov.b	r9,	r8	;

000058f2 <.LVL30>:
    58f2:	49 93       	cmp.b	#0,	r9	;r3 As==00
    58f4:	02 20       	jnz	$+6      	;abs 0x58fa

000058f6 <.L5>:
    58f6:	30 40 28 40 	br	#0x4028		;

000058fa <.L10>:
    58fa:	09 4e       	mov	r14,	r9	;
    58fc:	59 f3       	and.b	#1,	r9	;r3 As==01

000058fe <.Loc.36.2>:
    58fe:	09 93       	cmp	#0,	r9	;r3 As==00
    5900:	02 24       	jz	$+6      	;abs 0x5906

00005902 <.Loc.37.2>:
    5902:	0c 5a       	add	r10,	r12	;

00005904 <.LVL31>:
    5904:	0d 6b       	addc	r11,	r13	;

00005906 <.L7>:
    5906:	06 4a       	mov	r10,	r6	;
    5908:	07 4b       	mov	r11,	r7	;
    590a:	06 5a       	add	r10,	r6	;
    590c:	07 6b       	addc	r11,	r7	;
    590e:	0a 46       	mov	r6,	r10	;

00005910 <.LVL33>:
    5910:	0b 47       	mov	r7,	r11	;

00005912 <.LVL34>:
    5912:	12 c3       	clrc			
    5914:	0f 10       	rrc	r15		;
    5916:	0e 10       	rrc	r14		;

00005918 <.LVL35>:
    5918:	e5 3f       	jmp	$-52     	;abs 0x58e4

