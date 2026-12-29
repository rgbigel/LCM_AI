# LCM_AI Lifecycle Model (LCM) Implementation & Tooling Mapping

ModulePath: docs/Implementation.md  
Authors: Rolf, LCM_AI Engine  
Version: 10.8.11
Status: Authoritative Implementation  
Date: 2026-12-26 14:00:15  

---

## 1. Directory Structure & Execution Topology

Under LCM 10.0.1, the governance and execution tooling is organized into functional categories across [`LCM_AI`](..) (Governance Authority & Baseline Source) and [`LCM_Inventory`](../../LCM_Inventory) (Configuration Management Engine).

At governed commit time, `Submit-ReviewResult.ps1` and `Test-ReviewCommitGate.ps1`
validate the Git index of every LCM core repository (`LCM_AI`, `LCM_Inventory`,
`LCM_Shared`, `LCM_Supervision`, `LCM_Supervision_Inventory`, `General_Tools`) with `LcmPackageVersion.psm1`
(CRP-405): every component metadata line must declare `M.m.p` with the LCM method
version `M.m` from `.agents/version.json` (now `10.8`); the patch digit is the
component's own. The scan excludes historical logs, proposals, retained analysis,
generated rule exports, data, scaffold templates, the authority file, the session
state `.agents/ACTIVE_SESSION.md` and top-level JSON format versions. Only metadata
fields within the first 30 lines participate; version mentions in prose are not
release metadata; a SemVer suffix (`10.8.0-DEPRECATED`) is accepted. A mismatch
blocks the commit and lists the components outside `M.m`; metadata must be
corrected before renewed review, never silently rewritten after acceptance.

### A. PowerShell CLI Tools

