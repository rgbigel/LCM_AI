# Rule Implementation: PowerShellStandardsPolicy

Module: docs/Rule-Implementation/PowerShellStandardsPolicy.md  
Purpose: Readable explanation of PowerShellStandardsPolicy.  
Path: LCM_AI/docs/Rule-Implementation/PowerShellStandardsPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

PowerShell code that survives StrictMode, background sessions and unattended runs.

Rule file: [PowerShellStandardsPolicy.md](../../.agents/rules/PowerShellStandardsPolicy.md) · History and examples: [docs/Rules/PowerShellStandardsPolicy.md](../Rules/PowerShellStandardsPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-PS-001`](../../.agents/rules/PowerShellStandardsPolicy.md) | StrictMode breaks `.Count` on scalars. | Wrap possible scalars in `@(...)`. | No check known. |
| [`RULE-PS-002`](../../.agents/rules/PowerShellStandardsPolicy.md) | Commands are predictable. | Approved verbs; aliases for legacy names. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`RULE-PS-003`](../../.agents/rules/PowerShellStandardsPolicy.md) | `$var:` is read as a scope and fails to parse. | Delimit the variable. | Parser in preflight and general readiness 3 (script files). |
| [`RULE-PS-004`](../../.agents/rules/PowerShellStandardsPolicy.md) | Tests work with Pester v5. | Hyphenated assertions. | Gate: pre-push preflight. |
| [`RULE-PS-005`](../../.agents/rules/PowerShellStandardsPolicy.md) | Errors surface early (inferred). | StrictMode and `Stop` at the top. | No check known. |
| [`RULE-PS-006`](../../.agents/rules/PowerShellStandardsPolicy.md) | No surprising pipeline values or leaked output. | Name `$_`; suppress unneeded output. | No check known. |
| [`RULE-PS-007`](../../.agents/rules/PowerShellStandardsPolicy.md) | Tests do not fail or write when not elevated. | Check elevation, skip or restrict. | No check known. |
| [`RULE-PS-008`](../../.agents/rules/PowerShellStandardsPolicy.md) | A script tells what it is and when it changed. | Standard header; one version step. | No check known. |
| [`RULE-PS-009`](../../.agents/rules/PowerShellStandardsPolicy.md) | Mutations leave an audit trail. | Log file, levels, summary footer. | No check known. |
| [`RULE-PS-010`](../../.agents/rules/PowerShellStandardsPolicy.md) | Every tool explains itself without side effects. | `-h` / `-Help`. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`RULE-PS-011`](../../.agents/rules/PowerShellStandardsPolicy.md) | Windows appear on the operator's desktop, not in Session 0. | Launch GUIs through the DO gateway. | DO daemon; discipline. |
| [`RULE-PS-012`](../../.agents/rules/PowerShellStandardsPolicy.md) | A bare `(if ...)` is parsed as a command. | Pre-assign or use `$(...)` / ternary. | No check known. |
| [`RULE-PS-013`](../../.agents/rules/PowerShellStandardsPolicy.md) | `Import-Module` has no `-LiteralPath`. | Use `-Name` or the path. | No check known. |
| [`RULE-PS-014`](../../.agents/rules/PowerShellStandardsPolicy.md) | Recursive permission rewrites take very long and wear disks. | Use inheritance; targeted fixes only. | No check known. |
| [`RULE-PS-015`](../../.agents/rules/PowerShellStandardsPolicy.md) | Ambiguous interpolation fails to parse. | Braces, `-f` or `$()`. | Parser gates. |
| [`RULE-PS-016`](../../.agents/rules/PowerShellStandardsPolicy.md) | Double-quoted `-Command` strings get mangled. | Single-quoted here-strings. | Discipline. |
| [`RULE-PS-017`](../../.agents/rules/PowerShellStandardsPolicy.md) | Reading synced files does not lock them; writes are atomic. | Shared read; temp file and move with retries. | No check known. |
| [`RULE-PS-018`](../../.agents/rules/PowerShellStandardsPolicy.md) | Deleting a link must not delete its target. | Check reparse point first. | No check known. |
| [`RULE-PS-019`](../../.agents/rules/PowerShellStandardsPolicy.md) | Inline code is held to the same standard; one PowerShell edition. | Apply 001-018 inline; `pwsh` 7 only. | Discipline. |
| [`RULE-PS-020`](../../.agents/rules/PowerShellStandardsPolicy.md) | Unknown custom types cause false parse errors. | Load class files before validating. | Preflight ignores `TypeNotFound`. |
| [`RULE-PS-021`](../../.agents/rules/PowerShellStandardsPolicy.md) | No handoff of code that does not parse. | Parse with zero errors. | Gates: preflight, general readiness 3. |
| [`RULE-PS-022`](../../.agents/rules/PowerShellStandardsPolicy.md) | Bash escaping is wrong in PowerShell. | No backslash escapes. | No check known. |
| [`RULE-PS-023`](../../.agents/rules/PowerShellStandardsPolicy.md) | With an array on the left, `-eq $null` filters instead of testing. | `$null` on the left. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`RULE-PS-024`](../../.agents/rules/PowerShellStandardsPolicy.md) | Hidden confirmation prompts hang automation. | No `SupportsShouldProcess`; explicit confirmation. | `Test-LCMIncrementalGovernance.ps1` (on demand). |
| [`RULE-PS-025`](../../.agents/rules/PowerShellStandardsPolicy.md) | Small testable units instead of monoliths. | Model-Atom-Controller; size limit; atom tests. | No check known. |
