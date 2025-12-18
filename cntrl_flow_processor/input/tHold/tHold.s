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
    4044:	b0 12 02 42 	call	#16898		;#0x4202

00004048 <.LVL0>:
    4048:	3e 40 00 00 	mov	#0,	r14	;
    404c:	4d 43       	clr.b	r13		;
    404e:	3c 40 00 02 	mov	#512,	r12	;#0x0200
    4052:	b0 12 14 42 	call	#16916		;#0x4214

00004056 <.LVL1>:
    4056:	b0 12 f0 41 	call	#16880		;#0x41f0

0000405a <.LVL2>:
    405a:	4d 43       	clr.b	r13		;
    405c:	4c 43       	clr.b	r12		;
    405e:	b0 12 c0 41 	call	#16832		;#0x41c0

00004062 <.L2>:
    4062:	ff 3f       	jmp	$+0      	;abs 0x4062

00004064 <benchmark_main>:
    4064:	21 82       	sub	#4,	r1	;r2 As==10

00004066 <L0^A>:
    4066:	b0 12 c8 41 	call	#16840		;#0x41c8
    406a:	81 4c 00 00 	mov	r12,	0(r1)	;
    406e:	81 4d 02 00 	mov	r13,	2(r1)	;
    4072:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4076:	07 20       	jnz	$+16     	;abs 0x4086
    4078:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    407c:	0a 20       	jnz	$+22     	;abs 0x4092
    407e:	7c 40 63 00 	mov.b	#99,	r12	;#0x0063
    4082:	2c 91       	cmp	@r1,	r12	;
    4084:	06 2c       	jc	$+14     	;abs 0x4092

00004086 <.L24>:
    4086:	7c 40 64 00 	mov.b	#100,	r12	;#0x0064
    408a:	4d 43       	clr.b	r13		;
    408c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4090:	95 3c       	jmp	$+300    	;abs 0x41bc

00004092 <.L2>:
    4092:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4096:	07 20       	jnz	$+16     	;abs 0x40a6
    4098:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    409c:	0a 20       	jnz	$+22     	;abs 0x40b2
    409e:	7c 40 59 00 	mov.b	#89,	r12	;#0x0059
    40a2:	2c 91       	cmp	@r1,	r12	;
    40a4:	06 2c       	jc	$+14     	;abs 0x40b2

000040a6 <.L25>:
    40a6:	7c 40 5a 00 	mov.b	#90,	r12	;#0x005a
    40aa:	4d 43       	clr.b	r13		;
    40ac:	b0 12 d2 41 	call	#16850		;#0x41d2
    40b0:	85 3c       	jmp	$+268    	;abs 0x41bc

000040b2 <.L5>:
    40b2:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40b6:	07 20       	jnz	$+16     	;abs 0x40c6
    40b8:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40bc:	0a 20       	jnz	$+22     	;abs 0x40d2
    40be:	7c 40 4f 00 	mov.b	#79,	r12	;#0x004f
    40c2:	2c 91       	cmp	@r1,	r12	;
    40c4:	06 2c       	jc	$+14     	;abs 0x40d2

000040c6 <.L26>:
    40c6:	7c 40 50 00 	mov.b	#80,	r12	;#0x0050
    40ca:	4d 43       	clr.b	r13		;
    40cc:	b0 12 d2 41 	call	#16850		;#0x41d2
    40d0:	75 3c       	jmp	$+236    	;abs 0x41bc

000040d2 <.L7>:
    40d2:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40d6:	07 20       	jnz	$+16     	;abs 0x40e6
    40d8:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40dc:	0a 20       	jnz	$+22     	;abs 0x40f2
    40de:	7c 40 45 00 	mov.b	#69,	r12	;#0x0045
    40e2:	2c 91       	cmp	@r1,	r12	;
    40e4:	06 2c       	jc	$+14     	;abs 0x40f2

000040e6 <.L27>:
    40e6:	7c 40 46 00 	mov.b	#70,	r12	;#0x0046
    40ea:	4d 43       	clr.b	r13		;
    40ec:	b0 12 d2 41 	call	#16850		;#0x41d2
    40f0:	65 3c       	jmp	$+204    	;abs 0x41bc

