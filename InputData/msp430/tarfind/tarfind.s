
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/tarfind/tarfind.elf:     file format elf32-msp430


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
    4038:	b0 12 6a 43 	call	#17258		;#0x436a
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <memset>:
    4040:	0e 93       	cmp	#0,	r14	;r3 As==00
    4042:	07 24       	jz	$+16     	;abs 0x4052
    4044:	0e 5c       	add	r12,	r14	;
    4046:	0f 4c       	mov	r12,	r15	;

00004048 <.L14>:
    4048:	1f 53       	inc	r15		;
    404a:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    404e:	0e 9f       	cmp	r15,	r14	;
    4050:	fb 23       	jnz	$-8      	;abs 0x4048

00004052 <.L13>:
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

00004110 <__mspabi_remli>:
    4110:	0a 12       	push	r10		;
    4112:	07 12       	push	r7		;
    4114:	06 12       	push	r6		;
    4116:	05 12       	push	r5		;
    4118:	31 80 06 00 	sub	#6,	r1	;
    411c:	06 4c       	mov	r12,	r6	;
    411e:	07 4d       	mov	r13,	r7	;
    4120:	0a 4e       	mov	r14,	r10	;
    4122:	0b 4f       	mov	r15,	r11	;
    4124:	0d 93       	cmp	#0,	r13	;r3 As==00
    4126:	17 38       	jl	$+48     	;abs 0x4156

00004128 <.L50>:
    4128:	0e 4a       	mov	r10,	r14	;
    412a:	0f 4b       	mov	r11,	r15	;
    412c:	0b 93       	cmp	#0,	r11	;r3 As==00
    412e:	18 38       	jl	$+50     	;abs 0x4160

00004130 <.L53>:
    4130:	6a 43       	mov.b	#2,	r10	;r3 As==10
    4132:	0a 51       	add	r1,	r10	;
    4134:	81 4a 00 00 	mov	r10,	0(r1)	;
    4138:	b0 12 54 40 	call	#16468		;#0x4054
    413c:	07 93       	cmp	#0,	r7	;r3 As==00
    413e:	15 38       	jl	$+44     	;abs 0x416a

00004140 <.L54>:
    4140:	1c 41 02 00 	mov	2(r1),	r12	;
    4144:	1d 41 04 00 	mov	4(r1),	r13	;
    4148:	31 50 06 00 	add	#6,	r1	;
    414c:	35 41       	pop	r5		;
    414e:	36 41       	pop	r6		;
    4150:	37 41       	pop	r7		;
    4152:	3a 41       	pop	r10		;
    4154:	30 41       	ret			

00004156 <.L56>:
    4156:	4c 43       	clr.b	r12		;
    4158:	4d 43       	clr.b	r13		;
    415a:	0c 86       	sub	r6,	r12	;
    415c:	0d 77       	subc	r7,	r13	;
    415e:	e4 3f       	jmp	$-54     	;abs 0x4128

00004160 <.L57>:
    4160:	4e 43       	clr.b	r14		;
    4162:	4f 43       	clr.b	r15		;
    4164:	0e 8a       	sub	r10,	r14	;
    4166:	0f 7b       	subc	r11,	r15	;
    4168:	e3 3f       	jmp	$-56     	;abs 0x4130

0000416a <.L58>:
    416a:	4c 43       	clr.b	r12		;
    416c:	4d 43       	clr.b	r13		;
    416e:	1c 81 02 00 	sub	2(r1),	r12	;
    4172:	1d 71 04 00 	subc	4(r1),	r13	;
    4176:	81 4c 02 00 	mov	r12,	2(r1)	;
    417a:	81 4d 04 00 	mov	r13,	4(r1)	;
    417e:	e0 3f       	jmp	$-62     	;abs 0x4140

