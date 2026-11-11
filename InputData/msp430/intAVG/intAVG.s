
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/intAVG/intAVG.elf:     file format elf32-msp430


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
    4056:	4a 43       	clr.b	r10		;
    4058:	46 43       	clr.b	r6		;
    405a:	47 43       	clr.b	r7		;

0000405c <.L2>:
    405c:	b0 12 34 40 	call	#16436		;#0x4034
    4060:	06 5c       	add	r12,	r6	;
    4062:	07 6d       	addc	r13,	r7	;
    4064:	1a 53       	inc	r10		;
    4066:	3a 90 0a 00 	cmp	#10,	r10	;#0x000a
    406a:	f8 23       	jnz	$-14     	;abs 0x405c
    406c:	7e 40 0a 00 	mov.b	#10,	r14	;#0x000a
    4070:	4f 43       	clr.b	r15		;
    4072:	0c 46       	mov	r6,	r12	;
    4074:	0d 47       	mov	r7,	r13	;
    4076:	b0 12 10 41 	call	#16656		;#0x4110
    407a:	b0 12 3e 40 	call	#16446		;#0x403e
    407e:	4c 43       	clr.b	r12		;
    4080:	4d 43       	clr.b	r13		;
    4082:	36 41       	pop	r6		;
    4084:	37 41       	pop	r7		;
    4086:	3a 41       	pop	r10		;
    4088:	30 41       	ret			

0000408a <udivmodsi4>:
    408a:	0a 12       	push	r10		;

0000408c <.LCFI0>:
    408c:	09 12       	push	r9		;

0000408e <.LCFI1>:
    408e:	08 12       	push	r8		;

00004090 <.LCFI2>:
    4090:	07 12       	push	r7		;

00004092 <.LCFI3>:
    4092:	06 12       	push	r6		;

00004094 <.LCFI4>:
    4094:	0a 4c       	mov	r12,	r10	;
    4096:	0b 4d       	mov	r13,	r11	;

00004098 <.LVL1>:
    4098:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000409c <.LVL2>:
    409c:	58 43       	mov.b	#1,	r8	;r3 As==01
    409e:	49 43       	clr.b	r9		;

000040a0 <.L2>:
    40a0:	0f 9b       	cmp	r11,	r15	;
    40a2:	04 28       	jnc	$+10     	;abs 0x40ac
    40a4:	0b 9f       	cmp	r15,	r11	;
    40a6:	07 20       	jnz	$+16     	;abs 0x40b6
    40a8:	0e 9a       	cmp	r10,	r14	;
    40aa:	05 2c       	jc	$+12     	;abs 0x40b6

000040ac <.L15>:
    40ac:	3c 53       	add	#-1,	r12	;r3 As==11

000040ae <.Loc.38.1>:
    40ae:	0c 93       	cmp	#0,	r12	;r3 As==00
    40b0:	2c 24       	jz	$+90     	;abs 0x410a

000040b2 <.Loc.38.1>:
    40b2:	0f 93       	cmp	#0,	r15	;r3 As==00
    40b4:	0c 34       	jge	$+26     	;abs 0x40ce

000040b6 <.L13>:
    40b6:	4c 43       	clr.b	r12		;
    40b8:	4d 43       	clr.b	r13		;

000040ba <.L8>:
    40ba:	07 48       	mov	r8,	r7	;
    40bc:	07 d9       	bis	r9,	r7	;
    40be:	07 93       	cmp	#0,	r7	;r3 As==00
    40c0:	13 20       	jnz	$+40     	;abs 0x40e8

000040c2 <.L5>:
    40c2:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    40c6:	02 24       	jz	$+6      	;abs 0x40cc
    40c8:	0c 4a       	mov	r10,	r12	;
    40ca:	0d 4b       	mov	r11,	r13	;

000040cc <.L1>:
    40cc:	ad 3f       	jmp	$-164    	;abs 0x4028

000040ce <.L6>:
    40ce:	06 4e       	mov	r14,	r6	;
    40d0:	07 4f       	mov	r15,	r7	;
    40d2:	06 5e       	add	r14,	r6	;
    40d4:	07 6f       	addc	r15,	r7	;
    40d6:	0e 46       	mov	r6,	r14	;

000040d8 <.LVL7>:
    40d8:	0f 47       	mov	r7,	r15	;

000040da <.LVL8>:
    40da:	06 48       	mov	r8,	r6	;
    40dc:	07 49       	mov	r9,	r7	;
    40de:	06 58       	add	r8,	r6	;
    40e0:	07 69       	addc	r9,	r7	;
    40e2:	08 46       	mov	r6,	r8	;

