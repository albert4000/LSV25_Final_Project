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

def split_y_vector(mtx_file, num_files=8):
    """
    Splits the input vector into multiple .dat files inside a yvec_pat/ folder.
    Pattern: Interleaved (Modulo 8).
    File 1: Indices 0, 8, 16...
    File 2: Indices 1, 9, 17...
    ...
    """
    # 1. Path and Filename Processing
    abs_path = os.path.abspath(mtx_file)
    dir_name = os.path.dirname(abs_path)
    base_name = os.path.basename(abs_path)
    
    # Create the specific output directory
    output_dir = os.path.join(dir_name, "yvec_pat")
    os.makedirs(output_dir, exist_ok=True)
    
    # Clean up filename
    # Expected: matrixname_seed123_y_golden.mtx -> matrixname_seed123
    if "_y_golden" in base_name:
        core_name = base_name.replace("_y_golden.mtx", "")
    elif ".mtx" in base_name:
        core_name = base_name.replace(".mtx", "")
    else:
        core_name = base_name

    print(f"--- Processing: {base_name} ---")
    print(f"--- Output Directory: {output_dir} ---")
    print(f"--- Splitting into {num_files} files (Interleaved Pattern) ---")

    # 2. Read the Vector
    try:
        y_matrix = scipy.io.mmread(abs_path)
        if scipy.sparse.issparse(y_matrix):
            y_vec = y_matrix.toarray().flatten()
        else:
            y_vec = y_matrix.flatten()
            
        total_elements = len(y_vec)
        print(f"Total Vector Size: {total_elements} elements")
        
    except Exception as e:
        print(f"Error reading file: {e}")
        return

    # Prepare file handles
    file_handles = []
    file_counts = [0] * num_files
    
    try:
        # Open all files at once
        for i in range(num_files):
            fname = f"{core_name}_y{i+1}.dat"
            fpath = os.path.join(output_dir, fname)
            f = open(fpath, 'w')
            file_handles.append(f)

        # 3. Distribute Data
        # We iterate through the vector and write to the corresponding file
        for global_idx, val in enumerate(y_vec):
            file_idx = global_idx % num_files
            
            idx_hex = f"{global_idx:08x}"
            val_hex = float_to_hex(val)
            
            # Write to the specific file
            # Format: Global_Index(8-char hex)_Value(16-char hex)
            file_handles[file_idx].write(f"{idx_hex}_{val_hex}\n")
            file_counts[file_idx] += 1

    except Exception as e:
        print(f"Error during splitting: {e}")
    finally:
        # Close all files
        for f in file_handles:
            if not f.closed:
                f.close()

    # 4. Write Info File
    info_lines = []
    info_lines.append(f"Source File: {base_name}")
    info_lines.append(f"Total Elements: {total_elements}")
    info_lines.append(f"Pattern: Interleaved (Index % {num_files})")
    info_lines.append("-" * 65)
    info_lines.append(f"{'Filename':<35} | {'Pattern':<10} | {'Count':<10}")
    info_lines.append("-" * 65)
    
    for i in range(num_files):
        fname = f"{core_name}_y{i+1}.dat"
        pattern = f"i % {num_files} == {i}"
        info_lines.append(f"{fname:<35} | {pattern:<10} | {file_counts[i]:<10}")

    info_file_path = os.path.join(output_dir, "yvec_info.txt")
    with open(info_file_path, 'w') as f:
        f.write("\n".join(info_lines))
    
    print(f"--- Info file created at: {info_file_path} ---")
    print("--- Splitting Complete ---")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description='Split y vector into interleaved .dat files in yvec_pat folder')
    parser.add_argument('mtx_file', type=str, help='Path to the y vector .mtx file')
    parser.add_argument('--files', type=int, default=8, help='Number of files to split into (default: 8)')
    
    args = parser.parse_args()
    
    split_y_vector(args.mtx_file, num_files=args.files)