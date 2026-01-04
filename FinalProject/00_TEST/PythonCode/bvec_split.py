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

def split_b_vector(mtx_file, num_files=8, elements_per_file=131072):
    """
    Splits the input vector into multiple .dat files inside a bvec_pat/ folder.
    Constraint: 125,000 elements per file.
    Creates empty files if data is insufficient for all 8 files.
    Generates a bvec_info.txt summary.
    """
    # 1. Path and Filename Processing
    abs_path = os.path.abspath(mtx_file)
    dir_name = os.path.dirname(abs_path)
    base_name = os.path.basename(abs_path)
    
    # Create the specific output directory
    output_dir = os.path.join(dir_name, "bvec_pat")
    os.makedirs(output_dir, exist_ok=True)
    
    # Clean up filename to get the core "matrixname"
    if "_b_input" in base_name:
        core_name = base_name.replace("_b_input.mtx", "")
    elif ".mtx" in base_name:
        core_name = base_name.replace(".mtx", "")
    else:
        core_name = base_name

    print(f"--- Processing: {base_name} ---")
    print(f"--- Output Directory: {output_dir} ---")
    print(f"--- Splitting into {num_files} files (Max {elements_per_file} elements each) ---")

    # 2. Read the Vector
    try:
        b_matrix = scipy.io.mmread(abs_path)
        if scipy.sparse.issparse(b_matrix):
            b_vec = b_matrix.toarray().flatten()
        else:
            b_vec = b_matrix.flatten()
            
        total_elements = len(b_vec)
        print(f"Total Vector Size: {total_elements} elements")
        
    except Exception as e:
        print(f"Error reading file: {e}")
        return

    # Prepare info file content
    info_lines = []
    info_lines.append(f"Source File: {base_name}")
    info_lines.append(f"Total Elements: {total_elements}")
    info_lines.append(f"Max Elements Per File: {elements_per_file}")
    info_lines.append("-" * 65)
    info_lines.append(f"{'Filename':<35} | {'Start_Idx':<10} | {'Count':<10}")
    info_lines.append("-" * 65)

    # 3. Loop and Create Files
    for i in range(num_files):
        file_index = i + 1
        
        # Calculate slice indices
        start_idx = i * elements_per_file
        end_idx = start_idx + elements_per_file
        
        # Get the data chunk (empty list if start_idx >= total_elements)
        if start_idx < total_elements:
            chunk = b_vec[start_idx:end_idx]
        else:
            chunk = []
        
        # Define output filename
        output_filename = f"{core_name}_b{file_index}.dat"
        output_full_path = os.path.join(output_dir, output_filename)
        
        status_msg = f"Writing {output_filename} (Count: {len(chunk)})"
        if len(chunk) == 0:
            status_msg += " [Empty File]"
        print(status_msg)
        
        # Write .dat file (even if empty)
        with open(output_full_path, 'w') as f:
            for relative_idx, val in enumerate(chunk):
                global_idx = start_idx + relative_idx
                idx_hex = f"{global_idx:08x}"
                val_hex = float_to_hex(val)
                f.write(f"{val_hex}\n")
                # f.write(f"{idx_hex}_{val_hex}\n")
        
        # Append to info log
        info_lines.append(f"{output_filename:<35} | {start_idx:<10} | {len(chunk):<10}")

    # 4. Write bvec_info.txt
    info_file_path = os.path.join(output_dir, "bvec_info.txt")
    with open(info_file_path, 'w') as f:
        f.write("\n".join(info_lines))
    
    print(f"--- Info file created at: {info_file_path} ---")
    print("--- Splitting Complete ---")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description='Split vector matrix into multiple .dat files in bvec_pat folder')
    parser.add_argument('mtx_file', type=str, help='Path to the vector .mtx file')
    
    args = parser.parse_args()
    
    split_b_vector(args.mtx_file)