#!/usr/bin/env bash
# Writes a lean repo evolution artifact from the last 200 commits
set -euo pipefail

run_repomix \
  --include-logs \
  --include-logs-count 200 \
  --include-diffs \
  --no-files \
  --output "${1:?missing output path}"
