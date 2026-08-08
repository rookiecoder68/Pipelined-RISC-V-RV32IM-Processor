#!/bin/bash

# 1. Compile C and Assembly to an ELF executable
# Flags: 
# -march=rv32i -mabi=ilp32: Force 32-bit standard integer instructions
# -nostdlib -ffreestanding: Do not link standard C libraries (like printf)
# -T link.ld: Use our custom memory map
riscv64-unknown-elf-gcc -march=rv32i -mabi=ilp32 -nostdlib -ffreestanding -T link.ld boot.s main.c -o rv32i_test.elf

# 2. Extract the raw binary machine code from the ELF
riscv64-unknown-elf-objcopy -O binary --gap-fill=0 rv32i_test.elf rv32i_test.bin

# 3. Convert the binary to a Verilog-friendly HEX file
# 'hexdump' formats the raw binary into 32-bit hex words separated by newlines
hexdump -v -e '1/4 "%08x\n"' rv32i_test.bin > rv32im_test.hex

echo "Build complete. Output written to rv32im_test.hex"