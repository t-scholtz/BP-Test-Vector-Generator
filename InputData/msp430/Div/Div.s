Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 58 40 	call	#16472		;#0x4058
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <__mspabi_func_epilog_7>:
    401e:	34 41       	pop	r4		;

00004020 <__mspabi_func_epilog_6>:
    4020:	35 41       	pop	r5		;

00004022 <__mspabi_func_epilog_5>:
    4022:	36 41       	pop	r6		;

00004024 <__mspabi_func_epilog_4>:
    4024:	37 41       	pop	r7		;

00004026 <__mspabi_func_epilog_3>:
    4026:	38 41       	pop	r8		;

00004028 <__mspabi_func_epilog_2>:
    4028:	39 41       	pop	r9		;

0000402a <__mspabi_func_epilog_1>:
    402a:	3a 41       	pop	r10		;
    402c:	30 41       	ret			

0000402e <benchmark_main>:
    402e:	07 12       	push	r7		;
    4030:	06 12       	push	r6		;
    4032:	b0 12 60 40 	call	#16480		;#0x4060
    4036:	06 4c       	mov	r12,	r6	;
    4038:	07 4d       	mov	r13,	r7	;
    403a:	b0 12 60 40 	call	#16480		;#0x4060
    403e:	0e 4c       	mov	r12,	r14	;
    4040:	0f 4d       	mov	r13,	r15	;
    4042:	0c 46       	mov	r6,	r12	;
    4044:	0d 47       	mov	r7,	r13	;
    4046:	b0 12 fa 40 	call	#16634		;#0x40fa
    404a:	b0 12 6a 40 	call	#16490		;#0x406a
    404e:	4c 43       	clr.b	r12		;
    4050:	4d 43       	clr.b	r13		;
    4052:	36 41       	pop	r6		;
    4054:	37 41       	pop	r7		;
    4056:	30 41       	ret			

00004058 <main>:
    4058:	b0 12 2e 40 	call	#16430		;#0x402e
    405c:	4c 43       	clr.b	r12		;
    405e:	30 41       	ret			

00004060 <getchar_uart>:
    4060:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4064:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4068:	30 41       	ret			

0000406a <putchar_uart>:
    406a:	82 4c 06 00 	mov	r12,	&0x0006	;
    406e:	82 4d 08 00 	mov	r13,	&0x0008	;
    4072:	30 41       	ret			

00004074 <udivmodsi4>:
    4074:	0a 12       	push	r10		;

00004076 <.LCFI0>:
    4076:	09 12       	push	r9		;

00004078 <.LCFI1>:
    4078:	08 12       	push	r8		;

0000407a <.LCFI2>:
    407a:	07 12       	push	r7		;

0000407c <.LCFI3>:
    407c:	06 12       	push	r6		;

0000407e <.LCFI4>:
    407e:	0a 4c       	mov	r12,	r10	;
    4080:	0b 4d       	mov	r13,	r11	;

00004082 <.LVL1>:
    4082:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00004086 <.LVL2>:
    4086:	58 43       	mov.b	#1,	r8	;r3 As==01
    4088:	49 43       	clr.b	r9		;

0000408a <.L2>:
    408a:	0f 9b       	cmp	r11,	r15	;
    408c:	04 28       	jnc	$+10     	;abs 0x4096
    408e:	0b 9f       	cmp	r15,	r11	;
    4090:	07 20       	jnz	$+16     	;abs 0x40a0
    4092:	0e 9a       	cmp	r10,	r14	;
    4094:	05 2c       	jc	$+12     	;abs 0x40a0

00004096 <.L15>:
    4096:	3c 53       	add	#-1,	r12	;r3 As==11

00004098 <.Loc.38.1>:
    4098:	0c 93       	cmp	#0,	r12	;r3 As==00
    409a:	2c 24       	jz	$+90     	;abs 0x40f4

0000409c <.Loc.38.1>:
    409c:	0f 93       	cmp	#0,	r15	;r3 As==00
    409e:	0c 34       	jge	$+26     	;abs 0x40b8

000040a0 <.L13>:
    40a0:	4c 43       	clr.b	r12		;
    40a2:	4d 43       	clr.b	r13		;

000040a4 <.L8>:
    40a4:	07 48       	mov	r8,	r7	;
    40a6:	07 d9       	bis	r9,	r7	;
    40a8:	07 93       	cmp	#0,	r7	;r3 As==00
    40aa:	13 20       	jnz	$+40     	;abs 0x40d2

000040ac <.L5>:
    40ac:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    40b0:	02 24       	jz	$+6      	;abs 0x40b6
    40b2:	0c 4a       	mov	r10,	r12	;
    40b4:	0d 4b       	mov	r11,	r13	;

000040b6 <.L1>:
    40b6:	b5 3f       	jmp	$-148    	;abs 0x4022