00004180 <benchmark_body>:
    4180:	0a 12       	push	r10		;
    4182:	07 12       	push	r7		;
    4184:	06 12       	push	r6		;
    4186:	05 12       	push	r5		;
    4188:	04 12       	push	r4		;
    418a:	31 80 10 00 	sub	#16,	r1	;#0x0010
    418e:	b2 40 ba 02 	mov	#698,	&0x0202	;#0x02ba
    4192:	02 02 
    4194:	b2 40 ac 00 	mov	#172,	&0x0200	;#0x00ac
    4198:	00 02 
    419a:	b2 40 ba 02 	mov	#698,	&0x0204	;#0x02ba
    419e:	04 02 
    41a0:	b1 40 0e 02 	mov	#526,	6(r1)	;#0x020e
    41a4:	06 00 
    41a6:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00

000041aa <.L4>:
    41aa:	91 41 06 00 	mov	6(r1),	14(r1)	; 0x000e
    41ae:	0e 00 
    41b0:	7e 40 39 00 	mov.b	#57,	r14	;#0x0039
    41b4:	4d 43       	clr.b	r13		;
    41b6:	1c 41 06 00 	mov	6(r1),	r12	;
    41ba:	b0 12 40 40 	call	#16448		;#0x4040
    41be:	1c 41 08 00 	mov	8(r1),	r12	;
    41c2:	b0 12 f6 43 	call	#17398		;#0x43f6
    41c6:	b0 12 1e 44 	call	#17438		;#0x441e
    41ca:	1d 41 08 00 	mov	8(r1),	r13	;
    41ce:	0d 5c       	add	r12,	r13	;
    41d0:	7d f0 07 00 	and.b	#7,	r13	;
    41d4:	0d 8c       	sub	r12,	r13	;
    41d6:	1c 41 06 00 	mov	6(r1),	r12	;
    41da:	fc 40 30 00 	mov.b	#48,	48(r12)	;#0x0030, 0x0030
    41de:	30 00 
    41e0:	3d 90 fc ff 	cmp	#-4,	r13	;#0xfffc
    41e4:	48 38       	jl	$+146    	;abs 0x4276
    41e6:	16 42 06 02 	mov	&0x0206,r6	;0x0206
    41ea:	17 42 08 02 	mov	&0x0208,r7	;0x0208
    41ee:	3c 50 05 00 	add	#5,	r12	;
    41f2:	0c 5d       	add	r13,	r12	;
    41f4:	81 4c 04 00 	mov	r12,	4(r1)	;
    41f8:	1a 41 06 00 	mov	6(r1),	r10	;

000041fc <.L3>:
    41fc:	0c 46       	mov	r6,	r12	;
    41fe:	0d 47       	mov	r7,	r13	;
    4200:	b0 12 d4 43 	call	#17364		;#0x43d4
    4204:	0c 86       	sub	r6,	r12	;
    4206:	0d 77       	subc	r7,	r13	;
    4208:	b0 12 e8 43 	call	#17384		;#0x43e8
    420c:	0c 56       	add	r6,	r12	;
    420e:	0d 67       	addc	r7,	r13	;
    4210:	b0 12 d8 43 	call	#17368		;#0x43d8
    4214:	0c 56       	add	r6,	r12	;
    4216:	0d 67       	addc	r7,	r13	;
    4218:	b0 12 e8 43 	call	#17384		;#0x43e8
    421c:	0e 4c       	mov	r12,	r14	;
    421e:	0f 4d       	mov	r13,	r15	;
    4220:	0e 86       	sub	r6,	r14	;
    4222:	0f 77       	subc	r7,	r15	;
    4224:	81 4e 00 00 	mov	r14,	0(r1)	;
    4228:	81 4f 02 00 	mov	r15,	2(r1)	;
    422c:	0c 4e       	mov	r14,	r12	;
    422e:	0d 4f       	mov	r15,	r13	;
    4230:	b0 12 e0 43 	call	#17376		;#0x43e0
    4234:	24 41       	mov	@r1,	r4	;
    4236:	04 5c       	add	r12,	r4	;
    4238:	15 41 02 00 	mov	2(r1),	r5	;
    423c:	05 6d       	addc	r13,	r5	;
    423e:	0c 44       	mov	r4,	r12	;
    4240:	0d 45       	mov	r5,	r13	;
    4242:	0c 5c       	rla	r12		;
    4244:	0d 6d       	rlc	r13		;
    4246:	0c 5c       	rla	r12		;
    4248:	0d 6d       	rlc	r13		;
    424a:	0c 86       	sub	r6,	r12	;
    424c:	0d 77       	subc	r7,	r13	;
    424e:	0c 5c       	rla	r12		;
    4250:	0d 6d       	rlc	r13		;
    4252:	0c 5c       	rla	r12		;
    4254:	0d 6d       	rlc	r13		;
    4256:	0c 56       	add	r6,	r12	;
    4258:	06 4c       	mov	r12,	r6	;
    425a:	36 50 39 30 	add	#12345,	r6	;#0x3039
    425e:	47 43       	clr.b	r7		;
    4260:	fa 40 41 00 	mov.b	#65,	0(r10)	;#0x0041
    4264:	00 00 
    4266:	1a 53       	inc	r10		;
    4268:	1a 91 04 00 	cmp	4(r1),	r10	;
    426c:	c7 23       	jnz	$-112    	;abs 0x41fc
    426e:	82 46 06 02 	mov	r6,	&0x0206	;
    4272:	82 47 08 02 	mov	r7,	&0x0208	;

