# Rule Implementation: DecisionCascadeGovernancePolicy

Module: docs/Rule-Implementation/DecisionCascadeGovernancePolicy.md  
Purpose: Readable explanation of DecisionCascadeGovernancePolicy.  
Path: LCM_AI/docs/Rule-Implementation/DecisionCascadeGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Automated pre-evaluation and the documentation checkpoint before review and push.

Rule file: [DecisionCascadeGovernancePolicy.md](../../.agents/rules/DecisionCascadeGovernancePolicy.md) · History and examples: [docs/Rules/DecisionCascadeGovernancePolicy.md](../Rules/DecisionCascadeGovernancePolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-DEC-001`](../../.agents/rules/DecisionCascadeGovernancePolicy.md) | Cheap deterministic checks run first and there is always a fallback (inferred). | Evaluate through `Invoke-LcmDecisionGate.ps1` in stages 0, 1 and 2. | Tool: `Invoke-LcmDecisionGate.ps1`. |
| [`RULE-DEC-002`](../../.agents/rules/DecisionCascadeGovernancePolicy.md) | Model doubt is never hidden from the operator. | Below 0.85 confidence show the reasoning and offer accept, override or fallback. | Tool: `Invoke-LcmDecisionGate.ps1` (not verified). |
| [`RULE-DEC-003`](../../.agents/rules/DecisionCascadeGovernancePolicy.md) | Documentation is complete and consistent before the change is committed. | Check proposal documents, real test output, caveats and header dates before the visual review. | Discipline; the main-documentation part is checked at `COMPLETE` (RULE-DOC-011). |
| [`RULE-DEC-004`](../../.agents/rules/DecisionCascadeGovernancePolicy.md) | No friction over irrelevant documentation during mechanical or minimal-test work. | Skip or defer the documentation checkpoint in two named cases. | Discipline. |
| [`RULE-DEC-005`](../../.agents/rules/DecisionCascadeGovernancePolicy.md) | Nothing is published with temporary relief switches or test debt unnoticed. | At push offer requalification, audited circumvention, continue or cancel; then reset the switches. | Tools: `Invoke-LCM_Push.ps1`, `LcmPushRequalification.psm1`. |
