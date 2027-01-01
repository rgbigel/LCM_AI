# Lifecycle Model (LCM) Rules Cross-Reference Matrix

Module: docs/LCM-Rules-Cross-Reference.md  
Purpose: Authoritative cross-reference matrix cataloging all 21 LCM governance rules, invariants, and enforcement gates.  
Path: LCM_AI/docs/LCM-Rules-Cross-Reference.md  
Authors: Rolf & Antigravity AI Assistant  
Version: 11.0.3  
Status: Authoritative Policy Matrix  
Date: 2027-01-01 10:08:46

**Governance Authority**: `LCM_AI`  
**LCM Governance Baseline**: `10.8`  

---

A readable explanation of each rule (goal, demand, enforcement) is in [Rule-Implementation/](Rule-Implementation/README.md).

## 1. Rule Discovery & Link Architecture

All LCM governance rules physically originate from the **Canonical Physical Rule Hub** at `LCM_AI\.agents\rules`. The workspace root exposes it through its `.agents` link, and governed child repositories link their `.agents` folder to the same canonical hub. Every workspace link is a directory symlink with a target relative to its folder (`RULE-REV-008` item 7, BUG-407), so a mounted Macrium baseline resolves the links inside the image. Derived host adapter projections (Claude Code `.claude/`, `CLAUDE.md`, `GEMINI.md`, Cursor, VS Code) mirror this hub without physical duplication.

```mermaid
graph TD
    classDef default font-size:8pt;
    Root["Root discovery link<br/>.agents"]
    Hub["Canonical Physical Rule Hub<br/>LCM_AI/.agents (rules/)<br/>(21 Authoritative Rule Files)"]

    Root -->|relative symlink| Hub
    Hub -->|relative symlink| J1["BootEntryManager/.agents"]
    Hub -->|relative symlink| J2["VolumeInventory/.agents"]
    Hub -->|relative symlink| J3["LCM_Inventory/.agents"]
    Hub -->|relative symlink| J4["LCM_Shared/.agents"]
    Hub -->|relative symlink| J5["BackgroundModifier/.agents"]
    Hub -->|relative symlink| J6["DiskAssignmentStatus/.agents"]
    Hub -->|relative symlink| J7["(All Other Governed Repos...)"]
    Hub -->|"Reads directly (.claude/rules link)"| H1["Claude Code (CLAUDE.md + hosts/Claude.md)"]
    Hub -->|"Reads directly"| H2["Gemini (GEMINI.md)"]
    Hub -->|"Reads directly (.agents)"| H3["Antigravity (AGENTS.md + hosts/Antigravity.md)"]
    Hub -->|"Reads directly"| H4["VS Code & Cursor"]
```

---

## 2. Master LCM Rules Cross-Reference Table

The LCM rules are organized into three distinct tiers per `RULE-AUTH-004`:
1. **Process Governance Rules (`process/`)**: Workflow, lifecycle gates, reviews, analysis, and system control.
2. **Solution Quality & Documentation Invariants (`quality/`)**: Core invariants, baseline standards, formatting, and documentation.
3. **Language-Specific Standards & Presentation (`lang/`)**: Concrete syntax, language conventions, UI, and styling (overriding generic quality rules for their target extensions).

### 2.1 Process Governance Rules (`process/`)

