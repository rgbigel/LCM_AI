# File: LanguagePolicy.md

Module: .claude/rules/quality/LanguagePolicy.md  
Purpose: Claude adapter projection of LANGUAGE-POLICY-RULES (English invariant, RULE-LANG-001..005).  
Path: LCM_AI/.claude/rules/quality/LanguagePolicy.md  
Source: .agents/rules/LanguagePolicy.md v10.8.1 @ LCM_AI 2bebbaa + CRP-331 Batch 1-3 + CRP-412 (uncommitted)  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.5  
Content-Since: <= 10.6.4 (history before the move not traced)  
Status: Draft  
Date: 2026-12-19 20:30:54

---

- **RULE-LANG-001** (english-always) English for all documentation, file names, code, comments, change proposals and commit messages.
- **RULE-LANG-002** (foreign-language-exception) Other languages only for explicit localization or translation tasks.
- **RULE-LANG-003** (english-filenames) File and directory names English and ASCII-only.
- **RULE-LANG-004** (documentation-language) All Markdown documents, headers and specifications in English.
- **RULE-LANG-005** (code-comments) All code comments and docstrings in English.
- [Claude] Chat replies to the operator are not governed artifacts; this policy applies to everything Claude writes to disk.
