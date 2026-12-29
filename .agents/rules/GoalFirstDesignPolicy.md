---
name: GoalFirstDesignPolicy
description: Target state, Gate 0 contract, traceability.
globs: "*"
---
# File: GoalFirstDesignPolicy.md

Module: GoalFirstDesignPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/GoalFirstDesignPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.5  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-GOAL-001** [judgement] Before structural change, architecture or implementation, the target state MUST be defined; a symptom MUST be traced to it before a correction is chosen.
- **RULE-GOAL-002** [judgement] Gate 0 Contract = Target State; Invariants and Exit Criteria; Explicit Non-Goals. Ordinary evidently scoped BUG/CRP: title or request supplies the target state, and the binding core invariant applies: "Cause no havoc: ask rather than invent or infer, and avoid unnecessary complexity." Explicit Non-Goals exclude work to prevent lateral scope expansion. The written Gate 0 Contract is triggered by context: `BUG` -> no Gate 0 pause (target inherent in the defect); `DOIT` -> target authorized by `do`, run continuously to AR-BC (never through it); `CRP` in standard flow -> written contract only for structural, cross-cutting, materially ambiguous or scope-expanding work whose target is not evident; if missing, pause at the planning boundary until accepted.
- **RULE-GOAL-003** [judgement] Doc gaps, rule tensions, lifecycle inconsistencies and failed assumptions MUST be recorded as discrepancies (cause, owner, next design cycle), never patched speculatively.
- **RULE-GOAL-004** [judgement] Every design step, change, verification and review disposition MUST name the Gate 0 clause it serves; untraceable work leaves scope or enters via a revised contract.
- **RULE-GOAL-005** [judgement] Goal-First never bypasses proposal intake, lifecycle controls, verification, AR BCR, commit review or publication safeguards.
- Design cycle: (1) establish/revise Gate 0; (2) identify discrepancy; (3) smallest traceable candidate; (4) implement and verify only the accepted candidate; (5) record exit-criteria result or start next cycle.
