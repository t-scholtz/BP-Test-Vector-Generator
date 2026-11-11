
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/intFilt/intFilt.elf:     file format elf32-msp430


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
    405a:	31 80 30 00 	sub	#48,	r1	;#0x0030
    405e:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    4062:	81 43 14 00 	mov	#0,	20(r1)	;r3 As==00, 0x0014
    4066:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    406a:	81 43 18 00 	mov	#0,	24(r1)	;r3 As==00, 0x0018
    406e:	81 43 1a 00 	mov	#0,	26(r1)	;r3 As==00, 0x001a
    4072:	81 43 1c 00 	mov	#0,	28(r1)	;r3 As==00, 0x001c
    4076:	81 43 1e 00 	mov	#0,	30(r1)	;r3 As==00, 0x001e
    407a:	81 43 20 00 	mov	#0,	32(r1)	;r3 As==00, 0x0020
    407e:	81 43 22 00 	mov	#0,	34(r1)	;r3 As==00, 0x0022
    4082:	81 43 24 00 	mov	#0,	36(r1)	;r3 As==00, 0x0024
    4086:	81 43 26 00 	mov	#0,	38(r1)	;r3 As==00, 0x0026
    408a:	81 43 28 00 	mov	#0,	40(r1)	;r3 As==00, 0x0028
    408e:	81 43 2a 00 	mov	#0,	42(r1)	;r3 As==00, 0x002a
    4092:	81 43 2c 00 	mov	#0,	44(r1)	;r3 As==00, 0x002c
    4096:	81 43 2e 00 	mov	#0,	46(r1)	;r3 As==00, 0x002e
    409a:	0a 41       	mov	r1,	r10	;
    409c:	3a 50 18 00 	add	#24,	r10	;#0x0018
    40a0:	05 41       	mov	r1,	r5	;
    40a2:	35 50 12 00 	add	#18,	r5	;#0x0012
    40a6:	04 41       	mov	r1,	r4	;
    40a8:	34 50 30 00 	add	#48,	r4	;#0x0030

000040ac <.L2>:
    40ac:	b0 12 34 40 	call	#16436		;#0x4034
    40b0:	8a 4c 00 00 	mov	r12,	0(r10)	;
    40b4:	2a 53       	incd	r10		;
    40b6:	0a 94       	cmp	r4,	r10	;
    40b8:	f9 23       	jnz	$-12     	;abs 0x40ac
    40ba:	34 40 34 40 	mov	#16436,	r4	;#0x4034
    40be:	84 12       	call	r4		;
    40c0:	06 4c       	mov	r12,	r6	;
    40c2:	84 12       	call	r4		;
    40c4:	07 4c       	mov	r12,	r7	;
    40c6:	84 12       	call	r4		;
    40c8:	0a 4c       	mov	r12,	r10	;
    40ca:	84 12       	call	r4		;
    40cc:	0b 45       	mov	r5,	r11	;
    40ce:	3b 50 18 00 	add	#24,	r11	;#0x0018
    40d2:	81 4b 00 00 	mov	r11,	0(r1)	;
    40d6:	0d 46       	mov	r6,	r13	;
    40d8:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    40dc:	0e 7e       	subc	r14,	r14	;
    40de:	3e e3       	inv	r14		;
    40e0:	81 4d 02 00 	mov	r13,	2(r1)	;
    40e4:	81 4e 04 00 	mov	r14,	4(r1)	;
    40e8:	0d 47       	mov	r7,	r13	;
    40ea:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    40ee:	0e 7e       	subc	r14,	r14	;
    40f0:	3e e3       	inv	r14		;
    40f2:	81 4d 06 00 	mov	r13,	6(r1)	;
    40f6:	81 4e 08 00 	mov	r14,	8(r1)	;
    40fa:	0d 4a       	mov	r10,	r13	;
    40fc:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    4100:	0e 7e       	subc	r14,	r14	;
    4102:	3e e3       	inv	r14		;
    4104:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4108:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    410c:	0a 4c       	mov	r12,	r10	;
    410e:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4112:	0b 7b       	subc	r11,	r11	;
    4114:	3b e3       	inv	r11		;
    4116:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    411a:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010

