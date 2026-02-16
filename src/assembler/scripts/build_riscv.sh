#!/usr/bin/env bash
set -e  # Exit immediately if a command fails
set -u  # Treat unset variables as an error

#Not sure if thie will work - -ffixed-t6" reserve t6 for tramp

# Compiler flags
CFLAGS="-nostartfiles -nostdlib -ffreestanding -march=rv32im -mabi=ilp32 -O1 -ffixed-t6""

# Directories
INPUT_DIR="input"
OUTPUT_DIR="output"
BIN_DIR="bin"
LINKER_SCRIPT="hw/riscv/memmap.ld"

# Prepare directories
rm -rf "$OUTPUT_DIR" "$BIN_DIR"
mkdir -p "$OUTPUT_DIR" "$BIN_DIR"

echo ""
echo "=== Building RISC-V assembly files ==="
echo ""

for file in "$INPUT_DIR"/*.s; do
    base=$(basename "$file" .s)
    echo "→ Assembling $file → bin/$base.elf"
    riscv64-unknown-elf-gcc $CFLAGS -T "$LINKER_SCRIPT" "$file" -o "$BIN_DIR/$base.elf"
    riscv64-unknown-elf-objcopy -O verilog "$BIN_DIR/$base.elf" "$OUTPUT_DIR/$base.hex"
    python3 scripts/mem_format.py "$OUTPUT_DIR/$base.hex"
done

rm -rf $INPUT_DIR/*
