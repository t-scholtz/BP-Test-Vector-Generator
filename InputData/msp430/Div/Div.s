
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/Div/Div.elf:     file format elf32-msp430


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
    4056:	3a 40 34 40 	mov	#16436,	r10	;#0x4034
    405a:	8a 12       	call	r10		;
    405c:	06 4c       	mov	r12,	r6	;
    405e:	07 4d       	mov	r13,	r7	;
    4060:	8a 12       	call	r10		;
    4062:	0e 4c       	mov	r12,	r14	;
    4064:	0f 4d       	mov	r13,	r15	;
    4066:	0c 46       	mov	r6,	r12	;
    4068:	0d 47       	mov	r7,	r13	;
    406a:	b0 12 04 41 	call	#16644		;#0x4104
    406e:	b0 12 3e 40 	call	#16446		;#0x403e
    4072:	4c 43       	clr.b	r12		;
    4074:	4d 43       	clr.b	r13		;
    4076:	36 41       	pop	r6		;
    4078:	37 41       	pop	r7		;
    407a:	3a 41       	pop	r10		;
    407c:	30 41       	ret			

0000407e <udivmodsi4>:
    407e:	0a 12       	push	r10		;

00004080 <.LCFI0>:
    4080:	09 12       	push	r9		;

00004082 <.LCFI1>:
    4082:	08 12       	push	r8		;

00004084 <.LCFI2>:
    4084:	07 12       	push	r7		;

00004086 <.LCFI3>:
    4086:	06 12       	push	r6		;

00004088 <.LCFI4>:
    4088:	0a 4c       	mov	r12,	r10	;
    408a:	0b 4d       	mov	r13,	r11	;

0000408c <.LVL1>:
    408c:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00004090 <.LVL2>:
    4090:	58 43       	mov.b	#1,	r8	;r3 As==01
    4092:	49 43       	clr.b	r9		;

00004094 <.L2>:
    4094:	0f 9b       	cmp	r11,	r15	;
    4096:	04 28       	jnc	$+10     	;abs 0x40a0
    4098:	0b 9f       	cmp	r15,	r11	;
    409a:	07 20       	jnz	$+16     	;abs 0x40aa
    409c:	0e 9a       	cmp	r10,	r14	;
    409e:	05 2c       	jc	$+12     	;abs 0x40aa

000040a0 <.L15>:
    40a0:	3c 53       	add	#-1,	r12	;r3 As==11

000040a2 <.Loc.38.1>:
    40a2:	0c 93       	cmp	#0,	r12	;r3 As==00
    40a4:	2c 24       	jz	$+90     	;abs 0x40fe

000040a6 <.Loc.38.1>:
    40a6:	0f 93       	cmp	#0,	r15	;r3 As==00
    40a8:	0c 34       	jge	$+26     	;abs 0x40c2

000040aa <.L13>:
    40aa:	4c 43       	clr.b	r12		;
    40ac:	4d 43       	clr.b	r13		;

000040ae <.L8>:
    40ae:	07 48       	mov	r8,	r7	;
    40b0:	07 d9       	bis	r9,	r7	;
    40b2:	07 93       	cmp	#0,	r7	;r3 As==00
    40b4:	13 20       	jnz	$+40     	;abs 0x40dc

000040b6 <.L5>:
    40b6:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    40ba:	02 24       	jz	$+6      	;abs 0x40c0
    40bc:	0c 4a       	mov	r10,	r12	;
    40be:	0d 4b       	mov	r11,	r13	;

000040c0 <.L1>:
    40c0:	b3 3f       	jmp	$-152    	;abs 0x4028

000040c2 <.L6>:
    40c2:	06 4e       	mov	r14,	r6	;
    40c4:	07 4f       	mov	r15,	r7	;
    40c6:	06 5e       	add	r14,	r6	;
    40c8:	07 6f       	addc	r15,	r7	;
    40ca:	0e 46       	mov	r6,	r14	;

000040cc <.LVL7>:
    40cc:	0f 47       	mov	r7,	r15	;

000040ce <.LVL8>:
    40ce:	06 48       	mov	r8,	r6	;
    40d0:	07 49       	mov	r9,	r7	;
    40d2:	06 58       	add	r8,	r6	;
    40d4:	07 69       	addc	r9,	r7	;
    40d6:	08 46       	mov	r6,	r8	;

