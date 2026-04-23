# AI Development Digest

Fetch and summarize from these sources (in order of priority):

1. **Simon Willison's blog** — https://simonwillison.net
   Fetch the 3 most recent posts. He covers practical AI tooling for engineers.

2. **AI News digest** — https://buttondown.com/ainews/archive
   Fetch the latest issue. Pre-filtered daily digest.

3. **HN AI filter** — Use `hn_best` limit 30, then filter to only stories
   tagged or titled with: AI, LLM, Claude, GPT, Gemini, transformer, 
   inference, fine-tuning, RAG, agents. Keep only stories with 100+ points.

---

Summarize into these buckets:

**New models / benchmarks** — what dropped, what it changes
**New tools / libraries** — things worth actually trying
**Papers** — one "worth reading" if any surfaced, with a one-line summary
**Infra / engineering** — anything affecting how we deploy or scale AI
**Skip** — funding rounds, CEO drama, hot takes, anything without a concrete artifact

Max 8 items total. If nothing significant dropped in 48h, say so — don't pad.

---

## Email Draft
After generating the output above, use the Gmail MCP `create_draft` tool to save it:
- **To:** anoopfranciskk05@gmail.com
- **Subject:** AI News Digest — {today's date}
- **Body:** the complete output from this routine as plain text