| Repository | Tool Path | Version | Purpose |
| :--- | :--- | :---: | :--- |
| **`LCM_AI`** | [`tools/Test-WorkspaceReadiness.ps1`](../../LCM_Inventory/tools/Test-WorkspaceReadiness.ps1) | `10.0.0` | Comprehensive readiness runner and quality gate validator for `LCM_AI`. *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM_AI`** | [`tools/Invoke-LCMOnboardRepo.ps1`](../../LCM_Inventory/tools/Invoke-LCMOnboardRepo.ps1) | `10.0.0` | 4-phase onboarding and update engine for onboarding target repositories into LCM. |
| **`LCM_Inventory`** | [`tools/Invoke-BeyondCompareReview.ps1`](../../LCM_Inventory/tools/Invoke-BeyondCompareReview.ps1) | `10.0.0` | Isolated visual comparison launcher comparing baseline commit snapshot against live repo. *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM_Inventory`** | [`tools/Submit-ReviewResult.ps1`](../../LCM_Inventory/tools/Submit-ReviewResult.ps1) | `10.0.0` | Interactive review outcome recorder (`Accepted`, `AcceptedWithEdits`, `Rejected`, `Deferred`). |
| **`LCM_Inventory`** | [`tools/Invoke-WorkspaceAudit.ps1`](../../LCM_Inventory/tools/Invoke-WorkspaceAudit.ps1) | `10.0.0` | Multi-repository CM audit scanner; generates inventory JSON and dashboard markdown. |
| **`LCM_Inventory`** | [`tools/Invoke-LCMUpdate.ps1`](../../LCM_Inventory/tools/Invoke-LCMUpdate.ps1) | `10.0.0` | Governed LCM update tool; enforces proposal-first dry-run before live execution. *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM_Inventory`** | [`tools/Find-ChangeRequest.ps1`](../../LCM_Inventory/tools/Find-ChangeRequest.ps1) | `10.0.0` | Query tool for searching Change Requests by text, repo, bundle, or status. |
| **`LCM_Inventory`** | [`tools/Create-WorkspaceBaseline.ps1`](../../LCM_Inventory/tools/Create-WorkspaceBaseline.ps1) | `10.0.0` | Snapshot tool capturing full workspace state into versioned JSON baselines. |
| **`LCM_Inventory`** | [`tools/Test-WorkspaceDrift.ps1`](../../LCM_Inventory/tools/Test-WorkspaceDrift.ps1) | `10.0.0` | Drift detection tool evaluating dirty copies, unpushed commits, and outdated LCM versions. *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM_Inventory`** | [`tools/Clear-BCReviewTemp.ps1`](../../LCM_Inventory/tools/Clear-BCReviewTemp.ps1) | `10.0.0` | User command to inspect, list, and purge Beyond Compare temp review directories (`%TEMP%\BC_Review`). |
| **`LCM_Inventory`** | [`tools/Sync-IgnoredRepositories.ps1`](../../LCM_Inventory/tools/Sync-IgnoredRepositories.ps1) | `10.0.0` | Reconciles `git.ignoredRepositories` in `.vscode/settings.json` against workspace non-git directories. |
| **`LCM Hub (tools/)`** | [`tools/Create-LcmTool.ps1`](../../LCM_Inventory/tools/Create-LcmTool.ps1) | `10.0.0` | Scaffolding engine creating standard `.ps1` tools, short names, and `LCM_Inventory/Cmd/` trampolines. |
| **`LCM Hub (tools/)`** | [`tools/LcmDesktopDaemon.ps1`](../../LCM_Inventory/tools/LcmDesktopDaemon.ps1) | `10.0.0` | Lightweight high-performance Session 1 REST bridge daemon for cross-session GUI dispatch. |
| **`LCM Hub (tools/)`** | [`tools/Show-LcmDaemon.ps1`](../../LCM_Inventory/tools/Show-LcmDaemon.ps1) | `10.0.0` | Real-time telemetry probe, live status monitor, read-only log viewer, and cleanup manager. |
| **`LCM Hub (tools/)`** | [`tools/Show-Tools.ps1`](../../LCM_Inventory/tools/Show-Tools.ps1) | `10.0.0` | Interactive LCM Tool Explorer dashboard runner with ShortName default view. |
| **`LCM Hub (tools/)`** | [`tools/Update-ToolCatalog.ps1`](../../LCM_Inventory/tools/Update-ToolCatalog.ps1) | `10.0.0` | Tool catalog sync engine parsing AST dependencies, taxonomy short names, and `LCM_Inventory/Cmd/` trampolines. |

---

### B. Beyond Compare Review Architecture & Session Metadata

