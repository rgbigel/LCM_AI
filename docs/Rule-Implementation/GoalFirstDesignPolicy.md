# Rule Implementation: GoalFirstDesignPolicy

Module: docs/Rule-Implementation/GoalFirstDesignPolicy.md  
Purpose: Readable explanation of GoalFirstDesignPolicy.  
Path: LCM_AI/docs/Rule-Implementation/GoalFirstDesignPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 10.8.0  
Status: Interim (explanatory, not normative)  
Date: 2026-12-24 14:22:59

Work starts from the intended result, not from a symptom or an assumed patch.

Rule file: [GoalFirstDesignPolicy.md](../../.agents/rules/GoalFirstDesignPolicy.md) · History and examples: [docs/Rules/GoalFirstDesignPolicy.md](../Rules/GoalFirstDesignPolicy.md) · [Overview and legend](README.md)

| Rule | Goal | What it asks | Enforced by |
|:---|:---|:---|:---|
| [`RULE-GOAL-001`](../../.agents/rules/GoalFirstDesignPolicy.md) | A reported error or wish is evidence to investigate, not yet an assignment. | Define the target state before structural work and trace a symptom to it. | Discipline at Gate 1. |
| [`RULE-GOAL-002`](../../.agents/rules/GoalFirstDesignPolicy.md) | Makes "done" testable and stops the scope from spreading sideways. | Contract of target state, exit criteria and non-goals; written only where the target is not evident. | `ProposalManager.psm1` scaffolds the section in a new specification; its content is judged by the operator. |
| [`RULE-GOAL-003`](../../.agents/rules/GoalFirstDesignPolicy.md) | Contradictions become visible work instead of silent local patches or dead ends. | Record gaps and failed assumptions with cause, owner and next design cycle. | Discipline. |
| [`RULE-GOAL-004`](../../.agents/rules/GoalFirstDesignPolicy.md) | Work that serves no accepted goal does not slip in. | Every step, change and check names the Gate 0 clause it serves. | Discipline; reviewed at Gate 2. |
| [`RULE-GOAL-005`](../../.agents/rules/GoalFirstDesignPolicy.md) | Goal-First must not be read as a shortcut past the controls. | Intake, lifecycle, verification, review and publication safeguards still apply. | See RULE-REV-001 and RULE-LCM-014. |
