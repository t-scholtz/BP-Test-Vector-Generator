#!/usr/bin/env bash
set -e  # Exit immediately if a command fails
set -u  # Treat unset variables as an error

CFLAGS="-Wall  -nostdlib -nostartfiles -mmcu=msp430f1611 -mhwmult=none -Wl,--no-gc-sections"

# Directories
INPUT_DIR="input"
OUTPUT_DIR="output"
BIN_DIR="bin"
LINKER_SCRIPT="hw/msp430/memmap.ld"

# Prepare directories
rm -rf "$OUTPUT_DIR" "$BIN_DIR"
mkdir -p "$OUTPUT_DIR" "$BIN_DIR"

echo ""
echo "=== Building MSP430 assembly files ==="
echo ""

for file in "$INPUT_DIR"/*.s; do
    base=$(basename "$file" .s)
    echo "→ Assembling $file → bin/$base.elf"
    msp430-elf-gcc $CFLAGS -T "$LINKER_SCRIPT" "$file" "hw/msp430/boot.s" -o "$BIN_DIR/$base.elf"
    msp430-elf-objcopy -O verilog "$BIN_DIR/$base.elf" "$OUTPUT_DIR/$base.hex"
    python3 scripts/msp_mem_format.py "$OUTPUT_DIR/$base.hex"
    sed -i 's/129[02]/12B0/g' "$OUTPUT_DIR/$base.hex"
done

rm -rf $INPUT_DIR/*