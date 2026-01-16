Disassembly of section .init:

00004030 <_start>:
    4030:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00

00004034 <.Loc.60.1>:
    4034:	01 3c       	jmp	$+4      	;abs 0x4038

00004036 <.Loc.61.1>:
    4036:	30 41       	ret			

Disassembly of section .text:

00004038 <_cstart>:
    4038:	3e 40 00 00 	mov	#0,	r14	;
    403c:	3d 40 00 00 	mov	#0,	r13	;
    4040:	3c 40 00 00 	mov	#0,	r12	;
    4044:	b0 12 9c 43 	call	#17308		;#0x439c

00004048 <.LVL0>:
    4048:	3e 40 00 00 	mov	#0,	r14	;
    404c:	4d 43       	clr.b	r13		;
    404e:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4052:	b0 12 ae 43 	call	#17326		;#0x43ae

00004056 <.LVL1>:
    4056:	b0 12 8a 43 	call	#17290		;#0x438a

0000405a <.LVL2>:
    405a:	4d 43       	clr.b	r13		;
    405c:	4c 43       	clr.b	r12		;
    405e:	b0 12 5a 43 	call	#17242		;#0x435a

00004062 <.L2>:
    4062:	ff 3f       	jmp	$+0      	;abs 0x4062

00004064 <sort_array>:
    4064:	31 80   	sub	#18,	r1	;#0x0012

00004066 <L0^A>:
    4066:	12 00       	mova	@r0+,	r2	;
    4068:	81 4c 04 00 	mov	r12,	4(r1)	;
    406c:	81 4d 00 00 	mov	r13,	0(r1)	;
    4070:	81 4e 02 00 	mov	r14,	2(r1)	;
    4074:	91 43 0e 00 	mov	#1,	14(r1)	;r3 As==01, 0x000e
    4078:	81 43 10 00 	mov	#0,	16(r1)	;r3 As==00, 0x0010
    407c:	55 3c       	jmp	$+172    	;abs 0x4128

0000407e <.L8>:
    407e:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    4082:	0c 5c       	rla	r12		;
    4084:	0c 5c       	rla	r12		;
    4086:	1c 51 04 00 	add	4(r1),	r12	;
    408a:	a1 4c 06 00 	mov	@r12,	6(r1)	;
    408e:	91 4c 02 00 	mov	2(r12),	8(r1)	;
    4092:	08 00 
    4094:	1c 41 0e 00 	mov	14(r1),	r12	;0x0000e
    4098:	1d 41 10 00 	mov	16(r1),	r13	;0x00010
    409c:	3c 53       	add	#-1,	r12	;r3 As==11
    409e:	3d 63       	addc	#-1,	r13	;r3 As==11
    40a0:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    40a4:	81 4d 0c 00 	mov	r13,	12(r1)	; 0x000c
    40a8:	19 3c       	jmp	$+52     	;abs 0x40dc

000040aa <.L6>:
    40aa:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    40ae:	0c 5c       	rla	r12		;
    40b0:	0c 5c       	rla	r12		;
    40b2:	1c 51 04 00 	add	4(r1),	r12	;
    40b6:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    40ba:	1d 53       	inc	r13		;
    40bc:	0d 5d       	rla	r13		;
    40be:	0d 5d       	rla	r13		;
    40c0:	1e 41 04 00 	mov	4(r1),	r14	;
    40c4:	0e 5d       	add	r13,	r14	;
    40c6:	1d 4c 02 00 	mov	2(r12),	r13	;
    40ca:	2c 4c       	mov	@r12,	r12	;
    40cc:	8e 4c 00 00 	mov	r12,	0(r14)	;
    40d0:	8e 4d 02 00 	mov	r13,	2(r14)	;
    40d4:	b1 53 0a 00 	add	#-1,	10(r1)	;r3 As==11, 0x000a
    40d8:	b1 63 0c 00 	addc	#-1,	12(r1)	;r3 As==11, 0x000c

