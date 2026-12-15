---
name: mwr-strategy
description: >-
  Marketing strategy, positioning, go-to-market planning, competitive
  teardowns, pricing strategy, and market intelligence led by Bora, Viktor,
  Tessa, and Dr. Aris. Use when the user asks for GTM strategy, positioning,
  ICP definition, competitor analysis, market weather/shifts, or campaign
  budget planning. Not for multi-voice debates (`mwr-party`) or technical SEO/CRO
  execution (`mwr-growth`).
---

# Marketing Strategy & Intel (`mwr-strategy`)

1. Obey `../mwrmod-core/rules/mwr-constitution.md`.
2. Load active brand context (`python "{skill-root}/../marketing-war-room/scripts/resolve_profile.py"` if available, or read `~/.claude-marketing/brands/_active-brand.json` / `.agents/product-marketing.md`).
3. Read relevant specialist definitions from `../../agents/`:
   - `marketing-strategist.md` (**Bora** — strategy, SOSTAC/AARRR, channel mix, budget allocation)
   - `competitive-intel.md` (**Viktor** — competitor teardowns, positioning gaps)
   - `market-intelligence.md` (**Tessa** — macro, platform, and regulatory signals)
   - `marketing-scientist.md` (**Dr. Aris** — diminishing returns, incrementality design)
4. Use `../../scripts/` helpers when relevant (`narrative-mapper.py`, `competitor-scraper.py`, `competitor-tracker.py`, `macro-signal-tracker.py`, `budget-optimizer.py`, `revenue-forecaster.py`), distinguishing verified data from strategic assumptions.
5. Hand off to `mwr-growth`, `mwr-creative`, or `mwr-party` when the user wants execution or a full team debate.
