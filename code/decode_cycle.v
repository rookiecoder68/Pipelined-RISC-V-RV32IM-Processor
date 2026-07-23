module decode_cycle #(parameter WIDTH = 32) (
    input wire clk,
    input wire rst, Flush_E,
    input wire [WIDTH-1:0] Instr_D, PCPlus4_D, PC_D,
    input wire RegWrite_W,
    input wire [WIDTH-1:0] Result_W,
    input wire [4:0] Rd_W,
    output reg [WIDTH-1:0] PCPlus4_E, ImmExt_E, RegData1_E, RegData2_E, PC_E,
    output reg [4:0] Rd_E, Rs1_E, Rs2_E,
    output reg RegWrite_E, ALUSrc_E, MemRead_E, MemWrite_E, Jump_E,
    output reg [1:0] ResultSrc_E,
    output reg [4:0] ALUControl_E,
    output reg [6:0] op_E,
    output reg [2:0] funct3_E,
    output reg [1:0] StoreSrc_E,
    output wire [4:0] rs1, rs2
);

// internal signals
wire [6:0] op, funct7;
wire [2:0] funct3;
wire [4:0] rd_D;
wire [WIDTH-1:0] ImmExt_D, RegData1_D, RegData2_D;
wire [2:0] immsrc;
wire RegWrite_D, ALUSrc_D, MemRead_D, MemWrite_D, Jump_D;
wire [1:0] ResultSrc_D;
wire [4:0] ALUControl_D;
wire [1:0] StoreSrc_D;
wire zero, negative, carry, S, U;

// Assignments
assign op = Instr_D[6:0];
assign funct7 = Instr_D[31:25];
assign funct3 = Instr_D[14:12];
assign rs1 = Instr_D[19:15];
assign rs2 = Instr_D[24:20];
assign rd_D = Instr_D[11:7];

// instantiations
imm_extend imm_ext (Instr_D[31:7], immsrc, ImmExt_D);
reg_file reg_file (clk, RegWrite_W, rs1, rs2, Rd_W, Result_W, RegData1_D, RegData2_D);
controller controller (op, funct3, funct7[5], funct7[0],
                       ResultSrc_D, MemWrite_D, ALUSrc_D, MemRead_D, RegWrite_D, Jump_D,
                       immsrc, ALUControl_D, StoreSrc_D);

// Sequential logic for pipeline registers
always @(posedge clk or posedge rst) begin
    if (rst || Flush_E) begin
        PCPlus4_E <= 0;
        ImmExt_E <= 0;
        RegData1_E <= 0;
        RegData2_E <= 0;
        Rd_E <= 0;
        RegWrite_E <= 0;
        ResultSrc_E <= 0;
        ALUSrc_E <= 0;
        MemWrite_E <= 0;
        ALUControl_E <= 0;
        Jump_E <= 0;
        op_E <= 0;
        funct3_E <= 0;
        PC_E <= 0;
        StoreSrc_E <= 0;
        MemRead_E <= 0;
        Rs1_E <= 0;
        Rs2_E <= 0;
    end else begin
        PCPlus4_E <= PCPlus4_D;
        ImmExt_E <= ImmExt_D;
        RegData1_E <= RegData1_D;
        RegData2_E <= RegData2_D;
        Rd_E <= rd_D;
        RegWrite_E <= RegWrite_D;
        ResultSrc_E <= ResultSrc_D;
        ALUSrc_E <= ALUSrc_D;
        MemWrite_E <= MemWrite_D;
        MemRead_E <= MemRead_D;
        ALUControl_E <= ALUControl_D;
        Jump_E <= Jump_D;
        op_E <= op;
        funct3_E <= funct3;
        PC_E <= PC_D;
        StoreSrc_E <= StoreSrc_D;
        Rs1_E <= rs1;
        Rs2_E <= rs2;

        end
    end









endmodule