000040dc <.L3>:
    40dc:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    40e0:	12 38       	jl	$+38     	;abs 0x4106
    40e2:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    40e6:	0c 5c       	rla	r12		;
    40e8:	0c 5c       	rla	r12		;
    40ea:	1c 51 04 00 	add	4(r1),	r12	;
    40ee:	1d 4c 02 00 	mov	2(r12),	r13	;
    40f2:	2c 4c       	mov	@r12,	r12	;
    40f4:	81 9d 08 00 	cmp	r13,	8(r1)	;
    40f8:	d8 3b       	jl	$-78     	;abs 0x40aa
    40fa:	81 9d 08 00 	cmp	r13,	8(r1)	;
    40fe:	03 20       	jnz	$+8      	;abs 0x4106
    4100:	81 9c 06 00 	cmp	r12,	6(r1)	;
    4104:	d2 2b       	jnc	$-90     	;abs 0x40aa

00004106 <.L4>:
    4106:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    410a:	1c 53       	inc	r12		;
    410c:	0c 5c       	rla	r12		;
    410e:	0c 5c       	rla	r12		;
    4110:	1c 51 04 00 	add	4(r1),	r12	;
    4114:	9c 41 06 00 	mov	6(r1),	0(r12)	;
    4118:	00 00 
    411a:	9c 41 08 00 	mov	8(r1),	2(r12)	;
    411e:	02 00 
    4120:	91 53 0e 00 	inc	14(r1)		;
    4124:	81 63 10 00 	adc	16(r1)		;

00004128 <.L2>:
    4128:	91 91 02 00 	cmp	2(r1),	16(r1)	; 0x0010
    412c:	10 00 
    412e:	a7 3b       	jl	$-176    	;abs 0x407e
    4130:	91 91 10 00 	cmp	16(r1),	2(r1)	;0x00010
    4134:	02 00 
    4136:	03 20       	jnz	$+8      	;abs 0x413e
    4138:	a1 91 0e 00 	cmp	@r1,	14(r1)	; 0x000e
    413c:	a0 2b       	jnc	$-190    	;abs 0x407e

0000413e <.L10>:
    413e:	03 43       	nop			
    4140:	31 50 12 00 	add	#18,	r1	;#0x0012
    4144:	30 41       	ret			

00004146 <binary_search>:
    4146:	21 83       	decd	r1		;
    4148:	91 41 02 00 	mov	2(r1),	0(r1)	;
    414c:	00 00 
    414e:	09 12       	push	r9		;
    4150:	08 12       	push	r8		;
    4152:	07 12       	push	r7		;
    4154:	06 12       	push	r6		;
    4156:	31 80 0a 00 	sub	#10,	r1	;#0x000a
    415a:	81 4c 04 00 	mov	r12,	4(r1)	;
    415e:	81 4d 00 00 	mov	r13,	0(r1)	;
    4162:	81 4e 02 00 	mov	r14,	2(r1)	;
    4166:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    416a:	58 3c       	jmp	$+178    	;abs 0x421c

