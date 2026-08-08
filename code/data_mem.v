
// data_mem.v - data memory

module data_mem #(parameter DATA_WIDTH = 32, ADDR_WIDTH = 32, MEM_SIZE = 16384) (
    input       clk, wr_en, MemRead,  
	input [1:0] StoreSrc , 
    input       [ADDR_WIDTH-1:0] wr_addr, wr_data,
    output      [DATA_WIDTH-1:0] rd_data_mem
);

// array of 64 32-bit words or data
reg [DATA_WIDTH-1:0] data_ram [0:MEM_SIZE-1];

integer i;
    initial begin
        // 1. Clear memory to avoid X states
        for (i = 0; i < MEM_SIZE; i = i + 1) begin
            data_ram[i] = 32'd0;
        end
        // 2. Load the unified hex file so initialized C variables are present
        $readmemh("rv32im_test.hex", data_ram); 
    end

// combinational read logic
// word-aligned memory access
assign rd_data_mem = MemRead ? data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE] : {DATA_WIDTH{1'b0}};

// synchronous write logic
always @(posedge clk) begin
    if (wr_en) begin
        case (StoreSrc)
            2'b00: begin // sb (Store Byte)
                if (wr_addr[1:0] == 2'b00) data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE][7:0]   <= wr_data[7:0];
                if (wr_addr[1:0] == 2'b01) data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE][15:8]  <= wr_data[7:0];
                if (wr_addr[1:0] == 2'b10) data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE][23:16] <= wr_data[7:0];
                if (wr_addr[1:0] == 2'b11) data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE][31:24] <= wr_data[7:0];
            end
            2'b01: begin // sh (Store Halfword)
                if (wr_addr[1] == 1'b0) data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE][15:0]  <= wr_data[15:0];
                if (wr_addr[1] == 1'b1) data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE][31:16] <= wr_data[15:0];
            end
            2'b10: begin // sw (Store Word)
                data_ram[wr_addr[DATA_WIDTH-1:2] % MEM_SIZE] <= wr_data;
            end
        endcase
    end
end

endmodule