00004276 <.L2>:
    4276:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    427a:	ff 40 30 00 	mov.b	#48,	28(r15)	;#0x0030, 0x001c
    427e:	1c 00 
    4280:	91 53 08 00 	inc	8(r1)		;
    4284:	b1 50 39 00 	add	#57,	6(r1)	;#0x0039
    4288:	06 00 
    428a:	b1 90 03 00 	cmp	#3,	8(r1)	;
    428e:	08 00 
    4290:	8c 23       	jnz	$-230    	;abs 0x41aa
    4292:	4c 43       	clr.b	r12		;
    4294:	17 42 0a 02 	mov	&0x020a,r7	;0x020a
    4298:	77 f0 03 00 	and.b	#3,	r7	;
    429c:	0d 47       	mov	r7,	r13	;
    429e:	1d 53       	inc	r13		;
    42a0:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    42a4:	0e 4c       	mov	r12,	r14	;
    42a6:	0e 63       	adc	r14		;
    42a8:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    42ac:	27 52       	add	#4,	r7	;r2 As==10
    42ae:	0c 63       	adc	r12		;
    42b0:	81 4c 04 00 	mov	r12,	4(r1)	;
    42b4:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    42b8:	3a 40 0e 02 	mov	#526,	r10	;#0x020e
    42bc:	3a 50 ab 00 	add	#171,	r10	;#0x00ab
    42c0:	3b 3c       	jmp	$+120    	;abs 0x4338

000042c2 <.L21>:
    42c2:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    42c6:	1c 91 04 00 	cmp	4(r1),	r12	;
    42ca:	36 20       	jnz	$+110    	;abs 0x4338
    42cc:	2c 41       	mov	@r1,	r12	;
    42ce:	3c e0 03 00 	xor	#3,	r12	;
    42d2:	0d 43       	clr	r13		;
    42d4:	0d 8c       	sub	r12,	r13	;
    42d6:	0c dd       	bis	r13,	r12	;
    42d8:	3c e3       	inv	r12		;
    42da:	b0 12 16 44 	call	#17430		;#0x4416
    42de:	31 50 10 00 	add	#16,	r1	;#0x0010
    42e2:	34 41       	pop	r4		;
    42e4:	35 41       	pop	r5		;
    42e6:	36 41       	pop	r6		;
    42e8:	37 41       	pop	r7		;
    42ea:	3a 41       	pop	r10		;
    42ec:	30 41       	ret			

000042ee <.L14>:
    42ee:	0e 44       	mov	r4,	r14	;

000042f0 <.L5>:
    42f0:	ce 93 00 00 	cmp.b	#0,	0(r14)	;r3 As==00
    42f4:	17 24       	jz	$+48     	;abs 0x4324

