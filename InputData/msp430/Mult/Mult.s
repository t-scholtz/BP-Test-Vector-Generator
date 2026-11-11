
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/Mult/Mult.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 48 40 	call	#16456		;#0x4048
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

00004034 <getchar_uart>:
    4034:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4038:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    403c:	30 41       	ret			

0000403e <putchar_uart>:
    403e:	82 4c 06 00 	mov	r12,	&0x0006	;
    4042:	82 4d 08 00 	mov	r13,	&0x0008	;
    4046:	30 41       	ret			

00004048 <main>:
    4048:	b0 12 50 40 	call	#16464		;#0x4050
    404c:	4c 43       	clr.b	r12		;
    404e:	30 41       	ret			

00004050 <benchmark_main>:
    4050:	0a 12       	push	r10		;
    4052:	07 12       	push	r7		;
    4054:	06 12       	push	r6		;
    4056:	3a 40 34 40 	mov	#16436,	r10	;#0x4034
    405a:	8a 12       	call	r10		;
    405c:	06 4c       	mov	r12,	r6	;
    405e:	07 4d       	mov	r13,	r7	;
    4060:	8a 12       	call	r10		;
    4062:	0e 4c       	mov	r12,	r14	;
    4064:	0f 4d       	mov	r13,	r15	;
    4066:	0c 46       	mov	r6,	r12	;
    4068:	0d 47       	mov	r7,	r13	;
    406a:	b0 12 7e 40 	call	#16510		;#0x407e
    406e:	b0 12 3e 40 	call	#16446		;#0x403e
    4072:	4c 43       	clr.b	r12		;
    4074:	4d 43       	clr.b	r13		;
    4076:	36 41       	pop	r6		;
    4078:	37 41       	pop	r7		;
    407a:	3a 41       	pop	r10		;
    407c:	30 41       	ret			

0000407e <__mspabi_mpyl>:
    407e:	0a 12       	push	r10		;

00004080 <.LCFI10>:
    4080:	09 12       	push	r9		;

00004082 <.LCFI11>:
    4082:	08 12       	push	r8		;

00004084 <.LCFI12>:
    4084:	07 12       	push	r7		;

00004086 <.LCFI13>:
    4086:	06 12       	push	r6		;

00004088 <.LCFI14>:
    4088:	0a 4c       	mov	r12,	r10	;
    408a:	0b 4d       	mov	r13,	r11	;

0000408c <.LVL27>:
    408c:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004090 <.Loc.30.2>:
    4090:	4c 43       	clr.b	r12		;

00004092 <.LVL28>:
    4092:	4d 43       	clr.b	r13		;

00004094 <.L6>:
    4094:	09 4e       	mov	r14,	r9	;
    4096:	09 df       	bis	r15,	r9	;
    4098:	09 93       	cmp	#0,	r9	;r3 As==00
    409a:	05 24       	jz	$+12     	;abs 0x40a6
    409c:	49 48       	mov.b	r8,	r9	;
    409e:	79 53       	add.b	#-1,	r9	;r3 As==11
    40a0:	48 49       	mov.b	r9,	r8	;

000040a2 <.LVL30>:
    40a2:	49 93       	cmp.b	#0,	r9	;r3 As==00
    40a4:	01 20       	jnz	$+4      	;abs 0x40a8

000040a6 <.L5>:
    40a6:	c0 3f       	jmp	$-126    	;abs 0x4028

000040a8 <.L10>:
    40a8:	09 4e       	mov	r14,	r9	;
    40aa:	59 f3       	and.b	#1,	r9	;r3 As==01

000040ac <.Loc.36.2>:
    40ac:	09 93       	cmp	#0,	r9	;r3 As==00
    40ae:	02 24       	jz	$+6      	;abs 0x40b4

000040b0 <.Loc.37.2>:
    40b0:	0c 5a       	add	r10,	r12	;

000040b2 <.LVL31>:
    40b2:	0d 6b       	addc	r11,	r13	;

000040b4 <.L7>:
    40b4:	06 4a       	mov	r10,	r6	;
    40b6:	07 4b       	mov	r11,	r7	;
    40b8:	06 5a       	add	r10,	r6	;
    40ba:	07 6b       	addc	r11,	r7	;
    40bc:	0a 46       	mov	r6,	r10	;

000040be <.LVL33>:
    40be:	0b 47       	mov	r7,	r11	;

000040c0 <.LVL34>:
    40c0:	12 c3       	clrc			
    40c2:	0f 10       	rrc	r15		;
    40c4:	0e 10       	rrc	r14		;

000040c6 <.LVL35>:
    40c6:	e6 3f       	jmp	$-50     	;abs 0x4094
