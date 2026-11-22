
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/ud/ud.elf:     file format elf32-msp430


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
    4038:	b0 12 d8 41 	call	#16856		;#0x41d8
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <udivmod32>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	06 4c       	mov	r12,	r6	;
    404c:	07 4d       	mov	r13,	r7	;
    404e:	0f 9d       	cmp	r13,	r15	;
    4050:	1a 2c       	jc	$+54     	;abs 0x4086

00004052 <.L18>:
    4052:	0f 93       	cmp	#0,	r15	;r3 As==00
    4054:	50 38       	jl	$+162    	;abs 0x40f6
    4056:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4058:	4b 43       	clr.b	r11		;
    405a:	0d 47       	mov	r7,	r13	;

0000405c <.L10>:
    405c:	04 4e       	mov	r14,	r4	;
    405e:	05 4f       	mov	r15,	r5	;
    4060:	04 5e       	add	r14,	r4	;
    4062:	05 6f       	addc	r15,	r5	;
    4064:	0e 44       	mov	r4,	r14	;
    4066:	0f 45       	mov	r5,	r15	;
    4068:	04 4a       	mov	r10,	r4	;
    406a:	05 4b       	mov	r11,	r5	;
    406c:	04 5a       	add	r10,	r4	;
    406e:	05 6b       	addc	r11,	r5	;
    4070:	0a 44       	mov	r4,	r10	;
    4072:	0b 45       	mov	r5,	r11	;
    4074:	0f 97       	cmp	r7,	r15	;
    4076:	0e 2c       	jc	$+30     	;abs 0x4094

00004078 <.L5>:
    4078:	0c 4a       	mov	r10,	r12	;
    407a:	0c db       	bis	r11,	r12	;
    407c:	0c 93       	cmp	#0,	r12	;r3 As==00
    407e:	2d 24       	jz	$+92     	;abs 0x40da
    4080:	0f 93       	cmp	#0,	r15	;r3 As==00
    4082:	ec 37       	jge	$-38     	;abs 0x405c
    4084:	0f 3c       	jmp	$+32     	;abs 0x40a4

00004086 <.L24>:
    4086:	0d 9f       	cmp	r15,	r13	;
    4088:	02 20       	jnz	$+6      	;abs 0x408e
    408a:	0e 9c       	cmp	r12,	r14	;
    408c:	e2 2b       	jnc	$-58     	;abs 0x4052

0000408e <.L15>:
    408e:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4090:	4b 43       	clr.b	r11		;
    4092:	08 3c       	jmp	$+18     	;abs 0x40a4

00004094 <.L25>:
    4094:	0d 9f       	cmp	r15,	r13	;
    4096:	02 20       	jnz	$+6      	;abs 0x409c
    4098:	0e 96       	cmp	r6,	r14	;
    409a:	ee 2b       	jnc	$-34     	;abs 0x4078

0000409c <.L19>:
    409c:	0c 4a       	mov	r10,	r12	;
    409e:	0c db       	bis	r11,	r12	;
    40a0:	0c 93       	cmp	#0,	r12	;r3 As==00
    40a2:	03 24       	jz	$+8      	;abs 0x40aa

000040a4 <.L7>:
    40a4:	4c 43       	clr.b	r12		;
    40a6:	4d 43       	clr.b	r13		;
    40a8:	11 3c       	jmp	$+36     	;abs 0x40cc

000040aa <.L26>:
    40aa:	0c 4a       	mov	r10,	r12	;
    40ac:	0d 4b       	mov	r11,	r13	;
    40ae:	17 3c       	jmp	$+48     	;abs 0x40de

000040b0 <.L20>:
    40b0:	06 8e       	sub	r14,	r6	;
    40b2:	07 7f       	subc	r15,	r7	;
    40b4:	0c da       	bis	r10,	r12	;
    40b6:	0d db       	bis	r11,	r13	;

000040b8 <.L12>:
    40b8:	12 c3       	clrc			
    40ba:	0b 10       	rrc	r11		;
    40bc:	0a 10       	rrc	r10		;
    40be:	12 c3       	clrc			
    40c0:	0f 10       	rrc	r15		;
    40c2:	0e 10       	rrc	r14		;
    40c4:	05 4a       	mov	r10,	r5	;
    40c6:	05 db       	bis	r11,	r5	;
    40c8:	05 93       	cmp	#0,	r5	;r3 As==00
    40ca:	09 24       	jz	$+20     	;abs 0x40de

