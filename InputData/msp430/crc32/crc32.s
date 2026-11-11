
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/crc32/crc32.elf:     file format elf32-msp430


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
    4038:	b0 12 2c 41 	call	#16684		;#0x412c
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <crc32pseudo>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    404e:	14 42 00 02 	mov	&0x0200,r4	;0x0200
    4052:	15 42 02 02 	mov	&0x0202,r5	;0x0202
    4056:	7a 40 40 00 	mov.b	#64,	r10	;#0x0040
    405a:	b1 43 04 00 	mov	#-1,	4(r1)	;r3 As==11
    405e:	b1 43 0a 00 	mov	#-1,	10(r1)	;r3 As==11, 0x000a
    4062:	07 4a       	mov	r10,	r7	;

00004064 <.L2>:
    4064:	0c 44       	mov	r4,	r12	;
    4066:	0d 45       	mov	r5,	r13	;
    4068:	b0 12 7a 41 	call	#16762		;#0x417a
    406c:	0c 84       	sub	r4,	r12	;
    406e:	0d 75       	subc	r5,	r13	;
    4070:	b0 12 8e 41 	call	#16782		;#0x418e
    4074:	0c 54       	add	r4,	r12	;
    4076:	0d 65       	addc	r5,	r13	;
    4078:	b0 12 7e 41 	call	#16766		;#0x417e
    407c:	0c 54       	add	r4,	r12	;
    407e:	0d 65       	addc	r5,	r13	;
    4080:	b0 12 8e 41 	call	#16782		;#0x418e
    4084:	0e 4c       	mov	r12,	r14	;
    4086:	0f 4d       	mov	r13,	r15	;
    4088:	0e 84       	sub	r4,	r14	;
    408a:	0f 75       	subc	r5,	r15	;
    408c:	81 4e 00 00 	mov	r14,	0(r1)	;
    4090:	81 4f 02 00 	mov	r15,	2(r1)	;
    4094:	0c 4e       	mov	r14,	r12	;
    4096:	0d 4f       	mov	r15,	r13	;
    4098:	b0 12 86 41 	call	#16774		;#0x4186
    409c:	2c 51       	add	@r1,	r12	;
    409e:	81 4c 06 00 	mov	r12,	6(r1)	;
    40a2:	1d 61 02 00 	addc	2(r1),	r13	;
    40a6:	81 4d 08 00 	mov	r13,	8(r1)	;
    40aa:	1c 41 06 00 	mov	6(r1),	r12	;
    40ae:	1d 41 08 00 	mov	8(r1),	r13	;
    40b2:	0c 5c       	rla	r12		;
    40b4:	0d 6d       	rlc	r13		;
    40b6:	0c 5c       	rla	r12		;
    40b8:	0d 6d       	rlc	r13		;
    40ba:	0c 84       	sub	r4,	r12	;
    40bc:	0d 75       	subc	r5,	r13	;
    40be:	0c 5c       	rla	r12		;
    40c0:	0d 6d       	rlc	r13		;
    40c2:	0c 5c       	rla	r12		;
    40c4:	0d 6d       	rlc	r13		;
    40c6:	0c 54       	add	r4,	r12	;
    40c8:	0d 65       	addc	r5,	r13	;
    40ca:	3c 50 39 30 	add	#12345,	r12	;#0x3039
    40ce:	0d 63       	adc	r13		;
    40d0:	04 4c       	mov	r12,	r4	;
    40d2:	05 4d       	mov	r13,	r5	;
    40d4:	35 f0 ff 7f 	and	#32767,	r5	;#0x7fff
    40d8:	0c 45       	mov	r5,	r12	;
    40da:	1f 41 04 00 	mov	4(r1),	r15	;
    40de:	4c ef       	xor.b	r15,	r12	;
    40e0:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    40e4:	0c 5c       	rla	r12		;
    40e6:	0c 5c       	rla	r12		;
    40e8:	1a 4c f8 41 	mov	16888(r12),r10	;0x041f8
    40ec:	16 4c fa 41 	mov	16890(r12),r6	;0x041fa
    40f0:	0c 4f       	mov	r15,	r12	;
    40f2:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    40f6:	b0 12 c6 41 	call	#16838		;#0x41c6
    40fa:	0a ec       	xor	r12,	r10	;
    40fc:	81 4a 04 00 	mov	r10,	4(r1)	;
    4100:	06 ed       	xor	r13,	r6	;
    4102:	81 46 0a 00 	mov	r6,	10(r1)	; 0x000a
    4106:	37 53       	add	#-1,	r7	;r3 As==11
    4108:	07 93       	cmp	#0,	r7	;r3 As==00
    410a:	ac 23       	jnz	$-166    	;abs 0x4064
    410c:	82 44 00 02 	mov	r4,	&0x0200	;
    4110:	82 45 02 02 	mov	r5,	&0x0202	;
    4114:	0c 4a       	mov	r10,	r12	;
    4116:	3c e3       	inv	r12		;
    4118:	0d 46       	mov	r6,	r13	;
    411a:	3d e3       	inv	r13		;
    411c:	31 50 0c 00 	add	#12,	r1	;#0x000c
    4120:	34 41       	pop	r4		;
    4122:	35 41       	pop	r5		;
    4124:	36 41       	pop	r6		;
    4126:	37 41       	pop	r7		;
    4128:	3a 41       	pop	r10		;
    412a:	30 41       	ret			

