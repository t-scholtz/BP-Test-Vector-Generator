Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 74 41 	call	#16756		;#0x4174
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <sort_array>:
    4024:	0a 12       	push	r10		;
    4026:	08 12       	push	r8		;
    4028:	07 12       	push	r7		;
    402a:	06 12       	push	r6		;
    402c:	05 12       	push	r5		;
    402e:	04 12       	push	r4		;
    4030:	21 82       	sub	#4,	r1	;r2 As==10
    4032:	81 4c 00 00 	mov	r12,	0(r1)	;
    4036:	81 4e 02 00 	mov	r14,	2(r1)	;
    403a:	4c 43       	clr.b	r12		;
    403c:	0c 9e       	cmp	r14,	r12	;
    403e:	33 34       	jge	$+104    	;abs 0x40a6

00004040 <.L2>:
    4040:	25 41       	mov	@r1,	r5	;
    4042:	25 52       	add	#4,	r5	;r2 As==10
    4044:	56 43       	mov.b	#1,	r6	;r3 As==01
    4046:	47 43       	clr.b	r7		;

00004048 <.L11>:
    4048:	2b 45       	mov	@r5,	r11	;
    404a:	14 45 02 00 	mov	2(r5),	r4	;
    404e:	0c 45       	mov	r5,	r12	;
    4050:	4f 43       	clr.b	r15		;

00004052 <.L4>:
    4052:	08 4c       	mov	r12,	r8	;
    4054:	1a 4c fc ff 	mov	-4(r12),r10	;
    4058:	1e 4c fe ff 	mov	-2(r12),r14	;
    405c:	04 9e       	cmp	r14,	r4	;
    405e:	1e 34       	jge	$+62     	;abs 0x409c

00004060 <.L6>:
    4060:	8c 4a 00 00 	mov	r10,	0(r12)	;
    4064:	8c 4e 02 00 	mov	r14,	2(r12)	;
    4068:	1f 53       	inc	r15		;
    406a:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc
    406e:	0f 96       	cmp	r6,	r15	;
    4070:	f0 23       	jnz	$-30     	;abs 0x4052
    4072:	28 41       	mov	@r1,	r8	;

00004074 <.L5>:
    4074:	88 4b 00 00 	mov	r11,	0(r8)	;
    4078:	88 44 02 00 	mov	r4,	2(r8)	;
    407c:	16 53       	inc	r6		;
    407e:	07 63       	adc	r7		;
    4080:	25 52       	add	#4,	r5	;r2 As==10
    4082:	0d 96       	cmp	r6,	r13	;
    4084:	e1 23       	jnz	$-60     	;abs 0x4048
    4086:	81 97 02 00 	cmp	r7,	2(r1)	;
    408a:	de 23       	jnz	$-66     	;abs 0x4048

0000408c <.L1>:
    408c:	21 52       	add	#4,	r1	;r2 As==10
    408e:	34 41       	pop	r4		;
    4090:	35 41       	pop	r5		;
    4092:	36 41       	pop	r6		;
    4094:	37 41       	pop	r7		;
    4096:	38 41       	pop	r8		;
    4098:	3a 41       	pop	r10		;
    409a:	30 41       	ret			

0000409c <.L15>:
    409c:	0e 94       	cmp	r4,	r14	;
    409e:	ea 23       	jnz	$-42     	;abs 0x4074
    40a0:	0b 9a       	cmp	r10,	r11	;
    40a2:	de 2b       	jnc	$-66     	;abs 0x4060
    40a4:	e7 3f       	jmp	$-48     	;abs 0x4074

000040a6 <.L14>:
    40a6:	0e 93       	cmp	#0,	r14	;r3 As==00
    40a8:	f1 23       	jnz	$-28     	;abs 0x408c
    40aa:	5c 43       	mov.b	#1,	r12	;r3 As==01
    40ac:	0c 9d       	cmp	r13,	r12	;
    40ae:	c8 2b       	jnc	$-110    	;abs 0x4040
    40b0:	ed 3f       	jmp	$-36     	;abs 0x408c

000040b2 <benchmark_main>:
    40b2:	0a 12       	push	r10		;
    40b4:	08 12       	push	r8		;
    40b6:	07 12       	push	r7		;
    40b8:	06 12       	push	r6		;
    40ba:	05 12       	push	r5		;
    40bc:	04 12       	push	r4		;
    40be:	31 80 10 00 	sub	#16,	r1	;#0x0010
    40c2:	0a 41       	mov	r1,	r10	;
    40c4:	04 41       	mov	r1,	r4	;
    40c6:	34 50 10 00 	add	#16,	r4	;#0x0010

