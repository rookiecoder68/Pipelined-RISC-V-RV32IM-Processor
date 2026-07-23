module hazard_control_unit (
    input wire rst,
    input wire [4:0] Rs1_D, Rs2_D,
    input wire [4:0] Rs1_E, Rs2_E, 
    input wire [4:0] Rd_E, Rd_M, Rd_W,
    input wire RegWrite_M, RegWrite_W, MemRead_E,
    input wire [1:0] PCSrc_E,
    output wire StallF, StallD, FlushE, FlushD,
    output wire [1:0] ForwardA, ForwardB

); // forwarding and bypassing logic

// lw stall
wire lw_stall;
assign lw_stall = (MemRead_E && ((Rd_E == Rs1_D) || (Rd_E == Rs2_D))) ? 1'b1 : 1'b0;

assign ForwardA =   (rst) ? 2'b00 : 
                    (RegWrite_M && (Rd_M != 0) && (Rd_M == Rs1_E)) ? 2'b10 : 
                    (RegWrite_W && (Rd_W != 0) && (Rd_W == Rs1_E)) ? 2'b01 : 2'b00;

assign ForwardB =   (rst) ? 2'b00 : 
                    (RegWrite_M && (Rd_M != 0) && (Rd_M == Rs2_E)) ? 2'b10 : 
                    (RegWrite_W && (Rd_W != 0) && (Rd_W == Rs2_E)) ? 2'b01 : 2'b00;

// Stall logic for load-use hazard
assign StallF = (rst) ? 1'b0 : lw_stall;
assign StallD = (rst) ? 1'b0 : lw_stall;

// Flush logic for load-use hazard
assign FlushD = (rst) ? 1'b0 : (PCSrc_E != 2'b00);
assign FlushE = (rst) ? 1'b0 : (lw_stall || (PCSrc_E != 2'b00));

// assign {StallF, StallD, FlushE} = (rst) ? 3'b000 : (MemRead_M && ((Rd_M == Rs1_E) || (Rd_M == Rs2_E))) ? 3'b111 : 3'b000;


endmodule