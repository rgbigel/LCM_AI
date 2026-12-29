---
name: LanguagePolicy
description: English for everything written to disk.
globs: "*"
---
# File: LanguagePolicy.md

Module: LanguagePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/LanguagePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.3  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-LANG-001** (english-always) [judgement] English for all documentation, file names, code, comments, change proposals and commit messages.
- **RULE-LANG-002** (foreign-language-exception) [judgement] Other languages only for explicit localization or translation tasks.
- **RULE-LANG-003** (english-filenames) [check: ascii-file-names] File and directory names English and ASCII-only.
- **RULE-LANG-004** (documentation-language) [judgement] All Markdown documents, headers and specifications in English.
- **RULE-LANG-005** (code-comments) [judgement] All code comments and docstrings in English.
