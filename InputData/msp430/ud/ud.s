Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 c0 44 	call	#17600		;#0x44c0
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <ludcmp>:
    4024:	0a 12       	push	r10		;
    4026:	07 12       	push	r7		;
    4028:	06 12       	push	r6		;
    402a:	05 12       	push	r5		;
    402c:	04 12       	push	r4		;
    402e:	31 80 b8 01 	sub	#440,	r1	;#0x01b8
    4032:	81 4d 02 00 	mov	r13,	2(r1)	;
    4036:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
    403a:	81 4f 1a 00 	mov	r15,	26(r1)	; 0x001a
    403e:	3e 40 90 01 	mov	#400,	r14	;#0x0190
    4042:	4d 43       	clr.b	r13		;
    4044:	0c 41       	mov	r1,	r12	;
    4046:	3c 50 28 00 	add	#40,	r12	;#0x0028
    404a:	b0 12 42 47 	call	#18242		;#0x4742
    404e:	91 41 02 00 	mov	2(r1),	22(r1)	; 0x0016
    4052:	16 00 
    4054:	1c 41 02 00 	mov	2(r1),	r12	;
    4058:	0c 5c       	rla	r12		;
    405a:	0c 5c       	rla	r12		;
    405c:	81 4c 20 00 	mov	r12,	32(r1)	; 0x0020
    4060:	1c 51 02 00 	add	2(r1),	r12	;
    4064:	0c 5c       	rla	r12		;
    4066:	0c 5c       	rla	r12		;
    4068:	0c 5c       	rla	r12		;
    406a:	0c 5c       	rla	r12		;
    406c:	1c 51 12 00 	add	18(r1),	r12	;0x00012
    4070:	81 4c 26 00 	mov	r12,	38(r1)	; 0x0026
    4074:	1d 41 20 00 	mov	32(r1),	r13	;0x00020
    4078:	1d 51 c4 01 	add	452(r1),r13	;0x001c4
    407c:	81 4d 18 00 	mov	r13,	24(r1)	; 0x0018
    4080:	1e 41 02 00 	mov	2(r1),	r14	;
    4084:	3e 53       	add	#-1,	r14	;r3 As==11
    4086:	81 4e 22 00 	mov	r14,	34(r1)	; 0x0022
    408a:	4c 43       	clr.b	r12		;
    408c:	1c 91 02 00 	cmp	2(r1),	r12	;
    4090:	50 35       	jge	$+674    	;abs 0x4332
    4092:	1d 41 12 00 	mov	18(r1),	r13	;0x00012
    4096:	3d 50 50 00 	add	#80,	r13	;#0x0050
    409a:	81 4d 1c 00 	mov	r13,	28(r1)	; 0x001c
    409e:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    40a2:	3e 50 54 00 	add	#84,	r14	;#0x0054
    40a6:	81 4e 24 00 	mov	r14,	36(r1)	; 0x0024
    40aa:	81 4d 0e 00 	mov	r13,	14(r1)	; 0x000e
    40ae:	81 43 10 00 	mov	#0,	16(r1)	;r3 As==00, 0x0010
    40b2:	81 43 0c 00 	mov	#0,	12(r1)	;r3 As==00, 0x000c
    40b6:	81 43 14 00 	mov	#0,	20(r1)	;r3 As==00, 0x0014
    40ba:	81 4e 0a 00 	mov	r14,	10(r1)	; 0x000a

000040be <.L6>:
    40be:	91 53 14 00 	inc	20(r1)		;
    40c2:	15 41 0a 00 	mov	10(r1),	r5	;0x0000a
    40c6:	35 50 fc ff 	add	#-4,	r5	;#0xfffc
    40ca:	91 41 14 00 	mov	20(r1),	0(r1)	;0x00014
    40ce:	00 00 
    40d0:	91 91 14 00 	cmp	20(r1),	2(r1)	;0x00014
    40d4:	02 00 
    40d6:	16 34       	jge	$+46     	;abs 0x4104
    40d8:	58 3d       	jmp	$+690    	;abs 0x438a

000040da <.L7>:
    40da:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    40de:	1e 4c ac ff 	mov	-84(r12),r14	;0xffffffac
    40e2:	1f 4c ae ff 	mov	-82(r12),r15	;0xffffffae
    40e6:	0c 46       	mov	r6,	r12	;
    40e8:	0d 47       	mov	r7,	r13	;
    40ea:	b0 12 5a 46 	call	#18010		;#0x465a
    40ee:	85 4c 00 00 	mov	r12,	0(r5)	;
    40f2:	85 4d 02 00 	mov	r13,	2(r5)	;
    40f6:	91 53 00 00 	inc	0(r1)		;
    40fa:	35 50 50 00 	add	#80,	r5	;#0x0050
    40fe:	a1 91 02 00 	cmp	@r1,	2(r1)	;
    4102:	1b 38       	jl	$+56     	;abs 0x413a

00004104 <.L9>:
    4104:	26 45       	mov	@r5,	r6	;
    4106:	17 45 02 00 	mov	2(r5),	r7	;
    410a:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    410e:	e5 27       	jz	$-52     	;abs 0x40da
    4110:	14 41 10 00 	mov	16(r1),	r4	;0x00010
    4114:	04 55       	add	r5,	r4	;
    4116:	1a 41 12 00 	mov	18(r1),	r10	;0x00012
    411a:	1a 81 10 00 	sub	16(r1),	r10	;0x00010

