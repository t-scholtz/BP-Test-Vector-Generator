Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 5e 40 	call	#16478		;#0x405e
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

00004034 <benchmark_main>:
    4034:	07 12       	push	r7		;
    4036:	06 12       	push	r6		;
    4038:	b0 12 66 40 	call	#16486		;#0x4066
    403c:	06 4c       	mov	r12,	r6	;
    403e:	07 4d       	mov	r13,	r7	;
    4040:	b0 12 66 40 	call	#16486		;#0x4066
    4044:	0e 4c       	mov	r12,	r14	;
    4046:	0f 4d       	mov	r13,	r15	;
    4048:	0c 46       	mov	r6,	r12	;
    404a:	0d 47       	mov	r7,	r13	;
    404c:	b0 12 00 41 	call	#16640		;#0x4100
    4050:	b0 12 70 40 	call	#16496		;#0x4070
    4054:	4c 43       	clr.b	r12		;
    4056:	4d 43       	clr.b	r13		;
    4058:	36 41       	pop	r6		;
    405a:	37 41       	pop	r7		;
    405c:	30 41       	ret			

0000405e <main>:
    405e:	b0 12 34 40 	call	#16436		;#0x4034
    4062:	4c 43       	clr.b	r12		;
    4064:	30 41       	ret			

00004066 <getchar_uart>:
    4066:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    406a:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    406e:	30 41       	ret			

00004070 <putchar_uart>:
    4070:	82 4c 06 00 	mov	r12,	&0x0006	;
    4074:	82 4d 08 00 	mov	r13,	&0x0008	;
    4078:	30 41       	ret			

0000407a <udivmodsi4>:
    407a:	0a 12       	push	r10		;

0000407c <.LCFI0>:
    407c:	09 12       	push	r9		;

0000407e <.LCFI1>:
    407e:	08 12       	push	r8		;

00004080 <.LCFI2>:
    4080:	07 12       	push	r7		;

00004082 <.LCFI3>:
    4082:	06 12       	push	r6		;

00004084 <.LCFI4>:
    4084:	0a 4c       	mov	r12,	r10	;
    4086:	0b 4d       	mov	r13,	r11	;

00004088 <.LVL1>:
    4088:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000408c <.LVL2>:
    408c:	58 43       	mov.b	#1,	r8	;r3 As==01
    408e:	49 43       	clr.b	r9		;

00004090 <.L2>:
    4090:	0f 9b       	cmp	r11,	r15	;
    4092:	04 28       	jnc	$+10     	;abs 0x409c
    4094:	0b 9f       	cmp	r15,	r11	;
    4096:	07 20       	jnz	$+16     	;abs 0x40a6
    4098:	0e 9a       	cmp	r10,	r14	;
    409a:	05 2c       	jc	$+12     	;abs 0x40a6

0000409c <.L15>:
    409c:	3c 53       	add	#-1,	r12	;r3 As==11

0000409e <.Loc.38.1>:
    409e:	0c 93       	cmp	#0,	r12	;r3 As==00
    40a0:	2c 24       	jz	$+90     	;abs 0x40fa

000040a2 <.Loc.38.1>:
    40a2:	0f 93       	cmp	#0,	r15	;r3 As==00
    40a4:	0c 34       	jge	$+26     	;abs 0x40be

000040a6 <.L13>:
    40a6:	4c 43       	clr.b	r12		;
    40a8:	4d 43       	clr.b	r13		;

000040aa <.L8>:
    40aa:	07 48       	mov	r8,	r7	;
    40ac:	07 d9       	bis	r9,	r7	;
    40ae:	07 93       	cmp	#0,	r7	;r3 As==00
    40b0:	13 20       	jnz	$+40     	;abs 0x40d8

000040b2 <.L5>:
    40b2:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    40b6:	02 24       	jz	$+6      	;abs 0x40bc
    40b8:	0c 4a       	mov	r10,	r12	;
    40ba:	0d 4b       	mov	r11,	r13	;

000040bc <.L1>:
    40bc:	b5 3f       	jmp	$-148    	;abs 0x4028

000040be <.L6>:
    40be:	06 4e       	mov	r14,	r6	;
    40c0:	07 4f       	mov	r15,	r7	;
    40c2:	06 5e       	add	r14,	r6	;
    40c4:	07 6f       	addc	r15,	r7	;
    40c6:	0e 46       	mov	r6,	r14	;

000040c8 <.LVL7>:
    40c8:	0f 47       	mov	r7,	r15	;

