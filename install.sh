#!/bin/bash

COMMANDS_DIR="$HOME/.claude/commands"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/commands"

echo "Setting up Claude Code commands..."
mkdir -p "$COMMANDS_DIR"

for file in "$SCRIPT_DIR"/*.md; do
  filename=$(basename "$file")
  cp "$file" "$COMMANDS_DIR/$filename"
  echo "  ✓ Installed $filename"
done

echo ""
echo "Done! Commands available in Claude Code:"
for file in "$SCRIPT_DIR"/*.md; do
  name=$(basename "$file" .md)
  echo "  /$name"
done

echo ""
echo "--------------------------------------------"
echo "OPTIONAL: Set up HackerNews MCP for /morning and /ai-news"
echo "--------------------------------------------"
echo "The /morning and /ai-news commands work best with the HN MCP server."
echo "Run these commands to install it:"
echo ""
echo "  git clone https://github.com/imprvhub/mcp-claude-hackernews"
echo "  cd mcp-claude-hackernews && npm install && npm run build"
echo "  claude mcp add --transport stdio hackernews -- node \$(pwd)/build/index.js"
echo ""
echo "Without it, Claude will fall back to web search for HN stories."
