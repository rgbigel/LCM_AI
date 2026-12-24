# Rule Implementation: ProposalReviewFlowPolicy

Module: docs/Rule-Implementation/ProposalReviewFlowPolicy.md  
Purpose: Readable explanation of ProposalReviewFlowPolicy.  
Path: LCM_AI/docs/Rule-Implementation/ProposalReviewFlowPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Nothing changes without a registered proposal, a plan stop and a visual review; the operator stays in control.

Rule file: [ProposalReviewFlowPolicy.md](../../.agents/rules/ProposalReviewFlowPolicy.md) · History and examples: [docs/Rules/ProposalReviewFlowPolicy.md](../Rules/ProposalReviewFlowPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`STATE-TABLE`](../../.agents/rules/ProposalReviewFlowPolicy.md) | One flat lifecycle instead of several competing status fields (CRP-261). | The state table at the top of the rule file defines the allowed actions per state. | `lcm_lifecycle_tables.py`, `Assert-LcmLifecycleState`. |
| [`RULE-LCM-001`](../../.agents/rules/ProposalReviewFlowPolicy.md) | An idea or question does not turn into changes by itself. | Register it as `suggested`; structural items need Gate 0. | Tools: `Update-Proposal.ps1`, `Invoke-ProposalAction.ps1`. |
| [`RULE-LCM-002`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Nothing is completed without a matching review; cohorts move together or not at all. | Automatic BCR for the exact target; explicit targets; one open cohort. | `Invoke-ProposalAction.ps1`, `Submit-ReviewResult.ps1`. |
| [`RULE-LCM-003`](../../.agents/rules/ProposalReviewFlowPolicy.md) | The operator chooses how often to review, without duplicate windows. | `tight` per proposal (default) or `coarse` per batch. | Tool: `Invoke-ProposalAction.ps1` (`granularity`). |
| [`RULE-LCM-004`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Every governed change is seen by a person; pure data is not. | Visual review through BCR; data, logs and scratch are exempt. | Review commit gate. |
| [`RULE-LCM-005`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Code and configuration-management record never diverge. | Commit `LCM_Inventory` with the target; preflight the cohort before push. | `LCM_PushEligibility.psm1`. |
| [`RULE-LCM-006`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Emergency and speed switches exist but cannot stay on unnoticed. | `LCM OFF`, `Testing OFF`; push resets both. | Tool: `Invoke-LCM_Push.ps1`. |
| [`RULE-LCM-007`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Status is one value, so tools and people agree on it. | Flat states; `BUG`, `held`, `approved` are markers; flow switches modify velocity; archive plans. | `lcm_lifecycle_tables.py`. |
| [`RULE-LCM-008`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Defects are fixed fast but still reviewed. | `BUG` runs to Gate 2 without a plan stop; bypass only as listed and logged. | Review commit gate. |
| [`RULE-LCM-009`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Proposals are found and sorted by number and kind. | Bundle folder naming, documents and metadata. | `ProposalManager.psm1`. |
| [`RULE-LCM-010`](../../.agents/rules/ProposalReviewFlowPolicy.md) | No silent hotfixes; every found defect is traceable. | Register self-discovered bugs; version alignments are exempt. | Discipline. |
| [`RULE-LCM-011`](../../.agents/rules/ProposalReviewFlowPolicy.md) | The same traceability for bug reports. | Bug bundle naming and frontmatter fields. | `ProposalManager.psm1`. |
| [`RULE-LCM-012`](../../.agents/rules/ProposalReviewFlowPolicy.md) | No feature without a written, accepted specification. | Standalone specification with YAML block; missing blocks are synthesized. | `ProposalSpecificationState.psm1`. |
| [`RULE-LCM-013`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Published state is complete, checked and mirrored. | Publish only via `Invoke-LCM_Push.ps1`: rules export, readiness per repository. | `Invoke-LCM_Push.ps1` (runs general readiness). |
| [`RULE-LCM-014`](../../.agents/rules/ProposalReviewFlowPolicy.md) | The operator approves the plan before code changes (historical title: dual-gate, anti-auto-proceed). | Register, present, halt at Gate 1; Gate 2 mandatory. | `Assert-LcmProposalImplementationEligibility` (`ProposalManager.psm1`); the halt itself is discipline. |
| [`RULE-LCM-015`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Every request is classified the same way. | `CRP:` halts at Gate 1; `BUG:` runs to Gate 2; priority only orders. | `ProposalManager.psm1`. |
| [`RULE-LCM-016`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Each command word has exactly one effect. | Definitions of `Proceed`, `do`, `COMPLETE`, `PUSH`. | `Invoke-ProposalAction.ps1`, `Invoke-LCM_Push.ps1`. |
| [`RULE-LCM-017`](../../.agents/rules/ProposalReviewFlowPolicy.md) | No endless retry loops; a narrow self-repair exception. | Stop after two failed attempts and report. | Discipline. |
| [`RULE-LCM-018`](../../.agents/rules/ProposalReviewFlowPolicy.md) | A batch does not die half-done from exhausted credit or context. | Segment batches; each item ends stable. | Discipline. |
| [`RULE-LCM-019`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Work inside an App is attributed to it and ends up in its documentation. | `Workon:` sets the App; `COMPLETE` synthesizes the documents. | `ProposalManager.psm1`, `LcmAppCatalog.psm1`. |
| [`RULE-LCM-020`](../../.agents/rules/ProposalReviewFlowPolicy.md) | The working tree stays free of dead proposals while history stays readable. | Bundles until push, then purge and record commit; three retrieval modes. | No check known for the purge. |
| [`RULE-LCM-021`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Command words never point at obsolete tools. | Update macro definitions with every tool interface change. | Tool: `Sync-LcmCatalogMacros.ps1` for the `Show*` block; the rest is discipline. |
| [`RULE-LCM-022`](../../.agents/rules/ProposalReviewFlowPolicy.md) | The operator can review one clear diff per file. | One edit per file per turn; none over an unreviewed diff. | Discipline (Claude: host binding). |
| [`RULE-LCM-023`](../../.agents/rules/ProposalReviewFlowPolicy.md) | A fast cycle is possible but stays visibly marked. | `-MinimalTests` runs hygiene checks once and records `test_scope: minimal`. | `Test-RepoReadiness.ps1 -MinimalTests`; push requalification. |
| [`RULE-LCM-024`](../../.agents/rules/ProposalReviewFlowPolicy.md) | No readiness claim from looking at code. | Parse and test before `verified` or handoff. | Gates: preflight, general readiness 3 and 4. |
| [`RULE-LCM-025`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Specifications end up in the baseline docs; changes restart only the delta. | Reopen the same ID at `suggested`. | `Invoke-ProposalAction.ps1` (`reinstate`, `reopen`). |
| [`RULE-LCM-026`](../../.agents/rules/ProposalReviewFlowPolicy.md) | A button or command never acts on a guessed target. | Exactly one explicit target; cohort actions all-or-nothing; UI parity. | Control Hub and `Invoke-ProposalAction.ps1`. |
| [`RULE-LCM-027`](../../.agents/rules/ProposalReviewFlowPolicy.md) | No scope creep or incidental refactoring. | Change only what Gate 0 covers; propose neighbours separately. | Discipline; reviewed at Gate 2. |
| [`RULE-LCM-028`](../../.agents/rules/ProposalReviewFlowPolicy.md) | A question is not an order. | Answer only. | Discipline. |
| [`RULE-LCM-029`](../../.agents/rules/ProposalReviewFlowPolicy.md) | The assistant does not decide unclear boundaries itself. | Present alternatives and wait. | Discipline. |
| [`RULE-LCM-030`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Sessions hand over across days and hosts without losing or inventing state. | Continuity files, quiescence, GoodNight / GoodMorning schema and messages. | `Invoke-LCM_GoodNight.ps1`, `Invoke-LCM_GoodMorning.ps1`, `LcmSessionStateAtoms.psm1`. |
| [`RULE-LCM-031`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Absorbed remarks and advice are neither lost nor kept twice. | The CRP quotes and owns them; retire advice only when a guarantee exists. | `Absorb-LcmContextRemark.ps1`, `Link-LcmLearnedAdvice.ps1`. |
| [`RULE-LCM-032`](../../.agents/rules/ProposalReviewFlowPolicy.md) | "Fixed" means complete, including rules and interfaces. | Code checked, tests passed, rules synced, UI/CLI parity; disclose gaps. | Discipline. |
| [`RULE-LCM-033`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Transport and lifecycle errors are diagnosed, not guessed at. | Five-stage triage of RULE-EFF-010, stop after attempt 2. | Discipline. |
| [`RULE-LCM-034`](../../.agents/rules/ProposalReviewFlowPolicy.md) | Proposals about governed `LCM_*` repositories have one home. | Only in `LCM_Inventory`. | Gate: general readiness 7. |
