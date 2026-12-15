#!/bin/bash
# Average commits per hour (00-23), over the days that had a commit in that hour.
# Writes average_commits_by_hour.txt as "HH avg" lines.

[ -f logs.txt ] || { echo "Error: logs.txt not found" >&2; exit 1; }

awk '/^Date:/ {
       hour = substr($5, 1, 2) + 0
       total[hour]++
       if (!((hour, $6 $3 $4) in seen)) { seen[hour, $6 $3 $4] = 1; days[hour]++ }
     }
     END { for (h = 0; h < 24; h++) printf "%02d %.2f\n", h, (h in days) ? total[h] / days[h] : 0 }' \
  logs.txt > average_commits_by_hour.txt

echo "Average commits per hour written to average_commits_by_hour.txt"
