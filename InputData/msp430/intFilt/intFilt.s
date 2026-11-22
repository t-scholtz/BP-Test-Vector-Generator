
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/intFilt/intFilt.elf:     file format elf32-msp430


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
    4038:	b0 12 90 40 	call	#16528		;#0x4090
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <__mspabi_mpyl>:
    4040:	0a 12       	push	r10		;
    4042:	07 12       	push	r7		;
    4044:	06 12       	push	r6		;
    4046:	0a 4c       	mov	r12,	r10	;
    4048:	0b 4d       	mov	r13,	r11	;
    404a:	0c 4e       	mov	r14,	r12	;
    404c:	0c df       	bis	r15,	r12	;
    404e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4050:	17 24       	jz	$+48     	;abs 0x4080
    4052:	46 43       	clr.b	r6		;
    4054:	47 43       	clr.b	r7		;
    4056:	0d 3c       	jmp	$+28     	;abs 0x4072

00004058 <.L30>:
    4058:	0c 4a       	mov	r10,	r12	;
    405a:	0d 4b       	mov	r11,	r13	;
    405c:	0c 5a       	add	r10,	r12	;
    405e:	0d 6b       	addc	r11,	r13	;
    4060:	0a 4c       	mov	r12,	r10	;
    4062:	0b 4d       	mov	r13,	r11	;
    4064:	12 c3       	clrc			
    4066:	0f 10       	rrc	r15		;
    4068:	0e 10       	rrc	r14		;
    406a:	0d 4e       	mov	r14,	r13	;
    406c:	0d df       	bis	r15,	r13	;
    406e:	0d 93       	cmp	#0,	r13	;r3 As==00
    4070:	09 24       	jz	$+20     	;abs 0x4084

00004072 <.L32>:
    4072:	0c 4e       	mov	r14,	r12	;
    4074:	5c f3       	and.b	#1,	r12	;r3 As==01
    4076:	0c 93       	cmp	#0,	r12	;r3 As==00
    4078:	ef 27       	jz	$-32     	;abs 0x4058
    407a:	06 5a       	add	r10,	r6	;
    407c:	07 6b       	addc	r11,	r7	;
    407e:	ec 3f       	jmp	$-38     	;abs 0x4058

00004080 <.L33>:
    4080:	06 4e       	mov	r14,	r6	;
    4082:	07 4f       	mov	r15,	r7	;

00004084 <.L27>:
    4084:	0c 46       	mov	r6,	r12	;
    4086:	0d 47       	mov	r7,	r13	;
    4088:	36 41       	pop	r6		;
    408a:	37 41       	pop	r7		;
    408c:	3a 41       	pop	r10		;
    408e:	30 41       	ret			

00004090 <benchmark_main>:
    4090:	0a 12       	push	r10		;
    4092:	07 12       	push	r7		;
    4094:	06 12       	push	r6		;
    4096:	05 12       	push	r5		;
    4098:	04 12       	push	r4		;
    409a:	31 80 30 00 	sub	#48,	r1	;#0x0030
    409e:	81 43 12 00 	mov	#0,	18(r1)	;r3 As==00, 0x0012
    40a2:	81 43 14 00 	mov	#0,	20(r1)	;r3 As==00, 0x0014
    40a6:	81 43 16 00 	mov	#0,	22(r1)	;r3 As==00, 0x0016
    40aa:	81 43 18 00 	mov	#0,	24(r1)	;r3 As==00, 0x0018
    40ae:	81 43 1a 00 	mov	#0,	26(r1)	;r3 As==00, 0x001a
    40b2:	81 43 1c 00 	mov	#0,	28(r1)	;r3 As==00, 0x001c
    40b6:	81 43 1e 00 	mov	#0,	30(r1)	;r3 As==00, 0x001e
    40ba:	81 43 20 00 	mov	#0,	32(r1)	;r3 As==00, 0x0020
    40be:	81 43 22 00 	mov	#0,	34(r1)	;r3 As==00, 0x0022
    40c2:	81 43 24 00 	mov	#0,	36(r1)	;r3 As==00, 0x0024
    40c6:	81 43 26 00 	mov	#0,	38(r1)	;r3 As==00, 0x0026
    40ca:	81 43 28 00 	mov	#0,	40(r1)	;r3 As==00, 0x0028
    40ce:	81 43 2a 00 	mov	#0,	42(r1)	;r3 As==00, 0x002a
    40d2:	81 43 2c 00 	mov	#0,	44(r1)	;r3 As==00, 0x002c
    40d6:	81 43 2e 00 	mov	#0,	46(r1)	;r3 As==00, 0x002e
    40da:	0a 41       	mov	r1,	r10	;
    40dc:	3a 50 18 00 	add	#24,	r10	;#0x0018
    40e0:	05 41       	mov	r1,	r5	;
    40e2:	35 50 12 00 	add	#18,	r5	;#0x0012
    40e6:	04 41       	mov	r1,	r4	;
    40e8:	34 50 30 00 	add	#48,	r4	;#0x0030

