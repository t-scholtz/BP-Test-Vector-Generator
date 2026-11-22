
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/intAVG/intAVG.elf:     file format elf32-msp430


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
    4038:	b0 12 88 41 	call	#16776		;#0x4188
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <udivmod32>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	05 12       	push	r5		;
    4048:	04 12       	push	r4		;
    404a:	06 4c       	mov	r12,	r6	;
    404c:	07 4d       	mov	r13,	r7	;
    404e:	0f 9d       	cmp	r13,	r15	;
    4050:	1a 2c       	jc	$+54     	;abs 0x4086

00004052 <.L18>:
    4052:	0f 93       	cmp	#0,	r15	;r3 As==00
    4054:	50 38       	jl	$+162    	;abs 0x40f6
    4056:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4058:	4b 43       	clr.b	r11		;
    405a:	0d 47       	mov	r7,	r13	;

0000405c <.L10>:
    405c:	04 4e       	mov	r14,	r4	;
    405e:	05 4f       	mov	r15,	r5	;
    4060:	04 5e       	add	r14,	r4	;
    4062:	05 6f       	addc	r15,	r5	;
    4064:	0e 44       	mov	r4,	r14	;
    4066:	0f 45       	mov	r5,	r15	;
    4068:	04 4a       	mov	r10,	r4	;
    406a:	05 4b       	mov	r11,	r5	;
    406c:	04 5a       	add	r10,	r4	;
    406e:	05 6b       	addc	r11,	r5	;
    4070:	0a 44       	mov	r4,	r10	;
    4072:	0b 45       	mov	r5,	r11	;
    4074:	0f 97       	cmp	r7,	r15	;
    4076:	0e 2c       	jc	$+30     	;abs 0x4094

00004078 <.L5>:
    4078:	0c 4a       	mov	r10,	r12	;
    407a:	0c db       	bis	r11,	r12	;
    407c:	0c 93       	cmp	#0,	r12	;r3 As==00
    407e:	2d 24       	jz	$+92     	;abs 0x40da
    4080:	0f 93       	cmp	#0,	r15	;r3 As==00
    4082:	ec 37       	jge	$-38     	;abs 0x405c
    4084:	0f 3c       	jmp	$+32     	;abs 0x40a4

00004086 <.L24>:
    4086:	0d 9f       	cmp	r15,	r13	;
    4088:	02 20       	jnz	$+6      	;abs 0x408e
    408a:	0e 9c       	cmp	r12,	r14	;
    408c:	e2 2b       	jnc	$-58     	;abs 0x4052

0000408e <.L15>:
    408e:	5a 43       	mov.b	#1,	r10	;r3 As==01
    4090:	4b 43       	clr.b	r11		;
    4092:	08 3c       	jmp	$+18     	;abs 0x40a4

00004094 <.L25>:
    4094:	0d 9f       	cmp	r15,	r13	;
    4096:	02 20       	jnz	$+6      	;abs 0x409c
    4098:	0e 96       	cmp	r6,	r14	;
    409a:	ee 2b       	jnc	$-34     	;abs 0x4078

0000409c <.L19>:
    409c:	0c 4a       	mov	r10,	r12	;
    409e:	0c db       	bis	r11,	r12	;
    40a0:	0c 93       	cmp	#0,	r12	;r3 As==00
    40a2:	03 24       	jz	$+8      	;abs 0x40aa

000040a4 <.L7>:
    40a4:	4c 43       	clr.b	r12		;
    40a6:	4d 43       	clr.b	r13		;
    40a8:	11 3c       	jmp	$+36     	;abs 0x40cc

000040aa <.L26>:
    40aa:	0c 4a       	mov	r10,	r12	;
    40ac:	0d 4b       	mov	r11,	r13	;
    40ae:	17 3c       	jmp	$+48     	;abs 0x40de

000040b0 <.L20>:
    40b0:	06 8e       	sub	r14,	r6	;
    40b2:	07 7f       	subc	r15,	r7	;
    40b4:	0c da       	bis	r10,	r12	;
    40b6:	0d db       	bis	r11,	r13	;

000040b8 <.L12>:
    40b8:	12 c3       	clrc			
    40ba:	0b 10       	rrc	r11		;
    40bc:	0a 10       	rrc	r10		;
    40be:	12 c3       	clrc			
    40c0:	0f 10       	rrc	r15		;
    40c2:	0e 10       	rrc	r14		;
    40c4:	05 4a       	mov	r10,	r5	;
    40c6:	05 db       	bis	r11,	r5	;
    40c8:	05 93       	cmp	#0,	r5	;r3 As==00
    40ca:	09 24       	jz	$+20     	;abs 0x40de

