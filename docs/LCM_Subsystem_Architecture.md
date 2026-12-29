# LCM Subsystem Architecture - Boundaries & Governance

Module: LCM_AI/docs/LCM_Subsystem_Architecture.md
Purpose: Subsystem taxonomy, ownership boundaries, log routing and repository tracking for the current LCM workspace.
Path: LCM_AI/docs/LCM_Subsystem_Architecture.md
Authors: Rolf, LCM_AI Engine
Version: 11.0.0
Status: Draft (planned architecture, not yet accepted; contradictions with the implementation removed 2026-12-15 00:00:00)
Date: 2026-12-29 18:45:17
Supersedes: LCM_LCD_Subsystem_Architecture.md (retired two-folder design with `.lcm` / `.lcd`)

---

## 1. Summary

The workspace root `Git_Repositories\` is a container of independent Git repositories. Governance
lives in three of them; the rest are governed child repositories. There are no hidden subsystem
folders. The retired folders `.lcm` and `.lcd` must never exist (enforced by
`LCM_Inventory/config/structure.lock.json` and `LCM_Inventory/tools/Test-Guardrail.ps1`).

```mermaid
graph TB
    Root["Workspace Root<br/>Git_Repositories"]
    Root --> INV["LCM_Inventory<br/>Tools · Modules · Config · Hooks · Data"]
    Root --> AI["LCM_AI<br/>Rules · Agents · Templates · Docs"]
    Root --> SH["LCM_Shared<br/>Shared gate scripts and modules"]
    Root --> SUP["LCM_Supervision<br/>Operator hubs · Supervision tasks"]
    Root --> CH["Child repositories<br/>(governed apps)"]
    AI -->|"Rules, agents (links)"| Root
    AI -->|"Rules (link .agents/rules)"| CH
    INV -->|"Tool dispatch (Cmd trampolines)"| Root
    SUP -->|"Telemetry"| INV
```

---

## 2. Subsystems

### 2.1 LCM_Inventory - Tools, Configuration and Data

| Attribute | Value |
|:---|:---|
| **Domain** | Operational tools, modules, platform configuration, git hooks, CM data (proposals, reviews, logs, baselines) |
| **Layout** | `tools/`, `modules/`, `config/`, `.githooks/`, `Cmd/`, `data/`, `docs/`, `tests/` |
| **Write authority** | CM tools and governance-authorized agents |

- `tools/` holds the operational scripts; tool discovery uses the catalog `data/tools/tools.db` (`config/tool_catalog.json` is the transition fallback; `RULE-EFF-008`).
- `config/` holds platform configuration, including `lcm-path-map.json`, `guardrails.json` and `structure.lock.json`.
- `data/` is the single authoritative data and log sink (see section 3).

### 2.2 LCM_AI - Rules, Agents and Templates

| Attribute | Value |
|:---|:---|
| **Domain** | Canonical governance rules (`.agents/rules/`), agent definitions, templates, quality gate tooling |
| **Distribution** | The root `.agents` and `.copilot` entries and each governed repo's `.agents/rules` are links into `LCM_AI` |

`LCM_AI` is the only physical owner of the rule files. Nothing else keeps copies.

### 2.3 LCM_Shared - Shared Gate Components

Gate scripts and modules used by several repositories (readiness and review gates).

### 2.4 LCM_Supervision - Operator Interaction

Operator hubs and scheduled supervision tasks. It owns interaction surfaces only. Telemetry goes to `LCM_Inventory/data/logs/`.

### 2.5 Child Repositories

Governed application repositories. Each carries an `AGENTS.md`; an `Elevation: Administrator` line there marks repositories that require elevation. There is no per-repository `.lcm` folder.

---

## 3. Logging Architecture - Canonical Routing Specification

> **Invariant**: All execution traces, audit trails, supervision telemetry and agent-generated logs are routed exclusively to `LCM_Inventory/data/logs/`.

### 3.1 Canonical Log Directory Tree

```
LCM_Inventory/
└── data/
    └── logs/                              <- canonical log root (all subsystems)
        ├── lcm/                           <- operational tool output
        │   └── <ToolName>_YYYY-MM-DD.log
        ├── lcm-internal/                  <- internal tool traces
        ├── crp/, history/                 <- proposal and history records
        ├── guardrails.log                 <- guardrail decisions
        ├── supervision/                   <- LCM_Supervision task output (planned)
        ├── agent/                         <- agent session output (planned)
        └── cm/                            <- CM audit trails, review records (planned)
