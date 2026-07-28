Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 6e 41 	call	#16750		;#0x416e
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <sort_array>:
    401e:	0a 12       	push	r10		;
    4020:	08 12       	push	r8		;
    4022:	07 12       	push	r7		;
    4024:	06 12       	push	r6		;
    4026:	05 12       	push	r5		;
    4028:	04 12       	push	r4		;
    402a:	21 82       	sub	#4,	r1	;r2 As==10
    402c:	81 4c 00 00 	mov	r12,	0(r1)	;
    4030:	81 4e 02 00 	mov	r14,	2(r1)	;
    4034:	4c 43       	clr.b	r12		;
    4036:	0c 9e       	cmp	r14,	r12	;
    4038:	33 34       	jge	$+104    	;abs 0x40a0

0000403a <.L2>:
    403a:	25 41       	mov	@r1,	r5	;
    403c:	25 52       	add	#4,	r5	;r2 As==10
    403e:	56 43       	mov.b	#1,	r6	;r3 As==01
    4040:	47 43       	clr.b	r7		;

00004042 <.L11>:
    4042:	2b 45       	mov	@r5,	r11	;
    4044:	14 45 02 00 	mov	2(r5),	r4	;
    4048:	0c 45       	mov	r5,	r12	;
    404a:	4f 43       	clr.b	r15		;

0000404c <.L4>:
    404c:	08 4c       	mov	r12,	r8	;
    404e:	1a 4c fc ff 	mov	-4(r12),r10	;
    4052:	1e 4c fe ff 	mov	-2(r12),r14	;
    4056:	04 9e       	cmp	r14,	r4	;
    4058:	1e 34       	jge	$+62     	;abs 0x4096

0000405a <.L6>:
    405a:	8c 4a 00 00 	mov	r10,	0(r12)	;
    405e:	8c 4e 02 00 	mov	r14,	2(r12)	;
    4062:	1f 53       	inc	r15		;
    4064:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc
    4068:	0f 96       	cmp	r6,	r15	;
    406a:	f0 23       	jnz	$-30     	;abs 0x404c
    406c:	28 41       	mov	@r1,	r8	;

0000406e <.L5>:
    406e:	88 4b 00 00 	mov	r11,	0(r8)	;
    4072:	88 44 02 00 	mov	r4,	2(r8)	;
    4076:	16 53       	inc	r6		;
    4078:	07 63       	adc	r7		;
    407a:	25 52       	add	#4,	r5	;r2 As==10
    407c:	0d 96       	cmp	r6,	r13	;
    407e:	e1 23       	jnz	$-60     	;abs 0x4042
    4080:	81 97 02 00 	cmp	r7,	2(r1)	;
    4084:	de 23       	jnz	$-66     	;abs 0x4042

00004086 <.L1>:
    4086:	21 52       	add	#4,	r1	;r2 As==10
    4088:	34 41       	pop	r4		;
    408a:	35 41       	pop	r5		;
    408c:	36 41       	pop	r6		;
    408e:	37 41       	pop	r7		;
    4090:	38 41       	pop	r8		;
    4092:	3a 41       	pop	r10		;
    4094:	30 41       	ret			

00004096 <.L15>:
    4096:	0e 94       	cmp	r4,	r14	;
    4098:	ea 23       	jnz	$-42     	;abs 0x406e
    409a:	0b 9a       	cmp	r10,	r11	;
    409c:	de 2b       	jnc	$-66     	;abs 0x405a
    409e:	e7 3f       	jmp	$-48     	;abs 0x406e

000040a0 <.L14>:
    40a0:	0e 93       	cmp	#0,	r14	;r3 As==00
    40a2:	f1 23       	jnz	$-28     	;abs 0x4086
    40a4:	5c 43       	mov.b	#1,	r12	;r3 As==01
    40a6:	0c 9d       	cmp	r13,	r12	;
    40a8:	c8 2b       	jnc	$-110    	;abs 0x403a
    40aa:	ed 3f       	jmp	$-36     	;abs 0x4086

000040ac <benchmark_main>:
    40ac:	0a 12       	push	r10		;
    40ae:	08 12       	push	r8		;
    40b0:	07 12       	push	r7		;
    40b2:	06 12       	push	r6		;
    40b4:	05 12       	push	r5		;
    40b6:	04 12       	push	r4		;
    40b8:	31 80 10 00 	sub	#16,	r1	;#0x0010
    40bc:	0a 41       	mov	r1,	r10	;
    40be:	04 41       	mov	r1,	r4	;
    40c0:	34 50 10 00 	add	#16,	r4	;#0x0010

