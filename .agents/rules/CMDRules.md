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
Version: 10.8.2  
Content-Since: 10.8.2  
Status: Authoritative  
Date: 2026-12-20 15:45:06

---
- **echo-control** Start with `@echo off`.
- **errorlevel-handling** Check outcomes with `if errorlevel 1` or `%ERRORLEVEL%`.
- **ascii-default** ASCII only. **newline-crlf** CRLF line endings. **indent-2** 2-space indentation for blocks.
- **deterministic-output** Identical input -> identical output.
