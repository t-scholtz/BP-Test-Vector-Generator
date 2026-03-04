Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 20 42 	call	#16928		;#0x4220

00004018 <_exit>:
    4018:	ff 3f       	jmp	$+0      	;abs 0x4018

0000401a <__mspabi_func_epilog_7>:
    401a:	34 41       	pop	r4		;

0000401c <__mspabi_func_epilog_6>:
    401c:	35 41       	pop	r5		;

0000401e <__mspabi_func_epilog_5>:
    401e:	36 41       	pop	r6		;

00004020 <__mspabi_func_epilog_4>:
    4020:	37 41       	pop	r7		;

00004022 <__mspabi_func_epilog_3>:
    4022:	38 41       	pop	r8		;

00004024 <__mspabi_func_epilog_2>:
    4024:	39 41       	pop	r9		;

00004026 <__mspabi_func_epilog_1>:
    4026:	3a 41       	pop	r10		;
    4028:	30 41       	ret			

0000402a <sort_array>:
    402a:	0a 12       	push	r10		;
    402c:	09 12       	push	r9		;
    402e:	08 12       	push	r8		;
    4030:	07 12       	push	r7		;
    4032:	06 12       	push	r6		;
    4034:	05 12       	push	r5		;
    4036:	04 12       	push	r4		;
    4038:	21 82       	sub	#4,	r1	;r2 As==10
    403a:	0f 4d       	mov	r13,	r15	;
    403c:	0d 4e       	mov	r14,	r13	;
    403e:	4e 43       	clr.b	r14		;
    4040:	0e 9d       	cmp	r13,	r14	;
    4042:	0b 34       	jge	$+24     	;abs 0x405a

00004044 <.L11>:
    4044:	05 4c       	mov	r12,	r5	;
    4046:	25 52       	add	#4,	r5	;r2 As==10
    4048:	3f 53       	add	#-1,	r15	;r3 As==11
    404a:	81 4f 00 00 	mov	r15,	0(r1)	;
    404e:	3d 63       	addc	#-1,	r13	;r3 As==11
    4050:	81 4d 02 00 	mov	r13,	2(r1)	;
    4054:	48 43       	clr.b	r8		;
    4056:	49 43       	clr.b	r9		;
    4058:	16 3c       	jmp	$+46     	;abs 0x4086

0000405a <.L15>:
    405a:	0d 93       	cmp	#0,	r13	;r3 As==00
    405c:	37 20       	jnz	$+112    	;abs 0x40cc
    405e:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4060:	0e 9f       	cmp	r15,	r14	;
    4062:	f0 2b       	jnc	$-30     	;abs 0x4044
    4064:	33 3c       	jmp	$+104    	;abs 0x40cc

00004066 <.L17>:
    4066:	0a 97       	cmp	r7,	r10	;
    4068:	02 20       	jnz	$+6      	;abs 0x406e
    406a:	06 9b       	cmp	r11,	r6	;
    406c:	1e 28       	jnc	$+62     	;abs 0x40aa

0000406e <.L4>:
    406e:	1e 53       	inc	r14		;
    4070:	0e 5e       	rla	r14		;
    4072:	0e 5e       	rla	r14		;
    4074:	0e 5c       	add	r12,	r14	;
    4076:	8e 46 00 00 	mov	r6,	0(r14)	;
    407a:	8e 47 02 00 	mov	r7,	2(r14)	;
    407e:	18 53       	inc	r8		;
    4080:	09 63       	adc	r9		;
    4082:	28 91       	cmp	@r1,	r8	;
    4084:	20 24       	jz	$+66     	;abs 0x40c6

00004086 <.L12>:
    4086:	26 45       	mov	@r5,	r6	;
    4088:	17 45 02 00 	mov	2(r5),	r7	;
    408c:	0d 45       	mov	r5,	r13	;
    408e:	25 52       	add	#4,	r5	;r2 As==10
    4090:	0e 48       	mov	r8,	r14	;
    4092:	0f 49       	mov	r9,	r15	;
    4094:	0a 49       	mov	r9,	r10	;
    4096:	09 93       	cmp	#0,	r9	;r3 As==00
    4098:	ea 3b       	jl	$-42     	;abs 0x406e
    409a:	3d 50 fc ff 	add	#-4,	r13	;#0xfffc

