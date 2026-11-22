
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/matmult-int/matmult-int.elf:     file format elf32-msp430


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
    4038:	b0 12 d0 41 	call	#16848		;#0x41d0
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <memcpy>:
    4040:	0e 93       	cmp	#0,	r14	;r3 As==00
    4042:	07 24       	jz	$+16     	;abs 0x4052
    4044:	0f 4c       	mov	r12,	r15	;
    4046:	0e 5d       	add	r13,	r14	;

00004048 <.L3>:
    4048:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;
    404c:	1f 53       	inc	r15		;
    404e:	0d 9e       	cmp	r14,	r13	;
    4050:	fb 23       	jnz	$-8      	;abs 0x4048

00004052 <.L2>:
    4052:	30 41       	ret			

00004054 <udivmod32>:
    4054:	0a 12       	push	r10		;
    4056:	07 12       	push	r7		;
    4058:	06 12       	push	r6		;
    405a:	05 12       	push	r5		;
    405c:	04 12       	push	r4		;
    405e:	06 4c       	mov	r12,	r6	;
    4060:	07 4d       	mov	r13,	r7	;
    4062:	0f 9d       	cmp	r13,	r15	;
    4064:	1a 2c       	jc	$+54     	;abs 0x409a

00004066 <.L18>:
    4066:	0f 93       	cmp	#0,	r15	;r3 As==00
    4068:	50 38       	jl	$+162    	;abs 0x410a
    406a:	5a 43       	mov.b	#1,	r10	;r3 As==01
    406c:	4b 43       	clr.b	r11		;
    406e:	0d 47       	mov	r7,	r13	;

00004070 <.L10>:
    4070:	04 4e       	mov	r14,	r4	;
    4072:	05 4f       	mov	r15,	r5	;
    4074:	04 5e       	add	r14,	r4	;
    4076:	05 6f       	addc	r15,	r5	;
    4078:	0e 44       	mov	r4,	r14	;
    407a:	0f 45       	mov	r5,	r15	;
    407c:	04 4a       	mov	r10,	r4	;
    407e:	05 4b       	mov	r11,	r5	;
    4080:	04 5a       	add	r10,	r4	;
    4082:	05 6b       	addc	r11,	r5	;
    4084:	0a 44       	mov	r4,	r10	;
    4086:	0b 45       	mov	r5,	r11	;
    4088:	0f 97       	cmp	r7,	r15	;
    408a:	0e 2c       	jc	$+30     	;abs 0x40a8

0000408c <.L5>:
    408c:	0c 4a       	mov	r10,	r12	;
    408e:	0c db       	bis	r11,	r12	;
    4090:	0c 93       	cmp	#0,	r12	;r3 As==00
    4092:	2d 24       	jz	$+92     	;abs 0x40ee
    4094:	0f 93       	cmp	#0,	r15	;r3 As==00
    4096:	ec 37       	jge	$-38     	;abs 0x4070
    4098:	0f 3c       	jmp	$+32     	;abs 0x40b8

0000409a <.L24>:
    409a:	0d 9f       	cmp	r15,	r13	;
    409c:	02 20       	jnz	$+6      	;abs 0x40a2
    409e:	0e 9c       	cmp	r12,	r14	;
    40a0:	e2 2b       	jnc	$-58     	;abs 0x4066

000040a2 <.L15>:
    40a2:	5a 43       	mov.b	#1,	r10	;r3 As==01
    40a4:	4b 43       	clr.b	r11		;
    40a6:	08 3c       	jmp	$+18     	;abs 0x40b8

000040a8 <.L25>:
    40a8:	0d 9f       	cmp	r15,	r13	;
    40aa:	02 20       	jnz	$+6      	;abs 0x40b0
    40ac:	0e 96       	cmp	r6,	r14	;
    40ae:	ee 2b       	jnc	$-34     	;abs 0x408c

000040b0 <.L19>:
    40b0:	0c 4a       	mov	r10,	r12	;
    40b2:	0c db       	bis	r11,	r12	;
    40b4:	0c 93       	cmp	#0,	r12	;r3 As==00
    40b6:	03 24       	jz	$+8      	;abs 0x40be

000040b8 <.L7>:
    40b8:	4c 43       	clr.b	r12		;
    40ba:	4d 43       	clr.b	r13		;
    40bc:	11 3c       	jmp	$+36     	;abs 0x40e0

