---
name: JsonRules
description: Authoritative rules for JSON data serialization, schemas, encoding, and formatting.
globs: "**/*.json"
paths: ["**/*.json"]
---
# File: JsonRules.md

Module: JsonRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/JsonRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.3  
Content-Since: 10.8.3  
Status: Authoritative  
Date: 2026-12-20 15:45:06

---
- **utf8-without-bom**, **newline-lf**, **indent-2** (2-space, e.g. `ConvertTo-Json -Depth 5`).
- **schema-declaration** Data files should declare `$schema` when applicable.
- **ascii-default** ASCII keys/identifiers; UTF-8 string values allowed.
- **deterministic-output** Key-ordered serialization (`[ordered]@{}`).
- **comment-preservation** `_comment`, `//`, `description`, `notes` survive every parse/serialize.
- Syntax gate: `ConvertFrom-Json`.
