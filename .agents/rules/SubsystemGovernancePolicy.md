---
name: SubsystemGovernancePolicy
description: Subsystems, inventories, LCM_Inventory exclusivity.
globs: "*"
---
# File: SubsystemGovernancePolicy.md

Module: SubsystemGovernancePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/SubsystemGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.6  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-27 14:00:00

---
- **RULE-SUB-001** [unchecked: runtime state] A `subsystem` (classified in `data/inventory.json`) implements tripartite docs and `install/Installation.md` (not required where it shares an inventory per RULE-SUB-002 and is never installed as a bundle); root inventory tracks it at Git level only.
- **RULE-SUB-002** [unchecked: runtime state] Subsystems keep `data/subsystem_inventory.json` and `docs/SUBSYSTEM_DASHBOARD.md`, reconciled by `tools/Update-<Subsystem>Inventory.ps1`; telemetry runs are auto-accepted (RULE-EFF-001). Exception: a subsystem MAY share the inventory of `LCM_Inventory`, and of no other repository; it then keeps no own inventory, dashboard or update tool, and nothing of the shared inventory is copied or moved into it. Sharing: `General_Tools`.
- **RULE-SUB-003** [judgement] Physical disk operations target only disks validated by serial and model declared in the subsystem's `docs/Requirements.md`, run `Assert-DiskTargetSafety` (never Boot/System/PageFile), and need elevation plus explicit operator confirmation.
- **RULE-SUB-004** [judgement] Read-only auditor credentials in git-ignored `LCM_Inventory/secrets.json`; write access only via JIT ephemeral sessions held in RAM, never on disk or in logs; mutations via the 5-stage pipeline (snapshot -> BC visual payload gate -> atomic API dispatch -> tiered health polling -> rollback on failure).
- **RULE-SUB-005** [judgement] `cm_activity.log` gets macro milestones only; granular events in `<Subsystem>/logs/subsystem_activity.log` and `api_traffic.log`; regex-redact auth headers, tokens, passwords.
- **RULE-SUB-006** [judgement] Update engine extracts breaking changes and creates risk-ordered CRPs in `data/proposals/`; accepted CRPs form `data/bundles/BUNDLE-YYYYMMDD.json`; mandatory pre-update backup (abort on failure); execute under JIT auth with tiered polling and rollback.
- **RULE-SUB-007** [judgement] Subsystem internal registries (e.g. HA `.storage/`) are never mutated from outside; CM tools are read-only observers; corrections only by the operator in the subsystem UI.
- **RULE-SUB-008** [enforced: publish gate 7] Proposals about governed `LCM_*` repos live only in `LCM_Inventory`; no `Proposals/`, `DoT/`, `scratch/` in other `LCM_*` repos; governed list `LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Supervision_Inventory`; the subsystem `General_Tools` (formerly `LCM_Tools`, not part of LCM) is governed by these rules and keeps its proposals in the same ledger, with no `Proposals/`, `DoT/`, `scratch/` of its own; disjunct subsystems (e.g. `HaSSD06` with `HaSSD06_Inventory`, `SystemConfiguration`) may keep their own stores.
