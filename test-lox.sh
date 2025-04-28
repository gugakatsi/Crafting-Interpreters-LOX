#!/bin/bash

# CONFIGURATION
OUT_DIR="./bin"
MAIN_CLASS="LOXLANG.Lox"

# Check if file argument is given
if [ $# -eq 0 ]; then
    echo "❗ Error: No .lox file provided."
    echo "Usage: ./run_file.sh <path-to-file.lox>"
    exit 1
fi

LOX_FILE="$1"

# Check if the file exists
if [ ! -f "$LOX_FILE" ]; then
    echo "❗ Error: File '$LOX_FILE' does not exist."
    exit 1
fi

# 1. Run interpreter with file as argument
echo "🚀 Running LOXLANG on $LOX_FILE..."
java -cp "$OUT_DIR" "$MAIN_CLASS" "$LOX_FILE"