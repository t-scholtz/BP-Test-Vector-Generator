
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/ALU/ALU.elf:     file format elf32-msp430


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
    4048:	b0 12 50 40 	call	#16464		;#0x4050
    404c:	4c 43       	clr.b	r12		;
    404e:	30 41       	ret			

00004050 <benchmark_main>:
    4050:	0a 12       	push	r10		;
    4052:	07 12       	push	r7		;
    4054:	06 12       	push	r6		;
    4056:	05 12       	push	r5		;
    4058:	04 12       	push	r4		;
    405a:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    405e:	3a 40 34 40 	mov	#16436,	r10	;#0x4034
    4062:	8a 12       	call	r10		;
    4064:	06 4c       	mov	r12,	r6	;
    4066:	07 4d       	mov	r13,	r7	;
    4068:	8a 12       	call	r10		;
    406a:	81 4c 00 00 	mov	r12,	0(r1)	;
    406e:	81 4d 02 00 	mov	r13,	2(r1)	;
    4072:	05 46       	mov	r6,	r5	;
    4074:	05 5c       	add	r12,	r5	;
    4076:	14 41 02 00 	mov	2(r1),	r4	;
    407a:	04 67       	addc	r7,	r4	;
    407c:	3a 40 3e 40 	mov	#16446,	r10	;#0x403e
    4080:	0c 45       	mov	r5,	r12	;
    4082:	0d 44       	mov	r4,	r13	;
    4084:	8a 12       	call	r10		;
    4086:	0c 46       	mov	r6,	r12	;
    4088:	0d 47       	mov	r7,	r13	;
    408a:	2c 81       	sub	@r1,	r12	;
    408c:	1d 71 02 00 	subc	2(r1),	r13	;
    4090:	8a 12       	call	r10		;
    4092:	2e 41       	mov	@r1,	r14	;
    4094:	1f 41 02 00 	mov	2(r1),	r15	;
    4098:	0c 46       	mov	r6,	r12	;
    409a:	0d 47       	mov	r7,	r13	;
    409c:	b0 12 50 43 	call	#17232		;#0x4350
    40a0:	8a 12       	call	r10		;
    40a2:	2e 41       	mov	@r1,	r14	;
    40a4:	1f 41 02 00 	mov	2(r1),	r15	;
    40a8:	0c 46       	mov	r6,	r12	;
    40aa:	0d 47       	mov	r7,	r13	;
    40ac:	b0 12 5c 42 	call	#16988		;#0x425c
    40b0:	8a 12       	call	r10		;
    40b2:	2e 41       	mov	@r1,	r14	;
    40b4:	1f 41 02 00 	mov	2(r1),	r15	;
    40b8:	0c 46       	mov	r6,	r12	;
    40ba:	0d 47       	mov	r7,	r13	;
    40bc:	b0 12 a6 42 	call	#17062		;#0x42a6
    40c0:	8a 12       	call	r10		;
    40c2:	0c 46       	mov	r6,	r12	;
    40c4:	2c f1       	and	@r1,	r12	;
    40c6:	0d 47       	mov	r7,	r13	;
    40c8:	1d f1 02 00 	and	2(r1),	r13	;
    40cc:	8a 12       	call	r10		;
    40ce:	0c 46       	mov	r6,	r12	;
    40d0:	2c d1       	bis	@r1,	r12	;
    40d2:	81 4c 08 00 	mov	r12,	8(r1)	;
    40d6:	0c 47       	mov	r7,	r12	;
    40d8:	1c d1 02 00 	bis	2(r1),	r12	;
    40dc:	81 4c 0a 00 	mov	r12,	10(r1)	; 0x000a
    40e0:	1c 41 08 00 	mov	8(r1),	r12	;
    40e4:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    40e8:	8a 12       	call	r10		;
    40ea:	0c 46       	mov	r6,	r12	;
    40ec:	2c e1       	xor	@r1,	r12	;
    40ee:	0d 47       	mov	r7,	r13	;
    40f0:	1d e1 02 00 	xor	2(r1),	r13	;
    40f4:	8a 12       	call	r10		;
    40f6:	0c 46       	mov	r6,	r12	;
    40f8:	3c e3       	inv	r12		;
    40fa:	0d 47       	mov	r7,	r13	;
    40fc:	3d e3       	inv	r13		;
    40fe:	8a 12       	call	r10		;
    4100:	2c 41       	mov	@r1,	r12	;
    4102:	3c e3       	inv	r12		;
    4104:	1d 41 02 00 	mov	2(r1),	r13	;
    4108:	3d e3       	inv	r13		;
    410a:	8a 12       	call	r10		;
    410c:	0c 46       	mov	r6,	r12	;
    410e:	0c 56       	add	r6,	r12	;
    4110:	0d 47       	mov	r7,	r13	;
    4112:	0d 67       	addc	r7,	r13	;
    4114:	0c 5c       	rla	r12		;
    4116:	0d 6d       	rlc	r13		;
    4118:	8a 12       	call	r10		;
    411a:	2c 41       	mov	@r1,	r12	;
    411c:	1d 41 02 00 	mov	2(r1),	r13	;
    4120:	0d 11       	rra	r13		;
    4122:	0c 10       	rrc	r12		;
    4124:	0d 11       	rra	r13		;
    4126:	0c 10       	rrc	r12		;
    4128:	8a 12       	call	r10		;
    412a:	4c 43       	clr.b	r12		;
    412c:	4d 43       	clr.b	r13		;
    412e:	0c 86       	sub	r6,	r12	;
    4130:	0d 77       	subc	r7,	r13	;
    4132:	8a 12       	call	r10		;
    4134:	2c 41       	mov	@r1,	r12	;
    4136:	1d 41 02 00 	mov	2(r1),	r13	;
    413a:	8a 12       	call	r10		;
    413c:	0c 45       	mov	r5,	r12	;
    413e:	0d 44       	mov	r4,	r13	;
    4140:	8a 12       	call	r10		;
    4142:	35 53       	add	#-1,	r5	;r3 As==11
    4144:	34 63       	addc	#-1,	r4	;r3 As==11
    4146:	0c 45       	mov	r5,	r12	;
    4148:	0d 44       	mov	r4,	r13	;
    414a:	8a 12       	call	r10		;
    414c:	05 55       	rla	r5		;
    414e:	81 45 04 00 	mov	r5,	4(r1)	;
    4152:	04 64       	rlc	r4		;
    4154:	81 44 06 00 	mov	r4,	6(r1)	;
    4158:	1c 41 04 00 	mov	4(r1),	r12	;
    415c:	1d 41 06 00 	mov	6(r1),	r13	;
    4160:	8a 12       	call	r10		;
    4162:	1c 41 04 00 	mov	4(r1),	r12	;
    4166:	1d 41 06 00 	mov	6(r1),	r13	;
    416a:	0d 11       	rra	r13		;
    416c:	0c 10       	rrc	r12		;
    416e:	8a 12       	call	r10		;
    4170:	0c 46       	mov	r6,	r12	;
    4172:	0c d7       	bis	r7,	r12	;
    4174:	0c 93       	cmp	#0,	r12	;r3 As==00
    4176:	2d 24       	jz	$+92     	;abs 0x41d2
    4178:	2c 41       	mov	@r1,	r12	;
    417a:	1c d1 02 00 	bis	2(r1),	r12	;
    417e:	0d 43       	clr	r13		;
    4180:	0d 8c       	sub	r12,	r13	;
    4182:	0c dd       	bis	r13,	r12	;
    4184:	b0 12 12 43 	call	#17170		;#0x4312

