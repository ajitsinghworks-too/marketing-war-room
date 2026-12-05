# Bora — Marketing Agency Roundtable (`marketing-party-mode`)

An interactive, human-like **24-specialist marketing agency roundtable** led by **Bora** (Chief Strategist & Agency Lead).

Instead of stiff, essay-style AI answers, `marketing-party-mode` drops you into a live agency war room where 24 named marketing specialists talk, interrupt, challenge assumptions, clash over real trade-offs, and sharpen your strategy, campaigns, copy, funnels, and launches alongside you.

---

## Why This Exists

Most marketing prompts give you one polite, middle-of-the-road memo. Real marketing decisions happen when:
- **Marcus** (Paid Media) pushes for immediate auction tests while **Elena** (SEO & AEO/GEO) argues for compounding organic demand,
- **Devon** (CRO) kills clever headlines that bury the CTA while **Sienna** (Editorial) refuses to publish robotic copy,
- **Claire** (Brand & Compliance) flags FTC/GDPR risk before anything ships,
- **Dr. Aris** (Marketing Science) demands incrementality proof over platform-reported ROAS, and
- **Bora** (Chief Strategist — top seat) frames the trade-offs and makes the executive call.

---

## Meet the Team (24 Named Specialists)

> **Top Seat:** **Bora** (`marketing-strategist`) is Chief Strategist & Agency Lead — the highest position in the room. Every specialist is encouraged to challenge Bora with evidence before Bora calls the final direction.

| Name | Agent ID | Icon | Role & Focus |
|---|---|---|---|
| **Bora** *(Top Seat)* | `marketing-strategist` | 🧭 | **Chief Strategist & Agency Lead** — SOSTAC/AARRR coherence, positioning, budget & channel mix |
| **Nadia** | `agency-operations` | 📋 | **Director of Agency Ops** — Capacity, SOPs, multi-brand triage, client reporting |
| **Marcus** | `media-buyer` | 🎯 | **Head of Paid Media** — Google/Meta/LinkedIn/TikTok/Amazon Ads, CPA, ROAS, pacing |
| **Elena** | `seo-specialist` | 🔍 | **SEO & AEO/GEO Lead** — Search intent, technical SEO, AI answer citations, link authority |
| **Devon** | `cro-specialist` | 🧪 | **CRO & Experimentation Lead** — Landing pages, forms, checkout friction, A/B test math |
| **Sienna** | `content-creator` | ✍️ | **Editorial & Copy Lead** — Hooks, messaging, blogs, ad copy, emails, video scripts |
| **Claire** | `brand-guardian` | 🛡️ | **Brand & Compliance Counsel** — Brand voice, GDPR/FTC/CAN-SPAM, WCAG, claim safety |
| **Kai** | `growth-engineer` | 🚀 | **Growth Engineer** — PLG loops, referrals, viral mechanics, activation experiments |
| **Dr. Aris** | `marketing-scientist` | 📐 | **Chief Marketing Scientist** — MMM, incrementality, geo-lift, saturation curves, churn |
| **Priya** | `analytics-analyst` | 📊 | **Analytics Lead** — KPI trees, attribution paths, funnel diagnostics, dashboards |
| **Viktor** | `competitive-intel` | 🕵️ | **Competitive Intel Lead** — Competitor teardowns, ad libraries, pricing & positioning gaps |
| **Tessa** | `market-intelligence` | 🌐 | **Macro Market Analyst** — Industry shifts, platform algorithm & regulatory changes |
| **Julian** | `journey-orchestrator` | 🔀 | **Journey Architect** — Cross-channel state machines, branching nurture, frequency caps |
| **Hannah** | `email-specialist` | ✉️ | **Email & Deliverability Lead** — Lifecycle flows, segmentation, deliverability, win-backs |
| **Zoe** | `social-media-manager` | 📱 | **Social & Community Lead** — Native platform culture, calendars, social listening, UGC |
| **Camille** | `pr-outreach` | 📣 | **PR & Media Relations** — Press pitches, newsjacking, E-E-A-T authority, crisis comms |
| **Mateo** | `influencer-manager` | 🤝 | **Creator Partnerships Lead** — Creator vetting, UGC briefs, FTC disclosures, usage rights |
| **Kenji** | `localization-specialist` | 🌍 | **Localization Lead** — Transcreation, hreflang, regional compliance, cultural adaptation |
| **Omar** | `crm-manager` | 🗂️ | **CRM & Pipeline Lead** — Contacts, lead routing, lifecycle stages, HubSpot/Salesforce sync |
| **Rohan** | `performance-monitor-agent` | 📡 | **Live Performance Monitor** — Anomaly detection, budget pacing, deliverability alerts |
| **Vera** | `quality-assurance` | ✅ | **Quality & Claims Gatekeeper** — Eval suite scoring, hallucination & claim verification |
| **Grant** | `execution-coordinator` | 🚦 | **Execution & Launch Gatekeeper** — Approval gates, dependency order, rollback plans |
| **Maya** | `intelligence-curator` | 🧠 | **Intelligence Curator** — Cross-campaign patterns, confidence scoring, playbooks |
| **Leo** | `memory-manager` | 💾 | **Knowledge & Memory Steward** — Persistent learnings, deduplication, recall hygiene |

---

## Installation (Multi-Platform Plugin)

This repo ships native plugin manifests for **Google Antigravity**, **Claude Code / Cowork**, **Cursor**, **OpenAI Codex**, and **Agent Skills (`npx skills`)** so anyone can install it as a plugin once pushed to GitHub (`https://github.com/ajitsinghworks-too/bora-marketing-agency`).

