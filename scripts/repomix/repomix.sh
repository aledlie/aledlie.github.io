#!/usr/bin/env bash
# Runs repomix and writes the full output file.
# Line numbers are enabled here only: comments and blank lines are kept,
# so numbers match the source files on disk.
set -euo pipefail

OUTPUT_FILE="${1:?missing output path}"

env -u FORCE_COLOR NO_COLOR=1 \
npx repomix "$ROOT" -c "$CONFIG" --output-show-line-numbers -o "$OUTPUT_FILE"