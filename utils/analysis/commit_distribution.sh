#!/bin/bash
# Bucket days by how many commits they had, for plot_avg_commits.py.
# Output format: "Commits X-Y: Z days" (buckets of 5, last one "31+"); empty buckets are omitted.

[ -f logs.txt ] || { echo "Error: logs.txt not found" >&2; exit 1; }

awk '/^Date:/ { per_day[$6 $3 $4]++ }
     END {
       for (d in per_day) { b = int((per_day[d] - 1) / 5); if (b > 6) b = 6; days[b]++ }
       for (b = 0; b <= 6; b++) {
         if (!days[b]) continue
         label = (b == 6) ? "31+" : (5 * b + 1) "-" (5 * b + 5)
         printf "Commits %s: %d days\n", label, days[b]
       }
     }' logs.txt > average_commits.txt

echo "Commit distribution written to average_commits.txt"
cat average_commits.txt
