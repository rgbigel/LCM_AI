# Workspace Active Context & LCM Operational Manifest

**Last Updated:** 2026-12-29 18:56:17
**Workspace Root:** `Git_Repositories`  
**Governance Framework:** Lifecycle Model (LCM V10.8, `.agents/version.json`)  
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

    WAI -->|"LCM Release Baseline (V10.8)"| WI
    WAI -->|"Links & Scaffolds"| REPOS
    SM -->|"Exported Atoms (Logging, VolumeAtoms, BcdAtoms)"| REPOS
    WI -->|"Audits, CM Ledgers & CR Indexing"| REPOS & WAI & SM

```

1. **[LCM_AI](../README.md) (Governance & Methodology Baseline Authority):**
   * Releases and maintains the authoritative LCM standard (currently `V10.8`, `.agents/version.json`).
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

Checked 2026-12-15 00:00:00 by Claude against code and data (operator: "check (not only assume) which October remarks are settled and close them"). The original wording of the closed remarks is in git history of this file (before 2026-12-15 00:00:00).

### Open

1. **BCR for the root repository** (2026-10-20 00:00:00 item 3): still open. `Invoke-ProposalAction.ps1 bcr -ReviewObligationId` passes the obligation repository to `Invoke-MacriumBcrReview.ps1`, which joins it below the workspace root and throws for `Git_Repositories` (no `Git_Repositories\Git_Repositories\.git`); `proposals.db` holds 4 root obligations. Suggestion: treat the repository name `Git_Repositories` as the workspace root in that one join (BCR compares the whole workspace anyway; the name only selects the base commit). Ride with the next item that touches BCR.
2. **Date-only doc headers** (2026-10-13 00:00:00): 31 governed `*.md` files in the five LCM repositories carry `Date: YYYY-MM-DD` without time (RULE-DOC-010 wants seconds), e.g. `LCM_AI/README.md`, `LCM_AI/docs/LCM_Subsystem_Architecture.md`. Suggestion: a one-time alignment that rides with the next documentation commit (version alignment class, no ticket, RULE-REV-007 (4)).
3. **`LCM_AI/docs/LCM_Subsystem_Architecture.md`** (2026-10-13 00:00:00): operator 2026-12-15: still unfinished (planned architecture, `Status: Draft`), contradictions with the implementation removed (tool catalog, GoodNight checkpoint commits, whitelist closed as original design, section 7 = CRP-405 version model, proposals.db, section 9 obsolete plans). Open: the remaining planned parts until the operator accepts the document.
4. **Operator checks** (2026-10-13 00:00:00), not decidable from disk: RULE-EFF-007 search dispatch review; does Copilot follow the `.agents` rules (root `AGENTS.md` exists, no `copilot-instructions.md`); ShowTools / ShowCM under Copilot and Antigravity (live test).
5. **Pre-review goal check** (2026-10-13 00:00:00): covered by rule (Gate 0 exit criteria RULE-GOAL-002, AR-A RULE-DEC-003, live testability advice); no mechanical check of exit criteria before BCR exists. Open as an idea.
6. **`LCM_Inventory/data` content** (2026-10-13 00:00:00): BCR filtering is settled (RULE-LCM-004: `data/` exempt, peek only). Sizes 2026-12-15: artifacts 36.1 MB (32 files, incl. `CM_CONTROL_HUB.html` 4.8 MB), archives 19.0 MB (161), proposals 4.6 MB, dependencies 4.5 MB, tools 2.9 MB, logs 1.4 MB (664), reviews 0.2 MB (316), tokens 128 files. Open: what in `archives/` and `artifacts/` can go.
7. **Vocabulary "commit" versus "accept"** (2026-12-15 00:00:00): "commit" = only the Git action (checkpoint of the disk state, no acceptance implied); "accept" = the operator accepts the review, which fulfils the precondition for the review-acceptance commit (`COMPLETE`). "publish" = push, where the LCM rules are checked completely; those checks are not required for a commit (operator 2026-12-15 00:00:00). Accept also requires the rule checks and correct documentation; the documentation is updated before the review starts (BCR), since a review of incorrect documentation makes no sense; publish checks again in full. Applied by memory for now; rule wording later (RULE-REV-001, RULE-LCM-016, macro-definitions `COMPLETE` / `PUBLISH`, RULE-DEC-005).

### Closed 2026-12-15 00:00:00 (evidence)

- 2026-10-20 00:00:00 item 1 (data/ paths not committable through RR): `apps.json` retired (CRP-398) and its deletion committed (`LCM_Inventory` a162a1e); `adminmode.json` is git-ignored; administrative data rides with every commit (BUG-395); `-StagedOnly` retired (CRP-406). What remains (the hook still needs `--no-verify` for checkpoint commits) is CRP-406 revision 1.
- 2026-10-20 00:00:00 item 2 (conflicting commit routes): operator 2026-12-15 00:00:00, a commit is a checkpoint, not a review statement; rule corrections in CRP-406 revision 1.
- 2026-10-20 00:00:00 item 4 (obligation ledger shape): obligations are the `proposals.db` tables `review_obligations` / `review_obligation_reasons`.
- 2026-10-20 00:00:00 item 5 (lifecycle versus commit): same principle as item 2; CRP-298 is pushed.
- 2026-10-20 00:00:00 item 7 (GoodNight snapshot sync): `Update-Gemini.ps1` falls back to `LCM_Tools/tools/Sync-LCMResearchSnapshot.ps1`; the mirror `D:\GDrive\LCM` was written at the last GoodNight (2026-12-14 19:37:00). Suggestion: resolve the script through `tools.db` (catalog entry exists) instead of two hard-coded places, and delete the deprecated stub `LCM_Inventory/tools/Export-LcmKnowledgeBase.ps1`.
- 2026-10-13 00:00:00 scratch staging side in BCR: replaced by the mounted Macrium image against the live tree (RULE-REV-008 / RULE-REV-014).
- 2026-10-13 00:00:00 `.lcm_review.json` line breaks: generated files are multi-line.
- 2026-10-13 00:00:00 `ACTIVE_CONTEXT.md` Last Updated with time: done.
- 2026-10-13 00:00:00 `data/logs/lcm-internal` growth: holds 1 file.
- 2026-10-13 00:00:00 one-day cycle for `reviews/*.json`: not needed, 316 files, 0.2 MB.
- 2026-10-13 00:00:00 `CM_CONTROL_HUB.html` size / data into a DB: carried by CRP-382 (live data for standard displays from SQLite views, in_progress).
- 2026-10-13 00:00:00 Silent-Audit-Diagnostics: no file, tool or content by that name exists in the workspace (search 2026-12-15 00:00:00).
- 2026-10-13 00:00:00 HaSSD06 duplicate viewer: done (marked DONE then).

---
<!-- SESSION_SNAPSHOT:BEGIN (generated by Save-AllSessionMemory.ps1; do not edit) -->
## Session Snapshot

Saved: 2026-12-29 18:56:17

| Repository | Branch | HEAD | State |
|---|---|---|---|
| Git_Repositories | main | f1dc86d | committed, unpublished: 2 |
| AuthorizeMasterUser | main | e8c3702 | committed, unpublished: 1 |
| BackgroundModifier | main | e594ada | committed, unpublished: 1 |
| BGMSAMVInv | main | b94b4b3 | committed, unpublished: 1 |
| BootEntryManager | main | 296401c | committed, unpublished: 1 |
| General_Tools | main | 174e109 | committed, unpublished: 4 |
| HaSSD06 | main | c4674e9 | committed, unpublished: 1 |
| HaSSD06_Inventory | main | 8a218a4 | committed, unpublished: 1 |
| InstallFonts | main | 4dfb176 | published |
| LCM_AI | main | ed0f2c5 | committed, unpublished: 7 |
| LCM_Inventory | main | 129f75c1 | committed, unpublished: 16 |
| LCM_Shared | main | 19486c8 | committed, unpublished: 3 |
| LCM_Supervision | main | 41c40fb | committed, unpublished: 2 |
| LCM_Supervision_Inventory | main | 49abab5 | committed, unpublished: 2 |
| MacriumTemplateUpdater | main | 1297562 | published |
| MSG_file_conversion | main | 9cf23c7 | published |
| NextBootTray | main | a50d19e | published |
| OneDriveMaintenance | main | eae4f2f | committed, unpublished: 1 |
| OutlookVBAConversion | main | 43222fc | committed, unpublished: 1 |
| ReEnableRadeonRx580 | main | 146561b | published |
| Rename_ByContent | main | 2ab7944 | committed, unpublished: 1 |
| RollingCalendar | main | b173911 | committed, unpublished: 1 |
| SystemConfiguration | main | e4730f0 | committed, unpublished: 2 |
| TimeStamper | main | 58a8b53 | published |
| VolumeInventory | main | 34a2284 | committed, unpublished: 1 |
<!-- SESSION_SNAPSHOT:END -->
