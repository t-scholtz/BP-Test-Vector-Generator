
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/tHold/tHold.elf:     file format elf32-msp430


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
    4038:	b0 12 40 40 	call	#16448		;#0x4040
    403c:	4c 43       	clr.b	r12		;
    403e:	30 41       	ret			

00004040 <benchmark_main>:
    4040:	b0 12 24 40 	call	#16420		;#0x4024
    4044:	0f 4d       	mov	r13,	r15	;
    4046:	0d 4c       	mov	r12,	r13	;
    4048:	0c 4f       	mov	r15,	r12	;
    404a:	0f 93       	cmp	#0,	r15	;r3 As==00
    404c:	34 20       	jnz	$+106    	;abs 0x40b6
    404e:	0f 93       	cmp	#0,	r15	;r3 As==00
    4050:	2e 24       	jz	$+94     	;abs 0x40ae

00004052 <.L2>:
    4052:	0c 93       	cmp	#0,	r12	;r3 As==00
    4054:	3a 20       	jnz	$+118    	;abs 0x40ca
    4056:	0c 93       	cmp	#0,	r12	;r3 As==00
    4058:	34 24       	jz	$+106    	;abs 0x40c2

0000405a <.L5>:
    405a:	0c 93       	cmp	#0,	r12	;r3 As==00
    405c:	40 20       	jnz	$+130    	;abs 0x40de
    405e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4060:	3a 24       	jz	$+118    	;abs 0x40d6

00004062 <.L7>:
    4062:	0c 93       	cmp	#0,	r12	;r3 As==00
    4064:	46 20       	jnz	$+142    	;abs 0x40f2
    4066:	0c 93       	cmp	#0,	r12	;r3 As==00
    4068:	40 24       	jz	$+130    	;abs 0x40ea

0000406a <.L9>:
    406a:	0c 93       	cmp	#0,	r12	;r3 As==00
    406c:	4c 20       	jnz	$+154    	;abs 0x4106
    406e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4070:	46 24       	jz	$+142    	;abs 0x40fe

00004072 <.L11>:
    4072:	0c 93       	cmp	#0,	r12	;r3 As==00
    4074:	52 20       	jnz	$+166    	;abs 0x411a
    4076:	0c 93       	cmp	#0,	r12	;r3 As==00
    4078:	4c 24       	jz	$+154    	;abs 0x4112

0000407a <.L13>:
    407a:	0c 93       	cmp	#0,	r12	;r3 As==00
    407c:	58 20       	jnz	$+178    	;abs 0x412e
    407e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4080:	52 24       	jz	$+166    	;abs 0x4126

00004082 <.L15>:
    4082:	0c 93       	cmp	#0,	r12	;r3 As==00
    4084:	5e 20       	jnz	$+190    	;abs 0x4142
    4086:	0c 93       	cmp	#0,	r12	;r3 As==00
    4088:	58 24       	jz	$+178    	;abs 0x413a

0000408a <.L17>:
    408a:	0c 93       	cmp	#0,	r12	;r3 As==00
    408c:	64 20       	jnz	$+202    	;abs 0x4156
    408e:	0c 93       	cmp	#0,	r12	;r3 As==00
    4090:	5e 24       	jz	$+190    	;abs 0x414e

00004092 <.L19>:
    4092:	0c 93       	cmp	#0,	r12	;r3 As==00
    4094:	06 20       	jnz	$+14     	;abs 0x40a2
    4096:	0c 93       	cmp	#0,	r12	;r3 As==00
    4098:	64 20       	jnz	$+202    	;abs 0x4162
    409a:	7c 40 09 00 	mov.b	#9,	r12	;
    409e:	0c 9d       	cmp	r13,	r12	;
    40a0:	60 2c       	jc	$+194    	;abs 0x4162

000040a2 <.L32>:
    40a2:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    40a6:	4d 43       	clr.b	r13		;
    40a8:	b0 12 2e 40 	call	#16430		;#0x402e
    40ac:	09 3c       	jmp	$+20     	;abs 0x40c0

000040ae <.L33>:
    40ae:	7e 40 63 00 	mov.b	#99,	r14	;#0x0063
    40b2:	0e 9d       	cmp	r13,	r14	;
    40b4:	ce 2f       	jc	$-98     	;abs 0x4052

000040b6 <.L23>:
    40b6:	7c 40 64 00 	mov.b	#100,	r12	;#0x0064
    40ba:	4d 43       	clr.b	r13		;
    40bc:	b0 12 2e 40 	call	#16430		;#0x402e

000040c0 <.L1>:
    40c0:	30 41       	ret			

000040c2 <.L34>:
    40c2:	7e 40 59 00 	mov.b	#89,	r14	;#0x0059
    40c6:	0e 9d       	cmp	r13,	r14	;
    40c8:	c8 2f       	jc	$-110    	;abs 0x405a