Each review session launched via `Invoke-BeyondCompareReview.ps1` produces an isolated, read-only baseline export in `%TEMP%\BC_Review\<RepoName>-<SHA>\` with a session metadata token (`.lcm_review.json`): *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)*

```json
{
  "RepositoryName": "LCM_AI",
  "RepositoryPath": "LCM_AI",
  "BaseCommit": "3ae7621",
  "CommitMessage": "feat(docs): implement CR-2026-014 tripartite templates...",
  "CommitDate": "2026-08-20T19:00:00+02:00",
  "SessionStartedAt": "2026-08-20T22:12:00+02:00"
}
```

* **Session Folder Deletion as User Consent**: Deletion of `%TEMP%\BC_Review\<RepoName>-<SHA>\` by the operator signals review completion and consent.
* **Right-Side Edit Detection**: Compares working tree status against pre-review state; if modified, classifies disposition as `AcceptedWithEdits` and runs `Test-WorkspaceReadiness.ps1` before committing. *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)*
* **Maintenance Purge**: `Clear-BCReviewTemp.ps1 -All` purges all temp session directories and is excluded from triggering review acceptance.

### C. Documentation and Operational Evidence

The authoritative methodology is maintained in `LCM_AI/docs/Architecture.md`,
`Requirements.md`, `Implementation.md`, and `LCM-Configuration-Management.md`.
Proposal bundles in `docs/Proposals/` and append-oriented CM records in
`LCM_Inventory/data/` and `LCM_Inventory/logs/` support incremental
delivery and auditability; they are not equivalent to permanent implementation
assets for BCompare review purposes.

At release closure, and no later than a major-version push, accepted delivery
knowledge is reconciled from proposal bundles and walkthroughs into the
authoritative methodology. Historical-log retention and cleanup remain
maintenance operations, not rewriting of operational evidence.

### C.1 Cohort Control-Hub Realization Contract (CRP-259)

The Control Hub/ledger integration must use a tagged Item target (`CRP` or
`COH`) before dispatching any row action. A COH record must contain
`coh_id: "COH-<prime>"`, one `head_id`, optional additional member identifiers,
open/closed status, and append-only records of validation, synchronization,
BCR, and per-member dispositions. Target resolution must reject ambiguity; it
must not use a repository, cached selection, or active cohort as a general
fallback. The only selector-free case is add-member to exactly one open COH.

Mutation-capable implementations must stage a complete prospective change,
validate identity/head/member integrity and the one-open limit, then persist
the result atomically. The open operation stages close-current/open-selected
together. Cohort AR dispatch first checks every member's required gate and
evidence; any failure returns the member-specific result without BCR or state
advance. Alignment results in one exact cohort BCR whose receipt includes all
member dispositions. UI result/audit payloads must expose resolution,
validation, synchronization/no-op, BCR, and refusal data. `DOIT` remains a
flow switch bounded by AR, not a review override.

---

### D. PowerShell Modules

| Repository | Module Path | Version | Exported Functions & Scope |
| :--- | :--- | :---: | :--- |
| **`LCM_AI`** | [`tools/Onboarding/LCMOnboarding.psm1`](../../LCM_Inventory/tools/Onboarding/LCMOnboarding.psm1) | `10.0.0` | `Test-LCMPreFlight`, `New-LCMGovernanceLinks`, `Expand-LCMTemplate`, `Test-LCMIntegrity`, `Invoke-LCMOnboardRepo` |
| **`LCM_AI`** | [`tools/QualityGates/WorkspaceQualityGates.psm1`](../../LCM_Inventory/tools/QualityGates/WorkspaceQualityGates.psm1) | `10.0.0` | `Test-WorkspaceQualityGates`, `Test-GovernanceRules`, `Test-DryRunEngine` |
| **`LCM_Inventory`** | [`modules/WorkspaceCM.psm1`](../../LCM_Inventory/modules/WorkspaceCM.psm1) | `10.0.0` | `Get-WorkspaceRoot`, `Get-WorkspaceAIState`, `Get-RepoCMState`, `Update-WorkspaceInventory`, `Test-WorkspaceDrift`, `Create-WorkspaceBaseline`, `Write-CMLog` *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM_Inventory`** | [`modules/ChangeRequestManager.psm1`](../../LCM_Inventory/modules/ChangeRequestManager.psm1) | `10.0.0` | `Sync-CRJunctions`, `Get-ChangeRequests`, `Find-ChangeRequest`, `New-ChangeRequest`, `Get-CRBundles`, `New-CRBundle`, `Add-CRToBundle`, `Export-ChangeRequestDashboard` |
| **`LCM Hub (tools/)`** | [`tools/modules/LcmDaemonCore.psm1`](../../LCM_Inventory/tools/modules/LcmDaemonCore.psm1) | `10.0.0` | Strongly-typed OOP domain model: `DaemonEnvironment`, `DaemonActionController`, DTO classes, and `Send-DaemonJsonResponse`. |
| **`LCM Hub (tools/)`** | [`tools/modules/LcmToolCatalog.psm1`](../../LCM_Inventory/tools/modules/LcmToolCatalog.psm1) | `10.0.0` | HTML compiler, catalog rendering engine, switched short-name table view, and 8-mode action dropdown router. |

---

## 2. Intended Control Hub Data World

