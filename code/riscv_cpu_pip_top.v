
// t1c_riscv_cpu.v - Top Module to test riscv_cpu

module riscv_cpu_pip_top (
    input         clk, reset,
    input         Ext_MemWrite,
    input  [31:0] Ext_WriteData, Ext_DataAdr,
    output        MemWrite,
    output [31:0] WriteData, DataAdr, ReadData,
    output [31:0] PC, Result, Instr,
    output [1:0]  StoreSrc,
    output        MemRead_out
);

wire MemRead_rv32;
wire [31:0] DataAdr_rv32, WriteData_rv32;
wire        MemWrite_rv32; 
wire [31:0] ReadData_mem;
wire [31:0] MemAddr;
wire [31:0] MemWriteData;
wire        MemWriteSel;
wire [1:0]  MemStoreSrc;

// instantiate processor and memories
riscv_pip  riscv_pip (
    .clk(clk),
    .rst(reset),
    .PC(PC),
    .Instr(Instr),
    .WriteData(WriteData_rv32),
    .DataAdr(DataAdr_rv32),
    .ReadData(ReadData_mem),
    .MemWrite(MemWrite_rv32),
    .MemRead(MemRead_rv32),
    .Result(Result),
    .StoreSrc(StoreSrc)
);

assign MemAddr      = (Ext_MemWrite && reset) ? Ext_DataAdr : DataAdr_rv32;
assign MemWriteData = (Ext_MemWrite && reset) ? Ext_WriteData : WriteData_rv32;
assign MemWriteSel  = (Ext_MemWrite && reset) ? 1'b1 : MemWrite_rv32;
assign MemStoreSrc  = (Ext_MemWrite && reset) ? 2'b10 : StoreSrc;

data_mem datamem (
    .clk(clk),
    .wr_en(MemWriteSel),
    .MemRead(MemRead_rv32),
    .StoreSrc(MemStoreSrc),
    .wr_addr(MemAddr),
    .wr_data(MemWriteData),
    .rd_data_mem(ReadData_mem)
);

assign MemWrite  = MemWriteSel;
assign WriteData = MemWriteData;
assign DataAdr   = MemAddr;
assign ReadData  = ReadData_mem;
assign MemRead_out = MemRead_rv32;

endmodule

