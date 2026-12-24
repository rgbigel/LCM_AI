# Rule Implementation: RepositoryContextPolicy

Module: docs/Rule-Implementation/RepositoryContextPolicy.md  
Purpose: Readable explanation of RepositoryContextPolicy.  
Path: LCM_AI/docs/Rule-Implementation/RepositoryContextPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

The assistant works in the right repository with the right knowledge and without broad scans.

Rule file: [RepositoryContextPolicy.md](../../.agents/rules/RepositoryContextPolicy.md) · History and examples: [docs/Rules/RepositoryContextPolicy.md](../Rules/RepositoryContextPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-CTX-001`](../../.agents/rules/RepositoryContextPolicy.md) | Actions land in the repository the operator means (inferred). | Determine the target from the open file, the request, or the proposal context. | Discipline. |
| [`RULE-CTX-002`](../../.agents/rules/RepositoryContextPolicy.md) | Work starts informed about elevation, version, purpose and open proposals. | Read inventory, rules, README and open proposals of the repository. | Discipline. |
| [`RULE-CTX-003`](../../.agents/rules/RepositoryContextPolicy.md) | Saves time and context (historical title: zero redundant scan). | No workspace-wide recursive discovery inside a known repository. | Discipline. |
| [`RULE-CTX-004`](../../.agents/rules/RepositoryContextPolicy.md) | The roles of the three core repositories are never forgotten. | `LCM_AI` governs, `LCM_Inventory` manages configuration, `LCM_Shared` holds atoms. | Discipline. |
| [`RULE-CTX-005`](../../.agents/rules/RepositoryContextPolicy.md) | Lessons once learned stay binding across sessions and hosts. | Read the advice files at session start; record, order and retire advice as described. | Tools: `Save-AllSessionMemory.ps1`, `Invoke-LearnedAdviceReview.ps1`, `Link-LcmLearnedAdvice.ps1`. |
| [`RULE-CTX-006`](../../.agents/rules/RepositoryContextPolicy.md) | Every session resumes from the same state and changes nothing unasked. | GoodMorning only on operator instruction; read the continuity files, report attention items, wait. | Tool: `Invoke-LCM_GoodMorning.ps1`. |
