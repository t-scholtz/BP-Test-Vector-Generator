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
    4048:	b0 12 78 40 	call	#16504		;#0x4078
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

00004078 <__mspabi_mpyl>:
    4078:	0a 12       	push	r10		;

0000407a <.LCFI10>:
    407a:	09 12       	push	r9		;

0000407c <.LCFI11>:
    407c:	08 12       	push	r8		;

0000407e <.LCFI12>:
    407e:	07 12       	push	r7		;

00004080 <.LCFI13>:
    4080:	06 12       	push	r6		;

00004082 <.LCFI14>:
    4082:	0a 4c       	mov	r12,	r10	;
    4084:	0b 4d       	mov	r13,	r11	;

00004086 <.LVL27>:
    4086:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

0000408a <.Loc.30.2>:
    408a:	4c 43       	clr.b	r12		;

0000408c <.LVL28>:
    408c:	4d 43       	clr.b	r13		;

0000408e <.L6>:
    408e:	09 4e       	mov	r14,	r9	;
    4090:	09 df       	bis	r15,	r9	;
    4092:	09 93       	cmp	#0,	r9	;r3 As==00
    4094:	05 24       	jz	$+12     	;abs 0x40a0
    4096:	49 48       	mov.b	r8,	r9	;
    4098:	79 53       	add.b	#-1,	r9	;r3 As==11
    409a:	48 49       	mov.b	r9,	r8	;

0000409c <.LVL30>:
    409c:	49 93       	cmp.b	#0,	r9	;r3 As==00
    409e:	01 20       	jnz	$+4      	;abs 0x40a2

000040a0 <.L5>:
    40a0:	c0 3f       	jmp	$-126    	;abs 0x4022

000040a2 <.L10>:
    40a2:	09 4e       	mov	r14,	r9	;
    40a4:	59 f3       	and.b	#1,	r9	;r3 As==01

000040a6 <.Loc.36.2>:
    40a6:	09 93       	cmp	#0,	r9	;r3 As==00
    40a8:	02 24       	jz	$+6      	;abs 0x40ae

000040aa <.Loc.37.2>:
    40aa:	0c 5a       	add	r10,	r12	;

000040ac <.LVL31>:
    40ac:	0d 6b       	addc	r11,	r13	;

000040ae <.L7>:
    40ae:	06 4a       	mov	r10,	r6	;
    40b0:	07 4b       	mov	r11,	r7	;
    40b2:	06 5a       	add	r10,	r6	;
    40b4:	07 6b       	addc	r11,	r7	;
    40b6:	0a 46       	mov	r6,	r10	;

000040b8 <.LVL33>:
    40b8:	0b 47       	mov	r7,	r11	;

000040ba <.LVL34>:
    40ba:	12 c3       	clrc			
    40bc:	0f 10       	rrc	r15		;
    40be:	0e 10       	rrc	r14		;

000040c0 <.LVL35>:
    40c0:	e6 3f       	jmp	$-50     	;abs 0x408e

