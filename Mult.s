Disassembly of section .init:

00004030 <_start>:
    4030:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00

00004034 <.Loc.60.1>:
    4034:	01 3c       	jmp	$+4      	;abs 0x4038

00004036 <.Loc.61.1>:
    4036:	30 41       	ret			

Disassembly of section .text:

00004038 <_cstart>:
    4038:	3e 40 00 00 	mov	#0,	r14	;
    403c:	3d 40 00 00 	mov	#0,	r13	;
    4040:	3c 40 00 00 	mov	#0,	r12	;
    4044:	b0 12 f2 40 	call	#16626		;#0x40f2

00004048 <.LVL0>:
    4048:	3e 40 00 00 	mov	#0,	r14	;
    404c:	4d 43       	clr.b	r13		;
    404e:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4052:	b0 12 04 41 	call	#16644		;#0x4104

00004056 <.LVL1>:
    4056:	b0 12 e0 40 	call	#16608		;#0x40e0

0000405a <.LVL2>:
    405a:	4d 43       	clr.b	r13		;
    405c:	4c 43       	clr.b	r12		;
    405e:	b0 12 b0 40 	call	#16560		;#0x40b0

00004062 <.L2>:
    4062:	ff 3f       	jmp	$+0      	;abs 0x4062

00004064 <benchmark_main>:
    4064:	31 80   	sub	#12,	r1	;#0x000c

00004066 <L0^A>:
    4066:	0c 00       	mova	@r0,	r12	;
    4068:	b0 12 b8 40 	call	#16568		;#0x40b8
    406c:	81 4c 08 00 	mov	r12,	8(r1)	;
    4070:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4074:	b0 12 b8 40 	call	#16568		;#0x40b8
    4078:	81 4c 04 00 	mov	r12,	4(r1)	;
    407c:	81 4d 06 00 	mov	r13,	6(r1)	;
    4080:	1e 41 04 00 	mov	4(r1),	r14	;
    4084:	1f 41 06 00 	mov	6(r1),	r15	;
    4088:	1c 41 08 00 	mov	8(r1),	r12	;
    408c:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    4090:	b0 12 16 41 	call	#16662		;#0x4116
    4094:	81 4c 00 00 	mov	r12,	0(r1)	;
    4098:	81 4d 02 00 	mov	r13,	2(r1)	;
    409c:	2c 41       	mov	@r1,	r12	;
    409e:	1d 41 02 00 	mov	2(r1),	r13	;
    40a2:	b0 12 c2 40 	call	#16578		;#0x40c2
    40a6:	4c 43       	clr.b	r12		;
    40a8:	4d 43       	clr.b	r13		;
    40aa:	31 50 0c 00 	add	#12,	r1	;#0x000c
    40ae:	30 41       	ret			

000040b0 <main>:
    40b0:	b0 12 64 40 	call	#16484		;#0x4064
    40b4:	4c 43       	clr.b	r12		;
    40b6:	30 41       	ret			

000040b8 <getchar_uart>:
    40b8:	6c 43       	mov.b	#2,	r12	;r3 As==10
    40ba:	1d 4c 02 00 	mov	2(r12),	r13	;
    40be:	2c 4c       	mov	@r12,	r12	;
    40c0:	30 41       	ret			

000040c2 <putchar_uart>:
    40c2:	21 82       	sub	#4,	r1	;r2 As==10
    40c4:	81 4c 00 00 	mov	r12,	0(r1)	;
    40c8:	81 4d 02 00 	mov	r13,	2(r1)	;
    40cc:	7c 40 06 00 	mov.b	#6,	r12	;
    40d0:	ac 41 00 00 	mov	@r1,	0(r12)	;
    40d4:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    40d8:	02 00 
    40da:	03 43       	nop			
    40dc:	21 52       	add	#4,	r1	;r2 As==10
    40de:	30 41       	ret			

000040e0 <__libc_init_array>:
    40e0:	3c 40 70 41 	mov	#16752,	r12	;#0x4170

000040e4 <.L2>:
    40e4:	3c 90 70 41 	cmp	#16752,	r12	;#0x4170
    40e8:	01 20       	jnz	$+4      	;abs 0x40ec

000040ea <.Loc.49.1>:
    40ea:	30 41       	ret			

000040ec <.L3>:
    40ec:	3d 4c       	mov	@r12+,	r13	;

000040ee <.LVL3>:
    40ee:	8d 12       	call	r13		;

000040f0 <.LVL4>:
    40f0:	f9 3f       	jmp	$-12     	;abs 0x40e4

000040f2 <memcpy>:
    40f2:	0f 4c       	mov	r12,	r15	;

000040f4 <L0^A>:
    40f4:	0e 5d       	add	r13,	r14	;

