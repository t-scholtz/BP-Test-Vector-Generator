Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 2a 42 	call	#16938		;#0x422a
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <sort_array>:
    401e:	0a 12       	push	r10		;
    4020:	08 12       	push	r8		;
    4022:	07 12       	push	r7		;
    4024:	06 12       	push	r6		;
    4026:	05 12       	push	r5		;
    4028:	04 12       	push	r4		;
    402a:	31 80 06 00 	sub	#6,	r1	;
    402e:	81 4c 00 00 	mov	r12,	0(r1)	;
    4032:	0c 4e       	mov	r14,	r12	;
    4034:	4e 43       	clr.b	r14		;
    4036:	0e 9c       	cmp	r12,	r14	;
    4038:	0b 34       	jge	$+24     	;abs 0x4050

0000403a <.L11>:
    403a:	25 41       	mov	@r1,	r5	;
    403c:	25 52       	add	#4,	r5	;r2 As==10
    403e:	3d 53       	add	#-1,	r13	;r3 As==11
    4040:	81 4d 02 00 	mov	r13,	2(r1)	;
    4044:	3c 63       	addc	#-1,	r12	;r3 As==11
    4046:	81 4c 04 00 	mov	r12,	4(r1)	;
    404a:	46 43       	clr.b	r6		;
    404c:	47 43       	clr.b	r7		;
    404e:	17 3c       	jmp	$+48     	;abs 0x407e

00004050 <.L15>:
    4050:	0c 93       	cmp	#0,	r12	;r3 As==00
    4052:	36 20       	jnz	$+110    	;abs 0x40c0
    4054:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4056:	0e 9d       	cmp	r13,	r14	;
    4058:	f0 2b       	jnc	$-30     	;abs 0x403a
    405a:	32 3c       	jmp	$+102    	;abs 0x40c0

0000405c <.L17>:
    405c:	0d 9a       	cmp	r10,	r13	;
    405e:	02 20       	jnz	$+6      	;abs 0x4064
    4060:	08 9b       	cmp	r11,	r8	;
    4062:	1e 28       	jnc	$+62     	;abs 0x40a0

00004064 <.L4>:
    4064:	1e 53       	inc	r14		;
    4066:	0e 5e       	rla	r14		;
    4068:	0e 5e       	rla	r14		;
    406a:	2e 51       	add	@r1,	r14	;
    406c:	8e 48 00 00 	mov	r8,	0(r14)	;
    4070:	8e 4a 02 00 	mov	r10,	2(r14)	;
    4074:	16 53       	inc	r6		;
    4076:	07 63       	adc	r7		;
    4078:	16 91 02 00 	cmp	2(r1),	r6	;
    407c:	1e 24       	jz	$+62     	;abs 0x40ba

0000407e <.L12>:
    407e:	28 45       	mov	@r5,	r8	;
    4080:	1a 45 02 00 	mov	2(r5),	r10	;
    4084:	0c 45       	mov	r5,	r12	;
    4086:	25 52       	add	#4,	r5	;r2 As==10
    4088:	0e 46       	mov	r6,	r14	;
    408a:	0f 47       	mov	r7,	r15	;
    408c:	07 93       	cmp	#0,	r7	;r3 As==00
    408e:	ea 3b       	jl	$-42     	;abs 0x4064
    4090:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc

00004094 <.L6>:
    4094:	04 4c       	mov	r12,	r4	;
    4096:	2b 4c       	mov	@r12,	r11	;
    4098:	1d 4c 02 00 	mov	2(r12),	r13	;
    409c:	0a 9d       	cmp	r13,	r10	;
    409e:	de 37       	jge	$-66     	;abs 0x405c