000040cc <.L14>:
    40cc:	07 9f       	cmp	r15,	r7	;
    40ce:	f4 2b       	jnc	$-22     	;abs 0x40b8
    40d0:	0f 97       	cmp	r7,	r15	;
    40d2:	ee 23       	jnz	$-34     	;abs 0x40b0
    40d4:	06 9e       	cmp	r14,	r6	;
    40d6:	f0 2b       	jnc	$-30     	;abs 0x40b8
    40d8:	eb 3f       	jmp	$-40     	;abs 0x40b0

000040da <.L17>:
    40da:	0c 4a       	mov	r10,	r12	;
    40dc:	0d 4b       	mov	r11,	r13	;

000040de <.L8>:
    40de:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    40e2:	8e 46 00 00 	mov	r6,	0(r14)	;
    40e6:	8e 47 02 00 	mov	r7,	2(r14)	;
    40ea:	34 41       	pop	r4		;
    40ec:	35 41       	pop	r5		;
    40ee:	36 41       	pop	r6		;
    40f0:	37 41       	pop	r7		;
    40f2:	3a 41       	pop	r10		;
    40f4:	30 41       	ret			

000040f6 <.L16>:
    40f6:	5a 43       	mov.b	#1,	r10	;r3 As==01
    40f8:	4b 43       	clr.b	r11		;
    40fa:	d4 3f       	jmp	$-86     	;abs 0x40a4

000040fc <__mspabi_mpyl>:
    40fc:	0a 12       	push	r10		;
    40fe:	07 12       	push	r7		;
    4100:	06 12       	push	r6		;
    4102:	0a 4c       	mov	r12,	r10	;
    4104:	0b 4d       	mov	r13,	r11	;
    4106:	0c 4e       	mov	r14,	r12	;
    4108:	0c df       	bis	r15,	r12	;
    410a:	0c 93       	cmp	#0,	r12	;r3 As==00
    410c:	17 24       	jz	$+48     	;abs 0x413c
    410e:	46 43       	clr.b	r6		;
    4110:	47 43       	clr.b	r7		;
    4112:	0d 3c       	jmp	$+28     	;abs 0x412e

00004114 <.L30>:
    4114:	0c 4a       	mov	r10,	r12	;
    4116:	0d 4b       	mov	r11,	r13	;
    4118:	0c 5a       	add	r10,	r12	;
    411a:	0d 6b       	addc	r11,	r13	;
    411c:	0a 4c       	mov	r12,	r10	;
    411e:	0b 4d       	mov	r13,	r11	;
    4120:	12 c3       	clrc			
    4122:	0f 10       	rrc	r15		;
    4124:	0e 10       	rrc	r14		;
    4126:	0d 4e       	mov	r14,	r13	;
    4128:	0d df       	bis	r15,	r13	;
    412a:	0d 93       	cmp	#0,	r13	;r3 As==00
    412c:	09 24       	jz	$+20     	;abs 0x4140

0000412e <.L32>:
    412e:	0c 4e       	mov	r14,	r12	;
    4130:	5c f3       	and.b	#1,	r12	;r3 As==01
    4132:	0c 93       	cmp	#0,	r12	;r3 As==00
    4134:	ef 27       	jz	$-32     	;abs 0x4114
    4136:	06 5a       	add	r10,	r6	;
    4138:	07 6b       	addc	r11,	r7	;
    413a:	ec 3f       	jmp	$-38     	;abs 0x4114

0000413c <.L33>:
    413c:	06 4e       	mov	r14,	r6	;
    413e:	07 4f       	mov	r15,	r7	;

00004140 <.L27>:
    4140:	0c 46       	mov	r6,	r12	;
    4142:	0d 47       	mov	r7,	r13	;
    4144:	36 41       	pop	r6		;
    4146:	37 41       	pop	r7		;
    4148:	3a 41       	pop	r10		;
    414a:	30 41       	ret			