0000412c <benchmark_main>:
    412c:	0a 12       	push	r10		;
    412e:	07 12       	push	r7		;
    4130:	b0 12 24 40 	call	#16420		;#0x4024
    4134:	82 4c 00 02 	mov	r12,	&0x0200	;
    4138:	3d f0 ff 7f 	and	#32767,	r13	;#0x7fff
    413c:	82 4d 02 02 	mov	r13,	&0x0202	;
    4140:	b0 12 40 40 	call	#16448		;#0x4040
    4144:	07 4c       	mov	r12,	r7	;
    4146:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    414a:	8a 12       	call	r10		;
    414c:	0c 47       	mov	r7,	r12	;
    414e:	3c f0 ff 7f 	and	#32767,	r12	;#0x7fff
    4152:	4d 43       	clr.b	r13		;
    4154:	8a 12       	call	r10		;
    4156:	4c 43       	clr.b	r12		;
    4158:	37 41       	pop	r7		;
    415a:	3a 41       	pop	r10		;
    415c:	30 41       	ret			

0000415e <__mspabi_slll_15>:
    415e:	0c 5c       	rla	r12		;
    4160:	0d 6d       	rlc	r13		;

00004162 <__mspabi_slll_14>:
    4162:	0c 5c       	rla	r12		;
    4164:	0d 6d       	rlc	r13		;

00004166 <__mspabi_slll_13>:
    4166:	0c 5c       	rla	r12		;
    4168:	0d 6d       	rlc	r13		;

0000416a <__mspabi_slll_12>:
    416a:	0c 5c       	rla	r12		;
    416c:	0d 6d       	rlc	r13		;

0000416e <__mspabi_slll_11>:
    416e:	0c 5c       	rla	r12		;
    4170:	0d 6d       	rlc	r13		;

00004172 <__mspabi_slll_10>:
    4172:	0c 5c       	rla	r12		;
    4174:	0d 6d       	rlc	r13		;

00004176 <__mspabi_slll_9>:
    4176:	0c 5c       	rla	r12		;
    4178:	0d 6d       	rlc	r13		;

0000417a <__mspabi_slll_8>:
    417a:	0c 5c       	rla	r12		;
    417c:	0d 6d       	rlc	r13		;

0000417e <__mspabi_slll_7>:
    417e:	0c 5c       	rla	r12		;
    4180:	0d 6d       	rlc	r13		;