000040a0 <.L8>:
    40a0:	84 4b 04 00 	mov	r11,	4(r4)	;
    40a4:	84 4d 06 00 	mov	r13,	6(r4)	;
    40a8:	3e 53       	add	#-1,	r14	;r3 As==11
    40aa:	3f 63       	addc	#-1,	r15	;r3 As==11
    40ac:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc
    40b0:	3e 93       	cmp	#-1,	r14	;r3 As==11
    40b2:	f0 23       	jnz	$-30     	;abs 0x4094
    40b4:	3f 93       	cmp	#-1,	r15	;r3 As==11
    40b6:	ee 23       	jnz	$-34     	;abs 0x4094
    40b8:	d5 3f       	jmp	$-84     	;abs 0x4064

000040ba <.L16>:
    40ba:	17 91 04 00 	cmp	4(r1),	r7	;
    40be:	df 23       	jnz	$-64     	;abs 0x407e

000040c0 <.L1>:
    40c0:	31 50 06 00 	add	#6,	r1	;
    40c4:	34 41       	pop	r4		;
    40c6:	35 41       	pop	r5		;
    40c8:	36 41       	pop	r6		;
    40ca:	37 41       	pop	r7		;
    40cc:	38 41       	pop	r8		;
    40ce:	3a 41       	pop	r10		;
    40d0:	30 41       	ret			

000040d2 <binary_search>:
    40d2:	21 83       	decd	r1		;
    40d4:	91 41 02 00 	mov	2(r1),	0(r1)	;
    40d8:	00 00 
    40da:	0a 12       	push	r10		;
    40dc:	08 12       	push	r8		;
    40de:	07 12       	push	r7		;
    40e0:	06 12       	push	r6		;
    40e2:	05 12       	push	r5		;
    40e4:	04 12       	push	r4		;
    40e6:	31 80 06 00 	sub	#6,	r1	;
    40ea:	81 4c 04 00 	mov	r12,	4(r1)	;
    40ee:	06 4d       	mov	r13,	r6	;
    40f0:	07 4e       	mov	r14,	r7	;
    40f2:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    40f6:	18 41 18 00 	mov	24(r1),	r8	;0x00018
    40fa:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    40fe:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4102:	0c 9e       	cmp	r14,	r12	;
    4104:	05 38       	jl	$+12     	;abs 0x4110
    4106:	1e 91 16 00 	cmp	22(r1),	r14	;0x00016
    410a:	13 20       	jnz	$+40     	;abs 0x4132
    410c:	0f 9d       	cmp	r13,	r15	;
    410e:	11 2c       	jc	$+36     	;abs 0x4132

00004110 <.L27>:
    4110:	3c 43       	mov	#-1,	r12	;r3 As==11
    4112:	3d 43       	mov	#-1,	r13	;r3 As==11
    4114:	46 3c       	jmp	$+142    	;abs 0x41a2

00004116 <.L35>:
    4116:	0e 9a       	cmp	r10,	r14	;
    4118:	31 20       	jnz	$+100    	;abs 0x417c
    411a:	43 3c       	jmp	$+136    	;abs 0x41a2

0000411c <.L29>:
    411c:	06 4c       	mov	r12,	r6	;
    411e:	16 53       	inc	r6		;
    4120:	07 4d       	mov	r13,	r7	;
    4122:	07 63       	adc	r7		;

00004124 <.L24>:
    4124:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4128:	0c 97       	cmp	r7,	r12	;
    412a:	39 38       	jl	$+116    	;abs 0x419e
    412c:	17 91 16 00 	cmp	22(r1),	r7	;0x00016
    4130:	32 24       	jz	$+102    	;abs 0x4196