0000414c <__mspabi_divli>:
    414c:	0a 12       	push	r10		;
    414e:	07 12       	push	r7		;
    4150:	06 12       	push	r6		;
    4152:	05 12       	push	r5		;
    4154:	04 12       	push	r4		;
    4156:	31 80 0a 00 	sub	#10,	r1	;#0x000a
    415a:	06 4c       	mov	r12,	r6	;
    415c:	07 4d       	mov	r13,	r7	;
    415e:	81 4e 02 00 	mov	r14,	2(r1)	;
    4162:	81 4f 04 00 	mov	r15,	4(r1)	;
    4166:	0d 93       	cmp	#0,	r13	;r3 As==00
    4168:	2b 38       	jl	$+88     	;abs 0x41c0

0000416a <.L40>:
    416a:	15 41 04 00 	mov	4(r1),	r5	;
    416e:	1e 41 02 00 	mov	2(r1),	r14	;
    4172:	1f 41 04 00 	mov	4(r1),	r15	;
    4176:	05 93       	cmp	#0,	r5	;r3 As==00
    4178:	28 38       	jl	$+82     	;abs 0x41ca

0000417a <.L43>:
    417a:	7a 40 06 00 	mov.b	#6,	r10	;
    417e:	0a 51       	add	r1,	r10	;
    4180:	81 4a 00 00 	mov	r10,	0(r1)	;
    4184:	b0 12 40 40 	call	#16448		;#0x4040
    4188:	04 4c       	mov	r12,	r4	;
    418a:	05 4d       	mov	r13,	r5	;
    418c:	0c 47       	mov	r7,	r12	;
    418e:	b0 12 2a 45 	call	#17706		;#0x452a
    4192:	47 4c       	mov.b	r12,	r7	;
    4194:	1c 41 04 00 	mov	4(r1),	r12	;
    4198:	b0 12 2a 45 	call	#17706		;#0x452a
    419c:	47 9c       	cmp.b	r12,	r7	;
    419e:	06 24       	jz	$+14     	;abs 0x41ac
    41a0:	4c 43       	clr.b	r12		;
    41a2:	4d 43       	clr.b	r13		;
    41a4:	0c 84       	sub	r4,	r12	;
    41a6:	0d 75       	subc	r5,	r13	;
    41a8:	04 4c       	mov	r12,	r4	;
    41aa:	05 4d       	mov	r13,	r5	;

000041ac <.L44>:
    41ac:	0c 44       	mov	r4,	r12	;
    41ae:	0d 45       	mov	r5,	r13	;
    41b0:	31 50 0a 00 	add	#10,	r1	;#0x000a
    41b4:	34 41       	pop	r4		;
    41b6:	35 41       	pop	r5		;
    41b8:	36 41       	pop	r6		;
    41ba:	37 41       	pop	r7		;
    41bc:	3a 41       	pop	r10		;
    41be:	30 41       	ret			

000041c0 <.L45>:
    41c0:	4c 43       	clr.b	r12		;
    41c2:	4d 43       	clr.b	r13		;
    41c4:	0c 86       	sub	r6,	r12	;
    41c6:	0d 77       	subc	r7,	r13	;
    41c8:	d0 3f       	jmp	$-94     	;abs 0x416a

000041ca <.L46>:
    41ca:	4e 43       	clr.b	r14		;
    41cc:	4f 43       	clr.b	r15		;
    41ce:	1e 81 02 00 	sub	2(r1),	r14	;
    41d2:	1f 71 04 00 	subc	4(r1),	r15	;
    41d6:	d1 3f       	jmp	$-92     	;abs 0x417a

000041d8 <benchmark_main>:
    41d8:	0a 12       	push	r10		;
    41da:	07 12       	push	r7		;
    41dc:	06 12       	push	r6		;
    41de:	05 12       	push	r5		;
    41e0:	04 12       	push	r4		;
    41e2:	31 80 30 00 	sub	#48,	r1	;#0x0030
    41e6:	b1 40 34 02 	mov	#564,	8(r1)	;#0x0234
    41ea:	08 00 
    41ec:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    41f0:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    41f4:	38 3c       	jmp	$+114    	;abs 0x4266

