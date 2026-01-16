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
    4044:	b0 12 92 42 	call	#17042		;#0x4292

00004048 <.LVL0>:
    4048:	3e 40 00 00 	mov	#0,	r14	;
    404c:	4d 43       	clr.b	r13		;
    404e:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4052:	b0 12 a4 42 	call	#17060		;#0x42a4

00004056 <.LVL1>:
    4056:	b0 12 80 42 	call	#17024		;#0x4280

0000405a <.LVL2>:
    405a:	4d 43       	clr.b	r13		;
    405c:	4c 43       	clr.b	r12		;
    405e:	b0 12 50 42 	call	#16976		;#0x4250

00004062 <.L2>:
    4062:	ff 3f       	jmp	$+0      	;abs 0x4062

00004064 <insertionSort>:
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

00004146 <benchmark_main>:
    4146:	0a 12       	push	r10		;
    4148:	09 12       	push	r9		;
    414a:	08 12       	push	r8		;
    414c:	07 12       	push	r7		;
    414e:	04 12       	push	r4		;
    4150:	04 41       	mov	r1,	r4	;
    4152:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    4156:	07 41       	mov	r1,	r7	;
    4158:	0c 41       	mov	r1,	r12	;
    415a:	0a 4c       	mov	r12,	r10	;
    415c:	a4 42 f8 ff 	mov	#4,	-8(r4)	;r2 As==10, 0xfff8
    4160:	84 43 fa ff 	mov	#0,	-6(r4)	;r3 As==00, 0xfffa
    4164:	18 44 f8 ff 	mov	-8(r4),	r8	;
    4168:	19 44 fa ff 	mov	-6(r4),	r9	;
    416c:	0c 48       	mov	r8,	r12	;
    416e:	3c 53       	add	#-1,	r12	;r3 As==11
    4170:	84 4c f6 ff 	mov	r12,	-10(r4)	; 0xfff6
    4174:	0c 48       	mov	r8,	r12	;
    4176:	0d 43       	clr	r13		;
    4178:	b0 12 de 42 	call	#17118		;#0x42de
    417c:	0c 48       	mov	r8,	r12	;
    417e:	0d 43       	clr	r13		;
    4180:	b0 12 de 42 	call	#17118		;#0x42de
    4184:	0c 48       	mov	r8,	r12	;
    4186:	0c 5c       	rla	r12		;
    4188:	0c 5c       	rla	r12		;
    418a:	1c 53       	inc	r12		;
    418c:	12 c3       	clrc			
    418e:	0c 10       	rrc	r12		;
    4190:	0c 5c       	rla	r12		;
    4192:	01 8c       	sub	r12,	r1	;
    4194:	0c 41       	mov	r1,	r12	;
    4196:	1c 53       	inc	r12		;
    4198:	12 c3       	clrc			
    419a:	0c 10       	rrc	r12		;
    419c:	0c 5c       	rla	r12		;
    419e:	84 4c f4 ff 	mov	r12,	-12(r4)	; 0xfff4
    41a2:	84 43 fc ff 	mov	#0,	-4(r4)	;r3 As==00, 0xfffc
    41a6:	84 43 fe ff 	mov	#0,	-2(r4)	;r3 As==00, 0xfffe
    41aa:	11 3c       	jmp	$+36     	;abs 0x41ce

000041ac <.L13>:
    41ac:	b0 12 58 42 	call	#16984		;#0x4258
    41b0:	1f 44 f4 ff 	mov	-12(r4),r15	;0xfffffff4
    41b4:	1e 44 fc ff 	mov	-4(r4),	r14	;
    41b8:	0e 5e       	rla	r14		;
    41ba:	0e 5e       	rla	r14		;
    41bc:	0e 5f       	add	r15,	r14	;
    41be:	8e 4c 00 00 	mov	r12,	0(r14)	;
    41c2:	8e 4d 02 00 	mov	r13,	2(r14)	;
    41c6:	94 53 fc ff 	inc	-4(r4)		;
    41ca:	84 63 fe ff 	adc	-2(r4)		;

