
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
    4048:	b0 12 8c 42 	call	#17036		;#0x428c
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
    406e:	31 80 18 00 	sub	#24,	r1	;#0x0018
    4072:	a1 43 16 00 	mov	#2,	22(r1)	;r3 As==10, 0x0016
    4076:	3c 40 0e 02 	mov	#526,	r12	;#0x020e
    407a:	3c 50 56 01 	add	#342,	r12	;#0x0156
    407e:	81 4c 0c 00 	mov	r12,	12(r1)	; 0x000c
    4082:	b5 3c       	jmp	$+364    	;abs 0x41ee

00004084 <.L26>:
    4084:	81 97 08 00 	cmp	r7,	8(r1)	;
    4088:	e8 20       	jnz	$+466    	;abs 0x425a
    408a:	81 46 12 00 	mov	r6,	18(r1)	; 0x0012
    408e:	81 47 14 00 	mov	r7,	20(r1)	; 0x0014
    4092:	b1 53 10 00 	add	#-1,	16(r1)	;r3 As==11, 0x0010
    4096:	81 93 10 00 	cmp	#0,	16(r1)	;r3 As==00, 0x0010
    409a:	a4 24       	jz	$+330    	;abs 0x41e4

0000409c <.L14>:
    409c:	b2 40 66 03 	mov	#870,	&0x0202	;#0x0366
    40a0:	02 02 
    40a2:	b2 40 56 01 	mov	#342,	&0x0200	;#0x0156
    40a6:	00 02 
    40a8:	b2 40 64 03 	mov	#868,	&0x0204	;#0x0364
    40ac:	04 02 
    40ae:	b1 40 0e 02 	mov	#526,	8(r1)	;#0x020e
    40b2:	08 00 
    40b4:	81 43 0a 00 	mov	#0,	10(r1)	;r3 As==00, 0x000a
    40b8:	14 41 04 00 	mov	4(r1),	r4	;
    40bc:	15 41 06 00 	mov	6(r1),	r5	;

000040c0 <.L5>:
    40c0:	91 41 08 00 	mov	8(r1),	14(r1)	; 0x000e
    40c4:	0e 00 
    40c6:	7e 40 39 00 	mov.b	#57,	r14	;#0x0039
    40ca:	4d 43       	clr.b	r13		;
    40cc:	1c 41 08 00 	mov	8(r1),	r12	;
    40d0:	b0 12 50 40 	call	#16464		;#0x4050
    40d4:	1c 41 0a 00 	mov	10(r1),	r12	;0x0000a
    40d8:	b0 12 fe 43 	call	#17406		;#0x43fe
    40dc:	b0 12 32 44 	call	#17458		;#0x4432
    40e0:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    40e4:	0d 5c       	add	r12,	r13	;
    40e6:	7d f0 07 00 	and.b	#7,	r13	;
    40ea:	0d 8c       	sub	r12,	r13	;
    40ec:	1e 41 08 00 	mov	8(r1),	r14	;
    40f0:	fe 40 30 00 	mov.b	#48,	48(r14)	;#0x0030, 0x0030
    40f4:	30 00 
    40f6:	3d 90 fc ff 	cmp	#-4,	r13	;#0xfffc
    40fa:	48 38       	jl	$+146    	;abs 0x418c
    40fc:	16 42 06 02 	mov	&0x0206,r6	;0x0206
    4100:	17 42 08 02 	mov	&0x0208,r7	;0x0208
    4104:	0c 4e       	mov	r14,	r12	;
    4106:	3c 50 05 00 	add	#5,	r12	;
    410a:	0c 5d       	add	r13,	r12	;
    410c:	81 4c 04 00 	mov	r12,	4(r1)	;
    4110:	0a 4e       	mov	r14,	r10	;