000041f6 <.L39>:
    41f6:	17 91 02 00 	cmp	2(r1),	r7	;
    41fa:	1c 20       	jnz	$+58     	;abs 0x4234
    41fc:	0d 5d       	rla	r13		;
    41fe:	8a 4d 00 00 	mov	r13,	0(r10)	;
    4202:	0c 6c       	rlc	r12		;
    4204:	8a 4c 02 00 	mov	r12,	2(r10)	;

00004208 <.L5>:
    4208:	34 5a       	add	@r10+,	r4	;
    420a:	35 6a       	addc	@r10+,	r5	;
    420c:	16 53       	inc	r6		;
    420e:	07 63       	adc	r7		;
    4210:	36 90 06 00 	cmp	#6,	r6	;
    4214:	14 24       	jz	$+42     	;abs 0x423e

00004216 <.L35>:
    4216:	b0 12 24 40 	call	#16420		;#0x4024
    421a:	1d 41 04 00 	mov	4(r1),	r13	;
    421e:	0d 56       	add	r6,	r13	;
    4220:	1e 41 06 00 	mov	6(r1),	r14	;
    4224:	0e 67       	addc	r7,	r14	;
    4226:	7c f0 03 00 	and.b	#3,	r12	;
    422a:	0d 5c       	add	r12,	r13	;
    422c:	4c 43       	clr.b	r12		;
    422e:	0c 6e       	addc	r14,	r12	;
    4230:	26 91       	cmp	@r1,	r6	;
    4232:	e1 27       	jz	$-60     	;abs 0x41f6

00004234 <.L25>:
    4234:	8a 4d 00 00 	mov	r13,	0(r10)	;
    4238:	8a 4c 02 00 	mov	r12,	2(r10)	;
    423c:	e5 3f       	jmp	$-52     	;abs 0x4208

0000423e <.L38>:
    423e:	07 93       	cmp	#0,	r7	;r3 As==00
    4240:	ea 23       	jnz	$-42     	;abs 0x4216
    4242:	2c 41       	mov	@r1,	r12	;
    4244:	0c 5c       	rla	r12		;
    4246:	0c 5c       	rla	r12		;
    4248:	8c 44 1c 02 	mov	r4,	540(r12); 0x021c
    424c:	8c 45 1e 02 	mov	r5,	542(r12); 0x021e
    4250:	91 53 00 00 	inc	0(r1)		;
    4254:	81 63 02 00 	adc	2(r1)		;
    4258:	b1 50 18 00 	add	#24,	8(r1)	;#0x0018
    425c:	08 00 
    425e:	b1 90 c4 02 	cmp	#708,	8(r1)	;#0x02c4
    4262:	08 00 
    4264:	10 24       	jz	$+34     	;abs 0x4286

00004266 <.L2>:
    4266:	1a 41 08 00 	mov	8(r1),	r10	;
    426a:	46 43       	clr.b	r6		;
    426c:	47 43       	clr.b	r7		;
    426e:	04 46       	mov	r6,	r4	;
    4270:	05 47       	mov	r7,	r5	;
    4272:	2c 41       	mov	@r1,	r12	;
    4274:	2c 53       	incd	r12		;
    4276:	81 4c 04 00 	mov	r12,	4(r1)	;
    427a:	1e 41 02 00 	mov	2(r1),	r14	;
    427e:	0e 63       	adc	r14		;
    4280:	81 4e 06 00 	mov	r14,	6(r1)	;
    4284:	c8 3f       	jmp	$-110    	;abs 0x4216

00004286 <.L7>:
    4286:	b1 40 4c 02 	mov	#588,	20(r1)	;#0x024c, 0x0014
    428a:	14 00 
    428c:	b1 40 ac 02 	mov	#684,	6(r1)	;#0x02ac
    4290:	06 00 
    4292:	b1 40 4c 02 	mov	#588,	10(r1)	;#0x024c, 0x000a
    4296:	0a 00 
    4298:	b1 40 34 02 	mov	#564,	16(r1)	;#0x0234, 0x0010
    429c:	10 00 
    429e:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    42a2:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00
    42a6:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    42aa:	b1 40 4c 02 	mov	#588,	14(r1)	;#0x024c, 0x000e
    42ae:	0e 00 
    42b0:	77 3c       	jmp	$+240    	;abs 0x43a0