000041ce <.L12>:
    41ce:	94 94 fa ff 	cmp	-6(r4),	-2(r4)	; 0xfffe
    41d2:	fe ff 
    41d4:	eb 3b       	jl	$-40     	;abs 0x41ac
    41d6:	94 94 fe ff 	cmp	-2(r4),	-6(r4)	; 0xfffa
    41da:	fa ff 
    41dc:	04 20       	jnz	$+10     	;abs 0x41e6
    41de:	94 94 f8 ff 	cmp	-8(r4),	-4(r4)	; 0xfffc
    41e2:	fc ff 
    41e4:	e3 2b       	jnc	$-56     	;abs 0x41ac

000041e6 <.L19>:
    41e6:	1c 44 f4 ff 	mov	-12(r4),r12	;0xfffffff4
    41ea:	1d 44 f8 ff 	mov	-8(r4),	r13	;
    41ee:	1e 44 fa ff 	mov	-6(r4),	r14	;
    41f2:	b0 12 64 40 	call	#16484		;#0x4064
    41f6:	84 43 fc ff 	mov	#0,	-4(r4)	;r3 As==00, 0xfffc
    41fa:	84 43 fe ff 	mov	#0,	-2(r4)	;r3 As==00, 0xfffe
    41fe:	10 3c       	jmp	$+34     	;abs 0x4220

00004200 <.L16>:
    4200:	1d 44 f4 ff 	mov	-12(r4),r13	;0xfffffff4
    4204:	1c 44 fc ff 	mov	-4(r4),	r12	;
    4208:	0c 5c       	rla	r12		;
    420a:	0c 5c       	rla	r12		;
    420c:	0c 5d       	add	r13,	r12	;
    420e:	1d 4c 02 00 	mov	2(r12),	r13	;
    4212:	2c 4c       	mov	@r12,	r12	;
    4214:	b0 12 62 42 	call	#16994		;#0x4262
    4218:	94 53 fc ff 	inc	-4(r4)		;
    421c:	84 63 fe ff 	adc	-2(r4)		;

00004220 <.L15>:
    4220:	94 94 fa ff 	cmp	-6(r4),	-2(r4)	; 0xfffe
    4224:	fe ff 
    4226:	ec 3b       	jl	$-38     	;abs 0x4200
    4228:	94 94 fe ff 	cmp	-2(r4),	-6(r4)	; 0xfffa
    422c:	fa ff 
    422e:	04 20       	jnz	$+10     	;abs 0x4238
    4230:	94 94 f8 ff 	cmp	-8(r4),	-4(r4)	; 0xfffc
    4234:	fc ff 
    4236:	e4 2b       	jnc	$-54     	;abs 0x4200

00004238 <.L20>:
    4238:	4c 43       	clr.b	r12		;
    423a:	4d 43       	clr.b	r13		;
    423c:	01 4a       	mov	r10,	r1	;
    423e:	01 47       	mov	r7,	r1	;
    4240:	31 50 0c 00 	add	#12,	r1	;#0x000c
    4244:	34 41       	pop	r4		;
    4246:	37 41       	pop	r7		;
    4248:	38 41       	pop	r8		;
    424a:	39 41       	pop	r9		;
    424c:	3a 41       	pop	r10		;
    424e:	30 41       	ret			

00004250 <main>:
    4250:	b0 12 46 41 	call	#16710		;#0x4146
    4254:	4c 43       	clr.b	r12		;
    4256:	30 41       	ret			

00004258 <getchar_uart>:
    4258:	6c 43       	mov.b	#2,	r12	;r3 As==10
    425a:	1d 4c 02 00 	mov	2(r12),	r13	;
    425e:	2c 4c       	mov	@r12,	r12	;
    4260:	30 41       	ret			

00004262 <putchar_uart>:
    4262:	21 82       	sub	#4,	r1	;r2 As==10
    4264:	81 4c 00 00 	mov	r12,	0(r1)	;
    4268:	81 4d 02 00 	mov	r13,	2(r1)	;
    426c:	7c 40 06 00 	mov.b	#6,	r12	;
    4270:	ac 41 00 00 	mov	@r1,	0(r12)	;
    4274:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    4278:	02 00 
    427a:	03 43       	nop			
    427c:	21 52       	add	#4,	r1	;r2 As==10
    427e:	30 41       	ret			

00004280 <__libc_init_array>:
    4280:	3c 40 f4 42 	mov	#17140,	r12	;#0x42f4

