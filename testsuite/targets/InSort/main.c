#include <stdio.h>
#include <stdint.h>

void putchar_uart(int32_t c);
int32_t getchar_uart();

void insertionSort(int32_t arr[], int32_t N) {

    for (int32_t i = 1; i < N; i++) {
        int32_t key = arr[i];
        int32_t j = i - 1;

        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            j = j - 1;
        }

        arr[j + 1] = key;
    }
}

int32_t benchmark_main() {
    int32_t N = 4;
    int32_t arr[N];
    int32_t i;
    
    for (i = 0; i < N; i++) {
        arr[i] = getchar_uart();
    }
    insertionSort(arr, N);

    for (i = 0; i < N; i++) {
        putchar_uart(arr[i]);
    }

    return 0;
}