0000411e <.L3>:
    411e:	06 45       	mov	r5,	r6	;
    4120:	25 53       	incd	r5		;
    4122:	37 40 b6 41 	mov	#16822,	r7	;#0x41b6
    4126:	1e 41 02 00 	mov	2(r1),	r14	;
    412a:	1f 41 04 00 	mov	4(r1),	r15	;
    412e:	1b 46 06 00 	mov	6(r6),	r11	;
    4132:	0c 4b       	mov	r11,	r12	;
    4134:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4138:	0d 7d       	subc	r13,	r13	;
    413a:	3d e3       	inv	r13		;
    413c:	87 12       	call	r7		;
    413e:	0a 4c       	mov	r12,	r10	;
    4140:	04 4d       	mov	r13,	r4	;
    4142:	1e 41 06 00 	mov	6(r1),	r14	;
    4146:	1f 41 08 00 	mov	8(r1),	r15	;
    414a:	1b 46 04 00 	mov	4(r6),	r11	;
    414e:	0c 4b       	mov	r11,	r12	;
    4150:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4154:	0d 7d       	subc	r13,	r13	;
    4156:	3d e3       	inv	r13		;
    4158:	87 12       	call	r7		;
    415a:	0a 5c       	add	r12,	r10	;
    415c:	04 6d       	addc	r13,	r4	;
    415e:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    4162:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    4166:	1b 46 02 00 	mov	2(r6),	r11	;
    416a:	0c 4b       	mov	r11,	r12	;
    416c:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4170:	0d 7d       	subc	r13,	r13	;
    4172:	3d e3       	inv	r13		;
    4174:	87 12       	call	r7		;
    4176:	0a 5c       	add	r12,	r10	;
    4178:	04 6d       	addc	r13,	r4	;
    417a:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    417e:	1f 41 10 00 	mov	16(r1),	r15	;0x00010
    4182:	26 46       	mov	@r6,	r6	;
    4184:	0c 46       	mov	r6,	r12	;
    4186:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    418a:	0d 7d       	subc	r13,	r13	;
    418c:	3d e3       	inv	r13		;
    418e:	87 12       	call	r7		;
    4190:	0c 5a       	add	r10,	r12	;
    4192:	0d 64       	addc	r4,	r13	;
    4194:	b0 12 3e 40 	call	#16446		;#0x403e
    4198:	25 91       	cmp	@r1,	r5	;
    419a:	c1 23       	jnz	$-124    	;abs 0x411e
    419c:	4c 43       	clr.b	r12		;
    419e:	4d 43       	clr.b	r13		;
    41a0:	b0 12 3e 40 	call	#16446		;#0x403e
    41a4:	4c 43       	clr.b	r12		;
    41a6:	31 50 30 00 	add	#48,	r1	;#0x0030
    41aa:	34 41       	pop	r4		;
    41ac:	35 41       	pop	r5		;
    41ae:	36 41       	pop	r6		;
    41b0:	37 41       	pop	r7		;
    41b2:	3a 41       	pop	r10		;
    41b4:	30 41       	ret			

000041b6 <__mspabi_mpyl>:
    41b6:	0a 12       	push	r10		;

000041b8 <.LCFI10>:
    41b8:	09 12       	push	r9		;

000041ba <.LCFI11>:
    41ba:	08 12       	push	r8		;

000041bc <.LCFI12>:
    41bc:	07 12       	push	r7		;

000041be <.LCFI13>:
    41be:	06 12       	push	r6		;

000041c0 <.LCFI14>:
    41c0:	0a 4c       	mov	r12,	r10	;
    41c2:	0b 4d       	mov	r13,	r11	;

000041c4 <.LVL27>:
    41c4:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

000041c8 <.Loc.30.2>:
    41c8:	4c 43       	clr.b	r12		;

000041ca <.LVL28>:
    41ca:	4d 43       	clr.b	r13		;

000041cc <.L6>:
    41cc:	09 4e       	mov	r14,	r9	;
    41ce:	09 df       	bis	r15,	r9	;
    41d0:	09 93       	cmp	#0,	r9	;r3 As==00
    41d2:	05 24       	jz	$+12     	;abs 0x41de
    41d4:	49 48       	mov.b	r8,	r9	;
    41d6:	79 53       	add.b	#-1,	r9	;r3 As==11
    41d8:	48 49       	mov.b	r9,	r8	;

000041da <.LVL30>:
    41da:	49 93       	cmp.b	#0,	r9	;r3 As==00
    41dc:	01 20       	jnz	$+4      	;abs 0x41e0

000041de <.L5>:
    41de:	24 3f       	jmp	$-438    	;abs 0x4028

000041e0 <.L10>:
    41e0:	09 4e       	mov	r14,	r9	;
    41e2:	59 f3       	and.b	#1,	r9	;r3 As==01

000041e4 <.Loc.36.2>:
    41e4:	09 93       	cmp	#0,	r9	;r3 As==00
    41e6:	02 24       	jz	$+6      	;abs 0x41ec

000041e8 <.Loc.37.2>:
    41e8:	0c 5a       	add	r10,	r12	;

000041ea <.LVL31>:
    41ea:	0d 6b       	addc	r11,	r13	;

000041ec <.L7>:
    41ec:	06 4a       	mov	r10,	r6	;
    41ee:	07 4b       	mov	r11,	r7	;
    41f0:	06 5a       	add	r10,	r6	;
    41f2:	07 6b       	addc	r11,	r7	;
    41f4:	0a 46       	mov	r6,	r10	;

000041f6 <.LVL33>:
    41f6:	0b 47       	mov	r7,	r11	;

000041f8 <.LVL34>:
    41f8:	12 c3       	clrc			
    41fa:	0f 10       	rrc	r15		;
    41fc:	0e 10       	rrc	r14		;

000041fe <.LVL35>:
    41fe:	e6 3f       	jmp	$-50     	;abs 0x41cc