000040be <.L26>:
    40be:	0c 4a       	mov	r10,	r12	;
    40c0:	0d 4b       	mov	r11,	r13	;
    40c2:	17 3c       	jmp	$+48     	;abs 0x40f2

000040c4 <.L20>:
    40c4:	06 8e       	sub	r14,	r6	;
    40c6:	07 7f       	subc	r15,	r7	;
    40c8:	0c da       	bis	r10,	r12	;
    40ca:	0d db       	bis	r11,	r13	;

000040cc <.L12>:
    40cc:	12 c3       	clrc			
    40ce:	0b 10       	rrc	r11		;
    40d0:	0a 10       	rrc	r10		;
    40d2:	12 c3       	clrc			
    40d4:	0f 10       	rrc	r15		;
    40d6:	0e 10       	rrc	r14		;
    40d8:	05 4a       	mov	r10,	r5	;
    40da:	05 db       	bis	r11,	r5	;
    40dc:	05 93       	cmp	#0,	r5	;r3 As==00
    40de:	09 24       	jz	$+20     	;abs 0x40f2

000040e0 <.L14>:
    40e0:	07 9f       	cmp	r15,	r7	;
    40e2:	f4 2b       	jnc	$-22     	;abs 0x40cc
    40e4:	0f 97       	cmp	r7,	r15	;
    40e6:	ee 23       	jnz	$-34     	;abs 0x40c4
    40e8:	06 9e       	cmp	r14,	r6	;
    40ea:	f0 2b       	jnc	$-30     	;abs 0x40cc
    40ec:	eb 3f       	jmp	$-40     	;abs 0x40c4

000040ee <.L17>:
    40ee:	0c 4a       	mov	r10,	r12	;
    40f0:	0d 4b       	mov	r11,	r13	;

000040f2 <.L8>:
    40f2:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    40f6:	8e 46 00 00 	mov	r6,	0(r14)	;
    40fa:	8e 47 02 00 	mov	r7,	2(r14)	;
    40fe:	34 41       	pop	r4		;
    4100:	35 41       	pop	r5		;
    4102:	36 41       	pop	r6		;
    4104:	37 41       	pop	r7		;
    4106:	3a 41       	pop	r10		;
    4108:	30 41       	ret			

0000410a <.L16>:
    410a:	5a 43       	mov.b	#1,	r10	;r3 As==01
    410c:	4b 43       	clr.b	r11		;
    410e:	d4 3f       	jmp	$-86     	;abs 0x40b8

00004110 <__mspabi_mpyl>:
    4110:	0a 12       	push	r10		;
    4112:	07 12       	push	r7		;
    4114:	06 12       	push	r6		;
    4116:	0a 4c       	mov	r12,	r10	;
    4118:	0b 4d       	mov	r13,	r11	;
    411a:	0c 4e       	mov	r14,	r12	;
    411c:	0c df       	bis	r15,	r12	;
    411e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4120:	17 24       	jz	$+48     	;abs 0x4150
    4122:	46 43       	clr.b	r6		;
    4124:	47 43       	clr.b	r7		;
    4126:	0d 3c       	jmp	$+28     	;abs 0x4142

00004128 <.L30>:
    4128:	0c 4a       	mov	r10,	r12	;
    412a:	0d 4b       	mov	r11,	r13	;
    412c:	0c 5a       	add	r10,	r12	;
    412e:	0d 6b       	addc	r11,	r13	;
    4130:	0a 4c       	mov	r12,	r10	;
    4132:	0b 4d       	mov	r13,	r11	;
    4134:	12 c3       	clrc			
    4136:	0f 10       	rrc	r15		;
    4138:	0e 10       	rrc	r14		;
    413a:	0d 4e       	mov	r14,	r13	;
    413c:	0d df       	bis	r15,	r13	;
    413e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4140:	09 24       	jz	$+20     	;abs 0x4154

00004142 <.L32>:
    4142:	0c 4e       	mov	r14,	r12	;
    4144:	5c f3       	and.b	#1,	r12	;r3 As==01
    4146:	0c 93       	cmp	#0,	r12	;r3 As==00
    4148:	ef 27       	jz	$-32     	;abs 0x4128
    414a:	06 5a       	add	r10,	r6	;
    414c:	07 6b       	addc	r11,	r7	;
    414e:	ec 3f       	jmp	$-38     	;abs 0x4128

