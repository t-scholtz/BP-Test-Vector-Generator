#include <msp430.h>

.section .rstjmp,"ax"
.global rst
rst:
  jmp _start




