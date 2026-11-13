
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/crc32/crc32.elf:     file format elf32-msp430


Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	07 3c       	jmp	$+16     	;abs 0x4010

Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 2e 40 	call	#16430		;#0x402e
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <putchar_uart>:
    4024:	82 4c 06 00 	mov	r12,	&0x0006	;
    4028:	82 4d 08 00 	mov	r13,	&0x0008	;
    402c:	30 41       	ret			

0000402e <main>:
    402e:	b0 12 22 41 	call	#16674		;#0x4122
    4032:	4c 43       	clr.b	r12		;
    4034:	30 41       	ret			

00004036 <crc32pseudo>:
    4036:	0a 12       	push	r10		;
    4038:	07 12       	push	r7		;
    403a:	06 12       	push	r6		;
    403c:	05 12       	push	r5		;
    403e:	04 12       	push	r4		;
    4040:	31 80 0c 00 	sub	#12,	r1	;#0x000c
    4044:	14 42 00 02 	mov	&0x0200,r4	;0x0200
    4048:	15 42 02 02 	mov	&0x0202,r5	;0x0202
    404c:	7a 40 40 00 	mov.b	#64,	r10	;#0x0040
    4050:	b1 43 04 00 	mov	#-1,	4(r1)	;r3 As==11
    4054:	b1 43 0a 00 	mov	#-1,	10(r1)	;r3 As==11, 0x000a
    4058:	07 4a       	mov	r10,	r7	;

0000405a <.L2>:
    405a:	0c 44       	mov	r4,	r12	;
    405c:	0d 45       	mov	r5,	r13	;
    405e:	b0 12 68 41 	call	#16744		;#0x4168
    4062:	0c 84       	sub	r4,	r12	;
    4064:	0d 75       	subc	r5,	r13	;
    4066:	b0 12 7c 41 	call	#16764		;#0x417c
    406a:	0c 54       	add	r4,	r12	;
    406c:	0d 65       	addc	r5,	r13	;
    406e:	b0 12 6c 41 	call	#16748		;#0x416c
    4072:	0c 54       	add	r4,	r12	;
    4074:	0d 65       	addc	r5,	r13	;
    4076:	b0 12 7c 41 	call	#16764		;#0x417c
    407a:	0e 4c       	mov	r12,	r14	;
    407c:	0f 4d       	mov	r13,	r15	;
    407e:	0e 84       	sub	r4,	r14	;
    4080:	0f 75       	subc	r5,	r15	;
    4082:	81 4e 00 00 	mov	r14,	0(r1)	;
    4086:	81 4f 02 00 	mov	r15,	2(r1)	;
    408a:	0c 4e       	mov	r14,	r12	;
    408c:	0d 4f       	mov	r15,	r13	;
    408e:	b0 12 74 41 	call	#16756		;#0x4174
    4092:	2c 51       	add	@r1,	r12	;
    4094:	81 4c 06 00 	mov	r12,	6(r1)	;
    4098:	1d 61 02 00 	addc	2(r1),	r13	;
    409c:	81 4d 08 00 	mov	r13,	8(r1)	;
    40a0:	1c 41 06 00 	mov	6(r1),	r12	;
    40a4:	1d 41 08 00 	mov	8(r1),	r13	;
    40a8:	0c 5c       	rla	r12		;
    40aa:	0d 6d       	rlc	r13		;
    40ac:	0c 5c       	rla	r12		;
    40ae:	0d 6d       	rlc	r13		;
    40b0:	0c 84       	sub	r4,	r12	;
    40b2:	0d 75       	subc	r5,	r13	;
    40b4:	0c 5c       	rla	r12		;
    40b6:	0d 6d       	rlc	r13		;
    40b8:	0c 5c       	rla	r12		;
    40ba:	0d 6d       	rlc	r13		;
    40bc:	0c 54       	add	r4,	r12	;
    40be:	0d 65       	addc	r5,	r13	;
    40c0:	3c 50 39 30 	add	#12345,	r12	;#0x3039
    40c4:	0d 63       	adc	r13		;
    40c6:	04 4c       	mov	r12,	r4	;
    40c8:	05 4d       	mov	r13,	r5	;
    40ca:	35 f0 ff 7f 	and	#32767,	r5	;#0x7fff
    40ce:	0c 45       	mov	r5,	r12	;
    40d0:	1f 41 04 00 	mov	4(r1),	r15	;
    40d4:	4c ef       	xor.b	r15,	r12	;
    40d6:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    40da:	0c 5c       	rla	r12		;
    40dc:	0c 5c       	rla	r12		;
    40de:	1a 4c e6 41 	mov	16870(r12),r10	;0x041e6
    40e2:	16 4c e8 41 	mov	16872(r12),r6	;0x041e8
    40e6:	0c 4f       	mov	r15,	r12	;
    40e8:	1d 41 0a 00 	mov	10(r1),	r13	;0x0000a
    40ec:	b0 12 b4 41 	call	#16820		;#0x41b4
    40f0:	0a ec       	xor	r12,	r10	;
    40f2:	81 4a 04 00 	mov	r10,	4(r1)	;
    40f6:	06 ed       	xor	r13,	r6	;
    40f8:	81 46 0a 00 	mov	r6,	10(r1)	; 0x000a
    40fc:	37 53       	add	#-1,	r7	;r3 As==11
    40fe:	07 93       	cmp	#0,	r7	;r3 As==00
    4100:	ac 23       	jnz	$-166    	;abs 0x405a
    4102:	82 44 00 02 	mov	r4,	&0x0200	;
    4106:	82 45 02 02 	mov	r5,	&0x0202	;
    410a:	0c 4a       	mov	r10,	r12	;
    410c:	3c e3       	inv	r12		;
    410e:	0d 46       	mov	r6,	r13	;
    4110:	3d e3       	inv	r13		;
    4112:	31 50 0c 00 	add	#12,	r1	;#0x000c
    4116:	34 41       	pop	r4		;
    4118:	35 41       	pop	r5		;
    411a:	36 41       	pop	r6		;
    411c:	37 41       	pop	r7		;
    411e:	3a 41       	pop	r10		;
    4120:	30 41       	ret			

