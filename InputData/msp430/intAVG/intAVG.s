Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 68 40 	call	#16488		;#0x4068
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
    402e:	0a 12       	push	r10		;
    4030:	07 12       	push	r7		;
    4032:	06 12       	push	r6		;
    4034:	4a 43       	clr.b	r10		;
    4036:	46 43       	clr.b	r6		;
    4038:	47 43       	clr.b	r7		;

0000403a <.L2>:
    403a:	b0 12 70 40 	call	#16496		;#0x4070
    403e:	06 5c       	add	r12,	r6	;
    4040:	07 6d       	addc	r13,	r7	;
    4042:	1a 53       	inc	r10		;
    4044:	3a 90 0a 00 	cmp	#10,	r10	;#0x000a
    4048:	f8 23       	jnz	$-14     	;abs 0x403a
    404a:	7e 40 0a 00 	mov.b	#10,	r14	;#0x000a
    404e:	4f 43       	clr.b	r15		;
    4050:	0c 46       	mov	r6,	r12	;
    4052:	0d 47       	mov	r7,	r13	;
    4054:	b0 12 0a 41 	call	#16650		;#0x410a
    4058:	b0 12 7a 40 	call	#16506		;#0x407a
    405c:	4c 43       	clr.b	r12		;
    405e:	4d 43       	clr.b	r13		;
    4060:	36 41       	pop	r6		;
    4062:	37 41       	pop	r7		;
    4064:	3a 41       	pop	r10		;
    4066:	30 41       	ret			

00004068 <main>:
    4068:	b0 12 2e 40 	call	#16430		;#0x402e
    406c:	4c 43       	clr.b	r12		;
    406e:	30 41       	ret			

00004070 <getchar_uart>:
    4070:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4074:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4078:	30 41       	ret			

0000407a <putchar_uart>:
    407a:	82 4c 06 00 	mov	r12,	&0x0006	;
    407e:	82 4d 08 00 	mov	r13,	&0x0008	;
    4082:	30 41       	ret			

00004084 <udivmodsi4>:
    4084:	0a 12       	push	r10		;

00004086 <.LCFI0>:
    4086:	09 12       	push	r9		;

00004088 <.LCFI1>:
    4088:	08 12       	push	r8		;

0000408a <.LCFI2>:
    408a:	07 12       	push	r7		;

0000408c <.LCFI3>:
    408c:	06 12       	push	r6		;

0000408e <.LCFI4>:
    408e:	0a 4c       	mov	r12,	r10	;
    4090:	0b 4d       	mov	r13,	r11	;

00004092 <.LVL1>:
    4092:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

00004096 <.LVL2>:
    4096:	58 43       	mov.b	#1,	r8	;r3 As==01
    4098:	49 43       	clr.b	r9		;

0000409a <.L2>:
    409a:	0f 9b       	cmp	r11,	r15	;
    409c:	04 28       	jnc	$+10     	;abs 0x40a6
    409e:	0b 9f       	cmp	r15,	r11	;
    40a0:	07 20       	jnz	$+16     	;abs 0x40b0
    40a2:	0e 9a       	cmp	r10,	r14	;
    40a4:	05 2c       	jc	$+12     	;abs 0x40b0

000040a6 <.L15>:
    40a6:	3c 53       	add	#-1,	r12	;r3 As==11

000040a8 <.Loc.38.1>:
    40a8:	0c 93       	cmp	#0,	r12	;r3 As==00
    40aa:	2c 24       	jz	$+90     	;abs 0x4104

000040ac <.Loc.38.1>:
    40ac:	0f 93       	cmp	#0,	r15	;r3 As==00
    40ae:	0c 34       	jge	$+26     	;abs 0x40c8

000040b0 <.L13>:
    40b0:	4c 43       	clr.b	r12		;
    40b2:	4d 43       	clr.b	r13		;

000040b4 <.L8>:
    40b4:	07 48       	mov	r8,	r7	;
    40b6:	07 d9       	bis	r9,	r7	;
    40b8:	07 93       	cmp	#0,	r7	;r3 As==00
    40ba:	13 20       	jnz	$+40     	;abs 0x40e2

000040bc <.L5>:
    40bc:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    40c0:	02 24       	jz	$+6      	;abs 0x40c6
    40c2:	0c 4a       	mov	r10,	r12	;
    40c4:	0d 4b       	mov	r11,	r13	;

000040c6 <.L1>:
    40c6:	ad 3f       	jmp	$-164    	;abs 0x4022

000040c8 <.L6>:
    40c8:	06 4e       	mov	r14,	r6	;
    40ca:	07 4f       	mov	r15,	r7	;
    40cc:	06 5e       	add	r14,	r6	;
    40ce:	07 6f       	addc	r15,	r7	;
    40d0:	0e 46       	mov	r6,	r14	;