0000416c <.L17>:
    416c:	18 41 14 00 	mov	20(r1),	r8	;0x00014
    4170:	19 41 16 00 	mov	22(r1),	r9	;0x00016
    4174:	28 81       	sub	@r1,	r8	;
    4176:	19 71 02 00 	subc	2(r1),	r9	;
    417a:	0c 49       	mov	r9,	r12	;
    417c:	b0 12 0e 44 	call	#17422		;#0x440e
    4180:	0d 43       	clr	r13		;
    4182:	06 4c       	mov	r12,	r6	;
    4184:	06 58       	add	r8,	r6	;
    4186:	07 4d       	mov	r13,	r7	;
    4188:	07 69       	addc	r9,	r7	;
    418a:	0c 46       	mov	r6,	r12	;
    418c:	0d 47       	mov	r7,	r13	;
    418e:	0d 11       	rra	r13		;
    4190:	0c 10       	rrc	r12		;
    4192:	0e 4c       	mov	r12,	r14	;
    4194:	0f 4d       	mov	r13,	r15	;
    4196:	2e 51       	add	@r1,	r14	;
    4198:	1f 61 02 00 	addc	2(r1),	r15	;
    419c:	81 4e 06 00 	mov	r14,	6(r1)	;
    41a0:	81 4f 08 00 	mov	r15,	8(r1)	;
    41a4:	1c 41 06 00 	mov	6(r1),	r12	;
    41a8:	0c 5c       	rla	r12		;
    41aa:	0c 5c       	rla	r12		;
    41ac:	1c 51 04 00 	add	4(r1),	r12	;
    41b0:	1d 4c 02 00 	mov	2(r12),	r13	;
    41b4:	2c 4c       	mov	@r12,	r12	;
    41b6:	81 9c 18 00 	cmp	r12,	24(r1)	; 0x0018
    41ba:	08 20       	jnz	$+18     	;abs 0x41cc
    41bc:	81 9d 1a 00 	cmp	r13,	26(r1)	; 0x001a
    41c0:	05 20       	jnz	$+12     	;abs 0x41cc
    41c2:	1c 41 06 00 	mov	6(r1),	r12	;
    41c6:	1d 41 08 00 	mov	8(r1),	r13	;
    41ca:	35 3c       	jmp	$+108    	;abs 0x4236

000041cc <.L13>:
    41cc:	1c 41 06 00 	mov	6(r1),	r12	;
    41d0:	0c 5c       	rla	r12		;
    41d2:	0c 5c       	rla	r12		;
    41d4:	1c 51 04 00 	add	4(r1),	r12	;
    41d8:	1d 4c 02 00 	mov	2(r12),	r13	;
    41dc:	2c 4c       	mov	@r12,	r12	;
    41de:	0e 4d       	mov	r13,	r14	;
    41e0:	1e 91 1a 00 	cmp	26(r1),	r14	;0x0001a
    41e4:	06 38       	jl	$+14     	;abs 0x41f2
    41e6:	81 9d 1a 00 	cmp	r13,	26(r1)	; 0x001a
    41ea:	0e 20       	jnz	$+30     	;abs 0x4208
    41ec:	1c 91 18 00 	cmp	24(r1),	r12	;0x00018
    41f0:	0b 2c       	jc	$+24     	;abs 0x4208

000041f2 <.L19>:
    41f2:	1c 41 06 00 	mov	6(r1),	r12	;
    41f6:	1d 41 08 00 	mov	8(r1),	r13	;
    41fa:	1c 53       	inc	r12		;
    41fc:	0d 63       	adc	r13		;
    41fe:	81 4c 00 00 	mov	r12,	0(r1)	;
    4202:	81 4d 02 00 	mov	r13,	2(r1)	;
    4206:	0a 3c       	jmp	$+22     	;abs 0x421c

00004208 <.L15>:
    4208:	1d 41 06 00 	mov	6(r1),	r13	;
    420c:	1e 41 08 00 	mov	8(r1),	r14	;
    4210:	3d 53       	add	#-1,	r13	;r3 As==11
    4212:	3e 63       	addc	#-1,	r14	;r3 As==11
    4214:	81 4d 14 00 	mov	r13,	20(r1)	; 0x0014
    4218:	81 4e 16 00 	mov	r14,	22(r1)	; 0x0016

0000421c <.L12>:
    421c:	91 91 02 00 	cmp	2(r1),	22(r1)	; 0x0016
    4220:	16 00 
    4222:	07 38       	jl	$+16     	;abs 0x4232
    4224:	91 91 16 00 	cmp	22(r1),	2(r1)	;0x00016
    4228:	02 00 
    422a:	a0 23       	jnz	$-190    	;abs 0x416c
    422c:	a1 91 14 00 	cmp	@r1,	20(r1)	; 0x0014
    4230:	9d 2f       	jc	$-196    	;abs 0x416c