00004112 <.L4>:
    4112:	0c 46       	mov	r6,	r12	;
    4114:	0d 47       	mov	r7,	r13	;
    4116:	b0 12 dc 43 	call	#17372		;#0x43dc
    411a:	0c 86       	sub	r6,	r12	;
    411c:	0d 77       	subc	r7,	r13	;
    411e:	b0 12 f0 43 	call	#17392		;#0x43f0
    4122:	0c 56       	add	r6,	r12	;
    4124:	0d 67       	addc	r7,	r13	;
    4126:	b0 12 e0 43 	call	#17376		;#0x43e0
    412a:	0c 56       	add	r6,	r12	;
    412c:	0d 67       	addc	r7,	r13	;
    412e:	b0 12 f0 43 	call	#17392		;#0x43f0
    4132:	0e 4c       	mov	r12,	r14	;
    4134:	0f 4d       	mov	r13,	r15	;
    4136:	0e 86       	sub	r6,	r14	;
    4138:	0f 77       	subc	r7,	r15	;
    413a:	81 4e 00 00 	mov	r14,	0(r1)	;
    413e:	81 4f 02 00 	mov	r15,	2(r1)	;
    4142:	0c 4e       	mov	r14,	r12	;
    4144:	0d 4f       	mov	r15,	r13	;
    4146:	b0 12 e8 43 	call	#17384		;#0x43e8
    414a:	24 41       	mov	@r1,	r4	;
    414c:	04 5c       	add	r12,	r4	;
    414e:	15 41 02 00 	mov	2(r1),	r5	;
    4152:	05 6d       	addc	r13,	r5	;
    4154:	0c 44       	mov	r4,	r12	;
    4156:	0d 45       	mov	r5,	r13	;
    4158:	0c 5c       	rla	r12		;
    415a:	0d 6d       	rlc	r13		;
    415c:	0c 5c       	rla	r12		;
    415e:	0d 6d       	rlc	r13		;
    4160:	0c 86       	sub	r6,	r12	;
    4162:	0d 77       	subc	r7,	r13	;
    4164:	0c 5c       	rla	r12		;
    4166:	0d 6d       	rlc	r13		;
    4168:	0c 5c       	rla	r12		;
    416a:	0d 6d       	rlc	r13		;
    416c:	0c 56       	add	r6,	r12	;
    416e:	06 4c       	mov	r12,	r6	;
    4170:	36 50 39 30 	add	#12345,	r6	;#0x3039
    4174:	47 43       	clr.b	r7		;
    4176:	fa 40 41 00 	mov.b	#65,	0(r10)	;#0x0041
    417a:	00 00 
    417c:	1a 53       	inc	r10		;
    417e:	1a 91 04 00 	cmp	4(r1),	r10	;
    4182:	c7 23       	jnz	$-112    	;abs 0x4112
    4184:	82 46 06 02 	mov	r6,	&0x0206	;
    4188:	82 47 08 02 	mov	r7,	&0x0208	;

0000418c <.L3>:
    418c:	1f 41 0e 00 	mov	14(r1),	r15	;0x0000e
    4190:	ff 40 30 00 	mov.b	#48,	28(r15)	;#0x0030, 0x001c
    4194:	1c 00 
    4196:	91 53 0a 00 	inc	10(r1)		;
    419a:	b1 50 39 00 	add	#57,	8(r1)	;#0x0039
    419e:	08 00 
    41a0:	b1 90 06 00 	cmp	#6,	10(r1)	; 0x000a
    41a4:	0a 00 
    41a6:	8c 23       	jnz	$-230    	;abs 0x40c0
    41a8:	81 44 04 00 	mov	r4,	4(r1)	;
    41ac:	81 45 06 00 	mov	r5,	6(r1)	;
    41b0:	1d 42 0a 02 	mov	&0x020a,r13	;0x020a
    41b4:	7d f0 03 00 	and.b	#3,	r13	;
    41b8:	4c 43       	clr.b	r12		;
    41ba:	0e 4d       	mov	r13,	r14	;
    41bc:	3e 50 03 00 	add	#3,	r14	;
    41c0:	81 4e 12 00 	mov	r14,	18(r1)	; 0x0012
    41c4:	0f 4c       	mov	r12,	r15	;
    41c6:	0f 63       	adc	r15		;
    41c8:	81 4f 14 00 	mov	r15,	20(r1)	; 0x0014
    41cc:	3d 52       	add	#8,	r13	;r2 As==11
    41ce:	0c 63       	adc	r12		;
    41d0:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    41d4:	04 4d       	mov	r13,	r4	;
    41d6:	81 4c 08 00 	mov	r12,	8(r1)	;
    41da:	16 41 12 00 	mov	18(r1),	r6	;0x00012
    41de:	17 41 14 00 	mov	20(r1),	r7	;0x00014
    41e2:	3b 3c       	jmp	$+120    	;abs 0x425a

