#include <klee/klee.h>

int benchmark_main(void);

int getchar_uart(void) {
    int a;
    klee_make_symbolic(&a, sizeof(a), "a");
    return a;
}

void putchar_uart(int value) {
    klee_print_expr("Ouput value: ", value);
}

int main(void)
{
    benchmark_main();

}
