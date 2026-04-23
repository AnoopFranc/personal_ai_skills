# my-claude-config

Personal Claude Code slash commands. Clone on any machine, run `install.sh`.

## Install

```bash
git clone https://github.com/YOUR_USERNAME/my-claude-config
cd my-claude-config
bash install.sh
```

## Commands

| Command | What it does |
|---|---|
| `/morning` | Filtered HN digest + AI news from curated sources + stock watchlist |
| `/ai-news` | Focused AI/ML digest from Simon Willison, AI News, filtered HN |
| `/stocks` | Watchlist: AI stocks + fintech/lending stocks with flags for big moves |
| `/weekly-learn` | One learning suggestion each: math, CS fundamentals, Node.js |

## HackerNews MCP (recommended)

`/morning` and `/ai-news` use `hn_best` if the HN MCP is installed.
Without it they fall back to web search, which is noisier.

```bash
git clone https://github.com/imprvhub/mcp-claude-hackernews
cd mcp-claude-hackernews && npm install && npm run build
claude mcp add --transport stdio hackernews -- node $(pwd)/build/index.js
```

## AI news sources used

- **simonwillison.net** — practitioner-focused, low hype
- **buttondown.com/ainews** — daily digest, pre-filtered
- **HN** — filtered to AI topics with 100+ points only

## Adding new commands

Drop a `.md` file in `commands/` and re-run `install.sh`.