000041e4 <.L25>:
    41e4:	b1 53 16 00 	add	#-1,	22(r1)	;r3 As==11, 0x0016
    41e8:	81 93 16 00 	cmp	#0,	22(r1)	;r3 As==00, 0x0016
    41ec:	03 24       	jz	$+8      	;abs 0x41f4

000041ee <.L2>:
    41ee:	a1 43 10 00 	mov	#2,	16(r1)	;r3 As==10, 0x0010
    41f2:	54 3f       	jmp	$-342    	;abs 0x409c

000041f4 <.L15>:
    41f4:	2c 41       	mov	@r1,	r12	;
    41f6:	3c e0 05 00 	xor	#5,	r12	;
    41fa:	0d 43       	clr	r13		;
    41fc:	0d 8c       	sub	r12,	r13	;
    41fe:	0c dd       	bis	r13,	r12	;
    4200:	3c e3       	inv	r12		;
    4202:	b0 12 2a 44 	call	#17450		;#0x442a
    4206:	31 50 18 00 	add	#24,	r1	;#0x0018
    420a:	34 41       	pop	r4		;
    420c:	35 41       	pop	r5		;
    420e:	36 41       	pop	r6		;
    4210:	37 41       	pop	r7		;
    4212:	3a 41       	pop	r10		;
    4214:	30 41       	ret			

00004216 <.L17>:
    4216:	0e 45       	mov	r5,	r14	;

00004218 <.L6>:
    4218:	ce 93 00 00 	cmp.b	#0,	0(r14)	;r3 As==00
    421c:	18 24       	jz	$+50     	;abs 0x424e

0000421e <.L10>:
    421e:	3b 50 39 00 	add	#57,	r11	;#0x0039
    4222:	1b 91 0c 00 	cmp	12(r1),	r11	;0x0000c
    4226:	15 24       	jz	$+44     	;abs 0x4252

00004228 <.L12>:
    4228:	6d 4b       	mov.b	@r11,	r13	;
    422a:	cb 93 00 00 	cmp.b	#0,	0(r11)	;r3 As==00
    422e:	f3 27       	jz	$-24     	;abs 0x4216
    4230:	0c 4a       	mov	r10,	r12	;
    4232:	0f 4b       	mov	r11,	r15	;
    4234:	1f 53       	inc	r15		;

00004236 <.L7>:
    4236:	7e 4c       	mov.b	@r12+,	r14	;
    4238:	0e 93       	cmp	#0,	r14	;r3 As==00
    423a:	07 24       	jz	$+16     	;abs 0x424a
    423c:	0e 9d       	cmp	r13,	r14	;
    423e:	ef 23       	jnz	$-32     	;abs 0x421e
    4240:	0e 4c       	mov	r12,	r14	;
    4242:	7d 4f       	mov.b	@r15+,	r13	;
    4244:	0d 93       	cmp	#0,	r13	;r3 As==00
    4246:	f7 23       	jnz	$-16     	;abs 0x4236
    4248:	e7 3f       	jmp	$-48     	;abs 0x4218

0000424a <.L8>:
    424a:	0d 93       	cmp	#0,	r13	;r3 As==00
    424c:	e8 23       	jnz	$-46     	;abs 0x421e

0000424e <.L16>:
    424e:	91 53 00 00 	inc	0(r1)		;

00004252 <.L11>:
    4252:	16 53       	inc	r6		;
    4254:	07 63       	adc	r7		;
    4256:	04 96       	cmp	r6,	r4	;
    4258:	15 27       	jz	$-468    	;abs 0x4084

