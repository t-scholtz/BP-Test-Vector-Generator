
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/tarfind/tarfind.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 48 40 	call	#16456		;#0x4048
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <__mspabi_func_epilog_7>:
    4024:	34 41       	pop	r4		;

00004026 <__mspabi_func_epilog_6>:
    4026:	35 41       	pop	r5		;

00004028 <__mspabi_func_epilog_5>:
    4028:	36 41       	pop	r6		;

0000402a <__mspabi_func_epilog_4>:
    402a:	37 41       	pop	r7		;

0000402c <__mspabi_func_epilog_3>:
    402c:	38 41       	pop	r8		;

0000402e <__mspabi_func_epilog_2>:
    402e:	39 41       	pop	r9		;

00004030 <__mspabi_func_epilog_1>:
    4030:	3a 41       	pop	r10		;
    4032:	30 41       	ret			

00004034 <getchar_uart>:
    4034:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4038:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    403c:	30 41       	ret			

0000403e <putchar_uart>:
    403e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4042:	82 4d 08 00 	mov	r13,	&0x0008	;
    4046:	30 41       	ret			

00004048 <main>:
    4048:	b0 12 4e 42 	call	#16974		;#0x424e
    404c:	4c 43       	clr.b	r12		;
    404e:	30 41       	ret			

00004050 <memset>:
    4050:	0e 93       	cmp	#0,	r14	;r3 As==00
    4052:	07 24       	jz	$+16     	;abs 0x4062
    4054:	0e 5c       	add	r12,	r14	;
    4056:	0f 4c       	mov	r12,	r15	;

00004058 <.L14>:
    4058:	1f 53       	inc	r15		;
    405a:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    405e:	0e 9f       	cmp	r15,	r14	;
    4060:	fb 23       	jnz	$-8      	;abs 0x4058

00004062 <.L13>:
    4062:	30 41       	ret			

00004064 <benchmark_body>:
    4064:	0a 12       	push	r10		;
    4066:	07 12       	push	r7		;
    4068:	06 12       	push	r6		;
    406a:	05 12       	push	r5		;
    406c:	04 12       	push	r4		;
    406e:	31 80 10 00 	sub	#16,	r1	;#0x0010
    4072:	b2 40 ba 02 	mov	#698,	&0x0202	;#0x02ba
    4076:	02 02 
    4078:	b2 40 ac 00 	mov	#172,	&0x0200	;#0x00ac
    407c:	00 02 
    407e:	b2 40 ba 02 	mov	#698,	&0x0204	;#0x02ba
    4082:	04 02 
    4084:	b1 40 0e 02 	mov	#526,	6(r1)	;#0x020e
    4088:	06 00 
    408a:	81 43 08 00 	mov	#0,	8(r1)	;r3 As==00

0000408e <.L4>:
    408e:	91 41 06 00 	mov	6(r1),	14(r1)	; 0x000e
    4092:	0e 00 
    4094:	7e 40 39 00 	mov.b	#57,	r14	;#0x0039
    4098:	4d 43       	clr.b	r13		;
    409a:	1c 41 06 00 	mov	6(r1),	r12	;
    409e:	b0 12 50 40 	call	#16464		;#0x4050
    40a2:	1c 41 08 00 	mov	8(r1),	r12	;
    40a6:	b0 12 c0 43 	call	#17344		;#0x43c0
    40aa:	b0 12 f4 43 	call	#17396		;#0x43f4
    40ae:	1d 41 08 00 	mov	8(r1),	r13	;
    40b2:	0d 5c       	add	r12,	r13	;
    40b4:	7d f0 07 00 	and.b	#7,	r13	;
    40b8:	0d 8c       	sub	r12,	r13	;
    40ba:	1c 41 06 00 	mov	6(r1),	r12	;
    40be:	fc 40 30 00 	mov.b	#48,	48(r12)	;#0x0030, 0x0030
    40c2:	30 00 
    40c4:	3d 90 fc ff 	cmp	#-4,	r13	;#0xfffc
    40c8:	48 38       	jl	$+146    	;abs 0x415a
    40ca:	16 42 06 02 	mov	&0x0206,r6	;0x0206
    40ce:	17 42 08 02 	mov	&0x0208,r7	;0x0208
    40d2:	3c 50 05 00 	add	#5,	r12	;
    40d6:	0c 5d       	add	r13,	r12	;
    40d8:	81 4c 04 00 	mov	r12,	4(r1)	;
    40dc:	1a 41 06 00 	mov	6(r1),	r10	;

