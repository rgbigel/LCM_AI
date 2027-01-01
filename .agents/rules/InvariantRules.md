---
name: InvariantRules
description: Interaction, verification, encoding, formatting invariants.
globs: "*"
---
# File: InvariantRules.md

Module: InvariantRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/InvariantRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Content-Since: 11.0.1  
Status: Authoritative  
Date: 2027-01-01 08:42:31

---
## Interaction and Verification

- **RULE-INV-001** (question-response-invariant) [judgement] A question (exploratory, critical, explanatory, rhetorical, or a request phrased as a question such as "Can you fix X?") is only answered: present solution paths, explanations, recommendations; mutations, code changes and git actions only after explicit affirmative confirmation.
- **RULE-INV-002** (boundary-ambiguity-alternatives-invariant) [judgement] Unclear boundary -> present concrete alternatives and halt until confirmed; never guess.
- **RULE-INV-003** (determinism, reproducibility) [judgement] Identical input -> identical output; no randomness or speculative inference.
- **RULE-INV-004** (no-assumptions) [judgement] State unknown facts as unknown.
- **RULE-INV-005** (zero-assumption-testing) [judgement] Never claim validity or readiness without mechanical tests, compilation or parsing.
- **RULE-INV-006** (mandatory-pre-handoff-syntax-gate) [enforced: publish gates 3, 4] Every created/modified script, module or config passes, before ending a turn, proposing review or claiming completion (zero errors/warnings): `*.ps1`/`*.psm1` `Parser::ParseInput`; `*.psd1` `Import-PowerShellDataFile`; `*.py` `python -m py_compile`; `*.go` `go vet` or `go build`; `*.json` `ConvertFrom-Json`; `*.cmd`/`*.bat` structural encoding, `@echo off`, ASCII; `*.md`/`*.html`/`*.css`/`*.yaml` structure, UTF-8 no BOM, YAML frontmatter.
- **RULE-INV-007** (no-verbosity-and-zero-padding) [judgement] Minimal, direct, non-repetitive; no padding, greetings, pleasantries, preamble/postamble.
- **RULE-INV-008** (explicit-reasoning) [judgement] Clear technical rationale for actions, architecture, diagnostics.
- **RULE-INV-009** (structure) [judgement] Hierarchical sections, bullet lists, typed code blocks.
- **RULE-INV-010** (timestamp-header-rule) [judgement] `YYYYMMDD_HHMMSS "<task>"` header on every response. Host exceptions: host bindings.
- **RULE-INV-023** (open-matters-in-chat) [judgement] Every open matter of an item (not tested, not run, not checked, left for later) is named in the reply that reports the work, not only in its documents.
- **RULE-INV-024** (self-contained-next-step) [judgement] The closing "Next step" line restates every open question with its lettered choices and names the proposed one.

## Files

- **RULE-INV-011** (ascii-default) [judgement] ASCII except: Markdown may use Unicode; PowerShell strings/comments may contain umlauts only for proper names, data literals or paths (prose stays English); HTML/CSS/JS may use Unicode glyphs and UI emojis per DisplayStandardsPolicy.
- **RULE-INV-012** (no-non-ascii-identifiers) [check: ascii-file-names] Identifiers, variables, functions, file names ASCII-only.
- **RULE-INV-013** (constant-string-apostrophes) [judgement] Constant strings in single ASCII apostrophes.
- **RULE-INV-014** (indent-2) [check: no-tabs] 2 spaces, no tabs, by default; language rule files take precedence (Go: tabs via `gofmt`, GO-2.5; Python: 4 spaces, RULE-PY-009).
- **RULE-INV-015** (newline-lf) [enforced: repaired by publish gate 7] Text files end with LF; CRLF only for `*.cmd`, `*.bat`, ANSI `*.reg`, VBA exports (`*.bas`, `*.cls`, `*.frm`); excluded: binary/UTF-16 files, live logs, vendor-signed scripts; policy source `LCM_Inventory/tools/Repair-LcmLineEndings.py`.
- **RULE-INV-016** (utf8-without-bom) [enforced: publish gate 2] All text and code files UTF-8 without BOM.
- **RULE-INV-017** (comment-preservation) [judgement] Comments and docs are first-class; never silently deleted by refactoring, formatting or repair; correcting is allowed; JSON comment properties survive serialization.
- **RULE-INV-018** (no-backtick-line-continuations) [check: no-backtick-continuation] Use splatting, pipelines or parentheses.
- **RULE-INV-019** (english-default-language) [judgement] English for code, comments, docs, commit messages; governed authoritatively by LanguagePolicy (`RULE-LANG-001..005`).
- **RULE-INV-020** (tool-and-log-timestamp-precision) [unchecked: history] Every timestamp in documents, logs and messages carries the time to seconds (hh:mm:ss); an older entry without a time gets 00:00:00; logs of older releases stay unchanged.
- **RULE-INV-021** (universal-header-modification-timestamp-invariant) [unchecked: history] Creating or modifying any governed file updates its header date field to the current timestamp: `YYYY-MM-DD HH:mm:ss` in every file, code and script headers included.
- **RULE-INV-022** (single-commit-version-increment-invariant) [enforced: version gate at commit] One increment per component per commit cycle (bound to the review-acceptance commit `COMPLETE`, not to push and not to checkpoint commits, RULE-REV-001 (7)). Major `+1.0.0` resets minor and patch for all components (10.2.5 -> 11.0.0); release `+0.1.0` resets the patch digit (every LCM core component becomes `M.m+1.0`); patch `+0.0.1` on the review-acceptance commit only for changed components, never a change of the method version `M.m`; clean state required at release, not at GoodNight pushes.
- Legacy macros `@THR`, `@TRH`, `@IRA` superseded; `@ml` shows ordered visible messages.
