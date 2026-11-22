
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/ALU/ALU.elf:     file format elf32-msp430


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
    4038:	b0 12 48 42 	call	#16968		;#0x4248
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
    418e:	b0 12 ce 43 	call	#17358		;#0x43ce
    4192:	47 4c       	mov.b	r12,	r7	;
    4194:	1c 41 04 00 	mov	4(r1),	r12	;
    4198:	b0 12 ce 43 	call	#17358		;#0x43ce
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

000041d8 <__mspabi_remli>:
    41d8:	0a 12       	push	r10		;
    41da:	07 12       	push	r7		;
    41dc:	06 12       	push	r6		;
    41de:	05 12       	push	r5		;
    41e0:	31 80 06 00 	sub	#6,	r1	;
    41e4:	06 4c       	mov	r12,	r6	;
    41e6:	07 4d       	mov	r13,	r7	;
    41e8:	0a 4e       	mov	r14,	r10	;
    41ea:	0b 4f       	mov	r15,	r11	;
    41ec:	0d 93       	cmp	#0,	r13	;r3 As==00
    41ee:	17 38       	jl	$+48     	;abs 0x421e

000041f0 <.L50>:
    41f0:	0e 4a       	mov	r10,	r14	;
    41f2:	0f 4b       	mov	r11,	r15	;
    41f4:	0b 93       	cmp	#0,	r11	;r3 As==00
    41f6:	18 38       	jl	$+50     	;abs 0x4228

000041f8 <.L53>:
    41f8:	6a 43       	mov.b	#2,	r10	;r3 As==10
    41fa:	0a 51       	add	r1,	r10	;
    41fc:	81 4a 00 00 	mov	r10,	0(r1)	;
    4200:	b0 12 40 40 	call	#16448		;#0x4040
    4204:	07 93       	cmp	#0,	r7	;r3 As==00
    4206:	15 38       	jl	$+44     	;abs 0x4232

00004208 <.L54>:
    4208:	1c 41 02 00 	mov	2(r1),	r12	;
    420c:	1d 41 04 00 	mov	4(r1),	r13	;
    4210:	31 50 06 00 	add	#6,	r1	;
    4214:	35 41       	pop	r5		;
    4216:	36 41       	pop	r6		;
    4218:	37 41       	pop	r7		;
    421a:	3a 41       	pop	r10		;
    421c:	30 41       	ret			

0000421e <.L56>:
    421e:	4c 43       	clr.b	r12		;
    4220:	4d 43       	clr.b	r13		;
    4222:	0c 86       	sub	r6,	r12	;
    4224:	0d 77       	subc	r7,	r13	;
    4226:	e4 3f       	jmp	$-54     	;abs 0x41f0

00004228 <.L57>:
    4228:	4e 43       	clr.b	r14		;
    422a:	4f 43       	clr.b	r15		;
    422c:	0e 8a       	sub	r10,	r14	;
    422e:	0f 7b       	subc	r11,	r15	;
    4230:	e3 3f       	jmp	$-56     	;abs 0x41f8

00004232 <.L58>:
    4232:	4c 43       	clr.b	r12		;
    4234:	4d 43       	clr.b	r13		;
    4236:	1c 81 02 00 	sub	2(r1),	r12	;
    423a:	1d 71 04 00 	subc	4(r1),	r13	;
    423e:	81 4c 02 00 	mov	r12,	2(r1)	;
    4242:	81 4d 04 00 	mov	r13,	4(r1)	;
    4246:	e0 3f       	jmp	$-62     	;abs 0x4208

