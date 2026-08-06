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
    404c:	b0 12 7a 40 	call	#16506		;#0x407a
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

0000407a <__mspabi_mpyl>:
    407a:	0a 12       	push	r10		;

0000407c <.LCFI10>:
    407c:	09 12       	push	r9		;

0000407e <.LCFI11>:
    407e:	08 12       	push	r8		;

00004080 <.LCFI12>:
    4080:	07 12       	push	r7		;

00004082 <.LCFI13>:
    4082:	06 12       	push	r6		;

00004084 <.LCFI14>:
    4084:	0a 4c       	mov	r12,	r10	;
    4086:	0b 4d       	mov	r13,	r11	;

00004088 <.LVL27>:
    4088:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

0000408c <.Loc.30.2>:
    408c:	4c 43       	clr.b	r12		;

0000408e <.LVL28>:
    408e:	4d 43       	clr.b	r13		;

00004090 <.L6>:
    4090:	09 4e       	mov	r14,	r9	;
    4092:	09 df       	bis	r15,	r9	;
    4094:	09 93       	cmp	#0,	r9	;r3 As==00
    4096:	05 24       	jz	$+12     	;abs 0x40a2
    4098:	49 48       	mov.b	r8,	r9	;
    409a:	79 53       	add.b	#-1,	r9	;r3 As==11
    409c:	48 49       	mov.b	r9,	r8	;

0000409e <.LVL30>:
    409e:	49 93       	cmp.b	#0,	r9	;r3 As==00
    40a0:	01 20       	jnz	$+4      	;abs 0x40a4

000040a2 <.L5>:
    40a2:	c2 3f       	jmp	$-122    	;abs 0x4028

000040a4 <.L10>:
    40a4:	09 4e       	mov	r14,	r9	;
    40a6:	59 f3       	and.b	#1,	r9	;r3 As==01

000040a8 <.Loc.36.2>:
    40a8:	09 93       	cmp	#0,	r9	;r3 As==00
    40aa:	02 24       	jz	$+6      	;abs 0x40b0

000040ac <.Loc.37.2>:
    40ac:	0c 5a       	add	r10,	r12	;

000040ae <.LVL31>:
    40ae:	0d 6b       	addc	r11,	r13	;

000040b0 <.L7>:
    40b0:	06 4a       	mov	r10,	r6	;
    40b2:	07 4b       	mov	r11,	r7	;
    40b4:	06 5a       	add	r10,	r6	;
    40b6:	07 6b       	addc	r11,	r7	;
    40b8:	0a 46       	mov	r6,	r10	;

000040ba <.LVL33>:
    40ba:	0b 47       	mov	r7,	r11	;

000040bc <.LVL34>:
    40bc:	12 c3       	clrc			
    40be:	0f 10       	rrc	r15		;
    40c0:	0e 10       	rrc	r14		;

000040c2 <.LVL35>:
    40c2:	e6 3f       	jmp	$-50     	;abs 0x4090