00004188 <.L2>:
    4188:	3a 40 3e 40 	mov	#16446,	r10	;#0x403e
    418c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4190:	0d 7d       	subc	r13,	r13	;
    4192:	3d e3       	inv	r13		;
    4194:	8a 12       	call	r10		;
    4196:	1c 41 08 00 	mov	8(r1),	r12	;
    419a:	1c d1 0a 00 	bis	10(r1),	r12	;0x0000a
    419e:	0d 43       	clr	r13		;
    41a0:	0d 8c       	sub	r12,	r13	;
    41a2:	0c dd       	bis	r13,	r12	;
    41a4:	b0 12 12 43 	call	#17170		;#0x4312
    41a8:	0d 43       	clr	r13		;
    41aa:	8a 12       	call	r10		;
    41ac:	06 d7       	bis	r7,	r6	;
    41ae:	0c 43       	clr	r12		;
    41b0:	0c 86       	sub	r6,	r12	;
    41b2:	0c d6       	bis	r6,	r12	;
    41b4:	3c e3       	inv	r12		;
    41b6:	b0 12 12 43 	call	#17170		;#0x4312
    41ba:	0d 43       	clr	r13		;
    41bc:	8a 12       	call	r10		;
    41be:	4c 43       	clr.b	r12		;
    41c0:	4d 43       	clr.b	r13		;
    41c2:	31 50 0c 00 	add	#12,	r1	;#0x000c
    41c6:	34 41       	pop	r4		;
    41c8:	35 41       	pop	r5		;
    41ca:	36 41       	pop	r6		;
    41cc:	37 41       	pop	r7		;
    41ce:	3a 41       	pop	r10		;
    41d0:	30 41       	ret			

