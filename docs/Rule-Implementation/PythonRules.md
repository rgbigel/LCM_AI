# Rule Implementation: PythonRules

Module: docs/Rule-Implementation/PythonRules.md  
Purpose: Readable explanation of PythonRules.  
Path: LCM_AI/docs/Rule-Implementation/PythonRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Clean, portable Python that runs on the registered interpreter.

Rule file: [PythonRules.md](../../.agents/rules/PythonRules.md) · History and examples: [docs/Rules/PythonRules.md](../Rules/PythonRules.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-PY-001`](../../.agents/rules/PythonRules.md) | Linter cleanliness. | No f-prefix without placeholders. | `flake8` (general readiness 4 only compiles). |
| [`RULE-PY-002`](../../.agents/rules/PythonRules.md) | No use before import. | Import first. | Compile and tests. |
| [`RULE-PY-003`](../../.agents/rules/PythonRules.md) | Linter cleanliness. | No unused imports. | `flake8`; no automatic run known. |
| [`RULE-PY-004`](../../.agents/rules/PythonRules.md) | Linter cleanliness. | No unused variables. | `flake8`; no automatic run known. |
| [`RULE-PY-005`](../../.agents/rules/PythonRules.md) | Windows consoles print UTF-8. | Reconfigure stdout. | No check known. |
| [`RULE-PY-006`](../../.agents/rules/PythonRules.md) | Linter cleanliness. | No unused exception names. | No check known. |
| [`RULE-PY-007`](../../.agents/rules/PythonRules.md) | Scripts work from any location. | Resolve paths from `__file__`. | No check known. |
| [`RULE-PY-008`](../../.agents/rules/PythonRules.md) | Generated HTML, JS or SQL is not broken by templating. | Escape, serialize with `json.dumps`, validate output. | No check known. |
| [`RULE-PY-009`](../../.agents/rules/PythonRules.md) | PEP 8, over the 2-space default. | 4 spaces. | No check known. |
| [`RULE-PY-010`](../../.agents/rules/PythonRules.md) | The same interpreter everywhere, never whatever is on PATH. | Take it from `tools.db` `runtimes`. | `Get-LcmRuntime.py`, `Get-LcmRuntimePath`. |
