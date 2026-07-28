#include <stdio.h>
#include <stdint.h>

void putchar_uart(int32_t c);
int32_t getchar_uart();

int32_t benchmark_main(void) {
    int32_t size = 10;
    int32_t total = 0;
    int32_t result;
    
    for (int32_t i = 0; i < size; i++) {
        total += getchar_uart();
    }

    result =  total/size;

    putchar_uart(result);
    
    return 0;
}