000040ca <.L35>:
    40ca:	b0 12 7c 41 	call	#16764		;#0x417c
    40ce:	8a 4c 00 00 	mov	r12,	0(r10)	;
    40d2:	8a 4d 02 00 	mov	r13,	2(r10)	;
    40d6:	2a 52       	add	#4,	r10	;r2 As==10
    40d8:	0a 94       	cmp	r4,	r10	;
    40da:	f7 23       	jnz	$-16     	;abs 0x40ca
    40dc:	6d 42       	mov.b	#4,	r13	;r2 As==10
    40de:	4e 43       	clr.b	r14		;
    40e0:	0c 41       	mov	r1,	r12	;
    40e2:	b0 12 24 40 	call	#16420		;#0x4024
    40e6:	b0 12 7c 41 	call	#16764		;#0x417c
    40ea:	08 4c       	mov	r12,	r8	;
    40ec:	05 4d       	mov	r13,	r5	;
    40ee:	4a 43       	clr.b	r10		;
    40f0:	4b 43       	clr.b	r11		;
    40f2:	76 40 03 00 	mov.b	#3,	r6	;
    40f6:	47 43       	clr.b	r7		;

000040f8 <.L47>:
    40f8:	0e 46       	mov	r6,	r14	;
    40fa:	0f 47       	mov	r7,	r15	;
    40fc:	0e 8a       	sub	r10,	r14	;
    40fe:	0f 7b       	subc	r11,	r15	;
    4100:	0f 11       	rra	r15		;
    4102:	0e 10       	rrc	r14		;
    4104:	0c 4e       	mov	r14,	r12	;
    4106:	0c 5a       	add	r10,	r12	;
    4108:	0d 4f       	mov	r15,	r13	;
    410a:	0d 6b       	addc	r11,	r13	;
    410c:	0e 4c       	mov	r12,	r14	;
    410e:	0e 5e       	rla	r14		;
    4110:	0e 5e       	rla	r14		;
    4112:	7f 40 10 00 	mov.b	#16,	r15	;#0x0010
    4116:	0f 51       	add	r1,	r15	;
    4118:	0e 5f       	add	r15,	r14	;
    411a:	1f 4e f0 ff 	mov	-16(r14),r15	;0xfffffff0
    411e:	1e 4e f2 ff 	mov	-14(r14),r14	;0xfffffff2
    4122:	08 9f       	cmp	r15,	r8	;
    4124:	24 24       	jz	$+74     	;abs 0x416e

00004126 <.L43>:
    4126:	0e 95       	cmp	r5,	r14	;
    4128:	04 38       	jl	$+10     	;abs 0x4132
    412a:	05 9e       	cmp	r14,	r5	;
    412c:	1b 20       	jnz	$+56     	;abs 0x4164
    412e:	0f 98       	cmp	r8,	r15	;
    4130:	19 2c       	jc	$+52     	;abs 0x4164

00004132 <.L44>:
    4132:	0a 4c       	mov	r12,	r10	;
    4134:	1a 53       	inc	r10		;
    4136:	0b 4d       	mov	r13,	r11	;
    4138:	0b 63       	adc	r11		;

0000413a <.L40>:
    413a:	07 9b       	cmp	r11,	r7	;
    413c:	04 38       	jl	$+10     	;abs 0x4146
    413e:	0b 97       	cmp	r7,	r11	;
    4140:	db 23       	jnz	$-72     	;abs 0x40f8
    4142:	06 9a       	cmp	r10,	r6	;
    4144:	d9 2f       	jc	$-76     	;abs 0x40f8

00004146 <.L45>:
    4146:	3c 43       	mov	#-1,	r12	;r3 As==11
    4148:	3d 43       	mov	#-1,	r13	;r3 As==11

0000414a <.L36>:
    414a:	b0 12 86 41 	call	#16774		;#0x4186
    414e:	4c 43       	clr.b	r12		;
    4150:	4d 43       	clr.b	r13		;
    4152:	31 50 10 00 	add	#16,	r1	;#0x0010
    4156:	34 41       	pop	r4		;
    4158:	35 41       	pop	r5		;
    415a:	36 41       	pop	r6		;
    415c:	37 41       	pop	r7		;
    415e:	38 41       	pop	r8		;
    4160:	3a 41       	pop	r10		;
    4162:	30 41       	ret			

00004164 <.L38>:
    4164:	06 4c       	mov	r12,	r6	;
    4166:	36 53       	add	#-1,	r6	;r3 As==11
    4168:	07 4d       	mov	r13,	r7	;
    416a:	37 63       	addc	#-1,	r7	;r3 As==11
    416c:	e6 3f       	jmp	$-50     	;abs 0x413a

0000416e <.L48>:
    416e:	05 9e       	cmp	r14,	r5	;
    4170:	da 23       	jnz	$-74     	;abs 0x4126
    4172:	eb 3f       	jmp	$-40     	;abs 0x414a

00004174 <main>:
    4174:	b0 12 b2 40 	call	#16562		;#0x40b2
    4178:	4c 43       	clr.b	r12		;
    417a:	30 41       	ret			

0000417c <getchar_uart>:
    417c:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4180:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4184:	30 41       	ret			

00004186 <putchar_uart>:
    4186:	82 4c 06 00 	mov	r12,	&0x0006	;
    418a:	82 4d 08 00 	mov	r13,	&0x0008	;
    418e:	30 41       	ret			