000042b2 <.L9>:
    42b2:	2e 45       	mov	@r5,	r14	;
    42b4:	1f 45 02 00 	mov	2(r5),	r15	;
    42b8:	2c 41       	mov	@r1,	r12	;
    42ba:	1d 41 02 00 	mov	2(r1),	r13	;
    42be:	b0 12 4c 41 	call	#16716		;#0x414c
    42c2:	86 4c 18 00 	mov	r12,	24(r6)	; 0x0018
    42c6:	86 4d 1a 00 	mov	r13,	26(r6)	; 0x001a
    42ca:	34 50 18 00 	add	#24,	r4	;#0x0018
    42ce:	14 91 06 00 	cmp	6(r1),	r4	;
    42d2:	22 24       	jz	$+70     	;abs 0x4318

000042d4 <.L11>:
    42d4:	06 44       	mov	r4,	r6	;
    42d6:	91 44 18 00 	mov	24(r4),	0(r1)	;0x00018
    42da:	00 00 
    42dc:	91 44 1a 00 	mov	26(r4),	2(r1)	;0x0001a
    42e0:	02 00 
    42e2:	4c 43       	clr.b	r12		;
    42e4:	1c 91 08 00 	cmp	8(r1),	r12	;
    42e8:	e4 37       	jge	$-54     	;abs 0x42b2
    42ea:	17 41 04 00 	mov	4(r1),	r7	;
    42ee:	07 54       	add	r4,	r7	;
    42f0:	1a 41 06 00 	mov	6(r1),	r10	;
    42f4:	3a 50 88 ff 	add	#-120,	r10	;#0xff88

000042f8 <.L10>:
    42f8:	2e 4a       	mov	@r10,	r14	;
    42fa:	1f 4a 02 00 	mov	2(r10),	r15	;
    42fe:	3c 47       	mov	@r7+,	r12	;
    4300:	3d 47       	mov	@r7+,	r13	;
    4302:	b0 12 fc 40 	call	#16636		;#0x40fc
    4306:	81 8c 00 00 	sub	r12,	0(r1)	;
    430a:	81 7d 02 00 	subc	r13,	2(r1)	;
    430e:	3a 50 18 00 	add	#24,	r10	;#0x0018
    4312:	0a 95       	cmp	r5,	r10	;
    4314:	f1 23       	jnz	$-28     	;abs 0x42f8
    4316:	cd 3f       	jmp	$-100    	;abs 0x42b2

00004318 <.L40>:
    4318:	1e 41 10 00 	mov	16(r1),	r14	;0x00010
    431c:	3e 50 1c 00 	add	#28,	r14	;#0x001c
    4320:	81 4e 04 00 	mov	r14,	4(r1)	;
    4324:	1c 41 06 00 	mov	6(r1),	r12	;
    4328:	3c 50 8c ff 	add	#-116,	r12	;#0xff8c
    432c:	81 4c 00 00 	mov	r12,	0(r1)	;
    4330:	04 4e       	mov	r14,	r4	;

00004332 <.L14>:
    4332:	1e 41 04 00 	mov	4(r1),	r14	;
    4336:	a1 52 04 00 	add	#4,	4(r1)	;r2 As==10
    433a:	36 4e       	mov	@r14+,	r6	;
    433c:	37 4e       	mov	@r14+,	r7	;
    433e:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4342:	10 38       	jl	$+34     	;abs 0x4364
    4344:	2a 41       	mov	@r1,	r10	;
    4346:	15 41 0a 00 	mov	10(r1),	r5	;0x0000a

0000434a <.L13>:
    434a:	2e 4a       	mov	@r10,	r14	;
    434c:	1f 4a 02 00 	mov	2(r10),	r15	;
    4350:	3c 45       	mov	@r5+,	r12	;
    4352:	3d 45       	mov	@r5+,	r13	;
    4354:	b0 12 fc 40 	call	#16636		;#0x40fc
    4358:	06 8c       	sub	r12,	r6	;
    435a:	07 7d       	subc	r13,	r7	;
    435c:	3a 50 18 00 	add	#24,	r10	;#0x0018
    4360:	0a 94       	cmp	r4,	r10	;
    4362:	f3 23       	jnz	$-24     	;abs 0x434a

