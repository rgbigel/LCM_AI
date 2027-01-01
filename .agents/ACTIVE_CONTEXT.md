# Workspace Active Context & LCM Operational Manifest

**Last Updated:** 2026-12-31 22:17:36
**Workspace Root:** `Git_Repositories`  
**Governance Framework:** Lifecycle Model (LCM V11.0, `.agents/version.json`)  
**Parent Workspace:** `D:\VSCode-Workspaces\Solution.code-workspace`

---

## 1. Core LCM Methodology Pillars

The workspace operates on a triadic governance and implementation structure:

```mermaid
graph TB
    subgraph SolutionWorkspace["Solution Workspace (Git_Repositories)"]
        WAI["LCM_AI<br/>(Authoritative LCM Workshop & Baselines)"]
        WI["LCM_Inventory<br/>(CM Engine, Auditing & Drift Detection)"]
        SM["LCM_Shared<br/>(Central Reusable PowerShell Atoms)"]
        REPOS["Candidate & Governed Repositories<br/>(VolumeInventory, BootEntryManager, etc.)"]
    end

    WAI -->|"LCM Release Baseline (V11.0)"| WI
    WAI -->|"Links & Scaffolds"| REPOS
    SM -->|"Exported Atoms (Logging, VolumeAtoms, BcdAtoms)"| REPOS
    WI -->|"Audits, CM Ledgers & CR Indexing"| REPOS & WAI & SM

```

1. **[LCM_AI](../README.md) (Governance & Methodology Baseline Authority):**
   * Releases and maintains the authoritative LCM standard (currently `V11.0`, `.agents/version.json`).
   * Owns repository templates (`templates/repo-scaffold/`), onboarding engines (`Invoke-LCMOnboardRepo.ps1`), and quality gates (`WorkspaceQualityGates.psm1`, `Test-WorkspaceReadiness.ps1`).
   * Projects governance via directory links into onboarded repositories.

2. **[LCM_Inventory](../../LCM_Inventory/README.md) (Configuration Management & Auditing):**
   * Tracks lifecycle state across all 33+ directories under `Git_Repositories\`.
   * Classifies directories: `active-design-workshop`, `lcm-governed`, `standard-git`, `non-git`, `legacy-retired`, `parent-infra`.
   * Manages append-only CM audit trail (`logs/cm_activity.log`), baseline snapshots (`data/baselines/`), and global Change Request (CR) indexes.

3. **[LCM_Shared](../../LCM_Shared/README.md) (Central Reusable PowerShell Atoms):**
   * Decoupled library of reusable functional modules:
     * `Logging.psm1`: Structured session logging and transcript capture.
     * `VolumeAtoms.psm1`: Low-level volume, serial, `fltmc`, and EFI System Partition resolution.
     * `BcdAtoms.psm1`: Boot Configuration Data parser and dual-format backup generator.
     * `PrivatePaths.psm1` & `TranscriptTools.psm1`: Path resolution and transcript tools.

---

## 2. Environment & Tooling Invariants

* **Tooling Authority Root:** `D:\Tools\`
* **Python Runtime:** Python 3.14 Base at `D:\Tools\Python314\python.exe` and Shared Virtualenv at `.venv\Scripts\python.exe` (with `google-antigravity` SDK).
* **PowerShell Runtime:** PowerShell 7 (`pwsh.exe` 7.0+) at `D:\Tools\PowerShell\7\pwsh.exe`.
* **Visual Differential Review:** Beyond Compare 5 at `D:\Tools\Beyond Compare 5\BCompare.exe` via `BCR.cmd` / `Invoke-MacriumBcrReview.ps1` / `Submit-ReviewResult.ps1` (`RR.ps1`).
* **Fast Search & Content Indexing:** `Everything.exe` and `es.exe` (v1.5.0.1418b (x64)+) at `D:\Tools\Everything 1.5a\`.
  * Index Database: `A:\EverythingIndex\Everything.db` (Indexed roots: `Git_Repositories\**`, `D:\Tools\**`, `D:\OneDrive\Documents\**`).
  * IPC Communication: `\\.\pipe\Everything IPC`.
* **Permanent Memory Architecture:** LCM durable memory is formally anchored across reboots in:
  1. `.agents/ACTIVE_CONTEXT.md` (Workspace state and active work streams)
  2. `.copilot/CopilotTools.md` (Tool paths and indexer specifications)
  3. `.agents/rules/` (Authoritative invariant rules)
  4. [`.agents/LEARNED_ADVICE.md`](./LEARNED_ADVICE.md) (Learned advice from operator and AIs; accepted entries are binding, `/learn` adds candidates; read at session start together with this file)
* **IDE Settings ([.vscode/settings.json](../.vscode/settings.json)):**
  * `antigravity.toolExecutionPolicy`: `always-proceed`
  * `antigravity.fileAccessPolicy`: `allow`
  * `antigravity.terminalExecutionPolicy`: `always-proceed`
  * `antigravity.autoExecuteCommands`: `true`
  * `files.eol`: `\n` (LF; `*.cmd`/`*.bat` keep CRLF; canonical since BUG-365, CRP-332 Option B done)
  * `files.encoding`: `utf8` (without BOM)
  * `git.ignoredRepositories`: Includes all 10 non-git directories.


---

## 3. LCM Governance Rules & Exceptions

All rules in [.agents/rules/](rules) are authoritative:

1. **[ReviewCommitGovernancePolicy.md](rules/ReviewCommitGovernancePolicy.md):**
   * `RULE-REV-001`: Commits require prior validated review disposition (`completed` / `completed_with_edits`).
   * `RULE-REV-004`: Review-gating takes strict precedence over general permissions.
   * **Exemption:** `HaSSD06` workspace is **exempt** from mandatory review-gating.
2. **[MethodEfficiencyPolicy.md](rules/MethodEfficiencyPolicy.md):**
   * `RULE-EFF-001`: Mechanical telemetry, baseline snapshots, and logs are automatically accepted without review gates.
   * `RULE-EFF-002`: Zero-test cascade on log/evidence mutations.
   * `RULE-EFF-004`: Direct execution only under `DOIT`, up to AR-BC (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`), never past it; outside `DOIT` the Gate 0 / CDR pauses stay binding.