00004150 <.L33>:
    4150:	06 4e       	mov	r14,	r6	;
    4152:	07 4f       	mov	r15,	r7	;

00004154 <.L27>:
    4154:	0c 46       	mov	r6,	r12	;
    4156:	0d 47       	mov	r7,	r13	;
    4158:	36 41       	pop	r6		;
    415a:	37 41       	pop	r7		;
    415c:	3a 41       	pop	r10		;
    415e:	30 41       	ret			

00004160 <__mspabi_remli>:
    4160:	0a 12       	push	r10		;
    4162:	07 12       	push	r7		;
    4164:	06 12       	push	r6		;
    4166:	05 12       	push	r5		;
    4168:	31 80 06 00 	sub	#6,	r1	;
    416c:	06 4c       	mov	r12,	r6	;
    416e:	07 4d       	mov	r13,	r7	;
    4170:	0a 4e       	mov	r14,	r10	;
    4172:	0b 4f       	mov	r15,	r11	;
    4174:	0d 93       	cmp	#0,	r13	;r3 As==00
    4176:	17 38       	jl	$+48     	;abs 0x41a6

00004178 <.L50>:
    4178:	0e 4a       	mov	r10,	r14	;
    417a:	0f 4b       	mov	r11,	r15	;
    417c:	0b 93       	cmp	#0,	r11	;r3 As==00
    417e:	18 38       	jl	$+50     	;abs 0x41b0

00004180 <.L53>:
    4180:	6a 43       	mov.b	#2,	r10	;r3 As==10
    4182:	0a 51       	add	r1,	r10	;
    4184:	81 4a 00 00 	mov	r10,	0(r1)	;
    4188:	b0 12 54 40 	call	#16468		;#0x4054
    418c:	07 93       	cmp	#0,	r7	;r3 As==00
    418e:	15 38       	jl	$+44     	;abs 0x41ba

00004190 <.L54>:
    4190:	1c 41 02 00 	mov	2(r1),	r12	;
    4194:	1d 41 04 00 	mov	4(r1),	r13	;
    4198:	31 50 06 00 	add	#6,	r1	;
    419c:	35 41       	pop	r5		;
    419e:	36 41       	pop	r6		;
    41a0:	37 41       	pop	r7		;
    41a2:	3a 41       	pop	r10		;
    41a4:	30 41       	ret			

000041a6 <.L56>:
    41a6:	4c 43       	clr.b	r12		;
    41a8:	4d 43       	clr.b	r13		;
    41aa:	0c 86       	sub	r6,	r12	;
    41ac:	0d 77       	subc	r7,	r13	;
    41ae:	e4 3f       	jmp	$-54     	;abs 0x4178

000041b0 <.L57>:
    41b0:	4e 43       	clr.b	r14		;
    41b2:	4f 43       	clr.b	r15		;
    41b4:	0e 8a       	sub	r10,	r14	;
    41b6:	0f 7b       	subc	r11,	r15	;
    41b8:	e3 3f       	jmp	$-56     	;abs 0x4180

000041ba <.L58>:
    41ba:	4c 43       	clr.b	r12		;
    41bc:	4d 43       	clr.b	r13		;
    41be:	1c 81 02 00 	sub	2(r1),	r12	;
    41c2:	1d 71 04 00 	subc	4(r1),	r13	;
    41c6:	81 4c 02 00 	mov	r12,	2(r1)	;
    41ca:	81 4d 04 00 	mov	r13,	4(r1)	;
    41ce:	e0 3f       	jmp	$-62     	;abs 0x4190

000041d0 <benchmark_main>:
    41d0:	0a 12       	push	r10		;
    41d2:	07 12       	push	r7		;
    41d4:	06 12       	push	r6		;
    41d6:	05 12       	push	r5		;
    41d8:	04 12       	push	r4		;
    41da:	31 80 10 00 	sub	#16,	r1	;#0x0010
    41de:	b0 12 24 40 	call	#16420		;#0x4024
    41e2:	47 43       	clr.b	r7		;
    41e4:	4a 4c       	mov.b	r12,	r10	;
    41e6:	36 40 a4 03 	mov	#932,	r6	;#0x03a4
    41ea:	81 44 06 00 	mov	r4,	6(r1)	;
    41ee:	81 45 08 00 	mov	r5,	8(r1)	;
    41f2:	05 46       	mov	r6,	r5	;