This section describes the target data model for the Control Hub redesign. It
is an architectural implementation target, not a claim that the current tools
already provide these interfaces.

### A. Authority and Query Layers

NTFS files are the authoritative local data plane. Proposal bundles, ledgers,
receipts, manifests, JSON, XML, and local databases are read directly by tools.
The desktop daemon on port 9876 transports commands and events; it is not a
generic file-data transport.

`es.exe` is the primary discovery partner for tools. It locates system and
workspace files and indexed text using Everything query syntax. The LCM Query
Index is a structured projection for fast Control Hub queries; it relates
governed facts without replacing their authoritative source records. A future
local database is an appropriate implementation candidate for that projection.

```mermaid
flowchart TB
  Sources[NTFS source records] --> Discovery[es.exe discovery]
  Sources --> Projection[LCM Query Index]
  Discovery --> Tools[LCM tools]
  Projection --> Hub[Control Hub]
  Contracts[Tool and message contracts] --> Projection
  Hub --> Commands[Commands and events]
  Commands --> Daemon[Desktop daemon when required]
```

### B. Index Projections

| Projection | Purpose |
| :--- | :--- |
| `ProposalIndexEntry` | Proposal identity, scope, visible status, hold reason, current run, and bundle location. |
| `RepositoryIndexEntry` | Repository location, branch, pushed SHA, working-tree summary, and LCM classification. |
| `ExecutionRunProjection` | Current internal phase, checkpoint, verification depth, baseline SHA, and outcome. |
| `ArtifactLocator` | Typed pointer to specifications, plans, manifests, verification, review, commit, and publication evidence. |
| `ActionProjection` | Valid actions, blocking conditions, and next required evidence for a proposal or selected cohort. |

### C. Contracts and Interfaces

The index also catalogs tool interfaces so sequential tools can discover the
objects and messages they may produce or consume. A JSON file is one possible
serialization of an interface; it is not the interface definition by itself.

| Contract | Required index relationship |
| :--- | :--- |
| `ToolContractIndexEntry` | Tool identity, version, input/output interfaces, supported transports, source path, and source hash. |
| `InterfaceContract` | Interface identity, version, shape, required fields, producers, consumers, authoritative path, and schema hash. |
| `MessageContract` | Parameter, file, or daemon-event transport with request/response interfaces, correlation, and failure behavior. |
| `WorkflowContract` | Ordered tools, preconditions, input interfaces, produced artifacts, and postconditions. |

The Control Hub consumes visible status and action projections. It does not
derive lifecycle meaning from an unstructured content search at render time.
IDE services may enrich a source location with symbols, references, or
diagnostics, but remain optional semantic providers rather than lifecycle
authority.

### D. Proposed Control Hub and Review Contracts

The proposed Control Hub presentation separates `Status`, `Plan State`, and
`Progress Status`. It renders numeric priority $0$ through $10$, the active
busy phase, a recoverable failure indicator, and the effective execution
switches. Numeric priority determines cohort order; technical sequencing is
advisory within equal-priority cohorts. The recorded switch set includes
verification depth, testing mode, review granularity, BCR display scope, trace
mode, and logging mode.

`Review Decision` is the proposed review checkpoint. The visible `Publish`
action maps to the compatible `PUSH` command. An accepted decision appends an
immutable CRP-specific snapshot with parent baseline or snapshot, accepted
scope, source review session, disposition, timestamp, and content manifest.
Snapshots are BCompare left-side candidates only; selecting one never changes
the live right-hand tree. Before a local commit, the final review compares the
pushed baseline with the final live tree.

### E. Proposed Cleanup and Query Scenarios

The proposed post-commit cleanup accepts an explicit repository and CRP or BUG
identifier, previews the owned dynamic BCR session, cache, and link
artifacts, then removes only those artifacts after the local commit is recorded.
Its structured result records failure without changing the commit or publication
outcome.

