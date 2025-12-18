#include <klee/klee.h>

int32_t benchmark_main(void);

int32_t getchar_uart(void) {
    int32_t a;
    klee_make_symbolic(&a, sizeof(a), "a");
    return a;
}

void putchar_uart(int32_t value) {
    klee_print_expr("Ouput value: ", value);
}

int main(void)
{
    benchmark_main();

}