000040e0 <.L3>:
    40e0:	0c 46       	mov	r6,	r12	;
    40e2:	0d 47       	mov	r7,	r13	;
    40e4:	b0 12 9e 43 	call	#17310		;#0x439e
    40e8:	0c 86       	sub	r6,	r12	;
    40ea:	0d 77       	subc	r7,	r13	;
    40ec:	b0 12 b2 43 	call	#17330		;#0x43b2
    40f0:	0c 56       	add	r6,	r12	;
    40f2:	0d 67       	addc	r7,	r13	;
    40f4:	b0 12 a2 43 	call	#17314		;#0x43a2
    40f8:	0c 56       	add	r6,	r12	;
    40fa:	0d 67       	addc	r7,	r13	;
    40fc:	b0 12 b2 43 	call	#17330		;#0x43b2
    4100:	0e 4c       	mov	r12,	r14	;
    4102:	0f 4d       	mov	r13,	r15	;
    4104:	0e 86       	sub	r6,	r14	;
    4106:	0f 77       	subc	r7,	r15	;
    4108:	81 4e 00 00 	mov	r14,	0(r1)	;
    410c:	81 4f 02 00 	mov	r15,	2(r1)	;
    4110:	0c 4e       	mov	r14,	r12	;
    4112:	0d 4f       	mov	r15,	r13	;
    4114:	b0 12 aa 43 	call	#17322		;#0x43aa
    4118:	24 41       	mov	@r1,	r4	;
    411a:	04 5c       	add	r12,	r4	;
    411c:	15 41 02 00 	mov	2(r1),	r5	;
    4120:	05 6d       	addc	r13,	r5	;
    4122:	0c 44       	mov	r4,	r12	;
    4124:	0d 45       	mov	r5,	r13	;
    4126:	0c 5c       	rla	r12		;
    4128:	0d 6d       	rlc	r13		;
    412a:	0c 5c       	rla	r12		;
    412c:	0d 6d       	rlc	r13		;
    412e:	0c 86       	sub	r6,	r12	;
    4130:	0d 77       	subc	r7,	r13	;
    4132:	0c 5c       	rla	r12		;
    4134:	0d 6d       	rlc	r13		;
    4136:	0c 5c       	rla	r12		;
    4138:	0d 6d       	rlc	r13		;
    413a:	0c 56       	add	r6,	r12	;
    413c:	06 4c       	mov	r12,	r6	;
    413e:	36 50 39 30 	add	#12345,	r6	;#0x3039
    4142:	47 43       	clr.b	r7		;
    4144:	fa 40 41 00 	mov.b	#65,	0(r10)	;#0x0041
    4148:	00 00 
    414a:	1a 53       	inc	r10		;
    414c:	1a 91 04 00 	cmp	4(r1),	r10	;
    4150:	c7 23       	jnz	$-112    	;abs 0x40e0
    4152:	82 46 06 02 	mov	r6,	&0x0206	;
    4156:	82 47 08 02 	mov	r7,	&0x0208	;

0000415a <.L2>:
    415a:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    415e:	ff 40 30 00 	mov.b	#48,	28(r15)	;#0x0030, 0x001c
    4162:	1c 00 
    4164:	91 53 08 00 	inc	8(r1)		;
    4168:	b1 50 39 00 	add	#57,	6(r1)	;#0x0039
    416c:	06 00 
    416e:	b1 90 03 00 	cmp	#3,	8(r1)	;
    4172:	08 00 
    4174:	8c 23       	jnz	$-230    	;abs 0x408e
    4176:	4c 43       	clr.b	r12		;
    4178:	17 42 0a 02 	mov	&0x020a,r7	;0x020a
    417c:	77 f0 03 00 	and.b	#3,	r7	;
    4180:	0d 47       	mov	r7,	r13	;
    4182:	1d 53       	inc	r13		;
    4184:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4188:	0e 4c       	mov	r12,	r14	;
    418a:	0e 63       	adc	r14		;
    418c:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    4190:	27 52       	add	#4,	r7	;r2 As==10
    4192:	0c 63       	adc	r12		;
    4194:	81 4c 04 00 	mov	r12,	4(r1)	;
    4198:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    419c:	3a 40 0e 02 	mov	#526,	r10	;#0x020e
    41a0:	3a 50 ab 00 	add	#171,	r10	;#0x00ab
    41a4:	3b 3c       	jmp	$+120    	;abs 0x421c

