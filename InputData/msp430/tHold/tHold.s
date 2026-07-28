Disassembly of section .text:

00004010 <_start>:
    4010:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    4014:	b0 12 f8 40 	call	#16632		;#0x40f8
    4018:	03 43       	nop			
    401a:	03 43       	nop			

0000401c <_exit>:
    401c:	ff 3f       	jmp	$+0      	;abs 0x401c

0000401e <benchmark_main>:
    401e:	b0 12 00 41 	call	#16640		;#0x4100
    4022:	0d 93       	cmp	#0,	r13	;r3 As==00
    4024:	2e 20       	jnz	$+94     	;abs 0x4082
    4026:	7d 40 63 00 	mov.b	#99,	r13	;#0x0063
    402a:	0d 9c       	cmp	r12,	r13	;
    402c:	2a 28       	jnc	$+86     	;abs 0x4082
    402e:	7d 40 59 00 	mov.b	#89,	r13	;#0x0059
    4032:	0d 9c       	cmp	r12,	r13	;
    4034:	2c 28       	jnc	$+90     	;abs 0x408e
    4036:	7d 40 4f 00 	mov.b	#79,	r13	;#0x004f
    403a:	0d 9c       	cmp	r12,	r13	;
    403c:	34 28       	jnc	$+106    	;abs 0x40a6
    403e:	7d 40 45 00 	mov.b	#69,	r13	;#0x0045
    4042:	0d 9c       	cmp	r12,	r13	;
    4044:	2a 28       	jnc	$+86     	;abs 0x409a
    4046:	7d 40 3b 00 	mov.b	#59,	r13	;#0x003b
    404a:	0d 9c       	cmp	r12,	r13	;
    404c:	32 28       	jnc	$+102    	;abs 0x40b2
    404e:	7d 40 31 00 	mov.b	#49,	r13	;#0x0031
    4052:	0d 9c       	cmp	r12,	r13	;
    4054:	3a 28       	jnc	$+118    	;abs 0x40ca
    4056:	7d 40 27 00 	mov.b	#39,	r13	;#0x0027
    405a:	0d 9c       	cmp	r12,	r13	;
    405c:	30 28       	jnc	$+98     	;abs 0x40be
    405e:	7d 40 1d 00 	mov.b	#29,	r13	;#0x001d
    4062:	0d 9c       	cmp	r12,	r13	;
    4064:	38 28       	jnc	$+114    	;abs 0x40d6
    4066:	7d 40 13 00 	mov.b	#19,	r13	;#0x0013
    406a:	0d 9c       	cmp	r12,	r13	;
    406c:	3f 28       	jnc	$+128    	;abs 0x40ec
    406e:	7d 40 09 00 	mov.b	#9,	r13	;
    4072:	0d 9c       	cmp	r12,	r13	;
    4074:	36 2c       	jc	$+110    	;abs 0x40e2
    4076:	7c 40 0a 00 	mov.b	#10,	r12	;#0x000a
    407a:	4d 43       	clr.b	r13		;
    407c:	b0 12 0a 41 	call	#16650		;#0x410a
    4080:	30 41       	ret			

00004082 <.L23>:
    4082:	7c 40 64 00 	mov.b	#100,	r12	;#0x0064
    4086:	4d 43       	clr.b	r13		;
    4088:	b0 12 0a 41 	call	#16650		;#0x410a
    408c:	30 41       	ret			

0000408e <.L44>:
    408e:	7c 40 5a 00 	mov.b	#90,	r12	;#0x005a
    4092:	4d 43       	clr.b	r13		;
    4094:	b0 12 0a 41 	call	#16650		;#0x410a
    4098:	30 41       	ret			

0000409a <.L46>:
    409a:	7c 40 46 00 	mov.b	#70,	r12	;#0x0046
    409e:	4d 43       	clr.b	r13		;
    40a0:	b0 12 0a 41 	call	#16650		;#0x410a
    40a4:	30 41       	ret			

000040a6 <.L45>:
    40a6:	7c 40 50 00 	mov.b	#80,	r12	;#0x0050
    40aa:	4d 43       	clr.b	r13		;
    40ac:	b0 12 0a 41 	call	#16650		;#0x410a
    40b0:	30 41       	ret			

000040b2 <.L47>:
    40b2:	7c 40 3c 00 	mov.b	#60,	r12	;#0x003c
    40b6:	4d 43       	clr.b	r13		;
    40b8:	b0 12 0a 41 	call	#16650		;#0x410a
    40bc:	30 41       	ret			

000040be <.L49>:
    40be:	7c 40 28 00 	mov.b	#40,	r12	;#0x0028
    40c2:	4d 43       	clr.b	r13		;
    40c4:	b0 12 0a 41 	call	#16650		;#0x410a
    40c8:	30 41       	ret			

000040ca <.L48>:
    40ca:	7c 40 32 00 	mov.b	#50,	r12	;#0x0032
    40ce:	4d 43       	clr.b	r13		;
    40d0:	b0 12 0a 41 	call	#16650		;#0x410a
    40d4:	30 41       	ret			

000040d6 <.L50>:
    40d6:	7c 40 1e 00 	mov.b	#30,	r12	;#0x001e
    40da:	4d 43       	clr.b	r13		;
    40dc:	b0 12 0a 41 	call	#16650		;#0x410a
    40e0:	30 41       	ret			

000040e2 <.L42>:
    40e2:	4c 43       	clr.b	r12		;
    40e4:	4d 43       	clr.b	r13		;
    40e6:	b0 12 0a 41 	call	#16650		;#0x410a
    40ea:	30 41       	ret			

000040ec <.L51>:
    40ec:	7c 40 14 00 	mov.b	#20,	r12	;#0x0014
    40f0:	4d 43       	clr.b	r13		;
    40f2:	b0 12 0a 41 	call	#16650		;#0x410a
    40f6:	30 41       	ret			

000040f8 <main>:
    40f8:	b0 12 1e 40 	call	#16414		;#0x401e
    40fc:	4c 43       	clr.b	r12		;
    40fe:	30 41       	ret			

00004100 <getchar_uart>:
    4100:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4104:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    4108:	30 41       	ret			

0000410a <putchar_uart>:
    410a:	82 4c 06 00 	mov	r12,	&0x0006	;
    410e:	82 4d 08 00 	mov	r13,	&0x0008	;
    4112:	30 41       	ret			

