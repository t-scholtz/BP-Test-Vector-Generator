Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 12 42 	call	#16914		;#0x4212
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <print_path>:
    4024:	0a 12       	push	r10		;
    4026:	0a 4d       	mov	r13,	r10	;
    4028:	0d 5d       	rla	r13		;
    402a:	0d 5d       	rla	r13		;
    402c:	0d 5c       	add	r12,	r13	;
    402e:	bd 90 ff 00 	cmp	#255,	2(r13)	;#0x00ff
    4032:	02 00 
    4034:	04 24       	jz	$+10     	;abs 0x403e
    4036:	1d 4d 02 00 	mov	2(r13),	r13	;
    403a:	b0 12 24 40 	call	#16420		;#0x4024

0000403e <.L2>:
    403e:	0c 4a       	mov	r10,	r12	;
    4040:	0d 43       	clr	r13		;
    4042:	b0 12 24 42 	call	#16932		;#0x4224
    4046:	3a 41       	pop	r10		;
    4048:	30 41       	ret			

0000404a <enqueue>:
    404a:	0a 12       	push	r10		;
    404c:	1b 42 2e 02 	mov	&0x022e,r11	;0x022e
    4050:	0f 4b       	mov	r11,	r15	;
    4052:	1f 53       	inc	r15		;
    4054:	82 4f 2e 02 	mov	r15,	&0x022e	;
    4058:	7a 40 1f 00 	mov.b	#31,	r10	;#0x001f
    405c:	0a 9f       	cmp	r15,	r10	;
    405e:	18 28       	jnc	$+50     	;abs 0x4090
    4060:	0f 4b       	mov	r11,	r15	;
    4062:	0f 5f       	rla	r15		;
    4064:	0f 5f       	rla	r15		;
    4066:	0f 5f       	rla	r15		;
    4068:	3f 50 32 02 	add	#562,	r15	;#0x0232
    406c:	8f 4c 02 00 	mov	r12,	2(r15)	;
    4070:	8f 4d 04 00 	mov	r13,	4(r15)	;
    4074:	8f 4e 06 00 	mov	r14,	6(r15)	;
    4078:	8f 43 00 00 	mov	#0,	0(r15)	;r3 As==00
    407c:	82 93 30 02 	cmp	#0,	&0x0230	;r3 As==00
    4080:	09 24       	jz	$+20     	;abs 0x4094
    4082:	0b 5b       	rla	r11		;
    4084:	0b 5b       	rla	r11		;
    4086:	0b 5b       	rla	r11		;
    4088:	8b 4f 2a 02 	mov	r15,	554(r11); 0x022a

0000408c <.L10>:
    408c:	92 53 2c 02 	inc	&0x022c		;

00004090 <.L7>:
    4090:	3a 41       	pop	r10		;
    4092:	30 41       	ret			

00004094 <.L11>:
    4094:	82 4f 30 02 	mov	r15,	&0x0230	;
    4098:	f9 3f       	jmp	$-12     	;abs 0x408c

0000409a <dijkstra>:
    409a:	0a 12       	push	r10		;
    409c:	08 12       	push	r8		;
    409e:	07 12       	push	r7		;
    40a0:	07 4d       	mov	r13,	r7	;
    40a2:	82 43 2e 02 	mov	#0,	&0x022e	;r3 As==00
    40a6:	38 40 0c 02 	mov	#524,	r8	;#0x020c
    40aa:	0d 48       	mov	r8,	r13	;
    40ac:	3e 40 2c 02 	mov	#556,	r14	;#0x022c

000040b0 <.L19>:
    40b0:	bd 40 ff 00 	mov	#255,	0(r13)	;#0x00ff
    40b4:	00 00 
    40b6:	bd 40 ff 00 	mov	#255,	2(r13)	;#0x00ff
    40ba:	02 00 
    40bc:	2d 52       	add	#4,	r13	;r2 As==10
    40be:	0e 9d       	cmp	r13,	r14	;
    40c0:	f7 23       	jnz	$-16     	;abs 0x40b0
    40c2:	b2 42 0a 02 	mov	#8,	&0x020a	;r2 As==11
    40c6:	0c 97       	cmp	r7,	r12	;
    40c8:	65 24       	jz	$+204    	;abs 0x4194
    40ca:	0d 4c       	mov	r12,	r13	;
    40cc:	0d 5d       	rla	r13		;
    40ce:	0d 5d       	rla	r13		;
    40d0:	0d 58       	add	r8,	r13	;
    40d2:	8d 43 00 00 	mov	#0,	0(r13)	;r3 As==00
    40d6:	bd 40 ff 00 	mov	#255,	2(r13)	;#0x00ff
    40da:	02 00 
    40dc:	7e 40 ff 00 	mov.b	#255,	r14	;#0x00ff
    40e0:	4d 43       	clr.b	r13		;
    40e2:	b0 12 4a 40 	call	#16458		;#0x404a
    40e6:	1d 42 2c 02 	mov	&0x022c,r13	;0x022c
    40ea:	3a 40 32 03 	mov	#818,	r10	;#0x0332
    40ee:	0d 93       	cmp	#0,	r13	;r3 As==00
    40f0:	47 24       	jz	$+144    	;abs 0x4180

