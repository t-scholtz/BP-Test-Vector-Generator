
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/stringsearch/stringsearch.elf:     file format elf32-msp430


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
    4038:	b0 12 36 41 	call	#16694		;#0x4136
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <strlen>:
    4040:	cc 93 00 00 	cmp.b	#0,	0(r12)	;r3 As==00
    4044:	0a 24       	jz	$+22     	;abs 0x405a
    4046:	0d 4c       	mov	r12,	r13	;
    4048:	1d 53       	inc	r13		;

0000404a <.L25>:
    404a:	0e 4d       	mov	r13,	r14	;
    404c:	1d 53       	inc	r13		;
    404e:	ce 93 00 00 	cmp.b	#0,	0(r14)	;r3 As==00
    4052:	fb 23       	jnz	$-8      	;abs 0x404a

00004054 <.L24>:
    4054:	0e 8c       	sub	r12,	r14	;
    4056:	0c 4e       	mov	r14,	r12	;
    4058:	30 41       	ret			

0000405a <.L26>:
    405a:	0e 4c       	mov	r12,	r14	;
    405c:	fb 3f       	jmp	$-8      	;abs 0x4054

0000405e <strncmp>:
    405e:	0a 12       	push	r10		;
    4060:	0e 93       	cmp	#0,	r14	;r3 As==00
    4062:	10 24       	jz	$+34     	;abs 0x4084
    4064:	0b 4c       	mov	r12,	r11	;
    4066:	0c 5e       	add	r14,	r12	;

00004068 <.L35>:
    4068:	7f 4b       	mov.b	@r11+,	r15	;
    406a:	7a 4d       	mov.b	@r13+,	r10	;
    406c:	0f 9a       	cmp	r10,	r15	;
    406e:	06 20       	jnz	$+14     	;abs 0x407c
    4070:	0f 93       	cmp	#0,	r15	;r3 As==00
    4072:	0a 24       	jz	$+22     	;abs 0x4088
    4074:	0b 9c       	cmp	r12,	r11	;
    4076:	f8 23       	jnz	$-14     	;abs 0x4068
    4078:	4c 43       	clr.b	r12		;
    407a:	02 3c       	jmp	$+6      	;abs 0x4080

0000407c <.L39>:
    407c:	0c 4f       	mov	r15,	r12	;
    407e:	0c 8a       	sub	r10,	r12	;

00004080 <.L32>:
    4080:	3a 41       	pop	r10		;
    4082:	30 41       	ret			

00004084 <.L36>:
    4084:	4c 43       	clr.b	r12		;
    4086:	fc 3f       	jmp	$-6      	;abs 0x4080

00004088 <.L37>:
    4088:	4c 43       	clr.b	r12		;
    408a:	fa 3f       	jmp	$-10     	;abs 0x4080

0000408c <init_search>:
    408c:	0a 12       	push	r10		;
    408e:	0a 4c       	mov	r12,	r10	;
    4090:	b0 12 40 40 	call	#16448		;#0x4040
    4094:	82 4c 02 02 	mov	r12,	&0x0202	;
    4098:	3d 40 04 02 	mov	#516,	r13	;#0x0204
    409c:	3e 40 04 04 	mov	#1028,	r14	;#0x0404

000040a0 <.L2>:
    40a0:	8d 4c 00 00 	mov	r12,	0(r13)	;
    40a4:	2d 53       	incd	r13		;
    40a6:	0d 9e       	cmp	r14,	r13	;
    40a8:	fb 23       	jnz	$-8      	;abs 0x40a0
    40aa:	0c 93       	cmp	#0,	r12	;r3 As==00
    40ac:	0a 24       	jz	$+22     	;abs 0x40c2
    40ae:	0d 4a       	mov	r10,	r13	;
    40b0:	0c 5a       	add	r10,	r12	;

000040b2 <.L4>:
    40b2:	7e 4d       	mov.b	@r13+,	r14	;
    40b4:	0e 5e       	rla	r14		;
    40b6:	0f 4c       	mov	r12,	r15	;
    40b8:	0f 8d       	sub	r13,	r15	;
    40ba:	8e 4f 04 02 	mov	r15,	516(r14); 0x0204
    40be:	0d 9c       	cmp	r12,	r13	;
    40c0:	f8 23       	jnz	$-14     	;abs 0x40b2

000040c2 <.L3>:
    40c2:	82 4a 00 02 	mov	r10,	&0x0200	;
    40c6:	3a 41       	pop	r10		;
    40c8:	30 41       	ret			

