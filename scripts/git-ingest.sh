#!/usr/bin/env bash
# git-ingest: turn the PlotProof repo into ONE text file for AI, token-saving.
# Usage: ./scripts/git-ingest.sh [output-file]
# Output: .ingest/plotproof.txt  (gitignored, never commit it)
# Excludes: .git, node_modules, .next, __pycache__, .venv, .ingest, lockfiles >1MB
set -euo pipefail
cd "$(git rev-parse --show-toplevel 2>/dev/null || dirname "$0"/..)"
OUT="${1:-.ingest/plotproof.txt}"
mkdir -p "$(dirname "$OUT")"
{
  echo "=== PlotProof — git-ingest ==="
  echo "branch: $(git branch --show-current 2>/dev/null || echo '?')"
  echo "commit: $(git rev-parse --short HEAD 2>/dev/null || echo '?')"
  echo "date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo ""
  echo "=== TREE ==="
  git ls-files | sort
  echo ""
  while IFS= read -r f; do
    case "$f" in
      *.png|*.jpg|*.jpeg|*.pdf|*.lock) echo "=== FILE: $f (binary/lock skipped) ==="; continue;;
    esac
    sz=$(wc -c < "$f" 2>/dev/null || echo 0)
    if [ "$sz" -gt 100000 ]; then echo "=== FILE: $f (skipped, ${sz} bytes) ==="; continue; fi
    echo "=== FILE: $f ==="
    cat "$f"
    echo ""
  done < <(git ls-files | sort)
} > "$OUT"
words=$(wc -w < "$OUT"); chars=$(wc -c < "$OUT")
echo "Wrote $OUT — $words words, $chars chars, ~$((chars/4)) tokens (chars/4 estimate)"