000041f4 <.L2>:
    41f4:	06 45       	mov	r5,	r6	;
    41f6:	36 50 ec ff 	add	#-20,	r6	;#0xffec
    41fa:	81 45 00 00 	mov	r5,	0(r1)	;

000041fe <.L3>:
    41fe:	0c 4a       	mov	r10,	r12	;
    4200:	0d 47       	mov	r7,	r13	;
    4202:	b0 12 e0 43 	call	#17376		;#0x43e0
    4206:	04 4c       	mov	r12,	r4	;
    4208:	04 5a       	add	r10,	r4	;
    420a:	05 4d       	mov	r13,	r5	;
    420c:	05 67       	addc	r7,	r5	;
    420e:	0e 44       	mov	r4,	r14	;
    4210:	0f 45       	mov	r5,	r15	;
    4212:	0e 5e       	rla	r14		;
    4214:	0f 6f       	rlc	r15		;
    4216:	0e 5e       	rla	r14		;
    4218:	0f 6f       	rlc	r15		;
    421a:	0c 4e       	mov	r14,	r12	;
    421c:	0c 5a       	add	r10,	r12	;
    421e:	0d 4f       	mov	r15,	r13	;
    4220:	0d 67       	addc	r7,	r13	;
    4222:	3e 40 9f 1f 	mov	#8095,	r14	;#0x1f9f
    4226:	4f 43       	clr.b	r15		;
    4228:	3c 50 51 00 	add	#81,	r12	;#0x0051
    422c:	0d 63       	adc	r13		;
    422e:	b0 12 60 41 	call	#16736		;#0x4160
    4232:	0a 4c       	mov	r12,	r10	;
    4234:	07 4d       	mov	r13,	r7	;
    4236:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    423a:	0d 7d       	subc	r13,	r13	;
    423c:	3d e3       	inv	r13		;
    423e:	86 4c 00 00 	mov	r12,	0(r6)	;
    4242:	86 4d 02 00 	mov	r13,	2(r6)	;
    4246:	26 52       	add	#4,	r6	;r2 As==10
    4248:	26 91       	cmp	@r1,	r6	;
    424a:	d9 23       	jnz	$-76     	;abs 0x41fe
    424c:	81 44 02 00 	mov	r4,	2(r1)	;
    4250:	81 45 04 00 	mov	r5,	4(r1)	;
    4254:	25 41       	mov	@r1,	r5	;
    4256:	35 50 14 00 	add	#20,	r5	;#0x0014
    425a:	35 90 08 04 	cmp	#1032,	r5	;#0x0408
    425e:	ca 23       	jnz	$-106    	;abs 0x41f4
    4260:	b1 40 dc 02 	mov	#732,	0(r1)	;#0x02dc
    4264:	00 00 

00004266 <.L4>:
    4266:	26 41       	mov	@r1,	r6	;
    4268:	36 50 ec ff 	add	#-20,	r6	;#0xffec

