
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/binSearch/binSearch.elf:     file format elf32-msp430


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
    4038:	b0 12 da 41 	call	#16858		;#0x41da
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <sort_array>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	31 82       	sub	#8,	r1	;r2 As==11
    404c:	81 4c 02 00 	mov	r12,	2(r1)	;
    4050:	0c 4e       	mov	r14,	r12	;
    4052:	4e 43       	clr.b	r14		;
    4054:	0e 9c       	cmp	r12,	r14	;
    4056:	0c 34       	jge	$+26     	;abs 0x4070

00004058 <.L11>:
    4058:	16 41 02 00 	mov	2(r1),	r6	;
    405c:	26 52       	add	#4,	r6	;r2 As==10
    405e:	3d 53       	add	#-1,	r13	;r3 As==11
    4060:	81 4d 04 00 	mov	r13,	4(r1)	;
    4064:	3c 63       	addc	#-1,	r12	;r3 As==11
    4066:	81 4c 06 00 	mov	r12,	6(r1)	;
    406a:	44 43       	clr.b	r4		;
    406c:	45 43       	clr.b	r5		;
    406e:	19 3c       	jmp	$+52     	;abs 0x40a2

00004070 <.L15>:
    4070:	0c 93       	cmp	#0,	r12	;r3 As==00
    4072:	39 20       	jnz	$+116    	;abs 0x40e6
    4074:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4076:	0e 9d       	cmp	r13,	r14	;
    4078:	ef 2b       	jnc	$-32     	;abs 0x4058
    407a:	35 3c       	jmp	$+108    	;abs 0x40e6

0000407c <.L17>:
    407c:	0a 9d       	cmp	r13,	r10	;
    407e:	03 20       	jnz	$+8      	;abs 0x4086
    4080:	81 9b 00 00 	cmp	r11,	0(r1)	;
    4084:	20 28       	jnc	$+66     	;abs 0x40c6

00004086 <.L4>:
    4086:	1e 53       	inc	r14		;
    4088:	0e 5e       	rla	r14		;
    408a:	0e 5e       	rla	r14		;
    408c:	1e 51 02 00 	add	2(r1),	r14	;
    4090:	ae 41 00 00 	mov	@r1,	0(r14)	;
    4094:	8e 4d 02 00 	mov	r13,	2(r14)	;
    4098:	14 53       	inc	r4		;
    409a:	05 63       	adc	r5		;
    409c:	14 91 04 00 	cmp	4(r1),	r4	;
    40a0:	1f 24       	jz	$+64     	;abs 0x40e0

000040a2 <.L12>:
    40a2:	a1 46 00 00 	mov	@r6,	0(r1)	;
    40a6:	1d 46 02 00 	mov	2(r6),	r13	;
    40aa:	0c 46       	mov	r6,	r12	;
    40ac:	26 52       	add	#4,	r6	;r2 As==10
    40ae:	0e 44       	mov	r4,	r14	;
    40b0:	0f 45       	mov	r5,	r15	;
    40b2:	05 93       	cmp	#0,	r5	;r3 As==00
    40b4:	e8 3b       	jl	$-46     	;abs 0x4086
    40b6:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc

000040ba <.L6>:
    40ba:	07 4c       	mov	r12,	r7	;
    40bc:	2b 4c       	mov	@r12,	r11	;
    40be:	1a 4c 02 00 	mov	2(r12),	r10	;
    40c2:	0d 9a       	cmp	r10,	r13	;
    40c4:	db 37       	jge	$-72     	;abs 0x407c