0000411e <.L8>:
    411e:	2e 4a       	mov	@r10,	r14	;
    4120:	1f 4a 02 00 	mov	2(r10),	r15	;
    4124:	3c 44       	mov	@r4+,	r12	;
    4126:	3d 44       	mov	@r4+,	r13	;
    4128:	b0 12 5e 45 	call	#17758		;#0x455e
    412c:	06 8c       	sub	r12,	r6	;
    412e:	07 7d       	subc	r13,	r7	;
    4130:	3a 50 50 00 	add	#80,	r10	;#0x0050
    4134:	04 95       	cmp	r5,	r4	;
    4136:	f3 23       	jnz	$-24     	;abs 0x411e
    4138:	d0 3f       	jmp	$-94     	;abs 0x40da

0000413a <.L41>:
    413a:	1d 41 14 00 	mov	20(r1),	r13	;0x00014
    413e:	0d 5d       	rla	r13		;
    4140:	0d 5d       	rla	r13		;
    4142:	81 4d 1e 00 	mov	r13,	30(r1)	; 0x001e
    4146:	1e 41 12 00 	mov	18(r1),	r14	;0x00012
    414a:	0e 5d       	add	r13,	r14	;
    414c:	81 4e 04 00 	mov	r14,	4(r1)	;
    4150:	14 41 0a 00 	mov	10(r1),	r4	;0x0000a
    4154:	91 41 14 00 	mov	20(r1),	0(r1)	;0x00014
    4158:	00 00 
    415a:	81 44 08 00 	mov	r4,	8(r1)	;
    415e:	05 44       	mov	r4,	r5	;

00004160 <.L11>:
    4160:	1c 41 08 00 	mov	8(r1),	r12	;
    4164:	a1 52 08 00 	add	#4,	8(r1)	;r2 As==10
    4168:	36 4c       	mov	@r12+,	r6	;
    416a:	37 4c       	mov	@r12+,	r7	;
    416c:	14 41 04 00 	mov	4(r1),	r4	;
    4170:	1a 41 0e 00 	mov	14(r1),	r10	;0x0000e

00004174 <.L10>:
    4174:	2e 44       	mov	@r4,	r14	;
    4176:	1f 44 02 00 	mov	2(r4),	r15	;
    417a:	3c 4a       	mov	@r10+,	r12	;
    417c:	3d 4a       	mov	@r10+,	r13	;
    417e:	b0 12 5e 45 	call	#17758		;#0x455e
    4182:	06 8c       	sub	r12,	r6	;
    4184:	07 7d       	subc	r13,	r7	;
    4186:	34 50 50 00 	add	#80,	r4	;#0x0050
    418a:	0a 95       	cmp	r5,	r10	;
    418c:	f3 23       	jnz	$-24     	;abs 0x4174
    418e:	1d 41 08 00 	mov	8(r1),	r13	;
    4192:	8d 46 fc ff 	mov	r6,	-4(r13)	; 0xfffc
    4196:	8d 47 fe ff 	mov	r7,	-2(r13)	; 0xfffe
    419a:	91 53 00 00 	inc	0(r1)		;
    419e:	a1 52 04 00 	add	#4,	4(r1)	;r2 As==10
    41a2:	a1 91 02 00 	cmp	@r1,	2(r1)	;
    41a6:	dc 37       	jge	$-70     	;abs 0x4160
    41a8:	91 53 0c 00 	inc	12(r1)		;
    41ac:	b1 50 50 00 	add	#80,	14(r1)	;#0x0050, 0x000e
    41b0:	0e 00 
    41b2:	3a 50 54 00 	add	#84,	r10	;#0x0054
    41b6:	81 4a 0a 00 	mov	r10,	10(r1)	; 0x000a
    41ba:	b1 50 fc ff 	add	#-4,	16(r1)	;#0xfffc, 0x0010
    41be:	10 00 
    41c0:	91 91 14 00 	cmp	20(r1),	2(r1)	;0x00014
    41c4:	02 00 
    41c6:	7b 23       	jnz	$-264    	;abs 0x40be
    41c8:	1c 41 1a 00 	mov	26(r1),	r12	;0x0001a
    41cc:	a1 52 1a 00 	add	#4,	26(r1)	;r2 As==10, 0x001a
    41d0:	b1 4c 04 00 	mov	@r12+,	4(r1)	;
    41d4:	b1 4c 06 00 	mov	@r12+,	6(r1)	;
    41d8:	91 41 04 00 	mov	4(r1),	40(r1)	; 0x0028
    41dc:	28 00 
    41de:	91 41 06 00 	mov	6(r1),	42(r1)	; 0x002a
    41e2:	2a 00 
    41e4:	1c 51 20 00 	add	32(r1),	r12	;0x00020
    41e8:	81 4c 08 00 	mov	r12,	8(r1)	;
    41ec:	05 41       	mov	r1,	r5	;
    41ee:	35 50 2c 00 	add	#44,	r5	;#0x002c
    41f2:	14 41 24 00 	mov	36(r1),	r4	;0x00024
    41f6:	81 45 00 00 	mov	r5,	0(r1)	;

000041fa <.L15>:
    41fa:	1e 41 1a 00 	mov	26(r1),	r14	;0x0001a
    41fe:	a1 52 1a 00 	add	#4,	26(r1)	;r2 As==10, 0x001a
    4202:	36 4e       	mov	@r14+,	r6	;
    4204:	37 4e       	mov	@r14+,	r7	;
    4206:	0a 41       	mov	r1,	r10	;
    4208:	3a 50 2c 00 	add	#44,	r10	;#0x002c
    420c:	15 41 1c 00 	mov	28(r1),	r5	;0x0001c
    4210:	1e 41 04 00 	mov	4(r1),	r14	;
    4214:	1f 41 06 00 	mov	6(r1),	r15	;
    4218:	02 3c       	jmp	$+6      	;abs 0x421e

0000421a <.L42>:
    421a:	3e 4a       	mov	@r10+,	r14	;
    421c:	3f 4a       	mov	@r10+,	r15	;

