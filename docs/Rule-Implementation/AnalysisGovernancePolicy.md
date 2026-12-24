# Rule Implementation: AnalysisGovernancePolicy

Module: docs/Rule-Implementation/AnalysisGovernancePolicy.md  
Purpose: Readable explanation of AnalysisGovernancePolicy.  
Path: LCM_AI/docs/Rule-Implementation/AnalysisGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Separates read-only analysis from implementation, because speculative changes cause regressions and drift.

Rule file: [AnalysisGovernancePolicy.md](../../.agents/rules/AnalysisGovernancePolicy.md) · History and examples: [docs/Rules/AnalysisGovernancePolicy.md](../Rules/AnalysisGovernancePolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-ANA-000`](../../.agents/rules/AnalysisGovernancePolicy.md) | An analysis against the wrong rule baseline is worthless. | Check the active rule source first and record `Check 0: OK`, `not found` or `mismatch`; stop if not OK. | Discipline. |
| [`RULE-ANA-001`](../../.agents/rules/AnalysisGovernancePolicy.md) | No premature change while the problem is not yet understood. | `ANALYZE` locks read-only mode: model first, no edits, diffs or commit proposals. | `AnalysisGovernance.psm1`, `Invoke-ProposalAction.ps1` (actions `analyze` / `implement`). Hosts: own read-only mode. |
| [`RULE-ANA-002`](../../.agents/rules/AnalysisGovernancePolicy.md) | The reader can tell what was verified, inferred or unknown, and decides the next step. | Fixed four-part answer with provenance tags, ending in 2-3 options. | Discipline. |
| [`RULE-ANA-003`](../../.agents/rules/AnalysisGovernancePolicy.md) | Searches stay anchored to the component and do not flood the context. | At most 2 directory levels and 3 primary matches per query. | Discipline. |
| [`RULE-ANA-004`](../../.agents/rules/AnalysisGovernancePolicy.md) | Implementation follows the settled consensus, not a new idea (inferred). | Only `IMPLEMENT` or `do <ID>` starts changes, bound to the settled path and an accepted Gate 0 Contract. | `Invoke-ProposalAction.ps1`. |
| [`RULE-ANA-005`](../../.agents/rules/AnalysisGovernancePolicy.md) | A failed assumption is not papered over by guessing. | Halt, return to analysis, report the block with options. | `AnalysisGovernance.psm1` (circuit breaker state). |
| [`RULE-ANA-006`](../../.agents/rules/AnalysisGovernancePolicy.md) | The operator sees the current mode, facts and breaker state. | Keep the named state registers in the session state file. | `AnalysisGovernance.psm1`, DO daemon. |
| [`RULE-ANA-007`](../../.agents/rules/AnalysisGovernancePolicy.md) | Evidence needed for the next level is not regenerated or lost. | Retain analysis artifacts with provenance until disposal is requested. | Discipline. |
| [`RULE-ANA-008`](../../.agents/rules/AnalysisGovernancePolicy.md) | Operator-approved intent stays separate from machine findings. | Editable definitions, immutable runs, documented treatment of branches and parse limits. | No check known. |
| [`RULE-ANA-009`](../../.agents/rules/AnalysisGovernancePolicy.md) | Earlier findings stay reproducible. | Never overwrite a run; record provenance; clean superseded runs at a major release. | No check known. |
