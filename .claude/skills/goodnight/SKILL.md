---
name: goodnight
description: 'GoodNight in Claude Code: closes the "Host: Claude Code" block of .agents/ACTIVE_SESSION.md and then always runs the workspace GoodNight (Invoke-LCM_GoodNight.ps1); pushes only with -Push.'
---
# File: SKILL.md

Module: .claude/skills/goodnight/SKILL.md  
Purpose: Claude host close and workspace GoodNight per RULE-LCM-030 (1), (5), (6).  
Path: LCM_AI/.claude/skills/goodnight/SKILL.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Status: Draft  
Date: 2027-01-01 10:17:45

---

Trigger: the operator types `/goodnight [-Push]`, "good night" or `GoodNight [-Push]` in the chat (all the same). It always includes the workspace GoodNight (step 4); it publishes only with `-Push` (or when the instruction asks to push or publish).

Steps (in this order):

1. Get the current time with a tool call (`yyyy-MM-dd HH:mm:ss`).
2. Update ONLY the `### Host: Claude Code` block of `.agents\ACTIVE_SESSION.md`, with the full field list of RULE-LCM-030 (5):
   - `Status`: `Closed (<timestamp>)` (never `Quiescent` or `good-night`)
   - `Session ID`, `Last Activity`: the timestamp
   - `Current Task`: what was finished
   - `Open Operator Decisions`, `Attention Items`
   - Keep the file's line endings and UTF-8 without BOM; do not touch section 1 or another host's block.
   - Then run `python -I LCM_Inventory/tools/lcm_resume_host.py set claude` (RULE-LCM-030 (7): the next GoodMorning resumes in Claude Code). If the operator closes in order to continue in another host, set that host instead.
3. Keep no decision log: a decision goes into a rule, the ledger / bundle or learned advice. `LCM_AI/.claude/translation/WORKPLAN.md` lists only items still pending; remove each one once it is placed.
4. Ask the operator for the one next step of the workspace, proposing one with its open CRP / BUG (RULE-LCM-030 (8)); pass a stated or confirmed one as `-NextStep "<text>" -NextTicket <id>`, else pass neither.
   Then always run `pwsh -NoProfile -File LCM_Inventory\tools\Invoke-LCM_GoodNight.ps1` (add `-Push` only if asked). It records the workspace GoodNight in section 1; its review, commit and push gates apply unchanged. Never raw `git commit` / `git push`.
5. Reply with: the timestamp, the files written, the GoodNight result (its final line `Good Night completed at <ts>. Session is Quiescent.`), and a final line `Next step: ...`. Afterwards the workspace is Quiescent (RULE-LCM-030 (2)): no unprompted messages.