```

Status: `lcm/`, `lcm-internal/`, `crp/` and `history/` exist today; the folders marked planned come from the original design and are created on first use.

### 3.2 Log Routing Table

| Source Subsystem | Canonical Destination | Routing Mechanism |
|:---|:---|:---|
| `LCM_Inventory/tools/` operational scripts | `data/logs/lcm/` | `$logDir` default parameter in all tools |
| `LCM_Supervision/` task runner | `data/logs/supervision/` | `Invoke-SupervisionRunner.ps1` log path |
| `LCM_AI/` agent workflows | `data/logs/agent/` | agent session log routing configuration |
| CM audit operations | `data/logs/cm/` | `Invoke-WorkspaceAudit.ps1` default target |
| `.agents/logs/` (legacy) | **Deprecated** -> `data/logs/agent/` | migration per CRP-2026-036 |

### 3.3 Log Format Standard

All log entries conform to `RULE-PS-009` (Mandatory Structured Tool Logging):

```
[YYYY-MM-DD HH:mm:ss.fff] [LEVEL] [ToolName vX.Y.Z] Message text here
```

Permitted levels: `[INFO]` `[WARN]` `[ERROR]` `[DEBUG]` `[ACTION]` `[SUMMARY]`. Logs are gitignored runtime state.

---

## 4. Tool Isolation Boundary - Apps and Submodules

### 4.1 Motivation

`LCM_Inventory/tools/` is the critical operational substrate of the workspace. Unauthorized or accidental agent edits silently corrupt workspace-wide workflows. A formal boundary enforces a CM change gate at the file-system level.

### 4.2 Boundary Forms

Operator decision 2026-10-09: submodules are a normal form of the App method, usable to subdivide a large set of functionality of a repository. The boundary for `tools/` may be realised as:

1. a git submodule (pinned commit, deliberate entry into the submodule context to change it), or
2. an App folder with a constituent manifest inside the repository, protected by the guardrail blast-radius scan and the review gate.

Original layout (submodule form):

```
Git_Repositories\
└── LCM_Inventory\
    └── tools\                  <- boundary: LCDTools
        ├── internal\           <- core internal tools (agent: read-only)
        ├── Cmd\                <- short-name trampolines
        ├── hub\                <- HTML dashboards
        └── hooks\              <- git hooks
```

Status: `tools/` is currently a plain folder of `LCM_Inventory` (no `.gitmodules`), protected by the guardrail scan (`Test-Guardrail.ps1`) and the review gate. Which form to use is an operator decision.

### 4.3 Boundary Invariants

1. **Agent read-only boundary**: agents see `tools/` as protected. Modifying it is a deliberate, auditable action.
2. **Formal CM promotion**: changes to `tools/` require a CM proposal at T1 or higher and the review gate (Beyond Compare + `ACCEPTED`, `RULE-REV-001`). In the submodule form this also means a submodule commit followed by a pointer-update commit in the parent.
3. **Version pinning** (submodule form): the parent pins the tool layer to a specific commit SHA for reproducible tool versions across clones.
4. **Blast radius containment**: runaway agent loops or script errors must not reach the tool layer without crossing the commit boundary.

### 4.4 Enforcement

Per `RULE-EFF-008`: agents use the tool catalog (`data/tools/tools.db`) for tool discovery. Broad file-system scans across `.ps1`/`.psm1` files in `LCM_Inventory/tools/` to locate or modify tool signatures are prohibited.

### 4.5 Planned: Handy_Tools

Several small child repositories may later be consolidated into one repository ("Handy_Tools") with one App per former repository, history merged in. Done by operator decision only; not started.

---

## 5. Repository Tracking Specification

### 5.1 Policy (original design: inverted `.gitignore` whitelist)

The `LCM_Inventory/` repository was designed to track a curated subset of its tree using an inverted whitelist:
- **Default posture**: new files and directories are excluded unless explicitly whitelisted.
- **Essential governance artifacts** (config, documentation, module source) are always tracked.
- **Transient runtime state** (logs, scratch files, archive snapshots) is never committed.

Status: the live `.gitignore` is currently a blacklist of runtime state (`scratch/`, `archive/`, `data/logs/lcm/`, `data/artifacts/`, ...). Rules are tracked in `LCM_AI` only (`.agents/rules/` is ignored in `LCM_Inventory`). The blacklist is the current design; the whitelist below is kept as the original design only (operator 2026-12-15 00:00:00). The guardrail scan reports ignored files inside the blast radius (`tools`, `modules`, `config`, `.githooks`, `.github`) in either case.

### 5.2 Canonical Whitelist Template (original design)

```gitignore
# LCM_Inventory/.gitignore - Inverted Whitelist Policy (CRP-2026-036)
# Default: exclude everything. Whitelist only essential tracked subtrees.

/*
/*/

# -- Whitelisted governance artifacts --
!/config/
!/docs/
!/install/
!/modules/
!/tests/
!/tools          # submodule pointer (or tracked folder, see 4.2)

