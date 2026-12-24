# Rule Implementation: ElevationPolicy

Module: docs/Rule-Implementation/ElevationPolicy.md  
Purpose: Readable explanation of ElevationPolicy.  
Path: LCM_AI/docs/Rule-Implementation/ElevationPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Privileged tools run predictably: no hanging runners, no undeclared admin code.

Rule file: [ElevationPolicy.md](../../.agents/rules/ElevationPolicy.md) · History and examples: [docs/Rules/ElevationPolicy.md](../Rules/ElevationPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-ELEV-001`](../../.agents/rules/ElevationPolicy.md) | Whether a repository or tool needs administrator rights is known before running it. | Declare `Elevation:` in the repository `AGENTS.md`; tool level in `tools.db`. | Tools: `Export-LcmElevationPolicy.py` and the inventory audit. |
| [`RULE-ELEV-002`](../../.agents/rules/ElevationPolicy.md) | Automated runners never block on a UAC prompt. | Guard self-elevation and offer a no-elevation switch. | Discipline. |
| [`RULE-ELEV-003`](../../.agents/rules/ElevationPolicy.md) | Code and declaration do not drift apart. | Privileged commands require a declared `Elevation: Administrator`. | `Assert-RepoElevationConsistency` (`LCM_Shared/tools/QualityGates/RepoQualityGates.psm1`). |
| [`RULE-ELEV-004`](../../.agents/rules/ElevationPolicy.md) | Elevated tests produce evidence a gate can use. | Provide `tools/Invoke-ElevatedTest.ps1` writing results to a file. | `RepoQualityGates.psm1`. |
| [`RULE-ELEV-005`](../../.agents/rules/ElevationPolicy.md) | The operator can read the output of an elevated run before the window closes. | Keep elevated consoles open; show banner and completion notice. | DO daemon and the launching scripts. |
| [`RULE-ELEV-006`](../../.agents/rules/ElevationPolicy.md) | Admin tools never run silently without the rights they need. | Look up `tools.admin`; route admin tools through the DO gateway. | DO gateway `do.exe`, `LcmDoClient.psm1`. |
| [`RULE-ELEV-007`](../../.agents/rules/ElevationPolicy.md) | A caller's hidden admin dependency is visible and does not go stale. | Declare it in help and header; remove it when it ends. | Gate: general readiness 6. |
