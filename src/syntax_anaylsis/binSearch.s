Disassembly of section .text:

00004010 <_start>:
    4010:	90 12 0a 02 	call	0x020a		;PC rel. 0x421c

00004014 <_exit>:
    4014:	ff 3f       	jmp	$+0      	;abs 0x4014

00004016 <__mspabi_func_epilog_7>:
    4016:	34 41       	pop	r4		;

00004018 <__mspabi_func_epilog_6>:
    4018:	35 41       	pop	r5		;

0000401a <__mspabi_func_epilog_5>:
    401a:	36 41       	pop	r6		;

0000401c <__mspabi_func_epilog_4>:
    401c:	37 41       	pop	r7		;

0000401e <__mspabi_func_epilog_3>:
    401e:	38 41       	pop	r8		;

00004020 <__mspabi_func_epilog_2>:
    4020:	39 41       	pop	r9		;

00004022 <__mspabi_func_epilog_1>:
    4022:	3a 41       	pop	r10		;
    4024:	30 41       	ret			

00004026 <sort_array>:
    4026:	0a 12       	push	r10		;
    4028:	09 12       	push	r9		;
    402a:	08 12       	push	r8		;
    402c:	07 12       	push	r7		;
    402e:	06 12       	push	r6		;
    4030:	05 12       	push	r5		;
    4032:	04 12       	push	r4		;
    4034:	21 82       	sub	#4,	r1	;r2 As==10
    4036:	0f 4d       	mov	r13,	r15	;
    4038:	0d 4e       	mov	r14,	r13	;
    403a:	4e 43       	clr.b	r14		;
    403c:	0e 9d       	cmp	r13,	r14	;
    403e:	0b 34       	jge	$+24     	;abs 0x4056

00004040 <.L11>:
    4040:	05 4c       	mov	r12,	r5	;
    4042:	25 52       	add	#4,	r5	;r2 As==10
    4044:	3f 53       	add	#-1,	r15	;r3 As==11
    4046:	81 4f 00 00 	mov	r15,	0(r1)	;
    404a:	3d 63       	addc	#-1,	r13	;r3 As==11
    404c:	81 4d 02 00 	mov	r13,	2(r1)	;
    4050:	48 43       	clr.b	r8		;
    4052:	49 43       	clr.b	r9		;
    4054:	16 3c       	jmp	$+46     	;abs 0x4082

00004056 <.L15>:
    4056:	0d 93       	cmp	#0,	r13	;r3 As==00
    4058:	37 20       	jnz	$+112    	;abs 0x40c8
    405a:	5e 43       	mov.b	#1,	r14	;r3 As==01
    405c:	0e 9f       	cmp	r15,	r14	;
    405e:	f0 2b       	jnc	$-30     	;abs 0x4040
    4060:	33 3c       	jmp	$+104    	;abs 0x40c8

00004062 <.L17>:
    4062:	0a 97       	cmp	r7,	r10	;
    4064:	02 20       	jnz	$+6      	;abs 0x406a
    4066:	06 9b       	cmp	r11,	r6	;
    4068:	1e 28       	jnc	$+62     	;abs 0x40a6

0000406a <.L4>:
    406a:	1e 53       	inc	r14		;
    406c:	0e 5e       	rla	r14		;
    406e:	0e 5e       	rla	r14		;
    4070:	0e 5c       	add	r12,	r14	;
    4072:	8e 46 00 00 	mov	r6,	0(r14)	;
    4076:	8e 47 02 00 	mov	r7,	2(r14)	;
    407a:	18 53       	inc	r8		;
    407c:	09 63       	adc	r9		;
    407e:	28 91       	cmp	@r1,	r8	;
    4080:	20 24       	jz	$+66     	;abs 0x40c2

00004082 <.L12>:
    4082:	26 45       	mov	@r5,	r6	;
    4084:	17 45 02 00 	mov	2(r5),	r7	;
    4088:	0d 45       	mov	r5,	r13	;
    408a:	25 52       	add	#4,	r5	;r2 As==10
    408c:	0e 48       	mov	r8,	r14	;
    408e:	0f 49       	mov	r9,	r15	;
    4090:	0a 49       	mov	r9,	r10	;
    4092:	09 93       	cmp	#0,	r9	;r3 As==00
    4094:	ea 3b       	jl	$-42     	;abs 0x406a
    4096:	3d 50 fc ff 	add	#-4,	r13	;#0xfffc