000040f2 <.L9>:
    40f2:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40f6:	07 20       	jnz	$+16     	;abs 0x4106
    40f8:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    40fc:	0a 20       	jnz	$+22     	;abs 0x4112
    40fe:	7c 40 3b 00 	mov.b	#59,	r12	;#0x003b
    4102:	2c 91       	cmp	@r1,	r12	;
    4104:	06 2c       	jc	$+14     	;abs 0x4112

00004106 <.L28>:
    4106:	7c 40 3c 00 	mov.b	#60,	r12	;#0x003c
    410a:	4d 43       	clr.b	r13		;
    410c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4110:	55 3c       	jmp	$+172    	;abs 0x41bc

00004112 <.L11>:
    4112:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4116:	07 20       	jnz	$+16     	;abs 0x4126
    4118:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    411c:	0a 20       	jnz	$+22     	;abs 0x4132
    411e:	7c 40 31 00 	mov.b	#49,	r12	;#0x0031
    4122:	2c 91       	cmp	@r1,	r12	;
    4124:	06 2c       	jc	$+14     	;abs 0x4132

00004126 <.L29>:
    4126:	7c 40 32 00 	mov.b	#50,	r12	;#0x0032
    412a:	4d 43       	clr.b	r13		;
    412c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4130:	45 3c       	jmp	$+140    	;abs 0x41bc

00004132 <.L13>:
    4132:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4136:	07 20       	jnz	$+16     	;abs 0x4146
    4138:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    413c:	0a 20       	jnz	$+22     	;abs 0x4152
    413e:	7c 40 27 00 	mov.b	#39,	r12	;#0x0027
    4142:	2c 91       	cmp	@r1,	r12	;
    4144:	06 2c       	jc	$+14     	;abs 0x4152

00004146 <.L30>:
    4146:	7c 40 28 00 	mov.b	#40,	r12	;#0x0028
    414a:	4d 43       	clr.b	r13		;
    414c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4150:	35 3c       	jmp	$+108    	;abs 0x41bc

00004152 <.L15>:
    4152:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4156:	07 20       	jnz	$+16     	;abs 0x4166
    4158:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    415c:	0a 20       	jnz	$+22     	;abs 0x4172
    415e:	7c 40 1d 00 	mov.b	#29,	r12	;#0x001d
    4162:	2c 91       	cmp	@r1,	r12	;
    4164:	06 2c       	jc	$+14     	;abs 0x4172

00004166 <.L31>:
    4166:	7c 40 1e 00 	mov.b	#30,	r12	;#0x001e
    416a:	4d 43       	clr.b	r13		;
    416c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4170:	25 3c       	jmp	$+76     	;abs 0x41bc

00004172 <.L17>:
    4172:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4176:	07 20       	jnz	$+16     	;abs 0x4186
    4178:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    417c:	0a 20       	jnz	$+22     	;abs 0x4192
    417e:	7c 40 13 00 	mov.b	#19,	r12	;#0x0013
    4182:	2c 91       	cmp	@r1,	r12	;
    4184:	06 2c       	jc	$+14     	;abs 0x4192

00004186 <.L32>:
    4186:	7c 40 14 00 	mov.b	#20,	r12	;#0x0014
    418a:	4d 43       	clr.b	r13		;
    418c:	b0 12 d2 41 	call	#16850		;#0x41d2
    4190:	15 3c       	jmp	$+44     	;abs 0x41bc

00004192 <.L19>:
    4192:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    4196:	07 20       	jnz	$+16     	;abs 0x41a6
    4198:	81 93 02 00 	cmp	#0,	2(r1)	;r3 As==00
    419c:	0a 20       	jnz	$+22     	;abs 0x41b2
    419e:	7c 40 09 00 	mov.b	#9,	r12	;
    41a2:	2c 91       	cmp	@r1,	r12	;
    41a4:	06 2c       	jc	$+14     	;abs 0x41b2

000041a6 <.L33>:
    41a6:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    41aa:	4d 43       	clr.b	r13		;
    41ac:	b0 12 d2 41 	call	#16850		;#0x41d2
    41b0:	05 3c       	jmp	$+12     	;abs 0x41bc