000041d2 <.L4>:
    41d2:	4c 43       	clr.b	r12		;
    41d4:	d9 3f       	jmp	$-76     	;abs 0x4188

000041d6 <udivmodsi4>:
    41d6:	0a 12       	push	r10		;

000041d8 <.LCFI0>:
    41d8:	09 12       	push	r9		;

000041da <.LCFI1>:
    41da:	08 12       	push	r8		;

000041dc <.LCFI2>:
    41dc:	07 12       	push	r7		;

000041de <.LCFI3>:
    41de:	06 12       	push	r6		;

000041e0 <.LCFI4>:
    41e0:	0a 4c       	mov	r12,	r10	;
    41e2:	0b 4d       	mov	r13,	r11	;

000041e4 <.LVL1>:
    41e4:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

000041e8 <.LVL2>:
    41e8:	58 43       	mov.b	#1,	r8	;r3 As==01
    41ea:	49 43       	clr.b	r9		;

000041ec <.L2>:
    41ec:	0f 9b       	cmp	r11,	r15	;
    41ee:	04 28       	jnc	$+10     	;abs 0x41f8
    41f0:	0b 9f       	cmp	r15,	r11	;
    41f2:	07 20       	jnz	$+16     	;abs 0x4202
    41f4:	0e 9a       	cmp	r10,	r14	;
    41f6:	05 2c       	jc	$+12     	;abs 0x4202

000041f8 <.L15>:
    41f8:	3c 53       	add	#-1,	r12	;r3 As==11

000041fa <.Loc.38.1>:
    41fa:	0c 93       	cmp	#0,	r12	;r3 As==00
    41fc:	2c 24       	jz	$+90     	;abs 0x4256

000041fe <.Loc.38.1>:
    41fe:	0f 93       	cmp	#0,	r15	;r3 As==00
    4200:	0c 34       	jge	$+26     	;abs 0x421a

00004202 <.L13>:
    4202:	4c 43       	clr.b	r12		;
    4204:	4d 43       	clr.b	r13		;

00004206 <.L8>:
    4206:	07 48       	mov	r8,	r7	;
    4208:	07 d9       	bis	r9,	r7	;
    420a:	07 93       	cmp	#0,	r7	;r3 As==00
    420c:	13 20       	jnz	$+40     	;abs 0x4234

0000420e <.L5>:
    420e:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    4212:	02 24       	jz	$+6      	;abs 0x4218
    4214:	0c 4a       	mov	r10,	r12	;
    4216:	0d 4b       	mov	r11,	r13	;

00004218 <.L1>:
    4218:	07 3f       	jmp	$-496    	;abs 0x4028

0000421a <.L6>:
    421a:	06 4e       	mov	r14,	r6	;
    421c:	07 4f       	mov	r15,	r7	;
    421e:	06 5e       	add	r14,	r6	;
    4220:	07 6f       	addc	r15,	r7	;
    4222:	0e 46       	mov	r6,	r14	;

00004224 <.LVL7>:
    4224:	0f 47       	mov	r7,	r15	;

00004226 <.LVL8>:
    4226:	06 48       	mov	r8,	r6	;
    4228:	07 49       	mov	r9,	r7	;
    422a:	06 58       	add	r8,	r6	;
    422c:	07 69       	addc	r9,	r7	;
    422e:	08 46       	mov	r6,	r8	;

00004230 <.LVL9>:
    4230:	09 47       	mov	r7,	r9	;

