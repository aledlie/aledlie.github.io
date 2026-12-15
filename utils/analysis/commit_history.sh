#!/bin/bash
# Write the full git log to logs.txt, the input for the other analysis scripts.

git log > logs.txt || { echo "Error: Failed to generate git log" >&2; exit 1; }
echo "Git log successfully written to logs.txt"
