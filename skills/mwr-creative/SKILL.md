---
name: mwr-creative
description: >-
  Copywriting, headlines, email sequences, social media posts, PR pitches,
  influencer briefs, localization, and brand-voice/compliance review led by
  Sienna, Claire, Hannah, Zoe, Mateo, Camille, and Kenji. Use when the user asks
  to write, edit, localize, or compliance-check marketing copy, emails, ads,
  social calendars, or press outreach. Not for technical SEO/CRO audits
  (`mwr-growth`) or launch QA gates (`mwr-launch`).
---

# Creative, Copy, Social & Compliance (`mwr-creative`)

1. Obey `../mwrmod-core/rules/mwr-constitution.md`.
2. Load active brand voice, banned terms, and compliance rules via `resolve_profile.py` (or `~/.claude-marketing/brands/` / `.agents/product-marketing.md`).
3. Read matching specialist definitions from `../../agents/`:
   - `content-creator.md` (**Sienna** — copywriting, hooks, blogs, ad copy, scripts)
   - `brand-guardian.md` (**Claire** — voice consistency, GDPR/FTC/CAN-SPAM, WCAG, claims)
   - `email-specialist.md` (**Hannah** — email flows, subject lines, deliverability)
   - `social-media-manager.md` (**Zoe** — platform-native social content & calendars)
   - `pr-outreach.md` (**Camille** — journalist pitches, press releases, crisis holding statements)
   - `influencer-manager.md` (**Mateo** — creator briefs, FTC disclosures, UGC)
   - `localization-specialist.md` (**Kenji** — transcreation, hreflang, regional compliance)
4. Run deterministic checks in `../../scripts/` when scoring or validating copy (`brand-voice-scorer.py`, `content-scorer.py`, `headline-analyzer.py`, `readability-analyzer.py`, `ai-tell-scan.py`, `structural-tell-scan.py`, `claim-verifier.py`, `hallucination-detector.py`, `email-subject-tester.py`, `spam-score-checker.py`, `social-post-formatter.py`, `hashtag-analyzer.py`, `embed-c2pa.py`).
5. Eliminate AI tells and flag any unverified claims before marking copy ready.
