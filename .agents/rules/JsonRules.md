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
Version: 11.0.0  
Content-Since: 10.8.4  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-JSON-001** (json-layout) [enforced: publish gate 7] 2-space indentation (e.g. `ConvertTo-Json -Depth 5`); encoding and line endings per RULE-INV-016 and RULE-INV-015.
- **RULE-JSON-002** (schema-declaration) [unchecked: optional] Data files should declare `$schema` when applicable.
- **RULE-JSON-003** (json-ascii-keys) [check: json-ascii-keys] ASCII keys/identifiers; UTF-8 string values allowed.
- **RULE-JSON-004** (ordered-serialization) [judgement] Key-ordered serialization (`[ordered]@{}`), RULE-INV-003.
- **RULE-JSON-005** (json-comment-keys) [judgement] `_comment`, `//`, `description`, `notes` survive every parse/serialize (RULE-INV-017).
- Syntax gate: `ConvertFrom-Json`.
