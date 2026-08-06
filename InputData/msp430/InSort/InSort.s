Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 fe 40 	call	#16638		;#0x40fe
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <insertionSort>:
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
    40b6:	04 12       	push	r4		;
    40b8:	31 80 10 00 	sub	#16,	r1	;#0x0010
    40bc:	08 41       	mov	r1,	r8	;
    40be:	04 41       	mov	r1,	r4	;
    40c0:	34 50 10 00 	add	#16,	r4	;#0x0010
    40c4:	0a 41       	mov	r1,	r10	;

000040c6 <.L17>:
    40c6:	b0 12 06 41 	call	#16646		;#0x4106
    40ca:	8a 4c 00 00 	mov	r12,	0(r10)	;
    40ce:	8a 4d 02 00 	mov	r13,	2(r10)	;
    40d2:	2a 52       	add	#4,	r10	;r2 As==10
    40d4:	0a 94       	cmp	r4,	r10	;
    40d6:	f7 23       	jnz	$-16     	;abs 0x40c6
    40d8:	6d 42       	mov.b	#4,	r13	;r2 As==10
    40da:	4e 43       	clr.b	r14		;
    40dc:	0c 41       	mov	r1,	r12	;
    40de:	b0 12 24 40 	call	#16420		;#0x4024

000040e2 <.L18>:
    40e2:	3c 48       	mov	@r8+,	r12	;
    40e4:	3d 48       	mov	@r8+,	r13	;
    40e6:	b0 12 10 41 	call	#16656		;#0x4110
    40ea:	08 94       	cmp	r4,	r8	;
    40ec:	fa 23       	jnz	$-10     	;abs 0x40e2
    40ee:	4c 43       	clr.b	r12		;
    40f0:	4d 43       	clr.b	r13		;
    40f2:	31 50 10 00 	add	#16,	r1	;#0x0010
    40f6:	34 41       	pop	r4		;
    40f8:	38 41       	pop	r8		;
    40fa:	3a 41       	pop	r10		;
    40fc:	30 41       	ret			

000040fe <main>:
    40fe:	b0 12 b2 40 	call	#16562		;#0x40b2
    4102:	4c 43       	clr.b	r12		;
    4104:	30 41       	ret			

00004106 <getchar_uart>:
    4106:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    410a:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    410e:	30 41       	ret			

00004110 <putchar_uart>:
    4110:	82 4c 06 00 	mov	r12,	&0x0006	;
    4114:	82 4d 08 00 	mov	r13,	&0x0008	;
    4118:	30 41       	ret			

