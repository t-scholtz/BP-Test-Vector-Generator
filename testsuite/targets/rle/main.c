// Based on Michael Dipperstein's RLE algorithm - https://github.com/MichaelDipperstein/rle
// Adapted for bare-metal environment with fixed-size input block

#include <stdio.h>
#include <stdint.h>

void putchar_uart(int32_t c);
int32_t getchar_uart();

#define BLOCK_SIZE 4
#define MAX_ENCODED_SIZE (2 * BLOCK_SIZE)  // Worst-case: no compression
#define MAX_DECODED_SIZE BLOCK_SIZE
#define MAX_RUN_COUNT 255  // Maximum run length (unsigned char max)

// Encode a fixed-size block using RLE
int32_t rle_encode_block(int32_t *input, int32_t *encoded) {
    int32_t in_idx = 0, out_idx = 0;
    int32_t prev = -1;  // Force first char to be different
    unsigned char count = 0;

    while (in_idx < BLOCK_SIZE) {
        int32_t curr = input[in_idx++];
        encoded[out_idx++] = curr;

        // Check for run (two consecutive matching values)
        if (curr == prev) {
            // We have a run - count additional occurrences
            count = 0;
            
            while (in_idx < BLOCK_SIZE && input[in_idx] == prev) {
                count++;
                in_idx++;
                
                if (count == MAX_RUN_COUNT) {
                    // Count maxed out
                    break;
                }
            }
            
            // Write the run count
            encoded[out_idx++] = count;
            
            // If we stopped because of a different character, process it
            if (in_idx < BLOCK_SIZE) {
                curr = input[in_idx++];
                encoded[out_idx++] = curr;
                prev = curr;
            } else {
                // Run ended at EOF
                prev = -1;
            }
        } else {
            // No run
            prev = curr;
        }
    }

    return out_idx;  // Return the number of encoded values
}

// Decode a previously encoded block
int32_t rle_decode_block(int32_t *encoded, int32_t encoded_len, int32_t *decoded) {
    int32_t in_idx = 0, out_idx = 0;
    int32_t prev = -1;  // Force first char to be different

    while (in_idx < encoded_len) {
        int32_t curr = encoded[in_idx++];
        decoded[out_idx++] = curr;

        // Check for run (two consecutive matching values)
        if (curr == prev && in_idx < encoded_len) {
            // We have a run - read count and expand
            int32_t count = encoded[in_idx++];
            
            while (count > 0 && out_idx < MAX_DECODED_SIZE) {
                decoded[out_idx++] = curr;
                count--;
            }
            
            prev = -1;  // Force next char to be different
        } else {
            // No run
            prev = curr;
        }
    }

    return out_idx;  // Return number of decoded values
}

void benchmark_main() {
    int32_t input[BLOCK_SIZE];
    int32_t encoded[MAX_ENCODED_SIZE];
    int32_t decoded[MAX_DECODED_SIZE];

    // Read input block
    for (int32_t i = 0; i < BLOCK_SIZE; i++) {
        input[i] = getchar_uart();
    }

    // Encode the block
    int32_t enc_len = rle_encode_block(input, encoded);
    
    // Output encoded data
    for (int32_t i = 0; i < enc_len; i++) {
        putchar_uart(encoded[i]);
    }

    // Decode the encoded block
    int32_t dec_len = rle_decode_block(encoded, enc_len, decoded);
    
    // Output decoded data (should match input)
    for (int32_t i = 0; i < dec_len; i++) {
        putchar_uart(decoded[i]);
    }

    return;
}