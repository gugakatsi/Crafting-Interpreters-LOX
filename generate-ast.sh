#!/bin/bash

# Root directory where GenerateAst.java is located
SRC_DIR="./LOX-TOOL/src/LOXTOOL/"

# Output directory for compiled classes
OUT_DIR="out_gen"

# Create the output directory if it doesn't exist
mkdir -p "$OUT_DIR"

# Compile GenerateAst.java
javac -d "$OUT_DIR" $(find $SRC_DIR -name "*.java")

# Run GenerateAst with the argument you pass (output directory for generated files)
java -cp "$OUT_DIR" LOXTOOL.GenerateAst "$@"