000041a6 <.L21>:
    41a6:	1c 41 0c 00 	mov	12(r1),	r12	;0x0000c
    41aa:	1c 91 04 00 	cmp	4(r1),	r12	;
    41ae:	36 20       	jnz	$+110    	;abs 0x421c
    41b0:	2c 41       	mov	@r1,	r12	;
    41b2:	3c e0 03 00 	xor	#3,	r12	;
    41b6:	0d 43       	clr	r13		;
    41b8:	0d 8c       	sub	r12,	r13	;
    41ba:	0c dd       	bis	r13,	r12	;
    41bc:	3c e3       	inv	r12		;
    41be:	b0 12 ec 43 	call	#17388		;#0x43ec
    41c2:	31 50 10 00 	add	#16,	r1	;#0x0010
    41c6:	34 41       	pop	r4		;
    41c8:	35 41       	pop	r5		;
    41ca:	36 41       	pop	r6		;
    41cc:	37 41       	pop	r7		;
    41ce:	3a 41       	pop	r10		;
    41d0:	30 41       	ret			

000041d2 <.L14>:
    41d2:	0e 44       	mov	r4,	r14	;

000041d4 <.L5>:
    41d4:	ce 93 00 00 	cmp.b	#0,	0(r14)	;r3 As==00
    41d8:	17 24       	jz	$+48     	;abs 0x4208

000041da <.L9>:
    41da:	36 50 39 00 	add	#57,	r6	;#0x0039
    41de:	0a 96       	cmp	r6,	r10	;
    41e0:	15 24       	jz	$+44     	;abs 0x420c

000041e2 <.L11>:
    41e2:	6d 46       	mov.b	@r6,	r13	;
    41e4:	c6 93 00 00 	cmp.b	#0,	0(r6)	;r3 As==00
    41e8:	f4 27       	jz	$-22     	;abs 0x41d2
    41ea:	0c 45       	mov	r5,	r12	;
    41ec:	0f 46       	mov	r6,	r15	;
    41ee:	1f 53       	inc	r15		;

000041f0 <.L6>:
    41f0:	7e 4c       	mov.b	@r12+,	r14	;
    41f2:	0e 93       	cmp	#0,	r14	;r3 As==00
    41f4:	07 24       	jz	$+16     	;abs 0x4204
    41f6:	0e 9d       	cmp	r13,	r14	;
    41f8:	f0 23       	jnz	$-30     	;abs 0x41da
    41fa:	0e 4c       	mov	r12,	r14	;
    41fc:	7d 4f       	mov.b	@r15+,	r13	;
    41fe:	0d 93       	cmp	#0,	r13	;r3 As==00
    4200:	f7 23       	jnz	$-16     	;abs 0x41f0
    4202:	e8 3f       	jmp	$-46     	;abs 0x41d4

00004204 <.L7>:
    4204:	0d 93       	cmp	#0,	r13	;r3 As==00
    4206:	e9 23       	jnz	$-44     	;abs 0x41da

00004208 <.L13>:
    4208:	91 53 00 00 	inc	0(r1)		;

0000420c <.L10>:
    420c:	91 53 0a 00 	inc	10(r1)		;
    4210:	81 63 0c 00 	adc	12(r1)		;
    4214:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4218:	0c 97       	cmp	r7,	r12	;
    421a:	c5 27       	jz	$-116    	;abs 0x41a6

