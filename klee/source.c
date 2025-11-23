#include <stdio.h>

void putchar_uart(int c);
int getchar_uart();


void benchmark_main() {
    int input;
    input = getchar_uart();
    if (input >= 100) {
        putchar_uart(100);
    } else if (input >= 100) {
        putchar_uart(100);
    } else if (input >= 90) {
        putchar_uart(90);
    } else if (input >= 80) {
        putchar_uart(80);
    } else if (input >= 70) {
        putchar_uart(70);
    } else if (input >= 60) {
        putchar_uart(60);
    } else if (input >= 50) {
        putchar_uart(50);
    } else if (input >= 40) {
        putchar_uart(40);
    } else if (input >= 30) {
        putchar_uart(30);
    } else if (input >= 20) {
        putchar_uart(20);
    } else if (input >= 10) {
        putchar_uart(10);
    } else {
        putchar_uart(0);
    }
    return;
}
