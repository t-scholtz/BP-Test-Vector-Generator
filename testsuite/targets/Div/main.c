#include <stdio.h>
#include <stdint.h>

void putchar_uart(int32_t c);
int32_t getchar_uart();

int32_t benchmark_main() {
    int32_t a = getchar_uart();
    int32_t b = getchar_uart();
    int32_t c = a / b;
    putchar_uart(c);
    return 0;
}