0000421c <.L18>:
    421c:	7e 40 03 00 	mov.b	#3,	r14	;
    4220:	4f 43       	clr.b	r15		;
    4222:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    4226:	1d 41 0c 00 	mov	12(r1),	r13	;0x0000c
    422a:	b0 12 22 43 	call	#17186		;#0x4322
    422e:	0d 4c       	mov	r12,	r13	;
    4230:	0d 5d       	rla	r13		;
    4232:	0d 5d       	rla	r13		;
    4234:	0d 5d       	rla	r13		;
    4236:	05 4d       	mov	r13,	r5	;
    4238:	05 8c       	sub	r12,	r5	;
    423a:	05 55       	rla	r5		;
    423c:	05 55       	rla	r5		;
    423e:	05 55       	rla	r5		;
    4240:	05 5c       	add	r12,	r5	;
    4242:	35 50 0e 02 	add	#526,	r5	;#0x020e
    4246:	36 40 0e 02 	mov	#526,	r6	;#0x020e
    424a:	04 45       	mov	r5,	r4	;
    424c:	ca 3f       	jmp	$-106    	;abs 0x41e2

0000424e <benchmark_main>:
    424e:	0a 12       	push	r10		;
    4250:	07 12       	push	r7		;
    4252:	3a 40 34 40 	mov	#16436,	r10	;#0x4034
    4256:	8a 12       	call	r10		;
    4258:	3c f0 ff 7f 	and	#32767,	r12	;#0x7fff
    425c:	0d 4c       	mov	r12,	r13	;
    425e:	0e 43       	clr	r14		;
    4260:	82 4d 06 02 	mov	r13,	&0x0206	;
    4264:	82 4e 08 02 	mov	r14,	&0x0208	;
    4268:	8a 12       	call	r10		;
    426a:	7c f0 03 00 	and.b	#3,	r12	;
    426e:	82 4c 0a 02 	mov	r12,	&0x020a	;
    4272:	82 43 0c 02 	mov	#0,	&0x020c	;r3 As==00
    4276:	b0 12 64 40 	call	#16484		;#0x4064
    427a:	0a 4c       	mov	r12,	r10	;
    427c:	37 40 3e 40 	mov	#16446,	r7	;#0x403e
    4280:	7c 40 03 00 	mov.b	#3,	r12	;
    4284:	4d 43       	clr.b	r13		;
    4286:	87 12       	call	r7		;
    4288:	0c 4a       	mov	r10,	r12	;
    428a:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    428e:	0d 7d       	subc	r13,	r13	;
    4290:	3d e3       	inv	r13		;
    4292:	87 12       	call	r7		;
    4294:	4c 43       	clr.b	r12		;
    4296:	37 41       	pop	r7		;
    4298:	3a 41       	pop	r10		;
    429a:	30 41       	ret			

0000429c <udivmodsi4>:
    429c:	0a 12       	push	r10		;

0000429e <.LCFI0>:
    429e:	09 12       	push	r9		;

000042a0 <.LCFI1>:
    42a0:	08 12       	push	r8		;

000042a2 <.LCFI2>:
    42a2:	07 12       	push	r7		;

000042a4 <.LCFI3>:
    42a4:	06 12       	push	r6		;

000042a6 <.LCFI4>:
    42a6:	0a 4c       	mov	r12,	r10	;
    42a8:	0b 4d       	mov	r13,	r11	;

000042aa <.LVL1>:
    42aa:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

000042ae <.LVL2>:
    42ae:	58 43       	mov.b	#1,	r8	;r3 As==01
    42b0:	49 43       	clr.b	r9		;

000042b2 <.L2>:
    42b2:	0f 9b       	cmp	r11,	r15	;
    42b4:	04 28       	jnc	$+10     	;abs 0x42be
    42b6:	0b 9f       	cmp	r15,	r11	;
    42b8:	07 20       	jnz	$+16     	;abs 0x42c8
    42ba:	0e 9a       	cmp	r10,	r14	;
    42bc:	05 2c       	jc	$+12     	;abs 0x42c8

000042be <.L15>:
    42be:	3c 53       	add	#-1,	r12	;r3 As==11

000042c0 <.Loc.38.1>:
    42c0:	0c 93       	cmp	#0,	r12	;r3 As==00
    42c2:	2c 24       	jz	$+90     	;abs 0x431c

000042c4 <.Loc.38.1>:
    42c4:	0f 93       	cmp	#0,	r15	;r3 As==00
    42c6:	0c 34       	jge	$+26     	;abs 0x42e0

