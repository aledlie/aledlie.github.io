#!/usr/bin/env bash
# Runs repomix --compress and writes the compressed output file.
# Strips comments and blank lines; no line numbers, since they would not match disk.
set -euo pipefail

OUTPUT_FILE="${1:?missing output path}"

env -u FORCE_COLOR NO_COLOR=1 \
npx repomix "$ROOT" -c "$CONFIG" --compress --remove-comments --remove-empty-lines -o "$OUTPUT_FILE"