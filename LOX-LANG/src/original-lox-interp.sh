#!/bin/bash

# Root of your source files
SRC_DIR="craftinginterpreters/java/com/craftinginterpreters"

# Output directory for compiled classes
OUT_DIR="out"

# Make sure output directory exists
mkdir -p "$OUT_DIR"

# Compile all .java files in the project
javac -d "$OUT_DIR" $(find $SRC_DIR -name "*.java")

# Run the Main class
java -cp "$OUT_DIR" com.craftinginterpreters.lox.Lox "$@"