0000425a <.L22>:
    425a:	7e 40 06 00 	mov.b	#6,	r14	;
    425e:	4f 43       	clr.b	r15		;
    4260:	0c 46       	mov	r6,	r12	;
    4262:	0d 47       	mov	r7,	r13	;
    4264:	b0 12 60 43 	call	#17248		;#0x4360
    4268:	0e 4c       	mov	r12,	r14	;
    426a:	0d 4c       	mov	r12,	r13	;
    426c:	0d 5d       	rla	r13		;
    426e:	0d 5d       	rla	r13		;
    4270:	0d 5d       	rla	r13		;
    4272:	0c 4d       	mov	r13,	r12	;
    4274:	0c 8e       	sub	r14,	r12	;
    4276:	0c 5c       	rla	r12		;
    4278:	0c 5c       	rla	r12		;
    427a:	0c 5c       	rla	r12		;
    427c:	0c 5e       	add	r14,	r12	;
    427e:	0a 4c       	mov	r12,	r10	;
    4280:	3a 50 0e 02 	add	#526,	r10	;#0x020e
    4284:	3b 40 0e 02 	mov	#526,	r11	;#0x020e
    4288:	05 4a       	mov	r10,	r5	;
    428a:	ce 3f       	jmp	$-98     	;abs 0x4228

0000428c <benchmark_main>:
    428c:	0a 12       	push	r10		;
    428e:	07 12       	push	r7		;
    4290:	3a 40 34 40 	mov	#16436,	r10	;#0x4034
    4294:	8a 12       	call	r10		;
    4296:	3c f0 ff 7f 	and	#32767,	r12	;#0x7fff
    429a:	0d 4c       	mov	r12,	r13	;
    429c:	0e 43       	clr	r14		;
    429e:	82 4d 06 02 	mov	r13,	&0x0206	;
    42a2:	82 4e 08 02 	mov	r14,	&0x0208	;
    42a6:	8a 12       	call	r10		;
    42a8:	7c f0 03 00 	and.b	#3,	r12	;
    42ac:	82 4c 0a 02 	mov	r12,	&0x020a	;
    42b0:	82 43 0c 02 	mov	#0,	&0x020c	;r3 As==00
    42b4:	b0 12 64 40 	call	#16484		;#0x4064
    42b8:	0a 4c       	mov	r12,	r10	;
    42ba:	37 40 3e 40 	mov	#16446,	r7	;#0x403e
    42be:	7c 40 05 00 	mov.b	#5,	r12	;
    42c2:	4d 43       	clr.b	r13		;
    42c4:	87 12       	call	r7		;
    42c6:	0c 4a       	mov	r10,	r12	;
    42c8:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    42cc:	0d 7d       	subc	r13,	r13	;
    42ce:	3d e3       	inv	r13		;
    42d0:	87 12       	call	r7		;
    42d2:	4c 43       	clr.b	r12		;
    42d4:	37 41       	pop	r7		;
    42d6:	3a 41       	pop	r10		;
    42d8:	30 41       	ret			

000042da <udivmodsi4>:
    42da:	0a 12       	push	r10		;

000042dc <.LCFI0>:
    42dc:	09 12       	push	r9		;

000042de <.LCFI1>:
    42de:	08 12       	push	r8		;

000042e0 <.LCFI2>:
    42e0:	07 12       	push	r7		;

000042e2 <.LCFI3>:
    42e2:	06 12       	push	r6		;

000042e4 <.LCFI4>:
    42e4:	0a 4c       	mov	r12,	r10	;
    42e6:	0b 4d       	mov	r13,	r11	;

000042e8 <.LVL1>:
    42e8:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

000042ec <.LVL2>:
    42ec:	58 43       	mov.b	#1,	r8	;r3 As==01
    42ee:	49 43       	clr.b	r9		;

000042f0 <.L2>:
    42f0:	0f 9b       	cmp	r11,	r15	;
    42f2:	04 28       	jnc	$+10     	;abs 0x42fc
    42f4:	0b 9f       	cmp	r15,	r11	;
    42f6:	07 20       	jnz	$+16     	;abs 0x4306
    42f8:	0e 9a       	cmp	r10,	r14	;
    42fa:	05 2c       	jc	$+12     	;abs 0x4306

000042fc <.L15>:
    42fc:	3c 53       	add	#-1,	r12	;r3 As==11

000042fe <.Loc.38.1>:
    42fe:	0c 93       	cmp	#0,	r12	;r3 As==00
    4300:	2c 24       	jz	$+90     	;abs 0x435a

