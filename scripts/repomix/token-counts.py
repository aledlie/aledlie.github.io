#!/usr/bin/env python3
"""Print the token count of a file, using the encoding set in repomix.config.json.

If tiktoken is missing or fails, it prints an approximate word count, labelled as such.
"""
import json
import sys
from pathlib import Path

CONFIG = Path(__file__).with_name("repomix.config.json")


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: token-counts.py <file>", file=sys.stderr)
        return 1

    text = Path(sys.argv[1]).read_text(encoding="utf-8", errors="replace")
    encoding = json.loads(CONFIG.read_text())["tokenCount"]["encoding"]

    try:
        import tiktoken
    except ImportError:
        print(f"~{len(text.split())} words (tiktoken not installed)")
        return 0

    try:
        count = len(tiktoken.get_encoding(encoding).encode(text, disallowed_special=()))
    except Exception as e:  # e.g. the encoding's data file could not be fetched
        print(f"~{len(text.split())} words (tiktoken failed: {type(e).__name__})")
        return 0

    print(f"{count:,} tokens")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
