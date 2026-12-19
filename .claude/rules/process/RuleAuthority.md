# File: RuleAuthority.md

Module: .claude/rules/process/RuleAuthority.md  
Purpose: Claude adapter projection of RuleAuthority (single source of truth, multi-host adapters, matrix sync, Goal-First alignment, tri-tier architecture).  
Path: LCM_AI/.claude/rules/process/RuleAuthority.md  
Source: .agents/rules/RuleAuthority.md v10.8.3 @ LCM_AI 2bebbaa + CRP-331 Batch 1-3 + BUG-407 + CRP-371 + CRP-412 (uncommitted)  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.8  
Content-Since: 10.8.6  
Status: Draft  
Date: 2026-12-19 20:30:54

---

- **RULE-AUTH-001** `LCM_AI\.agents\rules\` is the single authoritative rule source; no fork or conflicting local copy without an approved CR. Host adapters (Claude Code `.claude/`, Antigravity, Gemini, VS Code, Cursor) are sanctioned read-only projections if they: (1) cite an `LCM_AI` commit baseline, (2) keep 1:1 rule IDs, (3) confine host mechanics to explicit adapter annotations while canonical rules state the host-neutral intent, (4) are verified by host adapter drift checks (file inventories, baseline parity, rule code coverage; centralized automation in `LCM_Inventory/tools/Test-LCMRuleHealth.ps1` planned, currently adapter-specific checks), (5) follow the host-neutral session continuity of RULE-LCM-030 (`.agents/ACTIVE_SESSION.md`, `ACTIVE_CONTEXT.md`, `LEARNED_ADVICE.md`; host memory = pointers only). [Claude] Annotations are marked `[Claude]`; Claude's adapter-specific drift check: `LCM_Inventory/tools/lcm_rule_drift.py` (inventory and tier, hash table `translation/CANONICAL_HASHES.md`, Source version, rule ID coverage; `--update-hashes` after a canonical change), run by `Submit-ReviewResult.ps1` for LCM_AI commits touching rule files (CRP-400; the former scratch `Test-ClaudeAdapterDrift.ps1` was lost); condition 5 met since 2026-11-14 (F-52 A).
- **RULE-AUTH-002** A rule change or new rule MUST, in the same change set, update: `AGENTS.md` quick reference; `LCM_AI/docs/LCM-Rules-Cross-Reference.md`; registered host adapters (`CLAUDE.md`, `.claude/rules/`, `GEMINI.md`); and verify child link visibility (`.agents` relative symlinks, RULE-REV-008 (7)) with `LCM_Inventory/tools/Test-LCMRuleHealth.ps1`. [Claude] Claude does not edit `.agents/rules` on its own; when the operator sets a goal that includes a rule change (CRP/BUG), Claude edits the rules by instruction and updates the items above in the same change set (operator 2026-12-09). Unrequested findings go to `translation/FINDINGS.md`.
- **RULE-AUTH-003** Gate 0 Contract and traceability are defined only by GoalFirstDesignPolicy; no other rule may redefine a conflicting target state or bypass.
- **RULE-AUTH-004** Tri-tier rule architecture: `process/` (always active: RuleAuthority, GoalFirstDesignPolicy, ProposalReviewFlowPolicy, ReviewCommitGovernancePolicy, AnalysisGovernancePolicy, DecisionCascadeGovernancePolicy, RepositoryContextPolicy, ElevationPolicy, SubsystemGovernancePolicy, macro-definitions); `quality/` (always active: InvariantRules, LanguagePolicy, DocumentationStandardsPolicy, MethodEfficiencyPolicy); `lang/` (path-scoped; language rules take precedence over generic quality defaults: PowerShellStandardsPolicy/PowerShellRules, PythonRules, GoRules, CMDRules, JsonRules, DisplayStandardsPolicy). [Claude] Mirrored 1:1 by file name in `.claude/rules/{process,quality,lang}/`.
- `@RULEAUTH` activates and validates this policy. [Claude] No skill yet (COVERAGE).
