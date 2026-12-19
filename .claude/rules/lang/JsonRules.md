---
paths:
  - "**/*.json"
---
# File: JsonRules.md

Module: .claude/rules/lang/JsonRules.md  
Purpose: Claude adapter projection of JSON-RULES (serialization, schema, encoding, formatting).  
Path: LCM_AI/.claude/rules/lang/JsonRules.md  
Source: .agents/rules/JsonRules.md v10.8.2 @ LCM_AI 2bebbaa + CRP-331 Batch 1-3 + BUG-365 + CRP-412 (uncommitted)  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.6  
Content-Since: 10.6.5  
Status: Draft  
Date: 2026-12-19 20:30:54

---

- **utf8-without-bom**, **newline-lf**, **indent-2** (2-space, e.g. `ConvertTo-Json -Depth 5`).
- **schema-declaration** Data files should declare `$schema` when applicable.
- **ascii-default** ASCII keys/identifiers; UTF-8 string values allowed.
- **deterministic-output** Key-ordered serialization (`[ordered]@{}`).
- **comment-preservation** `_comment`, `//`, `description`, `notes` survive every parse/serialize.
- Syntax gate: `ConvertFrom-Json`. [Claude] Never hand-edit mechanical JSON artifacts (RULE-EFF-003). JSON data files being replaced by SQLite tables (`proposals.json`, `tool_catalog.json`) are fallback only; never rely on them (operator 2026-11-14).