000040ec <.L2>:
    40ec:	b0 12 24 40 	call	#16420		;#0x4024
    40f0:	8a 4c 00 00 	mov	r12,	0(r10)	;
    40f4:	2a 53       	incd	r10		;
    40f6:	0a 94       	cmp	r4,	r10	;
    40f8:	f9 23       	jnz	$-12     	;abs 0x40ec
    40fa:	34 40 24 40 	mov	#16420,	r4	;#0x4024
    40fe:	84 12       	call	r4		;
    4100:	06 4c       	mov	r12,	r6	;
    4102:	84 12       	call	r4		;
    4104:	07 4c       	mov	r12,	r7	;
    4106:	84 12       	call	r4		;
    4108:	0a 4c       	mov	r12,	r10	;
    410a:	84 12       	call	r4		;
    410c:	0b 45       	mov	r5,	r11	;
    410e:	3b 50 18 00 	add	#24,	r11	;#0x0018
    4112:	81 4b 00 00 	mov	r11,	0(r1)	;
    4116:	0d 46       	mov	r6,	r13	;
    4118:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    411c:	0e 7e       	subc	r14,	r14	;
    411e:	3e e3       	inv	r14		;
    4120:	81 4d 02 00 	mov	r13,	2(r1)	;
    4124:	81 4e 04 00 	mov	r14,	4(r1)	;
    4128:	0d 47       	mov	r7,	r13	;
    412a:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    412e:	0e 7e       	subc	r14,	r14	;
    4130:	3e e3       	inv	r14		;
    4132:	81 4d 06 00 	mov	r13,	6(r1)	;
    4136:	81 4e 08 00 	mov	r14,	8(r1)	;
    413a:	0d 4a       	mov	r10,	r13	;
    413c:	3d b0 00 80 	bit	#-32768,r13	;#0x8000
    4140:	0e 7e       	subc	r14,	r14	;
    4142:	3e e3       	inv	r14		;
    4144:	81 4d 0a 00 	mov	r13,	10(r1)	; 0x000a
    4148:	81 4e 0c 00 	mov	r14,	12(r1)	; 0x000c
    414c:	0a 4c       	mov	r12,	r10	;
    414e:	3a b0 00 80 	bit	#-32768,r10	;#0x8000
    4152:	0b 7b       	subc	r11,	r11	;
    4154:	3b e3       	inv	r11		;
    4156:	81 4a 0e 00 	mov	r10,	14(r1)	; 0x000e
    415a:	81 4b 10 00 	mov	r11,	16(r1)	; 0x0010

0000415e <.L3>:
    415e:	06 45       	mov	r5,	r6	;
    4160:	25 53       	incd	r5		;
    4162:	37 40 40 40 	mov	#16448,	r7	;#0x4040
    4166:	1e 41 02 00 	mov	2(r1),	r14	;
    416a:	1f 41 04 00 	mov	4(r1),	r15	;
    416e:	1b 46 06 00 	mov	6(r6),	r11	;
    4172:	0c 4b       	mov	r11,	r12	;
    4174:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4178:	0d 7d       	subc	r13,	r13	;
    417a:	3d e3       	inv	r13		;
    417c:	87 12       	call	r7		;
    417e:	0a 4c       	mov	r12,	r10	;
    4180:	04 4d       	mov	r13,	r4	;
    4182:	1e 41 06 00 	mov	6(r1),	r14	;
    4186:	1f 41 08 00 	mov	8(r1),	r15	;
    418a:	1b 46 04 00 	mov	4(r6),	r11	;
    418e:	0c 4b       	mov	r11,	r12	;
    4190:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    4194:	0d 7d       	subc	r13,	r13	;
    4196:	3d e3       	inv	r13		;
    4198:	87 12       	call	r7		;
    419a:	0a 5c       	add	r12,	r10	;
    419c:	04 6d       	addc	r13,	r4	;
    419e:	1e 41 0a 00 	mov	10(r1),	r14	;0x0000a
    41a2:	1f 41 0c 00 	mov	12(r1),	r15	;0x0000c
    41a6:	1b 46 02 00 	mov	2(r6),	r11	;
    41aa:	0c 4b       	mov	r11,	r12	;
    41ac:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    41b0:	0d 7d       	subc	r13,	r13	;
    41b2:	3d e3       	inv	r13		;
    41b4:	87 12       	call	r7		;
    41b6:	0a 5c       	add	r12,	r10	;
    41b8:	04 6d       	addc	r13,	r4	;
    41ba:	1e 41 0e 00 	mov	14(r1),	r14	;0x0000e
    41be:	1f 41 10 00 	mov	16(r1),	r15	;0x00010
    41c2:	26 46       	mov	@r6,	r6	;
    41c4:	0c 46       	mov	r6,	r12	;
    41c6:	3c b0 00 80 	bit	#-32768,r12	;#0x8000
    41ca:	0d 7d       	subc	r13,	r13	;
    41cc:	3d e3       	inv	r13		;
    41ce:	87 12       	call	r7		;
    41d0:	0c 5a       	add	r10,	r12	;
    41d2:	0d 64       	addc	r4,	r13	;
    41d4:	b0 12 2e 40 	call	#16430		;#0x402e
    41d8:	25 91       	cmp	@r1,	r5	;
    41da:	c1 23       	jnz	$-124    	;abs 0x415e
    41dc:	4c 43       	clr.b	r12		;
    41de:	4d 43       	clr.b	r13		;
    41e0:	b0 12 2e 40 	call	#16430		;#0x402e
    41e4:	4c 43       	clr.b	r12		;
    41e6:	31 50 30 00 	add	#48,	r1	;#0x0030
    41ea:	34 41       	pop	r4		;
    41ec:	35 41       	pop	r5		;
    41ee:	36 41       	pop	r6		;
    41f0:	37 41       	pop	r7		;
    41f2:	3a 41       	pop	r10		;
    41f4:	30 41       	ret			