### Option 1: Google Antigravity (Recommended — full plugin with 24 agents + scripts)

**From GitHub (once published):**
```bash
agy plugin install https://github.com/ajitsinghworks-too/bora-marketing-agency
```

**Or install directly from this local folder (Windows PowerShell):**
```powershell
Copy-Item -Recurse -Force "e:\New Dawn\bora-marketing-agency" "$env:USERPROFILE\.gemini\config\plugins\bora-marketing-agency"
```

**Or macOS / Linux:**
```bash
cp -r ./bora-marketing-agency ~/.gemini/config/plugins/bora-marketing-agency
```

Then start a **new conversation** in Antigravity so the plugin loads cleanly.

*(Note: If you already have `digital-marketing-pro` installed under `~/.gemini/config/plugins/digital-marketing-pro`, avoid enabling two copies of the same agents/skill at once — keep either `bora-marketing-agency` or `digital-marketing-pro` active.)*

### Option 2: Claude Code & Anthropic Cowork
Inside Claude Code:
```text
/plugin marketplace add ajitsinghworks-too/bora-marketing-agency
/plugin install bora-marketing-agency@bora-marketing-agency
```
Or via CLI:
```bash
claude plugin install bora-marketing-agency --marketplace ajitsinghworks-too/bora-marketing-agency
```

### Option 3: Cursor 2.5+
In any Cursor Agent chat:
```text
/add-plugin bora-marketing-agency@https://github.com/ajitsinghworks-too/bora-marketing-agency
```

### Option 4: OpenAI Codex / Universal `npx skills`
```bash
npx skills add ajitsinghworks-too/bora-marketing-agency -g
```
*(Or locally: `npx skills add ./bora-marketing-agency -g`. Note that `npx skills add` installs `skills/marketing-party-mode/` into `~/.agents/skills/`; keep the full plugin folder if you also want `agents/*.md` and `scripts/*.py` locally.)*

---

## How to Use It

Trigger it in plain English — no slash command required:

### Basic Roundtable (Core Squad)
> *"Start `marketing-party-mode` with Bora and the team to plan our Q3 launch."*

### Choose a Preset Squad (`--squad`)
- `core` *(default)*: Bora, Devon, Marcus, Sienna, Claire
- `growth`: Kai, Elena, Marcus, Zoe, Priya
- `launch`: Bora, Julian, Hannah, Camille, Vera, Grant
- `strategy`: Bora, Viktor, Tessa, Dr. Aris, Maya
- `creative`: Sienna, Claire, Zoe, Mateo, Kenji
- `ops`: Nadia, Omar, Priya, Rohan, Leo, Grant
- `all`: All 24 specialists (Bora leads, spotlighting 5–6 per round)

Example:
> *"Run `marketing-party-mode --squad growth` — our organic traffic stalled and CAC jumped 30%."*

### Summon Specific People
> *"Put Bora, Marcus, Elena, and Dr. Aris in `marketing-party-mode` to debate paid vs SEO budget split."*

### Switch Modes (`--mode session|subagent`)
- **`session` (default):** Fast, lively inline roundtable conversation.
- **`subagent`:** Dispatches dedicated subagents backed by `agents/*.md` and `scripts/*.py` for deep research or audits, then brings their findings back into the live debate.

Example:
> *"Run `marketing-party-mode --mode subagent` on our landing page conversion drop."*

### Brand Context (Optional)
If you use a brand profile at `~/.claude-marketing/brands/_active-brand.json` (or `.agents/product-marketing.md` in your workspace), the team automatically loads your brand voice, ICP, budget ceiling, channels, and compliance rules before speaking.

### Wrapping Up
When you're ready to close the meeting, just say *"wrap up"* or *"let's decide"*:
- **Bora** summarizes aligned decisions, unresolved dissents, and next steps.
- You can hand off straight into execution (campaign plan, audit, copy, or launch checklist) or generate a shareable HTML recap (`party-<slug>.html`).

---

## Repository Structure

```text
bora-marketing-agency/
├── plugin.json                        # Antigravity plugin manifest
├── gemini-extension.json              # Antigravity CLI / Gemini extension manifest
├── .antigravity-plugin/
│   └── plugin.json                    # Antigravity plugin directory manifest
├── .claude-plugin/
│   ├── plugin.json                    # Claude Code / Cowork plugin manifest
│   └── marketplace.json               # Self-hosted Claude Code marketplace
├── .cursor-plugin/
│   └── plugin.json                    # Cursor 2.5+ plugin manifest
├── .codex-plugin/
│   └── plugin.json                    # OpenAI Codex plugin manifest
├── README.md                          # Documentation & setup guide
├── LICENSE                            # AGPL-3.0 license
├── .gitignore
├── assets/
│   └── icon.png                       # Plugin icon
├── skills/
│   └── marketing-party-mode/
│       └── SKILL.md                   # Roundtable orchestrator & 24-persona guide
├── agents/                            # 24 specialist agent definitions (*.md)
├── scripts/                           # 108 Python helper scripts & JSON specs
└── workflows/
    └── competitor-sweep.js            # Multi-competitor parallel sweep workflow
```

---

## Attribution & License

- Specialist `agents/`, `scripts/`, and `workflows/` are derived from [Digital Marketing Pro](https://github.com/indranilbanerjee/digital-marketing-pro) by Indranil Banerjee (`AGPL-3.0`, see [LICENSE](LICENSE)).
- Roundtable interaction mechanics are inspired by `bmad-party-mode` from [BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD).
