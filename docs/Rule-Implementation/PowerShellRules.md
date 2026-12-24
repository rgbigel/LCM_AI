# Rule Implementation: PowerShellRules

Module: docs/Rule-Implementation/PowerShellRules.md  
Purpose: Readable explanation of PowerShellRules.  
Path: LCM_AI/docs/Rule-Implementation/PowerShellRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Short form of the PowerShell standards, loaded with PowerShell files.

Rule file: [PowerShellRules.md](../../.agents/rules/PowerShellRules.md) · History and examples: [docs/Rules/PowerShellRules.md](../Rules/PowerShellRules.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`ps7-exclusive, intermediate-parity`](../../.agents/rules/PowerShellRules.md) | See RULE-PS-019. | One edition, inline code included. | See RULE-PS-019. |
| [`inline-single-quotes`](../../.agents/rules/PowerShellRules.md) | See RULE-PS-016. | Single-quoted inline code. | See RULE-PS-016. |
| [`colon-safe-interpolation`](../../.agents/rules/PowerShellRules.md) | See RULE-PS-003 and 015. | Delimit variables before colons. | Parser gates. |
| [`mandatory-ast-syntax-gate, zero-assumption-testing`](../../.agents/rules/PowerShellRules.md) | See RULE-PS-021. | Parse and test. | See RULE-PS-021. |
| [`ascii-default, utf8-without-bom, newline-lf, no-non-ascii-identifiers`](../../.agents/rules/PowerShellRules.md) | See InvariantRules. | Same file basics. | See InvariantRules. |
| [`no-backticks`](../../.agents/rules/PowerShellRules.md) | Backticks are fragile (inferred). | No backticks. | No check known. |
| [`no-posix-backslash-escapes, null-on-left-in-comparisons, no-implicit-confirmation`](../../.agents/rules/PowerShellRules.md) | See RULE-PS-022 to 024. | As there. | See there. |
| [`no-interpolated-calls`](../../.agents/rules/PowerShellRules.md) | Readable, predictable strings (inferred). | No method calls inside interpolated strings. | No check known. |
| [`assign-$_-first, no-hidden-state, deterministic-output`](../../.agents/rules/PowerShellRules.md) | See RULE-PS-006. | No hidden pipeline or variable state. | No check known. |
