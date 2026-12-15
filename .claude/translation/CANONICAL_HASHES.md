# File: CANONICAL_HASHES.md

Module: .claude/translation/CANONICAL_HASHES.md  
Purpose: SHA-256 (first 16 hex) of every canonical rule file at the last Claude convergence; lets the next convergence detect changed files even when the canonical rules are not committed.  
Path: LCM_AI/.claude/translation/CANONICAL_HASHES.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.6  
Status: Draft  
Date: 2026-12-15 17:42:58

---

Baseline: LCM_AI 2bebbaa + CRP-331 Batch 1-3 (uncommitted working tree); content identical to LCM_AI e258f1c (WIP commit 2026-11-15).

- 2026-12-09 17:58:12: MethodEfficiencyPolicy.md (10.2.3, RULE-EFF-002 administrative data committed with every commit) re-hashed (BUG-395, operator 2026-12-09); adapter line updated in the same change set.
- 2026-11-20 16:19:09: RepositoryContextPolicy.md (10.3.2, RULE-CTX-005 item 7 no review gate, item 9 reflection and contradictions) re-hashed (BUG-383, operator 2026-11-20); adapter line updated in the same change set.
- 2026-11-19 16:52:29: 18 canonical files re-hashed: DOX header Markdown line breaks added (formatting only, operator Gate 2 review 2026-11-19); adapters fixed the same way, no re-mapping
- 2026-11-19 12:01:29: PythonRules.md (10.2.1, RULE-PY-010 interpreter registry) re-hashed (CRP-366, operator option B 2026-11-19); adapter line added in the same change set.
- 2026-11-19 11:45:45: all 21 canonical files re-hashed after the one-time CRLF -> LF conversion (BUG-365, operator 2026-11-19); content changes only in InvariantRules.md (10.3.1, newline-crlf -> newline-lf), JsonRules.md (10.2.1), PowerShellRules.md (10.2.2) and ProposalReviewFlowPolicy.md (10.3.5, MinimalTests wording); adapter lines updated in the same change set.
- 2026-11-18 22:29:49: ProposalReviewFlowPolicy.md (10.3.4, RULE-LCM-009 / RULE-LCM-011 bundle folders <nnn>_<Kind>-<Slug>) re-hashed (CRP-359 revision 3, operator 2026-11-18); adapter lines updated.
- 2026-11-18 16:11:02: ProposalReviewFlowPolicy.md (10.3.3, RULE-LCM-009 / RULE-LCM-011 bundle file names carry the item ID) re-hashed (CRP-359, operator 2026-11-18); adapter line updated.
- 2026-11-18 16:02:48: ProposalReviewFlowPolicy.md (10.3.3, RULE-LCM-002 implied cohort, RULE-LCM-016 multi-repository COMPLETE), ReviewCommitGovernancePolicy.md (10.3.2, RULE-REV-012 window ownership / Full Refresh) and macro-definitions.md (10.3.2, BCR / COMPLETE) re-hashed (CRP-346 revision, operator 2026-11-18); adapter lines updated.
- 2026-11-17 15:40:19: ProposalReviewFlowPolicy.md (10.3.2, RULE-LCM-030 (1) cross-host adapter changes, (5) session state schema, (6) AI-run day routines), RepositoryContextPolicy.md (10.3.1, RULE-CTX-006) and macro-definitions.md (10.3.1, GoodMorning / GoodNight) re-hashed (CRP-350, operator 2026-11-17); adapter lines updated.
- 2026-11-17 15:05:31: MethodEfficiencyPolicy.md (10.2.2, RULE-EFF-001 SQL projections, RULE-EFF-002 bookkeeping never aborts) re-hashed (BUG-349, operator 2026-11-17); adapter line updated.
- 2026-11-17 12:27:04: ReviewCommitGovernancePolicy.md (10.3.1, RULE-REV-007 item 4) and ProposalReviewFlowPolicy.md (10.3.1, RULE-LCM-010 item 4) re-hashed after the BUG-342 version-alignment exemption (operator 2026-11-17); adapter lines updated in the same change set.
- 2026-11-16 15:45:57: DecisionCascadeGovernancePolicy.md re-hashed after LF -> CRLF conversion (CRP-332); content unchanged, adapter needs no re-mapping.

| File | SHA-256 (16) |
|:---|:---|
| AnalysisGovernancePolicy.md | 8906378F7BCEEDF5 |
| CMDRules.md | CB1D400510BA8424 |
| DecisionCascadeGovernancePolicy.md | 854C6367D66C9BA7 |
| DisplayStandardsPolicy.md | 197347B5B3348CE0 |
| DocumentationStandardsPolicy.md | 744EF0517A571481 |
| ElevationPolicy.md | 7259B6E4B7C3596C |
| GoalFirstDesignPolicy.md | 01A3122D94E28F34 |
| GoRules.md | CBFCA44FBAA4586E |
| InvariantRules.md | 42966E929695E117 |
| JsonRules.md | B482EE3D0369CBCC |
| LanguagePolicy.md | 0C16A1EF3E42997E |
| macro-definitions.md | E5575404601D0B34 |
| MethodEfficiencyPolicy.md | D830FE394958A4E8 |
| PowerShellRules.md | 18C2A8984B1636D3 |
| PowerShellStandardsPolicy.md | 4A53B2F0E9395F4B |
| ProposalReviewFlowPolicy.md | 0689631AB01811FF |
| PythonRules.md | DE8ECBE5BB8977B0 |
| RepositoryContextPolicy.md | 7BC58F67C5A8AC19 |
| ReviewCommitGovernancePolicy.md | BBF1006F1B4BC01D |
| RuleAuthority.md | 8DFB371F9348C4E0 |
| SubsystemGovernancePolicy.md | 1CD20B1BBA647336 |
