# Rule Implementation: SubsystemGovernancePolicy

Module: docs/Rule-Implementation/SubsystemGovernancePolicy.md  
Purpose: Readable explanation of SubsystemGovernancePolicy.  
Path: LCM_AI/docs/Rule-Implementation/SubsystemGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Autonomous domains (for example Home Assistant) keep their own parts without polluting the core inventory.

Rule file: [SubsystemGovernancePolicy.md](../../.agents/rules/SubsystemGovernancePolicy.md) · History and examples: [docs/Rules/SubsystemGovernancePolicy.md](../Rules/SubsystemGovernancePolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-SUB-001`](../../.agents/rules/SubsystemGovernancePolicy.md) | Subsystems are documented like any governed repository. | Tripartite documents and installation runbook (none where the inventory is shared and no bundle is installed). | Tool: `Test-DocumentationCompleteness.ps1`. |
| [`RULE-SUB-002`](../../.agents/rules/SubsystemGovernancePolicy.md) | Internal parts are tracked inside the subsystem. | Own inventory and dashboard, telemetry auto-accepted; or the shared inventory of `LCM_Inventory`. | Subsystem inventory tools. |
| [`RULE-SUB-003`](../../.agents/rules/SubsystemGovernancePolicy.md) | The wrong physical disk is never overwritten. | Validate serial and model, never system disks, elevation and confirmation. | The rule names `Assert-DiskTargetSafety`; no function of that name was found in `LCM_*` or `HaSSD06`. |
| [`RULE-SUB-004`](../../.agents/rules/SubsystemGovernancePolicy.md) | Write credentials never rest on disk; mutations can be rolled back. | Read-only auditor, just-in-time operator sessions, five-stage pipeline. | Subsystem tools; no central check known. |
| [`RULE-SUB-005`](../../.agents/rules/SubsystemGovernancePolicy.md) | The central log stays readable and free of secrets. | Milestones centrally, detail in the subsystem, redaction. | No check known. |
| [`RULE-SUB-006`](../../.agents/rules/SubsystemGovernancePolicy.md) | External updates do not break the system unreviewed. | Risk-ordered CRPs, bundles, mandatory backup, rollback. | Subsystem tools. |
| [`RULE-SUB-007`](../../.agents/rules/SubsystemGovernancePolicy.md) | The subsystem's internal registries are never corrupted from outside. | Observe only; the operator corrects in its UI. | Discipline; host tool access is read-only. |
| [`RULE-SUB-008`](../../.agents/rules/SubsystemGovernancePolicy.md) | Proposals, `DoT/` and `scratch/` are not duplicated across `LCM_*` repositories. | Only in `LCM_Inventory`; disjunct subsystems may keep their own. | Gate: general readiness 7. |
