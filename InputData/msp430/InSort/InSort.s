Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 f8 40 	call	#16632		;#0x40f8
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <insertionSort>:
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
    40b0:	04 12       	push	r4		;
    40b2:	31 80 10 00 	sub	#16,	r1	;#0x0010
    40b6:	08 41       	mov	r1,	r8	;
    40b8:	04 41       	mov	r1,	r4	;
    40ba:	34 50 10 00 	add	#16,	r4	;#0x0010
    40be:	0a 41       	mov	r1,	r10	;

000040c0 <.L17>:
    40c0:	b0 12 00 41 	call	#16640		;#0x4100
    40c4:	8a 4c 00 00 	mov	r12,	0(r10)	;
    40c8:	8a 4d 02 00 	mov	r13,	2(r10)	;
    40cc:	2a 52       	add	#4,	r10	;r2 As==10
    40ce:	0a 94       	cmp	r4,	r10	;
    40d0:	f7 23       	jnz	$-16     	;abs 0x40c0
    40d2:	6d 42       	mov.b	#4,	r13	;r2 As==10
    40d4:	4e 43       	clr.b	r14		;
    40d6:	0c 41       	mov	r1,	r12	;
    40d8:	b0 12 1e 40 	call	#16414		;#0x401e

000040dc <.L18>:
    40dc:	3c 48       	mov	@r8+,	r12	;
    40de:	3d 48       	mov	@r8+,	r13	;
    40e0:	b0 12 0a 41 	call	#16650		;#0x410a
    40e4:	08 94       	cmp	r4,	r8	;
    40e6:	fa 23       	jnz	$-10     	;abs 0x40dc
    40e8:	4c 43       	clr.b	r12		;
    40ea:	4d 43       	clr.b	r13		;
    40ec:	31 50 10 00 	add	#16,	r1	;#0x0010
    40f0:	34 41       	pop	r4		;
    40f2:	38 41       	pop	r8		;
    40f4:	3a 41       	pop	r10		;
    40f6:	30 41       	ret			

000040f8 <main>:
    40f8:	b0 12 ac 40 	call	#16556		;#0x40ac
    40fc:	4c 43       	clr.b	r12		;
    40fe:	30 41       	ret			

00004100 <getchar_uart>:
    4100:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4104:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4108:	30 41       	ret			

0000410a <putchar_uart>:
    410a:	82 4c 06 00 	mov	r12,	&0x0006	;
    410e:	82 4d 08 00 	mov	r13,	&0x0008	;
    4112:	30 41       	ret			

