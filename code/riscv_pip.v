module riscv_pip #(parameter WIDTH = 32) (
    input wire clk,
    input wire rst, 
    output wire [WIDTH-1:0] PC, Instr,
    output wire [WIDTH-1:0] WriteData, DataAdr,
    input wire [WIDTH-1:0] ReadData,
    output wire MemWrite, MemRead, 
    output wire [WIDTH-1:0] Result,
    output wire [1:0] StoreSrc
);

// Internal signals for top module

// Fetch cycle signals
wire [WIDTH-1:0] PC_D, PCPlus4_D, Instr_D;

// Decode cycle signals
wire [WIDTH-1:0] PCPlus4_E, ImmExt_E, RegData1_E, RegData2_E, PC_E;
wire [4:0] Rd_E, Rs1_E, Rs2_E;
wire RegWrite_E, ALUSrc_E, MemRead_E, MemWrite_E, Jump_E;
wire [1:0] ResultSrc_E;
wire [4:0] ALUControl_E;
wire [6:0] op_E;
wire [2:0] funct3_E;
wire [1:0] StoreSrc_E;
wire [4:0] rs1, rs2;

// Execute cycle signals
wire [WIDTH-1:0] PCPlus4_M, ALUResult_M, RegData2_M, lui_or_auipc_M;
wire [WIDTH-1:0] PCTarget_E;
wire [4:0] Rd_M;
wire RegWrite_M, MemWrite_M, MemRead_M;
wire [1:0] ResultSrc_M;
wire [2:0] funct3_M;
wire [1:0] StoreSrc_M;
wire [1:0] PCSrc_E;
wire Branch_E;
wire [WIDTH-1:0] ALUResult_E;

// Memory cycle signals
wire [WIDTH-1:0] MemData_W, ALUResult_W, PCPlus4_W, lui_or_auipc_W, ALUResult;
wire [4:0] Rd_W;
wire RegWrite_W;
wire [1:0] ResultSrc_W;
wire [WIDTH-1:0] ForwardResult_M;

// Writeback cycle signals
wire [WIDTH-1:0] Result_W;

// Hazard control signals
wire [1:0] ForwardA_E, ForwardB_E;
wire Stall_D, Stall_F, Flush_E, Flush_D;


// Instantiations for top module
fetch_cycle #(WIDTH) fetch_cycle (
    .clk(clk),
    .rst(rst),
    .Stall_F(Stall_F),
    .Stall_D(Stall_D),
    .Flush_D(Flush_D),
    .PCSrc_E(PCSrc_E),
    .PCTarget_E(PCTarget_E),
    .ALUResult_E(ALUResult_E),
    .PC_D(PC_D),
    .PCPlus4_D(PCPlus4_D),
    .Instr_D(Instr_D)
);

decode_cycle #(WIDTH) decode_cycle (
    .clk(clk),
    .rst(rst),
    .Flush_E(Flush_E),
    .Instr_D(Instr_D),
    .PCPlus4_D(PCPlus4_D),
    .PC_D(PC_D),
    .RegWrite_W(RegWrite_W),
    .Result_W(Result_W),
    .Rd_W(Rd_W),
    .PCPlus4_E(PCPlus4_E),
    .ImmExt_E(ImmExt_E),
    .RegData1_E(RegData1_E),
    .RegData2_E(RegData2_E),
    .PC_E(PC_E),
    .Rd_E(Rd_E),
    .Rs1_E(Rs1_E),
    .Rs2_E(Rs2_E),
    .RegWrite_E(RegWrite_E),
    .ALUSrc_E(ALUSrc_E),
    .MemRead_E(MemRead_E),
    .MemWrite_E(MemWrite_E),
    .Jump_E(Jump_E),
    .ResultSrc_E(ResultSrc_E),
    .ALUControl_E(ALUControl_E),
    .op_E(op_E),
    .funct3_E(funct3_E),
    .StoreSrc_E(StoreSrc_E),
    .rs1(rs1),
    .rs2(rs2)
);

