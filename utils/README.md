# utils

Utility scripts for the personal-site repository.

## Directory Structure

```
utils/
├── analysis/       # Git commit analysis scripts
├── scripts/        # Build, migration, and cleanup scripts
├── plotting/       # Python visualization scripts
├── mcp_server.py   # MCP server for utilities
├── pyproject.toml  # Python project configuration
├── requirements.txt # Python dependencies for plotting/
└── LICENSE.md      # MIT license
```

## Subdirectories

### analysis/
Git commit statistics. Each script reads `logs.txt` and writes its result to the current directory.
- `commit_history.sh` - Write the full `git log` to `logs.txt` (run this first)
- `commits_by_hour.sh` - Commits per hour of day, written to `commit_counts.txt`
- `commits_by_day_of_week.sh` - Commits per day of week (0 = Sunday), written to `commit_counts_day.txt`
- `commits_by_month.sh` - Commits per month (1 = January), written to `commit_counts_month.txt`
- `commit_distribution.sh` - How many days had 1-5, 6-10, ... commits, written to `average_commits.txt` (read by `plot_avg_commits.py`)
- `average_commits.sh` - Average commits per hour on days with a commit in that hour, written to `average_commits_by_hour.txt` (no plotting script reads it yet)
- `repo_utils.py` - Shared Python utilities for repo analysis (repository name from the `origin` remote)

### scripts/
Build tooling, migration scripts, and repository maintenance.
- `cleanup-repository.sh` - Repository cleanup utilities
- `find-duplicates.sh` - Detect duplicate code using ast-grep
- `measure-baseline-metrics.sh` - Performance baseline measurement
- `migrate-scss-functions.sh` - SCSS migration utilities
- `setup-doppler.sh` - Doppler secrets setup
- `convert_*.sh` - Naming convention converters
- `verify-citations.py` - Check that citation URLs in the given markdown files return valid HTTP responses

### plotting/
Python scripts for generating visualizations.
- `plot_repo.py` - Main entry point for repo charts
- `plot_avg_commits.py` - Average commits bar charts
- `plot_commits_by_hour.py` - Hourly commit distribution
- `plot_pie_*.py` - Pie charts for commit distribution
- `plot_utils.py` - Shared plotting utilities
- `generate_wordcloud.py` - Word cloud generation

## Usage

```bash
# Install Python dependencies for plotting
pip install -r utils/requirements.txt
```

### Commit charts

The analysis and plotting scripts pass data through files in the current directory,
so run both from the same place: the root of the repository you want to chart.
Charts are saved to `images/` there.

```bash
U=~/Developer/code/aledlie.github.io/utils   # adjust to where this repo lives
cd /path/to/repo-to-chart
mkdir -p images

bash $U/analysis/commit_history.sh             # git log -> logs.txt
bash $U/analysis/commits_by_hour.sh            # -> commit_counts.txt
bash $U/analysis/commits_by_day_of_week.sh     # -> commit_counts_day.txt
bash $U/analysis/commits_by_month.sh           # -> commit_counts_month.txt
bash $U/analysis/commit_distribution.sh        # -> average_commits.txt

python3 $U/plotting/plot_repo.py --chart-type hour   # images/commits_by_hour_<repo>.png
python3 $U/plotting/plot_repo.py --chart-type pie    # images/commits_by_day_month_<repo>.png
python3 $U/plotting/plot_avg_commits.py              # images/average_commits.png
```

### Other utilities

```bash
# Find duplicate code
cd utils/scripts
./find-duplicates.sh --preset all

# Check citation links in reports (from the repo root)
python3 utils/scripts/verify-citations.py _reports/*.md
```

## Documentation

- `CLEANUP-SCRIPT-DOCUMENTATION.md` - Cleanup script details
- `DUPLICATION-FINDER.md` - Duplication detection guide
