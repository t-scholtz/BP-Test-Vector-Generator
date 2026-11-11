
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/chacha20/chacha20.elf:     file format elf32-msp430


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
    4038:	b0 12 f0 8f 	call	#-28688	;#0x8ff0
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <memset>:
    4040:	0e 93       	cmp	#0,	r14	;r3 As==00
    4042:	07 24       	jz	$+16     	;abs 0x4052
    4044:	0e 5c       	add	r12,	r14	;
    4046:	0f 4c       	mov	r12,	r15	;

00004048 <.L14>:
    4048:	1f 53       	inc	r15		;
    404a:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    404e:	0e 9f       	cmp	r15,	r14	;
    4050:	fb 23       	jnz	$-8      	;abs 0x4048

00004052 <.L13>:
    4052:	30 41       	ret			

00004054 <pack4>:
    4054:	0a 12       	push	r10		;
    4056:	07 12       	push	r7		;
    4058:	06 12       	push	r6		;
    405a:	0a 4c       	mov	r12,	r10	;
    405c:	5c 4c 01 00 	mov.b	1(r12),	r12	;
    4060:	0d 43       	clr	r13		;
    4062:	b0 12 90 91 	call	#-28272	;#0x9190
    4066:	57 4a 02 00 	mov.b	2(r10),	r7	;
    406a:	07 dd       	bis	r13,	r7	;
    406c:	66 4a       	mov.b	@r10,	r6	;
    406e:	06 dc       	bis	r12,	r6	;
    4070:	5c 4a 03 00 	mov.b	3(r10),	r12	;
    4074:	0d 43       	clr	r13		;
    4076:	7e 40 18 00 	mov.b	#24,	r14	;#0x0018
    407a:	b0 12 b8 91 	call	#-28232	;#0x91b8
    407e:	0c d6       	bis	r6,	r12	;
    4080:	0d d7       	bis	r7,	r13	;
    4082:	36 41       	pop	r6		;
    4084:	37 41       	pop	r7		;
    4086:	3a 41       	pop	r10		;
    4088:	30 41       	ret			

0000408a <print_char_array>:
    408a:	0a 12       	push	r10		;
    408c:	07 12       	push	r7		;
    408e:	06 12       	push	r6		;
    4090:	05 12       	push	r5		;
    4092:	04 12       	push	r4		;
    4094:	21 83       	decd	r1		;
    4096:	05 4c       	mov	r12,	r5	;
    4098:	07 4d       	mov	r13,	r7	;
    409a:	06 4e       	mov	r14,	r6	;
    409c:	0a 4f       	mov	r15,	r10	;
    409e:	0f 93       	cmp	#0,	r15	;r3 As==00
    40a0:	15 24       	jz	$+44     	;abs 0x40cc
    40a2:	6c 4f       	mov.b	@r15,	r12	;
    40a4:	cf 93 00 00 	cmp.b	#0,	0(r15)	;r3 As==00
    40a8:	07 24       	jz	$+16     	;abs 0x40b8
    40aa:	1a 53       	inc	r10		;

000040ac <.L5>:
    40ac:	0d 43       	clr	r13		;
    40ae:	b0 12 2e 40 	call	#16430		;#0x402e
    40b2:	7c 4a       	mov.b	@r10+,	r12	;
    40b4:	0c 93       	cmp	#0,	r12	;r3 As==00
    40b6:	fa 23       	jnz	$-10     	;abs 0x40ac

000040b8 <.L4>:
    40b8:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    40bc:	7c 40 0d 00 	mov.b	#13,	r12	;#0x000d
    40c0:	4d 43       	clr.b	r13		;
    40c2:	8a 12       	call	r10		;
    40c4:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    40c8:	4d 43       	clr.b	r13		;
    40ca:	8a 12       	call	r10		;

000040cc <.L3>:
    40cc:	06 d7       	bis	r7,	r6	;
    40ce:	06 93       	cmp	#0,	r6	;r3 As==00
    40d0:	34 24       	jz	$+106    	;abs 0x413a
    40d2:	06 45       	mov	r5,	r6	;
    40d4:	05 57       	add	r7,	r5	;
    40d6:	81 45 00 00 	mov	r5,	0(r1)	;
    40da:	44 43       	clr.b	r4		;
    40dc:	45 43       	clr.b	r5		;
    40de:	08 3c       	jmp	$+18     	;abs 0x40f0

000040e0 <.L11>:
    40e0:	7c 40 0d 00 	mov.b	#13,	r12	;#0x000d
    40e4:	4d 43       	clr.b	r13		;
    40e6:	87 12       	call	r7		;
    40e8:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    40ec:	4d 43       	clr.b	r13		;
    40ee:	87 12       	call	r7		;

000040f0 <.L9>:
    40f0:	7a 46       	mov.b	@r6+,	r10	;
    40f2:	0c 4a       	mov	r10,	r12	;
    40f4:	12 c3       	clrc			
    40f6:	0c 10       	rrc	r12		;
    40f8:	12 c3       	clrc			
    40fa:	0c 10       	rrc	r12		;
    40fc:	12 c3       	clrc			
    40fe:	0c 10       	rrc	r12		;
    4100:	12 c3       	clrc			
    4102:	0c 10       	rrc	r12		;
    4104:	3c 50 0d 92 	add	#-28147,r12	;#0x920d
    4108:	37 40 2e 40 	mov	#16430,	r7	;#0x402e
    410c:	6c 4c       	mov.b	@r12,	r12	;
    410e:	0d 43       	clr	r13		;
    4110:	87 12       	call	r7		;
    4112:	7a f0 0f 00 	and.b	#15,	r10	;#0x000f
    4116:	5c 4a 0d 92 	mov.b	-28147(r10),r12	;0xffff920d
    411a:	0d 43       	clr	r13		;
    411c:	87 12       	call	r7		;
    411e:	7c 40 20 00 	mov.b	#32,	r12	;#0x0020
    4122:	4d 43       	clr.b	r13		;
    4124:	87 12       	call	r7		;
    4126:	14 53       	inc	r4		;
    4128:	05 63       	adc	r5		;
    412a:	26 91       	cmp	@r1,	r6	;
    412c:	06 24       	jz	$+14     	;abs 0x413a
    412e:	0c 44       	mov	r4,	r12	;
    4130:	7c f0 1f 00 	and.b	#31,	r12	;#0x001f
    4134:	0c 93       	cmp	#0,	r12	;r3 As==00
    4136:	dc 23       	jnz	$-70     	;abs 0x40f0
    4138:	d3 3f       	jmp	$-88     	;abs 0x40e0

0000413a <.L6>:
    413a:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    413e:	7c 40 0d 00 	mov.b	#13,	r12	;#0x000d
    4142:	4d 43       	clr.b	r13		;
    4144:	8a 12       	call	r10		;
    4146:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    414a:	4d 43       	clr.b	r13		;
    414c:	8a 12       	call	r10		;
    414e:	21 53       	incd	r1		;
    4150:	34 41       	pop	r4		;
    4152:	35 41       	pop	r5		;
    4154:	36 41       	pop	r6		;
    4156:	37 41       	pop	r7		;
    4158:	3a 41       	pop	r10		;
    415a:	30 41       	ret			

0000415c <ChaCha20_init>:
    415c:	21 83       	decd	r1		;
    415e:	91 41 02 00 	mov	2(r1),	0(r1)	;
    4162:	00 00 
    4164:	0a 12       	push	r10		;
    4166:	07 12       	push	r7		;
    4168:	06 12       	push	r6		;
    416a:	05 12       	push	r5		;
    416c:	0a 4c       	mov	r12,	r10	;
    416e:	06 4d       	mov	r13,	r6	;
    4170:	05 4e       	mov	r14,	r5	;
    4172:	81 4f 0a 00 	mov	r15,	10(r1)	; 0x000a
    4176:	37 40 54 40 	mov	#16468,	r7	;#0x4054
    417a:	3c 40 fc 91 	mov	#-28164,r12	;#0x91fc
    417e:	87 12       	call	r7		;
    4180:	8a 4c 00 00 	mov	r12,	0(r10)	;
    4184:	8a 4d 02 00 	mov	r13,	2(r10)	;
    4188:	3c 40 00 92 	mov	#-28160,r12	;#0x9200
    418c:	87 12       	call	r7		;
    418e:	8a 4c 04 00 	mov	r12,	4(r10)	;
    4192:	8a 4d 06 00 	mov	r13,	6(r10)	;
    4196:	3c 40 04 92 	mov	#-28156,r12	;#0x9204
    419a:	87 12       	call	r7		;
    419c:	8a 4c 08 00 	mov	r12,	8(r10)	;
    41a0:	8a 4d 0a 00 	mov	r13,	10(r10)	; 0x000a
    41a4:	3c 40 08 92 	mov	#-28152,r12	;#0x9208
    41a8:	87 12       	call	r7		;
    41aa:	8a 4c 0c 00 	mov	r12,	12(r10)	; 0x000c
    41ae:	8a 4d 0e 00 	mov	r13,	14(r10)	; 0x000e
    41b2:	0c 46       	mov	r6,	r12	;
    41b4:	87 12       	call	r7		;
    41b6:	8a 4c 10 00 	mov	r12,	16(r10)	; 0x0010
    41ba:	8a 4d 12 00 	mov	r13,	18(r10)	; 0x0012
    41be:	0c 46       	mov	r6,	r12	;
    41c0:	2c 52       	add	#4,	r12	;r2 As==10
    41c2:	87 12       	call	r7		;
    41c4:	8a 4c 14 00 	mov	r12,	20(r10)	; 0x0014
    41c8:	8a 4d 16 00 	mov	r13,	22(r10)	; 0x0016
    41cc:	0c 46       	mov	r6,	r12	;
    41ce:	3c 52       	add	#8,	r12	;r2 As==11
    41d0:	87 12       	call	r7		;
    41d2:	8a 4c 18 00 	mov	r12,	24(r10)	; 0x0018
    41d6:	8a 4d 1a 00 	mov	r13,	26(r10)	; 0x001a
    41da:	0c 46       	mov	r6,	r12	;
    41dc:	3c 50 0c 00 	add	#12,	r12	;#0x000c
    41e0:	87 12       	call	r7		;
    41e2:	8a 4c 1c 00 	mov	r12,	28(r10)	; 0x001c
    41e6:	8a 4d 1e 00 	mov	r13,	30(r10)	; 0x001e
    41ea:	0c 46       	mov	r6,	r12	;
    41ec:	3c 50 10 00 	add	#16,	r12	;#0x0010
    41f0:	87 12       	call	r7		;
    41f2:	8a 4c 20 00 	mov	r12,	32(r10)	; 0x0020
    41f6:	8a 4d 22 00 	mov	r13,	34(r10)	; 0x0022
    41fa:	0c 46       	mov	r6,	r12	;
    41fc:	3c 50 14 00 	add	#20,	r12	;#0x0014
    4200:	87 12       	call	r7		;
    4202:	8a 4c 24 00 	mov	r12,	36(r10)	; 0x0024
    4206:	8a 4d 26 00 	mov	r13,	38(r10)	; 0x0026
    420a:	0c 46       	mov	r6,	r12	;
    420c:	3c 50 18 00 	add	#24,	r12	;#0x0018
    4210:	87 12       	call	r7		;
    4212:	8a 4c 28 00 	mov	r12,	40(r10)	; 0x0028
    4216:	8a 4d 2a 00 	mov	r13,	42(r10)	; 0x002a
    421a:	0c 46       	mov	r6,	r12	;
    421c:	3c 50 1c 00 	add	#28,	r12	;#0x001c
    4220:	87 12       	call	r7		;
    4222:	8a 4c 2c 00 	mov	r12,	44(r10)	; 0x002c
    4226:	8a 4d 2e 00 	mov	r13,	46(r10)	; 0x002e
    422a:	9a 41 0a 00 	mov	10(r1),	48(r10)	;0x0000a, 0x0030
    422e:	30 00 
    4230:	9a 41 0c 00 	mov	12(r1),	50(r10)	;0x0000c, 0x0032
    4234:	32 00 
    4236:	0c 45       	mov	r5,	r12	;
    4238:	87 12       	call	r7		;
    423a:	8a 4c 34 00 	mov	r12,	52(r10)	; 0x0034
    423e:	8a 4d 36 00 	mov	r13,	54(r10)	; 0x0036
    4242:	0c 45       	mov	r5,	r12	;
    4244:	2c 52       	add	#4,	r12	;r2 As==10
    4246:	87 12       	call	r7		;
    4248:	8a 4c 38 00 	mov	r12,	56(r10)	; 0x0038
    424c:	8a 4d 3a 00 	mov	r13,	58(r10)	; 0x003a
    4250:	0c 45       	mov	r5,	r12	;
    4252:	3c 52       	add	#8,	r12	;r2 As==11
    4254:	87 12       	call	r7		;
    4256:	8a 4c 3c 00 	mov	r12,	60(r10)	; 0x003c
    425a:	8a 4d 3e 00 	mov	r13,	62(r10)	; 0x003e
    425e:	35 41       	pop	r5		;
    4260:	36 41       	pop	r6		;
    4262:	37 41       	pop	r7		;
    4264:	3a 41       	pop	r10		;
    4266:	a1 41 02 00 	mov	@r1,	2(r1)	;
    426a:	21 53       	incd	r1		;
    426c:	30 41       	ret			

0000426e <ChaCha20_xor>:
    426e:	0a 12       	push	r10		;
    4270:	07 12       	push	r7		;
    4272:	06 12       	push	r6		;
    4274:	05 12       	push	r5		;
    4276:	04 12       	push	r4		;
    4278:	31 80 96 00 	sub	#150,	r1	;#0x0096
    427c:	81 4c 42 00 	mov	r12,	66(r1)	; 0x0042
    4280:	81 4d 50 00 	mov	r13,	80(r1)	; 0x0050
    4284:	81 4e 52 00 	mov	r14,	82(r1)	; 0x0052
    4288:	81 4f 4c 00 	mov	r15,	76(r1)	; 0x004c
    428c:	0f 93       	cmp	#0,	r15	;r3 As==00
    428e:	02 20       	jnz	$+6      	;abs 0x4294
    4290:	30 40 e0 8f 	br	#0x8fe0		;
    4294:	7a 40 40 00 	mov.b	#64,	r10	;#0x0040
    4298:	7b 40 96 00 	mov.b	#150,	r11	;#0x0096
    429c:	0b 51       	add	r1,	r11	;
    429e:	0a 8b       	sub	r11,	r10	;
    42a0:	81 4a 4a 00 	mov	r10,	74(r1)	; 0x004a
    42a4:	81 43 46 00 	mov	#0,	70(r1)	;r3 As==00, 0x0046
    42a8:	81 43 48 00 	mov	#0,	72(r1)	;r3 As==00, 0x0048
    42ac:	81 4b 00 00 	mov	r11,	0(r1)	;
    42b0:	0f 5d       	add	r13,	r15	;
    42b2:	81 4f 54 00 	mov	r15,	84(r1)	; 0x0054
    42b6:	0c 3c       	jmp	$+26     	;abs 0x42d0

000042b8 <.L18>:
    42b8:	b1 50 40 00 	add	#64,	70(r1)	;#0x0040, 0x0046
    42bc:	46 00 
    42be:	b1 50 40 00 	add	#64,	74(r1)	;#0x0040, 0x004a
    42c2:	4a 00 
    42c4:	91 91 4c 00 	cmp	76(r1),	72(r1)	;0x0004c, 0x0048
    42c8:	48 00 
    42ca:	02 28       	jnc	$+6      	;abs 0x42d0
    42cc:	30 40 e0 8f 	br	#0x8fe0		;

000042d0 <.L21>:
    42d0:	91 41 42 00 	mov	66(r1),	78(r1)	;0x00042, 0x004e
    42d4:	4e 00 
    42d6:	0c 41       	mov	r1,	r12	;
    42d8:	3c 50 56 00 	add	#86,	r12	;#0x0056
    42dc:	1d 41 42 00 	mov	66(r1),	r13	;0x00042

000042e0 <.L15>:
    42e0:	bc 4d 00 00 	mov	@r13+,	0(r12)	;
    42e4:	bc 4d 02 00 	mov	@r13+,	2(r12)	;
    42e8:	2c 52       	add	#4,	r12	;r2 As==10
    42ea:	2c 91       	cmp	@r1,	r12	;
    42ec:	f9 23       	jnz	$-12     	;abs 0x42e0
    42ee:	17 41 66 00 	mov	102(r1),r7	;0x00066
    42f2:	1a 41 68 00 	mov	104(r1),r10	;0x00068
    42f6:	0b 47       	mov	r7,	r11	;
    42f8:	1b 51 56 00 	add	86(r1),	r11	;0x00056
    42fc:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010
    4300:	15 41 58 00 	mov	88(r1),	r5	;0x00058
    4304:	05 6a       	addc	r10,	r5	;
    4306:	16 41 88 00 	mov	136(r1),r6	;0x00088
    430a:	06 e5       	xor	r5,	r6	;
    430c:	1b e1 86 00 	xor	134(r1),r11	;0x00086
    4310:	81 4b 02 00 	mov	r11,	2(r1)	;
    4314:	0c 46       	mov	r6,	r12	;
    4316:	1c 51 76 00 	add	118(r1),r12	;0x00076
    431a:	81 4c 06 00 	mov	r12,	6(r1)	;
    431e:	1b 61 78 00 	addc	120(r1),r11	;0x00078
    4322:	81 4b 1a 00 	mov	r11,	26(r1)	; 0x001a
    4326:	07 ec       	xor	r12,	r7	;
    4328:	0a eb       	xor	r11,	r10	;
    432a:	04 47       	mov	r7,	r4	;
    432c:	12 c3       	clrc			
    432e:	04 10       	rrc	r4		;
    4330:	12 c3       	clrc			
    4332:	04 10       	rrc	r4		;
    4334:	12 c3       	clrc			
    4336:	04 10       	rrc	r4		;
    4338:	12 c3       	clrc			
    433a:	04 10       	rrc	r4		;
    433c:	0c 4a       	mov	r10,	r12	;
    433e:	b0 12 5a 91 	call	#-28326	;#0x915a
    4342:	04 dc       	bis	r12,	r4	;
    4344:	12 c3       	clrc			
    4346:	0a 10       	rrc	r10		;
    4348:	12 c3       	clrc			
    434a:	0a 10       	rrc	r10		;
    434c:	12 c3       	clrc			
    434e:	0a 10       	rrc	r10		;
    4350:	12 c3       	clrc			
    4352:	0a 10       	rrc	r10		;
    4354:	0c 47       	mov	r7,	r12	;
    4356:	b0 12 5a 91 	call	#-28326	;#0x915a
    435a:	0a dc       	bis	r12,	r10	;
    435c:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    4360:	0d 5a       	add	r10,	r13	;
    4362:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    4366:	05 64       	addc	r4,	r5	;
    4368:	81 45 1e 00 	mov	r5,	30(r1)	; 0x001e
    436c:	06 ed       	xor	r13,	r6	;
    436e:	17 41 02 00 	mov	2(r1),	r7	;
    4372:	07 e5       	xor	r5,	r7	;
    4374:	0c 46       	mov	r6,	r12	;
    4376:	b0 12 da 91 	call	#-28198	;#0x91da
    437a:	05 4c       	mov	r12,	r5	;
    437c:	0c 47       	mov	r7,	r12	;
    437e:	b0 12 62 91 	call	#-28318	;#0x9162
    4382:	05 dc       	bis	r12,	r5	;
    4384:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    4388:	0c 47       	mov	r7,	r12	;
    438a:	b0 12 da 91 	call	#-28198	;#0x91da
    438e:	07 4c       	mov	r12,	r7	;
    4390:	0c 46       	mov	r6,	r12	;
    4392:	b0 12 62 91 	call	#-28318	;#0x9162
    4396:	07 dc       	bis	r12,	r7	;
    4398:	81 47 24 00 	mov	r7,	36(r1)	; 0x0024
    439c:	1e 41 06 00 	mov	6(r1),	r14	;
    43a0:	0e 57       	add	r7,	r14	;
    43a2:	81 4e 06 00 	mov	r14,	6(r1)	;
    43a6:	1f 41 1a 00 	mov	26(r1),	r15	;0x0001a
    43aa:	0f 65       	addc	r5,	r15	;
    43ac:	81 4f 1a 00 	mov	r15,	26(r1)	; 0x001a
    43b0:	0a ee       	xor	r14,	r10	;
    43b2:	04 ef       	xor	r15,	r4	;
    43b4:	0c 4a       	mov	r10,	r12	;
    43b6:	b0 12 d6 91 	call	#-28202	;#0x91d6
    43ba:	07 4c       	mov	r12,	r7	;
    43bc:	0c 44       	mov	r4,	r12	;
    43be:	b0 12 64 91 	call	#-28316	;#0x9164
    43c2:	07 dc       	bis	r12,	r7	;
    43c4:	81 47 2c 00 	mov	r7,	44(r1)	; 0x002c
    43c8:	0c 44       	mov	r4,	r12	;
    43ca:	b0 12 d6 91 	call	#-28202	;#0x91d6
    43ce:	05 4c       	mov	r12,	r5	;
    43d0:	0c 4a       	mov	r10,	r12	;
    43d2:	b0 12 64 91 	call	#-28316	;#0x9164
    43d6:	05 dc       	bis	r12,	r5	;
    43d8:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    43dc:	17 41 6a 00 	mov	106(r1),r7	;0x0006a
    43e0:	1a 41 6c 00 	mov	108(r1),r10	;0x0006c
    43e4:	0b 47       	mov	r7,	r11	;
    43e6:	1b 51 5a 00 	add	90(r1),	r11	;0x0005a
    43ea:	81 4b 0a 00 	mov	r11,	10(r1)	; 0x000a
    43ee:	15 41 5c 00 	mov	92(r1),	r5	;0x0005c
    43f2:	05 6a       	addc	r10,	r5	;
    43f4:	16 41 8c 00 	mov	140(r1),r6	;0x0008c
    43f8:	06 e5       	xor	r5,	r6	;
    43fa:	1b e1 8a 00 	xor	138(r1),r11	;0x0008a
    43fe:	81 4b 02 00 	mov	r11,	2(r1)	;
    4402:	0c 46       	mov	r6,	r12	;
    4404:	1c 51 7a 00 	add	122(r1),r12	;0x0007a
    4408:	81 4c 08 00 	mov	r12,	8(r1)	;
    440c:	1b 61 7c 00 	addc	124(r1),r11	;0x0007c
    4410:	81 4b 1c 00 	mov	r11,	28(r1)	; 0x001c
    4414:	07 ec       	xor	r12,	r7	;
    4416:	0a eb       	xor	r11,	r10	;
    4418:	04 47       	mov	r7,	r4	;
    441a:	12 c3       	clrc			
    441c:	04 10       	rrc	r4		;
    441e:	12 c3       	clrc			
    4420:	04 10       	rrc	r4		;
    4422:	12 c3       	clrc			
    4424:	04 10       	rrc	r4		;
    4426:	12 c3       	clrc			
    4428:	04 10       	rrc	r4		;
    442a:	0c 4a       	mov	r10,	r12	;
    442c:	b0 12 5a 91 	call	#-28326	;#0x915a
    4430:	04 dc       	bis	r12,	r4	;
    4432:	12 c3       	clrc			
    4434:	0a 10       	rrc	r10		;
    4436:	12 c3       	clrc			
    4438:	0a 10       	rrc	r10		;
    443a:	12 c3       	clrc			
    443c:	0a 10       	rrc	r10		;
    443e:	12 c3       	clrc			
    4440:	0a 10       	rrc	r10		;
    4442:	0c 47       	mov	r7,	r12	;
    4444:	b0 12 5a 91 	call	#-28326	;#0x915a
    4448:	0a dc       	bis	r12,	r10	;
    444a:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    444e:	0d 5a       	add	r10,	r13	;
    4450:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4454:	05 64       	addc	r4,	r5	;
    4456:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    445a:	06 ed       	xor	r13,	r6	;
    445c:	17 41 02 00 	mov	2(r1),	r7	;
    4460:	07 e5       	xor	r5,	r7	;
    4462:	0c 46       	mov	r6,	r12	;
    4464:	b0 12 da 91 	call	#-28198	;#0x91da
    4468:	05 4c       	mov	r12,	r5	;
    446a:	0c 47       	mov	r7,	r12	;
    446c:	b0 12 62 91 	call	#-28318	;#0x9162
    4470:	05 dc       	bis	r12,	r5	;
    4472:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    4476:	0c 47       	mov	r7,	r12	;
    4478:	b0 12 da 91 	call	#-28198	;#0x91da
    447c:	07 4c       	mov	r12,	r7	;
    447e:	0c 46       	mov	r6,	r12	;
    4480:	b0 12 62 91 	call	#-28318	;#0x9162
    4484:	07 dc       	bis	r12,	r7	;
    4486:	81 47 26 00 	mov	r7,	38(r1)	; 0x0026
    448a:	1e 41 08 00 	mov	8(r1),	r14	;
    448e:	0e 57       	add	r7,	r14	;
    4490:	81 4e 08 00 	mov	r14,	8(r1)	;
    4494:	1f 41 1c 00 	mov	28(r1),	r15	;0x0001c
    4498:	0f 65       	addc	r5,	r15	;
    449a:	81 4f 1c 00 	mov	r15,	28(r1)	; 0x001c
    449e:	0a ee       	xor	r14,	r10	;
    44a0:	04 ef       	xor	r15,	r4	;
    44a2:	0c 4a       	mov	r10,	r12	;
    44a4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    44a8:	07 4c       	mov	r12,	r7	;
    44aa:	0c 44       	mov	r4,	r12	;
    44ac:	b0 12 64 91 	call	#-28316	;#0x9164
    44b0:	07 dc       	bis	r12,	r7	;
    44b2:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    44b6:	0c 44       	mov	r4,	r12	;
    44b8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    44bc:	05 4c       	mov	r12,	r5	;
    44be:	0c 4a       	mov	r10,	r12	;
    44c0:	b0 12 64 91 	call	#-28316	;#0x9164
    44c4:	05 dc       	bis	r12,	r5	;
    44c6:	81 45 22 00 	mov	r5,	34(r1)	; 0x0022
    44ca:	17 41 6e 00 	mov	110(r1),r7	;0x0006e
    44ce:	1a 41 70 00 	mov	112(r1),r10	;0x00070
    44d2:	0b 47       	mov	r7,	r11	;
    44d4:	1b 51 5e 00 	add	94(r1),	r11	;0x0005e
    44d8:	81 4b 0c 00 	mov	r11,	12(r1)	; 0x000c
    44dc:	15 41 60 00 	mov	96(r1),	r5	;0x00060
    44e0:	05 6a       	addc	r10,	r5	;
    44e2:	16 41 90 00 	mov	144(r1),r6	;0x00090
    44e6:	06 e5       	xor	r5,	r6	;
    44e8:	1b e1 8e 00 	xor	142(r1),r11	;0x0008e
    44ec:	81 4b 04 00 	mov	r11,	4(r1)	;
    44f0:	0c 46       	mov	r6,	r12	;
    44f2:	1c 51 7e 00 	add	126(r1),r12	;0x0007e
    44f6:	81 4c 02 00 	mov	r12,	2(r1)	;
    44fa:	1b 61 80 00 	addc	128(r1),r11	;0x00080
    44fe:	81 4b 16 00 	mov	r11,	22(r1)	; 0x0016
    4502:	07 ec       	xor	r12,	r7	;
    4504:	0a eb       	xor	r11,	r10	;
    4506:	04 47       	mov	r7,	r4	;
    4508:	12 c3       	clrc			
    450a:	04 10       	rrc	r4		;
    450c:	12 c3       	clrc			
    450e:	04 10       	rrc	r4		;
    4510:	12 c3       	clrc			
    4512:	04 10       	rrc	r4		;
    4514:	12 c3       	clrc			
    4516:	04 10       	rrc	r4		;
    4518:	0c 4a       	mov	r10,	r12	;
    451a:	b0 12 5a 91 	call	#-28326	;#0x915a
    451e:	04 dc       	bis	r12,	r4	;
    4520:	12 c3       	clrc			
    4522:	0a 10       	rrc	r10		;
    4524:	12 c3       	clrc			
    4526:	0a 10       	rrc	r10		;
    4528:	12 c3       	clrc			
    452a:	0a 10       	rrc	r10		;
    452c:	12 c3       	clrc			
    452e:	0a 10       	rrc	r10		;
    4530:	0c 47       	mov	r7,	r12	;
    4532:	b0 12 5a 91 	call	#-28326	;#0x915a
    4536:	0a dc       	bis	r12,	r10	;
    4538:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    453c:	0d 5a       	add	r10,	r13	;
    453e:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    4542:	05 64       	addc	r4,	r5	;
    4544:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    4548:	06 ed       	xor	r13,	r6	;
    454a:	17 41 04 00 	mov	4(r1),	r7	;
    454e:	07 e5       	xor	r5,	r7	;
    4550:	0c 46       	mov	r6,	r12	;
    4552:	b0 12 da 91 	call	#-28198	;#0x91da
    4556:	05 4c       	mov	r12,	r5	;
    4558:	0c 47       	mov	r7,	r12	;
    455a:	b0 12 62 91 	call	#-28318	;#0x9162
    455e:	05 dc       	bis	r12,	r5	;
    4560:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    4564:	0c 47       	mov	r7,	r12	;
    4566:	b0 12 da 91 	call	#-28198	;#0x91da
    456a:	07 4c       	mov	r12,	r7	;
    456c:	0c 46       	mov	r6,	r12	;
    456e:	b0 12 62 91 	call	#-28318	;#0x9162
    4572:	07 dc       	bis	r12,	r7	;
    4574:	81 47 2a 00 	mov	r7,	42(r1)	; 0x002a
    4578:	1e 41 02 00 	mov	2(r1),	r14	;
    457c:	0e 57       	add	r7,	r14	;
    457e:	81 4e 02 00 	mov	r14,	2(r1)	;
    4582:	1f 41 16 00 	mov	22(r1),	r15	;0x00016
    4586:	0f 65       	addc	r5,	r15	;
    4588:	81 4f 16 00 	mov	r15,	22(r1)	; 0x0016
    458c:	0a ee       	xor	r14,	r10	;
    458e:	04 ef       	xor	r15,	r4	;
    4590:	0c 4a       	mov	r10,	r12	;
    4592:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4596:	07 4c       	mov	r12,	r7	;
    4598:	0c 44       	mov	r4,	r12	;
    459a:	b0 12 64 91 	call	#-28316	;#0x9164
    459e:	07 dc       	bis	r12,	r7	;
    45a0:	81 47 38 00 	mov	r7,	56(r1)	; 0x0038
    45a4:	0c 44       	mov	r4,	r12	;
    45a6:	b0 12 d6 91 	call	#-28202	;#0x91d6
    45aa:	05 4c       	mov	r12,	r5	;
    45ac:	0c 4a       	mov	r10,	r12	;
    45ae:	b0 12 64 91 	call	#-28316	;#0x9164
    45b2:	05 dc       	bis	r12,	r5	;
    45b4:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    45b8:	17 41 72 00 	mov	114(r1),r7	;0x00072
    45bc:	1a 41 74 00 	mov	116(r1),r10	;0x00074
    45c0:	0b 47       	mov	r7,	r11	;
    45c2:	1b 51 62 00 	add	98(r1),	r11	;0x00062
    45c6:	81 4b 0e 00 	mov	r11,	14(r1)	; 0x000e
    45ca:	15 41 64 00 	mov	100(r1),r5	;0x00064
    45ce:	05 6a       	addc	r10,	r5	;
    45d0:	16 41 94 00 	mov	148(r1),r6	;0x00094
    45d4:	06 e5       	xor	r5,	r6	;
    45d6:	1b e1 92 00 	xor	146(r1),r11	;0x00092
    45da:	81 4b 12 00 	mov	r11,	18(r1)	; 0x0012
    45de:	0c 46       	mov	r6,	r12	;
    45e0:	1c 51 82 00 	add	130(r1),r12	;0x00082
    45e4:	81 4c 04 00 	mov	r12,	4(r1)	;
    45e8:	1b 61 84 00 	addc	132(r1),r11	;0x00084
    45ec:	81 4b 18 00 	mov	r11,	24(r1)	; 0x0018
    45f0:	07 ec       	xor	r12,	r7	;
    45f2:	0a eb       	xor	r11,	r10	;
    45f4:	04 47       	mov	r7,	r4	;
    45f6:	12 c3       	clrc			
    45f8:	04 10       	rrc	r4		;
    45fa:	12 c3       	clrc			
    45fc:	04 10       	rrc	r4		;
    45fe:	12 c3       	clrc			
    4600:	04 10       	rrc	r4		;
    4602:	12 c3       	clrc			
    4604:	04 10       	rrc	r4		;
    4606:	0c 4a       	mov	r10,	r12	;
    4608:	b0 12 5a 91 	call	#-28326	;#0x915a
    460c:	04 dc       	bis	r12,	r4	;
    460e:	12 c3       	clrc			
    4610:	0a 10       	rrc	r10		;
    4612:	12 c3       	clrc			
    4614:	0a 10       	rrc	r10		;
    4616:	12 c3       	clrc			
    4618:	0a 10       	rrc	r10		;
    461a:	12 c3       	clrc			
    461c:	0a 10       	rrc	r10		;
    461e:	0c 47       	mov	r7,	r12	;
    4620:	b0 12 5a 91 	call	#-28326	;#0x915a
    4624:	0a dc       	bis	r12,	r10	;
    4626:	1d 41 0e 00 	mov	14(r1),	r13	;0x0000e
    462a:	0d 5a       	add	r10,	r13	;
    462c:	81 4d 0e 00 	mov	r13,	14(r1)	; 0x000e
    4630:	05 64       	addc	r4,	r5	;
    4632:	81 45 3a 00 	mov	r5,	58(r1)	; 0x003a
    4636:	06 ed       	xor	r13,	r6	;
    4638:	17 41 12 00 	mov	18(r1),	r7	;0x00012
    463c:	07 e5       	xor	r5,	r7	;
    463e:	0c 46       	mov	r6,	r12	;
    4640:	b0 12 da 91 	call	#-28198	;#0x91da
    4644:	05 4c       	mov	r12,	r5	;
    4646:	0c 47       	mov	r7,	r12	;
    4648:	b0 12 62 91 	call	#-28318	;#0x9162
    464c:	05 dc       	bis	r12,	r5	;
    464e:	0c 47       	mov	r7,	r12	;
    4650:	b0 12 da 91 	call	#-28198	;#0x91da
    4654:	07 4c       	mov	r12,	r7	;
    4656:	0c 46       	mov	r6,	r12	;
    4658:	b0 12 62 91 	call	#-28318	;#0x9162
    465c:	07 dc       	bis	r12,	r7	;
    465e:	1e 41 04 00 	mov	4(r1),	r14	;
    4662:	0e 57       	add	r7,	r14	;
    4664:	81 4e 04 00 	mov	r14,	4(r1)	;
    4668:	1f 41 18 00 	mov	24(r1),	r15	;0x00018
    466c:	0f 65       	addc	r5,	r15	;
    466e:	81 4f 18 00 	mov	r15,	24(r1)	; 0x0018
    4672:	0a ee       	xor	r14,	r10	;
    4674:	04 ef       	xor	r15,	r4	;
    4676:	0c 4a       	mov	r10,	r12	;
    4678:	b0 12 d6 91 	call	#-28202	;#0x91d6
    467c:	06 4c       	mov	r12,	r6	;
    467e:	0c 44       	mov	r4,	r12	;
    4680:	b0 12 64 91 	call	#-28316	;#0x9164
    4684:	06 dc       	bis	r12,	r6	;
    4686:	81 46 3e 00 	mov	r6,	62(r1)	; 0x003e
    468a:	0c 44       	mov	r4,	r12	;
    468c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4690:	06 4c       	mov	r12,	r6	;
    4692:	0c 4a       	mov	r10,	r12	;
    4694:	b0 12 64 91 	call	#-28316	;#0x9164
    4698:	06 dc       	bis	r12,	r6	;
    469a:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    469e:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    46a2:	1a 51 22 00 	add	34(r1),	r10	;0x00022
    46a6:	81 4a 10 00 	mov	r10,	16(r1)	; 0x0010
    46aa:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    46ae:	1a 61 28 00 	addc	40(r1),	r10	;0x00028
    46b2:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    46b6:	0a e5       	xor	r5,	r10	;
    46b8:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    46bc:	06 e7       	xor	r7,	r6	;
    46be:	1b 41 02 00 	mov	2(r1),	r11	;
    46c2:	0b 5a       	add	r10,	r11	;
    46c4:	81 4b 02 00 	mov	r11,	2(r1)	;
    46c8:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    46cc:	0c 66       	addc	r6,	r12	;
    46ce:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    46d2:	15 41 22 00 	mov	34(r1),	r5	;0x00022
    46d6:	05 eb       	xor	r11,	r5	;
    46d8:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    46dc:	07 ec       	xor	r12,	r7	;
    46de:	04 45       	mov	r5,	r4	;
    46e0:	12 c3       	clrc			
    46e2:	04 10       	rrc	r4		;
    46e4:	12 c3       	clrc			
    46e6:	04 10       	rrc	r4		;
    46e8:	12 c3       	clrc			
    46ea:	04 10       	rrc	r4		;
    46ec:	12 c3       	clrc			
    46ee:	04 10       	rrc	r4		;
    46f0:	0c 47       	mov	r7,	r12	;
    46f2:	b0 12 5a 91 	call	#-28326	;#0x915a
    46f6:	04 dc       	bis	r12,	r4	;
    46f8:	12 c3       	clrc			
    46fa:	07 10       	rrc	r7		;
    46fc:	12 c3       	clrc			
    46fe:	07 10       	rrc	r7		;
    4700:	12 c3       	clrc			
    4702:	07 10       	rrc	r7		;
    4704:	12 c3       	clrc			
    4706:	07 10       	rrc	r7		;
    4708:	0c 45       	mov	r5,	r12	;
    470a:	b0 12 5a 91 	call	#-28326	;#0x915a
    470e:	07 dc       	bis	r12,	r7	;
    4710:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    4714:	0d 57       	add	r7,	r13	;
    4716:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    471a:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    471e:	0e 64       	addc	r4,	r14	;
    4720:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    4724:	0a ed       	xor	r13,	r10	;
    4726:	06 ee       	xor	r14,	r6	;
    4728:	0c 4a       	mov	r10,	r12	;
    472a:	b0 12 da 91 	call	#-28198	;#0x91da
    472e:	05 4c       	mov	r12,	r5	;
    4730:	0c 46       	mov	r6,	r12	;
    4732:	b0 12 62 91 	call	#-28318	;#0x9162
    4736:	05 dc       	bis	r12,	r5	;
    4738:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    473c:	0c 46       	mov	r6,	r12	;
    473e:	b0 12 da 91 	call	#-28198	;#0x91da
    4742:	06 4c       	mov	r12,	r6	;
    4744:	0c 4a       	mov	r10,	r12	;
    4746:	b0 12 62 91 	call	#-28318	;#0x9162
    474a:	06 dc       	bis	r12,	r6	;
    474c:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    4750:	1a 41 02 00 	mov	2(r1),	r10	;
    4754:	0a 56       	add	r6,	r10	;
    4756:	81 4a 02 00 	mov	r10,	2(r1)	;
    475a:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    475e:	0a 65       	addc	r5,	r10	;
    4760:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    4764:	17 e1 02 00 	xor	2(r1),	r7	;
    4768:	04 ea       	xor	r10,	r4	;
    476a:	0c 47       	mov	r7,	r12	;
    476c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4770:	0a 4c       	mov	r12,	r10	;
    4772:	0c 44       	mov	r4,	r12	;
    4774:	b0 12 64 91 	call	#-28316	;#0x9164
    4778:	0a dc       	bis	r12,	r10	;
    477a:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    477e:	0c 44       	mov	r4,	r12	;
    4780:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4784:	05 4c       	mov	r12,	r5	;
    4786:	0c 47       	mov	r7,	r12	;
    4788:	b0 12 64 91 	call	#-28316	;#0x9164
    478c:	05 dc       	bis	r12,	r5	;
    478e:	81 45 22 00 	mov	r5,	34(r1)	; 0x0022
    4792:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    4796:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    479a:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    479e:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    47a2:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    47a6:	1a 41 2e 00 	mov	46(r1),	r10	;0x0002e
    47aa:	0a e5       	xor	r5,	r10	;
    47ac:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    47b0:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    47b4:	1b 41 04 00 	mov	4(r1),	r11	;
    47b8:	0b 5a       	add	r10,	r11	;
    47ba:	81 4b 04 00 	mov	r11,	4(r1)	;
    47be:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    47c2:	0c 66       	addc	r6,	r12	;
    47c4:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    47c8:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    47cc:	0d eb       	xor	r11,	r13	;
    47ce:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    47d2:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    47d6:	07 ec       	xor	r12,	r7	;
    47d8:	04 4d       	mov	r13,	r4	;
    47da:	12 c3       	clrc			
    47dc:	04 10       	rrc	r4		;
    47de:	12 c3       	clrc			
    47e0:	04 10       	rrc	r4		;
    47e2:	12 c3       	clrc			
    47e4:	04 10       	rrc	r4		;
    47e6:	12 c3       	clrc			
    47e8:	04 10       	rrc	r4		;
    47ea:	0c 47       	mov	r7,	r12	;
    47ec:	b0 12 5a 91 	call	#-28326	;#0x915a
    47f0:	04 dc       	bis	r12,	r4	;
    47f2:	12 c3       	clrc			
    47f4:	07 10       	rrc	r7		;
    47f6:	12 c3       	clrc			
    47f8:	07 10       	rrc	r7		;
    47fa:	12 c3       	clrc			
    47fc:	07 10       	rrc	r7		;
    47fe:	12 c3       	clrc			
    4800:	07 10       	rrc	r7		;
    4802:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4806:	b0 12 5a 91 	call	#-28326	;#0x915a
    480a:	07 dc       	bis	r12,	r7	;
    480c:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    4810:	0e 57       	add	r7,	r14	;
    4812:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    4816:	05 64       	addc	r4,	r5	;
    4818:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    481c:	0a ee       	xor	r14,	r10	;
    481e:	06 e5       	xor	r5,	r6	;
    4820:	0c 4a       	mov	r10,	r12	;
    4822:	b0 12 da 91 	call	#-28198	;#0x91da
    4826:	05 4c       	mov	r12,	r5	;
    4828:	0c 46       	mov	r6,	r12	;
    482a:	b0 12 62 91 	call	#-28318	;#0x9162
    482e:	05 dc       	bis	r12,	r5	;
    4830:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    4834:	0c 46       	mov	r6,	r12	;
    4836:	b0 12 da 91 	call	#-28198	;#0x91da
    483a:	06 4c       	mov	r12,	r6	;
    483c:	0c 4a       	mov	r10,	r12	;
    483e:	b0 12 62 91 	call	#-28318	;#0x9162
    4842:	06 dc       	bis	r12,	r6	;
    4844:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    4848:	1a 41 04 00 	mov	4(r1),	r10	;
    484c:	0a 56       	add	r6,	r10	;
    484e:	81 4a 04 00 	mov	r10,	4(r1)	;
    4852:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    4856:	0a 65       	addc	r5,	r10	;
    4858:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    485c:	17 e1 04 00 	xor	4(r1),	r7	;
    4860:	04 ea       	xor	r10,	r4	;
    4862:	0c 47       	mov	r7,	r12	;
    4864:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4868:	0a 4c       	mov	r12,	r10	;
    486a:	0c 44       	mov	r4,	r12	;
    486c:	b0 12 64 91 	call	#-28316	;#0x9164
    4870:	0a dc       	bis	r12,	r10	;
    4872:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    4876:	0c 44       	mov	r4,	r12	;
    4878:	b0 12 d6 91 	call	#-28202	;#0x91d6
    487c:	05 4c       	mov	r12,	r5	;
    487e:	0c 47       	mov	r7,	r12	;
    4880:	b0 12 64 91 	call	#-28316	;#0x9164
    4884:	05 dc       	bis	r12,	r5	;
    4886:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    488a:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    488e:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    4892:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    4896:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    489a:	15 61 3e 00 	addc	62(r1),	r5	;0x0003e
    489e:	1a 41 32 00 	mov	50(r1),	r10	;0x00032
    48a2:	0a e5       	xor	r5,	r10	;
    48a4:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    48a8:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    48ac:	1b 41 06 00 	mov	6(r1),	r11	;
    48b0:	0b 5a       	add	r10,	r11	;
    48b2:	81 4b 06 00 	mov	r11,	6(r1)	;
    48b6:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    48ba:	0c 66       	addc	r6,	r12	;
    48bc:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    48c0:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    48c4:	0d eb       	xor	r11,	r13	;
    48c6:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    48ca:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    48ce:	07 ec       	xor	r12,	r7	;
    48d0:	04 4d       	mov	r13,	r4	;
    48d2:	12 c3       	clrc			
    48d4:	04 10       	rrc	r4		;
    48d6:	12 c3       	clrc			
    48d8:	04 10       	rrc	r4		;
    48da:	12 c3       	clrc			
    48dc:	04 10       	rrc	r4		;
    48de:	12 c3       	clrc			
    48e0:	04 10       	rrc	r4		;
    48e2:	0c 47       	mov	r7,	r12	;
    48e4:	b0 12 5a 91 	call	#-28326	;#0x915a
    48e8:	04 dc       	bis	r12,	r4	;
    48ea:	12 c3       	clrc			
    48ec:	07 10       	rrc	r7		;
    48ee:	12 c3       	clrc			
    48f0:	07 10       	rrc	r7		;
    48f2:	12 c3       	clrc			
    48f4:	07 10       	rrc	r7		;
    48f6:	12 c3       	clrc			
    48f8:	07 10       	rrc	r7		;
    48fa:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    48fe:	b0 12 5a 91 	call	#-28326	;#0x915a
    4902:	07 dc       	bis	r12,	r7	;
    4904:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    4908:	0e 57       	add	r7,	r14	;
    490a:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    490e:	05 64       	addc	r4,	r5	;
    4910:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    4914:	0a ee       	xor	r14,	r10	;
    4916:	06 e5       	xor	r5,	r6	;
    4918:	0c 4a       	mov	r10,	r12	;
    491a:	b0 12 da 91 	call	#-28198	;#0x91da
    491e:	05 4c       	mov	r12,	r5	;
    4920:	0c 46       	mov	r6,	r12	;
    4922:	b0 12 62 91 	call	#-28318	;#0x9162
    4926:	05 dc       	bis	r12,	r5	;
    4928:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    492c:	0c 46       	mov	r6,	r12	;
    492e:	b0 12 da 91 	call	#-28198	;#0x91da
    4932:	06 4c       	mov	r12,	r6	;
    4934:	0c 4a       	mov	r10,	r12	;
    4936:	b0 12 62 91 	call	#-28318	;#0x9162
    493a:	06 dc       	bis	r12,	r6	;
    493c:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    4940:	1a 41 06 00 	mov	6(r1),	r10	;
    4944:	0a 56       	add	r6,	r10	;
    4946:	81 4a 06 00 	mov	r10,	6(r1)	;
    494a:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    494e:	0a 65       	addc	r5,	r10	;
    4950:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    4954:	17 e1 06 00 	xor	6(r1),	r7	;
    4958:	04 ea       	xor	r10,	r4	;
    495a:	0c 47       	mov	r7,	r12	;
    495c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4960:	0a 4c       	mov	r12,	r10	;
    4962:	0c 44       	mov	r4,	r12	;
    4964:	b0 12 64 91 	call	#-28316	;#0x9164
    4968:	0a dc       	bis	r12,	r10	;
    496a:	81 4a 3e 00 	mov	r10,	62(r1)	; 0x003e
    496e:	0c 44       	mov	r4,	r12	;
    4970:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4974:	05 4c       	mov	r12,	r5	;
    4976:	0c 47       	mov	r7,	r12	;
    4978:	b0 12 64 91 	call	#-28316	;#0x9164
    497c:	05 dc       	bis	r12,	r5	;
    497e:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    4982:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    4986:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    498a:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    498e:	15 41 2c 00 	mov	44(r1),	r5	;0x0002c
    4992:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    4996:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    499a:	0a e5       	xor	r5,	r10	;
    499c:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    49a0:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    49a4:	1b 41 08 00 	mov	8(r1),	r11	;
    49a8:	0b 5a       	add	r10,	r11	;
    49aa:	81 4b 08 00 	mov	r11,	8(r1)	;
    49ae:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    49b2:	0c 66       	addc	r6,	r12	;
    49b4:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    49b8:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    49bc:	0d eb       	xor	r11,	r13	;
    49be:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    49c2:	17 41 2c 00 	mov	44(r1),	r7	;0x0002c
    49c6:	07 ec       	xor	r12,	r7	;
    49c8:	04 4d       	mov	r13,	r4	;
    49ca:	12 c3       	clrc			
    49cc:	04 10       	rrc	r4		;
    49ce:	12 c3       	clrc			
    49d0:	04 10       	rrc	r4		;
    49d2:	12 c3       	clrc			
    49d4:	04 10       	rrc	r4		;
    49d6:	12 c3       	clrc			
    49d8:	04 10       	rrc	r4		;
    49da:	0c 47       	mov	r7,	r12	;
    49dc:	b0 12 5a 91 	call	#-28326	;#0x915a
    49e0:	04 dc       	bis	r12,	r4	;
    49e2:	12 c3       	clrc			
    49e4:	07 10       	rrc	r7		;
    49e6:	12 c3       	clrc			
    49e8:	07 10       	rrc	r7		;
    49ea:	12 c3       	clrc			
    49ec:	07 10       	rrc	r7		;
    49ee:	12 c3       	clrc			
    49f0:	07 10       	rrc	r7		;
    49f2:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    49f6:	b0 12 5a 91 	call	#-28326	;#0x915a
    49fa:	07 dc       	bis	r12,	r7	;
    49fc:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    4a00:	0e 57       	add	r7,	r14	;
    4a02:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    4a06:	05 64       	addc	r4,	r5	;
    4a08:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    4a0c:	0a ee       	xor	r14,	r10	;
    4a0e:	06 e5       	xor	r5,	r6	;
    4a10:	0c 4a       	mov	r10,	r12	;
    4a12:	b0 12 da 91 	call	#-28198	;#0x91da
    4a16:	05 4c       	mov	r12,	r5	;
    4a18:	0c 46       	mov	r6,	r12	;
    4a1a:	b0 12 62 91 	call	#-28318	;#0x9162
    4a1e:	05 dc       	bis	r12,	r5	;
    4a20:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    4a24:	0c 46       	mov	r6,	r12	;
    4a26:	b0 12 da 91 	call	#-28198	;#0x91da
    4a2a:	06 4c       	mov	r12,	r6	;
    4a2c:	0c 4a       	mov	r10,	r12	;
    4a2e:	b0 12 62 91 	call	#-28318	;#0x9162
    4a32:	06 dc       	bis	r12,	r6	;
    4a34:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    4a38:	1a 41 08 00 	mov	8(r1),	r10	;
    4a3c:	0a 56       	add	r6,	r10	;
    4a3e:	81 4a 08 00 	mov	r10,	8(r1)	;
    4a42:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    4a46:	0a 65       	addc	r5,	r10	;
    4a48:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    4a4c:	17 e1 08 00 	xor	8(r1),	r7	;
    4a50:	04 ea       	xor	r10,	r4	;
    4a52:	0c 47       	mov	r7,	r12	;
    4a54:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4a58:	0a 4c       	mov	r12,	r10	;
    4a5a:	0c 44       	mov	r4,	r12	;
    4a5c:	b0 12 64 91 	call	#-28316	;#0x9164
    4a60:	0a dc       	bis	r12,	r10	;
    4a62:	0c 44       	mov	r4,	r12	;
    4a64:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4a68:	06 4c       	mov	r12,	r6	;
    4a6a:	0c 47       	mov	r7,	r12	;
    4a6c:	b0 12 64 91 	call	#-28316	;#0x9164
    4a70:	0c d6       	bis	r6,	r12	;
    4a72:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    4a76:	06 5c       	add	r12,	r6	;
    4a78:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    4a7c:	0b 6a       	addc	r10,	r11	;
    4a7e:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    4a82:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    4a86:	05 eb       	xor	r11,	r5	;
    4a88:	17 41 24 00 	mov	36(r1),	r7	;0x00024
    4a8c:	07 e6       	xor	r6,	r7	;
    4a8e:	1d 41 06 00 	mov	6(r1),	r13	;
    4a92:	0d 55       	add	r5,	r13	;
    4a94:	81 4d 06 00 	mov	r13,	6(r1)	;
    4a98:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    4a9c:	0e 67       	addc	r7,	r14	;
    4a9e:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    4aa2:	0c ed       	xor	r13,	r12	;
    4aa4:	81 4c 10 00 	mov	r12,	16(r1)	; 0x0010
    4aa8:	0a ee       	xor	r14,	r10	;
    4aaa:	04 4c       	mov	r12,	r4	;
    4aac:	12 c3       	clrc			
    4aae:	04 10       	rrc	r4		;
    4ab0:	12 c3       	clrc			
    4ab2:	04 10       	rrc	r4		;
    4ab4:	12 c3       	clrc			
    4ab6:	04 10       	rrc	r4		;
    4ab8:	12 c3       	clrc			
    4aba:	04 10       	rrc	r4		;
    4abc:	0c 4a       	mov	r10,	r12	;
    4abe:	b0 12 5a 91 	call	#-28326	;#0x915a
    4ac2:	04 dc       	bis	r12,	r4	;
    4ac4:	12 c3       	clrc			
    4ac6:	0a 10       	rrc	r10		;
    4ac8:	12 c3       	clrc			
    4aca:	0a 10       	rrc	r10		;
    4acc:	12 c3       	clrc			
    4ace:	0a 10       	rrc	r10		;
    4ad0:	12 c3       	clrc			
    4ad2:	0a 10       	rrc	r10		;
    4ad4:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    4ad8:	b0 12 5a 91 	call	#-28326	;#0x915a
    4adc:	0a dc       	bis	r12,	r10	;
    4ade:	06 5a       	add	r10,	r6	;
    4ae0:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    4ae4:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    4ae8:	0f 64       	addc	r4,	r15	;
    4aea:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    4aee:	05 e6       	xor	r6,	r5	;
    4af0:	07 ef       	xor	r15,	r7	;
    4af2:	0c 45       	mov	r5,	r12	;
    4af4:	b0 12 da 91 	call	#-28198	;#0x91da
    4af8:	06 4c       	mov	r12,	r6	;
    4afa:	0c 47       	mov	r7,	r12	;
    4afc:	b0 12 62 91 	call	#-28318	;#0x9162
    4b00:	06 dc       	bis	r12,	r6	;
    4b02:	81 46 3a 00 	mov	r6,	58(r1)	; 0x003a
    4b06:	0c 47       	mov	r7,	r12	;
    4b08:	b0 12 da 91 	call	#-28198	;#0x91da
    4b0c:	07 4c       	mov	r12,	r7	;
    4b0e:	0c 45       	mov	r5,	r12	;
    4b10:	b0 12 62 91 	call	#-28318	;#0x9162
    4b14:	07 dc       	bis	r12,	r7	;
    4b16:	81 47 2e 00 	mov	r7,	46(r1)	; 0x002e
    4b1a:	1b 41 06 00 	mov	6(r1),	r11	;
    4b1e:	0b 57       	add	r7,	r11	;
    4b20:	81 4b 06 00 	mov	r11,	6(r1)	;
    4b24:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    4b28:	0c 66       	addc	r6,	r12	;
    4b2a:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    4b2e:	0a eb       	xor	r11,	r10	;
    4b30:	04 ec       	xor	r12,	r4	;
    4b32:	0c 4a       	mov	r10,	r12	;
    4b34:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4b38:	07 4c       	mov	r12,	r7	;
    4b3a:	0c 44       	mov	r4,	r12	;
    4b3c:	b0 12 64 91 	call	#-28316	;#0x9164
    4b40:	07 dc       	bis	r12,	r7	;
    4b42:	81 47 44 00 	mov	r7,	68(r1)	; 0x0044
    4b46:	0c 44       	mov	r4,	r12	;
    4b48:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4b4c:	05 4c       	mov	r12,	r5	;
    4b4e:	0c 4a       	mov	r10,	r12	;
    4b50:	b0 12 64 91 	call	#-28316	;#0x9164
    4b54:	05 dc       	bis	r12,	r5	;
    4b56:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    4b5a:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    4b5e:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    4b62:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4b66:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    4b6a:	15 61 30 00 	addc	48(r1),	r5	;0x00030
    4b6e:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    4b72:	0a e5       	xor	r5,	r10	;
    4b74:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    4b78:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    4b7c:	1b 41 08 00 	mov	8(r1),	r11	;
    4b80:	0b 5a       	add	r10,	r11	;
    4b82:	81 4b 08 00 	mov	r11,	8(r1)	;
    4b86:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    4b8a:	0c 66       	addc	r6,	r12	;
    4b8c:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    4b90:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
    4b94:	0d eb       	xor	r11,	r13	;
    4b96:	81 4d 22 00 	mov	r13,	34(r1)	; 0x0022
    4b9a:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    4b9e:	07 ec       	xor	r12,	r7	;
    4ba0:	04 4d       	mov	r13,	r4	;
    4ba2:	12 c3       	clrc			
    4ba4:	04 10       	rrc	r4		;
    4ba6:	12 c3       	clrc			
    4ba8:	04 10       	rrc	r4		;
    4baa:	12 c3       	clrc			
    4bac:	04 10       	rrc	r4		;
    4bae:	12 c3       	clrc			
    4bb0:	04 10       	rrc	r4		;
    4bb2:	0c 47       	mov	r7,	r12	;
    4bb4:	b0 12 5a 91 	call	#-28326	;#0x915a
    4bb8:	04 dc       	bis	r12,	r4	;
    4bba:	12 c3       	clrc			
    4bbc:	07 10       	rrc	r7		;
    4bbe:	12 c3       	clrc			
    4bc0:	07 10       	rrc	r7		;
    4bc2:	12 c3       	clrc			
    4bc4:	07 10       	rrc	r7		;
    4bc6:	12 c3       	clrc			
    4bc8:	07 10       	rrc	r7		;
    4bca:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4bce:	b0 12 5a 91 	call	#-28326	;#0x915a
    4bd2:	07 dc       	bis	r12,	r7	;
    4bd4:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    4bd8:	0e 57       	add	r7,	r14	;
    4bda:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    4bde:	05 64       	addc	r4,	r5	;
    4be0:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    4be4:	0a ee       	xor	r14,	r10	;
    4be6:	06 e5       	xor	r5,	r6	;
    4be8:	0c 4a       	mov	r10,	r12	;
    4bea:	b0 12 da 91 	call	#-28198	;#0x91da
    4bee:	05 4c       	mov	r12,	r5	;
    4bf0:	0c 46       	mov	r6,	r12	;
    4bf2:	b0 12 62 91 	call	#-28318	;#0x9162
    4bf6:	05 dc       	bis	r12,	r5	;
    4bf8:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    4bfc:	0c 46       	mov	r6,	r12	;
    4bfe:	b0 12 da 91 	call	#-28198	;#0x91da
    4c02:	06 4c       	mov	r12,	r6	;
    4c04:	0c 4a       	mov	r10,	r12	;
    4c06:	b0 12 62 91 	call	#-28318	;#0x9162
    4c0a:	06 dc       	bis	r12,	r6	;
    4c0c:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    4c10:	1a 41 08 00 	mov	8(r1),	r10	;
    4c14:	0a 56       	add	r6,	r10	;
    4c16:	81 4a 08 00 	mov	r10,	8(r1)	;
    4c1a:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    4c1e:	0a 65       	addc	r5,	r10	;
    4c20:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    4c24:	17 e1 08 00 	xor	8(r1),	r7	;
    4c28:	04 ea       	xor	r10,	r4	;
    4c2a:	0c 47       	mov	r7,	r12	;
    4c2c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4c30:	0a 4c       	mov	r12,	r10	;
    4c32:	0c 44       	mov	r4,	r12	;
    4c34:	b0 12 64 91 	call	#-28316	;#0x9164
    4c38:	0a dc       	bis	r12,	r10	;
    4c3a:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    4c3e:	0c 44       	mov	r4,	r12	;
    4c40:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4c44:	05 4c       	mov	r12,	r5	;
    4c46:	0c 47       	mov	r7,	r12	;
    4c48:	b0 12 64 91 	call	#-28316	;#0x9164
    4c4c:	05 dc       	bis	r12,	r5	;
    4c4e:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    4c52:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    4c56:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    4c5a:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    4c5e:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    4c62:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    4c66:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    4c6a:	0a e5       	xor	r5,	r10	;
    4c6c:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    4c70:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    4c74:	1b 41 02 00 	mov	2(r1),	r11	;
    4c78:	0b 5a       	add	r10,	r11	;
    4c7a:	81 4b 02 00 	mov	r11,	2(r1)	;
    4c7e:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4c82:	0c 66       	addc	r6,	r12	;
    4c84:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    4c88:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    4c8c:	0d eb       	xor	r11,	r13	;
    4c8e:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    4c92:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    4c96:	07 ec       	xor	r12,	r7	;
    4c98:	04 4d       	mov	r13,	r4	;
    4c9a:	12 c3       	clrc			
    4c9c:	04 10       	rrc	r4		;
    4c9e:	12 c3       	clrc			
    4ca0:	04 10       	rrc	r4		;
    4ca2:	12 c3       	clrc			
    4ca4:	04 10       	rrc	r4		;
    4ca6:	12 c3       	clrc			
    4ca8:	04 10       	rrc	r4		;
    4caa:	0c 47       	mov	r7,	r12	;
    4cac:	b0 12 5a 91 	call	#-28326	;#0x915a
    4cb0:	04 dc       	bis	r12,	r4	;
    4cb2:	12 c3       	clrc			
    4cb4:	07 10       	rrc	r7		;
    4cb6:	12 c3       	clrc			
    4cb8:	07 10       	rrc	r7		;
    4cba:	12 c3       	clrc			
    4cbc:	07 10       	rrc	r7		;
    4cbe:	12 c3       	clrc			
    4cc0:	07 10       	rrc	r7		;
    4cc2:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4cc6:	b0 12 5a 91 	call	#-28326	;#0x915a
    4cca:	07 dc       	bis	r12,	r7	;
    4ccc:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    4cd0:	0e 57       	add	r7,	r14	;
    4cd2:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    4cd6:	05 64       	addc	r4,	r5	;
    4cd8:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    4cdc:	0a ee       	xor	r14,	r10	;
    4cde:	06 e5       	xor	r5,	r6	;
    4ce0:	0c 4a       	mov	r10,	r12	;
    4ce2:	b0 12 da 91 	call	#-28198	;#0x91da
    4ce6:	05 4c       	mov	r12,	r5	;
    4ce8:	0c 46       	mov	r6,	r12	;
    4cea:	b0 12 62 91 	call	#-28318	;#0x9162
    4cee:	05 dc       	bis	r12,	r5	;
    4cf0:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    4cf4:	0c 46       	mov	r6,	r12	;
    4cf6:	b0 12 da 91 	call	#-28198	;#0x91da
    4cfa:	06 4c       	mov	r12,	r6	;
    4cfc:	0c 4a       	mov	r10,	r12	;
    4cfe:	b0 12 62 91 	call	#-28318	;#0x9162
    4d02:	06 dc       	bis	r12,	r6	;
    4d04:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    4d08:	1a 41 02 00 	mov	2(r1),	r10	;
    4d0c:	0a 56       	add	r6,	r10	;
    4d0e:	81 4a 02 00 	mov	r10,	2(r1)	;
    4d12:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    4d16:	0a 65       	addc	r5,	r10	;
    4d18:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    4d1c:	17 e1 02 00 	xor	2(r1),	r7	;
    4d20:	04 ea       	xor	r10,	r4	;
    4d22:	0c 47       	mov	r7,	r12	;
    4d24:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4d28:	0a 4c       	mov	r12,	r10	;
    4d2a:	0c 44       	mov	r4,	r12	;
    4d2c:	b0 12 64 91 	call	#-28316	;#0x9164
    4d30:	0a dc       	bis	r12,	r10	;
    4d32:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    4d36:	0c 44       	mov	r4,	r12	;
    4d38:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4d3c:	05 4c       	mov	r12,	r5	;
    4d3e:	0c 47       	mov	r7,	r12	;
    4d40:	b0 12 64 91 	call	#-28316	;#0x9164
    4d44:	05 dc       	bis	r12,	r5	;
    4d46:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    4d4a:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    4d4e:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    4d52:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    4d56:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    4d5a:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    4d5e:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    4d62:	0a e5       	xor	r5,	r10	;
    4d64:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    4d68:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    4d6c:	1b 41 04 00 	mov	4(r1),	r11	;
    4d70:	0b 5a       	add	r10,	r11	;
    4d72:	81 4b 04 00 	mov	r11,	4(r1)	;
    4d76:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4d7a:	0c 66       	addc	r6,	r12	;
    4d7c:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    4d80:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    4d84:	0d eb       	xor	r11,	r13	;
    4d86:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    4d8a:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    4d8e:	07 ec       	xor	r12,	r7	;
    4d90:	04 4d       	mov	r13,	r4	;
    4d92:	12 c3       	clrc			
    4d94:	04 10       	rrc	r4		;
    4d96:	12 c3       	clrc			
    4d98:	04 10       	rrc	r4		;
    4d9a:	12 c3       	clrc			
    4d9c:	04 10       	rrc	r4		;
    4d9e:	12 c3       	clrc			
    4da0:	04 10       	rrc	r4		;
    4da2:	0c 47       	mov	r7,	r12	;
    4da4:	b0 12 5a 91 	call	#-28326	;#0x915a
    4da8:	04 dc       	bis	r12,	r4	;
    4daa:	12 c3       	clrc			
    4dac:	07 10       	rrc	r7		;
    4dae:	12 c3       	clrc			
    4db0:	07 10       	rrc	r7		;
    4db2:	12 c3       	clrc			
    4db4:	07 10       	rrc	r7		;
    4db6:	12 c3       	clrc			
    4db8:	07 10       	rrc	r7		;
    4dba:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    4dbe:	b0 12 5a 91 	call	#-28326	;#0x915a
    4dc2:	07 dc       	bis	r12,	r7	;
    4dc4:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    4dc8:	0e 57       	add	r7,	r14	;
    4dca:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    4dce:	05 64       	addc	r4,	r5	;
    4dd0:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    4dd4:	0a ee       	xor	r14,	r10	;
    4dd6:	06 e5       	xor	r5,	r6	;
    4dd8:	0c 4a       	mov	r10,	r12	;
    4dda:	b0 12 da 91 	call	#-28198	;#0x91da
    4dde:	05 4c       	mov	r12,	r5	;
    4de0:	0c 46       	mov	r6,	r12	;
    4de2:	b0 12 62 91 	call	#-28318	;#0x9162
    4de6:	05 dc       	bis	r12,	r5	;
    4de8:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    4dec:	0c 46       	mov	r6,	r12	;
    4dee:	b0 12 da 91 	call	#-28198	;#0x91da
    4df2:	05 4c       	mov	r12,	r5	;
    4df4:	0c 4a       	mov	r10,	r12	;
    4df6:	b0 12 62 91 	call	#-28318	;#0x9162
    4dfa:	05 dc       	bis	r12,	r5	;
    4dfc:	1a 41 04 00 	mov	4(r1),	r10	;
    4e00:	0a 55       	add	r5,	r10	;
    4e02:	81 4a 04 00 	mov	r10,	4(r1)	;
    4e06:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    4e0a:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    4e0e:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    4e12:	17 e1 04 00 	xor	4(r1),	r7	;
    4e16:	04 ea       	xor	r10,	r4	;
    4e18:	0c 47       	mov	r7,	r12	;
    4e1a:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4e1e:	0a 4c       	mov	r12,	r10	;
    4e20:	0c 44       	mov	r4,	r12	;
    4e22:	b0 12 64 91 	call	#-28316	;#0x9164
    4e26:	0a dc       	bis	r12,	r10	;
    4e28:	81 4a 3e 00 	mov	r10,	62(r1)	; 0x003e
    4e2c:	0c 44       	mov	r4,	r12	;
    4e2e:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4e32:	0a 4c       	mov	r12,	r10	;
    4e34:	0c 47       	mov	r7,	r12	;
    4e36:	b0 12 64 91 	call	#-28316	;#0x9164
    4e3a:	0a dc       	bis	r12,	r10	;
    4e3c:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    4e40:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    4e44:	16 51 10 00 	add	16(r1),	r6	;0x00010
    4e48:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    4e4c:	1a 61 3c 00 	addc	60(r1),	r10	;0x0003c
    4e50:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    4e54:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    4e58:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    4e5c:	05 e6       	xor	r6,	r5	;
    4e5e:	1b 41 02 00 	mov	2(r1),	r11	;
    4e62:	0b 5a       	add	r10,	r11	;
    4e64:	81 4b 02 00 	mov	r11,	2(r1)	;
    4e68:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4e6c:	0c 65       	addc	r5,	r12	;
    4e6e:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    4e72:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    4e76:	0d eb       	xor	r11,	r13	;
    4e78:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    4e7c:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    4e80:	07 ec       	xor	r12,	r7	;
    4e82:	04 4d       	mov	r13,	r4	;
    4e84:	12 c3       	clrc			
    4e86:	04 10       	rrc	r4		;
    4e88:	12 c3       	clrc			
    4e8a:	04 10       	rrc	r4		;
    4e8c:	12 c3       	clrc			
    4e8e:	04 10       	rrc	r4		;
    4e90:	12 c3       	clrc			
    4e92:	04 10       	rrc	r4		;
    4e94:	0c 47       	mov	r7,	r12	;
    4e96:	b0 12 5a 91 	call	#-28326	;#0x915a
    4e9a:	04 dc       	bis	r12,	r4	;
    4e9c:	12 c3       	clrc			
    4e9e:	07 10       	rrc	r7		;
    4ea0:	12 c3       	clrc			
    4ea2:	07 10       	rrc	r7		;
    4ea4:	12 c3       	clrc			
    4ea6:	07 10       	rrc	r7		;
    4ea8:	12 c3       	clrc			
    4eaa:	07 10       	rrc	r7		;
    4eac:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    4eb0:	b0 12 5a 91 	call	#-28326	;#0x915a
    4eb4:	07 dc       	bis	r12,	r7	;
    4eb6:	06 57       	add	r7,	r6	;
    4eb8:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    4ebc:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    4ec0:	0e 64       	addc	r4,	r14	;
    4ec2:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    4ec6:	0a e6       	xor	r6,	r10	;
    4ec8:	06 4e       	mov	r14,	r6	;
    4eca:	06 e5       	xor	r5,	r6	;
    4ecc:	0c 4a       	mov	r10,	r12	;
    4ece:	b0 12 da 91 	call	#-28198	;#0x91da
    4ed2:	05 4c       	mov	r12,	r5	;
    4ed4:	0c 46       	mov	r6,	r12	;
    4ed6:	b0 12 62 91 	call	#-28318	;#0x9162
    4eda:	05 dc       	bis	r12,	r5	;
    4edc:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    4ee0:	0c 46       	mov	r6,	r12	;
    4ee2:	b0 12 da 91 	call	#-28198	;#0x91da
    4ee6:	06 4c       	mov	r12,	r6	;
    4ee8:	0c 4a       	mov	r10,	r12	;
    4eea:	b0 12 62 91 	call	#-28318	;#0x9162
    4eee:	06 dc       	bis	r12,	r6	;
    4ef0:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    4ef4:	1a 41 02 00 	mov	2(r1),	r10	;
    4ef8:	0a 56       	add	r6,	r10	;
    4efa:	81 4a 02 00 	mov	r10,	2(r1)	;
    4efe:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    4f02:	0a 65       	addc	r5,	r10	;
    4f04:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    4f08:	17 e1 02 00 	xor	2(r1),	r7	;
    4f0c:	04 ea       	xor	r10,	r4	;
    4f0e:	0c 47       	mov	r7,	r12	;
    4f10:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4f14:	0a 4c       	mov	r12,	r10	;
    4f16:	0c 44       	mov	r4,	r12	;
    4f18:	b0 12 64 91 	call	#-28316	;#0x9164
    4f1c:	0a dc       	bis	r12,	r10	;
    4f1e:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    4f22:	0c 44       	mov	r4,	r12	;
    4f24:	b0 12 d6 91 	call	#-28202	;#0x91d6
    4f28:	05 4c       	mov	r12,	r5	;
    4f2a:	0c 47       	mov	r7,	r12	;
    4f2c:	b0 12 64 91 	call	#-28316	;#0x9164
    4f30:	05 dc       	bis	r12,	r5	;
    4f32:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    4f36:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    4f3a:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    4f3e:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    4f42:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    4f46:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    4f4a:	1a 41 3a 00 	mov	58(r1),	r10	;0x0003a
    4f4e:	0a e5       	xor	r5,	r10	;
    4f50:	16 41 2e 00 	mov	46(r1),	r6	;0x0002e
    4f54:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    4f58:	1b 41 04 00 	mov	4(r1),	r11	;
    4f5c:	0b 5a       	add	r10,	r11	;
    4f5e:	81 4b 04 00 	mov	r11,	4(r1)	;
    4f62:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    4f66:	0c 66       	addc	r6,	r12	;
    4f68:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    4f6c:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    4f70:	0d eb       	xor	r11,	r13	;
    4f72:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    4f76:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    4f7a:	07 ec       	xor	r12,	r7	;
    4f7c:	04 4d       	mov	r13,	r4	;
    4f7e:	12 c3       	clrc			
    4f80:	04 10       	rrc	r4		;
    4f82:	12 c3       	clrc			
    4f84:	04 10       	rrc	r4		;
    4f86:	12 c3       	clrc			
    4f88:	04 10       	rrc	r4		;
    4f8a:	12 c3       	clrc			
    4f8c:	04 10       	rrc	r4		;
    4f8e:	0c 47       	mov	r7,	r12	;
    4f90:	b0 12 5a 91 	call	#-28326	;#0x915a
    4f94:	04 dc       	bis	r12,	r4	;
    4f96:	12 c3       	clrc			
    4f98:	07 10       	rrc	r7		;
    4f9a:	12 c3       	clrc			
    4f9c:	07 10       	rrc	r7		;
    4f9e:	12 c3       	clrc			
    4fa0:	07 10       	rrc	r7		;
    4fa2:	12 c3       	clrc			
    4fa4:	07 10       	rrc	r7		;
    4fa6:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4faa:	b0 12 5a 91 	call	#-28326	;#0x915a
    4fae:	07 dc       	bis	r12,	r7	;
    4fb0:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    4fb4:	0e 57       	add	r7,	r14	;
    4fb6:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    4fba:	05 64       	addc	r4,	r5	;
    4fbc:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    4fc0:	0a ee       	xor	r14,	r10	;
    4fc2:	06 e5       	xor	r5,	r6	;
    4fc4:	0c 4a       	mov	r10,	r12	;
    4fc6:	b0 12 da 91 	call	#-28198	;#0x91da
    4fca:	05 4c       	mov	r12,	r5	;
    4fcc:	0c 46       	mov	r6,	r12	;
    4fce:	b0 12 62 91 	call	#-28318	;#0x9162
    4fd2:	05 dc       	bis	r12,	r5	;
    4fd4:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    4fd8:	0c 46       	mov	r6,	r12	;
    4fda:	b0 12 da 91 	call	#-28198	;#0x91da
    4fde:	06 4c       	mov	r12,	r6	;
    4fe0:	0c 4a       	mov	r10,	r12	;
    4fe2:	b0 12 62 91 	call	#-28318	;#0x9162
    4fe6:	06 dc       	bis	r12,	r6	;
    4fe8:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    4fec:	1a 41 04 00 	mov	4(r1),	r10	;
    4ff0:	0a 56       	add	r6,	r10	;
    4ff2:	81 4a 04 00 	mov	r10,	4(r1)	;
    4ff6:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    4ffa:	0a 65       	addc	r5,	r10	;
    4ffc:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    5000:	17 e1 04 00 	xor	4(r1),	r7	;
    5004:	04 ea       	xor	r10,	r4	;
    5006:	0c 47       	mov	r7,	r12	;
    5008:	b0 12 d6 91 	call	#-28202	;#0x91d6
    500c:	0a 4c       	mov	r12,	r10	;
    500e:	0c 44       	mov	r4,	r12	;
    5010:	b0 12 64 91 	call	#-28316	;#0x9164
    5014:	0a dc       	bis	r12,	r10	;
    5016:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    501a:	0c 44       	mov	r4,	r12	;
    501c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5020:	05 4c       	mov	r12,	r5	;
    5022:	0c 47       	mov	r7,	r12	;
    5024:	b0 12 64 91 	call	#-28316	;#0x9164
    5028:	05 dc       	bis	r12,	r5	;
    502a:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    502e:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    5032:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    5036:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    503a:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    503e:	15 61 3e 00 	addc	62(r1),	r5	;0x0003e
    5042:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    5046:	0a e5       	xor	r5,	r10	;
    5048:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    504c:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    5050:	1b 41 06 00 	mov	6(r1),	r11	;
    5054:	0b 5a       	add	r10,	r11	;
    5056:	81 4b 06 00 	mov	r11,	6(r1)	;
    505a:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    505e:	0c 66       	addc	r6,	r12	;
    5060:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    5064:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    5068:	0d eb       	xor	r11,	r13	;
    506a:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    506e:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    5072:	07 ec       	xor	r12,	r7	;
    5074:	04 4d       	mov	r13,	r4	;
    5076:	12 c3       	clrc			
    5078:	04 10       	rrc	r4		;
    507a:	12 c3       	clrc			
    507c:	04 10       	rrc	r4		;
    507e:	12 c3       	clrc			
    5080:	04 10       	rrc	r4		;
    5082:	12 c3       	clrc			
    5084:	04 10       	rrc	r4		;
    5086:	0c 47       	mov	r7,	r12	;
    5088:	b0 12 5a 91 	call	#-28326	;#0x915a
    508c:	04 dc       	bis	r12,	r4	;
    508e:	12 c3       	clrc			
    5090:	07 10       	rrc	r7		;
    5092:	12 c3       	clrc			
    5094:	07 10       	rrc	r7		;
    5096:	12 c3       	clrc			
    5098:	07 10       	rrc	r7		;
    509a:	12 c3       	clrc			
    509c:	07 10       	rrc	r7		;
    509e:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    50a2:	b0 12 5a 91 	call	#-28326	;#0x915a
    50a6:	07 dc       	bis	r12,	r7	;
    50a8:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    50ac:	0e 57       	add	r7,	r14	;
    50ae:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    50b2:	05 64       	addc	r4,	r5	;
    50b4:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    50b8:	0a ee       	xor	r14,	r10	;
    50ba:	06 e5       	xor	r5,	r6	;
    50bc:	0c 4a       	mov	r10,	r12	;
    50be:	b0 12 da 91 	call	#-28198	;#0x91da
    50c2:	05 4c       	mov	r12,	r5	;
    50c4:	0c 46       	mov	r6,	r12	;
    50c6:	b0 12 62 91 	call	#-28318	;#0x9162
    50ca:	05 dc       	bis	r12,	r5	;
    50cc:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    50d0:	0c 46       	mov	r6,	r12	;
    50d2:	b0 12 da 91 	call	#-28198	;#0x91da
    50d6:	06 4c       	mov	r12,	r6	;
    50d8:	0c 4a       	mov	r10,	r12	;
    50da:	b0 12 62 91 	call	#-28318	;#0x9162
    50de:	06 dc       	bis	r12,	r6	;
    50e0:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    50e4:	1a 41 06 00 	mov	6(r1),	r10	;
    50e8:	0a 56       	add	r6,	r10	;
    50ea:	81 4a 06 00 	mov	r10,	6(r1)	;
    50ee:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    50f2:	0a 65       	addc	r5,	r10	;
    50f4:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    50f8:	17 e1 06 00 	xor	6(r1),	r7	;
    50fc:	04 ea       	xor	r10,	r4	;
    50fe:	0c 47       	mov	r7,	r12	;
    5100:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5104:	0a 4c       	mov	r12,	r10	;
    5106:	0c 44       	mov	r4,	r12	;
    5108:	b0 12 64 91 	call	#-28316	;#0x9164
    510c:	0a dc       	bis	r12,	r10	;
    510e:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    5112:	0c 44       	mov	r4,	r12	;
    5114:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5118:	05 4c       	mov	r12,	r5	;
    511a:	0c 47       	mov	r7,	r12	;
    511c:	b0 12 64 91 	call	#-28316	;#0x9164
    5120:	05 dc       	bis	r12,	r5	;
    5122:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    5126:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    512a:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    512e:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    5132:	15 41 44 00 	mov	68(r1),	r5	;0x00044
    5136:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    513a:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    513e:	0a e5       	xor	r5,	r10	;
    5140:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    5144:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    5148:	1b 41 08 00 	mov	8(r1),	r11	;
    514c:	0b 5a       	add	r10,	r11	;
    514e:	81 4b 08 00 	mov	r11,	8(r1)	;
    5152:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    5156:	0c 66       	addc	r6,	r12	;
    5158:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    515c:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    5160:	0d eb       	xor	r11,	r13	;
    5162:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    5166:	17 41 44 00 	mov	68(r1),	r7	;0x00044
    516a:	07 ec       	xor	r12,	r7	;
    516c:	04 4d       	mov	r13,	r4	;
    516e:	12 c3       	clrc			
    5170:	04 10       	rrc	r4		;
    5172:	12 c3       	clrc			
    5174:	04 10       	rrc	r4		;
    5176:	12 c3       	clrc			
    5178:	04 10       	rrc	r4		;
    517a:	12 c3       	clrc			
    517c:	04 10       	rrc	r4		;
    517e:	0c 47       	mov	r7,	r12	;
    5180:	b0 12 5a 91 	call	#-28326	;#0x915a
    5184:	04 dc       	bis	r12,	r4	;
    5186:	12 c3       	clrc			
    5188:	07 10       	rrc	r7		;
    518a:	12 c3       	clrc			
    518c:	07 10       	rrc	r7		;
    518e:	12 c3       	clrc			
    5190:	07 10       	rrc	r7		;
    5192:	12 c3       	clrc			
    5194:	07 10       	rrc	r7		;
    5196:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    519a:	b0 12 5a 91 	call	#-28326	;#0x915a
    519e:	07 dc       	bis	r12,	r7	;
    51a0:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    51a4:	0e 57       	add	r7,	r14	;
    51a6:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    51aa:	05 64       	addc	r4,	r5	;
    51ac:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    51b0:	0a ee       	xor	r14,	r10	;
    51b2:	06 e5       	xor	r5,	r6	;
    51b4:	0c 4a       	mov	r10,	r12	;
    51b6:	b0 12 da 91 	call	#-28198	;#0x91da
    51ba:	05 4c       	mov	r12,	r5	;
    51bc:	0c 46       	mov	r6,	r12	;
    51be:	b0 12 62 91 	call	#-28318	;#0x9162
    51c2:	05 dc       	bis	r12,	r5	;
    51c4:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    51c8:	0c 46       	mov	r6,	r12	;
    51ca:	b0 12 da 91 	call	#-28198	;#0x91da
    51ce:	06 4c       	mov	r12,	r6	;
    51d0:	0c 4a       	mov	r10,	r12	;
    51d2:	b0 12 62 91 	call	#-28318	;#0x9162
    51d6:	06 dc       	bis	r12,	r6	;
    51d8:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    51dc:	1a 41 08 00 	mov	8(r1),	r10	;
    51e0:	0a 56       	add	r6,	r10	;
    51e2:	81 4a 08 00 	mov	r10,	8(r1)	;
    51e6:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    51ea:	0a 65       	addc	r5,	r10	;
    51ec:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    51f0:	17 e1 08 00 	xor	8(r1),	r7	;
    51f4:	04 ea       	xor	r10,	r4	;
    51f6:	0c 47       	mov	r7,	r12	;
    51f8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    51fc:	0a 4c       	mov	r12,	r10	;
    51fe:	0c 44       	mov	r4,	r12	;
    5200:	b0 12 64 91 	call	#-28316	;#0x9164
    5204:	0a dc       	bis	r12,	r10	;
    5206:	0c 44       	mov	r4,	r12	;
    5208:	b0 12 d6 91 	call	#-28202	;#0x91d6
    520c:	06 4c       	mov	r12,	r6	;
    520e:	0c 47       	mov	r7,	r12	;
    5210:	b0 12 64 91 	call	#-28316	;#0x9164
    5214:	0c d6       	bis	r6,	r12	;
    5216:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    521a:	06 5c       	add	r12,	r6	;
    521c:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    5220:	0b 6a       	addc	r10,	r11	;
    5222:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    5226:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    522a:	05 eb       	xor	r11,	r5	;
    522c:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    5230:	07 e6       	xor	r6,	r7	;
    5232:	1d 41 06 00 	mov	6(r1),	r13	;
    5236:	0d 55       	add	r5,	r13	;
    5238:	81 4d 06 00 	mov	r13,	6(r1)	;
    523c:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    5240:	0e 67       	addc	r7,	r14	;
    5242:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    5246:	0c ed       	xor	r13,	r12	;
    5248:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    524c:	0a ee       	xor	r14,	r10	;
    524e:	04 4c       	mov	r12,	r4	;
    5250:	12 c3       	clrc			
    5252:	04 10       	rrc	r4		;
    5254:	12 c3       	clrc			
    5256:	04 10       	rrc	r4		;
    5258:	12 c3       	clrc			
    525a:	04 10       	rrc	r4		;
    525c:	12 c3       	clrc			
    525e:	04 10       	rrc	r4		;
    5260:	0c 4a       	mov	r10,	r12	;
    5262:	b0 12 5a 91 	call	#-28326	;#0x915a
    5266:	04 dc       	bis	r12,	r4	;
    5268:	12 c3       	clrc			
    526a:	0a 10       	rrc	r10		;
    526c:	12 c3       	clrc			
    526e:	0a 10       	rrc	r10		;
    5270:	12 c3       	clrc			
    5272:	0a 10       	rrc	r10		;
    5274:	12 c3       	clrc			
    5276:	0a 10       	rrc	r10		;
    5278:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    527c:	b0 12 5a 91 	call	#-28326	;#0x915a
    5280:	0a dc       	bis	r12,	r10	;
    5282:	06 5a       	add	r10,	r6	;
    5284:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    5288:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    528c:	0f 64       	addc	r4,	r15	;
    528e:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    5292:	05 e6       	xor	r6,	r5	;
    5294:	07 ef       	xor	r15,	r7	;
    5296:	0c 45       	mov	r5,	r12	;
    5298:	b0 12 da 91 	call	#-28198	;#0x91da
    529c:	06 4c       	mov	r12,	r6	;
    529e:	0c 47       	mov	r7,	r12	;
    52a0:	b0 12 62 91 	call	#-28318	;#0x9162
    52a4:	06 dc       	bis	r12,	r6	;
    52a6:	81 46 30 00 	mov	r6,	48(r1)	; 0x0030
    52aa:	0c 47       	mov	r7,	r12	;
    52ac:	b0 12 da 91 	call	#-28198	;#0x91da
    52b0:	07 4c       	mov	r12,	r7	;
    52b2:	0c 45       	mov	r5,	r12	;
    52b4:	b0 12 62 91 	call	#-28318	;#0x9162
    52b8:	07 dc       	bis	r12,	r7	;
    52ba:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    52be:	1b 41 06 00 	mov	6(r1),	r11	;
    52c2:	0b 57       	add	r7,	r11	;
    52c4:	81 4b 06 00 	mov	r11,	6(r1)	;
    52c8:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    52cc:	0c 66       	addc	r6,	r12	;
    52ce:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    52d2:	0a eb       	xor	r11,	r10	;
    52d4:	04 ec       	xor	r12,	r4	;
    52d6:	0c 4a       	mov	r10,	r12	;
    52d8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    52dc:	07 4c       	mov	r12,	r7	;
    52de:	0c 44       	mov	r4,	r12	;
    52e0:	b0 12 64 91 	call	#-28316	;#0x9164
    52e4:	07 dc       	bis	r12,	r7	;
    52e6:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    52ea:	0c 44       	mov	r4,	r12	;
    52ec:	b0 12 d6 91 	call	#-28202	;#0x91d6
    52f0:	05 4c       	mov	r12,	r5	;
    52f2:	0c 4a       	mov	r10,	r12	;
    52f4:	b0 12 64 91 	call	#-28316	;#0x9164
    52f8:	05 dc       	bis	r12,	r5	;
    52fa:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    52fe:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    5302:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    5306:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    530a:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    530e:	15 61 2e 00 	addc	46(r1),	r5	;0x0002e
    5312:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    5316:	0a e5       	xor	r5,	r10	;
    5318:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    531c:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    5320:	1b 41 08 00 	mov	8(r1),	r11	;
    5324:	0b 5a       	add	r10,	r11	;
    5326:	81 4b 08 00 	mov	r11,	8(r1)	;
    532a:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    532e:	0c 66       	addc	r6,	r12	;
    5330:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    5334:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    5338:	0d eb       	xor	r11,	r13	;
    533a:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    533e:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    5342:	07 ec       	xor	r12,	r7	;
    5344:	04 4d       	mov	r13,	r4	;
    5346:	12 c3       	clrc			
    5348:	04 10       	rrc	r4		;
    534a:	12 c3       	clrc			
    534c:	04 10       	rrc	r4		;
    534e:	12 c3       	clrc			
    5350:	04 10       	rrc	r4		;
    5352:	12 c3       	clrc			
    5354:	04 10       	rrc	r4		;
    5356:	0c 47       	mov	r7,	r12	;
    5358:	b0 12 5a 91 	call	#-28326	;#0x915a
    535c:	04 dc       	bis	r12,	r4	;
    535e:	12 c3       	clrc			
    5360:	07 10       	rrc	r7		;
    5362:	12 c3       	clrc			
    5364:	07 10       	rrc	r7		;
    5366:	12 c3       	clrc			
    5368:	07 10       	rrc	r7		;
    536a:	12 c3       	clrc			
    536c:	07 10       	rrc	r7		;
    536e:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    5372:	b0 12 5a 91 	call	#-28326	;#0x915a
    5376:	07 dc       	bis	r12,	r7	;
    5378:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    537c:	0e 57       	add	r7,	r14	;
    537e:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    5382:	05 64       	addc	r4,	r5	;
    5384:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    5388:	0a ee       	xor	r14,	r10	;
    538a:	06 e5       	xor	r5,	r6	;
    538c:	0c 4a       	mov	r10,	r12	;
    538e:	b0 12 da 91 	call	#-28198	;#0x91da
    5392:	05 4c       	mov	r12,	r5	;
    5394:	0c 46       	mov	r6,	r12	;
    5396:	b0 12 62 91 	call	#-28318	;#0x9162
    539a:	05 dc       	bis	r12,	r5	;
    539c:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    53a0:	0c 46       	mov	r6,	r12	;
    53a2:	b0 12 da 91 	call	#-28198	;#0x91da
    53a6:	06 4c       	mov	r12,	r6	;
    53a8:	0c 4a       	mov	r10,	r12	;
    53aa:	b0 12 62 91 	call	#-28318	;#0x9162
    53ae:	06 dc       	bis	r12,	r6	;
    53b0:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    53b4:	1a 41 08 00 	mov	8(r1),	r10	;
    53b8:	0a 56       	add	r6,	r10	;
    53ba:	81 4a 08 00 	mov	r10,	8(r1)	;
    53be:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    53c2:	0a 65       	addc	r5,	r10	;
    53c4:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    53c8:	17 e1 08 00 	xor	8(r1),	r7	;
    53cc:	04 ea       	xor	r10,	r4	;
    53ce:	0c 47       	mov	r7,	r12	;
    53d0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    53d4:	0a 4c       	mov	r12,	r10	;
    53d6:	0c 44       	mov	r4,	r12	;
    53d8:	b0 12 64 91 	call	#-28316	;#0x9164
    53dc:	0a dc       	bis	r12,	r10	;
    53de:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    53e2:	0c 44       	mov	r4,	r12	;
    53e4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    53e8:	05 4c       	mov	r12,	r5	;
    53ea:	0c 47       	mov	r7,	r12	;
    53ec:	b0 12 64 91 	call	#-28316	;#0x9164
    53f0:	05 dc       	bis	r12,	r5	;
    53f2:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    53f6:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    53fa:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    53fe:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    5402:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    5406:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    540a:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    540e:	0a e5       	xor	r5,	r10	;
    5410:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    5414:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    5418:	1b 41 02 00 	mov	2(r1),	r11	;
    541c:	0b 5a       	add	r10,	r11	;
    541e:	81 4b 02 00 	mov	r11,	2(r1)	;
    5422:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    5426:	0c 66       	addc	r6,	r12	;
    5428:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    542c:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    5430:	0d eb       	xor	r11,	r13	;
    5432:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    5436:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    543a:	07 ec       	xor	r12,	r7	;
    543c:	04 4d       	mov	r13,	r4	;
    543e:	12 c3       	clrc			
    5440:	04 10       	rrc	r4		;
    5442:	12 c3       	clrc			
    5444:	04 10       	rrc	r4		;
    5446:	12 c3       	clrc			
    5448:	04 10       	rrc	r4		;
    544a:	12 c3       	clrc			
    544c:	04 10       	rrc	r4		;
    544e:	0c 47       	mov	r7,	r12	;
    5450:	b0 12 5a 91 	call	#-28326	;#0x915a
    5454:	04 dc       	bis	r12,	r4	;
    5456:	12 c3       	clrc			
    5458:	07 10       	rrc	r7		;
    545a:	12 c3       	clrc			
    545c:	07 10       	rrc	r7		;
    545e:	12 c3       	clrc			
    5460:	07 10       	rrc	r7		;
    5462:	12 c3       	clrc			
    5464:	07 10       	rrc	r7		;
    5466:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    546a:	b0 12 5a 91 	call	#-28326	;#0x915a
    546e:	07 dc       	bis	r12,	r7	;
    5470:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    5474:	0e 57       	add	r7,	r14	;
    5476:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    547a:	05 64       	addc	r4,	r5	;
    547c:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    5480:	0a ee       	xor	r14,	r10	;
    5482:	06 e5       	xor	r5,	r6	;
    5484:	0c 4a       	mov	r10,	r12	;
    5486:	b0 12 da 91 	call	#-28198	;#0x91da
    548a:	05 4c       	mov	r12,	r5	;
    548c:	0c 46       	mov	r6,	r12	;
    548e:	b0 12 62 91 	call	#-28318	;#0x9162
    5492:	05 dc       	bis	r12,	r5	;
    5494:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    5498:	0c 46       	mov	r6,	r12	;
    549a:	b0 12 da 91 	call	#-28198	;#0x91da
    549e:	06 4c       	mov	r12,	r6	;
    54a0:	0c 4a       	mov	r10,	r12	;
    54a2:	b0 12 62 91 	call	#-28318	;#0x9162
    54a6:	06 dc       	bis	r12,	r6	;
    54a8:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    54ac:	1a 41 02 00 	mov	2(r1),	r10	;
    54b0:	0a 56       	add	r6,	r10	;
    54b2:	81 4a 02 00 	mov	r10,	2(r1)	;
    54b6:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    54ba:	0a 65       	addc	r5,	r10	;
    54bc:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    54c0:	17 e1 02 00 	xor	2(r1),	r7	;
    54c4:	04 ea       	xor	r10,	r4	;
    54c6:	0c 47       	mov	r7,	r12	;
    54c8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    54cc:	0a 4c       	mov	r12,	r10	;
    54ce:	0c 44       	mov	r4,	r12	;
    54d0:	b0 12 64 91 	call	#-28316	;#0x9164
    54d4:	0a dc       	bis	r12,	r10	;
    54d6:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    54da:	0c 44       	mov	r4,	r12	;
    54dc:	b0 12 d6 91 	call	#-28202	;#0x91d6
    54e0:	05 4c       	mov	r12,	r5	;
    54e2:	0c 47       	mov	r7,	r12	;
    54e4:	b0 12 64 91 	call	#-28316	;#0x9164
    54e8:	05 dc       	bis	r12,	r5	;
    54ea:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    54ee:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    54f2:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    54f6:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    54fa:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    54fe:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    5502:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    5506:	0a e5       	xor	r5,	r10	;
    5508:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    550c:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    5510:	1b 41 04 00 	mov	4(r1),	r11	;
    5514:	0b 5a       	add	r10,	r11	;
    5516:	81 4b 04 00 	mov	r11,	4(r1)	;
    551a:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    551e:	0c 66       	addc	r6,	r12	;
    5520:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    5524:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    5528:	0d eb       	xor	r11,	r13	;
    552a:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    552e:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    5532:	07 ec       	xor	r12,	r7	;
    5534:	04 4d       	mov	r13,	r4	;
    5536:	12 c3       	clrc			
    5538:	04 10       	rrc	r4		;
    553a:	12 c3       	clrc			
    553c:	04 10       	rrc	r4		;
    553e:	12 c3       	clrc			
    5540:	04 10       	rrc	r4		;
    5542:	12 c3       	clrc			
    5544:	04 10       	rrc	r4		;
    5546:	0c 47       	mov	r7,	r12	;
    5548:	b0 12 5a 91 	call	#-28326	;#0x915a
    554c:	04 dc       	bis	r12,	r4	;
    554e:	12 c3       	clrc			
    5550:	07 10       	rrc	r7		;
    5552:	12 c3       	clrc			
    5554:	07 10       	rrc	r7		;
    5556:	12 c3       	clrc			
    5558:	07 10       	rrc	r7		;
    555a:	12 c3       	clrc			
    555c:	07 10       	rrc	r7		;
    555e:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    5562:	b0 12 5a 91 	call	#-28326	;#0x915a
    5566:	07 dc       	bis	r12,	r7	;
    5568:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    556c:	0e 57       	add	r7,	r14	;
    556e:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    5572:	05 64       	addc	r4,	r5	;
    5574:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    5578:	0a ee       	xor	r14,	r10	;
    557a:	06 e5       	xor	r5,	r6	;
    557c:	0c 4a       	mov	r10,	r12	;
    557e:	b0 12 da 91 	call	#-28198	;#0x91da
    5582:	05 4c       	mov	r12,	r5	;
    5584:	0c 46       	mov	r6,	r12	;
    5586:	b0 12 62 91 	call	#-28318	;#0x9162
    558a:	05 dc       	bis	r12,	r5	;
    558c:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    5590:	0c 46       	mov	r6,	r12	;
    5592:	b0 12 da 91 	call	#-28198	;#0x91da
    5596:	05 4c       	mov	r12,	r5	;
    5598:	0c 4a       	mov	r10,	r12	;
    559a:	b0 12 62 91 	call	#-28318	;#0x9162
    559e:	05 dc       	bis	r12,	r5	;
    55a0:	1a 41 04 00 	mov	4(r1),	r10	;
    55a4:	0a 55       	add	r5,	r10	;
    55a6:	81 4a 04 00 	mov	r10,	4(r1)	;
    55aa:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    55ae:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    55b2:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    55b6:	17 e1 04 00 	xor	4(r1),	r7	;
    55ba:	04 ea       	xor	r10,	r4	;
    55bc:	0c 47       	mov	r7,	r12	;
    55be:	b0 12 d6 91 	call	#-28202	;#0x91d6
    55c2:	0a 4c       	mov	r12,	r10	;
    55c4:	0c 44       	mov	r4,	r12	;
    55c6:	b0 12 64 91 	call	#-28316	;#0x9164
    55ca:	0a dc       	bis	r12,	r10	;
    55cc:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    55d0:	0c 44       	mov	r4,	r12	;
    55d2:	b0 12 d6 91 	call	#-28202	;#0x91d6
    55d6:	0a 4c       	mov	r12,	r10	;
    55d8:	0c 47       	mov	r7,	r12	;
    55da:	b0 12 64 91 	call	#-28316	;#0x9164
    55de:	0a dc       	bis	r12,	r10	;
    55e0:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    55e4:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    55e8:	16 51 10 00 	add	16(r1),	r6	;0x00010
    55ec:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    55f0:	1a 61 3c 00 	addc	60(r1),	r10	;0x0003c
    55f4:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    55f8:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    55fc:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    5600:	05 e6       	xor	r6,	r5	;
    5602:	1b 41 02 00 	mov	2(r1),	r11	;
    5606:	0b 5a       	add	r10,	r11	;
    5608:	81 4b 02 00 	mov	r11,	2(r1)	;
    560c:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    5610:	0c 65       	addc	r5,	r12	;
    5612:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    5616:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    561a:	0d eb       	xor	r11,	r13	;
    561c:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    5620:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    5624:	07 ec       	xor	r12,	r7	;
    5626:	04 4d       	mov	r13,	r4	;
    5628:	12 c3       	clrc			
    562a:	04 10       	rrc	r4		;
    562c:	12 c3       	clrc			
    562e:	04 10       	rrc	r4		;
    5630:	12 c3       	clrc			
    5632:	04 10       	rrc	r4		;
    5634:	12 c3       	clrc			
    5636:	04 10       	rrc	r4		;
    5638:	0c 47       	mov	r7,	r12	;
    563a:	b0 12 5a 91 	call	#-28326	;#0x915a
    563e:	04 dc       	bis	r12,	r4	;
    5640:	12 c3       	clrc			
    5642:	07 10       	rrc	r7		;
    5644:	12 c3       	clrc			
    5646:	07 10       	rrc	r7		;
    5648:	12 c3       	clrc			
    564a:	07 10       	rrc	r7		;
    564c:	12 c3       	clrc			
    564e:	07 10       	rrc	r7		;
    5650:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    5654:	b0 12 5a 91 	call	#-28326	;#0x915a
    5658:	07 dc       	bis	r12,	r7	;
    565a:	06 57       	add	r7,	r6	;
    565c:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    5660:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    5664:	0e 64       	addc	r4,	r14	;
    5666:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    566a:	0a e6       	xor	r6,	r10	;
    566c:	06 4e       	mov	r14,	r6	;
    566e:	06 e5       	xor	r5,	r6	;
    5670:	0c 4a       	mov	r10,	r12	;
    5672:	b0 12 da 91 	call	#-28198	;#0x91da
    5676:	05 4c       	mov	r12,	r5	;
    5678:	0c 46       	mov	r6,	r12	;
    567a:	b0 12 62 91 	call	#-28318	;#0x9162
    567e:	05 dc       	bis	r12,	r5	;
    5680:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    5684:	0c 46       	mov	r6,	r12	;
    5686:	b0 12 da 91 	call	#-28198	;#0x91da
    568a:	06 4c       	mov	r12,	r6	;
    568c:	0c 4a       	mov	r10,	r12	;
    568e:	b0 12 62 91 	call	#-28318	;#0x9162
    5692:	06 dc       	bis	r12,	r6	;
    5694:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    5698:	1a 41 02 00 	mov	2(r1),	r10	;
    569c:	0a 56       	add	r6,	r10	;
    569e:	81 4a 02 00 	mov	r10,	2(r1)	;
    56a2:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    56a6:	0a 65       	addc	r5,	r10	;
    56a8:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    56ac:	17 e1 02 00 	xor	2(r1),	r7	;
    56b0:	04 ea       	xor	r10,	r4	;
    56b2:	0c 47       	mov	r7,	r12	;
    56b4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    56b8:	0a 4c       	mov	r12,	r10	;
    56ba:	0c 44       	mov	r4,	r12	;
    56bc:	b0 12 64 91 	call	#-28316	;#0x9164
    56c0:	0a dc       	bis	r12,	r10	;
    56c2:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    56c6:	0c 44       	mov	r4,	r12	;
    56c8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    56cc:	05 4c       	mov	r12,	r5	;
    56ce:	0c 47       	mov	r7,	r12	;
    56d0:	b0 12 64 91 	call	#-28316	;#0x9164
    56d4:	05 dc       	bis	r12,	r5	;
    56d6:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    56da:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    56de:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    56e2:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    56e6:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    56ea:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    56ee:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    56f2:	0a e5       	xor	r5,	r10	;
    56f4:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    56f8:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    56fc:	1b 41 04 00 	mov	4(r1),	r11	;
    5700:	0b 5a       	add	r10,	r11	;
    5702:	81 4b 04 00 	mov	r11,	4(r1)	;
    5706:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    570a:	0c 66       	addc	r6,	r12	;
    570c:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    5710:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    5714:	0d eb       	xor	r11,	r13	;
    5716:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    571a:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    571e:	07 ec       	xor	r12,	r7	;
    5720:	04 4d       	mov	r13,	r4	;
    5722:	12 c3       	clrc			
    5724:	04 10       	rrc	r4		;
    5726:	12 c3       	clrc			
    5728:	04 10       	rrc	r4		;
    572a:	12 c3       	clrc			
    572c:	04 10       	rrc	r4		;
    572e:	12 c3       	clrc			
    5730:	04 10       	rrc	r4		;
    5732:	0c 47       	mov	r7,	r12	;
    5734:	b0 12 5a 91 	call	#-28326	;#0x915a
    5738:	04 dc       	bis	r12,	r4	;
    573a:	12 c3       	clrc			
    573c:	07 10       	rrc	r7		;
    573e:	12 c3       	clrc			
    5740:	07 10       	rrc	r7		;
    5742:	12 c3       	clrc			
    5744:	07 10       	rrc	r7		;
    5746:	12 c3       	clrc			
    5748:	07 10       	rrc	r7		;
    574a:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    574e:	b0 12 5a 91 	call	#-28326	;#0x915a
    5752:	07 dc       	bis	r12,	r7	;
    5754:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    5758:	0e 57       	add	r7,	r14	;
    575a:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    575e:	05 64       	addc	r4,	r5	;
    5760:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    5764:	0a ee       	xor	r14,	r10	;
    5766:	06 e5       	xor	r5,	r6	;
    5768:	0c 4a       	mov	r10,	r12	;
    576a:	b0 12 da 91 	call	#-28198	;#0x91da
    576e:	05 4c       	mov	r12,	r5	;
    5770:	0c 46       	mov	r6,	r12	;
    5772:	b0 12 62 91 	call	#-28318	;#0x9162
    5776:	05 dc       	bis	r12,	r5	;
    5778:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    577c:	0c 46       	mov	r6,	r12	;
    577e:	b0 12 da 91 	call	#-28198	;#0x91da
    5782:	06 4c       	mov	r12,	r6	;
    5784:	0c 4a       	mov	r10,	r12	;
    5786:	b0 12 62 91 	call	#-28318	;#0x9162
    578a:	06 dc       	bis	r12,	r6	;
    578c:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    5790:	1a 41 04 00 	mov	4(r1),	r10	;
    5794:	0a 56       	add	r6,	r10	;
    5796:	81 4a 04 00 	mov	r10,	4(r1)	;
    579a:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    579e:	0a 65       	addc	r5,	r10	;
    57a0:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    57a4:	17 e1 04 00 	xor	4(r1),	r7	;
    57a8:	04 ea       	xor	r10,	r4	;
    57aa:	0c 47       	mov	r7,	r12	;
    57ac:	b0 12 d6 91 	call	#-28202	;#0x91d6
    57b0:	0a 4c       	mov	r12,	r10	;
    57b2:	0c 44       	mov	r4,	r12	;
    57b4:	b0 12 64 91 	call	#-28316	;#0x9164
    57b8:	0a dc       	bis	r12,	r10	;
    57ba:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    57be:	0c 44       	mov	r4,	r12	;
    57c0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    57c4:	05 4c       	mov	r12,	r5	;
    57c6:	0c 47       	mov	r7,	r12	;
    57c8:	b0 12 64 91 	call	#-28316	;#0x9164
    57cc:	05 dc       	bis	r12,	r5	;
    57ce:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    57d2:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    57d6:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    57da:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    57de:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    57e2:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    57e6:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    57ea:	0a e5       	xor	r5,	r10	;
    57ec:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    57f0:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    57f4:	1b 41 06 00 	mov	6(r1),	r11	;
    57f8:	0b 5a       	add	r10,	r11	;
    57fa:	81 4b 06 00 	mov	r11,	6(r1)	;
    57fe:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    5802:	0c 66       	addc	r6,	r12	;
    5804:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    5808:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    580c:	0d eb       	xor	r11,	r13	;
    580e:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    5812:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    5816:	07 ec       	xor	r12,	r7	;
    5818:	04 4d       	mov	r13,	r4	;
    581a:	12 c3       	clrc			
    581c:	04 10       	rrc	r4		;
    581e:	12 c3       	clrc			
    5820:	04 10       	rrc	r4		;
    5822:	12 c3       	clrc			
    5824:	04 10       	rrc	r4		;
    5826:	12 c3       	clrc			
    5828:	04 10       	rrc	r4		;
    582a:	0c 47       	mov	r7,	r12	;
    582c:	b0 12 5a 91 	call	#-28326	;#0x915a
    5830:	04 dc       	bis	r12,	r4	;
    5832:	12 c3       	clrc			
    5834:	07 10       	rrc	r7		;
    5836:	12 c3       	clrc			
    5838:	07 10       	rrc	r7		;
    583a:	12 c3       	clrc			
    583c:	07 10       	rrc	r7		;
    583e:	12 c3       	clrc			
    5840:	07 10       	rrc	r7		;
    5842:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    5846:	b0 12 5a 91 	call	#-28326	;#0x915a
    584a:	07 dc       	bis	r12,	r7	;
    584c:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    5850:	0e 57       	add	r7,	r14	;
    5852:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    5856:	05 64       	addc	r4,	r5	;
    5858:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    585c:	0a ee       	xor	r14,	r10	;
    585e:	06 e5       	xor	r5,	r6	;
    5860:	0c 4a       	mov	r10,	r12	;
    5862:	b0 12 da 91 	call	#-28198	;#0x91da
    5866:	05 4c       	mov	r12,	r5	;
    5868:	0c 46       	mov	r6,	r12	;
    586a:	b0 12 62 91 	call	#-28318	;#0x9162
    586e:	05 dc       	bis	r12,	r5	;
    5870:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    5874:	0c 46       	mov	r6,	r12	;
    5876:	b0 12 da 91 	call	#-28198	;#0x91da
    587a:	06 4c       	mov	r12,	r6	;
    587c:	0c 4a       	mov	r10,	r12	;
    587e:	b0 12 62 91 	call	#-28318	;#0x9162
    5882:	06 dc       	bis	r12,	r6	;
    5884:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    5888:	1a 41 06 00 	mov	6(r1),	r10	;
    588c:	0a 56       	add	r6,	r10	;
    588e:	81 4a 06 00 	mov	r10,	6(r1)	;
    5892:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    5896:	0a 65       	addc	r5,	r10	;
    5898:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    589c:	17 e1 06 00 	xor	6(r1),	r7	;
    58a0:	04 ea       	xor	r10,	r4	;
    58a2:	0c 47       	mov	r7,	r12	;
    58a4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    58a8:	0a 4c       	mov	r12,	r10	;
    58aa:	0c 44       	mov	r4,	r12	;
    58ac:	b0 12 64 91 	call	#-28316	;#0x9164
    58b0:	0a dc       	bis	r12,	r10	;
    58b2:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    58b6:	0c 44       	mov	r4,	r12	;
    58b8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    58bc:	05 4c       	mov	r12,	r5	;
    58be:	0c 47       	mov	r7,	r12	;
    58c0:	b0 12 64 91 	call	#-28316	;#0x9164
    58c4:	05 dc       	bis	r12,	r5	;
    58c6:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    58ca:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    58ce:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    58d2:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    58d6:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    58da:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    58de:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    58e2:	0a e5       	xor	r5,	r10	;
    58e4:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    58e8:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    58ec:	1b 41 08 00 	mov	8(r1),	r11	;
    58f0:	0b 5a       	add	r10,	r11	;
    58f2:	81 4b 08 00 	mov	r11,	8(r1)	;
    58f6:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    58fa:	0c 66       	addc	r6,	r12	;
    58fc:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    5900:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    5904:	0d eb       	xor	r11,	r13	;
    5906:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    590a:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    590e:	07 ec       	xor	r12,	r7	;
    5910:	04 4d       	mov	r13,	r4	;
    5912:	12 c3       	clrc			
    5914:	04 10       	rrc	r4		;
    5916:	12 c3       	clrc			
    5918:	04 10       	rrc	r4		;
    591a:	12 c3       	clrc			
    591c:	04 10       	rrc	r4		;
    591e:	12 c3       	clrc			
    5920:	04 10       	rrc	r4		;
    5922:	0c 47       	mov	r7,	r12	;
    5924:	b0 12 5a 91 	call	#-28326	;#0x915a
    5928:	04 dc       	bis	r12,	r4	;
    592a:	12 c3       	clrc			
    592c:	07 10       	rrc	r7		;
    592e:	12 c3       	clrc			
    5930:	07 10       	rrc	r7		;
    5932:	12 c3       	clrc			
    5934:	07 10       	rrc	r7		;
    5936:	12 c3       	clrc			
    5938:	07 10       	rrc	r7		;
    593a:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    593e:	b0 12 5a 91 	call	#-28326	;#0x915a
    5942:	07 dc       	bis	r12,	r7	;
    5944:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    5948:	0e 57       	add	r7,	r14	;
    594a:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    594e:	05 64       	addc	r4,	r5	;
    5950:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    5954:	0a ee       	xor	r14,	r10	;
    5956:	06 e5       	xor	r5,	r6	;
    5958:	0c 4a       	mov	r10,	r12	;
    595a:	b0 12 da 91 	call	#-28198	;#0x91da
    595e:	05 4c       	mov	r12,	r5	;
    5960:	0c 46       	mov	r6,	r12	;
    5962:	b0 12 62 91 	call	#-28318	;#0x9162
    5966:	05 dc       	bis	r12,	r5	;
    5968:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    596c:	0c 46       	mov	r6,	r12	;
    596e:	b0 12 da 91 	call	#-28198	;#0x91da
    5972:	06 4c       	mov	r12,	r6	;
    5974:	0c 4a       	mov	r10,	r12	;
    5976:	b0 12 62 91 	call	#-28318	;#0x9162
    597a:	06 dc       	bis	r12,	r6	;
    597c:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    5980:	1a 41 08 00 	mov	8(r1),	r10	;
    5984:	0a 56       	add	r6,	r10	;
    5986:	81 4a 08 00 	mov	r10,	8(r1)	;
    598a:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    598e:	0a 65       	addc	r5,	r10	;
    5990:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    5994:	17 e1 08 00 	xor	8(r1),	r7	;
    5998:	04 ea       	xor	r10,	r4	;
    599a:	0c 47       	mov	r7,	r12	;
    599c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    59a0:	0a 4c       	mov	r12,	r10	;
    59a2:	0c 44       	mov	r4,	r12	;
    59a4:	b0 12 64 91 	call	#-28316	;#0x9164
    59a8:	0a dc       	bis	r12,	r10	;
    59aa:	0c 44       	mov	r4,	r12	;
    59ac:	b0 12 d6 91 	call	#-28202	;#0x91d6
    59b0:	06 4c       	mov	r12,	r6	;
    59b2:	0c 47       	mov	r7,	r12	;
    59b4:	b0 12 64 91 	call	#-28316	;#0x9164
    59b8:	0c d6       	bis	r6,	r12	;
    59ba:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    59be:	06 5c       	add	r12,	r6	;
    59c0:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    59c4:	0b 6a       	addc	r10,	r11	;
    59c6:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    59ca:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    59ce:	05 eb       	xor	r11,	r5	;
    59d0:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    59d4:	07 e6       	xor	r6,	r7	;
    59d6:	1d 41 06 00 	mov	6(r1),	r13	;
    59da:	0d 55       	add	r5,	r13	;
    59dc:	81 4d 06 00 	mov	r13,	6(r1)	;
    59e0:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    59e4:	0e 67       	addc	r7,	r14	;
    59e6:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    59ea:	0c ed       	xor	r13,	r12	;
    59ec:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    59f0:	0a ee       	xor	r14,	r10	;
    59f2:	04 4c       	mov	r12,	r4	;
    59f4:	12 c3       	clrc			
    59f6:	04 10       	rrc	r4		;
    59f8:	12 c3       	clrc			
    59fa:	04 10       	rrc	r4		;
    59fc:	12 c3       	clrc			
    59fe:	04 10       	rrc	r4		;
    5a00:	12 c3       	clrc			
    5a02:	04 10       	rrc	r4		;
    5a04:	0c 4a       	mov	r10,	r12	;
    5a06:	b0 12 5a 91 	call	#-28326	;#0x915a
    5a0a:	04 dc       	bis	r12,	r4	;
    5a0c:	12 c3       	clrc			
    5a0e:	0a 10       	rrc	r10		;
    5a10:	12 c3       	clrc			
    5a12:	0a 10       	rrc	r10		;
    5a14:	12 c3       	clrc			
    5a16:	0a 10       	rrc	r10		;
    5a18:	12 c3       	clrc			
    5a1a:	0a 10       	rrc	r10		;
    5a1c:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    5a20:	b0 12 5a 91 	call	#-28326	;#0x915a
    5a24:	0a dc       	bis	r12,	r10	;
    5a26:	06 5a       	add	r10,	r6	;
    5a28:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    5a2c:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    5a30:	0f 64       	addc	r4,	r15	;
    5a32:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    5a36:	05 e6       	xor	r6,	r5	;
    5a38:	07 ef       	xor	r15,	r7	;
    5a3a:	0c 45       	mov	r5,	r12	;
    5a3c:	b0 12 da 91 	call	#-28198	;#0x91da
    5a40:	06 4c       	mov	r12,	r6	;
    5a42:	0c 47       	mov	r7,	r12	;
    5a44:	b0 12 62 91 	call	#-28318	;#0x9162
    5a48:	06 dc       	bis	r12,	r6	;
    5a4a:	81 46 30 00 	mov	r6,	48(r1)	; 0x0030
    5a4e:	0c 47       	mov	r7,	r12	;
    5a50:	b0 12 da 91 	call	#-28198	;#0x91da
    5a54:	07 4c       	mov	r12,	r7	;
    5a56:	0c 45       	mov	r5,	r12	;
    5a58:	b0 12 62 91 	call	#-28318	;#0x9162
    5a5c:	07 dc       	bis	r12,	r7	;
    5a5e:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    5a62:	1b 41 06 00 	mov	6(r1),	r11	;
    5a66:	0b 57       	add	r7,	r11	;
    5a68:	81 4b 06 00 	mov	r11,	6(r1)	;
    5a6c:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    5a70:	0c 66       	addc	r6,	r12	;
    5a72:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    5a76:	0a eb       	xor	r11,	r10	;
    5a78:	04 ec       	xor	r12,	r4	;
    5a7a:	0c 4a       	mov	r10,	r12	;
    5a7c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5a80:	07 4c       	mov	r12,	r7	;
    5a82:	0c 44       	mov	r4,	r12	;
    5a84:	b0 12 64 91 	call	#-28316	;#0x9164
    5a88:	07 dc       	bis	r12,	r7	;
    5a8a:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    5a8e:	0c 44       	mov	r4,	r12	;
    5a90:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5a94:	05 4c       	mov	r12,	r5	;
    5a96:	0c 4a       	mov	r10,	r12	;
    5a98:	b0 12 64 91 	call	#-28316	;#0x9164
    5a9c:	05 dc       	bis	r12,	r5	;
    5a9e:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    5aa2:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    5aa6:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    5aaa:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    5aae:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    5ab2:	15 61 2e 00 	addc	46(r1),	r5	;0x0002e
    5ab6:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    5aba:	0a e5       	xor	r5,	r10	;
    5abc:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    5ac0:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    5ac4:	1b 41 08 00 	mov	8(r1),	r11	;
    5ac8:	0b 5a       	add	r10,	r11	;
    5aca:	81 4b 08 00 	mov	r11,	8(r1)	;
    5ace:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    5ad2:	0c 66       	addc	r6,	r12	;
    5ad4:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    5ad8:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    5adc:	0d eb       	xor	r11,	r13	;
    5ade:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    5ae2:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    5ae6:	07 ec       	xor	r12,	r7	;
    5ae8:	04 4d       	mov	r13,	r4	;
    5aea:	12 c3       	clrc			
    5aec:	04 10       	rrc	r4		;
    5aee:	12 c3       	clrc			
    5af0:	04 10       	rrc	r4		;
    5af2:	12 c3       	clrc			
    5af4:	04 10       	rrc	r4		;
    5af6:	12 c3       	clrc			
    5af8:	04 10       	rrc	r4		;
    5afa:	0c 47       	mov	r7,	r12	;
    5afc:	b0 12 5a 91 	call	#-28326	;#0x915a
    5b00:	04 dc       	bis	r12,	r4	;
    5b02:	12 c3       	clrc			
    5b04:	07 10       	rrc	r7		;
    5b06:	12 c3       	clrc			
    5b08:	07 10       	rrc	r7		;
    5b0a:	12 c3       	clrc			
    5b0c:	07 10       	rrc	r7		;
    5b0e:	12 c3       	clrc			
    5b10:	07 10       	rrc	r7		;
    5b12:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    5b16:	b0 12 5a 91 	call	#-28326	;#0x915a
    5b1a:	07 dc       	bis	r12,	r7	;
    5b1c:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    5b20:	0e 57       	add	r7,	r14	;
    5b22:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    5b26:	05 64       	addc	r4,	r5	;
    5b28:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    5b2c:	0a ee       	xor	r14,	r10	;
    5b2e:	06 e5       	xor	r5,	r6	;
    5b30:	0c 4a       	mov	r10,	r12	;
    5b32:	b0 12 da 91 	call	#-28198	;#0x91da
    5b36:	05 4c       	mov	r12,	r5	;
    5b38:	0c 46       	mov	r6,	r12	;
    5b3a:	b0 12 62 91 	call	#-28318	;#0x9162
    5b3e:	05 dc       	bis	r12,	r5	;
    5b40:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    5b44:	0c 46       	mov	r6,	r12	;
    5b46:	b0 12 da 91 	call	#-28198	;#0x91da
    5b4a:	06 4c       	mov	r12,	r6	;
    5b4c:	0c 4a       	mov	r10,	r12	;
    5b4e:	b0 12 62 91 	call	#-28318	;#0x9162
    5b52:	06 dc       	bis	r12,	r6	;
    5b54:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    5b58:	1a 41 08 00 	mov	8(r1),	r10	;
    5b5c:	0a 56       	add	r6,	r10	;
    5b5e:	81 4a 08 00 	mov	r10,	8(r1)	;
    5b62:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    5b66:	0a 65       	addc	r5,	r10	;
    5b68:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    5b6c:	17 e1 08 00 	xor	8(r1),	r7	;
    5b70:	04 ea       	xor	r10,	r4	;
    5b72:	0c 47       	mov	r7,	r12	;
    5b74:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5b78:	0a 4c       	mov	r12,	r10	;
    5b7a:	0c 44       	mov	r4,	r12	;
    5b7c:	b0 12 64 91 	call	#-28316	;#0x9164
    5b80:	0a dc       	bis	r12,	r10	;
    5b82:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    5b86:	0c 44       	mov	r4,	r12	;
    5b88:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5b8c:	05 4c       	mov	r12,	r5	;
    5b8e:	0c 47       	mov	r7,	r12	;
    5b90:	b0 12 64 91 	call	#-28316	;#0x9164
    5b94:	05 dc       	bis	r12,	r5	;
    5b96:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    5b9a:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    5b9e:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    5ba2:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    5ba6:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    5baa:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    5bae:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    5bb2:	0a e5       	xor	r5,	r10	;
    5bb4:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    5bb8:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    5bbc:	1b 41 02 00 	mov	2(r1),	r11	;
    5bc0:	0b 5a       	add	r10,	r11	;
    5bc2:	81 4b 02 00 	mov	r11,	2(r1)	;
    5bc6:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    5bca:	0c 66       	addc	r6,	r12	;
    5bcc:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    5bd0:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    5bd4:	0d eb       	xor	r11,	r13	;
    5bd6:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    5bda:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    5bde:	07 ec       	xor	r12,	r7	;
    5be0:	04 4d       	mov	r13,	r4	;
    5be2:	12 c3       	clrc			
    5be4:	04 10       	rrc	r4		;
    5be6:	12 c3       	clrc			
    5be8:	04 10       	rrc	r4		;
    5bea:	12 c3       	clrc			
    5bec:	04 10       	rrc	r4		;
    5bee:	12 c3       	clrc			
    5bf0:	04 10       	rrc	r4		;
    5bf2:	0c 47       	mov	r7,	r12	;
    5bf4:	b0 12 5a 91 	call	#-28326	;#0x915a
    5bf8:	04 dc       	bis	r12,	r4	;
    5bfa:	12 c3       	clrc			
    5bfc:	07 10       	rrc	r7		;
    5bfe:	12 c3       	clrc			
    5c00:	07 10       	rrc	r7		;
    5c02:	12 c3       	clrc			
    5c04:	07 10       	rrc	r7		;
    5c06:	12 c3       	clrc			
    5c08:	07 10       	rrc	r7		;
    5c0a:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    5c0e:	b0 12 5a 91 	call	#-28326	;#0x915a
    5c12:	07 dc       	bis	r12,	r7	;
    5c14:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    5c18:	0e 57       	add	r7,	r14	;
    5c1a:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    5c1e:	05 64       	addc	r4,	r5	;
    5c20:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    5c24:	0a ee       	xor	r14,	r10	;
    5c26:	06 e5       	xor	r5,	r6	;
    5c28:	0c 4a       	mov	r10,	r12	;
    5c2a:	b0 12 da 91 	call	#-28198	;#0x91da
    5c2e:	05 4c       	mov	r12,	r5	;
    5c30:	0c 46       	mov	r6,	r12	;
    5c32:	b0 12 62 91 	call	#-28318	;#0x9162
    5c36:	05 dc       	bis	r12,	r5	;
    5c38:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    5c3c:	0c 46       	mov	r6,	r12	;
    5c3e:	b0 12 da 91 	call	#-28198	;#0x91da
    5c42:	06 4c       	mov	r12,	r6	;
    5c44:	0c 4a       	mov	r10,	r12	;
    5c46:	b0 12 62 91 	call	#-28318	;#0x9162
    5c4a:	06 dc       	bis	r12,	r6	;
    5c4c:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    5c50:	1a 41 02 00 	mov	2(r1),	r10	;
    5c54:	0a 56       	add	r6,	r10	;
    5c56:	81 4a 02 00 	mov	r10,	2(r1)	;
    5c5a:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    5c5e:	0a 65       	addc	r5,	r10	;
    5c60:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    5c64:	17 e1 02 00 	xor	2(r1),	r7	;
    5c68:	04 ea       	xor	r10,	r4	;
    5c6a:	0c 47       	mov	r7,	r12	;
    5c6c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5c70:	0a 4c       	mov	r12,	r10	;
    5c72:	0c 44       	mov	r4,	r12	;
    5c74:	b0 12 64 91 	call	#-28316	;#0x9164
    5c78:	0a dc       	bis	r12,	r10	;
    5c7a:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    5c7e:	0c 44       	mov	r4,	r12	;
    5c80:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5c84:	05 4c       	mov	r12,	r5	;
    5c86:	0c 47       	mov	r7,	r12	;
    5c88:	b0 12 64 91 	call	#-28316	;#0x9164
    5c8c:	05 dc       	bis	r12,	r5	;
    5c8e:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    5c92:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    5c96:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    5c9a:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    5c9e:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    5ca2:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    5ca6:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    5caa:	0a e5       	xor	r5,	r10	;
    5cac:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    5cb0:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    5cb4:	1b 41 04 00 	mov	4(r1),	r11	;
    5cb8:	0b 5a       	add	r10,	r11	;
    5cba:	81 4b 04 00 	mov	r11,	4(r1)	;
    5cbe:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    5cc2:	0c 66       	addc	r6,	r12	;
    5cc4:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    5cc8:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    5ccc:	0d eb       	xor	r11,	r13	;
    5cce:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    5cd2:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    5cd6:	07 ec       	xor	r12,	r7	;
    5cd8:	04 4d       	mov	r13,	r4	;
    5cda:	12 c3       	clrc			
    5cdc:	04 10       	rrc	r4		;
    5cde:	12 c3       	clrc			
    5ce0:	04 10       	rrc	r4		;
    5ce2:	12 c3       	clrc			
    5ce4:	04 10       	rrc	r4		;
    5ce6:	12 c3       	clrc			
    5ce8:	04 10       	rrc	r4		;
    5cea:	0c 47       	mov	r7,	r12	;
    5cec:	b0 12 5a 91 	call	#-28326	;#0x915a
    5cf0:	04 dc       	bis	r12,	r4	;
    5cf2:	12 c3       	clrc			
    5cf4:	07 10       	rrc	r7		;
    5cf6:	12 c3       	clrc			
    5cf8:	07 10       	rrc	r7		;
    5cfa:	12 c3       	clrc			
    5cfc:	07 10       	rrc	r7		;
    5cfe:	12 c3       	clrc			
    5d00:	07 10       	rrc	r7		;
    5d02:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    5d06:	b0 12 5a 91 	call	#-28326	;#0x915a
    5d0a:	07 dc       	bis	r12,	r7	;
    5d0c:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    5d10:	0e 57       	add	r7,	r14	;
    5d12:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    5d16:	05 64       	addc	r4,	r5	;
    5d18:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    5d1c:	0a ee       	xor	r14,	r10	;
    5d1e:	06 e5       	xor	r5,	r6	;
    5d20:	0c 4a       	mov	r10,	r12	;
    5d22:	b0 12 da 91 	call	#-28198	;#0x91da
    5d26:	05 4c       	mov	r12,	r5	;
    5d28:	0c 46       	mov	r6,	r12	;
    5d2a:	b0 12 62 91 	call	#-28318	;#0x9162
    5d2e:	05 dc       	bis	r12,	r5	;
    5d30:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    5d34:	0c 46       	mov	r6,	r12	;
    5d36:	b0 12 da 91 	call	#-28198	;#0x91da
    5d3a:	05 4c       	mov	r12,	r5	;
    5d3c:	0c 4a       	mov	r10,	r12	;
    5d3e:	b0 12 62 91 	call	#-28318	;#0x9162
    5d42:	05 dc       	bis	r12,	r5	;
    5d44:	1a 41 04 00 	mov	4(r1),	r10	;
    5d48:	0a 55       	add	r5,	r10	;
    5d4a:	81 4a 04 00 	mov	r10,	4(r1)	;
    5d4e:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    5d52:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    5d56:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    5d5a:	17 e1 04 00 	xor	4(r1),	r7	;
    5d5e:	04 ea       	xor	r10,	r4	;
    5d60:	0c 47       	mov	r7,	r12	;
    5d62:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5d66:	0a 4c       	mov	r12,	r10	;
    5d68:	0c 44       	mov	r4,	r12	;
    5d6a:	b0 12 64 91 	call	#-28316	;#0x9164
    5d6e:	0a dc       	bis	r12,	r10	;
    5d70:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    5d74:	0c 44       	mov	r4,	r12	;
    5d76:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5d7a:	0a 4c       	mov	r12,	r10	;
    5d7c:	0c 47       	mov	r7,	r12	;
    5d7e:	b0 12 64 91 	call	#-28316	;#0x9164
    5d82:	0a dc       	bis	r12,	r10	;
    5d84:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    5d88:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    5d8c:	16 51 10 00 	add	16(r1),	r6	;0x00010
    5d90:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    5d94:	1a 61 3c 00 	addc	60(r1),	r10	;0x0003c
    5d98:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    5d9c:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    5da0:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    5da4:	05 e6       	xor	r6,	r5	;
    5da6:	1b 41 02 00 	mov	2(r1),	r11	;
    5daa:	0b 5a       	add	r10,	r11	;
    5dac:	81 4b 02 00 	mov	r11,	2(r1)	;
    5db0:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    5db4:	0c 65       	addc	r5,	r12	;
    5db6:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    5dba:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    5dbe:	0d eb       	xor	r11,	r13	;
    5dc0:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    5dc4:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    5dc8:	07 ec       	xor	r12,	r7	;
    5dca:	04 4d       	mov	r13,	r4	;
    5dcc:	12 c3       	clrc			
    5dce:	04 10       	rrc	r4		;
    5dd0:	12 c3       	clrc			
    5dd2:	04 10       	rrc	r4		;
    5dd4:	12 c3       	clrc			
    5dd6:	04 10       	rrc	r4		;
    5dd8:	12 c3       	clrc			
    5dda:	04 10       	rrc	r4		;
    5ddc:	0c 47       	mov	r7,	r12	;
    5dde:	b0 12 5a 91 	call	#-28326	;#0x915a
    5de2:	04 dc       	bis	r12,	r4	;
    5de4:	12 c3       	clrc			
    5de6:	07 10       	rrc	r7		;
    5de8:	12 c3       	clrc			
    5dea:	07 10       	rrc	r7		;
    5dec:	12 c3       	clrc			
    5dee:	07 10       	rrc	r7		;
    5df0:	12 c3       	clrc			
    5df2:	07 10       	rrc	r7		;
    5df4:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    5df8:	b0 12 5a 91 	call	#-28326	;#0x915a
    5dfc:	07 dc       	bis	r12,	r7	;
    5dfe:	06 57       	add	r7,	r6	;
    5e00:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    5e04:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    5e08:	0e 64       	addc	r4,	r14	;
    5e0a:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    5e0e:	0a e6       	xor	r6,	r10	;
    5e10:	06 4e       	mov	r14,	r6	;
    5e12:	06 e5       	xor	r5,	r6	;
    5e14:	0c 4a       	mov	r10,	r12	;
    5e16:	b0 12 da 91 	call	#-28198	;#0x91da
    5e1a:	05 4c       	mov	r12,	r5	;
    5e1c:	0c 46       	mov	r6,	r12	;
    5e1e:	b0 12 62 91 	call	#-28318	;#0x9162
    5e22:	05 dc       	bis	r12,	r5	;
    5e24:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    5e28:	0c 46       	mov	r6,	r12	;
    5e2a:	b0 12 da 91 	call	#-28198	;#0x91da
    5e2e:	06 4c       	mov	r12,	r6	;
    5e30:	0c 4a       	mov	r10,	r12	;
    5e32:	b0 12 62 91 	call	#-28318	;#0x9162
    5e36:	06 dc       	bis	r12,	r6	;
    5e38:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    5e3c:	1a 41 02 00 	mov	2(r1),	r10	;
    5e40:	0a 56       	add	r6,	r10	;
    5e42:	81 4a 02 00 	mov	r10,	2(r1)	;
    5e46:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    5e4a:	0a 65       	addc	r5,	r10	;
    5e4c:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    5e50:	17 e1 02 00 	xor	2(r1),	r7	;
    5e54:	04 ea       	xor	r10,	r4	;
    5e56:	0c 47       	mov	r7,	r12	;
    5e58:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5e5c:	0a 4c       	mov	r12,	r10	;
    5e5e:	0c 44       	mov	r4,	r12	;
    5e60:	b0 12 64 91 	call	#-28316	;#0x9164
    5e64:	0a dc       	bis	r12,	r10	;
    5e66:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    5e6a:	0c 44       	mov	r4,	r12	;
    5e6c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5e70:	05 4c       	mov	r12,	r5	;
    5e72:	0c 47       	mov	r7,	r12	;
    5e74:	b0 12 64 91 	call	#-28316	;#0x9164
    5e78:	05 dc       	bis	r12,	r5	;
    5e7a:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    5e7e:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    5e82:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    5e86:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    5e8a:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    5e8e:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    5e92:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    5e96:	0a e5       	xor	r5,	r10	;
    5e98:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    5e9c:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    5ea0:	1b 41 04 00 	mov	4(r1),	r11	;
    5ea4:	0b 5a       	add	r10,	r11	;
    5ea6:	81 4b 04 00 	mov	r11,	4(r1)	;
    5eaa:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    5eae:	0c 66       	addc	r6,	r12	;
    5eb0:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    5eb4:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    5eb8:	0d eb       	xor	r11,	r13	;
    5eba:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    5ebe:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    5ec2:	07 ec       	xor	r12,	r7	;
    5ec4:	04 4d       	mov	r13,	r4	;
    5ec6:	12 c3       	clrc			
    5ec8:	04 10       	rrc	r4		;
    5eca:	12 c3       	clrc			
    5ecc:	04 10       	rrc	r4		;
    5ece:	12 c3       	clrc			
    5ed0:	04 10       	rrc	r4		;
    5ed2:	12 c3       	clrc			
    5ed4:	04 10       	rrc	r4		;
    5ed6:	0c 47       	mov	r7,	r12	;
    5ed8:	b0 12 5a 91 	call	#-28326	;#0x915a
    5edc:	04 dc       	bis	r12,	r4	;
    5ede:	12 c3       	clrc			
    5ee0:	07 10       	rrc	r7		;
    5ee2:	12 c3       	clrc			
    5ee4:	07 10       	rrc	r7		;
    5ee6:	12 c3       	clrc			
    5ee8:	07 10       	rrc	r7		;
    5eea:	12 c3       	clrc			
    5eec:	07 10       	rrc	r7		;
    5eee:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    5ef2:	b0 12 5a 91 	call	#-28326	;#0x915a
    5ef6:	07 dc       	bis	r12,	r7	;
    5ef8:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    5efc:	0e 57       	add	r7,	r14	;
    5efe:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    5f02:	05 64       	addc	r4,	r5	;
    5f04:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    5f08:	0a ee       	xor	r14,	r10	;
    5f0a:	06 e5       	xor	r5,	r6	;
    5f0c:	0c 4a       	mov	r10,	r12	;
    5f0e:	b0 12 da 91 	call	#-28198	;#0x91da
    5f12:	05 4c       	mov	r12,	r5	;
    5f14:	0c 46       	mov	r6,	r12	;
    5f16:	b0 12 62 91 	call	#-28318	;#0x9162
    5f1a:	05 dc       	bis	r12,	r5	;
    5f1c:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    5f20:	0c 46       	mov	r6,	r12	;
    5f22:	b0 12 da 91 	call	#-28198	;#0x91da
    5f26:	06 4c       	mov	r12,	r6	;
    5f28:	0c 4a       	mov	r10,	r12	;
    5f2a:	b0 12 62 91 	call	#-28318	;#0x9162
    5f2e:	06 dc       	bis	r12,	r6	;
    5f30:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    5f34:	1a 41 04 00 	mov	4(r1),	r10	;
    5f38:	0a 56       	add	r6,	r10	;
    5f3a:	81 4a 04 00 	mov	r10,	4(r1)	;
    5f3e:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    5f42:	0a 65       	addc	r5,	r10	;
    5f44:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    5f48:	17 e1 04 00 	xor	4(r1),	r7	;
    5f4c:	04 ea       	xor	r10,	r4	;
    5f4e:	0c 47       	mov	r7,	r12	;
    5f50:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5f54:	0a 4c       	mov	r12,	r10	;
    5f56:	0c 44       	mov	r4,	r12	;
    5f58:	b0 12 64 91 	call	#-28316	;#0x9164
    5f5c:	0a dc       	bis	r12,	r10	;
    5f5e:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    5f62:	0c 44       	mov	r4,	r12	;
    5f64:	b0 12 d6 91 	call	#-28202	;#0x91d6
    5f68:	05 4c       	mov	r12,	r5	;
    5f6a:	0c 47       	mov	r7,	r12	;
    5f6c:	b0 12 64 91 	call	#-28316	;#0x9164
    5f70:	05 dc       	bis	r12,	r5	;
    5f72:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    5f76:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    5f7a:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    5f7e:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    5f82:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    5f86:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    5f8a:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    5f8e:	0a e5       	xor	r5,	r10	;
    5f90:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    5f94:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    5f98:	1b 41 06 00 	mov	6(r1),	r11	;
    5f9c:	0b 5a       	add	r10,	r11	;
    5f9e:	81 4b 06 00 	mov	r11,	6(r1)	;
    5fa2:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    5fa6:	0c 66       	addc	r6,	r12	;
    5fa8:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    5fac:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    5fb0:	0d eb       	xor	r11,	r13	;
    5fb2:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    5fb6:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    5fba:	07 ec       	xor	r12,	r7	;
    5fbc:	04 4d       	mov	r13,	r4	;
    5fbe:	12 c3       	clrc			
    5fc0:	04 10       	rrc	r4		;
    5fc2:	12 c3       	clrc			
    5fc4:	04 10       	rrc	r4		;
    5fc6:	12 c3       	clrc			
    5fc8:	04 10       	rrc	r4		;
    5fca:	12 c3       	clrc			
    5fcc:	04 10       	rrc	r4		;
    5fce:	0c 47       	mov	r7,	r12	;
    5fd0:	b0 12 5a 91 	call	#-28326	;#0x915a
    5fd4:	04 dc       	bis	r12,	r4	;
    5fd6:	12 c3       	clrc			
    5fd8:	07 10       	rrc	r7		;
    5fda:	12 c3       	clrc			
    5fdc:	07 10       	rrc	r7		;
    5fde:	12 c3       	clrc			
    5fe0:	07 10       	rrc	r7		;
    5fe2:	12 c3       	clrc			
    5fe4:	07 10       	rrc	r7		;
    5fe6:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    5fea:	b0 12 5a 91 	call	#-28326	;#0x915a
    5fee:	07 dc       	bis	r12,	r7	;
    5ff0:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    5ff4:	0e 57       	add	r7,	r14	;
    5ff6:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    5ffa:	05 64       	addc	r4,	r5	;
    5ffc:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    6000:	0a ee       	xor	r14,	r10	;
    6002:	06 e5       	xor	r5,	r6	;
    6004:	0c 4a       	mov	r10,	r12	;
    6006:	b0 12 da 91 	call	#-28198	;#0x91da
    600a:	05 4c       	mov	r12,	r5	;
    600c:	0c 46       	mov	r6,	r12	;
    600e:	b0 12 62 91 	call	#-28318	;#0x9162
    6012:	05 dc       	bis	r12,	r5	;
    6014:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    6018:	0c 46       	mov	r6,	r12	;
    601a:	b0 12 da 91 	call	#-28198	;#0x91da
    601e:	06 4c       	mov	r12,	r6	;
    6020:	0c 4a       	mov	r10,	r12	;
    6022:	b0 12 62 91 	call	#-28318	;#0x9162
    6026:	06 dc       	bis	r12,	r6	;
    6028:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    602c:	1a 41 06 00 	mov	6(r1),	r10	;
    6030:	0a 56       	add	r6,	r10	;
    6032:	81 4a 06 00 	mov	r10,	6(r1)	;
    6036:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    603a:	0a 65       	addc	r5,	r10	;
    603c:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    6040:	17 e1 06 00 	xor	6(r1),	r7	;
    6044:	04 ea       	xor	r10,	r4	;
    6046:	0c 47       	mov	r7,	r12	;
    6048:	b0 12 d6 91 	call	#-28202	;#0x91d6
    604c:	0a 4c       	mov	r12,	r10	;
    604e:	0c 44       	mov	r4,	r12	;
    6050:	b0 12 64 91 	call	#-28316	;#0x9164
    6054:	0a dc       	bis	r12,	r10	;
    6056:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    605a:	0c 44       	mov	r4,	r12	;
    605c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6060:	05 4c       	mov	r12,	r5	;
    6062:	0c 47       	mov	r7,	r12	;
    6064:	b0 12 64 91 	call	#-28316	;#0x9164
    6068:	05 dc       	bis	r12,	r5	;
    606a:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    606e:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    6072:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    6076:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    607a:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    607e:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    6082:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    6086:	0a e5       	xor	r5,	r10	;
    6088:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    608c:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    6090:	1b 41 08 00 	mov	8(r1),	r11	;
    6094:	0b 5a       	add	r10,	r11	;
    6096:	81 4b 08 00 	mov	r11,	8(r1)	;
    609a:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    609e:	0c 66       	addc	r6,	r12	;
    60a0:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    60a4:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    60a8:	0d eb       	xor	r11,	r13	;
    60aa:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    60ae:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    60b2:	07 ec       	xor	r12,	r7	;
    60b4:	04 4d       	mov	r13,	r4	;
    60b6:	12 c3       	clrc			
    60b8:	04 10       	rrc	r4		;
    60ba:	12 c3       	clrc			
    60bc:	04 10       	rrc	r4		;
    60be:	12 c3       	clrc			
    60c0:	04 10       	rrc	r4		;
    60c2:	12 c3       	clrc			
    60c4:	04 10       	rrc	r4		;
    60c6:	0c 47       	mov	r7,	r12	;
    60c8:	b0 12 5a 91 	call	#-28326	;#0x915a
    60cc:	04 dc       	bis	r12,	r4	;
    60ce:	12 c3       	clrc			
    60d0:	07 10       	rrc	r7		;
    60d2:	12 c3       	clrc			
    60d4:	07 10       	rrc	r7		;
    60d6:	12 c3       	clrc			
    60d8:	07 10       	rrc	r7		;
    60da:	12 c3       	clrc			
    60dc:	07 10       	rrc	r7		;
    60de:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    60e2:	b0 12 5a 91 	call	#-28326	;#0x915a
    60e6:	07 dc       	bis	r12,	r7	;
    60e8:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    60ec:	0e 57       	add	r7,	r14	;
    60ee:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    60f2:	05 64       	addc	r4,	r5	;
    60f4:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    60f8:	0a ee       	xor	r14,	r10	;
    60fa:	06 e5       	xor	r5,	r6	;
    60fc:	0c 4a       	mov	r10,	r12	;
    60fe:	b0 12 da 91 	call	#-28198	;#0x91da
    6102:	05 4c       	mov	r12,	r5	;
    6104:	0c 46       	mov	r6,	r12	;
    6106:	b0 12 62 91 	call	#-28318	;#0x9162
    610a:	05 dc       	bis	r12,	r5	;
    610c:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    6110:	0c 46       	mov	r6,	r12	;
    6112:	b0 12 da 91 	call	#-28198	;#0x91da
    6116:	06 4c       	mov	r12,	r6	;
    6118:	0c 4a       	mov	r10,	r12	;
    611a:	b0 12 62 91 	call	#-28318	;#0x9162
    611e:	06 dc       	bis	r12,	r6	;
    6120:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    6124:	1a 41 08 00 	mov	8(r1),	r10	;
    6128:	0a 56       	add	r6,	r10	;
    612a:	81 4a 08 00 	mov	r10,	8(r1)	;
    612e:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    6132:	0a 65       	addc	r5,	r10	;
    6134:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    6138:	17 e1 08 00 	xor	8(r1),	r7	;
    613c:	04 ea       	xor	r10,	r4	;
    613e:	0c 47       	mov	r7,	r12	;
    6140:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6144:	0a 4c       	mov	r12,	r10	;
    6146:	0c 44       	mov	r4,	r12	;
    6148:	b0 12 64 91 	call	#-28316	;#0x9164
    614c:	0a dc       	bis	r12,	r10	;
    614e:	0c 44       	mov	r4,	r12	;
    6150:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6154:	06 4c       	mov	r12,	r6	;
    6156:	0c 47       	mov	r7,	r12	;
    6158:	b0 12 64 91 	call	#-28316	;#0x9164
    615c:	0c d6       	bis	r6,	r12	;
    615e:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    6162:	06 5c       	add	r12,	r6	;
    6164:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    6168:	0b 6a       	addc	r10,	r11	;
    616a:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    616e:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    6172:	05 eb       	xor	r11,	r5	;
    6174:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    6178:	07 e6       	xor	r6,	r7	;
    617a:	1d 41 06 00 	mov	6(r1),	r13	;
    617e:	0d 55       	add	r5,	r13	;
    6180:	81 4d 06 00 	mov	r13,	6(r1)	;
    6184:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    6188:	0e 67       	addc	r7,	r14	;
    618a:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    618e:	0c ed       	xor	r13,	r12	;
    6190:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    6194:	0a ee       	xor	r14,	r10	;
    6196:	04 4c       	mov	r12,	r4	;
    6198:	12 c3       	clrc			
    619a:	04 10       	rrc	r4		;
    619c:	12 c3       	clrc			
    619e:	04 10       	rrc	r4		;
    61a0:	12 c3       	clrc			
    61a2:	04 10       	rrc	r4		;
    61a4:	12 c3       	clrc			
    61a6:	04 10       	rrc	r4		;
    61a8:	0c 4a       	mov	r10,	r12	;
    61aa:	b0 12 5a 91 	call	#-28326	;#0x915a
    61ae:	04 dc       	bis	r12,	r4	;
    61b0:	12 c3       	clrc			
    61b2:	0a 10       	rrc	r10		;
    61b4:	12 c3       	clrc			
    61b6:	0a 10       	rrc	r10		;
    61b8:	12 c3       	clrc			
    61ba:	0a 10       	rrc	r10		;
    61bc:	12 c3       	clrc			
    61be:	0a 10       	rrc	r10		;
    61c0:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    61c4:	b0 12 5a 91 	call	#-28326	;#0x915a
    61c8:	0a dc       	bis	r12,	r10	;
    61ca:	06 5a       	add	r10,	r6	;
    61cc:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    61d0:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    61d4:	0f 64       	addc	r4,	r15	;
    61d6:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    61da:	05 e6       	xor	r6,	r5	;
    61dc:	07 ef       	xor	r15,	r7	;
    61de:	0c 45       	mov	r5,	r12	;
    61e0:	b0 12 da 91 	call	#-28198	;#0x91da
    61e4:	06 4c       	mov	r12,	r6	;
    61e6:	0c 47       	mov	r7,	r12	;
    61e8:	b0 12 62 91 	call	#-28318	;#0x9162
    61ec:	06 dc       	bis	r12,	r6	;
    61ee:	81 46 30 00 	mov	r6,	48(r1)	; 0x0030
    61f2:	0c 47       	mov	r7,	r12	;
    61f4:	b0 12 da 91 	call	#-28198	;#0x91da
    61f8:	07 4c       	mov	r12,	r7	;
    61fa:	0c 45       	mov	r5,	r12	;
    61fc:	b0 12 62 91 	call	#-28318	;#0x9162
    6200:	07 dc       	bis	r12,	r7	;
    6202:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    6206:	1b 41 06 00 	mov	6(r1),	r11	;
    620a:	0b 57       	add	r7,	r11	;
    620c:	81 4b 06 00 	mov	r11,	6(r1)	;
    6210:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    6214:	0c 66       	addc	r6,	r12	;
    6216:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    621a:	0a eb       	xor	r11,	r10	;
    621c:	04 ec       	xor	r12,	r4	;
    621e:	0c 4a       	mov	r10,	r12	;
    6220:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6224:	07 4c       	mov	r12,	r7	;
    6226:	0c 44       	mov	r4,	r12	;
    6228:	b0 12 64 91 	call	#-28316	;#0x9164
    622c:	07 dc       	bis	r12,	r7	;
    622e:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    6232:	0c 44       	mov	r4,	r12	;
    6234:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6238:	05 4c       	mov	r12,	r5	;
    623a:	0c 4a       	mov	r10,	r12	;
    623c:	b0 12 64 91 	call	#-28316	;#0x9164
    6240:	05 dc       	bis	r12,	r5	;
    6242:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    6246:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    624a:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    624e:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    6252:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    6256:	15 61 2e 00 	addc	46(r1),	r5	;0x0002e
    625a:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    625e:	0a e5       	xor	r5,	r10	;
    6260:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    6264:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    6268:	1b 41 08 00 	mov	8(r1),	r11	;
    626c:	0b 5a       	add	r10,	r11	;
    626e:	81 4b 08 00 	mov	r11,	8(r1)	;
    6272:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    6276:	0c 66       	addc	r6,	r12	;
    6278:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    627c:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    6280:	0d eb       	xor	r11,	r13	;
    6282:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    6286:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    628a:	07 ec       	xor	r12,	r7	;
    628c:	04 4d       	mov	r13,	r4	;
    628e:	12 c3       	clrc			
    6290:	04 10       	rrc	r4		;
    6292:	12 c3       	clrc			
    6294:	04 10       	rrc	r4		;
    6296:	12 c3       	clrc			
    6298:	04 10       	rrc	r4		;
    629a:	12 c3       	clrc			
    629c:	04 10       	rrc	r4		;
    629e:	0c 47       	mov	r7,	r12	;
    62a0:	b0 12 5a 91 	call	#-28326	;#0x915a
    62a4:	04 dc       	bis	r12,	r4	;
    62a6:	12 c3       	clrc			
    62a8:	07 10       	rrc	r7		;
    62aa:	12 c3       	clrc			
    62ac:	07 10       	rrc	r7		;
    62ae:	12 c3       	clrc			
    62b0:	07 10       	rrc	r7		;
    62b2:	12 c3       	clrc			
    62b4:	07 10       	rrc	r7		;
    62b6:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    62ba:	b0 12 5a 91 	call	#-28326	;#0x915a
    62be:	07 dc       	bis	r12,	r7	;
    62c0:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    62c4:	0e 57       	add	r7,	r14	;
    62c6:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    62ca:	05 64       	addc	r4,	r5	;
    62cc:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    62d0:	0a ee       	xor	r14,	r10	;
    62d2:	06 e5       	xor	r5,	r6	;
    62d4:	0c 4a       	mov	r10,	r12	;
    62d6:	b0 12 da 91 	call	#-28198	;#0x91da
    62da:	05 4c       	mov	r12,	r5	;
    62dc:	0c 46       	mov	r6,	r12	;
    62de:	b0 12 62 91 	call	#-28318	;#0x9162
    62e2:	05 dc       	bis	r12,	r5	;
    62e4:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    62e8:	0c 46       	mov	r6,	r12	;
    62ea:	b0 12 da 91 	call	#-28198	;#0x91da
    62ee:	06 4c       	mov	r12,	r6	;
    62f0:	0c 4a       	mov	r10,	r12	;
    62f2:	b0 12 62 91 	call	#-28318	;#0x9162
    62f6:	06 dc       	bis	r12,	r6	;
    62f8:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    62fc:	1a 41 08 00 	mov	8(r1),	r10	;
    6300:	0a 56       	add	r6,	r10	;
    6302:	81 4a 08 00 	mov	r10,	8(r1)	;
    6306:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    630a:	0a 65       	addc	r5,	r10	;
    630c:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    6310:	17 e1 08 00 	xor	8(r1),	r7	;
    6314:	04 ea       	xor	r10,	r4	;
    6316:	0c 47       	mov	r7,	r12	;
    6318:	b0 12 d6 91 	call	#-28202	;#0x91d6
    631c:	0a 4c       	mov	r12,	r10	;
    631e:	0c 44       	mov	r4,	r12	;
    6320:	b0 12 64 91 	call	#-28316	;#0x9164
    6324:	0a dc       	bis	r12,	r10	;
    6326:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    632a:	0c 44       	mov	r4,	r12	;
    632c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6330:	05 4c       	mov	r12,	r5	;
    6332:	0c 47       	mov	r7,	r12	;
    6334:	b0 12 64 91 	call	#-28316	;#0x9164
    6338:	05 dc       	bis	r12,	r5	;
    633a:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    633e:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    6342:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    6346:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    634a:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    634e:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    6352:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    6356:	0a e5       	xor	r5,	r10	;
    6358:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    635c:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    6360:	1b 41 02 00 	mov	2(r1),	r11	;
    6364:	0b 5a       	add	r10,	r11	;
    6366:	81 4b 02 00 	mov	r11,	2(r1)	;
    636a:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    636e:	0c 66       	addc	r6,	r12	;
    6370:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    6374:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    6378:	0d eb       	xor	r11,	r13	;
    637a:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    637e:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    6382:	07 ec       	xor	r12,	r7	;
    6384:	04 4d       	mov	r13,	r4	;
    6386:	12 c3       	clrc			
    6388:	04 10       	rrc	r4		;
    638a:	12 c3       	clrc			
    638c:	04 10       	rrc	r4		;
    638e:	12 c3       	clrc			
    6390:	04 10       	rrc	r4		;
    6392:	12 c3       	clrc			
    6394:	04 10       	rrc	r4		;
    6396:	0c 47       	mov	r7,	r12	;
    6398:	b0 12 5a 91 	call	#-28326	;#0x915a
    639c:	04 dc       	bis	r12,	r4	;
    639e:	12 c3       	clrc			
    63a0:	07 10       	rrc	r7		;
    63a2:	12 c3       	clrc			
    63a4:	07 10       	rrc	r7		;
    63a6:	12 c3       	clrc			
    63a8:	07 10       	rrc	r7		;
    63aa:	12 c3       	clrc			
    63ac:	07 10       	rrc	r7		;
    63ae:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    63b2:	b0 12 5a 91 	call	#-28326	;#0x915a
    63b6:	07 dc       	bis	r12,	r7	;
    63b8:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    63bc:	0e 57       	add	r7,	r14	;
    63be:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    63c2:	05 64       	addc	r4,	r5	;
    63c4:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    63c8:	0a ee       	xor	r14,	r10	;
    63ca:	06 e5       	xor	r5,	r6	;
    63cc:	0c 4a       	mov	r10,	r12	;
    63ce:	b0 12 da 91 	call	#-28198	;#0x91da
    63d2:	05 4c       	mov	r12,	r5	;
    63d4:	0c 46       	mov	r6,	r12	;
    63d6:	b0 12 62 91 	call	#-28318	;#0x9162
    63da:	05 dc       	bis	r12,	r5	;
    63dc:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    63e0:	0c 46       	mov	r6,	r12	;
    63e2:	b0 12 da 91 	call	#-28198	;#0x91da
    63e6:	06 4c       	mov	r12,	r6	;
    63e8:	0c 4a       	mov	r10,	r12	;
    63ea:	b0 12 62 91 	call	#-28318	;#0x9162
    63ee:	06 dc       	bis	r12,	r6	;
    63f0:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    63f4:	1a 41 02 00 	mov	2(r1),	r10	;
    63f8:	0a 56       	add	r6,	r10	;
    63fa:	81 4a 02 00 	mov	r10,	2(r1)	;
    63fe:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    6402:	0a 65       	addc	r5,	r10	;
    6404:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    6408:	17 e1 02 00 	xor	2(r1),	r7	;
    640c:	04 ea       	xor	r10,	r4	;
    640e:	0c 47       	mov	r7,	r12	;
    6410:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6414:	0a 4c       	mov	r12,	r10	;
    6416:	0c 44       	mov	r4,	r12	;
    6418:	b0 12 64 91 	call	#-28316	;#0x9164
    641c:	0a dc       	bis	r12,	r10	;
    641e:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    6422:	0c 44       	mov	r4,	r12	;
    6424:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6428:	05 4c       	mov	r12,	r5	;
    642a:	0c 47       	mov	r7,	r12	;
    642c:	b0 12 64 91 	call	#-28316	;#0x9164
    6430:	05 dc       	bis	r12,	r5	;
    6432:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    6436:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    643a:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    643e:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    6442:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    6446:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    644a:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    644e:	0a e5       	xor	r5,	r10	;
    6450:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    6454:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    6458:	1b 41 04 00 	mov	4(r1),	r11	;
    645c:	0b 5a       	add	r10,	r11	;
    645e:	81 4b 04 00 	mov	r11,	4(r1)	;
    6462:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    6466:	0c 66       	addc	r6,	r12	;
    6468:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    646c:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    6470:	0d eb       	xor	r11,	r13	;
    6472:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    6476:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    647a:	07 ec       	xor	r12,	r7	;
    647c:	04 4d       	mov	r13,	r4	;
    647e:	12 c3       	clrc			
    6480:	04 10       	rrc	r4		;
    6482:	12 c3       	clrc			
    6484:	04 10       	rrc	r4		;
    6486:	12 c3       	clrc			
    6488:	04 10       	rrc	r4		;
    648a:	12 c3       	clrc			
    648c:	04 10       	rrc	r4		;
    648e:	0c 47       	mov	r7,	r12	;
    6490:	b0 12 5a 91 	call	#-28326	;#0x915a
    6494:	04 dc       	bis	r12,	r4	;
    6496:	12 c3       	clrc			
    6498:	07 10       	rrc	r7		;
    649a:	12 c3       	clrc			
    649c:	07 10       	rrc	r7		;
    649e:	12 c3       	clrc			
    64a0:	07 10       	rrc	r7		;
    64a2:	12 c3       	clrc			
    64a4:	07 10       	rrc	r7		;
    64a6:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    64aa:	b0 12 5a 91 	call	#-28326	;#0x915a
    64ae:	07 dc       	bis	r12,	r7	;
    64b0:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    64b4:	0e 57       	add	r7,	r14	;
    64b6:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    64ba:	05 64       	addc	r4,	r5	;
    64bc:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    64c0:	0a ee       	xor	r14,	r10	;
    64c2:	06 e5       	xor	r5,	r6	;
    64c4:	0c 4a       	mov	r10,	r12	;
    64c6:	b0 12 da 91 	call	#-28198	;#0x91da
    64ca:	05 4c       	mov	r12,	r5	;
    64cc:	0c 46       	mov	r6,	r12	;
    64ce:	b0 12 62 91 	call	#-28318	;#0x9162
    64d2:	05 dc       	bis	r12,	r5	;
    64d4:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    64d8:	0c 46       	mov	r6,	r12	;
    64da:	b0 12 da 91 	call	#-28198	;#0x91da
    64de:	05 4c       	mov	r12,	r5	;
    64e0:	0c 4a       	mov	r10,	r12	;
    64e2:	b0 12 62 91 	call	#-28318	;#0x9162
    64e6:	05 dc       	bis	r12,	r5	;
    64e8:	1a 41 04 00 	mov	4(r1),	r10	;
    64ec:	0a 55       	add	r5,	r10	;
    64ee:	81 4a 04 00 	mov	r10,	4(r1)	;
    64f2:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    64f6:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    64fa:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    64fe:	17 e1 04 00 	xor	4(r1),	r7	;
    6502:	04 ea       	xor	r10,	r4	;
    6504:	0c 47       	mov	r7,	r12	;
    6506:	b0 12 d6 91 	call	#-28202	;#0x91d6
    650a:	0a 4c       	mov	r12,	r10	;
    650c:	0c 44       	mov	r4,	r12	;
    650e:	b0 12 64 91 	call	#-28316	;#0x9164
    6512:	0a dc       	bis	r12,	r10	;
    6514:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    6518:	0c 44       	mov	r4,	r12	;
    651a:	b0 12 d6 91 	call	#-28202	;#0x91d6
    651e:	0a 4c       	mov	r12,	r10	;
    6520:	0c 47       	mov	r7,	r12	;
    6522:	b0 12 64 91 	call	#-28316	;#0x9164
    6526:	0a dc       	bis	r12,	r10	;
    6528:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    652c:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    6530:	16 51 10 00 	add	16(r1),	r6	;0x00010
    6534:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    6538:	1a 61 3c 00 	addc	60(r1),	r10	;0x0003c
    653c:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    6540:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    6544:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    6548:	05 e6       	xor	r6,	r5	;
    654a:	1b 41 02 00 	mov	2(r1),	r11	;
    654e:	0b 5a       	add	r10,	r11	;
    6550:	81 4b 02 00 	mov	r11,	2(r1)	;
    6554:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    6558:	0c 65       	addc	r5,	r12	;
    655a:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    655e:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    6562:	0d eb       	xor	r11,	r13	;
    6564:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    6568:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    656c:	07 ec       	xor	r12,	r7	;
    656e:	04 4d       	mov	r13,	r4	;
    6570:	12 c3       	clrc			
    6572:	04 10       	rrc	r4		;
    6574:	12 c3       	clrc			
    6576:	04 10       	rrc	r4		;
    6578:	12 c3       	clrc			
    657a:	04 10       	rrc	r4		;
    657c:	12 c3       	clrc			
    657e:	04 10       	rrc	r4		;
    6580:	0c 47       	mov	r7,	r12	;
    6582:	b0 12 5a 91 	call	#-28326	;#0x915a
    6586:	04 dc       	bis	r12,	r4	;
    6588:	12 c3       	clrc			
    658a:	07 10       	rrc	r7		;
    658c:	12 c3       	clrc			
    658e:	07 10       	rrc	r7		;
    6590:	12 c3       	clrc			
    6592:	07 10       	rrc	r7		;
    6594:	12 c3       	clrc			
    6596:	07 10       	rrc	r7		;
    6598:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    659c:	b0 12 5a 91 	call	#-28326	;#0x915a
    65a0:	07 dc       	bis	r12,	r7	;
    65a2:	06 57       	add	r7,	r6	;
    65a4:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    65a8:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    65ac:	0e 64       	addc	r4,	r14	;
    65ae:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    65b2:	0a e6       	xor	r6,	r10	;
    65b4:	06 4e       	mov	r14,	r6	;
    65b6:	06 e5       	xor	r5,	r6	;
    65b8:	0c 4a       	mov	r10,	r12	;
    65ba:	b0 12 da 91 	call	#-28198	;#0x91da
    65be:	05 4c       	mov	r12,	r5	;
    65c0:	0c 46       	mov	r6,	r12	;
    65c2:	b0 12 62 91 	call	#-28318	;#0x9162
    65c6:	05 dc       	bis	r12,	r5	;
    65c8:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    65cc:	0c 46       	mov	r6,	r12	;
    65ce:	b0 12 da 91 	call	#-28198	;#0x91da
    65d2:	06 4c       	mov	r12,	r6	;
    65d4:	0c 4a       	mov	r10,	r12	;
    65d6:	b0 12 62 91 	call	#-28318	;#0x9162
    65da:	06 dc       	bis	r12,	r6	;
    65dc:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    65e0:	1a 41 02 00 	mov	2(r1),	r10	;
    65e4:	0a 56       	add	r6,	r10	;
    65e6:	81 4a 02 00 	mov	r10,	2(r1)	;
    65ea:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    65ee:	0a 65       	addc	r5,	r10	;
    65f0:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    65f4:	17 e1 02 00 	xor	2(r1),	r7	;
    65f8:	04 ea       	xor	r10,	r4	;
    65fa:	0c 47       	mov	r7,	r12	;
    65fc:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6600:	0a 4c       	mov	r12,	r10	;
    6602:	0c 44       	mov	r4,	r12	;
    6604:	b0 12 64 91 	call	#-28316	;#0x9164
    6608:	0a dc       	bis	r12,	r10	;
    660a:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    660e:	0c 44       	mov	r4,	r12	;
    6610:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6614:	05 4c       	mov	r12,	r5	;
    6616:	0c 47       	mov	r7,	r12	;
    6618:	b0 12 64 91 	call	#-28316	;#0x9164
    661c:	05 dc       	bis	r12,	r5	;
    661e:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    6622:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    6626:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    662a:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    662e:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    6632:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    6636:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    663a:	0a e5       	xor	r5,	r10	;
    663c:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    6640:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    6644:	1b 41 04 00 	mov	4(r1),	r11	;
    6648:	0b 5a       	add	r10,	r11	;
    664a:	81 4b 04 00 	mov	r11,	4(r1)	;
    664e:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    6652:	0c 66       	addc	r6,	r12	;
    6654:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    6658:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    665c:	0d eb       	xor	r11,	r13	;
    665e:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    6662:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    6666:	07 ec       	xor	r12,	r7	;
    6668:	04 4d       	mov	r13,	r4	;
    666a:	12 c3       	clrc			
    666c:	04 10       	rrc	r4		;
    666e:	12 c3       	clrc			
    6670:	04 10       	rrc	r4		;
    6672:	12 c3       	clrc			
    6674:	04 10       	rrc	r4		;
    6676:	12 c3       	clrc			
    6678:	04 10       	rrc	r4		;
    667a:	0c 47       	mov	r7,	r12	;
    667c:	b0 12 5a 91 	call	#-28326	;#0x915a
    6680:	04 dc       	bis	r12,	r4	;
    6682:	12 c3       	clrc			
    6684:	07 10       	rrc	r7		;
    6686:	12 c3       	clrc			
    6688:	07 10       	rrc	r7		;
    668a:	12 c3       	clrc			
    668c:	07 10       	rrc	r7		;
    668e:	12 c3       	clrc			
    6690:	07 10       	rrc	r7		;
    6692:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    6696:	b0 12 5a 91 	call	#-28326	;#0x915a
    669a:	07 dc       	bis	r12,	r7	;
    669c:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    66a0:	0e 57       	add	r7,	r14	;
    66a2:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    66a6:	05 64       	addc	r4,	r5	;
    66a8:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    66ac:	0a ee       	xor	r14,	r10	;
    66ae:	06 e5       	xor	r5,	r6	;
    66b0:	0c 4a       	mov	r10,	r12	;
    66b2:	b0 12 da 91 	call	#-28198	;#0x91da
    66b6:	05 4c       	mov	r12,	r5	;
    66b8:	0c 46       	mov	r6,	r12	;
    66ba:	b0 12 62 91 	call	#-28318	;#0x9162
    66be:	05 dc       	bis	r12,	r5	;
    66c0:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    66c4:	0c 46       	mov	r6,	r12	;
    66c6:	b0 12 da 91 	call	#-28198	;#0x91da
    66ca:	06 4c       	mov	r12,	r6	;
    66cc:	0c 4a       	mov	r10,	r12	;
    66ce:	b0 12 62 91 	call	#-28318	;#0x9162
    66d2:	06 dc       	bis	r12,	r6	;
    66d4:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    66d8:	1a 41 04 00 	mov	4(r1),	r10	;
    66dc:	0a 56       	add	r6,	r10	;
    66de:	81 4a 04 00 	mov	r10,	4(r1)	;
    66e2:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    66e6:	0a 65       	addc	r5,	r10	;
    66e8:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    66ec:	17 e1 04 00 	xor	4(r1),	r7	;
    66f0:	04 ea       	xor	r10,	r4	;
    66f2:	0c 47       	mov	r7,	r12	;
    66f4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    66f8:	0a 4c       	mov	r12,	r10	;
    66fa:	0c 44       	mov	r4,	r12	;
    66fc:	b0 12 64 91 	call	#-28316	;#0x9164
    6700:	0a dc       	bis	r12,	r10	;
    6702:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    6706:	0c 44       	mov	r4,	r12	;
    6708:	b0 12 d6 91 	call	#-28202	;#0x91d6
    670c:	05 4c       	mov	r12,	r5	;
    670e:	0c 47       	mov	r7,	r12	;
    6710:	b0 12 64 91 	call	#-28316	;#0x9164
    6714:	05 dc       	bis	r12,	r5	;
    6716:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    671a:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    671e:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    6722:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    6726:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    672a:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    672e:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    6732:	0a e5       	xor	r5,	r10	;
    6734:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    6738:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    673c:	1b 41 06 00 	mov	6(r1),	r11	;
    6740:	0b 5a       	add	r10,	r11	;
    6742:	81 4b 06 00 	mov	r11,	6(r1)	;
    6746:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    674a:	0c 66       	addc	r6,	r12	;
    674c:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    6750:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    6754:	0d eb       	xor	r11,	r13	;
    6756:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    675a:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    675e:	07 ec       	xor	r12,	r7	;
    6760:	04 4d       	mov	r13,	r4	;
    6762:	12 c3       	clrc			
    6764:	04 10       	rrc	r4		;
    6766:	12 c3       	clrc			
    6768:	04 10       	rrc	r4		;
    676a:	12 c3       	clrc			
    676c:	04 10       	rrc	r4		;
    676e:	12 c3       	clrc			
    6770:	04 10       	rrc	r4		;
    6772:	0c 47       	mov	r7,	r12	;
    6774:	b0 12 5a 91 	call	#-28326	;#0x915a
    6778:	04 dc       	bis	r12,	r4	;
    677a:	12 c3       	clrc			
    677c:	07 10       	rrc	r7		;
    677e:	12 c3       	clrc			
    6780:	07 10       	rrc	r7		;
    6782:	12 c3       	clrc			
    6784:	07 10       	rrc	r7		;
    6786:	12 c3       	clrc			
    6788:	07 10       	rrc	r7		;
    678a:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    678e:	b0 12 5a 91 	call	#-28326	;#0x915a
    6792:	07 dc       	bis	r12,	r7	;
    6794:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    6798:	0e 57       	add	r7,	r14	;
    679a:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    679e:	05 64       	addc	r4,	r5	;
    67a0:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    67a4:	0a ee       	xor	r14,	r10	;
    67a6:	06 e5       	xor	r5,	r6	;
    67a8:	0c 4a       	mov	r10,	r12	;
    67aa:	b0 12 da 91 	call	#-28198	;#0x91da
    67ae:	05 4c       	mov	r12,	r5	;
    67b0:	0c 46       	mov	r6,	r12	;
    67b2:	b0 12 62 91 	call	#-28318	;#0x9162
    67b6:	05 dc       	bis	r12,	r5	;
    67b8:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    67bc:	0c 46       	mov	r6,	r12	;
    67be:	b0 12 da 91 	call	#-28198	;#0x91da
    67c2:	06 4c       	mov	r12,	r6	;
    67c4:	0c 4a       	mov	r10,	r12	;
    67c6:	b0 12 62 91 	call	#-28318	;#0x9162
    67ca:	06 dc       	bis	r12,	r6	;
    67cc:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    67d0:	1a 41 06 00 	mov	6(r1),	r10	;
    67d4:	0a 56       	add	r6,	r10	;
    67d6:	81 4a 06 00 	mov	r10,	6(r1)	;
    67da:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    67de:	0a 65       	addc	r5,	r10	;
    67e0:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    67e4:	17 e1 06 00 	xor	6(r1),	r7	;
    67e8:	04 ea       	xor	r10,	r4	;
    67ea:	0c 47       	mov	r7,	r12	;
    67ec:	b0 12 d6 91 	call	#-28202	;#0x91d6
    67f0:	0a 4c       	mov	r12,	r10	;
    67f2:	0c 44       	mov	r4,	r12	;
    67f4:	b0 12 64 91 	call	#-28316	;#0x9164
    67f8:	0a dc       	bis	r12,	r10	;
    67fa:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    67fe:	0c 44       	mov	r4,	r12	;
    6800:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6804:	05 4c       	mov	r12,	r5	;
    6806:	0c 47       	mov	r7,	r12	;
    6808:	b0 12 64 91 	call	#-28316	;#0x9164
    680c:	05 dc       	bis	r12,	r5	;
    680e:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    6812:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    6816:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    681a:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    681e:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    6822:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    6826:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    682a:	0a e5       	xor	r5,	r10	;
    682c:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    6830:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    6834:	1b 41 08 00 	mov	8(r1),	r11	;
    6838:	0b 5a       	add	r10,	r11	;
    683a:	81 4b 08 00 	mov	r11,	8(r1)	;
    683e:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    6842:	0c 66       	addc	r6,	r12	;
    6844:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    6848:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    684c:	0d eb       	xor	r11,	r13	;
    684e:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    6852:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    6856:	07 ec       	xor	r12,	r7	;
    6858:	04 4d       	mov	r13,	r4	;
    685a:	12 c3       	clrc			
    685c:	04 10       	rrc	r4		;
    685e:	12 c3       	clrc			
    6860:	04 10       	rrc	r4		;
    6862:	12 c3       	clrc			
    6864:	04 10       	rrc	r4		;
    6866:	12 c3       	clrc			
    6868:	04 10       	rrc	r4		;
    686a:	0c 47       	mov	r7,	r12	;
    686c:	b0 12 5a 91 	call	#-28326	;#0x915a
    6870:	04 dc       	bis	r12,	r4	;
    6872:	12 c3       	clrc			
    6874:	07 10       	rrc	r7		;
    6876:	12 c3       	clrc			
    6878:	07 10       	rrc	r7		;
    687a:	12 c3       	clrc			
    687c:	07 10       	rrc	r7		;
    687e:	12 c3       	clrc			
    6880:	07 10       	rrc	r7		;
    6882:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    6886:	b0 12 5a 91 	call	#-28326	;#0x915a
    688a:	07 dc       	bis	r12,	r7	;
    688c:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    6890:	0e 57       	add	r7,	r14	;
    6892:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    6896:	05 64       	addc	r4,	r5	;
    6898:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    689c:	0a ee       	xor	r14,	r10	;
    689e:	06 e5       	xor	r5,	r6	;
    68a0:	0c 4a       	mov	r10,	r12	;
    68a2:	b0 12 da 91 	call	#-28198	;#0x91da
    68a6:	05 4c       	mov	r12,	r5	;
    68a8:	0c 46       	mov	r6,	r12	;
    68aa:	b0 12 62 91 	call	#-28318	;#0x9162
    68ae:	05 dc       	bis	r12,	r5	;
    68b0:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    68b4:	0c 46       	mov	r6,	r12	;
    68b6:	b0 12 da 91 	call	#-28198	;#0x91da
    68ba:	06 4c       	mov	r12,	r6	;
    68bc:	0c 4a       	mov	r10,	r12	;
    68be:	b0 12 62 91 	call	#-28318	;#0x9162
    68c2:	06 dc       	bis	r12,	r6	;
    68c4:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    68c8:	1a 41 08 00 	mov	8(r1),	r10	;
    68cc:	0a 56       	add	r6,	r10	;
    68ce:	81 4a 08 00 	mov	r10,	8(r1)	;
    68d2:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    68d6:	0a 65       	addc	r5,	r10	;
    68d8:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    68dc:	17 e1 08 00 	xor	8(r1),	r7	;
    68e0:	04 ea       	xor	r10,	r4	;
    68e2:	0c 47       	mov	r7,	r12	;
    68e4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    68e8:	0a 4c       	mov	r12,	r10	;
    68ea:	0c 44       	mov	r4,	r12	;
    68ec:	b0 12 64 91 	call	#-28316	;#0x9164
    68f0:	0a dc       	bis	r12,	r10	;
    68f2:	0c 44       	mov	r4,	r12	;
    68f4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    68f8:	06 4c       	mov	r12,	r6	;
    68fa:	0c 47       	mov	r7,	r12	;
    68fc:	b0 12 64 91 	call	#-28316	;#0x9164
    6900:	0c d6       	bis	r6,	r12	;
    6902:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    6906:	06 5c       	add	r12,	r6	;
    6908:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    690c:	0b 6a       	addc	r10,	r11	;
    690e:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    6912:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    6916:	05 eb       	xor	r11,	r5	;
    6918:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    691c:	07 e6       	xor	r6,	r7	;
    691e:	1d 41 06 00 	mov	6(r1),	r13	;
    6922:	0d 55       	add	r5,	r13	;
    6924:	81 4d 06 00 	mov	r13,	6(r1)	;
    6928:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    692c:	0e 67       	addc	r7,	r14	;
    692e:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    6932:	0c ed       	xor	r13,	r12	;
    6934:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    6938:	0a ee       	xor	r14,	r10	;
    693a:	04 4c       	mov	r12,	r4	;
    693c:	12 c3       	clrc			
    693e:	04 10       	rrc	r4		;
    6940:	12 c3       	clrc			
    6942:	04 10       	rrc	r4		;
    6944:	12 c3       	clrc			
    6946:	04 10       	rrc	r4		;
    6948:	12 c3       	clrc			
    694a:	04 10       	rrc	r4		;
    694c:	0c 4a       	mov	r10,	r12	;
    694e:	b0 12 5a 91 	call	#-28326	;#0x915a
    6952:	04 dc       	bis	r12,	r4	;
    6954:	12 c3       	clrc			
    6956:	0a 10       	rrc	r10		;
    6958:	12 c3       	clrc			
    695a:	0a 10       	rrc	r10		;
    695c:	12 c3       	clrc			
    695e:	0a 10       	rrc	r10		;
    6960:	12 c3       	clrc			
    6962:	0a 10       	rrc	r10		;
    6964:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    6968:	b0 12 5a 91 	call	#-28326	;#0x915a
    696c:	0a dc       	bis	r12,	r10	;
    696e:	06 5a       	add	r10,	r6	;
    6970:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    6974:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    6978:	0f 64       	addc	r4,	r15	;
    697a:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    697e:	05 e6       	xor	r6,	r5	;
    6980:	07 ef       	xor	r15,	r7	;
    6982:	0c 45       	mov	r5,	r12	;
    6984:	b0 12 da 91 	call	#-28198	;#0x91da
    6988:	06 4c       	mov	r12,	r6	;
    698a:	0c 47       	mov	r7,	r12	;
    698c:	b0 12 62 91 	call	#-28318	;#0x9162
    6990:	06 dc       	bis	r12,	r6	;
    6992:	81 46 30 00 	mov	r6,	48(r1)	; 0x0030
    6996:	0c 47       	mov	r7,	r12	;
    6998:	b0 12 da 91 	call	#-28198	;#0x91da
    699c:	07 4c       	mov	r12,	r7	;
    699e:	0c 45       	mov	r5,	r12	;
    69a0:	b0 12 62 91 	call	#-28318	;#0x9162
    69a4:	07 dc       	bis	r12,	r7	;
    69a6:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    69aa:	1b 41 06 00 	mov	6(r1),	r11	;
    69ae:	0b 57       	add	r7,	r11	;
    69b0:	81 4b 06 00 	mov	r11,	6(r1)	;
    69b4:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    69b8:	0c 66       	addc	r6,	r12	;
    69ba:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    69be:	0a eb       	xor	r11,	r10	;
    69c0:	04 ec       	xor	r12,	r4	;
    69c2:	0c 4a       	mov	r10,	r12	;
    69c4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    69c8:	07 4c       	mov	r12,	r7	;
    69ca:	0c 44       	mov	r4,	r12	;
    69cc:	b0 12 64 91 	call	#-28316	;#0x9164
    69d0:	07 dc       	bis	r12,	r7	;
    69d2:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    69d6:	0c 44       	mov	r4,	r12	;
    69d8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    69dc:	05 4c       	mov	r12,	r5	;
    69de:	0c 4a       	mov	r10,	r12	;
    69e0:	b0 12 64 91 	call	#-28316	;#0x9164
    69e4:	05 dc       	bis	r12,	r5	;
    69e6:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    69ea:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    69ee:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    69f2:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    69f6:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    69fa:	15 61 2e 00 	addc	46(r1),	r5	;0x0002e
    69fe:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    6a02:	0a e5       	xor	r5,	r10	;
    6a04:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    6a08:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    6a0c:	1b 41 08 00 	mov	8(r1),	r11	;
    6a10:	0b 5a       	add	r10,	r11	;
    6a12:	81 4b 08 00 	mov	r11,	8(r1)	;
    6a16:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    6a1a:	0c 66       	addc	r6,	r12	;
    6a1c:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    6a20:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    6a24:	0d eb       	xor	r11,	r13	;
    6a26:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    6a2a:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    6a2e:	07 ec       	xor	r12,	r7	;
    6a30:	04 4d       	mov	r13,	r4	;
    6a32:	12 c3       	clrc			
    6a34:	04 10       	rrc	r4		;
    6a36:	12 c3       	clrc			
    6a38:	04 10       	rrc	r4		;
    6a3a:	12 c3       	clrc			
    6a3c:	04 10       	rrc	r4		;
    6a3e:	12 c3       	clrc			
    6a40:	04 10       	rrc	r4		;
    6a42:	0c 47       	mov	r7,	r12	;
    6a44:	b0 12 5a 91 	call	#-28326	;#0x915a
    6a48:	04 dc       	bis	r12,	r4	;
    6a4a:	12 c3       	clrc			
    6a4c:	07 10       	rrc	r7		;
    6a4e:	12 c3       	clrc			
    6a50:	07 10       	rrc	r7		;
    6a52:	12 c3       	clrc			
    6a54:	07 10       	rrc	r7		;
    6a56:	12 c3       	clrc			
    6a58:	07 10       	rrc	r7		;
    6a5a:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    6a5e:	b0 12 5a 91 	call	#-28326	;#0x915a
    6a62:	07 dc       	bis	r12,	r7	;
    6a64:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    6a68:	0e 57       	add	r7,	r14	;
    6a6a:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    6a6e:	05 64       	addc	r4,	r5	;
    6a70:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    6a74:	0a ee       	xor	r14,	r10	;
    6a76:	06 e5       	xor	r5,	r6	;
    6a78:	0c 4a       	mov	r10,	r12	;
    6a7a:	b0 12 da 91 	call	#-28198	;#0x91da
    6a7e:	05 4c       	mov	r12,	r5	;
    6a80:	0c 46       	mov	r6,	r12	;
    6a82:	b0 12 62 91 	call	#-28318	;#0x9162
    6a86:	05 dc       	bis	r12,	r5	;
    6a88:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    6a8c:	0c 46       	mov	r6,	r12	;
    6a8e:	b0 12 da 91 	call	#-28198	;#0x91da
    6a92:	06 4c       	mov	r12,	r6	;
    6a94:	0c 4a       	mov	r10,	r12	;
    6a96:	b0 12 62 91 	call	#-28318	;#0x9162
    6a9a:	06 dc       	bis	r12,	r6	;
    6a9c:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    6aa0:	1a 41 08 00 	mov	8(r1),	r10	;
    6aa4:	0a 56       	add	r6,	r10	;
    6aa6:	81 4a 08 00 	mov	r10,	8(r1)	;
    6aaa:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    6aae:	0a 65       	addc	r5,	r10	;
    6ab0:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    6ab4:	17 e1 08 00 	xor	8(r1),	r7	;
    6ab8:	04 ea       	xor	r10,	r4	;
    6aba:	0c 47       	mov	r7,	r12	;
    6abc:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6ac0:	0a 4c       	mov	r12,	r10	;
    6ac2:	0c 44       	mov	r4,	r12	;
    6ac4:	b0 12 64 91 	call	#-28316	;#0x9164
    6ac8:	0a dc       	bis	r12,	r10	;
    6aca:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    6ace:	0c 44       	mov	r4,	r12	;
    6ad0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6ad4:	05 4c       	mov	r12,	r5	;
    6ad6:	0c 47       	mov	r7,	r12	;
    6ad8:	b0 12 64 91 	call	#-28316	;#0x9164
    6adc:	05 dc       	bis	r12,	r5	;
    6ade:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    6ae2:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    6ae6:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    6aea:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    6aee:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    6af2:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    6af6:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    6afa:	0a e5       	xor	r5,	r10	;
    6afc:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    6b00:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    6b04:	1b 41 02 00 	mov	2(r1),	r11	;
    6b08:	0b 5a       	add	r10,	r11	;
    6b0a:	81 4b 02 00 	mov	r11,	2(r1)	;
    6b0e:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    6b12:	0c 66       	addc	r6,	r12	;
    6b14:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    6b18:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    6b1c:	0d eb       	xor	r11,	r13	;
    6b1e:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    6b22:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    6b26:	07 ec       	xor	r12,	r7	;
    6b28:	04 4d       	mov	r13,	r4	;
    6b2a:	12 c3       	clrc			
    6b2c:	04 10       	rrc	r4		;
    6b2e:	12 c3       	clrc			
    6b30:	04 10       	rrc	r4		;
    6b32:	12 c3       	clrc			
    6b34:	04 10       	rrc	r4		;
    6b36:	12 c3       	clrc			
    6b38:	04 10       	rrc	r4		;
    6b3a:	0c 47       	mov	r7,	r12	;
    6b3c:	b0 12 5a 91 	call	#-28326	;#0x915a
    6b40:	04 dc       	bis	r12,	r4	;
    6b42:	12 c3       	clrc			
    6b44:	07 10       	rrc	r7		;
    6b46:	12 c3       	clrc			
    6b48:	07 10       	rrc	r7		;
    6b4a:	12 c3       	clrc			
    6b4c:	07 10       	rrc	r7		;
    6b4e:	12 c3       	clrc			
    6b50:	07 10       	rrc	r7		;
    6b52:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    6b56:	b0 12 5a 91 	call	#-28326	;#0x915a
    6b5a:	07 dc       	bis	r12,	r7	;
    6b5c:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    6b60:	0e 57       	add	r7,	r14	;
    6b62:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    6b66:	05 64       	addc	r4,	r5	;
    6b68:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    6b6c:	0a ee       	xor	r14,	r10	;
    6b6e:	06 e5       	xor	r5,	r6	;
    6b70:	0c 4a       	mov	r10,	r12	;
    6b72:	b0 12 da 91 	call	#-28198	;#0x91da
    6b76:	05 4c       	mov	r12,	r5	;
    6b78:	0c 46       	mov	r6,	r12	;
    6b7a:	b0 12 62 91 	call	#-28318	;#0x9162
    6b7e:	05 dc       	bis	r12,	r5	;
    6b80:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    6b84:	0c 46       	mov	r6,	r12	;
    6b86:	b0 12 da 91 	call	#-28198	;#0x91da
    6b8a:	06 4c       	mov	r12,	r6	;
    6b8c:	0c 4a       	mov	r10,	r12	;
    6b8e:	b0 12 62 91 	call	#-28318	;#0x9162
    6b92:	06 dc       	bis	r12,	r6	;
    6b94:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    6b98:	1a 41 02 00 	mov	2(r1),	r10	;
    6b9c:	0a 56       	add	r6,	r10	;
    6b9e:	81 4a 02 00 	mov	r10,	2(r1)	;
    6ba2:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    6ba6:	0a 65       	addc	r5,	r10	;
    6ba8:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    6bac:	17 e1 02 00 	xor	2(r1),	r7	;
    6bb0:	04 ea       	xor	r10,	r4	;
    6bb2:	0c 47       	mov	r7,	r12	;
    6bb4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6bb8:	0a 4c       	mov	r12,	r10	;
    6bba:	0c 44       	mov	r4,	r12	;
    6bbc:	b0 12 64 91 	call	#-28316	;#0x9164
    6bc0:	0a dc       	bis	r12,	r10	;
    6bc2:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    6bc6:	0c 44       	mov	r4,	r12	;
    6bc8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6bcc:	05 4c       	mov	r12,	r5	;
    6bce:	0c 47       	mov	r7,	r12	;
    6bd0:	b0 12 64 91 	call	#-28316	;#0x9164
    6bd4:	05 dc       	bis	r12,	r5	;
    6bd6:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    6bda:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    6bde:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    6be2:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    6be6:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    6bea:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    6bee:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    6bf2:	0a e5       	xor	r5,	r10	;
    6bf4:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    6bf8:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    6bfc:	1b 41 04 00 	mov	4(r1),	r11	;
    6c00:	0b 5a       	add	r10,	r11	;
    6c02:	81 4b 04 00 	mov	r11,	4(r1)	;
    6c06:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    6c0a:	0c 66       	addc	r6,	r12	;
    6c0c:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    6c10:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    6c14:	0d eb       	xor	r11,	r13	;
    6c16:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    6c1a:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    6c1e:	07 ec       	xor	r12,	r7	;
    6c20:	04 4d       	mov	r13,	r4	;
    6c22:	12 c3       	clrc			
    6c24:	04 10       	rrc	r4		;
    6c26:	12 c3       	clrc			
    6c28:	04 10       	rrc	r4		;
    6c2a:	12 c3       	clrc			
    6c2c:	04 10       	rrc	r4		;
    6c2e:	12 c3       	clrc			
    6c30:	04 10       	rrc	r4		;
    6c32:	0c 47       	mov	r7,	r12	;
    6c34:	b0 12 5a 91 	call	#-28326	;#0x915a
    6c38:	04 dc       	bis	r12,	r4	;
    6c3a:	12 c3       	clrc			
    6c3c:	07 10       	rrc	r7		;
    6c3e:	12 c3       	clrc			
    6c40:	07 10       	rrc	r7		;
    6c42:	12 c3       	clrc			
    6c44:	07 10       	rrc	r7		;
    6c46:	12 c3       	clrc			
    6c48:	07 10       	rrc	r7		;
    6c4a:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    6c4e:	b0 12 5a 91 	call	#-28326	;#0x915a
    6c52:	07 dc       	bis	r12,	r7	;
    6c54:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    6c58:	0e 57       	add	r7,	r14	;
    6c5a:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    6c5e:	05 64       	addc	r4,	r5	;
    6c60:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    6c64:	0a ee       	xor	r14,	r10	;
    6c66:	06 e5       	xor	r5,	r6	;
    6c68:	0c 4a       	mov	r10,	r12	;
    6c6a:	b0 12 da 91 	call	#-28198	;#0x91da
    6c6e:	05 4c       	mov	r12,	r5	;
    6c70:	0c 46       	mov	r6,	r12	;
    6c72:	b0 12 62 91 	call	#-28318	;#0x9162
    6c76:	05 dc       	bis	r12,	r5	;
    6c78:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    6c7c:	0c 46       	mov	r6,	r12	;
    6c7e:	b0 12 da 91 	call	#-28198	;#0x91da
    6c82:	05 4c       	mov	r12,	r5	;
    6c84:	0c 4a       	mov	r10,	r12	;
    6c86:	b0 12 62 91 	call	#-28318	;#0x9162
    6c8a:	05 dc       	bis	r12,	r5	;
    6c8c:	1a 41 04 00 	mov	4(r1),	r10	;
    6c90:	0a 55       	add	r5,	r10	;
    6c92:	81 4a 04 00 	mov	r10,	4(r1)	;
    6c96:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    6c9a:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    6c9e:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    6ca2:	17 e1 04 00 	xor	4(r1),	r7	;
    6ca6:	04 ea       	xor	r10,	r4	;
    6ca8:	0c 47       	mov	r7,	r12	;
    6caa:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6cae:	0a 4c       	mov	r12,	r10	;
    6cb0:	0c 44       	mov	r4,	r12	;
    6cb2:	b0 12 64 91 	call	#-28316	;#0x9164
    6cb6:	0a dc       	bis	r12,	r10	;
    6cb8:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    6cbc:	0c 44       	mov	r4,	r12	;
    6cbe:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6cc2:	0a 4c       	mov	r12,	r10	;
    6cc4:	0c 47       	mov	r7,	r12	;
    6cc6:	b0 12 64 91 	call	#-28316	;#0x9164
    6cca:	0a dc       	bis	r12,	r10	;
    6ccc:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    6cd0:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    6cd4:	16 51 10 00 	add	16(r1),	r6	;0x00010
    6cd8:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    6cdc:	1a 61 3c 00 	addc	60(r1),	r10	;0x0003c
    6ce0:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    6ce4:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    6ce8:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    6cec:	05 e6       	xor	r6,	r5	;
    6cee:	1b 41 02 00 	mov	2(r1),	r11	;
    6cf2:	0b 5a       	add	r10,	r11	;
    6cf4:	81 4b 02 00 	mov	r11,	2(r1)	;
    6cf8:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    6cfc:	0c 65       	addc	r5,	r12	;
    6cfe:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    6d02:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    6d06:	0d eb       	xor	r11,	r13	;
    6d08:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    6d0c:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    6d10:	07 ec       	xor	r12,	r7	;
    6d12:	04 4d       	mov	r13,	r4	;
    6d14:	12 c3       	clrc			
    6d16:	04 10       	rrc	r4		;
    6d18:	12 c3       	clrc			
    6d1a:	04 10       	rrc	r4		;
    6d1c:	12 c3       	clrc			
    6d1e:	04 10       	rrc	r4		;
    6d20:	12 c3       	clrc			
    6d22:	04 10       	rrc	r4		;
    6d24:	0c 47       	mov	r7,	r12	;
    6d26:	b0 12 5a 91 	call	#-28326	;#0x915a
    6d2a:	04 dc       	bis	r12,	r4	;
    6d2c:	12 c3       	clrc			
    6d2e:	07 10       	rrc	r7		;
    6d30:	12 c3       	clrc			
    6d32:	07 10       	rrc	r7		;
    6d34:	12 c3       	clrc			
    6d36:	07 10       	rrc	r7		;
    6d38:	12 c3       	clrc			
    6d3a:	07 10       	rrc	r7		;
    6d3c:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    6d40:	b0 12 5a 91 	call	#-28326	;#0x915a
    6d44:	07 dc       	bis	r12,	r7	;
    6d46:	06 57       	add	r7,	r6	;
    6d48:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    6d4c:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    6d50:	0e 64       	addc	r4,	r14	;
    6d52:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    6d56:	0a e6       	xor	r6,	r10	;
    6d58:	06 4e       	mov	r14,	r6	;
    6d5a:	06 e5       	xor	r5,	r6	;
    6d5c:	0c 4a       	mov	r10,	r12	;
    6d5e:	b0 12 da 91 	call	#-28198	;#0x91da
    6d62:	05 4c       	mov	r12,	r5	;
    6d64:	0c 46       	mov	r6,	r12	;
    6d66:	b0 12 62 91 	call	#-28318	;#0x9162
    6d6a:	05 dc       	bis	r12,	r5	;
    6d6c:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    6d70:	0c 46       	mov	r6,	r12	;
    6d72:	b0 12 da 91 	call	#-28198	;#0x91da
    6d76:	06 4c       	mov	r12,	r6	;
    6d78:	0c 4a       	mov	r10,	r12	;
    6d7a:	b0 12 62 91 	call	#-28318	;#0x9162
    6d7e:	06 dc       	bis	r12,	r6	;
    6d80:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    6d84:	1a 41 02 00 	mov	2(r1),	r10	;
    6d88:	0a 56       	add	r6,	r10	;
    6d8a:	81 4a 02 00 	mov	r10,	2(r1)	;
    6d8e:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    6d92:	0a 65       	addc	r5,	r10	;
    6d94:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    6d98:	17 e1 02 00 	xor	2(r1),	r7	;
    6d9c:	04 ea       	xor	r10,	r4	;
    6d9e:	0c 47       	mov	r7,	r12	;
    6da0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6da4:	0a 4c       	mov	r12,	r10	;
    6da6:	0c 44       	mov	r4,	r12	;
    6da8:	b0 12 64 91 	call	#-28316	;#0x9164
    6dac:	0a dc       	bis	r12,	r10	;
    6dae:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    6db2:	0c 44       	mov	r4,	r12	;
    6db4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6db8:	05 4c       	mov	r12,	r5	;
    6dba:	0c 47       	mov	r7,	r12	;
    6dbc:	b0 12 64 91 	call	#-28316	;#0x9164
    6dc0:	05 dc       	bis	r12,	r5	;
    6dc2:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    6dc6:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    6dca:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    6dce:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    6dd2:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    6dd6:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    6dda:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    6dde:	0a e5       	xor	r5,	r10	;
    6de0:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    6de4:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    6de8:	1b 41 04 00 	mov	4(r1),	r11	;
    6dec:	0b 5a       	add	r10,	r11	;
    6dee:	81 4b 04 00 	mov	r11,	4(r1)	;
    6df2:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    6df6:	0c 66       	addc	r6,	r12	;
    6df8:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    6dfc:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    6e00:	0d eb       	xor	r11,	r13	;
    6e02:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    6e06:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    6e0a:	07 ec       	xor	r12,	r7	;
    6e0c:	04 4d       	mov	r13,	r4	;
    6e0e:	12 c3       	clrc			
    6e10:	04 10       	rrc	r4		;
    6e12:	12 c3       	clrc			
    6e14:	04 10       	rrc	r4		;
    6e16:	12 c3       	clrc			
    6e18:	04 10       	rrc	r4		;
    6e1a:	12 c3       	clrc			
    6e1c:	04 10       	rrc	r4		;
    6e1e:	0c 47       	mov	r7,	r12	;
    6e20:	b0 12 5a 91 	call	#-28326	;#0x915a
    6e24:	04 dc       	bis	r12,	r4	;
    6e26:	12 c3       	clrc			
    6e28:	07 10       	rrc	r7		;
    6e2a:	12 c3       	clrc			
    6e2c:	07 10       	rrc	r7		;
    6e2e:	12 c3       	clrc			
    6e30:	07 10       	rrc	r7		;
    6e32:	12 c3       	clrc			
    6e34:	07 10       	rrc	r7		;
    6e36:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    6e3a:	b0 12 5a 91 	call	#-28326	;#0x915a
    6e3e:	07 dc       	bis	r12,	r7	;
    6e40:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    6e44:	0e 57       	add	r7,	r14	;
    6e46:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    6e4a:	05 64       	addc	r4,	r5	;
    6e4c:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    6e50:	0a ee       	xor	r14,	r10	;
    6e52:	06 e5       	xor	r5,	r6	;
    6e54:	0c 4a       	mov	r10,	r12	;
    6e56:	b0 12 da 91 	call	#-28198	;#0x91da
    6e5a:	05 4c       	mov	r12,	r5	;
    6e5c:	0c 46       	mov	r6,	r12	;
    6e5e:	b0 12 62 91 	call	#-28318	;#0x9162
    6e62:	05 dc       	bis	r12,	r5	;
    6e64:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    6e68:	0c 46       	mov	r6,	r12	;
    6e6a:	b0 12 da 91 	call	#-28198	;#0x91da
    6e6e:	06 4c       	mov	r12,	r6	;
    6e70:	0c 4a       	mov	r10,	r12	;
    6e72:	b0 12 62 91 	call	#-28318	;#0x9162
    6e76:	06 dc       	bis	r12,	r6	;
    6e78:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    6e7c:	1a 41 04 00 	mov	4(r1),	r10	;
    6e80:	0a 56       	add	r6,	r10	;
    6e82:	81 4a 04 00 	mov	r10,	4(r1)	;
    6e86:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    6e8a:	0a 65       	addc	r5,	r10	;
    6e8c:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    6e90:	17 e1 04 00 	xor	4(r1),	r7	;
    6e94:	04 ea       	xor	r10,	r4	;
    6e96:	0c 47       	mov	r7,	r12	;
    6e98:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6e9c:	0a 4c       	mov	r12,	r10	;
    6e9e:	0c 44       	mov	r4,	r12	;
    6ea0:	b0 12 64 91 	call	#-28316	;#0x9164
    6ea4:	0a dc       	bis	r12,	r10	;
    6ea6:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    6eaa:	0c 44       	mov	r4,	r12	;
    6eac:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6eb0:	05 4c       	mov	r12,	r5	;
    6eb2:	0c 47       	mov	r7,	r12	;
    6eb4:	b0 12 64 91 	call	#-28316	;#0x9164
    6eb8:	05 dc       	bis	r12,	r5	;
    6eba:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    6ebe:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    6ec2:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    6ec6:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    6eca:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    6ece:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    6ed2:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    6ed6:	0a e5       	xor	r5,	r10	;
    6ed8:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    6edc:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    6ee0:	1b 41 06 00 	mov	6(r1),	r11	;
    6ee4:	0b 5a       	add	r10,	r11	;
    6ee6:	81 4b 06 00 	mov	r11,	6(r1)	;
    6eea:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    6eee:	0c 66       	addc	r6,	r12	;
    6ef0:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    6ef4:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    6ef8:	0d eb       	xor	r11,	r13	;
    6efa:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    6efe:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    6f02:	07 ec       	xor	r12,	r7	;
    6f04:	04 4d       	mov	r13,	r4	;
    6f06:	12 c3       	clrc			
    6f08:	04 10       	rrc	r4		;
    6f0a:	12 c3       	clrc			
    6f0c:	04 10       	rrc	r4		;
    6f0e:	12 c3       	clrc			
    6f10:	04 10       	rrc	r4		;
    6f12:	12 c3       	clrc			
    6f14:	04 10       	rrc	r4		;
    6f16:	0c 47       	mov	r7,	r12	;
    6f18:	b0 12 5a 91 	call	#-28326	;#0x915a
    6f1c:	04 dc       	bis	r12,	r4	;
    6f1e:	12 c3       	clrc			
    6f20:	07 10       	rrc	r7		;
    6f22:	12 c3       	clrc			
    6f24:	07 10       	rrc	r7		;
    6f26:	12 c3       	clrc			
    6f28:	07 10       	rrc	r7		;
    6f2a:	12 c3       	clrc			
    6f2c:	07 10       	rrc	r7		;
    6f2e:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    6f32:	b0 12 5a 91 	call	#-28326	;#0x915a
    6f36:	07 dc       	bis	r12,	r7	;
    6f38:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    6f3c:	0e 57       	add	r7,	r14	;
    6f3e:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    6f42:	05 64       	addc	r4,	r5	;
    6f44:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    6f48:	0a ee       	xor	r14,	r10	;
    6f4a:	06 e5       	xor	r5,	r6	;
    6f4c:	0c 4a       	mov	r10,	r12	;
    6f4e:	b0 12 da 91 	call	#-28198	;#0x91da
    6f52:	05 4c       	mov	r12,	r5	;
    6f54:	0c 46       	mov	r6,	r12	;
    6f56:	b0 12 62 91 	call	#-28318	;#0x9162
    6f5a:	05 dc       	bis	r12,	r5	;
    6f5c:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    6f60:	0c 46       	mov	r6,	r12	;
    6f62:	b0 12 da 91 	call	#-28198	;#0x91da
    6f66:	06 4c       	mov	r12,	r6	;
    6f68:	0c 4a       	mov	r10,	r12	;
    6f6a:	b0 12 62 91 	call	#-28318	;#0x9162
    6f6e:	06 dc       	bis	r12,	r6	;
    6f70:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    6f74:	1a 41 06 00 	mov	6(r1),	r10	;
    6f78:	0a 56       	add	r6,	r10	;
    6f7a:	81 4a 06 00 	mov	r10,	6(r1)	;
    6f7e:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    6f82:	0a 65       	addc	r5,	r10	;
    6f84:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    6f88:	17 e1 06 00 	xor	6(r1),	r7	;
    6f8c:	04 ea       	xor	r10,	r4	;
    6f8e:	0c 47       	mov	r7,	r12	;
    6f90:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6f94:	0a 4c       	mov	r12,	r10	;
    6f96:	0c 44       	mov	r4,	r12	;
    6f98:	b0 12 64 91 	call	#-28316	;#0x9164
    6f9c:	0a dc       	bis	r12,	r10	;
    6f9e:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    6fa2:	0c 44       	mov	r4,	r12	;
    6fa4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    6fa8:	05 4c       	mov	r12,	r5	;
    6faa:	0c 47       	mov	r7,	r12	;
    6fac:	b0 12 64 91 	call	#-28316	;#0x9164
    6fb0:	05 dc       	bis	r12,	r5	;
    6fb2:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    6fb6:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    6fba:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    6fbe:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    6fc2:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    6fc6:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    6fca:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    6fce:	0a e5       	xor	r5,	r10	;
    6fd0:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    6fd4:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    6fd8:	1b 41 08 00 	mov	8(r1),	r11	;
    6fdc:	0b 5a       	add	r10,	r11	;
    6fde:	81 4b 08 00 	mov	r11,	8(r1)	;
    6fe2:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    6fe6:	0c 66       	addc	r6,	r12	;
    6fe8:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    6fec:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    6ff0:	0d eb       	xor	r11,	r13	;
    6ff2:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    6ff6:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    6ffa:	07 ec       	xor	r12,	r7	;
    6ffc:	04 4d       	mov	r13,	r4	;
    6ffe:	12 c3       	clrc			
    7000:	04 10       	rrc	r4		;
    7002:	12 c3       	clrc			
    7004:	04 10       	rrc	r4		;
    7006:	12 c3       	clrc			
    7008:	04 10       	rrc	r4		;
    700a:	12 c3       	clrc			
    700c:	04 10       	rrc	r4		;
    700e:	0c 47       	mov	r7,	r12	;
    7010:	b0 12 5a 91 	call	#-28326	;#0x915a
    7014:	04 dc       	bis	r12,	r4	;
    7016:	12 c3       	clrc			
    7018:	07 10       	rrc	r7		;
    701a:	12 c3       	clrc			
    701c:	07 10       	rrc	r7		;
    701e:	12 c3       	clrc			
    7020:	07 10       	rrc	r7		;
    7022:	12 c3       	clrc			
    7024:	07 10       	rrc	r7		;
    7026:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    702a:	b0 12 5a 91 	call	#-28326	;#0x915a
    702e:	07 dc       	bis	r12,	r7	;
    7030:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    7034:	0e 57       	add	r7,	r14	;
    7036:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    703a:	05 64       	addc	r4,	r5	;
    703c:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    7040:	0a ee       	xor	r14,	r10	;
    7042:	06 e5       	xor	r5,	r6	;
    7044:	0c 4a       	mov	r10,	r12	;
    7046:	b0 12 da 91 	call	#-28198	;#0x91da
    704a:	05 4c       	mov	r12,	r5	;
    704c:	0c 46       	mov	r6,	r12	;
    704e:	b0 12 62 91 	call	#-28318	;#0x9162
    7052:	05 dc       	bis	r12,	r5	;
    7054:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    7058:	0c 46       	mov	r6,	r12	;
    705a:	b0 12 da 91 	call	#-28198	;#0x91da
    705e:	06 4c       	mov	r12,	r6	;
    7060:	0c 4a       	mov	r10,	r12	;
    7062:	b0 12 62 91 	call	#-28318	;#0x9162
    7066:	06 dc       	bis	r12,	r6	;
    7068:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    706c:	1a 41 08 00 	mov	8(r1),	r10	;
    7070:	0a 56       	add	r6,	r10	;
    7072:	81 4a 08 00 	mov	r10,	8(r1)	;
    7076:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    707a:	0a 65       	addc	r5,	r10	;
    707c:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    7080:	17 e1 08 00 	xor	8(r1),	r7	;
    7084:	04 ea       	xor	r10,	r4	;
    7086:	0c 47       	mov	r7,	r12	;
    7088:	b0 12 d6 91 	call	#-28202	;#0x91d6
    708c:	0a 4c       	mov	r12,	r10	;
    708e:	0c 44       	mov	r4,	r12	;
    7090:	b0 12 64 91 	call	#-28316	;#0x9164
    7094:	0a dc       	bis	r12,	r10	;
    7096:	0c 44       	mov	r4,	r12	;
    7098:	b0 12 d6 91 	call	#-28202	;#0x91d6
    709c:	06 4c       	mov	r12,	r6	;
    709e:	0c 47       	mov	r7,	r12	;
    70a0:	b0 12 64 91 	call	#-28316	;#0x9164
    70a4:	0c d6       	bis	r6,	r12	;
    70a6:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    70aa:	06 5c       	add	r12,	r6	;
    70ac:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    70b0:	0b 6a       	addc	r10,	r11	;
    70b2:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    70b6:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    70ba:	05 eb       	xor	r11,	r5	;
    70bc:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    70c0:	07 e6       	xor	r6,	r7	;
    70c2:	1d 41 06 00 	mov	6(r1),	r13	;
    70c6:	0d 55       	add	r5,	r13	;
    70c8:	81 4d 06 00 	mov	r13,	6(r1)	;
    70cc:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    70d0:	0e 67       	addc	r7,	r14	;
    70d2:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    70d6:	0c ed       	xor	r13,	r12	;
    70d8:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    70dc:	0a ee       	xor	r14,	r10	;
    70de:	04 4c       	mov	r12,	r4	;
    70e0:	12 c3       	clrc			
    70e2:	04 10       	rrc	r4		;
    70e4:	12 c3       	clrc			
    70e6:	04 10       	rrc	r4		;
    70e8:	12 c3       	clrc			
    70ea:	04 10       	rrc	r4		;
    70ec:	12 c3       	clrc			
    70ee:	04 10       	rrc	r4		;
    70f0:	0c 4a       	mov	r10,	r12	;
    70f2:	b0 12 5a 91 	call	#-28326	;#0x915a
    70f6:	04 dc       	bis	r12,	r4	;
    70f8:	12 c3       	clrc			
    70fa:	0a 10       	rrc	r10		;
    70fc:	12 c3       	clrc			
    70fe:	0a 10       	rrc	r10		;
    7100:	12 c3       	clrc			
    7102:	0a 10       	rrc	r10		;
    7104:	12 c3       	clrc			
    7106:	0a 10       	rrc	r10		;
    7108:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    710c:	b0 12 5a 91 	call	#-28326	;#0x915a
    7110:	0a dc       	bis	r12,	r10	;
    7112:	06 5a       	add	r10,	r6	;
    7114:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    7118:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    711c:	0f 64       	addc	r4,	r15	;
    711e:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    7122:	05 e6       	xor	r6,	r5	;
    7124:	07 ef       	xor	r15,	r7	;
    7126:	0c 45       	mov	r5,	r12	;
    7128:	b0 12 da 91 	call	#-28198	;#0x91da
    712c:	06 4c       	mov	r12,	r6	;
    712e:	0c 47       	mov	r7,	r12	;
    7130:	b0 12 62 91 	call	#-28318	;#0x9162
    7134:	06 dc       	bis	r12,	r6	;
    7136:	81 46 30 00 	mov	r6,	48(r1)	; 0x0030
    713a:	0c 47       	mov	r7,	r12	;
    713c:	b0 12 da 91 	call	#-28198	;#0x91da
    7140:	07 4c       	mov	r12,	r7	;
    7142:	0c 45       	mov	r5,	r12	;
    7144:	b0 12 62 91 	call	#-28318	;#0x9162
    7148:	07 dc       	bis	r12,	r7	;
    714a:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    714e:	1b 41 06 00 	mov	6(r1),	r11	;
    7152:	0b 57       	add	r7,	r11	;
    7154:	81 4b 06 00 	mov	r11,	6(r1)	;
    7158:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    715c:	0c 66       	addc	r6,	r12	;
    715e:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    7162:	0a eb       	xor	r11,	r10	;
    7164:	04 ec       	xor	r12,	r4	;
    7166:	0c 4a       	mov	r10,	r12	;
    7168:	b0 12 d6 91 	call	#-28202	;#0x91d6
    716c:	07 4c       	mov	r12,	r7	;
    716e:	0c 44       	mov	r4,	r12	;
    7170:	b0 12 64 91 	call	#-28316	;#0x9164
    7174:	07 dc       	bis	r12,	r7	;
    7176:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    717a:	0c 44       	mov	r4,	r12	;
    717c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7180:	05 4c       	mov	r12,	r5	;
    7182:	0c 4a       	mov	r10,	r12	;
    7184:	b0 12 64 91 	call	#-28316	;#0x9164
    7188:	05 dc       	bis	r12,	r5	;
    718a:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    718e:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    7192:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    7196:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    719a:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    719e:	15 61 2e 00 	addc	46(r1),	r5	;0x0002e
    71a2:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    71a6:	0a e5       	xor	r5,	r10	;
    71a8:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    71ac:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    71b0:	1b 41 08 00 	mov	8(r1),	r11	;
    71b4:	0b 5a       	add	r10,	r11	;
    71b6:	81 4b 08 00 	mov	r11,	8(r1)	;
    71ba:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    71be:	0c 66       	addc	r6,	r12	;
    71c0:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    71c4:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    71c8:	0d eb       	xor	r11,	r13	;
    71ca:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    71ce:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    71d2:	07 ec       	xor	r12,	r7	;
    71d4:	04 4d       	mov	r13,	r4	;
    71d6:	12 c3       	clrc			
    71d8:	04 10       	rrc	r4		;
    71da:	12 c3       	clrc			
    71dc:	04 10       	rrc	r4		;
    71de:	12 c3       	clrc			
    71e0:	04 10       	rrc	r4		;
    71e2:	12 c3       	clrc			
    71e4:	04 10       	rrc	r4		;
    71e6:	0c 47       	mov	r7,	r12	;
    71e8:	b0 12 5a 91 	call	#-28326	;#0x915a
    71ec:	04 dc       	bis	r12,	r4	;
    71ee:	12 c3       	clrc			
    71f0:	07 10       	rrc	r7		;
    71f2:	12 c3       	clrc			
    71f4:	07 10       	rrc	r7		;
    71f6:	12 c3       	clrc			
    71f8:	07 10       	rrc	r7		;
    71fa:	12 c3       	clrc			
    71fc:	07 10       	rrc	r7		;
    71fe:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    7202:	b0 12 5a 91 	call	#-28326	;#0x915a
    7206:	07 dc       	bis	r12,	r7	;
    7208:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    720c:	0e 57       	add	r7,	r14	;
    720e:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    7212:	05 64       	addc	r4,	r5	;
    7214:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    7218:	0a ee       	xor	r14,	r10	;
    721a:	06 e5       	xor	r5,	r6	;
    721c:	0c 4a       	mov	r10,	r12	;
    721e:	b0 12 da 91 	call	#-28198	;#0x91da
    7222:	05 4c       	mov	r12,	r5	;
    7224:	0c 46       	mov	r6,	r12	;
    7226:	b0 12 62 91 	call	#-28318	;#0x9162
    722a:	05 dc       	bis	r12,	r5	;
    722c:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    7230:	0c 46       	mov	r6,	r12	;
    7232:	b0 12 da 91 	call	#-28198	;#0x91da
    7236:	06 4c       	mov	r12,	r6	;
    7238:	0c 4a       	mov	r10,	r12	;
    723a:	b0 12 62 91 	call	#-28318	;#0x9162
    723e:	06 dc       	bis	r12,	r6	;
    7240:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    7244:	1a 41 08 00 	mov	8(r1),	r10	;
    7248:	0a 56       	add	r6,	r10	;
    724a:	81 4a 08 00 	mov	r10,	8(r1)	;
    724e:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    7252:	0a 65       	addc	r5,	r10	;
    7254:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    7258:	17 e1 08 00 	xor	8(r1),	r7	;
    725c:	04 ea       	xor	r10,	r4	;
    725e:	0c 47       	mov	r7,	r12	;
    7260:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7264:	0a 4c       	mov	r12,	r10	;
    7266:	0c 44       	mov	r4,	r12	;
    7268:	b0 12 64 91 	call	#-28316	;#0x9164
    726c:	0a dc       	bis	r12,	r10	;
    726e:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    7272:	0c 44       	mov	r4,	r12	;
    7274:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7278:	05 4c       	mov	r12,	r5	;
    727a:	0c 47       	mov	r7,	r12	;
    727c:	b0 12 64 91 	call	#-28316	;#0x9164
    7280:	05 dc       	bis	r12,	r5	;
    7282:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    7286:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    728a:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    728e:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    7292:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    7296:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    729a:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    729e:	0a e5       	xor	r5,	r10	;
    72a0:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    72a4:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    72a8:	1b 41 02 00 	mov	2(r1),	r11	;
    72ac:	0b 5a       	add	r10,	r11	;
    72ae:	81 4b 02 00 	mov	r11,	2(r1)	;
    72b2:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    72b6:	0c 66       	addc	r6,	r12	;
    72b8:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    72bc:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    72c0:	0d eb       	xor	r11,	r13	;
    72c2:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    72c6:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    72ca:	07 ec       	xor	r12,	r7	;
    72cc:	04 4d       	mov	r13,	r4	;
    72ce:	12 c3       	clrc			
    72d0:	04 10       	rrc	r4		;
    72d2:	12 c3       	clrc			
    72d4:	04 10       	rrc	r4		;
    72d6:	12 c3       	clrc			
    72d8:	04 10       	rrc	r4		;
    72da:	12 c3       	clrc			
    72dc:	04 10       	rrc	r4		;
    72de:	0c 47       	mov	r7,	r12	;
    72e0:	b0 12 5a 91 	call	#-28326	;#0x915a
    72e4:	04 dc       	bis	r12,	r4	;
    72e6:	12 c3       	clrc			
    72e8:	07 10       	rrc	r7		;
    72ea:	12 c3       	clrc			
    72ec:	07 10       	rrc	r7		;
    72ee:	12 c3       	clrc			
    72f0:	07 10       	rrc	r7		;
    72f2:	12 c3       	clrc			
    72f4:	07 10       	rrc	r7		;
    72f6:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    72fa:	b0 12 5a 91 	call	#-28326	;#0x915a
    72fe:	07 dc       	bis	r12,	r7	;
    7300:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    7304:	0e 57       	add	r7,	r14	;
    7306:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    730a:	05 64       	addc	r4,	r5	;
    730c:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    7310:	0a ee       	xor	r14,	r10	;
    7312:	06 e5       	xor	r5,	r6	;
    7314:	0c 4a       	mov	r10,	r12	;
    7316:	b0 12 da 91 	call	#-28198	;#0x91da
    731a:	05 4c       	mov	r12,	r5	;
    731c:	0c 46       	mov	r6,	r12	;
    731e:	b0 12 62 91 	call	#-28318	;#0x9162
    7322:	05 dc       	bis	r12,	r5	;
    7324:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    7328:	0c 46       	mov	r6,	r12	;
    732a:	b0 12 da 91 	call	#-28198	;#0x91da
    732e:	06 4c       	mov	r12,	r6	;
    7330:	0c 4a       	mov	r10,	r12	;
    7332:	b0 12 62 91 	call	#-28318	;#0x9162
    7336:	06 dc       	bis	r12,	r6	;
    7338:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    733c:	1a 41 02 00 	mov	2(r1),	r10	;
    7340:	0a 56       	add	r6,	r10	;
    7342:	81 4a 02 00 	mov	r10,	2(r1)	;
    7346:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    734a:	0a 65       	addc	r5,	r10	;
    734c:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    7350:	17 e1 02 00 	xor	2(r1),	r7	;
    7354:	04 ea       	xor	r10,	r4	;
    7356:	0c 47       	mov	r7,	r12	;
    7358:	b0 12 d6 91 	call	#-28202	;#0x91d6
    735c:	0a 4c       	mov	r12,	r10	;
    735e:	0c 44       	mov	r4,	r12	;
    7360:	b0 12 64 91 	call	#-28316	;#0x9164
    7364:	0a dc       	bis	r12,	r10	;
    7366:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    736a:	0c 44       	mov	r4,	r12	;
    736c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7370:	05 4c       	mov	r12,	r5	;
    7372:	0c 47       	mov	r7,	r12	;
    7374:	b0 12 64 91 	call	#-28316	;#0x9164
    7378:	05 dc       	bis	r12,	r5	;
    737a:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    737e:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    7382:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    7386:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    738a:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    738e:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    7392:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    7396:	0a e5       	xor	r5,	r10	;
    7398:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    739c:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    73a0:	1b 41 04 00 	mov	4(r1),	r11	;
    73a4:	0b 5a       	add	r10,	r11	;
    73a6:	81 4b 04 00 	mov	r11,	4(r1)	;
    73aa:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    73ae:	0c 66       	addc	r6,	r12	;
    73b0:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    73b4:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    73b8:	0d eb       	xor	r11,	r13	;
    73ba:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    73be:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    73c2:	07 ec       	xor	r12,	r7	;
    73c4:	04 4d       	mov	r13,	r4	;
    73c6:	12 c3       	clrc			
    73c8:	04 10       	rrc	r4		;
    73ca:	12 c3       	clrc			
    73cc:	04 10       	rrc	r4		;
    73ce:	12 c3       	clrc			
    73d0:	04 10       	rrc	r4		;
    73d2:	12 c3       	clrc			
    73d4:	04 10       	rrc	r4		;
    73d6:	0c 47       	mov	r7,	r12	;
    73d8:	b0 12 5a 91 	call	#-28326	;#0x915a
    73dc:	04 dc       	bis	r12,	r4	;
    73de:	12 c3       	clrc			
    73e0:	07 10       	rrc	r7		;
    73e2:	12 c3       	clrc			
    73e4:	07 10       	rrc	r7		;
    73e6:	12 c3       	clrc			
    73e8:	07 10       	rrc	r7		;
    73ea:	12 c3       	clrc			
    73ec:	07 10       	rrc	r7		;
    73ee:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    73f2:	b0 12 5a 91 	call	#-28326	;#0x915a
    73f6:	07 dc       	bis	r12,	r7	;
    73f8:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    73fc:	0e 57       	add	r7,	r14	;
    73fe:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    7402:	05 64       	addc	r4,	r5	;
    7404:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    7408:	0a ee       	xor	r14,	r10	;
    740a:	06 e5       	xor	r5,	r6	;
    740c:	0c 4a       	mov	r10,	r12	;
    740e:	b0 12 da 91 	call	#-28198	;#0x91da
    7412:	05 4c       	mov	r12,	r5	;
    7414:	0c 46       	mov	r6,	r12	;
    7416:	b0 12 62 91 	call	#-28318	;#0x9162
    741a:	05 dc       	bis	r12,	r5	;
    741c:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    7420:	0c 46       	mov	r6,	r12	;
    7422:	b0 12 da 91 	call	#-28198	;#0x91da
    7426:	05 4c       	mov	r12,	r5	;
    7428:	0c 4a       	mov	r10,	r12	;
    742a:	b0 12 62 91 	call	#-28318	;#0x9162
    742e:	05 dc       	bis	r12,	r5	;
    7430:	1a 41 04 00 	mov	4(r1),	r10	;
    7434:	0a 55       	add	r5,	r10	;
    7436:	81 4a 04 00 	mov	r10,	4(r1)	;
    743a:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    743e:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    7442:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    7446:	17 e1 04 00 	xor	4(r1),	r7	;
    744a:	04 ea       	xor	r10,	r4	;
    744c:	0c 47       	mov	r7,	r12	;
    744e:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7452:	0a 4c       	mov	r12,	r10	;
    7454:	0c 44       	mov	r4,	r12	;
    7456:	b0 12 64 91 	call	#-28316	;#0x9164
    745a:	0a dc       	bis	r12,	r10	;
    745c:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    7460:	0c 44       	mov	r4,	r12	;
    7462:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7466:	0a 4c       	mov	r12,	r10	;
    7468:	0c 47       	mov	r7,	r12	;
    746a:	b0 12 64 91 	call	#-28316	;#0x9164
    746e:	0a dc       	bis	r12,	r10	;
    7470:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    7474:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    7478:	16 51 10 00 	add	16(r1),	r6	;0x00010
    747c:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    7480:	1a 61 3c 00 	addc	60(r1),	r10	;0x0003c
    7484:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    7488:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    748c:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    7490:	05 e6       	xor	r6,	r5	;
    7492:	1b 41 02 00 	mov	2(r1),	r11	;
    7496:	0b 5a       	add	r10,	r11	;
    7498:	81 4b 02 00 	mov	r11,	2(r1)	;
    749c:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    74a0:	0c 65       	addc	r5,	r12	;
    74a2:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    74a6:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    74aa:	0d eb       	xor	r11,	r13	;
    74ac:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    74b0:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    74b4:	07 ec       	xor	r12,	r7	;
    74b6:	04 4d       	mov	r13,	r4	;
    74b8:	12 c3       	clrc			
    74ba:	04 10       	rrc	r4		;
    74bc:	12 c3       	clrc			
    74be:	04 10       	rrc	r4		;
    74c0:	12 c3       	clrc			
    74c2:	04 10       	rrc	r4		;
    74c4:	12 c3       	clrc			
    74c6:	04 10       	rrc	r4		;
    74c8:	0c 47       	mov	r7,	r12	;
    74ca:	b0 12 5a 91 	call	#-28326	;#0x915a
    74ce:	04 dc       	bis	r12,	r4	;
    74d0:	12 c3       	clrc			
    74d2:	07 10       	rrc	r7		;
    74d4:	12 c3       	clrc			
    74d6:	07 10       	rrc	r7		;
    74d8:	12 c3       	clrc			
    74da:	07 10       	rrc	r7		;
    74dc:	12 c3       	clrc			
    74de:	07 10       	rrc	r7		;
    74e0:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    74e4:	b0 12 5a 91 	call	#-28326	;#0x915a
    74e8:	07 dc       	bis	r12,	r7	;
    74ea:	06 57       	add	r7,	r6	;
    74ec:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    74f0:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    74f4:	0e 64       	addc	r4,	r14	;
    74f6:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    74fa:	0a e6       	xor	r6,	r10	;
    74fc:	06 4e       	mov	r14,	r6	;
    74fe:	06 e5       	xor	r5,	r6	;
    7500:	0c 4a       	mov	r10,	r12	;
    7502:	b0 12 da 91 	call	#-28198	;#0x91da
    7506:	05 4c       	mov	r12,	r5	;
    7508:	0c 46       	mov	r6,	r12	;
    750a:	b0 12 62 91 	call	#-28318	;#0x9162
    750e:	05 dc       	bis	r12,	r5	;
    7510:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    7514:	0c 46       	mov	r6,	r12	;
    7516:	b0 12 da 91 	call	#-28198	;#0x91da
    751a:	06 4c       	mov	r12,	r6	;
    751c:	0c 4a       	mov	r10,	r12	;
    751e:	b0 12 62 91 	call	#-28318	;#0x9162
    7522:	06 dc       	bis	r12,	r6	;
    7524:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    7528:	1a 41 02 00 	mov	2(r1),	r10	;
    752c:	0a 56       	add	r6,	r10	;
    752e:	81 4a 02 00 	mov	r10,	2(r1)	;
    7532:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    7536:	0a 65       	addc	r5,	r10	;
    7538:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    753c:	17 e1 02 00 	xor	2(r1),	r7	;
    7540:	04 ea       	xor	r10,	r4	;
    7542:	0c 47       	mov	r7,	r12	;
    7544:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7548:	0a 4c       	mov	r12,	r10	;
    754a:	0c 44       	mov	r4,	r12	;
    754c:	b0 12 64 91 	call	#-28316	;#0x9164
    7550:	0a dc       	bis	r12,	r10	;
    7552:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    7556:	0c 44       	mov	r4,	r12	;
    7558:	b0 12 d6 91 	call	#-28202	;#0x91d6
    755c:	05 4c       	mov	r12,	r5	;
    755e:	0c 47       	mov	r7,	r12	;
    7560:	b0 12 64 91 	call	#-28316	;#0x9164
    7564:	05 dc       	bis	r12,	r5	;
    7566:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    756a:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    756e:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    7572:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    7576:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    757a:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    757e:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    7582:	0a e5       	xor	r5,	r10	;
    7584:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    7588:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    758c:	1b 41 04 00 	mov	4(r1),	r11	;
    7590:	0b 5a       	add	r10,	r11	;
    7592:	81 4b 04 00 	mov	r11,	4(r1)	;
    7596:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    759a:	0c 66       	addc	r6,	r12	;
    759c:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    75a0:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    75a4:	0d eb       	xor	r11,	r13	;
    75a6:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    75aa:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    75ae:	07 ec       	xor	r12,	r7	;
    75b0:	04 4d       	mov	r13,	r4	;
    75b2:	12 c3       	clrc			
    75b4:	04 10       	rrc	r4		;
    75b6:	12 c3       	clrc			
    75b8:	04 10       	rrc	r4		;
    75ba:	12 c3       	clrc			
    75bc:	04 10       	rrc	r4		;
    75be:	12 c3       	clrc			
    75c0:	04 10       	rrc	r4		;
    75c2:	0c 47       	mov	r7,	r12	;
    75c4:	b0 12 5a 91 	call	#-28326	;#0x915a
    75c8:	04 dc       	bis	r12,	r4	;
    75ca:	12 c3       	clrc			
    75cc:	07 10       	rrc	r7		;
    75ce:	12 c3       	clrc			
    75d0:	07 10       	rrc	r7		;
    75d2:	12 c3       	clrc			
    75d4:	07 10       	rrc	r7		;
    75d6:	12 c3       	clrc			
    75d8:	07 10       	rrc	r7		;
    75da:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    75de:	b0 12 5a 91 	call	#-28326	;#0x915a
    75e2:	07 dc       	bis	r12,	r7	;
    75e4:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    75e8:	0e 57       	add	r7,	r14	;
    75ea:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    75ee:	05 64       	addc	r4,	r5	;
    75f0:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    75f4:	0a ee       	xor	r14,	r10	;
    75f6:	06 e5       	xor	r5,	r6	;
    75f8:	0c 4a       	mov	r10,	r12	;
    75fa:	b0 12 da 91 	call	#-28198	;#0x91da
    75fe:	05 4c       	mov	r12,	r5	;
    7600:	0c 46       	mov	r6,	r12	;
    7602:	b0 12 62 91 	call	#-28318	;#0x9162
    7606:	05 dc       	bis	r12,	r5	;
    7608:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    760c:	0c 46       	mov	r6,	r12	;
    760e:	b0 12 da 91 	call	#-28198	;#0x91da
    7612:	06 4c       	mov	r12,	r6	;
    7614:	0c 4a       	mov	r10,	r12	;
    7616:	b0 12 62 91 	call	#-28318	;#0x9162
    761a:	06 dc       	bis	r12,	r6	;
    761c:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    7620:	1a 41 04 00 	mov	4(r1),	r10	;
    7624:	0a 56       	add	r6,	r10	;
    7626:	81 4a 04 00 	mov	r10,	4(r1)	;
    762a:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    762e:	0a 65       	addc	r5,	r10	;
    7630:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    7634:	17 e1 04 00 	xor	4(r1),	r7	;
    7638:	04 ea       	xor	r10,	r4	;
    763a:	0c 47       	mov	r7,	r12	;
    763c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7640:	0a 4c       	mov	r12,	r10	;
    7642:	0c 44       	mov	r4,	r12	;
    7644:	b0 12 64 91 	call	#-28316	;#0x9164
    7648:	0a dc       	bis	r12,	r10	;
    764a:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    764e:	0c 44       	mov	r4,	r12	;
    7650:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7654:	05 4c       	mov	r12,	r5	;
    7656:	0c 47       	mov	r7,	r12	;
    7658:	b0 12 64 91 	call	#-28316	;#0x9164
    765c:	05 dc       	bis	r12,	r5	;
    765e:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    7662:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    7666:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    766a:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    766e:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    7672:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    7676:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    767a:	0a e5       	xor	r5,	r10	;
    767c:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    7680:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    7684:	1b 41 06 00 	mov	6(r1),	r11	;
    7688:	0b 5a       	add	r10,	r11	;
    768a:	81 4b 06 00 	mov	r11,	6(r1)	;
    768e:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    7692:	0c 66       	addc	r6,	r12	;
    7694:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    7698:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    769c:	0d eb       	xor	r11,	r13	;
    769e:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    76a2:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    76a6:	07 ec       	xor	r12,	r7	;
    76a8:	04 4d       	mov	r13,	r4	;
    76aa:	12 c3       	clrc			
    76ac:	04 10       	rrc	r4		;
    76ae:	12 c3       	clrc			
    76b0:	04 10       	rrc	r4		;
    76b2:	12 c3       	clrc			
    76b4:	04 10       	rrc	r4		;
    76b6:	12 c3       	clrc			
    76b8:	04 10       	rrc	r4		;
    76ba:	0c 47       	mov	r7,	r12	;
    76bc:	b0 12 5a 91 	call	#-28326	;#0x915a
    76c0:	04 dc       	bis	r12,	r4	;
    76c2:	12 c3       	clrc			
    76c4:	07 10       	rrc	r7		;
    76c6:	12 c3       	clrc			
    76c8:	07 10       	rrc	r7		;
    76ca:	12 c3       	clrc			
    76cc:	07 10       	rrc	r7		;
    76ce:	12 c3       	clrc			
    76d0:	07 10       	rrc	r7		;
    76d2:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    76d6:	b0 12 5a 91 	call	#-28326	;#0x915a
    76da:	07 dc       	bis	r12,	r7	;
    76dc:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    76e0:	0e 57       	add	r7,	r14	;
    76e2:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    76e6:	05 64       	addc	r4,	r5	;
    76e8:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    76ec:	0a ee       	xor	r14,	r10	;
    76ee:	06 e5       	xor	r5,	r6	;
    76f0:	0c 4a       	mov	r10,	r12	;
    76f2:	b0 12 da 91 	call	#-28198	;#0x91da
    76f6:	05 4c       	mov	r12,	r5	;
    76f8:	0c 46       	mov	r6,	r12	;
    76fa:	b0 12 62 91 	call	#-28318	;#0x9162
    76fe:	05 dc       	bis	r12,	r5	;
    7700:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    7704:	0c 46       	mov	r6,	r12	;
    7706:	b0 12 da 91 	call	#-28198	;#0x91da
    770a:	06 4c       	mov	r12,	r6	;
    770c:	0c 4a       	mov	r10,	r12	;
    770e:	b0 12 62 91 	call	#-28318	;#0x9162
    7712:	06 dc       	bis	r12,	r6	;
    7714:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    7718:	1a 41 06 00 	mov	6(r1),	r10	;
    771c:	0a 56       	add	r6,	r10	;
    771e:	81 4a 06 00 	mov	r10,	6(r1)	;
    7722:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    7726:	0a 65       	addc	r5,	r10	;
    7728:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    772c:	17 e1 06 00 	xor	6(r1),	r7	;
    7730:	04 ea       	xor	r10,	r4	;
    7732:	0c 47       	mov	r7,	r12	;
    7734:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7738:	0a 4c       	mov	r12,	r10	;
    773a:	0c 44       	mov	r4,	r12	;
    773c:	b0 12 64 91 	call	#-28316	;#0x9164
    7740:	0a dc       	bis	r12,	r10	;
    7742:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    7746:	0c 44       	mov	r4,	r12	;
    7748:	b0 12 d6 91 	call	#-28202	;#0x91d6
    774c:	05 4c       	mov	r12,	r5	;
    774e:	0c 47       	mov	r7,	r12	;
    7750:	b0 12 64 91 	call	#-28316	;#0x9164
    7754:	05 dc       	bis	r12,	r5	;
    7756:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    775a:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    775e:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    7762:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    7766:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    776a:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    776e:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    7772:	0a e5       	xor	r5,	r10	;
    7774:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    7778:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    777c:	1b 41 08 00 	mov	8(r1),	r11	;
    7780:	0b 5a       	add	r10,	r11	;
    7782:	81 4b 08 00 	mov	r11,	8(r1)	;
    7786:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    778a:	0c 66       	addc	r6,	r12	;
    778c:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    7790:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    7794:	0d eb       	xor	r11,	r13	;
    7796:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    779a:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    779e:	07 ec       	xor	r12,	r7	;
    77a0:	04 4d       	mov	r13,	r4	;
    77a2:	12 c3       	clrc			
    77a4:	04 10       	rrc	r4		;
    77a6:	12 c3       	clrc			
    77a8:	04 10       	rrc	r4		;
    77aa:	12 c3       	clrc			
    77ac:	04 10       	rrc	r4		;
    77ae:	12 c3       	clrc			
    77b0:	04 10       	rrc	r4		;
    77b2:	0c 47       	mov	r7,	r12	;
    77b4:	b0 12 5a 91 	call	#-28326	;#0x915a
    77b8:	04 dc       	bis	r12,	r4	;
    77ba:	12 c3       	clrc			
    77bc:	07 10       	rrc	r7		;
    77be:	12 c3       	clrc			
    77c0:	07 10       	rrc	r7		;
    77c2:	12 c3       	clrc			
    77c4:	07 10       	rrc	r7		;
    77c6:	12 c3       	clrc			
    77c8:	07 10       	rrc	r7		;
    77ca:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    77ce:	b0 12 5a 91 	call	#-28326	;#0x915a
    77d2:	07 dc       	bis	r12,	r7	;
    77d4:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    77d8:	0e 57       	add	r7,	r14	;
    77da:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    77de:	05 64       	addc	r4,	r5	;
    77e0:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    77e4:	0a ee       	xor	r14,	r10	;
    77e6:	06 e5       	xor	r5,	r6	;
    77e8:	0c 4a       	mov	r10,	r12	;
    77ea:	b0 12 da 91 	call	#-28198	;#0x91da
    77ee:	05 4c       	mov	r12,	r5	;
    77f0:	0c 46       	mov	r6,	r12	;
    77f2:	b0 12 62 91 	call	#-28318	;#0x9162
    77f6:	05 dc       	bis	r12,	r5	;
    77f8:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    77fc:	0c 46       	mov	r6,	r12	;
    77fe:	b0 12 da 91 	call	#-28198	;#0x91da
    7802:	06 4c       	mov	r12,	r6	;
    7804:	0c 4a       	mov	r10,	r12	;
    7806:	b0 12 62 91 	call	#-28318	;#0x9162
    780a:	06 dc       	bis	r12,	r6	;
    780c:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    7810:	1a 41 08 00 	mov	8(r1),	r10	;
    7814:	0a 56       	add	r6,	r10	;
    7816:	81 4a 08 00 	mov	r10,	8(r1)	;
    781a:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    781e:	0a 65       	addc	r5,	r10	;
    7820:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    7824:	17 e1 08 00 	xor	8(r1),	r7	;
    7828:	04 ea       	xor	r10,	r4	;
    782a:	0c 47       	mov	r7,	r12	;
    782c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7830:	0a 4c       	mov	r12,	r10	;
    7832:	0c 44       	mov	r4,	r12	;
    7834:	b0 12 64 91 	call	#-28316	;#0x9164
    7838:	0a dc       	bis	r12,	r10	;
    783a:	0c 44       	mov	r4,	r12	;
    783c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7840:	06 4c       	mov	r12,	r6	;
    7842:	0c 47       	mov	r7,	r12	;
    7844:	b0 12 64 91 	call	#-28316	;#0x9164
    7848:	0c d6       	bis	r6,	r12	;
    784a:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    784e:	06 5c       	add	r12,	r6	;
    7850:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    7854:	0b 6a       	addc	r10,	r11	;
    7856:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    785a:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    785e:	05 eb       	xor	r11,	r5	;
    7860:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    7864:	07 e6       	xor	r6,	r7	;
    7866:	1d 41 06 00 	mov	6(r1),	r13	;
    786a:	0d 55       	add	r5,	r13	;
    786c:	81 4d 06 00 	mov	r13,	6(r1)	;
    7870:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    7874:	0e 67       	addc	r7,	r14	;
    7876:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    787a:	0c ed       	xor	r13,	r12	;
    787c:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    7880:	0a ee       	xor	r14,	r10	;
    7882:	04 4c       	mov	r12,	r4	;
    7884:	12 c3       	clrc			
    7886:	04 10       	rrc	r4		;
    7888:	12 c3       	clrc			
    788a:	04 10       	rrc	r4		;
    788c:	12 c3       	clrc			
    788e:	04 10       	rrc	r4		;
    7890:	12 c3       	clrc			
    7892:	04 10       	rrc	r4		;
    7894:	0c 4a       	mov	r10,	r12	;
    7896:	b0 12 5a 91 	call	#-28326	;#0x915a
    789a:	04 dc       	bis	r12,	r4	;
    789c:	12 c3       	clrc			
    789e:	0a 10       	rrc	r10		;
    78a0:	12 c3       	clrc			
    78a2:	0a 10       	rrc	r10		;
    78a4:	12 c3       	clrc			
    78a6:	0a 10       	rrc	r10		;
    78a8:	12 c3       	clrc			
    78aa:	0a 10       	rrc	r10		;
    78ac:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    78b0:	b0 12 5a 91 	call	#-28326	;#0x915a
    78b4:	0a dc       	bis	r12,	r10	;
    78b6:	06 5a       	add	r10,	r6	;
    78b8:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    78bc:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    78c0:	0f 64       	addc	r4,	r15	;
    78c2:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    78c6:	05 e6       	xor	r6,	r5	;
    78c8:	07 ef       	xor	r15,	r7	;
    78ca:	0c 45       	mov	r5,	r12	;
    78cc:	b0 12 da 91 	call	#-28198	;#0x91da
    78d0:	06 4c       	mov	r12,	r6	;
    78d2:	0c 47       	mov	r7,	r12	;
    78d4:	b0 12 62 91 	call	#-28318	;#0x9162
    78d8:	06 dc       	bis	r12,	r6	;
    78da:	81 46 30 00 	mov	r6,	48(r1)	; 0x0030
    78de:	0c 47       	mov	r7,	r12	;
    78e0:	b0 12 da 91 	call	#-28198	;#0x91da
    78e4:	07 4c       	mov	r12,	r7	;
    78e6:	0c 45       	mov	r5,	r12	;
    78e8:	b0 12 62 91 	call	#-28318	;#0x9162
    78ec:	07 dc       	bis	r12,	r7	;
    78ee:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    78f2:	1b 41 06 00 	mov	6(r1),	r11	;
    78f6:	0b 57       	add	r7,	r11	;
    78f8:	81 4b 06 00 	mov	r11,	6(r1)	;
    78fc:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    7900:	0c 66       	addc	r6,	r12	;
    7902:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    7906:	0a eb       	xor	r11,	r10	;
    7908:	04 ec       	xor	r12,	r4	;
    790a:	0c 4a       	mov	r10,	r12	;
    790c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7910:	07 4c       	mov	r12,	r7	;
    7912:	0c 44       	mov	r4,	r12	;
    7914:	b0 12 64 91 	call	#-28316	;#0x9164
    7918:	07 dc       	bis	r12,	r7	;
    791a:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    791e:	0c 44       	mov	r4,	r12	;
    7920:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7924:	05 4c       	mov	r12,	r5	;
    7926:	0c 4a       	mov	r10,	r12	;
    7928:	b0 12 64 91 	call	#-28316	;#0x9164
    792c:	05 dc       	bis	r12,	r5	;
    792e:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    7932:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    7936:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    793a:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    793e:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    7942:	15 61 2e 00 	addc	46(r1),	r5	;0x0002e
    7946:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    794a:	0a e5       	xor	r5,	r10	;
    794c:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    7950:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    7954:	1b 41 08 00 	mov	8(r1),	r11	;
    7958:	0b 5a       	add	r10,	r11	;
    795a:	81 4b 08 00 	mov	r11,	8(r1)	;
    795e:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    7962:	0c 66       	addc	r6,	r12	;
    7964:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    7968:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    796c:	0d eb       	xor	r11,	r13	;
    796e:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    7972:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    7976:	07 ec       	xor	r12,	r7	;
    7978:	04 4d       	mov	r13,	r4	;
    797a:	12 c3       	clrc			
    797c:	04 10       	rrc	r4		;
    797e:	12 c3       	clrc			
    7980:	04 10       	rrc	r4		;
    7982:	12 c3       	clrc			
    7984:	04 10       	rrc	r4		;
    7986:	12 c3       	clrc			
    7988:	04 10       	rrc	r4		;
    798a:	0c 47       	mov	r7,	r12	;
    798c:	b0 12 5a 91 	call	#-28326	;#0x915a
    7990:	04 dc       	bis	r12,	r4	;
    7992:	12 c3       	clrc			
    7994:	07 10       	rrc	r7		;
    7996:	12 c3       	clrc			
    7998:	07 10       	rrc	r7		;
    799a:	12 c3       	clrc			
    799c:	07 10       	rrc	r7		;
    799e:	12 c3       	clrc			
    79a0:	07 10       	rrc	r7		;
    79a2:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    79a6:	b0 12 5a 91 	call	#-28326	;#0x915a
    79aa:	07 dc       	bis	r12,	r7	;
    79ac:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    79b0:	0e 57       	add	r7,	r14	;
    79b2:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    79b6:	05 64       	addc	r4,	r5	;
    79b8:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    79bc:	0a ee       	xor	r14,	r10	;
    79be:	06 e5       	xor	r5,	r6	;
    79c0:	0c 4a       	mov	r10,	r12	;
    79c2:	b0 12 da 91 	call	#-28198	;#0x91da
    79c6:	05 4c       	mov	r12,	r5	;
    79c8:	0c 46       	mov	r6,	r12	;
    79ca:	b0 12 62 91 	call	#-28318	;#0x9162
    79ce:	05 dc       	bis	r12,	r5	;
    79d0:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    79d4:	0c 46       	mov	r6,	r12	;
    79d6:	b0 12 da 91 	call	#-28198	;#0x91da
    79da:	06 4c       	mov	r12,	r6	;
    79dc:	0c 4a       	mov	r10,	r12	;
    79de:	b0 12 62 91 	call	#-28318	;#0x9162
    79e2:	06 dc       	bis	r12,	r6	;
    79e4:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    79e8:	1a 41 08 00 	mov	8(r1),	r10	;
    79ec:	0a 56       	add	r6,	r10	;
    79ee:	81 4a 08 00 	mov	r10,	8(r1)	;
    79f2:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    79f6:	0a 65       	addc	r5,	r10	;
    79f8:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    79fc:	17 e1 08 00 	xor	8(r1),	r7	;
    7a00:	04 ea       	xor	r10,	r4	;
    7a02:	0c 47       	mov	r7,	r12	;
    7a04:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7a08:	0a 4c       	mov	r12,	r10	;
    7a0a:	0c 44       	mov	r4,	r12	;
    7a0c:	b0 12 64 91 	call	#-28316	;#0x9164
    7a10:	0a dc       	bis	r12,	r10	;
    7a12:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    7a16:	0c 44       	mov	r4,	r12	;
    7a18:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7a1c:	05 4c       	mov	r12,	r5	;
    7a1e:	0c 47       	mov	r7,	r12	;
    7a20:	b0 12 64 91 	call	#-28316	;#0x9164
    7a24:	05 dc       	bis	r12,	r5	;
    7a26:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    7a2a:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    7a2e:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    7a32:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    7a36:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    7a3a:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    7a3e:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    7a42:	0a e5       	xor	r5,	r10	;
    7a44:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    7a48:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    7a4c:	1b 41 02 00 	mov	2(r1),	r11	;
    7a50:	0b 5a       	add	r10,	r11	;
    7a52:	81 4b 02 00 	mov	r11,	2(r1)	;
    7a56:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    7a5a:	0c 66       	addc	r6,	r12	;
    7a5c:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    7a60:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    7a64:	0d eb       	xor	r11,	r13	;
    7a66:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    7a6a:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    7a6e:	07 ec       	xor	r12,	r7	;
    7a70:	04 4d       	mov	r13,	r4	;
    7a72:	12 c3       	clrc			
    7a74:	04 10       	rrc	r4		;
    7a76:	12 c3       	clrc			
    7a78:	04 10       	rrc	r4		;
    7a7a:	12 c3       	clrc			
    7a7c:	04 10       	rrc	r4		;
    7a7e:	12 c3       	clrc			
    7a80:	04 10       	rrc	r4		;
    7a82:	0c 47       	mov	r7,	r12	;
    7a84:	b0 12 5a 91 	call	#-28326	;#0x915a
    7a88:	04 dc       	bis	r12,	r4	;
    7a8a:	12 c3       	clrc			
    7a8c:	07 10       	rrc	r7		;
    7a8e:	12 c3       	clrc			
    7a90:	07 10       	rrc	r7		;
    7a92:	12 c3       	clrc			
    7a94:	07 10       	rrc	r7		;
    7a96:	12 c3       	clrc			
    7a98:	07 10       	rrc	r7		;
    7a9a:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    7a9e:	b0 12 5a 91 	call	#-28326	;#0x915a
    7aa2:	07 dc       	bis	r12,	r7	;
    7aa4:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    7aa8:	0e 57       	add	r7,	r14	;
    7aaa:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    7aae:	05 64       	addc	r4,	r5	;
    7ab0:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    7ab4:	0a ee       	xor	r14,	r10	;
    7ab6:	06 e5       	xor	r5,	r6	;
    7ab8:	0c 4a       	mov	r10,	r12	;
    7aba:	b0 12 da 91 	call	#-28198	;#0x91da
    7abe:	05 4c       	mov	r12,	r5	;
    7ac0:	0c 46       	mov	r6,	r12	;
    7ac2:	b0 12 62 91 	call	#-28318	;#0x9162
    7ac6:	05 dc       	bis	r12,	r5	;
    7ac8:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    7acc:	0c 46       	mov	r6,	r12	;
    7ace:	b0 12 da 91 	call	#-28198	;#0x91da
    7ad2:	06 4c       	mov	r12,	r6	;
    7ad4:	0c 4a       	mov	r10,	r12	;
    7ad6:	b0 12 62 91 	call	#-28318	;#0x9162
    7ada:	06 dc       	bis	r12,	r6	;
    7adc:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    7ae0:	1a 41 02 00 	mov	2(r1),	r10	;
    7ae4:	0a 56       	add	r6,	r10	;
    7ae6:	81 4a 02 00 	mov	r10,	2(r1)	;
    7aea:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    7aee:	0a 65       	addc	r5,	r10	;
    7af0:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    7af4:	17 e1 02 00 	xor	2(r1),	r7	;
    7af8:	04 ea       	xor	r10,	r4	;
    7afa:	0c 47       	mov	r7,	r12	;
    7afc:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7b00:	0a 4c       	mov	r12,	r10	;
    7b02:	0c 44       	mov	r4,	r12	;
    7b04:	b0 12 64 91 	call	#-28316	;#0x9164
    7b08:	0a dc       	bis	r12,	r10	;
    7b0a:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    7b0e:	0c 44       	mov	r4,	r12	;
    7b10:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7b14:	05 4c       	mov	r12,	r5	;
    7b16:	0c 47       	mov	r7,	r12	;
    7b18:	b0 12 64 91 	call	#-28316	;#0x9164
    7b1c:	05 dc       	bis	r12,	r5	;
    7b1e:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    7b22:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    7b26:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    7b2a:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    7b2e:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    7b32:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    7b36:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    7b3a:	0a e5       	xor	r5,	r10	;
    7b3c:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    7b40:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    7b44:	1b 41 04 00 	mov	4(r1),	r11	;
    7b48:	0b 5a       	add	r10,	r11	;
    7b4a:	81 4b 04 00 	mov	r11,	4(r1)	;
    7b4e:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    7b52:	0c 66       	addc	r6,	r12	;
    7b54:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    7b58:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    7b5c:	0d eb       	xor	r11,	r13	;
    7b5e:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    7b62:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    7b66:	07 ec       	xor	r12,	r7	;
    7b68:	04 4d       	mov	r13,	r4	;
    7b6a:	12 c3       	clrc			
    7b6c:	04 10       	rrc	r4		;
    7b6e:	12 c3       	clrc			
    7b70:	04 10       	rrc	r4		;
    7b72:	12 c3       	clrc			
    7b74:	04 10       	rrc	r4		;
    7b76:	12 c3       	clrc			
    7b78:	04 10       	rrc	r4		;
    7b7a:	0c 47       	mov	r7,	r12	;
    7b7c:	b0 12 5a 91 	call	#-28326	;#0x915a
    7b80:	04 dc       	bis	r12,	r4	;
    7b82:	12 c3       	clrc			
    7b84:	07 10       	rrc	r7		;
    7b86:	12 c3       	clrc			
    7b88:	07 10       	rrc	r7		;
    7b8a:	12 c3       	clrc			
    7b8c:	07 10       	rrc	r7		;
    7b8e:	12 c3       	clrc			
    7b90:	07 10       	rrc	r7		;
    7b92:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    7b96:	b0 12 5a 91 	call	#-28326	;#0x915a
    7b9a:	07 dc       	bis	r12,	r7	;
    7b9c:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    7ba0:	0e 57       	add	r7,	r14	;
    7ba2:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    7ba6:	05 64       	addc	r4,	r5	;
    7ba8:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    7bac:	0a ee       	xor	r14,	r10	;
    7bae:	06 e5       	xor	r5,	r6	;
    7bb0:	0c 4a       	mov	r10,	r12	;
    7bb2:	b0 12 da 91 	call	#-28198	;#0x91da
    7bb6:	05 4c       	mov	r12,	r5	;
    7bb8:	0c 46       	mov	r6,	r12	;
    7bba:	b0 12 62 91 	call	#-28318	;#0x9162
    7bbe:	05 dc       	bis	r12,	r5	;
    7bc0:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    7bc4:	0c 46       	mov	r6,	r12	;
    7bc6:	b0 12 da 91 	call	#-28198	;#0x91da
    7bca:	05 4c       	mov	r12,	r5	;
    7bcc:	0c 4a       	mov	r10,	r12	;
    7bce:	b0 12 62 91 	call	#-28318	;#0x9162
    7bd2:	05 dc       	bis	r12,	r5	;
    7bd4:	1a 41 04 00 	mov	4(r1),	r10	;
    7bd8:	0a 55       	add	r5,	r10	;
    7bda:	81 4a 04 00 	mov	r10,	4(r1)	;
    7bde:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    7be2:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    7be6:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    7bea:	17 e1 04 00 	xor	4(r1),	r7	;
    7bee:	04 ea       	xor	r10,	r4	;
    7bf0:	0c 47       	mov	r7,	r12	;
    7bf2:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7bf6:	0a 4c       	mov	r12,	r10	;
    7bf8:	0c 44       	mov	r4,	r12	;
    7bfa:	b0 12 64 91 	call	#-28316	;#0x9164
    7bfe:	0a dc       	bis	r12,	r10	;
    7c00:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    7c04:	0c 44       	mov	r4,	r12	;
    7c06:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7c0a:	0a 4c       	mov	r12,	r10	;
    7c0c:	0c 47       	mov	r7,	r12	;
    7c0e:	b0 12 64 91 	call	#-28316	;#0x9164
    7c12:	0a dc       	bis	r12,	r10	;
    7c14:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    7c18:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    7c1c:	16 51 10 00 	add	16(r1),	r6	;0x00010
    7c20:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    7c24:	1a 61 3c 00 	addc	60(r1),	r10	;0x0003c
    7c28:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    7c2c:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    7c30:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    7c34:	05 e6       	xor	r6,	r5	;
    7c36:	1b 41 02 00 	mov	2(r1),	r11	;
    7c3a:	0b 5a       	add	r10,	r11	;
    7c3c:	81 4b 02 00 	mov	r11,	2(r1)	;
    7c40:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    7c44:	0c 65       	addc	r5,	r12	;
    7c46:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    7c4a:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    7c4e:	0d eb       	xor	r11,	r13	;
    7c50:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    7c54:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    7c58:	07 ec       	xor	r12,	r7	;
    7c5a:	04 4d       	mov	r13,	r4	;
    7c5c:	12 c3       	clrc			
    7c5e:	04 10       	rrc	r4		;
    7c60:	12 c3       	clrc			
    7c62:	04 10       	rrc	r4		;
    7c64:	12 c3       	clrc			
    7c66:	04 10       	rrc	r4		;
    7c68:	12 c3       	clrc			
    7c6a:	04 10       	rrc	r4		;
    7c6c:	0c 47       	mov	r7,	r12	;
    7c6e:	b0 12 5a 91 	call	#-28326	;#0x915a
    7c72:	04 dc       	bis	r12,	r4	;
    7c74:	12 c3       	clrc			
    7c76:	07 10       	rrc	r7		;
    7c78:	12 c3       	clrc			
    7c7a:	07 10       	rrc	r7		;
    7c7c:	12 c3       	clrc			
    7c7e:	07 10       	rrc	r7		;
    7c80:	12 c3       	clrc			
    7c82:	07 10       	rrc	r7		;
    7c84:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    7c88:	b0 12 5a 91 	call	#-28326	;#0x915a
    7c8c:	07 dc       	bis	r12,	r7	;
    7c8e:	06 57       	add	r7,	r6	;
    7c90:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    7c94:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    7c98:	0e 64       	addc	r4,	r14	;
    7c9a:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    7c9e:	0a e6       	xor	r6,	r10	;
    7ca0:	06 4e       	mov	r14,	r6	;
    7ca2:	06 e5       	xor	r5,	r6	;
    7ca4:	0c 4a       	mov	r10,	r12	;
    7ca6:	b0 12 da 91 	call	#-28198	;#0x91da
    7caa:	05 4c       	mov	r12,	r5	;
    7cac:	0c 46       	mov	r6,	r12	;
    7cae:	b0 12 62 91 	call	#-28318	;#0x9162
    7cb2:	05 dc       	bis	r12,	r5	;
    7cb4:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    7cb8:	0c 46       	mov	r6,	r12	;
    7cba:	b0 12 da 91 	call	#-28198	;#0x91da
    7cbe:	06 4c       	mov	r12,	r6	;
    7cc0:	0c 4a       	mov	r10,	r12	;
    7cc2:	b0 12 62 91 	call	#-28318	;#0x9162
    7cc6:	06 dc       	bis	r12,	r6	;
    7cc8:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    7ccc:	1a 41 02 00 	mov	2(r1),	r10	;
    7cd0:	0a 56       	add	r6,	r10	;
    7cd2:	81 4a 02 00 	mov	r10,	2(r1)	;
    7cd6:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    7cda:	0a 65       	addc	r5,	r10	;
    7cdc:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    7ce0:	17 e1 02 00 	xor	2(r1),	r7	;
    7ce4:	04 ea       	xor	r10,	r4	;
    7ce6:	0c 47       	mov	r7,	r12	;
    7ce8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7cec:	0a 4c       	mov	r12,	r10	;
    7cee:	0c 44       	mov	r4,	r12	;
    7cf0:	b0 12 64 91 	call	#-28316	;#0x9164
    7cf4:	0a dc       	bis	r12,	r10	;
    7cf6:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    7cfa:	0c 44       	mov	r4,	r12	;
    7cfc:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7d00:	05 4c       	mov	r12,	r5	;
    7d02:	0c 47       	mov	r7,	r12	;
    7d04:	b0 12 64 91 	call	#-28316	;#0x9164
    7d08:	05 dc       	bis	r12,	r5	;
    7d0a:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    7d0e:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    7d12:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    7d16:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    7d1a:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    7d1e:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    7d22:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    7d26:	0a e5       	xor	r5,	r10	;
    7d28:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    7d2c:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    7d30:	1b 41 04 00 	mov	4(r1),	r11	;
    7d34:	0b 5a       	add	r10,	r11	;
    7d36:	81 4b 04 00 	mov	r11,	4(r1)	;
    7d3a:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    7d3e:	0c 66       	addc	r6,	r12	;
    7d40:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    7d44:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    7d48:	0d eb       	xor	r11,	r13	;
    7d4a:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    7d4e:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    7d52:	07 ec       	xor	r12,	r7	;
    7d54:	04 4d       	mov	r13,	r4	;
    7d56:	12 c3       	clrc			
    7d58:	04 10       	rrc	r4		;
    7d5a:	12 c3       	clrc			
    7d5c:	04 10       	rrc	r4		;
    7d5e:	12 c3       	clrc			
    7d60:	04 10       	rrc	r4		;
    7d62:	12 c3       	clrc			
    7d64:	04 10       	rrc	r4		;
    7d66:	0c 47       	mov	r7,	r12	;
    7d68:	b0 12 5a 91 	call	#-28326	;#0x915a
    7d6c:	04 dc       	bis	r12,	r4	;
    7d6e:	12 c3       	clrc			
    7d70:	07 10       	rrc	r7		;
    7d72:	12 c3       	clrc			
    7d74:	07 10       	rrc	r7		;
    7d76:	12 c3       	clrc			
    7d78:	07 10       	rrc	r7		;
    7d7a:	12 c3       	clrc			
    7d7c:	07 10       	rrc	r7		;
    7d7e:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    7d82:	b0 12 5a 91 	call	#-28326	;#0x915a
    7d86:	07 dc       	bis	r12,	r7	;
    7d88:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    7d8c:	0e 57       	add	r7,	r14	;
    7d8e:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    7d92:	05 64       	addc	r4,	r5	;
    7d94:	81 45 2e 00 	mov	r5,	46(r1)	; 0x002e
    7d98:	0a ee       	xor	r14,	r10	;
    7d9a:	06 e5       	xor	r5,	r6	;
    7d9c:	0c 4a       	mov	r10,	r12	;
    7d9e:	b0 12 da 91 	call	#-28198	;#0x91da
    7da2:	05 4c       	mov	r12,	r5	;
    7da4:	0c 46       	mov	r6,	r12	;
    7da6:	b0 12 62 91 	call	#-28318	;#0x9162
    7daa:	05 dc       	bis	r12,	r5	;
    7dac:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    7db0:	0c 46       	mov	r6,	r12	;
    7db2:	b0 12 da 91 	call	#-28198	;#0x91da
    7db6:	06 4c       	mov	r12,	r6	;
    7db8:	0c 4a       	mov	r10,	r12	;
    7dba:	b0 12 62 91 	call	#-28318	;#0x9162
    7dbe:	06 dc       	bis	r12,	r6	;
    7dc0:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    7dc4:	1a 41 04 00 	mov	4(r1),	r10	;
    7dc8:	0a 56       	add	r6,	r10	;
    7dca:	81 4a 04 00 	mov	r10,	4(r1)	;
    7dce:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    7dd2:	0a 65       	addc	r5,	r10	;
    7dd4:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    7dd8:	17 e1 04 00 	xor	4(r1),	r7	;
    7ddc:	04 ea       	xor	r10,	r4	;
    7dde:	0c 47       	mov	r7,	r12	;
    7de0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7de4:	0a 4c       	mov	r12,	r10	;
    7de6:	0c 44       	mov	r4,	r12	;
    7de8:	b0 12 64 91 	call	#-28316	;#0x9164
    7dec:	0a dc       	bis	r12,	r10	;
    7dee:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    7df2:	0c 44       	mov	r4,	r12	;
    7df4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7df8:	05 4c       	mov	r12,	r5	;
    7dfa:	0c 47       	mov	r7,	r12	;
    7dfc:	b0 12 64 91 	call	#-28316	;#0x9164
    7e00:	05 dc       	bis	r12,	r5	;
    7e02:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    7e06:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    7e0a:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    7e0e:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    7e12:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    7e16:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    7e1a:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    7e1e:	0a e5       	xor	r5,	r10	;
    7e20:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    7e24:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    7e28:	1b 41 06 00 	mov	6(r1),	r11	;
    7e2c:	0b 5a       	add	r10,	r11	;
    7e2e:	81 4b 06 00 	mov	r11,	6(r1)	;
    7e32:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    7e36:	0c 66       	addc	r6,	r12	;
    7e38:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    7e3c:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    7e40:	0d eb       	xor	r11,	r13	;
    7e42:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    7e46:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    7e4a:	07 ec       	xor	r12,	r7	;
    7e4c:	04 4d       	mov	r13,	r4	;
    7e4e:	12 c3       	clrc			
    7e50:	04 10       	rrc	r4		;
    7e52:	12 c3       	clrc			
    7e54:	04 10       	rrc	r4		;
    7e56:	12 c3       	clrc			
    7e58:	04 10       	rrc	r4		;
    7e5a:	12 c3       	clrc			
    7e5c:	04 10       	rrc	r4		;
    7e5e:	0c 47       	mov	r7,	r12	;
    7e60:	b0 12 5a 91 	call	#-28326	;#0x915a
    7e64:	04 dc       	bis	r12,	r4	;
    7e66:	12 c3       	clrc			
    7e68:	07 10       	rrc	r7		;
    7e6a:	12 c3       	clrc			
    7e6c:	07 10       	rrc	r7		;
    7e6e:	12 c3       	clrc			
    7e70:	07 10       	rrc	r7		;
    7e72:	12 c3       	clrc			
    7e74:	07 10       	rrc	r7		;
    7e76:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    7e7a:	b0 12 5a 91 	call	#-28326	;#0x915a
    7e7e:	07 dc       	bis	r12,	r7	;
    7e80:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    7e84:	0e 57       	add	r7,	r14	;
    7e86:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    7e8a:	05 64       	addc	r4,	r5	;
    7e8c:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    7e90:	0a ee       	xor	r14,	r10	;
    7e92:	06 e5       	xor	r5,	r6	;
    7e94:	0c 4a       	mov	r10,	r12	;
    7e96:	b0 12 da 91 	call	#-28198	;#0x91da
    7e9a:	05 4c       	mov	r12,	r5	;
    7e9c:	0c 46       	mov	r6,	r12	;
    7e9e:	b0 12 62 91 	call	#-28318	;#0x9162
    7ea2:	05 dc       	bis	r12,	r5	;
    7ea4:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    7ea8:	0c 46       	mov	r6,	r12	;
    7eaa:	b0 12 da 91 	call	#-28198	;#0x91da
    7eae:	06 4c       	mov	r12,	r6	;
    7eb0:	0c 4a       	mov	r10,	r12	;
    7eb2:	b0 12 62 91 	call	#-28318	;#0x9162
    7eb6:	06 dc       	bis	r12,	r6	;
    7eb8:	81 46 22 00 	mov	r6,	34(r1)	; 0x0022
    7ebc:	1a 41 06 00 	mov	6(r1),	r10	;
    7ec0:	0a 56       	add	r6,	r10	;
    7ec2:	81 4a 06 00 	mov	r10,	6(r1)	;
    7ec6:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    7eca:	0a 65       	addc	r5,	r10	;
    7ecc:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    7ed0:	17 e1 06 00 	xor	6(r1),	r7	;
    7ed4:	04 ea       	xor	r10,	r4	;
    7ed6:	0c 47       	mov	r7,	r12	;
    7ed8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7edc:	0a 4c       	mov	r12,	r10	;
    7ede:	0c 44       	mov	r4,	r12	;
    7ee0:	b0 12 64 91 	call	#-28316	;#0x9164
    7ee4:	0a dc       	bis	r12,	r10	;
    7ee6:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    7eea:	0c 44       	mov	r4,	r12	;
    7eec:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7ef0:	05 4c       	mov	r12,	r5	;
    7ef2:	0c 47       	mov	r7,	r12	;
    7ef4:	b0 12 64 91 	call	#-28316	;#0x9164
    7ef8:	05 dc       	bis	r12,	r5	;
    7efa:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    7efe:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    7f02:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    7f06:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    7f0a:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    7f0e:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    7f12:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    7f16:	0a e5       	xor	r5,	r10	;
    7f18:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    7f1c:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    7f20:	1b 41 08 00 	mov	8(r1),	r11	;
    7f24:	0b 5a       	add	r10,	r11	;
    7f26:	81 4b 08 00 	mov	r11,	8(r1)	;
    7f2a:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    7f2e:	0c 66       	addc	r6,	r12	;
    7f30:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    7f34:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    7f38:	0d eb       	xor	r11,	r13	;
    7f3a:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    7f3e:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    7f42:	07 ec       	xor	r12,	r7	;
    7f44:	04 4d       	mov	r13,	r4	;
    7f46:	12 c3       	clrc			
    7f48:	04 10       	rrc	r4		;
    7f4a:	12 c3       	clrc			
    7f4c:	04 10       	rrc	r4		;
    7f4e:	12 c3       	clrc			
    7f50:	04 10       	rrc	r4		;
    7f52:	12 c3       	clrc			
    7f54:	04 10       	rrc	r4		;
    7f56:	0c 47       	mov	r7,	r12	;
    7f58:	b0 12 5a 91 	call	#-28326	;#0x915a
    7f5c:	04 dc       	bis	r12,	r4	;
    7f5e:	12 c3       	clrc			
    7f60:	07 10       	rrc	r7		;
    7f62:	12 c3       	clrc			
    7f64:	07 10       	rrc	r7		;
    7f66:	12 c3       	clrc			
    7f68:	07 10       	rrc	r7		;
    7f6a:	12 c3       	clrc			
    7f6c:	07 10       	rrc	r7		;
    7f6e:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    7f72:	b0 12 5a 91 	call	#-28326	;#0x915a
    7f76:	07 dc       	bis	r12,	r7	;
    7f78:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    7f7c:	0e 57       	add	r7,	r14	;
    7f7e:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    7f82:	05 64       	addc	r4,	r5	;
    7f84:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    7f88:	0a ee       	xor	r14,	r10	;
    7f8a:	06 e5       	xor	r5,	r6	;
    7f8c:	0c 4a       	mov	r10,	r12	;
    7f8e:	b0 12 da 91 	call	#-28198	;#0x91da
    7f92:	05 4c       	mov	r12,	r5	;
    7f94:	0c 46       	mov	r6,	r12	;
    7f96:	b0 12 62 91 	call	#-28318	;#0x9162
    7f9a:	05 dc       	bis	r12,	r5	;
    7f9c:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    7fa0:	0c 46       	mov	r6,	r12	;
    7fa2:	b0 12 da 91 	call	#-28198	;#0x91da
    7fa6:	06 4c       	mov	r12,	r6	;
    7fa8:	0c 4a       	mov	r10,	r12	;
    7faa:	b0 12 62 91 	call	#-28318	;#0x9162
    7fae:	06 dc       	bis	r12,	r6	;
    7fb0:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    7fb4:	1a 41 08 00 	mov	8(r1),	r10	;
    7fb8:	0a 56       	add	r6,	r10	;
    7fba:	81 4a 08 00 	mov	r10,	8(r1)	;
    7fbe:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    7fc2:	0a 65       	addc	r5,	r10	;
    7fc4:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    7fc8:	17 e1 08 00 	xor	8(r1),	r7	;
    7fcc:	04 ea       	xor	r10,	r4	;
    7fce:	0c 47       	mov	r7,	r12	;
    7fd0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7fd4:	0a 4c       	mov	r12,	r10	;
    7fd6:	0c 44       	mov	r4,	r12	;
    7fd8:	b0 12 64 91 	call	#-28316	;#0x9164
    7fdc:	0a dc       	bis	r12,	r10	;
    7fde:	0c 44       	mov	r4,	r12	;
    7fe0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    7fe4:	06 4c       	mov	r12,	r6	;
    7fe6:	0c 47       	mov	r7,	r12	;
    7fe8:	b0 12 64 91 	call	#-28316	;#0x9164
    7fec:	0c d6       	bis	r6,	r12	;
    7fee:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    7ff2:	06 5c       	add	r12,	r6	;
    7ff4:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    7ff8:	0b 6a       	addc	r10,	r11	;
    7ffa:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    7ffe:	15 41 30 00 	mov	48(r1),	r5	;0x00030
    8002:	05 eb       	xor	r11,	r5	;
    8004:	17 41 28 00 	mov	40(r1),	r7	;0x00028
    8008:	07 e6       	xor	r6,	r7	;
    800a:	1d 41 06 00 	mov	6(r1),	r13	;
    800e:	0d 55       	add	r5,	r13	;
    8010:	81 4d 06 00 	mov	r13,	6(r1)	;
    8014:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    8018:	0e 67       	addc	r7,	r14	;
    801a:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    801e:	0c ed       	xor	r13,	r12	;
    8020:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    8024:	0a ee       	xor	r14,	r10	;
    8026:	04 4c       	mov	r12,	r4	;
    8028:	12 c3       	clrc			
    802a:	04 10       	rrc	r4		;
    802c:	12 c3       	clrc			
    802e:	04 10       	rrc	r4		;
    8030:	12 c3       	clrc			
    8032:	04 10       	rrc	r4		;
    8034:	12 c3       	clrc			
    8036:	04 10       	rrc	r4		;
    8038:	0c 4a       	mov	r10,	r12	;
    803a:	b0 12 5a 91 	call	#-28326	;#0x915a
    803e:	04 dc       	bis	r12,	r4	;
    8040:	12 c3       	clrc			
    8042:	0a 10       	rrc	r10		;
    8044:	12 c3       	clrc			
    8046:	0a 10       	rrc	r10		;
    8048:	12 c3       	clrc			
    804a:	0a 10       	rrc	r10		;
    804c:	12 c3       	clrc			
    804e:	0a 10       	rrc	r10		;
    8050:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    8054:	b0 12 5a 91 	call	#-28326	;#0x915a
    8058:	0a dc       	bis	r12,	r10	;
    805a:	06 5a       	add	r10,	r6	;
    805c:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    8060:	1f 41 1e 00 	mov	30(r1),	r15	;0x0001e
    8064:	0f 64       	addc	r4,	r15	;
    8066:	81 4f 1e 00 	mov	r15,	30(r1)	; 0x001e
    806a:	05 e6       	xor	r6,	r5	;
    806c:	07 ef       	xor	r15,	r7	;
    806e:	0c 45       	mov	r5,	r12	;
    8070:	b0 12 da 91 	call	#-28198	;#0x91da
    8074:	06 4c       	mov	r12,	r6	;
    8076:	0c 47       	mov	r7,	r12	;
    8078:	b0 12 62 91 	call	#-28318	;#0x9162
    807c:	06 dc       	bis	r12,	r6	;
    807e:	81 46 30 00 	mov	r6,	48(r1)	; 0x0030
    8082:	0c 47       	mov	r7,	r12	;
    8084:	b0 12 da 91 	call	#-28198	;#0x91da
    8088:	07 4c       	mov	r12,	r7	;
    808a:	0c 45       	mov	r5,	r12	;
    808c:	b0 12 62 91 	call	#-28318	;#0x9162
    8090:	07 dc       	bis	r12,	r7	;
    8092:	81 47 28 00 	mov	r7,	40(r1)	; 0x0028
    8096:	1b 41 06 00 	mov	6(r1),	r11	;
    809a:	0b 57       	add	r7,	r11	;
    809c:	81 4b 06 00 	mov	r11,	6(r1)	;
    80a0:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    80a4:	0c 66       	addc	r6,	r12	;
    80a6:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    80aa:	0a eb       	xor	r11,	r10	;
    80ac:	04 ec       	xor	r12,	r4	;
    80ae:	0c 4a       	mov	r10,	r12	;
    80b0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    80b4:	07 4c       	mov	r12,	r7	;
    80b6:	0c 44       	mov	r4,	r12	;
    80b8:	b0 12 64 91 	call	#-28316	;#0x9164
    80bc:	07 dc       	bis	r12,	r7	;
    80be:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    80c2:	0c 44       	mov	r4,	r12	;
    80c4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    80c8:	05 4c       	mov	r12,	r5	;
    80ca:	0c 4a       	mov	r10,	r12	;
    80cc:	b0 12 64 91 	call	#-28316	;#0x9164
    80d0:	05 dc       	bis	r12,	r5	;
    80d2:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    80d6:	1a 41 10 00 	mov	16(r1),	r10	;0x00010
    80da:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    80de:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    80e2:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    80e6:	15 61 2e 00 	addc	46(r1),	r5	;0x0002e
    80ea:	1a 41 34 00 	mov	52(r1),	r10	;0x00034
    80ee:	0a e5       	xor	r5,	r10	;
    80f0:	16 41 22 00 	mov	34(r1),	r6	;0x00022
    80f4:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    80f8:	1b 41 08 00 	mov	8(r1),	r11	;
    80fc:	0b 5a       	add	r10,	r11	;
    80fe:	81 4b 08 00 	mov	r11,	8(r1)	;
    8102:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    8106:	0c 66       	addc	r6,	r12	;
    8108:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    810c:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    8110:	0d eb       	xor	r11,	r13	;
    8112:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    8116:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    811a:	07 ec       	xor	r12,	r7	;
    811c:	04 4d       	mov	r13,	r4	;
    811e:	12 c3       	clrc			
    8120:	04 10       	rrc	r4		;
    8122:	12 c3       	clrc			
    8124:	04 10       	rrc	r4		;
    8126:	12 c3       	clrc			
    8128:	04 10       	rrc	r4		;
    812a:	12 c3       	clrc			
    812c:	04 10       	rrc	r4		;
    812e:	0c 47       	mov	r7,	r12	;
    8130:	b0 12 5a 91 	call	#-28326	;#0x915a
    8134:	04 dc       	bis	r12,	r4	;
    8136:	12 c3       	clrc			
    8138:	07 10       	rrc	r7		;
    813a:	12 c3       	clrc			
    813c:	07 10       	rrc	r7		;
    813e:	12 c3       	clrc			
    8140:	07 10       	rrc	r7		;
    8142:	12 c3       	clrc			
    8144:	07 10       	rrc	r7		;
    8146:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    814a:	b0 12 5a 91 	call	#-28326	;#0x915a
    814e:	07 dc       	bis	r12,	r7	;
    8150:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    8154:	0e 57       	add	r7,	r14	;
    8156:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    815a:	05 64       	addc	r4,	r5	;
    815c:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    8160:	0a ee       	xor	r14,	r10	;
    8162:	06 e5       	xor	r5,	r6	;
    8164:	0c 4a       	mov	r10,	r12	;
    8166:	b0 12 da 91 	call	#-28198	;#0x91da
    816a:	05 4c       	mov	r12,	r5	;
    816c:	0c 46       	mov	r6,	r12	;
    816e:	b0 12 62 91 	call	#-28318	;#0x9162
    8172:	05 dc       	bis	r12,	r5	;
    8174:	81 45 3c 00 	mov	r5,	60(r1)	; 0x003c
    8178:	0c 46       	mov	r6,	r12	;
    817a:	b0 12 da 91 	call	#-28198	;#0x91da
    817e:	06 4c       	mov	r12,	r6	;
    8180:	0c 4a       	mov	r10,	r12	;
    8182:	b0 12 62 91 	call	#-28318	;#0x9162
    8186:	06 dc       	bis	r12,	r6	;
    8188:	81 46 2e 00 	mov	r6,	46(r1)	; 0x002e
    818c:	1a 41 08 00 	mov	8(r1),	r10	;
    8190:	0a 56       	add	r6,	r10	;
    8192:	81 4a 08 00 	mov	r10,	8(r1)	;
    8196:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    819a:	0a 65       	addc	r5,	r10	;
    819c:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    81a0:	17 e1 08 00 	xor	8(r1),	r7	;
    81a4:	04 ea       	xor	r10,	r4	;
    81a6:	0c 47       	mov	r7,	r12	;
    81a8:	b0 12 d6 91 	call	#-28202	;#0x91d6
    81ac:	0a 4c       	mov	r12,	r10	;
    81ae:	0c 44       	mov	r4,	r12	;
    81b0:	b0 12 64 91 	call	#-28316	;#0x9164
    81b4:	0a dc       	bis	r12,	r10	;
    81b6:	81 4a 22 00 	mov	r10,	34(r1)	; 0x0022
    81ba:	0c 44       	mov	r4,	r12	;
    81bc:	b0 12 d6 91 	call	#-28202	;#0x91d6
    81c0:	05 4c       	mov	r12,	r5	;
    81c2:	0c 47       	mov	r7,	r12	;
    81c4:	b0 12 64 91 	call	#-28316	;#0x9164
    81c8:	05 dc       	bis	r12,	r5	;
    81ca:	81 45 10 00 	mov	r5,	16(r1)	; 0x0010
    81ce:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    81d2:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    81d6:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    81da:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    81de:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    81e2:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    81e6:	0a e5       	xor	r5,	r10	;
    81e8:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    81ec:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    81f0:	1b 41 02 00 	mov	2(r1),	r11	;
    81f4:	0b 5a       	add	r10,	r11	;
    81f6:	81 4b 02 00 	mov	r11,	2(r1)	;
    81fa:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    81fe:	0c 66       	addc	r6,	r12	;
    8200:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    8204:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    8208:	0d eb       	xor	r11,	r13	;
    820a:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    820e:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    8212:	07 ec       	xor	r12,	r7	;
    8214:	04 4d       	mov	r13,	r4	;
    8216:	12 c3       	clrc			
    8218:	04 10       	rrc	r4		;
    821a:	12 c3       	clrc			
    821c:	04 10       	rrc	r4		;
    821e:	12 c3       	clrc			
    8220:	04 10       	rrc	r4		;
    8222:	12 c3       	clrc			
    8224:	04 10       	rrc	r4		;
    8226:	0c 47       	mov	r7,	r12	;
    8228:	b0 12 5a 91 	call	#-28326	;#0x915a
    822c:	04 dc       	bis	r12,	r4	;
    822e:	12 c3       	clrc			
    8230:	07 10       	rrc	r7		;
    8232:	12 c3       	clrc			
    8234:	07 10       	rrc	r7		;
    8236:	12 c3       	clrc			
    8238:	07 10       	rrc	r7		;
    823a:	12 c3       	clrc			
    823c:	07 10       	rrc	r7		;
    823e:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    8242:	b0 12 5a 91 	call	#-28326	;#0x915a
    8246:	07 dc       	bis	r12,	r7	;
    8248:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    824c:	0e 57       	add	r7,	r14	;
    824e:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    8252:	05 64       	addc	r4,	r5	;
    8254:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    8258:	0a ee       	xor	r14,	r10	;
    825a:	06 e5       	xor	r5,	r6	;
    825c:	0c 4a       	mov	r10,	r12	;
    825e:	b0 12 da 91 	call	#-28198	;#0x91da
    8262:	05 4c       	mov	r12,	r5	;
    8264:	0c 46       	mov	r6,	r12	;
    8266:	b0 12 62 91 	call	#-28318	;#0x9162
    826a:	05 dc       	bis	r12,	r5	;
    826c:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    8270:	0c 46       	mov	r6,	r12	;
    8272:	b0 12 da 91 	call	#-28198	;#0x91da
    8276:	06 4c       	mov	r12,	r6	;
    8278:	0c 4a       	mov	r10,	r12	;
    827a:	b0 12 62 91 	call	#-28318	;#0x9162
    827e:	06 dc       	bis	r12,	r6	;
    8280:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    8284:	1a 41 02 00 	mov	2(r1),	r10	;
    8288:	0a 56       	add	r6,	r10	;
    828a:	81 4a 02 00 	mov	r10,	2(r1)	;
    828e:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    8292:	0a 65       	addc	r5,	r10	;
    8294:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    8298:	17 e1 02 00 	xor	2(r1),	r7	;
    829c:	04 ea       	xor	r10,	r4	;
    829e:	0c 47       	mov	r7,	r12	;
    82a0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    82a4:	0a 4c       	mov	r12,	r10	;
    82a6:	0c 44       	mov	r4,	r12	;
    82a8:	b0 12 64 91 	call	#-28316	;#0x9164
    82ac:	0a dc       	bis	r12,	r10	;
    82ae:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    82b2:	0c 44       	mov	r4,	r12	;
    82b4:	b0 12 d6 91 	call	#-28202	;#0x91d6
    82b8:	05 4c       	mov	r12,	r5	;
    82ba:	0c 47       	mov	r7,	r12	;
    82bc:	b0 12 64 91 	call	#-28316	;#0x9164
    82c0:	05 dc       	bis	r12,	r5	;
    82c2:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    82c6:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    82ca:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    82ce:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    82d2:	15 41 3a 00 	mov	58(r1),	r5	;0x0003a
    82d6:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    82da:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    82de:	0a e5       	xor	r5,	r10	;
    82e0:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    82e4:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    82e8:	1b 41 04 00 	mov	4(r1),	r11	;
    82ec:	0b 5a       	add	r10,	r11	;
    82ee:	81 4b 04 00 	mov	r11,	4(r1)	;
    82f2:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    82f6:	0c 66       	addc	r6,	r12	;
    82f8:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    82fc:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    8300:	0d eb       	xor	r11,	r13	;
    8302:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    8306:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    830a:	07 ec       	xor	r12,	r7	;
    830c:	04 4d       	mov	r13,	r4	;
    830e:	12 c3       	clrc			
    8310:	04 10       	rrc	r4		;
    8312:	12 c3       	clrc			
    8314:	04 10       	rrc	r4		;
    8316:	12 c3       	clrc			
    8318:	04 10       	rrc	r4		;
    831a:	12 c3       	clrc			
    831c:	04 10       	rrc	r4		;
    831e:	0c 47       	mov	r7,	r12	;
    8320:	b0 12 5a 91 	call	#-28326	;#0x915a
    8324:	04 dc       	bis	r12,	r4	;
    8326:	12 c3       	clrc			
    8328:	07 10       	rrc	r7		;
    832a:	12 c3       	clrc			
    832c:	07 10       	rrc	r7		;
    832e:	12 c3       	clrc			
    8330:	07 10       	rrc	r7		;
    8332:	12 c3       	clrc			
    8334:	07 10       	rrc	r7		;
    8336:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    833a:	b0 12 5a 91 	call	#-28326	;#0x915a
    833e:	07 dc       	bis	r12,	r7	;
    8340:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    8344:	0e 57       	add	r7,	r14	;
    8346:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    834a:	05 64       	addc	r4,	r5	;
    834c:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    8350:	0a ee       	xor	r14,	r10	;
    8352:	06 e5       	xor	r5,	r6	;
    8354:	0c 4a       	mov	r10,	r12	;
    8356:	b0 12 da 91 	call	#-28198	;#0x91da
    835a:	05 4c       	mov	r12,	r5	;
    835c:	0c 46       	mov	r6,	r12	;
    835e:	b0 12 62 91 	call	#-28318	;#0x9162
    8362:	05 dc       	bis	r12,	r5	;
    8364:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    8368:	0c 46       	mov	r6,	r12	;
    836a:	b0 12 da 91 	call	#-28198	;#0x91da
    836e:	05 4c       	mov	r12,	r5	;
    8370:	0c 4a       	mov	r10,	r12	;
    8372:	b0 12 62 91 	call	#-28318	;#0x9162
    8376:	05 dc       	bis	r12,	r5	;
    8378:	1a 41 04 00 	mov	4(r1),	r10	;
    837c:	0a 55       	add	r5,	r10	;
    837e:	81 4a 04 00 	mov	r10,	4(r1)	;
    8382:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    8386:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    838a:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    838e:	17 e1 04 00 	xor	4(r1),	r7	;
    8392:	04 ea       	xor	r10,	r4	;
    8394:	0c 47       	mov	r7,	r12	;
    8396:	b0 12 d6 91 	call	#-28202	;#0x91d6
    839a:	0a 4c       	mov	r12,	r10	;
    839c:	0c 44       	mov	r4,	r12	;
    839e:	b0 12 64 91 	call	#-28316	;#0x9164
    83a2:	0a dc       	bis	r12,	r10	;
    83a4:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    83a8:	0c 44       	mov	r4,	r12	;
    83aa:	b0 12 d6 91 	call	#-28202	;#0x91d6
    83ae:	0a 4c       	mov	r12,	r10	;
    83b0:	0c 47       	mov	r7,	r12	;
    83b2:	b0 12 64 91 	call	#-28316	;#0x9164
    83b6:	0a dc       	bis	r12,	r10	;
    83b8:	81 4a 12 00 	mov	r10,	18(r1)	; 0x0012
    83bc:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    83c0:	16 51 10 00 	add	16(r1),	r6	;0x00010
    83c4:	1a 41 1e 00 	mov	30(r1),	r10	;0x0001e
    83c8:	1a 61 22 00 	addc	34(r1),	r10	;0x00022
    83cc:	81 4a 1e 00 	mov	r10,	30(r1)	; 0x001e
    83d0:	1a 41 2a 00 	mov	42(r1),	r10	;0x0002a
    83d4:	1a e1 1e 00 	xor	30(r1),	r10	;0x0001e
    83d8:	05 e6       	xor	r6,	r5	;
    83da:	1b 41 02 00 	mov	2(r1),	r11	;
    83de:	0b 5a       	add	r10,	r11	;
    83e0:	81 4b 02 00 	mov	r11,	2(r1)	;
    83e4:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    83e8:	0c 65       	addc	r5,	r12	;
    83ea:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    83ee:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    83f2:	0d eb       	xor	r11,	r13	;
    83f4:	81 4d 10 00 	mov	r13,	16(r1)	; 0x0010
    83f8:	17 41 22 00 	mov	34(r1),	r7	;0x00022
    83fc:	07 ec       	xor	r12,	r7	;
    83fe:	04 4d       	mov	r13,	r4	;
    8400:	12 c3       	clrc			
    8402:	04 10       	rrc	r4		;
    8404:	12 c3       	clrc			
    8406:	04 10       	rrc	r4		;
    8408:	12 c3       	clrc			
    840a:	04 10       	rrc	r4		;
    840c:	12 c3       	clrc			
    840e:	04 10       	rrc	r4		;
    8410:	0c 47       	mov	r7,	r12	;
    8412:	b0 12 5a 91 	call	#-28326	;#0x915a
    8416:	04 dc       	bis	r12,	r4	;
    8418:	12 c3       	clrc			
    841a:	07 10       	rrc	r7		;
    841c:	12 c3       	clrc			
    841e:	07 10       	rrc	r7		;
    8420:	12 c3       	clrc			
    8422:	07 10       	rrc	r7		;
    8424:	12 c3       	clrc			
    8426:	07 10       	rrc	r7		;
    8428:	1c 41 10 00 	mov	16(r1),	r12	;0x00010
    842c:	b0 12 5a 91 	call	#-28326	;#0x915a
    8430:	07 dc       	bis	r12,	r7	;
    8432:	06 57       	add	r7,	r6	;
    8434:	81 46 10 00 	mov	r6,	16(r1)	; 0x0010
    8438:	1e 41 1e 00 	mov	30(r1),	r14	;0x0001e
    843c:	0e 64       	addc	r4,	r14	;
    843e:	81 4e 1e 00 	mov	r14,	30(r1)	; 0x001e
    8442:	0a e6       	xor	r6,	r10	;
    8444:	06 4e       	mov	r14,	r6	;
    8446:	06 e5       	xor	r5,	r6	;
    8448:	0c 4a       	mov	r10,	r12	;
    844a:	b0 12 da 91 	call	#-28198	;#0x91da
    844e:	05 4c       	mov	r12,	r5	;
    8450:	0c 46       	mov	r6,	r12	;
    8452:	b0 12 62 91 	call	#-28318	;#0x9162
    8456:	05 dc       	bis	r12,	r5	;
    8458:	81 45 40 00 	mov	r5,	64(r1)	; 0x0040
    845c:	0c 46       	mov	r6,	r12	;
    845e:	b0 12 da 91 	call	#-28198	;#0x91da
    8462:	06 4c       	mov	r12,	r6	;
    8464:	0c 4a       	mov	r10,	r12	;
    8466:	b0 12 62 91 	call	#-28318	;#0x9162
    846a:	06 dc       	bis	r12,	r6	;
    846c:	81 46 2a 00 	mov	r6,	42(r1)	; 0x002a
    8470:	1a 41 02 00 	mov	2(r1),	r10	;
    8474:	0a 56       	add	r6,	r10	;
    8476:	81 4a 02 00 	mov	r10,	2(r1)	;
    847a:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    847e:	0a 65       	addc	r5,	r10	;
    8480:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    8484:	17 e1 02 00 	xor	2(r1),	r7	;
    8488:	04 ea       	xor	r10,	r4	;
    848a:	0c 47       	mov	r7,	r12	;
    848c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8490:	0a 4c       	mov	r12,	r10	;
    8492:	0c 44       	mov	r4,	r12	;
    8494:	b0 12 64 91 	call	#-28316	;#0x9164
    8498:	0a dc       	bis	r12,	r10	;
    849a:	81 4a 44 00 	mov	r10,	68(r1)	; 0x0044
    849e:	0c 44       	mov	r4,	r12	;
    84a0:	b0 12 d6 91 	call	#-28202	;#0x91d6
    84a4:	05 4c       	mov	r12,	r5	;
    84a6:	0c 47       	mov	r7,	r12	;
    84a8:	b0 12 64 91 	call	#-28316	;#0x9164
    84ac:	05 dc       	bis	r12,	r5	;
    84ae:	81 45 22 00 	mov	r5,	34(r1)	; 0x0022
    84b2:	1a 41 0a 00 	mov	10(r1),	r10	;0x0000a
    84b6:	1a 51 14 00 	add	20(r1),	r10	;0x00014
    84ba:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    84be:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    84c2:	15 61 38 00 	addc	56(r1),	r5	;0x00038
    84c6:	1a 41 30 00 	mov	48(r1),	r10	;0x00030
    84ca:	0a e5       	xor	r5,	r10	;
    84cc:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    84d0:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    84d4:	1b 41 04 00 	mov	4(r1),	r11	;
    84d8:	0b 5a       	add	r10,	r11	;
    84da:	81 4b 04 00 	mov	r11,	4(r1)	;
    84de:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    84e2:	0c 66       	addc	r6,	r12	;
    84e4:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    84e8:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    84ec:	0d eb       	xor	r11,	r13	;
    84ee:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    84f2:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    84f6:	07 ec       	xor	r12,	r7	;
    84f8:	04 4d       	mov	r13,	r4	;
    84fa:	12 c3       	clrc			
    84fc:	04 10       	rrc	r4		;
    84fe:	12 c3       	clrc			
    8500:	04 10       	rrc	r4		;
    8502:	12 c3       	clrc			
    8504:	04 10       	rrc	r4		;
    8506:	12 c3       	clrc			
    8508:	04 10       	rrc	r4		;
    850a:	0c 47       	mov	r7,	r12	;
    850c:	b0 12 5a 91 	call	#-28326	;#0x915a
    8510:	04 dc       	bis	r12,	r4	;
    8512:	12 c3       	clrc			
    8514:	07 10       	rrc	r7		;
    8516:	12 c3       	clrc			
    8518:	07 10       	rrc	r7		;
    851a:	12 c3       	clrc			
    851c:	07 10       	rrc	r7		;
    851e:	12 c3       	clrc			
    8520:	07 10       	rrc	r7		;
    8522:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    8526:	b0 12 5a 91 	call	#-28326	;#0x915a
    852a:	07 dc       	bis	r12,	r7	;
    852c:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    8530:	0e 57       	add	r7,	r14	;
    8532:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    8536:	05 64       	addc	r4,	r5	;
    8538:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    853c:	0a ee       	xor	r14,	r10	;
    853e:	06 e5       	xor	r5,	r6	;
    8540:	0c 4a       	mov	r10,	r12	;
    8542:	b0 12 da 91 	call	#-28198	;#0x91da
    8546:	05 4c       	mov	r12,	r5	;
    8548:	0c 46       	mov	r6,	r12	;
    854a:	b0 12 62 91 	call	#-28318	;#0x9162
    854e:	05 dc       	bis	r12,	r5	;
    8550:	81 45 34 00 	mov	r5,	52(r1)	; 0x0034
    8554:	0c 46       	mov	r6,	r12	;
    8556:	b0 12 da 91 	call	#-28198	;#0x91da
    855a:	06 4c       	mov	r12,	r6	;
    855c:	0c 4a       	mov	r10,	r12	;
    855e:	b0 12 62 91 	call	#-28318	;#0x9162
    8562:	06 dc       	bis	r12,	r6	;
    8564:	81 46 24 00 	mov	r6,	36(r1)	; 0x0024
    8568:	1a 41 04 00 	mov	4(r1),	r10	;
    856c:	0a 56       	add	r6,	r10	;
    856e:	81 4a 04 00 	mov	r10,	4(r1)	;
    8572:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    8576:	0a 65       	addc	r5,	r10	;
    8578:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    857c:	17 e1 04 00 	xor	4(r1),	r7	;
    8580:	04 ea       	xor	r10,	r4	;
    8582:	0c 47       	mov	r7,	r12	;
    8584:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8588:	0a 4c       	mov	r12,	r10	;
    858a:	0c 44       	mov	r4,	r12	;
    858c:	b0 12 64 91 	call	#-28316	;#0x9164
    8590:	0a dc       	bis	r12,	r10	;
    8592:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    8596:	0c 44       	mov	r4,	r12	;
    8598:	b0 12 d6 91 	call	#-28202	;#0x91d6
    859c:	05 4c       	mov	r12,	r5	;
    859e:	0c 47       	mov	r7,	r12	;
    85a0:	b0 12 64 91 	call	#-28316	;#0x9164
    85a4:	05 dc       	bis	r12,	r5	;
    85a6:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    85aa:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c
    85ae:	1a 51 12 00 	add	18(r1),	r10	;0x00012
    85b2:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    85b6:	15 41 32 00 	mov	50(r1),	r5	;0x00032
    85ba:	15 61 3a 00 	addc	58(r1),	r5	;0x0003a
    85be:	1a 41 3c 00 	mov	60(r1),	r10	;0x0003c
    85c2:	0a e5       	xor	r5,	r10	;
    85c4:	16 41 2e 00 	mov	46(r1),	r6	;0x0002e
    85c8:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    85cc:	1b 41 06 00 	mov	6(r1),	r11	;
    85d0:	0b 5a       	add	r10,	r11	;
    85d2:	81 4b 06 00 	mov	r11,	6(r1)	;
    85d6:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    85da:	0c 66       	addc	r6,	r12	;
    85dc:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    85e0:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    85e4:	0d eb       	xor	r11,	r13	;
    85e6:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    85ea:	17 41 3a 00 	mov	58(r1),	r7	;0x0003a
    85ee:	07 ec       	xor	r12,	r7	;
    85f0:	04 4d       	mov	r13,	r4	;
    85f2:	12 c3       	clrc			
    85f4:	04 10       	rrc	r4		;
    85f6:	12 c3       	clrc			
    85f8:	04 10       	rrc	r4		;
    85fa:	12 c3       	clrc			
    85fc:	04 10       	rrc	r4		;
    85fe:	12 c3       	clrc			
    8600:	04 10       	rrc	r4		;
    8602:	0c 47       	mov	r7,	r12	;
    8604:	b0 12 5a 91 	call	#-28326	;#0x915a
    8608:	04 dc       	bis	r12,	r4	;
    860a:	12 c3       	clrc			
    860c:	07 10       	rrc	r7		;
    860e:	12 c3       	clrc			
    8610:	07 10       	rrc	r7		;
    8612:	12 c3       	clrc			
    8614:	07 10       	rrc	r7		;
    8616:	12 c3       	clrc			
    8618:	07 10       	rrc	r7		;
    861a:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    861e:	b0 12 5a 91 	call	#-28326	;#0x915a
    8622:	07 dc       	bis	r12,	r7	;
    8624:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    8628:	0e 57       	add	r7,	r14	;
    862a:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    862e:	05 64       	addc	r4,	r5	;
    8630:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    8634:	0a ee       	xor	r14,	r10	;
    8636:	06 e5       	xor	r5,	r6	;
    8638:	0c 4a       	mov	r10,	r12	;
    863a:	b0 12 da 91 	call	#-28198	;#0x91da
    863e:	05 4c       	mov	r12,	r5	;
    8640:	0c 46       	mov	r6,	r12	;
    8642:	b0 12 62 91 	call	#-28318	;#0x9162
    8646:	05 dc       	bis	r12,	r5	;
    8648:	81 45 3a 00 	mov	r5,	58(r1)	; 0x003a
    864c:	0c 46       	mov	r6,	r12	;
    864e:	b0 12 da 91 	call	#-28198	;#0x91da
    8652:	06 4c       	mov	r12,	r6	;
    8654:	0c 4a       	mov	r10,	r12	;
    8656:	b0 12 62 91 	call	#-28318	;#0x9162
    865a:	06 dc       	bis	r12,	r6	;
    865c:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    8660:	1a 41 06 00 	mov	6(r1),	r10	;
    8664:	0a 56       	add	r6,	r10	;
    8666:	81 4a 06 00 	mov	r10,	6(r1)	;
    866a:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    866e:	0a 65       	addc	r5,	r10	;
    8670:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    8674:	17 e1 06 00 	xor	6(r1),	r7	;
    8678:	04 ea       	xor	r10,	r4	;
    867a:	0c 47       	mov	r7,	r12	;
    867c:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8680:	0a 4c       	mov	r12,	r10	;
    8682:	0c 44       	mov	r4,	r12	;
    8684:	b0 12 64 91 	call	#-28316	;#0x9164
    8688:	0a dc       	bis	r12,	r10	;
    868a:	81 4a 3c 00 	mov	r10,	60(r1)	; 0x003c
    868e:	0c 44       	mov	r4,	r12	;
    8690:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8694:	05 4c       	mov	r12,	r5	;
    8696:	0c 47       	mov	r7,	r12	;
    8698:	b0 12 64 91 	call	#-28316	;#0x9164
    869c:	05 dc       	bis	r12,	r5	;
    869e:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    86a2:	1a 41 20 00 	mov	32(r1),	r10	;0x00020
    86a6:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    86aa:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    86ae:	15 41 3e 00 	mov	62(r1),	r5	;0x0003e
    86b2:	15 61 2c 00 	addc	44(r1),	r5	;0x0002c
    86b6:	1a 41 36 00 	mov	54(r1),	r10	;0x00036
    86ba:	0a e5       	xor	r5,	r10	;
    86bc:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    86c0:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    86c4:	1b 41 08 00 	mov	8(r1),	r11	;
    86c8:	0b 5a       	add	r10,	r11	;
    86ca:	81 4b 08 00 	mov	r11,	8(r1)	;
    86ce:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    86d2:	0c 66       	addc	r6,	r12	;
    86d4:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    86d8:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    86dc:	0d eb       	xor	r11,	r13	;
    86de:	81 4d 20 00 	mov	r13,	32(r1)	; 0x0020
    86e2:	17 41 3e 00 	mov	62(r1),	r7	;0x0003e
    86e6:	07 ec       	xor	r12,	r7	;
    86e8:	04 4d       	mov	r13,	r4	;
    86ea:	12 c3       	clrc			
    86ec:	04 10       	rrc	r4		;
    86ee:	12 c3       	clrc			
    86f0:	04 10       	rrc	r4		;
    86f2:	12 c3       	clrc			
    86f4:	04 10       	rrc	r4		;
    86f6:	12 c3       	clrc			
    86f8:	04 10       	rrc	r4		;
    86fa:	0c 47       	mov	r7,	r12	;
    86fc:	b0 12 5a 91 	call	#-28326	;#0x915a
    8700:	04 dc       	bis	r12,	r4	;
    8702:	12 c3       	clrc			
    8704:	07 10       	rrc	r7		;
    8706:	12 c3       	clrc			
    8708:	07 10       	rrc	r7		;
    870a:	12 c3       	clrc			
    870c:	07 10       	rrc	r7		;
    870e:	12 c3       	clrc			
    8710:	07 10       	rrc	r7		;
    8712:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    8716:	b0 12 5a 91 	call	#-28326	;#0x915a
    871a:	07 dc       	bis	r12,	r7	;
    871c:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    8720:	0e 57       	add	r7,	r14	;
    8722:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    8726:	05 64       	addc	r4,	r5	;
    8728:	81 45 36 00 	mov	r5,	54(r1)	; 0x0036
    872c:	0a ee       	xor	r14,	r10	;
    872e:	06 e5       	xor	r5,	r6	;
    8730:	0c 4a       	mov	r10,	r12	;
    8732:	b0 12 da 91 	call	#-28198	;#0x91da
    8736:	05 4c       	mov	r12,	r5	;
    8738:	0c 46       	mov	r6,	r12	;
    873a:	b0 12 62 91 	call	#-28318	;#0x9162
    873e:	05 dc       	bis	r12,	r5	;
    8740:	81 45 2c 00 	mov	r5,	44(r1)	; 0x002c
    8744:	0c 46       	mov	r6,	r12	;
    8746:	b0 12 da 91 	call	#-28198	;#0x91da
    874a:	06 4c       	mov	r12,	r6	;
    874c:	0c 4a       	mov	r10,	r12	;
    874e:	b0 12 62 91 	call	#-28318	;#0x9162
    8752:	06 dc       	bis	r12,	r6	;
    8754:	81 46 26 00 	mov	r6,	38(r1)	; 0x0026
    8758:	1a 41 08 00 	mov	8(r1),	r10	;
    875c:	0a 56       	add	r6,	r10	;
    875e:	81 4a 08 00 	mov	r10,	8(r1)	;
    8762:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    8766:	0a 65       	addc	r5,	r10	;
    8768:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    876c:	17 e1 08 00 	xor	8(r1),	r7	;
    8770:	04 ea       	xor	r10,	r4	;
    8772:	0c 47       	mov	r7,	r12	;
    8774:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8778:	0a 4c       	mov	r12,	r10	;
    877a:	0c 44       	mov	r4,	r12	;
    877c:	b0 12 64 91 	call	#-28316	;#0x9164
    8780:	0a dc       	bis	r12,	r10	;
    8782:	0c 44       	mov	r4,	r12	;
    8784:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8788:	06 4c       	mov	r12,	r6	;
    878a:	0c 47       	mov	r7,	r12	;
    878c:	b0 12 64 91 	call	#-28316	;#0x9164
    8790:	0c d6       	bis	r6,	r12	;
    8792:	1b 41 10 00 	mov	16(r1),	r11	;0x00010
    8796:	0b 5c       	add	r12,	r11	;
    8798:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010
    879c:	17 41 1e 00 	mov	30(r1),	r7	;0x0001e
    87a0:	07 6a       	addc	r10,	r7	;
    87a2:	15 41 34 00 	mov	52(r1),	r5	;0x00034
    87a6:	05 e7       	xor	r7,	r5	;
    87a8:	16 41 24 00 	mov	36(r1),	r6	;0x00024
    87ac:	06 eb       	xor	r11,	r6	;
    87ae:	1d 41 06 00 	mov	6(r1),	r13	;
    87b2:	0d 55       	add	r5,	r13	;
    87b4:	81 4d 06 00 	mov	r13,	6(r1)	;
    87b8:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    87bc:	0e 66       	addc	r6,	r14	;
    87be:	81 4e 1a 00 	mov	r14,	26(r1)	; 0x001a
    87c2:	0c ed       	xor	r13,	r12	;
    87c4:	81 4c 1e 00 	mov	r12,	30(r1)	; 0x001e
    87c8:	0a ee       	xor	r14,	r10	;
    87ca:	04 4c       	mov	r12,	r4	;
    87cc:	12 c3       	clrc			
    87ce:	04 10       	rrc	r4		;
    87d0:	12 c3       	clrc			
    87d2:	04 10       	rrc	r4		;
    87d4:	12 c3       	clrc			
    87d6:	04 10       	rrc	r4		;
    87d8:	12 c3       	clrc			
    87da:	04 10       	rrc	r4		;
    87dc:	0c 4a       	mov	r10,	r12	;
    87de:	b0 12 5a 91 	call	#-28326	;#0x915a
    87e2:	04 dc       	bis	r12,	r4	;
    87e4:	12 c3       	clrc			
    87e6:	0a 10       	rrc	r10		;
    87e8:	12 c3       	clrc			
    87ea:	0a 10       	rrc	r10		;
    87ec:	12 c3       	clrc			
    87ee:	0a 10       	rrc	r10		;
    87f0:	12 c3       	clrc			
    87f2:	0a 10       	rrc	r10		;
    87f4:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    87f8:	b0 12 5a 91 	call	#-28326	;#0x915a
    87fc:	0a dc       	bis	r12,	r10	;
    87fe:	1f 41 10 00 	mov	16(r1),	r15	;0x00010
    8802:	0f 5a       	add	r10,	r15	;
    8804:	81 4f 10 00 	mov	r15,	16(r1)	; 0x0010
    8808:	07 64       	addc	r4,	r7	;
    880a:	81 47 24 00 	mov	r7,	36(r1)	; 0x0024
    880e:	05 ef       	xor	r15,	r5	;
    8810:	06 e7       	xor	r7,	r6	;
    8812:	0c 45       	mov	r5,	r12	;
    8814:	b0 12 da 91 	call	#-28198	;#0x91da
    8818:	07 4c       	mov	r12,	r7	;
    881a:	0c 46       	mov	r6,	r12	;
    881c:	b0 12 62 91 	call	#-28318	;#0x9162
    8820:	07 dc       	bis	r12,	r7	;
    8822:	81 47 34 00 	mov	r7,	52(r1)	; 0x0034
    8826:	0c 46       	mov	r6,	r12	;
    8828:	b0 12 da 91 	call	#-28198	;#0x91da
    882c:	07 4c       	mov	r12,	r7	;
    882e:	0c 45       	mov	r5,	r12	;
    8830:	b0 12 62 91 	call	#-28318	;#0x9162
    8834:	07 dc       	bis	r12,	r7	;
    8836:	81 47 2e 00 	mov	r7,	46(r1)	; 0x002e
    883a:	1b 41 06 00 	mov	6(r1),	r11	;
    883e:	0b 57       	add	r7,	r11	;
    8840:	81 4b 06 00 	mov	r11,	6(r1)	;
    8844:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    8848:	1c 61 34 00 	addc	52(r1),	r12	;0x00034
    884c:	81 4c 1a 00 	mov	r12,	26(r1)	; 0x001a
    8850:	0a eb       	xor	r11,	r10	;
    8852:	04 ec       	xor	r12,	r4	;
    8854:	0c 4a       	mov	r10,	r12	;
    8856:	b0 12 d6 91 	call	#-28202	;#0x91d6
    885a:	07 4c       	mov	r12,	r7	;
    885c:	0c 44       	mov	r4,	r12	;
    885e:	b0 12 64 91 	call	#-28316	;#0x9164
    8862:	07 dc       	bis	r12,	r7	;
    8864:	81 47 3e 00 	mov	r7,	62(r1)	; 0x003e
    8868:	0c 44       	mov	r4,	r12	;
    886a:	b0 12 d6 91 	call	#-28202	;#0x91d6
    886e:	05 4c       	mov	r12,	r5	;
    8870:	0c 4a       	mov	r10,	r12	;
    8872:	b0 12 64 91 	call	#-28316	;#0x9164
    8876:	05 dc       	bis	r12,	r5	;
    8878:	81 45 20 00 	mov	r5,	32(r1)	; 0x0020
    887c:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    8880:	1a 51 0a 00 	add	10(r1),	r10	;0x0000a
    8884:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    8888:	15 41 44 00 	mov	68(r1),	r5	;0x00044
    888c:	15 61 30 00 	addc	48(r1),	r5	;0x00030
    8890:	1a 41 3a 00 	mov	58(r1),	r10	;0x0003a
    8894:	0a e5       	xor	r5,	r10	;
    8896:	16 41 28 00 	mov	40(r1),	r6	;0x00028
    889a:	16 e1 0a 00 	xor	10(r1),	r6	;0x0000a
    889e:	1b 41 08 00 	mov	8(r1),	r11	;
    88a2:	0b 5a       	add	r10,	r11	;
    88a4:	81 4b 08 00 	mov	r11,	8(r1)	;
    88a8:	1c 41 1c 00 	mov	28(r1),	r12	;0x0001c
    88ac:	0c 66       	addc	r6,	r12	;
    88ae:	81 4c 1c 00 	mov	r12,	28(r1)	; 0x001c
    88b2:	1d 41 22 00 	mov	34(r1),	r13	;0x00022
    88b6:	0d eb       	xor	r11,	r13	;
    88b8:	81 4d 22 00 	mov	r13,	34(r1)	; 0x0022
    88bc:	17 41 44 00 	mov	68(r1),	r7	;0x00044
    88c0:	07 ec       	xor	r12,	r7	;
    88c2:	04 4d       	mov	r13,	r4	;
    88c4:	12 c3       	clrc			
    88c6:	04 10       	rrc	r4		;
    88c8:	12 c3       	clrc			
    88ca:	04 10       	rrc	r4		;
    88cc:	12 c3       	clrc			
    88ce:	04 10       	rrc	r4		;
    88d0:	12 c3       	clrc			
    88d2:	04 10       	rrc	r4		;
    88d4:	0c 47       	mov	r7,	r12	;
    88d6:	b0 12 5a 91 	call	#-28326	;#0x915a
    88da:	04 dc       	bis	r12,	r4	;
    88dc:	12 c3       	clrc			
    88de:	07 10       	rrc	r7		;
    88e0:	12 c3       	clrc			
    88e2:	07 10       	rrc	r7		;
    88e4:	12 c3       	clrc			
    88e6:	07 10       	rrc	r7		;
    88e8:	12 c3       	clrc			
    88ea:	07 10       	rrc	r7		;
    88ec:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    88f0:	b0 12 5a 91 	call	#-28326	;#0x915a
    88f4:	07 dc       	bis	r12,	r7	;
    88f6:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    88fa:	0e 57       	add	r7,	r14	;
    88fc:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a
    8900:	05 64       	addc	r4,	r5	;
    8902:	81 45 22 00 	mov	r5,	34(r1)	; 0x0022
    8906:	0a ee       	xor	r14,	r10	;
    8908:	06 e5       	xor	r5,	r6	;
    890a:	0c 4a       	mov	r10,	r12	;
    890c:	b0 12 da 91 	call	#-28198	;#0x91da
    8910:	05 4c       	mov	r12,	r5	;
    8912:	0c 46       	mov	r6,	r12	;
    8914:	b0 12 62 91 	call	#-28318	;#0x9162
    8918:	05 dc       	bis	r12,	r5	;
    891a:	81 45 30 00 	mov	r5,	48(r1)	; 0x0030
    891e:	0c 46       	mov	r6,	r12	;
    8920:	b0 12 da 91 	call	#-28198	;#0x91da
    8924:	06 4c       	mov	r12,	r6	;
    8926:	0c 4a       	mov	r10,	r12	;
    8928:	b0 12 62 91 	call	#-28318	;#0x9162
    892c:	06 dc       	bis	r12,	r6	;
    892e:	81 46 28 00 	mov	r6,	40(r1)	; 0x0028
    8932:	1a 41 08 00 	mov	8(r1),	r10	;
    8936:	0a 56       	add	r6,	r10	;
    8938:	81 4a 08 00 	mov	r10,	8(r1)	;
    893c:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    8940:	0a 65       	addc	r5,	r10	;
    8942:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    8946:	17 e1 08 00 	xor	8(r1),	r7	;
    894a:	04 ea       	xor	r10,	r4	;
    894c:	0c 47       	mov	r7,	r12	;
    894e:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8952:	0a 4c       	mov	r12,	r10	;
    8954:	0c 44       	mov	r4,	r12	;
    8956:	b0 12 64 91 	call	#-28316	;#0x9164
    895a:	0a dc       	bis	r12,	r10	;
    895c:	81 4a 3a 00 	mov	r10,	58(r1)	; 0x003a
    8960:	0c 44       	mov	r4,	r12	;
    8962:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8966:	05 4c       	mov	r12,	r5	;
    8968:	0c 47       	mov	r7,	r12	;
    896a:	b0 12 64 91 	call	#-28316	;#0x9164
    896e:	05 dc       	bis	r12,	r5	;
    8970:	81 45 1e 00 	mov	r5,	30(r1)	; 0x001e
    8974:	1a 41 14 00 	mov	20(r1),	r10	;0x00014
    8978:	1a 51 0c 00 	add	12(r1),	r10	;0x0000c
    897c:	81 4a 0c 00 	mov	r10,	12(r1)	; 0x000c
    8980:	15 41 38 00 	mov	56(r1),	r5	;0x00038
    8984:	15 61 32 00 	addc	50(r1),	r5	;0x00032
    8988:	1a 41 2c 00 	mov	44(r1),	r10	;0x0002c
    898c:	0a e5       	xor	r5,	r10	;
    898e:	16 41 26 00 	mov	38(r1),	r6	;0x00026
    8992:	16 e1 0c 00 	xor	12(r1),	r6	;0x0000c
    8996:	1b 41 02 00 	mov	2(r1),	r11	;
    899a:	0b 5a       	add	r10,	r11	;
    899c:	81 4b 02 00 	mov	r11,	2(r1)	;
    89a0:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    89a4:	0c 66       	addc	r6,	r12	;
    89a6:	81 4c 16 00 	mov	r12,	22(r1)	; 0x0016
    89aa:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    89ae:	0d eb       	xor	r11,	r13	;
    89b0:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    89b4:	17 41 38 00 	mov	56(r1),	r7	;0x00038
    89b8:	07 ec       	xor	r12,	r7	;
    89ba:	04 4d       	mov	r13,	r4	;
    89bc:	12 c3       	clrc			
    89be:	04 10       	rrc	r4		;
    89c0:	12 c3       	clrc			
    89c2:	04 10       	rrc	r4		;
    89c4:	12 c3       	clrc			
    89c6:	04 10       	rrc	r4		;
    89c8:	12 c3       	clrc			
    89ca:	04 10       	rrc	r4		;
    89cc:	0c 47       	mov	r7,	r12	;
    89ce:	b0 12 5a 91 	call	#-28326	;#0x915a
    89d2:	04 dc       	bis	r12,	r4	;
    89d4:	12 c3       	clrc			
    89d6:	07 10       	rrc	r7		;
    89d8:	12 c3       	clrc			
    89da:	07 10       	rrc	r7		;
    89dc:	12 c3       	clrc			
    89de:	07 10       	rrc	r7		;
    89e0:	12 c3       	clrc			
    89e2:	07 10       	rrc	r7		;
    89e4:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    89e8:	b0 12 5a 91 	call	#-28326	;#0x915a
    89ec:	07 dc       	bis	r12,	r7	;
    89ee:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    89f2:	0e 57       	add	r7,	r14	;
    89f4:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    89f8:	05 64       	addc	r4,	r5	;
    89fa:	81 45 26 00 	mov	r5,	38(r1)	; 0x0026
    89fe:	0a ee       	xor	r14,	r10	;
    8a00:	06 e5       	xor	r5,	r6	;
    8a02:	0c 4a       	mov	r10,	r12	;
    8a04:	b0 12 da 91 	call	#-28198	;#0x91da
    8a08:	05 4c       	mov	r12,	r5	;
    8a0a:	0c 46       	mov	r6,	r12	;
    8a0c:	b0 12 62 91 	call	#-28318	;#0x9162
    8a10:	05 dc       	bis	r12,	r5	;
    8a12:	81 45 32 00 	mov	r5,	50(r1)	; 0x0032
    8a16:	0c 46       	mov	r6,	r12	;
    8a18:	b0 12 da 91 	call	#-28198	;#0x91da
    8a1c:	06 4c       	mov	r12,	r6	;
    8a1e:	0c 4a       	mov	r10,	r12	;
    8a20:	b0 12 62 91 	call	#-28318	;#0x9162
    8a24:	06 dc       	bis	r12,	r6	;
    8a26:	81 46 2c 00 	mov	r6,	44(r1)	; 0x002c
    8a2a:	1a 41 02 00 	mov	2(r1),	r10	;
    8a2e:	0a 56       	add	r6,	r10	;
    8a30:	81 4a 02 00 	mov	r10,	2(r1)	;
    8a34:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    8a38:	0a 65       	addc	r5,	r10	;
    8a3a:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    8a3e:	17 e1 02 00 	xor	2(r1),	r7	;
    8a42:	04 ea       	xor	r10,	r4	;
    8a44:	0c 47       	mov	r7,	r12	;
    8a46:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8a4a:	0a 4c       	mov	r12,	r10	;
    8a4c:	0c 44       	mov	r4,	r12	;
    8a4e:	b0 12 64 91 	call	#-28316	;#0x9164
    8a52:	0a dc       	bis	r12,	r10	;
    8a54:	81 4a 38 00 	mov	r10,	56(r1)	; 0x0038
    8a58:	0c 44       	mov	r4,	r12	;
    8a5a:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8a5e:	05 4c       	mov	r12,	r5	;
    8a60:	0c 47       	mov	r7,	r12	;
    8a62:	b0 12 64 91 	call	#-28316	;#0x9164
    8a66:	05 dc       	bis	r12,	r5	;
    8a68:	81 45 14 00 	mov	r5,	20(r1)	; 0x0014
    8a6c:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    8a70:	1a 51 0e 00 	add	14(r1),	r10	;0x0000e
    8a74:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    8a78:	15 41 3c 00 	mov	60(r1),	r5	;0x0003c
    8a7c:	15 61 36 00 	addc	54(r1),	r5	;0x00036
    8a80:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    8a84:	0a e5       	xor	r5,	r10	;
    8a86:	16 41 2a 00 	mov	42(r1),	r6	;0x0002a
    8a8a:	16 e1 0e 00 	xor	14(r1),	r6	;0x0000e
    8a8e:	1b 41 04 00 	mov	4(r1),	r11	;
    8a92:	0b 5a       	add	r10,	r11	;
    8a94:	81 4b 04 00 	mov	r11,	4(r1)	;
    8a98:	1c 41 18 00 	mov	24(r1),	r12	;0x00018
    8a9c:	0c 66       	addc	r6,	r12	;
    8a9e:	81 4c 18 00 	mov	r12,	24(r1)	; 0x0018
    8aa2:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    8aa6:	0d eb       	xor	r11,	r13	;
    8aa8:	81 4d 12 00 	mov	r13,	18(r1)	; 0x0012
    8aac:	17 41 3c 00 	mov	60(r1),	r7	;0x0003c
    8ab0:	07 ec       	xor	r12,	r7	;
    8ab2:	04 4d       	mov	r13,	r4	;
    8ab4:	12 c3       	clrc			
    8ab6:	04 10       	rrc	r4		;
    8ab8:	12 c3       	clrc			
    8aba:	04 10       	rrc	r4		;
    8abc:	12 c3       	clrc			
    8abe:	04 10       	rrc	r4		;
    8ac0:	12 c3       	clrc			
    8ac2:	04 10       	rrc	r4		;
    8ac4:	0c 47       	mov	r7,	r12	;
    8ac6:	b0 12 5a 91 	call	#-28326	;#0x915a
    8aca:	04 dc       	bis	r12,	r4	;
    8acc:	12 c3       	clrc			
    8ace:	07 10       	rrc	r7		;
    8ad0:	12 c3       	clrc			
    8ad2:	07 10       	rrc	r7		;
    8ad4:	12 c3       	clrc			
    8ad6:	07 10       	rrc	r7		;
    8ad8:	12 c3       	clrc			
    8ada:	07 10       	rrc	r7		;
    8adc:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    8ae0:	b0 12 5a 91 	call	#-28326	;#0x915a
    8ae4:	07 dc       	bis	r12,	r7	;
    8ae6:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    8aea:	0e 57       	add	r7,	r14	;
    8aec:	81 4e 0e 00 	mov	r14,	14(r1)	; 0x000e
    8af0:	05 64       	addc	r4,	r5	;
    8af2:	81 45 2a 00 	mov	r5,	42(r1)	; 0x002a
    8af6:	05 4e       	mov	r14,	r5	;
    8af8:	05 ea       	xor	r10,	r5	;
    8afa:	16 e1 2a 00 	xor	42(r1),	r6	;0x0002a
    8afe:	0c 45       	mov	r5,	r12	;
    8b00:	b0 12 da 91 	call	#-28198	;#0x91da
    8b04:	0a 4c       	mov	r12,	r10	;
    8b06:	0c 46       	mov	r6,	r12	;
    8b08:	b0 12 62 91 	call	#-28318	;#0x9162
    8b0c:	0a dc       	bis	r12,	r10	;
    8b0e:	81 4a 36 00 	mov	r10,	54(r1)	; 0x0036
    8b12:	0c 46       	mov	r6,	r12	;
    8b14:	b0 12 da 91 	call	#-28198	;#0x91da
    8b18:	0a 4c       	mov	r12,	r10	;
    8b1a:	0c 45       	mov	r5,	r12	;
    8b1c:	b0 12 62 91 	call	#-28318	;#0x9162
    8b20:	0a dc       	bis	r12,	r10	;
    8b22:	1f 41 04 00 	mov	4(r1),	r15	;
    8b26:	0f 5a       	add	r10,	r15	;
    8b28:	81 4f 04 00 	mov	r15,	4(r1)	;
    8b2c:	1b 41 18 00 	mov	24(r1),	r11	;0x00018
    8b30:	1b 61 36 00 	addc	54(r1),	r11	;0x00036
    8b34:	81 4b 18 00 	mov	r11,	24(r1)	; 0x0018
    8b38:	07 ef       	xor	r15,	r7	;
    8b3a:	04 eb       	xor	r11,	r4	;
    8b3c:	0c 47       	mov	r7,	r12	;
    8b3e:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8b42:	06 4c       	mov	r12,	r6	;
    8b44:	0c 44       	mov	r4,	r12	;
    8b46:	b0 12 64 91 	call	#-28316	;#0x9164
    8b4a:	06 dc       	bis	r12,	r6	;
    8b4c:	81 46 40 00 	mov	r6,	64(r1)	; 0x0040
    8b50:	0c 44       	mov	r4,	r12	;
    8b52:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8b56:	05 4c       	mov	r12,	r5	;
    8b58:	0c 47       	mov	r7,	r12	;
    8b5a:	b0 12 64 91 	call	#-28316	;#0x9164
    8b5e:	05 dc       	bis	r12,	r5	;
    8b60:	81 45 12 00 	mov	r5,	18(r1)	; 0x0012
    8b64:	16 41 10 00 	mov	16(r1),	r6	;0x00010
    8b68:	16 51 1e 00 	add	30(r1),	r6	;0x0001e
    8b6c:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    8b70:	1c 61 3a 00 	addc	58(r1),	r12	;0x0003a
    8b74:	81 4c 24 00 	mov	r12,	36(r1)	; 0x0024
    8b78:	17 41 36 00 	mov	54(r1),	r7	;0x00036
    8b7c:	07 ec       	xor	r12,	r7	;
    8b7e:	05 4a       	mov	r10,	r5	;
    8b80:	05 e6       	xor	r6,	r5	;
    8b82:	1a 41 02 00 	mov	2(r1),	r10	;
    8b86:	0a 57       	add	r7,	r10	;
    8b88:	81 4a 02 00 	mov	r10,	2(r1)	;
    8b8c:	1a 41 16 00 	mov	22(r1),	r10	;0x00016
    8b90:	0a 65       	addc	r5,	r10	;
    8b92:	81 4a 16 00 	mov	r10,	22(r1)	; 0x0016
    8b96:	1b 41 1e 00 	mov	30(r1),	r11	;0x0001e
    8b9a:	1b e1 02 00 	xor	2(r1),	r11	;
    8b9e:	81 4b 1e 00 	mov	r11,	30(r1)	; 0x001e
    8ba2:	1a 41 3a 00 	mov	58(r1),	r10	;0x0003a
    8ba6:	1a e1 16 00 	xor	22(r1),	r10	;0x00016
    8baa:	04 4b       	mov	r11,	r4	;
    8bac:	12 c3       	clrc			
    8bae:	04 10       	rrc	r4		;
    8bb0:	12 c3       	clrc			
    8bb2:	04 10       	rrc	r4		;
    8bb4:	12 c3       	clrc			
    8bb6:	04 10       	rrc	r4		;
    8bb8:	12 c3       	clrc			
    8bba:	04 10       	rrc	r4		;
    8bbc:	0c 4a       	mov	r10,	r12	;
    8bbe:	b0 12 5a 91 	call	#-28326	;#0x915a
    8bc2:	04 dc       	bis	r12,	r4	;
    8bc4:	12 c3       	clrc			
    8bc6:	0a 10       	rrc	r10		;
    8bc8:	12 c3       	clrc			
    8bca:	0a 10       	rrc	r10		;
    8bcc:	12 c3       	clrc			
    8bce:	0a 10       	rrc	r10		;
    8bd0:	12 c3       	clrc			
    8bd2:	0a 10       	rrc	r10		;
    8bd4:	1c 41 1e 00 	mov	30(r1),	r12	;0x0001e
    8bd8:	b0 12 5a 91 	call	#-28326	;#0x915a
    8bdc:	0a dc       	bis	r12,	r10	;
    8bde:	06 5a       	add	r10,	r6	;
    8be0:	1c 41 24 00 	mov	36(r1),	r12	;0x00024
    8be4:	0c 64       	addc	r4,	r12	;
    8be6:	81 46 56 00 	mov	r6,	86(r1)	; 0x0056
    8bea:	81 4c 58 00 	mov	r12,	88(r1)	; 0x0058
    8bee:	07 e6       	xor	r6,	r7	;
    8bf0:	06 45       	mov	r5,	r6	;
    8bf2:	06 ec       	xor	r12,	r6	;
    8bf4:	0c 47       	mov	r7,	r12	;
    8bf6:	b0 12 da 91 	call	#-28198	;#0x91da
    8bfa:	05 4c       	mov	r12,	r5	;
    8bfc:	0c 46       	mov	r6,	r12	;
    8bfe:	b0 12 62 91 	call	#-28318	;#0x9162
    8c02:	05 dc       	bis	r12,	r5	;
    8c04:	0c 46       	mov	r6,	r12	;
    8c06:	b0 12 da 91 	call	#-28198	;#0x91da
    8c0a:	06 4c       	mov	r12,	r6	;
    8c0c:	0c 47       	mov	r7,	r12	;
    8c0e:	b0 12 62 91 	call	#-28318	;#0x9162
    8c12:	06 dc       	bis	r12,	r6	;
    8c14:	81 46 92 00 	mov	r6,	146(r1)	; 0x0092
    8c18:	81 45 94 00 	mov	r5,	148(r1)	; 0x0094
    8c1c:	16 51 02 00 	add	2(r1),	r6	;
    8c20:	15 61 16 00 	addc	22(r1),	r5	;0x00016
    8c24:	81 46 7e 00 	mov	r6,	126(r1)	; 0x007e
    8c28:	81 45 80 00 	mov	r5,	128(r1)	; 0x0080
    8c2c:	0a e6       	xor	r6,	r10	;
    8c2e:	04 e5       	xor	r5,	r4	;
    8c30:	0c 4a       	mov	r10,	r12	;
    8c32:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8c36:	07 4c       	mov	r12,	r7	;
    8c38:	0c 44       	mov	r4,	r12	;
    8c3a:	b0 12 64 91 	call	#-28316	;#0x9164
    8c3e:	07 dc       	bis	r12,	r7	;
    8c40:	0c 44       	mov	r4,	r12	;
    8c42:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8c46:	06 4c       	mov	r12,	r6	;
    8c48:	0c 4a       	mov	r10,	r12	;
    8c4a:	b0 12 64 91 	call	#-28316	;#0x9164
    8c4e:	06 dc       	bis	r12,	r6	;
    8c50:	81 46 6a 00 	mov	r6,	106(r1)	; 0x006a
    8c54:	81 47 6c 00 	mov	r7,	108(r1)	; 0x006c
    8c58:	16 41 0a 00 	mov	10(r1),	r6	;0x0000a
    8c5c:	16 51 14 00 	add	20(r1),	r6	;0x00014
    8c60:	1a 41 22 00 	mov	34(r1),	r10	;0x00022
    8c64:	1a 61 38 00 	addc	56(r1),	r10	;0x00038
    8c68:	81 4a 22 00 	mov	r10,	34(r1)	; 0x0022
    8c6c:	17 41 34 00 	mov	52(r1),	r7	;0x00034
    8c70:	07 ea       	xor	r10,	r7	;
    8c72:	15 41 2e 00 	mov	46(r1),	r5	;0x0002e
    8c76:	05 e6       	xor	r6,	r5	;
    8c78:	1a 41 04 00 	mov	4(r1),	r10	;
    8c7c:	0a 57       	add	r7,	r10	;
    8c7e:	81 4a 04 00 	mov	r10,	4(r1)	;
    8c82:	1a 41 18 00 	mov	24(r1),	r10	;0x00018
    8c86:	0a 65       	addc	r5,	r10	;
    8c88:	81 4a 18 00 	mov	r10,	24(r1)	; 0x0018
    8c8c:	1b 41 14 00 	mov	20(r1),	r11	;0x00014
    8c90:	1b e1 04 00 	xor	4(r1),	r11	;
    8c94:	81 4b 14 00 	mov	r11,	20(r1)	; 0x0014
    8c98:	1a 41 38 00 	mov	56(r1),	r10	;0x00038
    8c9c:	1a e1 18 00 	xor	24(r1),	r10	;0x00018
    8ca0:	04 4b       	mov	r11,	r4	;
    8ca2:	12 c3       	clrc			
    8ca4:	04 10       	rrc	r4		;
    8ca6:	12 c3       	clrc			
    8ca8:	04 10       	rrc	r4		;
    8caa:	12 c3       	clrc			
    8cac:	04 10       	rrc	r4		;
    8cae:	12 c3       	clrc			
    8cb0:	04 10       	rrc	r4		;
    8cb2:	0c 4a       	mov	r10,	r12	;
    8cb4:	b0 12 5a 91 	call	#-28326	;#0x915a
    8cb8:	04 dc       	bis	r12,	r4	;
    8cba:	12 c3       	clrc			
    8cbc:	0a 10       	rrc	r10		;
    8cbe:	12 c3       	clrc			
    8cc0:	0a 10       	rrc	r10		;
    8cc2:	12 c3       	clrc			
    8cc4:	0a 10       	rrc	r10		;
    8cc6:	12 c3       	clrc			
    8cc8:	0a 10       	rrc	r10		;
    8cca:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    8cce:	b0 12 5a 91 	call	#-28326	;#0x915a
    8cd2:	0a dc       	bis	r12,	r10	;
    8cd4:	06 5a       	add	r10,	r6	;
    8cd6:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    8cda:	0c 64       	addc	r4,	r12	;
    8cdc:	81 46 5a 00 	mov	r6,	90(r1)	; 0x005a
    8ce0:	81 4c 5c 00 	mov	r12,	92(r1)	; 0x005c
    8ce4:	07 e6       	xor	r6,	r7	;
    8ce6:	06 45       	mov	r5,	r6	;
    8ce8:	06 ec       	xor	r12,	r6	;
    8cea:	0c 47       	mov	r7,	r12	;
    8cec:	b0 12 da 91 	call	#-28198	;#0x91da
    8cf0:	05 4c       	mov	r12,	r5	;
    8cf2:	0c 46       	mov	r6,	r12	;
    8cf4:	b0 12 62 91 	call	#-28318	;#0x9162
    8cf8:	05 dc       	bis	r12,	r5	;
    8cfa:	0c 46       	mov	r6,	r12	;
    8cfc:	b0 12 da 91 	call	#-28198	;#0x91da
    8d00:	06 4c       	mov	r12,	r6	;
    8d02:	0c 47       	mov	r7,	r12	;
    8d04:	b0 12 62 91 	call	#-28318	;#0x9162
    8d08:	06 dc       	bis	r12,	r6	;
    8d0a:	81 46 86 00 	mov	r6,	134(r1)	; 0x0086
    8d0e:	81 45 88 00 	mov	r5,	136(r1)	; 0x0088
    8d12:	16 51 04 00 	add	4(r1),	r6	;
    8d16:	15 61 18 00 	addc	24(r1),	r5	;0x00018
    8d1a:	81 46 82 00 	mov	r6,	130(r1)	; 0x0082
    8d1e:	81 45 84 00 	mov	r5,	132(r1)	; 0x0084
    8d22:	0a e6       	xor	r6,	r10	;
    8d24:	04 e5       	xor	r5,	r4	;
    8d26:	0c 4a       	mov	r10,	r12	;
    8d28:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8d2c:	07 4c       	mov	r12,	r7	;
    8d2e:	0c 44       	mov	r4,	r12	;
    8d30:	b0 12 64 91 	call	#-28316	;#0x9164
    8d34:	07 dc       	bis	r12,	r7	;
    8d36:	0c 44       	mov	r4,	r12	;
    8d38:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8d3c:	06 4c       	mov	r12,	r6	;
    8d3e:	0c 4a       	mov	r10,	r12	;
    8d40:	b0 12 64 91 	call	#-28316	;#0x9164
    8d44:	06 dc       	bis	r12,	r6	;
    8d46:	81 46 6e 00 	mov	r6,	110(r1)	; 0x006e
    8d4a:	81 47 70 00 	mov	r7,	112(r1)	; 0x0070
    8d4e:	16 41 0c 00 	mov	12(r1),	r6	;0x0000c
    8d52:	16 51 12 00 	add	18(r1),	r6	;0x00012
    8d56:	1a 41 26 00 	mov	38(r1),	r10	;0x00026
    8d5a:	1a 61 40 00 	addc	64(r1),	r10	;0x00040
    8d5e:	81 4a 26 00 	mov	r10,	38(r1)	; 0x0026
    8d62:	17 41 30 00 	mov	48(r1),	r7	;0x00030
    8d66:	07 ea       	xor	r10,	r7	;
    8d68:	15 41 28 00 	mov	40(r1),	r5	;0x00028
    8d6c:	05 e6       	xor	r6,	r5	;
    8d6e:	1a 41 06 00 	mov	6(r1),	r10	;
    8d72:	0a 57       	add	r7,	r10	;
    8d74:	81 4a 06 00 	mov	r10,	6(r1)	;
    8d78:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    8d7c:	0a 65       	addc	r5,	r10	;
    8d7e:	81 4a 1a 00 	mov	r10,	26(r1)	; 0x001a
    8d82:	1b 41 12 00 	mov	18(r1),	r11	;0x00012
    8d86:	1b e1 06 00 	xor	6(r1),	r11	;
    8d8a:	81 4b 12 00 	mov	r11,	18(r1)	; 0x0012
    8d8e:	1a 41 40 00 	mov	64(r1),	r10	;0x00040
    8d92:	1a e1 1a 00 	xor	26(r1),	r10	;0x0001a
    8d96:	04 4b       	mov	r11,	r4	;
    8d98:	12 c3       	clrc			
    8d9a:	04 10       	rrc	r4		;
    8d9c:	12 c3       	clrc			
    8d9e:	04 10       	rrc	r4		;
    8da0:	12 c3       	clrc			
    8da2:	04 10       	rrc	r4		;
    8da4:	12 c3       	clrc			
    8da6:	04 10       	rrc	r4		;
    8da8:	0c 4a       	mov	r10,	r12	;
    8daa:	b0 12 5a 91 	call	#-28326	;#0x915a
    8dae:	04 dc       	bis	r12,	r4	;
    8db0:	12 c3       	clrc			
    8db2:	0a 10       	rrc	r10		;
    8db4:	12 c3       	clrc			
    8db6:	0a 10       	rrc	r10		;
    8db8:	12 c3       	clrc			
    8dba:	0a 10       	rrc	r10		;
    8dbc:	12 c3       	clrc			
    8dbe:	0a 10       	rrc	r10		;
    8dc0:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    8dc4:	b0 12 5a 91 	call	#-28326	;#0x915a
    8dc8:	0a dc       	bis	r12,	r10	;
    8dca:	06 5a       	add	r10,	r6	;
    8dcc:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    8dd0:	0c 64       	addc	r4,	r12	;
    8dd2:	81 46 5e 00 	mov	r6,	94(r1)	; 0x005e
    8dd6:	81 4c 60 00 	mov	r12,	96(r1)	; 0x0060
    8dda:	07 e6       	xor	r6,	r7	;
    8ddc:	06 45       	mov	r5,	r6	;
    8dde:	06 ec       	xor	r12,	r6	;
    8de0:	0c 47       	mov	r7,	r12	;
    8de2:	b0 12 da 91 	call	#-28198	;#0x91da
    8de6:	05 4c       	mov	r12,	r5	;
    8de8:	0c 46       	mov	r6,	r12	;
    8dea:	b0 12 62 91 	call	#-28318	;#0x9162
    8dee:	05 dc       	bis	r12,	r5	;
    8df0:	0c 46       	mov	r6,	r12	;
    8df2:	b0 12 da 91 	call	#-28198	;#0x91da
    8df6:	06 4c       	mov	r12,	r6	;
    8df8:	0c 47       	mov	r7,	r12	;
    8dfa:	b0 12 62 91 	call	#-28318	;#0x9162
    8dfe:	06 dc       	bis	r12,	r6	;
    8e00:	81 46 8a 00 	mov	r6,	138(r1)	; 0x008a
    8e04:	81 45 8c 00 	mov	r5,	140(r1)	; 0x008c
    8e08:	16 51 06 00 	add	6(r1),	r6	;
    8e0c:	15 61 1a 00 	addc	26(r1),	r5	;0x0001a
    8e10:	81 46 76 00 	mov	r6,	118(r1)	; 0x0076
    8e14:	81 45 78 00 	mov	r5,	120(r1)	; 0x0078
    8e18:	0a e6       	xor	r6,	r10	;
    8e1a:	04 e5       	xor	r5,	r4	;
    8e1c:	0c 4a       	mov	r10,	r12	;
    8e1e:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8e22:	07 4c       	mov	r12,	r7	;
    8e24:	0c 44       	mov	r4,	r12	;
    8e26:	b0 12 64 91 	call	#-28316	;#0x9164
    8e2a:	07 dc       	bis	r12,	r7	;
    8e2c:	0c 44       	mov	r4,	r12	;
    8e2e:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8e32:	06 4c       	mov	r12,	r6	;
    8e34:	0c 4a       	mov	r10,	r12	;
    8e36:	b0 12 64 91 	call	#-28316	;#0x9164
    8e3a:	06 dc       	bis	r12,	r6	;
    8e3c:	81 46 72 00 	mov	r6,	114(r1)	; 0x0072
    8e40:	81 47 74 00 	mov	r7,	116(r1)	; 0x0074
    8e44:	16 41 20 00 	mov	32(r1),	r6	;0x00020
    8e48:	16 51 0e 00 	add	14(r1),	r6	;0x0000e
    8e4c:	1a 41 3e 00 	mov	62(r1),	r10	;0x0003e
    8e50:	1a 61 2a 00 	addc	42(r1),	r10	;0x0002a
    8e54:	81 4a 2a 00 	mov	r10,	42(r1)	; 0x002a
    8e58:	17 41 32 00 	mov	50(r1),	r7	;0x00032
    8e5c:	07 ea       	xor	r10,	r7	;
    8e5e:	15 41 2c 00 	mov	44(r1),	r5	;0x0002c
    8e62:	05 e6       	xor	r6,	r5	;
    8e64:	1a 41 08 00 	mov	8(r1),	r10	;
    8e68:	0a 57       	add	r7,	r10	;
    8e6a:	81 4a 08 00 	mov	r10,	8(r1)	;
    8e6e:	1a 41 1c 00 	mov	28(r1),	r10	;0x0001c
    8e72:	0a 65       	addc	r5,	r10	;
    8e74:	81 4a 1c 00 	mov	r10,	28(r1)	; 0x001c
    8e78:	1b 41 20 00 	mov	32(r1),	r11	;0x00020
    8e7c:	1b e1 08 00 	xor	8(r1),	r11	;
    8e80:	81 4b 20 00 	mov	r11,	32(r1)	; 0x0020
    8e84:	1a 41 3e 00 	mov	62(r1),	r10	;0x0003e
    8e88:	1a e1 1c 00 	xor	28(r1),	r10	;0x0001c
    8e8c:	04 4b       	mov	r11,	r4	;
    8e8e:	12 c3       	clrc			
    8e90:	04 10       	rrc	r4		;
    8e92:	12 c3       	clrc			
    8e94:	04 10       	rrc	r4		;
    8e96:	12 c3       	clrc			
    8e98:	04 10       	rrc	r4		;
    8e9a:	12 c3       	clrc			
    8e9c:	04 10       	rrc	r4		;
    8e9e:	0c 4a       	mov	r10,	r12	;
    8ea0:	b0 12 5a 91 	call	#-28326	;#0x915a
    8ea4:	04 dc       	bis	r12,	r4	;
    8ea6:	12 c3       	clrc			
    8ea8:	0a 10       	rrc	r10		;
    8eaa:	12 c3       	clrc			
    8eac:	0a 10       	rrc	r10		;
    8eae:	12 c3       	clrc			
    8eb0:	0a 10       	rrc	r10		;
    8eb2:	12 c3       	clrc			
    8eb4:	0a 10       	rrc	r10		;
    8eb6:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    8eba:	b0 12 5a 91 	call	#-28326	;#0x915a
    8ebe:	0a dc       	bis	r12,	r10	;
    8ec0:	06 5a       	add	r10,	r6	;
    8ec2:	1c 41 2a 00 	mov	42(r1),	r12	;0x0002a
    8ec6:	0c 64       	addc	r4,	r12	;
    8ec8:	81 46 62 00 	mov	r6,	98(r1)	; 0x0062
    8ecc:	81 4c 64 00 	mov	r12,	100(r1)	; 0x0064
    8ed0:	07 e6       	xor	r6,	r7	;
    8ed2:	06 45       	mov	r5,	r6	;
    8ed4:	06 ec       	xor	r12,	r6	;
    8ed6:	0c 47       	mov	r7,	r12	;
    8ed8:	b0 12 da 91 	call	#-28198	;#0x91da
    8edc:	05 4c       	mov	r12,	r5	;
    8ede:	0c 46       	mov	r6,	r12	;
    8ee0:	b0 12 62 91 	call	#-28318	;#0x9162
    8ee4:	05 dc       	bis	r12,	r5	;
    8ee6:	0c 46       	mov	r6,	r12	;
    8ee8:	b0 12 da 91 	call	#-28198	;#0x91da
    8eec:	06 4c       	mov	r12,	r6	;
    8eee:	0c 47       	mov	r7,	r12	;
    8ef0:	b0 12 62 91 	call	#-28318	;#0x9162
    8ef4:	06 dc       	bis	r12,	r6	;
    8ef6:	81 46 8e 00 	mov	r6,	142(r1)	; 0x008e
    8efa:	81 45 90 00 	mov	r5,	144(r1)	; 0x0090
    8efe:	16 51 08 00 	add	8(r1),	r6	;
    8f02:	15 61 1c 00 	addc	28(r1),	r5	;0x0001c
    8f06:	81 46 7a 00 	mov	r6,	122(r1)	; 0x007a
    8f0a:	81 45 7c 00 	mov	r5,	124(r1)	; 0x007c
    8f0e:	0a e6       	xor	r6,	r10	;
    8f10:	04 e5       	xor	r5,	r4	;
    8f12:	0c 4a       	mov	r10,	r12	;
    8f14:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8f18:	07 4c       	mov	r12,	r7	;
    8f1a:	0c 44       	mov	r4,	r12	;
    8f1c:	b0 12 64 91 	call	#-28316	;#0x9164
    8f20:	07 dc       	bis	r12,	r7	;
    8f22:	0c 44       	mov	r4,	r12	;
    8f24:	b0 12 d6 91 	call	#-28202	;#0x91d6
    8f28:	06 4c       	mov	r12,	r6	;
    8f2a:	0c 4a       	mov	r10,	r12	;
    8f2c:	b0 12 64 91 	call	#-28316	;#0x9164
    8f30:	06 dc       	bis	r12,	r6	;
    8f32:	81 46 66 00 	mov	r6,	102(r1)	; 0x0066
    8f36:	81 47 68 00 	mov	r7,	104(r1)	; 0x0068
    8f3a:	0c 41       	mov	r1,	r12	;
    8f3c:	3c 50 56 00 	add	#86,	r12	;#0x0056
    8f40:	1d 41 4e 00 	mov	78(r1),	r13	;0x0004e

00008f44 <.L16>:
    8f44:	3e 4c       	mov	@r12+,	r14	;
    8f46:	3f 4c       	mov	@r12+,	r15	;
    8f48:	0a 4e       	mov	r14,	r10	;
    8f4a:	0b 4f       	mov	r15,	r11	;
    8f4c:	3a 5d       	add	@r13+,	r10	;
    8f4e:	3b 6d       	addc	@r13+,	r11	;
    8f50:	8c 4a fc ff 	mov	r10,	-4(r12)	; 0xfffc
    8f54:	8c 4b fe ff 	mov	r11,	-2(r12)	; 0xfffe
    8f58:	2c 91       	cmp	@r1,	r12	;
    8f5a:	f4 23       	jnz	$-22     	;abs 0x8f44
    8f5c:	1a 41 42 00 	mov	66(r1),	r10	;0x00042
    8f60:	1c 4a 30 00 	mov	48(r10),r12	;0x00030
    8f64:	1c 53       	inc	r12		;
    8f66:	1d 4a 32 00 	mov	50(r10),r13	;0x00032
    8f6a:	0d 63       	adc	r13		;
    8f6c:	8a 4c 30 00 	mov	r12,	48(r10)	; 0x0030
    8f70:	8a 4d 32 00 	mov	r13,	50(r10)	; 0x0032
    8f74:	0c dd       	bis	r13,	r12	;
    8f76:	0c 93       	cmp	#0,	r12	;r3 As==00
    8f78:	04 20       	jnz	$+10     	;abs 0x8f82
    8f7a:	9a 53 34 00 	inc	52(r10)		;
    8f7e:	8a 63 36 00 	adc	54(r10)		;

00008f82 <.L17>:
    8f82:	b1 50 40 00 	add	#64,	72(r1)	;#0x0040, 0x0048
    8f86:	48 00 
    8f88:	91 91 48 00 	cmp	72(r1),	70(r1)	;0x00048, 0x0046
    8f8c:	46 00 
    8f8e:	02 28       	jnc	$+6      	;abs 0x8f94
    8f90:	30 40 b8 42 	br	#0x42b8		;
    8f94:	91 91 4c 00 	cmp	76(r1),	70(r1)	;0x0004c, 0x0046
    8f98:	46 00 
    8f9a:	02 28       	jnc	$+6      	;abs 0x8fa0
    8f9c:	30 40 b8 42 	br	#0x42b8		;
    8fa0:	1e 41 46 00 	mov	70(r1),	r14	;0x00046
    8fa4:	1e 51 50 00 	add	80(r1),	r14	;0x00050
    8fa8:	1d 41 52 00 	mov	82(r1),	r13	;0x00052
    8fac:	1d 51 46 00 	add	70(r1),	r13	;0x00046
    8fb0:	0c 41       	mov	r1,	r12	;
    8fb2:	3c 50 56 00 	add	#86,	r12	;#0x0056
    8fb6:	1a 41 48 00 	mov	72(r1),	r10	;0x00048
    8fba:	17 41 4a 00 	mov	74(r1),	r7	;0x0004a
    8fbe:	16 41 54 00 	mov	84(r1),	r6	;0x00054

00008fc2 <.L19>:
    8fc2:	7b 4e       	mov.b	@r14+,	r11	;
    8fc4:	7b ec       	xor.b	@r12+,	r11	;
    8fc6:	cd 4b 00 00 	mov.b	r11,	0(r13)	;
    8fca:	1d 53       	inc	r13		;
    8fcc:	0f 4c       	mov	r12,	r15	;
    8fce:	0f 57       	add	r7,	r15	;
    8fd0:	0f 9a       	cmp	r10,	r15	;
    8fd2:	02 28       	jnc	$+6      	;abs 0x8fd8
    8fd4:	30 40 b8 42 	br	#0x42b8		;
    8fd8:	0e 96       	cmp	r6,	r14	;
    8fda:	f3 23       	jnz	$-24     	;abs 0x8fc2
    8fdc:	30 40 b8 42 	br	#0x42b8		;

00008fe0 <.L13>:
    8fe0:	31 50 96 00 	add	#150,	r1	;#0x0096
    8fe4:	34 41       	pop	r4		;
    8fe6:	35 41       	pop	r5		;
    8fe8:	36 41       	pop	r6		;
    8fea:	37 41       	pop	r7		;
    8fec:	3a 41       	pop	r10		;
    8fee:	30 41       	ret			

00008ff0 <benchmark_main>:
    8ff0:	0a 12       	push	r10		;
    8ff2:	07 12       	push	r7		;
    8ff4:	06 12       	push	r6		;
    8ff6:	05 12       	push	r5		;
    8ff8:	31 80 6e 01 	sub	#366,	r1	;#0x016e
    8ffc:	b1 40 00 01 	mov	#256,	14(r1)	;#0x0100, 0x000e
    9000:	0e 00 
    9002:	b1 40 02 03 	mov	#770,	16(r1)	;#0x0302, 0x0010
    9006:	10 00 
    9008:	b1 40 04 05 	mov	#1284,	18(r1)	;#0x0504, 0x0012
    900c:	12 00 
    900e:	b1 40 06 07 	mov	#1798,	20(r1)	;#0x0706, 0x0014
    9012:	14 00 
    9014:	b1 40 08 09 	mov	#2312,	22(r1)	;#0x0908, 0x0016
    9018:	16 00 
    901a:	b1 40 0a 0b 	mov	#2826,	24(r1)	;#0x0b0a, 0x0018
    901e:	18 00 
    9020:	b1 40 0c 0d 	mov	#3340,	26(r1)	;#0x0d0c, 0x001a
    9024:	1a 00 
    9026:	b1 40 0e 0f 	mov	#3854,	28(r1)	;#0x0f0e, 0x001c
    902a:	1c 00 
    902c:	b1 40 10 11 	mov	#4368,	30(r1)	;#0x1110, 0x001e
    9030:	1e 00 
    9032:	b1 40 12 13 	mov	#4882,	32(r1)	;#0x1312, 0x0020
    9036:	20 00 
    9038:	b1 40 14 15 	mov	#5396,	34(r1)	;#0x1514, 0x0022
    903c:	22 00 
    903e:	b1 40 16 17 	mov	#5910,	36(r1)	;#0x1716, 0x0024
    9042:	24 00 
    9044:	b1 40 18 19 	mov	#6424,	38(r1)	;#0x1918, 0x0026
    9048:	26 00 
    904a:	b1 40 1a 1b 	mov	#6938,	40(r1)	;#0x1b1a, 0x0028
    904e:	28 00 
    9050:	b1 40 1c 1d 	mov	#7452,	42(r1)	;#0x1d1c, 0x002a
    9054:	2a 00 
    9056:	b1 40 1e 1f 	mov	#7966,	44(r1)	;#0x1f1e, 0x002c
    905a:	2c 00 
    905c:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    9060:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    9064:	81 43 06 00 	mov	#0,	6(r1)	;r3 As==00
    9068:	b1 40 00 4a 	mov	#18944,	8(r1)	;#0x4a00
    906c:	08 00 
    906e:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    9072:	81 43 0c 00 	mov	#0,	12(r1)	;r3 As==00, 0x000c
    9076:	7e 40 40 00 	mov.b	#64,	r14	;#0x0040
    907a:	4d 43       	clr.b	r13		;
    907c:	0c 41       	mov	r1,	r12	;
    907e:	3c 50 2e 01 	add	#302,	r12	;#0x012e
    9082:	b0 12 40 40 	call	#16448		;#0x4040
    9086:	0a 41       	mov	r1,	r10	;
    9088:	3a 50 2e 00 	add	#46,	r10	;#0x002e
    908c:	07 41       	mov	r1,	r7	;
    908e:	37 50 2e 01 	add	#302,	r7	;#0x012e

00009092 <.L26>:
    9092:	b0 12 24 40 	call	#16420		;#0x4024
    9096:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    909a:	1a 53       	inc	r10		;
    909c:	0a 97       	cmp	r7,	r10	;
    909e:	f9 23       	jnz	$-12     	;abs 0x9092
    90a0:	76 40 80 00 	mov.b	#128,	r6	;#0x0080
    90a4:	47 43       	clr.b	r7		;
    90a6:	3a 40 8a 40 	mov	#16522,	r10	;#0x408a
    90aa:	4f 43       	clr.b	r15		;
    90ac:	0d 46       	mov	r6,	r13	;
    90ae:	0e 47       	mov	r7,	r14	;
    90b0:	0c 41       	mov	r1,	r12	;
    90b2:	3c 50 2e 00 	add	#46,	r12	;#0x002e
    90b6:	8a 12       	call	r10		;
    90b8:	4f 43       	clr.b	r15		;
    90ba:	0d 46       	mov	r6,	r13	;
    90bc:	0e 47       	mov	r7,	r14	;
    90be:	0c 41       	mov	r1,	r12	;
    90c0:	3c 50 ae 00 	add	#174,	r12	;#0x00ae
    90c4:	8a 12       	call	r10		;
    90c6:	35 40 6e 42 	mov	#17006,	r5	;#0x426e
    90ca:	3f 40 00 01 	mov	#256,	r15	;#0x0100
    90ce:	0e 41       	mov	r1,	r14	;
    90d0:	3e 50 2e 00 	add	#46,	r14	;#0x002e
    90d4:	0d 4e       	mov	r14,	r13	;
    90d6:	0c 41       	mov	r1,	r12	;
    90d8:	3c 50 2e 01 	add	#302,	r12	;#0x012e
    90dc:	85 12       	call	r5		;
    90de:	4f 43       	clr.b	r15		;
    90e0:	0d 46       	mov	r6,	r13	;
    90e2:	0e 47       	mov	r7,	r14	;
    90e4:	0c 41       	mov	r1,	r12	;
    90e6:	3c 50 2e 00 	add	#46,	r12	;#0x002e
    90ea:	8a 12       	call	r10		;
    90ec:	4f 43       	clr.b	r15		;
    90ee:	0d 46       	mov	r6,	r13	;
    90f0:	0e 47       	mov	r7,	r14	;
    90f2:	0c 41       	mov	r1,	r12	;
    90f4:	3c 50 ae 00 	add	#174,	r12	;#0x00ae
    90f8:	8a 12       	call	r10		;
    90fa:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    90fe:	5f 43       	mov.b	#1,	r15	;r3 As==01
    9100:	0e 41       	mov	r1,	r14	;
    9102:	2e 53       	incd	r14		;
    9104:	0d 41       	mov	r1,	r13	;
    9106:	3d 50 0e 00 	add	#14,	r13	;#0x000e
    910a:	0c 41       	mov	r1,	r12	;
    910c:	3c 50 2e 01 	add	#302,	r12	;#0x012e
    9110:	b0 12 5c 41 	call	#16732		;#0x415c
    9114:	3f 40 00 01 	mov	#256,	r15	;#0x0100
    9118:	0e 41       	mov	r1,	r14	;
    911a:	3e 50 2e 00 	add	#46,	r14	;#0x002e
    911e:	0d 4e       	mov	r14,	r13	;
    9120:	0c 41       	mov	r1,	r12	;
    9122:	3c 50 2e 01 	add	#302,	r12	;#0x012e
    9126:	85 12       	call	r5		;
    9128:	4f 43       	clr.b	r15		;
    912a:	0d 46       	mov	r6,	r13	;
    912c:	0e 47       	mov	r7,	r14	;
    912e:	0c 41       	mov	r1,	r12	;
    9130:	3c 50 2e 00 	add	#46,	r12	;#0x002e
    9134:	8a 12       	call	r10		;
    9136:	4f 43       	clr.b	r15		;
    9138:	0d 46       	mov	r6,	r13	;
    913a:	0e 47       	mov	r7,	r14	;
    913c:	0c 41       	mov	r1,	r12	;
    913e:	3c 50 ae 00 	add	#174,	r12	;#0x00ae
    9142:	8a 12       	call	r10		;
    9144:	4c 43       	clr.b	r12		;
    9146:	31 50 6e 01 	add	#366,	r1	;#0x016e
    914a:	35 41       	pop	r5		;
    914c:	36 41       	pop	r6		;
    914e:	37 41       	pop	r7		;
    9150:	3a 41       	pop	r10		;
    9152:	30 41       	ret			

00009154 <__mspabi_slli_15>:
    9154:	0c 5c       	rla	r12		;

00009156 <__mspabi_slli_14>:
    9156:	0c 5c       	rla	r12		;

00009158 <__mspabi_slli_13>:
    9158:	0c 5c       	rla	r12		;

0000915a <__mspabi_slli_12>:
    915a:	0c 5c       	rla	r12		;

0000915c <__mspabi_slli_11>:
    915c:	0c 5c       	rla	r12		;

0000915e <__mspabi_slli_10>:
    915e:	0c 5c       	rla	r12		;

00009160 <__mspabi_slli_9>:
    9160:	0c 5c       	rla	r12		;

00009162 <__mspabi_slli_8>:
    9162:	0c 5c       	rla	r12		;

00009164 <__mspabi_slli_7>:
    9164:	0c 5c       	rla	r12		;

00009166 <__mspabi_slli_6>:
    9166:	0c 5c       	rla	r12		;

00009168 <__mspabi_slli_5>:
    9168:	0c 5c       	rla	r12		;

0000916a <__mspabi_slli_4>:
    916a:	0c 5c       	rla	r12		;

0000916c <__mspabi_slli_3>:
    916c:	0c 5c       	rla	r12		;

0000916e <__mspabi_slli_2>:
    916e:	0c 5c       	rla	r12		;

00009170 <__mspabi_slli_1>:
    9170:	0c 5c       	rla	r12		;
    9172:	30 41       	ret			

00009174 <__mspabi_slll_15>:
    9174:	0c 5c       	rla	r12		;
    9176:	0d 6d       	rlc	r13		;

00009178 <__mspabi_slll_14>:
    9178:	0c 5c       	rla	r12		;
    917a:	0d 6d       	rlc	r13		;

0000917c <__mspabi_slll_13>:
    917c:	0c 5c       	rla	r12		;
    917e:	0d 6d       	rlc	r13		;

00009180 <__mspabi_slll_12>:
    9180:	0c 5c       	rla	r12		;
    9182:	0d 6d       	rlc	r13		;

00009184 <__mspabi_slll_11>:
    9184:	0c 5c       	rla	r12		;
    9186:	0d 6d       	rlc	r13		;

00009188 <__mspabi_slll_10>:
    9188:	0c 5c       	rla	r12		;
    918a:	0d 6d       	rlc	r13		;

0000918c <__mspabi_slll_9>:
    918c:	0c 5c       	rla	r12		;
    918e:	0d 6d       	rlc	r13		;

00009190 <__mspabi_slll_8>:
    9190:	0c 5c       	rla	r12		;
    9192:	0d 6d       	rlc	r13		;

00009194 <__mspabi_slll_7>:
    9194:	0c 5c       	rla	r12		;
    9196:	0d 6d       	rlc	r13		;

00009198 <__mspabi_slll_6>:
    9198:	0c 5c       	rla	r12		;
    919a:	0d 6d       	rlc	r13		;

0000919c <__mspabi_slll_5>:
    919c:	0c 5c       	rla	r12		;
    919e:	0d 6d       	rlc	r13		;

000091a0 <__mspabi_slll_4>:
    91a0:	0c 5c       	rla	r12		;
    91a2:	0d 6d       	rlc	r13		;

000091a4 <__mspabi_slll_3>:
    91a4:	0c 5c       	rla	r12		;
    91a6:	0d 6d       	rlc	r13		;

000091a8 <__mspabi_slll_2>:
    91a8:	0c 5c       	rla	r12		;
    91aa:	0d 6d       	rlc	r13		;

000091ac <__mspabi_slll_1>:
    91ac:	0c 5c       	rla	r12		;
    91ae:	0d 6d       	rlc	r13		;
    91b0:	30 41       	ret			

000091b2 <.L1^B2>:
    91b2:	3e 53       	add	#-1,	r14	;r3 As==11
    91b4:	0c 5c       	rla	r12		;
    91b6:	0d 6d       	rlc	r13		;

000091b8 <__mspabi_slll>:
    91b8:	0e 93       	cmp	#0,	r14	;r3 As==00
    91ba:	fb 23       	jnz	$-8      	;abs 0x91b2
    91bc:	30 41       	ret			

000091be <__mspabi_srli_15>:
    91be:	12 c3       	clrc			
    91c0:	0c 10       	rrc	r12		;

000091c2 <__mspabi_srli_14>:
    91c2:	12 c3       	clrc			
    91c4:	0c 10       	rrc	r12		;

000091c6 <__mspabi_srli_13>:
    91c6:	12 c3       	clrc			
    91c8:	0c 10       	rrc	r12		;

000091ca <__mspabi_srli_12>:
    91ca:	12 c3       	clrc			
    91cc:	0c 10       	rrc	r12		;

000091ce <__mspabi_srli_11>:
    91ce:	12 c3       	clrc			
    91d0:	0c 10       	rrc	r12		;

000091d2 <__mspabi_srli_10>:
    91d2:	12 c3       	clrc			
    91d4:	0c 10       	rrc	r12		;

000091d6 <__mspabi_srli_9>:
    91d6:	12 c3       	clrc			
    91d8:	0c 10       	rrc	r12		;

000091da <__mspabi_srli_8>:
    91da:	12 c3       	clrc			
    91dc:	0c 10       	rrc	r12		;

000091de <__mspabi_srli_7>:
    91de:	12 c3       	clrc			
    91e0:	0c 10       	rrc	r12		;

000091e2 <__mspabi_srli_6>:
    91e2:	12 c3       	clrc			
    91e4:	0c 10       	rrc	r12		;

000091e6 <__mspabi_srli_5>:
    91e6:	12 c3       	clrc			
    91e8:	0c 10       	rrc	r12		;

000091ea <__mspabi_srli_4>:
    91ea:	12 c3       	clrc			
    91ec:	0c 10       	rrc	r12		;

000091ee <__mspabi_srli_3>:
    91ee:	12 c3       	clrc			
    91f0:	0c 10       	rrc	r12		;

000091f2 <__mspabi_srli_2>:
    91f2:	12 c3       	clrc			
    91f4:	0c 10       	rrc	r12		;

000091f6 <__mspabi_srli_1>:
    91f6:	12 c3       	clrc			
    91f8:	0c 10       	rrc	r12		;
    91fa:	30 41       	ret			