00004182 <__mspabi_slll_6>:
    4182:	0c 5c       	rla	r12		;
    4184:	0d 6d       	rlc	r13		;

00004186 <__mspabi_slll_5>:
    4186:	0c 5c       	rla	r12		;
    4188:	0d 6d       	rlc	r13		;

0000418a <__mspabi_slll_4>:
    418a:	0c 5c       	rla	r12		;
    418c:	0d 6d       	rlc	r13		;

0000418e <__mspabi_slll_3>:
    418e:	0c 5c       	rla	r12		;
    4190:	0d 6d       	rlc	r13		;

00004192 <__mspabi_slll_2>:
    4192:	0c 5c       	rla	r12		;
    4194:	0d 6d       	rlc	r13		;

00004196 <__mspabi_slll_1>:
    4196:	0c 5c       	rla	r12		;
    4198:	0d 6d       	rlc	r13		;
    419a:	30 41       	ret			

0000419c <__mspabi_srll_15>:
    419c:	12 c3       	clrc			
    419e:	0d 10       	rrc	r13		;
    41a0:	0c 10       	rrc	r12		;

000041a2 <__mspabi_srll_14>:
    41a2:	12 c3       	clrc			
    41a4:	0d 10       	rrc	r13		;
    41a6:	0c 10       	rrc	r12		;

000041a8 <__mspabi_srll_13>:
    41a8:	12 c3       	clrc			
    41aa:	0d 10       	rrc	r13		;
    41ac:	0c 10       	rrc	r12		;

000041ae <__mspabi_srll_12>:
    41ae:	12 c3       	clrc			
    41b0:	0d 10       	rrc	r13		;
    41b2:	0c 10       	rrc	r12		;

000041b4 <__mspabi_srll_11>:
    41b4:	12 c3       	clrc			
    41b6:	0d 10       	rrc	r13		;
    41b8:	0c 10       	rrc	r12		;

000041ba <__mspabi_srll_10>:
    41ba:	12 c3       	clrc			
    41bc:	0d 10       	rrc	r13		;
    41be:	0c 10       	rrc	r12		;

000041c0 <__mspabi_srll_9>:
    41c0:	12 c3       	clrc			
    41c2:	0d 10       	rrc	r13		;
    41c4:	0c 10       	rrc	r12		;

000041c6 <__mspabi_srll_8>:
    41c6:	12 c3       	clrc			
    41c8:	0d 10       	rrc	r13		;
    41ca:	0c 10       	rrc	r12		;

000041cc <__mspabi_srll_7>:
    41cc:	12 c3       	clrc			
    41ce:	0d 10       	rrc	r13		;
    41d0:	0c 10       	rrc	r12		;

000041d2 <__mspabi_srll_6>:
    41d2:	12 c3       	clrc			
    41d4:	0d 10       	rrc	r13		;
    41d6:	0c 10       	rrc	r12		;

000041d8 <__mspabi_srll_5>:
    41d8:	12 c3       	clrc			
    41da:	0d 10       	rrc	r13		;
    41dc:	0c 10       	rrc	r12		;

000041de <__mspabi_srll_4>:
    41de:	12 c3       	clrc			
    41e0:	0d 10       	rrc	r13		;
    41e2:	0c 10       	rrc	r12		;

000041e4 <__mspabi_srll_3>:
    41e4:	12 c3       	clrc			
    41e6:	0d 10       	rrc	r13		;
    41e8:	0c 10       	rrc	r12		;

000041ea <__mspabi_srll_2>:
    41ea:	12 c3       	clrc			
    41ec:	0d 10       	rrc	r13		;
    41ee:	0c 10       	rrc	r12		;

000041f0 <__mspabi_srll_1>:
    41f0:	12 c3       	clrc			
    41f2:	0d 10       	rrc	r13		;
    41f4:	0c 10       	rrc	r12		;
    41f6:	30 41       	ret			
