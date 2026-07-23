// tb_rv32im.v
`timescale 1ns / 1ps

`include "../code/riscv_top_incl.v"

module tb_core();

    // Clock and Reset
    reg clk;
    reg reset;

    // Processor Interconnects
    wire [31:0] PC, Instr, ReadData, WriteData, DataAdr, Result;
    wire MemWrite, MemRead;
    wire [1:0] StoreSrc;

    // Instantiate Top Level
    riscv_cpu_pip_top uut (
        .clk(clk), 
        .reset(reset),
        .Ext_MemWrite(1'b0),
        .Ext_WriteData(32'b0),
        .Ext_DataAdr(32'b0),
        .MemWrite(MemWrite),
        .WriteData(WriteData),
        .DataAdr(DataAdr),
        .ReadData(ReadData),
        .PC(PC),
        .Result(Result)
    );

    // Clock Generation (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Simulation Control and Monitoring
    integer cycle_count;
    
    initial begin
        // Waveform dumping for GTKWave/ModelSim
        $dumpfile("riscv_core_sim.vcd");
        $dumpvars(0, tb_core);

        // Reset Sequence
        reset = 1;
        cycle_count = 0;
        #20 reset = 0;

        // Timeout Watchdog (Prevents infinite loops)
        #50000;
        $display("\n[FAIL] Simulation Timeout Reached.");
        $finish;
    end

    // Cycle Counter & Self-Checking Logic
    always @(posedge clk) begin
        if (!reset) begin
            cycle_count <= cycle_count + 1;
            
            // MAGIC HALT DETECTION
            // Assuming the C program writes to memory address 0x0000_1000 to halt
            // WriteData == 1 means PASS, WriteData == 2 means FAIL
            if (MemWrite && (DataAdr == 32'h0000_1000)) begin
                if (WriteData == 32'h0000_0001) begin
                    $display("\n[PASS] Test Completed Successfully at Cycle: %0d", cycle_count);
                end else begin
                    $display("\n[FAIL] Test Failed with Error Code: %0h at Cycle: %0d", WriteData, cycle_count);
                end
                $finish;
            end
        end
    end

endmodule