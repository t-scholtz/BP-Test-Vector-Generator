Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 1e 41 	call	#16670		;#0x411e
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
    402a:	31 80 06 00 	sub	#6,	r1	;
    402e:	81 4c 00 00 	mov	r12,	0(r1)	;
    4032:	0c 4e       	mov	r14,	r12	;
    4034:	4e 43       	clr.b	r14		;
    4036:	0e 9c       	cmp	r12,	r14	;
    4038:	0b 34       	jge	$+24     	;abs 0x4050

0000403a <.L11>:
    403a:	25 41       	mov	@r1,	r5	;
    403c:	25 52       	add	#4,	r5	;r2 As==10
    403e:	3d 53       	add	#-1,	r13	;r3 As==11
    4040:	81 4d 02 00 	mov	r13,	2(r1)	;
    4044:	3c 63       	addc	#-1,	r12	;r3 As==11
    4046:	81 4c 04 00 	mov	r12,	4(r1)	;
    404a:	46 43       	clr.b	r6		;
    404c:	47 43       	clr.b	r7		;
    404e:	17 3c       	jmp	$+48     	;abs 0x407e

00004050 <.L15>:
    4050:	0c 93       	cmp	#0,	r12	;r3 As==00
    4052:	36 20       	jnz	$+110    	;abs 0x40c0
    4054:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4056:	0e 9d       	cmp	r13,	r14	;
    4058:	f0 2b       	jnc	$-30     	;abs 0x403a
    405a:	32 3c       	jmp	$+102    	;abs 0x40c0

0000405c <.L17>:
    405c:	0d 9a       	cmp	r10,	r13	;
    405e:	02 20       	jnz	$+6      	;abs 0x4064
    4060:	08 9b       	cmp	r11,	r8	;
    4062:	1e 28       	jnc	$+62     	;abs 0x40a0

00004064 <.L4>:
    4064:	1e 53       	inc	r14		;
    4066:	0e 5e       	rla	r14		;
    4068:	0e 5e       	rla	r14		;
    406a:	2e 51       	add	@r1,	r14	;
    406c:	8e 48 00 00 	mov	r8,	0(r14)	;
    4070:	8e 4a 02 00 	mov	r10,	2(r14)	;
    4074:	16 53       	inc	r6		;
    4076:	07 63       	adc	r7		;
    4078:	16 91 02 00 	cmp	2(r1),	r6	;
    407c:	1e 24       	jz	$+62     	;abs 0x40ba

0000407e <.L12>:
    407e:	28 45       	mov	@r5,	r8	;
    4080:	1a 45 02 00 	mov	2(r5),	r10	;
    4084:	0c 45       	mov	r5,	r12	;
    4086:	25 52       	add	#4,	r5	;r2 As==10
    4088:	0e 46       	mov	r6,	r14	;
    408a:	0f 47       	mov	r7,	r15	;
    408c:	07 93       	cmp	#0,	r7	;r3 As==00
    408e:	ea 3b       	jl	$-42     	;abs 0x4064
    4090:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc

00004094 <.L6>:
    4094:	04 4c       	mov	r12,	r4	;
    4096:	2b 4c       	mov	@r12,	r11	;
    4098:	1d 4c 02 00 	mov	2(r12),	r13	;
    409c:	0a 9d       	cmp	r13,	r10	;
    409e:	de 37       	jge	$-66     	;abs 0x405c

000040a0 <.L8>:
    40a0:	84 4b 04 00 	mov	r11,	4(r4)	;
    40a4:	84 4d 06 00 	mov	r13,	6(r4)	;
    40a8:	3e 53       	add	#-1,	r14	;r3 As==11
    40aa:	3f 63       	addc	#-1,	r15	;r3 As==11
    40ac:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc
    40b0:	3e 93       	cmp	#-1,	r14	;r3 As==11
    40b2:	f0 23       	jnz	$-30     	;abs 0x4094
    40b4:	3f 93       	cmp	#-1,	r15	;r3 As==11
    40b6:	ee 23       	jnz	$-34     	;abs 0x4094
    40b8:	d5 3f       	jmp	$-84     	;abs 0x4064

000040ba <.L16>:
    40ba:	17 91 04 00 	cmp	4(r1),	r7	;
    40be:	df 23       	jnz	$-64     	;abs 0x407e

000040c0 <.L1>:
    40c0:	31 50 06 00 	add	#6,	r1	;
    40c4:	34 41       	pop	r4		;
    40c6:	35 41       	pop	r5		;
    40c8:	36 41       	pop	r6		;
    40ca:	37 41       	pop	r7		;
    40cc:	38 41       	pop	r8		;
    40ce:	3a 41       	pop	r10		;
    40d0:	30 41       	ret			

000040d2 <benchmark_main>:
    40d2:	0a 12       	push	r10		;
    40d4:	08 12       	push	r8		;
    40d6:	04 12       	push	r4		;
    40d8:	31 80 10 00 	sub	#16,	r1	;#0x0010
    40dc:	08 41       	mov	r1,	r8	;
    40de:	04 41       	mov	r1,	r4	;
    40e0:	34 50 10 00 	add	#16,	r4	;#0x0010
    40e4:	0a 41       	mov	r1,	r10	;

000040e6 <.L19>:
    40e6:	b0 12 26 41 	call	#16678		;#0x4126
    40ea:	8a 4c 00 00 	mov	r12,	0(r10)	;
    40ee:	8a 4d 02 00 	mov	r13,	2(r10)	;
    40f2:	2a 52       	add	#4,	r10	;r2 As==10
    40f4:	0a 94       	cmp	r4,	r10	;
    40f6:	f7 23       	jnz	$-16     	;abs 0x40e6
    40f8:	6d 42       	mov.b	#4,	r13	;r2 As==10
    40fa:	4e 43       	clr.b	r14		;
    40fc:	0c 41       	mov	r1,	r12	;
    40fe:	b0 12 1e 40 	call	#16414		;#0x401e

00004102 <.L20>:
    4102:	3c 48       	mov	@r8+,	r12	;
    4104:	3d 48       	mov	@r8+,	r13	;
    4106:	b0 12 30 41 	call	#16688		;#0x4130
    410a:	08 94       	cmp	r4,	r8	;
    410c:	fa 23       	jnz	$-10     	;abs 0x4102
    410e:	4c 43       	clr.b	r12		;
    4110:	4d 43       	clr.b	r13		;
    4112:	31 50 10 00 	add	#16,	r1	;#0x0010
    4116:	34 41       	pop	r4		;
    4118:	38 41       	pop	r8		;
    411a:	3a 41       	pop	r10		;
    411c:	30 41       	ret			

0000411e <main>:
    411e:	b0 12 d2 40 	call	#16594		;#0x40d2
    4122:	4c 43       	clr.b	r12		;
    4124:	30 41       	ret			

00004126 <getchar_uart>:
    4126:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    412a:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    412e:	30 41       	ret			

00004130 <putchar_uart>:
    4130:	82 4c 06 00 	mov	r12,	&0x0006	;
    4134:	82 4d 08 00 	mov	r13,	&0x0008	;
    4138:	30 41       	ret			