0000426c <.L5>:
    426c:	0c 4a       	mov	r10,	r12	;
    426e:	0d 47       	mov	r7,	r13	;
    4270:	b0 12 e0 43 	call	#17376		;#0x43e0
    4274:	04 4c       	mov	r12,	r4	;
    4276:	04 5a       	add	r10,	r4	;
    4278:	05 4d       	mov	r13,	r5	;
    427a:	05 67       	addc	r7,	r5	;
    427c:	0e 44       	mov	r4,	r14	;
    427e:	0f 45       	mov	r5,	r15	;
    4280:	0e 5e       	rla	r14		;
    4282:	0f 6f       	rlc	r15		;
    4284:	0e 5e       	rla	r14		;
    4286:	0f 6f       	rlc	r15		;
    4288:	0c 4e       	mov	r14,	r12	;
    428a:	0c 5a       	add	r10,	r12	;
    428c:	0d 4f       	mov	r15,	r13	;
    428e:	0d 67       	addc	r7,	r13	;
    4290:	3e 40 9f 1f 	mov	#8095,	r14	;#0x1f9f
    4294:	4f 43       	clr.b	r15		;
    4296:	3c 50 51 00 	add	#81,	r12	;#0x0051
    429a:	0d 63       	adc	r13		;
    429c:	b0 12 60 41 	call	#16736		;#0x4160
    42a0:	0a 4c       	mov	r12,	r10	;
    42a2:	07 4d       	mov	r13,	r7	;
    42a4:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    42a8:	0d 7d       	subc	r13,	r13	;
    42aa:	3d e3       	inv	r13		;
    42ac:	86 4c 00 00 	mov	r12,	0(r6)	;
    42b0:	86 4d 02 00 	mov	r13,	2(r6)	;
    42b4:	26 52       	add	#4,	r6	;r2 As==10
    42b6:	26 91       	cmp	@r1,	r6	;
    42b8:	d9 23       	jnz	$-76     	;abs 0x426c
    42ba:	b1 50 14 00 	add	#20,	0(r1)	;#0x0014
    42be:	00 00 
    42c0:	b1 90 40 03 	cmp	#832,	0(r1)	;#0x0340
    42c4:	00 00 
    42c6:	cf 23       	jnz	$-96     	;abs 0x4266
    42c8:	82 4a f4 03 	mov	r10,	&0x03f4	;
    42cc:	82 47 f6 03 	mov	r7,	&0x03f6	;
    42d0:	3a 40 40 40 	mov	#16448,	r10	;#0x4040
    42d4:	7e 40 64 00 	mov.b	#100,	r14	;#0x0064
    42d8:	3d 40 90 03 	mov	#912,	r13	;#0x0390
    42dc:	3c 40 2c 03 	mov	#812,	r12	;#0x032c
    42e0:	8a 12       	call	r10		;
    42e2:	7e 40 64 00 	mov.b	#100,	r14	;#0x0064
    42e6:	3d 40 c8 02 	mov	#712,	r13	;#0x02c8
    42ea:	3c 40 64 02 	mov	#612,	r12	;#0x0264
    42ee:	8a 12       	call	r10		;
    42f0:	b1 40 14 02 	mov	#532,	14(r1)	;#0x0214, 0x000e
    42f4:	0e 00 
    42f6:	b1 40 2c 03 	mov	#812,	12(r1)	;#0x032c, 0x000c
    42fa:	0c 00 
    42fc:	b1 40 40 03 	mov	#832,	0(r1)	;#0x0340
    4300:	00 00 
    4302:	b1 40 14 02 	mov	#532,	10(r1)	;#0x0214, 0x000a
    4306:	0a 00 
    4308:	35 3c       	jmp	$+108    	;abs 0x4374

0000430a <.L21>:
    430a:	1d 41 06 00 	mov	6(r1),	r13	;
    430e:	8d 46 fc ff 	mov	r6,	-4(r13)	; 0xfffc
    4312:	8d 47 fe ff 	mov	r7,	-2(r13)	; 0xfffe
    4316:	a1 52 02 00 	add	#4,	2(r1)	;r2 As==10
    431a:	14 91 0a 00 	cmp	10(r1),	r4	;0x0000a
    431e:	1d 24       	jz	$+60     	;abs 0x435a

00004320 <.L9>:
    4320:	84 43 00 00 	mov	#0,	0(r4)	;r3 As==00
    4324:	84 43 02 00 	mov	#0,	2(r4)	;r3 As==00
    4328:	24 52       	add	#4,	r4	;r2 As==10
    432a:	81 44 06 00 	mov	r4,	6(r1)	;
    432e:	16 44 fc ff 	mov	-4(r4),	r6	;
    4332:	17 44 fe ff 	mov	-2(r4),	r7	;
    4336:	15 41 02 00 	mov	2(r1),	r5	;
    433a:	1a 41 0c 00 	mov	12(r1),	r10	;0x0000c

0000433e <.L8>:
    433e:	2e 45       	mov	@r5,	r14	;
    4340:	1f 45 02 00 	mov	2(r5),	r15	;
    4344:	3c 4a       	mov	@r10+,	r12	;
    4346:	3d 4a       	mov	@r10+,	r13	;
    4348:	b0 12 10 41 	call	#16656		;#0x4110
    434c:	06 5c       	add	r12,	r6	;
    434e:	07 6d       	addc	r13,	r7	;
    4350:	35 50 14 00 	add	#20,	r5	;#0x0014
    4354:	2a 91       	cmp	@r1,	r10	;
    4356:	f3 23       	jnz	$-24     	;abs 0x433e
    4358:	d8 3f       	jmp	$-78     	;abs 0x430a