0000421e <.L14>:
    421e:	3c 45       	mov	@r5+,	r12	;
    4220:	3d 45       	mov	@r5+,	r13	;
    4222:	b0 12 5e 45 	call	#17758		;#0x455e
    4226:	06 8c       	sub	r12,	r6	;
    4228:	07 7d       	subc	r13,	r7	;
    422a:	04 95       	cmp	r5,	r4	;
    422c:	f6 23       	jnz	$-18     	;abs 0x421a
    422e:	2c 41       	mov	@r1,	r12	;
    4230:	8c 46 00 00 	mov	r6,	0(r12)	;
    4234:	8c 47 02 00 	mov	r7,	2(r12)	;
    4238:	2c 52       	add	#4,	r12	;r2 As==10
    423a:	81 4c 00 00 	mov	r12,	0(r1)	;
    423e:	b1 50 50 00 	add	#80,	28(r1)	;#0x0050, 0x001c
    4242:	1c 00 
    4244:	34 50 54 00 	add	#84,	r4	;#0x0054
    4248:	91 91 1a 00 	cmp	26(r1),	8(r1)	;0x0001a
    424c:	08 00 
    424e:	d5 23       	jnz	$-84     	;abs 0x41fa
    4250:	3c 40 b8 01 	mov	#440,	r12	;#0x01b8
    4254:	0c 51       	add	r1,	r12	;
    4256:	1c 51 1e 00 	add	30(r1),	r12	;0x0001e
    425a:	1d 41 26 00 	mov	38(r1),	r13	;0x00026
    425e:	1d 51 1e 00 	add	30(r1),	r13	;0x0001e
    4262:	2e 4d       	mov	@r13,	r14	;
    4264:	1f 4d 02 00 	mov	2(r13),	r15	;
    4268:	1d 4c 72 fe 	mov	-398(r12),r13	;0xfffffe72
    426c:	1c 4c 70 fe 	mov	-400(r12),r12	;0xfffffe70
    4270:	b0 12 5a 46 	call	#18010		;#0x465a
    4274:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    4278:	8e 4c 00 00 	mov	r12,	0(r14)	;
    427c:	8e 4d 02 00 	mov	r13,	2(r14)	;

00004280 <.L20>:
    4280:	1c 41 20 00 	mov	32(r1),	r12	;0x00020
    4284:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc
    4288:	7d 40 28 00 	mov.b	#40,	r13	;#0x0028
    428c:	0d 51       	add	r1,	r13	;
    428e:	0d 5c       	add	r12,	r13	;
    4290:	81 4d 00 00 	mov	r13,	0(r1)	;
    4294:	1c 41 22 00 	mov	34(r1),	r12	;0x00022
    4298:	0c 5c       	rla	r12		;
    429a:	0c 5c       	rla	r12		;
    429c:	1c 51 22 00 	add	34(r1),	r12	;0x00022
    42a0:	0c 5c       	rla	r12		;
    42a2:	0c 5c       	rla	r12		;
    42a4:	1c 51 02 00 	add	2(r1),	r12	;
    42a8:	0c 5c       	rla	r12		;
    42aa:	0c 5c       	rla	r12		;
    42ac:	1c 51 12 00 	add	18(r1),	r12	;0x00012
    42b0:	81 4c 12 00 	mov	r12,	18(r1)	; 0x0012

000042b4 <.L19>:
    42b4:	2e 41       	mov	@r1,	r14	;
    42b6:	26 4e       	mov	@r14,	r6	;
    42b8:	17 4e 02 00 	mov	2(r14),	r7	;
    42bc:	14 41 16 00 	mov	22(r1),	r4	;0x00016
    42c0:	81 94 02 00 	cmp	r4,	2(r1)	;
    42c4:	10 38       	jl	$+34     	;abs 0x42e6
    42c6:	15 41 18 00 	mov	24(r1),	r5	;0x00018
    42ca:	1a 41 12 00 	mov	18(r1),	r10	;0x00012

000042ce <.L18>:
    42ce:	3e 45       	mov	@r5+,	r14	;
    42d0:	3f 45       	mov	@r5+,	r15	;
    42d2:	3c 4a       	mov	@r10+,	r12	;
    42d4:	3d 4a       	mov	@r10+,	r13	;
    42d6:	b0 12 5e 45 	call	#17758		;#0x455e
    42da:	06 8c       	sub	r12,	r6	;
    42dc:	07 7d       	subc	r13,	r7	;
    42de:	14 53       	inc	r4		;
    42e0:	81 94 02 00 	cmp	r4,	2(r1)	;
    42e4:	f4 37       	jge	$-22     	;abs 0x42ce

000042e6 <.L17>:
    42e6:	1c 41 12 00 	mov	18(r1),	r12	;0x00012
    42ea:	1e 4c fc ff 	mov	-4(r12),r14	;
    42ee:	1f 4c fe ff 	mov	-2(r12),r15	;
    42f2:	0c 46       	mov	r6,	r12	;
    42f4:	0d 47       	mov	r7,	r13	;
    42f6:	b0 12 5a 46 	call	#18010		;#0x465a
    42fa:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    42fe:	8e 4c fc ff 	mov	r12,	-4(r14)	; 0xfffc
    4302:	8e 4d fe ff 	mov	r13,	-2(r14)	; 0xfffe
    4306:	b1 50 fc ff 	add	#-4,	0(r1)	;#0xfffc
    430a:	00 00 
    430c:	1d 41 16 00 	mov	22(r1),	r13	;0x00016
    4310:	3d 53       	add	#-1,	r13	;r3 As==11
    4312:	3e 50 fc ff 	add	#-4,	r14	;#0xfffc
    4316:	81 4e 18 00 	mov	r14,	24(r1)	; 0x0018
    431a:	b1 50 ac ff 	add	#-84,	18(r1)	;#0xffac, 0x0012
    431e:	12 00 
    4320:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4324:	3c 50 fe ff 	add	#-2,	r12	;#0xfffe
    4328:	0c 93       	cmp	#0,	r12	;r3 As==00
    432a:	25 38       	jl	$+76     	;abs 0x4376
    432c:	81 4d 16 00 	mov	r13,	22(r1)	; 0x0016
    4330:	c1 3f       	jmp	$-124    	;abs 0x42b4

