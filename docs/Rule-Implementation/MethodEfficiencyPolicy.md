# Rule Implementation: MethodEfficiencyPolicy

Module: docs/Rule-Implementation/MethodEfficiencyPolicy.md  
Purpose: Readable explanation of MethodEfficiencyPolicy.  
Path: LCM_AI/docs/Rule-Implementation/MethodEfficiencyPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Mechanical work never blocks, and effort is not wasted.

Rule file: [MethodEfficiencyPolicy.md](../../.agents/rules/MethodEfficiencyPolicy.md) · History and examples: [docs/Rules/MethodEfficiencyPolicy.md](../Rules/MethodEfficiencyPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-EFF-001`](../../.agents/rules/MethodEfficiencyPolicy.md) | Tool-made evidence needs no human review. | Listed artifacts are auto-accepted. | `LcmReviewCompletionAtoms.psm1`, review commit gate. |
| [`RULE-EFF-002`](../../.agents/rules/MethodEfficiencyPolicy.md) | Bookkeeping never aborts real work. | No tests for it; warn and correct; commit it always. | Review commit gate and push tools. |
| [`RULE-EFF-003`](../../.agents/rules/MethodEfficiencyPolicy.md) | Generated records stay trustworthy. | Only CM tools write them. | Discipline. |
| [`RULE-EFF-004`](../../.agents/rules/MethodEfficiencyPolicy.md) | `DOIT` runs without chat pauses but not past review. | Execute directly up to Gate 2. | Discipline. |
| [`RULE-EFF-005`](../../.agents/rules/MethodEfficiencyPolicy.md) | No pointless or doomed test runs. | Ordered gates, abort early, check prerequisites. | Readiness scripts. |
| [`RULE-EFF-006`](../../.agents/rules/MethodEfficiencyPolicy.md) | Placeholder. | Reserved. | - |
| [`RULE-EFF-007`](../../.agents/rules/MethodEfficiencyPolicy.md) | Fast search with one method. | `es.exe` for names; fallbacks as listed. | `Search-Everything.ps1`. |
| [`RULE-EFF-008`](../../.agents/rules/MethodEfficiencyPolicy.md) | Tools are found in the catalog, not by grepping. | Query `tools.db` first. | `Show-ToolIntents.ps1`. |
| [`RULE-EFF-009`](../../.agents/rules/MethodEfficiencyPolicy.md) | Every tool call serves a stated goal; sources are not read to learn usage. | Resolve commands via intents or catalog. | Discipline. |
| [`RULE-ENV-003`](../../.agents/rules/MethodEfficiencyPolicy.md) | Paths work after moving or mounting the tree. | No speculative `..`; no absolute git-root paths. | `Test-LcmGitRootPaths.py` (repository readiness gate 3). |
| [`RULE-EFF-010`](../../.agents/rules/MethodEfficiencyPolicy.md) | Failures are triaged before anything is retried. | Five stages, stop after attempt 2. | Discipline. |
