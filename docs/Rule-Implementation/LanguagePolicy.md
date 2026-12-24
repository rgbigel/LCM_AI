# Rule Implementation: LanguagePolicy

Module: docs/Rule-Implementation/LanguagePolicy.md  
Purpose: Readable explanation of LanguagePolicy.  
Path: LCM_AI/docs/Rule-Implementation/LanguagePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

One language for everything written to disk.

Rule file: [LanguagePolicy.md](../../.agents/rules/LanguagePolicy.md) · History and examples: [docs/Rules/LanguagePolicy.md](../Rules/LanguagePolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-LANG-001`](../../.agents/rules/LanguagePolicy.md) | One shared working language (inferred). | English for docs, names, code, proposals, commits. | Discipline. |
| [`RULE-LANG-002`](../../.agents/rules/LanguagePolicy.md) | Localization stays possible. | Other languages only for explicit translation tasks. | Discipline. |
| [`RULE-LANG-003`](../../.agents/rules/LanguagePolicy.md) | Portable paths (inferred). | English, ASCII file and directory names. | Discipline. |
| [`RULE-LANG-004`](../../.agents/rules/LanguagePolicy.md) | Documents are readable by every contributor (inferred). | Markdown in English. | Discipline. |
| [`RULE-LANG-005`](../../.agents/rules/LanguagePolicy.md) | Code is maintainable by every contributor (inferred). | Comments and docstrings in English. | Discipline. |