00004332 <.L2>:
    4332:	1d 41 1a 00 	mov	26(r1),	r13	;0x0001a
    4336:	a1 4d 28 00 	mov	@r13,	40(r1)	; 0x0028
    433a:	91 4d 02 00 	mov	2(r13),	42(r1)	; 0x002a
    433e:	2a 00 
    4340:	1c 41 26 00 	mov	38(r1),	r12	;0x00026
    4344:	1c 51 20 00 	add	32(r1),	r12	;0x00020
    4348:	2e 4c       	mov	@r12,	r14	;
    434a:	1f 4c 02 00 	mov	2(r12),	r15	;
    434e:	3c 40 b8 01 	mov	#440,	r12	;#0x01b8
    4352:	0c 51       	add	r1,	r12	;
    4354:	1c 51 20 00 	add	32(r1),	r12	;0x00020
    4358:	1d 4c 72 fe 	mov	-398(r12),r13	;0xfffffe72
    435c:	1c 4c 70 fe 	mov	-400(r12),r12	;0xfffffe70
    4360:	b0 12 5a 46 	call	#18010		;#0x465a
    4364:	1e 41 18 00 	mov	24(r1),	r14	;0x00018
    4368:	8e 4c 00 00 	mov	r12,	0(r14)	;
    436c:	8e 4d 02 00 	mov	r13,	2(r14)	;
    4370:	81 93 22 00 	cmp	#0,	34(r1)	;r3 As==00, 0x0022
    4374:	85 37       	jge	$-244    	;abs 0x4280

00004376 <.L37>:
    4376:	4c 43       	clr.b	r12		;
    4378:	4d 43       	clr.b	r13		;
    437a:	31 50 b8 01 	add	#440,	r1	;#0x01b8
    437e:	34 41       	pop	r4		;
    4380:	35 41       	pop	r5		;
    4382:	36 41       	pop	r6		;
    4384:	37 41       	pop	r7		;
    4386:	3a 41       	pop	r10		;
    4388:	30 41       	ret			

0000438a <.L40>:
    438a:	91 53 0c 00 	inc	12(r1)		;
    438e:	b1 50 50 00 	add	#80,	14(r1)	;#0x0050, 0x000e
    4392:	0e 00 
    4394:	b1 50 54 00 	add	#84,	10(r1)	;#0x0054, 0x000a
    4398:	0a 00 
    439a:	b1 50 fc ff 	add	#-4,	16(r1)	;#0xfffc, 0x0010
    439e:	10 00 
    43a0:	8e 3e       	jmp	$-738    	;abs 0x40be

000043a2 <benchmark_main>:
    43a2:	0a 12       	push	r10		;
    43a4:	07 12       	push	r7		;
    43a6:	06 12       	push	r6		;
    43a8:	05 12       	push	r5		;
    43aa:	04 12       	push	r4		;
    43ac:	31 80 ee 06 	sub	#1774,	r1	;#0x06ee
    43b0:	7e 40 50 00 	mov.b	#80,	r14	;#0x0050
    43b4:	4d 43       	clr.b	r13		;
    43b6:	0c 41       	mov	r1,	r12	;
    43b8:	3c 50 0e 00 	add	#14,	r12	;#0x000e
    43bc:	b0 12 42 47 	call	#18242		;#0x4742
    43c0:	7e 40 50 00 	mov.b	#80,	r14	;#0x0050
    43c4:	4d 43       	clr.b	r13		;
    43c6:	0c 41       	mov	r1,	r12	;
    43c8:	3c 50 5e 00 	add	#94,	r12	;#0x005e
    43cc:	b0 12 42 47 	call	#18242		;#0x4742
    43d0:	06 41       	mov	r1,	r6	;
    43d2:	36 50 0e 00 	add	#14,	r6	;#0x000e
    43d6:	0c 41       	mov	r1,	r12	;
    43d8:	3c 50 ae 00 	add	#174,	r12	;#0x00ae
    43dc:	81 4c 02 00 	mov	r12,	2(r1)	;
    43e0:	04 4c       	mov	r12,	r4	;
    43e2:	3c 50 e0 01 	add	#480,	r12	;#0x01e0
    43e6:	81 4c 04 00 	mov	r12,	4(r1)	;
    43ea:	a1 43 0a 00 	mov	#2,	10(r1)	;r3 As==10, 0x000a
    43ee:	81 43 0c 00 	mov	#0,	12(r1)	;r3 As==00, 0x000c
    43f2:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00
    43f6:	81 44 06 00 	mov	r4,	6(r1)	;

000043fa <.L44>:
    43fa:	17 41 08 00 	mov	8(r1),	r7	;
    43fe:	91 53 08 00 	inc	8(r1)		;
    4402:	1f 41 06 00 	mov	6(r1),	r15	;
    4406:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    440a:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    440e:	4e 43       	clr.b	r14		;
    4410:	44 43       	clr.b	r4		;
    4412:	45 43       	clr.b	r5		;
    4414:	0d 3c       	jmp	$+28     	;abs 0x4430

00004416 <.L53>:
    4416:	8f 4c 00 00 	mov	r12,	0(r15)	;
    441a:	8f 4d 02 00 	mov	r13,	2(r15)	;
    441e:	04 5a       	add	r10,	r4	;
    4420:	05 6b       	addc	r11,	r5	;
    4422:	1e 53       	inc	r14		;
    4424:	1c 53       	inc	r12		;
    4426:	0d 63       	adc	r13		;
    4428:	2f 52       	add	#4,	r15	;r2 As==10
    442a:	3e 90 06 00 	cmp	#6,	r14	;
    442e:	13 24       	jz	$+40     	;abs 0x4456

