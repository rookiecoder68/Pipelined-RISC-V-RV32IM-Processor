module writeback_cycle #(parameter WIDTH = 32)(
    input wire clk,
    input wire rst,
    input wire [WIDTH-1:0] MemData_W, ALUResult_W, PCPlus4_W, lui_or_auipc_W,
    input wire [4:0] RdW,
    input wire RegWrite_W,
    input wire [1:0] ResultSrc_W,
    output wire [WIDTH-1:0] Result_W,
    output wire [WIDTH-1:0] Result
);

// Assignments 
assign Result = Result_W;

// Instantiations
mux4 #(WIDTH) resultmux (ALUResult_W, MemData_W, PCPlus4_W, lui_or_auipc_W, ResultSrc_W, Result_W);
endmodule
