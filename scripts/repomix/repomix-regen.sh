#!/usr/bin/env bash
# Wrapper: regenerates all repomix artifacts in docs/repomix.
# Each artifact is built in a temp dir and moved into place only on success,
# so a failed step never leaves docs/repomix without its last good copy.
set -euo pipefail

source "$(cd "$(dirname "$0")" && pwd)/find-path.sh" "${1:-}"

PROJECT="$(basename "$ROOT")"
OUTPUT_SUBDIR="docs/repomix"

echo "File set up..."
mkdir -p "$OUTPUT"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
echo "Generating all $PROJECT repomix files..."

file_ext() {
  case "$1" in
    token-tree|git-history) echo "txt" ;;
    *) echo "xml" ;;
  esac
}

filepath() {
  echo "$1/$2.$3"
}

failed=()
ARTIFACTS=("git-evolution" "token-tree" "repo-compressed" "repomix" "git-history")
for name in "${ARTIFACTS[@]}"; do
  ext="$(file_ext "$name")"
  script_path="$(filepath "$INPUT" "$name" "sh")"
  tmp_file="$(filepath "$TMP_DIR" "$name" "$ext")"
  log_file="$TMP_DIR/$name.log"
  output_file="$(filepath "$OUTPUT" "$name" "$ext")"
  output_relative="$(filepath "$OUTPUT_SUBDIR" "$name" "$ext")"

  [[ -f "$script_path" ]] || { echo "Error: missing script: $script_path" >&2; exit 1; }

  if bash "$script_path" "$tmp_file" >"$log_file" 2>&1 && [[ -s "$tmp_file" ]]; then
    mv -f "$tmp_file" "$output_file"
    tokens="$("$TOKEN_SCRIPT" "$output_file")"
    printf -- "- %s : %s\n" "$output_relative" "$tokens"
  else
    echo "Error: $name failed; kept previous $output_relative (if any). Output:" >&2
    sed 's/^/    /' "$log_file" >&2
    failed+=("$name")
  fi
done

if (( ${#failed[@]} )); then
  echo "Failed artifacts: ${failed[*]}" >&2
  exit 1
fi