00004430 <.L47>:
    4430:	0a 4c       	mov	r12,	r10	;
    4432:	0b 4d       	mov	r13,	r11	;
    4434:	0e 97       	cmp	r7,	r14	;
    4436:	ef 23       	jnz	$-32     	;abs 0x4416
    4438:	0a 5c       	add	r12,	r10	;
    443a:	0b 6d       	addc	r13,	r11	;
    443c:	8f 4a 00 00 	mov	r10,	0(r15)	;
    4440:	8f 4b 02 00 	mov	r11,	2(r15)	;
    4444:	04 5a       	add	r10,	r4	;
    4446:	05 6b       	addc	r11,	r5	;
    4448:	1e 53       	inc	r14		;
    444a:	1c 53       	inc	r12		;
    444c:	0d 63       	adc	r13		;
    444e:	2f 52       	add	#4,	r15	;r2 As==10
    4450:	3e 90 06 00 	cmp	#6,	r14	;
    4454:	ed 23       	jnz	$-36     	;abs 0x4430

00004456 <.L52>:
    4456:	86 44 00 00 	mov	r4,	0(r6)	;
    445a:	86 45 02 00 	mov	r5,	2(r6)	;
    445e:	26 52       	add	#4,	r6	;r2 As==10
    4460:	91 53 0a 00 	inc	10(r1)		;
    4464:	81 63 0c 00 	adc	12(r1)		;
    4468:	b1 50 50 00 	add	#80,	6(r1)	;#0x0050
    446c:	06 00 
    446e:	91 91 04 00 	cmp	4(r1),	6(r1)	;
    4472:	06 00 
    4474:	c2 23       	jnz	$-122    	;abs 0x43fa
    4476:	7c 40 5e 00 	mov.b	#94,	r12	;#0x005e
    447a:	0c 51       	add	r1,	r12	;
    447c:	81 4c 00 00 	mov	r12,	0(r1)	;
    4480:	0f 41       	mov	r1,	r15	;
    4482:	3f 50 0e 00 	add	#14,	r15	;#0x000e
    4486:	0e 41       	mov	r1,	r14	;
    4488:	3e 50 ae 00 	add	#174,	r14	;#0x00ae
    448c:	7d 40 05 00 	mov.b	#5,	r13	;
    4490:	7c 40 14 00 	mov.b	#20,	r12	;#0x0014
    4494:	b0 12 24 40 	call	#16420		;#0x4024
    4498:	b0 12 c8 44 	call	#17608		;#0x44c8
    449c:	0a 41       	mov	r1,	r10	;
    449e:	3a 50 5e 00 	add	#94,	r10	;#0x005e

000044a2 <.L49>:
    44a2:	3c 4a       	mov	@r10+,	r12	;
    44a4:	3d 4a       	mov	@r10+,	r13	;
    44a6:	b0 12 c8 44 	call	#17608		;#0x44c8
    44aa:	81 9a 02 00 	cmp	r10,	2(r1)	;
    44ae:	f9 23       	jnz	$-12     	;abs 0x44a2
    44b0:	31 50 ee 06 	add	#1774,	r1	;#0x06ee
    44b4:	34 41       	pop	r4		;
    44b6:	35 41       	pop	r5		;
    44b8:	36 41       	pop	r6		;
    44ba:	37 41       	pop	r7		;
    44bc:	3a 41       	pop	r10		;
    44be:	30 41       	ret			

000044c0 <main>:
    44c0:	b0 12 a2 43 	call	#17314		;#0x43a2
    44c4:	4c 43       	clr.b	r12		;
    44c6:	30 41       	ret			

000044c8 <putchar_uart>:
    44c8:	82 4c 06 00 	mov	r12,	&0x0006	;
    44cc:	82 4d 08 00 	mov	r13,	&0x0008	;
    44d0:	30 41       	ret			

000044d2 <__udivsi3.part.0>:
    44d2:	0a 12       	push	r10		;
    44d4:	07 12       	push	r7		;
    44d6:	06 12       	push	r6		;
    44d8:	05 12       	push	r5		;
    44da:	06 4c       	mov	r12,	r6	;
    44dc:	07 4d       	mov	r13,	r7	;
    44de:	0c 4e       	mov	r14,	r12	;
    44e0:	0d 4f       	mov	r15,	r13	;
    44e2:	4a 43       	clr.b	r10		;
    44e4:	0a 9f       	cmp	r15,	r10	;
    44e6:	35 34       	jge	$+108    	;abs 0x4552

000044e8 <.L10>:
    44e8:	0e 4c       	mov	r12,	r14	;
    44ea:	0f 4d       	mov	r13,	r15	;
    44ec:	45 43       	clr.b	r5		;

000044ee <.L14>:
    44ee:	0a 4e       	mov	r14,	r10	;
    44f0:	0b 4f       	mov	r15,	r11	;
    44f2:	0a 5e       	add	r14,	r10	;
    44f4:	0b 6f       	addc	r15,	r11	;
    44f6:	0e 4a       	mov	r10,	r14	;
    44f8:	0f 4b       	mov	r11,	r15	;
    44fa:	15 53       	inc	r5		;
    44fc:	4b 43       	clr.b	r11		;
    44fe:	0b 9f       	cmp	r15,	r11	;
    4500:	f6 3b       	jl	$-18     	;abs 0x44ee
    4502:	0f 93       	cmp	#0,	r15	;r3 As==00
    4504:	02 20       	jnz	$+6      	;abs 0x450a
    4506:	0e 93       	cmp	#0,	r14	;r3 As==00
    4508:	f2 23       	jnz	$-26     	;abs 0x44ee

