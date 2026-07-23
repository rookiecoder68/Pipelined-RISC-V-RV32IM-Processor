module execute_cycle #(parameter WIDTH = 32)(

    input wire clk, rst,
    input wire [WIDTH-1:0] PCPlus4_E, ImmExt_E, RegData1_E, RegData2_E, PC_E, ALUResult, Result,
    input wire [4:0] Rd_E, Rs1_E, Rs2_E,
    input wire RegWrite_E,
    input wire [1:0] ResultSrc_E,
    input wire ALUSrc_E, MemWrite_E, MemRead_E,
    input wire [4:0] ALUControl_E,
    input wire Jump_E,
    input wire [1:0] StoreSrc_E,
    input wire [6:0] op_E,
    input wire [2:0] funct3_E,
    input wire [1:0] ForwardA_E, ForwardB_E,
    output reg [WIDTH-1:0] PCPlus4_M, ALUResult_M, RegData2_M, lui_or_auipc_M,
    output wire [WIDTH-1:0] PCTarget_E,
    output reg [4:0] Rd_M,
    output reg RegWrite_M,
    output reg [1:0] ResultSrc_M,
    output reg MemWrite_M, MemRead_M,
    output reg [2:0] funct3_M,
    output reg [1:0] StoreSrc_M, 
    output wire [1:0] PCSrc_E,
    output wire Branch_E,
    output wire [WIDTH-1:0] ALUResult_E
);

// Internal signals
wire [WIDTH-1:0] SrcA, SrcB, ALUResult_comb, lui_or_auipc, SrcA_Hazard_free, SrcB_Hazard_free;
wire zero, negative, carry, S, U;

// instantiations

// Hazard forwarding muxes
mux3 #(WIDTH) forwardAmux (RegData1_E, Result, ALUResult, ForwardA_E, SrcA_Hazard_free);
mux3 #(WIDTH) forwardBmux (RegData2_E, Result, ALUResult, ForwardB_E, SrcB_Hazard_free);

// ALU inputs
mux2 #(WIDTH) srcbmux(SrcB_Hazard_free, ImmExt_E, ALUSrc_E, SrcB);

// ALU operation
alu alu_unit (SrcA, SrcB, ALUControl_E, ALUResult_comb, zero, negative, carry, S, U);

// PC target calculation
adder pcaddbranch(PC_E, ImmExt_E, PCTarget_E);

// LUI or AUIPC operation
mux2 #(WIDTH) lui_or_auipcmux(PCTarget_E, ImmExt_E, op_E[5], lui_or_auipc);

// PC Source calculation
branch_jump_controller bjc(op_E, funct3_E, zero, negative, carry, S, U, Jump_E, PCSrc_E, Branch_E);

// Assignments
assign SrcA = SrcA_Hazard_free;
assign ALUResult_E = ALUResult_comb;

// Sequential logic for pipeline registers
always @(posedge clk or posedge rst) begin
    if (rst) begin
        PCPlus4_M <= 0;
        ALUResult_M <= 0;
        RegData2_M <= 0;
        lui_or_auipc_M <= 0;
        Rd_M <= 0;
        RegWrite_M <= 0;
        ResultSrc_M <= 0;
        MemWrite_M <= 0;
        StoreSrc_M <= 0;
        MemRead_M <= 0;
        funct3_M <= 0;

    end else begin
        PCPlus4_M <= PCPlus4_E;
        ALUResult_M <= ALUResult_E;
        RegData2_M <= SrcB_Hazard_free;
        lui_or_auipc_M <= lui_or_auipc;
        Rd_M <= Rd_E;
        RegWrite_M <= RegWrite_E;
        ResultSrc_M <= ResultSrc_E;
        MemWrite_M <= MemWrite_E;
        StoreSrc_M <= StoreSrc_E;
        MemRead_M <= MemRead_E;
        funct3_M <= funct3_E;
    end
end

endmodule