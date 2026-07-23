.section .init
    .global _start

_start:
    # Initialize the Stack Pointer (x2)
    # We point it to the top of our Data Memory (e.g., 4KB / 0x1000)
    li sp, 0x00001000

    # Jump to the main C function
    jal main

    # Infinite loop trap if main ever returns
halt:
    j halt