# Data Generation Scripts for Sparse Matrix Triangular Solver

This directory `PythonCode` contains a suite of scripts designed to download sparse matrices and convert them into hardware-compatible `.dat` files for Verilog simulation. 

The workflow automates the process of extracting the Lower Triangular matrix ($L$), generating a random golden solution ($y$), calculating the input vector ($b = L \cdot y$), and splitting these datasets into memory banks.

## Quick Start (Shell Scripts)

The primary workflow is controlled by two shell scripts. You do not need to run the Python scripts manually if you use `gen_pat_all.sh`.

### 1. Download Benchmarks
Use **`wget_mtx.sh`** to download and extract sample sparse matrices (e.g., `ecology2`, `tmt_sym`, `shipsec1`) from the SuiteSparse Matrix Collection.

```bash
sh wget_mtx.sh
```

* Output: Creates a `matrix_data/` directory containing the extracted `.mtx` files.

### 2. Generate & Format Patterns
Use `gen_pat_all.sh` to process a specific matrix. This is a "Master Script" that chains all necessary Python operations together.

Usage:
```bash
# Syntax: sh gen_pat_all.sh <path_to_matrix.mtx>
sh gen_pat_all.sh matrix_data/ecology2/ecology2.mtx
```

What this script does:

1. Generates Math Data: Runs gen_ltri_pat.py to create the math model ($L$, $y$, $b$).
2. Splits Vectors: Runs bvec_split.py and yvec_split.py to format vectors for hardware memory.
3. Splits Matrix: Runs lmat_split.py to format the sparse matrix for hardware memory (CR/RowPtr).

## Script Descriptions
Shell Scripts (Entry Points)

|Script|Description|
|------|-----------|
|`wget_mtx.sh`|"Downloads specific `.tar.gz` matrix files from the web, creates the `matrix_data` folder, and extracts them."|
|`gen_pat_all.sh`|"The main automation tool. It takes a raw `.mtx` file as input, executes the Python generation script, detects the output filenames (handling random seeds), and executes the three splitting scripts automatically."|

## Dependencies
Ensure you have Python 3 and the following libraries installed:

```bash
pip install numpy scipy
```

## Directory Output Structure
After running `gen_pat_all.sh`, your matrix directory will look like this:
```text
matrix_data/ecology2/
├── ecology2.mtx              # Original file
├── ecology2_s526_L_tril.mtx  # Generated Lower Triangle
├── ecology2_s526_b_input.mtx # Generated Input
├── ecology2_s526_y_golden.mtx# Generated Answer
├── bvec_pat/                 # Formatted Input Vectors (.dat)
├── yvec_pat/                 # Formatted Golden Vectors (.dat)
└── L_data_pat/               # Formatted Matrix Data (.dat)
```
