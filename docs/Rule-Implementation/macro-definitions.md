# Rule Implementation: macro-definitions

Module: docs/Rule-Implementation/macro-definitions.md  
Purpose: Readable explanation of macro-definitions.  
Path: LCM_AI/docs/Rule-Implementation/macro-definitions.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Short operator words that each mean one exact action.

Rule file: [macro-definitions.md](../../.agents/rules/macro-definitions.md) · History and examples: [docs/Rules/macro-definitions.md](../Rules/macro-definitions.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`technical, user, S, profile status`](../../.agents/rules/macro-definitions.md) | Choose how the assistant answers and what it reports. | Output and working modes. | Discipline (host binding). |
| [`GoodMorning, GoodNight`](../../.agents/rules/macro-definitions.md) | Start and end a day from one recorded state. | Run the day-routine tools on operator instruction. | `Invoke-LCM_GoodMorning.ps1`, `Invoke-LCM_GoodNight.ps1`. |
| [`learn`](../../.agents/rules/macro-definitions.md) | Keep a lesson without doing anything else. | Store it as learned advice. | `Save-AllSessionMemory.ps1`. |
| [`ToolExplorer, set-tool-audience`](../../.agents/rules/macro-definitions.md) | Find tools and maintain who they are for. | Open the tool explorer. | `Show-ToolsExplorer.ps1`. |
| [`AnalyzeFailures, ShowFailureAnalysis, ar`](../../.agents/rules/macro-definitions.md) | Look back at failures and reasoning. | Run or show the analysis. | The named tools; `ar` needs a transcript provider. |
| [`log`](../../.agents/rules/macro-definitions.md) | Read the last tool log. | Show it. | `Show-LastLog.ps1`. |
| [`BCR`](../../.agents/rules/macro-definitions.md) | One way to review. | Open the review for the resolved target. | `Invoke-MacriumBcrReview.ps1`. |
| [`cohort`](../../.agents/rules/macro-definitions.md) | Review related items together. | Create and manage the one open cohort. | `Invoke-ProposalAction.ps1`. |
| [`continue`](../../.agents/rules/macro-definitions.md) | Pick up held work where it stopped. | Restore the recorded state. | `Invoke-ProposalAction.ps1`. |
| [`COMPLETE`](../../.agents/rules/macro-definitions.md) | Accept reviewed work locally. | Commit, never push. | `Invoke-ProposalAction.ps1`, `Submit-ReviewResult.ps1`. |
| [`FixDocumentation`](../../.agents/rules/macro-definitions.md) | Repair documentation safely. | Dry run by default, review before commit. | `Fix-Documentation.ps1`. |
| [`PUBLISH`](../../.agents/rules/macro-definitions.md) | The one governed release step. | Check and push completed work. | `Invoke-LCM_Push.ps1`. |
| [`Show*`](../../.agents/rules/macro-definitions.md) | One command per standard display. | Generated from the tool catalog; see the managed block in [docs/Rules/macro-definitions.md](../Rules/macro-definitions.md) (generated, do not edit by hand). | `Sync-LcmCatalogMacros.ps1`. |
| [`tsr`](../../.agents/rules/macro-definitions.md) | Retired: replaced by the timestamp rules. | Do not use. | - |