000040d2 <.LVL7>:
    40d2:	0f 47       	mov	r7,	r15	;

000040d4 <.LVL8>:
    40d4:	06 48       	mov	r8,	r6	;
    40d6:	07 49       	mov	r9,	r7	;
    40d8:	06 58       	add	r8,	r6	;
    40da:	07 69       	addc	r9,	r7	;
    40dc:	08 46       	mov	r6,	r8	;

000040de <.LVL9>:
    40de:	09 47       	mov	r7,	r9	;

000040e0 <.LVL10>:
    40e0:	dc 3f       	jmp	$-70     	;abs 0x409a

000040e2 <.L11>:
    40e2:	0b 9f       	cmp	r15,	r11	;
    40e4:	08 28       	jnc	$+18     	;abs 0x40f6
    40e6:	0f 9b       	cmp	r11,	r15	;
    40e8:	02 20       	jnz	$+6      	;abs 0x40ee
    40ea:	0a 9e       	cmp	r14,	r10	;
    40ec:	04 28       	jnc	$+10     	;abs 0x40f6

000040ee <.L16>:
    40ee:	0a 8e       	sub	r14,	r10	;
    40f0:	0b 7f       	subc	r15,	r11	;

000040f2 <.Loc.48.1>:
    40f2:	0c d8       	bis	r8,	r12	;

000040f4 <.LVL13>:
    40f4:	0d d9       	bis	r9,	r13	;

000040f6 <.L9>:
    40f6:	12 c3       	clrc			
    40f8:	09 10       	rrc	r9		;
    40fa:	08 10       	rrc	r8		;

000040fc <.Loc.51.1>:
    40fc:	12 c3       	clrc			
    40fe:	0f 10       	rrc	r15		;
    4100:	0e 10       	rrc	r14		;
    4102:	d8 3f       	jmp	$-78     	;abs 0x40b4

00004104 <.L14>:
    4104:	4c 43       	clr.b	r12		;
    4106:	4d 43       	clr.b	r13		;
    4108:	d9 3f       	jmp	$-76     	;abs 0x40bc

0000410a <__mspabi_divli>:
    410a:	0a 12       	push	r10		;

0000410c <.LCFI6>:
    410c:	09 12       	push	r9		;

0000410e <.LCFI7>:
    410e:	08 12       	push	r8		;

00004110 <.LCFI8>:
    4110:	21 83       	decd	r1		;

00004112 <L0^A>:
    4112:	4a 43       	clr.b	r10		;

00004114 <.Loc.64.1>:
    4114:	0d 93       	cmp	#0,	r13	;r3 As==00
    4116:	07 34       	jge	$+16     	;abs 0x4126

00004118 <.Loc.66.1>:
    4118:	48 43       	clr.b	r8		;
    411a:	49 43       	clr.b	r9		;
    411c:	08 8c       	sub	r12,	r8	;
    411e:	09 7d       	subc	r13,	r9	;
    4120:	0c 48       	mov	r8,	r12	;

00004122 <.LVL20>:
    4122:	0d 49       	mov	r9,	r13	;

00004124 <.LVL21>:
    4124:	5a 43       	mov.b	#1,	r10	;r3 As==01

00004126 <.L21>:
    4126:	0f 93       	cmp	#0,	r15	;r3 As==00
    4128:	07 34       	jge	$+16     	;abs 0x4138

0000412a <.Loc.72.1>:
    412a:	48 43       	clr.b	r8		;
    412c:	49 43       	clr.b	r9		;
    412e:	08 8e       	sub	r14,	r8	;
    4130:	09 7f       	subc	r15,	r9	;
    4132:	0e 48       	mov	r8,	r14	;

00004134 <.LVL23>:
    4134:	0f 49       	mov	r9,	r15	;

00004136 <.LVL24>:
    4136:	1a e3       	xor	#1,	r10	;r3 As==01

00004138 <.L23>:
    4138:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    413c:	b0 12 84 40 	call	#16516		;#0x4084

00004140 <.LVL26>:
    4140:	0a 93       	cmp	#0,	r10	;r3 As==00
    4142:	06 24       	jz	$+14     	;abs 0x4150

00004144 <.LVL27>:
    4144:	49 43       	clr.b	r9		;
    4146:	4a 43       	clr.b	r10		;
    4148:	09 8c       	sub	r12,	r9	;
    414a:	0a 7d       	subc	r13,	r10	;
    414c:	0c 49       	mov	r9,	r12	;

0000414e <.LVL28>:
    414e:	0d 4a       	mov	r10,	r13	;

00004150 <.L20>:
    4150:	21 53       	incd	r1		;

00004152 <.LCFI10>:
    4152:	69 3f       	jmp	$-300    	;abs 0x4026

