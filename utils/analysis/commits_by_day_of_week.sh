#!/bin/bash
# Count commits per day of week (0: Sun ... 6: Sat) from logs.txt into commit_counts_day.txt.

[ -f logs.txt ] || { echo "Error: logs.txt not found" >&2; exit 1; }

awk '/^Date:/ { i = index("SunMonTueWedThuFriSat", $2); if (i) c[(i - 1) / 3]++ }
     END { for (d = 0; d < 7; d++) print d, c[d] + 0 }' logs.txt > commit_counts_day.txt

echo "Commit counts by day of week written to commit_counts_day.txt"
