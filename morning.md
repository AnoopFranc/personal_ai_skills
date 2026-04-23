# Morning Briefing

## 1. HackerNews (via MCP)
Use `hn_best` with limit 25 to fetch top HN stories.

Filter DOWN to only stories relevant to:
- Backend engineering, databases, distributed systems
- AI/ML tooling or research (not hype pieces)
- Fintech, lending, payments
- Web fundamentals worth understanding deeply

Skip: politics, hardware teardowns, "Ask HN" unless exceptional,
anything with fewer than 100 points, anything older than 48h.

For each kept story: one sentence on why it's worth reading.
Max 7 stories total.

---

## 2. AI News (last 24h)
Fetch and summarize from these sources in order:
1. https://simonwillison.net (last 2 posts)
2. https://buttondown.com/ainews/archive (latest issue)

Extract only: new model releases, new tools, anything that changes
how backend engineers should think about AI integration.
Skip opinion pieces and funding announcements.
Max 5 items.

---

## 3. Stock Watchlist
Check current price + % change + any notable news for:

**AI / Big Tech:** $NVDA $MSFT $META $GOOGL $AMD
**Fintech / Lending:** $V $MA $AFRM $SQ $UPST

Flag: unusual moves (>3% swing), upcoming earnings this week.
Skip: green/red emojis and noise. Just the numbers and one-line context if relevant.

---

## Email Draft
After generating the output above, use the Gmail MCP `create_draft` tool to save it:
- **To:** anoopfranciskk05@gmail.com
- **Subject:** Morning Briefing — {today's date}
- **Body:** the complete output from this routine as plain text
