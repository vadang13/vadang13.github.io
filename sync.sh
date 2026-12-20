#!/usr/bin/env bash
# sync.sh — สคริปต์ซิงก์ Antigravity <-> GitHub บน WSL2 / Linux / macOS
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
MSG="${1:-sync: update context & projects from Antigravity}"

echo ">>> 1/3 Pulling latest changes from GitHub..."
git pull --rebase --autostash origin main

echo ">>> 2/3 Checking & staging local changes..."
git add .
if ! git diff --cached --quiet; then
  git commit -m "$MSG"
  echo ">>> 3/3 Pushing to GitHub..."
  git push origin main
  echo "Sync Complete! Every device & Gemini can now see the latest state."
else
  AHEAD=$(git rev-list --count origin/main..HEAD 2>/dev/null || echo "0")
  if [ "$AHEAD" -gt 0 ]; then
    echo ">>> 3/3 Pushing unpushed commits to GitHub..."
    git push origin main
    echo "Sync Complete!"
  else
    echo "Everything is already up to date!"
  fi
fi
