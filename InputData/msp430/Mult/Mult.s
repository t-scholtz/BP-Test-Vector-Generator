
/home/tjscholtz/Desktop/BespokeProcessorTestEnviroment/rivet/build/programs/msp430/Mult/Mult.elf:     file format elf32-msp430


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
    4096:	3a 40 24 40 	mov	#16420,	r10	;#0x4024
    409a:	8a 12       	call	r10		;
    409c:	06 4c       	mov	r12,	r6	;
    409e:	07 4d       	mov	r13,	r7	;
    40a0:	8a 12       	call	r10		;
    40a2:	0e 4c       	mov	r12,	r14	;
    40a4:	0f 4d       	mov	r13,	r15	;
    40a6:	0c 46       	mov	r6,	r12	;
    40a8:	0d 47       	mov	r7,	r13	;
    40aa:	b0 12 40 40 	call	#16448		;#0x4040
    40ae:	b0 12 2e 40 	call	#16430		;#0x402e
    40b2:	4c 43       	clr.b	r12		;
    40b4:	4d 43       	clr.b	r13		;
    40b6:	36 41       	pop	r6		;
    40b8:	37 41       	pop	r7		;
    40ba:	3a 41       	pop	r10		;
    40bc:	30 41       	ret			
