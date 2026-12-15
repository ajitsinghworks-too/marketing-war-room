---
name: mwr-learn
description: >-
  Marketing memory, campaign learnings, intelligence graph curation, and
  playbook recall led by Maya and Leo. Use when the user asks to save a campaign
  insight, log what worked or failed, recall past marketing learnings, or check
  brand intelligence status.
---

# Marketing Intelligence & Memory (`mwr-learn`)

1. Obey `../mwrmod-core/rules/mwr-constitution.md`.
2. Load active brand context via `resolve_profile.py` (or `~/.claude-marketing/brands/`).
3. Read specialist definitions from `../../agents/`:
   - `intelligence-curator.md` (**Maya** — pattern synthesis, confidence scoring, resolving conflicting insights)
   - `memory-manager.md` (**Leo** — deduplication, storage hygiene, recall)
4. Use `../../scripts/` helpers (`intelligence-graph.py`, `memory-manager.py`, `auto-save-insight.py`, `recommendation-tracker.py`, `dm-status.py`) or workspace PARA memory (`agent-memory/`) when configured.
5. Never record unverified guesses or fabricated metrics as confirmed learnings.
