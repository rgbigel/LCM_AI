---
name: goodmorning
description: 'Claude''s own session resumption (host good-morning per RULE-LCM-030 (4)-(6) and RULE-CTX-006). Runs Invoke-LCM_GoodMorning.ps1 -Force -NoBaseline on the operator''s /goodmorning, reads the continuity layer, checks the rule baseline, reports gaps and attention items, then waits.'
---
# File: SKILL.md

Module: .claude/skills/goodmorning/SKILL.md  
Purpose: Claude host good-morning (session resumption) per RULE-LCM-030 (4)-(6), RULE-CTX-006.  
Path: LCM_AI/.claude/skills/goodmorning/SKILL.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Status: Draft  
Date: 2027-01-01 10:17:45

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
   - The workspace Next Step of section 1 with its ticket, then Claude's own last close (`Closed (<ts>)` in its block).
   - Other hosts' status, last activity, host gap and attention items; schema findings from the script.
   - DO front-end state, Check 0 result.
   - Open operator decisions and stale or contradictory context entries; any LEARNED_ADVICE entry Claude cannot follow, with the reason.
5. Update ONLY the `### Host: Claude Code` block: `Status: Active`, `Session ID`, `Last Activity: <timestamp>`, `Current Task` (the ticket of the Next Step) (UTF-8 without BOM, keep line endings).
6. Listen for the review table page (CRP-537, operator 2027-01-01): run
   `& 'D:\Tools\Python314\python.exe' -I LCM_Inventory/tools/lcm_review_wait.py` as a background command; do the same
   when the operator types `listen`. When it ends with a request, carry out only what it names (`do` or `implement`
   of D rows; `look`: examine the named tool or item read-only and say in a few sentences what it is, who uses it and
   what you would decide; never accept, publish or delete), write the answer to `data/review_requests/<id>.result`, and start
   the command again.
7. When the operator types `ticket`, run `Import-Module -Name .\LCM_Inventory\modules\LcmOperatorConfirm.psm1;
   Request-LcmTicket` (`-Action end` to end it); never on your own (CRP-540, RULE-REV-016).
8. Start no other work; end with `Next step: ...` and wait for the operator's direction.
