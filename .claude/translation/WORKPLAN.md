# File: WORKPLAN.md

Module: .claude/translation/WORKPLAN.md  
Purpose: Claude host workplan: pending items only, plus verified platform facts.  
Path: LCM_AI/.claude/translation/WORKPLAN.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Status: Draft  
Date: 2027-01-01 08:42:39

---

## 1. Pending Items

A decision belongs in a rule, the ledger or learned advice; a row leaves this table once placed.

None.

## 2. Verified Platform Facts

- Link followed; unconditional rules load at session start.
- Path-scoped rules load on Read/Write/Edit of a matching file, also in subfolders; patterns relative to `Git_Repositories` (`**/*.go` works; `../...` and absolute paths do not). A rule file already read is not injected again.
- LCM DO: `LCM_Inventory\DoT\do.exe` reaches the daemon on 127.0.0.1:9876 from Claude's shell; elevation per tool from `tools.admin` in `LCM_Inventory/data/tools/tools.db`.
- `LCM_Inventory/config.json` does not exist; repository elevation data is in `LCM_Inventory/data/inventory.json`.

## 3. Parked Documentation Observations (phase 3)

None here; carried in CRP-524 (CRP-527).
