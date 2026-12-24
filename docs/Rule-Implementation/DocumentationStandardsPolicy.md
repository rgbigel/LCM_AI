# Rule Implementation: DocumentationStandardsPolicy

Module: docs/Rule-Implementation/DocumentationStandardsPolicy.md  
Purpose: Readable explanation of DocumentationStandardsPolicy.  
Path: LCM_AI/docs/Rule-Implementation/DocumentationStandardsPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Every repository explains itself to the right reader, and the explanation keeps up with the code.

Rule file: [DocumentationStandardsPolicy.md](../../.agents/rules/DocumentationStandardsPolicy.md) · History and examples: [docs/Rules/DocumentationStandardsPolicy.md](../Rules/DocumentationStandardsPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-DOC-001`](../../.agents/rules/DocumentationStandardsPolicy.md) | Three readers: operator, designer, maintainer. | Architecture, Requirements and Implementation documents. | `Assert-TripartiteDocumentationCompliance` (repository readiness gate 2). |
| [`RULE-DOC-002`](../../.agents/rules/DocumentationStandardsPolicy.md) | No mixing of concept and code detail. | What in Requirements, how in Implementation, README as index. | No check known for content bleed. |
| [`RULE-DOC-003`](../../.agents/rules/DocumentationStandardsPolicy.md) | Documents and rules are identifiable; unchanged rule text is visible. | DOX header; rule frontmatter and `Content-Since`. | `lcm_rule_drift.py`; `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`RULE-DOC-003.1`](../../.agents/rules/DocumentationStandardsPolicy.md) | Proposals stay tied to their goal. | GoalFirstDesignPolicy governs contracts. | Discipline. |
| [`RULE-DOC-004`](../../.agents/rules/DocumentationStandardsPolicy.md) | A deployment can be repeated and undone. | `install/Installation.md` with seven phases. | `Test-DocumentationCompleteness.ps1`. |
| [`RULE-DOC-005`](../../.agents/rules/DocumentationStandardsPolicy.md) | Versions line up across the core. | Major, release and commit arithmetic; baseline references. | `Sync-LcmModuleVersions.ps1`, `Assert-LcmPackageVersion`. |
| [`RULE-DOC-006`](../../.agents/rules/DocumentationStandardsPolicy.md) | Old noise goes, evolution history stays. | Purge transient data older than M-2; never the history. | `Flush-LcmLegacyLogs.ps1` (named in the cross reference; not verified). |
| [`RULE-DOC-007`](../../.agents/rules/DocumentationStandardsPolicy.md) | Large repositories stay navigable. | Optional `App: #` slicing with manifests and contracts. | `LcmAppCatalog.psm1` and the split tools. |
| [`RULE-DOC-008`](../../.agents/rules/DocumentationStandardsPolicy.md) | Specifications are not silently condensed away. | Operator approval before replacing or removing sections. | Discipline. |
| [`RULE-DOC-009`](../../.agents/rules/DocumentationStandardsPolicy.md) | Comments are not destroyed by refactoring or tooling. | Zero comment destruction, JSON comment keys included. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`RULE-DOC-010`](../../.agents/rules/DocumentationStandardsPolicy.md) | A diff shows at once which document changed. | Exact timestamp on every change; one version step per cycle. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`RULE-DOC-011`](../../.agents/rules/DocumentationStandardsPolicy.md) | The reasons for a change survive it. | Rationale and caveats in headers; main documentation with every accepted code change. | `lcm_doc_check.py gate` at `COMPLETE`. |
| [`RULE-DOC-012`](../../.agents/rules/DocumentationStandardsPolicy.md) | Database design is specified as precisely as code. | `DataDesign` documents with full DDL and constraints. | No check known. |
| [`RULE-DOC-013`](../../.agents/rules/DocumentationStandardsPolicy.md) | Other repositories have their own version and only reference LCM. | Own `1.0.0` line; baseline in the main docs. | No check known. |