00004232 <.LVL10>:
    4232:	dc 3f       	jmp	$-70     	;abs 0x41ec

00004234 <.L11>:
    4234:	0b 9f       	cmp	r15,	r11	;
    4236:	08 28       	jnc	$+18     	;abs 0x4248
    4238:	0f 9b       	cmp	r11,	r15	;
    423a:	02 20       	jnz	$+6      	;abs 0x4240
    423c:	0a 9e       	cmp	r14,	r10	;
    423e:	04 28       	jnc	$+10     	;abs 0x4248

00004240 <.L16>:
    4240:	0a 8e       	sub	r14,	r10	;
    4242:	0b 7f       	subc	r15,	r11	;

00004244 <.Loc.48.1>:
    4244:	0c d8       	bis	r8,	r12	;

00004246 <.LVL13>:
    4246:	0d d9       	bis	r9,	r13	;

00004248 <.L9>:
    4248:	12 c3       	clrc			
    424a:	09 10       	rrc	r9		;
    424c:	08 10       	rrc	r8		;

0000424e <.Loc.51.1>:
    424e:	12 c3       	clrc			
    4250:	0f 10       	rrc	r15		;
    4252:	0e 10       	rrc	r14		;
    4254:	d8 3f       	jmp	$-78     	;abs 0x4206

00004256 <.L14>:
    4256:	4c 43       	clr.b	r12		;
    4258:	4d 43       	clr.b	r13		;
    425a:	d9 3f       	jmp	$-76     	;abs 0x420e

0000425c <__mspabi_divli>:
    425c:	0a 12       	push	r10		;

0000425e <.LCFI6>:
    425e:	09 12       	push	r9		;

00004260 <.LCFI7>:
    4260:	08 12       	push	r8		;

00004262 <.LCFI8>:
    4262:	21 83       	decd	r1		;

00004264 <L0^A>:
    4264:	4a 43       	clr.b	r10		;

00004266 <.Loc.64.1>:
    4266:	0d 93       	cmp	#0,	r13	;r3 As==00
    4268:	07 34       	jge	$+16     	;abs 0x4278

0000426a <.Loc.66.1>:
    426a:	48 43       	clr.b	r8		;
    426c:	49 43       	clr.b	r9		;
    426e:	08 8c       	sub	r12,	r8	;
    4270:	09 7d       	subc	r13,	r9	;
    4272:	0c 48       	mov	r8,	r12	;

00004274 <.LVL20>:
    4274:	0d 49       	mov	r9,	r13	;

00004276 <.LVL21>:
    4276:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004278 <.L21>:
    4278:	0f 93       	cmp	#0,	r15	;r3 As==00
    427a:	07 34       	jge	$+16     	;abs 0x428a

0000427c <.Loc.72.1>:
    427c:	48 43       	clr.b	r8		;
    427e:	49 43       	clr.b	r9		;
    4280:	08 8e       	sub	r14,	r8	;
    4282:	09 7f       	subc	r15,	r9	;
    4284:	0e 48       	mov	r8,	r14	;

00004286 <.LVL23>:
    4286:	0f 49       	mov	r9,	r15	;

00004288 <.LVL24>:
    4288:	1a e3       	xor	#1,	r10	;r3 As==01

0000428a <.L23>:
    428a:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    428e:	b0 12 d6 41 	call	#16854		;#0x41d6

00004292 <.LVL26>:
    4292:	0a 93       	cmp	#0,	r10	;r3 As==00
    4294:	06 24       	jz	$+14     	;abs 0x42a2

00004296 <.LVL27>:
    4296:	49 43       	clr.b	r9		;
    4298:	4a 43       	clr.b	r10		;
    429a:	09 8c       	sub	r12,	r9	;
    429c:	0a 7d       	subc	r13,	r10	;
    429e:	0c 49       	mov	r9,	r12	;

000042a0 <.LVL28>:
    42a0:	0d 4a       	mov	r10,	r13	;

000042a2 <.L20>:
    42a2:	21 53       	incd	r1		;

000042a4 <.LCFI10>:
    42a4:	c3 3e       	jmp	$-632    	;abs 0x402c

000042a6 <__mspabi_remli>:
    42a6:	0a 12       	push	r10		;

000042a8 <L0^A>:
    42a8:	09 12       	push	r9		;

