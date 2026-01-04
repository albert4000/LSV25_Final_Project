import scipy.io
import scipy.sparse
import numpy as np
import sys
import os
import struct
import argparse

def float_to_hex(f):
    """Convert float (double) to 64-bit Hex string (Big Endian)"""
    return struct.pack('>d', f).hex()

def save_vector_to_dat(filename, vec):
    """Save vector to Verilog .dat format (Index Hex_Value)"""
    with open(filename, 'w') as f:
        for idx, val in enumerate(vec):
            # Format: Index(8-char hex) Value(16-char hex)
            # Example: 00000000 3ff0000000000000
            idx_hex = f"{idx:08x}"
            val_hex = float_to_hex(val)
            f.write(f"{idx_hex}_{val_hex}\n")
    print(f"Vector saved to: {filename}")

def save_matrix_to_dat(filename, mat):
    """Save sparse matrix to Verilog .dat format (Row Col Value)"""
    mat = mat.tocoo()
    with open(filename, 'w') as f:
        for r, c, v in zip(mat.row, mat.col, mat.data):
            row_hex = f"{int(r):08x}"
            col_hex = f"{int(c):08x}"
            val_hex = float_to_hex(v)
            f.write(f"{row_hex}_{col_hex}_{val_hex}\n")
    print(f"Matrix saved to: {filename}")

def generate_test_vectors(mtx_path, seed=42, fill_diag=False):
    """
    1. Read mtx
    2. Extract lower triangular part (L)
    3. Generate random y
    4. Calculate b = L * y
    """
    # Path processing
    abs_path = os.path.abspath(mtx_path)
    base_name = os.path.basename(abs_path)
    name_only, _ = os.path.splitext(base_name)
    dir_name = os.path.dirname(abs_path)
    
    print(f"--- Processing Matrix: {base_name} ---")
    print(f"--- Random Seed: {seed} ---")

    # 1. Read matrix
    try:
        A = scipy.io.mmread(abs_path)
        rows, cols = A.shape
        if rows != cols:
            print("Warning: Not a square matrix. Lower triangular operation might be undefined.")
    except Exception as e:
        print(f"Read error: {e}")
        return

    # 2. Extract lower triangular matrix (k=0 includes diagonal)
    # format='csr' supports matrix multiplication
    L = scipy.sparse.tril(A, k=0, format='csr')
    
    # Check Diagonal
    # If diagonal has 0, Forward Substitution cannot solve (division by zero)
    diag = L.diagonal()
    zeros_on_diag = np.count_nonzero(diag == 0)
    
    if zeros_on_diag > 0:
        print(f"Warning: Extracted L matrix has {zeros_on_diag} zeros on the diagonal!")
        if fill_diag:
            print(">>> --fill-diag enabled. Filling zero diagonals with 1.0")
            L.setdiag(np.where(diag == 0, 1.0, diag))
        else:
            print(">>> Note: This L matrix might fail during solving (Singular Matrix).")
            print(">>> Suggest adding argument --fill-diag")

    print(f"L Matrix Shape: {L.shape}, NNZ: {L.nnz}")

    # 3. Generate random solution vector y (Ground Truth)
    np.random.seed(seed)
    # Generate floats
    y = np.random.uniform(-10000000, 10000000, size=rows)

    # 4. Calculate RHS vector b
    # b = L * y
    b = L.dot(y)

    # --- Output file settings ---
    # Filename includes seed for identification
    output_prefix = os.path.join(dir_name, f"{name_only}_s{seed}")
    
    file_L_mtx = f"{output_prefix}_L_tril.mtx"
    file_L_dat = f"{output_prefix}_L_tril.dat"
    
    file_y_mtx = f"{output_prefix}_y_golden.mtx" # Golden Answer
    file_y_dat = f"{output_prefix}_y_golden.dat"
    
    file_b_mtx = f"{output_prefix}_b_input.mtx"  # Input Vector
    file_b_dat = f"{output_prefix}_b_input.dat"

    # 5. Save files
    
    # Save L matrix
    scipy.io.mmwrite(file_L_mtx, L)
    # save_matrix_to_dat(file_L_dat, L)
    
    # Save vector y (Golden Answer)
    # Treat as N x 1 matrix when saving as mtx
    scipy.io.mmwrite(file_y_mtx, scipy.sparse.csr_matrix(y.reshape(-1, 1)))
    # save_vector_to_dat(file_y_dat, y)
    
    # Save vector b (Input Vector)
    scipy.io.mmwrite(file_b_mtx, scipy.sparse.csr_matrix(b.reshape(-1, 1)))
    # save_vector_to_dat(file_b_dat, b)

    print("-" * 30)
    # print("Generation Complete!")
    # print(f"L Matrix (Hex) : {file_L_dat}")
    # print(f"Input b (Hex)  : {file_b_dat}")
    # print(f"Golden y (Hex) : {file_y_dat}")
    print("-" * 30)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description='Generate Test Vectors for Lower Triangular Solver (Ly=b)')
    parser.add_argument('mtx_file', type=str, help='Path to the .mtx matrix file')
    parser.add_argument('--seed', type=int, default=526, help='Random seed for vector generation')
    parser.add_argument('--fill-diag', action='store_true', help='If set, fills zero diagonals with 1.0 to ensure solvability')
    
    args = parser.parse_args()
    
    generate_test_vectors(args.mtx_file, seed=args.seed, fill_diag=args.fill_diag)