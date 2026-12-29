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
Version: 11.0.0  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-PSL-001** (no-interpolated-calls) [check: interpolated-call] No method calls inside interpolated strings.
- **RULE-PSL-002** (no-hidden-state) [judgement] No hidden pipeline or implicit variable use.
