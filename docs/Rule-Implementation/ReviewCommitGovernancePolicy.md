# Rule Implementation: ReviewCommitGovernancePolicy

Module: docs/Rule-Implementation/ReviewCommitGovernancePolicy.md  
Purpose: Readable explanation of ReviewCommitGovernancePolicy.  
Path: LCM_AI/docs/Rule-Implementation/ReviewCommitGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

A person has seen every accepted change; versions and review evidence follow from that.

Rule file: [ReviewCommitGovernancePolicy.md](../../.agents/rules/ReviewCommitGovernancePolicy.md) · History and examples: [docs/Rules/ReviewCommitGovernancePolicy.md](../Rules/ReviewCommitGovernancePolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-REV-001`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | No unreviewed change is declared accepted; a checkpoint commit only saves the disk state. | Review disposition before acceptance commits; two logged exceptions; checkpoints are free. | Review commit gate (`pre-commit` -> `Test-ReviewCommitGate.ps1`). |
| [`RULE-REV-002`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | Operator edits during review do not bypass quality. | Edited results must pass readiness. | `Test-RepoReadiness.ps1`. |
| [`RULE-REV-003`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | A rejection really stops the pipeline. | No acceptance commit or push without explicit force. | Review commit gate. |
| [`RULE-REV-004`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | General "allow everything" settings cannot override the review. | Review rules take precedence. | Discipline and host permission settings. |
| [`RULE-REV-005`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | Who reviewed what, and when, is provable. | Record each disposition in log, receipt and change request. | `Submit-ReviewResult.ps1`. |
| [`RULE-REV-006`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | The assistant does not continue past the review stop. | Launch BCR and end the turn; `Proceed` is one step. | Discipline. |
| [`RULE-REV-007`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | Versions say what changed and under which method version. | `M.m.p` arithmetic for LCM core components. | `Assert-LcmPackageVersion` (review commit gate, `Submit-ReviewResult.ps1`). |
| [`RULE-REV-008`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | One review window shows the true content, also inside a mounted image. | FollowSymLinks, relative symlinks, defined baseline choice. | Tools: BCR launchers, `lcm_junction_guard.py` (alarm in hooks). |
| [`RULE-REV-009`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | A review defect becomes durable policy, not tribal knowledge. | Tell the operator and update the policy in the same change set. | Discipline. |
| [`RULE-REV-010`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | The operator does not review code that does not even parse. | Parse and unit test before review. | Gates as in RULE-LCM-024. |
| [`RULE-REV-011`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | Only an authorized user changes rules. | `ADMINMODE` required; attempts audited. | `Assert-AdminModeForRuleChange` (`Submit-ReviewResult.ps1`). |
| [`RULE-REV-012`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | The operator's review windows and chosen baseline are never disturbed. | No window killing, no silent older image, pin honoured, refresh instead of relaunch. | `Invoke-MacriumDailyBcrBaseline.ps1`. |
| [`RULE-REV-013`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | Marks and changes inside a mounted baseline are not lost on dismount. | Check first; ask or fail closed. | `Dismount-MacriumCurrentBaseline.ps1`. |
| [`RULE-REV-014`](../../.agents/rules/ReviewCommitGovernancePolicy.md) | One comparison method, so reviews mean the same thing every time. | Only BCR; no ad-hoc or Git-based comparison. | Discipline and host permission settings. |
