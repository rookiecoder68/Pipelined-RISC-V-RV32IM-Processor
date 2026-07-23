module branch_jump_controller (
    input  [6:0] op,
    input  [2:0] funct3,
    input        zero, negative, carry, S, U, Jump,
    output reg [1:0] PCSrc,
    output reg       Branch
);

// Internal wire for branch condition logic
wire Branch_condition;

assign Branch_condition = (funct3 == 3'b000 && zero) || //BEQ
                          (funct3 == 3'b001 && !zero) || //BNE
                          (funct3 == 3'b100 && S) ||     //BLT
                          (funct3 == 3'b101 && !S) ||     //BGE
                          (funct3 == 3'b110 && U) ||     //BLTU
                          (funct3 == 3'b111 && !U);      //BGEU

// PCSrc logic based on opcode and branch condition
always @(*) begin
    Branch = 1'b0;
    PCSrc  = 2'b00; // Default to PC + 4
    
    if (Jump) begin // JAL or JALR
        if (op[3]) // JAL
            PCSrc = 2'b01;
        else // JALR (op == 7'b1100111)
            PCSrc = 2'b10;
    end else if (op == 7'b1100011) begin // Branch instructions
            Branch = Branch_condition;
            if (Branch_condition)
                PCSrc = 2'b01; // Branch taken
            else
                PCSrc = 2'b00; // Branch not taken
    end
end

endmodule
    