000040cc <.L14>:
    40cc:	07 9f       	cmp	r15,	r7	;
    40ce:	f4 2b       	jnc	$-22     	;abs 0x40b8
    40d0:	0f 97       	cmp	r7,	r15	;
    40d2:	ee 23       	jnz	$-34     	;abs 0x40b0
    40d4:	06 9e       	cmp	r14,	r6	;
    40d6:	f0 2b       	jnc	$-30     	;abs 0x40b8
    40d8:	eb 3f       	jmp	$-40     	;abs 0x40b0

000040da <.L17>:
    40da:	0c 4a       	mov	r10,	r12	;
    40dc:	0d 4b       	mov	r11,	r13	;

000040de <.L8>:
    40de:	1e 41 0c 00 	mov	12(r1),	r14	;0x0000c
    40e2:	8e 46 00 00 	mov	r6,	0(r14)	;
    40e6:	8e 47 02 00 	mov	r7,	2(r14)	;
    40ea:	34 41       	pop	r4		;
    40ec:	35 41       	pop	r5		;
    40ee:	36 41       	pop	r6		;
    40f0:	37 41       	pop	r7		;
    40f2:	3a 41       	pop	r10		;
    40f4:	30 41       	ret			

000040f6 <.L16>:
    40f6:	5a 43       	mov.b	#1,	r10	;r3 As==01
    40f8:	4b 43       	clr.b	r11		;
    40fa:	d4 3f       	jmp	$-86     	;abs 0x40a4

000040fc <__mspabi_divli>:
    40fc:	0a 12       	push	r10		;
    40fe:	07 12       	push	r7		;
    4100:	06 12       	push	r6		;
    4102:	05 12       	push	r5		;
    4104:	04 12       	push	r4		;
    4106:	31 80 0a 00 	sub	#10,	r1	;#0x000a
    410a:	06 4c       	mov	r12,	r6	;
    410c:	07 4d       	mov	r13,	r7	;
    410e:	81 4e 02 00 	mov	r14,	2(r1)	;
    4112:	81 4f 04 00 	mov	r15,	4(r1)	;
    4116:	0d 93       	cmp	#0,	r13	;r3 As==00
    4118:	2b 38       	jl	$+88     	;abs 0x4170

0000411a <.L40>:
    411a:	15 41 04 00 	mov	4(r1),	r5	;
    411e:	1e 41 02 00 	mov	2(r1),	r14	;
    4122:	1f 41 04 00 	mov	4(r1),	r15	;
    4126:	05 93       	cmp	#0,	r5	;r3 As==00
    4128:	28 38       	jl	$+82     	;abs 0x417a

0000412a <.L43>:
    412a:	7a 40 06 00 	mov.b	#6,	r10	;
    412e:	0a 51       	add	r1,	r10	;
    4130:	81 4a 00 00 	mov	r10,	0(r1)	;
    4134:	b0 12 40 40 	call	#16448		;#0x4040
    4138:	04 4c       	mov	r12,	r4	;
    413a:	05 4d       	mov	r13,	r5	;
    413c:	0c 47       	mov	r7,	r12	;
    413e:	b0 12 c2 41 	call	#16834		;#0x41c2
    4142:	47 4c       	mov.b	r12,	r7	;
    4144:	1c 41 04 00 	mov	4(r1),	r12	;
    4148:	b0 12 c2 41 	call	#16834		;#0x41c2
    414c:	47 9c       	cmp.b	r12,	r7	;
    414e:	06 24       	jz	$+14     	;abs 0x415c
    4150:	4c 43       	clr.b	r12		;
    4152:	4d 43       	clr.b	r13		;
    4154:	0c 84       	sub	r4,	r12	;
    4156:	0d 75       	subc	r5,	r13	;
    4158:	04 4c       	mov	r12,	r4	;
    415a:	05 4d       	mov	r13,	r5	;

0000415c <.L44>:
    415c:	0c 44       	mov	r4,	r12	;
    415e:	0d 45       	mov	r5,	r13	;
    4160:	31 50 0a 00 	add	#10,	r1	;#0x000a
    4164:	34 41       	pop	r4		;
    4166:	35 41       	pop	r5		;
    4168:	36 41       	pop	r6		;
    416a:	37 41       	pop	r7		;
    416c:	3a 41       	pop	r10		;
    416e:	30 41       	ret			