000040f6 <.L2>:
    40f6:	0d 9e       	cmp	r14,	r13	;
    40f8:	01 20       	jnz	$+4      	;abs 0x40fc

000040fa <.Loc.149.1>:
    40fa:	30 41       	ret			

000040fc <.L3>:
    40fc:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00004100 <.LVL4>:
    4100:	1f 53       	inc	r15		;
    4102:	f9 3f       	jmp	$-12     	;abs 0x40f6

00004104 <memset>:
    4104:	0e 5c       	add	r12,	r14	;

00004106 <L0^A>:
    4106:	0f 4c       	mov	r12,	r15	;

00004108 <.L2>:
    4108:	0f 9e       	cmp	r14,	r15	;
    410a:	01 20       	jnz	$+4      	;abs 0x410e

0000410c <.Loc.111.1>:
    410c:	30 41       	ret			

0000410e <.L3>:
    410e:	1f 53       	inc	r15		;

00004110 <.LVL4>:
    4110:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    4114:	f9 3f       	jmp	$-12     	;abs 0x4108

00004116 <__mspabi_mpyl>:
    4116:	0a 12       	push	r10		;

00004118 <L0^A>:
    4118:	09 12       	push	r9		;

0000411a <.LCFI11>:
    411a:	08 12       	push	r8		;

0000411c <.LCFI12>:
    411c:	07 12       	push	r7		;

0000411e <.LCFI13>:
    411e:	06 12       	push	r6		;

00004120 <.LCFI14>:
    4120:	0a 4c       	mov	r12,	r10	;
    4122:	0b 4d       	mov	r13,	r11	;

00004124 <.LVL27>:
    4124:	78 40 21 00 	mov.b	#33,	r8	;#0x0021

00004128 <.Loc.30.2>:
    4128:	4c 43       	clr.b	r12		;

0000412a <.LVL28>:
    412a:	4d 43       	clr.b	r13		;

0000412c <.L6>:
    412c:	09 4e       	mov	r14,	r9	;
    412e:	09 df       	bis	r15,	r9	;
    4130:	09 93       	cmp	#0,	r9	;r3 As==00
    4132:	05 24       	jz	$+12     	;abs 0x413e
    4134:	49 48       	mov.b	r8,	r9	;
    4136:	79 53       	add.b	#-1,	r9	;r3 As==11
    4138:	48 49       	mov.b	r9,	r8	;

0000413a <.LVL30>:
    413a:	49 93       	cmp.b	#0,	r9	;r3 As==00
    413c:	01 20       	jnz	$+4      	;abs 0x4140

0000413e <.L5>:
    413e:	12 3c       	jmp	$+38     	;abs 0x4164

00004140 <.L10>:
    4140:	09 4e       	mov	r14,	r9	;
    4142:	59 f3       	and.b	#1,	r9	;r3 As==01

00004144 <.Loc.36.2>:
    4144:	09 93       	cmp	#0,	r9	;r3 As==00
    4146:	02 24       	jz	$+6      	;abs 0x414c

00004148 <.Loc.37.2>:
    4148:	0c 5a       	add	r10,	r12	;

0000414a <.LVL31>:
    414a:	0d 6b       	addc	r11,	r13	;

0000414c <.L7>:
    414c:	06 4a       	mov	r10,	r6	;
    414e:	07 4b       	mov	r11,	r7	;
    4150:	06 5a       	add	r10,	r6	;
    4152:	07 6b       	addc	r11,	r7	;
    4154:	0a 46       	mov	r6,	r10	;

00004156 <.LVL33>:
    4156:	0b 47       	mov	r7,	r11	;

00004158 <.LVL34>:
    4158:	12 c3       	clrc			
    415a:	0f 10       	rrc	r15		;
    415c:	0e 10       	rrc	r14		;

0000415e <.LVL35>:
    415e:	e6 3f       	jmp	$-50     	;abs 0x412c

00004160 <__mspabi_func_epilog_7>:
    4160:	34 41       	pop	r4		;

00004162 <__mspabi_func_epilog_6>:
    4162:	35 41       	pop	r5		;

00004164 <__mspabi_func_epilog_5>:
    4164:	36 41       	pop	r6		;

00004166 <__mspabi_func_epilog_4>:
    4166:	37 41       	pop	r7		;

00004168 <__mspabi_func_epilog_3>:
    4168:	38 41       	pop	r8		;

0000416a <__mspabi_func_epilog_2>:
    416a:	39 41       	pop	r9		;

0000416c <__mspabi_func_epilog_1>:
    416c:	3a 41       	pop	r10		;
    416e:	30 41       	ret			

Disassembly of section .stack:

20000000 <.stack>:
	...