000042c8 <.L13>:
    42c8:	4c 43       	clr.b	r12		;
    42ca:	4d 43       	clr.b	r13		;

000042cc <.L8>:
    42cc:	07 48       	mov	r8,	r7	;
    42ce:	07 d9       	bis	r9,	r7	;
    42d0:	07 93       	cmp	#0,	r7	;r3 As==00
    42d2:	13 20       	jnz	$+40     	;abs 0x42fa

000042d4 <.L5>:
    42d4:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    42d8:	02 24       	jz	$+6      	;abs 0x42de
    42da:	0c 4a       	mov	r10,	r12	;
    42dc:	0d 4b       	mov	r11,	r13	;

000042de <.L1>:
    42de:	a4 3e       	jmp	$-694    	;abs 0x4028

000042e0 <.L6>:
    42e0:	06 4e       	mov	r14,	r6	;
    42e2:	07 4f       	mov	r15,	r7	;
    42e4:	06 5e       	add	r14,	r6	;
    42e6:	07 6f       	addc	r15,	r7	;
    42e8:	0e 46       	mov	r6,	r14	;

000042ea <.LVL7>:
    42ea:	0f 47       	mov	r7,	r15	;

000042ec <.LVL8>:
    42ec:	06 48       	mov	r8,	r6	;
    42ee:	07 49       	mov	r9,	r7	;
    42f0:	06 58       	add	r8,	r6	;
    42f2:	07 69       	addc	r9,	r7	;
    42f4:	08 46       	mov	r6,	r8	;

000042f6 <.LVL9>:
    42f6:	09 47       	mov	r7,	r9	;

000042f8 <.LVL10>:
    42f8:	dc 3f       	jmp	$-70     	;abs 0x42b2

000042fa <.L11>:
    42fa:	0b 9f       	cmp	r15,	r11	;
    42fc:	08 28       	jnc	$+18     	;abs 0x430e
    42fe:	0f 9b       	cmp	r11,	r15	;
    4300:	02 20       	jnz	$+6      	;abs 0x4306
    4302:	0a 9e       	cmp	r14,	r10	;
    4304:	04 28       	jnc	$+10     	;abs 0x430e

00004306 <.L16>:
    4306:	0a 8e       	sub	r14,	r10	;
    4308:	0b 7f       	subc	r15,	r11	;

0000430a <.Loc.48.1>:
    430a:	0c d8       	bis	r8,	r12	;

0000430c <.LVL13>:
    430c:	0d d9       	bis	r9,	r13	;

0000430e <.L9>:
    430e:	12 c3       	clrc			
    4310:	09 10       	rrc	r9		;
    4312:	08 10       	rrc	r8		;

00004314 <.Loc.51.1>:
    4314:	12 c3       	clrc			
    4316:	0f 10       	rrc	r15		;
    4318:	0e 10       	rrc	r14		;
    431a:	d8 3f       	jmp	$-78     	;abs 0x42cc

0000431c <.L14>:
    431c:	4c 43       	clr.b	r12		;
    431e:	4d 43       	clr.b	r13		;
    4320:	d9 3f       	jmp	$-76     	;abs 0x42d4

00004322 <__mspabi_remli>:
    4322:	0a 12       	push	r10		;

00004324 <.LCFI12>:
    4324:	09 12       	push	r9		;

00004326 <.LCFI13>:
    4326:	08 12       	push	r8		;

00004328 <.LCFI14>:
    4328:	07 12       	push	r7		;

0000432a <L0^A>:
    432a:	06 12       	push	r6		;

0000432c <.LCFI16>:
    432c:	21 83       	decd	r1		;

0000432e <.LCFI17>:
    432e:	08 4c       	mov	r12,	r8	;
    4330:	09 4d       	mov	r13,	r9	;
    4332:	0a 4e       	mov	r14,	r10	;
    4334:	06 4f       	mov	r15,	r6	;

00004336 <.LVL31>:
    4336:	47 43       	clr.b	r7		;

00004338 <.Loc.90.1>:
    4338:	0d 93       	cmp	#0,	r13	;r3 As==00
    433a:	07 34       	jge	$+16     	;abs 0x434a

0000433c <.Loc.92.1>:
    433c:	4c 43       	clr.b	r12		;