00004232 <.L20>:
    4232:	3c 43       	mov	#-1,	r12	;r3 As==11
    4234:	3d 43       	mov	#-1,	r13	;r3 As==11

00004236 <.L14>:
    4236:	31 50 0a 00 	add	#10,	r1	;#0x000a
    423a:	36 41       	pop	r6		;
    423c:	37 41       	pop	r7		;
    423e:	38 41       	pop	r8		;
    4240:	39 41       	pop	r9		;
    4242:	a1 41 02 00 	mov	@r1,	2(r1)	;
    4246:	21 53       	incd	r1		;
    4248:	30 41       	ret			

0000424a <benchmark_main>:
    424a:	0a 12       	push	r10		;
    424c:	09 12       	push	r9		;
    424e:	08 12       	push	r8		;
    4250:	07 12       	push	r7		;
    4252:	06 12       	push	r6		;
    4254:	05 12       	push	r5		;
    4256:	04 12       	push	r4		;
    4258:	04 41       	mov	r1,	r4	;
    425a:	31 80 1a 00 	sub	#26,	r1	;#0x001a
    425e:	05 41       	mov	r1,	r5	;
    4260:	0c 41       	mov	r1,	r12	;
    4262:	0a 4c       	mov	r12,	r10	;
    4264:	a4 42 f8 ff 	mov	#4,	-8(r4)	;r2 As==10, 0xfff8
    4268:	84 43 fa ff 	mov	#0,	-6(r4)	;r3 As==00, 0xfffa
    426c:	16 44 f8 ff 	mov	-8(r4),	r6	;
    4270:	17 44 fa ff 	mov	-6(r4),	r7	;
    4274:	0c 46       	mov	r6,	r12	;
    4276:	3c 53       	add	#-1,	r12	;r3 As==11
    4278:	84 4c f6 ff 	mov	r12,	-10(r4)	; 0xfff6
    427c:	0c 46       	mov	r6,	r12	;
    427e:	0d 43       	clr	r13		;
    4280:	b0 12 f8 43 	call	#17400		;#0x43f8
    4284:	0c 46       	mov	r6,	r12	;
    4286:	0d 43       	clr	r13		;
    4288:	b0 12 f8 43 	call	#17400		;#0x43f8
    428c:	0c 46       	mov	r6,	r12	;
    428e:	0c 5c       	rla	r12		;
    4290:	0c 5c       	rla	r12		;
    4292:	1c 53       	inc	r12		;
    4294:	12 c3       	clrc			
    4296:	0c 10       	rrc	r12		;
    4298:	0c 5c       	rla	r12		;
    429a:	01 8c       	sub	r12,	r1	;
    429c:	0c 41       	mov	r1,	r12	;
    429e:	3c 50 06 00 	add	#6,	r12	;
    42a2:	1c 53       	inc	r12		;
    42a4:	12 c3       	clrc			
    42a6:	0c 10       	rrc	r12		;
    42a8:	0c 5c       	rla	r12		;
    42aa:	84 4c f4 ff 	mov	r12,	-12(r4)	; 0xfff4
    42ae:	84 43 fc ff 	mov	#0,	-4(r4)	;r3 As==00, 0xfffc
    42b2:	84 43 fe ff 	mov	#0,	-2(r4)	;r3 As==00, 0xfffe
    42b6:	11 3c       	jmp	$+36     	;abs 0x42da

