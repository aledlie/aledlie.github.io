#!/bin/bash
# Count commits per month (1: Jan ... 12: Dec) from logs.txt into commit_counts_month.txt.

[ -f logs.txt ] || { echo "Error: logs.txt not found" >&2; exit 1; }

awk '/^Date:/ { i = index("JanFebMarAprMayJunJulAugSepOctNovDec", $3); if (i) c[(i + 2) / 3]++ }
     END { for (m = 1; m <= 12; m++) print m, c[m] + 0 }' logs.txt > commit_counts_month.txt

echo "Commit counts by month written to commit_counts_month.txt"