000040ca <strsearch>:
    40ca:	0a 12       	push	r10		;
    40cc:	07 12       	push	r7		;
    40ce:	06 12       	push	r6		;
    40d0:	05 12       	push	r5		;
    40d2:	06 4c       	mov	r12,	r6	;
    40d4:	1a 42 02 02 	mov	&0x0202,r10	;0x0202
    40d8:	3a 53       	add	#-1,	r10	;r3 As==11
    40da:	b0 12 40 40 	call	#16448		;#0x4040
    40de:	07 4c       	mov	r12,	r7	;
    40e0:	45 43       	clr.b	r5		;
    40e2:	0a 9c       	cmp	r12,	r10	;
    40e4:	12 28       	jnc	$+38     	;abs 0x410a
    40e6:	1f 3c       	jmp	$+64     	;abs 0x4126

000040e8 <.L12>:
    40e8:	55 43       	mov.b	#1,	r5	;r3 As==01
    40ea:	15 82 02 02 	sub	&0x0202,r5	;0x0202
    40ee:	05 5a       	add	r10,	r5	;
    40f0:	05 56       	add	r6,	r5	;
    40f2:	1e 42 02 02 	mov	&0x0202,r14	;0x0202
    40f6:	0d 45       	mov	r5,	r13	;
    40f8:	1c 42 00 02 	mov	&0x0200,r12	;0x0200
    40fc:	b0 12 5e 40 	call	#16478		;#0x405e
    4100:	0c 93       	cmp	#0,	r12	;r3 As==00
    4102:	11 24       	jz	$+36     	;abs 0x4126
    4104:	1a 53       	inc	r10		;
    4106:	0a 97       	cmp	r7,	r10	;
    4108:	14 2c       	jc	$+42     	;abs 0x4132

0000410a <.L8>:
    410a:	0a 97       	cmp	r7,	r10	;
    410c:	ed 2f       	jc	$-36     	;abs 0x40e8

0000410e <.L11>:
    410e:	0c 46       	mov	r6,	r12	;
    4110:	0c 5a       	add	r10,	r12	;
    4112:	6d 4c       	mov.b	@r12,	r13	;
    4114:	0d 5d       	rla	r13		;
    4116:	1d 4d 04 02 	mov	516(r13),r13	;0x00204
    411a:	0d 93       	cmp	#0,	r13	;r3 As==00
    411c:	e5 27       	jz	$-52     	;abs 0x40e8
    411e:	0a 5d       	add	r13,	r10	;
    4120:	0a 97       	cmp	r7,	r10	;
    4122:	f5 2b       	jnc	$-20     	;abs 0x410e
    4124:	45 43       	clr.b	r5		;

00004126 <.L7>:
    4126:	0c 45       	mov	r5,	r12	;
    4128:	35 41       	pop	r5		;
    412a:	36 41       	pop	r6		;
    412c:	37 41       	pop	r7		;
    412e:	3a 41       	pop	r10		;
    4130:	30 41       	ret			

00004132 <.L14>:
    4132:	45 43       	clr.b	r5		;
    4134:	f8 3f       	jmp	$-14     	;abs 0x4126