000040c6 <.L8>:
    40c6:	87 4b 04 00 	mov	r11,	4(r7)	;
    40ca:	87 4a 06 00 	mov	r10,	6(r7)	;
    40ce:	3e 53       	add	#-1,	r14	;r3 As==11
    40d0:	3f 63       	addc	#-1,	r15	;r3 As==11
    40d2:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc
    40d6:	3e 93       	cmp	#-1,	r14	;r3 As==11
    40d8:	f0 23       	jnz	$-30     	;abs 0x40ba
    40da:	3f 93       	cmp	#-1,	r15	;r3 As==11
    40dc:	ee 23       	jnz	$-34     	;abs 0x40ba
    40de:	d3 3f       	jmp	$-88     	;abs 0x4086

000040e0 <.L16>:
    40e0:	15 91 06 00 	cmp	6(r1),	r5	;
    40e4:	de 23       	jnz	$-66     	;abs 0x40a2

000040e6 <.L1>:
    40e6:	31 52       	add	#8,	r1	;r2 As==11
    40e8:	34 41       	pop	r4		;
    40ea:	35 41       	pop	r5		;
    40ec:	36 41       	pop	r6		;
    40ee:	37 41       	pop	r7		;
    40f0:	3a 41       	pop	r10		;
    40f2:	30 41       	ret			

000040f4 <binary_search>:
    40f4:	21 83       	decd	r1		;
    40f6:	91 41 02 00 	mov	2(r1),	0(r1)	;
    40fa:	00 00 
    40fc:	0a 12       	push	r10		;
    40fe:	07 12       	push	r7		;
    4100:	06 12       	push	r6		;
    4102:	05 12       	push	r5		;
    4104:	04 12       	push	r4		;
    4106:	31 82       	sub	#8,	r1	;r2 As==11
    4108:	81 4c 06 00 	mov	r12,	6(r1)	;
    410c:	06 4d       	mov	r13,	r6	;
    410e:	07 4e       	mov	r14,	r7	;
    4110:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    4114:	91 41 18 00 	mov	24(r1),	4(r1)	;0x00018
    4118:	04 00 
    411a:	1a 41 1a 00 	mov	26(r1),	r10	;0x0001a
    411e:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4122:	0c 9e       	cmp	r14,	r12	;
    4124:	05 38       	jl	$+12     	;abs 0x4130
    4126:	1e 91 16 00 	cmp	22(r1),	r14	;0x00016
    412a:	13 20       	jnz	$+40     	;abs 0x4152
    412c:	0f 9d       	cmp	r13,	r15	;
    412e:	11 2c       	jc	$+36     	;abs 0x4152

00004130 <.L27>:
    4130:	3c 43       	mov	#-1,	r12	;r3 As==11
    4132:	3d 43       	mov	#-1,	r13	;r3 As==11
    4134:	48 3c       	jmp	$+146    	;abs 0x41c6

00004136 <.L35>:
    4136:	0e 9a       	cmp	r10,	r14	;
    4138:	32 20       	jnz	$+102    	;abs 0x419e
    413a:	45 3c       	jmp	$+140    	;abs 0x41c6

0000413c <.L29>:
    413c:	06 4c       	mov	r12,	r6	;
    413e:	16 53       	inc	r6		;
    4140:	07 4d       	mov	r13,	r7	;
    4142:	07 63       	adc	r7		;

00004144 <.L24>:
    4144:	1c 41 16 00 	mov	22(r1),	r12	;0x00016
    4148:	0c 97       	cmp	r7,	r12	;
    414a:	3b 38       	jl	$+120    	;abs 0x41c2
    414c:	17 91 16 00 	cmp	22(r1),	r7	;0x00016
    4150:	34 24       	jz	$+106    	;abs 0x41ba

