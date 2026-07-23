
// controller.v - controller for RISC-V CPU

module controller (
    input [6:0]  op,
    input [2:0]  funct3,
    input        funct7b5, funct7b0,
    output [1:0] ResultSrc,
    output       MemWrite,
    output       ALUSrc, MemRead,
    output       RegWrite, Jump,
    output [2:0] ImmSrc,
	output [4:0] ALUControl,
	output [1:0] StoreSrc
);

wire [1:0] ALUOp;
wire op3, op5;

main_decoder    md (op, funct3, ResultSrc, MemWrite,
                    ALUSrc, MemRead, RegWrite, Jump, ImmSrc, ALUOp, op3, op5, StoreSrc);

alu_decoder     ad (op[5], funct3, funct7b5, funct7b0, ALUOp, ALUControl);


endmodule

