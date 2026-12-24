# Rule Implementation: CMDRules

Module: docs/Rule-Implementation/CMDRules.md  
Purpose: Readable explanation of CMDRules.  
Path: LCM_AI/docs/Rule-Implementation/CMDRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Batch files that behave predictably.

Rule file: [CMDRules.md](../../.agents/rules/CMDRules.md) · History and examples: [docs/Rules/CMDRules.md](../Rules/CMDRules.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`echo-control`](../../.agents/rules/CMDRules.md) | Quiet, readable output (inferred). | `@echo off`. | Structural check by the assistant. |
| [`errorlevel-handling`](../../.agents/rules/CMDRules.md) | Failures are noticed. | Check `errorlevel`. | No check known. |
| [`ascii-default`](../../.agents/rules/CMDRules.md) | The console code page cannot corrupt the file (inferred). | ASCII only. | Structural check by the assistant. |
| [`newline-crlf`](../../.agents/rules/CMDRules.md) | `cmd.exe` mis-parses LF files. | CRLF. | `Repair-LcmLineEndings.py`. |
| [`indent-2, deterministic-output`](../../.agents/rules/CMDRules.md) | Consistency (inferred). | 2-space blocks; repeatable output. | No check known. |