000042f6 <.L9>:
    42f6:	36 50 39 00 	add	#57,	r6	;#0x0039
    42fa:	0a 96       	cmp	r6,	r10	;
    42fc:	15 24       	jz	$+44     	;abs 0x4328

000042fe <.L11>:
    42fe:	6d 46       	mov.b	@r6,	r13	;
    4300:	c6 93 00 00 	cmp.b	#0,	0(r6)	;r3 As==00
    4304:	f4 27       	jz	$-22     	;abs 0x42ee
    4306:	0c 45       	mov	r5,	r12	;
    4308:	0f 46       	mov	r6,	r15	;
    430a:	1f 53       	inc	r15		;

0000430c <.L6>:
    430c:	7e 4c       	mov.b	@r12+,	r14	;
    430e:	0e 93       	cmp	#0,	r14	;r3 As==00
    4310:	07 24       	jz	$+16     	;abs 0x4320
    4312:	0e 9d       	cmp	r13,	r14	;
    4314:	f0 23       	jnz	$-30     	;abs 0x42f6
    4316:	0e 4c       	mov	r12,	r14	;
    4318:	7d 4f       	mov.b	@r15+,	r13	;
    431a:	0d 93       	cmp	#0,	r13	;r3 As==00
    431c:	f7 23       	jnz	$-16     	;abs 0x430c
    431e:	e8 3f       	jmp	$-46     	;abs 0x42f0

00004320 <.L7>:
    4320:	0d 93       	cmp	#0,	r13	;r3 As==00
    4322:	e9 23       	jnz	$-44     	;abs 0x42f6

00004324 <.L13>:
    4324:	91 53 00 00 	inc	0(r1)		;

00004328 <.L10>:
    4328:	91 53 0a 00 	inc	10(r1)		;
    432c:	81 63 0c 00 	adc	12(r1)		;
    4330:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4334:	0c 97       	cmp	r7,	r12	;
    4336:	c5 27       	jz	$-116    	;abs 0x42c2

00004338 <.L18>:
    4338:	7e 40 03 00 	mov.b	#3,	r14	;
    433c:	4f 43       	clr.b	r15		;
    433e:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4342:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    4346:	b0 12 10 41 	call	#16656		;#0x4110
    434a:	0d 4c       	mov	r12,	r13	;
    434c:	0d 5d       	rla	r13		;
    434e:	0d 5d       	rla	r13		;
    4350:	0d 5d       	rla	r13		;
    4352:	05 4d       	mov	r13,	r5	;
    4354:	05 8c       	sub	r12,	r5	;
    4356:	05 55       	rla	r5		;
    4358:	05 55       	rla	r5		;
    435a:	05 55       	rla	r5		;
    435c:	05 5c       	add	r12,	r5	;
    435e:	35 50 0e 02 	add	#526,	r5	;#0x020e
    4362:	36 40 0e 02 	mov	#526,	r6	;#0x020e
    4366:	04 45       	mov	r5,	r4	;
    4368:	ca 3f       	jmp	$-106    	;abs 0x42fe

0000436a <benchmark_main>:
    436a:	0a 12       	push	r10		;
    436c:	07 12       	push	r7		;
    436e:	3a 40 24 40 	mov	#16420,	r10	;#0x4024
    4372:	8a 12       	call	r10		;
    4374:	3c f0 ff 7f 	and	#32767,	r12	;#0x7fff
    4378:	0d 4c       	mov	r12,	r13	;
    437a:	0e 43       	clr	r14		;
    437c:	82 4d 06 02 	mov	r13,	&0x0206	;
    4380:	82 4e 08 02 	mov	r14,	&0x0208	;
    4384:	8a 12       	call	r10		;
    4386:	7c f0 03 00 	and.b	#3,	r12	;
    438a:	82 4c 0a 02 	mov	r12,	&0x020a	;
    438e:	82 43 0c 02 	mov	#0,	&0x020c	;r3 As==00
    4392:	b0 12 80 41 	call	#16768		;#0x4180
    4396:	0a 4c       	mov	r12,	r10	;
    4398:	37 40 2e 40 	mov	#16430,	r7	;#0x402e
    439c:	7c 40 03 00 	mov.b	#3,	r12	;
    43a0:	4d 43       	clr.b	r13		;
    43a2:	87 12       	call	r7		;
    43a4:	0c 4a       	mov	r10,	r12	;
    43a6:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    43aa:	0d 7d       	subc	r13,	r13	;
    43ac:	3d e3       	inv	r13		;
    43ae:	87 12       	call	r7		;
    43b0:	4c 43       	clr.b	r12		;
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

