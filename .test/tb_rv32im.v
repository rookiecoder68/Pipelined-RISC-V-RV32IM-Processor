`timescale 1ns / 1ps

`include "../code/riscv_top_incl.v"

module tb_core();

    // Clock and Reset
    reg clk;
    reg reset;

    // Processor Interconnects
    wire [31:0] PC, Instr, ReadData, WriteData, DataAdr, Result;
    wire [1:0] StoreSrc;
    wire MemWrite, MemRead;

    // Instantiate Top Level
    riscv_cpu_pip_top uut (
        .clk(clk), 
        .reset(reset),
        .Ext_MemWrite(1'b0),
        .Ext_WriteData(32'b0),
        .Ext_DataAdr(32'b0),
        .MemWrite(MemWrite),
        .MemRead_out(MemRead),
        .WriteData(WriteData),
        .DataAdr(DataAdr),
        .ReadData(ReadData),
        .PC(PC),
        .Result(Result),
        .Instr(Instr),
        .StoreSrc(StoreSrc)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Simulation Control and Monitoring
    integer cycle_count;
    integer i;
    
    initial begin
        $dumpfile("riscv_core_sim.vcd");
        $dumpvars(0, tb_core);

        reset = 1;
        cycle_count = 0;
        #20 reset = 0;

        #50000;
        $display("\n[FAIL] Simulation Timeout Reached.");
        $finish;
    end

    // 1. Cycle Counter
    always @(posedge clk) begin
        if (!reset) begin
            cycle_count <= cycle_count + 1;
        end
    end

    // 2. Active Bus Monitor
    always @(posedge clk) begin
        if (MemWrite && !reset && (DataAdr != 32'h0000_1000)) begin
            $display("Time: %0t | CYCLE: %0d | MEM WRITE -> Addr: 0x%08h | Data: 0x%08h", 
                     $time, cycle_count, DataAdr, WriteData);
        end
    end

    // 3. Halt Detection and Hexadecimal Memory Dump
    always @(posedge clk) begin
        if (!reset && MemWrite && (DataAdr == 32'h0000_1000)) begin
            
            $display("\n==================================================");
            if (WriteData == 32'h0000_0001) begin
                $display("[PASS] RV32IM Stress Test SUCCESS at Cycle: %0d", cycle_count);
            end else begin
                $display("[FAIL] RV32IM Stress Test ERROR CODE: %0h at Cycle: %0d", WriteData, cycle_count);
            end
            $display("==================================================");

            $display("\n--- FINAL DATA MEMORY STATE (HEX) ---");
            
            // Adjust the upper limit if the .data section is mapped higher in memory
            for (i = 2048; i < 2056; i = i + 1) begin
                $display("RAM Word [%0d] = 0x%08h", i, uut.datamem.data_ram[i]);
            end
            
            $display("==================================================\n");
            $finish;
        end
    end

endmodule