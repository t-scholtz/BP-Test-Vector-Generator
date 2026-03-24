Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 5c 40 	call	#16476		;#0x405c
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
    4034:	3a 40 64 40 	mov	#16484,	r10	;#0x4064
    4038:	8a 12       	call	r10		;
    403a:	06 4c       	mov	r12,	r6	;
    403c:	07 4d       	mov	r13,	r7	;
    403e:	8a 12       	call	r10		;
    4040:	0e 4c       	mov	r12,	r14	;
    4042:	0f 4d       	mov	r13,	r15	;
    4044:	0c 46       	mov	r6,	r12	;
    4046:	0d 47       	mov	r7,	r13	;
    4048:	b0 12 fe 40 	call	#16638		;#0x40fe
    404c:	b0 12 6e 40 	call	#16494		;#0x406e
    4050:	4c 43       	clr.b	r12		;
    4052:	4d 43       	clr.b	r13		;
    4054:	36 41       	pop	r6		;
    4056:	37 41       	pop	r7		;
    4058:	3a 41       	pop	r10		;
    405a:	30 41       	ret			

0000405c <main>:
    405c:	b0 12 2e 40 	call	#16430		;#0x402e
    4060:	4c 43       	clr.b	r12		;
    4062:	30 41       	ret			

00004064 <getchar_uart>:
    4064:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4068:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    406c:	30 41       	ret			

0000406e <putchar_uart>:
    406e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4072:	82 4d 08 00 	mov	r13,	&0x0008	;
    4076:	30 41       	ret			

00004078 <udivmodsi4>:
    4078:	0a 12       	push	r10		;

0000407a <.LCFI0>:
    407a:	09 12       	push	r9		;

0000407c <.LCFI1>:
    407c:	08 12       	push	r8		;

0000407e <.LCFI2>:
    407e:	07 12       	push	r7		;

00004080 <.LCFI3>:
    4080:	06 12       	push	r6		;

00004082 <.LCFI4>:
    4082:	0a 4c       	mov	r12,	r10	;
    4084:	0b 4d       	mov	r13,	r11	;

00004086 <.LVL1>:
    4086:	7c 40 21 00 	mov.b	#33,	r12	;#0x0021

0000408a <.LVL2>:
    408a:	58 43       	mov.b	#1,	r8	;r3 As==01
    408c:	49 43       	clr.b	r9		;

0000408e <.L2>:
    408e:	0f 9b       	cmp	r11,	r15	;
    4090:	04 28       	jnc	$+10     	;abs 0x409a
    4092:	0b 9f       	cmp	r15,	r11	;
    4094:	07 20       	jnz	$+16     	;abs 0x40a4
    4096:	0e 9a       	cmp	r10,	r14	;
    4098:	05 2c       	jc	$+12     	;abs 0x40a4

0000409a <.L15>:
    409a:	3c 53       	add	#-1,	r12	;r3 As==11

0000409c <.Loc.38.1>:
    409c:	0c 93       	cmp	#0,	r12	;r3 As==00
    409e:	2c 24       	jz	$+90     	;abs 0x40f8

000040a0 <.Loc.38.1>:
    40a0:	0f 93       	cmp	#0,	r15	;r3 As==00
    40a2:	0c 34       	jge	$+26     	;abs 0x40bc

000040a4 <.L13>:
    40a4:	4c 43       	clr.b	r12		;
    40a6:	4d 43       	clr.b	r13		;

000040a8 <.L8>:
    40a8:	07 48       	mov	r8,	r7	;
    40aa:	07 d9       	bis	r9,	r7	;
    40ac:	07 93       	cmp	#0,	r7	;r3 As==00
    40ae:	13 20       	jnz	$+40     	;abs 0x40d6

000040b0 <.L5>:
    40b0:	81 93 0c 00 	cmp	#0,	12(r1)	;r3 As==00, 0x000c
    40b4:	02 24       	jz	$+6      	;abs 0x40ba
    40b6:	0c 4a       	mov	r10,	r12	;
    40b8:	0d 4b       	mov	r11,	r13	;

000040ba <.L1>:
    40ba:	b3 3f       	jmp	$-152    	;abs 0x4022

000040bc <.L6>:
    40bc:	06 4e       	mov	r14,	r6	;
    40be:	07 4f       	mov	r15,	r7	;
    40c0:	06 5e       	add	r14,	r6	;
    40c2:	07 6f       	addc	r15,	r7	;
    40c4:	0e 46       	mov	r6,	r14	;

000040c6 <.LVL7>:
    40c6:	0f 47       	mov	r7,	r15	;