000040f2 <.L22>:
    40f2:	1c 42 30 02 	mov	&0x0230,r12	;0x0230
    40f6:	1e 42 06 02 	mov	&0x0206,r14	;0x0206
    40fa:	0c 93       	cmp	#0,	r12	;r3 As==00
    40fc:	0f 24       	jz	$+32     	;abs 0x411c
    40fe:	1e 4c 02 00 	mov	2(r12),	r14	;
    4102:	82 4e 06 02 	mov	r14,	&0x0206	;
    4106:	92 4c 04 00 	mov	4(r12),	&0x0200	;
    410a:	00 02 
    410c:	92 4c 06 00 	mov	6(r12),	&0x0208	;
    4110:	08 02 
    4112:	a2 4c 30 02 	mov	@r12,	&0x0230	;
    4116:	3d 53       	add	#-1,	r13	;r3 As==11
    4118:	82 4d 2c 02 	mov	r13,	&0x022c	;

0000411c <.L24>:
    411c:	82 43 04 02 	mov	#0,	&0x0204	;r3 As==00
    4120:	4c 43       	clr.b	r12		;
    4122:	02 3c       	jmp	$+6      	;abs 0x4128

00004124 <.L41>:
    4124:	1e 42 06 02 	mov	&0x0206,r14	;0x0206

00004128 <.L28>:
    4128:	0f 4e       	mov	r14,	r15	;
    412a:	0f 5f       	rla	r15		;
    412c:	0f 5f       	rla	r15		;
    412e:	0f 5f       	rla	r15		;
    4130:	0f 5a       	add	r10,	r15	;
    4132:	0f 5c       	add	r12,	r15	;
    4134:	6d 4f       	mov.b	@r15,	r13	;
    4136:	82 4d 02 02 	mov	r13,	&0x0202	;
    413a:	3d 90 ff 00 	cmp	#255,	r13	;#0x00ff
    413e:	13 24       	jz	$+40     	;abs 0x4166
    4140:	0f 4c       	mov	r12,	r15	;
    4142:	0f 5f       	rla	r15		;
    4144:	0f 5f       	rla	r15		;
    4146:	1b 4f 0c 02 	mov	524(r15),r11	;0x0020c
    414a:	1d 52 00 02 	add	&0x0200,r13	;0x0200
    414e:	3b 90 ff 00 	cmp	#255,	r11	;#0x00ff
    4152:	02 24       	jz	$+6      	;abs 0x4158
    4154:	0d 9b       	cmp	r11,	r13	;
    4156:	07 2c       	jc	$+16     	;abs 0x4166

00004158 <.L26>:
    4158:	0f 58       	add	r8,	r15	;
    415a:	8f 4d 00 00 	mov	r13,	0(r15)	;
    415e:	8f 4e 02 00 	mov	r14,	2(r15)	;
    4162:	b0 12 4a 40 	call	#16458		;#0x404a

00004166 <.L25>:
    4166:	1c 42 04 02 	mov	&0x0204,r12	;0x0204
    416a:	1c 53       	inc	r12		;
    416c:	82 4c 04 02 	mov	r12,	&0x0204	;
    4170:	7d 40 07 00 	mov.b	#7,	r13	;
    4174:	0d 9c       	cmp	r12,	r13	;
    4176:	d6 2f       	jc	$-82     	;abs 0x4124
    4178:	1d 42 2c 02 	mov	&0x022c,r13	;0x022c
    417c:	0d 93       	cmp	#0,	r13	;r3 As==00
    417e:	b9 23       	jnz	$-140    	;abs 0x40f2