000040d8 <.LVL9>:
    40d8:	09 47       	mov	r7,	r9	;

000040da <.LVL10>:
    40da:	dc 3f       	jmp	$-70     	;abs 0x4094

000040dc <.L11>:
    40dc:	0b 9f       	cmp	r15,	r11	;
    40de:	08 28       	jnc	$+18     	;abs 0x40f0
    40e0:	0f 9b       	cmp	r11,	r15	;
    40e2:	02 20       	jnz	$+6      	;abs 0x40e8
    40e4:	0a 9e       	cmp	r14,	r10	;
    40e6:	04 28       	jnc	$+10     	;abs 0x40f0

000040e8 <.L16>:
    40e8:	0a 8e       	sub	r14,	r10	;
    40ea:	0b 7f       	subc	r15,	r11	;

000040ec <.Loc.48.1>:
    40ec:	0c d8       	bis	r8,	r12	;

000040ee <.LVL13>:
    40ee:	0d d9       	bis	r9,	r13	;

000040f0 <.L9>:
    40f0:	12 c3       	clrc			
    40f2:	09 10       	rrc	r9		;
    40f4:	08 10       	rrc	r8		;

000040f6 <.Loc.51.1>:
    40f6:	12 c3       	clrc			
    40f8:	0f 10       	rrc	r15		;
    40fa:	0e 10       	rrc	r14		;
    40fc:	d8 3f       	jmp	$-78     	;abs 0x40ae

000040fe <.L14>:
    40fe:	4c 43       	clr.b	r12		;
    4100:	4d 43       	clr.b	r13		;
    4102:	d9 3f       	jmp	$-76     	;abs 0x40b6

00004104 <__mspabi_divli>:
    4104:	0a 12       	push	r10		;

00004106 <.LCFI6>:
    4106:	09 12       	push	r9		;

00004108 <.LCFI7>:
    4108:	08 12       	push	r8		;

0000410a <.LCFI8>:
    410a:	21 83       	decd	r1		;

0000410c <L0^A>:
    410c:	4a 43       	clr.b	r10		;

0000410e <.Loc.64.1>:
    410e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4110:	07 34       	jge	$+16     	;abs 0x4120

00004112 <.Loc.66.1>:
    4112:	48 43       	clr.b	r8		;
    4114:	49 43       	clr.b	r9		;
    4116:	08 8c       	sub	r12,	r8	;
    4118:	09 7d       	subc	r13,	r9	;
    411a:	0c 48       	mov	r8,	r12	;

0000411c <.LVL20>:
    411c:	0d 49       	mov	r9,	r13	;

0000411e <.LVL21>:
    411e:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004120 <.L21>:
    4120:	0f 93       	cmp	#0,	r15	;r3 As==00
    4122:	07 34       	jge	$+16     	;abs 0x4132

00004124 <.Loc.72.1>:
    4124:	48 43       	clr.b	r8		;
    4126:	49 43       	clr.b	r9		;
    4128:	08 8e       	sub	r14,	r8	;
    412a:	09 7f       	subc	r15,	r9	;
    412c:	0e 48       	mov	r8,	r14	;

0000412e <.LVL23>:
    412e:	0f 49       	mov	r9,	r15	;

00004130 <.LVL24>:
    4130:	1a e3       	xor	#1,	r10	;r3 As==01

00004132 <.L23>:
    4132:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4136:	b0 12 7e 40 	call	#16510		;#0x407e

0000413a <.LVL26>:
    413a:	0a 93       	cmp	#0,	r10	;r3 As==00
    413c:	06 24       	jz	$+14     	;abs 0x414a

0000413e <.LVL27>:
    413e:	49 43       	clr.b	r9		;
    4140:	4a 43       	clr.b	r10		;
    4142:	09 8c       	sub	r12,	r9	;
    4144:	0a 7d       	subc	r13,	r10	;
    4146:	0c 49       	mov	r9,	r12	;

00004148 <.LVL28>:
    4148:	0d 4a       	mov	r10,	r13	;

0000414a <.L20>:
    414a:	21 53       	incd	r1		;

0000414c <.LCFI10>:
    414c:	6f 3f       	jmp	$-288    	;abs 0x402c
