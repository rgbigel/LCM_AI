---
name: DecisionCascadeGovernancePolicy
description: Decision cascade, low-confidence triage, AR-A, push clean state.
globs: "*"
---
# File: DecisionCascadeGovernancePolicy.md

Module: DecisionCascadeGovernancePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/DecisionCascadeGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-DEC-001** [judgement] Automated evaluation runs through `Invoke-LcmDecisionGate.ps1`: Stage 0 deterministic pre-gate (YAML, scope, rule link integrity, elevation; hard violations exit 1), Stage 1 System-1 client `/v1/systemone` (<= 1500 ms, else Stage 2), Stage 2 deterministic gates (`Test-RepoReadiness.ps1` / `Test-GeneralReadiness.ps1`).
- **RULE-DEC-002** [judgement] Confidence < 0.85: never discard; show banner (ID, repo, LEV recommendation, confidence, `noul` reasoning); interactive choices [1] accept LEV, [2] operator override, [3] fall back to System-2.
- **RULE-DEC-003** [judgement] AR-A before AR-BC (BC5): tripartite proposal docs exist and match; `Walkthrough.md` has real test output; caveats/rationale (RULE-DOC-011); header timestamps current (RULE-DOC-010); rough edges -> semantic-delta restart (RULE-LCM-025).
- **RULE-DEC-004** [judgement] AR-A auto-bypass for low-significance mechanical changes (`[AR-A: BYPASSED] ...`) and minimal-testing cycles (`-MinimalTests` active, or `state: completed` with `test_scope: minimal`; `[AR-A: DEFERRED] ...`).
- **RULE-DEC-005** [enforced: push] At PUSH AR-A has zero bypass. With relief mode or minimal-test debt (`test_scope: minimal`, `quality_checks_deferred: true`), `Invoke-LCM_Push.ps1` offers [1] Force Requalification (visible numbered DAG with injected remediation steps), [2] Circumvent with audit receipt, [3] Continue, [4] Cancel. A successful push resets `review_granularity` -> `tight`, `flow_mode` -> `standard`, `always_proceed` -> false, `testing_mode` -> active, `minimal_tests` -> false.