00004302 <.Loc.38.1>:
    4302:	0f 93       	cmp	#0,	r15	;r3 As==00
    4304:	0c 34       	jge	$+26     	;abs 0x431e

00004306 <.L13>:
    4306:	4c 43       	clr.b	r12		;
    4308:	4d 43       	clr.b	r13		;

0000430a <.L8>:
    430a:	07 48       	mov	r8,	r7	;
    430c:	07 d9       	bis	r9,	r7	;
    430e:	07 93       	cmp	#0,	r7	;r3 As==00
    4310:	13 20       	jnz	$+40     	;abs 0x4338

00004312 <.L5>:
    4312:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4316:	02 24       	jz	$+6      	;abs 0x431c
    4318:	0c 4a       	mov	r10,	r12	;
    431a:	0d 4b       	mov	r11,	r13	;

0000431c <.L1>:
    431c:	85 3e       	jmp	$-756    	;abs 0x4028

0000431e <.L6>:
    431e:	06 4e       	mov	r14,	r6	;
    4320:	07 4f       	mov	r15,	r7	;
    4322:	06 5e       	add	r14,	r6	;
    4324:	07 6f       	addc	r15,	r7	;
    4326:	0e 46       	mov	r6,	r14	;

00004328 <.LVL7>:
    4328:	0f 47       	mov	r7,	r15	;

0000432a <.LVL8>:
    432a:	06 48       	mov	r8,	r6	;
    432c:	07 49       	mov	r9,	r7	;
    432e:	06 58       	add	r8,	r6	;
    4330:	07 69       	addc	r9,	r7	;
    4332:	08 46       	mov	r6,	r8	;

00004334 <.LVL9>:
    4334:	09 47       	mov	r7,	r9	;

00004336 <.LVL10>:
    4336:	dc 3f       	jmp	$-70     	;abs 0x42f0

00004338 <.L11>:
    4338:	0b 9f       	cmp	r15,	r11	;
    433a:	08 28       	jnc	$+18     	;abs 0x434c
    433c:	0f 9b       	cmp	r11,	r15	;
    433e:	02 20       	jnz	$+6      	;abs 0x4344
    4340:	0a 9e       	cmp	r14,	r10	;
    4342:	04 28       	jnc	$+10     	;abs 0x434c

00004344 <.L16>:
    4344:	0a 8e       	sub	r14,	r10	;
    4346:	0b 7f       	subc	r15,	r11	;

00004348 <.Loc.48.1>:
    4348:	0c d8       	bis	r8,	r12	;

0000434a <.LVL13>:
    434a:	0d d9       	bis	r9,	r13	;

0000434c <.L9>:
    434c:	12 c3       	clrc			
    434e:	09 10       	rrc	r9		;
    4350:	08 10       	rrc	r8		;

00004352 <.Loc.51.1>:
    4352:	12 c3       	clrc			
    4354:	0f 10       	rrc	r15		;
    4356:	0e 10       	rrc	r14		;
    4358:	d8 3f       	jmp	$-78     	;abs 0x430a

0000435a <.L14>:
    435a:	4c 43       	clr.b	r12		;
    435c:	4d 43       	clr.b	r13		;
    435e:	d9 3f       	jmp	$-76     	;abs 0x4312

00004360 <__mspabi_remli>:
    4360:	0a 12       	push	r10		;

00004362 <.LCFI12>:
    4362:	09 12       	push	r9		;

00004364 <.LCFI13>:
    4364:	08 12       	push	r8		;

00004366 <.LCFI14>:
    4366:	07 12       	push	r7		;

00004368 <L0^A>:
    4368:	06 12       	push	r6		;

0000436a <.LCFI16>:
    436a:	21 83       	decd	r1		;

0000436c <.LCFI17>:
    436c:	08 4c       	mov	r12,	r8	;
    436e:	09 4d       	mov	r13,	r9	;
    4370:	0a 4e       	mov	r14,	r10	;
    4372:	06 4f       	mov	r15,	r6	;

00004374 <.LVL31>:
    4374:	47 43       	clr.b	r7		;

00004376 <.Loc.90.1>:
    4376:	0d 93       	cmp	#0,	r13	;r3 As==00
    4378:	07 34       	jge	$+16     	;abs 0x4388