0000409a <.L6>:
    409a:	04 4d       	mov	r13,	r4	;
    409c:	2b 4d       	mov	@r13,	r11	;
    409e:	1a 4d 02 00 	mov	2(r13),	r10	;
    40a2:	07 9a       	cmp	r10,	r7	;
    40a4:	de 37       	jge	$-66     	;abs 0x4062

000040a6 <.L8>:
    40a6:	84 4b 04 00 	mov	r11,	4(r4)	;
    40aa:	84 4a 06 00 	mov	r10,	6(r4)	;
    40ae:	3e 53       	add	#-1,	r14	;r3 As==11
    40b0:	3f 63       	addc	#-1,	r15	;r3 As==11
    40b2:	3d 50 fc ff 	add	#-4,	r13	;#0xfffc
    40b6:	3e 93       	cmp	#-1,	r14	;r3 As==11
    40b8:	f0 23       	jnz	$-30     	;abs 0x409a
    40ba:	0a 4f       	mov	r15,	r10	;
    40bc:	3f 93       	cmp	#-1,	r15	;r3 As==11
    40be:	ed 23       	jnz	$-36     	;abs 0x409a
    40c0:	d4 3f       	jmp	$-86     	;abs 0x406a

000040c2 <.L16>:
    40c2:	19 91 02 00 	cmp	2(r1),	r9	;
    40c6:	dd 23       	jnz	$-68     	;abs 0x4082

000040c8 <.L1>:
    40c8:	21 52       	add	#4,	r1	;r2 As==10
    40ca:	a5 3f       	jmp	$-180    	;abs 0x4016

000040cc <binary_search>:
    40cc:	21 83       	decd	r1		;
    40ce:	91 41 02 00 	mov	2(r1),	0(r1)	;
    40d2:	00 00 
    40d4:	0a 12       	push	r10		;
    40d6:	09 12       	push	r9		;
    40d8:	08 12       	push	r8		;
    40da:	07 12       	push	r7		;
    40dc:	06 12       	push	r6		;
    40de:	05 12       	push	r5		;
    40e0:	04 12       	push	r4		;
    40e2:	21 82       	sub	#4,	r1	;r2 As==10
    40e4:	81 4c 02 00 	mov	r12,	2(r1)	;
    40e8:	08 4d       	mov	r13,	r8	;
    40ea:	09 4e       	mov	r14,	r9	;
    40ec:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    40f0:	91 41 18 00 	mov	24(r1),	0(r1)	;0x00018
    40f4:	00 00 
    40f6:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    40fa:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    40fe:	0c 9e       	cmp	r14,	r12	;
    4100:	05 38       	jl	$+12     	;abs 0x410c
    4102:	1e 91 16 00 	cmp	22(r1),	r14	;0x00016
    4106:	13 20       	jnz	$+40     	;abs 0x412e
    4108:	0f 9d       	cmp	r13,	r15	;
    410a:	11 2c       	jc	$+36     	;abs 0x412e

0000410c <.L27>:
    410c:	3c 43       	mov	#-1,	r12	;r3 As==11
    410e:	3d 43       	mov	#-1,	r13	;r3 As==11
    4110:	41 3c       	jmp	$+132    	;abs 0x4194

00004112 <.L35>:
    4112:	0e 9a       	cmp	r10,	r14	;
    4114:	2c 20       	jnz	$+90     	;abs 0x416e
    4116:	3e 3c       	jmp	$+126    	;abs 0x4194

00004118 <.L29>:
    4118:	08 4c       	mov	r12,	r8	;
    411a:	18 53       	inc	r8		;
    411c:	09 4d       	mov	r13,	r9	;
    411e:	09 63       	adc	r9		;

00004120 <.L24>:
    4120:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4124:	0c 99       	cmp	r9,	r12	;
    4126:	34 38       	jl	$+106    	;abs 0x4190
    4128:	19 91 16 00 	cmp	22(r1),	r9	;0x00016
    412c:	2d 24       	jz	$+92     	;abs 0x4188

