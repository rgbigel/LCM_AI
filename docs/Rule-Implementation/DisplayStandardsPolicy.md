# Rule Implementation: DisplayStandardsPolicy

Module: docs/Rule-Implementation/DisplayStandardsPolicy.md  
Purpose: Readable explanation of DisplayStandardsPolicy.  
Path: LCM_AI/docs/Rule-Implementation/DisplayStandardsPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

All LCM displays look and behave alike and never show a wrong state.

Rule file: [DisplayStandardsPolicy.md](../../.agents/rules/DisplayStandardsPolicy.md) · History and examples: [docs/Rules/DisplayStandardsPolicy.md](../Rules/DisplayStandardsPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-DSP-001`](../../.agents/rules/DisplayStandardsPolicy.md) | One recognisable design. | Fonts and color tokens; no hardcoded colors. | `lcm_display_contract_check.py` covers part. |
| [`RULE-DSP-002`](../../.agents/rules/DisplayStandardsPolicy.md) | Theme choice persists across tools. | Light default, `lcm_theme` toggle. | `lcm_display_contract_check.py`. |
| [`RULE-DSP-003`](../../.agents/rules/DisplayStandardsPolicy.md) | Same navigation everywhere (inferred). | Topbar, control row, status rail. | Display tools; no full check. |
| [`RULE-DSP-004`](../../.agents/rules/DisplayStandardsPolicy.md) | Large tables stay readable (inferred). | Sticky headers, selection marks, two-row header. | No check known. |
| [`RULE-DSP-005`](../../.agents/rules/DisplayStandardsPolicy.md) | Crisp icons, also offline. | Lucide SVG with fallback. | No check known. |
| [`RULE-DSP-006`](../../.agents/rules/DisplayStandardsPolicy.md) | Rows are found and excluded quickly (inferred). | Column-qualified negation search and counter. | `LcmTableEngine` provides it. |
| [`RULE-DSP-007`](../../.agents/rules/DisplayStandardsPolicy.md) | Printouts are usable. | Paged media rules; headless Edge for PDF. | `lcm_display_contract_check.py` (cites the rule). |
| [`RULE-DSP-008`](../../.agents/rules/DisplayStandardsPolicy.md) | Windows open on the operator's screen and do not pile up. | Dispatch via DO; clean own windows only. | DO daemon. |
| [`RULE-DSP-009`](../../.agents/rules/DisplayStandardsPolicy.md) | Dialogs match the web displays. | Same visual rules, secret peek, Escape. | No check known. |
| [`RULE-DSP-010`](../../.agents/rules/DisplayStandardsPolicy.md) | No duplicate or ghost tray icons. | Mutex, dispose, STA thread. | No check known. |
| [`RULE-DSP-011`](../../.agents/rules/DisplayStandardsPolicy.md) | Workflow position and bulk actions are visible. | Timeline and cohort panel. | No check known. |
| [`RULE-DSP-012`](../../.agents/rules/DisplayStandardsPolicy.md) | Console output is scannable. | Status tags and progress atom. | No check known. |
| [`RULE-DSP-013`](../../.agents/rules/DisplayStandardsPolicy.md) | Same keys everywhere. | F5, Escape, search keys. | No check known. |
| [`RULE-DSP-014`](../../.agents/rules/DisplayStandardsPolicy.md) | Sharp on scaled monitors. | DPI V2; 1440px baseline. | No check known. |
| [`RULE-DSP-015`](../../.agents/rules/DisplayStandardsPolicy.md) | Data changes without re-rendering templates (inferred). | Separate templates and data. | No check known. |
| [`RULE-DSP-016`](../../.agents/rules/DisplayStandardsPolicy.md) | It is visible which script and template produced a display. | Dual version badge, nothing static. | `Show-LcmControl.ps1` (cites the rule). |
| [`RULE-DSP-017`](../../.agents/rules/DisplayStandardsPolicy.md) | A display never misleads about state or age. | Ledger authority, time and source, read after write, live data. | `lcm_display_contract_check.py`, DO daemon. |
