#!/usr/bin/env bash
# Runs repomix and writes the full output file.
# Line numbers are enabled here only: comments and blank lines are kept,
# so numbers match the source files on disk.
set -euo pipefail

run_repomix --output-show-line-numbers -o "${1:?missing output path}"