000042b8 <.L23>:
    42b8:	b0 12 62 43 	call	#17250		;#0x4362
    42bc:	1f 44 f4 ff 	mov	-12(r4),r15	;0xfffffff4
    42c0:	1e 44 fc ff 	mov	-4(r4),	r14	;
    42c4:	0e 5e       	rla	r14		;
    42c6:	0e 5e       	rla	r14		;
    42c8:	0e 5f       	add	r15,	r14	;
    42ca:	8e 4c 00 00 	mov	r12,	0(r14)	;
    42ce:	8e 4d 02 00 	mov	r13,	2(r14)	;
    42d2:	94 53 fc ff 	inc	-4(r4)		;
    42d6:	84 63 fe ff 	adc	-2(r4)		;

000042da <.L22>:
    42da:	94 94 fa ff 	cmp	-6(r4),	-2(r4)	; 0xfffe
    42de:	fe ff 
    42e0:	eb 3b       	jl	$-40     	;abs 0x42b8
    42e2:	94 94 fe ff 	cmp	-2(r4),	-6(r4)	; 0xfffa
    42e6:	fa ff 
    42e8:	04 20       	jnz	$+10     	;abs 0x42f2
    42ea:	94 94 f8 ff 	cmp	-8(r4),	-4(r4)	; 0xfffc
    42ee:	fc ff 
    42f0:	e3 2b       	jnc	$-56     	;abs 0x42b8

000042f2 <.L26>:
    42f2:	1c 44 f4 ff 	mov	-12(r4),r12	;0xfffffff4
    42f6:	1d 44 f8 ff 	mov	-8(r4),	r13	;
    42fa:	1e 44 fa ff 	mov	-6(r4),	r14	;
    42fe:	b0 12 64 40 	call	#16484		;#0x4064
    4302:	b0 12 62 43 	call	#17250		;#0x4362
    4306:	84 4c f0 ff 	mov	r12,	-16(r4)	; 0xfff0
    430a:	84 4d f2 ff 	mov	r13,	-14(r4)	; 0xfff2
    430e:	1c 44 f4 ff 	mov	-12(r4),r12	;0xfffffff4
    4312:	18 44 f8 ff 	mov	-8(r4),	r8	;
    4316:	38 53       	add	#-1,	r8	;r3 As==11
    4318:	19 44 fa ff 	mov	-6(r4),	r9	;
    431c:	39 63       	addc	#-1,	r9	;r3 As==11
    431e:	91 44 f0 ff 	mov	-16(r4),2(r1)	;0xfffffff0
    4322:	02 00 
    4324:	91 44 f2 ff 	mov	-14(r4),4(r1)	;0xfffffff2
    4328:	04 00 
    432a:	81 49 00 00 	mov	r9,	0(r1)	;
    432e:	0f 48       	mov	r8,	r15	;
    4330:	4d 43       	clr.b	r13		;
    4332:	4e 43       	clr.b	r14		;
    4334:	b0 12 46 41 	call	#16710		;#0x4146
    4338:	84 4c ec ff 	mov	r12,	-20(r4)	; 0xffec
    433c:	84 4d ee ff 	mov	r13,	-18(r4)	; 0xffee
    4340:	1c 44 ec ff 	mov	-20(r4),r12	;0xffffffec
    4344:	1d 44 ee ff 	mov	-18(r4),r13	;0xffffffee
    4348:	b0 12 6c 43 	call	#17260		;#0x436c
    434c:	4c 43       	clr.b	r12		;
    434e:	4d 43       	clr.b	r13		;
    4350:	01 4a       	mov	r10,	r1	;
    4352:	01 45       	mov	r5,	r1	;
    4354:	31 50 1a 00 	add	#26,	r1	;#0x001a
    4358:	33 3c       	jmp	$+104    	;abs 0x43c0

0000435a <main>:
    435a:	b0 12 4a 42 	call	#16970		;#0x424a
    435e:	4c 43       	clr.b	r12		;
    4360:	30 41       	ret			

00004362 <getchar_uart>:
    4362:	6c 43       	mov.b	#2,	r12	;r3 As==10
    4364:	1d 4c 02 00 	mov	2(r12),	r13	;
    4368:	2c 4c       	mov	@r12,	r12	;
    436a:	30 41       	ret			