00004122 <benchmark_main>:
    4122:	0a 12       	push	r10		;
    4124:	07 12       	push	r7		;
    4126:	82 43 00 02 	mov	#0,	&0x0200	;r3 As==00
    412a:	82 43 02 02 	mov	#0,	&0x0202	;r3 As==00
    412e:	b0 12 36 40 	call	#16438		;#0x4036
    4132:	07 4c       	mov	r12,	r7	;
    4134:	3a 40 24 40 	mov	#16420,	r10	;#0x4024
    4138:	8a 12       	call	r10		;
    413a:	0c 47       	mov	r7,	r12	;
    413c:	3c f0 ff 7f 	and	#32767,	r12	;#0x7fff
    4140:	4d 43       	clr.b	r13		;
    4142:	8a 12       	call	r10		;
    4144:	4c 43       	clr.b	r12		;
    4146:	37 41       	pop	r7		;
    4148:	3a 41       	pop	r10		;
    414a:	30 41       	ret			

0000414c <__mspabi_slll_15>:
    414c:	0c 5c       	rla	r12		;
    414e:	0d 6d       	rlc	r13		;

00004150 <__mspabi_slll_14>:
    4150:	0c 5c       	rla	r12		;
    4152:	0d 6d       	rlc	r13		;

00004154 <__mspabi_slll_13>:
    4154:	0c 5c       	rla	r12		;
    4156:	0d 6d       	rlc	r13		;

00004158 <__mspabi_slll_12>:
    4158:	0c 5c       	rla	r12		;
    415a:	0d 6d       	rlc	r13		;

0000415c <__mspabi_slll_11>:
    415c:	0c 5c       	rla	r12		;
    415e:	0d 6d       	rlc	r13		;

00004160 <__mspabi_slll_10>:
    4160:	0c 5c       	rla	r12		;
    4162:	0d 6d       	rlc	r13		;

00004164 <__mspabi_slll_9>:
    4164:	0c 5c       	rla	r12		;
    4166:	0d 6d       	rlc	r13		;

