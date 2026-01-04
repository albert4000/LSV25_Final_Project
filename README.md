# LSV2025 Final Project: Sparse Matrix Triangular Solver Accelerator

## Overview
This repository contains the RTL design and synthesis scripts for a hardware accelerator dedicated to the sparse matrix triangular solver.

## Directory Structure
The project is organized as follows:

* `00_TEST/`: Contains testbench input data (`.dat`) and data generation scripts. **Please refer to the README inside this directory for instructions on generating custom test data from raw matrices.**
* `01_RTL/`: Contains RTL source code (`.v`/`.sv`), testbenches, and the VCS simulation script.
* `03_GATE/`: Contains scripts for Gate-level simulation (post-synthesis).
* `07_LIB/`: Contains technology library files (Verilog cell models).
* `08_NLDM/`: Contains synthesis scripts (Design Compiler) and constraints.
* `09_NLDM_DB/`: Contains technology library database files (`.db`).

## Prerequisites
To run the simulation and synthesis, the following tools are required:
* **Simulator**: Synopsys VCS
* **Synthesizer**: Synopsys Design Compiler

## How to Run

### 1. RTL Simulation

To run the simulation using VCS:

```bash
cd 01_RTL
sh rtlsim.sh
```
Test Case Configuration: The default test case is s3dkt3m2 (ID: 1). To run other test cases, modify the definition in the script/testbench according to the table below:

|ID	|Case Name	|ID	|Case Name|
|------|------|:----|---|
|0	|cbuckle	|7	|thread|
|1	|s3dkt3m2	|8	|ecology2|
|2	|shallow_water1	|9	|tmt_sym|
|3	|denormal	|10	|offshore|
|4	|cant	|11	|consph|
|5	|pdb1HYS	|12	|shipsec1|
|6	|apache2|

#### Simulation Output Guide:

When running the simulation, please note the following behavior:
1. Warning Messages (`[STASKW_RMCOF] Cannot open file`)
* You will see multiple warnings indicating that files (e.g., `*_LVAL2_12.dat`) cannot be opened.

* Reason: The testbench is designed to support the maximum matrix size and attempts to load data into all memory partitions. Smaller test cases do not occupy the higher memory banks, so their corresponding data files do not exist.
* Action: These warnings are expected and can be safely ignored.

2. Error Reporting & Precision
* The simulation log compares the hardware result against a "Golden Model". You will likely see a high number of "errors" (e.g., `wrong data = ...`).
* Reason: The Golden Model calculates using direct division, while this hardware accelerator performs division by multiplying by the reciprocal. Due to floating-point precision differences and error propagation in Forward Substitution, the values will not match 100%.
* Verification: Do not rely on the raw "error num". Instead, check the largest error rate at the bottom of the log.

### 2. Synthesis
#### 2.1 Setup (Optional)

Note: This step can be skipped if the database files are already present.

1. Download the ASAP7 library file (`.lib`).
2. Convert the `.lib` file into `.db` format using Synopsys Library Compiler (LC).

Note: We mainly use cells under the RVT (Regular Voltage Threshold) and TT (Typical-Typical) process corners.

#### 2.2 Synopsys Design Compiler Synthesis (DC)
Run the synthesis script using the following commands:

```Bash
cd ../08_NLDM
dc_shell-t -f syn.tcl | tee syn.log
```
The synthesis results (Gate-level Netlist `.v` and Standard Delay Format `.sdf`) will be generated in the `Netlist` folder.
Timing and area reports will be generated in the `Report` folder.

### 3. Gate-Level Simulation (Post-Synthesis)
Run the gate-level simulation with the following commands:

```Bash
cd ../03_GATE
sh gatesim.sh
```
Note: You can test other cases by adjusting the script file. Please be aware that gate-level simulation may take several hours (> 4 hours) per case due to the picosecond (ps) time scale and the computational overhead of calculating gate delays.
