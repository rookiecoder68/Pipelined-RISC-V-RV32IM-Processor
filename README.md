# RV32I Pipelined RISC-V Processor

An RTL implementation of a 32-bit RISC-V processor (RV32I base integer instruction set) featuring a classic 5-stage pipeline, comprehensive hazard management, and a bare-metal C verification framework. 

This project bridges the gap between theoretical academic models and professional RTL design by establishing a robust, toolchain-driven verification flow.

## Architecture Highlights
* **5-Stage Pipeline:** Fetch, Decode, Execute, Memory, and Writeback stages.
* **Hazard Control Unit:** Fully implemented stalling, flushing, and data bypassing/forwarding to resolve data and control dependencies.
* **Branch Prediction:** Integrated control dependence handling to flush stale instructions upon taken branches or jumps.
* **Unified Compilation:** Structured inclusion hierarchy (`riscv_top_incl.v`) for seamless compilation and simulation.

## Verification Flow
Moving beyond hand-written assembly, this processor utilizes a professional software-driven testbench environment:
* **Bare-Metal C Testing:** Algorithms (e.g., Bubble Sort) are written in C to heavily stress load-use hazards, forwarding paths, and branch resolutions.
* **Custom Toolchain:** Utilizes the RISC-V GNU Compiler Toolchain (`riscv64-unknown-elf-gcc`).
* **Hardware Abstraction:** Includes custom linker scripts (`link.ld`) and bootloader assembly (`boot.S`) to map instructions to ROM and variables to RAM.
* **Automated Hex Generation:** Shell scripting (`build.sh`) automates the extraction of binary machine code from ELF files and formats them into Verilog-compatible `.hex` files.
* **Vivado Xilinx Simulation:** The final design was also verified in Vivado Xilinx as part of the hardware validation flow.

## Project Structure
* `code/`: Contains all Verilog RTL source files for the CPU, components, and memory.
  * `components/`: Modularized ALUs, decoders, multiplexers, and the hazard control unit.
  * `riscv_top_incl.v`: Master include file for bottom-up dependency compilation.
* `.test/`: Contains the primary self-checking testbench (`tb_rv32im.v`).
* `boot.S` & `link.ld`: Assembly bootloader and linker script for bare-metal execution.
* `build.sh`: Bash script to compile C code into hexadecimal instruction memory files.

## Simulation Instructions
This project is verified through RTL simulation and Vivado Xilinx-based hardware checking.

1. **Run the RTL testbench:**
   ```bash
   iverilog -I ../code -o mysim tb_rv32im.v
   vvp mysim

2. **Vivado Xilinx schematic reference:**
   Add the Vivado-generated schematic image in the repository docs section once the asset is available.

## Vivado Schematic
The Vivado Xilinx schematic should be placed here so the final report and repository documentation match the implemented hardware flow.
