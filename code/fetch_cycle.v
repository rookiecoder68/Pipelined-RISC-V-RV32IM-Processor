module fetch_cycle #(parameter WIDTH = 32) (
    input wire clk,
    input wire rst,
    input wire Stall_F, Stall_D, Flush_D,
    input wire [1:0] PCSrc_E, 
    input wire [WIDTH-1:0] PCTarget_E, ALUResult_E,
    output reg [WIDTH-1:0] PC_D,
    output reg [WIDTH-1:0] PCPlus4_D, 
    output reg [WIDTH-1:0] Instr_D
);

reg [WIDTH - 1:0] PC_F;
wire [WIDTH - 1:0] PCF, PCPlus4_F, Instr_F;

// Instantiations 
mux4 #(WIDTH) pc_mux(PCPlus4_F, PCTarget_E, ALUResult_E, PCPlus4_F, PCSrc_E, PCF);
instr_mem #(WIDTH, WIDTH, 2048) instr_mem(PC_F, Instr_F);
adder #(WIDTH) pc_adder(PC_F, 32'd4, PCPlus4_F);

// Sequential logic for pipeline registers
always @(posedge clk or posedge rst) begin
    // 1. PC_F Update Logic (Independent of Flush_D)
    if (rst) begin
        PC_F <= 0;
    end else if (!Stall_F) begin
        PC_F <= PCF;
    end

    // 2. Decode Stage Pipeline Registers
    if (rst || Flush_D) begin
        PC_D <= 0;
        PCPlus4_D <= 0;
        Instr_D <= 0;
    end else if (!Stall_D) begin
        PC_D <= PC_F;
        PCPlus4_D <= PCPlus4_F;
        Instr_D <= Instr_F;
    end
end

endmodule