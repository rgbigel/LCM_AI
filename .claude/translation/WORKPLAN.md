# File: WORKPLAN.md

Module: .claude/translation/WORKPLAN.md  
Purpose: Claude host workplan: pending items only, plus verified platform facts.  
Path: LCM_AI/.claude/translation/WORKPLAN.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.10  
Status: Draft  
Date: 2026-12-26 14:00:31

---

## 1. Pending Items

A decision belongs in a rule, the ledger or learned advice; a row leaves this table once placed.

None.

## 2. Verified Platform Facts

- Link followed; unconditional rules load at session start.
- Path-scoped rules load on Read/Write/Edit of a matching file, also in subfolders; patterns relative to `Git_Repositories` (`**/*.go` works; `../...` and absolute paths do not). A rule file already read is not injected again.
- LCM DO: `LCM_Inventory\DoT\do.exe` reaches the daemon on 127.0.0.1:9876 from Claude's shell; elevation per tool from `tools.admin` in `LCM_Inventory/data/tools/tools.db` (JSON catalog transition fallback only).
- `LCM_Inventory/config.json` does not exist; repository elevation data is in `LCM_Inventory/data/inventory.json`.

## 3. Parked Documentation Observations (phase 3)

- Daemon reported v10.0.1 / 65 MB on 2026-11-13; CRP-320 documents v10.2.0 / 6.77 MB.
- Docs mix `Cmd/` and `DoT/`; LCM_AI Architecture names `AGENTS.md` and `LcmDesktopDaemon.ps1`.
- Elevation mechanism named three ways in docs (see also F-23).
- LCM_AI Requirements: `CR-yyyyMMdd_HHmmss.md` in `Docs/Methods/Proposals/` vs actual `CRP-nnn` bundles.
- Precedence (LCM-REQ-002) ranks repository-local executable behavior above the rules.
- CRP-326 bundle still on disk although `Status: Pushed` (RULE-LCM-020.3 purge).
- CRP-326 `Specification.md`: LF line endings.