00004132 <.L31>:
    4132:	14 41 14 00 	mov	20(r1),	r4	;0x00014
    4136:	15 41 16 00 	mov	22(r1),	r5	;0x00016
    413a:	04 86       	sub	r6,	r4	;
    413c:	05 77       	subc	r7,	r5	;
    413e:	0c 45       	mov	r5,	r12	;
    4140:	b0 12 46 42 	call	#16966		;#0x4246
    4144:	0d 43       	clr	r13		;
    4146:	0e 44       	mov	r4,	r14	;
    4148:	0e 5c       	add	r12,	r14	;
    414a:	81 4e 00 00 	mov	r14,	0(r1)	;
    414e:	0e 45       	mov	r5,	r14	;
    4150:	0e 6d       	addc	r13,	r14	;
    4152:	81 4e 02 00 	mov	r14,	2(r1)	;
    4156:	2e 41       	mov	@r1,	r14	;
    4158:	1f 41 02 00 	mov	2(r1),	r15	;
    415c:	0f 11       	rra	r15		;
    415e:	0e 10       	rrc	r14		;
    4160:	0c 4e       	mov	r14,	r12	;
    4162:	0c 56       	add	r6,	r12	;
    4164:	0d 4f       	mov	r15,	r13	;
    4166:	0d 67       	addc	r7,	r13	;
    4168:	0e 4c       	mov	r12,	r14	;
    416a:	0e 5e       	rla	r14		;
    416c:	0e 5e       	rla	r14		;
    416e:	1e 51 04 00 	add	4(r1),	r14	;
    4172:	2f 4e       	mov	@r14,	r15	;
    4174:	1e 4e 02 00 	mov	2(r14),	r14	;
    4178:	0f 98       	cmp	r8,	r15	;
    417a:	cd 27       	jz	$-100    	;abs 0x4116

0000417c <.L28>:
    417c:	0e 9a       	cmp	r10,	r14	;
    417e:	ce 3b       	jl	$-98     	;abs 0x411c
    4180:	0a 9e       	cmp	r14,	r10	;
    4182:	02 20       	jnz	$+6      	;abs 0x4188
    4184:	0f 98       	cmp	r8,	r15	;
    4186:	ca 2b       	jnc	$-106    	;abs 0x411c

00004188 <.L22>:
    4188:	3c 53       	add	#-1,	r12	;r3 As==11
    418a:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    418e:	3d 63       	addc	#-1,	r13	;r3 As==11
    4190:	81 4d 16 00 	mov	r13,	22(r1)	; 0x0016
    4194:	c7 3f       	jmp	$-112    	;abs 0x4124

00004196 <.L34>:
    4196:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    419a:	0c 96       	cmp	r6,	r12	;
    419c:	ca 2f       	jc	$-106    	;abs 0x4132

0000419e <.L30>:
    419e:	3c 43       	mov	#-1,	r12	;r3 As==11
    41a0:	3d 43       	mov	#-1,	r13	;r3 As==11

000041a2 <.L18>:
    41a2:	31 50 06 00 	add	#6,	r1	;
    41a6:	34 41       	pop	r4		;
    41a8:	35 41       	pop	r5		;
    41aa:	36 41       	pop	r6		;
    41ac:	37 41       	pop	r7		;
    41ae:	38 41       	pop	r8		;
    41b0:	3a 41       	pop	r10		;
    41b2:	a1 41 02 00 	mov	@r1,	2(r1)	;
    41b6:	21 53       	incd	r1		;
    41b8:	30 41       	ret			

000041ba <benchmark_main>:
    41ba:	0a 12       	push	r10		;
    41bc:	05 12       	push	r5		;
    41be:	04 12       	push	r4		;
    41c0:	31 80 16 00 	sub	#22,	r1	;#0x0016
    41c4:	0a 41       	mov	r1,	r10	;
    41c6:	3a 50 06 00 	add	#6,	r10	;
    41ca:	04 41       	mov	r1,	r4	;
    41cc:	34 50 16 00 	add	#22,	r4	;#0x0016

