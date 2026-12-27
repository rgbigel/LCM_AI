---
name: CMDRules
description: Authoritative rules for Windows Command Prompt (CMD/Batch) script generation and normalization.
globs: "**/*.cmd, **/*.bat"
paths: ["**/*.cmd", "**/*.bat"]
---
# File: CMDRules.md

Module: CMDRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/CMDRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.3  
Content-Since: 10.8.3  
Status: Authoritative  
Date: 2026-12-27 14:00:00

---
- **RULE-CMD-001** (echo-control) [check: cmd-echo-off] Start with `@echo off`.
- **RULE-CMD-002** (errorlevel-handling) [judgement] Check outcomes with `if errorlevel 1` or `%ERRORLEVEL%`.
- **RULE-CMD-003** (cmd-encoding-layout) [check: cmd-ascii] ASCII only; CRLF line endings (newline-crlf); 2-space indentation for blocks.
- Identical input -> identical output: RULE-INV-003.