00004180 <.L29>:
    4180:	0d 47       	mov	r7,	r13	;
    4182:	3c 40 0c 02 	mov	#524,	r12	;#0x020c
    4186:	b0 12 24 40 	call	#16420		;#0x4024
    418a:	4c 43       	clr.b	r12		;
    418c:	37 41       	pop	r7		;
    418e:	38 41       	pop	r8		;
    4190:	3a 41       	pop	r10		;
    4192:	30 41       	ret			

00004194 <.L40>:
    4194:	3c 43       	mov	#-1,	r12	;r3 As==11
    4196:	3d 43       	mov	#-1,	r13	;r3 As==11
    4198:	b0 12 24 42 	call	#16932		;#0x4224
    419c:	4c 43       	clr.b	r12		;
    419e:	37 41       	pop	r7		;
    41a0:	38 41       	pop	r8		;
    41a2:	3a 41       	pop	r10		;
    41a4:	30 41       	ret			

000041a6 <benchmark_main>:
    41a6:	0a 12       	push	r10		;
    41a8:	08 12       	push	r8		;
    41aa:	07 12       	push	r7		;
    41ac:	06 12       	push	r6		;
    41ae:	36 40 32 03 	mov	#818,	r6	;#0x0332
    41b2:	47 43       	clr.b	r7		;

000041b4 <.L43>:
    41b4:	08 46       	mov	r6,	r8	;
    41b6:	4a 43       	clr.b	r10		;

000041b8 <.L46>:
    41b8:	07 9a       	cmp	r10,	r7	;
    41ba:	26 24       	jz	$+78     	;abs 0x4208
    41bc:	c8 43 00 00 	mov.b	#0,	0(r8)	;r3 As==00

000041c0 <.L45>:
    41c0:	1a 53       	inc	r10		;
    41c2:	18 53       	inc	r8		;
    41c4:	3a 92       	cmp	#8,	r10	;r2 As==11
    41c6:	f8 23       	jnz	$-14     	;abs 0x41b8
    41c8:	17 53       	inc	r7		;
    41ca:	36 52       	add	#8,	r6	;r2 As==11
    41cc:	37 92       	cmp	#8,	r7	;r2 As==11
    41ce:	f2 23       	jnz	$-26     	;abs 0x41b4
    41d0:	82 43 2c 02 	mov	#0,	&0x022c	;r3 As==00
    41d4:	b0 12 1a 42 	call	#16922		;#0x421a
    41d8:	0a 4c       	mov	r12,	r10	;
    41da:	b0 12 1a 42 	call	#16922		;#0x421a
    41de:	0d 4c       	mov	r12,	r13	;
    41e0:	0c 4a       	mov	r10,	r12	;
    41e2:	7e 40 07 00 	mov.b	#7,	r14	;
    41e6:	0e 9a       	cmp	r10,	r14	;
    41e8:	02 2c       	jc	$+6      	;abs 0x41ee
    41ea:	7c 40 07 00 	mov.b	#7,	r12	;

000041ee <.L48>:
    41ee:	7e 40 07 00 	mov.b	#7,	r14	;
    41f2:	0e 9d       	cmp	r13,	r14	;
    41f4:	01 2c       	jc	$+4      	;abs 0x41f8
    41f6:	4d 43       	clr.b	r13		;

000041f8 <.L49>:
    41f8:	b0 12 9a 40 	call	#16538		;#0x409a
    41fc:	4c 43       	clr.b	r12		;
    41fe:	36 41       	pop	r6		;
    4200:	37 41       	pop	r7		;
    4202:	38 41       	pop	r8		;
    4204:	3a 41       	pop	r10		;
    4206:	30 41       	ret			

00004208 <.L51>:
    4208:	b0 12 1a 42 	call	#16922		;#0x421a
    420c:	c8 4c 00 00 	mov.b	r12,	0(r8)	;
    4210:	d7 3f       	jmp	$-80     	;abs 0x41c0

00004212 <main>:
    4212:	b0 12 a6 41 	call	#16806		;#0x41a6
    4216:	4c 43       	clr.b	r12		;
    4218:	30 41       	ret			

0000421a <getchar_uart>:
    421a:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    421e:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4222:	30 41       	ret			

00004224 <putchar_uart>:
    4224:	82 4c 06 00 	mov	r12,	&0x0006	;
    4228:	82 4d 08 00 	mov	r13,	&0x0008	;
    422c:	30 41       	ret			

