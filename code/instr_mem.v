
// instr_mem.v - instruction memory

module instr_mem #(parameter DATA_WIDTH = 32, ADDR_WIDTH = 32, MEM_SIZE = 2048) (
    input       [ADDR_WIDTH-1:0] instr_addr,
    output      [DATA_WIDTH-1:0] instr
);

// array of 64 32-bit words or instructions
reg [DATA_WIDTH-1:0] instr_ram [0:MEM_SIZE-1];

initial begin
    // Use the new, more comprehensive test file.
   $readmemh("../code/rv32im_test.hex", instr_ram);
end

// word-aligned memory access
// combinational read logic
// 1st 2 bits left due to word allignment and a difference of 4 bytes thus formed
assign instr = instr_ram[instr_addr[31:2] % MEM_SIZE];

endmodule
