
// alu_decoder.v - logic for ALU decoder

module alu_decoder (
    input            opb5,
    input [2:0]      funct3,
    input            funct7b5, funct7b0,
    input [1:0]      ALUOp,
    output reg [4:0] ALUControl
);

always @(*) begin
    case (ALUOp)
        2'b00: ALUControl = 5'b00000;             // addition
        2'b01: ALUControl = 5'b00001;             // subtraction
        default:
            case (funct3) // R-type or I-type ALU
                3'b000: begin
                    // True for R-type subtract
                    if   (funct7b5 & opb5) ALUControl = 5'b00001; //sub
                    else if (funct7b0 & opb5) ALUControl = 5'b01100; // mul
                    else ALUControl = 5'b00000; // add, addi
                end
                3'b010: begin  
                    if (funct7b0 & opb5) ALUControl = 5'b01110; // mulhsu
                    else ALUControl = 5'b00101; // slt, slti
                end
                3'b110: begin
                    if (funct7b0 & opb5) ALUControl = 5'b10010; // rem
                    else ALUControl = 5'b00011; // or, ori
                end
                3'b111: begin  
                    if (funct7b0 & opb5) ALUControl = 5'b10011; // remu
                    else ALUControl = 5'b00010; // and, andi
                end
                3'b100: begin  
                    if (funct7b0 & opb5) ALUControl = 5'b10000; // div
                    else ALUControl = 5'b00110; // xor, xori
                end
                3'b001: begin
                    if (funct7b0 & opb5) ALUControl = 5'b01101; // mulh
                    else ALUControl = 5'b00111; // sll, slli
                end
                3'b101: begin  
                    if (funct7b5) ALUControl = 5'b01001; // sra
                    else if (funct7b0 & opb5) ALUControl = 5'b10001; // divu
                    else ALUControl = 5'b01000; // srl, srli
                end
                3'b011: begin
                    if (funct7b0 & opb5) ALUControl = 5'b01111; // mulhu
                    else ALUControl = 5'b01010; // sltu, sltiu
                end
                default: ALUControl = 5'b00000; // ???
            endcase
    endcase
end

endmodule

