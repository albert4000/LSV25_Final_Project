#!/bin/bash

# 檢查是否有點入參數
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <path_to_original_mtx>"
    echo "Example: $0 matrix_data/shallow_water1/shallow_water1.mtx"
    exit 1
fi

INPUT_MTX="$1"

# 取得檔案所在的目錄 (例如 matrix_data/shallow_water1)
TARGET_DIR=$(dirname "$INPUT_MTX")
# 取得檔案名稱但不含副檔名 (例如 shallow_water1)
BASE_NAME=$(basename "$INPUT_MTX" .mtx)

# 1. 執行 gen_ltri_pat.py
echo "=========================================="
echo "Step 1: Generating Patterns from $INPUT_MTX"
echo "=========================================="
python3 gen_ltri_pat.py "$INPUT_MTX"

# 檢查上一步是否成功
if [ $? -ne 0 ]; then
    echo "Error: gen_ltri_pat.py failed."
    exit 1
fi

# 自動尋找產生的檔案 (為了處理 s526 這種隨機種子，我們使用 wildcard *)
# 搜尋目錄下符合 NAME_*_b_input.mtx 格式的檔案
B_INPUT=$(find "$TARGET_DIR" -maxdepth 1 -name "${BASE_NAME}_*_b_input.mtx" | head -n 1)
Y_GOLDEN=$(find "$TARGET_DIR" -maxdepth 1 -name "${BASE_NAME}_*_y_golden.mtx" | head -n 1)
L_TRIL=$(find "$TARGET_DIR" -maxdepth 1 -name "${BASE_NAME}_*_L_tril.mtx" | head -n 1)

# 確保檔案都有找到
if [[ -z "$B_INPUT" || -z "$Y_GOLDEN" || -z "$L_TRIL" ]]; then
    echo "Error: Could not find generated files in $TARGET_DIR"
    echo "Looking for pattern: ${BASE_NAME}_*..."
    exit 1
fi

# 2. 執行 bvec_split.py
echo ""
echo "=========================================="
echo "Step 2: Splitting B-Vector ($B_INPUT)"
echo "=========================================="
python3 bvec_split.py "$B_INPUT"

# 3. 執行 yvec_split.py
echo ""
echo "=========================================="
echo "Step 3: Splitting Y-Vector ($Y_GOLDEN)"
echo "=========================================="
python3 yvec_split.py "$Y_GOLDEN"

# 4. 執行 lmat_split.py
echo ""
echo "=========================================="
echo "Step 4: Splitting L-Matrix ($L_TRIL)"
echo "=========================================="
python3 lmat_split.py "$L_TRIL"

echo ""
echo "=========================================="
echo "All Done!"
echo "=========================================="