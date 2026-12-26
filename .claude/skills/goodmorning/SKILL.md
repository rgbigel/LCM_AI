---
name: goodmorning
description: 'Claude''s own session resumption (host good-morning per RULE-LCM-030 (4)-(6) and RULE-CTX-006). Runs Invoke-LCM_GoodMorning.ps1 -Force -NoBaseline on the operator''s /goodmorning, reads the continuity layer, checks the rule baseline, reports gaps and attention items, then waits.'
---
# File: SKILL.md

Module: .claude/skills/goodmorning/SKILL.md  
Purpose: Claude host good-morning (session resumption) per RULE-LCM-030 (4)-(6), RULE-CTX-006 and WORKPLAN D-27 / D-37.  
Path: LCM_AI/.claude/skills/goodmorning/SKILL.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.7  
Status: Draft  
Date: 2026-12-26 12:22:00

---

Trigger: the operator types `/goodmorning` or "good morning" (this is the explicit operator instruction RULE-CTX-006 requires).

Steps:

1. Run `pwsh -NoProfile -File LCM_Inventory\tools\Invoke-LCM_GoodMorning.ps1 -Force -NoBaseline`. It reports the workspace GoodNight (section 1 `GoodNight Timestamp`), the workspace gap, every host block with its own gap, the DO front-end (and starts it when it does not answer), work in between, versions, context and learned advice. It records `Status: Active (...)` and `Resumption Timestamp` in section 1. Exit code 3 = attention items to report. Use `-NoBaseline` unless the operator asks for the Macrium baseline preparation. Exit code 4 = the last GoodNight was in another host (RULE-LCM-030 (7)): report its message and stop; no further step, no file change. Switch only when the operator asks (skill `switch-host`).
2. Read `.agents\ACTIVE_SESSION.md`, `.agents/ACTIVE_CONTEXT.md`, `.agents/LEARNED_ADVICE.md` and `LCM_AI/.claude/translation/WORKPLAN.md`.
3. Rule source check (RULE-ANA-000; one rule set since CRP-339):
   - `git -C LCM_AI log -1 --format='%h %ci'` and working-tree status of `.agents/rules`.
   - `python -I LCM_Inventory/tools/lcm_rule_drift.py`: `.claude/rules` must be the link to `.agents/rules` and Content-Since consistent.
   - Result: `Check 0: OK`, `not found` (link missing) or `mismatch` (list the findings).
4. First reply line, exactly: `Good Morning! Resuming from Good Night at <section 1 GoodNight Timestamp> (Gap: X.X h).` (in `technical` mode: `[GOODMORNING] ...`). Then, briefly:
   - Claude's own last close (`Closed (<ts>)` in its block) and next step, reported separately from the workspace GoodNight.
   - Other hosts' status, last activity, host gap and attention items; schema findings from the script.
   - DO front-end state, Check 0 result.
   - Open operator decisions and stale or contradictory context entries; any LEARNED_ADVICE entry Claude cannot follow, with the reason.
5. Update ONLY the `### Host: Claude Code` block: `Status: Active`, `Session ID`, `Last Activity: <timestamp>` (UTF-8 without BOM, keep line endings).
6. Start no other work; end with `Next step: ...` and wait for the operator's direction.
