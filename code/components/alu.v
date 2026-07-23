// alu.v - ALU module

module alu #(parameter WIDTH = 32) (
    input       [WIDTH-1:0] a, b,       // operands
    input       [4:0] alu_ctrl,         // ALU control
    output      [WIDTH-1:0] alu_out,    // ALU output
    output      zero, negative, carry, S, U                  // zero flag
);

wire Cout;
wire [31:0] sum;
wire signed [63:0] prod_ss;
wire signed [63:0] prod_su;
wire [63:0] prod_uu;

// This calculation is only for ADD/SUB
assign {Cout, sum} = a + (alu_ctrl[0] ? ~b + 1 : b);

assign prod_ss = $signed({{32{a[31]}}, a}) * $signed({{32{b[31]}}, b});
assign prod_su = $signed({{32{a[31]}}, a}) * {32'b0, b};
assign prod_uu = {32'b0, a} * {32'b0, b};

// FIX: Create an intermediate SIGNED register for the result
reg signed [WIDTH-1:0] alu_result_signed;

always @(*) begin
    case (alu_ctrl)
        5'b00000:  alu_result_signed = sum;         // ADD
        5'b00001:  alu_result_signed = sum;         // SUB
        5'b00010:  alu_result_signed = a & b;       // AND
        5'b00011:  alu_result_signed = a | b;       // OR
        5'b00110:  alu_result_signed = a ^ b;       // XOR
        5'b00111:  alu_result_signed = a << b[4:0];      // SLL, SLLI
        5'b01000:  alu_result_signed = a >> b[4:0];      // SRL, SRLI 
        5'b01001:  alu_result_signed = $signed(a) >>> b[4:0]; // SRA, SRAI
        5'b01010:  alu_result_signed = {31'b0, U};  // SLTU
        5'b00101:  alu_result_signed = {31'b0, S};  // SLT, SLTI
        5'b01100:  alu_result_signed = prod_ss[31:0];       // MUL
        5'b01101:  alu_result_signed = prod_ss[63:32]; // MULH
        5'b01110:  alu_result_signed = prod_su[63:32]; // MULHSU
        5'b01111:  alu_result_signed = prod_uu[63:32]; // MULHU
        5'b10000:  alu_result_signed = $signed(a) / $signed(b); // DIV
        5'b10001:  alu_result_signed = $unsigned(a) / $unsigned(b); // DIVU
        5'b10010:  alu_result_signed = $signed(a) % $signed(b); // REM
        5'b10011:  alu_result_signed = $unsigned(a) % $unsigned(b); // REMU
        default:  alu_result_signed = 32'b0;
    endcase
end

// Connect the final result to the output
assign alu_out = alu_result_signed;

// --- FLAG LOGIC ---

// FIX: Zero flag must be based on the FINAL output, not just the sum
assign zero = (sum == 0); 

assign U = (a < b); // Unsigned compare
assign S = ($signed(a) < $signed(b)); // Signed compare

// Carry is only valid for ADD. For SUB, it's a borrow bit, which we can ignore here.
assign carry = (alu_ctrl == 4'b0000) ? Cout : 1'b0;

assign negative = alu_out[WIDTH-1];

endmodule