3. **[ElevationPolicy.md](rules/ElevationPolicy.md):**
   * `RULE-ELEV-001` through `RULE-ELEV-003`: Explicit `ElevationRequired` declared in `AGENTS.md` and audited in `LCM_Inventory/data/inventory.json`; `-NoElevation` support for automated runners.
4. **[LanguagePolicy.md](rules/LanguagePolicy.md):**
   * English required across code, comments, and docs (`RULE-LANG-001` - `RULE-LANG-005`).
5. **[RepositoryContextPolicy.md](rules/RepositoryContextPolicy.md):**
   * `RULE-CTX-001`: Active document / path scope resolution.
   * `RULE-CTX-002`: Fast-tier ingestion (`data/inventory.json`, `README.md`, proposals) with unonboarded candidate fallback.
   * `RULE-CTX-003`: Zero redundant scan invariant.
   * `RULE-CTX-004`: Continuous methodology triad awareness.
   * `RULE-CTX-005`: Learned advice; read `ACTIVE_CONTEXT.md` and `LEARNED_ADVICE.md` at session start, accepted entries are binding, `/learn` adds candidates, accepted by the contributing host; learned advice never blocks a push (BUG-383).
   * `RULE-CTX-006`: GoodMorning session start, run by the operator or on operator instruction by an AI host (CRP-350); the AI changes only what RULE-LCM-030 (5) allows and reports attention items across all registered hosts.

---

## 4. Active Work Streams & Task State

### Stream A: Home Assistant / Tuya $\rightarrow$ IKEA Migration ([HaSSD06](../../HaSSD06))
* **Goal:** Migrate 11 Tuya WLAN smart plugs to IKEA Zigbee (INSPELNING / TRETAKT) on Zigbee2MQTT (Sonoff MG24 Dongle, Channel 25).
* **Key Artifacts:**
  * Mapping matrix: [tuya_ikea_mapping_matrix.csv](../../HaSSD06/docs/Migration/tuya_ikea_mapping_matrix.csv)
  * Checklist: [MIGRATION_CHECKLIST.md](../../HaSSD06/docs/Migration/MIGRATION_CHECKLIST.md)
  * MCP Server: `homeassistant-readonly` (`http://192.168.10.6:8123`)

