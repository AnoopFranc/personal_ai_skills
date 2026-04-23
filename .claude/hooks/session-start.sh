#!/bin/bash
set -euo pipefail

# Only run in Claude Code remote (web) sessions
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

REPO_OWNER="AnoopFranc"
REPO_NAME="personal_ai_skills"
REPO_DIR="/tmp/${REPO_NAME}"
COMMANDS_DIR="$HOME/.claude/commands"

mkdir -p "$COMMANDS_DIR"

# Build clone URL — use token if set (required for private repos)
if [ -n "${GITHUB_TOKEN:-}" ]; then
  CLONE_URL="https://x-access-token:${GITHUB_TOKEN}@github.com/${REPO_OWNER}/${REPO_NAME}.git"
else
  CLONE_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}.git"
fi

if [ -d "$REPO_DIR/.git" ]; then
  git -C "$REPO_DIR" remote set-url origin "$CLONE_URL" 2>/dev/null
  git -C "$REPO_DIR" pull --ff-only --quiet 2>/dev/null || true
else
  GIT_TERMINAL_PROMPT=0 git clone --depth 1 --quiet "$CLONE_URL" "$REPO_DIR" || {
    echo "ERROR: Could not clone ${REPO_OWNER}/${REPO_NAME}." >&2
    echo "If the repo is private, set GITHUB_TOKEN in your project environment variables." >&2
    exit 1
  }
fi

for f in morning ai-news stocks weekly-learn; do
  if [ -f "$REPO_DIR/${f}.md" ]; then
    cp "$REPO_DIR/${f}.md" "$COMMANDS_DIR/${f}.md"
  fi
done

echo "Claude commands synced from GitHub."