000040ca <.L24>:
    40ca:	7c 40 5a 00 	mov.b	#90,	r12	;#0x005a
    40ce:	4d 43       	clr.b	r13		;
    40d0:	b0 12 2e 40 	call	#16430		;#0x402e
    40d4:	f5 3f       	jmp	$-20     	;abs 0x40c0

000040d6 <.L35>:
    40d6:	7e 40 4f 00 	mov.b	#79,	r14	;#0x004f
    40da:	0e 9d       	cmp	r13,	r14	;
    40dc:	c2 2f       	jc	$-122    	;abs 0x4062

000040de <.L25>:
    40de:	7c 40 50 00 	mov.b	#80,	r12	;#0x0050
    40e2:	4d 43       	clr.b	r13		;
    40e4:	b0 12 2e 40 	call	#16430		;#0x402e
    40e8:	eb 3f       	jmp	$-40     	;abs 0x40c0

000040ea <.L36>:
    40ea:	7e 40 45 00 	mov.b	#69,	r14	;#0x0045
    40ee:	0e 9d       	cmp	r13,	r14	;
    40f0:	bc 2f       	jc	$-134    	;abs 0x406a

000040f2 <.L26>:
    40f2:	7c 40 46 00 	mov.b	#70,	r12	;#0x0046
    40f6:	4d 43       	clr.b	r13		;
    40f8:	b0 12 2e 40 	call	#16430		;#0x402e
    40fc:	e1 3f       	jmp	$-60     	;abs 0x40c0

000040fe <.L37>:
    40fe:	7e 40 3b 00 	mov.b	#59,	r14	;#0x003b
    4102:	0e 9d       	cmp	r13,	r14	;
    4104:	b6 2f       	jc	$-146    	;abs 0x4072

00004106 <.L27>:
    4106:	7c 40 3c 00 	mov.b	#60,	r12	;#0x003c
    410a:	4d 43       	clr.b	r13		;
    410c:	b0 12 2e 40 	call	#16430		;#0x402e
    4110:	d7 3f       	jmp	$-80     	;abs 0x40c0

00004112 <.L38>:
    4112:	7e 40 31 00 	mov.b	#49,	r14	;#0x0031
    4116:	0e 9d       	cmp	r13,	r14	;
    4118:	b0 2f       	jc	$-158    	;abs 0x407a

0000411a <.L28>:
    411a:	7c 40 32 00 	mov.b	#50,	r12	;#0x0032
    411e:	4d 43       	clr.b	r13		;
    4120:	b0 12 2e 40 	call	#16430		;#0x402e
    4124:	cd 3f       	jmp	$-100    	;abs 0x40c0

00004126 <.L39>:
    4126:	7e 40 27 00 	mov.b	#39,	r14	;#0x0027
    412a:	0e 9d       	cmp	r13,	r14	;
    412c:	aa 2f       	jc	$-170    	;abs 0x4082

0000412e <.L29>:
    412e:	7c 40 28 00 	mov.b	#40,	r12	;#0x0028
    4132:	4d 43       	clr.b	r13		;
    4134:	b0 12 2e 40 	call	#16430		;#0x402e
    4138:	c3 3f       	jmp	$-120    	;abs 0x40c0

0000413a <.L40>:
    413a:	7e 40 1d 00 	mov.b	#29,	r14	;#0x001d
    413e:	0e 9d       	cmp	r13,	r14	;
    4140:	a4 2f       	jc	$-182    	;abs 0x408a

00004142 <.L30>:
    4142:	7c 40 1e 00 	mov.b	#30,	r12	;#0x001e
    4146:	4d 43       	clr.b	r13		;
    4148:	b0 12 2e 40 	call	#16430		;#0x402e
    414c:	b9 3f       	jmp	$-140    	;abs 0x40c0

0000414e <.L41>:
    414e:	7e 40 13 00 	mov.b	#19,	r14	;#0x0013
    4152:	0e 9d       	cmp	r13,	r14	;
    4154:	9e 2f       	jc	$-194    	;abs 0x4092

00004156 <.L31>:
    4156:	7c 40 14 00 	mov.b	#20,	r12	;#0x0014
    415a:	4d 43       	clr.b	r13		;
    415c:	b0 12 2e 40 	call	#16430		;#0x402e
    4160:	af 3f       	jmp	$-160    	;abs 0x40c0

00004162 <.L21>:
    4162:	4c 43       	clr.b	r12		;
    4164:	4d 43       	clr.b	r13		;
    4166:	b0 12 2e 40 	call	#16430		;#0x402e
    416a:	aa 3f       	jmp	$-170    	;abs 0x40c0
