# Rule Implementation: JsonRules

Module: docs/Rule-Implementation/JsonRules.md  
Purpose: Readable explanation of JsonRules.  
Path: LCM_AI/docs/Rule-Implementation/JsonRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

JSON that is stable to diff and keeps its comments.

Rule file: [JsonRules.md](../../.agents/rules/JsonRules.md) · History and examples: [docs/Rules/JsonRules.md](../Rules/JsonRules.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`utf8-without-bom, newline-lf, indent-2`](../../.agents/rules/JsonRules.md) | One format for all tools (inferred). | As named. | General readiness 2 (BOM); `Repair-LcmLineEndings.py`. |
| [`schema-declaration`](../../.agents/rules/JsonRules.md) | Data can be validated (inferred). | Declare `$schema` where applicable. | No check known. |
| [`ascii-default`](../../.agents/rules/JsonRules.md) | Safe keys (inferred). | ASCII keys, UTF-8 values allowed. | No check known. |
| [`deterministic-output`](../../.agents/rules/JsonRules.md) | Diffs show real changes only (inferred). | Ordered keys. | No check known. |
| [`comment-preservation`](../../.agents/rules/JsonRules.md) | Comment properties carry meaning. | Keep them through every rewrite. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