00004364 <.L12>:
    4364:	1c 41 04 00 	mov	4(r1),	r12	;
    4368:	8c 46 fc ff 	mov	r6,	-4(r12)	; 0xfffc
    436c:	8c 47 fe ff 	mov	r7,	-2(r12)	; 0xfffe
    4370:	a1 52 00 00 	add	#4,	0(r1)	;r2 As==10
    4374:	24 52       	add	#4,	r4	;r2 As==10
    4376:	91 91 0e 00 	cmp	14(r1),	0(r1)	;0x0000e
    437a:	00 00 
    437c:	da 23       	jnz	$-74     	;abs 0x4332
    437e:	91 53 08 00 	inc	8(r1)		;
    4382:	b1 50 1c 00 	add	#28,	16(r1)	;#0x001c, 0x0010
    4386:	10 00 
    4388:	b1 50 18 00 	add	#24,	10(r1)	;#0x0018, 0x000a
    438c:	0a 00 
    438e:	a1 52 06 00 	add	#4,	6(r1)	;r2 As==10
    4392:	b1 50 fc ff 	add	#-4,	22(r1)	;#0xfffc, 0x0016
    4396:	16 00 
    4398:	b1 90 05 00 	cmp	#5,	18(r1)	; 0x0012
    439c:	12 00 
    439e:	14 24       	jz	$+42     	;abs 0x43c8

000043a0 <.L16>:
    43a0:	91 53 12 00 	inc	18(r1)		;
    43a4:	7c 40 05 00 	mov.b	#5,	r12	;
    43a8:	1c 91 12 00 	cmp	18(r1),	r12	;0x00012
    43ac:	b0 38       	jl	$+354    	;abs 0x450e
    43ae:	14 41 10 00 	mov	16(r1),	r4	;0x00010
    43b2:	91 41 08 00 	mov	8(r1),	12(r1)	; 0x000c
    43b6:	0c 00 
    43b8:	1e 41 16 00 	mov	22(r1),	r14	;0x00016
    43bc:	3e 50 18 00 	add	#24,	r14	;#0x0018
    43c0:	81 4e 04 00 	mov	r14,	4(r1)	;
    43c4:	05 44       	mov	r4,	r5	;
    43c6:	86 3f       	jmp	$-242    	;abs 0x42d4

000043c8 <.L41>:
    43c8:	91 42 1c 02 	mov	&0x021c,24(r1)	;0x021c, 0x0018
    43cc:	18 00 
    43ce:	91 42 1e 02 	mov	&0x021e,26(r1)	;0x021e, 0x001a
    43d2:	1a 00 
    43d4:	b1 40 20 02 	mov	#544,	4(r1)	;#0x0220
    43d8:	04 00 
    43da:	04 41       	mov	r1,	r4	;
    43dc:	34 50 1c 00 	add	#28,	r4	;#0x001c
    43e0:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01

000043e4 <.L19>:
    43e4:	1e 41 04 00 	mov	4(r1),	r14	;
    43e8:	a1 52 04 00 	add	#4,	4(r1)	;r2 As==10
    43ec:	36 4e       	mov	@r14+,	r6	;
    43ee:	37 4e       	mov	@r14+,	r7	;
    43f0:	4c 43       	clr.b	r12		;
    43f2:	2c 91       	cmp	@r1,	r12	;
    43f4:	0f 34       	jge	$+32     	;abs 0x4414
    43f6:	0a 41       	mov	r1,	r10	;
    43f8:	3a 50 18 00 	add	#24,	r10	;#0x0018
    43fc:	15 41 14 00 	mov	20(r1),	r5	;0x00014

00004400 <.L18>:
    4400:	3e 4a       	mov	@r10+,	r14	;
    4402:	3f 4a       	mov	@r10+,	r15	;
    4404:	3c 45       	mov	@r5+,	r12	;
    4406:	3d 45       	mov	@r5+,	r13	;
    4408:	b0 12 fc 40 	call	#16636		;#0x40fc
    440c:	06 8c       	sub	r12,	r6	;
    440e:	07 7d       	subc	r13,	r7	;
    4410:	0a 94       	cmp	r4,	r10	;
    4412:	f6 23       	jnz	$-18     	;abs 0x4400

