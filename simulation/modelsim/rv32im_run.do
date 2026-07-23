transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

set root /home/shashwat/Desktop/riscv_pip/RV32I-RISC-V-processor

vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/mux5.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/mux4.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/mux3.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/mux2.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/adder.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/alu.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/alu_decoder.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/main_decoder.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/controller.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/imm_extend.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/reg_file.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/hazard_control_unit.v
vlog -vlog01compat -work work +incdir+$root/code/components $root/code/components/branch_jump_controller.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/instr_mem.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/data_mem.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/fetch_cycle.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/decode_cycle.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/execute_cycle.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/memory_cycle.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/writeback_cycle.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/riscv_pip.v
vlog -vlog01compat -work work +incdir+$root/code $root/code/riscv_cpu_pip_top.v
vlog -vlog01compat -work work +incdir+$root/.test $root/.test/tb_rv32im.v

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cycloneive_ver -L rtl_work -L work -voptargs="+acc" tb_rv32im

add wave *
view signals
run 10000 ns