0000437a <.Loc.92.1>:
    437a:	4c 43       	clr.b	r12		;

0000437c <.LVL32>:
    437c:	4d 43       	clr.b	r13		;
    437e:	0c 88       	sub	r8,	r12	;
    4380:	0d 79       	subc	r9,	r13	;
    4382:	08 4c       	mov	r12,	r8	;
    4384:	09 4d       	mov	r13,	r9	;

00004386 <.LVL33>:
    4386:	57 43       	mov.b	#1,	r7	;r3 As==01

00004388 <.L31>:
    4388:	0c 4a       	mov	r10,	r12	;
    438a:	0d 46       	mov	r6,	r13	;
    438c:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    4390:	b0 12 24 44 	call	#17444		;#0x4424
    4394:	0e 4c       	mov	r12,	r14	;
    4396:	0e ea       	xor	r10,	r14	;
    4398:	0f 4d       	mov	r13,	r15	;
    439a:	0f e6       	xor	r6,	r15	;
    439c:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    43a0:	0e 8c       	sub	r12,	r14	;
    43a2:	0f 7d       	subc	r13,	r15	;
    43a4:	0c 48       	mov	r8,	r12	;
    43a6:	0d 49       	mov	r9,	r13	;
    43a8:	b0 12 da 42 	call	#17114		;#0x42da

000043ac <.LVL36>:
    43ac:	07 93       	cmp	#0,	r7	;r3 As==00
    43ae:	06 24       	jz	$+14     	;abs 0x43bc

000043b0 <.LVL37>:
    43b0:	4e 43       	clr.b	r14		;
    43b2:	4f 43       	clr.b	r15		;
    43b4:	0e 8c       	sub	r12,	r14	;
    43b6:	0f 7d       	subc	r13,	r15	;
    43b8:	0c 4e       	mov	r14,	r12	;

000043ba <.LVL38>:
    43ba:	0d 4f       	mov	r15,	r13	;

000043bc <.L30>:
    43bc:	21 53       	incd	r1		;

000043be <.LCFI18>:
    43be:	34 3e       	jmp	$-918    	;abs 0x4028

000043c0 <__mspabi_slll_15>:
    43c0:	0c 5c       	rla	r12		;

000043c2 <L0^A>:
    43c2:	0d 6d       	rlc	r13		;

000043c4 <__mspabi_slll_14>:
    43c4:	0c 5c       	rla	r12		;
    43c6:	0d 6d       	rlc	r13		;

000043c8 <__mspabi_slll_13>:
    43c8:	0c 5c       	rla	r12		;
    43ca:	0d 6d       	rlc	r13		;

000043cc <__mspabi_slll_12>:
    43cc:	0c 5c       	rla	r12		;
    43ce:	0d 6d       	rlc	r13		;

000043d0 <__mspabi_slll_11>:
    43d0:	0c 5c       	rla	r12		;
    43d2:	0d 6d       	rlc	r13		;

000043d4 <__mspabi_slll_10>:
    43d4:	0c 5c       	rla	r12		;
    43d6:	0d 6d       	rlc	r13		;

000043d8 <__mspabi_slll_9>:
    43d8:	0c 5c       	rla	r12		;
    43da:	0d 6d       	rlc	r13		;

000043dc <__mspabi_slll_8>:
    43dc:	0c 5c       	rla	r12		;
    43de:	0d 6d       	rlc	r13		;

000043e0 <__mspabi_slll_7>:
    43e0:	0c 5c       	rla	r12		;
    43e2:	0d 6d       	rlc	r13		;

000043e4 <__mspabi_slll_6>:
    43e4:	0c 5c       	rla	r12		;
    43e6:	0d 6d       	rlc	r13		;

000043e8 <__mspabi_slll_5>:
    43e8:	0c 5c       	rla	r12		;
    43ea:	0d 6d       	rlc	r13		;

000043ec <__mspabi_slll_4>:
    43ec:	0c 5c       	rla	r12		;
    43ee:	0d 6d       	rlc	r13		;

000043f0 <__mspabi_slll_3>:
    43f0:	0c 5c       	rla	r12		;
    43f2:	0d 6d       	rlc	r13		;

000043f4 <__mspabi_slll_2>:
    43f4:	0c 5c       	rla	r12		;
    43f6:	0d 6d       	rlc	r13		;

