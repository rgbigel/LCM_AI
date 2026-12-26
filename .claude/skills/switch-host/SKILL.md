---
name: switch-host
description: Change the AI host in which the next GoodMorning resumes (Claude Code, Copilot, Antigravity). Use only when the operator asks to switch or hand over to another host, or to take over here (/switch-host <claude|copilot|antigravity>).
---
# File: SKILL.md

Module: .claude/skills/switch-host/SKILL.md  
Purpose: Explicit host switch per RULE-LCM-030 (7) (CRP-451).  
Path: LCM_AI/.claude/skills/switch-host/SKILL.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Draft  
Date: 2026-12-26 12:22:00

---

Trigger: the operator types `/switch-host <host>` or asks to continue in another host. Never on Claude's own initiative.

**Leaving Claude Code** (target `copilot` or `antigravity`):

1. Update ONLY the `### Host: Claude Code` block of `.agents\ACTIVE_SESSION.md` as in the `goodnight` skill, step 2 (`Closed (<ts>)`, current task, next step, attention items), so the target host can read the hand-over.
2. Run `python -I LCM_Inventory/tools/lcm_resume_host.py set <target>`.
3. Reply: the recorded host, what to type there (GoodMorning), and end this session's work.

**Taking over in Claude Code** (target `claude`):

1. Run `python -I LCM_Inventory/tools/lcm_resume_host.py set claude`; report a warning about a still active source block.
2. Run the `goodmorning` skill.

The switch changes only `Resume Host`; it is no GoodNight, commits nothing and leaves the other hosts' blocks alone. The next GoodNight or host close records its own host again.