000040c4 <.L35>:
    40c4:	b0 12 76 41 	call	#16758		;#0x4176
    40c8:	8a 4c 00 00 	mov	r12,	0(r10)	;
    40cc:	8a 4d 02 00 	mov	r13,	2(r10)	;
    40d0:	2a 52       	add	#4,	r10	;r2 As==10
    40d2:	0a 94       	cmp	r4,	r10	;
    40d4:	f7 23       	jnz	$-16     	;abs 0x40c4
    40d6:	6d 42       	mov.b	#4,	r13	;r2 As==10
    40d8:	4e 43       	clr.b	r14		;
    40da:	0c 41       	mov	r1,	r12	;
    40dc:	b0 12 1e 40 	call	#16414		;#0x401e
    40e0:	b0 12 76 41 	call	#16758		;#0x4176
    40e4:	08 4c       	mov	r12,	r8	;
    40e6:	05 4d       	mov	r13,	r5	;
    40e8:	4a 43       	clr.b	r10		;
    40ea:	4b 43       	clr.b	r11		;
    40ec:	76 40 03 00 	mov.b	#3,	r6	;
    40f0:	47 43       	clr.b	r7		;

000040f2 <.L47>:
    40f2:	0e 46       	mov	r6,	r14	;
    40f4:	0f 47       	mov	r7,	r15	;
    40f6:	0e 8a       	sub	r10,	r14	;
    40f8:	0f 7b       	subc	r11,	r15	;
    40fa:	0f 11       	rra	r15		;
    40fc:	0e 10       	rrc	r14		;
    40fe:	0c 4e       	mov	r14,	r12	;
    4100:	0c 5a       	add	r10,	r12	;
    4102:	0d 4f       	mov	r15,	r13	;
    4104:	0d 6b       	addc	r11,	r13	;
    4106:	0e 4c       	mov	r12,	r14	;
    4108:	0e 5e       	rla	r14		;
    410a:	0e 5e       	rla	r14		;
    410c:	7f 40 10 00 	mov.b	#16,	r15	;#0x0010
    4110:	0f 51       	add	r1,	r15	;
    4112:	0e 5f       	add	r15,	r14	;
    4114:	1f 4e f0 ff 	mov	-16(r14),r15	;0xfffffff0
    4118:	1e 4e f2 ff 	mov	-14(r14),r14	;0xfffffff2
    411c:	08 9f       	cmp	r15,	r8	;
    411e:	24 24       	jz	$+74     	;abs 0x4168

00004120 <.L43>:
    4120:	0e 95       	cmp	r5,	r14	;
    4122:	04 38       	jl	$+10     	;abs 0x412c
    4124:	05 9e       	cmp	r14,	r5	;
    4126:	1b 20       	jnz	$+56     	;abs 0x415e
    4128:	0f 98       	cmp	r8,	r15	;
    412a:	19 2c       	jc	$+52     	;abs 0x415e

0000412c <.L44>:
    412c:	0a 4c       	mov	r12,	r10	;
    412e:	1a 53       	inc	r10		;
    4130:	0b 4d       	mov	r13,	r11	;
    4132:	0b 63       	adc	r11		;

00004134 <.L40>:
    4134:	07 9b       	cmp	r11,	r7	;
    4136:	04 38       	jl	$+10     	;abs 0x4140
    4138:	0b 97       	cmp	r7,	r11	;
    413a:	db 23       	jnz	$-72     	;abs 0x40f2
    413c:	06 9a       	cmp	r10,	r6	;
    413e:	d9 2f       	jc	$-76     	;abs 0x40f2

00004140 <.L45>:
    4140:	3c 43       	mov	#-1,	r12	;r3 As==11
    4142:	3d 43       	mov	#-1,	r13	;r3 As==11

00004144 <.L36>:
    4144:	b0 12 80 41 	call	#16768		;#0x4180
    4148:	4c 43       	clr.b	r12		;
    414a:	4d 43       	clr.b	r13		;
    414c:	31 50 10 00 	add	#16,	r1	;#0x0010
    4150:	34 41       	pop	r4		;
    4152:	35 41       	pop	r5		;
    4154:	36 41       	pop	r6		;
    4156:	37 41       	pop	r7		;
    4158:	38 41       	pop	r8		;
    415a:	3a 41       	pop	r10		;
    415c:	30 41       	ret			

0000415e <.L38>:
    415e:	06 4c       	mov	r12,	r6	;
    4160:	36 53       	add	#-1,	r6	;r3 As==11
    4162:	07 4d       	mov	r13,	r7	;
    4164:	37 63       	addc	#-1,	r7	;r3 As==11
    4166:	e6 3f       	jmp	$-50     	;abs 0x4134

00004168 <.L48>:
    4168:	05 9e       	cmp	r14,	r5	;
    416a:	da 23       	jnz	$-74     	;abs 0x4120
    416c:	eb 3f       	jmp	$-40     	;abs 0x4144

0000416e <main>:
    416e:	b0 12 ac 40 	call	#16556		;#0x40ac
    4172:	4c 43       	clr.b	r12		;
    4174:	30 41       	ret			

00004176 <getchar_uart>:
    4176:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    417a:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    417e:	30 41       	ret			

00004180 <putchar_uart>:
    4180:	82 4c 06 00 	mov	r12,	&0x0006	;
    4184:	82 4d 08 00 	mov	r13,	&0x0008	;
    4188:	30 41       	ret			