00004248 <benchmark_main>:
    4248:	0a 12       	push	r10		;
    424a:	07 12       	push	r7		;
    424c:	06 12       	push	r6		;
    424e:	05 12       	push	r5		;
    4250:	04 12       	push	r4		;
    4252:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    4256:	3a 40 24 40 	mov	#16420,	r10	;#0x4024
    425a:	8a 12       	call	r10		;
    425c:	06 4c       	mov	r12,	r6	;
    425e:	07 4d       	mov	r13,	r7	;
    4260:	8a 12       	call	r10		;
    4262:	81 4c 00 00 	mov	r12,	0(r1)	;
    4266:	81 4d 02 00 	mov	r13,	2(r1)	;
    426a:	05 46       	mov	r6,	r5	;
    426c:	05 5c       	add	r12,	r5	;
    426e:	14 41 02 00 	mov	2(r1),	r4	;
    4272:	04 67       	addc	r7,	r4	;
    4274:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    4278:	0c 45       	mov	r5,	r12	;
    427a:	0d 44       	mov	r4,	r13	;
    427c:	8a 12       	call	r10		;
    427e:	0c 46       	mov	r6,	r12	;
    4280:	0d 47       	mov	r7,	r13	;
    4282:	2c 81       	sub	@r1,	r12	;
    4284:	1d 71 02 00 	subc	2(r1),	r13	;
    4288:	8a 12       	call	r10		;
    428a:	2e 41       	mov	@r1,	r14	;
    428c:	1f 41 02 00 	mov	2(r1),	r15	;
    4290:	0c 46       	mov	r6,	r12	;
    4292:	0d 47       	mov	r7,	r13	;
    4294:	b0 12 fc 40 	call	#16636		;#0x40fc
    4298:	8a 12       	call	r10		;
    429a:	2e 41       	mov	@r1,	r14	;
    429c:	1f 41 02 00 	mov	2(r1),	r15	;
    42a0:	0c 46       	mov	r6,	r12	;
    42a2:	0d 47       	mov	r7,	r13	;
    42a4:	b0 12 4c 41 	call	#16716		;#0x414c
    42a8:	8a 12       	call	r10		;
    42aa:	2e 41       	mov	@r1,	r14	;
    42ac:	1f 41 02 00 	mov	2(r1),	r15	;
    42b0:	0c 46       	mov	r6,	r12	;
    42b2:	0d 47       	mov	r7,	r13	;
    42b4:	b0 12 d8 41 	call	#16856		;#0x41d8
    42b8:	8a 12       	call	r10		;
    42ba:	0c 46       	mov	r6,	r12	;
    42bc:	2c f1       	and	@r1,	r12	;
    42be:	0d 47       	mov	r7,	r13	;
    42c0:	1d f1 02 00 	and	2(r1),	r13	;
    42c4:	8a 12       	call	r10		;
    42c6:	0c 46       	mov	r6,	r12	;
    42c8:	2c d1       	bis	@r1,	r12	;
    42ca:	81 4c 08 00 	mov	r12,	8(r1)	;
    42ce:	0c 47       	mov	r7,	r12	;
    42d0:	1c d1 02 00 	bis	2(r1),	r12	;
    42d4:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    42d8:	1c 41 08 00 	mov	8(r1),	r12	;
    42dc:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    42e0:	8a 12       	call	r10		;
    42e2:	0c 46       	mov	r6,	r12	;
    42e4:	2c e1       	xor	@r1,	r12	;
    42e6:	0d 47       	mov	r7,	r13	;
    42e8:	1d e1 02 00 	xor	2(r1),	r13	;
    42ec:	8a 12       	call	r10		;
    42ee:	0c 46       	mov	r6,	r12	;
    42f0:	3c e3       	inv	r12		;
    42f2:	0d 47       	mov	r7,	r13	;
    42f4:	3d e3       	inv	r13		;
    42f6:	8a 12       	call	r10		;
    42f8:	2c 41       	mov	@r1,	r12	;
    42fa:	3c e3       	inv	r12		;
    42fc:	1d 41 02 00 	mov	2(r1),	r13	;
    4300:	3d e3       	inv	r13		;
    4302:	8a 12       	call	r10		;
    4304:	0c 46       	mov	r6,	r12	;
    4306:	0c 56       	add	r6,	r12	;
    4308:	0d 47       	mov	r7,	r13	;
    430a:	0d 67       	addc	r7,	r13	;
    430c:	0c 5c       	rla	r12		;
    430e:	0d 6d       	rlc	r13		;
    4310:	8a 12       	call	r10		;
    4312:	2c 41       	mov	@r1,	r12	;
    4314:	1d 41 02 00 	mov	2(r1),	r13	;
    4318:	0d 11       	rra	r13		;
    431a:	0c 10       	rrc	r12		;
    431c:	0d 11       	rra	r13		;
    431e:	0c 10       	rrc	r12		;
    4320:	8a 12       	call	r10		;
    4322:	4c 43       	clr.b	r12		;
    4324:	4d 43       	clr.b	r13		;
    4326:	0c 86       	sub	r6,	r12	;
    4328:	0d 77       	subc	r7,	r13	;
    432a:	8a 12       	call	r10		;
    432c:	2c 41       	mov	@r1,	r12	;
    432e:	1d 41 02 00 	mov	2(r1),	r13	;
    4332:	8a 12       	call	r10		;
    4334:	0c 45       	mov	r5,	r12	;
    4336:	0d 44       	mov	r4,	r13	;
    4338:	8a 12       	call	r10		;
    433a:	35 53       	add	#-1,	r5	;r3 As==11
    433c:	34 63       	addc	#-1,	r4	;r3 As==11
    433e:	0c 45       	mov	r5,	r12	;
    4340:	0d 44       	mov	r4,	r13	;
    4342:	8a 12       	call	r10		;
    4344:	05 55       	rla	r5		;
    4346:	81 45 04 00 	mov	r5,	4(r1)	;
    434a:	04 64       	rlc	r4		;
    434c:	81 44 06 00 	mov	r4,	6(r1)	;
    4350:	1c 41 04 00 	mov	4(r1),	r12	;
    4354:	1d 41 06 00 	mov	6(r1),	r13	;
    4358:	8a 12       	call	r10		;
    435a:	1c 41 04 00 	mov	4(r1),	r12	;
    435e:	1d 41 06 00 	mov	6(r1),	r13	;
    4362:	0d 11       	rra	r13		;
    4364:	0c 10       	rrc	r12		;
    4366:	8a 12       	call	r10		;
    4368:	0c 46       	mov	r6,	r12	;
    436a:	0c d7       	bis	r7,	r12	;
    436c:	0c 93       	cmp	#0,	r12	;r3 As==00
    436e:	2d 24       	jz	$+92     	;abs 0x43ca
    4370:	2c 41       	mov	@r1,	r12	;
    4372:	1c d1 02 00 	bis	2(r1),	r12	;
    4376:	0d 43       	clr	r13		;
    4378:	0d 8c       	sub	r12,	r13	;
    437a:	0c dd       	bis	r13,	r12	;
    437c:	b0 12 ce 43 	call	#17358		;#0x43ce

