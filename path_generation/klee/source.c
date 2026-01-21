// Based on TEA implementation from - https://github.com/coderarjob/tea-c

#include <stdio.h>
#include <stdint.h>

void putchar_uart(int32_t c);
int32_t getchar_uart();

int multiply_loop(int a, int b) {
    int result = 0;
    // Handle negative numbers: use absolute values for the loop
    int abs_a = (a < 0) ? -a : a;
    int abs_b = (b < 0) ? -b : b;

    for (int i = 0; i < abs_a; i++) {
        result += abs_b;
    }

    // Determine the sign of the result
    if ((a < 0 && b >= 0) || (a >= 0 && b < 0)) {
        return -result;
    } else {
        return result;
    }
}


// benchmark_main fuzzing-compatible TEA routine
void benchmark_main() {
    int a = getchar_uart();
    int b = getchar_uart();
    int out = multiply_loop(a, b);
    putchar_uart(out);
    return;
}