0000409e <.L6>:
    409e:	04 4d       	mov	r13,	r4	;
    40a0:	2b 4d       	mov	@r13,	r11	;
    40a2:	1a 4d 02 00 	mov	2(r13),	r10	;
    40a6:	07 9a       	cmp	r10,	r7	;
    40a8:	de 37       	jge	$-66     	;abs 0x4066

000040aa <.L8>:
    40aa:	84 4b 04 00 	mov	r11,	4(r4)	;
    40ae:	84 4a 06 00 	mov	r10,	6(r4)	;
    40b2:	3e 53       	add	#-1,	r14	;r3 As==11
    40b4:	3f 63       	addc	#-1,	r15	;r3 As==11
    40b6:	3d 50 fc ff 	add	#-4,	r13	;#0xfffc
    40ba:	3e 93       	cmp	#-1,	r14	;r3 As==11
    40bc:	f0 23       	jnz	$-30     	;abs 0x409e
    40be:	0a 4f       	mov	r15,	r10	;
    40c0:	3f 93       	cmp	#-1,	r15	;r3 As==11
    40c2:	ed 23       	jnz	$-36     	;abs 0x409e
    40c4:	d4 3f       	jmp	$-86     	;abs 0x406e

000040c6 <.L16>:
    40c6:	19 91 02 00 	cmp	2(r1),	r9	;
    40ca:	dd 23       	jnz	$-68     	;abs 0x4086

000040cc <.L1>:
    40cc:	21 52       	add	#4,	r1	;r2 As==10
    40ce:	a5 3f       	jmp	$-180    	;abs 0x401a

000040d0 <binary_search>:
    40d0:	21 83       	decd	r1		;
    40d2:	91 41 02 00 	mov	2(r1),	0(r1)	;
    40d6:	00 00 
    40d8:	0a 12       	push	r10		;
    40da:	09 12       	push	r9		;
    40dc:	08 12       	push	r8		;
    40de:	07 12       	push	r7		;
    40e0:	06 12       	push	r6		;
    40e2:	05 12       	push	r5		;
    40e4:	04 12       	push	r4		;
    40e6:	21 82       	sub	#4,	r1	;r2 As==10
    40e8:	81 4c 02 00 	mov	r12,	2(r1)	;
    40ec:	08 4d       	mov	r13,	r8	;
    40ee:	09 4e       	mov	r14,	r9	;
    40f0:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    40f4:	91 41 18 00 	mov	24(r1),	0(r1)	;0x00018
    40f8:	00 00 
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
    4114:	41 3c       	jmp	$+132    	;abs 0x4198

00004116 <.L35>:
    4116:	0e 9a       	cmp	r10,	r14	;
    4118:	2c 20       	jnz	$+90     	;abs 0x4172
    411a:	3e 3c       	jmp	$+126    	;abs 0x4198

0000411c <.L29>:
    411c:	08 4c       	mov	r12,	r8	;
    411e:	18 53       	inc	r8		;
    4120:	09 4d       	mov	r13,	r9	;
    4122:	09 63       	adc	r9		;

00004124 <.L24>:
    4124:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4128:	0c 99       	cmp	r9,	r12	;
    412a:	34 38       	jl	$+106    	;abs 0x4194
    412c:	19 91 16 00 	cmp	22(r1),	r9	;0x00016
    4130:	2d 24       	jz	$+92     	;abs 0x418c

