#include <stdio.h>
#include <stdint.h>

void putchar_uart(int32_t c);
int32_t getchar_uart();

// Simple insertion sort to sort the array after getchar_uarting values
void sort_array(int32_t arr[], int32_t n) {
    int32_t i, key, j;
    for (i = 1; i < n; i++) {
        key = arr[i];
        j = i - 1;
        
        // Move elements greater than key one position ahead
        while (j >= 0 && arr[j] > key) {
            arr[j + 1] = arr[j];
            j = j - 1;
        }
        arr[j + 1] = key;
    }
}

// Iterative binary search function
int32_t binary_search(int32_t arr[], int32_t low, int32_t high, int32_t x) {
    while (low <= high) {
        int32_t mid = low + (high - low) / 2;
        
        // Check if x is present at mid
        if (arr[mid] == x)
            return mid;
        
        // If x greater, ignore left half
        if (arr[mid] < x)
            low = mid + 1;
        
        // If x is smaller, ignore right half
        else
            high = mid - 1;
    }
    
    // Element not found
    return -1;
}

int32_t benchmark_main(void) {
    int32_t size = 4;
    int32_t arr[size];
    int32_t i;
    int32_t search_value;
    int32_t result;
    
    for (i = 0; i < size; i++) {
        arr[i] = getchar_uart();
    }

    sort_array(arr, size);

    search_value = getchar_uart();
    
    // Perform binary search
    result = binary_search(arr, 0, size-1, search_value);

    putchar_uart(result);
    
    return 0;
}