0000436c <putchar_uart>:
    436c:	21 82       	sub	#4,	r1	;r2 As==10
    436e:	81 4c 00 00 	mov	r12,	0(r1)	;
    4372:	81 4d 02 00 	mov	r13,	2(r1)	;
    4376:	7c 40 06 00 	mov.b	#6,	r12	;
    437a:	ac 41 00 00 	mov	@r1,	0(r12)	;
    437e:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    4382:	02 00 
    4384:	03 43       	nop			
    4386:	21 52       	add	#4,	r1	;r2 As==10
    4388:	30 41       	ret			

0000438a <__libc_init_array>:
    438a:	3c 40 4c 44 	mov	#17484,	r12	;#0x444c

0000438e <.L2>:
    438e:	3c 90 4c 44 	cmp	#17484,	r12	;#0x444c
    4392:	01 20       	jnz	$+4      	;abs 0x4396

00004394 <.Loc.49.1>:
    4394:	30 41       	ret			

00004396 <.L3>:
    4396:	3d 4c       	mov	@r12+,	r13	;

00004398 <.LVL3>:
    4398:	8d 12       	call	r13		;

0000439a <.LVL4>:
    439a:	f9 3f       	jmp	$-12     	;abs 0x438e

0000439c <memcpy>:
    439c:	0f 4c       	mov	r12,	r15	;

0000439e <L0^A>:
    439e:	0e 5d       	add	r13,	r14	;

000043a0 <.L2>:
    43a0:	0d 9e       	cmp	r14,	r13	;
    43a2:	01 20       	jnz	$+4      	;abs 0x43a6

000043a4 <.Loc.149.1>:
    43a4:	30 41       	ret			

000043a6 <.L3>:
    43a6:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000043aa <.LVL4>:
    43aa:	1f 53       	inc	r15		;
    43ac:	f9 3f       	jmp	$-12     	;abs 0x43a0

000043ae <memset>:
    43ae:	0e 5c       	add	r12,	r14	;

000043b0 <L0^A>:
    43b0:	0f 4c       	mov	r12,	r15	;

000043b2 <.L2>:
    43b2:	0f 9e       	cmp	r14,	r15	;
    43b4:	01 20       	jnz	$+4      	;abs 0x43b8

000043b6 <.Loc.111.1>:
    43b6:	30 41       	ret			

000043b8 <.L3>:
    43b8:	1f 53       	inc	r15		;

000043ba <.LVL4>:
    43ba:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    43be:	f9 3f       	jmp	$-12     	;abs 0x43b2

000043c0 <__mspabi_func_epilog_7>:
    43c0:	34 41       	pop	r4		;

000043c2 <__mspabi_func_epilog_6>:
    43c2:	35 41       	pop	r5		;

000043c4 <__mspabi_func_epilog_5>:
    43c4:	36 41       	pop	r6		;

000043c6 <__mspabi_func_epilog_4>:
    43c6:	37 41       	pop	r7		;

000043c8 <__mspabi_func_epilog_3>:
    43c8:	38 41       	pop	r8		;

000043ca <__mspabi_func_epilog_2>:
    43ca:	39 41       	pop	r9		;

000043cc <__mspabi_func_epilog_1>:
    43cc:	3a 41       	pop	r10		;
    43ce:	30 41       	ret			

000043d0 <__mspabi_slll_15>:
    43d0:	0c 5c       	rla	r12		;
    43d2:	0d 6d       	rlc	r13		;

000043d4 <__mspabi_slll_14>:
    43d4:	0c 5c       	rla	r12		;
    43d6:	0d 6d       	rlc	r13		;

000043d8 <__mspabi_slll_13>:
    43d8:	0c 5c       	rla	r12		;
    43da:	0d 6d       	rlc	r13		;

000043dc <__mspabi_slll_12>:
    43dc:	0c 5c       	rla	r12		;
    43de:	0d 6d       	rlc	r13		;

