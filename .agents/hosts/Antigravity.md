# Host Binding: Antigravity

Module: .agents/hosts/Antigravity.md  
Purpose: Host mechanics of Antigravity (Gemini) for the canonical rules in `.agents/rules`, keyed by rule ID (CRP-339 target 4); referenced from `AGENTS.md`, never a rule file for another host.  
Path: LCM_AI/.agents/hosts/Antigravity.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---

## Loading

- Antigravity reads the canonical rules from `.agents/rules` (workspace root `.agents` -> `LCM_AI/.agents`):
  `globs: "*"` = always active; path-scoped files by `globs:` (workspace-relative `**/...` patterns). The key
  `paths:` is Claude Code's and is not meant for Antigravity; that Antigravity ignores it is checked in the operator's
  AR live test of CRP-339 (exit criterion 6).
- Entry point: root `AGENTS.md`. Rationale (non-normative): `LCM_AI/docs/Rules/<Policy>.md`.

## Rule Bindings

- **RULE-LCM-021** Antigravity bare-word macro syntax is primary; `@` is an alias.
- **RULE-CTX-005** / **RULE-CTX-006** / **RULE-LCM-030** Session continuity (RULE-CTX-005, RULE-CTX-006, RULE-LCM-030): at session start read `.agents/ACTIVE_SESSION.md` (all host blocks), `.agents/ACTIVE_CONTEXT.md` and `.agents/LEARNED_ADVICE.md`; Accepted learned advice is binding for every host, an entry that is not followed is named with its reason; `/learn <text>` -> `Save-AllSessionMemory.ps1 -Learn "<text>" -Author <Host>`, accepted by the contributing host (`Invoke-LearnedAdviceReview.ps1 -Accept`); host-native memory holds pointers only; at session end the host updates only its own block of `ACTIVE_SESSION.md`. Learned advice: `-Author Antigravity`. Antigravity knowledge items and memories hold pointers to these files only (operator 2026-12-24 00:00:00).
- **RULE-LCM-030 (7)** Antigravity runs GoodMorning / GoodNight with `-AiHost antigravity`, and its host close runs `python LCM_Inventory/tools/lcm_resume_host.py set antigravity`.
- No further Antigravity-specific mechanics are recorded yet; entries are added here keyed by rule ID.