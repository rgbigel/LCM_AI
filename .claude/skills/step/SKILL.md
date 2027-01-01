---
name: step
description: Step through the review table of an item in the chat (step <CRP-nnn|BUG-nnn>). Use when the operator types step <ID> or /step <ID>.
---

# File: SKILL.md

Module: .claude/skills/step/SKILL.md  
Purpose: Chat stepper of review tables (CRP-525).  
Path: LCM_AI/.claude/skills/step/SKILL.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Status: Draft  
Date: 2027-01-01 09:48:10

---

1. Run `& 'D:\Tools\Python314\python.exe' -I LCM_Inventory/tools/lcm_review_table.py next --item <ID>` and show the row
   with what the item is in a sentence or two, what each letter does to it, and the suggestion; then end the turn.
   `step <table file>` (a reference table of the Tool Explorer, CRP-529) uses `--file <path>` instead of `--item`;
   after `close yes` run `lcm_tool_actions.py apply --table <path>`, show the plan, and add `--yes` only on the
   operator's confirmation.
2. For each answer of the operator run `... lcm_review_table.py answer "<answer>" --item <ID>` and show its result and
   the next row. Pass the answer unchanged; never decide a row yourself.
3. `close` shows what is handed over; only after the operator confirms run `answer "close yes"`. Then ask before
   carrying anything out. `stop` ends the stepping.
4. `do <item>` during stepping: run `answer "do <item>"`, then the item's `do` (normal lifecycle, to review and
   `complete` by the operator); after it is completed run `next` and show the following row.