A proposed `QueryScenarioContract` supplies scenario inputs, expected
artifacts, preferred and fallback providers, provider-selection evidence,
fallback reason, provenance, and result shape. Eligible scenarios use `es.exe`
first and fall back to `rg` when availability, content coverage, or query
semantics require it. These contracts belong in the LCM Query Index projection;
they do not replace authoritative NTFS reads or imply deployed adapters.

---

## 3. Setup Python for Google Antigravity

Google Antigravity provides agentic AI pair programming capabilities. The Python virtual environment lives physically in `LCM_AI/.venv` (git-ignored); the workspace root `.venv` is a relative directory symlink to it (BUG-407), so `.venv\Scripts\python.exe` below the workspace root stays the interpreter path (BUG-404). The workspace IDE settings follow the same pattern: `LCM_AI/.vscode/` (`settings.json`, `tasks.json`, tracked by LCM_AI) is served at the root through the link `.vscode` (relative symlink); only the workspace root is a VS Code workspace folder, so `${workspaceFolder}` in the tasks is the workspace root. In-root paths in `.vscode` are relative (CRP-406, CRP-371): `settings.json` uses `${workspaceFolder}`, and the tasks name LCM tools only - `.vscode/Invoke-LcmTask.ps1` finds the git root at run time (nearest folder upwards holding `LCM_Inventory`) and runs `LCM_Inventory/tools/<Tool>.ps1` or a repository's `tools/Test-RepoReadiness.ps1`, so a moved or mounted git root needs no text change in `.vscode`. A new setup creates the environment in `LCM_AI` and links it with `New-Item -ItemType SymbolicLink -Path .venv -Target LCM_AI\.venv` (relative target).

### Setup Instructions

1. **Prerequisites**:
   * Python 3.10+ installed on Windows (available in `PATH`).

2. **Initialize Virtual Environment**:
   ```powershell
   pwsh -Command "
   cd Git_Repositories
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   python -m pip install --upgrade pip
   "
   ```

3. **Install Antigravity SDK & Dependencies**:
   ```powershell
   pwsh -Command "
   .\.venv\Scripts\Activate.ps1
   pip install google-antigravity
   "
   ```

4. **Verify Installation**:
   ```powershell
   pwsh -Command "
   .\.venv\Scripts\Activate.ps1
   agy --version
   "
   ```

---

## 4. Data Schemas & Configurations

### A. Repository-Local Configuration (`LCM_Inventory/config.json`)
Instantiated in each governed repository during Phase 3 of onboarding:
```json
{
  "meta": {
    "module": "config.json",
    "version": "10.2.0",
    "config_type": "lcm-target-repository-config"
  },
  "repository": {
    "name": "VolumeInventory",
    "primary_language": "PowerShell",
    "module_root": "src",
    "onboarded_at": "2026-08-15T23:11:48+02:00"
  },
  "governance": {
    "lcm_version": "10.0.0",
    "workspace_authority": "LCM_AI",
    "immutable_links": {
      "junctions": [
        ".agents/rules/core",
        ".agents/rules/core"
      ],
      "hardlinks": [
        "AGENTS.md",
        "GEMINI.md",
        ".copilot/instructions.md"
      ]
    }
  }
}
```

### B. Machine-Readable Inventory (`LCM_Inventory/data/inventory.json`)
Generated automatically by `Update-WorkspaceInventory` during full scans.

### C. Change Request Test Bundles (`LCM_Inventory/data/bundles/`)
Groups related CRs into single test sequence milestones (e.g., `BUNDLE-2026-01.json` for LCM 10.0.0 Baseline, `BUNDLE-2026-02.json` for CM Initialization).

---

## 5. Requirement Traceability Matrix