0000435a <.L20>:
    435a:	b1 50 14 00 	add	#20,	10(r1)	;#0x0014, 0x000a
    435e:	0a 00 
    4360:	b1 50 14 00 	add	#20,	12(r1)	;#0x0014, 0x000c
    4364:	0c 00 
    4366:	b1 50 14 00 	add	#20,	0(r1)	;#0x0014
    436a:	00 00 
    436c:	b1 90 90 03 	cmp	#912,	12(r1)	;#0x0390, 0x000c
    4370:	0c 00 
    4372:	08 24       	jz	$+18     	;abs 0x4384

00004374 <.L7>:
    4374:	14 41 0a 00 	mov	10(r1),	r4	;0x0000a
    4378:	34 50 ec ff 	add	#-20,	r4	;#0xffec
    437c:	b1 40 64 02 	mov	#612,	2(r1)	;#0x0264
    4380:	02 00 
    4382:	ce 3f       	jmp	$-98     	;abs 0x4320

00004384 <.L22>:
    4384:	37 40 78 02 	mov	#632,	r7	;#0x0278
    4388:	16 41 0e 00 	mov	14(r1),	r6	;0x0000e

0000438c <.L10>:
    438c:	0a 46       	mov	r6,	r10	;
    438e:	3a 50 ec ff 	add	#-20,	r10	;#0xffec

00004392 <.L11>:
    4392:	3c 4a       	mov	@r10+,	r12	;
    4394:	3d 4a       	mov	@r10+,	r13	;
    4396:	b0 12 2e 40 	call	#16430		;#0x402e
    439a:	06 9a       	cmp	r10,	r6	;
    439c:	fa 23       	jnz	$-10     	;abs 0x4392
    439e:	36 50 14 00 	add	#20,	r6	;#0x0014
    43a2:	06 97       	cmp	r7,	r6	;
    43a4:	f3 23       	jnz	$-24     	;abs 0x438c
    43a6:	4c 43       	clr.b	r12		;
    43a8:	31 50 10 00 	add	#16,	r1	;#0x0010
    43ac:	34 41       	pop	r4		;
    43ae:	35 41       	pop	r5		;
    43b0:	36 41       	pop	r6		;
    43b2:	37 41       	pop	r7		;
    43b4:	3a 41       	pop	r10		;
    43b6:	30 41       	ret			

000043b8 <__mspabi_slll_15>:
    43b8:	0c 5c       	rla	r12		;
    43ba:	0d 6d       	rlc	r13		;

000043bc <__mspabi_slll_14>:
    43bc:	0c 5c       	rla	r12		;
    43be:	0d 6d       	rlc	r13		;

000043c0 <__mspabi_slll_13>:
    43c0:	0c 5c       	rla	r12		;
    43c2:	0d 6d       	rlc	r13		;

000043c4 <__mspabi_slll_12>:
    43c4:	0c 5c       	rla	r12		;
    43c6:	0d 6d       	rlc	r13		;

000043c8 <__mspabi_slll_11>:
    43c8:	0c 5c       	rla	r12		;
    43ca:	0d 6d       	rlc	r13		;

000043cc <__mspabi_slll_10>:
    43cc:	0c 5c       	rla	r12		;
    43ce:	0d 6d       	rlc	r13		;

000043d0 <__mspabi_slll_9>:
    43d0:	0c 5c       	rla	r12		;
    43d2:	0d 6d       	rlc	r13		;

000043d4 <__mspabi_slll_8>:
    43d4:	0c 5c       	rla	r12		;
    43d6:	0d 6d       	rlc	r13		;

000043d8 <__mspabi_slll_7>:
    43d8:	0c 5c       	rla	r12		;
    43da:	0d 6d       	rlc	r13		;

000043dc <__mspabi_slll_6>:
    43dc:	0c 5c       	rla	r12		;
    43de:	0d 6d       	rlc	r13		;

000043e0 <__mspabi_slll_5>:
    43e0:	0c 5c       	rla	r12		;
    43e2:	0d 6d       	rlc	r13		;

000043e4 <__mspabi_slll_4>:
    43e4:	0c 5c       	rla	r12		;
    43e6:	0d 6d       	rlc	r13		;

000043e8 <__mspabi_slll_3>:
    43e8:	0c 5c       	rla	r12		;
    43ea:	0d 6d       	rlc	r13		;

000043ec <__mspabi_slll_2>:
    43ec:	0c 5c       	rla	r12		;
    43ee:	0d 6d       	rlc	r13		;

000043f0 <__mspabi_slll_1>:
    43f0:	0c 5c       	rla	r12		;
    43f2:	0d 6d       	rlc	r13		;
    43f4:	30 41       	ret			
