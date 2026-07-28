Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 58 40 	call	#16472		;#0x4058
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
    402e:	07 12       	push	r7		;
    4030:	06 12       	push	r6		;
    4032:	b0 12 60 40 	call	#16480		;#0x4060
    4036:	06 4c       	mov	r12,	r6	;
    4038:	07 4d       	mov	r13,	r7	;
    403a:	b0 12 60 40 	call	#16480		;#0x4060
    403e:	0e 4c       	mov	r12,	r14	;
    4040:	0f 4d       	mov	r13,	r15	;
    4042:	0c 46       	mov	r6,	r12	;
    4044:	0d 47       	mov	r7,	r13	;
    4046:	b0 12 74 40 	call	#16500		;#0x4074
    404a:	b0 12 6a 40 	call	#16490		;#0x406a
    404e:	4c 43       	clr.b	r12		;
    4050:	4d 43       	clr.b	r13		;
    4052:	36 41       	pop	r6		;
    4054:	37 41       	pop	r7		;
    4056:	30 41       	ret			

00004058 <main>:
    4058:	b0 12 2e 40 	call	#16430		;#0x402e
    405c:	4c 43       	clr.b	r12		;
    405e:	30 41       	ret			

00004060 <getchar_uart>:
    4060:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4064:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4068:	30 41       	ret			

0000406a <putchar_uart>:
    406a:	82 4c 06 00 	mov	r12,	&0x0006	;
    406e:	82 4d 08 00 	mov	r13,	&0x0008	;
    4072:	30 41       	ret			

00004074 <__mspabi_mpyl>:
    4074:	0a 12       	push	r10		;

00004076 <.LCFI10>:
    4076:	09 12       	push	r9		;

00004078 <.LCFI11>:
    4078:	08 12       	push	r8		;

0000407a <.LCFI12>:
    407a:	07 12       	push	r7		;

0000407c <.LCFI13>:
    407c:	06 12       	push	r6		;

0000407e <.LCFI14>:
    407e:	0a 4c       	mov	r12,	r10	;
    4080:	0b 4d       	mov	r13,	r11	;

00004082 <.LVL27>:
    4082:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004086 <.Loc.30.2>:
    4086:	4c 43       	clr.b	r12		;

00004088 <.LVL28>:
    4088:	4d 43       	clr.b	r13		;

0000408a <.L6>:
    408a:	09 4e       	mov	r14,	r9	;
    408c:	09 df       	bis	r15,	r9	;
    408e:	09 93       	cmp	#0,	r9	;r3 As==00
    4090:	05 24       	jz	$+12     	;abs 0x409c
    4092:	49 48       	mov.b	r8,	r9	;
    4094:	79 53       	add.b	#-1,	r9	;r3 As==11
    4096:	48 49       	mov.b	r9,	r8	;

00004098 <.LVL30>:
    4098:	49 93       	cmp.b	#0,	r9	;r3 As==00
    409a:	01 20       	jnz	$+4      	;abs 0x409e

0000409c <.L5>:
    409c:	c2 3f       	jmp	$-122    	;abs 0x4022

0000409e <.L10>:
    409e:	09 4e       	mov	r14,	r9	;
    40a0:	59 f3       	and.b	#1,	r9	;r3 As==01

000040a2 <.Loc.36.2>:
    40a2:	09 93       	cmp	#0,	r9	;r3 As==00
    40a4:	02 24       	jz	$+6      	;abs 0x40aa

000040a6 <.Loc.37.2>:
    40a6:	0c 5a       	add	r10,	r12	;

000040a8 <.LVL31>:
    40a8:	0d 6b       	addc	r11,	r13	;

000040aa <.L7>:
    40aa:	06 4a       	mov	r10,	r6	;
    40ac:	07 4b       	mov	r11,	r7	;
    40ae:	06 5a       	add	r10,	r6	;
    40b0:	07 6b       	addc	r11,	r7	;
    40b2:	0a 46       	mov	r6,	r10	;

000040b4 <.LVL33>:
    40b4:	0b 47       	mov	r7,	r11	;

000040b6 <.LVL34>:
    40b6:	12 c3       	clrc			
    40b8:	0f 10       	rrc	r15		;
    40ba:	0e 10       	rrc	r14		;

000040bc <.LVL35>:
    40bc:	e6 3f       	jmp	$-50     	;abs 0x408a

