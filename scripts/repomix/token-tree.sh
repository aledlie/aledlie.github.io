#!/usr/bin/env bash
# Runs repomix --token-count-tree and writes the token tree section to OUTPUT_FILE.
# The pack itself goes to /dev/null so this run never touches docs/repomix.
set -euo pipefail

OUTPUT_FILE="${1:?missing output path}"

run_repomix --token-count-tree --no-files -o /dev/null 2>&1 \
  | tr -d '\r' \
  | awk '/^🔢 Token Count Tree:/{keep=1} /^🔎 Security Check:/{keep=0} keep' \
  > "$OUTPUT_FILE"
