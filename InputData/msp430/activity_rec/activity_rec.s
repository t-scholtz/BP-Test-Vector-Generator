Disassembly of section .text:

00004010 <_start>:
    4010:	b2 40 80 5a 	mov	#23168,	&0x0120	;#0x5a80
    4014:	20 01 
    4016:	31 40 00 2a 	mov	#10752,	r1	;#0x2a00
    401a:	b0 12 2c 40 	call	#16428		;#0x402c
    401e:	03 43       	nop			
    4020:	03 43       	nop			

00004022 <_exit>:
    4022:	ff 3f       	jmp	$+0      	;abs 0x4022

00004024 <benchmark_main>:
    4024:	b0 12 34 40 	call	#16436		;#0x4034
    4028:	4c 43       	clr.b	r12		;
    402a:	30 41       	ret			

0000402c <main>:
    402c:	b0 12 24 40 	call	#16420		;#0x4024
    4030:	4c 43       	clr.b	r12		;
    4032:	30 41       	ret			

00004034 <getchar_uart>:
    4034:	1c 42 02 00 	mov	&0x0002,r12	;0x0002
    4038:	1d 42 04 00 	mov	&0x0004,r13	;0x0004
    403c:	30 41       	ret			

