# Rule Implementation: GoRules

Module: docs/Rule-Implementation/GoRules.md  
Purpose: Readable explanation of GoRules.  
Path: LCM_AI/docs/Rule-Implementation/GoRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Go code with safe error, resource and path handling.

Rule file: [GoRules.md](../../.agents/rules/GoRules.md) · History and examples: [docs/Rules/GoRules.md](../Rules/GoRules.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`GO-1`](../../.agents/rules/GoRules.md) | Every file is identifiable. | Fixed header block with change log. | No check known. |
| [`GO-2.1`](../../.agents/rules/GoRules.md) | Failures are not swallowed. | Check and wrap errors; no panic. | `go vet` catches part. |
| [`GO-2.2`](../../.agents/rules/GoRules.md) | Resources are released when expected. | No `defer` in loops. | No check known. |
| [`GO-2.3`](../../.agents/rules/GoRules.md) | Avoids aliasing, `null` arrays and copied mutexes. | Index slices, `make`, pointer receivers. | `go vet` catches part. |
| [`GO-2.4`](../../.agents/rules/GoRules.md) | Correct paths and no shell injection. | `filepath.Join`, `exec.CommandContext`. | No check known. |
| [`GO-2.5`](../../.agents/rules/GoRules.md) | Standard Go layout over the 2-space default. | Tabs by `gofmt`. | `gofmt`. |
