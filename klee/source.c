#include <stdio.h>

void putchar_uart(int c);
int getchar_uart();

void benchmark_main() {
    int input;
    input = getchar_uart();
    
    if ( input > 5) input = 5;

    for( int i = 0; i < input; i ++ ){
        putchar_uart(i);
    }

    return;
}
