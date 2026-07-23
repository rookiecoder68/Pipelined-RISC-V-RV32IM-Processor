// riscv_top_incl.v
`timescale 1ns / 1ps

// 1. Leaf Components (No dependencies)
`include "components/adder.v"
`include "components/alu.v"
`include "components/alu_decoder.v"
`include "components/branch_jump_controller.v"
`include "components/hazard_control_unit.v"
`include "components/imm_extend.v"
`include "components/main_decoder.v"
`include "components/mux2.v"
`include "components/mux3.v"
`include "components/mux4.v"
`include "components/mux5.v"
`include "components/reg_file.v"
`include "components/reset_ff.v"

// 2. Composite Components (Depends on decoders)
`include "components/controller.v"

// 3. Memories
`include "data_mem.v"
`include "instr_mem.v"

// 4. Pipeline Stages
`include "fetch_cycle.v"
`include "decode_cycle.v"
`include "execute_cycle.v"
`include "memory_cycle.v"
`include "writeback_cycle.v"

// 5. Top-Level Modules
`include "riscv_pip.v"
`include "riscv_cpu_pip_top.v"