0000412e <.L31>:
    412e:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    4132:	17 41 16 00 	mov	22(r1),	r7	;0x00016
    4136:	06 88       	sub	r8,	r6	;
    4138:	07 79       	subc	r9,	r7	;
    413a:	0c 47       	mov	r7,	r12	;
    413c:	b0 12 38 42 	call	#16952		;#0x4238
    4140:	0d 43       	clr	r13		;
    4142:	04 4c       	mov	r12,	r4	;
    4144:	04 56       	add	r6,	r4	;
    4146:	05 4d       	mov	r13,	r5	;
    4148:	05 67       	addc	r7,	r5	;
    414a:	0e 44       	mov	r4,	r14	;
    414c:	0f 45       	mov	r5,	r15	;
    414e:	0f 11       	rra	r15		;
    4150:	0e 10       	rrc	r14		;
    4152:	0c 4e       	mov	r14,	r12	;
    4154:	0c 58       	add	r8,	r12	;
    4156:	0d 4f       	mov	r15,	r13	;
    4158:	0d 69       	addc	r9,	r13	;
    415a:	0e 4c       	mov	r12,	r14	;
    415c:	0e 5e       	rla	r14		;
    415e:	0e 5e       	rla	r14		;
    4160:	1e 51 02 00 	add	2(r1),	r14	;
    4164:	2f 4e       	mov	@r14,	r15	;
    4166:	1e 4e 02 00 	mov	2(r14),	r14	;
    416a:	2f 91       	cmp	@r1,	r15	;
    416c:	d2 27       	jz	$-90     	;abs 0x4112

0000416e <.L28>:
    416e:	0e 9a       	cmp	r10,	r14	;
    4170:	d3 3b       	jl	$-88     	;abs 0x4118
    4172:	0a 9e       	cmp	r14,	r10	;
    4174:	02 20       	jnz	$+6      	;abs 0x417a
    4176:	2f 91       	cmp	@r1,	r15	;
    4178:	cf 2b       	jnc	$-96     	;abs 0x4118

0000417a <.L22>:
    417a:	3c 53       	add	#-1,	r12	;r3 As==11
    417c:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    4180:	3d 63       	addc	#-1,	r13	;r3 As==11
    4182:	81 4d 16 00 	mov	r13,	22(r1)	; 0x0016
    4186:	cc 3f       	jmp	$-102    	;abs 0x4120

00004188 <.L34>:
    4188:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    418c:	0c 98       	cmp	r8,	r12	;
    418e:	cf 2f       	jc	$-96     	;abs 0x412e

00004190 <.L30>:
    4190:	3c 43       	mov	#-1,	r12	;r3 As==11
    4192:	3d 43       	mov	#-1,	r13	;r3 As==11

00004194 <.L18>:
    4194:	21 52       	add	#4,	r1	;r2 As==10
    4196:	34 41       	pop	r4		;
    4198:	35 41       	pop	r5		;
    419a:	36 41       	pop	r6		;
    419c:	37 41       	pop	r7		;
    419e:	38 41       	pop	r8		;
    41a0:	39 41       	pop	r9		;
    41a2:	3a 41       	pop	r10		;
    41a4:	a1 41 02 00 	mov	@r1,	2(r1)	;
    41a8:	21 53       	incd	r1		;
    41aa:	30 41       	ret			

000041ac <benchmark_main>:
    41ac:	0a 12       	push	r10		;
    41ae:	05 12       	push	r5		;
    41b0:	04 12       	push	r4		;
    41b2:	31 80 16 00 	sub	#22,	r1	;#0x0016
    41b6:	0a 41       	mov	r1,	r10	;
    41b8:	3a 50 06 00 	add	#6,	r10	;
    41bc:	04 41       	mov	r1,	r4	;
    41be:	34 50 16 00 	add	#22,	r4	;#0x0016

