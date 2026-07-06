#!/bin/bash

# Ensure we run relative to the root directory where this script sits
cd "$(dirname "$(readlink -f "$0")")"

MODULE=$1
TEST=$2

# Case 1: No arguments passed -> List all available testbenches
if [ $# -lt 1 ]; then
    python run.py lib.* -l | grep "^lib" | cut -d '.' -f 2 | sort | uniq
else
    # Case 2: Module and specific test passed -> Run the GUI
    if [ $# -gt 1 ]; then
        # Strip '_tb' to get the parent folder name (e.g., alu_tb -> alu)
        MOD_DIR=${MODULE%_tb}
        
        echo "Running test '$TEST' for module '$MODULE'..."
        
        # Launch using VUnit's built-in GTKWave argument handler
        # Points directly to the new 'tb/' subfolder layout
        python run.py lib.${MODULE}.$TEST -g --gtkwave-args "-a ip/${MOD_DIR}/tb/${MODULE}.gtkw" -v
        
    # Case 3: Only module name passed -> List all test cases inside that testbench
    else
        python run.py lib.$MODULE.* -l | grep "^lib" | cut -d '.' -f 3 | sort | uniq
    fi
fi