
.section .init

.globl _start
_start:
	mov #10752,	r1	;#0x2a00
	jmp $+4      	;abs 0x4038
	ret

.section .text

_cstart:
	mov #0,	r14	;
	mov #0,	r13	;
	mov #0,	r12	;
	call #16898		;#0x4202
	mov #0,	r14	;
	clr.b r13		;
	mov #512,	r12	;#0x0200
	call #16916		;#0x4214
	call #16880		;#0x41f0
	clr.b r13		;
	clr.b r12		;
	call #16832		;#0x41c0
	jmp $+0      	;abs 0x4062

benchmark_main:
	sub #4,	r1	;r2 As==10

L0^A:
	call #16840		;#0x41c8
	mov r12,	0(r1)	;
	mov r13,	2(r1)	;
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x4086
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x4092
	mov.b #99,	r12	;#0x0063
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x4092
	mov.b #100,	r12	;#0x0064
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+300    	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x40a6
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x40b2
	mov.b #89,	r12	;#0x0059
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x40b2
	mov.b #90,	r12	;#0x005a
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+268    	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x40c6
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x40d2
	mov.b #79,	r12	;#0x004f
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x40d2
	mov.b #80,	r12	;#0x0050
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+236    	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x40e6
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x40f2
	mov.b #69,	r12	;#0x0045
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x40f2
	mov.b #70,	r12	;#0x0046
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+204    	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x4106
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x4112
	mov.b #59,	r12	;#0x003b
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x4112
	mov.b #60,	r12	;#0x003c
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+172    	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x4126
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x4132
	mov.b #49,	r12	;#0x0031
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x4132
	mov.b #50,	r12	;#0x0032
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+140    	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x4146
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x4152
	mov.b #39,	r12	;#0x0027
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x4152
	mov.b #40,	r12	;#0x0028
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+108    	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x4166
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x4172
	mov.b #29,	r12	;#0x001d
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x4172
	mov.b #30,	r12	;#0x001e
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+76     	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x4186
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x4192
	mov.b #19,	r12	;#0x0013
	cmp @r1,	r12	;
	jmp $+14     	;abs 0x4192
	mov.b #20,	r12	;#0x0014
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+44     	;abs 0x41bc
	cmp #0,	2(r1)	;r3 As==00
	nop #$+16     	;abs 0x41a6
	cmp #0,	2(r1)	;r3 As==00
	nop #$+22     	;abs 0x41b2
	mov.b #9,	r12	;
	cmp @r1,	r12	;
	nop #$+14     	;abs 0x41b2
	mov.b #10,	r12	;#0x000a
	clr.b r13		;
	call #16850		;#0x41d2
	jmp $+12     	;abs 0x41bc
	clr.b r12		;
	clr.b r13		;
	call #16850		;#0x41d2
	nop
	add #4,	r1	;r2 As==10
	ret

main:
	call #16484		;#0x4064
	clr.b r12		;
	ret

getchar_uart:
	mov.b #2,	r12	;r3 As==10
	mov 2(r12),	r13	;
	mov @r12,	r12	;
	ret

putchar_uart:
	sub #4,	r1	;r2 As==10
	mov r12,	0(r1)	;
	mov r13,	2(r1)	;
	mov.b #6,	r12	;
	mov @r1,	0(r12)	;
	mov 2(r1),	2(r12)	;
	nop
	add #4,	r1	;r2 As==10
	ret

__libc_init_array:
	mov #16934,	r12	;#0x4226
	cmp #16934,	r12	;#0x4226
	nop #$+4      	;abs 0x41fc
	ret
	mov @r12+,	r13	;
	call r13		;
	jmp $-12     	;abs 0x41f4

memcpy:
	mov r12,	r15	;

L0^A:
	add r13,	r14	;
	cmp r14,	r13	;
	nop #$+4      	;abs 0x420c
	ret
	mov.b @r13+,	0(r15)	;
	inc r15		;
	jmp $-12     	;abs 0x4206

memset:
	add r12,	r14	;

L0^A:
	mov r12,	r15	;
	cmp r14,	r15	;
	nop #$+4      	;abs 0x421e
	ret
	inc r15		;
	mov.b r13,	-1(r15)	; 0xffff
	jmp $-12     	;abs 0x4218

.section .stack

.section __rstjmp

rst:
	jmp $+48     	;abs 0x4030

_fin:
	mov #-8531,	r6	;#0xdead
	nop

_fin_loop:
	jmp $+0      	;abs 0x4008

.section __reset_vector

__reset_vector:
	.byte 0x00, 0x40
