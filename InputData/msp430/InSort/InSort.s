
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/InSort/InSort.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 38 40 	call	#16440		;#0x4038
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <getchar_uart>:
    4024:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4028:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    402c:	30 41       	ret			

0000402e <putchar_uart>:
    402e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4032:	82 4d 08 00 	mov	r13,	&0x0008	;
    4036:	30 41       	ret			

00004038 <main>:
    4038:	b0 12 f4 40 	call	#16628		;#0x40f4
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <insertionSort>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	31 82       	sub	#8,	r1	;r2 As==11
    404c:	81 4c 02 00 	mov	r12,	2(r1)	;
    4050:	0c 4e       	mov	r14,	r12	;
    4052:	4e 43       	clr.b	r14		;
    4054:	0e 9c       	cmp	r12,	r14	;
    4056:	0c 34       	jge	$+26     	;abs 0x4070

00004058 <.L11>:
    4058:	16 41 02 00 	mov	2(r1),	r6	;
    405c:	26 52       	add	#4,	r6	;r2 As==10
    405e:	3d 53       	add	#-1,	r13	;r3 As==11
    4060:	81 4d 04 00 	mov	r13,	4(r1)	;
    4064:	3c 63       	addc	#-1,	r12	;r3 As==11
    4066:	81 4c 06 00 	mov	r12,	6(r1)	;
    406a:	44 43       	clr.b	r4		;
    406c:	45 43       	clr.b	r5		;
    406e:	19 3c       	jmp	$+52     	;abs 0x40a2

00004070 <.L15>:
    4070:	0c 93       	cmp	#0,	r12	;r3 As==00
    4072:	39 20       	jnz	$+116    	;abs 0x40e6
    4074:	5e 43       	mov.b	#1,	r14	;r3 As==01
    4076:	0e 9d       	cmp	r13,	r14	;
    4078:	ef 2b       	jnc	$-32     	;abs 0x4058
    407a:	35 3c       	jmp	$+108    	;abs 0x40e6

0000407c <.L17>:
    407c:	0a 9d       	cmp	r13,	r10	;
    407e:	03 20       	jnz	$+8      	;abs 0x4086
    4080:	81 9b 00 00 	cmp	r11,	0(r1)	;
    4084:	20 28       	jnc	$+66     	;abs 0x40c6

00004086 <.L4>:
    4086:	1e 53       	inc	r14		;
    4088:	0e 5e       	rla	r14		;
    408a:	0e 5e       	rla	r14		;
    408c:	1e 51 02 00 	add	2(r1),	r14	;
    4090:	ae 41 00 00 	mov	@r1,	0(r14)	;
    4094:	8e 4d 02 00 	mov	r13,	2(r14)	;
    4098:	14 53       	inc	r4		;
    409a:	05 63       	adc	r5		;
    409c:	14 91 04 00 	cmp	4(r1),	r4	;
    40a0:	1f 24       	jz	$+64     	;abs 0x40e0

000040a2 <.L12>:
    40a2:	a1 46 00 00 	mov	@r6,	0(r1)	;
    40a6:	1d 46 02 00 	mov	2(r6),	r13	;
    40aa:	0c 46       	mov	r6,	r12	;
    40ac:	26 52       	add	#4,	r6	;r2 As==10
    40ae:	0e 44       	mov	r4,	r14	;
    40b0:	0f 45       	mov	r5,	r15	;
    40b2:	05 93       	cmp	#0,	r5	;r3 As==00
    40b4:	e8 3b       	jl	$-46     	;abs 0x4086
    40b6:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc

000040ba <.L6>:
    40ba:	07 4c       	mov	r12,	r7	;
    40bc:	2b 4c       	mov	@r12,	r11	;
    40be:	1a 4c 02 00 	mov	2(r12),	r10	;
    40c2:	0d 9a       	cmp	r10,	r13	;
    40c4:	db 37       	jge	$-72     	;abs 0x407c

000040c6 <.L8>:
    40c6:	87 4b 04 00 	mov	r11,	4(r7)	;
    40ca:	87 4a 06 00 	mov	r10,	6(r7)	;
    40ce:	3e 53       	add	#-1,	r14	;r3 As==11
    40d0:	3f 63       	addc	#-1,	r15	;r3 As==11
    40d2:	3c 50 fc ff 	add	#-4,	r12	;#0xfffc
    40d6:	3e 93       	cmp	#-1,	r14	;r3 As==11
    40d8:	f0 23       	jnz	$-30     	;abs 0x40ba
    40da:	3f 93       	cmp	#-1,	r15	;r3 As==11
    40dc:	ee 23       	jnz	$-34     	;abs 0x40ba
    40de:	d3 3f       	jmp	$-88     	;abs 0x4086

000040e0 <.L16>:
    40e0:	15 91 06 00 	cmp	6(r1),	r5	;
    40e4:	de 23       	jnz	$-66     	;abs 0x40a2

000040e6 <.L1>:
    40e6:	31 52       	add	#8,	r1	;r2 As==11
    40e8:	34 41       	pop	r4		;
    40ea:	35 41       	pop	r5		;
    40ec:	36 41       	pop	r6		;
    40ee:	37 41       	pop	r7		;
    40f0:	3a 41       	pop	r10		;
    40f2:	30 41       	ret			

000040f4 <benchmark_main>:
    40f4:	0a 12       	push	r10		;
    40f6:	07 12       	push	r7		;
    40f8:	04 12       	push	r4		;
    40fa:	31 80 10 00 	sub	#16,	r1	;#0x0010
    40fe:	07 41       	mov	r1,	r7	;
    4100:	04 41       	mov	r1,	r4	;
    4102:	34 50 10 00 	add	#16,	r4	;#0x0010
    4106:	0a 41       	mov	r1,	r10	;

00004108 <.L19>:
    4108:	b0 12 24 40 	call	#16420		;#0x4024
    410c:	8a 4c 00 00 	mov	r12,	0(r10)	;
    4110:	8a 4d 02 00 	mov	r13,	2(r10)	;
    4114:	2a 52       	add	#4,	r10	;r2 As==10
    4116:	0a 94       	cmp	r4,	r10	;
    4118:	f7 23       	jnz	$-16     	;abs 0x4108
    411a:	6d 42       	mov.b	#4,	r13	;r2 As==10
    411c:	4e 43       	clr.b	r14		;
    411e:	0c 41       	mov	r1,	r12	;
    4120:	b0 12 40 40 	call	#16448		;#0x4040

00004124 <.L20>:
    4124:	3c 47       	mov	@r7+,	r12	;
    4126:	3d 47       	mov	@r7+,	r13	;
    4128:	b0 12 2e 40 	call	#16430		;#0x402e
    412c:	07 94       	cmp	r4,	r7	;
    412e:	fa 23       	jnz	$-10     	;abs 0x4124
    4130:	4c 43       	clr.b	r12		;
    4132:	4d 43       	clr.b	r13		;
    4134:	31 50 10 00 	add	#16,	r1	;#0x0010
    4138:	34 41       	pop	r4		;
    413a:	37 41       	pop	r7		;
    413c:	3a 41       	pop	r10		;
    413e:	30 41       	ret			
