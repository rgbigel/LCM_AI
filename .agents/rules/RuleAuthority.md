---
name: RuleAuthority
description: Single rule source, host bindings, rule changes, tiers.
globs: "*"
---
# File: RuleAuthority.md

Module: RuleAuthority  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/RuleAuthority.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.6  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-27 14:00:00

---
- **RULE-AUTH-001** [judgement] `LCM_AI\.agents\rules\` is the single rule text for every AI host; no fork, copy or projection without an approved CR. Hosts read it directly (Claude Code via the relative symlink `.claude/rules`, the others via `.agents`); host mechanics live only in one binding file per host, `LCM_AI/.agents/hosts/<Host>.md` (keyed by rule ID, never loaded as rules by another host); rationale is non-normative in `LCM_AI/docs/Rules/`. Every host follows the session continuity of RULE-LCM-030; host memory holds pointers only. Every dot-folder of `LCM_AI` that appears in another repository or at the workspace root is a link to it (RULE-REV-008 (7)), never a copy; `.git` and `.github` belong to their own repository and are exempt.
- **RULE-AUTH-002** [judgement] A rule change or new rule MUST, in the same change set, update: `AGENTS.md` quick reference; `LCM_AI/docs/LCM-Rules-Cross-Reference.md`; the host binding files (`.agents/hosts/<Host>.md`) and host entry points (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`) where they name the rule; `Content-Since` of the changed file (`lcm_rule_drift.py --update-hashes`); and verify link visibility (`.agents` and `.claude/rules` relative symlinks, RULE-REV-008 (7)) with `LCM_Inventory/tools/Test-LCMRuleHealth.ps1`.
- **RULE-AUTH-003** [judgement] Gate 0 Contract and traceability are defined only by GoalFirstDesignPolicy; no other rule may redefine a conflicting target state or bypass.
- **RULE-AUTH-004** [enforced: lcm_rule_drift.py] Tri-tier rule architecture (logical tiers in the one folder `.agents/rules/`): process (always active: RuleAuthority, GoalFirstDesignPolicy, ProposalReviewFlowPolicy, ReviewCommitGovernancePolicy, AnalysisGovernancePolicy, DecisionCascadeGovernancePolicy, RepositoryContextPolicy, ElevationPolicy, SubsystemGovernancePolicy, macro-definitions); quality (always active: InvariantRules, LanguagePolicy, DocumentationStandardsPolicy, MethodEfficiencyPolicy); lang (path-scoped; language rules take precedence over generic quality defaults: PowerShellStandardsPolicy/PowerShellRules, PythonRules, GoRules, CMDRules, JsonRules, DisplayStandardsPolicy). Frontmatter: always active = `globs: "*"`, no `paths:`; path-scoped = the same workspace-relative `**/` patterns in `globs:` and `paths:` (no drive, absolute or repository prefix).
- `@RULEAUTH` activates and validates this policy.