00004380 <.L2>:
    4380:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    4384:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4388:	0d 7d       	subc	r13,	r13	;
    438a:	3d e3       	inv	r13		;
    438c:	8a 12       	call	r10		;
    438e:	1c 41 08 00 	mov	8(r1),	r12	;
    4392:	1c d1 0a 00 	bis	10(r1),	r12	;0x0000a
    4396:	0d 43       	clr	r13		;
    4398:	0d 8c       	sub	r12,	r13	;
    439a:	0c dd       	bis	r13,	r12	;
    439c:	b0 12 ce 43 	call	#17358		;#0x43ce
    43a0:	0d 43       	clr	r13		;
    43a2:	8a 12       	call	r10		;
    43a4:	06 d7       	bis	r7,	r6	;
    43a6:	0c 43       	clr	r12		;
    43a8:	0c 86       	sub	r6,	r12	;
    43aa:	0c d6       	bis	r6,	r12	;
    43ac:	3c e3       	inv	r12		;
    43ae:	b0 12 ce 43 	call	#17358		;#0x43ce
    43b2:	0d 43       	clr	r13		;
    43b4:	8a 12       	call	r10		;
    43b6:	4c 43       	clr.b	r12		;
    43b8:	4d 43       	clr.b	r13		;
    43ba:	31 50 0c 00 	add	#12,	r1	;#0x000c
    43be:	34 41       	pop	r4		;
    43c0:	35 41       	pop	r5		;
    43c2:	36 41       	pop	r6		;
    43c4:	37 41       	pop	r7		;
    43c6:	3a 41       	pop	r10		;
    43c8:	30 41       	ret			

000043ca <.L4>:
    43ca:	4c 43       	clr.b	r12		;
    43cc:	d9 3f       	jmp	$-76     	;abs 0x4380

000043ce <__mspabi_srli_15>:
    43ce:	12 c3       	clrc			
    43d0:	0c 10       	rrc	r12		;

000043d2 <__mspabi_srli_14>:
    43d2:	12 c3       	clrc			
    43d4:	0c 10       	rrc	r12		;

000043d6 <__mspabi_srli_13>:
    43d6:	12 c3       	clrc			
    43d8:	0c 10       	rrc	r12		;

000043da <__mspabi_srli_12>:
    43da:	12 c3       	clrc			
    43dc:	0c 10       	rrc	r12		;

000043de <__mspabi_srli_11>:
    43de:	12 c3       	clrc			
    43e0:	0c 10       	rrc	r12		;

000043e2 <__mspabi_srli_10>:
    43e2:	12 c3       	clrc			
    43e4:	0c 10       	rrc	r12		;

000043e6 <__mspabi_srli_9>:
    43e6:	12 c3       	clrc			
    43e8:	0c 10       	rrc	r12		;

000043ea <__mspabi_srli_8>:
    43ea:	12 c3       	clrc			
    43ec:	0c 10       	rrc	r12		;

000043ee <__mspabi_srli_7>:
    43ee:	12 c3       	clrc			
    43f0:	0c 10       	rrc	r12		;

000043f2 <__mspabi_srli_6>:
    43f2:	12 c3       	clrc			
    43f4:	0c 10       	rrc	r12		;

000043f6 <__mspabi_srli_5>:
    43f6:	12 c3       	clrc			
    43f8:	0c 10       	rrc	r12		;

000043fa <__mspabi_srli_4>:
    43fa:	12 c3       	clrc			
    43fc:	0c 10       	rrc	r12		;

000043fe <__mspabi_srli_3>:
    43fe:	12 c3       	clrc			
    4400:	0c 10       	rrc	r12		;

00004402 <__mspabi_srli_2>:
    4402:	12 c3       	clrc			
    4404:	0c 10       	rrc	r12		;

00004406 <__mspabi_srli_1>:
    4406:	12 c3       	clrc			
    4408:	0c 10       	rrc	r12		;
    440a:	30 41       	ret			