0000450a <.L11>:
    450a:	0e 45       	mov	r5,	r14	;
    450c:	0f 43       	clr	r15		;
    450e:	b0 12 5a 47 	call	#18266		;#0x475a

00004512 <.L2>:
    4512:	4a 43       	clr.b	r10		;
    4514:	4b 43       	clr.b	r11		;

00004516 <.L8>:
    4516:	0e 4a       	mov	r10,	r14	;
    4518:	0f 4b       	mov	r11,	r15	;
    451a:	0e 5a       	add	r10,	r14	;
    451c:	0f 6b       	addc	r11,	r15	;
    451e:	0a 4e       	mov	r14,	r10	;
    4520:	0b 4f       	mov	r15,	r11	;
    4522:	07 9d       	cmp	r13,	r7	;
    4524:	09 28       	jnc	$+20     	;abs 0x4538
    4526:	0d 97       	cmp	r7,	r13	;
    4528:	02 20       	jnz	$+6      	;abs 0x452e
    452a:	06 9c       	cmp	r12,	r6	;
    452c:	05 28       	jnc	$+12     	;abs 0x4538

0000452e <.L12>:
    452e:	06 8c       	sub	r12,	r6	;
    4530:	07 7d       	subc	r13,	r7	;
    4532:	0f 4a       	mov	r10,	r15	;
    4534:	1f d3       	bis	#1,	r15	;r3 As==01
    4536:	0a 4f       	mov	r15,	r10	;

00004538 <.L6>:
    4538:	12 c3       	clrc			
    453a:	0d 10       	rrc	r13		;
    453c:	0c 10       	rrc	r12		;
    453e:	35 53       	add	#-1,	r5	;r3 As==11
    4540:	35 93       	cmp	#-1,	r5	;r3 As==11
    4542:	e9 23       	jnz	$-44     	;abs 0x4516
    4544:	0c 4a       	mov	r10,	r12	;
    4546:	0d 4b       	mov	r11,	r13	;
    4548:	35 41       	pop	r5		;
    454a:	36 41       	pop	r6		;
    454c:	37 41       	pop	r7		;
    454e:	3a 41       	pop	r10		;
    4550:	30 41       	ret			

00004552 <.L16>:
    4552:	0f 93       	cmp	#0,	r15	;r3 As==00
    4554:	02 20       	jnz	$+6      	;abs 0x455a
    4556:	0e 93       	cmp	#0,	r14	;r3 As==00
    4558:	c7 23       	jnz	$-112    	;abs 0x44e8

0000455a <.L9>:
    455a:	45 43       	clr.b	r5		;
    455c:	da 3f       	jmp	$-74     	;abs 0x4512

0000455e <__mspabi_mpyl>:
    455e:	0a 12       	push	r10		;
    4560:	07 12       	push	r7		;
    4562:	06 12       	push	r6		;
    4564:	05 12       	push	r5		;
    4566:	07 4c       	mov	r12,	r7	;
    4568:	05 4d       	mov	r13,	r5	;
    456a:	0b 4c       	mov	r12,	r11	;
    456c:	0a 4d       	mov	r13,	r10	;
    456e:	06 4f       	mov	r15,	r6	;
    4570:	0c 93       	cmp	#0,	r12	;r3 As==00
    4572:	6e 24       	jz	$+222    	;abs 0x4650
    4574:	0d 4e       	mov	r14,	r13	;
    4576:	0f 4c       	mov	r12,	r15	;
    4578:	4c 43       	clr.b	r12		;

0000457a <.L42>:
    457a:	1f b3       	bit	#1,	r15	;r3 As==01
    457c:	01 24       	jz	$+4      	;abs 0x4580
    457e:	0c 5d       	add	r13,	r12	;

00004580 <.L41>:
    4580:	12 c3       	clrc			
    4582:	0f 10       	rrc	r15		;
    4584:	0d 5d       	rla	r13		;
    4586:	0f 93       	cmp	#0,	r15	;r3 As==00
    4588:	f8 23       	jnz	$-14     	;abs 0x457a
    458a:	0d 43       	clr	r13		;
    458c:	05 93       	cmp	#0,	r5	;r3 As==00
    458e:	2f 24       	jz	$+96     	;abs 0x45ee

00004590 <.L49>:
    4590:	4f 43       	clr.b	r15		;

00004592 <.L45>:
    4592:	1a b3       	bit	#1,	r10	;r3 As==01
    4594:	01 24       	jz	$+4      	;abs 0x4598
    4596:	0f 5e       	add	r14,	r15	;

00004598 <.L44>:
    4598:	12 c3       	clrc			
    459a:	0a 10       	rrc	r10		;
    459c:	0e 5e       	rla	r14		;
    459e:	0a 93       	cmp	#0,	r10	;r3 As==00
    45a0:	f8 23       	jnz	$-14     	;abs 0x4592
    45a2:	0e 4f       	mov	r15,	r14	;
    45a4:	0f 43       	clr	r15		;
    45a6:	0e 5e       	rla	r14		;
    45a8:	0f 6f       	rlc	r15		;
    45aa:	0e 5e       	rla	r14		;
    45ac:	0f 6f       	rlc	r15		;
    45ae:	0e 5e       	rla	r14		;
    45b0:	0f 6f       	rlc	r15		;
    45b2:	0e 5e       	rla	r14		;
    45b4:	0f 6f       	rlc	r15		;
    45b6:	0e 5e       	rla	r14		;
    45b8:	0f 6f       	rlc	r15		;
    45ba:	0e 5e       	rla	r14		;
    45bc:	0f 6f       	rlc	r15		;
    45be:	0e 5e       	rla	r14		;
    45c0:	0f 6f       	rlc	r15		;
    45c2:	0e 5e       	rla	r14		;
    45c4:	0f 6f       	rlc	r15		;
    45c6:	0e 5e       	rla	r14		;
    45c8:	0f 6f       	rlc	r15		;
    45ca:	0e 5e       	rla	r14		;
    45cc:	0f 6f       	rlc	r15		;
    45ce:	0e 5e       	rla	r14		;
    45d0:	0f 6f       	rlc	r15		;
    45d2:	0e 5e       	rla	r14		;
    45d4:	0f 6f       	rlc	r15		;
    45d6:	0e 5e       	rla	r14		;
    45d8:	0f 6f       	rlc	r15		;
    45da:	0e 5e       	rla	r14		;
    45dc:	0f 6f       	rlc	r15		;
    45de:	0e 5e       	rla	r14		;
    45e0:	0f 6f       	rlc	r15		;
    45e2:	0e 5e       	rla	r14		;
    45e4:	0f 6f       	rlc	r15		;
    45e6:	0c 5e       	add	r14,	r12	;
    45e8:	0d 6f       	addc	r15,	r13	;
    45ea:	07 93       	cmp	#0,	r7	;r3 As==00
    45ec:	2c 24       	jz	$+90     	;abs 0x4646

