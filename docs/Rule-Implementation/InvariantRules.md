# Rule Implementation: InvariantRules

Module: docs/Rule-Implementation/InvariantRules.md  
Purpose: Readable explanation of InvariantRules.  
Path: LCM_AI/docs/Rule-Implementation/InvariantRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Basics that hold for every answer and every file.

Rule file: [InvariantRules.md](../../.agents/rules/InvariantRules.md) · History and examples: [docs/Rules/InvariantRules.md](../Rules/InvariantRules.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`question-response-invariant`](../../.agents/rules/InvariantRules.md) | A question is not an order. | Answer only, until explicit confirmation. | Discipline. |
| [`boundary-ambiguity-alternatives-invariant`](../../.agents/rules/InvariantRules.md) | No guessed boundaries. | Offer alternatives and wait. | Discipline. |
| [`determinism, reproducibility`](../../.agents/rules/InvariantRules.md) | Results can be trusted and repeated (inferred). | Same input, same output; no speculation. | Discipline. |
| [`no-assumptions`](../../.agents/rules/InvariantRules.md) | Facts are never invented. | Say what is unknown. | Discipline. |
| [`zero-assumption-testing`](../../.agents/rules/InvariantRules.md) | No untested claim of validity. | Run a mechanical check before claiming. | Gates as in the syntax gate. |
| [`mandatory-pre-handoff-syntax-gate`](../../.agents/rules/InvariantRules.md) | Broken files never reach the operator. | Parse or compile per file type before ending a turn. | Gates: preflight and general readiness 3 (PowerShell), 4 (Python); other types by discipline. Claude hook covers line endings only. |
| [`no-verbosity-and-zero-padding`](../../.agents/rules/InvariantRules.md) | The operator's reading time is not wasted (inferred). | Minimal, direct answers. | Discipline. |
| [`explicit-reasoning`](../../.agents/rules/InvariantRules.md) | Decisions can be checked (inferred). | Give the technical reason. | Discipline. |
| [`structure`](../../.agents/rules/InvariantRules.md) | Text is easy to scan (inferred). | Headings, lists, typed code blocks. | Discipline. |
| [`timestamp-header-rule`](../../.agents/rules/InvariantRules.md) | Responses can be located in time and task (inferred). | Header on every response; host exceptions. | Discipline. |
| [`ascii-default`](../../.agents/rules/InvariantRules.md) | No encoding surprises (inferred). | ASCII, with the listed Unicode exceptions. | No check known. |
| [`no-non-ascii-identifiers`](../../.agents/rules/InvariantRules.md) | Names work in every tool and shell (inferred). | ASCII identifiers and file names. | No check known. |
| [`constant-string-apostrophes`](../../.agents/rules/InvariantRules.md) | No accidental interpolation (inferred). | Single quotes for constants. | No check known. |
| [`indent-2`](../../.agents/rules/InvariantRules.md) | One layout, with language rules taking precedence. | 2 spaces by default. | No check known. |
| [`newline-lf`](../../.agents/rules/InvariantRules.md) | No mixed line endings; CRLF only where Windows needs it (BUG-365). | LF except the listed types. | `Repair-LcmLineEndings.py`; Claude post-edit hook. |
| [`utf8-without-bom`](../../.agents/rules/InvariantRules.md) | Every tool reads files the same way (inferred). | UTF-8 without BOM. | Gate: general readiness 2. |
| [`comment-preservation`](../../.agents/rules/InvariantRules.md) | Comments are architecture record. | Never delete silently; correcting is fine. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`no-backtick-line-continuations`](../../.agents/rules/InvariantRules.md) | Backticks are fragile and easy to miss (inferred). | Use splatting, pipelines or parentheses. | No check known. |
| [`english-default-language`](../../.agents/rules/InvariantRules.md) | One working language. | English; see LanguagePolicy. | Discipline. |
| [`tool-and-log-timestamp-precision`](../../.agents/rules/InvariantRules.md) | Events can be ordered and correlated (inferred). | At least seconds. | Discipline. |
| [`universal-header-modification-timestamp-invariant`](../../.agents/rules/InvariantRules.md) | A changed file is recognisable as changed. | Update the header date. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`single-commit-version-increment-invariant`](../../.agents/rules/InvariantRules.md) | One version step per accepted change. | Increment at `COMPLETE` only. | `Assert-LcmPackageVersion` checks the method version. |
