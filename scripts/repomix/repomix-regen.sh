#!/usr/bin/env bash
# Wrapper: regenerates all repomix artifacts in docs/repomix.
# Each artifact is built in a temp dir and moved into place only on success,
# so a failed step never leaves docs/repomix without its last good copy.
# The artifacts are independent, so they are built in parallel.
set -euo pipefail

source "$(dirname "$0")/find-path.sh"

mkdir -p "$OUTPUT"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
echo "Generating all $(basename "$ROOT") repomix files..."

# Each entry is the artifact's output file; its script is <name>.sh beside this one.
ARTIFACTS=(git-evolution.xml token-tree.txt repo-compressed.xml repomix.xml git-history.txt)

pids=()
for file in "${ARTIFACTS[@]}"; do
  name="${file%.*}"
  [[ -f "$SCRIPT_DIR/$name.sh" ]] || { echo "Error: missing script: $SCRIPT_DIR/$name.sh" >&2; exit 1; }
  bash "$SCRIPT_DIR/$name.sh" "$TMP_DIR/$file" >"$TMP_DIR/$name.log" 2>&1 &
  pids+=($!)
done

failed=()
for i in "${!ARTIFACTS[@]}"; do
  file="${ARTIFACTS[$i]}"
  name="${file%.*}"
  output_file="$OUTPUT/$file"
  output_relative="${output_file#"$ROOT"/}"

  if wait "${pids[$i]}" && [[ -s "$TMP_DIR/$file" ]]; then
    mv -f "$TMP_DIR/$file" "$output_file"
    printf -- "- %s : %s\n" "$output_relative" "$(python3 -I "$SCRIPT_DIR/token-counts.py" "$output_file")"
  else
    echo "Error: $name failed; kept previous $output_relative (if any). Output:" >&2
    sed 's/^/    /' "$TMP_DIR/$name.log" >&2
    failed+=("$name")
  fi
done

if (( ${#failed[@]} )); then
  echo "Failed artifacts: ${failed[*]}" >&2
  exit 1
fi