000041c2 <.L37>:
    41c2:	b0 12 24 42 	call	#16932		;#0x4224
    41c6:	8a 4c 00 00 	mov	r12,	0(r10)	;
    41ca:	8a 4d 02 00 	mov	r13,	2(r10)	;
    41ce:	2a 52       	add	#4,	r10	;r2 As==10
    41d0:	0a 94       	cmp	r4,	r10	;
    41d2:	f7 23       	jnz	$-16     	;abs 0x41c2
    41d4:	6d 42       	mov.b	#4,	r13	;r2 As==10
    41d6:	4e 43       	clr.b	r14		;
    41d8:	0c 41       	mov	r1,	r12	;
    41da:	3c 50 06 00 	add	#6,	r12	;
    41de:	b0 12 26 40 	call	#16422		;#0x4026
    41e2:	b0 12 24 42 	call	#16932		;#0x4224
    41e6:	44 43       	clr.b	r4		;
    41e8:	45 43       	clr.b	r5		;
    41ea:	81 4c 02 00 	mov	r12,	2(r1)	;
    41ee:	81 4d 04 00 	mov	r13,	4(r1)	;
    41f2:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    41f6:	7f 40 03 00 	mov.b	#3,	r15	;
    41fa:	0d 44       	mov	r4,	r13	;
    41fc:	0e 45       	mov	r5,	r14	;
    41fe:	0c 41       	mov	r1,	r12	;
    4200:	3c 50 06 00 	add	#6,	r12	;
    4204:	b0 12 cc 40 	call	#16588		;#0x40cc
    4208:	b0 12 2e 42 	call	#16942		;#0x422e
    420c:	0c 44       	mov	r4,	r12	;
    420e:	0d 45       	mov	r5,	r13	;
    4210:	31 50 16 00 	add	#22,	r1	;#0x0016
    4214:	34 41       	pop	r4		;
    4216:	35 41       	pop	r5		;
    4218:	3a 41       	pop	r10		;
    421a:	30 41       	ret			

0000421c <main>:
    421c:	b0 12 ac 41 	call	#16812		;#0x41ac
    4220:	4c 43       	clr.b	r12		;
    4222:	30 41       	ret			

00004224 <getchar_uart>:
    4224:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4228:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    422c:	30 41       	ret			

0000422e <putchar_uart>:
    422e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4232:	82 4d 08 00 	mov	r13,	&0x0008	;
    4236:	30 41       	ret			

00004238 <__mspabi_srli_15>:
    4238:	12 c3       	clrc			
    423a:	0c 10       	rrc	r12		;

0000423c <__mspabi_srli_14>:
    423c:	12 c3       	clrc			
    423e:	0c 10       	rrc	r12		;

00004240 <__mspabi_srli_13>:
    4240:	12 c3       	clrc			
    4242:	0c 10       	rrc	r12		;

00004244 <__mspabi_srli_12>:
    4244:	12 c3       	clrc			
    4246:	0c 10       	rrc	r12		;

00004248 <__mspabi_srli_11>:
    4248:	12 c3       	clrc			
    424a:	0c 10       	rrc	r12		;

0000424c <__mspabi_srli_10>:
    424c:	12 c3       	clrc			
    424e:	0c 10       	rrc	r12		;

00004250 <__mspabi_srli_9>:
    4250:	12 c3       	clrc			
    4252:	0c 10       	rrc	r12		;

00004254 <__mspabi_srli_8>:
    4254:	12 c3       	clrc			
    4256:	0c 10       	rrc	r12		;

00004258 <__mspabi_srli_7>:
    4258:	12 c3       	clrc			
    425a:	0c 10       	rrc	r12		;

0000425c <__mspabi_srli_6>:
    425c:	12 c3       	clrc			
    425e:	0c 10       	rrc	r12		;

00004260 <__mspabi_srli_5>:
    4260:	12 c3       	clrc			
    4262:	0c 10       	rrc	r12		;

00004264 <__mspabi_srli_4>:
    4264:	12 c3       	clrc			
    4266:	0c 10       	rrc	r12		;

00004268 <__mspabi_srli_3>:
    4268:	12 c3       	clrc			
    426a:	0c 10       	rrc	r12		;

0000426c <__mspabi_srli_2>:
    426c:	12 c3       	clrc			
    426e:	0c 10       	rrc	r12		;

00004270 <__mspabi_srli_1>:
    4270:	12 c3       	clrc			
    4272:	0c 10       	rrc	r12		;
    4274:	30 41       	ret			

