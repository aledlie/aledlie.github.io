# Sourced by repomix-regen.sh: defines paths and the shared repomix runner.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$SCRIPT_DIR/repomix.config.json"

if [[ ! -f "$CONFIG" ]]; then
  echo "Error: could not find repomix.config.json in $SCRIPT_DIR" >&2
  return 1
fi

ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
OUTPUT="$ROOT/docs/repomix"

# One place for how repomix is invoked: no colour codes, repo root, shared config.
run_repomix() {
  env -u FORCE_COLOR NO_COLOR=1 npx repomix "$ROOT" -c "$CONFIG" "$@"
}

export ROOT CONFIG
export -f run_repomix
