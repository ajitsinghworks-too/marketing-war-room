---
name: mwr-customize
description: >-
  Customize Marketing War Room defaults (default squad, session vs subagent
  mode, custom specialist personas, or custom war-room groups) safely in
  `_mwr/custom/` without editing shipped plugin files. Use when the user asks to
  change default squad, rename a specialist, add custom party members, or tweak
  war-room behavior.
---

# Customize Marketing War Room (`mwr-customize`)

Safely manage team and personal overrides in `{project-root}/_mwr/custom/` so plugin updates never overwrite user customizations.

## Rules
1. **Never edit shipped plugin files** inside the plugin directory for user preferences.
2. Write team-wide overrides to `{project-root}/_mwr/custom/mwr-party.toml` and personal overrides to `{project-root}/_mwr/custom/mwr-party.user.toml` (remind the user to keep `*.user.toml` out of git).
3. Reference defaults in `../mwr-party/customize.toml` and `../mwrmod-roster/roster.toml` so field names (`default_squad`, `party_mode`, `[[workflow.party_groups]]`, `[[workflow.party_members]]`) stay valid.
4. Verify overrides by running `python "{skill-root}/../marketing-war-room/scripts/roster.py"` when Python is available.
