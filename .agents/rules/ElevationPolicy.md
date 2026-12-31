---
name: ElevationPolicy
description: Elevation declaration, self-elevation, admin tool routing.
globs: "*"
---
# File: ElevationPolicy.md

Module: ElevationPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/ElevationPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 11.0.0  
Status: Authoritative  
Date: 2026-12-31 20:10:19

---
- **RULE-ELEV-001** [check: CheckElevation] Repository elevation is declared by an `Elevation: Administrator` or `Elevation: User` line in the repository's root `AGENTS.md` (or top-level manifest; absent = `User`); `Invoke-LCM_Audit.ps1` / `Create-LCM_Baseline.ps1` aggregate it into `LCM_Inventory/data/inventory.json` (`ElevationRequired`, `MinimumPrivilege`, `ElevationReason`). Tool-level elevation: `tools.admin` in `data/tools/tools.db` is yes (1) or no (0); yes = the tool is eligible for elevation and never elevates by itself, elevation happens only when the user is an administrator. Every eligible tool has a list of the elevated actions it may call (table `tool_atom_permissions`); an elevated call is granted only when the tool is yes, the action is in its list and the user is an administrator. The tool is the catalogued caller on the process chain, else the action itself. New tools start as no. `CheckElevation` (`Test-LcmElevationConsistency.py`) checks the sources against these lists on operator request or after a change of the elevation rules, never as part of a runtime procedure. Non-elevated: `false`, `"User"`, `"Standard user execution"`. One exception (CRP-511): an `-elevated` request without permission may be granted for one run by the administrator at the screen (DO dialog, then the Windows elevation prompt). For a catalogued script the operator may keep the permission for this file content; known agents need activation by the operator to open the dialog or use permissions; only the script a command really runs is elevated (CRP-511).
- **RULE-ELEV-002** [check: self-elevation] Self-elevation in `src/`/`Source/` MUST detect non-interactive environments, offer `-NoElevation`/`-ForceInProcess`, and never block CI/IDE/background runners on UAC.
- **RULE-ELEV-003** [enforced: DO daemon; AGENTS.md audit] Privileged commands (`bcdedit`, `fltmc`, `fsutil`, `Get-Partition`, `DiskPart`, `Add-BitLockerKeyProtector`, `Verb RunAs`) require `Elevation: Administrator` in the repository's `AGENTS.md` (reflected as `ElevationRequired: true` in `inventory.json`, `tools.admin: 1` and the permitted actions per tool); `Assert-RepoElevationConsistency` validates code against `AGENTS.md` and fails on undeclared privileged code.
- **RULE-ELEV-004** [unchecked: runtime state] Repos with `ElevationRequired: true` in `inventory.json` provide `tools/Invoke-ElevatedTest.ps1` (in-process when elevated, else elevated worker writing `out/test_results.json`); gates certify from that evidence.
- **RULE-ELEV-005** [judgement] Elevated consoles MUST stay open (`-NoExit` / `/k` / explicit prompt); the caller shows a pre-launch banner (timestamp, method, target and arguments, audit log path, window-mode notice); the worker prints a completion notice.
- **RULE-ELEV-006** [enforced: DO daemon] Never run an admin tool directly in an un-elevated or agent shell: look up `tools.admin` in `LCM_Inventory/data/tools/tools.db` (via `Show-ToolIntents.ps1`; JSON catalog transition fallback), check current elevation, run non-admin tools directly, route admin tools (`tools.admin` 1) via the DO gateway `LCM_Inventory\DoT\do.exe "<command>" -elevated -sync` (or `do.cmd`; daemon `127.0.0.1:9876/execute`, which grants only per RULE-ELEV-001 and answers `REFUSED` otherwise; if offline, direct elevated dispatch); elevated consoles keep `-NoExit`/`/k`. `Invoke-PrivilegedTool.ps1` and `Invoke-InteractiveDesktop.ps1` are retired.
- **RULE-ELEV-007** [check: CheckElevation] A caller depending on an admin tool MUST declare it in `-h` (`PREREQUISITES:` / `ADMIN DEPENDENCIES:`) and its header (`.DEPENDENCIES`), and remove both when the dependency goes away; a caller of an elevated action must itself be eligible and list it (RULE-ELEV-001).