00004170 <.L45>:
    4170:	4c 43       	clr.b	r12		;
    4172:	4d 43       	clr.b	r13		;
    4174:	0c 86       	sub	r6,	r12	;
    4176:	0d 77       	subc	r7,	r13	;
    4178:	d0 3f       	jmp	$-94     	;abs 0x411a

0000417a <.L46>:
    417a:	4e 43       	clr.b	r14		;
    417c:	4f 43       	clr.b	r15		;
    417e:	1e 81 02 00 	sub	2(r1),	r14	;
    4182:	1f 71 04 00 	subc	4(r1),	r15	;
    4186:	d1 3f       	jmp	$-92     	;abs 0x412a

00004188 <benchmark_main>:
    4188:	0a 12       	push	r10		;
    418a:	07 12       	push	r7		;
    418c:	06 12       	push	r6		;
    418e:	4a 43       	clr.b	r10		;
    4190:	46 43       	clr.b	r6		;
    4192:	47 43       	clr.b	r7		;

00004194 <.L2>:
    4194:	b0 12 24 40 	call	#16420		;#0x4024
    4198:	06 5c       	add	r12,	r6	;
    419a:	07 6d       	addc	r13,	r7	;
    419c:	1a 53       	inc	r10		;
    419e:	3a 90 0a 00 	cmp	#10,	r10	;#0x000a
    41a2:	f8 23       	jnz	$-14     	;abs 0x4194
    41a4:	7e 40 0a 00 	mov.b	#10,	r14	;#0x000a
    41a8:	4f 43       	clr.b	r15		;
    41aa:	0c 46       	mov	r6,	r12	;
    41ac:	0d 47       	mov	r7,	r13	;
    41ae:	b0 12 fc 40 	call	#16636		;#0x40fc
    41b2:	b0 12 2e 40 	call	#16430		;#0x402e
    41b6:	4c 43       	clr.b	r12		;
    41b8:	4d 43       	clr.b	r13		;
    41ba:	36 41       	pop	r6		;
    41bc:	37 41       	pop	r7		;
    41be:	3a 41       	pop	r10		;
    41c0:	30 41       	ret			

000041c2 <__mspabi_srli_15>:
    41c2:	12 c3       	clrc			
    41c4:	0c 10       	rrc	r12		;

000041c6 <__mspabi_srli_14>:
    41c6:	12 c3       	clrc			
    41c8:	0c 10       	rrc	r12		;

000041ca <__mspabi_srli_13>:
    41ca:	12 c3       	clrc			
    41cc:	0c 10       	rrc	r12		;

000041ce <__mspabi_srli_12>:
    41ce:	12 c3       	clrc			
    41d0:	0c 10       	rrc	r12		;

000041d2 <__mspabi_srli_11>:
    41d2:	12 c3       	clrc			
    41d4:	0c 10       	rrc	r12		;

000041d6 <__mspabi_srli_10>:
    41d6:	12 c3       	clrc			
    41d8:	0c 10       	rrc	r12		;

000041da <__mspabi_srli_9>:
    41da:	12 c3       	clrc			
    41dc:	0c 10       	rrc	r12		;

000041de <__mspabi_srli_8>:
    41de:	12 c3       	clrc			
    41e0:	0c 10       	rrc	r12		;

000041e2 <__mspabi_srli_7>:
    41e2:	12 c3       	clrc			
    41e4:	0c 10       	rrc	r12		;

000041e6 <__mspabi_srli_6>:
    41e6:	12 c3       	clrc			
    41e8:	0c 10       	rrc	r12		;

000041ea <__mspabi_srli_5>:
    41ea:	12 c3       	clrc			
    41ec:	0c 10       	rrc	r12		;

000041ee <__mspabi_srli_4>:
    41ee:	12 c3       	clrc			
    41f0:	0c 10       	rrc	r12		;

000041f2 <__mspabi_srli_3>:
    41f2:	12 c3       	clrc			
    41f4:	0c 10       	rrc	r12		;

000041f6 <__mspabi_srli_2>:
    41f6:	12 c3       	clrc			
    41f8:	0c 10       	rrc	r12		;

000041fa <__mspabi_srli_1>:
    41fa:	12 c3       	clrc			
    41fc:	0c 10       	rrc	r12		;
    41fe:	30 41       	ret			