00004132 <.L31>:
    4132:	16 41 14 00 	mov	20(r1),	r6	;0x00014
    4136:	17 41 16 00 	mov	22(r1),	r7	;0x00016
    413a:	06 88       	sub	r8,	r6	;
    413c:	07 79       	subc	r9,	r7	;
    413e:	0c 47       	mov	r7,	r12	;
    4140:	b0 12 3c 42 	call	#16956		;#0x423c
    4144:	0d 43       	clr	r13		;
    4146:	04 4c       	mov	r12,	r4	;
    4148:	04 56       	add	r6,	r4	;
    414a:	05 4d       	mov	r13,	r5	;
    414c:	05 67       	addc	r7,	r5	;
    414e:	0e 44       	mov	r4,	r14	;
    4150:	0f 45       	mov	r5,	r15	;
    4152:	0f 11       	rra	r15		;
    4154:	0e 10       	rrc	r14		;
    4156:	0c 4e       	mov	r14,	r12	;
    4158:	0c 58       	add	r8,	r12	;
    415a:	0d 4f       	mov	r15,	r13	;
    415c:	0d 69       	addc	r9,	r13	;
    415e:	0e 4c       	mov	r12,	r14	;
    4160:	0e 5e       	rla	r14		;
    4162:	0e 5e       	rla	r14		;
    4164:	1e 51 02 00 	add	2(r1),	r14	;
    4168:	2f 4e       	mov	@r14,	r15	;
    416a:	1e 4e 02 00 	mov	2(r14),	r14	;
    416e:	2f 91       	cmp	@r1,	r15	;
    4170:	d2 27       	jz	$-90     	;abs 0x4116

00004172 <.L28>:
    4172:	0e 9a       	cmp	r10,	r14	;
    4174:	d3 3b       	jl	$-88     	;abs 0x411c
    4176:	0a 9e       	cmp	r14,	r10	;
    4178:	02 20       	jnz	$+6      	;abs 0x417e
    417a:	2f 91       	cmp	@r1,	r15	;
    417c:	cf 2b       	jnc	$-96     	;abs 0x411c

0000417e <.L22>:
    417e:	3c 53       	add	#-1,	r12	;r3 As==11
    4180:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    4184:	3d 63       	addc	#-1,	r13	;r3 As==11
    4186:	81 4d 16 00 	mov	r13,	22(r1)	; 0x0016
    418a:	cc 3f       	jmp	$-102    	;abs 0x4124

0000418c <.L34>:
    418c:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    4190:	0c 98       	cmp	r8,	r12	;
    4192:	cf 2f       	jc	$-96     	;abs 0x4132

00004194 <.L30>:
    4194:	3c 43       	mov	#-1,	r12	;r3 As==11
    4196:	3d 43       	mov	#-1,	r13	;r3 As==11

00004198 <.L18>:
    4198:	21 52       	add	#4,	r1	;r2 As==10
    419a:	34 41       	pop	r4		;
    419c:	35 41       	pop	r5		;
    419e:	36 41       	pop	r6		;
    41a0:	37 41       	pop	r7		;
    41a2:	38 41       	pop	r8		;
    41a4:	39 41       	pop	r9		;
    41a6:	3a 41       	pop	r10		;
    41a8:	a1 41 02 00 	mov	@r1,	2(r1)	;
    41ac:	21 53       	incd	r1		;
    41ae:	30 41       	ret			

000041b0 <benchmark_main>:
    41b0:	0a 12       	push	r10		;
    41b2:	05 12       	push	r5		;
    41b4:	04 12       	push	r4		;
    41b6:	31 80 16 00 	sub	#22,	r1	;#0x0016
    41ba:	0a 41       	mov	r1,	r10	;
    41bc:	3a 50 06 00 	add	#6,	r10	;
    41c0:	04 41       	mov	r1,	r4	;
    41c2:	34 50 16 00 	add	#22,	r4	;#0x0016