execute_cycle #(WIDTH) execute_cycle (
    .clk(clk),
    .rst(rst),
    .PCPlus4_E(PCPlus4_E),
    .ImmExt_E(ImmExt_E),
    .RegData1_E(RegData1_E),
    .RegData2_E(RegData2_E),
    .PC_E(PC_E),
    .ALUResult(ForwardResult_M),
    .Result(Result_W),
    .Rd_E(Rd_E),
    .Rs1_E(Rs1_E),
    .Rs2_E(Rs2_E),
    .RegWrite_E(RegWrite_E),
    .ResultSrc_E(ResultSrc_E),
    .ALUSrc_E(ALUSrc_E),
    .MemWrite_E(MemWrite_E),
    .MemRead_E(MemRead_E),
    .ALUControl_E(ALUControl_E),
    .Jump_E(Jump_E),
    .StoreSrc_E(StoreSrc_E),
    .op_E(op_E),
    .funct3_E(funct3_E),
    .ForwardA_E(ForwardA_E),
    .ForwardB_E(ForwardB_E),
    .PCPlus4_M(PCPlus4_M),
    .ALUResult_M(ALUResult_M),
    .RegData2_M(RegData2_M),
    .lui_or_auipc_M(lui_or_auipc_M),
    .PCTarget_E(PCTarget_E),
    .Rd_M(Rd_M),
    .RegWrite_M(RegWrite_M),
    .ResultSrc_M(ResultSrc_M),
    .MemWrite_M(MemWrite_M),
    .MemRead_M(MemRead_M),
    .funct3_M(funct3_M),
    .StoreSrc_M(StoreSrc_M),
    .PCSrc_E(PCSrc_E),
    .Branch_E(Branch_E),
    .ALUResult_E(ALUResult_E)
);

memory_cycle #(WIDTH) memory_cycle (
    .clk(clk),
    .rst(rst),
    .ALUResult_M(ALUResult_M),
    .RegData2_M(RegData2_M),
    .PCPlus4_M(PCPlus4_M),
    .lui_or_auipc_M(lui_or_auipc_M),
    .Rd_M(Rd_M),
    .RegWrite_M(RegWrite_M),
    .ResultSrc_M(ResultSrc_M),
    .MemWrite_M(MemWrite_M),
    .MemRead_M(MemRead_M),
    .StoreSrc_M(StoreSrc_M),
    .funct3_M(funct3_M),
    .ReadData(ReadData),
    .MemData_W(MemData_W),
    .ALUResult_W(ALUResult_W),
    .PCPlus4_W(PCPlus4_W),
    .lui_or_auipc_W(lui_or_auipc_W),
    .Rd_W(Rd_W),
    .RegWrite_W(RegWrite_W),
    .ResultSrc_W(ResultSrc_W),
    .ALUResult(ALUResult)
);

assign ForwardResult_M = (ResultSrc_M == 2'b11) ? lui_or_auipc_M : ALUResult_M;

writeback_cycle #(WIDTH) writeback_cycle (
    .clk(clk),
    .rst(rst),
    .MemData_W(MemData_W),
    .ALUResult_W(ALUResult_W),
    .PCPlus4_W(PCPlus4_W),
    .lui_or_auipc_W(lui_or_auipc_W),
    .RdW(Rd_W),
    .RegWrite_W(RegWrite_W),
    .ResultSrc_W(ResultSrc_W),
    .Result_W(Result_W),
    .Result(Result)
);

hazard_control_unit hazard_control_unit (
    .rst(rst),
    .Rs1_D(rs1),
    .Rs2_D(rs2),
    .Rs1_E(Rs1_E),
    .Rs2_E(Rs2_E),
    .Rd_E(Rd_E),
    .Rd_M(Rd_M),
    .Rd_W(Rd_W),
    .RegWrite_M(RegWrite_M),
    .RegWrite_W(RegWrite_W),
    .MemRead_E(MemRead_E),
    .PCSrc_E(PCSrc_E),
    .StallF(Stall_F),
    .StallD(Stall_D),
    .FlushE(Flush_E),
    .FlushD(Flush_D),
    .ForwardA(ForwardA_E),
    .ForwardB(ForwardB_E)
);

// Output assignments
assign PC = PC_D;
assign Instr = Instr_D;
assign WriteData = RegData2_M;
assign DataAdr = ALUResult_M;
assign MemWrite = MemWrite_M;
assign MemRead = MemRead_M;
assign StoreSrc = StoreSrc_M;
assign Result = Result_W;


endmodule