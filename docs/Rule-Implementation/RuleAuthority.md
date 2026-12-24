# Rule Implementation: RuleAuthority

Module: docs/Rule-Implementation/RuleAuthority.md  
Purpose: Readable explanation of RuleAuthority.  
Path: LCM_AI/docs/Rule-Implementation/RuleAuthority.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Keeps one rule text for every AI host and says what must move together when it changes.

Rule file: [RuleAuthority.md](../../.agents/rules/RuleAuthority.md) · History and examples: [docs/Rules/RuleAuthority.md](../Rules/RuleAuthority.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-AUTH-001`](../../.agents/rules/RuleAuthority.md) | No host works from its own, silently diverging copy of the rules (historical title: single source of truth, zero rule forking). | Rules exist once in `.agents/rules/`; host mechanics go into one binding file per host; host memory holds pointers only. | Gate: general readiness 1 (`.agents/rules` must be a link). Tool: `lcm_rule_drift.py`. |
| [`RULE-AUTH-002`](../../.agents/rules/RuleAuthority.md) | A rule change is visible everywhere it is indexed, so no entry point advertises an outdated rule. | Update `AGENTS.md`, the cross reference, host files, `Content-Since` and verify the links in the same change set. | No check known that the set is complete. `Test-LCMRuleHealth.ps1` checks link visibility on demand. |
| [`RULE-AUTH-003`](../../.agents/rules/RuleAuthority.md) | No second rule redefines the Gate 0 target state (historical title: Goal-First authority alignment). | Only GoalFirstDesignPolicy defines Gate 0 and traceability. | Discipline. |
| [`RULE-AUTH-004`](../../.agents/rules/RuleAuthority.md) | Saves context and gives clear precedence, with the same behaviour on every host. | Three tiers: process and quality always loaded, language rules loaded by path and winning over generic defaults. | Tool: `lcm_rule_drift.py` (cites the rule). Host loaders apply `paths:`. |
