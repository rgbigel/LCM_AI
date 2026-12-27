---
name: AnalysisGovernancePolicy
description: Analysis mode, provenance, search fencing, circuit breaker.
globs: "*"
---
# File: AnalysisGovernancePolicy.md

Module: AnalysisGovernancePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/AnalysisGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.7  
Content-Since: 10.8.7  
Status: Authoritative  
Date: 2026-12-27 14:00:00

---
- **RULE-ANA-000** [judgement] Step 0 before any analysis level: compare the active rule source with `LCM_AI/.agents/rules/`; every host reads it through relative symlinks (RULE-REV-008 (7), RULE-AUTH-001): verify link resolution and content integrity. Record exactly `Check 0: OK` / `not found` / `mismatch`; not OK halts downstream comparisons; artifacts record paths, linkage, counts, marker.
- **RULE-ANA-001** [judgement] `ANALYZE` locks `READ_ONLY_ANALYSIS`: no file modification tools, destructive shell or Git mutation; model first (entities, state, actions/transitions, constraints); no code diffs or commit proposals. Expected in `suggested` and at CDR / AR pauses.
- **RULE-ANA-002** [judgement] Analysis output contract: (1) structured model; (2) evidence with tags `[VERIFIED: <file#line>]`, `[INFERRED]`, `[GAP: <missing>]`; (3) settled facts / retired hypotheses; (4) end with 2-3 options (A/B/C) and pause.
- **RULE-ANA-003** [judgement] Search depth <= 2 levels from the target component root; at most 3 primary matches per query; never traverse unrelated sibling repos.
- **RULE-ANA-004** [judgement] Only `IMPLEMENT` (or `do <ID>`) moves to `GOVERNED_IMPLEMENTATION`, bound to the settled path and an accepted Gate 0 Contract; no implementation CRPs during analysis.
- **RULE-ANA-005** [judgement] Circuit breaker: missing API/symbol, inaccessible path/dependency, or need to invalidate a verified consensus -> HALT, drop to analysis, emit the `### [ANALYSIS RESUMED] - Implementation Block Encountered` block (Encountered Block, Impact, Options A/B/C); record the failed assumption as a discrepancy; no reactive patch.
- **RULE-ANA-006** [judgement] Registers in `LCM_Inventory/data/session_state/active_session.json` (mirrored in `.agents/ACTIVE_SESSION.md`) / Control Hub: `LCM_OperatingMode`, `LCM_ActiveGate`, `LCM_SearchRadius` (<= 2), `LCM_SettledFacts`, `LCM_OpenHypotheses`, `LCM_CircuitBreaker`.
- **RULE-ANA-007** [judgement] Analysis artifacts needed later are retained in the session workspace `files/` (not temp), kept until disposal is requested or follow-ups finish; regenerated artifacts state timestamp, scope, method; provide a compact visualization preserving source locations.
- **RULE-ANA-008** [judgement] Definitions (`CON-nnn-Lnn`, steps `-Smmm`) are operator-editable; runs (`-Rnnn`) immutable; public parameter gates traceable; purpose comments are semantic evidence; internal control flow is navigational; parse limitations recorded, syntax failures halt; `if`/`elseif`/`else` branch records with kind, index, extent; presence-only checks are safety nets; `try`/`trap`/`switch` deferred.
- **RULE-ANA-009** [check: analysis-runs] Runs in `LCM_Inventory/data/analysis/history/`, definitions in `.../definitions/`; full provenance minimum; never overwrite (next `Rnnn`); presentation artifacts regenerable; major release M cleans unreferenced evidence older than M-2.
