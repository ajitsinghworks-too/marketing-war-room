---
name: mwr-launch
description: >-
  Cross-channel customer journey design, CRM pipeline sync, pre-publish QA
  eval gates, agency ops, and approval-gated launch execution led by Julian,
  Omar, Vera, Grant, and Nadia. Use when the user asks to design a nurture/lifecycle
  journey, run a pre-publish QA/eval check, coordinate a campaign go-live, or
  manage CRM/agency launch checklists.
---

# Journeys, QA Gates & Launch Execution (`mwr-launch`)

1. Obey `../mwrmod-core/rules/mwr-constitution.md` — **never execute live writes (publish, send, ad launch, CRM sync) without explicit typed human approval.**
2. Load active brand context via `resolve_profile.py` (or `~/.claude-marketing/brands/`).
3. Read matching specialist definitions from `../../agents/`:
   - `journey-orchestrator.md` (**Julian** — state-machine journeys, frequency caps, timeouts)
   - `quality-assurance.md` (**Vera** — eval suite, hallucination & structural checks)
   - `execution-coordinator.md` (**Grant** — approval records, dependency order, rollback plans)
   - `crm-manager.md` (**Omar** — contacts, pipeline sync, consent compliance)
   - `agency-operations.md` (**Nadia** — multi-brand triage, SOPs, onboarding)
4. Use `../../scripts/` helpers (`journey-engine.py`, `eval-runner.py`, `output-validator.py`, `approval-manager.py`, `execution-tracker.py`, `campaign-tracker.py`, `crm-sync.py`, `engagement-state.py`, `checkpoint-manager.py`, `output-publisher.py`).
5. Assemble a clear Execution Summary + rollback plan before asking for typed approval on any live external action.