0000433e <.LVL32>:
    433e:	4d 43       	clr.b	r13		;
    4340:	0c 88       	sub	r8,	r12	;
    4342:	0d 79       	subc	r9,	r13	;
    4344:	08 4c       	mov	r12,	r8	;
    4346:	09 4d       	mov	r13,	r9	;

00004348 <.LVL33>:
    4348:	57 43       	mov.b	#1,	r7	;r3 As==01

0000434a <.L31>:
    434a:	0c 4a       	mov	r10,	r12	;
    434c:	0d 46       	mov	r6,	r13	;
    434e:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4352:	b0 12 e6 43 	call	#17382		;#0x43e6
    4356:	0e 4c       	mov	r12,	r14	;
    4358:	0e ea       	xor	r10,	r14	;
    435a:	0f 4d       	mov	r13,	r15	;
    435c:	0f e6       	xor	r6,	r15	;
    435e:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    4362:	0e 8c       	sub	r12,	r14	;
    4364:	0f 7d       	subc	r13,	r15	;
    4366:	0c 48       	mov	r8,	r12	;
    4368:	0d 49       	mov	r9,	r13	;
    436a:	b0 12 9c 42 	call	#17052		;#0x429c

0000436e <.LVL36>:
    436e:	07 93       	cmp	#0,	r7	;r3 As==00
    4370:	06 24       	jz	$+14     	;abs 0x437e

00004372 <.LVL37>:
    4372:	4e 43       	clr.b	r14		;
    4374:	4f 43       	clr.b	r15		;
    4376:	0e 8c       	sub	r12,	r14	;
    4378:	0f 7d       	subc	r13,	r15	;
    437a:	0c 4e       	mov	r14,	r12	;

0000437c <.LVL38>:
    437c:	0d 4f       	mov	r15,	r13	;

0000437e <.L30>:
    437e:	21 53       	incd	r1		;

00004380 <.LCFI18>:
    4380:	53 3e       	jmp	$-856    	;abs 0x4028

00004382 <__mspabi_slll_15>:
    4382:	0c 5c       	rla	r12		;

00004384 <L0^A>:
    4384:	0d 6d       	rlc	r13		;

00004386 <__mspabi_slll_14>:
    4386:	0c 5c       	rla	r12		;
    4388:	0d 6d       	rlc	r13		;

0000438a <__mspabi_slll_13>:
    438a:	0c 5c       	rla	r12		;
    438c:	0d 6d       	rlc	r13		;

0000438e <__mspabi_slll_12>:
    438e:	0c 5c       	rla	r12		;
    4390:	0d 6d       	rlc	r13		;

00004392 <__mspabi_slll_11>:
    4392:	0c 5c       	rla	r12		;
    4394:	0d 6d       	rlc	r13		;

00004396 <__mspabi_slll_10>:
    4396:	0c 5c       	rla	r12		;
    4398:	0d 6d       	rlc	r13		;

0000439a <__mspabi_slll_9>:
    439a:	0c 5c       	rla	r12		;
    439c:	0d 6d       	rlc	r13		;

0000439e <__mspabi_slll_8>:
    439e:	0c 5c       	rla	r12		;
    43a0:	0d 6d       	rlc	r13		;

000043a2 <__mspabi_slll_7>:
    43a2:	0c 5c       	rla	r12		;
    43a4:	0d 6d       	rlc	r13		;

000043a6 <__mspabi_slll_6>:
    43a6:	0c 5c       	rla	r12		;
    43a8:	0d 6d       	rlc	r13		;

000043aa <__mspabi_slll_5>:
    43aa:	0c 5c       	rla	r12		;
    43ac:	0d 6d       	rlc	r13		;

000043ae <__mspabi_slll_4>:
    43ae:	0c 5c       	rla	r12		;
    43b0:	0d 6d       	rlc	r13		;

000043b2 <__mspabi_slll_3>:
    43b2:	0c 5c       	rla	r12		;
    43b4:	0d 6d       	rlc	r13		;

000043b6 <__mspabi_slll_2>:
    43b6:	0c 5c       	rla	r12		;
    43b8:	0d 6d       	rlc	r13		;

