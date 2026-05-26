#!/bin/bash

# Adjust these paths if needed
V_DIR="./v"
IN_DIR="./input"
OUT_DIR="./output"
MARZ_BIN="/home/smarz1/courses/cosc365/project/tests/machine"

# Loop over each .v file in the "v" folder
for v_file in ${V_DIR}/*.v; do
    # Get the base filename without extension
    base_filename=$(basename "$v_file" .v)
    
    # Check for base named input file (e.g., abs.txt)
    base_in_file="${IN_DIR}/${base_filename}.txt"
    if [ -f "$base_in_file" ]; then
        base_out_file="${OUT_DIR}/${base_filename}.txt"
        echo "Processing $v_file with input $base_in_file > $base_out_file"
        "$MARZ_BIN" "$v_file" < "$base_in_file" > "$base_out_file"
    fi
    
    # Check for numbered input files (e.g., abs-01.txt, abs-02.txt)
    for numbered_in_file in ${IN_DIR}/${base_filename}-*.txt; do
        if [ -f "$numbered_in_file" ]; then
            # Extract the suffix (e.g., "-01") and create corresponding output filename
            suffix=$(basename "$numbered_in_file" .txt | sed "s/${base_filename}//")
            numbered_out_file="${OUT_DIR}/${base_filename}${suffix}.txt"
            
            echo "Processing $v_file with input $numbered_in_file > $numbered_out_file"
            "$MARZ_BIN" "$v_file" < "$numbered_in_file" > "$numbered_out_file"
        fi
    done
    
    # If no input files found, run without input
    if [ ! -f "$base_in_file" ] && [ ! -f ${IN_DIR}/${base_filename}-*.txt 2>/dev/null ]; then
        echo "Processing $v_file with no input > ${OUT_DIR}/${base_filename}.txt"
        "$MARZ_BIN" "$v_file" > "${OUT_DIR}/${base_filename}.txt"
    fi
done