00004284 <.L2>:
    4284:	3c 90 f4 42 	cmp	#17140,	r12	;#0x42f4
    4288:	01 20       	jnz	$+4      	;abs 0x428c

0000428a <.Loc.49.1>:
    428a:	30 41       	ret			

0000428c <.L3>:
    428c:	3d 4c       	mov	@r12+,	r13	;

0000428e <.LVL3>:
    428e:	8d 12       	call	r13		;

00004290 <.LVL4>:
    4290:	f9 3f       	jmp	$-12     	;abs 0x4284

00004292 <memcpy>:
    4292:	0f 4c       	mov	r12,	r15	;

00004294 <L0^A>:
    4294:	0e 5d       	add	r13,	r14	;

00004296 <.L2>:
    4296:	0d 9e       	cmp	r14,	r13	;
    4298:	01 20       	jnz	$+4      	;abs 0x429c

0000429a <.Loc.149.1>:
    429a:	30 41       	ret			

0000429c <.L3>:
    429c:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

000042a0 <.LVL4>:
    42a0:	1f 53       	inc	r15		;
    42a2:	f9 3f       	jmp	$-12     	;abs 0x4296

000042a4 <memset>:
    42a4:	0e 5c       	add	r12,	r14	;

000042a6 <L0^A>:
    42a6:	0f 4c       	mov	r12,	r15	;

000042a8 <.L2>:
    42a8:	0f 9e       	cmp	r14,	r15	;
    42aa:	01 20       	jnz	$+4      	;abs 0x42ae

000042ac <.Loc.111.1>:
    42ac:	30 41       	ret			

000042ae <.L3>:
    42ae:	1f 53       	inc	r15		;

000042b0 <.LVL4>:
    42b0:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    42b4:	f9 3f       	jmp	$-12     	;abs 0x42a8

000042b6 <__mspabi_slll_15>:
    42b6:	0c 5c       	rla	r12		;

000042b8 <L0^A>:
    42b8:	0d 6d       	rlc	r13		;

000042ba <__mspabi_slll_14>:
    42ba:	0c 5c       	rla	r12		;
    42bc:	0d 6d       	rlc	r13		;

000042be <__mspabi_slll_13>:
    42be:	0c 5c       	rla	r12		;
    42c0:	0d 6d       	rlc	r13		;

000042c2 <__mspabi_slll_12>:
    42c2:	0c 5c       	rla	r12		;
    42c4:	0d 6d       	rlc	r13		;

000042c6 <__mspabi_slll_11>:
    42c6:	0c 5c       	rla	r12		;
    42c8:	0d 6d       	rlc	r13		;

000042ca <__mspabi_slll_10>:
    42ca:	0c 5c       	rla	r12		;
    42cc:	0d 6d       	rlc	r13		;

000042ce <__mspabi_slll_9>:
    42ce:	0c 5c       	rla	r12		;
    42d0:	0d 6d       	rlc	r13		;

000042d2 <__mspabi_slll_8>:
    42d2:	0c 5c       	rla	r12		;
    42d4:	0d 6d       	rlc	r13		;

000042d6 <__mspabi_slll_7>:
    42d6:	0c 5c       	rla	r12		;
    42d8:	0d 6d       	rlc	r13		;

000042da <__mspabi_slll_6>:
    42da:	0c 5c       	rla	r12		;
    42dc:	0d 6d       	rlc	r13		;

000042de <__mspabi_slll_5>:
    42de:	0c 5c       	rla	r12		;
    42e0:	0d 6d       	rlc	r13		;

000042e2 <__mspabi_slll_4>:
    42e2:	0c 5c       	rla	r12		;
    42e4:	0d 6d       	rlc	r13		;

000042e6 <__mspabi_slll_3>:
    42e6:	0c 5c       	rla	r12		;
    42e8:	0d 6d       	rlc	r13		;

000042ea <__mspabi_slll_2>:
    42ea:	0c 5c       	rla	r12		;
    42ec:	0d 6d       	rlc	r13		;

000042ee <__mspabi_slll_1>:
    42ee:	0c 5c       	rla	r12		;
    42f0:	0d 6d       	rlc	r13		;
    42f2:	30 41       	ret			

Disassembly of section .stack:

20000000 <.stack>:
	...