000043ba <__mspabi_slll_1>:
    43ba:	0c 5c       	rla	r12		;
    43bc:	0d 6d       	rlc	r13		;
    43be:	30 41       	ret			

000043c0 <__mspabi_srai_15>:
    43c0:	0c 11       	rra	r12		;

000043c2 <__mspabi_srai_14>:
    43c2:	0c 11       	rra	r12		;

000043c4 <__mspabi_srai_13>:
    43c4:	0c 11       	rra	r12		;

000043c6 <__mspabi_srai_12>:
    43c6:	0c 11       	rra	r12		;

000043c8 <__mspabi_srai_11>:
    43c8:	0c 11       	rra	r12		;

000043ca <__mspabi_srai_10>:
    43ca:	0c 11       	rra	r12		;

000043cc <__mspabi_srai_9>:
    43cc:	0c 11       	rra	r12		;

000043ce <__mspabi_srai_8>:
    43ce:	0c 11       	rra	r12		;

000043d0 <__mspabi_srai_7>:
    43d0:	0c 11       	rra	r12		;

000043d2 <__mspabi_srai_6>:
    43d2:	0c 11       	rra	r12		;

000043d4 <__mspabi_srai_5>:
    43d4:	0c 11       	rra	r12		;

000043d6 <__mspabi_srai_4>:
    43d6:	0c 11       	rra	r12		;

000043d8 <__mspabi_srai_3>:
    43d8:	0c 11       	rra	r12		;

000043da <__mspabi_srai_2>:
    43da:	0c 11       	rra	r12		;

000043dc <__mspabi_srai_1>:
    43dc:	0c 11       	rra	r12		;
    43de:	30 41       	ret			

000043e0 <.L1^B2>:
    43e0:	3e 53       	add	#-1,	r14	;r3 As==11
    43e2:	0d 11       	rra	r13		;
    43e4:	0c 10       	rrc	r12		;

000043e6 <__mspabi_sral>:
    43e6:	0e 93       	cmp	#0,	r14	;r3 As==00
    43e8:	fb 23       	jnz	$-8      	;abs 0x43e0
    43ea:	30 41       	ret			

000043ec <__mspabi_srli_15>:
    43ec:	12 c3       	clrc			
    43ee:	0c 10       	rrc	r12		;

000043f0 <__mspabi_srli_14>:
    43f0:	12 c3       	clrc			
    43f2:	0c 10       	rrc	r12		;

000043f4 <__mspabi_srli_13>:
    43f4:	12 c3       	clrc			
    43f6:	0c 10       	rrc	r12		;

000043f8 <__mspabi_srli_12>:
    43f8:	12 c3       	clrc			
    43fa:	0c 10       	rrc	r12		;

000043fc <__mspabi_srli_11>:
    43fc:	12 c3       	clrc			
    43fe:	0c 10       	rrc	r12		;

00004400 <__mspabi_srli_10>:
    4400:	12 c3       	clrc			
    4402:	0c 10       	rrc	r12		;

00004404 <__mspabi_srli_9>:
    4404:	12 c3       	clrc			
    4406:	0c 10       	rrc	r12		;

00004408 <__mspabi_srli_8>:
    4408:	12 c3       	clrc			
    440a:	0c 10       	rrc	r12		;

0000440c <__mspabi_srli_7>:
    440c:	12 c3       	clrc			
    440e:	0c 10       	rrc	r12		;

00004410 <__mspabi_srli_6>:
    4410:	12 c3       	clrc			
    4412:	0c 10       	rrc	r12		;

00004414 <__mspabi_srli_5>:
    4414:	12 c3       	clrc			
    4416:	0c 10       	rrc	r12		;

00004418 <__mspabi_srli_4>:
    4418:	12 c3       	clrc			
    441a:	0c 10       	rrc	r12		;

0000441c <__mspabi_srli_3>:
    441c:	12 c3       	clrc			
    441e:	0c 10       	rrc	r12		;

00004420 <__mspabi_srli_2>:
    4420:	12 c3       	clrc			
    4422:	0c 10       	rrc	r12		;

00004424 <__mspabi_srli_1>:
    4424:	12 c3       	clrc			
    4426:	0c 10       	rrc	r12		;
    4428:	30 41       	ret			