00004152 <.L31>:
    4152:	14 41 14 00 	mov	20(r1),	r4	;0x00014
    4156:	15 41 16 00 	mov	22(r1),	r5	;0x00016
    415a:	04 86       	sub	r6,	r4	;
    415c:	05 77       	subc	r7,	r5	;
    415e:	0c 45       	mov	r5,	r12	;
    4160:	b0 12 4a 42 	call	#16970		;#0x424a
    4164:	0d 43       	clr	r13		;
    4166:	0e 44       	mov	r4,	r14	;
    4168:	0e 5c       	add	r12,	r14	;
    416a:	81 4e 00 00 	mov	r14,	0(r1)	;
    416e:	0e 45       	mov	r5,	r14	;
    4170:	0e 6d       	addc	r13,	r14	;
    4172:	81 4e 02 00 	mov	r14,	2(r1)	;
    4176:	2e 41       	mov	@r1,	r14	;
    4178:	1f 41 02 00 	mov	2(r1),	r15	;
    417c:	0f 11       	rra	r15		;
    417e:	0e 10       	rrc	r14		;
    4180:	0c 4e       	mov	r14,	r12	;
    4182:	0c 56       	add	r6,	r12	;
    4184:	0d 4f       	mov	r15,	r13	;
    4186:	0d 67       	addc	r7,	r13	;
    4188:	0e 4c       	mov	r12,	r14	;
    418a:	0e 5e       	rla	r14		;
    418c:	0e 5e       	rla	r14		;
    418e:	1e 51 06 00 	add	6(r1),	r14	;
    4192:	2f 4e       	mov	@r14,	r15	;
    4194:	1e 4e 02 00 	mov	2(r14),	r14	;
    4198:	1f 91 04 00 	cmp	4(r1),	r15	;
    419c:	cc 27       	jz	$-102    	;abs 0x4136

0000419e <.L28>:
    419e:	0e 9a       	cmp	r10,	r14	;
    41a0:	cd 3b       	jl	$-100    	;abs 0x413c
    41a2:	0a 9e       	cmp	r14,	r10	;
    41a4:	03 20       	jnz	$+8      	;abs 0x41ac
    41a6:	1f 91 04 00 	cmp	4(r1),	r15	;
    41aa:	c8 2b       	jnc	$-110    	;abs 0x413c

000041ac <.L22>:
    41ac:	3c 53       	add	#-1,	r12	;r3 As==11
    41ae:	81 4c 14 00 	mov	r12,	20(r1)	; 0x0014
    41b2:	3d 63       	addc	#-1,	r13	;r3 As==11
    41b4:	81 4d 16 00 	mov	r13,	22(r1)	; 0x0016
    41b8:	c5 3f       	jmp	$-116    	;abs 0x4144

000041ba <.L34>:
    41ba:	1c 41 14 00 	mov	20(r1),	r12	;0x00014
    41be:	0c 96       	cmp	r6,	r12	;
    41c0:	c8 2f       	jc	$-110    	;abs 0x4152

000041c2 <.L30>:
    41c2:	3c 43       	mov	#-1,	r12	;r3 As==11
    41c4:	3d 43       	mov	#-1,	r13	;r3 As==11

000041c6 <.L18>:
    41c6:	31 52       	add	#8,	r1	;r2 As==11
    41c8:	34 41       	pop	r4		;
    41ca:	35 41       	pop	r5		;
    41cc:	36 41       	pop	r6		;
    41ce:	37 41       	pop	r7		;
    41d0:	3a 41       	pop	r10		;
    41d2:	a1 41 02 00 	mov	@r1,	2(r1)	;
    41d6:	21 53       	incd	r1		;
    41d8:	30 41       	ret			

000041da <benchmark_main>:
    41da:	0a 12       	push	r10		;
    41dc:	05 12       	push	r5		;
    41de:	04 12       	push	r4		;
    41e0:	31 80 16 00 	sub	#22,	r1	;#0x0016
    41e4:	0a 41       	mov	r1,	r10	;
    41e6:	3a 50 06 00 	add	#6,	r10	;
    41ea:	04 41       	mov	r1,	r4	;
    41ec:	34 50 16 00 	add	#22,	r4	;#0x0016

