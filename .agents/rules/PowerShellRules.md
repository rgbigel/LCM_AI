---
name: PowerShellRules
description: Authoritative governance rule mirror for PowerShellRules
globs: "**/*.ps1, **/*.psm1, **/*.psd1"
paths: ["**/*.ps1", "**/*.psm1", "**/*.psd1"]
---
# File: PowerShellRules.md

Module: PowerShellRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/PowerShellRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.5  
Content-Since: 10.8.5  
Status: Authoritative  
Date: 2026-12-27 14:00:00

---
- **RULE-PSL-001** (no-interpolated-calls) [check: interpolated-call] No method calls inside interpolated strings.
- **RULE-PSL-002** (no-hidden-state) [judgement] No hidden pipeline or implicit variable use.
- Aliases of other rules: ps7-exclusive, intermediate-parity = RULE-PS-019; inline-single-quotes = RULE-PS-016; colon-safe-interpolation = RULE-PS-003/015; assign-$_-first = RULE-PS-006; mandatory-ast-syntax-gate, zero-assumption-testing = RULE-PS-021; no-posix-backslash-escapes = RULE-PS-022; null-on-left-in-comparisons = RULE-PS-023; no-implicit-confirmation = RULE-PS-024.
- File invariants apply: ascii-default, no-non-ascii-identifiers, utf8-without-bom, newline-lf, no-backticks (InvariantRules), deterministic-output (RULE-INV-003).