| # | Rule File | Rule Identifiers | Category / Domain | Scope | Key Mandate & Invariants | Enforcing Tools / Quality Gates |
|:---:|:---|:---|:---|:---|:---|:---|
| **1** | [ProposalReviewFlowPolicy.md](file:///.agents/rules/ProposalReviewFlowPolicy.md) | `RULE-LCM-001`<br>`RULE-LCM-002`<br>`RULE-LCM-003`<br>`RULE-LCM-004`<br>`RULE-LCM-005`<br>`RULE-LCM-006`<br>`RULE-LCM-007`<br>`RULE-LCM-008`<br>`RULE-LCM-009`<br>`RULE-LCM-010`<br>`RULE-LCM-011`<br>`RULE-LCM-012`<br>`RULE-LCM-013`<br>`RULE-LCM-014`<br>`RULE-LCM-015`<br>`RULE-LCM-016`<br>`RULE-LCM-017`<br>`RULE-LCM-018`<br>`RULE-LCM-019`<br>`RULE-LCM-020`<br>`RULE-LCM-021`<br>`RULE-LCM-022`<br>`RULE-LCM-023`<br>`RULE-LCM-024`<br>`RULE-LCM-025`<br>`RULE-LCM-026`<br>`RULE-LCM-027`<br>`RULE-LCM-030`<br>`RULE-LCM-031`<br>`RULE-LCM-032`<br>`RULE-LCM-033`<br>`RULE-LCM-034`<br>`RULE-LCM-035`<br>`RULE-LCM-036`<br>`RULE-LCM-037`<br>`RULE-LCM-038` | **Proposal & Review Flow** | Workspace-wide & Child Repos | • Proposal-first intent (`suggested` state).<br>• CDR formally accepts `Specification.md`; plans and walkthroughs are supplementary.<br>• Batch operations (`do`, `delete`, `defer`).<br>• Review granularity (`coarse` vs `tight`).<br>• Beyond Compare 5 visual review gate.<br>• Dual-commit & push synchronization.<br>• Pause / resume mode controls.<br>• **RULE-LCM-007**: Dual-State Proposal Lifecycle & CM Plan Archive.<br>• **RULE-LCM-008**: Lightweight Bug Reporting.<br>• **RULE-LCM-010**: Mandatory Self-Discovered Bug Registration (item 4: version alignments are exempt, `RULE-REV-007` item 4).<br>• **RULE-LCM-009 / 011 / 012**: Scope & Version-Explicit naming, standalone specifications & Silent YAML Synthesis Invariant.<br>• **RULE-LCM-013**: Pre-push Gemini & Knowledge Base sync; publish is not push: readiness check of every published repository (item 4, CRP-406).<br>• **RULE-LCM-014**: Specification acceptance at the planning gate and anti-auto-proceed invariant.<br>• **RULE-LCM-015**: Strict `BUG:`/`CRP:` Intake Gate (mandatory `OPEN`).<br>• **RULE-LCM-016**: Directional `PROCEED ALL` & `PROCEED <ID>` triggers.<br>• **RULE-LCM-017**: Autonomous exception boundary & 2-attempt loop breaker.<br>• **RULE-LCM-018**: Credit exhaustion & batch granularity guard.<br>• **RULE-LCM-019**: Active App Context Inheritance (`Workon: A#`), multi-App problem gating & automated tripartite synthesis on `COMPLETE`.<br>• **RULE-LCM-020**: Proposal Bundle Directory Architecture & Git Object Dual Lifecycle.<br>• **RULE-LCM-021**: Tool & Macro Synchronization Invariant (Synchronous macro maintenance & Antigravity IDE bare-word standard).<br>• **RULE-LCM-022**: Atomic Edit Consolidation & Editor Review Safety Invariant.<br>• **RULE-LCM-023**: Minimal Tests Single-Cycle Execution Switch & State Reflection Invariant.<br>• **RULE-LCM-024**: Mandatory Pre-Handoff Verification & Zero-Assumption Testing Invariant.<br>• **RULE-LCM-025**: Temporary Specification Absorption and Semantic-Delta Restart.<br>• **RULE-LCM-026**: Explicit Control-Hub Target and Cohort Action Invariant (including Control Hub action parity).<br>• **RULE-LCM-027**: Strict Proposal Scope Boundary & Anti-Scope-Creep Invariant.<br>• **RULE-LCM-028**: Question Response & Anti-Overreaction Invariant.<br>• **RULE-LCM-029**: Boundary Ambiguity & Alternatives Invariant.<br>• **RULE-LCM-030**: Session Quiescence & GoodNight / GoodMorning Protocol Invariant (incl. session state schema and AI-run day routines, CRP-350).<br>• **RULE-LCM-031**: Context Absorption, Reverse-Ticket Invariant & Guaranteed Learned-Advice Retirement.<br>• **RULE-LCM-032**: Fix Completeness, Defect-Driven Rule Reconciliation & Operator Disclosure Invariant.<br>• **RULE-LCM-033**: Diagnostic Triage Protocol & Architecture Mismatch Escalation Invariant.<br>• **RULE-LCM-034**: LCM Inventory Centralization for Governed Proposals Invariant.<br>• RULE-LCM-010 (CRP-522): an AI-authored item needs a stated reason; completion commits records of other repositories.<br>• **RULE-LCM-036**: operator live tests offered as choices in the chat (CRP-527).<br>• **RULE-LCM-037**: review tables and rows are shown with the item states (CRP-529).<br>• **RULE-LCM-038**: one name per action, no aliases (CRP-531). | • `ProposalManager.psm1`<br>• `Get-OpenProposals.ps1`<br>• `Get-ReposUnderReview.ps1`<br>• `Invoke-ProposalAction.ps1` |
| **2** | [ReviewCommitGovernancePolicy.md](file:///.agents/rules/ReviewCommitGovernancePolicy.md) | `RULE-REV-001`<br>`RULE-REV-002`<br>`RULE-REV-003`<br>`RULE-REV-004`<br>`RULE-REV-005`<br>`RULE-REV-006`<br>`RULE-REV-007`<br>`RULE-REV-008`<br>`RULE-REV-009`<br>`RULE-REV-010`<br>`RULE-REV-011`<br>`RULE-REV-012`<br>`RULE-REV-013`<br>`RULE-REV-014`<br>`RULE-REV-015`<br>`RULE-REV-016` | **Commit Gating & RR** | Governed Repos & Root | • Disk is the only source of truth; Git is advisory and never a gate; hooks always run in full and report (`RULE-REV-015`, CRP-445).<br>• Mandatory review-gated review-acceptance commits (`completed`).<br>• Checkpoint commits (GoodNight, push bookkeeping, administrative data): disk state only, no review statement, no lifecycle or version change, `LCM_COMMIT_KIND=checkpoint` (`RULE-REV-001` item 7, CRP-406).<br>• AR visual review with 2 authorized bypass exceptions (operator `IMMEDIATELY`/`FORCE` directive, or critical loop-preventing bug with max 2 attempts).<br>• Readiness quality gate pass requirement.<br>• Immediate halt on rejected/deferred states.<br>• Universal audit receipts in `LCM_Inventory/data/reviews/`.<br>• **RULE-REV-006**: Mandatory Review Stop & Lifecycle Step Invariant.<br>• **RULE-REV-007**: Mandatory Automatic Semantic Version Increment per Change Invariant: LCM method version `M.m` for all LCM core components, patch digit per component, raised on the review-acceptance commit for changed components only (never on checkpoint commits), reset by a release (CRP-405; item 4: version alignment corrections never need a CRP or BUG).<br>• **RULE-REV-008**: Single-session BCompare review with target-local and time-aligned link-authority commit identities; stale target-history rule snapshots are prohibited when a contemporaneous authority snapshot exists; every workspace link is a relative directory symlink so a mounted baseline resolves it inside the image (BUG-407).<br>• **RULE-REV-009**: Operator disclosure and same-change-set closure for newly discovered review governance.<br>• **RULE-REV-010**: Zero-Assumption Pre-Review Gate Verification Invariant.<br>• **RULE-REV-011**: ADMINMODE Rule-Change Authorization Invariant.<br>• **RULE-REV-012**: Review Tool Window Non-Interference, Title Neutrality, Baseline Currency, Operator Pin & Baseline Re-Creation Prohibition Invariant (CRP-397: pin via `bcr -Drive/-Image`, baselines side by side, tools never dismount).<br>• **RULE-REV-013**: Baseline Modification Detection & Interactive Dismount Choice Guardrail.<br>• **RULE-REV-014**: Prohibition of Ad-Hoc / Git-Based BCompare Invocations & Exclusivity of BCR Invariant. | • `Invoke-BeyondCompareReview.ps1`<br>• `Submit-ReviewResult.ps1`<br>• `RR.ps1`<br>• `Dismount-MacriumCurrentBaseline.ps1` |
| **3** | [MethodEfficiencyPolicy.md](file:///.agents/rules/MethodEfficiencyPolicy.md) | `RULE-EFF-001`<br>`RULE-EFF-002`<br>`RULE-EFF-003`<br>`RULE-EFF-004`<br>`RULE-EFF-005`<br>`RULE-EFF-006`<br>`RULE-EFF-007`<br>`RULE-EFF-008`<br>`RULE-EFF-009`<br>`RULE-EFF-010`<br>`RULE-EFF-011`<br>`RULE-ENV-003` | **Method Efficiency** | CM Ledgers & Evidence | • **RULE-ENV-003**: no speculative `..` paths; references inside the git root never contain its absolute path, code derives the root from its own location or `Git_Root`, exceptions documented in `Test-LcmGitRootPaths.py` (CRP-371).<br>• Bookkeeping (mechanical artifacts incl. SQL ledger projections, ledger consistency checks) never aborts a commit or push and is committed with every commit (`RULE-EFF-002`, BUG-349, BUG-395).<br>• Auto-acceptance of mechanical evidence (`inventory.json`, logs).<br>• Zero-test cascade invariant on telemetry.<br>• Quality gate short-circuiting on upstream failure.<br>• Zero negative-outcome execution invariant.<br>• **RULE-EFF-004**: DOIT Mode & Autonomous Execution Velocity Standard.<br>• **RULE-EFF-007**: Mandatory Search Dispatch Standard (Everything API / rg.exe).<br>• **RULE-EFF-008**: Canonical Tool Discovery Standard (tools.db).<br>• **RULE-EFF-011**: Language direction, Python default (CRP-527).<br>• **RULE-EFF-009**: Anti-Code-Reading & Direct Goal Execution Invariant.<br>• **RULE-ENV-003**: Zero Speculative Relative Pathing. | • `WorkspaceCM.psm1`<br>• `Invoke-WorkspaceAudit.ps1` |
| **4** | [ElevationPolicy.md](file:///.agents/rules/ElevationPolicy.md) | `RULE-ELEV-001`<br>`RULE-ELEV-002`<br>`RULE-ELEV-003`<br>`RULE-ELEV-004`<br>`RULE-ELEV-005`<br>`RULE-ELEV-006`<br>`RULE-ELEV-007` | **Security & Privileges** | Workspace-wide | • Least-privilege principle (User default).<br>• Elevation only for an eligible tool (`tools.admin` yes), a listed action and an admin user (CRP-427).<br>• Elevated runner delegation for admin tasks.<br>• Auto-detection of privileged commands (`bcdedit`, `DiskPart`, `fltmc`).<br>• Elevated console non-auto-close invariant.<br>• Automated privilege-aware execution & elevation interception.<br>• Caller admin dependency disclosure & anti-staleness invariant.<br>• Elevation on request, kept permissions per file version, agent activation; only the script being run is elevated (CRP-511). | • `Invoke-ElevatedTest.ps1`<br>• `Get-RepoCMState` |
| **5** | [RepositoryContextPolicy.md](file:///.agents/rules/RepositoryContextPolicy.md) | `RULE-CTX-001`<br>`RULE-CTX-002`<br>`RULE-CTX-003`<br>`RULE-CTX-004`<br>`RULE-CTX-005`<br>`RULE-CTX-006` | **Context Scoping** | Child Repositories | • Active repository scope resolution.<br>• Fast-tier repository context priming (`LCM_Inventory/data/inventory.json`).<br>• Zero redundant recursive scans.<br>• Global LCM triad awareness (`LCM_AI`, `LCM_Inventory`, `LCM_Shared`).<br>• **RULE-CTX-005**: Learned advice (binding accepted entries, guiding candidates).<br>• **RULE-CTX-006**: GoodMorning session start; `Invoke-LCM_GoodMorning.ps1` run by the operator or, on operator instruction, by an AI host (CRP-350). | • `Get-WorkspaceRoot`<br>• `WorkspaceCM.psm1` |
| **6** | [SubsystemGovernancePolicy.md](file:///.agents/rules/SubsystemGovernancePolicy.md) | `RULE-SUB-001`<br>`RULE-SUB-002`<br>`RULE-SUB-003`<br>`RULE-SUB-004`<br>`RULE-SUB-005`<br>`RULE-SUB-006`<br>`RULE-SUB-007`<br>`RULE-SUB-008` | **Subsystem Architecture** | Subsystem Repositories | • Disjunct domain classification & tripartite conformance.<br>• Own subsystem inventory engine, or the shared `LCM_Inventory` inventory (and no other).<br>• Host-side physical disk hardware serial matching.<br>• Safe Write 5-stage pipeline & JIT ephemeral authentication.<br>• Strict PC vs Subsystem log segregation.<br>• Subsystem Update-Gate & Breaking-Change CRP bundling.<br>• **RULE-SUB-007**: Central Registry Non-Mutation Invariant.<br>• **RULE-SUB-008**: LCM Inventory Exclusivity & Proposal Directory Invariant. | • Subsystem inventory tools<br>• Safe mutation runners<br>• `Invoke-HaUpdateGate.ps1` |
| **7** | [AnalysisGovernancePolicy.md](file:///.agents/rules/AnalysisGovernancePolicy.md) | `RULE-ANA-000`<br>`RULE-ANA-001`<br>`RULE-ANA-002`<br>`RULE-ANA-003`<br>`RULE-ANA-004`<br>`RULE-ANA-005`<br>`RULE-ANA-006`<br>`RULE-ANA-007`<br>`RULE-ANA-008`<br>`RULE-ANA-009` | **Analysis Governance** | Workspace-wide & AI Sessions | • Intent wake word gating (`ANALYZE` &rarr; `READ_ONLY_ANALYSIS`).<br>• Strict tool restrictions (no file edits/commits in analysis).<br>• 4-part output contract & provenance tags (`[VERIFIED]`, `[GAP]`, `[INFERRED]`).<br>• Search radius fencing (&le; 2 levels, max 3 matches).<br>• Governed implementation transition (`IMPLEMENT`).<br>• Circuit breaker protocol (`[ANALYSIS RESUMED]`).<br>• Real-time Control Hub state transparency. | • Quality gates<br>• `AnalysisGovernance.psm1`<br>• Control Hub |
| **8** | [GoalFirstDesignPolicy.md](file:///.agents/rules/GoalFirstDesignPolicy.md) | `RULE-GOAL-001`<br>`RULE-GOAL-002`<br>`RULE-GOAL-003`<br>`RULE-GOAL-004`<br>`RULE-GOAL-005` | **Goal-First Design** | Workspace-wide | • Gate 0 target-state contract.<br>• Default no-havoc Non-Goal for ordinary evident work; explicit contracts for structural scope.<br>• Discrepancy-led design refinement.<br>• Traceability from candidate work to target-state clauses.<br>• Preserves proposal, BCR, commit, and publication safeguards. | • Proposal bundles<br>• `ProposalManager.psm1`<br>• Governing policy set |
| **9** | [RuleAuthority.md](file:///.agents/rules/RuleAuthority.md) | `RULE-AUTH-001`<br>`RULE-AUTH-002`<br>`RULE-AUTH-003`<br>`RULE-AUTH-004` | **Governance Hierarchy** | Core Governance | • **RULE-AUTH-001**: Single physical source of truth at `LCM_AI\.agents\rules\`, exposed through root and child links without duplicate Git ownership; every `LCM_AI` dot-folder elsewhere is a link, never a copy (`.git`, `.github` exempt).<br>• **RULE-AUTH-002**: **Mandatory Rule Matrix Synchronization** — whenever rules are added/modified, update `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, and this cross-reference matrix.<br>• **RULE-AUTH-003**: Goal-First authority alignment prevents conflicting Gate 0 definitions.<br>• **RULE-AUTH-004**: Tri-Tier Governance Rule Architecture (`process/`, `quality/`, `lang/`). | • `Test-LCMRuleHealth.ps1`<br>• `Repair-LCMRules.ps1`<br>• Quality gates |
| **10** | [DecisionCascadeGovernancePolicy.md](file:///.agents/rules/DecisionCascadeGovernancePolicy.md) | `RULE-DEC-001`<br>`RULE-DEC-002`<br>`RULE-DEC-003`<br>`RULE-DEC-004`<br>`RULE-DEC-005` | **Decision Cascade & Docs** | Workspace-wide & Child Repos | • Multi-Stage System-1 Decision Cascade architecture (`RULE-DEC-001`).<br>• Sub-85% Low-Confidence Operator Triage Invariant (`RULE-DEC-002`).<br>• Standalone AR-A Documentation Completeness & Consistency Checkpoint (`RULE-DEC-003`).<br>• Automated AR-A bypass conditions for low-significance changes and minimal-tests cycles (`RULE-DEC-004`).<br>• Pre-Push Clean State & Relief Switch Reset Invariant (`RULE-DEC-005`). | • `Invoke-LcmDecisionGate.ps1`<br>• `Invoke-LCM_Push.ps1`<br>• AR-A |

---

### 2.2 Solution Quality & Documentation Invariants (`quality/`)

| # | Rule File | Rule Identifiers | Category / Domain | Scope | Key Mandate & Invariants | Enforcing Tools / Quality Gates |
|:---:|:---|:---|:---|:---|:---|:---|
| **11** | [InvariantRules.md](file:///.agents/rules/InvariantRules.md) | `INVARIANT-RULES` | **Core Formatting & Output** | Workspace-wide | • **Question Response Invariant**: Questions demand answers/discussion, never implicit code or git mutations.<br>• **Boundary Ambiguity Invariant**: Wherever boundaries are unstated, present alternatives and wait for confirmation.<br>• Determinism: identical input &rarr; identical output.<br>• Reproducibility and zero speculation.<br>• ASCII default (Unicode allowed in `.md` & PS comments).<br>• 2-space indentation, LF newlines (CRLF only for cmd/bat/reg/VBA), UTF-8 without BOM (subject to language deference).<br>• Zero-assumption testing and mandatory pre-handoff AST/syntax validation.<br>• **Comment Preservation Invariant**: Comments and documentation are first-class assets equivalent to executable code across all file formats; wholesale removal or stripping of comments is strictly prohibited.<br>• **RULE-INV-023 / 024**: open matters named in chat; self-contained Next step line (CRP-527). | • Git hooks<br>• AST syntax checkers<br>• Quality gates |
| **12** | [DocumentationStandardsPolicy.md](file:///.agents/rules/DocumentationStandardsPolicy.md) | `RULE-DOC-001`<br>`RULE-DOC-002`<br>`RULE-DOC-003`<br>`RULE-DOC-003.1`<br>`RULE-DOC-004`<br>`RULE-DOC-005`<br>`RULE-DOC-006`<br>`RULE-DOC-007`<br>`RULE-DOC-008`<br>`RULE-DOC-009`<br>`RULE-DOC-010`<br>`RULE-DOC-011`<br>`RULE-DOC-012`<br>`RULE-DOC-013` | **Documentation Standards** | All `*.md`, `docs/`, `install/` | • Mandatory tripartite core docs (`Architecture.md`, `Requirements.md`, `Implementation.md`).<br>• Audience separation (User View vs Technical Design vs Code Representation).<br>• DOX metadata header invariant across all docs; rule files carry `Content-Since` (rule text unchanged since, maintained by the drift check, CRP-412).<br>• Universal `install/Installation.md` 7-phase lifecycle runbook standard.<br>• **RULE-DOC-003.1**: Goal-First Proposal Contract Governance.<br>• **RULE-DOC-005**: LCM Major Version Alignment Invariant (`M.Y.Z`; release resets the patch digit, CRP-405).<br>• **RULE-DOC-006**: Major Release Retention Horizon Policy ($M-2$) & Evolution History Taxonomy.<br>• **RULE-DOC-007**: App-Centric Modular Tripartite Architecture (`App: #`), Constituent Manifest Tables & Contract Governance (The "Glue").<br>• **RULE-DOC-008**: Specification Preservation Invariant.<br>• **RULE-DOC-009**: Comment & Documentation Preservation Invariant (Zero Comment Destruction across all code, configurations, and JSON).<br>• **RULE-DOC-010**: Mandatory Modification Timestamp Update Invariant.<br>• **RULE-DOC-011**: Mandatory Implementation Choices, Rationale & Caveats Synchronization Invariant; (5) main documentation follows every commit, enforced at `COMPLETE` by `lcm_doc_check.py gate`, discrepancies located by `lcm_doc_check.py audit` (BUG-403); (6) App folders: the App's documents and requirement-to-test table follow its files (CRP-506); (7) closing section of every item, enforced by `lcm_closing.py` (BUG-513).<br>• **RULE-DOC-012**: Data Design Specification Standard (`DataDesign-<Domain>.md` for structured databases and dual-state schemas).<br>• **RULE-DOC-013**: Repository Version and LCM Baseline Reference (governed repositories outside the LCM core carry their own version, a new repository `1.0.0`; only the main docs reference `Version: 1.0.0 (LCM Baseline: 10.8.4)`). | • `LCM_QualityGates.psm1`<br>• `Test-LCMIncrementalGovernance.ps1`<br>• `Sync-LcmModuleVersions.ps1`<br>• `Flush-LcmLegacyLogs.ps1` |
| **13** | [LanguagePolicy.md](file:///.agents/rules/LanguagePolicy.md) | `LANGUAGE-POLICY`, `RULE-LANG-001` - `005` | **Localization & Naming** | Global Workspace | • English language invariant for code, comments, documentation, and commit messages.<br>• ASCII-only file and directory naming. | • `WorkspaceQualityGates.psm1`<br>• Code reviewers |
| **14** | [macro-definitions.md](file:///.agents/rules/macro-definitions.md) | `MACRO-DEFS` | **Operator Macros** | Interactive Shell | • Operator shorthand macros & Antigravity IDE bare-word standard (`ToolExplorer`, `ShowTools`, `tools`, `ar`, `bcr`, `COMPLETE`, `PUSH`).<br>• `@tsr` permanently retired; datetime format enforced by persistent rule. | • Governance CLI dispatcher |

---

### 2.3 Language-Specific Standards & Presentation (`lang/`)

| # | Rule File | Rule Identifiers | Category / Domain | Scope | Key Mandate & Invariants | Enforcing Tools / Quality Gates |
|:---:|:---|:---|:---|:---|:---|:---|
| **15** | [PowerShellStandardsPolicy.md](file:///.agents/rules/PowerShellStandardsPolicy.md) | `RULE-PS-001`<br>`RULE-PS-002`<br>`RULE-PS-003`<br>`RULE-PS-004`<br>`RULE-PS-005`<br>`RULE-PS-006`<br>`RULE-PS-007`<br>`RULE-PS-008`<br>`RULE-PS-009`<br>`RULE-PS-010`<br>`RULE-PS-011`<br>`RULE-PS-012`<br>`RULE-PS-013`<br>`RULE-PS-014`<br>`RULE-PS-015`<br>`RULE-PS-016`<br>`RULE-PS-017`<br>`RULE-PS-018`<br>`RULE-PS-019`<br>`RULE-PS-020`<br>`RULE-PS-021`<br>`RULE-PS-022`<br>`RULE-PS-023`<br>`RULE-PS-024`<br>`RULE-PS-025` | **PowerShell Standards** | All `*.ps1`, `*.psm1`, `*.psd1` | • Mandatory `@(...)` array wrapping under StrictMode.<br>• 100% Microsoft approved verb compliance (`Get-Verb`).<br>• Colon-safe variable interpolation (`$($var):`).<br>• Test suite elevation gating (`Test-IsAdmin`) & graceful skip.<br>• Header metadata & date maintenance.<br>• Structured logging & `-h` help handler.<br>• Interactive desktop dispatch routing.<br>• Prohibition of bare inline `(if ...)` and `Import-Module -Name`.<br>• Smart Inheritance of parameters.<br>• Variable string interpolation and colon boundaries (`RULE-PS-015`).<br>• Mandatory Pre-Handoff AST Syntax Gate & Zero-Assumption Testing Invariant (`RULE-PS-021`).<br>• Prohibition of POSIX/Bash Backslash Escaping (`RULE-PS-022`).<br>• Left-Side Null Equality Comparison Invariant (`RULE-PS-023`).<br>• Prohibition of Implicit Confirmation & SupportsShouldProcess (`RULE-PS-024`).<br>• Model-Atom-Controller (MAC) Modular Implementation Invariant (`RULE-PS-025`). | • `Assert-PesterV5Syntax`<br>• `.githooks/pre-push`<br>• `ProposalManager.Tests.ps1` |
| **16** | [PowerShellRules.md](file:///.agents/rules/PowerShellRules.md) | `POWERSHELL-RULES` | **Scripting Standards** | PowerShell code | • `Set-StrictMode -Version Latest`.<br>• `$ErrorActionPreference = 'Stop'`.<br>• Explicit parameter typing and CmdletBinding. | • Pester test suites<br>• Quality gates |
| **17** | [PythonRules.md](file:///.agents/rules/PythonRules.md) | `RULE-PY-001`<br>`RULE-PY-002`<br>`RULE-PY-003`<br>`RULE-PY-004`<br>`RULE-PY-005`<br>`RULE-PY-006`<br>`RULE-PY-007`<br>`RULE-PY-008`<br>`RULE-PY-009`<br>`RULE-PY-010` | **Python Standards** | All `*.py` | • No redundant f-strings (`F541`).<br>• Strict standard library / 3rd party import separation.<br>• Zero unused imports/variables (`F401`/`F841`).<br>• Windows UTF-8 stdout reconfiguration (`sys.stdout.reconfigure`).<br>• 4-space indentation standard (language deference). | • Ruff linter<br>• Subsystem test runners |
| **18** | [GoRules.md](file:///.agents/rules/GoRules.md) | `LCM-RULE-GO-001` | **Go Standards** | All `*.go` | • Mandatory standard file header block.<br>• Explicit error handling and control flow discipline.<br>• Resource discipline (`defer`).<br>• Memory, slice, and type invariants.<br>• Windows platform portability rules. | • `gofmt` / `golangci-lint`<br>• Quality gates |
| **19** | [CMDRules.md](file:///.agents/rules/CMDRules.md) | `CMD-RULES` | **Windows Batch** | `*.cmd`, `*.bat` | • Explicit echo control (`@echo off`).<br>• Error level verification (`if errorlevel 1`).<br>• ASCII-only batch character sets. | • Batch execution runners |
| **20** | [JsonRules.md](file:///.agents/rules/JsonRules.md) | `JSON-RULES` | **Data Serialization** | `*.json` | • UTF-8 without BOM encoding.<br>• 2-space indentation formatting.<br>• `$schema` schema validation references.<br>• Comment preservation invariant across all JSON processing. | • `ConvertTo-Json -Depth 5` |
| **21** | [DisplayStandardsPolicy.md](file:///.agents/rules/DisplayStandardsPolicy.md) | `RULE-DSP-001`<br>`RULE-DSP-002`<br>`RULE-DSP-003`<br>`RULE-DSP-004`<br>`RULE-DSP-005`<br>`RULE-DSP-006`<br>`RULE-DSP-007`<br>`RULE-DSP-008`<br>`RULE-DSP-009`<br>`RULE-DSP-010`<br>`RULE-DSP-011`<br>`RULE-DSP-012`<br>`RULE-DSP-013`<br>`RULE-DSP-014`<br>`RULE-DSP-015`<br>`RULE-DSP-016`<br>`RULE-DSP-017` | **UI & Display Standards** | All UI Displays, Dashboards & GUIs | • Canonical LCM Light Mode default palette & typography (`IBM Plex Mono/Sans`, `CM_CONTROL_HUB_IMPLEMENTATION_0.html`).<br>• Universal Light (default) / Dark mode toggle with `localStorage('lcm_theme')` persistence.<br>• Application Topbar, Control Row toolbar & Status Rail pipeline architecture.<br>• Lucide SVG vector iconography standard.<br>• Negation search tokenization (`!exclude`) & live match counters.<br>• Headless Print-to-PDF & CSS paged media standard (`RollingCalendar`).<br>• Desktop dialog UX (WPF/WinForms) & System Tray lifecycle (`NextBootTray`).<br>• Execution Ledger horizontal timeline & Bulk Cohort Action panel.<br>• Terminal console formatting & ANSI progress atoms.<br>• Interactive desktop dispatching via the DO gateway, IDE Canvas forward-compatibility, test window hygiene, and dynamic tool versioning.<br>• Display state invariant (`RULE-DSP-017`): ledger authority, time and source of the data on every display, read-after-write, live database data through the DO daemon. | • Subsystem inventory viewers<br>• HTML dashboard generators<br>• Native desktop GUI apps |

---

## 3. Child Repository Link Deployment Matrix

The following diagram visualizes the workspace links deployed across all governed child repositories: each repository's `.agents` folder is a relative directory symlink (`..\LCM_AI\.agents`) to the Canonical Hub, through which `.agents\rules` is reached:

```mermaid
flowchart LR
    classDef default font-size:8pt;
    classDef hub fill:#0f172a,stroke:#3b82f6,stroke-width:2.5px,color:#f8fafc,font-weight:bold,font-size:8pt;
    classDef repo fill:#1e293b,stroke:#10b981,stroke-width:1.5px,color:#f1f5f9,font-size:8pt;

    subgraph HUB_CLUSTER["🎯 Canonical Governance Hub"]
        HUB[".agents/rules<br/>(21 Authoritative Rule<br/>Specifications)"]:::hub
    end

    subgraph COL1["Governed Repositories (A - D)"]
        direction TB
        R01["BackgroundModifier/.agents/rules<br/>🟢 Active"]:::repo
        R02["BGMSAMVInv/.agents/rules  🟢 Active"]:::repo
        R03["BootEntryManager/.agents/rules  🟢<br/>Active"]:::repo
        R04["DiskAssignmentStatus/.agents/rules<br/>🟢 Active"]:::repo
    end

    subgraph COL2["Governed Repositories (G - M)"]
        direction TB
        R05["GetRecoveryVolume/.agents/rules  🟢<br/>Active"]:::repo
        R06["InstallFonts/.agents/rules  🟢<br/>Active"]:::repo
        R07["MacriumTemplateUpdater/.agents/<br/>rules  🟢 Active"]:::repo
        R08["MSG file conversion/.agents/rules<br/>🟢 Active"]:::repo
    end

    subgraph COL3["Governed Repositories (N - R)"]
        direction TB
        R09["NextBootTray/.agents/rules  🟢<br/>Active"]:::repo
        R10["OutlookVBAConversion/.agents/rules<br/>🟢 Active"]:::repo
        R12["ReEnableRadeonRx580/.agents/rules<br/>🟢 Active"]:::repo
    end

    subgraph COL4["Governed Repositories (S - W)"]
        direction TB
        R13["LCM_Shared/.agents/rules  🟢<br/>Active"]:::repo
        R14["TimeStamper/.agents/rules  🟢<br/>Active"]:::repo
        R15["VolumeInventory/.agents/rules  🟢<br/>Active"]:::repo
        R16["LCM_Inventory/.agents/rules<br/>🟢 Active"]:::repo
    end

    COL1 ===>|"relative symlink"| HUB
    COL2 ===>|"relative symlink"| HUB
    COL3 ===>|"relative symlink"| HUB
    COL4 ===>|"relative symlink"| HUB
```

---

## 4. Rule Precedence and Exception Hierarchy

1. **Safety & Review Invariant (`RULE-REV-001` / `RULE-LCM-004`)**:
   * Beyond Compare 5 visual review is strictly required before any review-acceptance commit by default; checkpoint commits (GoodNight, push bookkeeping) record the disk state only (`RULE-REV-001` item 7).
   * **Authorized Exceptions**:
     1. Operator explicitly instructs (`IMMEDIATELY`, `FORCE`) to bypass visual confirmation and proceed into implementation/commit.
     2. System detects a critical flow-impeding BUG causing an unavoidable recursion/loop, bounded strictly by the 2-attempt loop breaker.
     - Mandatory audit logging in the proposal bundle is required for both exceptions.
   * **Mechanical Data Exemption**: Purely mechanical CM evidence and telemetry in `LCM_Inventory` (`data/`, `logs/`, `scratch/`) are auto-accepted under `RULE-EFF-001`.
2. **Efficiency Invariant (`RULE-EFF-001` - `RULE-EFF-004`)**:
   * Mechanical telemetry, logs, and audit files are auto-accepted and never trigger test cascades or review pauses.
3. **Execution Integrity (`RULE-PS-001` - `RULE-PS-025`)**:
   * Strict mode array wrapping, Microsoft verb compliance, pipeline hygiene, and Pester v5 hyphenated syntax are non-negotiable quality gate invariants across all repositories.
4. **Governance Synchronization (`RULE-AUTH-001` - `RULE-AUTH-004`)**:
   * Single source of truth with mandatory synchronization of top-level `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, and this cross-reference matrix upon any rule modification.
5. **Multi-Host Adapter & Language Deference Standard (`RULE-AUTH-001`, `RULE-AUTH-004`)**:
   * Every AI host (Claude Code, Antigravity, Gemini, VS Code, Cursor) reads the one compact canonical rule set directly; host mechanics are confined to one binding file per host (`LCM_AI/.agents/hosts/<Host>.md`, keyed by rule ID); rationale is non-normative in `LCM_AI/docs/Rules/` (CRP-339; before: read-only host projections).
   * Concrete language policies (`lang/`) defer to language idioms and take precedence over generic solution quality defaults (`quality/`).