00004168 <__mspabi_slll_8>:
    4168:	0c 5c       	rla	r12		;
    416a:	0d 6d       	rlc	r13		;

0000416c <__mspabi_slll_7>:
    416c:	0c 5c       	rla	r12		;
    416e:	0d 6d       	rlc	r13		;

00004170 <__mspabi_slll_6>:
    4170:	0c 5c       	rla	r12		;
    4172:	0d 6d       	rlc	r13		;

00004174 <__mspabi_slll_5>:
    4174:	0c 5c       	rla	r12		;
    4176:	0d 6d       	rlc	r13		;

00004178 <__mspabi_slll_4>:
    4178:	0c 5c       	rla	r12		;
    417a:	0d 6d       	rlc	r13		;

0000417c <__mspabi_slll_3>:
    417c:	0c 5c       	rla	r12		;
    417e:	0d 6d       	rlc	r13		;

00004180 <__mspabi_slll_2>:
    4180:	0c 5c       	rla	r12		;
    4182:	0d 6d       	rlc	r13		;

00004184 <__mspabi_slll_1>:
    4184:	0c 5c       	rla	r12		;
    4186:	0d 6d       	rlc	r13		;
    4188:	30 41       	ret			

0000418a <__mspabi_srll_15>:
    418a:	12 c3       	clrc			
    418c:	0d 10       	rrc	r13		;
    418e:	0c 10       	rrc	r12		;

00004190 <__mspabi_srll_14>:
    4190:	12 c3       	clrc			
    4192:	0d 10       	rrc	r13		;
    4194:	0c 10       	rrc	r12		;

00004196 <__mspabi_srll_13>:
    4196:	12 c3       	clrc			
    4198:	0d 10       	rrc	r13		;
    419a:	0c 10       	rrc	r12		;

0000419c <__mspabi_srll_12>:
    419c:	12 c3       	clrc			
    419e:	0d 10       	rrc	r13		;
    41a0:	0c 10       	rrc	r12		;

000041a2 <__mspabi_srll_11>:
    41a2:	12 c3       	clrc			
    41a4:	0d 10       	rrc	r13		;
    41a6:	0c 10       	rrc	r12		;

000041a8 <__mspabi_srll_10>:
    41a8:	12 c3       	clrc			
    41aa:	0d 10       	rrc	r13		;
    41ac:	0c 10       	rrc	r12		;

000041ae <__mspabi_srll_9>:
    41ae:	12 c3       	clrc			
    41b0:	0d 10       	rrc	r13		;
    41b2:	0c 10       	rrc	r12		;

000041b4 <__mspabi_srll_8>:
    41b4:	12 c3       	clrc			
    41b6:	0d 10       	rrc	r13		;
    41b8:	0c 10       	rrc	r12		;

000041ba <__mspabi_srll_7>:
    41ba:	12 c3       	clrc			
    41bc:	0d 10       	rrc	r13		;
    41be:	0c 10       	rrc	r12		;

000041c0 <__mspabi_srll_6>:
    41c0:	12 c3       	clrc			
    41c2:	0d 10       	rrc	r13		;
    41c4:	0c 10       	rrc	r12		;

000041c6 <__mspabi_srll_5>:
    41c6:	12 c3       	clrc			
    41c8:	0d 10       	rrc	r13		;
    41ca:	0c 10       	rrc	r12		;

000041cc <__mspabi_srll_4>:
    41cc:	12 c3       	clrc			
    41ce:	0d 10       	rrc	r13		;
    41d0:	0c 10       	rrc	r12		;

000041d2 <__mspabi_srll_3>:
    41d2:	12 c3       	clrc			
    41d4:	0d 10       	rrc	r13		;
    41d6:	0c 10       	rrc	r12		;

000041d8 <__mspabi_srll_2>:
    41d8:	12 c3       	clrc			
    41da:	0d 10       	rrc	r13		;
    41dc:	0c 10       	rrc	r12		;

000041de <__mspabi_srll_1>:
    41de:	12 c3       	clrc			
    41e0:	0d 10       	rrc	r13		;
    41e2:	0c 10       	rrc	r12		;
    41e4:	30 41       	ret			
