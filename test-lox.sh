#!/bin/bash

# Root directory where your Java source files are
SRC_DIR="/LOX-LANG/src"

# Output directory for compiled .class files
OUT_DIR="out"

# Create the output directory if it doesn't exist
mkdir -p "$OUT_DIR"

# Compile all Java files
javac -d "$OUT_DIR" $(find $SRC_DIR -name "*.java")

# Run the Lox interpreter
java -cp "$OUT_DIR" Lox "$@"