00004414 <.L17>:
    4414:	84 46 00 00 	mov	r6,	0(r4)	;
    4418:	84 47 02 00 	mov	r7,	2(r4)	;
    441c:	24 52       	add	#4,	r4	;r2 As==10
    441e:	91 53 00 00 	inc	0(r1)		;
    4422:	b1 50 18 00 	add	#24,	20(r1)	;#0x0018, 0x0014
    4426:	14 00 
    4428:	b1 90 06 00 	cmp	#6,	0(r1)	;
    442c:	00 00 
    442e:	da 23       	jnz	$-74     	;abs 0x43e4
    4430:	1e 42 c0 02 	mov	&0x02c0,r14	;0x02c0
    4434:	1f 42 c2 02 	mov	&0x02c2,r15	;0x02c2
    4438:	1c 41 2c 00 	mov	44(r1),	r12	;0x0002c
    443c:	1d 41 2e 00 	mov	46(r1),	r13	;0x0002e
    4440:	b0 12 4c 41 	call	#16716		;#0x414c
    4444:	82 4c 18 02 	mov	r12,	&0x0218	;
    4448:	82 4d 1a 02 	mov	r13,	&0x021a	;
    444c:	0e 41       	mov	r1,	r14	;
    444e:	3e 50 18 00 	add	#24,	r14	;#0x0018
    4452:	81 4e 06 00 	mov	r14,	6(r1)	;
    4456:	34 40 a8 02 	mov	#680,	r4	;#0x02a8
    445a:	b1 40 18 02 	mov	#536,	4(r1)	;#0x0218
    445e:	04 00 
    4460:	b1 40 05 00 	mov	#5,	0(r1)	;
    4464:	00 00 
    4466:	1c 3c       	jmp	$+58     	;abs 0x44a0

00004468 <.L20>:
    4468:	1e 44 fc ff 	mov	-4(r4),	r14	;
    446c:	1f 44 fe ff 	mov	-2(r4),	r15	;
    4470:	0c 46       	mov	r6,	r12	;
    4472:	0d 47       	mov	r7,	r13	;
    4474:	b0 12 4c 41 	call	#16716		;#0x414c
    4478:	1e 41 04 00 	mov	4(r1),	r14	;
    447c:	8e 4c fc ff 	mov	r12,	-4(r14)	; 0xfffc
    4480:	8e 4d fe ff 	mov	r13,	-2(r14)	; 0xfffe
    4484:	b1 53 00 00 	add	#-1,	0(r1)	;r3 As==11
    4488:	b1 50 fc ff 	add	#-4,	6(r1)	;#0xfffc
    448c:	06 00 
    448e:	34 50 e4 ff 	add	#-28,	r4	;#0xffe4
    4492:	3e 50 fc ff 	add	#-4,	r14	;#0xfffc
    4496:	81 4e 04 00 	mov	r14,	4(r1)	;
    449a:	81 93 00 00 	cmp	#0,	0(r1)	;r3 As==00
    449e:	1a 24       	jz	$+54     	;abs 0x44d4

000044a0 <.L22>:
    44a0:	1c 41 06 00 	mov	6(r1),	r12	;
    44a4:	16 4c 10 00 	mov	16(r12),r6	;0x00010
    44a8:	17 4c 12 00 	mov	18(r12),r7	;0x00012
    44ac:	7e 40 05 00 	mov.b	#5,	r14	;
    44b0:	2e 91       	cmp	@r1,	r14	;
    44b2:	da 3b       	jl	$-74     	;abs 0x4468
    44b4:	1a 41 04 00 	mov	4(r1),	r10	;
    44b8:	05 44       	mov	r4,	r5	;

000044ba <.L21>:
    44ba:	3e 4a       	mov	@r10+,	r14	;
    44bc:	3f 4a       	mov	@r10+,	r15	;
    44be:	3c 45       	mov	@r5+,	r12	;
    44c0:	3d 45       	mov	@r5+,	r13	;
    44c2:	b0 12 fc 40 	call	#16636		;#0x40fc
    44c6:	06 8c       	sub	r12,	r6	;
    44c8:	07 7d       	subc	r13,	r7	;
    44ca:	3c 40 1c 02 	mov	#540,	r12	;#0x021c
    44ce:	0c 9a       	cmp	r10,	r12	;
    44d0:	f4 23       	jnz	$-22     	;abs 0x44ba
    44d2:	ca 3f       	jmp	$-106    	;abs 0x4468

