#!/usr/bin/env bash

# Exit immediately if a command fails
set -e

# Get the first argument
TARGET="$1"

# Check that an argument was provided
if [[ -z "$TARGET" ]]; then
    echo "Usage: $0 <target>"
    echo "Available targets: msp430, riscv"
    exit 1
fi

case "$TARGET" in
    msp430)
        echo "Building for MSP430..."
        ./scripts/build_msp430.sh
        ;;
    riscv)
        echo "Building for RISC-V..."
        ./scripts/build_riscv.sh
        ;;
    *)
        echo "Unknown target: $TARGET"
        echo "Available targets: msp430, riscv"
        exit 1
        ;;
esac