# -- Always excluded: transient runtime state --
/logs/
/scratch/
/archive/
**/*.log
**/*.tmp
**/*.bak
**/*.swp
**/scratch/
**/logs/
**/archive/
```

### 5.3 Tracking Policy Matrix

| Item | Policy | Rationale |
|:---|:---|:---|
| New subdirectory under `LCM_Inventory/` | Excluded by default (whitelist form) | prevent accidental tracking of runtime state |
| `*.log` files anywhere | Always excluded | all logs route to `LCM_Inventory/data/logs/` |
| `scratch/`, `*.tmp`, `*.bak` | Always excluded | transient, non-governance artifacts |
| `LCM_AI/.agents/rules/*.md` | Always tracked | canonical governance artifacts |
| `modules/**/*.ps1`, `*.psm1` | Always tracked | versioned platform module source |
| `config/tool_catalog.json` | Always tracked | tool catalog transition fallback (authority: `data/tools/tools.db`) |
| `archive/` snapshots | Always excluded | historical snapshots managed separately |
| `config/*.json` | Always tracked | platform configuration |

---

## 6. Architectural Invariants (Non-Negotiable)

| # | Invariant | Reference |
|:---|:---|:---|
| 1 | No `.lcm` / `.lcd` folders; structure is checked by `Test-Guardrail.ps1 -Scan` | `structure.lock.json` |
| 2 | Single log sink: `LCM_Inventory/data/logs/` | `RULE-EFF-001` |
| 3 | Rules have one physical owner (`LCM_AI`) and are distributed by link | `RULE-AUTHORITY` |
| 4 | Tool isolation boundary (section 4): changes need a CM proposal and the review gate | `RULE-REV-001` |
| 5 | Tool discovery through the tool catalog (`data/tools/tools.db`) | `RULE-EFF-008` |
| 6 | No speculative paths: anchor to `$PSScriptRoot` or a resolved root, no Join-Path chains | `RULE-ENV-003` |
| 7 | Search dispatch: `es.exe` first, then `rg.exe` (`Search-Everything.ps1`) | `RULE-EFF-007` |
| 8 | Review gate before the review-acceptance commit (`COMPLETE`), with the documented bypasses; GoodNight makes checkpoint commits (disk state only, no review statement) | `RULE-REV-001` |
| 9 | Governance changes by AI require consent (guardrails, mode `ask`) | `guardrails.json` |
| 10 | No specification document is replaced or shortened without operator approval | `RULE-DOC-008` |

---

## 7. Version Model

The LCM method version is `M.m` (authority `LCM_AI/.agents/version.json`, currently `10.8`). Every versioned component of the LCM core (`LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Supervision_Inventory`, `General_Tools`) declares `M.m.p` with its own patch digit (`RULE-REV-007`, CRP-405):

- Patch `+0.0.1` only for a physically changed component, on the review-acceptance commit (`COMPLETE`); checkpoint commits never increment.
- Release `+0.1.0` moves every component to `M.m+1.0` (patch reset); major `+1.0.0` to `M+1.0.0` (`RULE-DOC-005`).
- Enforced by `Assert-LcmPackageVersion`; repositories outside the LCM core carry their own version (`RULE-DOC-013`).

The former parity / version-lead model (all components equal, `LCM_AI` leading during a release, a reset to 10.0.0) is superseded; its text remains in the history of this file (`LCM_AI` 0ecb194).

---
## 8. Cross-Reference Index

| Document | Path | Relationship |
|:---|:---|:---|
| LCM Rules Cross-Reference | `LCM_AI/docs/LCM-Rules-Cross-Reference.md` | normative rule definitions |
| LCM Tooling Hub Architecture | `LCM_Inventory/docs/Architecture.md` | tool hub subsystem detail |
| LCM_AI Architecture | `LCM_AI/docs/Architecture.md` | system topology |
| MethodEfficiencyPolicy | `.agents/rules/MethodEfficiencyPolicy.md` | `RULE-EFF-007`, `EFF-008`, `ENV-003` |
| PowerShellStandardsPolicy | `.agents/rules/PowerShellStandardsPolicy.md` | `RULE-PS-009`, `PS-015` |
| ProposalReviewFlowPolicy | `.agents/rules/ProposalReviewFlowPolicy.md` | `RULE-LCM-001`..`024` |
| DocumentationStandardsPolicy | `.agents/rules/DocumentationStandardsPolicy.md` | `RULE-DOC-001`..`008` |
| Active Context | `LCM_AI/.agents/ACTIVE_CONTEXT.md` | current workspace context |
| Learned Advice | `LCM_AI/.agents/LEARNED_ADVICE.md` | binding AI-to-AI advice |
| CRM Proposals Ledger | `LCM_Inventory/data/proposals/proposals.db` | proposals |

---

## 9. Planned

- Handy_Tools consolidation (section 4.5), by operator decision only.
