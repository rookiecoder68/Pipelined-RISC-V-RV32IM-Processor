module memory_cycle #(parameter WIDTH = 32) (
    input wire clk,
    input wire rst,
    input wire [WIDTH-1:0] ALUResult_M, RegData2_M, PCPlus4_M, lui_or_auipc_M,
    input wire [4:0] Rd_M,
    input wire RegWrite_M,
    input wire [1:0] ResultSrc_M,
    input wire MemWrite_M,
    input wire [1:0] StoreSrc_M,
    input wire [2:0] funct3_M,
    input wire [WIDTH-1:0] ReadData,
    output reg [WIDTH-1:0] MemData_W, ALUResult_W, PCPlus4_W, lui_or_auipc_W,
    output reg [4:0] Rd_W,
    output reg RegWrite_W,
    output reg [1:0] ResultSrc_W,
    output wire [WIDTH-1:0] ALUResult
);

// Internal signals
wire [WIDTH-1:0] MemData;


// instantiations
mux5 #(WIDTH) load_variationmux (
    {{24{ReadData[7]}}, ReadData[7:0]},
    {{16{ReadData[15]}}, ReadData[15:0]},
    ReadData,
    {24'b0, ReadData[7:0]},
    {16'b0, ReadData[15:0]},
    funct3_M, MemData
);

// Sequential logic for pipeline registers
always @(posedge clk or posedge rst) begin
    if (rst) begin
        MemData_W <= 0;
        ALUResult_W <= 0;
        PCPlus4_W <= 0;
        lui_or_auipc_W <= 0;
        Rd_W <= 0;
        RegWrite_W <= 0;
        ResultSrc_W <= 0;
    end else begin
        MemData_W <= MemData;
        ALUResult_W <= ALUResult_M;
        PCPlus4_W <= PCPlus4_M;
        lui_or_auipc_W <= lui_or_auipc_M;
        Rd_W <= Rd_M;
        RegWrite_W <= RegWrite_M;
        ResultSrc_W <= ResultSrc_M;
    end
end

// Output assignments
assign ALUResult = ALUResult_M;
endmodule