# Marketing War Room (`marketing-war-room`)

A modular, self-routing **25-specialist marketing agency plugin** led by **Bora** (Chief Strategist & Agency Lead), backed by 11 auto-triggered skills, 25 specialist agent definitions, and 100+ Python audit, simulation, and execution scripts.

Ask any marketing question in plain English—the right specialist skill activates automatically (`mwr-strategy`, `mwr-growth`, `mwr-creative`, `mwr-analytics`, `mwr-launch`, `mwr-learn`), or **`mwr-party`** convenes a live, human-like agency war room where the specialists debate, clash, and sharpen decisions with you.

---

## Auto-Routing Skills (`11` Modules)

| Skill | Auto-Triggers When You Ask About... | Specialists |
|---|---|---|
| **`marketing-war-room`** | Setup, "what can you do", brand/config switching, routing across modules | **Bora** (Master Router) |
| **`mwr-party`** | War room, roundtable debate, Bora & the team, conflicting specialist perspectives | All 25 (squads: `core`, `growth`, `launch`, `strategy`, `creative`, `ops`, `all`) |
| **`mwr-strategy`** | GTM strategy, positioning, ICP, competitive teardowns, pricing, market shifts | **Bora**, **Viktor**, **Tessa**, **Dr. Aris** |
| **`mwr-growth`** | SEO, AEO/GEO AI search visibility, paid ads, landing page CRO, A/B testing, PLG loops | **Marcus**, **Elena**, **Devon**, **Kai** |
| **`mwr-creative`** | Brand/visual design, copywriting, headlines, emails, social, PR, creator briefs, localization, compliance | **Sienna**, **Nora**, **Claire**, **Hannah**, **Zoe**, **Mateo**, **Kenji**, **Camille** |
| **`mwr-analytics`** | Attribution, MMM, incrementality, ROI/CLV/churn simulation, anomaly triage | **Dr. Aris**, **Priya**, **Rohan** |
| **`mwr-launch`** | Cross-channel customer journeys, CRM sync, pre-publish QA gates, launch execution | **Julian**, **Omar**, **Vera**, **Grant**, **Nadia** |
| **`mwr-learn`** | Saving campaign insights, recalling past learnings, brand intelligence status | **Maya**, **Leo** |
| **`mwr-customize`** | Changing default squad, mode (`session` vs `subagent`), or custom personas in `_mwr/custom/` | — |
| `mwrmod-core` / `mwrmod-roster` | Internal constitution (`mwr-constitution.md`), `routing.toml`, and 25-member `roster.toml` | — |

---

## Meet the Team (25 Named Specialists)

> **Top Seat:** **Bora** (`marketing-strategist`) is Chief Strategist & Agency Lead — the highest position in the room. Every specialist is encouraged to challenge Bora with evidence before Bora calls the final direction.

| Name | Agent ID | Icon | Role & Focus |
|---|---|---|---|
| **Bora** *(Top Seat)* | `marketing-strategist` | 🧭 | **Chief Strategist & Agency Lead** — SOSTAC/AARRR coherence, positioning, budget & channel mix |
| **Nadia** | `agency-operations` | 📋 | **Director of Agency Ops** — Capacity, SOPs, multi-brand triage, client reporting |
| **Marcus** | `media-buyer` | 🎯 | **Head of Paid Media** — Google/Meta/LinkedIn/TikTok/Amazon Ads, CPA, ROAS, pacing |
| **Elena** | `seo-specialist` | 🔍 | **SEO & AEO/GEO Lead** — Search intent, technical SEO, AI answer citations, link authority |
| **Devon** | `cro-specialist` | 🧪 | **CRO & Experimentation Lead** — Landing pages, forms, checkout friction, A/B test math |
| **Sienna** | `content-creator` | ✍️ | **Editorial & Copy Lead** — Hooks, messaging, blogs, ad copy, emails, video scripts |
| **Nora** | `brand-designer` | 🎨 | **Brand & Visual Design Lead** — Identity systems, tokens, ad/social layouts, thumbnails, wireframes |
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

## Installation

### Quickest Local Install (Windows PowerShell / macOS / Linux)
```powershell
.\install.ps1 -TargetHost antigravity -Scope global
```
Or on macOS / Linux:
```bash
./install.sh antigravity global
```
Supports `antigravity`, `claude`, `cursor`, `codex`, or `all`, in either `global` or `project` scope.

### Multi-Platform Plugin Commands
- **Google Antigravity:**
  ```bash
  agy plugin install https://github.com/ajitsinghworks-too/marketing-war-room
  ```
- **Claude Code / Cowork:**
  ```text
  /plugin marketplace add ajitsinghworks-too/marketing-war-room
  /plugin install marketing-war-room@marketing-war-room
  ```
- **Cursor 2.5+:**
  ```text
  /add-plugin marketing-war-room@https://github.com/ajitsinghworks-too/marketing-war-room
  ```