000043f6 <__mspabi_srai_15>:
    43f6:	0c 11       	rra	r12		;

000043f8 <__mspabi_srai_14>:
    43f8:	0c 11       	rra	r12		;

000043fa <__mspabi_srai_13>:
    43fa:	0c 11       	rra	r12		;

000043fc <__mspabi_srai_12>:
    43fc:	0c 11       	rra	r12		;

000043fe <__mspabi_srai_11>:
    43fe:	0c 11       	rra	r12		;

00004400 <__mspabi_srai_10>:
    4400:	0c 11       	rra	r12		;

00004402 <__mspabi_srai_9>:
    4402:	0c 11       	rra	r12		;

00004404 <__mspabi_srai_8>:
    4404:	0c 11       	rra	r12		;

00004406 <__mspabi_srai_7>:
    4406:	0c 11       	rra	r12		;

00004408 <__mspabi_srai_6>:
    4408:	0c 11       	rra	r12		;

0000440a <__mspabi_srai_5>:
    440a:	0c 11       	rra	r12		;

0000440c <__mspabi_srai_4>:
    440c:	0c 11       	rra	r12		;

0000440e <__mspabi_srai_3>:
    440e:	0c 11       	rra	r12		;

00004410 <__mspabi_srai_2>:
    4410:	0c 11       	rra	r12		;

00004412 <__mspabi_srai_1>:
    4412:	0c 11       	rra	r12		;
    4414:	30 41       	ret			

00004416 <__mspabi_srli_15>:
    4416:	12 c3       	clrc			
    4418:	0c 10       	rrc	r12		;

0000441a <__mspabi_srli_14>:
    441a:	12 c3       	clrc			
    441c:	0c 10       	rrc	r12		;

0000441e <__mspabi_srli_13>:
    441e:	12 c3       	clrc			
    4420:	0c 10       	rrc	r12		;

00004422 <__mspabi_srli_12>:
    4422:	12 c3       	clrc			
    4424:	0c 10       	rrc	r12		;

00004426 <__mspabi_srli_11>:
    4426:	12 c3       	clrc			
    4428:	0c 10       	rrc	r12		;

0000442a <__mspabi_srli_10>:
    442a:	12 c3       	clrc			
    442c:	0c 10       	rrc	r12		;

0000442e <__mspabi_srli_9>:
    442e:	12 c3       	clrc			
    4430:	0c 10       	rrc	r12		;

00004432 <__mspabi_srli_8>:
    4432:	12 c3       	clrc			
    4434:	0c 10       	rrc	r12		;

00004436 <__mspabi_srli_7>:
    4436:	12 c3       	clrc			
    4438:	0c 10       	rrc	r12		;

0000443a <__mspabi_srli_6>:
    443a:	12 c3       	clrc			
    443c:	0c 10       	rrc	r12		;

0000443e <__mspabi_srli_5>:
    443e:	12 c3       	clrc			
    4440:	0c 10       	rrc	r12		;

00004442 <__mspabi_srli_4>:
    4442:	12 c3       	clrc			
    4444:	0c 10       	rrc	r12		;

00004446 <__mspabi_srli_3>:
    4446:	12 c3       	clrc			
    4448:	0c 10       	rrc	r12		;

0000444a <__mspabi_srli_2>:
    444a:	12 c3       	clrc			
    444c:	0c 10       	rrc	r12		;

0000444e <__mspabi_srli_1>:
    444e:	12 c3       	clrc			
    4450:	0c 10       	rrc	r12		;
    4452:	30 41       	ret			