| Requirement ID | Requirement Name | Implemented By Control / Tool | Status |
| :--- | :--- | :--- | :---: |
| **`LCM-REQ-SYS-001`** | Authoritative PowerShell Runtime | `pwsh.exe 7.0+` enforced in all `.ps1`/`.psm1` headers & execution policies | **Active** |
| **`LCM-REQ-SYS-002`** | Git Version Control | `Get-RepoCMState` Git inspection; Pre-LCM baseline commit phase | **Active** |
| **`LCM-REQ-SYS-003`** | NTFS Filesystem & Links | `New-LCMGovernanceLinks` (relative directory symlinks & hardlinks) | **Active** |
| **`LCM-REQ-SYS-004`** | Python for Antigravity | `.venv` (`google-antigravity`, `agy`) | **Active** |
| **`LCM-REQ-001`** | Canonical Authority Root | `LCM_AI` authority defined; `.agents` links (relative symlinks) | **Active** |
| **`LCM-REQ-002`** | Precedence Hierarchy | `Workspace-Rules.md` & `LanguagePolicy.md` invariants | **Active** |
| **`LCM-REQ-004`** | Repository Local Overrides | `LCM_Inventory/overrides.json` parsed by `Expand-LCMTemplate` & `Test-RepoReadiness` | **Active** |
| **`LCM-REQ-010`** | Explicit Classification | `Get-RepoCMState` classification in `WorkspaceCM.psm1` | **Active** *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM-REQ-011`** | Guarded State Transitions | `Invoke-LCMUpdate.ps1` default proposal mode with dry-run preview | **Active** *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM-REQ-021`** | 1-File-Per-CR Standard | `New-ChangeRequest` single-file generation (`Docs/Methods/Proposals/`) | **Active** |
| **`LCM-REQ-022`** | LCM Timestamp Naming | `CR-yyyyMMdd_HHmmss.md` format in `ChangeRequestManager.psm1` | **Active** |
| **`LCM-REQ-023`** | Change Request Bundles | `data/bundles/*.json` batch test suites | **Active** |
| **`LCM-REQ-030`** | Self-Readiness Quality Gate | `Test-WorkspaceReadiness.ps1` in `LCM_AI` | **Active** *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |
| **`LCM-REQ-032`** | Drift Evaluation | `Test-WorkspaceDrift.ps1` in `LCM_Inventory` | **Active** *(⚠ **REVIEW** current behaviour, under review, CRP-473: not present)* |

---

## 6. Design Choices & Implementation Rationale

| Design Choice | Approach Selected | Alternative Considered | Rationale & Trade-Off Analysis |
| :--- | :--- | :--- | :--- |
| **Defect Intake Gate** | **Mandatory `OPEN` State on `BUG:` / `CRP:` Designators (`RULE-LCM-015`)** | Immediate analysis, plan generation, or immediate code modification | Operator bug enumerations are reports, not work orders. Immediate execution causes credit exhaustion, premature code mutations, and unapproved refactorings. Mandating `OPEN` state ensures complete intake and explicit operator control. |
| **Activation Trigger Scope** | **Directional `PROCEED ALL` (strictly applies ABOVE keyword) (`RULE-LCM-016`)** | Global `PROCEED ALL` applying to all items in prompt or active session | Operators often provide subsequent notes, deferred items, or caveats below `PROCEED ALL`. Restricting `PROCEED ALL` strictly to items listed *above* the marker guarantees no unintended downstream items are executed. |
| **Single-Item Activation** | **`PROCEED <Item/ID>` (`RULE-LCM-016`)** | Automatic batch cascading | Authorizing single items allows tight, discrete step-by-step verification without consuming full session quota across unreviewed items. |
| **Runtime Bug Remediations** | **Autonomous Exception strictly for Critical System/Transport Issues (`RULE-LCM-017`)** | Universal strict stop on all errors, OR uncontrolled autonomous patching | A hard stop on every transient local connection blip (e.g. REST daemon Port 9876 drop) freezes automation unnecessarily. Restricting autonomous proceed strictly to critical system/transport issues avoids deadlock while preventing runaway code rewrites. |
| **Runaway Loop Protection** | **Hard 2-Attempt Loop Breaker (`RULE-LCM-017`)** | Unlimited retry attempts, or heuristic retry counts | If a runtime defect cannot be resolved in 2 attempts, the failure is structural or environmental. Halting immediately and marking the item `blocked`/`open` stops token exhaustion and prevents catastrophic file thrashing. |
| **Batch Size Execution Guard** | **Discrete Batch Granularity (`RULE-LCM-018`)** | Monolithic multi-proposal execution | Monolithic execution of large defect lists risks mid-flight credit/token exhaustion, leaving repositories in an uncommitted, dirty, broken state. Discrete batches ensure each accepted change is safely verified and committed. |