000044d4 <.L42>:
    44d4:	82 43 00 02 	mov	#0,	&0x0200	;r3 As==00
    44d8:	82 43 02 02 	mov	#0,	&0x0202	;r3 As==00
    44dc:	1c 42 00 02 	mov	&0x0200,r12	;0x0200
    44e0:	1d 42 02 02 	mov	&0x0202,r13	;0x0202
    44e4:	b0 12 2e 40 	call	#16430		;#0x402e
    44e8:	3a 40 04 02 	mov	#516,	r10	;#0x0204
    44ec:	37 40 1c 02 	mov	#540,	r7	;#0x021c

000044f0 <.L23>:
    44f0:	3c 4a       	mov	@r10+,	r12	;
    44f2:	3d 4a       	mov	@r10+,	r13	;
    44f4:	b0 12 2e 40 	call	#16430		;#0x402e
    44f8:	07 9a       	cmp	r10,	r7	;
    44fa:	fa 23       	jnz	$-10     	;abs 0x44f0
    44fc:	4c 43       	clr.b	r12		;
    44fe:	31 50 30 00 	add	#48,	r1	;#0x0030
    4502:	34 41       	pop	r4		;
    4504:	35 41       	pop	r5		;
    4506:	36 41       	pop	r6		;
    4508:	37 41       	pop	r7		;
    450a:	3a 41       	pop	r10		;
    450c:	30 41       	ret			

0000450e <.L8>:
    450e:	91 53 08 00 	inc	8(r1)		;
    4512:	b1 50 1c 00 	add	#28,	16(r1)	;#0x001c, 0x0010
    4516:	10 00 
    4518:	b1 50 18 00 	add	#24,	10(r1)	;#0x0018, 0x000a
    451c:	0a 00 
    451e:	a1 52 06 00 	add	#4,	6(r1)	;r2 As==10
    4522:	b1 50 fc ff 	add	#-4,	22(r1)	;#0xfffc, 0x0016
    4526:	16 00 
    4528:	3b 3f       	jmp	$-392    	;abs 0x43a0

0000452a <__mspabi_srli_15>:
    452a:	12 c3       	clrc			
    452c:	0c 10       	rrc	r12		;

0000452e <__mspabi_srli_14>:
    452e:	12 c3       	clrc			
    4530:	0c 10       	rrc	r12		;

00004532 <__mspabi_srli_13>:
    4532:	12 c3       	clrc			
    4534:	0c 10       	rrc	r12		;

00004536 <__mspabi_srli_12>:
    4536:	12 c3       	clrc			
    4538:	0c 10       	rrc	r12		;

0000453a <__mspabi_srli_11>:
    453a:	12 c3       	clrc			
    453c:	0c 10       	rrc	r12		;

0000453e <__mspabi_srli_10>:
    453e:	12 c3       	clrc			
    4540:	0c 10       	rrc	r12		;

00004542 <__mspabi_srli_9>:
    4542:	12 c3       	clrc			
    4544:	0c 10       	rrc	r12		;

00004546 <__mspabi_srli_8>:
    4546:	12 c3       	clrc			
    4548:	0c 10       	rrc	r12		;

0000454a <__mspabi_srli_7>:
    454a:	12 c3       	clrc			
    454c:	0c 10       	rrc	r12		;

0000454e <__mspabi_srli_6>:
    454e:	12 c3       	clrc			
    4550:	0c 10       	rrc	r12		;

00004552 <__mspabi_srli_5>:
    4552:	12 c3       	clrc			
    4554:	0c 10       	rrc	r12		;

00004556 <__mspabi_srli_4>:
    4556:	12 c3       	clrc			
    4558:	0c 10       	rrc	r12		;

0000455a <__mspabi_srli_3>:
    455a:	12 c3       	clrc			
    455c:	0c 10       	rrc	r12		;

0000455e <__mspabi_srli_2>:
    455e:	12 c3       	clrc			
    4560:	0c 10       	rrc	r12		;

00004562 <__mspabi_srli_1>:
    4562:	12 c3       	clrc			
    4564:	0c 10       	rrc	r12		;
    4566:	30 41       	ret			