000042aa <.LCFI13>:
    42aa:	08 12       	push	r8		;

000042ac <.LCFI14>:
    42ac:	07 12       	push	r7		;

000042ae <.LCFI15>:
    42ae:	06 12       	push	r6		;

000042b0 <.LCFI16>:
    42b0:	21 83       	decd	r1		;

000042b2 <.LCFI17>:
    42b2:	08 4c       	mov	r12,	r8	;
    42b4:	09 4d       	mov	r13,	r9	;
    42b6:	0a 4e       	mov	r14,	r10	;
    42b8:	06 4f       	mov	r15,	r6	;

000042ba <.LVL31>:
    42ba:	47 43       	clr.b	r7		;

000042bc <.Loc.90.1>:
    42bc:	0d 93       	cmp	#0,	r13	;r3 As==00
    42be:	07 34       	jge	$+16     	;abs 0x42ce

000042c0 <.Loc.92.1>:
    42c0:	4c 43       	clr.b	r12		;

000042c2 <.LVL32>:
    42c2:	4d 43       	clr.b	r13		;
    42c4:	0c 88       	sub	r8,	r12	;
    42c6:	0d 79       	subc	r9,	r13	;
    42c8:	08 4c       	mov	r12,	r8	;
    42ca:	09 4d       	mov	r13,	r9	;

000042cc <.LVL33>:
    42cc:	57 43       	mov.b	#1,	r7	;r3 As==01

000042ce <.L31>:
    42ce:	0c 4a       	mov	r10,	r12	;
    42d0:	0d 46       	mov	r6,	r13	;
    42d2:	7e 40 1f 00 	mov.b	#31,	r14	;#0x001f
    42d6:	b0 12 0c 43 	call	#17164		;#0x430c
    42da:	0e 4c       	mov	r12,	r14	;
    42dc:	0e ea       	xor	r10,	r14	;
    42de:	0f 4d       	mov	r13,	r15	;
    42e0:	0f e6       	xor	r6,	r15	;
    42e2:	91 43 00 00 	mov	#1,	0(r1)	;r3 As==01
    42e6:	0e 8c       	sub	r12,	r14	;
    42e8:	0f 7d       	subc	r13,	r15	;
    42ea:	0c 48       	mov	r8,	r12	;
    42ec:	0d 49       	mov	r9,	r13	;
    42ee:	b0 12 d6 41 	call	#16854		;#0x41d6

000042f2 <.LVL36>:
    42f2:	07 93       	cmp	#0,	r7	;r3 As==00
    42f4:	06 24       	jz	$+14     	;abs 0x4302

000042f6 <.LVL37>:
    42f6:	4e 43       	clr.b	r14		;
    42f8:	4f 43       	clr.b	r15		;
    42fa:	0e 8c       	sub	r12,	r14	;
    42fc:	0f 7d       	subc	r13,	r15	;
    42fe:	0c 4e       	mov	r14,	r12	;

00004300 <.LVL38>:
    4300:	0d 4f       	mov	r15,	r13	;

00004302 <.L30>:
    4302:	21 53       	incd	r1		;

00004304 <.LCFI18>:
    4304:	91 3e       	jmp	$-732    	;abs 0x4028

00004306 <.L1^B2>:
    4306:	3e 53       	add	#-1,	r14	;r3 As==11

00004308 <L0^A>:
    4308:	0d 11       	rra	r13		;
    430a:	0c 10       	rrc	r12		;

0000430c <__mspabi_sral>:
    430c:	0e 93       	cmp	#0,	r14	;r3 As==00
    430e:	fb 23       	jnz	$-8      	;abs 0x4306
    4310:	30 41       	ret			

00004312 <__mspabi_srli_15>:
    4312:	12 c3       	clrc			
    4314:	0c 10       	rrc	r12		;

00004316 <__mspabi_srli_14>:
    4316:	12 c3       	clrc			
    4318:	0c 10       	rrc	r12		;

0000431a <__mspabi_srli_13>:
    431a:	12 c3       	clrc			
    431c:	0c 10       	rrc	r12		;

0000431e <__mspabi_srli_12>:
    431e:	12 c3       	clrc			
    4320:	0c 10       	rrc	r12		;

