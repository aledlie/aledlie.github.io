#!/bin/bash
# Count commits per hour of day (00-23) from logs.txt into commit_counts.txt.

[ -f logs.txt ] || { echo "Error: logs.txt not found" >&2; exit 1; }

awk '/^Date:/ { c[substr($5, 1, 2) + 0]++ }
     END { for (h = 0; h < 24; h++) printf "%02d %d\n", h, c[h] + 0 }' logs.txt > commit_counts.txt

echo "Commit counts by hour written to commit_counts.txt"