000041b2 <.L21>:
    41b2:	4c 43       	clr.b	r12		;
    41b4:	4d 43       	clr.b	r13		;
    41b6:	b0 12 d2 41 	call	#16850		;#0x41d2
    41ba:	03 43       	nop			

000041bc <.L1>:
    41bc:	21 52       	add	#4,	r1	;r2 As==10
    41be:	30 41       	ret			

000041c0 <main>:
    41c0:	b0 12 64 40 	call	#16484		;#0x4064
    41c4:	4c 43       	clr.b	r12		;
    41c6:	30 41       	ret			

000041c8 <getchar_uart>:
    41c8:	6c 43       	mov.b	#2,	r12	;r3 As==10
    41ca:	1d 4c 02 00 	mov	2(r12),	r13	;
    41ce:	2c 4c       	mov	@r12,	r12	;
    41d0:	30 41       	ret			

000041d2 <putchar_uart>:
    41d2:	21 82       	sub	#4,	r1	;r2 As==10
    41d4:	81 4c 00 00 	mov	r12,	0(r1)	;
    41d8:	81 4d 02 00 	mov	r13,	2(r1)	;
    41dc:	7c 40 06 00 	mov.b	#6,	r12	;
    41e0:	ac 41 00 00 	mov	@r1,	0(r12)	;
    41e4:	9c 41 02 00 	mov	2(r1),	2(r12)	;
    41e8:	02 00 
    41ea:	03 43       	nop			
    41ec:	21 52       	add	#4,	r1	;r2 As==10
    41ee:	30 41       	ret			

000041f0 <__libc_init_array>:
    41f0:	3c 40 26 42 	mov	#16934,	r12	;#0x4226

000041f4 <.L2>:
    41f4:	3c 90 26 42 	cmp	#16934,	r12	;#0x4226
    41f8:	01 20       	jnz	$+4      	;abs 0x41fc

000041fa <.Loc.49.1>:
    41fa:	30 41       	ret			

000041fc <.L3>:
    41fc:	3d 4c       	mov	@r12+,	r13	;

000041fe <.LVL3>:
    41fe:	8d 12       	call	r13		;

00004200 <.LVL4>:
    4200:	f9 3f       	jmp	$-12     	;abs 0x41f4

00004202 <memcpy>:
    4202:	0f 4c       	mov	r12,	r15	;

00004204 <L0^A>:
    4204:	0e 5d       	add	r13,	r14	;

00004206 <.L2>:
    4206:	0d 9e       	cmp	r14,	r13	;
    4208:	01 20       	jnz	$+4      	;abs 0x420c

0000420a <.Loc.149.1>:
    420a:	30 41       	ret			

0000420c <.L3>:
    420c:	ff 4d 00 00 	mov.b	@r13+,	0(r15)	;

00004210 <.LVL4>:
    4210:	1f 53       	inc	r15		;
    4212:	f9 3f       	jmp	$-12     	;abs 0x4206

00004214 <memset>:
    4214:	0e 5c       	add	r12,	r14	;

00004216 <L0^A>:
    4216:	0f 4c       	mov	r12,	r15	;

00004218 <.L2>:
    4218:	0f 9e       	cmp	r14,	r15	;
    421a:	01 20       	jnz	$+4      	;abs 0x421e

0000421c <.Loc.111.1>:
    421c:	30 41       	ret			

0000421e <.L3>:
    421e:	1f 53       	inc	r15		;

00004220 <.LVL4>:
    4220:	cf 4d ff ff 	mov.b	r13,	-1(r15)	; 0xffff
    4224:	f9 3f       	jmp	$-12     	;abs 0x4218

Disassembly of section .stack:

20000000 <.stack>:
	...

Disassembly of section __rstjmp:

00004000 <rst>:
    4000:	17 3c       	jmp	$+48     	;abs 0x4030

00004002 <_fin>:
    4002:	36 40 ad de 	mov	#-8531,	r6	;#0xdead
    4006:	03 43       	nop			

00004008 <_fin_loop>:
    4008:	ff 3f       	jmp	$+0      	;abs 0x4008

Disassembly of section __reset_vector:

0000fffe <__reset_vector>:
    fffe:	00 40       	interrupt service routine at 0x4000
