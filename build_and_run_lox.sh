#!/bin/bash

# CONFIGURATION
SRC_DIR="./LOX-LANG/src/LOXLANG"
OUT_DIR="./bin"
MAIN_CLASS="LOXLANG.Lox" # <-- your main class (with package)

# 1. Clean previous builds
echo "🧹 Cleaning previous build..."
rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"

# 2. Compile all .java files
echo "🛠️ Compiling..."
javac -d "$OUT_DIR" -cp "$SRC_DIR" $(find "$SRC_DIR" -name "*.java")

# Check if compilation succeeded
if [ $? -ne 0 ]; then
    echo "❌ Compilation failed."
    exit 1
fi

# 3. Run the program
echo "🚀 Running..."
java -cp "$OUT_DIR" "$MAIN_CLASS"