000040ca <.LVL8>:
    40ca:	06 48       	mov	r8,	r6	;
    40cc:	07 49       	mov	r9,	r7	;
    40ce:	06 58       	add	r8,	r6	;
    40d0:	07 69       	addc	r9,	r7	;
    40d2:	08 46       	mov	r6,	r8	;

000040d4 <.LVL9>:
    40d4:	09 47       	mov	r7,	r9	;

000040d6 <.LVL10>:
    40d6:	dc 3f       	jmp	$-70     	;abs 0x4090

000040d8 <.L11>:
    40d8:	0b 9f       	cmp	r15,	r11	;
    40da:	08 28       	jnc	$+18     	;abs 0x40ec
    40dc:	0f 9b       	cmp	r11,	r15	;
    40de:	02 20       	jnz	$+6      	;abs 0x40e4
    40e0:	0a 9e       	cmp	r14,	r10	;
    40e2:	04 28       	jnc	$+10     	;abs 0x40ec

000040e4 <.L16>:
    40e4:	0a 8e       	sub	r14,	r10	;
    40e6:	0b 7f       	subc	r15,	r11	;

000040e8 <.Loc.48.1>:
    40e8:	0c d8       	bis	r8,	r12	;

000040ea <.LVL13>:
    40ea:	0d d9       	bis	r9,	r13	;

000040ec <.L9>:
    40ec:	12 c3       	clrc			
    40ee:	09 10       	rrc	r9		;
    40f0:	08 10       	rrc	r8		;

000040f2 <.Loc.51.1>:
    40f2:	12 c3       	clrc			
    40f4:	0f 10       	rrc	r15		;
    40f6:	0e 10       	rrc	r14		;
    40f8:	d8 3f       	jmp	$-78     	;abs 0x40aa

000040fa <.L14>:
    40fa:	4c 43       	clr.b	r12		;
    40fc:	4d 43       	clr.b	r13		;
    40fe:	d9 3f       	jmp	$-76     	;abs 0x40b2

00004100 <__mspabi_divli>:
    4100:	0a 12       	push	r10		;

00004102 <.LCFI6>:
    4102:	09 12       	push	r9		;

00004104 <.LCFI7>:
    4104:	08 12       	push	r8		;

00004106 <.LCFI8>:
    4106:	21 83       	decd	r1		;

00004108 <L0^A>:
    4108:	4a 43       	clr.b	r10		;

0000410a <.Loc.64.1>:
    410a:	0d 93       	cmp	#0,	r13	;r3 As==00
    410c:	07 34       	jge	$+16     	;abs 0x411c

0000410e <.Loc.66.1>:
    410e:	48 43       	clr.b	r8		;
    4110:	49 43       	clr.b	r9		;
    4112:	08 8c       	sub	r12,	r8	;
    4114:	09 7d       	subc	r13,	r9	;
    4116:	0c 48       	mov	r8,	r12	;

00004118 <.LVL20>:
    4118:	0d 49       	mov	r9,	r13	;

0000411a <.LVL21>:
    411a:	5a 43       	mov.b	#1,	r10	;r3 As==01

0000411c <.L21>:
    411c:	0f 93       	cmp	#0,	r15	;r3 As==00
    411e:	07 34       	jge	$+16     	;abs 0x412e

00004120 <.Loc.72.1>:
    4120:	48 43       	clr.b	r8		;
    4122:	49 43       	clr.b	r9		;
    4124:	08 8e       	sub	r14,	r8	;
    4126:	09 7f       	subc	r15,	r9	;
    4128:	0e 48       	mov	r8,	r14	;

0000412a <.LVL23>:
    412a:	0f 49       	mov	r9,	r15	;

0000412c <.LVL24>:
    412c:	1a e3       	xor	#1,	r10	;r3 As==01

0000412e <.L23>:
    412e:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4132:	b0 12 7a 40 	call	#16506		;#0x407a

00004136 <.LVL26>:
    4136:	0a 93       	cmp	#0,	r10	;r3 As==00
    4138:	06 24       	jz	$+14     	;abs 0x4146

0000413a <.LVL27>:
    413a:	49 43       	clr.b	r9		;
    413c:	4a 43       	clr.b	r10		;
    413e:	09 8c       	sub	r12,	r9	;
    4140:	0a 7d       	subc	r13,	r10	;
    4142:	0c 49       	mov	r9,	r12	;

00004144 <.LVL28>:
    4144:	0d 4a       	mov	r10,	r13	;

00004146 <.L20>:
    4146:	21 53       	incd	r1		;

00004148 <.LCFI10>:
    4148:	71 3f       	jmp	$-284    	;abs 0x402c