000040e4 <.LVL9>:
    40e4:	09 47       	mov	r7,	r9	;

000040e6 <.LVL10>:
    40e6:	dc 3f       	jmp	$-70     	;abs 0x40a0

000040e8 <.L11>:
    40e8:	0b 9f       	cmp	r15,	r11	;
    40ea:	08 28       	jnc	$+18     	;abs 0x40fc
    40ec:	0f 9b       	cmp	r11,	r15	;
    40ee:	02 20       	jnz	$+6      	;abs 0x40f4
    40f0:	0a 9e       	cmp	r14,	r10	;
    40f2:	04 28       	jnc	$+10     	;abs 0x40fc

000040f4 <.L16>:
    40f4:	0a 8e       	sub	r14,	r10	;
    40f6:	0b 7f       	subc	r15,	r11	;

000040f8 <.Loc.48.1>:
    40f8:	0c d8       	bis	r8,	r12	;

000040fa <.LVL13>:
    40fa:	0d d9       	bis	r9,	r13	;

000040fc <.L9>:
    40fc:	12 c3       	clrc			
    40fe:	09 10       	rrc	r9		;
    4100:	08 10       	rrc	r8		;

00004102 <.Loc.51.1>:
    4102:	12 c3       	clrc			
    4104:	0f 10       	rrc	r15		;
    4106:	0e 10       	rrc	r14		;
    4108:	d8 3f       	jmp	$-78     	;abs 0x40ba

0000410a <.L14>:
    410a:	4c 43       	clr.b	r12		;
    410c:	4d 43       	clr.b	r13		;
    410e:	d9 3f       	jmp	$-76     	;abs 0x40c2

00004110 <__mspabi_divli>:
    4110:	0a 12       	push	r10		;

00004112 <.LCFI6>:
    4112:	09 12       	push	r9		;

00004114 <.LCFI7>:
    4114:	08 12       	push	r8		;

00004116 <.LCFI8>:
    4116:	21 83       	decd	r1		;

00004118 <L0^A>:
    4118:	4a 43       	clr.b	r10		;

0000411a <.Loc.64.1>:
    411a:	0d 93       	cmp	#0,	r13	;r3 As==00
    411c:	07 34       	jge	$+16     	;abs 0x412c

0000411e <.Loc.66.1>:
    411e:	48 43       	clr.b	r8		;
    4120:	49 43       	clr.b	r9		;
    4122:	08 8c       	sub	r12,	r8	;
    4124:	09 7d       	subc	r13,	r9	;
    4126:	0c 48       	mov	r8,	r12	;

00004128 <.LVL20>:
    4128:	0d 49       	mov	r9,	r13	;

0000412a <.LVL21>:
    412a:	5a 43       	mov.b	#1,	r10	;r3 As==01

0000412c <.L21>:
    412c:	0f 93       	cmp	#0,	r15	;r3 As==00
    412e:	07 34       	jge	$+16     	;abs 0x413e

00004130 <.Loc.72.1>:
    4130:	48 43       	clr.b	r8		;
    4132:	49 43       	clr.b	r9		;
    4134:	08 8e       	sub	r14,	r8	;
    4136:	09 7f       	subc	r15,	r9	;
    4138:	0e 48       	mov	r8,	r14	;

0000413a <.LVL23>:
    413a:	0f 49       	mov	r9,	r15	;

0000413c <.LVL24>:
    413c:	1a e3       	xor	#1,	r10	;r3 As==01

0000413e <.L23>:
    413e:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4142:	b0 12 8a 40 	call	#16522		;#0x408a

00004146 <.LVL26>:
    4146:	0a 93       	cmp	#0,	r10	;r3 As==00
    4148:	06 24       	jz	$+14     	;abs 0x4156

0000414a <.LVL27>:
    414a:	49 43       	clr.b	r9		;
    414c:	4a 43       	clr.b	r10		;
    414e:	09 8c       	sub	r12,	r9	;
    4150:	0a 7d       	subc	r13,	r10	;
    4152:	0c 49       	mov	r9,	r12	;

00004154 <.LVL28>:
    4154:	0d 4a       	mov	r10,	r13	;

00004156 <.L20>:
    4156:	21 53       	incd	r1		;

00004158 <.LCFI10>:
    4158:	69 3f       	jmp	$-300    	;abs 0x402c