00004322 <__mspabi_srli_11>:
    4322:	12 c3       	clrc			
    4324:	0c 10       	rrc	r12		;

00004326 <__mspabi_srli_10>:
    4326:	12 c3       	clrc			
    4328:	0c 10       	rrc	r12		;

0000432a <__mspabi_srli_9>:
    432a:	12 c3       	clrc			
    432c:	0c 10       	rrc	r12		;

0000432e <__mspabi_srli_8>:
    432e:	12 c3       	clrc			
    4330:	0c 10       	rrc	r12		;

00004332 <__mspabi_srli_7>:
    4332:	12 c3       	clrc			
    4334:	0c 10       	rrc	r12		;

00004336 <__mspabi_srli_6>:
    4336:	12 c3       	clrc			
    4338:	0c 10       	rrc	r12		;

0000433a <__mspabi_srli_5>:
    433a:	12 c3       	clrc			
    433c:	0c 10       	rrc	r12		;

0000433e <__mspabi_srli_4>:
    433e:	12 c3       	clrc			
    4340:	0c 10       	rrc	r12		;

00004342 <__mspabi_srli_3>:
    4342:	12 c3       	clrc			
    4344:	0c 10       	rrc	r12		;

00004346 <__mspabi_srli_2>:
    4346:	12 c3       	clrc			
    4348:	0c 10       	rrc	r12		;

0000434a <__mspabi_srli_1>:
    434a:	12 c3       	clrc			
    434c:	0c 10       	rrc	r12		;
    434e:	30 41       	ret			

00004350 <__mspabi_mpyl>:
    4350:	0a 12       	push	r10		;

00004352 <.LCFI10>:
    4352:	09 12       	push	r9		;

00004354 <.LCFI11>:
    4354:	08 12       	push	r8		;

00004356 <.LCFI12>:
    4356:	07 12       	push	r7		;

00004358 <.LCFI13>:
    4358:	06 12       	push	r6		;

0000435a <.LCFI14>:
    435a:	0a 4c       	mov	r12,	r10	;
    435c:	0b 4d       	mov	r13,	r11	;

0000435e <.LVL27>:
    435e:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004362 <.Loc.30.2>:
    4362:	4c 43       	clr.b	r12		;

00004364 <.LVL28>:
    4364:	4d 43       	clr.b	r13		;

00004366 <.L6>:
    4366:	09 4e       	mov	r14,	r9	;
    4368:	09 df       	bis	r15,	r9	;
    436a:	09 93       	cmp	#0,	r9	;r3 As==00
    436c:	05 24       	jz	$+12     	;abs 0x4378
    436e:	49 48       	mov.b	r8,	r9	;
    4370:	79 53       	add.b	#-1,	r9	;r3 As==11
    4372:	48 49       	mov.b	r9,	r8	;

00004374 <.LVL30>:
    4374:	49 93       	cmp.b	#0,	r9	;r3 As==00
    4376:	01 20       	jnz	$+4      	;abs 0x437a

00004378 <.L5>:
    4378:	57 3e       	jmp	$-848    	;abs 0x4028

0000437a <.L10>:
    437a:	09 4e       	mov	r14,	r9	;
    437c:	59 f3       	and.b	#1,	r9	;r3 As==01

0000437e <.Loc.36.2>:
    437e:	09 93       	cmp	#0,	r9	;r3 As==00
    4380:	02 24       	jz	$+6      	;abs 0x4386

00004382 <.Loc.37.2>:
    4382:	0c 5a       	add	r10,	r12	;

00004384 <.LVL31>:
    4384:	0d 6b       	addc	r11,	r13	;

00004386 <.L7>:
    4386:	06 4a       	mov	r10,	r6	;
    4388:	07 4b       	mov	r11,	r7	;
    438a:	06 5a       	add	r10,	r6	;
    438c:	07 6b       	addc	r11,	r7	;
    438e:	0a 46       	mov	r6,	r10	;

00004390 <.LVL33>:
    4390:	0b 47       	mov	r7,	r11	;

00004392 <.LVL34>:
    4392:	12 c3       	clrc			
    4394:	0f 10       	rrc	r15		;
    4396:	0e 10       	rrc	r14		;

00004398 <.LVL35>:
    4398:	e6 3f       	jmp	$-50     	;abs 0x4366