000040c8 <.LVL8>:
    40c8:	06 48       	mov	r8,	r6	;
    40ca:	07 49       	mov	r9,	r7	;
    40cc:	06 58       	add	r8,	r6	;
    40ce:	07 69       	addc	r9,	r7	;
    40d0:	08 46       	mov	r6,	r8	;

000040d2 <.LVL9>:
    40d2:	09 47       	mov	r7,	r9	;

000040d4 <.LVL10>:
    40d4:	dc 3f       	jmp	$-70     	;abs 0x408e

000040d6 <.L11>:
    40d6:	0b 9f       	cmp	r15,	r11	;
    40d8:	08 28       	jnc	$+18     	;abs 0x40ea
    40da:	0f 9b       	cmp	r11,	r15	;
    40dc:	02 20       	jnz	$+6      	;abs 0x40e2
    40de:	0a 9e       	cmp	r14,	r10	;
    40e0:	04 28       	jnc	$+10     	;abs 0x40ea

000040e2 <.L16>:
    40e2:	0a 8e       	sub	r14,	r10	;
    40e4:	0b 7f       	subc	r15,	r11	;

000040e6 <.Loc.48.1>:
    40e6:	0c d8       	bis	r8,	r12	;

000040e8 <.LVL13>:
    40e8:	0d d9       	bis	r9,	r13	;

000040ea <.L9>:
    40ea:	12 c3       	clrc			
    40ec:	09 10       	rrc	r9		;
    40ee:	08 10       	rrc	r8		;

000040f0 <.Loc.51.1>:
    40f0:	12 c3       	clrc			
    40f2:	0f 10       	rrc	r15		;
    40f4:	0e 10       	rrc	r14		;
    40f6:	d8 3f       	jmp	$-78     	;abs 0x40a8

000040f8 <.L14>:
    40f8:	4c 43       	clr.b	r12		;
    40fa:	4d 43       	clr.b	r13		;
    40fc:	d9 3f       	jmp	$-76     	;abs 0x40b0

000040fe <__mspabi_divli>:
    40fe:	0a 12       	push	r10		;

00004100 <.LCFI6>:
    4100:	09 12       	push	r9		;

00004102 <.LCFI7>:
    4102:	08 12       	push	r8		;

00004104 <.LCFI8>:
    4104:	21 83       	decd	r1		;

00004106 <L0^A>:
    4106:	4a 43       	clr.b	r10		;

00004108 <.Loc.64.1>:
    4108:	0d 93       	cmp	#0,	r13	;r3 As==00
    410a:	07 34       	jge	$+16     	;abs 0x411a

0000410c <.Loc.66.1>:
    410c:	48 43       	clr.b	r8		;
    410e:	49 43       	clr.b	r9		;
    4110:	08 8c       	sub	r12,	r8	;
    4112:	09 7d       	subc	r13,	r9	;
    4114:	0c 48       	mov	r8,	r12	;

00004116 <.LVL20>:
    4116:	0d 49       	mov	r9,	r13	;

00004118 <.LVL21>:
    4118:	5a 43       	mov.b	#1,	r10	;r3 As==01

0000411a <.L21>:
    411a:	0f 93       	cmp	#0,	r15	;r3 As==00
    411c:	07 34       	jge	$+16     	;abs 0x412c

0000411e <.Loc.72.1>:
    411e:	48 43       	clr.b	r8		;
    4120:	49 43       	clr.b	r9		;
    4122:	08 8e       	sub	r14,	r8	;
    4124:	09 7f       	subc	r15,	r9	;
    4126:	0e 48       	mov	r8,	r14	;

00004128 <.LVL23>:
    4128:	0f 49       	mov	r9,	r15	;

0000412a <.LVL24>:
    412a:	1a e3       	xor	#1,	r10	;r3 As==01

0000412c <.L23>:
    412c:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    4130:	b0 12 78 40 	call	#16504		;#0x4078

00004134 <.LVL26>:
    4134:	0a 93       	cmp	#0,	r10	;r3 As==00
    4136:	06 24       	jz	$+14     	;abs 0x4144

00004138 <.LVL27>:
    4138:	49 43       	clr.b	r9		;
    413a:	4a 43       	clr.b	r10		;
    413c:	09 8c       	sub	r12,	r9	;
    413e:	0a 7d       	subc	r13,	r10	;
    4140:	0c 49       	mov	r9,	r12	;

00004142 <.LVL28>:
    4142:	0d 4a       	mov	r10,	r13	;

00004144 <.L20>:
    4144:	21 53       	incd	r1		;

00004146 <.LCFI10>:
    4146:	6f 3f       	jmp	$-288    	;abs 0x4026

