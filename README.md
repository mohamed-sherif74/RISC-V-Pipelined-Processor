# 32-bit Pipelined RISC-V Processor 🚀

## 📌 Project Overview
This repository contains the complete RTL design and implementation of a **32-bit Pipelined RISC-V Processor** written in **Verilog HDL**. The processor follows the standard 5-stage pipeline architecture and includes advanced control mechanisms to handle data and control hazards efficiently.

## 🏗️ Architecture & Datapath
> Drag and drop your Block Diagram or Datapath schematic image below:
> 
> ![RISC-V Architecture]<img width="1243" height="655" alt="c1c78da2-c588-4243-ba77-c965b2dab31d" src="https://github.com/user-attachments/assets/3acf67aa-187e-482e-b0ce-accc96f5dd0b" />

### ⚙️ Pipeline Stages
The processor design is divided into the classic 5-stage RISC pipeline:
1. **Instruction Fetch (IF):** Fetches the next instruction from Instruction Memory and increments the Program Counter (PC).
2. **Instruction Decode (ID):** Decodes the instruction, reads operands from the Register File, and generates control signals.
3. **Execute (EX):** Performs arithmetic/logic operations using the ALU and calculates branch targets.
4. **Memory (MEM):** Handles data reads and writes to the Data Memory.
5. **Write-Back (WB):** Writes the final results back to the Register File.

## ✨ Key Features
* **Full 32-bit Datapath & Control:** Capable of executing core RISC-V instructions.
* **Hazard Detection Unit:** Automatically stalls the pipeline to prevent Load-Use hazards and flushes incorrect instructions upon branching.
* **Data Forwarding Unit:** Implements internal data forwarding (bypassing) to resolve Data Hazards without sacrificing clock cycles.
* **Parametrized Modules:** Clean, modular Verilog design allowing for easy testing and scalability.

## 📜 Supported Instructions
* **R-Type:** `add`, `sub`, `and`, `or`, `slt`
* **I-Type:** `addi`
* **Load/Store:** `lw`, `sw`
* **Branch:** `beq`

## 📂 Repository Structure
* `Pipeline_Top.v` - The top-level entity connecting all stages.
* `control_unit.v` / `ALU_Control.v` - Main and ALU control logic.
* `Hazard_Detection_Unit.v` / `Forwarding_Unit.v` - Hazard management units.
* `Instruction_Memory.v` / `Data_Memory.v` - Memory modules.
* `pipeline_tb.v` - Testbench for simulation.
* `memfile.hex` - Hexadecimal instruction file for simulation testing.

## 🚀 How to Run the Simulation (QuestaSim / ModelSim)
To run the testbench and verify the processor's functionality:
1. Clone this repository to your local machine:
   ```bash
   git clone [https://github.com/mohamed-sherif74/RISC-V-Pipelined-Processor.git](https://github.com/mohamed-sherif74/RISC-V-Pipelined-Processor.git)