000041c6 <.L37>:
    41c6:	b0 12 28 42 	call	#16936		;#0x4228
    41ca:	8a 4c 00 00 	mov	r12,	0(r10)	;
    41ce:	8a 4d 02 00 	mov	r13,	2(r10)	;
    41d2:	2a 52       	add	#4,	r10	;r2 As==10
    41d4:	0a 94       	cmp	r4,	r10	;
    41d6:	f7 23       	jnz	$-16     	;abs 0x41c6
    41d8:	6d 42       	mov.b	#4,	r13	;r2 As==10
    41da:	4e 43       	clr.b	r14		;
    41dc:	0c 41       	mov	r1,	r12	;
    41de:	3c 50 06 00 	add	#6,	r12	;
    41e2:	b0 12 2a 40 	call	#16426		;#0x402a
    41e6:	b0 12 28 42 	call	#16936		;#0x4228
    41ea:	44 43       	clr.b	r4		;
    41ec:	45 43       	clr.b	r5		;
    41ee:	81 4c 02 00 	mov	r12,	2(r1)	;
    41f2:	81 4d 04 00 	mov	r13,	4(r1)	;
    41f6:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    41fa:	7f 40 03 00 	mov.b	#3,	r15	;
    41fe:	0d 44       	mov	r4,	r13	;
    4200:	0e 45       	mov	r5,	r14	;
    4202:	0c 41       	mov	r1,	r12	;
    4204:	3c 50 06 00 	add	#6,	r12	;
    4208:	b0 12 d0 40 	call	#16592		;#0x40d0
    420c:	b0 12 32 42 	call	#16946		;#0x4232
    4210:	0c 44       	mov	r4,	r12	;
    4212:	0d 45       	mov	r5,	r13	;
    4214:	31 50 16 00 	add	#22,	r1	;#0x0016
    4218:	34 41       	pop	r4		;
    421a:	35 41       	pop	r5		;
    421c:	3a 41       	pop	r10		;
    421e:	30 41       	ret			

00004220 <main>:
    4220:	b0 12 b0 41 	call	#16816		;#0x41b0
    4224:	4c 43       	clr.b	r12		;
    4226:	30 41       	ret			

00004228 <getchar_uart>:
    4228:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    422c:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4230:	30 41       	ret			

00004232 <putchar_uart>:
    4232:	82 4c 06 00 	mov	r12,	&0x0006	;
    4236:	82 4d 08 00 	mov	r13,	&0x0008	;
    423a:	30 41       	ret			

0000423c <__mspabi_srli_15>:
    423c:	12 c3       	clrc			
    423e:	0c 10       	rrc	r12		;

00004240 <__mspabi_srli_14>:
    4240:	12 c3       	clrc			
    4242:	0c 10       	rrc	r12		;

00004244 <__mspabi_srli_13>:
    4244:	12 c3       	clrc			
    4246:	0c 10       	rrc	r12		;

00004248 <__mspabi_srli_12>:
    4248:	12 c3       	clrc			
    424a:	0c 10       	rrc	r12		;

0000424c <__mspabi_srli_11>:
    424c:	12 c3       	clrc			
    424e:	0c 10       	rrc	r12		;

00004250 <__mspabi_srli_10>:
    4250:	12 c3       	clrc			
    4252:	0c 10       	rrc	r12		;

00004254 <__mspabi_srli_9>:
    4254:	12 c3       	clrc			
    4256:	0c 10       	rrc	r12		;

00004258 <__mspabi_srli_8>:
    4258:	12 c3       	clrc			
    425a:	0c 10       	rrc	r12		;

0000425c <__mspabi_srli_7>:
    425c:	12 c3       	clrc			
    425e:	0c 10       	rrc	r12		;

00004260 <__mspabi_srli_6>:
    4260:	12 c3       	clrc			
    4262:	0c 10       	rrc	r12		;

00004264 <__mspabi_srli_5>:
    4264:	12 c3       	clrc			
    4266:	0c 10       	rrc	r12		;

00004268 <__mspabi_srli_4>:
    4268:	12 c3       	clrc			
    426a:	0c 10       	rrc	r12		;

0000426c <__mspabi_srli_3>:
    426c:	12 c3       	clrc			
    426e:	0c 10       	rrc	r12		;

00004270 <__mspabi_srli_2>:
    4270:	12 c3       	clrc			
    4272:	0c 10       	rrc	r12		;

00004274 <__mspabi_srli_1>:
    4274:	12 c3       	clrc			
    4276:	0c 10       	rrc	r12		;
    4278:	30 41       	ret			