00004136 <benchmark_main>:
    4136:	0a 12       	push	r10		;
    4138:	07 12       	push	r7		;
    413a:	31 80 32 00 	sub	#50,	r1	;#0x0032
    413e:	b1 40 74 68 	mov	#26740,	6(r1)	;#0x6874
    4142:	06 00 
    4144:	b1 40 65 20 	mov	#8293,	8(r1)	;#0x2065
    4148:	08 00 
    414a:	b1 40 71 75 	mov	#30065,	10(r1)	;#0x7571, 0x000a
    414e:	0a 00 
    4150:	b1 40 69 63 	mov	#25449,	12(r1)	;#0x6369, 0x000c
    4154:	0c 00 
    4156:	b1 40 6b 20 	mov	#8299,	14(r1)	;#0x206b, 0x000e
    415a:	0e 00 
    415c:	b1 40 62 72 	mov	#29282,	16(r1)	;#0x7262, 0x0010
    4160:	10 00 
    4162:	b1 40 6f 77 	mov	#30575,	18(r1)	;#0x776f, 0x0012
    4166:	12 00 
    4168:	b1 40 6e 20 	mov	#8302,	20(r1)	;#0x206e, 0x0014
    416c:	14 00 
    416e:	b1 40 66 6f 	mov	#28518,	22(r1)	;#0x6f66, 0x0016
    4172:	16 00 
    4174:	b1 40 78 20 	mov	#8312,	24(r1)	;#0x2078, 0x0018
    4178:	18 00 
    417a:	b1 40 6a 75 	mov	#30058,	26(r1)	;#0x756a, 0x001a
    417e:	1a 00 
    4180:	b1 40 6d 70 	mov	#28781,	28(r1)	;#0x706d, 0x001c
    4184:	1c 00 
    4186:	b1 40 73 20 	mov	#8307,	30(r1)	;#0x2073, 0x001e
    418a:	1e 00 
    418c:	b1 40 6f 76 	mov	#30319,	32(r1)	;#0x766f, 0x0020
    4190:	20 00 
    4192:	b1 40 65 72 	mov	#29285,	34(r1)	;#0x7265, 0x0022
    4196:	22 00 
    4198:	b1 40 20 74 	mov	#29728,	36(r1)	;#0x7420, 0x0024
    419c:	24 00 
    419e:	b1 40 68 65 	mov	#25960,	38(r1)	;#0x6568, 0x0026
    41a2:	26 00 
    41a4:	b1 40 20 6c 	mov	#27680,	40(r1)	;#0x6c20, 0x0028
    41a8:	28 00 
    41aa:	b1 40 61 7a 	mov	#31329,	42(r1)	;#0x7a61, 0x002a
    41ae:	2a 00 
    41b0:	b1 40 79 20 	mov	#8313,	44(r1)	;#0x2079, 0x002c
    41b4:	2c 00 
    41b6:	b1 40 64 6f 	mov	#28516,	46(r1)	;#0x6f64, 0x002e
    41ba:	2e 00 
    41bc:	b1 40 67 00 	mov	#103,	48(r1)	;#0x0067, 0x0030
    41c0:	30 00 
    41c2:	81 43 00 00 	mov	#0,	0(r1)	;r3 As==00
    41c6:	81 43 02 00 	mov	#0,	2(r1)	;r3 As==00
    41ca:	81 43 04 00 	mov	#0,	4(r1)	;r3 As==00
    41ce:	0a 41       	mov	r1,	r10	;
    41d0:	07 41       	mov	r1,	r7	;
    41d2:	37 50 05 00 	add	#5,	r7	;

000041d6 <.L19>:
    41d6:	b0 12 24 40 	call	#16420		;#0x4024
    41da:	3c f0 ff 00 	and	#255,	r12	;#0x00ff
    41de:	ca 4c 00 00 	mov.b	r12,	0(r10)	;
    41e2:	1a 53       	inc	r10		;
    41e4:	0c 93       	cmp	#0,	r12	;r3 As==00
    41e6:	02 24       	jz	$+6      	;abs 0x41ec
    41e8:	0a 97       	cmp	r7,	r10	;
    41ea:	f5 23       	jnz	$-20     	;abs 0x41d6

000041ec <.L18>:
    41ec:	0c 41       	mov	r1,	r12	;
    41ee:	b0 12 8c 40 	call	#16524		;#0x408c
    41f2:	0c 41       	mov	r1,	r12	;
    41f4:	3c 50 06 00 	add	#6,	r12	;
    41f8:	b0 12 ca 40 	call	#16586		;#0x40ca
    41fc:	0c 93       	cmp	#0,	r12	;r3 As==00
    41fe:	0e 24       	jz	$+30     	;abs 0x421c
    4200:	6c 4c       	mov.b	@r12,	r12	;
    4202:	0d 43       	clr	r13		;

00004204 <.L20>:
    4204:	3a 40 2e 40 	mov	#16430,	r10	;#0x402e
    4208:	8a 12       	call	r10		;
    420a:	4c 43       	clr.b	r12		;
    420c:	4d 43       	clr.b	r13		;
    420e:	8a 12       	call	r10		;
    4210:	4c 43       	clr.b	r12		;
    4212:	31 50 32 00 	add	#50,	r1	;#0x0032
    4216:	37 41       	pop	r7		;
    4218:	3a 41       	pop	r10		;
    421a:	30 41       	ret			

0000421c <.L21>:
    421c:	3c 43       	mov	#-1,	r12	;r3 As==11
    421e:	3d 43       	mov	#-1,	r13	;r3 As==11
    4220:	f1 3f       	jmp	$-28     	;abs 0x4204
