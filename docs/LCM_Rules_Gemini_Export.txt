# Lifecycle Model (LCM) Authoritative Governance Framework
> **Consolidated Master Specification for Gemini AI, Google Drive & Subagents**
> *Exported on: 2026-12-19 20:38:06 | Host: D5P0-SSD980-Z | LCM Baseline: 10.8 | Exporter: 10.2.2*

---

## 📑 Governance Matrix Table of Contents

### 1. Core Governance, Invariants & Security
- [1. RuleAuthority.md](#ruleauthoritymd)
- [2. GoalFirstDesignPolicy.md](#goalfirstdesignpolicymd)
- [3. InvariantRules.md](#invariantrulesmd)
- [4. ElevationPolicy.md](#elevationpolicymd)
- [5. LanguagePolicy.md](#languagepolicymd)
- [6. RepositoryContextPolicy.md](#repositorycontextpolicymd)

### 2. Proposal, Review & Commit Lifecycle
- [7. ProposalReviewFlowPolicy.md](#proposalreviewflowpolicymd)
- [8. ReviewCommitGovernancePolicy.md](#reviewcommitgovernancepolicymd)
- [9. MethodEfficiencyPolicy.md](#methodefficiencypolicymd)
- [10. AnalysisGovernancePolicy.md](#analysisgovernancepolicymd)
- [11. DecisionCascadeGovernancePolicy.md](#decisioncascadegovernancepolicymd)

### 3. Language & Coding Standards
- [12. PowerShellStandardsPolicy.md](#powershellstandardspolicymd)
- [13. PowerShellRules.md](#powershellrulesmd)
- [14. PythonRules.md](#pythonrulesmd)
- [15. CMDRules.md](#cmdrulesmd)
- [16. JsonRules.md](#jsonrulesmd)
- [17. GoRules.md](#gorulesmd)
- [18. DisplayStandardsPolicy.md](#displaystandardspolicymd)

### 4. Documentation & Subsystem Architecture
- [19. DocumentationStandardsPolicy.md](#documentationstandardspolicymd)
- [20. SubsystemGovernancePolicy.md](#subsystemgovernancepolicymd)
- [21. macro-definitions.md](#macro-definitionsmd)
- [22. Workspace AGENTS.md Directive](#workspace-agentsmd-directive)
- [23. Workspace GEMINI.md Directive](#workspace-geminimd-directive)

---

<a id="ruleauthoritymd"></a>
## Rule #1: RuleAuthority.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/RuleAuthority.md`

# File: RuleAuthority.md

Module: RuleAuthority  
Purpose: Defines canonical rule authority, governance hierarchy, multi-host adapter standards, and mandatory cross-reference synchronization across the workspace.  
Path: .agents/rules/RuleAuthority.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.3  
Content-Since: 10.8.2  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Governance Authority Invariants

### `RULE-AUTH-001` (Single Source of Truth, Zero Rule Forking & Multi-Host Adapters)
- **Canonical Physical Hub**: `LCM_AI\.agents\rules\` is the single, authoritative physical host and primary commit gate for all LCM governance rules.
- **Root & Child Discovery**: The root workspace container links its `.agents` folder to `LCM_AI\.agents` via a relative directory symbolic link (`.agents -> LCM_AI\.agents`, `RULE-REV-008` item 7), avoiding rule commit churn on the root container. All governed child repositories link their `.agents` folder to the same hub (`..\LCM_AI\.agents`); the rules are reached as `.agents\rules` through the link.
- **No Independent Truth**: Child repositories and IDE adapter surfaces `MUST NOT` fork, maintain conflicting local copies, or override core governance policies without an approved Change Request.
- **Multi-Host Adapter Standard**: Specialized host-adapter environments (specifically **Claude Code** in `.claude/`, **Antigravity** in `.agents/`, **Gemini** in `GEMINI.md`, **VS Code** in `.vscode/`, and **Cursor** in `.cursor/`) are recognized as sanctioned, read-only projections of the canonical rule hub, provided each adapter:
  1. Derives from and explicitly references an authoritative `LCM_AI` Git commit baseline.
  2. Retains 1:1 mapping with canonical rule identifiers (`RULE-*`, `INV/*`).
  3. Confines host-specific operational mechanisms or constraints (e.g. path-scoping, automated hooks, editor API mechanics) to explicit adapter annotations without altering the underlying normative governance mandates. Canonical rules state the host-neutral architectural intent; host implementations map that intent to their runtime tools.
  4. Is verified against rule drift via host adapter drift checks (planned for centralized automation in `LCM_Inventory/tools/Test-LCMRuleHealth.ps1`; currently validated via adapter-specific drift checks), auditing file inventories, baseline commit parity, and rule code coverage across registered host adapters.
  5. Adheres to the Host-Neutral Session Continuity Architecture (`RULE-LCM-030`) using workspace-level state files (`.agents/ACTIVE_SESSION.md`, `.agents/ACTIVE_CONTEXT.md`, `.agents/LEARNED_ADVICE.md`); host-native memory stores pointers only, and disk files are the sole authority.

---

### `RULE-AUTH-002` (Mandatory Rule Matrix & Host Adapter Synchronization Invariant)
Whenever an existing rule is updated, or a new rule/policy is created ("invented"), the author or AI agent `MUST` update all discovery entrypoints and registered host adapters in the same change set:
1. **Root Quick-Reference Table**: Update [`AGENTS.md`](../../../AGENTS.md) with the new rule name, rule codes (`RULE-*`), domain, scope, and key invariant.
2. **Comprehensive Matrix**: Update [`LCM_AI/docs/LCM-Rules-Cross-Reference.md`](../../docs/LCM-Rules-Cross-Reference.md) with the full metadata, enforcing scripts, and quality gate mappings.
3. **Registered Host Adapters**: Synchronize registered host adapter indexes and rule files ([`CLAUDE.md`](../../../CLAUDE.md), `.claude/rules/`, [`GEMINI.md`](../../../GEMINI.md)) to prevent silent rule staleness.
4. **Child Link Verification**: Verify that the newly created or modified rule is immediately visible across all child repository `.agents` links using [`LCM_Inventory/tools/Test-LCMRuleHealth.ps1`](../../../LCM_Inventory/tools/Test-LCMRuleHealth.ps1).

### `RULE-AUTH-003` (Goal-First Authority Alignment)
The canonical `GoalFirstDesignPolicy.md` defines the Gate 0 Contract and traceability requirements. Other governance policies may apply those requirements but MUST NOT redefine a conflicting target-state or bypass rule.

---

### `RULE-AUTH-004` (Tri-Tier Governance Rule Architecture: Process, Quality, Language)
To ensure optimal context-window efficiency, clear precedence boundaries, and cross-host parity with Claude Code, Antigravity, Gemini, VS Code, and Cursor, all LCM governance rules are organized into three canonical functional tiers:
1. **Process Rules (`process/`)**:
   - Govern lifecycle state transitions, review checkpoints, commit gating, analysis boundaries, and operator interaction protocols.
   - *Loading Scope*: Universal. Always active at session start across all governed repositories.
   - *Authoritative Rules*: `RuleAuthority.md`, `GoalFirstDesignPolicy.md`, `ProposalReviewFlowPolicy.md`, `ReviewCommitGovernancePolicy.md`, `AnalysisGovernancePolicy.md`, `DecisionCascadeGovernancePolicy.md`, `RepositoryContextPolicy.md`, `ElevationPolicy.md`, `SubsystemGovernancePolicy.md`, `macro-definitions.md`.
2. **Quality Rules (`quality/`)**:
   - Define universal, language-neutral solution invariants: formatting, character sets, newline discipline, comment preservation, timestamp precision, zero-assumption testing, and documentation standards.
   - *Loading Scope*: Universal. Binding upon every file created, modified, or verified across the workspace.
   - *Authoritative Rules*: `InvariantRules.md`, `LanguagePolicy.md`, `DocumentationStandardsPolicy.md`, `MethodEfficiencyPolicy.md`.
3. **Language Rules (`lang/`)**:
   - Define language-specific syntax standards, compiler/AST validation rules, and idiomatic practices.
   - *Precedence & Scope*: **Path-Scoped with Explicit Deference**. Generic formatting defaults in Quality Rules yield unconditionally to the target language's authoritative rule file (e.g. Go hard tabs via `gofmt`, Python 4 spaces via PEP 8). Any language may introduce its own standalone rule file.
   - *Authoritative Rules*: `PowerShellStandardsPolicy.md` / `PowerShellRules.md` (`*.ps1`, `*.psm1`, `*.psd1`), `PythonRules.md` (`*.py`), `GoRules.md` (`*.go`), `CMDRules.md` (`*.cmd`, `*.bat`), `JsonRules.md` (`*.json`), `DisplayStandardsPolicy.md` (`*.html`, `*.css`, `*.js`).

---

## 2. Activation Commands
- `@RULEAUTH`: Activates and validates the canonical source-of-truth and synchronization policy.

---

<a id="goalfirstdesignpolicymd"></a>
## Rule #2: GoalFirstDesignPolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/GoalFirstDesignPolicy.md`

# File: GoalFirstDesignPolicy.md

Module: GoalFirstDesignPolicy  
Purpose: Defines Goal-First execution, Gate 0 target-state contracts, discrepancy-led design refinement, and traceability from implementation work to an accepted target state.  
Path: .agents/rules/GoalFirstDesignPolicy.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.2  
Content-Since: 10.2.1  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Purpose

LCM work begins with the intended completed state, not with a local symptom or an assumed patch. A reported error, friction point, or requested feature is evidence to investigate; it is not by itself a complete implementation assignment.

## 2. Invariant Rules

### RULE-GOAL-001 (Target-State-First Invariant)
Before proposing structural changes, designing an architecture, or implementing work, the responsible proposal, BUG, or analysis MUST define the intended target state. A local symptom MUST be traced to that target state before a corrective action is selected.

### RULE-GOAL-002 (Gate 0 Contract)
The Gate 0 Contract MUST state:
1. **Target State:** what must be observably true when the work is complete;
2. **Invariants and Exit Criteria:** the testable evidence that proves the target state;
3. **Explicit Non-Goals:** deliberately excluded work that prevents lateral scope expansion.

For an ordinary, evidently scoped BUG or CRP, the title, stated defect, or stated request may supply the target state and the following binding core invariant applies without separate prose: **Cause no havoc: ask rather than invent or infer, and avoid unnecessary complexity.** Explicit Non-Goals deliberately exclude work that prevents lateral scope expansion.

An explicit, written Gate 0 Contract is triggered by operational context:
- **`BUG` Disposition**: Diagnoses and resolves a reported defect; target state is inherent in correcting the defect, so no Gate 0 pause occurs.
- **`DOIT` Mode**: Target state is authorized by operator directive (`do`); execution advances continuously to Gate 2.
- **`CRP` in Standard Flow**: Requires an explicit written Gate 0 Contract only for structural, cross-cutting, materially ambiguous, or scope-expanding work where the target state is not evident from the request. If missing, execution MUST pause at the planning boundary until accepted. This is a planning requirement, not a waiver of any later review gate.

### RULE-GOAL-003 (Discrepancy-Led Design Refinement)
Documentation gaps, rule tensions, lifecycle inconsistencies, and failed assumptions MUST be recorded as discrepancies with their known cause, owner, and next candidate design cycle. They MUST NOT cause speculative local patching or an unexplained terminal block.

### RULE-GOAL-004 (Traceable Execution)
Every design step, source change, verification, and review disposition MUST identify the Gate 0 target-state clause it serves. Work that cannot be traced to a target-state clause MUST be removed from the active scope or explicitly added through a revised Gate 0 Contract.

### RULE-GOAL-005 (Safeguard Preservation)
Goal-First execution does not bypass proposal-first intake, lifecycle state controls, verification, Gate 2 BCR, commit review, or publication safeguards. Goal-First refines why and what work is performed; existing governance controls determine when it may advance.

## 3. Required Design Cycle

1. Establish or revise the Gate 0 Contract.
2. Identify the material discrepancy between current and target state.
3. Produce the smallest traceable candidate design.
4. Implement and verify only the accepted candidate.
5. Record whether the exit criteria are met or begin the next design cycle.

---

<a id="invariantrulesmd"></a>
## Rule #3: InvariantRules.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/InvariantRules.md`

# File: InvariantRules.md

Module: InvariantRules  
Purpose: Authoritative invariant rules for workspace behavior, encoding, determinism, language deference, and generation.  
Path: .agents/rules/InvariantRules.md  
Authors: Rolf  
Version: 10.8.5  
Content-Since: 10.8.4  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Core Invariant Rules

### INVARIANT-RULES
- **question-response-invariant**: When the operator poses a question, it MUST NOT cause the AI to do anything except answer. An inquiry—whether exploratory, critical, explanatory (e.g. "X does not justify Y"), rhetorical, or phrased as a question (e.g. "Can you fix X?", "Should we scan Y first?")—is an inquiry for explanation, diagnostic evaluation, or alignment, NOT a directive to modify files, rollback, revert, or execute workspace mutations. The AI assistant must present clear solution paths, technical explanations, and recommendations, but state mutations, code modifications, and git actions MUST ONLY be executed when accompanied by an explicit, affirmative confirmation or directive.
- **boundary-ambiguity-alternatives-invariant**: Wherever the boundary is not explicit or given by the goal, present alternatives and WAIT FOR CONFIRMATION. The AI assistant MUST NOT guess, speculate, or unilaterally execute an ambiguous scope; it must formulate concrete alternatives and halt execution completely until the operator confirms the chosen path.
- **determinism**: Identical input $\rightarrow$ identical output.
- **reproducibility**: No randomness or speculative inferences.
- **ascii-default**: ASCII required unless explicit exceptions apply:
  - Markdown (`.md`) files may contain Unicode (arrows, bullets, umlauts, typographic symbols).
  - PowerShell literal strings and comments may contain umlauts (strictly for proper names, data literals, or file paths; prose comments remain English).
  - HTML and UI presentation assets (`.html`, `.css`, `.js`) may contain Unicode glyphs and standard UI emojis as defined in DisplayStandardsPolicy.md.
- **no-non-ascii-identifiers**: Identifiers, variables, function names, and file names must be ASCII-only.
- **constant-string-apostrophes**: Use single ASCII apostrophes (`'...'`) for constant strings.
- **indent-2**: Indentation level is exactly 2 spaces (no tabs) by default. **Language Deference**: Generic indentation defaults yield unconditionally to language-specific rule files (e.g. `GoRules.md` mandates hard tabs per `gofmt`; `PythonRules.md` mandates 4 spaces per PEP 8). Any language may define its own authoritative indentation standard in its dedicated rule file.
- **newline-lf**: Text files end with LF. CRLF only for types whose Windows-native consumer mis-parses LF: `*.cmd`, `*.bat`, ANSI `*.reg` and VBA exports (`*.bas`, `*.cls`, `*.frm`). Excluded: binary and UTF-16 files, live logs (`*.log`, `*.jsonl`) and vendor-signed scripts. Policy source: `LCM_Inventory/tools/Repair-LcmLineEndings.py`; enforced by the same table in every repository `.gitattributes`, VS Code `files.eol` and review completion (operator Option B 2026-11-16, BUG-365).
- **utf8-without-bom**: All text and code files must be saved as UTF-8 without BOM.
- **structure**: Clear hierarchical markdown sections, bulleted lists, and typed code blocks.
- **no-assumptions**: State unknown facts rather than guessing; never invent facts or speculate.
- **zero-assumption-testing**: The AI assistant `MUST NOT` assume or claim that code, scripts, configurations, or proposals are valid, functional, or ready without actively running mechanical tests, compilation, or parser verification. Relying on visual inspection alone or declaring ready without executing test verification is strictly prohibited.
- **mandatory-pre-handoff-syntax-gate**: Every created or modified script, module, or configuration file MUST pass automated syntax parsing, type checking, or compilation before concluding a turn, proposing review, or claiming completion:
  - PowerShell (`*.ps1`, `*.psm1`): `[System.Management.Automation.Language.Parser]::ParseInput`
  - PowerShell Data (`*.psd1`): `Import-PowerShellDataFile`
  - Python (`*.py`): `python -m py_compile`
  - Go (`*.go`): `go vet` or `go build`
  - JSON (`*.json`): `ConvertFrom-Json`
  - Windows CMD / Batch (`*.cmd`, `*.bat`): Structural encoding, `@echo off`, and ASCII verification.
  - Markup & Documentation (`*.md`, `*.html`, `*.css`, `*.yaml`): Structure, UTF-8 No-BOM encoding, and YAML frontmatter validation.
  Zero syntax errors or parse warnings are tolerated.
- **no-verbosity-and-zero-padding**: Minimal, direct, and non-repetitive communication; zero conversational padding, greetings, pleasantries, or preamble/postamble framing.
- **explicit-reasoning**: Provide clear, deterministic technical rationale for all actions, architecture, and diagnostics.
- **english-default-language**: English invariant for all code, comments, documentation, and commit messages (governed authoritatively by [`LanguagePolicy.md`](LanguagePolicy.md)).
- **timestamp-header-rule**: Mandatory response output header on every assistant response in the exact format:
  `YYYYMMDD_HHMM "<short-task-description>"`
  Permanent, automated mechanism inherited across all sessions. **Macro Retirement**: Legacy `@tsr` is permanently dropped and retired across all platforms and host adapters. **Host Exception Provision**: Claude Code operates under an explicit operator waiver (2026-11-13 decision) exempting its responses from emitting this chat header. Datetime format and precision invariants remain strictly enforced.
- **tool-and-log-timestamp-precision**: Tool execution timestamps, generated log file names, and internal log entries `MUST` include at least second-level precision (`ss`) (e.g. `yyyyMMdd_HHmmss` or `yyyy-MM-dd HH:mm:ss[.fff]`). The minute-level format (`YYYYMMDD_HHMM`) applies strictly and exclusively to the assistant chat response header, never to tools or logs.
- **comment-preservation**: Comments and documentation are first-class assets equivalent to executable code across ALL file formats (`*.ps1`, `*.psm1`, `*.js`, `*.ts`, `*.py`, `*.json`, `*.md`, `*.html`, `*.css`, `*.cmd`, etc.). No redesign, refactoring, code formatting, auto-repair, or optimization may silently delete, strip, or truncate comments, docstrings, or explanatory remarks. Editing comments to update or correct them is permitted; wholesale stripping or deletion of comments is strictly prohibited. For JSON configurations, comment properties (e.g. `_comment`, `//`, `description`, `notes`) must be preserved across serialization and editing.
- **no-backtick-line-continuations**: Script generation must not use backticks (`` ` ``) for line continuation; use splatting, pipeline wrapping, or parenthesized expressions instead.
- **universal-header-modification-timestamp-invariant**: Under all circumstances, whenever ANY governed file—whether source code (`*.ps1`, `*.psm1`, `*.py`, `*.go`, `*.js`, `*.cmd`, `*.bat`), configuration (`*.json`, `*.yaml`), or documentation (`*.md`, `*.html`)—is created, revised, or modified, any header date/timestamp metadata field (`Date:`, `LastModified:`, `meta.date`, etc.) `MUST` be updated to the current date or timestamp (`YYYY-MM-DD HH:mm:ss` for specifications/policies, `YYYY-MM-DD` for code/script headers). Leaving stale timestamps upon modifying any asset is strictly prohibited across the entire workspace.
- **single-commit-version-increment-invariant**: Whenever a component (script, module, document, or configuration file) is modified under a CRP, BUG, or FIX, its version number `MUST` only be incremented **ONCE** across the entire editing cycle leading up to its associated review-acceptance commit (`COMPLETE`; strictly bound to that commit, not to `push` and not to checkpoint commits (`RULE-REV-001` item 7)). Intermediate edits, turns, or iterations prior to committing `MUST NOT` repeatedly increment the version number. Standard SemVer arithmetic applies:
  - Version Bump (Major: `+1.0.0`): Resets the second and third digits to `0` across all repository components (e.g. `10.2.5` → `11.0.0`).
  - Release Bump (Minor: `+0.1.0`): Applied at formal release boundaries; every component of the LCM core becomes `M.m+1.0` (the release resets the patch digit to `0`, CRP-405).
  - Commit (Patch: `+0.0.1`): Applied on the review-acceptance commit (`COMPLETE`; never on checkpoint commits, `RULE-REV-001` item 7) strictly for components that physically changed, tools included; unchanged components keep their existing patch digit; a patch increment never changes the LCM method version `M.m` (`RULE-REV-007` item 1). Clean state is required at release, not at GoodNight pushes.

---

## 2. Activation Commands & Legacy Macro Compatibility

- **Native Rule Inheritance**: Rules in this file are auto-inherited across all agent interactions via `.agents/rules/`.
- `@THR` / `@TRH` / `@IRA`: Legacy prompt macros for TimestampHeaderRule and InvariantRules (superseded by native rule enforcement). `@tsr` is permanently dropped and retired.
- `@ml`: Shows ordered visible messages in current chat.

---

<a id="elevationpolicymd"></a>
## Rule #4: ElevationPolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/ElevationPolicy.md`

# File: ElevationPolicy.md

Module: ElevationPolicy  
Purpose: Defines mandatory elevation, runner delegation, and privilege interception rules across all repositories.  
Path: .agents/rules/ElevationPolicy.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.1  
Content-Since: 10.2.0  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Rule Overview & Core Invariants

Certain solution components (such as disk/volume inspectors, boot configuration tools, driver managers, and background service setters) require Windows Administrator privileges to access low-level operating system APIs (e.g. `bcdedit`, `fltmc`, `fsutil`, `Get-Partition`, `DiskPart`).

To maintain predictability, prevent hanging automated runners, and enforce documentation-to-code consistency across the workspace, the following rules are mandatory:

---

## 2. Normative Elevation Rules

### `RULE-ELEV-001` (Mandatory Elevation Metadata)
Repository-level elevation requirements are declared authoritatively via an `Elevation: Administrator` or `Elevation: User` line in the target repository's root `AGENTS.md` (or top-level manifest; absent defaults to `User`). The automated audit pipeline (`Invoke-LCM_Audit.ps1` / `Create-LCM_Baseline.ps1`) aggregates these declarations into `LCM_Inventory/data/inventory.json` (`ElevationRequired: true|false`). Tool-level elevation requirements are tracked authoritatively in the `tools.admin` column of `data/tools/tools.db` (`config/tool_catalog.json` serves strictly as a transitional fallback):
```json
{
  "ElevationRequired": true,
  "MinimumPrivilege": "Administrator",
  "ElevationReason": "Requires low-level access to bcdedit, fltmc volumes, and storage IOCTLs"
}
```
* If the repository does not require elevation, `ElevationRequired` `MUST` be `false`, `MinimumPrivilege` `"User"`, and `ElevationReason` `"Standard user execution"`.

### `RULE-ELEV-002` (Guarded Self-Elevation in Source Code)
Any script within `src/` or `Source/` that implements interactive self-elevation (`Start-Process pwsh -Verb RunAs`) `MUST` guard the elevation call with non-interactive detection:
1. `MUST` check whether the environment is interactive (`[Environment]::UserInteractive` and presence of console UI).
2. `MUST` support an explicit `-NoElevation` or `-ForceInProcess` switch to suppress UAC popups during automated test execution.
3. `MUST NOT` block headless CI/CD agents, IDE test adapters, or background runners on modal GUI UAC prompts.

### `RULE-ELEV-003` (Privileged Code Declaration & Anti-Drift)
Any code in `src/` or `Source/` utilizing privileged Windows commands (`bcdedit`, `fltmc`, `fsutil`, `Get-Partition`, `DiskPart`, `Add-BitLockerKeyProtector`, or `Verb RunAs`) `MUST` have `Elevation: Administrator` declared in its `AGENTS.md` (reflected in `inventory.json` as `ElevationRequired: true`, and in `data/tools/tools.db` as `tools.admin: 1` for individual tools).
* The quality gate `Assert-RepoElevationConsistency` validates source code against `AGENTS.md` and `MUST` fail if undeclared privileged code is detected in a repository lacking this declaration.

### `RULE-ELEV-004` (Automated Elevated Test Runner)
Every repository with `ElevationRequired: true` in `LCM_Inventory/data/inventory.json` `MUST` provide a standardized elevated test runner (`tools/Invoke-ElevatedTest.ps1`):
1. Automatically executes Pester tests in-process when the current session is already elevated.
2. When called from a standard user session, dispatches an elevated worker process (`Start-Process -Verb RunAs`), captures the test run, and writes structured JSON test evidence (`out/test_results.json`).
3. Quality gates `MUST` certify test passage based on the generated test evidence.

### `RULE-ELEV-005` (Elevated Console Non-Auto-Close Invariant)
When an interactive script or launcher delegates execution to an elevated console window (`Start-Process pwsh.exe ... -Verb RunAs` or `cmd.exe ... -Verb RunAs`), the spawned elevated window `MUST NOT` automatically close upon script completion.
1. The process invocation `MUST` include `-NoExit` (for `pwsh.exe`) or `/k` (for `cmd.exe`), or terminate with an explicit interactive completion prompt (`Read-Host "Press Enter to exit..."`).
2. This guarantees the operator can inspect output logs, execution summaries, and error diagnostics directly in the elevated terminal without premature window dismissal.
3. **Caller & Worker Notification Standard**:
   - The delegating caller (elevator) `MUST` explicitly display a structured pre-launch banner in the active terminal containing:
     - **Timestamp**: Current system timestamp (`yyyy-MM-dd HH:mm:ss`).
     - **Launch Method**: e.g. `Windows UAC Interactive Elevation (Start-Process -Verb RunAs)`.
     - **Target Script & Arguments**: Full executable/script path and parameters forwarded.
     - **Audit Log Path**: Destination log file where live execution telemetry is recorded.
     - **Window Mode Notice**: Clear indication that the elevated console will remain open upon completion per `RULE-ELEV-005`.
   - The elevated worker `MUST` output a clear completion notice upon finishing indicating that the window has been intentionally kept open for operator inspection.

### `RULE-ELEV-006` (Automated Privilege-Aware Tool Execution & Elevation Interception)
Ensure that any tool, script, or shorthand command requiring administrative privileges is never executed directly within a standard un-elevated user context. Instead, enforce automatic discovery and routing through the `do` Unified Tool Gateway (`LCM_Inventory\DoT\do.exe "<command>" [-elevated] [-sync]` or trampoline `do.cmd`), communicating with the background desktop daemon (`http://127.0.0.1:9876/execute`). Legacy runners (`Invoke-PrivilegedTool.ps1`, `Invoke-InteractiveDesktop.ps1`) are permanently retired.

Before executing any tool, script, or shorthand command, the AI agent or CLI launcher `MUST` perform the following validation sequence:
1. **Catalog & Schema Lookup**:
   - Query the authoritative tool catalog (`LCM_Inventory/data/tools/tools.db`, via discovery tools such as `Show-ToolIntents.ps1`; `config/tool_catalog.json` serves strictly as a transitional fallback) to resolve the target tool's metadata record.
   - Inspect whether the execution profile defines `"tools.admin": 1` (or `"Admin": true`).
2. **Context & Privilege Verification**:
   - Check whether the current runtime shell session holds elevated administrative rights (e.g. `([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)`).
3. **Execution Routing & Interception**:
   - **Standard Execution**: If the tool does **not** require admin rights (`tools.admin == 0` or unset), execute it directly in the current session.
   - **Elevated Interception & DO Gateway**: If `tools.admin == 1` and the current session is running under a standard un-elevated user context (or within an agent background shell), **do not** execute raw `pwsh` or `Start-Process -Verb RunAs` directly, as this causes silent non-interactive UAC deadlocks. Dispatched calls `MUST` route via the `do` Unified Tool Gateway:
     ```cmd
     LCM_Inventory\DoT\do.exe "<command>" -elevated -sync
     ```
   - **Automated Dispatch Pipeline**: `do.exe` and generated `.cmd` trampolines inspect the Session 1 Desktop Daemon on port 9876 and dispatch via `POST /execute` (`{ "command": "...", "elevated": true, "noExit": true }`), falling back to direct elevated process dispatch if the daemon is offline. Console windows launched via elevation `MUST` include `-NoExit` / `/k` per `RULE-ELEV-005`.

---

### `RULE-ELEV-007` (Caller Admin Dependency Disclosure & Anti-Staleness Invariant)
Whenever a tool, orchestrator, or workflow script (caller) invokes, relies upon, or delegates execution to an administrative tool (`"Admin": true`):
1. **Explicit Help Screen Disclosure**: The caller `MUST` declare this administrative dependency within its interactive `-h` / `-Help` usage reference screen (under a dedicated `PREREQUISITES:` or `ADMIN DEPENDENCIES:` section), notifying operators and agents that elevated execution or privileged worker delegation will be initiated.
2. **Header Documentation Alignment**: The caller `MUST` document the dependent admin tool in its script header block (`.DEPENDENCIES` in PowerShell, or header metadata in batch/Python scripts).
3. **Anti-Staleness Invariant (Vice Versa)**: When a caller is refactored, decoupled, or redesigned such that it no longer invokes or depends upon the administrative tool, the caller's `-h` / `-Help` output, `.DEPENDENCIES` comment block, and related documentation `MUST` immediately remove that administrative dependency reference to prevent false privilege assumptions and keep automation contracts accurate.

---

<a id="languagepolicymd"></a>
## Rule #5: LanguagePolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/LanguagePolicy.md`

# File: LanguagePolicy.md

Module: LanguagePolicy  
Purpose: Authoritative rule enforcing English language usage across all workspace documentation, file names, and code.  
Path: .agents/rules/LanguagePolicy.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.1  
Content-Since: 10.3.0  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54  

---

## 1. Core Language Rules

### LANGUAGE-POLICY-RULES
- **english-always** (`RULE-LANG-001`): Use English language always for all documentation, file names, code, comments, change proposals, and commit messages.
- **foreign-language-exception** (`RULE-LANG-002`): Non-English languages are permitted only when explicitly working on targeted foreign language localization or translation tasks.
- **english-filenames** (`RULE-LANG-003`): All file and directory names must use English, ASCII-only naming.
- **documentation-language** (`RULE-LANG-004`): All markdown (`.md`) documents, headers, and specifications must be written in English.
- **code-comments** (`RULE-LANG-005`): All source code comments and docstrings must be written in English.

---

<a id="repositorycontextpolicymd"></a>
## Rule #6: RepositoryContextPolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/RepositoryContextPolicy.md`

# File: RepositoryContextPolicy.md

Module: RepositoryContextPolicy  
Purpose: Defines automatic active-document repository detection, fast-tier context priming, candidate fallback, and scan optimization invariants.  
Path: .agents/rules/RepositoryContextPolicy.md  
Authors: Rolf, LCM_AI  
Version: 10.8.4  
Content-Since: 10.8.3  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Context Ingestion Invariants

### `RULE-CTX-001` (Active Repository Scope Resolution)
At the start of every interaction or when switching focus, the agent `MUST` automatically identify the target repository from:
1. The currently active document / cursor file path in the IDE metadata.
2. Explicitly referenced repository paths in the user request.
3. Fallback for headless environments or absent IDE cursor metadata: Inspect the active proposal context (`docs/Proposals/`) or default to workspace root (`Git_Repositories\`) guided by [.agents/ACTIVE_CONTEXT.md](../ACTIVE_CONTEXT.md).

### `RULE-CTX-002` (Fast-Tier Repository Context Priming)
When active work begins on a specific repository (e.g. `VolumeInventory`, `BootEntryManager`, `HaSSD06`, `BackgroundModifier`), the agent `MUST` prime its working context in a single targeted tier by reading:
1. `LCM_Inventory/data/inventory.json` and canonical governance rules (common governance resides in `.agents/rules/` and subsystem specifics in repo `docs/`; repository elevation requirements, governance version, and classification are audited in `inventory.json`).
2. `<TargetRepo>/README.md` (for module purpose, exported functions/atoms, and prerequisites).
3. Any open Change Requests / proposals in `LCM_Inventory/docs/Proposals/` (or active proposal bundle per `RULE-SUB-008`).

> [!NOTE]
> **Repository Onboarding Status:**  
> Automatic per-repository onboarding via `Invoke-LCMOnboardRepo.ps1` is planned and governed under `CRP-298`; unonboarded repositories are classified as candidates without triggering broad recursive scans.

### `RULE-CTX-003` (Zero Redundant Scan Invariant)
The agent `MUST NOT` run multi-step recursive discovery scans (`list_dir`, broad grep) across the entire workspace when operating within the scope of an identified repository.

### `RULE-CTX-004` (Methodology Awareness)
The agent `MUST` remain aware of the global LCM triad at all times:
* **`LCM_AI`**: Governs release baselines (governed by [`.agents/version.json`](../version.json)), templates, and quality gates.
* **`LCM_Inventory`**: Configuration Management engine, audit ledger, and cross-repo CR indexing.
* **`LCM_Shared`**: Reusable functional atom library (`Logging`, `VolumeAtoms`, `BcdAtoms`, Python helpers).

### `RULE-CTX-005` (Learned Advice)
1. **Binding Status**: At the start of a session the agent `MUST` read `.agents/ACTIVE_CONTEXT.md` and `.agents/LEARNED_ADVICE.md`. Entries under **Accepted** are binding; entries under **Candidates** are guidance only.
2. **Multi-Host Authorship & Contribution**: All sanctioned AI hosts (Antigravity, Claude Code) `MAY` and `SHOULD` contribute durable insights. Authorship follows the workspace standard: the operator is always named first (`Authors: Rolf, <AI-Host>`); an AI host adds its identifier (ahead of another AI host) only if it creates or modifies the candidate.
3. **Top-Insertion Ordering**: New learned advice entries and candidates `MUST` always be added at the top of the relevant section (newest first).
4. **Non-Removal Invariant**: Unless an advice entry was actively corrected via a formal proposal (`requires crp-nnn`) and properly set into function as an enforceable rule, quality gate, or reliable contract, it `MUST NOT` be removed. Removal can happen in the middle of a section only when accompanied by explicit CRP citation.
5. **AI Observance & Non-Ignorance Invariant**: The insights in `LEARNED_ADVICE.md` `MUST` be actively taken up and followed by the AI. If an entry is ever ignored for a specific action, the AI `MUST` provide an explicit comment stating that it is being ignored and explaining why.
6. **Intake Flow**: When the operator writes `/learn <text>` the agent `MUST` add the text as a candidate (`Save-AllSessionMemory.ps1 -Learn "<text>" -Author <AI name>`), without changing anything else. An agent `MAY` also propose a candidate on its own when it learns something durable; it `MUST` tell the operator.
7. **No Review Gate** (BUG-383): Learned advice is administrative data. A candidate is accepted by the contributing host when it is written (`Invoke-LearnedAdviceReview.ps1 -Accept`); it needs no operator review and `MUST NOT` block a push. A push is administrative maintenance and backup, not a publication of the LCM payload.
8. **Rule Promotion**: Entries marked `[->rule]` are written into the matching rule file, after which the entry is replaced by a reference to that rule.
9. **Reflection & Contradictions** (BUG-383): Every accepted change to the learned-advice regime `MUST` be reflected in `LEARNED_ADVICE.md` itself (header and affected entries) in the same change set. An entry that contradicts an accepted decision or rule `MUST` be marked `[CONTRADICTS: <source>]` (marking is not removal); `Invoke-LCM_GoodMorning.ps1` reports every marked entry as an attention item until it is resolved.

### `RULE-CTX-006` (GoodMorning Session Start)
1. **Day Routine Trigger**: `Invoke-LCM_GoodMorning.ps1` is run by the operator or, on explicit operator instruction, by any sanctioned AI host (`RULE-LCM-030` (6), CRP-350). An AI assistant `MUST NEVER` launch it on its own initiative, nor as an envelope to obtain a baseline or perform multi-repo research.
2. **Multi-Host Attention Aggregation**: `Invoke-LCM_GoodMorning.ps1` aggregates session status, time gaps, repository drift, and pending attention items across all registered AI hosts (Antigravity, Claude Code) into a unified report.
3. **AI Resumption Protocol**: At session start, the AI assistant changes nothing except what `RULE-LCM-030` (5) allows (its own host block `Active`, the GoodMorning section 1 fields, the DO front-end start):
   - Read `.agents/ACTIVE_SESSION.md`, `.agents/ACTIVE_CONTEXT.md`, and `.agents/LEARNED_ADVICE.md`.
   - Adhere to the Session Quiescence and GoodMorning Resumption Response Protocol per `RULE-LCM-030`.
   - State that active context and binding learned advice have been verified, identify any stated attention items or stale entries across all registered hosts, and await explicit operator direction.

---

<a id="proposalreviewflowpolicymd"></a>
## Rule #7: ProposalReviewFlowPolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/ProposalReviewFlowPolicy.md`

# File: ProposalReviewFlowPolicy.md

Module: ProposalReviewFlowPolicy  
Purpose: Enforces ticket-first proposals, batch commands, Beyond Compare 5 review gates, granularity controls, and LCM_Inventory dual-commit synchronization.  
Path: .agents/rules/ProposalReviewFlowPolicy.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.10  
Content-Since: 10.8.9  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Core LCM Review Flow Rules

### RULE-LCM-001: Proposal-First Intent Invariant
When working in LCM mode (`active`), all user ideas, questions, and exploratory discussions `MUST` be treated as **Proposals only** (State = `suggested`).
- The AI agent `MUST NOT` execute file modifications, code rewrites, or commits immediately upon receiving an initial idea or question.
- When discussion yields a conclusive path of action, register the Change Request / Proposal with State `suggested` in the authoritative proposals ledger (`LCM_Inventory\data\proposals\proposals.db`) via governed tools (`Update-Proposal.ps1`, `Invoke-ProposalAction.ps1`, `Sync-LcmProposalsDb.ps1`; `proposals.json` serves strictly as a transitional fallback).
- Every structural proposal or BUG MUST include the Gate 0 Contract required by `RULE-GOAL-002` before it crosses the planning boundary. A reported symptom supplies intake evidence; it does not replace target-state definition.

### RULE-LCM-002: Batch Execution, Control Commands & Flow Switch Activation
#### CRP-261 Transition Compatibility Rule
Until legacy documentation and historical ledger records are reconciled, the following lifecycle
matrix is authoritative for all new or modified tooling. Legacy terms such as `Scoped`,
`Decided`, `Approved`, `Committed`, `Published`, `processed`, and `deferred` are
compatibility vocabulary only; they MUST NOT create a second lifecycle authority or determine
available operator actions.

#### Automatic BCR Gate Invariant
At every CRP or COH review gate, the governing action surface and backend MUST automatically
initiate BCR for the exact resolved target before permitting review-gate continuation. A CRP
may not complete, commit, or otherwise pass the review gate until a matching BCR disposition
is recorded; a COH may not continue until every member has one. The only exception is an
explicit authorized BCR bypass recorded in the proposal ledger. `-Force` and `-Immediately`
remain separate governed mechanisms and MUST NOT be treated as BCR bypasses.
An implied review scope (scope omitted, or a repository) forms a temporary cohort only from items whose state allows review acceptance (`verified`, `in_review`); their cross-repository review obligations are registered before the item completes. This implied cohort is the sanctioned form of the bare `bcr`; it does not fall back to rows or selections. An `in_progress` item whose changes lie inside the reviewed area is not a member and never blocks: the operator is asked to `do <ID>` (finish to `verified`, then include), to let its changes ride as WIP, or to `hold <ID>`; before asking, the agent checks whether the item's intent blocks the target at all. A `DOIT` item joins an implied cohort only once it is `verified` (CRP-346).

#### Canonical Cohort Gate Synchronization Invariant
Before review-gate continuation, an active/open declared cohort MUST automatically synchronize
all declared members to the shared required gate state. A member MAY be verified only when its
existing validated evidence and required preconditions satisfy that state. If any member fails,
the operation MUST stop with that member's specific error; it MUST NOT initiate BCR or partially
advance any member through the gate. BCR MAY begin only after every member is verified, and its
recorded disposition MUST resolve all cohort members together. If all members are already
aligned, the operation is a no-op; the audit metadata MUST record the synchronization attempt,
evidence/precondition checks, and no-op or resolved result.

#### CRP-259 Cohort Identity, Target Resolution, and Atomicity
An action MUST resolve one explicit **Item** target of kind `CRP` (including a
BUG) or `COH`; these kinds are not interchangeable. Target resolution MUST
fail closed and MUST NOT fall back to a repository, selected row, earlier
selection, or active cohort where a selector is required. A cohort identity is
`COH-<prime>` and is valid only with exactly one head member identified by that
prime. Additional members are optional.

There MUST be at most one active/open COH. An inactive/closed COH may be
created while another is open. Opening an inactive COH MUST atomically close
the current open COH and open the requested one; it MUST reject any result that
would have two open COHs. The only selector-free convenience is add-member to
the sole open COH. Membership, head integrity, lifecycle, and open/close
validation MUST be all-or-nothing; a failure leaves no partial change.

For a COH Gate 2 operation, automatic synchronization MUST validate every
declared member's required gate and evidence before BCR. Gate equivalence means
the same required gate with valid evidence, not a superficially similar state.
Any failure stops all advancement and BCR launch. Once aligned, exactly one BCR
MUST cover the resolved COH and record every member disposition. Gate 1 is the
CRP plan/activation boundary; Gate 2 is the BCR decision. `DOIT` is a flow
switch that may cross Gate 1 execution pauses but NEVER bypasses Gate 2.
Action results and audit evidence MUST show the resolved Item, head/members,
synchronization outcome, BCR disposition, and refusal reason.

| Authoritative `state` | Valid actions | Valid next states |
|:---|:---|:---|
| `suggested` | `edit`, `do`, `hold`, `withdraw`, `supersede` | `in_progress`, `held`, `withdrawn`, `superseded` |
| `in_progress` | `edit`, `verify`, `hold`, `reset`, `withdraw`, `supersede` | `verified`, `held`, `suggested`, `withdrawn`, `superseded` |
| `verified` | `bcr`, `reopen`, `hold`, `supersede` | `in_review`, `in_progress`, `held`, `superseded` |
| `in_review` | `complete`, `commit`, `reject`, `reopen`, `hold` | `completed`, `rejected`, `in_progress`, `held` |
| `completed` | `push`, `hold`, `reinstate` | `pushed`, `held`, revision route below |
| `held` | `continue`, `edit`, `withdraw` | the recorded `resume_state`, `withdrawn` |
| `pushed` | `view`, `reinstate` | revision route below |
| `withdrawn`, `rejected`, `superseded` | view-only actions defined by the lifecycle model | terminal except documented supersession |

`state` and its companion `state_reason` form the single flat current lifecycle record:
`state_reason` explains why the current state applies and is not a second state. `progress_state`
and `disposition` may be retained only as derived compatibility fields. Existing history is
immutable; new events append forward-only records and may add richer transition, revision,
cohort, review, and test metadata. `BCR` enters the Review Gate for an exact CRP/BUG, a resolved
repository, or a declared cohort; Gate 2 begins only when the review launcher has succeeded and
the resolved scope is in `in_review`. `COMPLETE` accepts the same resolved forms and can
transition only `in_review` work to `completed`. Unresolved or ambiguous scope MUST fail closed.

#### Held State Resume Fallback Invariant
When an operator or tool executes `resume`, `reopen`, or `continue` on a `held` proposal that lacks prior recorded state history in `state_history` (e.g. freshly registered items held immediately upon intake), `Get-LcmProposalResumeState` MUST fall back to `suggested` (Gate 1). Tooling and engines MUST NOT return an empty resume state or fail closed with invalid blank transitions.

#### Gate 2 Direct Acceptance Auto-Promotion Guardrail
When an operator directly invokes review acceptance (`accept`, `complete`, or review receipt filing via `Submit-ReviewResult.ps1` / `Invoke-ProposalAction.ps1 -Action accept`) on a proposal currently residing in `in_progress` or `verified`, tooling MUST automatically promote the proposal through necessary intermediate lifecycle states (`in_progress` $\rightarrow$ `verified` $\rightarrow$ `in_review`) before final review commit and receipt generation. This eliminates artificial transition rejection during interactive operator acceptance.

### Reinstating Delivered CRPs

`reinstate <CRP-ID>` is the only route for reopening a `completed` or `pushed`
CRP without erasing its accepted history. It MUST append a forward-only
reinstatement revision event; prior completion, push, receipt, and commit
evidence remain immutable.

1. **No concrete correction requests:** when `reinstate` has no `-Changes`
   value, the CRP MUST return to `suggested`. It remains at Gate 1 awaiting
   revised intent, plan, and explicit authorization; it MUST NOT start
   implementation or BCR.
2. **Concrete correction requests:** when `reinstate` includes a non-empty
   `-Changes` value, the CRP MUST return to `in_progress`. After the named
   corrections and focused verification pass, it MUST advance to `verified`
   and launch an exact-identity BCR for that same CRP. It MUST NOT fall back to
   a repository, active session, latest proposal, or prior BCR identity.
3. A stale BCR session for the formerly delivered CRP MUST NOT be completed.
   Completion remains valid only when the current revision is `in_review` and
   the review identity matches that CRP revision.

Proposals transition through the defined lifecycle via deterministic operator commands:
- **`Proceed` / `Proceed <ID>`**: **Single-step status increment**. Deterministically advances matching proposal(s) forward by exactly one discrete state along the flat lifecycle continuum (`suggested` $\rightarrow$ `in_progress` $\rightarrow$ `verified` $\rightarrow$ `in_review` $\rightarrow$ `completed` $\rightarrow$ `pushed`).
- **`do <all, #n, #n-#m> Proposals`**: **Sets flow switches!** Specifically activates the **`-DOIT` switch** (`always-proceed = $true`), bypassing Gate 1 planning pauses and executing continuously through `in_progress` and verification until the downstream Review Decision checkpoint (Gate 2) is reached per `RULE-EFF-004`.
- **`hold <all, #n, #n-#m> Proposals`**: Sets the **`held` disposition** with a mandatory reason, suspending active work at its current state. Pauses all active flow switches. (Supersedes legacy `defer`).
- **`continue <all, #n, #n-#m> Proposals`**: **Reactivation action** that clears the `held` disposition and restores the proposal to active flow at its suspended state (`resume` remains supported as an alias). Continue is an operator action, NOT a milestone or status.
- **`COMPLETE` / `COMPLETE ALL`**: Records a completed visual review, creates local commits, and advances the reviewed proposal to `completed`. It never pushes to a remote.
- **`PUBLISH`**: Publishes only a preflighted cohort of `completed` proposals and `LCM_Inventory` to their remotes in lockstep (`completed` $\rightarrow$ `pushed`). `PUSH` remains a backward-compatible command alias. Suggested, in-progress, verified, and uncommitted items are strictly excluded.
- **`withdraw <all, #n, #n-#m>`**: **Administrative ticket withdrawal at Gate 1**. Indicates the proposal is dropped, infeasible, or superseded during intake, scoping, or planning ratification. Zero working-tree modifications, zero code reverts, and zero rule modifications occur. The proposal transitions to terminal disposition `withdrawn` (`cancelled` supported as legacy alias) and all active flow switches are unconditionally turned **OFF**.
- **`reject <all, #n, #n-#m>`**: **Implementation rejection at Gate 2**. Indicates the physical implementation or review failed visual inspection, automated verification, or operator acceptance during the `verified` / `in_review` checkpoint. Actively rolls back and undoes working-tree modifications introduced by the proposal (for batches/cohorts, reverts all proposals in the cohort back to the clean pre-CRP baseline). The proposal transitions to terminal disposition `rejected` and all active flow switches are unconditionally turned **OFF**.
- **`give open Proposals`**: Returns numbered list of active proposals (`#n`).
- **`give repos under review`**: Displays repositories with uncommitted changes, their BC5 review status, and commit readiness.

### RULE-LCM-003: Review Granularity Controls
The review frequency is governed by `review_granularity` in `LCM_Inventory`:
- **`tight` (Default)**: Implements each proposal incrementally with intermediate test runs and a **dedicated BC5 review stop per proposal**. In accordance with `RULE-DEC-005.4`, remote pushes unconditionally reset review granularity to `tight`.
- **`coarse`**: Executes all proposals in the batch, runs automated quality gates, then presents a **single BC5 review stop** for the combined changes across the repository before commit.
- **Idempotent Single-Window Review Invariant**: A review stop `MUST NOT` open a duplicate window or redundant tab if the comparison or proposal is already open or currently being reviewed. In Beyond Compare 5, re-invoking review for an open comparison must simply refresh the existing session/tab in place and bring it to focus; opening two windows for the same comparison is strictly prohibited.
- Can be set via `set review granularity <coarse|tight>` or inline `do #1-#3 Proposals --tight`.

### RULE-LCM-004: Visual Diff Review & Exemption Scope
- **Governed Repositories & Root Container**: Every governed repository and the Root Container (`Git_Repositories`) `MUST` undergo visual diff review via `BCR.cmd` / `Invoke-MacriumBcrReview.ps1` before commit, subject to authorized exceptions in `RULE-REV-001`.
- **Single-Session Link Review**: In accordance with `RULE-REV-008`, dual-session review is retired. Beyond Compare traverses the workspace links (relative directory symlinks, `RULE-REV-008` item 7) inline within a single review session via `<FollowSymLinks Value="True"/>`, ensuring changes across source code and link-backed governance rules remain inspectable in one unified comparison against the mounted baseline.
- **Privileged Subsystem Data Exemption vs. Tool Scrutiny**:
  - **Dynamic Configuration & Ledger Data Exemption (`RULE-EFF-001`)**: Ledger data, review staging receipts, baseline manifests, telemetry logs, generated artifacts, routine test output, and scratch generation outputs located in `LCM_Inventory` (`data/`, `logs/`, `scratch/`) are auto-accepted mechanical evidence and exempt from visual diff review stops. An operator may request an unfiltered BCR peek at exempt paths; resulting advice is non-blocking.
  - **Executable Tools & Documentation Scrutiny**: All permanent scripts, PowerShell modules, test suites, and architectural documentation located in `LCM_Inventory` (`tools/`, `modules/`, `docs/`, `tests/`, `Cmd/`) are first-class governed LCM software assets and `MUST` undergo visual diff review via `BCR.cmd` / `Invoke-MacriumBcrReview.ps1` prior to commit.

### RULE-LCM-005: Dual-Commit and Push Synchronization Invariant
1. Whenever code changes in a target repository are accepted and committed, `LCM_Inventory` `MUST ALWAYS` be updated (updating proposal state to `completed`, recording review evidence) and **committed immediately**.
2. On any `PUSH`, all completed target repositories and `LCM_Inventory` `MUST` pass a non-mutating lockstep preflight before any remote dispatch. A failed preflight blocks the entire cohort.
3. A cohort coordination bundle MAY declare repository and/or proposal members, dependencies,
   shared semantic deltas, and aggregate verification. It coordinates members but does not
   replace their individual immutable histories.

### RULE-LCM-006: Pause, Resume, and Escape Controls
1. **`LCM OFF` (Emergency Escape Switch)**:
   - Temporarily suspends proposal bundle scaffolding and governance gating to enable immediate emergency remediation of corrupted host configurations or broken environments.
   - Re-activated via `LCM ON` or `resume LCM`.
2. **`Testing OFF` (Deferred Deep Testing Switch)**:
   - Suppresses heavy, multi-minute test cascades (deep Pester DAGs, elevated integration test suites) during rapid interactive development and intermediate Review Decision checkpoints.
   - Syntax validation and fast unit checks still run, but deep testing is strictly deferred to the pre-push quality gate.
   - **Deferred Failure Protocol**: If deep testing encounters errors during pre-push validation, the push is immediately aborted and the failure automatically spawns a formal **`BUG`** proposal bundle in `DOIT` mode (`RULE-LCM-008`).
3. **Push Auto-Reset Invariant (Self-Healing Governance)**:
   - Neither `LCM OFF` nor `Testing OFF` may remain active after publication. Upon any push invocation (`PUSH`, `Invoke-LCM_Push.ps1`), both **LCM Mode** and **Testing Mode** `MUST` unconditionally reset to `ON` (`active`).

### RULE-LCM-007: Flat Lifecycle Continuum, Sync Points, Dispositions & CM Plan Archive Invariant
1. **Single-Dimensional "Flat" Status Continuum**:
   - Status is strictly single-dimensional. Multi-dimensional status architectures (such as conflicting `progress_state` vs `state` where internal state stalled on `approved` while physical progress moved secretly) are prohibited.
   - External status binds the internal state directly to the authoritative flat lifecycle states:
     `suggested` $\rightarrow$ `in_progress` $\rightarrow$ `verified` $\rightarrow$ `in_review` $\rightarrow$ `completed` $\rightarrow$ `pushed` (with exceptional and terminal states `held`, `withdrawn`, `rejected`, `superseded`).
   - The 7 legacy Sync Points (`Suggested` $\rightarrow$ `Scoped` $\rightarrow$ `Decided` $\rightarrow$ `In_Progress` $\rightarrow$ `Verified` $\rightarrow$ `Committed` $\rightarrow$ `Published`) are retained strictly as a historical lineage mapping.
2. **Authoritative Flat Lifecycle States**:
   - **`suggested`**: Initial proposal registration / intake. Proposal bundle scaffolded in `docs/Proposals/`; Gate 1 planning pause.
   - **`in_progress`**: Active implementation underway; continuous code modifications and unit tests executing.
   - **`verified`**: Implementation complete; minimal / automated tests passed; Gate 2 visual diff review stop ready.
   - **`in_review`**: Gate 2 visual diff review stop dispatched via BCR; awaiting operator review inspection.
   - **`completed`**: Gate 2 visual review accepted; review receipt filed in `reviews/`; local Git commit created.
   - **`pushed`**: Walkthrough archived in CM; lockstep preflight verified; remotes synchronized (`pushed` / `published`).
3. **Dispositions vs. Status**:
   Dispositions and Plan State are not part of any CM-flow rule as separate dimensions, but are conditions or markers resulting from status and actions:
   - **`BUG`**: A disposition (not a substitute term for CRP). When assigned to a proposal, it sets flow switches to force flow exceptions—specifically activating the **`-DOIT` switch** (`always-proceed = $true`), bypassing Gate 1 planning pauses, while halting at Gate 2 visual review (`RULE-LCM-008`).
   - **`held`**: An exceptional disposition suspending a proposal at its current state. There is NO `defer` action or status anymore—it is simply `held`. When `held`, active flow switches are paused. Cleared by the `continue` action (with `resume` as alias).
   - **`approved`**: A disposition recorded at milestones (specifically at Gate 1 plan approval, and Gate 2 review acceptance).
   - **`completed`**: Disposition indicating completed review and commit prior to or at `pushed`.
   - **`withdrawn`**: Terminal administrative disposition at Gate 1 indicating ticket withdrawal (proposal dropped, infeasible, or superseded during intake, scoping, or planning ratification). Involves **zero code reverts**, zero working-tree modifications, and zero rule modifications. Reaching `withdrawn` unconditionally turns **OFF** all active flow switches (`cancelled` supported as legacy alias).
   - **`rejected`**: Terminal implementation disposition at Gate 2 indicating rejection of physical modifications during visual diff review (`verified` / `in_review` checkpoint). Actively triggers **rollback and removal of uncommitted working-tree modifications** introduced by the proposal back to the clean pre-CRP baseline (or full cohort rollback for batches). Reaching `rejected` unconditionally turns **OFF** all active flow switches.
4. **Governed Flow Switches**:
   Flow switches modify execution behavior and velocity across lifecycle states:
   - **`-DOIT`** (`always-proceed = $true`): Activated by `do` command or `BUG` disposition. Bypasses Gate 1 planning pause and executes continuously through `in_progress` to `verified`.
   - **`-Force`**: Authorizes only the Gate 2 visual-review exception under strict emergency criteria (`RULE-REV-001`).
   - **`-Immediately`**: A distinct, temporary quality-check deferral for an exact recovery cohort containing at least one `BUG-<id>`. It requires an operator-recorded reason describing a severity condition, repair deadlock, loop, race condition, or inability to self-remedy. It does not waive exact identity or Gate 2 review, and ends at the BCR/Gate 2 handoff.
   - **`-MinimalTests`**: Single-cycle execution switch restricting test DAG to fast regression checks (`RULE-LCM-023`).
   - **`-Coarse` / `-Tight`**: Granularity switch controlling single combined review stop per batch (`-Coarse`) vs. stop per proposal (`-Tight`) (`RULE-LCM-003`).
   - **`LCM OFF`**: Emergency escape switch suspending governance scaffolding and gating (`RULE-LCM-006`).
   - **`Testing OFF`**: Deferred deep testing switch suppressing heavy cascades during interactive development (`RULE-LCM-006`).
   - **`ADMINMODE`**: A per-tool design criterion recording whether a tool requires elevation. Setting a tool's Admin value off during redesign marks elevation as no longer required but does not remove any existing auto-elevation code; the redesign must remove obsolete elevation behavior and validate the result. It does not alter lifecycle transitions, testing obligations, review requirements, or rule-change authorization checks.
5. **Mandatory CM Plan & Walkthrough Archival**:
   - All Markdown implementation plans and execution walkthroughs `MUST` be persistently archived in the proposal bundle directory under:
     - `LCM_Inventory/docs/Proposals/CRP-{ID:03d}-[Slug]/Implementation_Plan.md`
     - `LCM_Inventory/docs/Proposals/CRP-{ID:03d}-[Slug]/Walkthrough.md`
   - Explicit relative links `plan_path` and `walkthrough_path` `MUST` be recorded in the authoritative proposal ledger (`proposals.db`; transitional fallback `proposals.json`).
6. **Authoritative Flat Lifecycle Matrix & State Diagram**:

   #### A. Canonical Flat Lifecycle Matrix

   | Canonical State | Operator Action | Dispositions at State | Active Flow Switches | CM Side Effect & Invariant |
   |:---|:---|:---|:---|:---|
   | **suggested** | `suggest` | `BUG` (sets `-DOIT`) | Default | Bundle scaffolded in `docs/Proposals/`; Gate 1 pause. |
   | **in_progress** | `start` / `do` (sets `-DOIT`) | — | `-DOIT` (if `do`/`BUG`) | Active code modification; unit tests executing. |
   | **verified** | `verify` / `bcr` | — | `-MinimalTests` (optional) | Implementation complete; tests pass; Gate 2 BC5 review ready. |
   | **in_review** | `bcr` / review open | — | Default | Gate 2 BC5 review active in Beyond Compare; awaiting operator disposition. |
   | **completed** | `reviewed` / `commit` / `COMPLETE` | `approved`, `completed` | `-Force` (if authorized) | Review accepted; receipt in `reviews/`; local Git commit created. |
   | **pushed** | `publish` / `push` | `completed` | Auto-Reset (`ON`) | Walkthrough archived; lockstep preflight passed; remotes pushed. |
   | **[Condition] held** | `hold` | `held` | Paused | Work suspended; reason recorded in CM ledger. Cleared by `continue` (`resume`). |
   | **[Terminal] withdrawn** | `withdraw` (`cancel`) | `withdrawn` | Turned OFF | Administrative withdrawal at Gate 1; zero working-tree modifications; zero code reverts. |
   | **[Terminal] rejected** | `reject` | `rejected` | Turned OFF | Implementation rejection at Gate 2; working-tree modifications actively rolled back to pre-CRP baseline. |
   | **[Terminal] superseded** | `supersede` | `superseded` | Turned OFF | Replaced by a successor proposal; historical link preserved. |

   #### B. Canonical Flat Lifecycle State Diagram

   ```mermaid
   stateDiagram-v2
       direction TB

       [*] --> Suggested: Intake (suggest / CRP / BUG)

       %% Gate 1: Intent & Specification Acceptance
       Suggested --> In_Progress: Advance / Proceed / DO / Accept (Gate 1)

       %% Implementation & Verification
       In_Progress --> Verified: Advance / Proceed / Verify Tests Pass

       %% Gate 2: Beyond Compare Visual Review
       Verified --> In_Review: Advance / Proceed / Open Review (BCR)

       %% Gate 2 Acceptance & Completion
       In_Review --> Completed: Advance / Proceed / Accept Review (Gate 2)
       Verified --> Completed: Accept Review / Fast Complete (Authorized)

       %% Publication
       Completed --> Pushed: Publish / Push to Remote (PUSH)
       Pushed --> [*]

       %% Exception Flow: HELD Suspension & Direct Advance
       In_Progress --> Held: hold / pause
       Verified --> Held: hold / pause
       In_Review --> Held: hold / pause
       Held --> In_Progress: Advance / resume / reopen

       %% Exception Flow: Gate 1 Administrative Withdrawal (Zero Reverts)
       Suggested --> Withdrawn: withdraw / cancel (Zero Reverts)

       %% Exception Flow: Gate 2 Implementation Rejection (Rollback to Baseline)
       In_Progress --> Rejected: reject (Rollback to Baseline)
       Verified --> Rejected: reject (Rollback to Baseline)
       In_Review --> Rejected: reject (Rollback to Baseline)

       %% Supersession (Active Successor Linked)
       Completed --> Superseded: supersede (Successor linked)

       Withdrawn --> [*]
       Rejected --> [*]
       Superseded --> [*]
   ```

### RULE-LCM-008: BUG Disposition, DOIT Mode & Review Decision Non-Circumvention Baseline
1. **Flow Exception via `BUG` Disposition**: When a proposal is assigned the `BUG` disposition (whether reported by the operator or self-discovered during test execution), it sets flow switches to force flow exceptions. Specifically, it automatically activates the **`-DOIT` switch** (`always-proceed = $true`).
   - The agent scaffolds the proposal bundle (`docs/Proposals/BUG-<nnn>-[Slug]/`) and immediately executes code modifications, script adjustments, and unit verification tests continuously without pausing for a Gate 1 planning approval.
2. **Review Decision Non-Circumvention Baseline & Authorized Exceptions**:
   - By default, even a critical or urgent proposal with disposition `BUG` halts at the Review Decision checkpoint (Gate 2) upon reaching state `verified`.
   - Once the fix is verified in the working tree and logged in `Walkthrough.md`, the agent dispatches the visual review session (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`) and awaits operator review disposition.
   - **Authorized Gating Exceptions (`RULE-REV-001`)**: Review gate confirmation may be bypassed only if:
     1. The user explicitly instructs (`IMMEDIATELY`, `FORCE`) to advance directly into implementation or commit.
     2. A critical system bug impedes the intended flow and leads to an unavoidable loop/recursion that the user cannot avoid or fix, bound strictly by the 2-attempt loop breaker (`RULE-LCM-017`).
     - In either case, the bypass justification `MUST` be logged in the proposal bundle and Configuration Management ledger.

### RULE-LCM-009: Scope and Version-Explicit CRP Naming Standard
1. **Canonical Directory Bundle Convention**: All Change Request Proposals (CRPs) `MUST` follow the standardized bundle directory structure:
   `docs/Proposals/<nnn>_CRP-[Slug]/` (since CRP-359 revision 3, operator 2026-11-18; before: `CRP-<nnn>-[Slug]/`, all existing folders renamed) containing `Specification.md`, `Implementation_Plan.md`, and `Walkthrough.md`. Since CRP-359 the files carry the item ID: `Specification <ID>.md`, `Implementation Plan <ID>.md`, `Walkthrough <ID>.md` (e.g. `Specification BUG-344.md`), so editor tabs identify the item; bundles closed before CRP-359 keep the legacy names, and tools resolve the new name first, the legacy name as fallback. Elsewhere in the rules, `Specification.md`, `Implementation_Plan.md` and `Walkthrough.md` denote these documents.
   - `nnn`: Universal monotonic sequence integer zero-padded to at least 3 digits (e.g. `018`, `119`), matching the proposal ledger `id` 1:1.
   - `[Slug]`: Descriptive kebab-case intent description.
   - The folder name starts with the number so that folders sort by number across CRPs and BUGs (shared counter); displays such as the Control Hub table show the item as `<nnn>_<Kind>` (e.g. `365_BUG`); ledger IDs, commands and document names keep `CRP-<nnn>` / `BUG-<nnn>`.
2. **Mandatory Header & YAML Metadata**: Every CRP specification `MUST` include standardized metadata matching `RULE-LCM-012.3`:
   - `CRP-ID`: Sequential unique identifier (e.g. `CRP-331`).
   - `Title`: Concise descriptive title.
   - `Scope`: Target repository or subsystem boundary.
   - `Version`: Target release baseline or affected version range.
   - `Affected-Repos`: Array of modified repositories.
   - `Status`: Current lifecycle state (`suggested`, `in_progress`, `verified`, `in_review`, `completed`, `pushed`, etc.).
   - `Priority`: Integer priority (0–10).
   - `App-ID`: Active App identifier when applicable (`App: #`).
3. **Legacy Flat File Fallback**: Historical CRPs (e.g. `CRP-001` through `CRP-017`) authored as flat `.md` files remain valid and governed under `RULE-LCM-020` Mode 3 (Legacy Fallback).

### RULE-LCM-010: Mandatory Self-Discovered Bug Registration Invariant
1. **Mandatory Self-Discovery Reporting**: Whenever the AI agent discovers a bug, syntax defect, unhandled runtime exception, parser failure, or regression in a permanent tool, platform script, shared module, or web UI during development, testing, or tool execution (including deferred deep testing failures per `RULE-LCM-006`), the AI agent `MUST` formally register a Bug Report in `LCM_Inventory/data/proposals/proposals.db` (via governed tools; `proposals.json` serves as transitional fallback) and scaffold the accompanying proposal bundle.
2. **Immediate Remediation in `DOIT` Mode**: The self-discovered bug transitions directly into `DOIT` mode to diagnose and resolve the failure, but remains bound by the Review Decision Non-Circumvention Invariant (`RULE-LCM-008`).
3. **Prohibition of Silent In-Place Hotfixing**: The AI agent `MUST NOT` silently patch defects in permanent tools without registering a formal BUG entry in the Configuration Management ledger.
4. **Version Alignment Exception**: A declared version that deviates from the CM-mandated version is not a bug in the sense of this rule; its alignment is never registered as a BUG or CRP (`RULE-REV-007` item 4).

### RULE-LCM-011: Scope and Version-Explicit Bug Report Naming Standard
1. **Canonical Bug Bundle Directory Convention**: All formal Bug Reports `MUST` follow the standardized bundle structure:
   `docs/Proposals/<nnn>_BUG-[Slug]/` (folder and display form as in RULE-LCM-009) containing `Specification.md`, `Implementation_Plan.md`, and `Walkthrough.md` (named with the item ID as in RULE-LCM-009).
   - `nnn`: Universal monotonic sequence integer zero-padded to at least 3 digits (e.g. `024`, `092`), sharing the exact same sequence counter as CRPs and matching the proposal ledger `id` 1:1.
2. **Mandatory Frontmatter Metadata**: Every Bug Report `MUST` include explicit frontmatter fields:
   - `Bug-ID`: Sequential unique identifier sharing the sequence counter with CRPs (e.g. `BUG-024`, `BUG-092`).
   - `Scope`: Affected repository or subsystem boundary.
   - `Version`: Target release baseline (e.g. `10.0.0`).
   - `Affected-Repos`: Array of modified repositories.
   - `Severity`: Impact assessment (`Low`, `Medium`, `High`, `Critical`).
   - `Status`: Lifecycle status (`Open`, `In-Progress`, `Completed`).
   - `Root-Cause`: Concise explanation of failure mechanics.
3. **Legacy Flat File Fallback**: Historical Bug Reports (e.g. `BUG-024` through `BUG-094`) authored as flat `.md` files remain valid and governed under `RULE-LCM-020` Mode 3 (Legacy Fallback).

### RULE-LCM-012: Mandatory Scope-and-Version Explicit CRP Specification Generation Invariant
1. **Mandatory Standalone Specification**: Whenever proposing, designing, or implementing new features, tools, workflows, architectural enhancements, or governance policies, the AI agent `MUST` author a formal, standalone Scope-and-Version Explicit Change Request Proposal specification (`Specification.md`) within its proposal bundle in `LCM_Inventory/docs/Proposals/` before or alongside ledger registration.
2. **Prohibition of Orphan Feature Proposals**: Proposing or executing features or tool modifications without an authoritative, permanent proposal bundle in `LCM_Inventory/docs/Proposals/` is strictly prohibited. Every non-bug feature proposal in `proposals.db` `MUST` link to a valid `bundle_id` matching an existing CRP bundle.
3. **Silent Specification YAML Synthesis & Insertion Invariant**:
   - A missing `Specification.md` file or missing ` ```yaml ` frontmatter fence `MUST NOT` cause fatal transition failure during proposal lifecycle operations (`advance`, `do`, `verify`, `accept`).
   - Tooling (`ProposalSpecificationState.psm1`) `MUST` automatically scaffold the proposal bundle directory if absent, synthesize the standardized ` ```yaml ` frontmatter fence populated from authoritative proposal ledger metadata (`CRP-ID`, `Title`, `Scope`, `Status`, `Plan-State`, `Progress-State`, `Priority`, `App-ID`, etc.), and silently inject the block directly below the H1 heading.
   - If the YAML block exists but lacks individual required metadata keys, tooling `MUST` silently append the missing key-value pairs derived from ledger properties.
   - If ambiguous, duplicate, or conflicting YAML keys are detected within `Specification.md` that cannot be deterministically resolved against ledger properties, tooling `MUST` halt execution, present raw diagnostic evidence, and request operator triage.

### RULE-LCM-013: Mandatory Pre-Push Gemini AI & Knowledge Base Synchronization Invariant
1. **Mandatory Automated Pre-Push Execution**: Every `PUSH` operation executed via `Invoke-LCM_Push.ps1`, whether multi-repository or targeting a single repository (`-Repositories <repo>`), `MUST` automatically execute the `Update-Gemini.ps1` pipeline prior to pushing commits to remote Git repositories. Direct manual `git push` invocations that bypass `Invoke-LCM_Push.ps1` are prohibited.
2. **Context & Rules Mirroring Parity**: This guarantees that all canonical LCM rules (21 files, [`LCM_AI/docs/LCM_Rules_Gemini_Export.md`](../../docs/LCM_Rules_Gemini_Export.md)), plain-text `.txt` mirrors, tool catalogs, and full workspace knowledge base exports (`D:\GDrive\LCM`) are 100% synchronized with the pushed Git baseline at the moment of remote dispatch.
3. **Automated Export Commit**: If the `Update-Gemini` pipeline updates the consolidated rules export in `LCM_AI`, those changes `MUST` be staged and committed immediately before dispatching the push to `origin/main`.
4. **Publish Is Not Push - Readiness of Every Published Repository** (CRP-406, operator 2026-12-15): `PUBLISH` is the governed release step; a push is only the Git action inside it. Every `PUBLISH` `MUST` run the general readiness check (`Test-GeneralReadiness.ps1`) for every repository it publishes, before that repository's remote is created or pushed; a repository that fails is not published (reported with its failing gates; LCM core failures block the cohort, so no item moves to `pushed`). The check covers the repository's own files only (nested repositories excluded). `Invoke-LCM_Push.ps1` enforces it; there is no bypass switch.

### RULE-LCM-014: Dual-Gate Architecture & CRP Planning Gate Invariant
1. **CRP Birth in SUGGESTED State**: For any non-bug Change Request Proposal (`CRP`), the proposal `MUST` birth in the **`SUGGESTED`** state under the Normal Review Cycle.
2. **Gate 1 Planning Halt**: The AI agent `MUST` scaffold the Proposal Bundle directory, register the entry in `proposals.db` (with transitional fallback `proposals.json`), present the plan, and `UNCONDITIONALLY HALT`. No source code, permanent script, configuration, or test file may be modified, created, or deleted while at Gate 1, unless explicitly instructed (`IMMEDIATELY`, `FORCE`) by the operator per `RULE-REV-001`.
3. **Gate 1 Activation Triggers**:
   - **`Proceed`**: Advances state from `SUGGESTED` $\rightarrow$ `IN_PROGRESS` in the Normal Review Cycle (interactive checkpoints if open questions or design alternatives exist).
   - **`do` / `do <ID>`**: Advances state to `IN_PROGRESS` and activates **`DOIT` Mode** (`always-proceed = $true`), executing planned modifications continuously until the Review Decision checkpoint is reached per `RULE-EFF-004`.
4. **Strict Dual-Gate Lifecycle**:
   - **Gate 1 (Planning Gate)**: Propose solution / Register proposal bundle & plan $\rightarrow$ `STOP` and await explicit operator direction (`Proceed` or `do`). (BUGs bypass Gate 1 into `DOIT` mode).
   - **Review Decision Checkpoint (BC5 Review / Gate 2)**: Implement approved changes $\rightarrow$ Present visual diffs / walkthrough / BC5 review $\rightarrow$ `STOP` and await operator review disposition. Mandatory for all proposals, subject strictly to the two authorized exceptions in `RULE-REV-001`.
5. **Specification Acceptance Authority**: At Gate 1, `Specification.md` is the authoritative proposal contract and the only bundle document requiring formal operator acceptance. `Implementation_Plan.md` and `Walkthrough.md` are supplementary design and evidence records; they neither withhold nor replace Specification acceptance. The ledger MUST retain the accepting operator, timestamp, accepted Specification path, and any stated acceptance scope.

### RULE-LCM-015: Strict Intake Classification Gate
1. **Intake Signal Classification**:
   - `CRP:` designator indicates a Change Request Proposal: enters `SUGGESTED` state and halts at Gate 1.
   - `BUG:` designator indicates a Defect Report: enters `DOIT` mode immediately and executes directly to the Review Decision checkpoint.
2. **Priority Ordering**: Numeric priority from $0$ through $10$ affects execution order in batch queues; equal-priority items may receive an advisory technical sequence. Priority never authorizes bypassing the Review Decision checkpoint.

### RULE-LCM-016: Deterministic Lifecycle Command Invariants
1. **`Proceed` / `Proceed <ID>`**:
   - Deterministic single-status pulse: advances the target proposal forward by exactly **one discrete state**.
   - Gate 1: `suggested` $\rightarrow$ `in_progress`.
   - Review Decision: `in_review` $\rightarrow$ `completed` (satisfies review, records audit disposition, increments SemVer, and commits to local Git).
2. **`do <ID>` / `do <batch>`**:
   - Activates **`DOIT` Mode** (`always-proceed = $true`), running all planned tool operations continuously from Gate 1 to the Review Decision checkpoint.
3. **`COMPLETE <CRP-ID|BUG-ID|repository|cohort>` / `COMPLETE ALL`**:
   - Records review completion, creates a local commit, and transitions the exact staged proposal,
     resolved repository scope, or declared cohort to `COMPLETED`.
   - The staging manifest MUST identify the resolved CRP/BUG, repository, or cohort. Completion
     MUST refuse only when that scope is unresolved or ambiguous.
   - Before committing, the operator-facing result MUST list the exact changed files and disclose
     any scope amendment, linked BUG, or cohort membership.
   - Never invokes a remote push.
   - One accepted workspace review covers every governed repository. `COMPLETE <ID>` commits each governed repository with committable changes: the other repositories first, each as a resolved cross-repository review obligation, the primary (origin) repository last, which moves the item to `completed` (BUG-351, CRP-346).
   - `completed` confirms the completion and is no boundary: `COMPLETE` on a `completed` item commits the governed repositories that are still uncommitted, as obligations, without a lifecycle change. Changes in the item's origin repository belong to a new revision (`reinstate`) (CRP-346).
4. **`PUSH`**:
   - Pushes only `COMPLETED` proposal repositories in a preflighted cohort with `LCM_Inventory`.
   - A cohort member that is missing, lacks a remote, or is not ahead blocks all remote dispatch.
   - Enforces the Push Auto-Reset Invariant (`RULE-LCM-006`): resets `LCM Mode` and `Testing Mode` to `ON`.

### RULE-LCM-017: Autonomous System Exception Boundary & 2-Attempt Loop Breaker
1. **Autonomous Exception Scope**: As a sole exception to `RULE-LCM-016`, the AI agent is permitted to assume an implicit `PROCEED` to immediately remediate a self-discovered or runtime-generated `BUG` `ONLY IF` all of the following conditions are simultaneously met:
   - **Critical System/Transport Behavior**: The defect represents a severe runtime blocker directly disrupting operations (e.g., REST daemon socket drops on Port 9876, IPC transport failures, or blocking background daemon aborts).
   - **Within Agent Capability**: The root cause is definitively identified and remediable within the agent's direct operational scope.
   - **No Architectural Redesign**: The fix requires no architectural redesign, schema changes, or breaking API alterations.
   - **Net Positive Impact**: The fix will not create cascading side-effects or regressions exceeding the problem being solved.
2. **Mandatory 2-Attempt Loop Breaker**:
   - If two (2) consecutive attempts to fix a runtime defect or launch an operational action fail, the autonomous `PROCEED` exception is **immediately and irrevocably revoked**.
   - When an operational command, tool dispatch, or GUI launch fails on Attempt 1, at most ONE direct alternative may be attempted (Attempt 2). If Attempt 2 also fails, the agent `MUST HALT` immediately, report the exact raw diagnostic evidence to the operator, and await explicit instructions.
   - Cascading through speculative launch mechanisms (such as background tasks, CIM process creation, cmd start wrappers, or ad-hoc scheduled tasks) is strictly prohibited.
   - The agent `MUST` mark the blocked item in the ledger, document the failure telemetry, and yield full control back to the operator.

### RULE-LCM-018: Credit Exhaustion & Batch Execution Granularity Guard
1. **Batch Size Safety**: Multi-item batches `MUST` be segmented into manageable, verifiable increments to prevent credit, context, and token exhaustion.
2. **Discrete Review Boundaries**: Each approved proposal or tight batch `MUST` reach a stable, verifiable state before proceeding to subsequent items, guaranteeing that uncommitted or partially modified code never leaves the workspace in an unrecoverable state.

### RULE-LCM-019: Active App Context Inheritance & Automated Tripartite Synthesis on COMPLETE
1. **Active Context Inheritance (`Workon:`)**:
   - When an active App context is set via `Workon: A<#>` (e.g. `Workon: A1`), all subsequent Change Request Proposals (`crp: ...`), Bug Reports (`bug: ...`), and tasks generated during this focus `MUST` automatically inherit the active `app_id` (e.g. `"App: 1"`) in the proposals ledger (`proposals.db`; transitional fallback `proposals.json`).
   - When set to `Workon: Architecture` or cleared (`Workon: Base`), proposals are recorded with `app_id: $null` (foundational system scope).
2. **Automated Tripartite Synthesis upon `COMPLETE`**:
   - The `COMPLETE <id>` command serves as the authoritative local lifecycle trigger that concludes an App increment.
   - Upon `COMPLETE`, the conclusive architecture decisions, technical requirements, and code manifests associated with the proposal `MUST` be synthesized into the repository's tripartite documentation under the designated `App: #` section:
     - Architectural summary $\rightarrow$ `Architecture.md` under `## App: #`
     - Normative invariants $\rightarrow$ `Requirements.md` under `## App: #`
     - Manifest table $\rightarrow$ `Implementation.md` under `## App: #`
3. **Multi-App Problem Resolution Gating**:
   - For multi-App bugs (`BUG-###`), the proposal `MUST` explicitly declare `primary_app` (root cause) and `affected_apps` (blast radius).
   - The bug cannot be marked `completed` or `committed` until the unit tests of the primary App *and* the integration tests of all affected Apps pass 100%.
   - On `COMPLETE`, documentation updates are synthesized across all affected App sections in a single atomic step.

### RULE-LCM-020: Proposal Bundle Directory Architecture, Dual Lifecycle & Git Object Document Retrieval
1. **Self-Contained Proposal Directory Bundles**:
   - Every proposal across the workspace (whether LCM core or child repository feature) `MUST` be stored in a dedicated proposal bundle directory:
     `docs/Proposals/CRP-<nnn>-[Slug]/` (or `BUG-<nnn>-[Slug]/`).
   - Each proposal bundle directory `MUST` contain three standardized Markdown documents:
     - `Specification.md` (Domain intent, problem statement, requirements, architectural tradeoffs, and metadata header)
     - `Implementation_Plan.md` (Technical file diff breakdown, component plans, and verification strategy)
     - `Walkthrough.md` (Execution receipts, test execution logs, before/after evidence, and operational verification)
2. **Pre-Push Working Tree Lifecycle**:
   - During proposal authoring, implementation planning, active coding, and review gating, the proposal bundle directory lives in the local repository working tree and is directly queryable by developers, CLI tools, and the CM Control Hub.
3. **Post-Push Working Tree Purge Invariant**:
   - Upon `Invoke-LCM_Push.ps1` (or push workflow execution):
     - The target repository head commit SHA `MUST` be captured and recorded in the proposals ledger (`proposals.db`; transitional fallback `proposals.json`) (`commit_sha: "<SHA>"`).
     - The remote GitHub tree link `MUST` be generated and recorded (`github_url: "<URL>"`).
     - The completed local proposal bundle directory `MUST` be purged from the working tree, ensuring 0 dead or redundant proposal directories remain in the working tree.
4. **Dual-Mode Document Retrieval Protocol (`Get-LcmProposalDocument`)**:
   - Tools, scripts, and dashboards `MUST` resolve proposal documents using the dual-mode resolution protocol:
     - **Mode 1 (Live Disk)**: If the bundle directory exists on disk (`Test-Path`), read content directly from the working tree.
     - **Mode 2 (Git Object Extraction)**: If the local directory has been purged, extract document content directly from the local repository Git object store using `git -C <RepoPath> show "<commit_sha>:<bundle_dir>/<file>"`.
     - **Mode 3 (Legacy Fallback)**: For pre-CRP-162 historic proposals, fall back to flat `plan_path` and `walkthrough_path` targets.

### RULE-LCM-021: Tool & Macro Synchronization Invariant
1. **Synchronous Macro Maintenance**: Whenever any tool, trampoline command (`.cmd`), alias, or CLI parameter interface is added, renamed, refactored, or deprecated across the workspace:
   - The authoritative macro reference in `macro-definitions.md` (`.agents/rules/macro-definitions.md`) `MUST` be updated synchronously within the same proposal or commit increment to reflect accurate tool names, current aliases, and available parameters.
   - Obsolete tool references (such as deprecated script paths or legacy trampolines) `MUST NOT` be retained as primary commands.
2. **Antigravity IDE Bare-Word Precedence**:
   - In Antigravity IDE environments, bare-word command invocations (`ToolExplorer`, `ShowTools`, `tools`, `ar`, `bcr`, `COMPLETE`, `PUSH`, `DO <#>`) `SHALL` be documented as the primary macro syntax to prevent collisions with the IDE's interactive context attachment menu triggered by `@`.
   - The `@` prefix remains recognized as a backward-compatible alias.

### RULE-LCM-022: Atomic Edit Consolidation & Editor Review Safety Invariant
1. **Single-Edit Atomic Consolidation**:
   - The AI agent `MUST` consolidate all modifications to any single target file into **one single comprehensive edit per user turn**.
   - The AI agent `MUST NOT` issue rapid back-to-back sequential edits to the same file across consecutive tool calls or turns without explicit user review and confirmation.
   - When updating multiple non-contiguous blocks of a file, the agent `MUST` use `multi_replace_file_content` in a single unified tool call rather than multiple separate calls.
2. **Editor Review Queue Non-Stacking Invariant**:
   - To prevent stacked diff review decorations and ambiguous chronological review banners in the IDE, the AI agent `MUST NOT` re-modify a file that has an unreviewed pending diff in the editor.
   - Prior to modifying any file that was touched in the preceding turn, the agent `MUST` verify that the user has accepted or dismissed the review.
3. **Buffer Clobber Prevention**:
   - The agent `MUST` ensure `"files.autoSave": "off"` is maintained in workspace settings (`.vscode/settings.json`), preventing the IDE from auto-saving stale in-memory editor buffers over freshly written disk files.

### RULE-LCM-023: Minimal Tests Single-Cycle Execution Switch & State Reflection Invariant
1. **Single-Cycle Ephemeral Scope**:
   - The `-MinimalTests` switch provides a single-cycle execution mode restricting the Test Readiness gate to fast hygiene checks (PowerShell AST parsing, Python compilation, UTF-8/line-ending validation, and English language checks).
   - Heavy test cascades (elevated integration suites, Session 0 harnesses, deep subsystem DAGs) are skipped during the single active proposal or declared batch execution.
   - Upon completion of the target item's readiness check, review submission, or turn conclusion, testing scope unconditionally auto-resets to standard full verification (`full`). Minimal testing `MUST NOT` persist as an ambient workspace state.
2. **Authoritative State Field Representation**:
   - When an item is verified and completed under `-MinimalTests`, its authoritative **`state`** (not status) attribute in `LCM_Inventory/data/proposals/proposals.db` `MUST` explicitly record `"state": "completed"`, with metadata attribute `"test_scope": "minimal"` (`proposals.json` transitional fallback).
   - The CM Control Hub and status displays render this state with distinct indicator chips (`COMPLETED ⚠️ MINIMAL`) to provide transparent operator visibility into verification depth.
3. **Audit Ledger & Review Evidence**:
   - Every activation of Minimal Tests `MUST` record an entry in `LCM_Inventory/logs/cm_activity.log` and capture `"test_scope": "minimal"` in the generated review receipt (`LCM_Inventory/data/reviews/review_*.json`).

---

### RULE-LCM-024: Mandatory Pre-Handoff Verification & Zero-Assumption Testing Invariant
1. **Pre-Handoff Verification Gate**: Before advancing any proposal to `verified`, proposing Gate 2 visual review, or handing the turn back to the operator:
   - The AI agent `MUST` validate every created or modified script, module, or configuration file using its language's native AST parser, compiler, or structural validator per the `mandatory-pre-handoff-syntax-gate` in `InvariantRules.md` (PowerShell `ParseInput`, Python `py_compile`, Go `go vet`/`go build`, JSON `ConvertFrom-Json`). Zero syntax errors or parse warnings are tolerated.
   - The AI agent `MUST` execute the relevant unit test suites (Pester, pytest, or readiness scripts).
2. **Zero-Assumption Testing Invariant**:
   - The AI agent `MUST NOT` skip tests or assert that code is valid, ready, or functional based on visual inspection alone.
   - Declaring or reporting completion, review readiness, or success without executing mechanical verification is strictly prohibited.

### RULE-LCM-025: Temporary Specification Absorption and Semantic-Delta Restart
1. CRP/BUG bundles are temporary active specifications. On push, delivered behavior is absorbed
   into the affected repository baseline documentation while ledger and history evidence remain
   retained.
2. When further work is needed after push, the same identifier MUST reopen at `suggested` with a
   forward-only revision event; creating a replacement CRP solely to revise the prior work is not
   required.
3. A semantic change to an active specification MUST restart each affected CRP at `suggested`,
   record the declared semantic delta, and require review/testing only for that delta. Previously
   valid, unaffected evidence remains historical evidence.
4. `ShowCM` is both the lifecycle overview and requested state-navigation surface. It MUST expose
   state-appropriate accept/reject actions and repository, cohort, and complete forms. Managed
   lifecycle hooks remain retained for governed transitions.

### RULE-LCM-026: Explicit Control-Hub Target and Cohort Action Invariant
1. **Explicit Target Identity**: A Control Hub operation `MUST` identify exactly one target before it is previewed or executed. The target kind is `CRP`, `COH`, or `workspace`; the interface `MUST NOT` infer it from a visible row, previously inspected proposal, or an implicit multi-selection.
2. **Target-Scoped Actions**: CRP actions operate on one CRP. Cohort actions operate on the declared cohort and its current members. Workspace maintenance actions are outside the current CRP/cohort target and `MUST` be visibly separated from lifecycle controls.
3. **Atomic Cohort Lifecycle Actions**: A lifecycle action on a cohort `MUST` evaluate every current member before any mutation. If one member is ineligible, the request `MUST` fail with member-specific reasons and leave every member unchanged. A successful request applies the same permitted transition to all members and records the cohort identity in the audit trail.
4. **Cohort Membership Proposals**: A declared `COH-<prime>` is anchored by its immutable head/prime CRP and may contain that sole head; no minimum number of CRPs applies. Adding or removing non-head members `MUST` preview the complete membership delta and pass all head/prime, open-cohort, identity, and cross-repository validations before mutation. At most one open cohort may exist; Add `MUST` resolve it automatically rather than offer a cohort choice. Creation remains available when an open cohort exists, but creates an inactive cohort; only opening or reopening an inactive cohort is rejected while another cohort is open. Adding when no open cohort exists is rejected. The backend `MUST` recheck this invariant immediately before persistence. Closed cohorts are irrelevant, and inactive does not mean closed. Partial membership changes are prohibited.
5. **FIX Presentation Boundary**: A Control Hub `FIX` action group may provide a unified operator entry point for review-confirmation exceptions, emergency quality deferrals, retirement, and supersession. `-Force` and `-Immediately` retain their distinct eligibility, reason, exact-identity, review, and termination requirements; a common label `MUST NOT` broaden either mechanism.
6. **Control Hub Action Parity**: The Control Hub UI (`CM_CONTROL_HUB.html`) `MUST` maintain operational parity with governed CLI lifecycle actions, exposing an explicit **`Complete ITEM`** (🏁) action alongside `Advance`, `Proceed`, and `Accept` across all active execution states (`in_progress`, `verified`, `in_review`) in `lifecycleActionStates`.

---

### RULE-LCM-027: Strict Proposal Scope Boundary & Anti-Scope-Creep Invariant
1. **Strict Scope Fence**: When implementing, refining, or bug-fixing any proposal (BUG-#, CRP-#), the AI agent `MUST` strictly confine modifications to the explicit clauses declared in the accepted Gate 0 Contract (`Specification.md`).
2. **Prohibition of Incidental Refactoring**: The AI agent `MUST NOT` refactor, replace, or "improve" adjacent, pre-existing mechanisms (such as process launchers, window dispatchers, GUI hooks, or external service bridges) that lie outside the accepted scope, even if the agent perceives them as sub-optimal.
3. **Deficiency Isolation Protocol**: If an adjacent pre-existing subsystem is encountered that is deficient or unsuited for the task, the agent `MUST NOT` modify it in-flight under the active proposal. Instead, the agent `MUST` either:
   - Use documented existing interfaces without altering their implementation, OR
   - Formulate and present an independent, separate proposal (BUG/CRP) to address the adjacent defect after current work is completed or stopped.
4. **Prohibition of Unwarranted Test Cascades**: The agent `MUST NOT` trigger repetitive, speculative test suites (e.g. executing heavy Pester integration runs repeatedly) while debugging minor local issues. Testing must remain targeted, minimal, and proportional to the changes made.

---

### RULE-LCM-028: Question Response & Anti-Overreaction Invariant
1. **Inquiry vs. Instruction Distinction**: When the operator poses a question, it `MUST NOT` cause the AI to do anything except answer.
2. **Prohibition of Implicit Action on Query**: An inquiry—whether exploratory, technical, critical, explanatory (e.g. *"X does not justify Y"*), rhetorical, or phrased as a question (e.g. *"Can you fix X?"*, *"Should we scan Y first?"*)—is an inquiry for explanation, alignment, or clarification. It `MUST NEVER` be treated as an implicit command to alter code, revert changes, delete files, abandon ongoing tasks, or execute workspace mutations.
3. **Requirement for Explicit Direction**: State mutations, code modifications, rollbacks, and file reversions `MUST ONLY` be executed when accompanied by an explicit, affirmative instruction per the `question-response-invariant` in `InvariantRules.md`.

---

### RULE-LCM-029: Boundary Ambiguity & Alternatives Invariant
1. **Mandatory Pause on Ambiguous Boundaries**: Wherever the operational boundary, scope, or resolution path is not explicit or given by the goal contract, the AI agent `MUST` halt autonomous execution immediately per the `boundary-ambiguity-alternatives-invariant` in `InvariantRules.md`.
2. **Presentation of Alternatives**: The AI agent `MUST` present clear, concrete alternatives (with their respective trade-offs) and **WAIT FOR CONFIRMATION** before modifying any workspace files or advancing lifecycle state.
3. **Prohibition of Speculative Extrapolation**: The AI agent `MUST NOT` guess, speculate, or unilaterally assume a boundary (whether leaning toward sweeping maximalist execution or complete abandonment). The operational boundary remains frozen until explicitly confirmed by the operator.

---

### RULE-LCM-030: Session Quiescence & GoodNight / GoodMorning Protocol Invariant
1. **Host-Neutral Session Continuity Architecture**:
   - The workspace maintains a single, host-neutral session continuity layer in repository files under `.agents/`:
     - **Charter and Decisions (Long-Lived)**: Anchored in `.agents/ACTIVE_CONTEXT.md` (and host workplans).
     - **Session State & Next-Step Handoff (Per-Session)**: Standardized schema in `.agents/ACTIVE_SESSION.md`, tracking workspace status, global timestamps, and per-host session blocks (Antigravity, Claude, etc.).
     - **Learned Advice (Binding / Guidance)**: Unified entries in `.agents/LEARNED_ADVICE.md`.
     - **Per-CRP Evidence**: Confined strictly to proposal bundles (`docs/Proposals/CRP-nnn/`).
   - **Host-Native Memory Pointers**: Host-private memory systems (Claude auto-memory, Antigravity project context) `MUST` store pointers only. Disk files are the sole authoritative truth.
   - **Independent Host Execution**: Each AI host performs its own session handoff against this layer. A host writes only its own session section in `.agents/ACTIVE_SESSION.md` and candidate advice in `.agents/LEARNED_ADVICE.md`. It `MAY` change another host's adapter files (e.g. `GEMINI.md`, `.agents/skills/`, `.claude/`) only to carry out an accepted CRP/BUG, and `MUST` announce such a change in its own session section (CRP-350).
   - **No Host-Exclusive Open Items**: While one host is working, every open item `MUST` be executable by that host; no item may wait for one specific other host (CRP-350).
   - **Non-Concurrent Operation**: Concurrent host execution in the same workspace is prohibited; the operator coordinates turns. One-sided modifications `MUST` be announced. Physical data stored on disk wins every contest.

2. **Quiescent State Invariant**:
   - Following the execution of an end-of-day sequence (`GoodNight`, `goodnight`, `SaveAll`), the workspace enters a **Quiescent State**.
   - While in a Quiescent State, if an automated or synthetic turn is triggered (such as platform context compaction, background message, or schedule wakeup) without a new, explicit `<USER_REQUEST>` from the operator, the AI agent `MUST REMAIN SILENT`. It `MUST NOT` proactively emit greetings, status summaries, or initiate unprompted workflows.

3. **GoodNight Terminal Message Protocol**:
   - The final output line/message of a GoodNight sequence `MUST` display the completion timestamp:
     `🌙 Good Night completed at YYYY-MM-DD HH:mm:ss. Session is Quiescent.`
   - Under technical ASCII mode (`technical`), plain text `[GOODNIGHT] Good Night completed at YYYY-MM-DD HH:mm:ss. Session is Quiescent.` substitutes for the emoji prefix.

4. **GoodMorning Resumption Response Protocol**:
   - When the operator initiates the next session with a morning greeting or command (`GoodMorning`, `goodmorning`, `ShowTools`, etc.), the **FIRST MESSAGE RESPONSE** from the AI agent `MUST` explicitly state the resumption and reference the preceding GoodNight timestamp:
     `☀️ Good Morning! Resuming from Good Night at YYYY-MM-DD HH:mm:ss (Gap: X.X h).`
   - Under technical ASCII mode (`technical`), plain text `[GOODMORNING] Resuming from Good Night at YYYY-MM-DD HH:mm:ss (Gap: X.X h).` substitutes for the emoji prefix.
   - The response `MUST` reflect per-host activity recorded in `.agents/ACTIVE_SESSION.md` and state any identified attention items.

5. **Session State Schema (`.agents/ACTIVE_SESSION.md`, CRP-350)**: every host and every tool reads and writes the file with these meanings only; no host keeps its own copy of this schema.
   - **Workspace GoodNight**: set only by `Invoke-LCM_GoodNight.ps1` (via `Save-AllSessionMemory.ps1 -Quiescent`) as section 1 `GoodNight Timestamp`, together with section 1 `Status: Quiescent (GoodNight completed at <ts>)`. It is the only value for "Resuming from Good Night at ..." (item 4), for every host and for `Invoke-LCM_GoodMorning.ps1`.
   - **GoodNight checkpoint**: the workspace GoodNight makes a checkpoint commit (`RULE-REV-001` item 7) of every Git repository below the git root that has changes on disk, so that the state is not forgotten; it changes no lifecycle state, no review status and no version (CRP-406 revision 1).
   - **Host session close**: a host closes by writing only its own block. Status vocabulary: `Active` / `Closed (<ts>)`. A host block never says `Quiescent` or `good-night`.
   - **Snapshot save** (`Saved:` in `ACTIVE_CONTEXT.md`, section 1 `Last Updated`): a save event only; it is never read as a GoodNight.
   - **Gaps**: the workspace gap is measured from the workspace GoodNight; each host gap from that host's `Last Activity`. Both are reported with their labels.
   - **Section ownership**: section 1 belongs to the workspace tooling: `Save-AllSessionMemory.ps1` (`Last Updated`; with `-Quiescent` also `Status` and `GoodNight Timestamp`) and `Invoke-LCM_GoodMorning.ps1` (`Status: Active (resumed at <ts>; ...)`, `Resumption Timestamp`). Section 2: each host its own block. Section 3: generated from `proposals.db`, or marked `as of <ts>, not live`.
   - **Host-block fields** (fixed list): `Status`, `Session ID` or `Conversation ID`, `Last Activity`, `Current Task`, `Next Step`, `Open Operator Decisions`, `Attention Items`. GoodMorning reports all of them and flags a host block whose status is outside the vocabulary, or that is `Active` with a `Last Activity` older than the workspace GoodNight.
   - **DO front-end liveness**: every good-morning routine checks the DO front-end (daemon on `127.0.0.1:9876`, Session 1) and starts it (`LCM_DesktopDaemon_<user>` logon task) when it does not answer.

6. **Day Routines by AI Hosts (CRP-350)**: `GoodMorning` (`Invoke-LCM_GoodMorning.ps1`) and `GoodNight [-Push]` (`Invoke-LCM_GoodNight.ps1`) are run by the operator or, on explicit operator instruction, by any sanctioned AI host. An AI host `MUST NOT` start them on its own initiative or on a synthetic turn (item 2). Their review, commit and push gates are unchanged.

---

### RULE-LCM-031: Context Absorption, Reverse-Ticket Invariant & Guaranteed Learned-Advice Retirement
1. **Reverse-the-Ticket Invariant (Authoritative CRP Ownership)**:
   - When operational items, operator remarks, or learned guidance are taken up for execution, the proposal (CRP/BUG) is the authoritative lifecycle owner.
   - The CRP specification (`Specification.md`) `MUST` incorporate the verbatim original text of the absorbed item in a dedicated section (`## Absorbed Operator Remarks` or `## Recognized Learned Advice`).
   - **Contradiction Pre-Check**: The absorbed text `MUST` be evaluated against the CRP's target state, purpose, and invariants. If an incompatibility or contradiction exists, the CRP intake `MUST` fail closed or document an explicit reconciliation before proceeding.
2. **Immediate Source Uncluttering for Operator Remarks (`ACTIVE_CONTEXT.md`)**:
   - The moment an operator remark from `.agents/ACTIVE_CONTEXT.md` is absorbed into an active CRP specification, it has graduated to a governed lifecycle artifact.
   - The remark `MUST` be removed immediately from `.agents/ACTIVE_CONTEXT.md`.
   - No historical archive, lingering notes, or pseudo-states (`DONE:`, `RESOLVED:`) `MAY` remain in `ACTIVE_CONTEXT.md`. Historical provenance is preserved via Git history and the CRP proposal bundle.
3. **Two-Stage Lifecycle & Guaranteed Retirement for Learned Advice (`LEARNED_ADVICE.md`)**:
   - Because `.agents/LEARNED_ADVICE.md` contains binding operational invariants for all AI agents, it `MUST NOT` be prematurely deleted merely because a CRP was created or is in progress.
   - **Stage 1 (Recognized Status)**: Upon intake into an active CRP, the advice entry is annotated as `[RECOGNIZED: CRP-XXX]`. It remains 100% active, binding, and enforceable. It `MUST NEVER` be marked `done` or deleted during implementation.
   - **Stage 2 (Guaranteed Retirement)**: Deletion from `LEARNED_ADVICE.md` is unlocked `ONLY` when the CRP's goals—specifically including the issue governed by the learned advice—are **guaranteed to be met** by the test harness (e.g. passing Pester test, automated readiness gate, or formal policy codification in `.agents/rules/`).
   - Only upon verified passage of the guarantee at `verify` / `in_review` / `complete` is the advice entry safely purged from `LEARNED_ADVICE.md`.
4. **Information Removal Restriction**:
   - Information in continuity files (`ACTIVE_CONTEXT.md`, `LEARNED_ADVICE.md`, `ACTIVE_SESSION.md`) `MUST NOT` be removed speculatively or without cause. Removal is authorized strictly under two conditions:
     - Explicit manual deletion by the operator.
     - Automated retirement upon verified completion and acceptance of a formal proposal (CRP/BUG).

---

### RULE-LCM-032: Fix Completeness, Defect-Driven Rule Reconciliation & Operator Disclosure Invariant
1. **Four-Dimensional Fix Completeness Standard**:
   Whenever an operational failure, defect, or rule fault is remediated across the workspace, the AI agent or engineer `MUST NOT` report or declare the issue as **`FIXED`** without explicitly providing a four-dimensional completeness breakdown:
   - **(a) Code & Tool Implementation**: Source files, trampolines, modules, or scripts modified, AST-parsed, and compiled clean.
   - **(b) Automated Test Verification**: Relevant unit tests, Pester test suites, or readiness quality gates executed with a 100% pass rate.
   - **(c) Governance Policy Codification**: Authoritative rules (`.agents/rules/`), indexes (`AGENTS.md`), and cross-reference matrices synchronized to capture the new invariant or guardrail.
   - **(d) UI & Operational Surface Parity**: Control Hub (`CM_CONTROL_HUB.html`), CLI commands, and macro surfaces updated to expose the capability.
2. **Mandatory Rule Reconciliation for Implementation Changes**:
   Whenever an implementation or tool behavior changes because of rule faults, lifecycle gaps, or operational friction, the governing policy `MUST` be consistently repaired in the same change set.
3. **Mandatory Operator Disclosure on Incomplete Reconciliation**:
   If technical, environmental, or permission constraints prevent the immediate completion of any of the four dimensions (e.g. inability to test, deferred rule changes), the AI agent `MUST` explicitly disclose the omission and exact gap to the operator before concluding the turn. Silent or unverified claims of "FIXED" are strictly prohibited.

---

### RULE-LCM-033: Diagnostic Triage Protocol & Architecture Mismatch Escalation Invariant
1. **Mandatory 5-Stage Triage Protocol**: Whenever an AI agent encounters UI-to-daemon dispatch failures, REST bridge timeouts, or proposal lifecycle transition errors, it `MUST` follow the 5-stage diagnostic triage protocol defined in `RULE-EFF-010` (Context Whodunit $\rightarrow$ Dispatch/Transport $\rightarrow$ Handler Execution $\rightarrow$ Procedural Correctness $\rightarrow$ Architectural Escalation).
2. **Mandatory Stop on Architecture Mismatches**: Speculative code mutations or recursive loop attempts when facing lifecycle state rejections or daemon transport errors are strictly prohibited. The agent must yield control immediately after Attempt 2 with full diagnostic telemetry.

---

### RULE-LCM-034: LCM Inventory Centralization for Governed Proposals Invariant
1. **Exclusive Repository Host**: In accordance with `RULE-SUB-008`, all proposals (CRPs, BUGs) targeting or regarding any governed `LCM_*` repository (`LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Tools`) `MUST` be authored, registered, and stored exclusively in `LCM_Inventory` (`LCM_Inventory/docs/Proposals/` and `LCM_Inventory/data/proposals/`).
2. **Prohibition of Proposal Directories in Child Repositories**: Child `LCM_*` repositories `MUST NOT` contain a `docs/Proposals/` or `Proposals/` directory. Proposal bundles shall never be created in or committed to `LCM_AI`, `LCM_Shared`, `LCM_Supervision`, or other governed child repositories.
3. **Normal Documentation Separation**: Standard repository documentation (such as `docs/Architecture.md`, `docs/Requirements.md`, `docs/Implementation.md`, `install/Installation.md`, `README.md`, or component runbooks) remains within the respective child repository; proposal bundles never do.
4. **DoT and Scratch Exclusivity**: No `LCM_*` repository other than `LCM_Inventory` may host `DoT/` runtime engines or `scratch/` directories. All workspace DoT runtime engines and scratch staging spaces are strictly centralized in `LCM_Inventory`.

---

<a id="reviewcommitgovernancepolicymd"></a>
## Rule #8: ReviewCommitGovernancePolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/ReviewCommitGovernancePolicy.md`

# File: ReviewCommitGovernancePolicy.md

Module: ReviewCommitGovernancePolicy  
Purpose: Defines mandatory review-gated commit rules, review disposition handling, authorized bypass exceptions, audit logging, and single-session link reviews with relative workspace links.  
Path: .agents/rules/ReviewCommitGovernancePolicy.md  
Authors: Rolf, LCM_AI Governance, Claude  
Version: 10.8.8  
Content-Since: 10.8.7  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Governance Rules

### RULE-REV-001: Mandatory Review-Gated Commits & Gate 2 Non-Circumvention Invariant
1. **Mandatory Visual Review Gate (Gate 2)**: Every review-acceptance commit (`COMPLETE` / `Submit-ReviewResult.ps1`) of source code, configuration, tools, modules, or structural assets (`*.ps1`, `*.psm1`, `.vscode/settings.json`, `LCM_Inventory/*`, `docs/*`) in any LCM-governed repository requires a prior validated review disposition (`completed` or `completed_with_edits`) produced via the formal Beyond Compare 5 visual review gate (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`), with transparent link traversal via `FollowSymLinks` (`RULE-REV-008`). The gate may resolve an exact CRP/BUG, a repository, or a declared cohort; it must reject only unresolved or ambiguous scope.
2. **Strict Gate 2 Non-Circumvention Baseline**: Beyond Compare visual diff review is non-circumventable for code/tools/specs across all items by default. Even critical, urgent, or internally generated BUGs normally execute in `DOIT` mode (`always-proceed = $true`) without a Gate 1 planning pause, but halt at Gate 2 for operator review before reaching `completed`.
3. **Authorized Exceptions to Gating**:
   There are two (2) authorized exceptions to this rule:
   1. **Explicit Operator Directive (`IMMEDIATELY`, `FORCE`)**: The user can explicitly INSTRUCT (`IMMEDIATELY`, `FORCE`) to bypass review confirmation and advance directly into the Implementation Phase / review commit without confirming the visual review.
   2. **Critical Flow-Impeding BUG & Loop Breaker**: The system has detected a BUG that impedes the intended flow in a critical manner, especially when the task would lead to an unavoidable loop or recursion that the user cannot circumvent or fix. In this scenario, the system may proceed autonomously, engaging `-MinimalTests` to prevent cascading test recursions, but there `MUST BE NO MORE THAN TWO (2) ATTEMPTS` to resolve the issue before halting.
   - **Mandatory Audit Logging Invariant**: In either exception case, the fact, rationale, and specific trigger `MUST` be explicitly documented in the accompanying `BUG` or `CRP` proposal bundle and recorded in the Configuration Management ledger.
   - **Quality Gate, Syntax & Language Non-Bypass Invariant**: Taking an authorized exception to bypass manual visual review strictly waives only the interactive visual diff inspection step. It `MUST NEVER` bypass, waive, or relax syntax validation (PowerShell AST parser checks, Python compilation), language rules ([`LanguagePolicy.md`](LanguagePolicy.md) English invariant), or baseline repository readiness quality gates (`Test-RepoReadiness.ps1`). All modified files `MUST` compile cleanly with zero syntax errors and satisfy all language and formatting invariants prior to commit.
4. **Exemption Scope**: Generated artifacts, scratch content, data, logs, and routine test output
   defined in `RULE-EFF-001` are exempt from mandatory visual review gating. BCR may inspect
   them unfiltered on request and may emit helpful advisory findings, but those findings do not
   create a review gate.
5. **BCompare Materiality Authority**: Beyond Compare is the sole authority for whether a difference is material. The review launcher MUST enable its insignificant-difference controls. The left pane is a read-only baseline; the operator accepts or rejects the live right-pane worktree on review exit, and any live-pane edits are recorded as "accepted with changes". Raw-byte, Git-diff, line-ending, or whitespace comparisons MUST NOT create review candidates or obstruct review disposition.
6. **Non-Interactive / Headless Environment Fallback**: If Beyond Compare 5 or Session 1 interactive GUI execution is physically unavailable (e.g. running inside a headless CI/CD runner, container, or non-GUI remote SSH terminal), the agent `SHALL` present unified console diffs alongside the proposal's `Walkthrough.md` verification evidence for explicit terminal disposition before committing.
7. **Checkpoint Commits** (CRP-406 revision 1, operator 2026-12-15): A commit is a checkpoint of the disk state, not a review statement. A **checkpoint commit** (`Invoke-LCM_GoodNight.ps1`, the bookkeeping commit of `Invoke-LCM_Push.ps1`, administrative data per `RULE-EFF-002`) records the disk state of a repository so that nothing is forgotten; it needs no review disposition, makes no review statement, changes no lifecycle state and no version, and runs neither the review gate nor the version gate (declared to the hook by `LCM_COMMIT_KIND=checkpoint`; all other hook checks keep running, `--no-verify` is not used). Work that was unverified before a checkpoint commit stays unverified: review status lives in the ledger (`proposals.db`, review receipts), never in the commit history. Quality gates (syntax, readiness, tests) bind state transitions (`verified`, Gate 2, `COMPLETE`, `PUSH`), not checkpoint commits. Only the tools named here make checkpoint commits.

### RULE-REV-002: Completed with Edits Qualification
When a review outcome is recorded as `Completed with Edits` (or `Completed with Change`):
1. The modified codebase `MUST` execute and satisfy all repository quality gates (`Test-RepoReadiness.ps1`).
2. The modifications `MUST NOT` introduce rule violations, regression errors, or broken dependencies.
3. Upon satisfying all quality gates, the state `SHALL` be classified as fully `completed` and committed to Git.
4. When `-MinimalTests` is engaged under operator instruction or automated loop circumvention, the readiness gate executes fast-tier syntax and structure validation while bypassing heavy integration cascades; the resulting commit is recorded as `completed` with `"test_scope": "minimal"` per `RULE-LCM-023`.

### RULE-REV-003: Override & Force Authority for Rejected/Held States
If a review outcome is `rejected` or `held`:
1. Automated review-acceptance commit and push pipelines `MUST` halt immediately.
2. Committing or pushing changes in a rejected or deferred state `IS FORBIDDEN` unless explicitly commanded by the user with a forced override instruction (e.g., `-Force` parameter or unambiguous explicit override prompt). Checkpoint commits (`RULE-REV-001` item 7) stay allowed and leave the state `rejected` / `held` unchanged.

### RULE-REV-004: Precedence Over General Permission Rules
The review-gating rules (`RULE-REV-001` through `RULE-REV-003`) take strict precedence over any general "all commands are permitted" or automated background execution policies in effect across the workspace. The precedence governs review-acceptance commits; checkpoint commits (`RULE-REV-001` item 7) are not review actions.

### RULE-REV-005: Universal Audit & Change Request Traceability
Every review disposition (`completed`, `completed_with_edits`, `rejected`, `held`) `MUST` be recorded with an immutable timestamp, reviewer identity, repository HEAD SHA, and notes into:
1. `LCM_Inventory/logs/cm_activity.log` (Append-only CM audit ledger).
2. `LCM_Inventory/data/reviews/REVIEW-<Repo>-<Timestamp>.json` (Structured review evidence).
3. The active Change Request (CR) record in `LCM_Inventory/data/change_requests.json` and mirrored proposal Markdown files when modifying governed baselines.
4. The accepted Gate 0 Contract and the verification evidence for its exit criteria when the change is structural.

### RULE-REV-006: Mandatory Review Stop & Lifecycle Step Invariant
1. **Mandatory Review Stop**: Whenever an agent carries out a CRP or code modification reaching the visual review stage (Gate 2), the agent `MUST` launch `BCR.cmd` / `Invoke-MacriumBcrReview.ps1` and **immediately terminate the current response turn without making additional tool calls**.
2. **`Proceed` at Gate 2**: Upon operator submission of **`Proceed`** (or `Proceed <ID>`) after review inspection:
   - The proposal advances by exactly one status pulse: `in_review` $\rightarrow$ **`completed`**.
   - The local Git commit is created with the required SemVer increment per `RULE-REV-007`.
3. **`PUSH` (Publication Trigger)**:
   - `PUSH` is the only lifecycle command that may invoke a remote push.
   - It pushes only a fully preflighted cohort of `completed` proposals and `LCM_Inventory` in lockstep.
   - Uncommitted proposals remain strictly in their local state.
   - Enforces the Push Auto-Reset Invariant: both `LCM Mode` and `Testing Mode` unconditionally revert to `ON`.

### RULE-REV-007: Mandatory Automatic Semantic Version Increment per Change Invariant
1. **LCM Method Version Invariant** (CRP-405, operator 2026-12-13): The LCM method version is `M.m` (major.minor; authority `LCM_AI/.agents/version.json`, currently `10.8`); there are no sub-versions of the methodology. Every versioned component of the LCM core repositories (`LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Tools`: documents, rules, tools, modules, scripts, tests, configuration) `MUST` declare `M.m.p` with the current `M.m`; the patch digit `p` is the component's own and may differ between components. Version arithmetic:
   - **Major (`+1.0.0`)**: global platform transition governed by `RULE-DOC-005`; every component becomes `M+1.0.0` (e.g. `10.8.5` → `11.0.0`).
   - **Release (Minor `+0.1.0`)**: formal release boundary; every component becomes `M.m+1.0` - the release resets every patch digit to `0` (e.g. `10.8.7` → `10.9.0`).
   - **Commit (Patch `+0.0.1`)**: on the review-acceptance commit (`COMPLETE`), once per commit cycle, strictly for components that physically changed - tools included; unchanged components keep their patch digit; checkpoint commits (`RULE-REV-001` item 7) never increment. Individual changes never change `M.m`.
   - **Exempt (no version)**: scratch, administrative data (logs, ledgers and their projections, review receipts, `RULE-EFF-001` artifacts), temporary tests and prototypes, proposal bundles, templates (they carry the versions of scaffolded repositories), top-level format versions of configuration files (e.g. the VS Code tasks schema `2.0.0`).
   - **Outside the LCM core**: repositories carry their own version and reference the LCM baseline only (`RULE-DOC-013`).
   - **Enforcement**: `Assert-LcmPackageVersion` (`LCM_Inventory/modules/LcmPackageVersion.psm1`) blocks the review commit of an LCM core repository while any component declares another `M.m`.2. **Synchronized Artifact Updates**:
   - The incremented version `MUST` be updated in:
     - DOX metadata headers of modified scripts and modules (`Version: M.Y.Z`).
     - Tripartite specifications (`Architecture.md`, `Requirements.md`, `Implementation.md`).
     - Top-level `README.md` and repository manifests.
     - `LCM_Inventory/data/inventory.json` repository record.
   - Commit messages and review receipts `MUST` record the resulting semantic version (e.g. `feat(cm): ... [10.0.0]`).
3. **LCM_Inventory Operational Data Exemption**:
   - Routine data accounting mutations within `LCM_Inventory` (specifically `data/inventory.json`, `data/proposals/proposals.db`, `data/proposals/proposals.json`, `logs/cm_activity.log`, `docs/INVENTORY_DASHBOARD.md`, and `data/reviews/*`) occurring as a standard byproduct of reviews, audits, proposal lifecycle transitions, or push recording `SHALL NOT` increment `LCM_Inventory`'s semantic version.
   - Semantic version increments for `LCM_Inventory` apply strictly when source code (`tools/*.ps1`, `modules/*.psm1`), specifications (`docs/*.md`), or governance policies are modified.
4. **Version Alignment Exemption** (operator, 2026-11-17, BUG-342):
   - Corrections that only align declared versions (DOX `Version:` headers, tripartite specifications, `README.md` baseline lines, manifests) with the version that the CM consistency mechanism mandates (this rule, `RULE-DOC-005`, `Assert-LcmPackageVersion`) `MUST NOT` be registered as a CRP or BUG: the consistency mechanism already mandates them.
   - They are applied directly and ride with the review and commit of the change set that requires them (exception to `RULE-LCM-010` and `RULE-LCM-001`).

### RULE-REV-008: Transparent Single-Session Link Review (FollowSymLinks) and Relative Workspace Links
1. **Transparent Link Traversal**: Beyond Compare 5 review sessions `MUST` configure `<FollowSymLinks Value="True"/>` in `BCSessions.xml`, enabling Beyond Compare to traverse workspace links (such as `<repo>\.agents`) inline within the primary review session.
2. **Unified Single-Window Invariant**: Dual-session Beyond Compare review dispatch is retired. All repository review comparisons execute in a single Beyond Compare window without opening a separate link review instance.
3. **Baseline Model Hierarchy & Composite Local Baseline Identity**:
   - **Primary Model**: In accordance with `RULE-REV-014`, the authoritative primary baseline comparison for all reviews across the workspace is **BCR** (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`), which evaluates the live workspace root (`Git_Repositories`) against the workspace root on the mounted Macrium Reflect backup drive (`<MountedDrive>:\Git_Repositories`) using the operator-owned `_LCM` Beyond Compare profile.
   - **Fallback Model (Headless / Non-Macrium)**: Where Macrium Reflect image mounting is physically unavailable (e.g. headless CI/CD runner per `RULE-REV-001.6`), the left pane `MUST` be exported from the target repository's explicitly resolved local `BaseCommit`; it `MUST NOT` implicitly resolve, fetch, or substitute a remote reference. Where that commit exposes a link-backed path, the scratch tree `MUST` replace the link with a committed rules snapshot selected in this order: the target `BaseCommit`; the local committed link-authority snapshot at or immediately before the target commit timestamp; the nearest target-history ancestor whose Git tree contains the link path; then the local committed `HEAD` of the live link authority. The selected source repository, relative path, SHA, and selection source `MUST` be recorded alongside the target SHA. A target-history snapshot that predates the target commit by a later authority snapshot `MUST NOT` be selected.
4. **Historical Link Semantics**: The baseline `MUST` contain only files present in the selected committed rules snapshot. A file visible through the live link but absent from every available committed snapshot `MUST` remain absent on the left and appear as a live-only addition on the right; the launcher `MUST NOT copy` mutable working-tree authority content into a historical baseline.
5. **Identity and Cache Clarity**: The baseline cache identity and pane title `MUST` display the target local SHA, selected rules source, and selected rules SHA. A launcher `MUST NOT` invent or fall back to an unrelated version label when a real version artifact is unavailable.
6. **Exclusion Filter Alignment**: Review exclusion filter lists `MUST NOT` filter out `-.agents\rules\`, ensuring all governance rule diffs remain directly inspectable in the primary review pane.
7. **Relative Workspace Links (BUG-407)**: Every link inside the workspace (child `.agents`, `.githooks`, `.vscode`; root `.agents`, `.claude`, `.copilot`, `.githooks`, `.vscode`, `docs`, `.github\agents`; `LCM_AI\.copilot\Rules`) `MUST` be a directory symbolic link whose target is relative to the folder of the link (for example `<repo>\.agents -> ..\LCM_AI\.agents`), never an NTFS junction and never an absolute target. A mounted baseline image resolves a relative link inside the image, so the left pane shows the baseline behind every link; an absolute junction target resolves to the live workspace and makes every linked path compare live against live. Junctions cannot be created on a mounted image; symlinks can (Windows Developer Mode, no elevation). Converting a mounted baseline that still holds junctions replaces them by the same relative symlinks.
   - Tools that create workspace links `MUST` create relative symlinks (absolute only across drives); checks `MUST` accept junctions and symlinks and resolve a relative target against the folder of the link before comparing it.
   - Git sees a symlink as a file: ignore entries for links `MUST NOT` carry a trailing slash (`.agents`, not `.agents/`).

### RULE-REV-009: Review Discovery Disclosure and Durable Governance Closure
1. **Operator Visibility**: When an agent discovers that a review defect, tool repair, or validation result changes the durable review contract, it `MUST` tell the operator before claiming the implementation is complete. The disclosure `MUST` distinguish the implemented code change from the pending governance or documentation change.
2. **Same-Change-Set Policy Update**: Where the finding defines a recurring review behavior, the agent `MUST` update this policy in the same governed change set, including the exact invariant, evidence fields, and required tool behavior. A tool-only repair is incomplete until this policy update is present or the operator explicitly defers it.
3. **Synchronized Discovery Surface**: Any update under this rule `MUST` synchronize the root `AGENTS.md` rule index and `LCM_AI/docs/LCM-Rules-Cross-Reference.md` under `RULE-AUTH-002`.

---

### RULE-REV-010: Zero-Assumption Pre-Review Gate Verification Invariant
1. **Mandatory Mechanical Verification Before Review**: Before any proposal or change set is presented for Gate 2 visual review or commit gating, all modified or created files `MUST` have undergone mandatory mechanical syntax parsing per the `mandatory-pre-handoff-syntax-gate` in `InvariantRules.md` (PowerShell AST parser, Python compile, Go vet/build, JSON validation) and unit test execution (Pester).
2. **Prohibition of Unverified Readiness Claims**: An AI agent or developer `MUST NEVER` launch a Beyond Compare review session, claim review readiness, or solicit operator review disposition based on visual inspection alone without prior execution evidence recorded in `Walkthrough.md`.

### RULE-REV-011: ADMINMODE Rule-Change Authorization Invariant
1. **Authorization Source**: Rule changes require `ADMINMODE = true` for the current Windows user. Eligibility is membership in the Windows local Administrators group identified by SID `S-1-5-32-544`, independent of whether the current process is elevated.
2. **Hidden Operational State**: ADMINMODE state is not displayed by standard dashboards. It initializes on workspace open to `true` for an eligible user and `false` otherwise. `Make-Admin -Mode On|Off` may change it only for an eligible user.
3. **Non-Admin Denial**: A non-admin request to enable ADMINMODE leaves state unchanged and records an audit denial without interactive output.
4. **Commit Gate and Audit**: Before a CRP containing staged rule paths is committed, the review submission tool MUST enforce ADMINMODE and append the current user, SID, CRP identifier, and affected rule paths to the CM log. Administrator rights do not imply elevation, and elevation does not substitute for ADMINMODE.

---

### RULE-REV-012: Review Tool Window Non-Interference, Title Neutrality, Baseline Currency & Operator Pin Invariant
1. **Window Non-Interference**: Beyond Compare review launchers (`Invoke-MacriumDailyBcrBaseline.ps1`, `BCR.cmd`) `MUST NOT` enforce arbitrary single-window constraints (e.g. `Count -ne 1`), kill existing operator instances, or terminate processes with `MainWindowHandle: 0` while they are initializing. Operators own their desktop windows and sessions.
2. **Title Neutrality**: The launcher appends the review scope (`[CRP-xxx]`) only to the window it started or reuses, identified by its record (process ID, start time, window handle, mounted drive), never by a title search; it `MUST NOT` poll window titles in intrusive loops or kill instances whose titles deviate from automation expectations (CRP-346).
3. **Baseline Currency & Operator Pin Invariant** (revised by CRP-397, operator 2026-12-12): Baseline preparation tools `MUST NEVER` silently use an older image. Without an operator pin they use the newest completed `.mrimgx` on `B:\Backups\` (determined from the disk) and `MUST` notify the operator of the image date, file name and drive when it is not from the current day. The operator pins a baseline explicitly (`bcr -Drive <X:>` or `bcr -Image <file|yyyy-MM-dd>`); the pin `MUST` hold across every BCR, GoodMorning and mount step until `bcr -Unpin` or until its baseline is no longer mounted (system restart, operator dismount); an explicit pin is not silent reuse. Several baselines may be mounted side by side on the candidate drives (F: .. I:); tools `MUST NOT` dismount or remount a baseline (only the operator dismounts, RULE-REV-013); a newer image is mounted on a free drive, and when no candidate drive is free the tool stops and lists the mounted baselines. A baseline is identified solely by its content, the last entry of `LCM_Inventory/logs/cm_activity.log` inside the image, read from the mounted drive (mounts and unmounts outside LCM are recognised by it); a pinned baseline that is no longer mounted is mounted again when its image is known, else the pin is cleared with a notice; what LCM knows is kept in `LCM_Inventory/bcr_baselines.json`, current situation only; the only drive check is that its volume label equals that of `D:`.
4. **Prohibition of Baseline Re-Creation / Re-Launch & Sandbox Preservation**:
   - Automation and AI agents `MUST NEVER` re-launch a Beyond Compare review session while their recorded review window is open; they refresh its `_LCM` tab instead (Full Refresh), also after another baseline drive was selected. Tools never remount a baseline (CRP-397; before: remount only when the underlying image had physically changed). A window is the same review when its compare roots are `<drive>:\Git_Repositories` and `Git_Repositories`; the folder focused below the roots is irrelevant (CRP-346).
   - The comparison dynamically refreshes on filesystem change or manual operator reload, independent of individual CRP identifiers (window title differences are negligible).
   - **Operator Review Markers**: The operator utilizes file modifications and markers on the Left-Hand Side (LHS baseline) to track review progress; introducing a new baseline or remounting wipes out these markers.
   - **Sandbox State Preservation**: In sandbox environments (where a simulated drive mirrors `D:` with link adjustments), re-allocating or remounting the baseline causes catastrophic loss of the sandbox state.

---

### RULE-REV-013: Baseline Modification Detection & Interactive Dismount Choice Guardrail
1. **Pre-Dismount Content Audit**: Before detaching, dismounting, or reallocating an active baseline candidate drive (`F:` through `I:`), automation and dismount tools `MUST` inspect the mounted repositories for active modifications, untracked files, or operator review markers (`git status --porcelain`).
2. **Interactive Operator Choice**: If modifications are detected:
   - Dismount tools `MUST NOT` abort silently or detach without consent.
   - When run in an interactive session, the tool `MUST` present a high-visibility warning listing the affected repositories and file counts, and prompt the operator for an explicit choice (`[Y] Dismount and discard changes / [N] Cancel`).
   - When run in automated or non-interactive contexts, the tool `MUST` fail closed unless an explicit `-Force` / `-DiscardChanges` parameter is supplied.
3. **Explicit Override Authority**: The operator retains full authority to proceed with dismounting (for example, when a fresh Macrium backup is ready to be attached) by selecting `[Y]` or passing `-Force`.

---

### RULE-REV-014: Prohibition of Ad-Hoc / Git-Based BCompare Invocations & Exclusivity of BCR Invariant
1. **Absolute Prohibition of Ad-Hoc BCompare Invocations**: Direct execution of `BCompare.exe`, custom diff scripts, or Git-based comparisons against branches, remote tracking heads (e.g. `origin/main`, GitHub base), or isolated single-repository subtrees (such as `LCM_AI` alone) is **STRICTLY PROHIBITED AND INVALID**. Under no circumstances may an AI agent or automated script craft or execute a bespoke BCompare command line.
2. **Exclusivity of BCR**: The **ONLY** valid and authorized method to perform baseline comparisons across the workspace is **`BCR`** (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1` / `Invoke-MacriumDailyBcrBaseline.ps1`).
3. **Workspace-Wide Root Scope**: Baseline reviews must execute against the workspace root (`<MountedDrive>:\Git_Repositories` vs `Git_Repositories`) using the operator-owned `_LCM` Beyond Compare profile, guaranteeing that all repositories (`LCM_AI`, `LCM_Inventory`, `LCM_Tools`, etc.), tools, rules, and specifications are fully visible in one unified review session.
4. **Unmounted Baseline Handling**: If today's Macrium Reflect backup is not yet mounted, automation and AI agents `MUST NOT` substitute a Git-based baseline or narrow the comparison. The agent must invoke the governed `BCR` workflow to mount the backup or halt and await operator mount confirmation.

---

<a id="methodefficiencypolicymd"></a>
## Rule #9: MethodEfficiencyPolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/MethodEfficiencyPolicy.md`

# File: MethodEfficiencyPolicy.md

Module: MethodEfficiencyPolicy  
Purpose: Defines auto-acceptance, zero-test-trigger invariants, and method efficiency rules for generated inventory telemetry, logs, DOIT mode execution velocity, and tool discovery.  
Path: .agents/rules/MethodEfficiencyPolicy.md  
Authors: Rolf, LCM_AI Engine  
Version: 10.8.6  
Content-Since: 10.8.5  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Purpose & Motivation

In the Lifecycle Model (LCM), Configuration Management (CM) audits, baseline snapshots, test execution evidence, and governance logs are generated deterministically and mechanically by approved tooling.

To maximize **Method Efficiency** and eliminate ceremonial overhead, this policy establishes that purely mechanical, tool-produced artifacts must **never block workflows for manual review** and **must never trigger redundant test runs**.

---

## 2. Invariant Rules

### RULE-EFF-001 (Mechanical Artifact Auto-Acceptance)
Changes strictly modifying tool-generated evidence, audit databases, dashboard summaries, and logs are **automatically accepted** without requiring manual review gates. This applies to:
* Generated artifacts and scratch content (`**/data/artifacts/**`, `**/scratch/**`)
* `LCM_Inventory/data/inventory.json`
* `LCM_Inventory/docs/INVENTORY_DASHBOARD.md`
* `LCM_Inventory/data/baselines/*.json`
* `LCM_Inventory/logs/*.log`
* `*_Inventory/data/subsystem_inventory.json` (Subsystem Inventories e.g. `HaSSD06_Inventory`)
* `*_Inventory/docs/SUBSYSTEM_DASHBOARD.md`
* `*_Inventory/logs/*.log` and `*_Inventory/data/proposals/*.json`
* SQL ledger projections `*_Inventory/data/proposals/*.sql` and `*_Inventory/data/tools/*.sql` (exported from the tables; pushed in the final state of the tables, BUG-349)
* `**/out/test_results.json` and routine test output
* `.copilot/Logs/*.log` and `.agents/logs/*.log`

### RULE-EFF-002 (Zero-Test Cascade Invariant)
Modifications to the mechanical artifacts listed in `RULE-EFF-001` **MUST NEVER** trigger automated test runs, readiness test cascades, or validation cycles. Bookkeeping (these artifacts and ledger consistency checks such as bundle presence) **MUST NEVER** abort a commit, push or lifecycle step: inconsistencies are reported as warnings and corrected mechanically (operator 2026-11-17, BUG-349: "you can't change the bible using the bible"). Administrative data (these artifacts, the SQL ledger projections and the proposal blobs `docs/Proposals/_blobs/`) **MUST** be committed together with every commit of its repository; no gate or hook may block such a commit (operator 2026-12-09, BUG-395). These files are outputs/evidence of prior verification, not executable source code.

### RULE-EFF-003 (Machine-Only Mutation Authority)
Human operators and AI assistants `MUST NOT` hand-edit `inventory.json`, `INVENTORY_DASHBOARD.md`, or baseline snapshots. They must be modified solely by designated CM tools (`Invoke-LCM_Audit.ps1`, `Create-LCM_Baseline.ps1`).

### RULE-EFF-004 (DOIT Mode & Autonomous Execution Velocity Standard)
1. **DOIT Mode Execution**: When a proposal is in **`DOIT` Mode** (`always-proceed = $true`) — which occurs automatically upon `BUG` birth or when explicitly triggered on a `CRP` via the `do` command — AI pair-programming agents `SHALL` execute tool operations, script commands, and file edits directly under `always-proceed` and `allow` policies without introducing interactive chat planning pauses or per-tool confirmation prompts.
2. **Universal Gate 2 Review Boundary**: Execution velocity under `DOIT` mode proceeds continuously until the downstream Gate 2 Review stage (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`) is reached per `RULE-REV-001` and `RULE-REV-014`. Even critical, urgent, or internally generated BUGs `MUST NOT` circumvent Gate 2 review.
3. **Normal Cycle Alignment**: For CRPs progressing under the Normal Review Cycle via `Proceed`, agents implement approved changes with interactive checkpoints whenever open questions, architectural alternatives, or user choices are encountered.
4. **Goal-First Efficiency**: Direct execution starts only after the active work has a Gate 0 Contract. This prevents repeated symptom-level loops; it does not add redundant tests or waive any existing gate.

### RULE-EFF-005 (Quality Gate Short-Circuiting & Negative-Outcome Prevention)
1. **Short-Circuit on Upstream Failure**: Multi-phase quality gates (`Test-RepoReadiness.ps1`, `Test-WorkspaceReadiness.ps1`) `MUST` execute tiered validations in prerequisite order (`Structure` $\rightarrow$ `Formatting` $\rightarrow$ `GovernanceLinks` $\rightarrow$ `ElevationConsistency` $\rightarrow$ `DocumentationFabric` $\rightarrow$ `PesterSuite`). If any structural tier fails, execution `MUST` abort immediately with a diagnostic message without executing downstream test suites.
2. **Zero Negative-Outcome Execution**: Agents and runners `MUST NEVER` dispatch tests or commands whose operational prerequisites (e.g. elevation, required modules, workspace links) are known to be absent.

### RULE-EFF-006 (Agent Direct Execution Alignment — Reserved)
Reserved for future use. See RULE-EFF-004 for current agent execution policy.

---

### RULE-EFF-007: Mandatory Search Dispatch Standard
- File-name searches **must** use Everything's `es.exe` CLI, preferably through `Search-Everything.ps1` (`LCM_Inventory/tools/Search-Everything.ps1`). `es.exe` is resolved from PATH (the Everything directory is a Machine PATH entry set by `Set-GitRoot.ps1` from `LCM_AI/docs/Requisites/external-tools.json`).
- Direct `es.exe` execution is **allowed from interactive desktop sessions** (agents, operator shells). It remains **prohibited in Session 0 and scheduled-task contexts**, where Everything's IPC is not authorized; those contexts use the wrapper, which falls back automatically.
- Transport order of `Search-Everything.ps1`: (1) `es.exe`, (2) the Everything HTTP REST API (port 8080, only if the operator enabled it), (3) a scoped `Get-ChildItem` scan. Failure of one transport never fails the operation.
- Content searches use `es.exe` with the `content:` filter when the Everything content index is healthy, otherwise `rg.exe` (installed machine-wide, see the Requisites manifest). Index changes are visible after a delay of usually under one second.
- The content-index settings in `Everything.ini` (indexing enabled, workspace folder covered, required file types covered) are verified by `Test-ExternalTools.ps1` as part of workspace readiness.

---
### RULE-EFF-008: Canonical Tool Discovery Standard
- Agents inspecting, modifying, or querying workspace tools or platform commands **must** query the authoritative tool catalog (`LCM_Inventory/data/tools/tools.db`, via discovery tools such as `Show-ToolIntents.ps1`; `config/tool_catalog.json` serves strictly as a transitional fallback) as the **authoritative single source of truth** before any filesystem traversal.
- Agents are **strictly prohibited** from executing broad, unindexed grep searches across `.psm1`, `.ps1`, or `.cmd` files to locate tool signatures or parameters when the tool catalog can satisfy the query.

---

### RULE-EFF-009: Anti-Code-Reading & Direct Goal Execution Invariant
- **Atomic Goal Precondition**: Agents must possess an explicit, atomic goal prior to invoking any tool. Every tool call must directly serve that discrete goal without wandering into exploratory parameter discovery.
- **Direct Intent Dispatch**: Command invocations must resolve directly via structured mappings (`LCM_Inventory/config/tool_intents.json`, the tool catalog, or the authoritative database).
- **Prohibition of Pre-Execution Code Reading**: Reading tool source code (`read_file`), executing `Get-Content` on tool scripts, or dumping script bodies into the conversation context to "discover" how to run a tool or its parameters is **strictly prohibited**.
- **Log Hygiene**: Execution logs and conversation traces must record only the tool name, arguments, and execution outcome—never the full source code of the executed tool.

---

### RULE-ENV-003: Zero Speculative Relative Pathing
- Speculative dot-traversal paths (such as `.\..lcm`, `..\..\`, or any path containing `..` without explicit validation) are **prohibited** in tool invocations and script references.
- Tool and script invocations **must** anchor strictly to one of:
  1. `$PSScriptRoot` for same-repository references.
  2. Registered trampolines in `LCM_Inventory/DoT/` for cross-repository dispatch.
  3. An explicit `Resolve-Path` / `Test-Path` pre-flight check before any path is consumed.
- **Git-Root-Relative References (CRP-371)**: A reference to anything inside the git root (the folder that holds the repositories) `MUST NOT` contain the absolute path of the root (drive and root folder name). Code derives the root at run time from its own location (`$PSScriptRoot` / `__file__`, anchored as above) or, for payloads that run outside the tree (installed copies of repositories outside the LCM core), from the machine variable `Git_Root`; commands dispatched through the DO daemon are root-relative (its working folder is the root); documentation writes root-relative paths (`LCM_Inventory/tools/<Tool>.ps1`) and links relative to the document, computed between the real (link-resolved) locations. Paths outside the root (machine tools such as `D:\Tools\...`) stay absolute. Host configuration files whose program offers no root variable are documented exceptions of `LCM_Inventory/tools/Test-LcmGitRootPaths.py`; `Test-RepoReadiness.ps1` gate 3 runs it and fails on any other finding. Generated or historical data (`data/`, `logs/`, `scratch/`, `out/`, proposal bundles, `.copilot/History/`) is excluded.

---

### RULE-EFF-010: Diagnostic Triage Protocol & UI-to-Daemon Execution Mismatch Escalation Invariant
1. **Mandatory 5-Stage Diagnostic Sequence**: When an AI agent encounters command execution failures, daemon connection errors, or UI-to-daemon lifecycle discrepancies, it MUST execute the following 5-stage triage protocol sequentially before proposing or modifying any code:
   - **Stage 1 — Context Whodunit**: Resolve active repository scope, target item classification (`CRP` vs `COH`), caller identity, and administrative elevation state. Verify that the command is executing in the correct repository context.
   - **Stage 2 — Dispatch & Transport**: Inspect Port 9876 REST daemon socket connectivity, HTTP status codes, timeout thresholds, and payload serialization before investigating tool code.
   - **Stage 3 — Handler Execution**: Inspect process invocation, parameter validation, exit codes, and distinguish standard error (`stderr`) streams from business warnings or diagnostic output.
   - **Stage 4 — Procedural & Lifecycle Correctness**: Cross-check whether the attempted action is legally admissible under current state machine transition rules (`Test-LcmProposalLifecycleTransition`, Gate 1/Gate 2 requirements).
   - **Stage 5 — Architectural Escalation**: If the error stems from an architectural mismatch, policy contradiction, or invalid lifecycle state, the agent **MUST NOT** attempt speculative code repairs or enter loop states. The agent **MUST** stop, surface the structured 5-stage diagnostic receipt to the operator, and request architectural clarification.
2. **Prohibition of Speculative Looping**: In accordance with `RULE-LCM-017` (2-attempt loop breaker), entering recursive trial-and-error edits when a daemon action fails is strictly prohibited. The agent must yield control immediately after Attempt 2 with full diagnostic telemetry.

---

## 3. Enforcement & Governance Integration

- **Readiness Runners**: `Test-RepoReadiness.ps1` and `Test-WorkspaceReadiness.ps1` treat changes in log directories and `out/` as non-invalidating evidence and enforce short-circuiting on failure.
- **Git Commit Workflow**: Automated audit syncs and baseline captures may be committed and pushed directly as `chore(audit)` or `chore(telemetry)` without entering formal Change Request review loops.
- **Optional BCR Peek**: Exempt artifacts may be shown in an explicitly unfiltered BCR session on
  request. Any observation is advisory only and does not convert the exempt artifact into a
  mandatory review candidate.
- **Agent Execution Policy**: Under `DOIT` mode, agents must operate in direct execution mode; outside `DOIT`, Gate 1 planning pauses (`RULE-LCM-014`) and Gate 0 target-state pauses (`RULE-GOAL-002`) remain binding until operator direction is received.
- **Search Enforcement (RULE-EFF-007)**: All agents and tooling must use `es.exe` (directly or through `Search-Everything.ps1`) for file-system searches; `rg.exe` is the fallback content-search tool when the Everything content index is unavailable.
- **Tool Discovery Enforcement (RULE-EFF-008)**: The authoritative SQLite tool catalog (`data/tools/tools.db`, via discovery tools such as `Show-ToolIntents.ps1`; `config/tool_catalog.json` serves strictly as transitional fallback) is the first-query target for all tool and command discovery; broad unindexed filesystem scans are prohibited.
- **Path Safety Enforcement (RULE-ENV-003)**: All path constructions must be grounded via `$PSScriptRoot`, registered trampolines, or explicit pre-flight resolution; speculative traversal is prohibited.
- **Diagnostic Triage Enforcement (RULE-EFF-010)**: AI assistants must execute 5-stage triage on daemon or execution failures and halt immediately at Stage 5 upon detecting architectural or state mismatches.

---

<a id="analysisgovernancepolicymd"></a>
## Rule #10: AnalysisGovernancePolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/AnalysisGovernancePolicy.md`

# File: AnalysisGovernancePolicy.md

Module: AnalysisGovernancePolicy  
Purpose: Defines modal separation between Read-Only Analysis and Governed Implementation, intent wake words, provenance tagging, search fencing, circuit breaker protocol, and Control Hub runtime state transparency.  
Path: .agents/rules/AnalysisGovernancePolicy.md  
Authors: Rolf, LCM_AI Engine  
Version: 10.8.3  
Content-Since: 10.8.2  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Purpose & Motivation

In the Lifecycle Model (LCM), unconstrained speculative code modifications and premature implementations lead to architectural regressions and drift.

To establish predictable, disciplined pair-programming collaboration, this policy institutes strict modal separation between **READ-ONLY ANALYSIS** and **GOVERNED IMPLEMENTATION**. This guarantees that complex investigations produce verified, model-first analytical foundations before any source code, configuration, or governance files are modified.

Goal-First design is the required analytical starting point. Analysts establish the Gate 0 Contract defined by `RULE-GOAL-002`, then use discrepancies as inputs to a traceable design cycle rather than treating a symptom as an implementation assignment.

---

## 2. Invariant Rules

### RULE-ANA-000 (Step 0 Rule-Baseline Equivalence Gate)
1. **Mandatory First Step**: Before beginning Level 1 or any later LCM analysis level, the analyst `MUST` compare the active rule source with the authoritative `LCM_AI/.agents/rules/` source.
2. **Linkage & Adapter Verification**:
   - For native environments linked via workspace links (relative directory symlinks, e.g. `.agents`, `RULE-REV-008` item 7), verify link resolution and content integrity.
   - For translated multi-host adapters (e.g. `.claude/rules/` per `RULE-AUTH-004`), verify baseline commit equality, tier mapping, and adapter drift check (`Test-LCMRuleHealth.ps1`) rather than raw byte-hash equivalence.
3. **Result Marker**: Record the result at the start of the analysis artifact as exactly one of:
   - `Check 0: OK` — linkage, baseline commit, and rules integrity verified.
   - `Check 0: not found` — the active or authoritative rule directory cannot be read.
   - `Check 0: mismatch` — baseline commit, rule set, or adapter integrity differs.
4. **Failure Gate**: `Check 0: not found` or `Check 0: mismatch` `MUST` halt downstream code-versus-documentation comparisons. The report `MUST` identify the divergent paths and defer all later results until the operator resolves the rule baseline.
5. **Artifact Requirement**: Retained analysis artifacts and their visualizations `MUST` include the active path, authoritative path, linkage result, compared rule count, mismatch count, and `Check 0` marker.

### RULE-ANA-001 (Intent Wake Word Gating & Read-Only Analysis Lock)
1. **`ANALYZE` Wake Word**: When an operator prompt or session begins with the intent wake word **`ANALYZE`**, the AI assistant and runtime environment are immediately locked into **`READ_ONLY_ANALYSIS`** mode.
2. **Strict Tool Restriction**: While in `READ_ONLY_ANALYSIS` mode, file modification tools (`write_to_file`, `replace_file_content`, `multi_replace_file_content`), destructive shell commands, and Git mutation commands (`git commit`, `git push`, `git merge`, `git checkout`) are **STRICTLY PROHIBITED**.
3. **Model-First Mandate**: The AI must first formulate a structured mental or formal model defining:
   - Entities involved in the problem domain
   - State variables and lifecycles
   - Allowed actions and state transitions
   - Constraints, assumptions, and boundary conditions
4. **No Premature Solutions**: The agent `MUST NOT` produce concrete code diffs or commit proposals during this phase.
5. **Operational Scope (Review Gates & Suggested State)**: Operating in `READ_ONLY_ANALYSIS` mode is explicitly expected during the initial `suggested` proposal state and whenever execution is paused at lifecycle review gates (Gate 1 Planning Gate per `RULE-LCM-014` and Gate 2 Visual Review Gate per `RULE-REV-001`). During these checkpoints, analysis and structured reasoning precede code mutation.

---

### RULE-ANA-002 (Provenance Tagging & 4-Part Output Contract)
During active `READ_ONLY_ANALYSIS`, all generated responses must adhere to the 4-part analytical output contract:

1. **Structured Model Formulation**: High-level definition of domain entities, state variables, invariants, and boundaries.
2. **Evidence & Findings with Provenance Tags**: Every empirical statement must include explicit verifiable provenance:
   - `[VERIFIED: <filepath#line>]`: Empirically confirmed by reading the current working copy or AST.
   - `[INFERRED]`: Deductions logically derived from verified facts but not directly asserted in text.
   - `[GAP: <missing_data>]`: Unconfirmed points, missing specifications, or unverified assumptions.
3. **State Delta & Settled Facts**: Explicit recording of newly settled facts (`LCM_SettledFacts`) and retired hypotheses.
4. **Interactive Decision Gate**: Each analytical turn `MUST` conclude with exactly 2 to 3 actionable, structured choices (`Option A`, `Option B`, `Option C`) and pause execution for explicit human operator steering.

---

### RULE-ANA-003 (Search Radius Fencing Standard)
1. **Fenced Discovery Radius**: When performing searches in `READ_ONLY_ANALYSIS` mode, search depth `MUST NOT` exceed `2` filesystem levels from the designated target component root (`LCM_SearchRadius = 2`).
2. **Match Capping**: File searches and grep queries must cap results to prevent unconstrained token floods (maximum 3 primary matches per query).
3. **Target Component Anchoring**: Searches must strictly originate from the specific repository or subsystem component directory under investigation, never traversing speculative relative paths across unrelated sibling repositories.

---

### RULE-ANA-004 (Implementation Transition & Phase Exclusion)
1. **`IMPLEMENT` Transition Word**: The session transitions from `READ_ONLY_ANALYSIS` to **`GOVERNED_IMPLEMENTATION`** solely upon receipt of the explicit operator transition word **`IMPLEMENT`** (or approval commands such as `do <ID>`).
2. **Path Binding**: Governed implementation `MUST` strictly follow and execute the consensus path, architecture decisions, and options settled during the prior `ANALYZE` phase.
3. **Phase Exclusion Invariant**: During active `READ_ONLY_ANALYSIS`, the formulation, staging, or execution of Implementation CRPs or code modification directives is **STRICTLY FORBIDDEN**.
4. **Goal-First Binding**: The implementation transition MUST bind to an accepted Gate 0 Contract and each candidate action MUST identify the target-state clause it serves.

---

### RULE-ANA-005 (Circuit Breaker Protocol & Resumption Gate)
1. **Automatic Trip Conditions**: If during `GOVERNED_IMPLEMENTATION`, the agent or runtime discovers:
   - An assumed API parameter, function, or symbol does not exist;
   - An environment path, configuration, or dependency is inaccessible;
   - The implementation requires invalidating an earlier verified consensus or constraint;
   Execution `MUST HALT IMMEDIATELY`. Guessing, speculative patching, or unverified workarounds are strictly forbidden.
2. **Immediate Mode Drop**: The session automatically transitions from `GOVERNED_IMPLEMENTATION` to **`CIRCUIT_BREAKER_HALT`** and drops back into `READ_ONLY_ANALYSIS`.
3. **Mandatory Output Header**: The assistant must output the standard circuit breaker notification:

```markdown
### [ANALYSIS RESUMED] - Implementation Block Encountered
Status: Implementation Halted | Reason: Ambiguity / Constraint Mismatch

1. Encountered Block
* [GAP / CONFLICT]: <Exact technical mismatch or undefined parameter>.
* Source Context: <File or component where divergence occurred>.

2. Impact on Previous Consensus
* Invalidation: <Why the previously chosen path cannot proceed as drafted>.

3. Recommended Next Steps (Decision Gate)
* Option A: <Alternative implementation branch addressing the gap>.
* Option B: <Re-open analysis of prerequisite components>.
* Option C: <Abort change and restore prior baseline>.
```
4. **Control Hub Flag**: The circuit breaker status is registered in the LCM Control Hub telemetry and halts execution runners until operator resolution.
5. **Design Refinement**: The resumed analysis MUST identify the failed assumption as a discrepancy and propose the next Gate 0-traceable design cycle. A circuit breaker is not permission for a reactive local patch.

---

### RULE-ANA-006 (Runtime State Telemetry & Control Hub Register Invariant)
The analysis engine and session runners must synchronize active governance variables to `LCM_Inventory/data/session_state/active_session.json` (mirrored in `.agents/ACTIVE_SESSION.md`) and expose them to the LCM Control Hub:

| State Register | Type | Permitted Values | Enforcement & Display Rule |
|:---|:---|:---|:---|
| `LCM_OperatingMode` | String | `READ_ONLY_ANALYSIS`, `GOVERNED_IMPLEMENTATION`, `CIRCUIT_BREAKER_HALT` | Displayed in Control Hub topbar/status rail. If `READ_ONLY_ANALYSIS`, execution dispatchers reject write operations. |
| `LCM_ActiveGate` | String | `STEP_001` .. `STEP_nnn` | Identifies current node in the interactive decision DAG. |
| `LCM_SearchRadius` | Integer | Integer $\le 2$ (Default `2`) | Fences ripgrep / search tool exploration depth. |
| `LCM_SettledFacts` | Array[String] | Array of IDs (e.g. `["F-001", "F-002"]`) | Prevents redundant rediscovery of settled facts. |
| `LCM_OpenHypotheses`| Array[String] | Array of IDs (e.g. `["HYP-001", "HYP-002"]`) | Tracks open hypotheses currently under investigation. |
| `LCM_CircuitBreaker`| Boolean | `true`, `false` | True when tripped; displays resumption block alert. |

---

### RULE-ANA-007 (Analysis Evidence Artifact Retention Invariant)
1. **Persistent Analysis Artifacts**: Tool-generated inventories, correlation reports, evidence tables, and intermediate datasets that are required for a subsequent refinement step or analysis level `MUST` be stored in the active session workspace under `files/`, not in an ephemeral temporary directory.
2. **Retention Window**: An analysis artifact `MUST NOT` be deleted merely because one analysis level has concluded. Retain it until the operator explicitly requests disposal or the dependent refinement and follow-on analysis levels have completed.
3. **Regeneration Provenance**: If an artifact is lost and regenerated from current inputs, the regenerated artifact `MUST` record its generation timestamp, source scope, and deterministic generation method. It `MUST NOT` be represented as the original artifact.
4. **Refinement Accessibility**: When an analysis report is intended for operator review or a later refinement, provide a compact visualization derived from the retained machine-readable artifact. The visualization may summarize branch-level evidence but `MUST` preserve the source location and ordered check outcomes for every reported named functional element.

### RULE-ANA-008 (Level 1 Branch Refinement & Definition Separation)
1. **Definition and Evidence Separation**: A consistency analysis `MUST` store approved, operator-editable intent in a definition artifact and machine-generated findings in immutable run artifacts. Evidence artifacts `MUST NOT` be manually edited to redefine an analysis.
2. **Identifier Convention**: A definition uses `CON-nnn-Lnn`; its ordered steps use `CON-nnn-Lnn-Smmm`; each retained generated run uses `CON-nnn-Lnn-Rnnn`. A refinement `MUST` produce a new run and preserve its prior run.
3. **Public Parameter Gates**: Level 1 conditions that test parameters of public commands or exported module functions are documentation-traceable. The runner `MUST` record referenced public parameters and apply the ordered check hierarchy from `RULE-ANA-000`.
4. **Purpose and Design Comments**: Strong nearby comments that state a purpose, rationale, invariant, rule, safety boundary, gate, contract, compatibility constraint, design decision, or policy are semantic evidence. Deterministic literal matching `MUST NOT` claim semantic equivalence; unresolved semantic evidence is marked for semantic review.
5. **Internal Control Flow**: Conditions that only operate on local implementation state, iteration, cleanup, serialization, diagnostics, or other non-public mechanics are retained as navigational evidence but excluded from top-level documentation-completeness discrepancies.
6. **Parse-Limitation Transparency**: When AST construction reports unresolved cross-file type references but returns an AST, the runner `MAY` continue with that AST only after recording the source and limitation in the generated evidence/log. Any syntax or structural parser failure `MUST` halt the run.
7. **Alternative Branch Coverage**: For an `IfStatementAst`, the runner `MUST` retain a distinct branch record for its initial `if` condition and every `elseif` condition. Each condition record `MUST` include a stable branch kind and zero-based branch index. An `else` clause `MUST` be retained as an explicit fallback record with no predicate; it `MUST NOT` be classified as a public parameter documentation failure solely because an earlier conditional branch references a public parameter. Each branch record `MUST` retain the source extent of its enclosed body so Level 1 can analyze branch-contained functional elements with the same classification rules.
8. **Parameter-Presence Safety Nets**: A condition that tests only whether a public parameter is present, absent, null, empty, or whitespace is a safety-net mechanic, not a documentation-relevance gate. It is retained as navigational evidence and its enclosed body remains analyzable. A condition that combines parameter presence with any other state, value, authorization, or environmental predicate remains documentation-traceable.
9. **Deferred Control Constructs**: `try` / `catch` / `finally`, `trap`, and `switch` are separate control constructs. They require an explicit later definition revision and `MUST NOT` be inferred from the alternative-branch model.

### RULE-ANA-009 (Analysis Run Provenance & Retention)
1. **Immutable Run Location**: Generated evidence runs `MUST` be stored under `LCM_Inventory/data/analysis/history/`; only approved, operator-editable definitions reside under `LCM_Inventory/data/analysis/definitions/`.
2. **Immutable Provenance Minimum**: Every run `MUST` record its analysis and run identifiers, generation timestamp, definition path, definition version and SHA-256, baseline-evidence path and SHA-256, runner version, source scope, Step 0 rule-baseline result, matching method, parse limitations, summary counts, and per-element evidence.
3. **No Overwrite Rule**: A runner `MUST` calculate the next available `Rnnn` identifier by default and reject any attempt to overwrite an existing evidence artifact.
4. **Regenerable Presentation Artifacts**: HTML views, Markdown projections, and session-local copies are temporary visualizations. They `MAY` be deleted after the corresponding canonical JSON evidence has been retained and verified.
5. **Major-Release Cleanup**: At major release $M$, remove superseded, unreferenced analysis evidence older than the $M-2$ retention horizon. Preserve an evidence run when it is referenced by an active, completed, published, or permanent-evolution CRP/ledger record. Retain the active definition and its versioned history irrespective of this cleanup.

---

<a id="decisioncascadegovernancepolicymd"></a>
## Rule #11: DecisionCascadeGovernancePolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/DecisionCascadeGovernancePolicy.md`

# File: DecisionCascadeGovernancePolicy.md

Module: DecisionCascadeGovernancePolicy  
Purpose: Authoritative governance policy for System-1/System-2 Decision Cascade, Sub-85% Low-Confidence Triage, Standalone Gate 2A Documentation Checkpoint, and Pre-Push Clean State switch reset.  
Path: .agents/rules/DecisionCascadeGovernancePolicy.md  
Authors: Rolf, LCM_AI Engine  
Version: 10.8.3  
Content-Since: 10.8.2  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Quick-Reference Invariants Table

| Rule ID | Name | Domain | Core Invariant |
|:---|:---|:---|:---|
| `RULE-DEC-001` | **Decision Cascade Architecture** | System-1 / System-2 Execution | Zero-latency Stage 0 pre-gate, bounded Stage 1 decider client ($\le 1500\text{ms}$), and zero-regression Stage 2 fallback. |
| `RULE-DEC-002` | **Sub-85% Low-Confidence Triage Invariant** | Operator Observability | Model confidence $< 85\%$ must never be silently discarded; surfaces explicit `noul` reasoning and operator triage choices. |
| `RULE-DEC-003` | **Gate 2A Standalone Documentation Checkpoint** | Pre-Commit Stabilization | Independent documentation completeness & consistency audit prior to final visual code review (Gate 2B / Beyond Compare 5). |
| `RULE-DEC-004` | **Gate 2A Automated Bypass Conditions** | Friction-Free Velocity | Automatic bypass for low-significance / mechanical changes and rapid-iteration minimal-testing cycles (`-MinimalTests`). |
| `RULE-DEC-005` | **Pre-Push Clean State & Relief Switch Reset** | Remote Synchronization | Remote `PUSH` deactivates all development relief switches (`minimal-tests`, `coarse` review, `doit` flow mode); blocks unverified `[minimal-tests]` proposals. |

---

## 2. Rule Specifications

### RULE-DEC-001: Multi-Stage System-1 Decision Cascade Architecture
1. Any automated proposal or code evaluation tool shall coordinate through the single orchestrator entry point (`Invoke-LcmDecisionGate.ps1`).
2. **Stage 0 (Deterministic Pre-Gate)**: Executes pure, zero-latency PowerShell validation (YAML frontmatter, scope boundaries, rule link integrity, elevation governance). Hard violations immediately halt execution with exit code 1 without invoking remote services.
3. **Stage 1 (System-1 Decider Client)**: Encapsulates `/v1/systemone` HTTP protocol (`noul`, `choice`, `score`). Enforces a strict timeout of $\le 1500\text{ms}$. If unconfigured, offline, or timed out, execution transparently delegates to Stage 2.
4. **Stage 2 (System-2 Fallback Adapter)**: Executes baseline LCM deterministic quality gates (`Test-RepoReadiness.ps1` / `Test-GeneralReadiness.ps1`), guaranteeing zero functional regression.

### RULE-DEC-002: Sub-85% Low-Confidence Operator Triage Invariant
1. When the System-1 decider produces a confidence score below the threshold ($< 0.85$), the orchestrator shall NOT silently mask or discard the model's reasoning.
2. The orchestrator must surface an explicit diagnostic banner displaying:
   - Proposal ID and target repository.
   - LEV recommendation (`Approve`, `Reject`, `Defer`).
   - Confidence percentage.
   - `noul` plain-English justification chain.
3. In interactive mode, the operator shall be offered the explicit choices:
   - **[1] Accept LEV Decision**: Concur with model skepticism and halt for refinement.
   - **[2] Operator Override**: Certify the change as intentional and force approval.
   - **[3] Fallback to System-2**: Escalate to deterministic AST and quality gate evaluation.

### RULE-DEC-003: Standalone Gate 2A Documentation Checkpoint
1. Before entering the final visual Beyond Compare review (Gate 2B) and committing code locally, the proposal shall pass a dedicated **Gate 2A: Documentation Completeness & Consistency Check**.
2. Gate 2A verifies:
   - **Tripartite Proposal Alignment** (`RULE-DOC-001`): `Specification.md`, `Implementation_Plan.md`, and `Walkthrough.md` exist and match the actual implementation.
   - **Empirical Evidence Invariant**: `Walkthrough.md` contains verified console test output and pass counts (no placeholder or synthetic claims).
   - **Caveats & Rationale Synchronization** (`RULE-DOC-011`): Architectural compromises or known limitations are documented.
   - **Header Timestamp Parity** (`RULE-DOC-010`): All modified source files and markdown documents carry current `YYYY-MM-DD HH:mm:ss` timestamps.
3. **Semantic-Delta Restart Trigger (`RULE-LCM-025`)**: If Gate 2A reveals unaddressed rough edges, ambiguity, or architectural drift, the operator or agent shall pause code completion, clean up the specification, and execute a semantic-delta restart rather than committing half-baked work.

### RULE-DEC-004: Gate 2A Automated Bypass Conditions
To eliminate friction and prevent reviewing irrelevant details, Gate 2A shall be automatically bypassed under two explicit conditions:
1. **Low-Significance / Mechanical Changes**:
   - Changes with zero contract, interface, or behavioral impact (e.g., internal variable renames, comment adjustments, formatting, or 2-attempt mechanical bug fixes per `RULE-REV-002`).
   - Gate 2A auto-passes with: `[GATE 2A: BYPASSED] Low-significance mechanical change; no contract impact.`
2. **Minimal-Testing Cycles (`RULE-LCM-023`)**:
   - When `-MinimalTests` is active, or the proposal carries `"state": "completed"` with `"test_scope": "minimal"`.
   - Gate 2A auto-passes with: `[GATE 2A: DEFERRED] Minimal testing active; documentation polishing deferred until final verification.`

### RULE-DEC-005: Pre-Push Clean State & Relief Switch Reset Invariant
1. **Zero-Bypass on Remote Push**: At the time of `PUSH` (`Invoke-LCM_Push.ps1`), *there are no irrelevant documentation aspects*. Gate 2A is strictly enforced with zero bypasses allowed.
2. **Interactive Pre-Publish Triage**: If Relief Mode is active or any proposal carries minimal-test debt (`"state": "completed"` with `"test_scope": "minimal"`, or `quality_checks_deferred: true`) at publish time, `Invoke-LCM_Push.ps1` shall not silently bypass or abruptly fail. It must present the four-choice pre-publish triage:
   - `[1] Force Requalification`: Executes the transparent Stepwise Requalification Pipeline to bring all code and proposals into full qualification before push.
   - `[2] Circumvent / Force Push`: Temporarily bypasses preflight gating with an explicit audit receipt (`-BypassReliefGate` / `-ForceRelief`).
   - `[3] Continue (May Fail)`: Proceeds without altering state; fails downstream if unresolvable blockers remain.
   - `[4] Cancel`: Immediately aborts the publish pipeline, leaving git working trees and relief switches untouched.
3. **Stepwise Requalification & Dynamic Remediation Invariant**:
   - Requalification shall not be executed as an opaque, silent black box. It must execute as a transparent Directed Acyclic Graph (DAG) with discrete, numbered steps and real-time operator progress feedback (`[1/5] Reset Switches`, `[2/5] AST & Syntax Gate`, `[3/5] Quality Gates`, `[4/5] Proposal State Upgrade`, `[5/5] Push Hand-off`).
   - If any step encounters a failure, syntax drift, or quality gate violation, the pipeline shall **dynamically inject an interactive remediation step (`Step X.a`)** offering targeted resolution choices (`[Auto-Remediate]`, `[Inspect]`, `[Retry]`, `[Skip/Defer]`, `[Abort]`) rather than terminating with an unhandled fatal exception.
4. **Automated Relief Switch Reset**: Successfully executing a remote push shall automatically reset all temporary development relief switches across the workspace:
   - `review_granularity` $\rightarrow$ `tight` (clearing `coarse`).
   - `flow_mode` $\rightarrow$ `standard` (clearing `doit`).
   - `always_proceed` $\rightarrow$ `$false`.
   - `testing_mode` $\rightarrow$ `active`.
   - `minimal_tests` $\rightarrow$ `$false`.
5. This guarantees that post-push, the workspace immediately reverts to a pristine, fully guarded, zero-assumption baseline.

---

<a id="powershellstandardspolicymd"></a>
## Rule #12: PowerShellStandardsPolicy.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/PowerShellStandardsPolicy.md`

# File: PowerShellStandardsPolicy.md

Module: PowerShellStandardsPolicy  
Purpose: Defines mandatory PowerShell 7 (pwsh) standards for strict mode resilience, verb compliance, string interpolation, intermediate code execution, and pipeline hygiene.  
Path: .agents/rules/PowerShellStandardsPolicy.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.4  
Content-Since: 10.8.3  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Governance Rules

### RULE-PS-001: Safe Collection & Array Handling under StrictMode
Under `Set-StrictMode -Version Latest`, PowerShell disables scalar property virtualization. Accessing `.Count` or `.Length` on a scalar result that does not natively define it throws a `PropertyNotFoundException`.
- **Mandatory Invariant**: All command outputs, function returns, or expressions that may yield `$null`, a single scalar item, or an array `MUST` be wrapped in the array subexpression operator `@(...)` before evaluating `.Count`, accessing indices, or iterating.
- **Correct**:
  ```powershell
  $items = @(Get-ChildItem -Path $targetPath -Filter *.md)
  if ($items.Count -gt 0) { ... }
  ```
- **Forbidden**:
  ```powershell
  $items = Get-ChildItem -Path $targetPath -Filter *.md
  if ($items.Count -gt 0) { ... }  # Throws PropertyNotFoundException if 1 item returned
  ```

---

### RULE-PS-002: Approved Microsoft Verb Compliance
All exported module cmdlets and public functions `MUST` strictly adhere to standard Microsoft approved verbs (`Get-Verb`).
- **Canonical Naming**: Use approved prefixes (`Get`, `Set`, `New`, `Update`, `ConvertFrom`, `Resolve`, `Invoke`, `Add`, `Remove`, `Test`, `Export`, `Format`).
- **Legacy & Domain Aliases**: If a legacy or colloquial name is desired (e.g., `Sync-CRJunctions`, `Parse-ProposalIdExpression`), the canonical implementation `MUST` use an approved verb (e.g., `Update-CRJunctions`, `Resolve-ProposalIdExpression`), and expose the legacy name via `Set-Alias -Name <Legacy> -Value <Canonical>` and `Export-ModuleMember -Alias`.

---

### RULE-PS-003: Colon-Safe String Interpolation & Boundary Delimitation
When interpolating a variable immediately followed by a colon (`:`) within any double-quoted string, error message, or inline `-Command` execution block, developers and AI agents `MUST` delimit the variable using `${var}:` or `$($var):`, or use explicit string concatenation (`'Prefix ' + $var + ':'`) or format operator (`"{0}:" -f $var`).
- **Rationale**: PowerShell treats `$var:` as an unclosed scope qualifier or drive specification (like `$env:`, `$script:`, `$global:`), causing a fatal `ParserError: Variable reference is not valid. ':' was not followed by a valid variable name character.`
- **Universal Scope Mandate**: This rule applies with zero exception to **all ad-hoc, intermediate, or one-liner inline commands** (e.g., `Write-Error "Error in $f:"` is strictly forbidden).
- **Correct**:
  ```powershell
  Write-Error "AST error in ${f}: $($errors | Out-String)"
  Write-Host ("Created Proposal #{0}: {1}" -f $newId, $Title)
  Write-Host "Created Proposal #$($newId): $Title"
  Write-Host ('AST error in ' + $f + ':')
  ```
- **Forbidden**:
  ```powershell
  Write-Error "AST error in $f: $errors"         # Throws ParserError ($f: treated as drive scope)
  Write-Host "Created Proposal #$newId: $Title"  # Throws ParserError
  ```
- **Mechanical Linter Pattern**: Any occurrence of `\$[a-zA-Z0-9_]+:(?!\/\/|[a-zA-Z])` within double-quoted strings or inline code is a quality gate violation.

---

### RULE-PS-004: Pester v5 Hyphenated Assertion Syntax
All test assertions in `*.Tests.ps1` files `MUST` utilize Pester v5 hyphenated assertion operators per repository quality gates (`Assert-PesterV5Syntax`).
- **Correct**: `Should -Be`, `Should -Not -BeNullOrEmpty`, `Should -BeGreaterThan`, `Should -Throw`.
- **Forbidden**: Legacy unhyphenated assertions (`Should Be`, `Should Not BeNullOrEmpty`).

---

### RULE-PS-005: StrictMode & ErrorAction Defaults
Every production script and module file `MUST` declare strict execution defaults at the beginning of the file:
```powershell
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
```

---

### RULE-PS-006: Pipeline Hygiene & Identifier Formatting
- **Assign `$_` First**: In complex `ForEach-Object` pipeline blocks, assign `$_` or `$PSItem` to an explicitly named local variable immediately before nested operations.
- **Function Pipeline Hygiene (Libraries & Atoms)**: In module functions, cmdlets, and library atoms that return values, unneeded command output `MUST` be suppressed using `| Out-Null`, `[void]`, or `$null = ...` to prevent corrupting caller return streams.
- **Interactive CLI & User Scripts Exemption**: User-facing execution scripts, CLI tools, diagnostics, and reports are **exempt** from pipeline suppression for intentional console output, status reporting, and table rendering (`Write-Host`, `Format-Table`, progress messages).
- **ASCII-Only Identifiers**: Variable, parameter, and function names must be strictly ASCII-only (umlauts and special characters permitted only in string literals and comments).

---

### RULE-PS-007: Test Suite Elevation Gating & Runtime Normalization
1. **Pre-Flight Elevation Check**: Test files asserting administrative or privileged capabilities `MUST` inspect `[Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole('Administrator')` during `BeforeAll`.
2. **Graceful Skip Invariant**: Tests that require Administrator privileges `MUST NOT` attempt live writes when running under an unprivileged user context. They `MUST` either:
   - Gracefully skip live execution (`-Skip:$(-not $isAdmin)`), OR
   - Restrict in-process validation strictly to AST parsing and declarative schema checks, delegating live execution to `Invoke-ElevatedTest.ps1`.
3. **Block Scoping**: `BeforeAll` and `AfterAll` blocks `MUST ALWAYS` reside strictly inside `Describe` or `Context` blocks to ensure compatibility across test runners.

---

### RULE-PS-008: Mandatory File Header Metadata & Date Invariant
All PowerShell scripts (`*.ps1`, `*.psm1`, `*.psd1`) `MUST` contain a standardized metadata header containing the canonical fields:
- `Module`: Canonical module or script identifier.
- `Purpose`: Brief 1-2 sentence description of functionality.
- `Path`: Canonical absolute or repository-relative path.
- `Authors`: Author names and/or AI engine attribution.
- `Version`: Semantic version or date-based version (`YYYY-MM-DD` or `MAJOR.MINOR.PATCH`).
- `Date`: Modification date (`YYYY-MM-DD`).

**Date & Version Update Invariants**:
- **Date Invariant**: Whenever an existing script is modified, the `Date:` field `MUST` be updated to the current date/timestamp (`YYYY-MM-DD` or `YYYY-MM-DD HH:mm:ss`). AI agents `MUST NOT` leave stale dates upon modifying script files.
- **Single-Commit Version Increment Invariant**: Whenever a script or module is modified under a CRP, BUG, or FIX, its version number `MUST` only be incremented **ONCE** across the editing cycle leading up to its associated review-acceptance commit (`COMPLETE`; strictly bound to that commit, not to `push` and not to checkpoint commits (`RULE-REV-001` item 7)). Intermediate edits, turns, or iterations prior to committing `MUST NOT` repeatedly increment the version. The version is incremented again `ONLY IF` that script or module is modified again in a subsequent commit cycle after a commit has taken place.

**Canonical Header Format**:
```powershell
<#
.SYNOPSIS
    Brief summary.
.DESCRIPTION
    Module: <ScriptOrModuleName>
    Purpose: <Description>
    Implementation Choices (<CRP-ID>): <Architectural decisions, trade-offs, and rationale>
    Path: <Path>
    Authors: <Author>
    Version: <Version>
    Date: <YYYY-MM-DD>
.NOTES
    Caveats: <Runtime constraints, elevation boundaries, timeout behaviors, and failure modes>
#>
```

---

### RULE-PS-009: Mandatory Structured Tool Logging & Summary Invariants
All PowerShell automation tools performing system mutations, diagnostics, remediations, repairs, or administrative tasks `MUST`:
1. **Persistent Audit Logging & Timestamp Precision**: Automatically write a timestamped log file (named `<ToolName>-yyyyMMdd_HHmmss.log`) to the repository-scoped `logs/` directory or `LCM_Inventory/data/logs/lcm/` (with fallback to `$env:TEMP/lcm/logs/` if repository logs are unavailable or unwritable) with at least second-level precision (`yyyy-MM-dd HH:mm:ss` or `yyyy-MM-dd HH:mm:ss.fff`). The minute-level format (`YYYYMMDD_HHMM`) is restricted strictly to assistant chat response headers and `MUST NOT` be used in tools or log entries.
2. **Structured Log Levels**: Classify every message using standard log levels: `[INFO]`, `[WARN]`, `[ERROR]`, `[DEBUG]`, `[ACTION]`, `[SUMMARY]` (converging on the `LCM_Shared/Logging` standard).
3. **Mandatory `[SUMMARY]` Footer**: Emit a standardized terminal and log summary block upon completion displaying:
   - Tool name
   - Version number
   - Execution status (`COMPLETED` / `FAILED`)
   - Exact log file path on disk
   - Execution timestamp (including at least seconds: `yyyy-MM-dd HH:mm:ss`)
4. **Detailed Inspection Support (`-ShowAll`)**: Tools must support `-ShowAll` / `-Detailed` to expose granular step-by-step diagnostic telemetry to the interactive terminal.

---

### RULE-PS-010: Mandatory `-h` / `-Help` CLI Parameter Support
All standalone PowerShell scripts, diagnostic tools, and CLI automation utilities `MUST`:
1. **Explicit Help Parameter**: Declare `[Alias('h', '?')][switch]$Help` in the `param(...)` block.
2. **Help Intercept & Exit**: When `-h`, `-Help`, or `-?` is passed, the tool `MUST` display a comprehensive, clean usage help screen (detailing synopsis, parameter reference table, and copy-paste examples) and exit cleanly without executing any mutation actions or throwing `ParameterBindingException`.
3. **Caller Admin Dependency Disclosure & Anti-Staleness**: In conformance with `RULE-ELEV-007`, if a script delegates to, orchestrates, or depends upon any tool requiring administrative privileges (`Admin = $true`), its help screen and `.DEPENDENCIES` header block `MUST` explicitly declare that administrative dependency. Conversely, when the dependency is removed or decoupled, the help documentation `MUST` be updated immediately to purge the stale administrative reference.

---

### RULE-PS-011: Interactive Desktop Dispatch Invariant (Session 1 Routing)
All PowerShell scripts, automation tools, and diagnostic reporters that launch interactive GUI applications, web browser dashboards, text editors (Notepad/Notepad++), File Explorer windows, or visible terminal consoles on behalf of the user `MUST`:
1. **Interactive Session Isolation Awareness**:
   Never assume script execution is running inside the interactive desktop. When executed from background agent sessions, IDE workers, or automated task runners (Session 0), raw `Start-Process` invocations are isolated and completely invisible on the user's physical screen.
2. **Mandatory Desktop Dispatch Routing**:
   Desktop GUI execution `MUST` be routed through the DO gateway (`LCM_Inventory\DoT\do.exe` / `do.cmd`) communicating with the background Session 1 Desktop Daemon on port 9876:
   ```powershell
   $doExe = "LCM_Inventory\DoT\do.exe"
   if (Test-Path $doExe) {
     & $doExe "explorer.exe `"$htmlPath`"" | Out-Null
   } else {
     Start-Process $htmlPath
   }
   ```
3. **Privileged GUI Elevation**:
   When launching tools requiring administrative elevation in the interactive session, route through `do.exe "<command>" -elevated` rather than relying on in-process `Start-Process -Verb RunAs`.
4. **Applies Universally To**:
   - HTML Dashboards (`TOOLS_VIEWER.html`, `INVENTORY_VIEWER.html`, `CMD_FOLDER_ANALYSIS.html`)
   - File Explorers (`explorer.exe /select,"<Path>"`)
   - Text Editors (`notepad.exe`, `notepad++.exe`)
   - Interactive Consoles & Terminals (`wt.exe`, `pwsh.exe -NoExit`)

---

### RULE-PS-012: Prohibition of Bare Inline `(if ...)` in Command Invocations
PowerShell parses parentheses `(...)` as an expression group. In PowerShell syntax, `if`, `switch`, and `foreach` are **language statements**, not expressions.
- **The Failure**: Placing a bare `(if (...) { ... } else { ... })` inside a command argument causes the parser to treat `if` as a cmdlet/function name, throwing:
  `The term 'if' is not recognized as a name of a cmdlet, function, script file, or executable program.`
- **Mandatory Invariant**:
  1. **Primary Standard (Pre-assignment - Recommended)**: Pre-calculate the conditional value into an explicitly named local variable immediately before invoking the command.
     ```powershell
     $targetSubsystem = if ($Group -ne 'All') { $Group } else { 'LCM' }
     Build-LcmToolIndexHtml -Subsystem $targetSubsystem
     ```
  2. **Subexpression `$()` Standard**: If evaluated inline, developers `MUST` prefix with the subexpression operator `$(`:
     ```powershell
     Build-LcmToolIndexHtml -Subsystem $(if ($Group -ne 'All') { $Group } else { 'LCM' })
     ```
  3. **PowerShell 7+ Ternary Operator**: Use standard ternary syntax `($cond ? $trueVal : $falseVal)`:
     ```powershell
     Build-LcmToolIndexHtml -Subsystem ($Group -ne 'All' ? $Group : 'LCM')
     ```
- **Strictly Forbidden**:
  ```powershell
  Build-LcmToolIndexHtml -Subsystem (if ($Group -ne 'All') { $Group } else { 'LCM' })  # Fatal Parser Error
  ```

---

### RULE-PS-013: Module Import Parameter Compliance (`Import-Module -Name`)
Unlike filesystem cmdlets (`Get-Content`, `Test-Path`, `Set-Content`), `Import-Module` does `NOT` accept a `-LiteralPath` parameter.
- **Mandatory Invariant**: Always use `-Name` or positional path when importing `.psm1` or `.psd1` files:
  ```powershell
  Import-Module -Name $modulePath -Force
  ```
- **Forbidden**:
  ```powershell
  Import-Module -LiteralPath $modulePath -Force  # ParameterBindingException
  ```

---

### RULE-PS-014: High-Performance NTFS Permission & Smart Inheritance Standard
Brute-force file-by-file recursion (`icacls /T`, `takeown /R`) across entire storage volumes causes millions of redundant disk writes and extreme execution latency (15-45 minutes).
- **Mandatory Invariant**:
  1. Scripts managing NTFS security descriptors `MUST` establish container and object inheritance (`(OI)(CI)(F)`) on parent/root nodes and re-enable clean inheritance (`/inheritance:e`) to allow child objects to inherit permissions dynamically in 0ms.
  2. Explicit `icacls` or `takeown` executions `MUST` be targeted specifically to directory nodes where inheritance is severed or blocked (`Acl.AreAccessRulesProtected == $true`), explicit `DENY` rules are present, or directory links (junctions, symbolic links) require `/L` link-level authorization.
  3. Blind whole-volume recursive rewriting across millions of healthy inheriting files is strictly prohibited.

---

### RULE-PS-015: Variable String Interpolation and Colon Boundaries
The bare syntax `"$var:"` inside double-quoted strings is **strictly prohibited** to avoid PowerShell scope-provider collisions (`ParserError`). PowerShell parses `$identifier:` as an unclosed scope qualifier (`$global:`, `$script:`, `$env:`, drive provider `C:`), causing a fatal parse error at script load time.

- **Mandatory Invariants**:
  1. **Brace Delimitation**: Whenever an interpolated variable is immediately followed by a colon or any non-identifier character that would ambiguate the variable boundary, enclose the variable name in curly braces:
     ```powershell
     Write-Host "Verified Baseline Resolution: [${commitSha}: $commitMsg]"
     Write-Host "Drive root: ${driveLetter}:\\"
     ```
  2. **Format String Alternative**: Use PowerShell format strings as a fully safe alternative for structured output:
     ```powershell
     Write-Host ("Verified Baseline Resolution: [{0}: {1}]" -f $commitSha, $commitMsg)
     ```
  3. **Sub-Expression for Object Properties**: Object property access and nested expressions inside double-quoted strings `MUST` always use sub-expression syntax:
     ```powershell
     Write-Host "Status: $($result.Status) at $($result.Timestamp)"
     ```

- **Strictly Forbidden**:
  ```powershell
  Write-Host "Baseline: [$commitSha: $commitMsg]"   # ParserError — $commitSha: treated as scope qualifier
  Write-Host "Drive: $driveLetter:\\"               # ParserError — $driveLetter: treated as drive provider
  Write-Host "Value: $obj.Property"                 # Silent failure — expands $obj then appends literal '.Property'
  ```

---

### RULE-PS-016: Single-Quoted Here-String Invariant for Inline & Intermediate Code
When an AI agent or automated script invokes PowerShell commands via `pwsh -Command` (intermediate code execution in chat or orchestration), multi-line script blocks, path-bearing commands, and nested string interpolations `MUST` be enclosed in **single-quoted here-strings** (`@' ... '@`).
- **Rationale**: Double-quoted command strings unescape outer quotes and mangle backslashes (`\`) prematurely during CLI argument parsing, triggering fatal `ParserError` or `ParameterBindingException` (`A positional parameter cannot be found that accepts argument...`).
- **Mandatory Invariant**:
  ```powershell
  pwsh -NoProfile -Command @'
    $target = 'Git_Repositories'
    Write-Host "Target: $target"
  '@
  ```
- **Forbidden**: Passing multi-line or path-heavy scripts via double-quoted strings (`pwsh -Command "..."`).

---

### RULE-PS-017: Lock-Free Concurrency & FileShare Invariant
When inspecting, reading, or hashing files in active, synchronized, or cloud-mirrored directories (such as `D:\GDrive\`, `.gemini\`, or live daemon roots), file handles `MUST NOT` be opened with exclusive locks (`FileShare.None`).
- **Mandatory Read Pattern**: Employ explicit `[System.IO.FileStream]` with `[System.IO.FileShare]::ReadWrite` or non-exclusive readers:
  ```powershell
  $fs = [System.IO.FileStream]::new($file, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
  try {
      $hashBytes = $sha256.ComputeHash($fs)
  } finally {
      $fs.Dispose()
  }
  ```
- **Mandatory Write Pattern**: Writes to shared or synced paths `MUST` use atomic temporary file staging (`.tmp` $\rightarrow$ `[System.IO.File]::Move($tmp, $dest, $true)`) wrapped in an exponential backoff retry loop (minimum 3 attempts).

---

### RULE-PS-018: Reparse Point & Link Shell Extension (LSE) Safe Deletion Invariant
NTFS directory junctions and symbolic links represent discrete filesystem reparse pointers.
- **Mandatory Invariant**: Deleting a link or link `MUST NEVER` invoke naive recursive deletion (`Remove-Item -Recurse -Force`) without reparse verification, as some PowerShell engines traverse into the link and delete physical target files.
- **Safe Deletion**:
  1. Inspect the reparse attribute: `$item.Attributes -band [System.IO.FileAttributes]::ReparsePoint`.
  2. Call `.Delete()` directly on the filesystem item: `(Get-Item -LiteralPath $path -Force).Delete()`.
  3. Or delegate to Windows shell / Link Shell Extension (LSE) tools or `cmd /c rmdir $path`.

---

### RULE-PS-019: Universal Scope Invariant (Script & Intermediate Code Parity)
The PowerShell standards codified in this policy (`RULE-PS-001` through `RULE-PS-018`) apply with **equal force to both permanent repository scripts (`*.ps1`, `*.psm1`) and ad-hoc intermediate command blocks (`pwsh -Command`)**.
- The AI agent `MUST NOT` relax coding hygiene, error handling, strict typing, or parameter safety when generating inline or temporary execution blocks.
- **Runtime Host Mandate**: The workspace engine is **PowerShell 7 (`pwsh`) exclusively**. Invoking legacy `powershell.exe` (Windows PowerShell 5.1) is strictly prohibited. Modern PS7 features (`||`, `&&`, ternary `? :`, null-coalescing `??`) are fully authorized and preferred.

---

### RULE-PS-020: Class Dependency Runspace Pre-loading for AST Validation
When performing static AST validation on PowerShell scripts that utilize custom classes as type annotations, all prerequisite class definition files must be dot-sourced into the runspace before invoking `[System.Management.Automation.Language.Parser]::ParseFile()`.
- **Rationale**: PowerShell's AST parser cannot resolve custom type tokens unless the type is already loaded in the active runspace, throwing false-positive syntax errors.

---

### RULE-PS-021: Mandatory Pre-Handoff AST Syntax Gate & Zero-Assumption Testing Invariant
Whenever a permanent repository script (`*.ps1`, `*.psm1`, `*.psd1`) or test file is created or modified by an AI agent or developer:
1. **Mandatory Pre-Handoff AST Parse Gate**: The agent `MUST` validate the script using PowerShell's native AST parser `[System.Management.Automation.Language.Parser]::ParseInput()` before declaring a task complete, proposing completion, or handing control back to the operator. Zero syntax errors or parse warnings are tolerated.
2. **Zero-Assumption Testing Invariant**: The agent `MUST NOT` assume or assert that code is valid, ready, or functional without executing either its unit tests (Pester) or an explicit syntax parse first. Relying on visual inspection alone or declaring ready without executing test verification is strictly prohibited.

---

### RULE-PS-022: Prohibition of POSIX/Bash Backslash Escaping in PowerShell
1. **Backslash Literal Character Invariant**:
   In PowerShell language syntax, the backslash (`\`) is strictly a literal character—primarily reserved for filesystem directory separation or inside regular expression strings. It is **never** a language escape character. (PowerShell's language escape character is the backtick `` ` ``, which is separately forbidden per `no-backticks: forbidden`).
2. **Prohibition of POSIX Escaping (`\$`, `\"`, `\n`)**:
   Developers and AI agents `MUST NEVER` use Unix/POSIX-style backslash escaping (`\$`, `\"`, `\n`, `\t`) inside PowerShell double-quoted strings, script blocks, or inline `-Command` parameters to suppress variable interpolation or escape quotes.
   - Using `\$var` causes PowerShell to treat `\` as part of the token, parsing it as a command/executable invocation (e.g. `\.status: The term '\.status' is not recognized as a name of a cmdlet, function, script file, or executable program`).
3. **Mandatory Interpolation Suppression & Quote Boundary Standards**:
   - To prevent outer or intermediate shell variable pre-expansion in inline `pwsh -Command` blocks, enclose the code in **single quotes (`'...'`)** or single-quoted here-strings (`@' ... '@`) per `RULE-PS-016`.
   - To include literal dollar signs or quotes in strings, use single-quoted literals, the format operator (`"{0}" -f '$literal'`), or string concatenation (`'$' + $var`).
4. **Pre-Flight Linter & AST Scan Pattern**:
   Any occurrence of `\$[a-zA-Z0-9_]` or `\$PSItem` or `\$_` in PowerShell scripts or command blocks represents a fatal syntax defect and fails workspace readiness gates.

---

### RULE-PS-023: Left-Side Null Equality Comparison Invariant
In PowerShell equality comparisons (`-eq`, `-ne`), `$null` `MUST ALWAYS` be positioned on the **left side** of the operator.
1. **Rationale & Array Filtering Behavior**:
   In PowerShell, when the left operand of an equality operator is an array or collection, the operator acts as a filter returning elements that match, rather than evaluating to a scalar boolean. When `$null` is placed on the right (e.g. `$items -eq $null`), an array containing null elements yields an array of `$null`s (which evaluates to truthy), leading to subtle logical bugs. Placing `$null` on the left (`$null -eq $items`) guarantees an unambiguous scalar boolean comparison regardless of the right-hand operand type.
2. **PSScriptAnalyzer Alignment**:
   This invariant enforces complete compliance with PSScriptAnalyzer rule `PSPossibleIncorrectComparisonWithNull` (`$null should be on the left side of equality comparisons`).
3. **Mandatory Syntax Standard**:
   - **Correct**:
     ```powershell
     if ($null -ne $parent) { ... }
     while ($null -eq $response) { ... }
     ```
   - **Forbidden**:
     ```powershell
     if ($parent -ne $null) { ... }   # Violates RULE-PS-023 / PSPossibleIncorrectComparisonWithNull
     while ($response -eq $null) { ... }
     ```

---

### RULE-PS-024: Prohibition of Implicit Confirmation & SupportsShouldProcess Over-Engineering
1. **Bare CmdletBinding Standard**:
   Custom workspace tools, cmdlets, and scripts `MUST NOT` declare `SupportsShouldProcess = $true` or specify `ConfirmImpact` attributes in their `[CmdletBinding()]` declarations. Scripts `MUST` use standard, bare `[CmdletBinding()]`.
2. **Rationale**:
   PowerShell's `SupportsShouldProcess` framework introduces implicit, out-of-band runtime confirmation prompts (especially when the host session's `$ConfirmPreference` is `High`). This causes unattended scripts and automated agent tools to stall waiting for interactive console input, obscures control flow, and creates contradictory execution behavior between interactive and non-interactive sessions.
3. **Explicit In-Code Confirmation Invariant**:
   If an operation genuinely requires operator confirmation (such as destructive disk operations, irreversible volume alterations, or data pruning), that confirmation `MUST` be implemented explicitly in the script's code flow (e.g., via `Read-Host`, explicit prompt logic, or dedicated `-Force` switch parameters), where all prompts, user choices, and outcomes are visibly logged and exceptions are caught via `try { ... } catch { ... }`.
4. **Opportunistic Remediation on Acceptance**:
   Whenever any existing script is edited, refactored, or reviewed under a proposal, any lingering `SupportsShouldProcess` or `ConfirmImpact` declarations `MUST` be removed as part of the standard pre-acceptance quality check.

---

### RULE-PS-025: Model-Atom-Controller (MAC) Modular Implementation Invariant
1. **Architectural Triad Separation**:
   PowerShell tool suites and command workflows across the workspace `MUST` adhere to the Model-Atom-Controller (MAC) architectural pattern:
   - **Model (`*State.psm1`, `*Data.psm1`)**: Encapsulates state persistence, data contracts, and schema invariants (e.g. SQLite DB access, JSON ledgers). Models execute zero UI rendering and zero workflow orchestration.
   - **Atom (`*Atoms.psm1`, `LCM_Shared/`)**: Reusable, single-purpose, highly cohesive functions that perform isolated operations (e.g. string formatting, AST parsing, token extraction, single system queries). Atoms must be pure or idempotent, stateless, and independently unit-testable.
   - **Controller / Dispatcher (`Invoke-*.ps1`, `Show-*.ps1`)**: Orchestrates atoms, evaluates flow switches, and coordinates execution flow between models, views, and external daemons. Controllers contain workflow logic but must not re-implement low-level atom routines.
2. **Code Segment Bounding**:
   Individual functions and atom bodies `MUST NOT` exceed bounded cognitive complexity. Monolithic script files exceeding 500 lines `MUST` externalize discrete functional blocks into cohesive modular atoms.
3. **Mandatory Pester Unit Test Coverage**:
   Every newly created or refactored Atom module `MUST` be accompanied by a dedicated Pester v5 unit test suite (`tests/*Atoms.Tests.ps1`) verifying both nominal execution and error boundary conditions.

---

<a id="powershellrulesmd"></a>
## Rule #13: PowerShellRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/PowerShellRules.md`

# File: PowerShellRules.md

Module: PowerShellRules  
Purpose: Authoritative rules for PowerShell script generation and normalization.  
Path: .agents/rules/PowerShellRules.md  
Authors: Rolf  
Version: 10.8.3  
Content-Since: 10.2.2  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54  
Changelog:  
- 2026-11-06: Added prohibition of implicit confirmation & SupportsShouldProcess over-engineering (RULE-PS-024) mandating bare [CmdletBinding()] and explicit in-code confirmation.  
- 2026-11-06: Added null-on-left-in-comparisons invariant (RULE-PS-023) enforcing $null on the left side of equality comparisons ($null -eq / $null -ne) per PSScriptAnalyzer PSPossibleIncorrectComparisonWithNull.  
- 2026-10-13: Added no-posix-backslash-escapes invariant (BUG-264) prohibiting POSIX/Bash-style backslash escaping in PowerShell intermediate commands and scripts.  
- 2026-10-13: Added mandatory-ast-syntax-gate and zero-assumption-testing invariants to enforce pre-handoff AST validation and prohibit unvalidated completion claims.  
- 2026-10-13: Added inline-single-quotes invariant and colon-safe-interpolation rule to eliminate host shell pre-expansion and parsing errors.  
- 2026-10-13: Standardized on PS7 (pwsh) runtime exclusively; parity for intermediate code.  
- 2026-10-13: Split unified rule file; clarified ASCII constraints; stabilized PS rules.

POWERSHELL-RULES
- ps7-exclusive: pwsh (PS7) is mandatory workspace-wide; legacy powershell.exe (5.1) is forbidden
- intermediate-parity: rules apply equally to permanent scripts and inline pwsh -Command blocks
- inline-single-quotes: inline pwsh -Command blocks MUST use single-quoted script blocks '& { ... }' or here-strings to prevent outer shell variable pre-expansion ($var)
- colon-safe-interpolation: variables followed by colons MUST use explicit braces (${var}:)
- mandatory-ast-syntax-gate: every created or modified *.ps1, *.psm1, *.psd1 MUST undergo explicit AST parser validation ([System.Management.Automation.Language.Parser]::ParseInput) before handoff
- zero-assumption-testing: no tool, script, or proposal may be claimed ready without running either its unit tests or an explicit syntax parse first
- ascii-default: ASCII required; umlauts allowed in literal strings and comments
- utf8-without-bom: scripts must be UTF-8 without BOM
- newline-lf: scripts end with LF (INVARIANT-RULES newline-lf, BUG-365)
- no-backticks: forbidden
- no-posix-backslash-escapes: backslash (\) is strictly a filesystem path separator, never an escape character; \$ and \" escaping are forbidden
- null-on-left-in-comparisons: $null MUST always be placed on the left side of equality comparisons ($null -eq $var, $null -ne $var); placing $null on the right ($var -eq $null) is forbidden per RULE-PS-023
- no-implicit-confirmation: custom scripts and functions MUST NOT use SupportsShouldProcess = $true or ConfirmImpact; use bare [CmdletBinding()] and explicit in-code confirmations per RULE-PS-024
- no-interpolated-calls: forbid method calls inside interpolated strings
- assign-$_-first: always assign $_ to a variable before use
- no-non-ascii-identifiers: identifiers must be ASCII-only
- no-hidden-state: forbid hidden pipeline or implicit variable usage
- deterministic-output: identical input → identical output

POWERSHELL-METADATA
- scope: durable-memory
- location: .agents/rules/PowerShellRules.md

---

<a id="pythonrulesmd"></a>
## Rule #14: PythonRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/PythonRules.md`

# File: PythonRules.md

Module: PythonRules  
Purpose: Authoritative rule definitions for Python code quality, import ordering, string formatting, and linter compliance.  
Path: .agents/rules/PythonRules.md  
Authors: Rolf, LCM_AI Engine  
Version: 10.8.2  
Content-Since: 10.2.1  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Core Python Rules

### PYTHON-RULES
- **no-redundant-fstrings** (`RULE-PY-001` / `F541`): Never use `f"..."` or `f'...'` prefix on strings that contain no variable interpolation or `{...}` placeholder expressions. Use standard string literals `"..."` or `'...'`.
- **explicit-import-order** (`RULE-PY-002`): Ensure all module imports (e.g. `import sys`, `import os`) occur before executing any methods or properties on them (e.g. `sys.stdout.reconfigure()`).
- **clean-unused-imports** (`RULE-PY-003` / `F401`): Never leave unused imported modules or functions in Python source files.
- **clean-unused-variables** (`RULE-PY-004` / `F841`): Avoid assigning local variables that are never read, referenced, or returned.
- **utf8-stdout-reconfigure** (`RULE-PY-005`): In standalone CLI tools and automation scripts targeting Windows environments, always configure `sys.stdout.reconfigure(encoding='utf-8')` immediately following the `import sys` block to prevent Unicode encoding faults.
- **exception-handling-cleanliness** (`RULE-PY-006`): Do not name unused exception variables in catch blocks (use `except Exception:` instead of `except Exception as e:` if `e` is not referenced in the block).
- **cross-repo-path-resolution** (`RULE-PY-007`): Scripts referencing shared modules or sibling repositories must resolve paths deterministically or configure `sys.path` dynamically relative to `__file__`.
- **template-interpolation-safety** (`RULE-PY-008`): When generating or emitting secondary languages (HTML, JavaScript, CSS, JSON, SQL, or shell scripts) from Python:
  1. **Escape & Collision Invariant**: Never mix raw f-strings (`f"""..."""`) with JavaScript or CSS code blocks containing `{...}` or `${...}` without complete double-brace escaping (`{{...}}` and `${{...}}`).
  2. **Safe Serialization**: When injecting Python data into JavaScript or HTML context, always serialize via `json.dumps()` (e.g., `const DATA = {json.dumps(obj)};`) rather than ad-hoc string formatting.
  3. **No Embedded Backtick Ambiguity**: When constructing dynamic paths or strings in generated JavaScript, use standard JavaScript string concatenation (`tabName + '_suffix.html'`) rather than backtick template literals (` `${tabName}_...` `) to avoid escape-stripping defects across string generation pipelines.
  4. **Ahead-of-Occurrence Verification**: Python scripts that generate web artifacts (HTML, JS, JSON) must perform pre-emission syntax validation (e.g. `json.loads()` on JSON payloads, or verifying no unexpanded Python expressions `{...}` remain in the emitted text).
- **python-indentation-standard** (`RULE-PY-009`): All Python source files MUST use 4 spaces per indentation level in accordance with PEP 8. In accordance with the Language Deference Hierarchy (`InvariantRules.md`), this Python language standard takes strict precedence over the workspace-wide 2-space default indentation.
- **interpreter-registry** (`RULE-PY-010`, CRP-366): The executable that runs LCM Python code comes from the registry table `runtimes` in `LCM_Inventory/data/tools/tools.db` (reader `LCM_Inventory/tools/Get-LcmRuntime.py`; PowerShell callers use `Get-LcmRuntimePath` from `LCM_Inventory/modules/LcmRuntimeAtoms.psm1`; DoT trampolines carry the resolved absolute path, written by `Update-ToolCatalog.ps1`). Never launch through a bare `python`, `py`, `python3` or `pyw` (PATH-, launcher- or Store-alias-dependent). Key `python` is the default for tools, gates and trampolines; `python-venv` only where its packages are needed, named explicitly. Bootstrap exceptions: the registry reader itself may be started by any Python; host hook commands (e.g. `.claude/settings.json`) hold the literal registered path. AI ad-hoc work keeps its logic in `.py` files started as `<runtimes.python> -I <script.py> <args>`: no inline `-c` code and no shell logic around the call.

---

## 2. Linter & Quality Verification
- All Python source files must pass `flake8` checks with zero `E9,F63,F7,F82,F401,F541,F841` violations.
- All Python files must compile cleanly with `py_compile.compile()` during repository readiness checks (`Test-RepoReadiness.ps1`).

---

<a id="cmdrulesmd"></a>
## Rule #15: CMDRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/CMDRules.md`

# File: CMDRules.md

Module: CMDRules  
Purpose: Authoritative rules for CMD batch generation, echo control, error levels, and normalization.  
Path: .agents/rules/CMDRules.md  
Authors: Rolf  
Version: 10.8.1  
Content-Since: 7.0.0  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Core CMD & Batch Rules

### CMD-RULES
- **echo-control**: Always begin batch scripts with `@echo off`.
- **errorlevel-handling**: Always verify command outcomes using `if errorlevel 1` or `%ERRORLEVEL%` checks.
- **ascii-default**: CMD batch scripts must strictly use ASCII-only character sets.
- **newline-crlf**: All `*.cmd` and `*.bat` files must end with CRLF line endings.
- **deterministic-output**: Identical input $\rightarrow$ identical output.
- **indent-2**: 2-space indentation for logical blocks and parenthesized expressions.

---

<a id="jsonrulesmd"></a>
## Rule #16: JsonRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/JsonRules.md`

# File: JsonRules.md

Module: JsonRules  
Purpose: Authoritative rules for JSON normalization, schema referencing, encoding, and indentation.  
Path: .agents/rules/JsonRules.md  
Authors: Rolf  
Version: 10.8.2  
Content-Since: 10.2.1  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

## 1. Core JSON Invariants

### JSON-RULES
- **utf8-without-bom**: All JSON files must be encoded as UTF-8 without BOM.
- **indent-2**: JSON files must use clean 2-space indentation (e.g. `ConvertTo-Json -Depth 5`).
- **newline-lf**: JSON files end with LF (INVARIANT-RULES newline-lf, BUG-365).
- **schema-declaration**: JSON data files should include a `$schema` property referencing a valid draft schema when applicable.
- **ascii-default**: ASCII recommended for keys and identifiers; UTF-8 strings permitted for localized values.
- **deterministic-output**: Predictable, key-ordered serialization (`[ordered]@{ ... }`).
- **comment-preservation**: JSON comments or documentation properties (such as `_comment`, `//`, `description`, `notes`) are semantic assets. Parsing, modifying, or serializing JSON files MUST preserve all existing comment properties and documentation notes intact; stripping them during formatting or transformations is strictly forbidden.

---

<a id="gorulesmd"></a>
## Rule #17: GoRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/GoRules.md`

# File: GoRules.md

Module: GoRules  
Purpose: Automated AI agent governance directive and strict coding constraints for Go source code generation and refactoring.  
Path: .agents/rules/GoRules.md  
Authors: Rolf, LCM_AI  
Version: 10.8.1  
Content-Since: 10.3.0  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54

---

# Directive for AI Agents: Go Code Generation Standards

You are operating as an automated coding engine within this workspace. When generating, updating, or refactoring Go source files, you MUST strictly adhere to the following rules without exception.

## 1. Mandatory File Header Block
Every `.go` file generated must start with this exact comment structure prior to the `package` statement. Compute the filename, date (YYYY-MM-DD), and description accurately:

/*
================================================================================
FILE NAME      : <filename>.go
PACKAGE        : <packagename>
DESCRIPTION    : <precise description of file responsibility>
AUTHOR         : <author name>
DATE CREATED   : <YYYY-MM-DD>
LAST MODIFIED  : <YYYY-MM-DD>
VERSION        : <MAJOR.MINOR.PATCH>
GO VERSION     : 1.22+
ENCODING       : UTF-8 (No BOM)
================================================================================
CHANGE LOG:
<YYYY-MM-DD> - <VERSION>: Initial implementation.
================================================================================
*/

## 2. Automated Generation Constraints

### 2.1 Error Handling & Control Flow
- NEVER ignore returned errors. Discarding errors via `_ = fn()` is strictly forbidden for I/O, OS, processes, and network operations.
- ALWAYS wrap errors using `%w` when bubbling errors up boundaries:
  `return fmt.Errorf("<context>: %w", err)`
- NEVER access fields or defer cleanup methods on returned objects before validating that `err == nil`.
- NEVER generate `panic()` in application logic or libraries. Restrict panics solely to package-level initialization (`regexp.MustCompile`).

### 2.2 Resource Discipline
- NEVER generate `defer` statements inside loop iterations. Extract the loop body into an explicit helper function or handle close calls imperatively.
- Defer calls requiring dynamic or exit-time arguments MUST be enclosed in anonymous closures:
  `defer func() { ... }()`

### 2.3 Memory, Slices & Types
- NEVER take the address of the loop value variable (`&item`) in a `range` loop. Always index the slice directly: `&items[i]`.
- When generating structs that serialize to JSON arrays, initialize empty slices with `make([]T, 0)` so they serialize to `[]` instead of `null`.
- Structs containing `sync.Mutex` or `sync.RWMutex` MUST always use pointer receivers (`func (s *Service) ...`). Never pass mutexes by value.

### 2.4 Windows OS & Platform Rules
- NEVER concatenate filesystem paths with string operators (`+` or `fmt.Sprintf`). Always use `filepath.Join(...)`.
- NEVER pass unsanitized single-string command lines to shells. Always pass discrete argument slices using `exec.CommandContext(ctx, name, arg1, arg2, ...)`.
- All generated files must be UTF-8 without Byte Order Marks (BOM).

### 2.5 Indentation & Formatting
- All Go source code MUST use hard tabs for indentation in accordance with standard Go formatting enforced by `gofmt`.
- In accordance with the Language Deference Hierarchy (`InvariantRules.md`), this Go language standard takes strict precedence over the workspace-wide 2-space default indentation.

---

<a id="displaystandardspolicymd"></a>
## Rule #18: DisplayStandardsPolicy.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/DisplayStandardsPolicy.md`

# File: DisplayStandardsPolicy.md

Module: DisplayStandardsPolicy  
Purpose: Governs presentation standards, CSS design system tokens, application topbars, control toolbars, status rails, Lucide iconography, WPF/WinForms desktop GUIs, print-to-PDF paged media, theme persistence, and interactive desktop dispatching across all LCM-generated UI presentations and dashboards.  
Path: .agents/rules/DisplayStandardsPolicy.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.2  
Content-Since: 10.8.1  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Scope & Motivation

Multiple LCM tools, subsystem viewers, inventory explorers, and diagnostic scripts generate interactive user interfaces across web dashboards (e.g. `Show-LcmControl.ps1`, `Show-ToolsExplorer.ps1`, `Show-Rules.ps1`, `Show-Subsystems.ps1`, `Show-HaInventoryApp.ps1`), native Windows desktop applications (WPF modals, Windows Forms System Tray), headless print matrices, and terminal console atoms.

To ensure a cohesive, professional, accessible, high-performance, and visually unified user experience across all repositories and tools, all LCM presentation layers `MUST` adhere to these authoritative Display Standards.

The architectural pattern established in `LCM_Inventory/assets/CM_CONTROL_HUB_IMPLEMENTATION_0.html` serves as the authoritative reference standard for all modern LCM web applications.

---

## 2. Authoritative Rules

### RULE-DSP-001: Canonical Design System Tokens & Typography
1. **Typography Standard**:
   - **Technical Content**: Code blocks, file paths, IDs (`CRP-###`, `BUG-###`), hashes, parameters, and numerical metrics `MUST` use `IBM Plex Mono` (weights 400, 500, 600), Consolas, monospace.
   - **General Interface**: UI labels, headers, buttons, navigation, and body prose `MUST` use `IBM Plex Sans` (weights 400, 500, 600, 700), "Segoe UI", sans-serif.
2. **Canonical Light Mode Color Palette (Default)**:
   All web presentations `MUST` import or embed the canonical design system variables derived from the `CM_CONTROL_HUB_IMPLEMENTATION_0.html` prototype. This color model represents the **canonical LCM Light Mode**, which is the **authoritative default for all LCM tools and displays in the future** (crisp light canvas, clean card surfaces, and soft semantic fills contrasted with an authoritative deep-slate topbar and gold accent):
   - **Canvas & Surface Tokens**: `--canvas: #edf1ef`, `--surface: #ffffff`, `--surface-soft: #f6f8f7`, Topbar Deep Slate: `#132b33`, Gold Accent Line: `#d8a840`.
   - **Text & Line Tokens**: Primary Text (`--ink: #172127`), Muted Secondary (`--muted: #5d6b72`), Subtle Line (`--line: #ccd5d1`), Strong Border (`--line-strong: #aab8b2`).
   - **Semantic Status Tokens**:
     - Active / Progress: `--blue: #176b87` (Soft: `--blue-soft: #e0f0f4`)
     - Complete / Healthy: `--green: #2d764d` (Soft: `--green-soft: #e4f2e8`)
     - Review / Attention: `--amber: #9a6510` (Soft: `--amber-soft: #fff2d7`)
     - Blocked / Error: `--red: #a53d36` (Soft: `--red-soft: #fce8e5`)
     - Held / Specialized: `--violet: #6b4c8d` (Soft: `--violet-soft: #eee8f5`)
3. **Zero Hardcoded Colors**: Direct hardcoded styling colors (e.g. `color: #111`, `background: white`) `SHALL NOT` be used in tables, containers, or components; all elements `MUST` reference canonical CSS variables.

### RULE-DSP-002: Light Mode Default & Dynamic Theme Persistence
1. **Light Mode Authoritative Default**:
   - The default, primary presentation of all future LCM dashboards, table viewers, and status displays `MUST` be the **canonical LCM Light Mode** (`RULE-DSP-001`).
   - In the absence of an explicit user override stored in `localStorage`, displays `SHALL` initialize in Light Mode.
2. **Dynamic Light/Dark Theme Support**:
   - All interactive viewers `MUST` support dynamic Light (default) and Dark theme modes.
   - The active theme `MUST` synchronize with `localStorage.getItem('lcm_theme')` so that theme preferences persist seamlessly across all tools, tabs, and sessions.
3. **Instantaneous Theme Switching**:
   - Theme switching `SHALL` be instantaneous and toggled via standard UI buttons (`☀️ Theme` / `🌙 Theme`) in the application topbar without requiring a page reload.

### RULE-DSP-003: Application Topbar, Control Row Toolbar & Status Rail Pipeline Architecture
1. **Application Topbar (`.topbar`)**:
   - Deep slate container (`#132b33`) with gold indicator bottom border (`3px solid #d8a840`).
   - Integrated context selector / app switcher (e.g. `Foundation`, `App: 1`).
   - Prominent dynamic tool version pill/badge reflecting the live, authoritative version (`RULE-DSP-016`).
   - Centered global search bar with embedded magnifying glass icon.
   - Live synchronization indicator (`.sync-dot` pulsing green).
   - Top action cluster: Theme toggle, Refresh, Help, and Back navigation.
2. **Compact Control Row Toolbar (`.control-row`)**:
   - A single horizontal toolbar dividing controls into clean segmented `.control-group` dividers for Preset, Mode (`Work queue`), Intern filter check, Status dropdown, Scope dropdown, and Sort selector.
   - Right-aligned Reset button with distinctive red accent (`.reset-button`).
3. **Status Rail Pipeline Bar (`.status-rail`)**:
   - Multi-stage horizontal pipeline visualization showing live proposal counts across states:
     `suggested` $\rightarrow$ `in_progress` $\rightarrow$ `verified` $\rightarrow$ `in_review` $\rightarrow$ `completed` $\rightarrow$ `pushed` (plus filter toggles for `held`, `withdrawn`, `rejected`, `superseded`).
   - Dynamic active underline and soft accent fill indicating current cohort filter.

### RULE-DSP-004: Table Layout, Two-Row Filtering & Row Selection Highlights
1. Data tables `MUST` implement a sticky header layout (`position: sticky; top: 0; z-index: 10;`) so table headers remain visible during vertical scrolling.
2. Row selection checkboxes `MUST` highlight selected rows with a soft accent background and a 3px active left indicator border (`box-shadow: inset 3px 0 0 var(--blue)`).
3. Two-row header layouts are authorized for high-density tabular explorers, where Row 1 provides column titles and click-to-sort controls, and Row 2 provides column-aligned filter inputs.

### RULE-DSP-005: Vector Iconography Standard (Lucide SVG Integration)
1. Interactive web dashboards `MUST` leverage **Lucide vector SVG icons** (`<i data-lucide="...">` and `lucide.createIcons()`), replacing legacy raw Unicode emoji characters.
2. Dashboards `MUST` include local vendor bundling or graceful fallback to ensure crisp rendering when offline or in air-gapped environments.
3. Action icons (Inspect, Copy, Run, Help, More) `MUST` have a minimum touch/click target of 32px and distinct hover animations.

### RULE-DSP-006: Column-Qualified Negation Search Engine & Live Match Counters
1. Primary filter inputs `MUST` support tokenized search including column-qualified expressions (`Column:value`, `Column:!value`, `!Column:value`) and general negation tokens (`!exclude`).
2. All standard table dashboards `MUST` leverage `LcmTableEngine.filterTable()` / `LcmTableEngine.bindSearch()` or implement equivalent column-qualified negation matching.
3. Every filtered view `MUST` display a live, dynamic counter showing match progress (e.g., `Showing 6 of 24 results`).

### RULE-DSP-007: Headless Print-to-PDF & CSS Paged Media Standard
1. Tools and reports emitting printable HTML reports, audit documents, or calendars (`RollingCalendar`, table exports) `MUST` adhere to CSS Paged Media standards:
   - Explicit `@page` rules declaring margins (`margin: 5mm` or `10mm`) and orientation.
   - Repeating table headers across page splits (`thead { display: table-header-group; }`).
   - Row break avoidance (`tr, .grid-row { break-inside: avoid; }`).
2. Headless PDF generation `MUST` be orchestrated via standard headless Edge (`msedge --headless --disable-gpu --run-all-compositor-stages-before-draw --print-to-pdf`) to ensure predictable vector pagination.

### RULE-DSP-008: Interactive Desktop Dispatch Routing
1. **Definition of Interactive Session (Session 1)**:
   - On Windows operating systems, the logged-on user's physical display and GUI shell run inside the primary **interactive console session (designated as Session ID 1)**.
   - Non-interactive services, background task runners, and IDE agent sub-processes often run isolated in headless or background contexts (e.g., Session 0 isolation or detached agent worker runspaces), where spawned GUI processes cannot access the physical desktop or display windows to the operator.
2. **Mandatory Dispatch Invariant**:
   - Any CLI script, background agent, or automation utility that builds or triggers an HTML viewer, browser dashboard, diff tool (Beyond Compare), text editor, or native desktop GUI `MUST` route execution through the DO gateway (`LCM_Inventory\DoT\do.exe "<command>"` / `do.cmd`) communicating with the background Session 1 Desktop Daemon on port 9876 (per `RULE-PS-011` and `RULE-ELEV-006`). Legacy `Invoke-InteractiveDesktop.ps1` is permanently retired.
   - This ensures the process is dispatched into the active user's interactive desktop (Session 1) on the physical monitor.
3. **Prohibition of Direct Background Spawning**:
   - Direct `Start-Process` invocations targeting GUI applications from background runner tasks or Session 0 contexts without DO gateway routing are strictly prohibited, as they spawn headless, invisible "ghost" windows that block review workflows.
4. **Forward-Compatibility: Default Browser vs. IDE Canvas Hosting**:
   - The presentation layer is currently dispatched to the default external browser window on Session 1 via the DO gateway because current IDE Canvas/Webview integrations exhibit instability and bugs.
   - However, presentation code and architecture `MUST NOT` preclude transitioning to an integrated **IDE Canvas** once that capability is stabilized.
   - HTML/CSS/JS presentation artifacts `MUST` remain container-agnostic so they can run either in a standalone browser window or embedded seamlessly within an IDE webview/canvas without code modifications.
5. **Stale Window Termination & Test Execution Window Hygiene**:
   - Automated test runs, test suites, and interactive launchers `MUST NOT` leave multiple abandoned windows (browser displays, PowerShell shells, or diff viewers) accumulated across test cycles.
   - **Pre-Test / Pre-Launch Window Cleanup**: Before entering automated testing or spawning a new session, testing harnesses and dispatchers `MUST` proactively locate and terminate any prior/stale instances of the same display or test shells to eliminate visual clutter and operator confusion.
   - **Operator Beyond Compare Window Protection**: In accordance with `RULE-REV-012`, pre-test and pre-launch window cleanup `MUST NOT` terminate or kill operator-owned Beyond Compare windows (`_LCM` profile, BCR sessions, or instances opened for manual comparison). Automation may clean up its own disposable browser displays or test consoles, but operator-owned review sessions are strictly exempt from termination.
   - **Inspection Gating**: Automated test runs `MUST` operate headless or close disposable test windows upon completion. A new display window `SHALL ONLY` be launched if explicit operator visual inspection is intended.


### RULE-DSP-009: Standard Desktop Dialog Specification (WPF & Modal UX Parity)
1. Desktop dialogs built using WPF (`PresentationFramework`) or WinForms `MUST` mirror the visual hierarchy, typography (`Segoe UI Variable` / `Inter`), and border radius tokens of `StandardTableDisplay.css`.
2. Password and secret entry dialogs `MUST` provide an interactive visibility peek toggle (`Show/Hide`) and clear previews of planned mutation actions.
3. Modal dialogs `MUST` support `Escape` key dismissal and center on the active cursor's monitor.

### RULE-DSP-010: System Tray Application Lifecycle & Single-Instance Mutex
1. Windows system tray applications (`NextBootTray`) built with `System.Windows.Forms.NotifyIcon` `MUST`:
   - Implement single-instance mutex gating to prevent duplicate tray icons.
   - Ensure clean shell notification area deregistration (`$notifyIcon.Dispose()`) upon process exit.
   - Execute on dedicated STA threads without blocking caller PowerShell runspaces.

### RULE-DSP-011: Execution Ledger Horizontal Timeline & Bulk Cohort Action Panel
1. Dashboards managing multi-step workflows `MUST` present a horizontal **Execution Ledger Timeline** (`.timeline` / `.step`) displaying lifecycle phases:
   $$\text{suggested} \rightarrow \text{in\_progress} \rightarrow \text{verified} \rightarrow \text{in\_review} \rightarrow \text{completed} \rightarrow \text{pushed}$$
2. Multi-item selection workflows `MUST` provide a **Selection & Bulk Work Cohort Panel** (`.selection-panel`) that validates actions across the entire cohort before offering dispatch triggers.

### RULE-DSP-012: Terminal Console Formatting, ANSI Palette & Progress Atoms
1. Console automation tools `MUST` employ structured ASCII/ANSI layouts with standardized status tags: `[INFO]`, `[WARN]`, `[ERROR]`, `[ACTION]`, and `[SUMMARY]`.
2. Long-running tasks `MUST` utilize `LCM_Shared/LcmProgressAtom.psm1` for percentage bars, spinner glyphs, and non-clobbering status updates.

### RULE-DSP-013: Universal Keyboard Shortcuts
1. Interactive web dashboards `MUST` support standard keyboard navigation:
   - `F5`: Instant data refresh without page reload.
   - `Escape`: Close active drawers, modals, and search inputs.
   - `/` or `Ctrl+F`: Instantly focus the primary search input.

### RULE-DSP-014: High-DPI Scaling & Per-Monitor V2 Resilience
1. Native Windows GUI utilities (WPF and WinForms) `MUST` declare Per-Monitor DPI V2 awareness to ensure crisp rendering on 4K and multi-monitor scaling setups.
2. Web UI layouts `MUST` enforce `min-width` safety (minimum 1440px desktop baseline) and prevent text clipping on scaled displays.

### RULE-DSP-015: Static Presentation Template vs. Dynamic Data Payload Separation
1. Web applications `MUST` strictly separate static presentation templates (`.html`, `.css`, `.js`) from dynamic operational data (`.json`).
2. HTML viewer files `MUST NOT` embed large static data blobs; data `MUST` be fetched or injected via deterministic REST endpoints or decoupled JSON payload files.

### RULE-DSP-016: Dynamic Tool Version & Runtime Provenance Display Invariant
1. **Dual Significance Version Parity (Constructing Script + Presentation Template)**:
   - Every compiled display, web dashboard, sidecar, or viewer constructed from a presentation template `MUST` prominently display the **dual significance provenance**:
     1. The version of the **constructing script** (author of the ledger artifact at compile time, e.g. `LCM-Show: 10.0.0`).
     2. The version of the **presentation template** asset (e.g. `Template: 10.0.0`).
   - Standard format across badges, titles, and provenance headers: `(LCM-Show: vX.Y.Z Template: vA.B.C)`.
   - Displayed versions `SHALL NOT` omit either axis; both the compiling engine and the presentation template must be identifiable to guarantee full transparency across iterations.
2. **Standardized Version Formatting & Double-'v' Artifact Prohibition**:
   - All version representations in UI headers, titles, topbar pills, badges, and subtitles `MUST` follow normalized semantic formatting `v<Major>.<Minor>.<Patch>`.
   - Duplicate prefix artifacts (such as `10.0.0` or `vvX.Y.Z`) are strictly prohibited across all displays.
   - Template placeholder tokens (e.g. `{{HUB_VERSION}}`, `{{TOOL_VERSION}}`, `{{SHOW_VERSION}}`, `{{TEMPLATE_VERSION}}`) `MUST` be standardized: constructing tools `MUST` inject normalized strings, and HTML/presentation templates `SHALL NOT` prepend a redundant literal `v` before a version token.
   - Launchers and compilers `MUST` defensively sanitize template replacements (e.g. normalizing any `v{{...}}` or replacing `vv` occurrences) to guarantee zero artifact defects reach the operator display.
3. **Prohibition of Stale Static Version Information**:
   - Presentation templates `SHALL NOT` embed hardcoded, static version numbers, dates, or metadata that can drift out of date when the constructing tool is modified or updated.
   - Any version pill, topbar badge, header label, or footer text that indicates tool version `MUST` be dynamically populated via the active runtime data contract (`.json`) or injected by the launcher script.
4. **Traceability & Environment Context**:
   - Where applicable, displays `SHOULD` complement the dynamic tool version with the constructing tool name, active repository commit SHA, or runtime mode (e.g., `Tool: Show-LcmControl 10.0.0 | Template: 10.0.0 | Baseline: 43a2b1c`) to ensure unambiguous provenance and traceability during operator inspection and review audits.

### RULE-DSP-017: Display State Invariant (Ledger Authority, Data Time & Source, Read-After-Write)
1. **Ledger Authority**: A display `MUST NOT` show a lifecycle state that differs from the ledger (`LCM_Inventory/data/proposals/proposals.db`); the ledger, not a display, is the authority for planning and decisions.
2. **Time and Source of the Data**: Every standard display `MUST` show the time and the source of the data it shows (e.g. the header badge `Current - <date time> · data: proposals.db`). Retained evidence pages (failure-analysis reports) show their creation time.
3. **Read-After-Write**: After an action that writes the ledger or another store, a display `SHALL` reload its data only after the write has completed; where it cannot confirm the completion it `MUST` mark its data as stale.
4. **Live Data Instead of Rendered Data**: A display whose data lives in a database (`proposals.db`, `tools.db`) `MUST` read it live through the DO daemon (`/displays/data/<id>`, `/data/<view>`, resident data service); a data change `SHALL NOT` require a render, only a format change (template or renderer) does. Displays whose data lives in files keep a renderer until their data moves into a database.

---

<a id="documentationstandardspolicymd"></a>
## Rule #19: DocumentationStandardsPolicy.md
> **Category**: 4. Documentation & Subsystem Architecture | **Canonical Source**: `.agents/rules/DocumentationStandardsPolicy.md`

# File: DocumentationStandardsPolicy.md

Module: DocumentationStandardsPolicy  
Purpose: Defines mandatory tripartite repository documentation standards, audience scoping, and DOX metadata invariants across all governed repositories.  
Path: .agents/rules/DocumentationStandardsPolicy.md  
Authors: Rolf, LCM_AI Governance, Claude  
Version: 10.8.7  
Content-Since: 10.8.6  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Governance Rules

### RULE-DOC-001: Mandatory Tripartite Repository Specifications
Every LCM-governed repository `MUST` maintain three distinct core specifications in `<Repo>/docs/`:
1. **`Architecture.md` (End-User & Concept Perspective)**:
   - Describes the system "View" from an end-user / operator perspective.
   - User mental model, visual topology diagrams (Mermaid), CLI/API usage entrypoints, and external boundaries.
2. **`Requirements.md` (Technical Aspects of Design)**:
   - Describes normative technical constraints, prerequisites, and safety boundaries.
   - Environmental prerequisites (PowerShell 7, OS, Elevation Level), normative invariants (`MUST`/`MUST NOT`), error handling & security constraints.
3. **`Implementation.md` (Code Representation)**:
   - Describes how Architecture and Requirements are concretely realized in code and files.
   - Module & script inventory (`*.psm1`, `*.ps1`), exported cmdlets, parameter signatures, data models (`$schema`), and Pester test traceability.

---

### RULE-DOC-002: Distinct Audience Scoping & Separation of Concerns
- **No Conceptual Bleed**: Code-level file paths, function signatures, and internal parameters belong strictly in `Implementation.md`, not `Architecture.md`.
- **Requirements vs Implementation**: `Requirements.md` specifies *what* rules and constraints must be satisfied; `Implementation.md` catalogs *how* code and test files satisfy them.
- **Top-Level `README.md`**: Top-level `README.md` must serve as an executive summary and navigation index pointing directly to the three core tripartite specifications.

---

### RULE-DOC-003: DOX Metadata Header & Rule Frontmatter Invariant
1. **General Markdown Documents (`docs/`)**: Every general Markdown document `MUST` begin with a standardized DOX metadata header:
   ```markdown
   # <Document Title>

   Module: <Relative Path>  
   Purpose: <1-2 Sentence Summary of Purpose>  
   Path: <Canonical Path>  
   Authors: <Author Name / Engine>  
   Version: <MAJOR.MINOR.PATCH>
   Status: <Authoritative Standard | Reference | Policy>  
   Date: <YYYY-MM-DD>
   ```
2. **Governance Rule Documents (`.agents/rules/`)**: Governance rule files `MUST` utilize a hybrid structure to ensure compatibility with modern AI agent rule discovery engines and IDEs:
   - **Lines 1–5**: Mandatory YAML Frontmatter declaring rule metadata:
     ```yaml
     ---
     name: <RulePolicyName>
     description: <Concise description of governed domains and invariants>
     globs: "<Applicable file patterns or *>"
     ---
     ```
   - **Immediately below frontmatter**: The standardized DOX metadata header block per Section 1.
3. **Content-Since (rule files)**: Every governance rule file (`.agents/rules/*.md`) and every host adapter projection of it (e.g. `.claude/rules/**/*.md`) `MUST` carry the header line `Content-Since: <MAJOR.MINOR.PATCH>` directly after `Version:`. It names the version since which the rule text (the file without frontmatter and header) is unchanged; `Version:` keeps its meaning (`RULE-REV-007`).
   - The value is maintained by the rule drift check (`LCM_Inventory/tools/lcm_rule_drift.py`), never by hand: a change of the rule text sets it to the file's `Version`; a header-only change (Date, Version at a release) keeps it.
   - A rule text unchanged back to the first revision recorded in `LCM_AI` states that the earlier history is not traced: `Content-Since: <= <version> (history before the move not traced)`; a version is never guessed.

### RULE-DOC-003.1: Goal-First Proposal Contract Governance
Proposal and specification contracts are governed authoritatively by `GoalFirstDesignPolicy.md` (`RULE-GOAL-001` through `RULE-GOAL-005`). Tripartite documentation and proposal specifications MUST maintain complete traceability to the accepted Gate 0 target state. Ordinary evidently scoped work inherits the binding core invariant: **Cause no havoc: ask rather than invent or infer, and avoid unnecessary complexity.** This requirement complements, and does not replace, tripartite documentation or lifecycle review gates.

---

### RULE-DOC-004: Mandatory Universal `install/` Directory and `Installation.md` Runbook Standard
Every LCM-governed repository that deploys or installs operational payloads `MUST` maintain an `install/` directory at the repository root containing an authoritative lifecycle runbook:
1. **Primary Runbook (`install/Installation.md`)**:
   - Step-by-step procedural runbook conforming to the 7-phase procedural lifecycle:
     1. **Prerequisites & Environmental Dependencies**: OS requirements, PowerShell edition, elevation privilege, hardware interlocks, and external dependencies.
     2. **Target Destination Layout & Customization**: Target folder structure (e.g., `D:\Tools\<Component>`), separating top-level user entrypoints/wrappers from internal helper subfolders (`tools/`, `bin/`).
     3. **Preflight System Health Checks**: Verification of prerequisite drivers, running services, and path accessibility before staging.
     4. **Step-by-Step Deployment & Configuration**: Payload staging, file copying, permission hardening, environment variable and `$env:PATH` registration.
     5. **Post-Deployment Verification & Health Checks**: Verification commands, smoke tests, and contract confirmation.
     6. **Ongoing Servicing & Update Runbook**: Step-by-step update process for new versions and hotfixes.
     7. **Rollback & Uninstallation Procedures**: Clean reversal, process termination, service deregistration, and file removal.
2. **Sub-Phase Structure for Complex Installations**:
   - For complex multi-phase deployments, steps may be cleanly separated into numbered sub-documents in `install/` (e.g., `01-Prerequisites.md`, `02-Configuration.md`, `03-Deployment.md`), centrally indexed and orchestrated by `Installation.md`.
   - `install/` contains purely procedural runbooks and deployment scripts; it `MUST NOT` contain a `README.md`.
3. **Decoupled Cross-Repository Boundaries**:
   - External dependencies (such as `LCM_Shared` or `LCM_Inventory`) `MUST` be represented strictly as prerequisite assertions and linkage steps without duplicating foreign repository code or internals.

---

### RULE-DOC-005: LCM Major Version Alignment Invariant (`M.Y.Z`)
Whenever a new major LCM version $M$ (e.g. advancing from `9.x.x` to `10.0.0`) is established and pushed:
1. **Major Parity & Standard SemVer Reset**: In accordance with `RULE-REV-007` and standard SemVer arithmetic, advancing to a new major version ($+1.0.0$) resets minor ($Y$) and patch ($Z$) digits to `0` across all contained modules, specification documents, scripts, and configuration manifests ($10.2.5 \rightarrow 11.0.0$).
2. **Release & Commit Arithmetic** (CRP-405): The LCM method version is `M.m` (`RULE-REV-007` item 1); every component of the LCM core declares `M.m.p`.
   - **Minor Release Bumps**: Release increments ($+0.1.0$) move every component to `M.m+1.0`; the release resets the patch digit to `0`.
   - **Commit Bumps**: Patch increments ($+0.0.1$) apply strictly to components that actually changed, once per review-acceptance commit (`COMPLETE`; checkpoint commits (`RULE-REV-001` item 7) never bump); they never change `M.m`.
3. **Transformation Formula**: If a module or spec has version $X.Y.Z$ and the new LCM major version is $M$, the new version becomes:
   $$\text{NewVersion} = M.0.0$$
   *(Example: A module or spec at version `10.2.5` when major version 11 is established becomes `11.0.0`).*
4. **Baseline Synchronization**: All explicit global baseline references in configuration files (`.vscode/settings.json`, `.github/agents/Config.json`), agent profiles, and DOX headers `MUST` reference the current active LCM baseline; for governed repositories outside
   the LCM core the reference takes the form defined by `RULE-DOC-013` (the baseline is referenced, never adopted as
   the repository version). Common governance resides authoritatively in `.agents/rules/` and subsystem-specific configurations in repository `docs/`.

---

### RULE-DOC-006: Major Release Retention Horizon Policy & Evolution History Taxonomy
At the time of a major release push $M$ (e.g. `10.0.0` from `9.x`):
1. **2-Major-Release Retention Horizon ($M - 2$)**:
   - All transient operational logs (`tools/logs/*.log`, `LCM_Inventory/logs/*.log`), temporary scratch dumps (`scratch/`), and legacy deletion trees (`Deletions/`) from major releases older than 2 major versions ($\le M - 2$) `MUST` be completely flushed.
   - For major release $M=6$, all artifacts and deletion trees from major releases $\le 4$ are purged.
   - Transient logs within the active operational window ($M$ and $M-1$) are retained.
2. **Permanent Historical Evolution Logs Exemption**:
   - Logs documenting macro-architectural evolution milestones, lineage transitions, and continuous governance history `MUST NOT` be pruned.
3. **Standardized Evolution History Taxonomy**:
   - **Directory Naming**: `{Sequence:02d}_{Theme_or_Era}-Evolution/` (e.g., `01_Pre-AI-Evolution/`, `02_Method-and-Tooling-Evolution/`, `03_Propagation-and-Continuous-History/`).
   - **File Naming**: `{Sequence:02d}_{Subject}_{MilestoneType}.md` (where `MilestoneType` $\in$ `{Lineage, Governance, Milestones, Architecture, Ledger, Rollup}`).
   - **DOX Metadata Invariant**: All permanent evolution log documents `MUST` declare `Classification: permanent-evolution-history` and `Status: Authoritative Historical Ledger`.
   - **Automated Protection**: All directories matching `*-Evolution/` or files with `Classification: permanent-evolution-history` are unconditionally protected from deletion by cleanup engines and daemons.

---

### RULE-DOC-007: App-Centric Modular Tripartite Architecture & Constituent Manifest Standard
For governed repositories that scale beyond single-purpose scripts into multi-capability systems:
1. **Optional Modular Slicing (`App: #`)**:
   - Tripartite specifications (`Architecture.md`, `Requirements.md`, `Implementation.md`) `MAY` be partitioned into numbered `App: # - <Title>` sections (e.g. `App: 1 - CM Interactive Control Hub`).
   - Repositories not requiring modular slicing remain standard un-prefixed tripartite documents.
2. **Tripartite Slicing Consistency Invariant**:
   - When `App: N` is declared in `Architecture.md`, corresponding `## App: N` sections `MUST` exist in `Requirements.md` (normative constraints) and `Implementation.md` (code blueprint).
3. **Directory Separation Layout (`docs/App#<N>-<Slug>/`)**:
   - When directory separation is utilized (`-SplitDocs` or `Split-LcmAppDocs`), each App's tripartite specifications `MUST` be housed in a dedicated subdirectory located **directly under `docs/`**:
     `docs/App#<N>-<Slug>/` (e.g. `docs/App#1-SystemIdentityStateCaptureEngine/`).
   - Intermediate wrapper directories (such as `docs/apps/`) are strictly prohibited.
   - Each `docs/App#<N>-<Slug>/` folder `MUST` contain its dedicated `Architecture.md`, `Requirements.md`, and `Implementation.md`.
   - The root `Architecture.md` `MUST` maintain an authoritative **App Subsystems & Sliced Specifications Index Table** linking directly to each `docs/App#<N>-<Slug>/` tripartite document.
4. **Constituent Manifest Table Standard (`Implementation.md`)**:
   - Under each `## App: N` section (or inside each dedicated `docs/App#<N>-<Slug>/Implementation.md`), an authoritative **Constituent Manifest Table** `MUST` be maintained:
     `| Relative Path | Role / Layer | Primary Cmdlets / Entrypoints | Pester Test Suite |`
5. **Code DOX Header Annotation**:
   - Every script, module, or UI asset belonging to an App `MUST` declare `App: App: N - <Title>` in its standard DOX metadata header.
6. **Machine-Readable Registry (App catalog)**:
   - Repositories utilizing App slicing `MUST` be represented in the zero-drift machine-readable App catalog: the tables `apps` and `app_constituents` of `LCM_Inventory/data/proposals/proposals.db`, synchronized by scanning the tripartite documents and DOX headers (`Sync-LcmAppCatalog`).
7. **Inter-App Contract Governance (The "Glue")**:
   - Apps `MUST NOT` communicate via private internal functions or implicit global variables. All cross-App interactions `MUST` be governed by declared, registered Public Interface Contracts (Cmdlet Exports, JSON Schemas, REST DTOs, Event Broadcasts) cataloged in the table `app_contracts` of the App catalog.
8. **Submodules as an App form**: a git submodule is a normal form of the App method for subdividing a large set of functionality of a repository. Consolidating several repositories into one repository with an App per former repository is permitted, but `MUST` only be done by explicit operator decision.

### RULE-DOC-008: Specification Preservation Invariant
1. No specification or architecture document (`Architecture.md`, `Requirements.md`, `Implementation.md`, `docs/Architecture/*`) `MAY` be replaced, condensed or have sections removed without the explicit approval of the operator.
2. Content that is outdated is updated in place (names, paths, status), and a status line marks what no longer matches the live state. It is not deleted.
3. A change that removes or shortens more than a few lines of a specification `MUST` be proposed first, naming the sections affected, and `MUST` be listed in the commit message.
4. Superseding a document with a new one `MUST` keep the old content reachable (restored in place, or moved to a named retired location) in the same commit.

---

### RULE-DOC-009: Comment & Documentation Preservation Invariant (Zero Comment Destruction)
1. **First-Class Asset Equivalence**: Comments, docstrings, Comment-Based Help blocks, and explanatory notes are first-class intellectual property and architecture records equivalent to executable code across ALL sources and file types (`*.ps1`, `*.psm1`, `*.js`, `*.ts`, `*.py`, `*.json`, `*.md`, `*.html`, `*.css`, `*.cmd`, `*.bat`, `*.go`).
2. **Prohibition of Wholesale Deletion / Stripping**: No redesign, code modification, refactoring, structural cleanup, automated linting, code formatting, auto-repair, or optimization may silently delete, strip, or truncate comments. Wholesale stripping or removal of explanatory comments is strictly forbidden.
3. **In-Place Correction Permitted**: Editing comments to maintain factual accuracy, correcting outdated paths/versions/names, or expanding documentation is permitted and encouraged, but the explanatory context must be preserved, not removed.
4. **JSON Comment Preservation Invariant**: In `.json` files, comment keys (including `_comment`, `//`, `description`, `notes`, or metadata header properties) are semantic assets. All JSON processors, serialization routines, parsers, formatters, and migration engines MUST preserve these comment fields intact; stripping comments during deserialization/reserialization is strictly prohibited.
5. **Quality Gate Enforcement**: Universal and incremental governance gates (`Test-LCMIncrementalGovernance.ps1`, `LCM_QualityGates.psm1`, and `Test-ReviewCommitGate.ps1`) MUST audit change diffs for deleted comment lines without corresponding replacements and fail the gate whenever comment destruction is detected.

---

### RULE-DOC-010: Mandatory Modification Timestamp Update Invariant (Frozen Invariant)
1. **Universal Scope**: Under all circumstances, whenever any governed specification, proposal, plan, architectural document, or documentation asset (`*.md`, `*.json`) is created, revised, or modified, its header `Date:` / timestamp `MUST` be updated to the exact current timestamp (`YYYY-MM-DD HH:mm:ss`).
2. **Prohibition of Stale Modification Timestamps**: Modifying document body content while leaving a historical or registration-time timestamp unchanged is strictly prohibited.
3. **Diff Distinction Guarantee**: Every substantive change to a working document must produce an unambiguous timestamp advance in the header metadata, guaranteeing that live working tree copies can never be visually or programmatically conflated with earlier committed baselines or historical revisions.
4. **Single-Commit Version Increment Invariant**: Whenever a documentation asset, specification, or plan is modified under a CRP, BUG, or FIX, its version number `MUST` only be incremented **ONCE** across the cycle leading up to its associated review-acceptance commit (`COMPLETE`; bound to that commit, not to `push` and not to checkpoint commits (`RULE-REV-001` item 7)). It is incremented again `ONLY IF` modified again in a subsequent commit cycle after a commit occurs.

---

### RULE-DOC-011: Mandatory Implementation Choices, Rationale & Caveats Synchronization Invariant
1. **Implementation Choices & Rationale Synthesis**: Whenever a component (script, module, UI asset, or data schema) is created or modified under a CRP, BUG, or FIX, its DOX header block (`.DESCRIPTION` or YAML frontmatter) `MUST` include an `Implementation Choices (<CRP-ID>):` or `Rationale:` entry capturing the foundational architectural decisions, alternatives rejected, and "why" underlying the implementation, directly synthesized from the proposal's `Specification.md`.
2. **Operational Caveats & Boundaries (`.NOTES`)**: Scripts and modules executing system operations, elevation, hardware interlocks, or inter-process communication `MUST` document known runtime caveats, platform constraints, timeout behaviors, and failure modes in a dedicated `.NOTES` (PowerShell) or `Caveats:` section.
3. **Stale Comment & Description Scrubbing**: Modifying parameter signatures, defaults, validation attributes, or internal logic `MUST` be accompanied by a synchronized update to all related Comment-Based Help summaries, `.PARAMETER` documentation, and inline remarks. Leaving obsolete parameters, outdated ranges (e.g. claiming a hardcoded drive range when dynamic lists are used), or stale operational descriptions in comments is strictly prohibited.
4. **Tripartite Architecture Synchronization**: All architectural choices and normative rules defined in `Specification.md` `MUST` be absorbed into the governing repository's tripartite specifications (`docs/Architecture.md`, `docs/Requirements.md`, `docs/Implementation.md`) prior to CRP closure (`COMPLETE`).
5. **Main Documentation Follows Every Review-Acceptance Commit** (BUG-403, operator 2026-12-12; CRP-406 revision 1): Every review-acceptance commit (`COMPLETE`; not checkpoint commits (`RULE-REV-001` item 7)) that changes functional code (scripts, modules, assets) `MUST` carry the matching change of that repository's main documentation (Architecture, Requirements, Implementation, README, Installation, DataDesign), so the main documentation always describes what the code does; the proposal bundle is history, not documentation. Runtime artifacts (e.g. `DoT/` launchers) and administration data (inventory, ledger, logs, receipts, catalog exports) are not documentation subjects. The level of detail is that of the documents' sections, not an exhaustive per-line description. `COMPLETE` refuses a repository whose functional code changed without a main-document change unless a bundle document of the completed items states `Documentation impact: none (<reason>)` (`LCM_Inventory/tools/lcm_doc_check.py gate`; `-Force` continues with a warning). The documentation check (`lcm_doc_check.py audit`) `MUST` locate every discrepancy between main documentation and functional code (undocumented or changed after its description), also those not fixed yet.

---

### RULE-DOC-012: Data Design Specification Standard (`DataDesign-<Domain>.md`)
1. **Scope & Mandatory Applicability**: Any LCM-governed repository containing or managing structured persistent databases (e.g. SQLite, relational stores, indexed transactional ledgers) `MUST` maintain dedicated, domain-focused Data Design specifications in `<Repo>/docs/DataDesign-<Domain>.md` (e.g. `docs/DataDesign-Proposals.md`, `docs/DataDesign-Tools.md`). When only one primary database exists in a repository, `docs/DataDesign.md` `MAY` be used.
2. **Implementation Focus**: The Data Design document carries Implementation-level technical depth and rigorous code-level precision, focused specifically on database architecture, schema definitions, and data constraints.
3. **Mandatory Schema & Constraint Specification**:
   - Complete table creation DDL (`CREATE TABLE ...`).
   - Column types, nullability, default values, and primary/foreign keys.
   - Normative integrity constraints (`CHECK` expressions, unique constraints, referential integrity).
4. **Dual-State Projection Governance**:
   - Detailed specification of the Dual-State Projection Architecture separating binary runtime databases (`*.db`, git-ignored per `RULE-REV-001`) from human-readable text dumps (`*.sql`, committed).
   - Traceability of data synchronization between application JSON/REST structures and database tables.
5. **Views, Indexes & Tooling Inventory**:
   - Exhaustive catalog of performance B-Tree indexes and their targeted query patterns.
   - Formal definition of database views (`CREATE VIEW ...`) used by UI explorers and status dashboards.
   - Comprehensive table of operational tools, scripts, and test suites used to inspect, query, mutate, migrate, and synchronize the database.

---

### RULE-DOC-013: Repository Version and LCM Baseline Reference
1. **Own version line**: Every governed repository outside the LCM core (`LCM_AI`, `LCM_Inventory`, `LCM_Shared`,
   `LCM_Supervision`, `LCM_Tools`) carries its own `MAJOR.MINOR.PATCH` version for all its components (scripts,
   modules, tests, trampolines, configuration samples, `AGENTS.md`, documents). A new repository starts at `1.0.0`. The
   LCM version `MUST NOT` be used as the version of such a repository or of its components.
2. **Baseline reference in the main docs only**: The main documentation hierarchy (`README.md`, `docs/Architecture.md`,
   `docs/Requirements.md`, `docs/Implementation.md`) references the LCM baseline in its DOX header version field:
   `Version: 1.0.0 (LCM Baseline: 10.8.4)`. All other components carry the plain repository version (`Version: 1.0.0`).
3. **Increments**: The repository version is incremented for the repository's own changes (RULE-REV-007); a new LCM
   baseline changes only the `(LCM Baseline: ...)` reference. The major-version arithmetic of RULE-DOC-005 applies to the
   components of the LCM core.
4. **Examples**: `HaSSD06_Inventory/docs/Architecture.md` (`Version: 12.0.0 (LCM Baseline: 10.8.4)`);
   `Rename_ByContent` (all components `1.0.0`, main docs `1.0.0 (LCM Baseline: 10.8.4)`, CRP-396).

---

<a id="subsystemgovernancepolicymd"></a>
## Rule #20: SubsystemGovernancePolicy.md
> **Category**: 4. Documentation & Subsystem Architecture | **Canonical Source**: `.agents/rules/SubsystemGovernancePolicy.md`

# File: SubsystemGovernancePolicy.md

Module: SubsystemGovernancePolicy  
Purpose: Governs disjunct Subsystem repositories (e.g. Home Assistant OS), dedicated subsystem inventories, JIT ephemeral write authentication, host hardware interlocks, and log segregation.  
Path: .agents/rules/SubsystemGovernancePolicy.md  
Authors: Rolf, LCM_AI Governance  
Version: 10.8.1  
Content-Since: 10.2.0  
Status: Authoritative Policy  
Date: 2026-12-19 20:30:54

---

## 1. Scope & Motivation

A **Subsystem** represents an autonomous runtime or supervisory domain (e.g., `HaSSD06` running Home Assistant OS, or `LCM_Supervision` operating continuous task telemetry and status observation) that has specialized operational lifecycles distinct from general scripting utilities. 

While Subsystems inherit standard LCM **documentation and quality gate rules**, their internal parts (integrations, devices, tasks, telemetry ledgers, entities) require domain-specific configuration management and elevated safety protocols.

---

## 2. Invariant Rules

### RULE-SUB-001: Subsystem Classification & Documentation Conformance
1. A repository classified as `subsystem` in `data/inventory.json` `MUST` fully implement standard LCM **Tripartite Documentation** (`docs/Architecture.md`, `docs/Requirements.md`, `docs/Implementation.md`) and the universal runbook (`install/Installation.md`).
2. The root `LCM_Inventory` tracks Subsystems at the macro Git level, while delegating internal part tracking to the Subsystem's dedicated inventory engine.

### RULE-SUB-002: Dedicated Subsystem Inventory Engine & Auto-Acceptance Invariant
1. Subsystems `MUST` maintain an independent internal inventory ledger at `data/subsystem_inventory.json` and a rendered summary at `docs/SUBSYSTEM_DASHBOARD.md`.
2. Dedicated audit tools (`tools/Update-<Subsystem>Inventory.ps1`) `SHALL` query domain-specific APIs or MCP services to reconcile active components without polluting the root host inventory.
3. **Direct Carry-Over from LCM (`RULE-EFF-001`)**: Routine Subsystem telemetry collection, entity dumps, and dashboard rendering constitute mechanical evidence and are **automatically accepted**. Telemetry synchronization runs `SHALL NOT` force manual review gates or block workflows on interactive diff sessions.

### RULE-SUB-003: Host-Side Hardware Safety Interlocks (Offline / Pre-Boot)
1. Any host script performing physical disk operations (flashing images, disk cloning, partition restructuring) `MUST NEVER` target arbitrary disk indices (e.g., `Disk 2`) without validating explicit **Hardware Serial Numbers** and **Model Descriptors** declared in the subsystem's requirements specification (`docs/Requirements.md`).
2. Host tools `MUST` execute `Assert-DiskTargetSafety` to guarantee that active Windows `Boot`, `System`, or `PageFile` volumes are **never** targeted.
3. Destructive disk operations require high-integrity Administrator elevation and explicit operator confirmation.

### RULE-SUB-004: Safe Write Protocol & Just-In-Time (JIT) Ephemeral Authentication
1. **Dual-User Separation**: Subsystems `MUST` establish distinct service accounts:
   - **Auditor (Read-Only)**: Uses static credentials stored in git-ignored `LCM_Inventory/secrets.json` strictly for non-modifying telemetry and inventory queries.
   - **Operator (Write / Privileged)**: Authenticated strictly on-demand via **Just-In-Time (JIT) Ephemeral Sessions**.
2. **Zero Disk / Zero Log Persistence for Privileged Credentials**:
   - Write-mode passwords and tokens `MUST NOT` be stored in `LCM_Inventory/secrets.json`, configuration files, or logs.
   - Ephemeral session tokens generated from JIT authentication `SHALL` reside strictly in volatile memory (RAM) for the duration of the mutation batch (default 15–30 minutes) and be purged immediately upon completion.
3. **5-Stage Safe Mutation Pipeline**:
   - All state modifications `MUST` execute through the 5-stage pipeline: `(1) Pre-Flight State Snapshot` $\rightarrow$ `(2) Beyond Compare Visual Payload Gate` $\rightarrow$ `(3) Atomic API Dispatch` $\rightarrow$ `(4) Tiered Polling Health & Liveness Loop (up to 10m for Add-ons, up to 20m for Core, up to 30–45m for Host OS reboots / schema migrations)` $\rightarrow$ `(5) Automated Rollback on Failure`.

### RULE-SUB-005: Strict Log & Evidence Segregation
1. Host-level CM activities (`LCM_Inventory/logs/cm_activity.log`) record only macro repository lifecycle milestones.
2. Granular runtime events, entity modifications, and API traces `MUST` write exclusively to the Subsystem's internal log directory (`<Subsystem>/logs/subsystem_activity.log` and `<Subsystem>/logs/api_traffic.log`).
3. Outgoing and incoming log messages `MUST` pass through automatic regex sanitization to redact any authorization headers, bearer tokens, or password strings.

### RULE-SUB-006: Subsystem External Update-Gate & Breaking-Change Bundling Protocol
1. **Automated Discovery & Breaking-Change Ingestion**:
   - The Subsystem update engine `MUST` scan external updates (Core, OS, Add-ons, Integrations, HACS components, device firmwares) and parse all accompanying release descriptions, explicitly extracting **Breaking Changes**.
   - Each discovered update `SHALL` generate a structured **Change Request Proposal (CRP)** in `data/proposals/`.
2. **Relevance & Risk-Ordered Review**:
   - CRPs `MUST` be prioritized and ordered by operational risk: (1) Breaking Changes & Core/OS $\rightarrow$ (2) Add-ons & Network Services $\rightarrow$ (3) HACS custom components $\rightarrow$ (4) Minor device firmwares.
   - Operators may accept, partially reject, or defer individual CRPs.
3. **Consolidation into Approved Update Bundles**:
   - Accepted CRPs are consolidated into a versioned **Update Bundle** (e.g. `data/bundles/BUNDLE-YYYYMMDD.json`) for semi-automatic execution.
4. **Mandatory Pre-Update Backup & Safety Gate**:
   - Prior to applying any external updates, an atomic full-system snapshot / backup `MUST` be initiated via the Subsystem API.
   - If the pre-update backup fails or times out, the update pipeline `MUST` abort immediately.
5. **Execution Under Security Protocol**:
   - Upon backup verification, the update bundle `SHALL` execute under the JIT visual authentication protocol (`RULE-SUB-004`) followed by the operation-aware Tiered Polling Health Loop (generous multi-minute budgets: up to 10m for Add-ons, 20m for Core, 30–45m for Host OS reboots / large migrations) checking `state == 'RUNNING'` and `safe_mode == false`, with automated rollback on failure.

### RULE-SUB-007: Central Registry Non-Mutation Invariant
1. **Authoritative Internal State**: The Subsystem's internal runtime registries (e.g. Home Assistant OS Device Registry, Entity Registry, Area Registry, and Config Entries stored in `.storage/`) constitute the authoritative internal state of the Subsystem host.
2. **External Write Prohibition**: Tooling, scripts, and MCP agents executing on the host PC `MUST NOT` attempt to mutate, overwrite, clean, or inject records into the Subsystem's internal central registry from the outside (whether via direct `.storage/` file writes or WebSocket mutation endpoints like `config/device_registry/update`).
3. **Observation-Only Protocol**: LCM Configuration Management tools `SHALL` operate strictly as read-only observers and reconcilers. Even if internal registry records contain historical errors, duplicate hardware identifiers, or inconsistent naming, corrections `MUST` be performed exclusively within the official Subsystem UI by the human operator.

---

### RULE-SUB-008: LCM Inventory Exclusivity & Proposal Directory Invariant
1. **Primary LCM Domain Centralization**: All proposals (CRPs, BUGs) regarding governed `LCM_*` repositories in the `Git_Repositories` workspace (`LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Tools`) `MUST` reside exclusively within `LCM_Inventory` (`LCM_Inventory/docs/Proposals/` and `LCM_Inventory/data/proposals/`).
2. **Child Proposal Directory Prohibition**: No `LCM_*` repository other than `LCM_Inventory` `SHALL` maintain a `docs/Proposals/` or `Proposals/` directory. Normal repository documentation (`docs/Architecture.md`, `docs/Requirements.md`, `docs/Implementation.md`, `README.md`, or component runbooks) remains in the respective child repository; proposal bundles `MUST NEVER` be placed in child `LCM_*` repositories.
3. **DoT and Scratch Directory Prohibition**: Governed `LCM_*` repositories other than `LCM_Inventory` `MUST NOT` contain `DoT/` or `scratch/` directories. All workspace DoT runtime engines and scratch staging spaces are strictly centralized in `LCM_Inventory`.
4. **Disjunct Subsystem Exemption**: Subsystems outside the core `LCM_*` governance domain (e.g. `HaSSD06` with `HaSSD06_Inventory`, or `SystemConfiguration`) represent autonomous runtime domains and `MAY` maintain their own private inventory and proposal stores per `RULE-SUB-002`.

---

<a id="macro-definitionsmd"></a>
## Rule #21: macro-definitions.md
> **Category**: 4. Documentation & Subsystem Architecture | **Canonical Source**: `.agents/rules/macro-definitions.md`

# File: macro-definitions.md

Module: macro-definitions  
Purpose: Defines operator and agent command macros, bare-word syntax standards, execution routing, and parameter mappings across the workspace.  
Path: .agents/rules/macro-definitions.md  
Authors: Rolf, LCM_AI Governance, Claude  
Version: 10.8.8  
Content-Since: 10.8.6  
Status: Authoritative Invariant Rule  
Date: 2026-12-19 20:30:54  

---

## Syntax Convention: Antigravity IDE Bare-Word Standard
In the Antigravity IDE environment, typing the `@` character triggers the IDE's interactive context-attachment popup (`@Files`, `@Docs`, `@Git`). Therefore, bare-word command invocations (`ToolExplorer`, `ShowTools`, `tools`, `ar`, `bcr`, `COMPLETE`, `PUBLISH`, `DO <#>`, etc.) are the primary and preferred syntax. The `@` prefix remains supported as a backward-compatible alias.

MACRO: technical
- description: enforce strict technical, ascii-only, deterministic output
- syntax: technical | @technical
- rules:
  - no prose
  - no decoration
  - no emojis
  - no unicode
  - explicit structures only
  - precedence: when technical mode is active, plain ASCII tags ([GOODNIGHT], [GOODMORNING]) substitute for protocol emojis in RULE-LCM-030.

MACRO: user
- description: normal user-facing mode
- syntax: user | @user
- rules:
  - allow brief explanations
  - allow minimal formatting
  - keep responses concise

MACRO: S
- description: system-aligned mode
- syntax: S | @S
- rules:
  - follow workspace rules
  - follow copilot profile
  - respect durable-memory files

MACRO: profile status
- description: report current copilot profile state
- syntax: profile status | @profile status
- rules:
  - summarize durable-memory presence
  - summarize test-suite presence
  - summarize version alignment

MACRO: GoodMorning
- description: full session-start check (RULE-CTX-006, RULE-LCM-030 (5)/(6)): time gap, work in between, versions, context staleness, pending learned advice, host blocks, DO front-end liveness
- syntax: GoodMorning | goodmorning
- primary target: LCM_Inventory/tools/Invoke-LCM_GoodMorning.ps1 -Force
- rules:
  - the first line of the AI's response MUST reference the preceding GoodNight timestamp: "☀️ Good Morning! Resuming from Good Night at YYYY-MM-DD HH:mm:ss (Gap: X.X h)."
  - report every attention item to the operator before other work
  - confirm that ACTIVE_CONTEXT.md and LEARNED_ADVICE.md were read and can be followed
  - change nothing except what RULE-LCM-030 (5) allows (section 1 Status / Resumption Timestamp, DO front-end start)
  - run by the operator, or by an AI host on explicit operator instruction (RULE-CTX-006, CRP-350)

MACRO: GoodNight
- description: comprehensive end-of-day workspace save, log archival, commit, optional push, and quiescence transition (RULE-LCM-030)
- syntax: GoodNight [-Push] | goodnight [-Push] | SaveAll
- aliases: goodnight, SaveAll
- primary target: LCM_Inventory/tools/Invoke-LCM_GoodNight.ps1 [-Push]
- rules:
  - scan working-tree cleanliness across all governed repositories
  - save session memory to ACTIVE_CONTEXT.md and record Quiescent state in ACTIVE_SESSION.md
  - archive daemon logs before any publish-owned maintenance can change them
  - commit governed repositories (and publish with -Push)
  - the final console banner and AI terminal message MUST show the completion timestamp: "🌙 Good Night completed at YYYY-MM-DD HH:mm:ss. Session is Quiescent."
  - after GoodNight completes, the workspace enters a Quiescent State; AI MUST NOT emit unprompted wakeups or greetings until operator speaks
  - run by the operator, or by an AI host on explicit operator instruction (RULE-LCM-030 (6), CRP-350)


MACRO: learn
- description: record something learned as a candidate for LEARNED_ADVICE.md (RULE-CTX-005)
- syntax: /learn <text> | learn <text>
- rules:
  - add the text as a candidate with Save-AllSessionMemory.ps1 -Learn "<text>" -Author <AI name>; do nothing else
  - candidates are reviewed with Invoke-LearnedAdviceReview.ps1 no later than push (push is refused while any are pending)

MACRO: ToolExplorer
- description: generate and launch the authoritative LCM Tool Explorer interactive HTML application via Show-ToolsExplorer.ps1
- syntax: ToolExplorer [switches] | tools [switches] | ShowTools [switches]
- aliases: tools, ToolsExplorer, ShowTools
- primary target: LCM_Inventory/tools/Show-ToolsExplorer.ps1 (trampolines: LCM_Inventory/DoT/ToolExplorer.cmd, ToolsExplorer.cmd)
- delivery: publish and open only through http://127.0.0.1:9876; pages, assets, data, and refreshes must not use file URLs or offline local-file fallbacks
- parameters:
  - -Audience <User|Dev|All>: pre-filter audience category (defaults to 'User')
  - -Group <Name>: pre-filter by group or subsystem (e.g. 'HaSSD06', 'LCM', 'SystemConfiguration')
  - -Subsystem <Name>: direct filter for specific subsystem (e.g. 'HaSSD06', 'LCM_Inventory')
  - -HaSSD06 (or -Ha): quick switch to filter directly to Home Assistant HaSSD06 tools
  - -Role <RoleName>: pre-filter by functional role (e.g. 'QualityGate', 'ReviewGate', 'Elevation', 'DesktopGUI')
  - -Tool <ToolName>: pre-select and highlight specific tool
  - -Env <PS1|CMD|PY|REG|LNK|All>: pre-filter by tool execution environment
  - -Filter <query>: initial text search keyword on startup (supports '!term' negation)
  - -NoBrowser (or -Cli, -Text): suppress browser and output catalog to terminal
  - -NoLaunch: generate HTML dashboard and cache without browser launch
  - -h (or -Help): display comprehensive parameter reference
- examples:
  - 'ToolExplorer' or 'tools' -> launches Tool Explorer filtered to Audience=User
  - 'ToolExplorer -Audience Dev' -> launches Tool Explorer filtered to internal developer tools
  - 'ToolExplorer -HaSSD06' -> launches Tool Explorer filtered to HaSSD06 subsystem
  - 'ToolExplorer -NoBrowser' -> renders tool catalog directly in console

MACRO: AnalyzeFailures
- description: investigate session failures and execution-purpose evidence, retain Markdown/JSON, and open the readable failure-analysis snapshot
- syntax: AnalyzeFailures -Number <item> | AnalyzeFailures -From <literal text>
- primary target: LCM_Inventory/tools/Invoke-FailureModeAnalysis.ps1 (trampoline: LCM_Inventory/DoT/AnalyzeFailures.cmd)
- parameters:
  - -TranscriptPath <path>: analyze only the supplied offline transcript
  - -NoLaunch: retain reports and the viewer snapshot without opening a browser
- rules:
  - a missing requested anchor is an error; never silently substitute another session or selection
  - the viewer uses the existing port-9876 daemon only; opening a retained snapshot does not rerun the analysis

MACRO: ShowFailureAnalysis
- description: open a readable retained failure-analysis report without executing its producer
- syntax: ShowFailureAnalysis [-ReportPath <exact .md or .json path>] [-NoLaunch]
- primary target: LCM_Inventory/tools/Show-FailureAnalysis.ps1 (trampoline: LCM_Inventory/DoT/ShowFailureAnalysis.cmd)
- parameters:
  - -ReportPath <path>: select the exact retained report
  - -SnapshotRoot <directory>: override the backend snapshot destination; a noncanonical destination requires -NoLaunch
  - -NoLaunch: build the snapshot without opening a browser
- rules:
  - pages, scripts, styles, and report data are delivered only by http://127.0.0.1:9876
  - retained source references and evidence limitations are preserved; context alone is not proof of authorization

MACRO: set-tool-audience
- description: configure whether a tool is User-exposed or Developer-only
- syntax: set-tool-audience | @set-tool-audience
- note: Tool audience, role, and metadata are maintained interactively directly within the ToolExplorer application (or via Update-ToolCatalog.ps1)

MACRO: log
- description: locate and open latest LCM log file and reveal full log history in File Explorer
- syntax: log [ToolName] | logs [ToolName]
- aliases: log, logs, lastlog
- rules:
  - 'log' or 'logs' -> executes 'pwsh -File tools/Show-LastLog.ps1'
  - 'log <ToolName>' -> executes 'pwsh -File tools/Show-LastLog.ps1 -ToolName <ToolName>'

MACRO: BCR
- description: launch Beyond Compare 5 visual review for an exact CRP/BUG, repository, or declared cohort
- syntax: bcr [CRP-ID|BUG-ID|nnn|repo|cohort] [commit] [-Drive <X:> | -Image <file|yyyy-MM-dd>] [-Unpin] [-ListBaselines] | BCR (same forms)
- aliases: bcr, BCR, @bcr
- rules:
  - exact CRP/BUG, repository, and declared cohort forms are valid. Declared cohorts use `COH-<prime CRP/BUG number>` and contain their prime member.
  - when scope is omitted (the primary form), the dispatcher resolves exactly one declared open cohort; if none exists, it forms the implied cohort of all `verified` and `in_review` items (RULE-LCM-002). `in_progress` items are named with the choices `do`, ride as WIP, or `hold`, and never block (CRP-346).
  - the dispatcher records a cohort-resolution receipt before launch. `in_progress` members are reported as pending verification, `verified` members are review-ready, and `in_review` members refresh rather than duplicate a review session.
  - the bare form needs no confirmation. Explicit repository scopes beyond the configured proposal or repository limits, incompatible baselines, or unresolved overlap/conflict evidence still require explicit operator selection; non-interactive or cancelled resolution fails closed. An item parameter otherwise only labels the window title (CRP-346).
  - only review-ready `verified` members may transition to `in_review`, and only after their review handoff succeeds.
  - the dispatcher executes `BCR.cmd` (`Invoke-MacriumBcrReview.ps1`) against the resolved baseline and preserves the configured coarse or tight review granularity.
  - an optional baseline commit is accepted only when it matches the resolved review scope.
  - generated artifacts, scratch, data, logs, and routine test output require no review, but `BCR` may peek at them unfiltered and report non-blocking advice.
  - BCR runs at any time, with or without an item; a bare number (`bcr 402`) is accepted like `BUG-402` / `CRP-402`; items outside `verified` / `in_review` are not refused, lifecycle bookkeeping applies only where a Gate 2 disposition is recorded (CRP-397).
  - baseline choice (RULE-REV-012 (3), CRP-397): `-Drive <X:>` or `-Image <file|yyyy-MM-dd>` pins a baseline until `-Unpin` (or until it is no longer mounted); without a pin the newest completed image is used and mounted on a free drive when needed; `-ListBaselines` shows the mounted baselines and the pin; BCR never dismounts.

MACRO: cohort
- description: create and manage the one declared review cohort
- syntax: cohort <create|add|remove|hold|reopen|close> [CRP-ID|BUG-ID|list] | COHORT <create|add|remove|hold|reopen|close> [CRP-ID|BUG-ID|list]
- aliases: cohort, COHORT
- rules:
  - at most one declared cohort may be open. It is named `COH-<prime CRP/BUG number>` and must contain its prime member.
  - `hold` pauses the declared cohort without changing its members' lifecycle states; `reopen` restores one held cohort only when no cohort is open.
  - `create` uses the first selected proposal as the prime member; `add` and `remove` update the open cohort; `close` ends it without altering member lifecycle state.
  - a prime member cannot be removed; close the cohort instead. Cross-repository creation or membership changes require explicit confirmation and produce per-repository BCR baselines.

MACRO: continue
- description: restore a held CRP, BUG, or declared cohort to active lifecycle flow
- syntax: continue <CRP-ID|BUG-ID> | reopen <CRP-ID|BUG-ID> | cohort reopen [COH-nnn]
- aliases: continue, CONTINUE, reopen, ReOpen, resume
- rules:
  - a held CRP or BUG restores its recorded `resume_state` (clearing `held` disposition).
  - `cohort reopen` restores a held declared cohort only when no cohort is open; it does not change any member lifecycle state.
  - `reopen`, `ReOpen`, and `resume` remain backward-compatible aliases for `continue`.

MACRO: COMPLETE
- description: submit a completed review result for an exact CRP/BUG, repository, declared cohort, or all eligible cohorts, then commit locally
- syntax: complete <CRP-ID|BUG-ID|repo|cohort|all> | COMPLETE <CRP-ID|BUG-ID|repo|cohort|all>
- aliases: complete, COMPLETE, completed
- rules:
  - completion supports exact CRP/BUG, repository, declared cohort, and `all` forms. `complete all` processes eligible cohorts stepwise and reports every cohort outcome; unresolved or ambiguous scope is invalid.
  - a single item commits every governed repository with changes, the other repositories first as obligations and its origin repository last; a `completed` item commits only its remaining repositories, without a lifecycle change (RULE-LCM-016, CRP-346).
  - `complete COH-<nnn>` reads the matching BCR staging receipt, validates that every member is `in_review`, and commits once per affected repository. It then advances that repository's reviewed members together.
  - before staging, completion displays unreviewed live paths from the repository staging manifest and requires explicit operator inclusion; cancellation leaves every member in `in_review`.
  - cohort-resolution receipts remain under `LCM_Inventory\scratch\BC_Review\COH-<nnn>` until review completion; permanent commit receipts remain governed CM evidence.
  - automatically closes matching Beyond Compare review window
  - never invokes a remote push

MACRO: FixDocumentation
- description: reconcile explicit CRP/BUG documentation payloads into the LCM tripartite documents
- syntax: FixDocumentation <CRP/BUG scope> [-Apply] | fixdocumentation <CRP/BUG scope> [-Apply]
- aliases: fixdocumentation, FixDocumentation
- rules:
  - default behavior is dry run and writes a reconciliation manifest without changing documents
  - `-Apply` writes only explicit `Documentation Updates` payloads declared by the selected bundles
  - conflicting or ambiguous payloads stop without modifying documentation
  - an applied update requires BCompare review before local commit
  - executes `pwsh -File LCM_Inventory/tools/Fix-Documentation.ps1 <scope>` (or `LCM_Inventory/DoT/FixDocumentation.cmd`)

MACRO: PUBLISH
- description: publish a completed proposal cohort and LCM_Inventory to their remotes in lockstep
- syntax: publish [repo] | PUBLISH [repo]
- aliases: publish, PUBLISH, push, PUSH
- rules:
  - 'publish <repo>' or 'PUBLISH <repo>' -> executes 'pwsh -File LCM_Inventory/tools/Invoke-LCM_Push.ps1 -Repositories <repo>'
  - `push` and `PUSH` remain backward-compatible aliases.
  - pushes every repository with commits ahead of its remote (repositories held until LCM convergence stay local); a completed proposal becomes pushed only when all its repositories are on the remote; a narrower list widens to them (CRP-406)
  - a repository without a remote gets a private GitHub remote (an existing GitHub repository of that name is linked); a remote without upstream gets it with the push (CRP-406)
  - 'publish <repo> -OverwriteRemote' replaces the remote history of the named repositories outside the LCM core with the local one (forced push with lease; operator decision per case, CRP-406)

<!-- MANAGED-SHOW-MACROS-START -->
## Managed Catalog Show* Command Macros (Auto-Synchronized by CRP-280)
<!-- The entries below are synchronized from the tool catalog (tools.db). Do not edit directly. -->

MACRO: ShowHaAuthDialog
- description: WPF desktop dialog for secure ephemeral credentials with password reveal (RULE-SUB-003).
- syntax: ShowHaAuthDialog [switches] | @ShowHaAuthDialog [switches]
- primary target: HaSSD06/tools/subsystem/Show-HaAuthDialog.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowHaInventoryApp
- description: Show-HaInventoryApp execution tool.
- syntax: ShowHaInventoryApp [switches] | @ShowHaInventoryApp [switches]
- primary target: HaSSD06_Inventory/tools/Show-HaInventoryApp.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowAtoms
- description: Atoms of the tool store: elevation, owning tool level, intent keys, permitted and scanned callers, CRP-343 conflicts (CRP-363).
- syntax: ShowAtoms [switches] | @ShowAtoms [switches]
- primary target: LCM_Inventory/tools/Show-Atoms.py
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowDaemon
- description: Displays live telemetry, runtime status, and log tailing for the LCM Desktop REST Bridge Daemon.
- syntax: ShowDaemon [switches] | @ShowDaemon [switches]
- primary target: LCM_Inventory/tools/Show-LcmDaemon.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowLastLog
- description: Displays the most recently updated audit log in the workspace with live tail and level filtering.
- syntax: ShowLastLog [switches] | @ShowLastLog [switches]
- primary target: LCM_Inventory/tools/Show-LastLog.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowCM
- description: Unified LCM Control Hub dashboard and proposal lifecycle manager.
- syntax: ShowCM [switches] | @ShowCM [switches]
- primary target: LCM_Inventory/tools/Show-LcmControl.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowCmdAnalysis
- description: Interactive HTML viewer analyzing all legacy batch scripts and modern PowerShell tool equivalents.
- syntax: ShowCmdAnalysis [switches] | @ShowCmdAnalysis [switches]
- primary target: LCM_Inventory/tools/Show-CmdFolderAnalysis.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowHaInventory
- description: Generates and launches the authoritative Home Assistant HaSSD06 Subsystem Viewer dashboard.
- syntax: ShowHaInventory [switches] | @ShowHaInventory [switches]
- primary target: LCM_Inventory/tools/Show-HaInventory.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowHome
- description: Master home page of all standard displays by subsystem and significance, with call-up and display hierarchy (CRP-410).
- syntax: ShowHome [switches] | @ShowHome [switches]
- primary target: LCM_Inventory/tools/Show-Home.py
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowLiveReview
- description: Guided operator live review: steps of an item's Live Test table, answered on the page and recorded in proposals.db (CRP-419).
- syntax: ShowLiveReview [switches] | @ShowLiveReview [switches]
- primary target: LCM_Inventory/tools/Show-LiveReview.py
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowActions
- description: Fast lightweight terminal reader displaying recent operational actions and tool execution step summaries.
- syntax: ShowActions [switches] | @ShowActions [switches]
- primary target: LCM_Inventory/tools/Show-Actions.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowToolIndex
- description: Underlying generation engine for the interactive LCM Tool Explorer HTML application.
- syntax: ShowToolIndex [switches] | @ShowToolIndex [switches]
- primary target: LCM_Inventory/tools/Show-ToolIndex.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowFailureDiagnostic
- description: Show-LcmFailureDiagnostic execution tool.
- syntax: ShowFailureDiagnostic [switches] | @ShowFailureDiagnostic [switches]
- primary target: LCM_Inventory/tools/Show-LcmFailureDiagnostic.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowLcmActiveLauncher
- description: Show-LcmActiveLauncher execution tool.
- syntax: ShowLcmActiveLauncher [switches] | @ShowLcmActiveLauncher [switches]
- primary target: LCM_Inventory/tools/Show-LcmActiveLauncher.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowLcmAnalysisViewer
- description: Show-LcmAnalysisViewer execution tool.
- syntax: ShowLcmAnalysisViewer [switches] | @ShowLcmAnalysisViewer [switches]
- primary target: LCM_Inventory/tools/Show-LcmAnalysisViewer.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowLCMInventoryApp
- description: Show-LCM_InventoryApp execution tool.
- syntax: ShowLCMInventoryApp [switches] | @ShowLCMInventoryApp [switches]
- primary target: LCM_Inventory/tools/Show-LCM_InventoryApp.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowLCMReadiness
- description: Show-LCM_Readiness execution tool.
- syntax: ShowLCMReadiness [switches] | @ShowLCMReadiness [switches]
- primary target: LCM_Inventory/tools/Show-LCM_Readiness.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowRepos
- description: Show-Repos execution tool.
- syntax: ShowRepos [switches] | @ShowRepos [switches]
- primary target: LCM_Inventory/tools/Show-Repos.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowRules
- description: Show-Rules execution tool.
- syntax: ShowRules [switches] | @ShowRules [switches]
- primary target: LCM_Inventory/tools/Show-Rules.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowStrategies
- description: Show-Strategies execution tool.
- syntax: ShowStrategies [switches] | @ShowStrategies [switches]
- primary target: LCM_Inventory/tools/Show-Strategies.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowToolIntents
- description: Show-ToolIntents execution tool.
- syntax: ShowToolIntents [switches] | @ShowToolIntents [switches]
- primary target: LCM_Inventory/tools/Show-ToolIntents.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowSupervision
- description: Show-Supervision execution tool.
- syntax: ShowSupervision [switches] | @ShowSupervision [switches]
- primary target: LCM_Supervision/tools/Show-Supervision.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

MACRO: ShowPathPS
- description: ShowPathPS execution tool.
- syntax: ShowPathPS [switches] | @ShowPathPS [switches]
- primary target: LCM_Tools/tools/ShowPathPS.ps1
- rules:
  - IDE-hosted display by default when supported by the host environment
  - does not automatically launch an external browser when IDE display is unavailable; reports local display URL
  - external browser launch requires explicit operator action

<!-- MANAGED-SHOW-MACROS-END -->

MACRO: tsr (Retired)
- note: Permanently retired workspace-wide. Superseded by persistent TimestampHeaderRule codified in InvariantRules.md and RULE-DOC-010.

MACRO: ar
- description: generate retrospective execution trace and error triage diagnostics report analogous to BC5-Resolution-Analysis.md
- syntax: ar [offset] | AnalyzeReasoning [offset]
- aliases: ar, AR, AnalyzeReasoning
- rules:
  - In an active Copilot or Antigravity chat, 'ar -From <quoted text>' -> executes 'ar -Auto -From <quoted text>'; the active host exports only its own current session to a temporary JSONL source via its dedicated provider, invokes the analyzer, and deletes the source afterward.
  - 'ar -TranscriptPath <file> -From <quoted text>' -> analyzes an explicit offline JSON or JSONL export.
  - Legacy numeric offsets require an explicit transcript path and remain a fallback only.
  - generates a structured report in LCM_Inventory/data/logs/ containing Execution Trace, Error Triage & Avoidance Matrix, and Decision Rationale

---

<a id="workspace-agentsmd-directive"></a>
## Rule #22: Root AGENTS.md Directive
> **Canonical Source**: `AGENTS.md` (Root Workspace Controller)

# Lifecycle Model (LCM) Multi-Repository Governance

This root container operates under the **Lifecycle Model (LCM)** architecture. All child repositories inherit governance policies from `.agents/rules/`.

> [!NOTE]
> **Comprehensive Rule Matrix**: For full cross-repository details, rule codes, enforcement scripts, and child repository link mappings, see the authoritative [LCM Rules Cross-Reference Matrix](file:///LCM_AI/docs/LCM-Rules-Cross-Reference.md).

---

## 1. Quick-Reference Rules Index Table (Tri-Tier Governance Architecture)

All 21 canonical governance policies are organized into three functional tiers under `RULE-AUTH-004`: **Process** (lifecycle & gating), **Quality** (universal solution invariants), and **Language** (path-scoped syntax & compiler standards).

### 1.1 Process Governance Rules (`process/` — Always Active at Session Start)

| Rule File | Rule Identifiers | Domain | Scope | Core Invariant |
|:---|:---|:---|:---|:---|
| **[RuleAuthority.md](file:///.agents/rules/RuleAuthority.md)** | `RULE-AUTH-001` - `004` | **Governance Hierarchy** | Core Governance | Single physical source of truth (`LCM_AI\.agents\rules\`), multi-host adapter standard (Antigravity, Claude, Gemini, VS Code, Cursor), matrix synchronization, and Tri-Tier Rule Architecture (`RULE-AUTH-004`). |
| **[GoalFirstDesignPolicy.md](file:///.agents/rules/GoalFirstDesignPolicy.md)** | `RULE-GOAL-001` - `005` | **Goal-First Design** | Workspace-wide | Gate 0 target-state contracts, default no-havoc Non-Goal for ordinary evident work, explicit contracts for structural scope, traceability, and safeguard preservation. |
| **[ProposalReviewFlowPolicy.md](file:///.agents/rules/ProposalReviewFlowPolicy.md)** | `RULE-LCM-001` - `034` | **Proposal & Review Flow** | Workspace & Child Repos | Proposal-first intent, authoritative Specification acceptance at Gate 1, supplementary plans/walkthroughs, batch commands (`do`, `delete`, `defer`), Beyond Compare 5 review gate, dual-commit sync, publish is not push (readiness check of every published repository, `RULE-LCM-013` item 4), Dual-State lifecycle, CM plan archive, Unconditional Plan Review Gate & Anti-Auto-Proceed Invariant (`RULE-LCM-014`), intake gates (`BUG:`, `CRP:`), directional `PROCEED ALL`, 2-attempt loop breaker, credit exhaustion guards, Active App Context (`Workon: A#`), multi-App problem gating, automated tripartite synthesis on `COMPLETE`, Proposal Bundle Directory Architecture (`RULE-LCM-020`), Tool & Macro Synchronization Invariant (`RULE-LCM-021`), Atomic Edit Consolidation & Editor Review Safety Invariant (`RULE-LCM-022`), Minimal Tests Single-Cycle Execution Switch & State Reflection Invariant (`RULE-LCM-023`), Mandatory Pre-Handoff Verification & Zero-Assumption Testing Invariant (`RULE-LCM-024`), Temporary Specification Absorption & Semantic-Delta Restart (`RULE-LCM-025`), Explicit Control-Hub Target & Cohort Action Invariant (`RULE-LCM-026`), Strict Proposal Scope Boundary & Anti-Scope-Creep Invariant (`RULE-LCM-027`), Question Response & Anti-Overreaction Invariant (`RULE-LCM-028`), Boundary Ambiguity & Alternatives Invariant (`RULE-LCM-029`), Session Quiescence & GoodNight / GoodMorning Protocol Invariant (`RULE-LCM-030`), Context Absorption, Reverse-Ticket Invariant & Guaranteed Learned-Advice Retirement (`RULE-LCM-031`), Fix Completeness, Defect-Driven Rule Reconciliation & Operator Disclosure Invariant (`RULE-LCM-032`), Diagnostic Triage Protocol (`RULE-LCM-033`), and LCM Inventory Centralization for Governed Proposals Invariant (`RULE-LCM-034`). |
| **[ReviewCommitGovernancePolicy.md](file:///.agents/rules/ReviewCommitGovernancePolicy.md)** | `RULE-REV-001` - `014` | **Commit Gating & Review** | Governed Repos & Root | Mandatory review-gated review-acceptance commits (`ACCEPTED`; checkpoint commits of GoodNight and push bookkeeping record the disk state only, no review statement, no lifecycle or version change, `RULE-REV-001` item 7, CRP-406), Gate 2 visual review with 2 authorized bypass exceptions (explicit operator `IMMEDIATELY`/`FORCE` instruction, or critical loop-preventing bug with max 2 attempts), LCM method version `M.m` for every LCM core component with a per-component patch digit (`+0.0.1` on the review-acceptance commit for changed components, tools included; release `+0.1.0` resets the patch digit; major `+1.0.0`) per `RULE-REV-007` (CRP-405); version alignment corrections never need a CRP or BUG, `RULE-REV-007` item 4), reproducible local composite BCompare baselines using time-aligned link-authority rules snapshots, policy-discovery disclosure, readiness quality gate pass, audit receipts in `LCM_Inventory/data/reviews/`, Zero-Assumption Pre-Review Gate Verification Invariant (`RULE-REV-010`), ADMINMODE rule change authorization (`RULE-REV-011`), Review Tool Window Non-Interference, Title Neutrality, Baseline Currency, Operator Pin & Baseline Re-Creation Prohibition Invariant (`RULE-REV-012`, CRP-397), Baseline Modification Detection & Interactive Dismount Choice Guardrail (`RULE-REV-013`), and Prohibition of Ad-Hoc / Git-Based BCompare Invocations & Exclusivity of BCR Invariant (`RULE-REV-014`). |
| **[AnalysisGovernancePolicy.md](file:///.agents/rules/AnalysisGovernancePolicy.md)** | `RULE-ANA-001` - `006` | **Analysis Governance** | Workspace & Gemini Sessions | Intent wake words (`ANALYZE` / `IMPLEMENT`), read-only tool lock, provenance tagging (`[VERIFIED]`, `[GAP]`), search radius fence ($\le 2$), Circuit Breaker protocol (`[ANALYSIS RESUMED]`), and runtime state transparency. |
| **[DecisionCascadeGovernancePolicy.md](file:///.agents/rules/DecisionCascadeGovernancePolicy.md)** | `RULE-DEC-001` - `005` | **Decision Cascade & Docs** | Workspace-wide & Child Repos | System-1/System-2 Decision Cascade architecture, Sub-85% Low-Confidence Operator Triage Invariant (`RULE-DEC-002`), Standalone Gate 2A Documentation Checkpoint (`RULE-DEC-003`), automated Gate 2A bypass conditions for low-significance changes and minimal-tests cycles (`RULE-DEC-004`), and Pre-Push Clean State & Relief Switch Reset Invariant (`RULE-DEC-005`). |
| **[RepositoryContextPolicy.md](file:///.agents/rules/RepositoryContextPolicy.md)** | `RULE-CTX-001` - `006` | **Context Scoping** | Child Repositories | Strict repository boundary separation, deterministic relative path resolution, global configuration reading (`LCM_Inventory/config.json`), and the GoodMorning session start, run by the operator or on operator instruction by an AI host (`RULE-CTX-006`, CRP-350). |
| **[ElevationPolicy.md](file:///.agents/rules/ElevationPolicy.md)** | `RULE-ELEV-001` - `007` | **Security & Privileges** | Workspace-wide | Least-privilege execution default, elevated script runner delegation, auto-detection of privileged commands, elevated console non-auto-close invariant, automated privilege-aware execution/elevation interception, and caller admin dependency disclosure & anti-staleness invariant. |
| **[SubsystemGovernancePolicy.md](file:///.agents/rules/SubsystemGovernancePolicy.md)** | `RULE-SUB-001` - `008` | **Subsystem Architecture** | Subsystem Repositories | Disjunct domains, dedicated subsystem inventories, JIT ephemeral tokens, host safety hardware interlocks, log segregation, Update-Gate & CRP bundling, central registry non-mutation invariant, and LCM Inventory Exclusivity & Proposal Directory Invariant (`RULE-SUB-008`). |
| **[macro-definitions.md](file:///.agents/rules/macro-definitions.md)** | `MACRO-DEFS` | **Operator Macros** | Interactive Shell | Antigravity IDE bare-word standard (`ToolExplorer`, `ShowTools`, `tools`, `ar`, `bcr`, `COMPLETE`, `PUSH`), persistent `TimestampHeaderRule` (legacy `@tsr` retired), `@RULEAUTH`, `@ml`. |

### 1.2 Solution Quality & Documentation Invariants (`quality/` — Universal Invariants)

| Rule File | Rule Identifiers | Domain | Scope | Core Invariant |
|:---|:---|:---|:---|:---|
| **[InvariantRules.md](file:///.agents/rules/InvariantRules.md)** | `INVARIANT-RULES` | **Core Formatting & Output** | Workspace-wide | Question Response Invariant, Boundary Ambiguity & Alternatives Invariant, determinism, reproducibility, ASCII default, 2-space indentation, LF newlines (CRLF only for cmd/bat/reg/VBA), UTF-8 without BOM, zero-assumption testing, mandatory pre-handoff syntax/AST validation, Comment & Documentation Preservation Invariant, Universal Header Modification Timestamp Invariant, Single-Commit Version Increment Invariant, and Language Deference Hierarchy (generic formatting yields to language rules). |
| **[LanguagePolicy.md](file:///.agents/rules/LanguagePolicy.md)** | `LANGUAGE-POLICY`, `RULE-LANG-001` - `005` | **Localization & Naming** | Global Workspace | English-always invariant for code, comments, documentation, filenames, and commit messages. |
| **[DocumentationStandardsPolicy.md](file:///.agents/rules/DocumentationStandardsPolicy.md)** | `RULE-DOC-001` - `013` | **Documentation Standards** | All `*.md`, `docs/`, `install/` | Tripartite specifications (`Architecture.md`, `Requirements.md`, `Implementation.md`), universal `install/Installation.md` runbook, DOX metadata headers (rule files: `Content-Since`), `M.Y.Z` major parity, $M-2$ retention horizon, App-Centric Modular Architecture (`App: #`) with Constituent Manifests & Contract Governance, Comment & Documentation Preservation Invariant (`RULE-DOC-009`), Mandatory Modification Timestamp Update Invariant (`RULE-DOC-010`), Implementation Choices, Rationale & Caveats Synchronization Invariant, main documentation follows every commit with a COMPLETE gate (`RULE-DOC-011`, BUG-403), Data Design Specification Standard (`RULE-DOC-012`), and Repository Version and LCM Baseline Reference (`RULE-DOC-013`: own repository version, e.g. `1.0.0`; main docs reference `(LCM Baseline: x.y.z)`). |
| **[MethodEfficiencyPolicy.md](file:///.agents/rules/MethodEfficiencyPolicy.md)** | `RULE-EFF-001` - `009`, `RULE-ENV-003` | **Method Efficiency** | CM Telemetry & Evidence | References inside the git root relative to it (`RULE-ENV-003`, CRP-371), auto-acceptance of mechanical evidence (incl. SQL ledger projections), zero-test cascade on telemetry, bookkeeping never aborts a commit or push and is committed with every commit (`RULE-EFF-002`), short-circuit on quality gate failures, DOIT autonomous execution velocity, search dispatch routing (`Search-Everything.ps1`/`rg.exe`), tool catalog discovery, zero speculative relative pathing, and Anti-Code-Reading & Direct Goal Execution Invariant (`RULE-EFF-009`). |

### 1.3 Language-Specific Standards & Presentation (`lang/` — Path-Scoped)

| Rule File | Rule Identifiers | Domain | Scope | Core Invariant |
|:---|:---|:---|:---|:---|
| **[PowerShellStandardsPolicy.md](file:///.agents/rules/PowerShellStandardsPolicy.md)** | `RULE-PS-001` - `025` | **PowerShell Standards** | All `*.ps1`, `*.psm1`, `*.psd1` | StrictMode `@(...)` wrapping, Microsoft approved verbs (`Get-Verb`), colon-safe string interpolation, test elevation gating, header metadata & date maintenance, structured logging, `-h` help, interactive desktop dispatch routing, prohibition of bare inline `(if ...)`, `Import-Module -Name`, Smart Inheritance propagation, variable string interpolation & colon boundaries, Mandatory Pre-Handoff AST Syntax Gate (`RULE-PS-021`), Prohibition of POSIX/Bash Backslash Escaping (`RULE-PS-022`), Left-Side Null Equality Comparison Invariant (`RULE-PS-023`), Prohibition of Implicit Confirmation & SupportsShouldProcess (`RULE-PS-024`), and Model-Atom-Controller (MAC) Modular Implementation Invariant (`RULE-PS-025`). |
| **[PowerShellRules.md](file:///.agents/rules/PowerShellRules.md)** | `POWERSHELL-RULES` | **Scripting Standards** | PowerShell code | StrictMode Latest, `$ErrorActionPreference = 'Stop'`, explicit CmdletBinding. |
| **[PythonRules.md](file:///.agents/rules/PythonRules.md)** | `RULE-PY-001` - `010` | **Python Standards** | All `*.py` | No redundant f-strings (`F541`), strict import ordering, zero unused imports/variables (`F401`/`F841`), Windows UTF-8 stdout reconfiguration, template/JS interpolation safety, and 4-space indentation deference. |
| **[GoRules.md](file:///.agents/rules/GoRules.md)** | `LCM-RULE-GO-001` | **Go Standards** | All `*.go` | Mandatory file header block, explicit error handling and control flow, resource discipline, memory/slice/type rules, Windows platform rules, and hard tabs deference (`gofmt`). |
| **[CMDRules.md](file:///.agents/rules/CMDRules.md)** | `CMD-RULES` | **Windows Batch** | `*.cmd`, `*.bat` | Explicit echo control (`@echo off`), errorlevel verification, ASCII character sets. |
| **[JsonRules.md](file:///.agents/rules/JsonRules.md)** | `JSON-RULES` | **Data Serialization** | `*.json` | UTF-8 without BOM, 2-space indentation, `$schema` references, and comment preservation invariant. |
| **[DisplayStandardsPolicy.md](file:///.agents/rules/DisplayStandardsPolicy.md)** | `RULE-DSP-001` - `017` | **UI & Display Standards** | All UI Displays, Dashboards & GUIs | Canonical LCM Light Mode default palette & typography (`IBM Plex Mono/Sans`, `CM_CONTROL_HUB_IMPLEMENTATION_0.html`), Topbar & Status Rail architecture, Lucide vector icons, WPF/WinForms desktop GUIs, print-to-PDF paged media, theme persistence, desktop dispatching, IDE Canvas forward-compatibility, test window hygiene, dynamic tool versioning, and the display state invariant (ledger authority, time and source of the data, read-after-write, live database data). |

---

## 2. Rule Discovery Architecture
- **Canonical Hub**: `LCM_AI\.agents\rules\` (21 authoritative rule files organized into Process, Quality, and Language tiers; physical owner & primary commit gate).
- **Root & Child Discovery**: Root `.agents` links to `LCM_AI\.agents` via a relative directory symlink (`RULE-REV-008` item 7: workspace links are relative symlinks so a mounted baseline resolves them inside the image), eliminating root commit churn. Every governed child repository links `.agents` to this hub the same way (`..\LCM_AI\.agents`), guaranteeing 100% rule discovery whether opening the workspace root or an individual repository folder.

---

## 3. Durable Memory & System Troubleshooting Context
- **Active Troubleshooting Thread**: Mouse focus/flicker investigation & background services isolation.
- **Logitech Suppression Status**: Audited against `KillLogitechUpdateFull.ps1` (54/54 items 100% enforced, 0 reversions).
- **Authoritative System Restore Tool**: [`tools/Restore-SystemSettings.ps1`](LCM_Inventory/tools/Restore-SystemSettings.ps1).
- **Active Session State File**: [`.agents/ACTIVE_SESSION.md`](.agents/ACTIVE_SESSION.md).

---

<a id="workspace-geminimd-directive"></a>
## Rule #23: Root GEMINI.md Directive
> **Canonical Source**: `GEMINI.md` (Gemini Directive)

<!-- Governed by root LCM standard: AGENTS.md -->
# GEMINI.md - LCM Governance Directive

This workspace is governed by the Lifecycle Model (LCM) framework.
See authoritative rules in `.agents/rules/`, [`AGENTS.md`](file:///AGENTS.md), and the [`LCM-Rules-Cross-Reference.md`](file:///LCM_AI/docs/LCM-Rules-Cross-Reference.md).