000045ee <.L50>:
    45ee:	4e 43       	clr.b	r14		;

000045f0 <.L48>:
    45f0:	1b b3       	bit	#1,	r11	;r3 As==01
    45f2:	01 24       	jz	$+4      	;abs 0x45f6
    45f4:	0e 56       	add	r6,	r14	;

000045f6 <.L47>:
    45f6:	12 c3       	clrc			
    45f8:	0b 10       	rrc	r11		;
    45fa:	06 56       	rla	r6		;
    45fc:	0b 93       	cmp	#0,	r11	;r3 As==00
    45fe:	f8 23       	jnz	$-14     	;abs 0x45f0
    4600:	0f 43       	clr	r15		;
    4602:	0e 5e       	rla	r14		;
    4604:	0f 6f       	rlc	r15		;
    4606:	0e 5e       	rla	r14		;
    4608:	0f 6f       	rlc	r15		;
    460a:	0e 5e       	rla	r14		;
    460c:	0f 6f       	rlc	r15		;
    460e:	0e 5e       	rla	r14		;
    4610:	0f 6f       	rlc	r15		;
    4612:	0e 5e       	rla	r14		;
    4614:	0f 6f       	rlc	r15		;
    4616:	0e 5e       	rla	r14		;
    4618:	0f 6f       	rlc	r15		;
    461a:	0e 5e       	rla	r14		;
    461c:	0f 6f       	rlc	r15		;
    461e:	0e 5e       	rla	r14		;
    4620:	0f 6f       	rlc	r15		;
    4622:	0e 5e       	rla	r14		;
    4624:	0f 6f       	rlc	r15		;
    4626:	0e 5e       	rla	r14		;
    4628:	0f 6f       	rlc	r15		;
    462a:	0e 5e       	rla	r14		;
    462c:	0f 6f       	rlc	r15		;
    462e:	0e 5e       	rla	r14		;
    4630:	0f 6f       	rlc	r15		;
    4632:	0e 5e       	rla	r14		;
    4634:	0f 6f       	rlc	r15		;
    4636:	0e 5e       	rla	r14		;
    4638:	0f 6f       	rlc	r15		;
    463a:	0e 5e       	rla	r14		;
    463c:	0f 6f       	rlc	r15		;
    463e:	0e 5e       	rla	r14		;
    4640:	0f 6f       	rlc	r15		;
    4642:	0c 5e       	add	r14,	r12	;
    4644:	0d 6f       	addc	r15,	r13	;

00004646 <.L39>:
    4646:	35 41       	pop	r5		;
    4648:	36 41       	pop	r6		;
    464a:	37 41       	pop	r7		;
    464c:	3a 41       	pop	r10		;
    464e:	30 41       	ret			

00004650 <.L40>:
    4650:	4c 43       	clr.b	r12		;
    4652:	4d 43       	clr.b	r13		;
    4654:	05 93       	cmp	#0,	r5	;r3 As==00
    4656:	9c 23       	jnz	$-198    	;abs 0x4590
    4658:	f6 3f       	jmp	$-18     	;abs 0x4646

