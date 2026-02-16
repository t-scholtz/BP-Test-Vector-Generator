#include <msp430.h>

.section .resetvec,"ax"
.word 0x4000

.extern _start

.section .rstjmp,"ax"
.global rst
rst:
  jmp _start