### Stream B: Workspace AI & Antigravity Setup
* Shared `.venv` installed and verified (Python 3.14 + `google-antigravity` SDK).
* Antigravity settings configured to `always-proceed` + `allow` across all `.vscode/settings.json`.
* Rule `RULE-EFF-004` (direct execution under `DOIT` up to AR-BC / BCR) active and enforced.

### Stream C: CI Stabilization & Pester v5 Modernization
* **Completed Repositories:**
  * `VolumeInventory`: Pester v5 tests verified, pre-push hook active (`1a252c5`).
  * `BootEntryManager`: Modernized assertions to Pester v5, pre-push hook active, reviewed & pushed (`031caa2`).
  * `LCM_Shared`: Modernized assertions to Pester v5, pre-push hook active, reviewed & pushed (`06c4c86`).
  * `LCM_AI`: Quality gate `Assert-PesterV5Syntax` and pre-push scaffold deployed, reviewed & pushed (`40e345b`).
  * `LCM_Inventory`: `Invoke-BeyondCompareReview.ps1` fixed (`HEAD` default, absolute paths, interactive desktop launcher `/it`), reviewed & pushed (`391fa4f`).
* **Session Snapshot:** The current state is the auto-generated `Session Snapshot` block at the end of this file (written by `Save-AllSessionMemory.ps1`, read by GoodMorning). Earlier hand-kept snapshots (`LCM_Inventory/docs/ACTIVE_SESSION_CONTEXT.md`, `LCM_Inventory/data/session_state/SESSION_SNAPSHOT_20260818.json`) are historical (2026-08/10) and not authoritative.

---

## Operator Remarks (open, for the next session)

None here; the open remarks are carried in CRP-524 (CRP-527).

---
<!-- SESSION_SNAPSHOT:BEGIN (generated by Save-AllSessionMemory.ps1; do not edit) -->
## Session Snapshot

Saved: 2026-12-31 22:17:36

| Repository | Branch | HEAD | State |
|---|---|---|---|
| Git_Repositories | main | afdfce9 | committed, unpublished: 2 |
| AuthorizeMasterUser | main | e8c3702 | published |
| BackgroundModifier | main | b8caa02 | committed, unpublished: 1 |
| BGMSAMVInv | main | b94b4b3 | published |
| BootEntryManager | main | 30e453c | committed, unpublished: 1 |
| General_Tools | main | 9d4a0da | committed, unpublished: 2 |
| HaSSD06 | main | aacbf68 | committed, unpublished: 2 |
| HaSSD06_Inventory | main | 4134a1f | committed, unpublished: 2 |
| InstallFonts | main | d6dc780 | committed, unpublished: 2 |
| LCM_AI | main | e3a9fc9 | committed, unpublished: 6 |
| LCM_Inventory | main | c80308c9 | committed, unpublished: 29 |
| LCM_Shared | main | 650fbbc | published |
| LCM_Supervision | main | 41c40fb | published |
| LCM_Supervision_Inventory | main | 49abab5 | published |
| MacriumTemplateUpdater | main | 7586fd2 | committed, unpublished: 1 |
| MSG_file_conversion | main | 7f0dea9 | committed, unpublished: 1 |
| NextBootTray | main | de51458 | committed, unpublished: 1 |
| OneDriveMaintenance | main | 190fdf7 | committed, unpublished: 2 |
| OutlookVBAConversion | main | 7c1cbbc | committed, unpublished: 4 |
| ReEnableRadeonRx580 | main | 6369494 | committed, unpublished: 1 |
| Rename_ByContent | main | 2ab7944 | published |
| RollingCalendar | main | 42e8156 | committed, unpublished: 2 |
| SystemConfiguration | main | f7305e0 | committed, unpublished: 3 |
| TimeStamper | main | df14a0b | committed, unpublished: 1 |
| VolumeInventory | main | c28b8cb | published |
<!-- SESSION_SNAPSHOT:END -->