000043e0 <__mspabi_slll_11>:
    43e0:	0c 5c       	rla	r12		;
    43e2:	0d 6d       	rlc	r13		;

000043e4 <__mspabi_slll_10>:
    43e4:	0c 5c       	rla	r12		;
    43e6:	0d 6d       	rlc	r13		;

000043e8 <__mspabi_slll_9>:
    43e8:	0c 5c       	rla	r12		;
    43ea:	0d 6d       	rlc	r13		;

000043ec <__mspabi_slll_8>:
    43ec:	0c 5c       	rla	r12		;
    43ee:	0d 6d       	rlc	r13		;

000043f0 <__mspabi_slll_7>:
    43f0:	0c 5c       	rla	r12		;
    43f2:	0d 6d       	rlc	r13		;

000043f4 <__mspabi_slll_6>:
    43f4:	0c 5c       	rla	r12		;
    43f6:	0d 6d       	rlc	r13		;

000043f8 <__mspabi_slll_5>:
    43f8:	0c 5c       	rla	r12		;
    43fa:	0d 6d       	rlc	r13		;

000043fc <__mspabi_slll_4>:
    43fc:	0c 5c       	rla	r12		;
    43fe:	0d 6d       	rlc	r13		;

00004400 <__mspabi_slll_3>:
    4400:	0c 5c       	rla	r12		;
    4402:	0d 6d       	rlc	r13		;

00004404 <__mspabi_slll_2>:
    4404:	0c 5c       	rla	r12		;
    4406:	0d 6d       	rlc	r13		;

00004408 <__mspabi_slll_1>:
    4408:	0c 5c       	rla	r12		;
    440a:	0d 6d       	rlc	r13		;
    440c:	30 41       	ret			

0000440e <__mspabi_srli_15>:
    440e:	12 c3       	clrc			
    4410:	0c 10       	rrc	r12		;

00004412 <__mspabi_srli_14>:
    4412:	12 c3       	clrc			
    4414:	0c 10       	rrc	r12		;

00004416 <__mspabi_srli_13>:
    4416:	12 c3       	clrc			
    4418:	0c 10       	rrc	r12		;

0000441a <__mspabi_srli_12>:
    441a:	12 c3       	clrc			
    441c:	0c 10       	rrc	r12		;

0000441e <__mspabi_srli_11>:
    441e:	12 c3       	clrc			
    4420:	0c 10       	rrc	r12		;

00004422 <__mspabi_srli_10>:
    4422:	12 c3       	clrc			
    4424:	0c 10       	rrc	r12		;

00004426 <__mspabi_srli_9>:
    4426:	12 c3       	clrc			
    4428:	0c 10       	rrc	r12		;

0000442a <__mspabi_srli_8>:
    442a:	12 c3       	clrc			
    442c:	0c 10       	rrc	r12		;

0000442e <__mspabi_srli_7>:
    442e:	12 c3       	clrc			
    4430:	0c 10       	rrc	r12		;

00004432 <__mspabi_srli_6>:
    4432:	12 c3       	clrc			
    4434:	0c 10       	rrc	r12		;

00004436 <__mspabi_srli_5>:
    4436:	12 c3       	clrc			
    4438:	0c 10       	rrc	r12		;

0000443a <__mspabi_srli_4>:
    443a:	12 c3       	clrc			
    443c:	0c 10       	rrc	r12		;

0000443e <__mspabi_srli_3>:
    443e:	12 c3       	clrc			
    4440:	0c 10       	rrc	r12		;

00004442 <__mspabi_srli_2>:
    4442:	12 c3       	clrc			
    4444:	0c 10       	rrc	r12		;

00004446 <__mspabi_srli_1>:
    4446:	12 c3       	clrc			
    4448:	0c 10       	rrc	r12		;
    444a:	30 41       	ret			

Disassembly of section .stack:

20000000 <.stack>:
	...

