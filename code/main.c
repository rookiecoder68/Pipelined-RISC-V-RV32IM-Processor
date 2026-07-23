// Define the magic memory-mapped I/O address for our testbench halt signal
#define HALT_ADDR (volatile int*)0x00001000

void main() {
    // Array to be sorted (forces Data Memory usage)
    int arr[10] = {8, 3, 1, 9, 6, 4, 2, 7, 5, 0};
    int n = 10;
    int temp;

    // Bubble Sort Algorithm
    // Stresses branching, load-use hazards, and data forwarding
    for (int i = 0; i < n - 1; i++) {
        for (int j = 0; j < n - i - 1; j++) {
            if (arr[j] > arr[j + 1]) {
                // Swap
                temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }

    // Verification Loop
    int success = 1;
    for (int i = 0; i < n - 1; i++) {
        if (arr[i] > arr[i + 1]) {
            success = 0; // Failed to sort properly
            break;
        }
    }

    // Write to the magic address to signal the Verilog testbench
    if (success) {
        *HALT_ADDR = 1; // PASS
    } else {
        *HALT_ADDR = 2; // FAIL
    }

    // Infinite loop to keep processor busy while TB finishes
    while(1);
}