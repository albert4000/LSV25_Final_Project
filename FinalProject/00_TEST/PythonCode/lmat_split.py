import scipy.io
import scipy.sparse
import numpy as np
import sys
import os
import struct
import argparse
import math

def float_to_hex(f):
    """Convert float (double) to 64-bit Hex string (Big Endian)"""
    return struct.pack('>d', f).hex()

def int_to_hex32(i):
    """Convert int to 32-bit Hex string"""
    return f"{int(i):08x}"

def split_L_data_independent(mtx_file, banks=4, limit_mb=1.0):
    """
    Transforms L matrix into hardware-ready .dat files with independent splitting.
    
    Outputs:
    1. Row Pointer files (_LRP): 32-bit hex.
    2. Value files (_LVAL): 64-bit hex (Split based on 8-byte limit).
    3. Col Index files (_LCOL): 32-bit hex (Split based on 4-byte limit).
    
    Constraint: All files limited to ~1MB.
    """
    
    # --- 1. Setup Paths ---
    abs_path = os.path.abspath(mtx_file)
    dir_name = os.path.dirname(abs_path)
    base_name = os.path.basename(abs_path)
    
    # Output directory
    output_dir = os.path.join(dir_name, "L_data_pat")
    os.makedirs(output_dir, exist_ok=True)
    
    # Core name for files
    if "_L_tril" in base_name:
        core_name = base_name.replace("_L_tril.mtx", "")
    elif ".mtx" in base_name:
        core_name = base_name.replace(".mtx", "")
    else:
        core_name = base_name

    print(f"--- Processing: {base_name} ---")
    print(f"--- Output Directory: {output_dir} ---")

    # --- 2. Read Matrix (CSR Format) ---
    try:
        # Read as CSR for efficient row_ptr access
        mat = scipy.io.mmread(abs_path).tocsr()
        
        # Data arrays
        row_ptr = mat.indptr
        col_ind = mat.indices
        values = mat.data
        nnz = mat.nnz
        
        # Generate row indices for diagonal checking
        row_indices = np.repeat(np.arange(mat.shape[0]), np.diff(row_ptr))
        
        print(f"Matrix Shape: {mat.shape}, NNZ: {nnz}")
    except Exception as e:
        print(f"Error reading matrix: {e}")
        return

    # --- 3. Write Row Pointer Files (Split) ---
    print(f"Writing Row Pointers (32-bit)...")
    
    bytes_per_ptr = 4
    max_bytes_ptr = limit_mb * 1024 * 1024
    max_ptr_entries = int(max_bytes_ptr // bytes_per_ptr)
    
    row_ptr_part = 0
    row_ptr_file = None
    row_ptr_files_created = []

    try:
        # Iterate over row_ptr starting from index 1 (skip the first 0)
        for i, ptr in enumerate(row_ptr[1:]):
            if i % max_ptr_entries == 0:
                if row_ptr_file:
                    row_ptr_file.close()
                
                row_ptr_part += 1
                fname = f"{core_name}_LRP{row_ptr_part}.dat"
                fpath = os.path.join(output_dir, fname)
                row_ptr_file = open(fpath, 'w')
                row_ptr_files_created.append(fname)
            
            row_ptr_file.write(f"{int_to_hex32(ptr)}\n")
    finally:
        if row_ptr_file:
            row_ptr_file.close()
    print(f"  Created {len(row_ptr_files_created)} Row Pointer files (Skipped first 0).")

    # --- 4. Write Data Files (Val and Col Independent Split) ---
    
    # Calculate Max Entries separately
    max_bytes = limit_mb * 1024 * 1024
    
    # Values: 64-bit (8 bytes)
    max_entries_val = int(max_bytes // 8) 
    # Cols: 32-bit (4 bytes)
    max_entries_col = int(max_bytes // 4)
    
    print(f"Splitting Config:")
    print(f"  Banks: {banks}")
    print(f"  File Capacity: {limit_mb} MB")
    print(f"  Max Value Entries/File: {max_entries_val}")
    print(f"  Max Col Entries/File: {max_entries_col}")
    
    current_part_val = 0
    current_part_col = 0
    val_handles = [None] * banks
    col_handles = [None] * banks

    try:
        # Open first set of Value files
        for b in range(banks):
            fname = f"{core_name}_LVAL{b+1}_{current_part_val+1}.dat"
            val_handles[b] = open(os.path.join(output_dir, fname), 'w')
            
        # Open first set of Col files
        for b in range(banks):
            fname = f"{core_name}_LCOL{b+1}_{current_part_col+1}.dat"
            col_handles[b] = open(os.path.join(output_dir, fname), 'w')
        
        print(f"Writing Data...")

        # Loop through all NNZ
        for i in range(nnz):
            
            # 1. Determine Bank (Round-Robin) and Local Index
            bank_idx = i % banks
            local_idx = i // banks
            
            # 2. Check splitting condition for VALUES
            if local_idx > 0 and local_idx % max_entries_val == 0 and bank_idx == 0:
                # Rotate Value files
                for f in val_handles: f.close()
                current_part_val += 1
                for b in range(banks):
                    fname = f"{core_name}_LVAL{b+1}_{current_part_val+1}.dat"
                    val_handles[b] = open(os.path.join(output_dir, fname), 'w')

            # 3. Check splitting condition for COLUMNS
            if local_idx > 0 and local_idx % max_entries_col == 0 and bank_idx == 0:
                # Rotate Col files
                for f in col_handles: f.close()
                current_part_col += 1
                for b in range(banks):
                    fname = f"{core_name}_LCOL{b+1}_{current_part_col+1}.dat"
                    col_handles[b] = open(os.path.join(output_dir, fname), 'w')

            # 4. Prepare Data
            c_val = col_ind[i]
            v_val = values[i]
            
            # --- Reciprocal for Diagonal ---
            if row_indices[i] == c_val:
                if v_val != 0.0:
                    v_val = 1.0 / v_val
                else:
                    v_val = float('inf')
            
            # 5. Write to separate files
            col_handles[bank_idx].write(f"{int_to_hex32(c_val)}\n")
            val_handles[bank_idx].write(f"{float_to_hex(v_val)}\n")

    finally:
        # Cleanup
        for f in val_handles:
            if f and not f.closed: f.close()
        for f in col_handles:
            if f and not f.closed: f.close()

    # --- 5. Generate Info File ---
    info_path = os.path.join(output_dir, "L_data_info.txt")
    with open(info_path, 'w') as f:
        f.write(f"Source: {base_name}\n")
        f.write(f"Total NNZ: {nnz}\n")
        f.write(f"Row Pointer Parts: {len(row_ptr_files_created)}\n")
        f.write(f"Data Banks: {banks}\n")
        f.write(f"Max Value Entries/File: {max_entries_val}\n")
        f.write(f"Max Col Entries/File: {max_entries_col}\n")
        f.write(f"Total Value Parts: {current_part_val + 1}\n")
        f.write(f"Total Col Parts: {current_part_col + 1}\n")
        f.write(f"Structure:\n")
        f.write(f"  _LRP*.dat  : Row Pointers (32-bit)\n")
        f.write(f"  _LVAL*.dat : Values (64-bit)\n")
        f.write(f"  _LCOL*.dat : Column Indices (32-bit)\n")
    
    print(f"--- Complete. Output saved in {output_dir} ---")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description='Transform L matrix to hardware .dat files (Independent Split)')
    parser.add_argument('mtx_file', type=str, help='Path to _L_tril.mtx file')
    
    args = parser.parse_args()
    
    split_L_data_independent(args.mtx_file)