000041f0 <.L37>:
    41f0:	b0 12 24 40 	call	#16420		;#0x4024
    41f4:	8a 4c 00 00 	mov	r12,	0(r10)	;
    41f8:	8a 4d 02 00 	mov	r13,	2(r10)	;
    41fc:	2a 52       	add	#4,	r10	;r2 As==10
    41fe:	0a 94       	cmp	r4,	r10	;
    4200:	f7 23       	jnz	$-16     	;abs 0x41f0
    4202:	6d 42       	mov.b	#4,	r13	;r2 As==10
    4204:	4e 43       	clr.b	r14		;
    4206:	0c 41       	mov	r1,	r12	;
    4208:	3c 50 06 00 	add	#6,	r12	;
    420c:	b0 12 40 40 	call	#16448		;#0x4040
    4210:	b0 12 24 40 	call	#16420		;#0x4024
    4214:	44 43       	clr.b	r4		;
    4216:	45 43       	clr.b	r5		;
    4218:	81 4c 02 00 	mov	r12,	2(r1)	;
    421c:	81 4d 04 00 	mov	r13,	4(r1)	;
    4220:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4224:	7f 40 03 00 	mov.b	#3,	r15	;
    4228:	0d 44       	mov	r4,	r13	;
    422a:	0e 45       	mov	r5,	r14	;
    422c:	0c 41       	mov	r1,	r12	;
    422e:	3c 50 06 00 	add	#6,	r12	;
    4232:	b0 12 f4 40 	call	#16628		;#0x40f4
    4236:	b0 12 2e 40 	call	#16430		;#0x402e
    423a:	0c 44       	mov	r4,	r12	;
    423c:	0d 45       	mov	r5,	r13	;
    423e:	31 50 16 00 	add	#22,	r1	;#0x0016
    4242:	34 41       	pop	r4		;
    4244:	35 41       	pop	r5		;
    4246:	3a 41       	pop	r10		;
    4248:	30 41       	ret			

0000424a <__mspabi_srli_15>:
    424a:	12 c3       	clrc			
    424c:	0c 10       	rrc	r12		;

0000424e <__mspabi_srli_14>:
    424e:	12 c3       	clrc			
    4250:	0c 10       	rrc	r12		;

00004252 <__mspabi_srli_13>:
    4252:	12 c3       	clrc			
    4254:	0c 10       	rrc	r12		;

00004256 <__mspabi_srli_12>:
    4256:	12 c3       	clrc			
    4258:	0c 10       	rrc	r12		;

0000425a <__mspabi_srli_11>:
    425a:	12 c3       	clrc			
    425c:	0c 10       	rrc	r12		;

0000425e <__mspabi_srli_10>:
    425e:	12 c3       	clrc			
    4260:	0c 10       	rrc	r12		;

00004262 <__mspabi_srli_9>:
    4262:	12 c3       	clrc			
    4264:	0c 10       	rrc	r12		;

00004266 <__mspabi_srli_8>:
    4266:	12 c3       	clrc			
    4268:	0c 10       	rrc	r12		;

0000426a <__mspabi_srli_7>:
    426a:	12 c3       	clrc			
    426c:	0c 10       	rrc	r12		;

0000426e <__mspabi_srli_6>:
    426e:	12 c3       	clrc			
    4270:	0c 10       	rrc	r12		;

00004272 <__mspabi_srli_5>:
    4272:	12 c3       	clrc			
    4274:	0c 10       	rrc	r12		;

00004276 <__mspabi_srli_4>:
    4276:	12 c3       	clrc			
    4278:	0c 10       	rrc	r12		;

0000427a <__mspabi_srli_3>:
    427a:	12 c3       	clrc			
    427c:	0c 10       	rrc	r12		;

0000427e <__mspabi_srli_2>:
    427e:	12 c3       	clrc			
    4280:	0c 10       	rrc	r12		;

00004282 <__mspabi_srli_1>:
    4282:	12 c3       	clrc			
    4284:	0c 10       	rrc	r12		;
    4286:	30 41       	ret			