000040b8 <.L6>:
    40b8:	06 4e       	mov	r14,	r6	;
    40ba:	07 4f       	mov	r15,	r7	;
    40bc:	06 5e       	add	r14,	r6	;
    40be:	07 6f       	addc	r15,	r7	;
    40c0:	0e 46       	mov	r6,	r14	;

000040c2 <.LVL7>:
    40c2:	0f 47       	mov	r7,	r15	;

000040c4 <.LVL8>:
    40c4:	06 48       	mov	r8,	r6	;
    40c6:	07 49       	mov	r9,	r7	;
    40c8:	06 58       	add	r8,	r6	;
    40ca:	07 69       	addc	r9,	r7	;
    40cc:	08 46       	mov	r6,	r8	;

000040ce <.LVL9>:
    40ce:	09 47       	mov	r7,	r9	;

000040d0 <.LVL10>:
    40d0:	dc 3f       	jmp	$-70     	;abs 0x408a

000040d2 <.L11>:
    40d2:	0b 9f       	cmp	r15,	r11	;
    40d4:	08 28       	jnc	$+18     	;abs 0x40e6
    40d6:	0f 9b       	cmp	r11,	r15	;
    40d8:	02 20       	jnz	$+6      	;abs 0x40de
    40da:	0a 9e       	cmp	r14,	r10	;
    40dc:	04 28       	jnc	$+10     	;abs 0x40e6

000040de <.L16>:
    40de:	0a 8e       	sub	r14,	r10	;
    40e0:	0b 7f       	subc	r15,	r11	;

000040e2 <.Loc.48.1>:
    40e2:	0c d8       	bis	r8,	r12	;

000040e4 <.LVL13>:
    40e4:	0d d9       	bis	r9,	r13	;

000040e6 <.L9>:
    40e6:	12 c3       	clrc			
    40e8:	09 10       	rrc	r9		;
    40ea:	08 10       	rrc	r8		;

000040ec <.Loc.51.1>:
    40ec:	12 c3       	clrc			
    40ee:	0f 10       	rrc	r15		;
    40f0:	0e 10       	rrc	r14		;
    40f2:	d8 3f       	jmp	$-78     	;abs 0x40a4

000040f4 <.L14>:
    40f4:	4c 43       	clr.b	r12		;
    40f6:	4d 43       	clr.b	r13		;
    40f8:	d9 3f       	jmp	$-76     	;abs 0x40ac

000040fa <__mspabi_divli>:
    40fa:	0a 12       	push	r10		;

000040fc <.LCFI6>:
    40fc:	09 12       	push	r9		;

000040fe <.LCFI7>:
    40fe:	08 12       	push	r8		;

00004100 <.LCFI8>:
    4100:	21 83       	decd	r1		;

00004102 <L0^A>:
    4102:	4a 43       	clr.b	r10		;

00004104 <.Loc.64.1>:
    4104:	0d 93       	cmp	#0,	r13	;r3 As==00
    4106:	07 34       	jge	$+16     	;abs 0x4116

00004108 <.Loc.66.1>:
    4108:	48 43       	clr.b	r8		;
    410a:	49 43       	clr.b	r9		;
    410c:	08 8c       	sub	r12,	r8	;
    410e:	09 7d       	subc	r13,	r9	;
    4110:	0c 48       	mov	r8,	r12	;

00004112 <.LVL20>:
    4112:	0d 49       	mov	r9,	r13	;

00004114 <.LVL21>:
    4114:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004116 <.L21>:
    4116:	0f 93       	cmp	#0,	r15	;r3 As==00
    4118:	07 34       	jge	$+16     	;abs 0x4128

0000411a <.Loc.72.1>:
    411a:	48 43       	clr.b	r8		;
    411c:	49 43       	clr.b	r9		;
    411e:	08 8e       	sub	r14,	r8	;
    4120:	09 7f       	subc	r15,	r9	;
    4122:	0e 48       	mov	r8,	r14	;

00004124 <.LVL23>:
    4124:	0f 49       	mov	r9,	r15	;

00004126 <.LVL24>:
    4126:	1a e3       	xor	#1,	r10	;r3 As==01

00004128 <.L23>:
    4128:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    412c:	b0 12 74 40 	call	#16500		;#0x4074

00004130 <.LVL26>:
    4130:	0a 93       	cmp	#0,	r10	;r3 As==00
    4132:	06 24       	jz	$+14     	;abs 0x4140

00004134 <.LVL27>:
    4134:	49 43       	clr.b	r9		;
    4136:	4a 43       	clr.b	r10		;
    4138:	09 8c       	sub	r12,	r9	;
    413a:	0a 7d       	subc	r13,	r10	;
    413c:	0c 49       	mov	r9,	r12	;

0000413e <.LVL28>:
    413e:	0d 4a       	mov	r10,	r13	;

00004140 <.L20>:
    4140:	21 53       	incd	r1		;

00004142 <.LCFI10>:
    4142:	71 3f       	jmp	$-284    	;abs 0x4026