- **Universal (`npx skills`):**
  ```bash
  npx skills add ajitsinghworks-too/marketing-war-room -g
  ```

Then start a **new conversation** so your AI host loads the skills.

### Use on Antigravity Mobile (Android, iOS & iPadOS)
1. **Marketplace *(when listed)*:** Open **Settings → Manage plugins** (Android) or **Settings → Plugins** (iOS/iPadOS) → **Browse** under **Remote** (or a paired computer), tap **Marketing War Room → Add**, and invoke skills with `/` in the mobile composer. Deep link: `antigravity://plugin/marketing-war-room`.
2. **Remote Agents (GitHub repo — works today):** On Antigravity Mobile or Web (`antigravity.google.com`) with a personal Google Account, create a **Remote** project attached to `ajitsinghworks-too/marketing-war-room`.
3. **Desktop + Remote Control (works today):** Install once on your computer (`agy plugin install https://github.com/ajitsinghworks-too/marketing-war-room`, `./install.sh antigravity global`, or `.\install.ps1 -TargetHost antigravity -Scope global`), pair your phone in Antigravity Mobile, and use the installed skills with `/`.

---

## How It Works (Zero-Setup + Optional Overrides)

- **Zero setup needed:** Ask any marketing question and the matching `mwr-*` skill activates automatically, obeying [mwr-constitution.md](skills/mwrmod-core/rules/mwr-constitution.md) (no fabricated metrics, compliance checks included, approval gates enforced before live writes).
- **Optional brand context:** Auto-reads `~/.claude-marketing/brands/_active-brand.json` and workspace `.agents/product-marketing.md` when present.
- **Optional project customization:** Create `_mwr/custom/mwr-party.toml` (team) or `_mwr/custom/mwr-party.user.toml` (personal) via `mwr-customize` to override default squads (`core`, `growth`, `launch`, `strategy`, `creative`, `ops`, `all`) or add custom personas.

### Example Prompts
- *"Convene Bora, Marcus, Elena, and Dr. Aris to debate our Q3 paid vs SEO split."* → auto-triggers **`mwr-party`**
- *"Audit why our landing page isn't converting and size an A/B test."* → auto-triggers **`mwr-growth`**
- *"Write 5 headline options and check our welcome email for FTC/spam issues."* → auto-triggers **`mwr-creative`**
- *"Simulate Q4 revenue scenarios and check why CPA spiked."* → auto-triggers **`mwr-analytics`**
- *"Prepare our launch QA gate and approval summary."* → auto-triggers **`mwr-launch`**

---

## Repository Structure

```text
marketing-war-room/
├── plugin.json                        # Antigravity plugin manifest
├── gemini-extension.json              # Antigravity CLI / Gemini extension manifest
├── install.ps1 / install.sh           # Cross-host installers (global or project)
├── .antigravity-plugin/plugin.json    # Antigravity plugin directory manifest
├── .claude-plugin/                    # Claude Code / Cowork plugin & marketplace
├── .cursor-plugin/plugin.json         # Cursor 2.5+ plugin manifest
├── .codex-plugin/plugin.json          # OpenAI Codex plugin manifest
├── evals/trigger-routing.json         # Auto-routing trigger test suite
├── skills/
│   ├── marketing-war-room/            # Master router, setup & stdlib helpers
│   ├── mwr-party/                     # Interactive 25-specialist war room + customize.toml
│   ├── mwr-strategy/                  # Strategy, positioning & competitive intel
│   ├── mwr-growth/                    # SEO, AEO/GEO, paid ads, CRO & PLG loops
│   ├── mwr-creative/                  # Design, copy, email, social, PR, creators & localization
│   ├── mwr-analytics/                 # Attribution, MMM, ROI & anomaly triage
│   ├── mwr-launch/                    # Journeys, CRM, QA evals & gated launch ops
│   ├── mwr-learn/                     # Memory & intelligence graph
│   ├── mwr-customize/                 # Safe _mwr/custom/ overrides
│   ├── mwrmod-core/                   # Constitution & routing.toml
│   └── mwrmod-roster/                 # 25 named specialist personas (roster.toml)
├── agents/                            # 25 specialist agent definitions (*.md)
├── scripts/                           # 108 Python helper scripts & JSON specs
└── workflows/competitor-sweep.js      # Parallel competitor sweep workflow
```

---

## Attribution & License

- Specialist `agents/`, `scripts/`, and `workflows/` are derived from [Digital Marketing Pro](https://github.com/indranilbanerjee/digital-marketing-pro) by Indranil Banerjee (`AGPL-3.0`, see [LICENSE](LICENSE)).
- Modular self-routing architecture and roundtable mechanics are inspired by `salesforce-expert` and `bmad-party-mode` from [BMAD-METHOD](https://github.com/bmad-code-org/BMAD-METHOD).
