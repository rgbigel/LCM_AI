---
name: macro-definitions
description: Operator macros and their governed targets.
globs: "*"
---
# File: macro-definitions.md

Module: macro-definitions  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/macro-definitions.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Content-Since: 11.0.1  
Status: Authoritative  
Date: 2027-01-01 08:42:31

---
## Convention

- Bare words are the primary syntax; `@` is a backward-compatible alias.
- Precedence: in `technical` mode, ASCII tags `[GOODNIGHT]` / `[GOODMORNING]` replace the protocol emojis of RULE-LCM-030.

## Macros

| Macro (aliases) | Primary target / meaning | Key rules |
|:---|:---|:---|
| `technical` | output mode | no prose, decoration, emojis, unicode; explicit structures |
| `user` | output mode | brief explanations, minimal formatting, concise |
| `S` | system-aligned mode | follow workspace rules, copilot profile, durable memory |
| `profile status` | report | durable memory, test suite, version alignment |
| `SwitchHost <host>` | `LCM_Inventory/tools/lcm_resume_host.py set <claude\|copilot\|antigravity>` | operator, or an AI host on operator instruction (RULE-LCM-030 (7)) |
| `GoodMorning` | `LCM_Inventory/tools/Invoke-LCM_GoodMorning.ps1 -Force [-AiHost <host>]` | operator, or an AI host on operator instruction (RULE-CTX-006); AI's first reply references the GoodNight timestamp; report attention items; changes only per RULE-LCM-030 (5) |
| `GoodNight [-Push]` (`goodnight`, `SaveAll`) | `LCM_Inventory/tools/Invoke-LCM_GoodNight.ps1 [-Push] [-AiHost <host>]` | operator, or an AI host on operator instruction; ends Quiescent (RULE-LCM-030 (6)) |
| `learn <text>` (`/learn`) | `Save-AllSessionMemory.ps1 -Learn "<text>" -Author <AI>` | nothing else; review before push |
| `ToolExplorer` (`tools`, `ToolsExplorer`, `ShowTools`) | `LCM_Inventory/tools/Show-ToolsExplorer.ps1` | served only via `http://127.0.0.1:9876`; params `-Audience -Group -Subsystem -HaSSD06 -Role -Tool -Env -Filter -NoBrowser -NoLaunch -h` |
| `AnalyzeFailures` | `LCM_Inventory/tools/Invoke-FailureModeAnalysis.ps1` | missing anchor is an error; viewer via port 9876 |
| `ShowFailureAnalysis` | `LCM_Inventory/tools/Show-FailureAnalysis.ps1` | opens retained report, no rerun; port 9876 only |
| `set-tool-audience` | ToolExplorer / `Update-ToolCatalog.ps1` | metadata maintained interactively |
| `log` (`logs`, `lastlog`) | `tools/Show-LastLog.ps1 [-ToolName]` | |
| `BCR` (`bcr`) | BCR dispatcher for CRP/BUG, repo, `COH-<prime>` | omitted scope (primary form) resolves the one open cohort, else the implied cohort of `verified` / `in_review` items without confirmation, `in_progress` items named (do / WIP / hold); only `verified` -> `in_review` after handoff; dispatcher runs `BCR.cmd` (`Invoke-MacriumBcrReview.ps1`); exempt paths peek-only; BCR at any time, item optional, bare number accepted, no state refusal; `-Drive <X:>` / `-Image <file|date>` pin until `-Unpin`, `-ListBaselines`, never dismounts |
| `cohort <create\|add\|remove\|hold\|reopen\|close>` | cohort management | one open cohort; prime member cannot be removed |
| `continue` (`CONTINUE`, `reopen`, `ReOpen`, `resume`) | restore held CRP/BUG/cohort to active flow | restores `resume_state`, clears `held`; `cohort reopen` only when no cohort is open |
| `COMPLETE` (`complete`, `completed`) | review completion + local commit | exact scope or `all`; shows unreviewed live paths; closes BC window; never pushes |
| `FixDocumentation` | `LCM_Inventory/tools/Fix-Documentation.ps1 <scope> [-Apply]` | dry run default; explicit payloads only; BCompare review before commit |
| `PUBLISH` (`publish`, `push`, `PUSH`) | `LCM_Inventory/tools/Invoke-LCM_Push.ps1 [-Repositories <repo>] [-OverwriteRemote]` | every repository ahead (held ones stay local); item pushed only when all its repositories are on the remote, narrower list widens; missing remote created private; `-OverwriteRemote` only for named repositories outside the LCM core |
| Managed `Show*` macros (CRP-280, synced from the tool catalog `data/tools/tools.db`) | e.g. `ShowCM` -> `Show-LcmControl.ps1`, `ShowDaemon`, `ShowLastLog`, `ShowActions`, `ShowRules`, `ShowRepos`, `ShowToolIntents`, `ShowAtoms`, `ShowHome` (home page of all standard displays, CRP-410), `ShowLiveReview` (guided live review page, CRP-419), `ShowStrategies`, `ShowSupervision`, `ShowPathPS`, ... | IDE-hosted display when supported; external browser only on explicit operator action |
| `step <ID>` | chat stepper of an item's review table: `LCM_Inventory/tools/lcm_review_table.py next` / `answer` (App 3) | the AI shows one row and records the operator's answer |
| `ar` (`AR`, `AnalyzeReasoning`) | reasoning/trace analysis | needs a host transcript provider |
| `tsr` | permanently retired workspace-wide | superseded by INV timestamp rules and RULE-DOC-010 |