<!-- FixDocumentation: CRP-196 Implementation -->
### 2.1 Scoped Documentation Reconciliation

`LCM_Inventory/tools/Fix-Documentation.ps1` reads declared CRP/BUG
payloads, writes a dry-run manifest or an applied receipt under the
repository-scoped temporary log root, and dispatches BCompare per changed
repository. `LCM_Inventory/Cmd/FixDocumentation.cmd` exposes the bare-word command.
<!-- /FixDocumentation -->

## Tools (BUG-403, 2026-12-12 00:00:00)

| Component | What it does |
|:---|:---|
| `.githooks/lcm-preflight.ps1` | Standard pre-push preflight of every governed repository (one physical hook set in `LCM_AI/.githooks`, reached through links, BUG-395; relative symlinks since BUG-407): PowerShell parse and Pester v5 syntax check over the tracked files of the repository being pushed; a failure blocks the push. |

---

## Code Of This Repository (CRP-425)

> ⚠ **REVIEW:** entries of this section were taken from file headers, file names and code tables and were not compared with what the code does. Rows marked ⚠ are doubtful: no caller found, no or a cut description, a retired name, or a route that only answers "not implemented".

`LCM_AI` holds rules, documents and little code. Nearly all code files below it (3 122) are third-party packages of
the virtual environment `.venv/`, not part of the product (list: LCM_Inventory `data/analysis/CRP-425/LcmAi-CodeFiles.md`). The version authority is
`.agents/version.json`; the rule tooling (drift check, lifecycle tables, line-ending repair) is in
`LCM_Inventory/tools`.

| Unit | Purpose (from the file header) | Referenced by |
|:---|:---|:---|
| ⚠ `.claude/hooks/invoke_claude_eol_hook.py` | Claude Code PostToolUse hook (Write\|Edit): applies the LCM line-ending policy to the file just written. | no code caller found |
| ⚠ `.claude/hooks/invoke_claude_session_title_hook.py` | SessionStart hook; names a newly started Claude Code session after its start timestamp. | no code caller found |
| ⚠ `.claude/tools/ConvertTo-LcmTranscript.ps1` | Converts a Claude Code session transcript into the normalized event JSONL read by Invoke-FailureModeAnalysis.ps1. | no code caller found |
| `.githooks/lcm-preflight.ps1` | LCM standard pre-push preflight: PowerShell parse and Pester v5 syntax over the tracked files of one repository. | `lcm_junction_guard.py` |
| ⚠ `.vscode/Invoke-LcmTask.ps1` | Runs an LCM tool for a VS Code task; the one place where .vscode tasks resolve the git root and LCM_Inventory. | no code caller found |

Template folders: `templates`.

## Workspace switch tool (CRP-253)

`tools/lcm_workspace_switch.py [--dry-run] [-h]`: VS Code keys chat history and window state by the workspace file location. The tool carries that storage from `<drive>:/VSCode-Workspaces/<name>.code-workspace` to the copy in the `Git_Repositories` root. It refuses a VS Code terminal, waits until VS Code is closed, keeps the originals unchanged and does not repeat a switch already done (marker file in the storage folder, or the log of an earlier run). Log: `LCM_Inventory/data/logs/lcm/lcm_workspace_switch-<time>.log`.
