#!/usr/bin/env bash
# Runs repomix --compress and writes the compressed output file.
# Strips comments and blank lines; no line numbers, since they would not match disk.
set -euo pipefail

run_repomix --compress --remove-comments --remove-empty-lines -o "${1:?missing output path}"
