#include <stdio.h>

void putchar_uart(int c);
int getchar_uart();

int benchmark_main(void) {
    int i;
    int sum = 0;

    for (i = 0; i < 10; i++) {
        if (i % 2 == 0) {
            sum += i;   // add even numbers
        } else {
            sum -= i;   // subtract odd numbers
        }
    }

    return sum;
}