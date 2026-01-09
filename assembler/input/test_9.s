
.section .init

.globl _start
_start:
	.byte 0x31, 0x40, 0x00, 0x2a
	jmp $+4
	ret

.section .text

_cstart:
	.byte 0x3e, 0x40, 0x00, 0x00
	.byte 0x3d, 0x40, 0x00, 0x00
	.byte 0x3c, 0x40, 0x00, 0x00
	call 16898		;0x4202
	.byte 0x3e, 0x40, 0x00, 0x00
	clr.b r13		;
	.byte 0x3c, 0x40, 0x00, 0x02
	call 16916		;0x4214
	call 16880		;0x41f0
	clr.b r13		;
	clr.b r12		;
	call 16832		;0x41c0
	jmp .

benchmark_main:
	.byte 0x21, 0x82
	call 16840		;0x41c8
	.byte 0x81, 0x4c, 0x00, 0x00
	.byte 0x81, 0x4d, 0x02, 0x00
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 99,	r12	;0x0063
	cmp @r1,	r12	;
	jmp $+14
	mov.b 100,	r12	;0x0064
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+300
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 89,	r12	;0x0059
	cmp @r1,	r12	;
	jmp $+14
	mov.b 90,	r12	;0x005a
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+268
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 79,	r12	;0x004f
	cmp @r1,	r12	;
	jmp $+14
	mov.b 80,	r12	;0x0050
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+236
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 69,	r12	;0x0045
	cmp @r1,	r12	;
	jmp $+14
	mov.b 70,	r12	;0x0046
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+204
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 59,	r12	;0x003b
	cmp @r1,	r12	;
	jmp $+14
	mov.b 60,	r12	;0x003c
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+172
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 49,	r12	;0x0031
	cmp @r1,	r12	;
	jmp $+14
	mov.b 50,	r12	;0x0032
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+140
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 39,	r12	;0x0027
	cmp @r1,	r12	;
	jmp $+14
	mov.b 40,	r12	;0x0028
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+108
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 29,	r12	;0x001d
	cmp @r1,	r12	;
	jmp $+14
	mov.b 30,	r12	;0x001e
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+76
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 19,	r12	;0x0013
	cmp @r1,	r12	;
	jmp $+14
	mov.b 20,	r12	;0x0014
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+44
	cmp 0,	2(r1)	;r3 As==00
	nop #$+16
	cmp 0,	2(r1)	;r3 As==00
	nop #$+22
	mov.b 9,	r12	;
	cmp @r1,	r12	;
	nop #$+14
	mov.b 10,	r12	;0x000a
	clr.b r13		;
	call 16850		;0x41d2
	jmp $+12
	clr.b r12		;
	clr.b r13		;
	call 16850		;0x41d2
	nop
	.byte 0x21, 0x52
	ret

main:
	call 16484		;0x4064
	clr.b r12		;
	ret

getchar_uart:
	mov.b 2,	r12	;r3 As==10
	.byte 0x1d, 0x4c, 0x02, 0x00
	.byte 0x2c, 0x4c
	ret

putchar_uart:
	.byte 0x21, 0x82
	.byte 0x81, 0x4c, 0x00, 0x00
	.byte 0x81, 0x4d, 0x02, 0x00
	mov.b 6,	r12	;
	.byte 0xac, 0x41, 0x00, 0x00
	.byte 0x9c, 0x41, 0x02, 0x00
	.byte 0x02, 0x00
	nop
	.byte 0x21, 0x52
	ret

__libc_init_array:
	.byte 0x3c, 0x40, 0x26, 0x42
	cmp 16934,	r12	;0x4226
	nop #$+4
	ret
	.byte 0x3d, 0x4c
	call r13		;
	jmp $-12

memcpy:
	.byte 0x0f, 0x4c
	.byte 0x0e, 0x5d
	cmp r14,	r13	;
	nop #$+4
	ret
	mov.b @r13+,	0(r15)	;
	inc r15		;
	jmp $-12

memset:
	.byte 0x0e, 0x5c
	.byte 0x0f, 0x4c
	cmp r14,	r15	;
	nop #$+4
	ret
	inc r15		;
	mov.b r13,	-1(r15)	; 0xffff
	jmp $-12

.section .stack