0000465a <__mspabi_divli>:
    465a:	0a 12       	push	r10		;
    465c:	07 12       	push	r7		;
    465e:	05 12       	push	r5		;
    4660:	04 12       	push	r4		;
    4662:	07 4d       	mov	r13,	r7	;
    4664:	12 c3       	clrc			
    4666:	07 10       	rrc	r7		;
    4668:	12 c3       	clrc			
    466a:	07 10       	rrc	r7		;
    466c:	12 c3       	clrc			
    466e:	07 10       	rrc	r7		;
    4670:	12 c3       	clrc			
    4672:	07 10       	rrc	r7		;
    4674:	12 c3       	clrc			
    4676:	07 10       	rrc	r7		;
    4678:	12 c3       	clrc			
    467a:	07 10       	rrc	r7		;
    467c:	12 c3       	clrc			
    467e:	07 10       	rrc	r7		;
    4680:	12 c3       	clrc			
    4682:	07 10       	rrc	r7		;
    4684:	12 c3       	clrc			
    4686:	07 10       	rrc	r7		;
    4688:	12 c3       	clrc			
    468a:	07 10       	rrc	r7		;
    468c:	12 c3       	clrc			
    468e:	07 10       	rrc	r7		;
    4690:	12 c3       	clrc			
    4692:	07 10       	rrc	r7		;
    4694:	12 c3       	clrc			
    4696:	07 10       	rrc	r7		;
    4698:	12 c3       	clrc			
    469a:	07 10       	rrc	r7		;
    469c:	12 c3       	clrc			
    469e:	07 10       	rrc	r7		;
    46a0:	0a 4f       	mov	r15,	r10	;
    46a2:	12 c3       	clrc			
    46a4:	0a 10       	rrc	r10		;
    46a6:	12 c3       	clrc			
    46a8:	0a 10       	rrc	r10		;
    46aa:	12 c3       	clrc			
    46ac:	0a 10       	rrc	r10		;
    46ae:	12 c3       	clrc			
    46b0:	0a 10       	rrc	r10		;
    46b2:	12 c3       	clrc			
    46b4:	0a 10       	rrc	r10		;
    46b6:	12 c3       	clrc			
    46b8:	0a 10       	rrc	r10		;
    46ba:	12 c3       	clrc			
    46bc:	0a 10       	rrc	r10		;
    46be:	12 c3       	clrc			
    46c0:	0a 10       	rrc	r10		;
    46c2:	12 c3       	clrc			
    46c4:	0a 10       	rrc	r10		;
    46c6:	12 c3       	clrc			
    46c8:	0a 10       	rrc	r10		;
    46ca:	12 c3       	clrc			
    46cc:	0a 10       	rrc	r10		;
    46ce:	12 c3       	clrc			
    46d0:	0a 10       	rrc	r10		;
    46d2:	12 c3       	clrc			
    46d4:	0a 10       	rrc	r10		;
    46d6:	12 c3       	clrc			
    46d8:	0a 10       	rrc	r10		;
    46da:	12 c3       	clrc			
    46dc:	0a 10       	rrc	r10		;
    46de:	47 9a       	cmp.b	r10,	r7	;
    46e0:	2e 24       	jz	$+94     	;abs 0x473e
    46e2:	37 43       	mov	#-1,	r7	;r3 As==11

000046e4 <.L85>:
    46e4:	0a 4c       	mov	r12,	r10	;
    46e6:	0b 4d       	mov	r13,	r11	;
    46e8:	0d 93       	cmp	#0,	r13	;r3 As==00
    46ea:	06 34       	jge	$+14     	;abs 0x46f8
    46ec:	4c 43       	clr.b	r12		;
    46ee:	4d 43       	clr.b	r13		;
    46f0:	0c 8a       	sub	r10,	r12	;
    46f2:	0d 7b       	subc	r11,	r13	;
    46f4:	0a 4c       	mov	r12,	r10	;
    46f6:	0b 4d       	mov	r13,	r11	;

000046f8 <.L86>:
    46f8:	04 4e       	mov	r14,	r4	;
    46fa:	05 4f       	mov	r15,	r5	;
    46fc:	0f 93       	cmp	#0,	r15	;r3 As==00
    46fe:	12 38       	jl	$+38     	;abs 0x4724
    4700:	0e df       	bis	r15,	r14	;
    4702:	4c 43       	clr.b	r12		;
    4704:	4d 43       	clr.b	r13		;
    4706:	0e 93       	cmp	#0,	r14	;r3 As==00
    4708:	13 20       	jnz	$+40     	;abs 0x4730

0000470a <.L91>:
    470a:	37 93       	cmp	#-1,	r7	;r3 As==11
    470c:	06 20       	jnz	$+14     	;abs 0x471a
    470e:	4e 43       	clr.b	r14		;
    4710:	4f 43       	clr.b	r15		;
    4712:	0e 8c       	sub	r12,	r14	;
    4714:	0f 7d       	subc	r13,	r15	;
    4716:	0c 4e       	mov	r14,	r12	;
    4718:	0d 4f       	mov	r15,	r13	;

0000471a <.L84>:
    471a:	34 41       	pop	r4		;
    471c:	35 41       	pop	r5		;
    471e:	37 41       	pop	r7		;
    4720:	3a 41       	pop	r10		;
    4722:	30 41       	ret			

00004724 <.L97>:
    4724:	4e 43       	clr.b	r14		;
    4726:	4f 43       	clr.b	r15		;
    4728:	0e 84       	sub	r4,	r14	;
    472a:	0f 75       	subc	r5,	r15	;
    472c:	04 4e       	mov	r14,	r4	;
    472e:	05 4f       	mov	r15,	r5	;

00004730 <.L90>:
    4730:	0e 44       	mov	r4,	r14	;
    4732:	0f 45       	mov	r5,	r15	;
    4734:	0c 4a       	mov	r10,	r12	;
    4736:	0d 4b       	mov	r11,	r13	;
    4738:	b0 12 d2 44 	call	#17618		;#0x44d2
    473c:	e6 3f       	jmp	$-50     	;abs 0x470a

0000473e <.L94>:
    473e:	57 43       	mov.b	#1,	r7	;r3 As==01
    4740:	d1 3f       	jmp	$-92     	;abs 0x46e4

00004742 <memset>:
    4742:	0e 5c       	add	r12,	r14	;

00004744 <.LVL2>:
    4744:	0f 4c       	mov	r12,	r15	;

00004746 <.L2>:
    4746:	0f 9e       	cmp	r14,	r15	;
    4748:	01 20       	jnz	$+4      	;abs 0x474c

0000474a <.Loc.104.1>:
    474a:	30 41       	ret			

0000474c <.L3>:
    474c:	1f 53       	inc	r15		;

0000474e <.LVL4>:
    474e:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    4752:	f9 3f       	jmp	$-12     	;abs 0x4746

00004754 <.L1^B2>:
    4754:	3e 53       	add	#-1,	r14	;r3 As==11

00004756 <L0^A>:
    4756:	0c 5c       	rla	r12		;
    4758:	0d 6d       	rlc	r13		;

0000475a <__mspabi_slll>:
    475a:	0e 93       	cmp	#0,	r14	;r3 As==00
    475c:	fb 23       	jnz	$-8      	;abs 0x4754
    475e:	30 41       	ret			

