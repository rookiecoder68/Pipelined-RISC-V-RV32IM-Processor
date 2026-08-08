#define HALT_ADDR (volatile int*)0x00001000

// A global array placed in the .data section.
// This ensures it maps cleanly to the lower indices of your data_mem.
volatile int test_array[4] = {25, 4, 0, 0};

/* 
 * __attribute__((noinline)) forces the compiler to generate JAL (Jump and Link) 
 * and JALR (Jump and Link Register) instructions, testing the control hazard logic.
 */
__attribute__((noinline)) int rv32im_stress_test(int a, int b) {
    int res = a;
    
    // 1. M-Extension (Hardware Multiplication/Division)
    int prod = res * b;         // Generates MUL
    int quot = prod / 2;        // Generates DIV
    int rem  = quot % 7;        // Generates REM
    
    // 2. Arithmetic & Logical (Base Integer)
    res = rem + 15;             // Generates ADDI
    res = res - b;              // Generates SUB
    res = res ^ 0xAA;           // Generates XORI
    res = res | 0x01;           // Generates ORI
    res = res & 0xFF;           // Generates ANDI
    
    // 3. Shifts
    res = res << 2;             // Generates SLLI (Shift Left Logical)
    res = res >> 1;             // Generates SRLI (Shift Right Logical)
    
    // Force SRAI (Shift Right Arithmetic - preserves the sign bit)
    int negative_val = -100;
    negative_val = negative_val >> 2; 
    
    res = res + negative_val;   // Generates ADD

    return res;
}

void main() {
    int success = 1;

    // --- SUBROUTINE AND MATH VERIFICATION ---
    test_array[2] = rv32im_stress_test(test_array[0], test_array[1]);
    
    // --- MEMORY SUB-WORD VERIFICATION ---
    // Force the compiler to test your data_mem byte-enables (StoreSrc multiplexing)
    volatile char* byte_ptr = (volatile char*)&test_array[3];
    byte_ptr[0] = 0x11;    // Generates SB (Store Byte)
    byte_ptr[1] = 0x22;    // Generates SB 
    
    volatile short* half_ptr = (volatile short*)&test_array[3];
    half_ptr[1] = 0x3344;  // Generates SH (Store Halfword into upper 16 bits)
    
    // If successful, test_array[3] physically holds 0x33442211 (Little-Endian)
    
    // Force Sub-Word Loads (Test sign-extension on incoming memory data)
    volatile unsigned char b_read = byte_ptr[1]; // Generates LBU
    volatile short h_read = half_ptr[1];         // Generates LH

    // --- CONDITIONAL BRANCH VERIFICATION ---
    // BNE (Branch Not Equal)
    if (b_read != 0x22) success = 0;
    
    // BEQ (Branch Equal)
    if (h_read == 0x3344) {
        // Pass
    } else {
        success = 0;
    }

    // BEQ (Branch Equal)
    if (test_array[2] == 389) { 
        // The negative arithmetic shift ensures this path is taken
    } else {
        success = 0;
    }

    // --- HALT SEQUENCE ---
    if (success) {
        *HALT_ADDR = 1; // PASS
    } else {
        *HALT_ADDR = 2; // FAIL
    }

    while(1);
}