000041d0 <.L37>:
    41d0:	b0 12 32 42 	call	#16946		;#0x4232
    41d4:	8a 4c 00 00 	mov	r12,	0(r10)	;
    41d8:	8a 4d 02 00 	mov	r13,	2(r10)	;
    41dc:	2a 52       	add	#4,	r10	;r2 As==10
    41de:	0a 94       	cmp	r4,	r10	;
    41e0:	f7 23       	jnz	$-16     	;abs 0x41d0
    41e2:	6d 42       	mov.b	#4,	r13	;r2 As==10
    41e4:	4e 43       	clr.b	r14		;
    41e6:	0c 41       	mov	r1,	r12	;
    41e8:	3c 50 06 00 	add	#6,	r12	;
    41ec:	b0 12 1e 40 	call	#16414		;#0x401e
    41f0:	b0 12 32 42 	call	#16946		;#0x4232
    41f4:	44 43       	clr.b	r4		;
    41f6:	45 43       	clr.b	r5		;
    41f8:	81 4c 02 00 	mov	r12,	2(r1)	;
    41fc:	81 4d 04 00 	mov	r13,	4(r1)	;
    4200:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4204:	7f 40 03 00 	mov.b	#3,	r15	;
    4208:	0d 44       	mov	r4,	r13	;
    420a:	0e 45       	mov	r5,	r14	;
    420c:	0c 41       	mov	r1,	r12	;
    420e:	3c 50 06 00 	add	#6,	r12	;
    4212:	b0 12 d2 40 	call	#16594		;#0x40d2
    4216:	b0 12 3c 42 	call	#16956		;#0x423c
    421a:	0c 44       	mov	r4,	r12	;
    421c:	0d 45       	mov	r5,	r13	;
    421e:	31 50 16 00 	add	#22,	r1	;#0x0016
    4222:	34 41       	pop	r4		;
    4224:	35 41       	pop	r5		;
    4226:	3a 41       	pop	r10		;
    4228:	30 41       	ret			

0000422a <main>:
    422a:	b0 12 ba 41 	call	#16826		;#0x41ba
    422e:	4c 43       	clr.b	r12		;
    4230:	30 41       	ret			

00004232 <getchar_uart>:
    4232:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4236:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    423a:	30 41       	ret			

0000423c <putchar_uart>:
    423c:	82 4c 06 00 	mov	r12,	&0x0006	;
    4240:	82 4d 08 00 	mov	r13,	&0x0008	;
    4244:	30 41       	ret			

00004246 <__mspabi_srli_15>:
    4246:	12 c3       	clrc			
    4248:	0c 10       	rrc	r12		;

0000424a <__mspabi_srli_14>:
    424a:	12 c3       	clrc			
    424c:	0c 10       	rrc	r12		;

0000424e <__mspabi_srli_13>:
    424e:	12 c3       	clrc			
    4250:	0c 10       	rrc	r12		;

00004252 <__mspabi_srli_12>:
    4252:	12 c3       	clrc			
    4254:	0c 10       	rrc	r12		;

00004256 <__mspabi_srli_11>:
    4256:	12 c3       	clrc			
    4258:	0c 10       	rrc	r12		;

0000425a <__mspabi_srli_10>:
    425a:	12 c3       	clrc			
    425c:	0c 10       	rrc	r12		;

0000425e <__mspabi_srli_9>:
    425e:	12 c3       	clrc			
    4260:	0c 10       	rrc	r12		;

00004262 <__mspabi_srli_8>:
    4262:	12 c3       	clrc			
    4264:	0c 10       	rrc	r12		;

00004266 <__mspabi_srli_7>:
    4266:	12 c3       	clrc			
    4268:	0c 10       	rrc	r12		;

0000426a <__mspabi_srli_6>:
    426a:	12 c3       	clrc			
    426c:	0c 10       	rrc	r12		;

0000426e <__mspabi_srli_5>:
    426e:	12 c3       	clrc			
    4270:	0c 10       	rrc	r12		;

00004272 <__mspabi_srli_4>:
    4272:	12 c3       	clrc			
    4274:	0c 10       	rrc	r12		;

00004276 <__mspabi_srli_3>:
    4276:	12 c3       	clrc			
    4278:	0c 10       	rrc	r12		;

0000427a <__mspabi_srli_2>:
    427a:	12 c3       	clrc			
    427c:	0c 10       	rrc	r12		;

0000427e <__mspabi_srli_1>:
    427e:	12 c3       	clrc			
    4280:	0c 10       	rrc	r12		;
    4282:	30 41       	ret			

