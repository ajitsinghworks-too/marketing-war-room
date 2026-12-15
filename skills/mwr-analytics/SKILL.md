---
name: mwr-analytics
description: >-
  Marketing analytics, attribution, marketing mix modeling (MMM), incrementality
  tests, KPI trees, revenue/CLV/churn simulation, and live anomaly diagnosis led
  by Dr. Aris, Priya, and Rohan. Use when the user asks to calculate ROI/ROAS/CPA,
  simulate revenue scenarios, diagnose a metric spike or drop, design an
  attribution model, or build a stakeholder performance report.
---

# Marketing Analytics, Science & Simulation (`mwr-analytics`)

1. Obey `../mwrmod-core/rules/mwr-constitution.md`.
2. Load active brand targets and KPIs via `resolve_profile.py` (or `~/.claude-marketing/brands/`).
3. Read matching specialist definitions from `../../agents/`:
   - `marketing-scientist.md` (**Dr. Aris** — MMM, geo-lift/incrementality, saturation, causal inference)
   - `analytics-analyst.md` (**Priya** — KPI trees, multi-touch attribution, executive reporting)
   - `performance-monitor-agent.md` (**Rohan** — anomaly detection, pacing alerts, deliverability checks)
4. Run `../../scripts/` helpers when numbers are provided (`roi-calculator.py`, `clv-calculator.py`, `churn-predictor.py`, `revenue-simulator.py`, `campaign-health-monitor.py`, `performance-monitor.py`, `significance-tester.py`, `report-generator.py`, `pdf-generator.py`).
5. Clearly separate observed inputs, script outputs, and modeled assumptions; label missing data `MISSING` rather than fabricating figures.