000043f8 <__mspabi_slll_1>:
    43f8:	0c 5c       	rla	r12		;
    43fa:	0d 6d       	rlc	r13		;
    43fc:	30 41       	ret			

000043fe <__mspabi_srai_15>:
    43fe:	0c 11       	rra	r12		;

00004400 <__mspabi_srai_14>:
    4400:	0c 11       	rra	r12		;

00004402 <__mspabi_srai_13>:
    4402:	0c 11       	rra	r12		;

00004404 <__mspabi_srai_12>:
    4404:	0c 11       	rra	r12		;

00004406 <__mspabi_srai_11>:
    4406:	0c 11       	rra	r12		;

00004408 <__mspabi_srai_10>:
    4408:	0c 11       	rra	r12		;

0000440a <__mspabi_srai_9>:
    440a:	0c 11       	rra	r12		;

0000440c <__mspabi_srai_8>:
    440c:	0c 11       	rra	r12		;

0000440e <__mspabi_srai_7>:
    440e:	0c 11       	rra	r12		;

00004410 <__mspabi_srai_6>:
    4410:	0c 11       	rra	r12		;

00004412 <__mspabi_srai_5>:
    4412:	0c 11       	rra	r12		;

00004414 <__mspabi_srai_4>:
    4414:	0c 11       	rra	r12		;

00004416 <__mspabi_srai_3>:
    4416:	0c 11       	rra	r12		;

00004418 <__mspabi_srai_2>:
    4418:	0c 11       	rra	r12		;

0000441a <__mspabi_srai_1>:
    441a:	0c 11       	rra	r12		;
    441c:	30 41       	ret			

0000441e <.L1^B2>:
    441e:	3e 53       	add	#-1,	r14	;r3 As==11
    4420:	0d 11       	rra	r13		;
    4422:	0c 10       	rrc	r12		;

00004424 <__mspabi_sral>:
    4424:	0e 93       	cmp	#0,	r14	;r3 As==00
    4426:	fb 23       	jnz	$-8      	;abs 0x441e
    4428:	30 41       	ret			

0000442a <__mspabi_srli_15>:
    442a:	12 c3       	clrc			
    442c:	0c 10       	rrc	r12		;

0000442e <__mspabi_srli_14>:
    442e:	12 c3       	clrc			
    4430:	0c 10       	rrc	r12		;

00004432 <__mspabi_srli_13>:
    4432:	12 c3       	clrc			
    4434:	0c 10       	rrc	r12		;

00004436 <__mspabi_srli_12>:
    4436:	12 c3       	clrc			
    4438:	0c 10       	rrc	r12		;

0000443a <__mspabi_srli_11>:
    443a:	12 c3       	clrc			
    443c:	0c 10       	rrc	r12		;

0000443e <__mspabi_srli_10>:
    443e:	12 c3       	clrc			
    4440:	0c 10       	rrc	r12		;

00004442 <__mspabi_srli_9>:
    4442:	12 c3       	clrc			
    4444:	0c 10       	rrc	r12		;

00004446 <__mspabi_srli_8>:
    4446:	12 c3       	clrc			
    4448:	0c 10       	rrc	r12		;

0000444a <__mspabi_srli_7>:
    444a:	12 c3       	clrc			
    444c:	0c 10       	rrc	r12		;

0000444e <__mspabi_srli_6>:
    444e:	12 c3       	clrc			
    4450:	0c 10       	rrc	r12		;

00004452 <__mspabi_srli_5>:
    4452:	12 c3       	clrc			
    4454:	0c 10       	rrc	r12		;

00004456 <__mspabi_srli_4>:
    4456:	12 c3       	clrc			
    4458:	0c 10       	rrc	r12		;

0000445a <__mspabi_srli_3>:
    445a:	12 c3       	clrc			
    445c:	0c 10       	rrc	r12		;

0000445e <__mspabi_srli_2>:
    445e:	12 c3       	clrc			
    4460:	0c 10       	rrc	r12		;

00004462 <__mspabi_srli_1>:
    4462:	12 c3       	clrc			
    4464:	0c 10       	rrc	r12		;
    4466:	30 41       	ret			
