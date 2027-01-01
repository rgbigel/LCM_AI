# Lifecycle Model (LCM) Authoritative Governance Framework
> **Consolidated Master Specification for Gemini AI, Google Drive & Subagents**
> *Exported on: 2027-01-01 22:10:23 | Host: D5P0-SSD980-Z | LCM Baseline: 11.0 | Exporter: 10.2.2*

---

## 📑 Governance Matrix Table of Contents

### 1. Core Governance, Invariants & Security
- [1. RuleAuthority.md](#ruleauthoritymd)
- [2. GoalFirstDesignPolicy.md](#goalfirstdesignpolicymd)
- [3. InvariantRules.md](#invariantrulesmd)
- [4. ElevationPolicy.md](#elevationpolicymd)
- [5. LanguagePolicy.md](#languagepolicymd)
- [6. RepositoryContextPolicy.md](#repositorycontextpolicymd)

### 2. Proposal, Review & Commit Lifecycle
- [7. ProposalReviewFlowPolicy.md](#proposalreviewflowpolicymd)
- [8. ReviewCommitGovernancePolicy.md](#reviewcommitgovernancepolicymd)
- [9. MethodEfficiencyPolicy.md](#methodefficiencypolicymd)
- [10. AnalysisGovernancePolicy.md](#analysisgovernancepolicymd)
- [11. DecisionCascadeGovernancePolicy.md](#decisioncascadegovernancepolicymd)

### 3. Language & Coding Standards
- [12. PowerShellStandardsPolicy.md](#powershellstandardspolicymd)
- [13. PowerShellRules.md](#powershellrulesmd)
- [14. PythonRules.md](#pythonrulesmd)
- [15. CMDRules.md](#cmdrulesmd)
- [16. JsonRules.md](#jsonrulesmd)
- [17. GoRules.md](#gorulesmd)
- [18. DisplayStandardsPolicy.md](#displaystandardspolicymd)

### 4. Documentation & Subsystem Architecture
- [19. DocumentationStandardsPolicy.md](#documentationstandardspolicymd)
- [20. SubsystemGovernancePolicy.md](#subsystemgovernancepolicymd)
- [21. macro-definitions.md](#macro-definitionsmd)
- [22. Workspace AGENTS.md Directive](#workspace-agentsmd-directive)
- [23. Workspace GEMINI.md Directive](#workspace-geminimd-directive)

---

<a id="ruleauthoritymd"></a>
## Rule #1: RuleAuthority.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/RuleAuthority.md`

# File: RuleAuthority.md

Module: RuleAuthority  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/RuleAuthority.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-AUTH-001** [judgement] `LCM_AI\.agents\rules\` is the single rule text for every AI host; no fork, copy or projection without an approved CR. Hosts read it directly (Claude Code via the relative symlink `.claude/rules`, the others via `.agents`); host mechanics live only in one binding file per host, `LCM_AI/.agents/hosts/<Host>.md` (keyed by rule ID, never loaded as rules by another host); rationale is non-normative in `LCM_AI/docs/Rules/`. Every host follows the session continuity of RULE-LCM-030; host memory holds pointers only. Every dot-folder of `LCM_AI` that appears in another repository or at the workspace root is a link to it (RULE-REV-008 (7)), never a copy; `.git` and `.github` belong to their own repository and are exempt.
- **RULE-AUTH-002** [judgement] A rule change or new rule MUST, in the same change set, update: `AGENTS.md` quick reference; `LCM_AI/docs/LCM-Rules-Cross-Reference.md`; the host binding files (`.agents/hosts/<Host>.md`) and host entry points (`CLAUDE.md`, `AGENTS.md`, `GEMINI.md`) where they name the rule; `Content-Since` of the changed file (`lcm_rule_drift.py --update-hashes`); and verify link visibility (`.agents` and `.claude/rules` relative symlinks, RULE-REV-008 (7)) with `LCM_Inventory/tools/Test-LCMRuleHealth.ps1`.
- **RULE-AUTH-003** [judgement] Gate 0 Contract and traceability are defined only by GoalFirstDesignPolicy; no other rule may redefine a conflicting target state or bypass.
- **RULE-AUTH-004** [enforced: lcm_rule_drift.py] Tri-tier rule architecture (logical tiers in the one folder `.agents/rules/`): process (always active: RuleAuthority, GoalFirstDesignPolicy, ProposalReviewFlowPolicy, ReviewCommitGovernancePolicy, AnalysisGovernancePolicy, DecisionCascadeGovernancePolicy, RepositoryContextPolicy, ElevationPolicy, SubsystemGovernancePolicy, macro-definitions); quality (always active: InvariantRules, LanguagePolicy, DocumentationStandardsPolicy, MethodEfficiencyPolicy); lang (path-scoped; language rules take precedence over generic quality defaults: PowerShellStandardsPolicy/PowerShellRules, PythonRules, GoRules, CMDRules, JsonRules, DisplayStandardsPolicy). Frontmatter: always active = `globs: "*"`, no `paths:`; path-scoped = the same workspace-relative `**/` patterns in `globs:` and `paths:` (no drive, absolute or repository prefix).
- `@RULEAUTH` activates and validates this policy.

---

<a id="goalfirstdesignpolicymd"></a>
## Rule #2: GoalFirstDesignPolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/GoalFirstDesignPolicy.md`

# File: GoalFirstDesignPolicy.md

Module: GoalFirstDesignPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/GoalFirstDesignPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.5  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-GOAL-001** [judgement] Before structural change, architecture or implementation, the target state MUST be defined; a symptom MUST be traced to it before a correction is chosen.
- **RULE-GOAL-002** [judgement] Gate 0 Contract = Target State; Invariants and Exit Criteria; Explicit Non-Goals. Ordinary evidently scoped BUG/CRP: title or request supplies the target state, and the binding core invariant applies: "Cause no havoc: ask rather than invent or infer, and avoid unnecessary complexity." Explicit Non-Goals exclude work to prevent lateral scope expansion. The written Gate 0 Contract is triggered by context: `BUG` -> no Gate 0 pause (target inherent in the defect); `DOIT` -> target authorized by `do`, run continuously to AR-BC (never through it); `CRP` in standard flow -> written contract only for structural, cross-cutting, materially ambiguous or scope-expanding work whose target is not evident; if missing, pause at the planning boundary until accepted.
- **RULE-GOAL-003** [judgement] Doc gaps, rule tensions, lifecycle inconsistencies and failed assumptions MUST be recorded as discrepancies (cause, owner, next design cycle), never patched speculatively.
- **RULE-GOAL-004** [judgement] Every design step, change, verification and review disposition MUST name the Gate 0 clause it serves; untraceable work leaves scope or enters via a revised contract.
- **RULE-GOAL-005** [judgement] Goal-First never bypasses proposal intake, lifecycle controls, verification, AR BCR, commit review or publication safeguards.
- Design cycle: (1) establish/revise Gate 0; (2) identify discrepancy; (3) smallest traceable candidate; (4) implement and verify only the accepted candidate; (5) record exit-criteria result or start next cycle.

---

<a id="invariantrulesmd"></a>
## Rule #3: InvariantRules.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/InvariantRules.md`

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

---

<a id="elevationpolicymd"></a>
## Rule #4: ElevationPolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/ElevationPolicy.md`

# File: ElevationPolicy.md

Module: ElevationPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/ElevationPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Content-Since: 11.0.1  
Status: Authoritative  
Date: 2027-01-01 08:42:31

---
- **RULE-ELEV-001** [check: CheckElevation] Repository elevation is declared by an `Elevation: Administrator` or `Elevation: User` line in the repository's root `AGENTS.md` (or top-level manifest; absent = `User`); `Invoke-LCM_Audit.ps1` / `Create-LCM_Baseline.ps1` aggregate it into `LCM_Inventory/data/inventory.json` (`ElevationRequired`, `MinimumPrivilege`, `ElevationReason`). Tool-level elevation: `tools.admin` in `data/tools/tools.db` is yes (1) or no (0); yes = the tool is eligible for elevation and never elevates by itself, elevation happens only when the user is an administrator. Every eligible tool has a list of the elevated actions it may call (table `tool_atom_permissions`); an elevated call is granted only when the tool is yes, the action is in its list and the user is an administrator. The tool is the catalogued caller on the process chain, else the action itself. New tools start as no. `CheckElevation` (`Test-LcmElevationConsistency.py`) checks the sources against these lists on operator request or after a change of the elevation rules, never as part of a runtime procedure. Non-elevated: `false`, `"User"`, `"Standard user execution"`. One exception (CRP-511): an `-elevated` request without permission may be granted for one run by the administrator at the screen (DO dialog, then the Windows elevation prompt). For a catalogued script the operator may keep the permission for this file content; known agents need activation by the operator to open the dialog or use permissions; only the script a command really runs is elevated (CRP-511).
- **RULE-ELEV-002** [check: self-elevation] Self-elevation in `src/`/`Source/` MUST detect non-interactive environments, offer `-NoElevation`/`-ForceInProcess`, and never block CI/IDE/background runners on UAC.
- **RULE-ELEV-003** [enforced: DO daemon; AGENTS.md audit] Privileged commands (`bcdedit`, `fltmc`, `fsutil`, `Get-Partition`, `DiskPart`, `Add-BitLockerKeyProtector`, `Verb RunAs`) require `Elevation: Administrator` in the repository's `AGENTS.md` (reflected as `ElevationRequired: true` in `inventory.json`, `tools.admin: 1` and the permitted actions per tool); `Assert-RepoElevationConsistency` validates code against `AGENTS.md` and fails on undeclared privileged code.
- **RULE-ELEV-004** [unchecked: runtime state] Repos with `ElevationRequired: true` in `inventory.json` provide `tools/Invoke-ElevatedTest.ps1` (in-process when elevated, else elevated worker writing `out/test_results.json`); gates certify from that evidence.
- **RULE-ELEV-005** [judgement] Elevated consoles MUST stay open (`-NoExit` / `/k` / explicit prompt); the caller shows a pre-launch banner (timestamp, method, target and arguments, audit log path, window-mode notice); the worker prints a completion notice.
- **RULE-ELEV-006** [enforced: DO daemon] Never run an admin tool directly in an un-elevated or agent shell: look up `tools.admin` in `LCM_Inventory/data/tools/tools.db` (via `Show-ToolIntents.ps1`), check current elevation, run non-admin tools directly, route admin tools (`tools.admin` 1) via the DO gateway `LCM_Inventory\DoT\do.exe "<command>" -elevated -sync` (or `do.cmd`; daemon `127.0.0.1:9876/execute`, which grants only per RULE-ELEV-001 and answers `REFUSED` otherwise; if offline, direct elevated dispatch); elevated consoles keep `-NoExit`/`/k`. `Invoke-PrivilegedTool.ps1` and `Invoke-InteractiveDesktop.ps1` are retired.
- **RULE-ELEV-007** [check: CheckElevation] A caller depending on an admin tool MUST declare it in `-h` (`PREREQUISITES:` / `ADMIN DEPENDENCIES:`) and its header (`.DEPENDENCIES`), and remove both when the dependency goes away; a caller of an elevated action must itself be eligible and list it (RULE-ELEV-001).

---

<a id="languagepolicymd"></a>
## Rule #5: LanguagePolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/LanguagePolicy.md`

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

---

<a id="repositorycontextpolicymd"></a>
## Rule #6: RepositoryContextPolicy.md
> **Category**: 1. Core Governance, Invariants & Security | **Canonical Source**: `.agents/rules/RepositoryContextPolicy.md`

# File: RepositoryContextPolicy.md

Module: RepositoryContextPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/RepositoryContextPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.7  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-CTX-001** [judgement] At interaction start or focus switch, identify the target repository from (1) the active IDE document, (2) repository paths in the request, (3) headless/no-IDE fallback: active proposal context (`docs/Proposals/`) or workspace root guided by `.agents/ACTIVE_CONTEXT.md`.
- **RULE-CTX-002** [judgement] When work on a repository begins, prime context by reading `LCM_Inventory/data/inventory.json` (audited elevation, governance version, classification) and the canonical rules (common governance in `.agents/rules/`, subsystem specifics in the repository's `docs/`), `<Repo>/README.md`, and open proposals in `LCM_Inventory/docs/Proposals/` (RULE-SUB-008). Onboarding (`Invoke-LCMOnboardRepo.ps1`) is planned under CRP-298; unonboarded repos are candidates; no broad scans.
- **RULE-CTX-003** [judgement] Within an identified repository, no workspace-wide recursive discovery (broad Glob/Grep, recursive listing).
- **RULE-CTX-004** [judgement] Keep the triad in view: `LCM_AI` (baselines per `.agents/version.json`, templates, quality gates), `LCM_Inventory` (CM engine, audit ledger, CR index), `LCM_Shared` (atoms incl. Python helpers).
- **RULE-CTX-005** [unchecked: history] Learned advice: read `.agents/ACTIVE_CONTEXT.md` and `.agents/LEARNED_ADVICE.md` at session start; **Accepted** binding, **Candidates** guidance; insert new entries on top; no removal without a cited CRP; name any ignored entry with reason; `/learn <text>` -> `Save-AllSessionMemory.ps1 -Learn "<text>" -Author <AI>` only; announce self-proposed candidates; the contributing host accepts its candidate (`Invoke-LearnedAdviceReview.ps1 -Accept`), no operator review, never a push blocker; accepted regime changes are reflected in `LEARNED_ADVICE.md` in the same change set; contradicting entries are marked `[CONTRADICTS: <source>]` and reported by GoodMorning; promote `[->rule]` entries. All sanctioned AI hosts MAY and SHOULD contribute; authors: operator always first, an AI host adds its name (ahead of another AI host) only if it creates or modifies the candidate.
- **RULE-CTX-006** [judgement] `Invoke-LCM_GoodMorning.ps1` is run by the operator or, on explicit operator instruction, by an AI host (RULE-LCM-030 (6), CRP-350); never on the AI's own initiative or as an envelope for baseline or multi-repo research. GoodMorning aggregates session status, gaps, drift and attention items of all registered AI hosts. At session start the AI changes nothing except what RULE-LCM-030 (5) allows: read `.agents/ACTIVE_SESSION.md`, `ACTIVE_CONTEXT.md`, `LEARNED_ADVICE.md`; follow `RULE-LCM-030`; state verification, list attention items or stale entries across all registered hosts, await operator direction.

---

<a id="proposalreviewflowpolicymd"></a>
## Rule #7: ProposalReviewFlowPolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/ProposalReviewFlowPolicy.md`

# File: ProposalReviewFlowPolicy.md

Module: ProposalReviewFlowPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/ProposalReviewFlowPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.5  
Content-Since: 11.0.5  
Status: Authoritative  
Date: 2027-01-01 10:17:45

---
## Lifecycle (authoritative flat state table, CRP-261)

| state | actions | next |
|:---|:---|:---|
| `suggested` | edit, do, hold, withdraw, supersede | in_progress, held, withdrawn, superseded |
| `in_progress` | edit, verify, hold, reset, withdraw, supersede | verified, held, suggested, withdrawn, superseded |
| `verified` | bcr, reopen, hold, supersede | in_review, in_progress, held, superseded |
| `in_review` | complete, reject, reopen, hold | completed, rejected, in_progress, held |
| `completed` | publish, hold, reinstate | pushed, held, revision |
| `held` | resume, edit, withdraw | recorded `resume_state`, withdrawn |
| `pushed` | view, reinstate | revision |
| `withdrawn`, `rejected`, `superseded` | view | terminal |

- Legacy terms (`Scoped`, `Decided`, `Approved`, `Committed`, `Published`, `processed`, `deferred`, `Cancelled`) are compatibility vocabulary only; they MUST NOT define a second lifecycle.
- `state` + `state_reason` is the single current record; history is append-only. Held without history resumes to `suggested`. Direct AR acceptance from `in_progress`/`verified` auto-promotes through `verified` -> `in_review`.
- `reinstate <CRP>`: without `-Changes` -> `suggested`; with `-Changes` -> `in_progress`, then verified + exact-identity BCR; never complete a stale BCR.

## Rules

- **RULE-LCM-001** [judgement] In LCM mode every idea/question is a proposal (`suggested`) only; no immediate file changes or commits. Register conclusive paths as `suggested` in the authoritative ledger `LCM_Inventory/data/proposals/proposals.db` via governed tools (`Update-Proposal.ps1`, `Invoke-ProposalAction.ps1`, `Sync-LcmProposalsDb.ps1`); `proposals.json` is retired and MUST NOT exist. Structural proposals/BUGs need the Gate 0 Contract before the planning boundary.
- **RULE-LCM-002** [judgement] Automatic BCR at every CRP/COH review gate for the exact resolved target; no completion without a matching BCR disposition (only exceptions: the operator instruction `immediately` (RULE-REV-001) or a recorded authorized bypass). Cohort: sync all members to the gate state first, fail closed per member, one BCR for the whole COH. Target is one explicit Item (`CRP` incl. BUG, or `COH-<prime>`), no fallback to repo/row/selection. At most one open COH; open = atomic close-current/open-selected; all-or-nothing membership. `DOIT` may cross CDR, NEVER AR. Implied cohort (bare `bcr`, repository scope): only `verified` / `in_review` items; `in_progress` items never block, the operator is asked `do <ID>` / ride as WIP / `hold <ID>` after checking whether their intent blocks the target; DOIT items join once `verified`. Commands: `Proceed` (one state step), `do` (sets DOIT), `hold`, `resume`, `COMPLETE` (-> `completed`, local commit, never push), `publish` (`completed` -> `pushed`, lockstep), `withdraw` (CDR, -> `withdrawn`, zero reverts, switches OFF), `reject` (AR, -> `rejected`, rollback to pre-CRP baseline, switches OFF), `give open Proposals`, `give repos under review`.
- **RULE-LCM-003** [judgement] `review_granularity`: `tight` (default, stop per proposal; every push resets to `tight`, RULE-DEC-005.4) or `coarse` (one BC5 stop per batch); never open a duplicate review window, refresh in place.
- **RULE-LCM-004** [judgement] Every governed repo and the root container get visual diff review via `BCR.cmd` / `Invoke-MacriumBcrReview.ps1` before commit (exceptions per RULE-REV-001). Single-session link review (`FollowSymLinks`; links are relative symlinks, RULE-REV-008 (7)). `LCM_Inventory` `data/`, `logs/`, `scratch/` evidence is exempt (peek allowed, advisory only); `tools/`, `modules/`, `docs/`, `tests/`, `Cmd/` require review.
- **RULE-LCM-005** [enforced: push preflight] After an accepted target-repo commit, update and commit `LCM_Inventory` immediately; every PUSH runs a non-mutating lockstep preflight, failure blocks the cohort; cohort bundles coordinate but do not replace member histories.
- **RULE-LCM-006** [judgement] `LCM OFF` (emergency escape, back via `LCM ON`/`resume LCM`); `Testing OFF` (defer deep tests to pre-push; syntax and fast checks still run; deferred failure aborts push and spawns a BUG in DOIT); every push resets LCM Mode and Testing Mode to ON.
- **RULE-LCM-007** [enforced: lifecycle tables] Single-dimensional status bound to the flat states `suggested` -> `in_progress` -> `verified` -> `in_review` -> `completed` -> `pushed` (exceptional/terminal: `held`, `withdrawn`, `rejected`, `superseded`); dispositions are markers, not states: `BUG` (sets DOIT, halts at AR-BC), `held` (pauses switches, cleared by `resume`), `approved` (CDR / AR acceptance). Flow switches: `-DOIT`, `immediately` (RULE-REV-001), `-MinimalTests`, `-Coarse`/`-Tight`, `LCM OFF`, `Testing OFF`, `ADMINMODE` (per-tool elevation design criterion). Plans/walkthroughs archived in the bundle (`LCM_Inventory/docs/Proposals/CRP-<nnn>-<Slug>/Implementation_Plan.md`, `Walkthrough.md`) and linked as `plan_path` / `walkthrough_path` in `proposals.db`.
- **RULE-LCM-008** [judgement] `BUG` -> DOIT: scaffold `BUG-<nnn>-<Slug>/`, implement and verify without CDR pause, halt at AR-BC on `verified` (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`, await disposition). AR bypass only by `IMMEDIATELY` (RULE-REV-001) or critical loop within the 2-attempt breaker; log justification in bundle and ledger.
- **RULE-LCM-009** [check: bundle-layout] CRP bundle `docs/Proposals/<nnn>_CRP-<Slug>/` (`nnn` = ledger id, zero-padded >= 3; folders sort by number; displays show `<nnn>_<Kind>`, ledger IDs stay `CRP-<nnn>`) with `Specification <ID>.md`, `Implementation Plan <ID>.md`, `Walkthrough <ID>.md` (bundles closed before CRP-359: `Specification.md`, `Implementation_Plan.md`, `Walkthrough.md`; the resolver tries the new name first); metadata per RULE-LCM-012.3: `CRP-ID`, `Title`, `Scope`, `Version`, `Affected-Repos`, `Status`, `Priority` (0-10), `App-ID`; legacy flat files valid (LCM-020 Mode 3). Each document has its own job and never repeats another: Specification = what and why (Gate 0), stating whether Plan or Walkthrough need review (else only the Specification is reviewed); Implementation Plan = planned changes per file, only beyond the Specification; Walkthrough = the path taken and test evidence; open items go into Specification or Plan, never the Walkthrough.
- **RULE-LCM-010** [judgement] A self-discovered bug in a permanent tool/script/module/UI MUST be registered as a BUG in `proposals.db` (governed tools) with bundle and fixed in DOIT (AR still binding); no silent hotfixes. Exception: version alignment corrections are never registered (RULE-REV-007 item 4). A bug found in unfinished work joins the item being processed, or a recent item (same `0.x.0`) with the same goal, before a new BUG is opened; Git trouble during a completion is fixed inside the running item, never registered. While cleaning up errors or when an item cannot be completed, new items are avoided where possible: an AI host opens one only with a stated reason (`New-LCM_Proposal -NewItemReason`, CRP-522).
- **RULE-LCM-011** [check: bug-frontmatter] BUG bundle `docs/Proposals/<nnn>_BUG-<Slug>/` (shared counter); frontmatter CRP-ID, Title, Scope, Baseline-Version, Author, Date, Status, Plan-State, Progress-State, Priority, App-ID.
- **RULE-LCM-012** [check: bundle-layout] Every non-bug feature/tool/workflow/policy proposal needs a standalone `Specification.md` in `LCM_Inventory/docs/Proposals/` linked by `bundle_id`. Missing spec or YAML fence MUST NOT fail transitions: `ProposalSpecificationState.psm1` scaffolds and injects/extends the YAML block (`CRP-ID`, `Title`, `Scope`, `Status`, `Plan-State`, `Progress-State`, `Priority`, `App-ID`); unresolvable conflicts halt for operator triage.
- **RULE-LCM-013** [enforced: Invoke-LCM_Push.ps1] Every PUBLISH runs `Update-Gemini.ps1` first (rules export, 21 files, `D:\GDrive\LCM` mirror), commits export changes, then pushes; direct `git push` bypassing `Invoke-LCM_Push.ps1` is prohibited, except the push of `GoodNight -Push` (Git action with hooks, no publish; push is no action of an item). (4) Publish is not push (push = only the Git action): every PUBLISH runs `Test-GeneralReadiness.ps1` for every repository it publishes, before its remote is created or pushed; a failing repository is not published (LCM core failure blocks the cohort); own files only; no bypass.
- **RULE-LCM-014** [judgement] CRPs are born `suggested`; at CDR scaffold bundle, register, present plan, then UNCONDITIONALLY HALT: no source/script/config/test change unless `IMMEDIATELY` (RULE-REV-001). `Proceed` -> `in_progress` (interactive checkpoints); `do` -> `in_progress` + DOIT. AR (BC5) is mandatory except RULE-REV-001. `Specification.md` is the only document requiring formal acceptance; ledger records accepting operator, timestamp, path, scope.
- **RULE-LCM-015** [judgement] Intake: `CRP:` -> `suggested`, halt at CDR; `BUG:` -> DOIT to AR-BC. Priority 0..10 orders batches, never bypasses AR.
- **RULE-LCM-016** [judgement] `Proceed` = exactly one state step (CDR `suggested` -> `in_progress`; review decision `in_review` -> `completed` with disposition, SemVer increment, local commit); `do` = DOIT to AR-BC; `COMPLETE <CRP|BUG|repo|cohort>` / `COMPLETE ALL` = review completion + local commit, list changed files and scope amendments first, never push; commits every changed governed repository (others as obligations, origin last); on a `completed` item commits only the remaining repositories without a lifecycle change; `PUSH` = completed cohort with `LCM_Inventory`, any missing/remote-less/not-ahead member blocks all, resets modes to ON.
- **RULE-LCM-017** [judgement] Implicit PROCEED only for a critical system/transport BUG that is within capability, needs no redesign, and has net positive impact. 2-attempt loop breaker: after two failed attempts HALT, report raw evidence, mark the item, yield; no cascading speculative launch mechanisms.
- **RULE-LCM-018** [judgement] Segment batches to avoid credit/context exhaustion; each item reaches a stable verifiable state before the next.
- **RULE-LCM-019** [judgement] `Workon: A<#>` sets inherited `app_id`; `Workon: Architecture`/`Base` clears it. `COMPLETE` synthesizes decisions into `Architecture.md`/`Requirements.md`/`Implementation.md` under `## App: #`. Multi-App BUGs declare `primary_app`/`affected_apps`; completion needs all their tests green.
- **RULE-LCM-020** [judgement] Bundles live in the working tree until push; on push record `commit_sha` and `github_url`, then purge the bundle directory; retrieval: Mode 1 disk, Mode 2 `git show <sha>:<path>`, Mode 3 legacy flat paths.
- **RULE-LCM-021** [check: macro-scripts] Any tool/trampoline/alias/parameter change MUST update `macro-definitions.md` in the same increment; no obsolete primaries. Antigravity bare-word syntax is primary there; `@` is an alias.
- **RULE-LCM-022** [judgement] One comprehensive edit per file per turn; no back-to-back edits to the same file without review; do not re-modify a file with an unreviewed pending diff; keep `files.autoSave` off.
- **RULE-LCM-023** [judgement] `-MinimalTests` = single cycle of fast hygiene checks (AST, py_compile, UTF-8/line endings, English), auto-resets to full; record `state: completed` with `test_scope: minimal` in `proposals.db`, log in `cm_activity.log` and the review receipt.
- **RULE-LCM-024** [judgement] Before `verified`, AR or handoff: validate every changed file per INVARIANT-RULES mandatory-pre-handoff-syntax-gate and run relevant unit tests; no readiness claim from visual inspection.
- **RULE-LCM-025** [judgement] Bundles are temporary specifications absorbed into baseline docs on push; further work reopens the same ID at `suggested`; a semantic spec change restarts affected CRPs at `suggested`, review/testing only the delta; ShowCM exposes state-appropriate actions.
- **RULE-LCM-026** [judgement] Control Hub actions target exactly one explicit `CRP`, `COH` or `workspace`; cohort actions evaluate all members before mutation, all-or-nothing; one open cohort; FIX group offers one Immediately item action; the instruction is shown on the item as a recorded fact, never as a switch (RULE-REV-001); UI parity incl. `Complete ITEM`.
- **RULE-LCM-027** [judgement] Confine changes to the accepted Gate 0 clauses; no incidental refactoring of adjacent mechanisms; deficient neighbours -> use as-is or propose separately; no speculative test cascades.
- **RULE-LCM-030** (1) [judgement] Host-neutral session continuity in `.agents/`: charter/decisions `ACTIVE_CONTEXT.md` (and host workplans); per-session state and next step `ACTIVE_SESSION.md`; learned advice `LEARNED_ADVICE.md`; per-CRP evidence only in bundles. Host-native memory holds pointers only; disk is the authority. Each host writes only its own `ACTIVE_SESSION.md` block and its advice candidates; another host's adapter files only to carry out an accepted CRP/BUG, announced in its own block; while a host works, no open item may wait for one specific other host. No concurrent host work; the operator coordinates; disk wins. (2) After GoodNight the workspace is Quiescent; synthetic turns without an operator request stay silent. (3) GoodNight ends with `Good Night completed at <ts>. Session is Quiescent.` (`technical` mode: `[GOODNIGHT] ...`). (4) The first reply to GoodMorning states `Good Morning! Resuming from Good Night at <ts> (Gap: X.X h).` (`technical`: `[GOODMORNING] ...`), reflects per-host activity from `ACTIVE_SESSION.md` and names attention items. (5) Session state schema: workspace GoodNight = section 1 `GoodNight Timestamp` only (GoodNight tooling); a host close writes only its own block with status `Active` / `Closed (<ts>)`, never `Quiescent`; `Saved:` / `Last Updated` = save event only; workspace gap from the GoodNight, host gap from `Last Activity`; section 1 = workspace tooling (GoodMorning sets `Status: Active (...)` and `Resumption Timestamp`), section 2 = each host its own block, section 3 = from `proposals.db` or marked not live; the workspace GoodNight makes a checkpoint commit (RULE-REV-001 (7)) of every Git repository below the git root with changes on disk, changing no lifecycle state, review status or version; fixed host-block fields (Status, ID, Last Activity, Current Task, Open Operator Decisions, Attention Items); every good-morning checks and starts the DO front-end. (8) One Next Step for the workspace: section 1 `Next Step`, an open CRP / BUG and its text, stated or confirmed by the operator at GoodNight (`-NextStep`, `-NextTicket`), never set by a host on its own; no host block has its own; the first host of the next GoodMorning states it and names it as its Current Task, and it is carried out only on operator direction. (6) GoodMorning / GoodNight [-Push] are run by the operator or, on explicit operator instruction, by an AI host; never on the AI's own initiative. (7) GoodMorning resumes in the host of the last GoodNight: section 1 `Resume Host` is recorded by the workspace GoodNight and by every host close through `lcm_resume_host.py set <claude|copilot|antigravity>` (the one section 1 field a host close writes); an AI host names itself to GoodMorning / GoodNight with `-AiHost`; on exit code 4 the GoodMorning changes nothing, and the host reports the recorded host and stops. The host is changed only by the explicit operator instruction to switch (`lcm_resume_host.py set <host>`, from either host), never by a host on its own and never by editing the field.
- **RULE-LCM-031** [judgement] Absorbed items: the CRP owns them; quote original text in `## Absorbed Operator Remarks` / `## Recognized Learned Advice`, pre-check contradictions; remove absorbed remarks from `ACTIVE_CONTEXT.md` immediately; learned advice: Stage 1 `[RECOGNIZED: CRP-XXX]` stays binding, Stage 2 delete only when guaranteed by a test/gate/rule; (4) information in continuity files (`ACTIVE_CONTEXT.md`, `LEARNED_ADVICE.md`, `ACTIVE_SESSION.md`) is removed only by explicit operator deletion or automatically on verified acceptance of a CRP/BUG.
- **RULE-LCM-032** [judgement] Never report FIXED without (a) code parsed/compiled, (b) tests 100 %, (c) rules/index/matrix synced, (d) UI/CLI/macro parity; repair the governing policy in the same change set; disclose every incomplete dimension.
- **RULE-LCM-033** [judgement] UI-to-daemon/transport/lifecycle errors: follow the 5-stage triage of RULE-EFF-010; stop after attempt 2 with telemetry.
- **RULE-LCM-035** [judgement] Ledger and table data: columns are never removed from rows (archive by marking the full row); a table restructure is preceded by a `.sql` dump as backup, deleted only after the completion checks.
- **RULE-LCM-036** [judgement] Operator live tests are offered and guided in the chat as a tickable list, each choice naming action and expected result, with catalog trampoline names, never script paths; results go into the Walkthrough; mechanical tests are the AI's.
- **RULE-LCM-037** [judgement] Showing a review table or one of its rows names the current ledger state (suggested, held, in_review, ...) of every item shown.
- **RULE-LCM-038** [judgement] Every lifecycle action has exactly one name on pages, typed commands, code and rules: `resume` (held item or cohort), `reopen` (verified or reviewed item back to work), `proceed`, `complete`, `publish`, `withdraw`, `immediately`; no aliases and no `@` form; case is ignored; a removed word is refused with the name to use.
- **RULE-LCM-034** [enforced: publish gate 7] All proposals about governed `LCM_*` repos live only in `LCM_Inventory` (`docs/Proposals/`, `data/proposals/`); child `LCM_*` repos have no `Proposals/`, `DoT/` or `scratch/`; normal docs stay in the child repo. Governed list: `LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Supervision_Inventory`; per RULE-SUB-008. Proposals of the subsystem `General_Tools` live in the same ledger.

---

<a id="reviewcommitgovernancepolicymd"></a>
## Rule #8: ReviewCommitGovernancePolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/ReviewCommitGovernancePolicy.md`

# File: ReviewCommitGovernancePolicy.md

Module: ReviewCommitGovernancePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/ReviewCommitGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.4  
Content-Since: 11.0.4  
Status: Authoritative  
Date: 2027-01-01 16:48:09

---
- **RULE-REV-001** [enforced: commit hook and completion] Every review-acceptance commit (`COMPLETE` / `Submit-ReviewResult.ps1`) of code, config, tools, modules, structural assets or docs in a governed repo needs a prior validated review disposition (`completed` / `completed_with_edits`) from the BC5 visual review gate (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`, FollowSymLinks); BUGs in DOIT halt before `completed`. AR is non-circumventable by default, also for BUGs in DOIT. Two exceptions: (1) the operator instruction `immediately` (switch `-Immediately`, ShowCM item action Immediately): implicit acceptance, AR-BC may be skipped. It applies to the named `CRP` / `BUG` / `COH` only, ends when that target is `completed`, is not inherited by reopened, reinstated or new items and gives no relief at push. On a single cohort member it accepts that member only, which then needs no review; the cohort completes once the other members are reviewed (`IMMEDIATELY COH-<prime>` covers all); (2) critical flow-impeding BUG/loop, `-MinimalTests`, at most 2 attempts. Both MUST be logged in the bundle and CM ledger. (3) Release actions (a release `+0.1.0` or major `+1.0.0`, RULE-REV-007: the version change, its commit and its publication) never need a review (operator 2026-12-30). An exception waives only visual inspection, never syntax, language rules, `Test-RepoReadiness.ps1`, the documentation updates (RULE-DOC-011) or correct administrative data (RULE-EFF-002). RULE-EFF-001 artifacts are exempt (peek advisory). BCompare decides materiality; left pane read-only baseline; live-pane edits = "accepted with changes"; raw-byte/Git/EOL/whitespace diffs never create review candidates. Headless fallback: unified console diff + `Walkthrough.md` evidence for terminal disposition. (7) Vocabulary: `commit` = only the Git action; `accept` = the operator accepts the review, the precondition of the review-acceptance commit (`COMPLETE`); `publish` = push with the full rule checks. A commit is a checkpoint of the disk state, not a review statement: checkpoint commits (`Invoke-LCM_GoodNight.ps1`, push bookkeeping, administrative data) need no disposition, change no lifecycle state or version, run neither review nor version gate (`LCM_COMMIT_KIND=checkpoint`, no `--no-verify`); unverified work stays unverified; quality gates bind state transitions, not checkpoints.
- **RULE-REV-016** [enforced: Complete-Review.ps1, Invoke-LCM_Push.ps1] Completion and publication asked by an AI agent need the operator's confirmation at the screen (dialog and Windows elevation prompt, `POST /review/confirm`); without a daemon that can ask, an AI or non-interactive caller is refused. A session ticket, granted by the same confirmation only on the operator's request, held in daemon memory for at most 12 h of wall-clock time, ended by a lock of the session, and bound to the asking agent process, replaces the question. It does not replace the review disposition of RULE-REV-001.
- **RULE-REV-002** [judgement] `Completed with Edits` MUST pass `Test-RepoReadiness.ps1`, introduce no violations, then counts as `completed`; under `-MinimalTests` recorded as `completed` with `test_scope: minimal`.
- **RULE-REV-003** [judgement] `rejected` / `held`: pipelines halt; review-acceptance commit/push only with explicit forced override; checkpoint commits stay allowed and leave the state unchanged.
- **RULE-REV-004** [judgement] RULE-REV-001..003 override any general "all commands permitted" or background execution policy, for review-acceptance commits (checkpoint commits are no review action).
- **RULE-REV-005** [check: review-receipts] Each disposition (`completed`, `completed_with_edits`, `rejected`, `held`) is recorded (timestamp, reviewer, HEAD SHA, notes) in `LCM_Inventory/logs/cm_activity.log`, `LCM_Inventory/data/reviews/REVIEW-<Repo>-<Timestamp>.json`, the CR record (`LCM_Inventory/data/change_requests.json`) and, for structural changes, against the Gate 0 exit criteria.
- **RULE-REV-006** [judgement] On reaching AR-BC: launch `BCR.cmd` / `Invoke-MacriumBcrReview.ps1` and immediately end the turn with no further tool calls. `Proceed` at AR = one step `in_review` -> `completed` + local commit with SemVer per REV-007. `publish` is the only publication (`GoodNight -Push` pushes without publishing); `completed` cohort with `LCM_Inventory`; resets LCM/Testing Mode to ON.
- **RULE-REV-007** [enforced: version gate at commit] The LCM method version is `M.m` (authority `LCM_AI/.agents/version.json`, now `11.0`); every versioned component of `LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Supervision_Inventory`, `General_Tools` (tools included) declares `M.m.p`, `p` per component. Patch `+0.0.1` on the review-acceptance commit only for physically changed components (never on checkpoint commits), never a change of `M.m`; release `+0.1.0` moves every component to `M.m+1.0` (patch reset); major `+1.0.0` to `M+1.0.0` (RULE-DOC-005). Exempt: scratch, administrative data, temporary tests and prototypes, proposal bundles, templates, top-level format versions; non-core repositories per RULE-DOC-013; enforced by `Assert-LcmPackageVersion`. Update DOX headers, tripartite specs, README/manifests, `inventory.json`; record the version in commit message and receipt. Routine `LCM_Inventory` data/log/dashboard/review accounting (incl. `proposals.db`) does not bump `LCM_Inventory`. (4) Version alignment corrections (declared versions brought to the CM-mandated version) MUST NOT be registered as CRP or BUG; they ride with the change set that requires them.
- **RULE-REV-008** [check: dot-folder-links] BC5 sessions use `<FollowSymLinks Value="True"/>`; single window, no dual sessions; baseline hierarchy: primary = BCR, live `D:\Git_Repositories` vs mounted Macrium image `<MountedDrive>:\Git_Repositories` with the `_LCM` profile (RULE-REV-014); fallback only where Macrium is unavailable (headless, REV-001.6) = left pane exported from the explicit local `BaseCommit` (no remote substitution); link paths replaced by a committed rules snapshot chosen in the stated order and recorded (source repo, path, SHA, selection source); live-only files appear as additions; cache identity and pane title show target SHA and rules SHA; filters MUST NOT exclude `.agents\rules\`; (7) every workspace link (child `.agents` `.githooks` `.vscode`, root `.agents` `.claude` `.copilot` `.githooks` `.vscode` `docs` `.github\agents`, `LCM_AI\.copilot\Rules`) is a directory symlink with a target relative to its folder, never a junction or absolute target, so a mounted image resolves it inside the image; a mounted baseline with junctions gets the same symlinks (junctions cannot be created there); link-creating tools create relative symlinks, checks accept both kinds and resolve relative targets; ignore entries for links carry no trailing slash.
- **RULE-REV-009** [judgement] If a finding changes the durable review contract: tell the operator before claiming completion (separate code change from pending governance change); update this policy in the same change set; sync `AGENTS.md` and the cross-reference (RULE-AUTH-002).
- **RULE-REV-010** [judgement] No AR review or commit gating without prior mechanical parsing (per INVARIANT-RULES syntax gate, incl. Go) and unit tests recorded in `Walkthrough.md`.
- **RULE-REV-011** [enforced: ADMINMODE at commit] Rule changes require `ADMINMODE = true` (member of SID `S-1-5-32-544`, independent of elevation); hidden state; `Make-Admin -Mode On|Off` for eligible users only; non-admin attempts audited; review submission enforces ADMINMODE for staged rule paths and logs user, SID, CRP, paths.
- **RULE-REV-012** [enforced: BCR tools] Review launchers MUST NOT kill or force-single operator BC windows or poll titles intrusively; MUST NOT silently use an older image: without a pin the newest completed `.mrimgx` (from disk), with a notice when it is not from today (date/file/drive); an operator pin (`bcr -Drive <X:>` / `-Image <file|date>`) holds the baseline identity across BCR, GoodMorning and mount steps until `bcr -UseDrive <X:>`, which clears the pin and reviews the newest backup file on that drive, unmounting an older baseline there first (RULE-REV-013); a pinned baseline no longer mounted is remounted when its image is known, else the pin is cleared with a notice; several baselines side by side on F: .. I:, tools never dismount or remount except for `-UseDrive` (else only the operator, RULE-REV-013), a new image goes to a free drive, none free = stop with the list; a baseline's date is only the backup file's time; a mounted image is recognised by the last `cm_activity.log` entry inside it (a key, never shown as a date), read from the drive (mounts outside LCM recognised), known facts in `LCM_Inventory/bcr_baselines.json` (current situation only), only drive check = volume label of D:; never relaunch while the recorded review window (process, start time, handle, drive) is open: refresh its `_LCM` tab (Full Refresh) instead; tag only the own window; same review = same compare roots, focused folder irrelevant.
- **RULE-REV-013** [enforced: BCR/dismount tools] Before dismounting a baseline drive (F:..I:) check mounted repos for modifications/markers; if found, interactive `[Y]/[N]` choice, non-interactive fail closed unless `-Force`/`-DiscardChanges`.
- **RULE-REV-014** [judgement] Ad-hoc `BCompare.exe`, custom diff scripts, Git-based or single-repo comparisons are PROHIBITED; the only valid comparison is `BCR` (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1` / `Invoke-MacriumDailyBcrBaseline.ps1`) at workspace root with the `_LCM` profile; if today's backup is not mounted, run BCR to mount or halt.
- **RULE-REV-015** [judgement] The physical storage on disk is the only source of truth; Git is advisory, a record of the disk state, never the reverse: no Git state (index, staged manifests, branch position, ahead/behind, Git alarms of hooks) is a gate or a precondition of correctness, and tools never make correctness depend on it. Hooks always run in full (never `--no-verify`) and report every finding; the quality checks they run (syntax, preflight, readiness) are findings to fix, not Git state (operator 2026-12-09 00:00:00, 2026-12-24 00:00:00).

---

<a id="methodefficiencypolicymd"></a>
## Rule #9: MethodEfficiencyPolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/MethodEfficiencyPolicy.md`

# File: MethodEfficiencyPolicy.md

Module: MethodEfficiencyPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/MethodEfficiencyPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Content-Since: 11.0.1  
Status: Authoritative  
Date: 2027-01-01 08:42:31

---
- **RULE-EFF-001** [judgement] Auto-accepted mechanical artifacts (no review gate): `**/data/artifacts/**`, `**/scratch/**`, `LCM_Inventory/data/inventory.json`, `LCM_Inventory/docs/INVENTORY_DASHBOARD.md`, `LCM_Inventory/data/baselines/*.json`, `LCM_Inventory/logs/*.log`, `*_Inventory/data/subsystem_inventory.json`, `*_Inventory/docs/SUBSYSTEM_DASHBOARD.md`, `*_Inventory/logs/*.log`, `*_Inventory/data/proposals/*.json`, `**/out/test_results.json`, routine test output, `.copilot/Logs/*.log`, `.agents/logs/*.log`.
- **RULE-EFF-002** [judgement] Changes to those artifacts never trigger tests or validation cycles. Bookkeeping (these artifacts incl. SQL ledger projections `*_Inventory/data/**/*.sql`, and ledger consistency checks such as bundle presence) never aborts a commit, push or lifecycle step: warn and correct mechanically. Administrative data (these artifacts, SQL projections, proposal blobs) MUST be committed with every commit of its repository; no gate or hook may block it.
- **RULE-EFF-003** [judgement] Never hand-edit `inventory.json`, `INVENTORY_DASHBOARD.md` or baseline snapshots; only CM tools (`Invoke-LCM_Audit.ps1`, `Create-LCM_Baseline.ps1`).
- **RULE-EFF-004** [judgement] In DOIT mode execute tool operations and edits directly, without chat planning pauses or per-tool confirmations, up to AR-BC (`BCR.cmd` / `Invoke-MacriumBcrReview.ps1`, RULE-REV-001/014; never past it); normal cycle via `Proceed` keeps interactive checkpoints; direct execution needs a Gate 0 Contract.
- **RULE-EFF-005** [judgement] Gates run tiers in order (Structure -> Formatting -> GovernanceLinks -> ElevationConsistency -> DocumentationFabric -> PesterSuite) and abort on the first structural failure; never dispatch tests whose prerequisites (elevation, modules, workspace links) are known to be missing.
- **RULE-EFF-006** [unchecked: reserved] Reserved.
- **RULE-EFF-007** [judgement] File-name search MUST use `es.exe` (preferably `LCM_Inventory/tools/Search-Everything.ps1`); direct `es.exe` allowed in interactive desktop sessions, not in Session 0 / scheduled tasks; wrapper fallback order `es.exe` -> Everything HTTP (8080) -> scoped `Get-ChildItem`; content search `es.exe content:` when the index is healthy, else `rg.exe`.
- **RULE-EFF-008** [judgement] Tool discovery queries the authoritative catalog `LCM_Inventory/data/tools/tools.db` first (via `Show-ToolIntents.ps1`); no broad unindexed grep across `.ps1/.psm1/.cmd` for signatures. The enforcement section states the same.
- **RULE-EFF-009** [judgement] Have an atomic goal before each tool call; resolve commands via `config/tool_intents.json`, the catalog or the database; never read tool source to discover how to run a tool; logs record name, arguments, outcome only.
- **RULE-ENV-003** [enforced: Test-RepoReadiness gate 3] No speculative `..` paths; anchor to `$PSScriptRoot`, `LCM_Inventory/DoT/` trampolines, or an explicit `Resolve-Path`/`Test-Path` preflight. References inside the git root never contain its absolute path: code derives the root from its own location (`$PSScriptRoot` / `__file__`) or, for payloads running outside the tree, from the machine variable `Git_Root`; DO commands are root-relative; docs root-relative, links relative to the document (between real locations); paths outside the root stay absolute; exceptions only as documented in `Test-LcmGitRootPaths.py` (readiness gate 3 fails otherwise); `data/`, `logs/`, `scratch/`, `out/`, bundles, `.copilot/History/` excluded.
- **RULE-EFF-010** [judgement] On execution, daemon or UI-to-daemon failures run the 5-stage triage (context whodunit -> dispatch/transport on port 9876 -> handler execution -> procedural/lifecycle correctness -> architectural escalation: stop and report); no speculative loops, stop after attempt 2.
- **RULE-EFF-011** (language-direction) [judgement] Python is the default for new tools; PowerShell tools are rewritten when touched, never big-bang; Go for daemon-class and performance-critical code; PowerShell only where unavoidable (elevation, registry, CIM, launchers, thin trampolines).
- Enforcement section: readiness runners treat logs/`out/` as non-invalidating; audit syncs may commit as `chore(audit)`/`chore(telemetry)`; direct execution mode applies under `DOIT` only - outside `DOIT`, CDR pauses (RULE-LCM-014) and Gate 0 pauses (RULE-GOAL-002) stay binding.

---

<a id="analysisgovernancepolicymd"></a>
## Rule #10: AnalysisGovernancePolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/AnalysisGovernancePolicy.md`

# File: AnalysisGovernancePolicy.md

Module: AnalysisGovernancePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/AnalysisGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.7  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-ANA-000** [judgement] Step 0 before any analysis level: compare the active rule source with `LCM_AI/.agents/rules/`; every host reads it through relative symlinks (RULE-REV-008 (7), RULE-AUTH-001): verify link resolution and content integrity. Record exactly `Check 0: OK` / `not found` / `mismatch`; not OK halts downstream comparisons; artifacts record paths, linkage, counts, marker.
- **RULE-ANA-001** [judgement] `ANALYZE` locks `READ_ONLY_ANALYSIS`: no file modification tools, destructive shell or Git mutation; model first (entities, state, actions/transitions, constraints); no code diffs or commit proposals. Expected in `suggested` and at CDR / AR pauses.
- **RULE-ANA-002** [judgement] Analysis output contract: (1) structured model; (2) evidence with tags `[VERIFIED: <file#line>]`, `[INFERRED]`, `[GAP: <missing>]`; (3) settled facts / retired hypotheses; (4) end with 2-3 options (A/B/C) and pause.
- **RULE-ANA-003** [judgement] Search depth <= 2 levels from the target component root; at most 3 primary matches per query; never traverse unrelated sibling repos.
- **RULE-ANA-004** [judgement] Only `IMPLEMENT` (or `do <ID>`) moves to `GOVERNED_IMPLEMENTATION`, bound to the settled path and an accepted Gate 0 Contract; no implementation CRPs during analysis.
- **RULE-ANA-005** [judgement] Circuit breaker: missing API/symbol, inaccessible path/dependency, or need to invalidate a verified consensus -> HALT, drop to analysis, emit the `### [ANALYSIS RESUMED] - Implementation Block Encountered` block (Encountered Block, Impact, Options A/B/C); record the failed assumption as a discrepancy; no reactive patch.
- **RULE-ANA-006** [judgement] Registers in `LCM_Inventory/data/session_state/active_session.json` (mirrored in `.agents/ACTIVE_SESSION.md`) / Control Hub: `LCM_OperatingMode`, `LCM_ActiveGate`, `LCM_SearchRadius` (<= 2), `LCM_SettledFacts`, `LCM_OpenHypotheses`, `LCM_CircuitBreaker`.
- **RULE-ANA-007** [judgement] Analysis artifacts needed later are retained in the session workspace `files/` (not temp), kept until disposal is requested or follow-ups finish; regenerated artifacts state timestamp, scope, method; provide a compact visualization preserving source locations.
- **RULE-ANA-008** [judgement] Definitions (`CON-nnn-Lnn`, steps `-Smmm`) are operator-editable; runs (`-Rnnn`) immutable; public parameter gates traceable; purpose comments are semantic evidence; internal control flow is navigational; parse limitations recorded, syntax failures halt; `if`/`elseif`/`else` branch records with kind, index, extent; presence-only checks are safety nets; `try`/`trap`/`switch` deferred.
- **RULE-ANA-009** [check: analysis-runs] Runs in `LCM_Inventory/data/analysis/history/`, definitions in `.../definitions/`; full provenance minimum; never overwrite (next `Rnnn`); presentation artifacts regenerable; major release M cleans unreferenced evidence older than M-2.

---

<a id="decisioncascadegovernancepolicymd"></a>
## Rule #11: DecisionCascadeGovernancePolicy.md
> **Category**: 2. Proposal, Review & Commit Lifecycle | **Canonical Source**: `.agents/rules/DecisionCascadeGovernancePolicy.md`

# File: DecisionCascadeGovernancePolicy.md

Module: DecisionCascadeGovernancePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/DecisionCascadeGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-DEC-001** [judgement] Automated evaluation runs through `Invoke-LcmDecisionGate.ps1`: Stage 0 deterministic pre-gate (YAML, scope, rule link integrity, elevation; hard violations exit 1), Stage 1 System-1 client `/v1/systemone` (<= 1500 ms, else Stage 2), Stage 2 deterministic gates (`Test-RepoReadiness.ps1` / `Test-GeneralReadiness.ps1`).
- **RULE-DEC-002** [judgement] Confidence < 0.85: never discard; show banner (ID, repo, LEV recommendation, confidence, `noul` reasoning); interactive choices [1] accept LEV, [2] operator override, [3] fall back to System-2.
- **RULE-DEC-003** [judgement] AR-A before AR-BC (BC5): tripartite proposal docs exist and match; `Walkthrough.md` has real test output; caveats/rationale (RULE-DOC-011); header timestamps current (RULE-DOC-010); rough edges -> semantic-delta restart (RULE-LCM-025).
- **RULE-DEC-004** [judgement] AR-A auto-bypass for low-significance mechanical changes (`[AR-A: BYPASSED] ...`) and minimal-testing cycles (`-MinimalTests` active, or `state: completed` with `test_scope: minimal`; `[AR-A: DEFERRED] ...`).
- **RULE-DEC-005** [enforced: push] At PUSH AR-A has zero bypass. With relief mode or minimal-test debt (`test_scope: minimal`, `quality_checks_deferred: true`), `Invoke-LCM_Push.ps1` offers [1] Force Requalification (visible numbered DAG with injected remediation steps), [2] Circumvent with audit receipt, [3] Continue, [4] Cancel. A successful push resets `review_granularity` -> `tight`, `flow_mode` -> `standard`, `always_proceed` -> false, `testing_mode` -> active, `minimal_tests` -> false.

---

<a id="powershellstandardspolicymd"></a>
## Rule #12: PowerShellStandardsPolicy.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/PowerShellStandardsPolicy.md`

# File: PowerShellStandardsPolicy.md

Module: PowerShellStandardsPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/PowerShellStandardsPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 11.0.0  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-PS-001** [judgement] Wrap anything that may be `$null`/scalar/array in `@(...)` before `.Count`, indexing or iteration (StrictMode).
- **RULE-PS-002** [check: approved-verbs] Exported functions use approved verbs (`Get-Verb`); legacy names only as `Set-Alias` + `Export-ModuleMember -Alias`.
- **RULE-PS-003** [check: colon-interpolation] A variable followed by `:` in a double-quoted string or inline command uses `${var}:`, `$($var):`, concatenation or `-f`; linter pattern `\$[a-zA-Z0-9_]+:(?!\/\/|[a-zA-Z])`.
- **RULE-PS-004** [check: pester-assertions] Pester v5 hyphenated assertions only (`Should -Be`).
- **RULE-PS-005** [check: strict-mode] Production scripts/modules start with `Set-StrictMode -Version Latest` and `$ErrorActionPreference = 'Stop'`.
- **RULE-PS-006** [judgement] Assign `$_` to a named variable in complex pipelines; library functions suppress unneeded output (`$null =`, `[void]`, `| Out-Null`); CLI/user scripts exempt for intended output; ASCII identifiers.
- **RULE-PS-007** [unchecked: runtime state] Admin-asserting tests check elevation in `BeforeAll`, skip or restrict to AST/schema checks when unprivileged (live runs via `Invoke-ElevatedTest.ps1`); `BeforeAll`/`AfterAll` only inside `Describe`/`Context`.
- **RULE-PS-008** [check: script-header] Header fields Module, Purpose, Path, Authors, Version, Date in the canonical comment-based help block (`.SYNOPSIS`, `.DESCRIPTION` with `Implementation Choices (<CRP-ID>)`, `.NOTES` Caveats); update Date on every modification; one version increment per review-acceptance commit (never on checkpoint commits, RULE-REV-001 (7)).
- **RULE-PS-009** [unchecked: runtime state] Mutating/diagnostic tools log to `<ToolName>-yyyyMMdd_HHmmss.log` in repo `logs/` or `LCM_Inventory/data/logs/lcm/` (fallback `$env:TEMP/lcm/logs/`), second precision, levels `[INFO] [WARN] [ERROR] [DEBUG] [ACTION] [SUMMARY]`, `[SUMMARY]` footer (tool, version, status, log path, timestamp), support `-ShowAll`/`-Detailed`.
- **RULE-PS-010** [check: help-switch] Standalone scripts declare `[Alias('h','?')][switch]$Help`, print full help and exit without mutation; declare admin dependencies (RULE-ELEV-007).
- **RULE-PS-011** [judgement] GUI/browser/editor/explorer/console launches route through the DO gateway (`LCM_Inventory\DoT\do.exe "<command>"`, `-elevated` for admin) to the Session 1 daemon on port 9876, else `Start-Process`; never in-process `Start-Process -Verb RunAs`. Installer exception (CRP-486): an installer elevates through `Invoke-LcmElevatedInstaller` (`LCM_Shared/Modules/Elevation.psm1`), which uses the daemon and raises a UAC prompt only when the daemon is absent or does not list the script, and only with an operator at the screen.
- **RULE-PS-012** [check: bare-if-argument] No bare `(if ...)` in arguments: pre-assign, `$(if ...)`, or ternary.
- **RULE-PS-013** [check: import-literalpath] `Import-Module -Name <path>`, never `-LiteralPath`.
- **RULE-PS-014** [judgement] NTFS permissions via inheritance on parent nodes; targeted `icacls`/`takeown` only where inheritance is broken, DENY exists, or `/L` is needed (directory links: junctions, symlinks); no whole-volume recursion.
- **RULE-PS-015** [check: colon-interpolation] Never `"$var:"`; brace-delimit, use `-f`, and use `$($obj.Prop)` for property access.
- **RULE-PS-016** [judgement] Inline/intermediate `pwsh -Command` multi-line or path-bearing code in single-quoted here-strings `@' ... '@`.
- **RULE-PS-017** [judgement] Read shared/synced files with `FileShare.ReadWrite`; write via `.tmp` + atomic move with >= 3 backoff retries.
- **RULE-PS-018** [judgement] Delete links/links only after reparse check via `.Delete()`, LSE or `cmd /c rmdir`; never naive `Remove-Item -Recurse -Force`.
- **RULE-PS-019** [check: no-windows-powershell] PS-001..018 apply equally to inline code; `pwsh` 7 only, never `powershell.exe`; PS7 operators preferred.
- **RULE-PS-020** [unchecked: runtime state] Dot-source class definition files before AST validation of scripts using custom types.
- **RULE-PS-021** [enforced: publish gate 3] Every created/modified `*.ps1`/`*.psm1`/`*.psd1`/test file passes `[System.Management.Automation.Language.Parser]::ParseInput()` with zero errors before handoff; no readiness claim without tests or parse.
- **RULE-PS-022** [check: backslash-escape] Never POSIX backslash escapes (`\$`, `\"`, `\n`); use single quotes, here-strings, `-f` or concatenation; `\$[a-zA-Z0-9_]`, `\$PSItem`, `\$_` fail gates.
- **RULE-PS-023** [check: null-on-left] `$null` always on the left of `-eq`/`-ne`.
- **RULE-PS-024** [check: no-should-process] Bare `[CmdletBinding()]`; no `SupportsShouldProcess`/`ConfirmImpact`; explicit logged in-code confirmation; remove lingering declarations when editing.
- **RULE-PS-025** [check: module-size] Model-Atom-Controller: Models (`*State.psm1`, `*Data.psm1`) persistence only; Atoms (`*Atoms.psm1`, `LCM_Shared/`) pure/idempotent, unit-testable; Controllers (`Invoke-*.ps1`, `Show-*.ps1`) orchestrate only; files over 500 lines externalize blocks into atoms; every new/refactored atom module gets `tests/*Atoms.Tests.ps1` (Pester v5).

---

<a id="powershellrulesmd"></a>
## Rule #13: PowerShellRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/PowerShellRules.md`

# File: PowerShellRules.md

Module: PowerShellRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/PowerShellRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-PSL-001** (no-interpolated-calls) [check: interpolated-call] No method calls inside interpolated strings.
- **RULE-PSL-002** (no-hidden-state) [judgement] No hidden pipeline or implicit variable use.

---

<a id="pythonrulesmd"></a>
## Rule #14: PythonRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/PythonRules.md`

# File: PythonRules.md

Module: PythonRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/PythonRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.4  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-PY-001** [check: python-flake8] No `f`-prefix on strings without placeholders (F541).
- **RULE-PY-002** [check: python-flake8] Imports before any use of the imported module.
- **RULE-PY-003** [check: python-flake8] No unused imports (F401). **RULE-PY-004** No unused local variables (F841).
- **RULE-PY-005** [check: python-utf8-stdout] Windows CLI scripts call `sys.stdout.reconfigure(encoding='utf-8')` right after `import sys`.
- **RULE-PY-006** [check: python-flake8] No unused exception variable names.
- **RULE-PY-007** [judgement] Cross-repo paths resolved deterministically relative to `__file__`.
- **RULE-PY-009** [check: python-flake8] 4 spaces per indentation level (PEP 8); takes precedence over the 2-space default (language deference).
- **RULE-PY-008** [judgement] Generating HTML/JS/CSS/JSON/SQL/shell: double-brace escaping in f-strings, inject data via `json.dumps()`, string concatenation instead of JS template literals, validate emitted output before writing.
- **RULE-PY-010** [enforced: registered interpreter] Interpreter only from tools.db table `runtimes` (`Get-LcmRuntime.py`; PowerShell `Get-LcmRuntimePath`; trampolines carry the absolute path); never bare `python`/`py`/`python3`/`pyw`; `python-venv` only when its packages are needed.
- Gates: `flake8` zero `E9,F63,F7,F82,F401,F541,F841`; `py_compile` clean in `Test-RepoReadiness.ps1`.

---

<a id="cmdrulesmd"></a>
## Rule #15: CMDRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/CMDRules.md`

# File: CMDRules.md

Module: CMDRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/CMDRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.4  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-CMD-001** (echo-control) [check: cmd-echo-off] Start with `@echo off`.
- **RULE-CMD-002** (errorlevel-handling) [judgement] Check outcomes with `if errorlevel 1` or `%ERRORLEVEL%`.
- **RULE-CMD-003** (cmd-encoding-layout) [check: cmd-ascii] ASCII only; CRLF line endings (newline-crlf); 2-space indentation for blocks.

---

<a id="jsonrulesmd"></a>
## Rule #16: JsonRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/JsonRules.md`

# File: JsonRules.md

Module: JsonRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/JsonRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.4  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-JSON-001** (json-layout) [enforced: publish gate 7] 2-space indentation (e.g. `ConvertTo-Json -Depth 5`); encoding and line endings per RULE-INV-016 and RULE-INV-015.
- **RULE-JSON-002** (schema-declaration) [unchecked: optional] Data files should declare `$schema` when applicable.
- **RULE-JSON-003** (json-ascii-keys) [check: json-ascii-keys] ASCII keys/identifiers; UTF-8 string values allowed.
- **RULE-JSON-004** (ordered-serialization) [judgement] Key-ordered serialization (`[ordered]@{}`), RULE-INV-003.
- **RULE-JSON-005** (json-comment-keys) [judgement] `_comment`, `//`, `description`, `notes` survive every parse/serialize (RULE-INV-017).
- Syntax gate: `ConvertFrom-Json`.

---

<a id="gorulesmd"></a>
## Rule #17: GoRules.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/GoRules.md`

# File: GoRules.md

Module: GoRules  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/GoRules.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 11.0.0  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-GO-001** (GO-1 Header) [judgement] Every `.go` file starts, before `package`, with the `/* === ... === */` block: FILE NAME, PACKAGE, DESCRIPTION, AUTHOR (`<author name>`), DATE CREATED, LAST MODIFIED, VERSION (`<MAJOR.MINOR.PATCH>`), GO VERSION (1.22+), ENCODING (UTF-8, no BOM), CHANGE LOG (`<YYYY-MM-DD HH:mm:ss> - <VERSION>: ...`).
- **RULE-GO-002** (GO-2.1 Errors) [judgement] Never discard errors from I/O, OS, process or network calls; wrap with `fmt.Errorf("<context>: %w", err)`; never use results or defer cleanup before `err == nil`; no `panic()` outside package init.
- **RULE-GO-003** (GO-2.2 Resources) [judgement] No `defer` inside loops; exit-time arguments in `defer func() { ... }()`.
- **RULE-GO-004** (GO-2.3 Memory/Types) [judgement] Never `&item` of a range variable (use `&items[i]`); JSON arrays from `make([]T, 0)`; types with `sync.Mutex`/`RWMutex` use pointer receivers.
- **RULE-GO-005** (GO-2.4 Windows) [judgement] Paths via `filepath.Join`; commands via `exec.CommandContext(ctx, name, args...)`; UTF-8 without BOM.
- **RULE-GO-006** (GO-2.5 Indentation) [enforced: gofmt] Hard tabs as enforced by `gofmt`; takes precedence over the 2-space default (language deference).
- Syntax gate (INVARIANT-RULES): `go vet` / `go build`.

---

<a id="displaystandardspolicymd"></a>
## Rule #18: DisplayStandardsPolicy.md
> **Category**: 3. Language & Coding Standards | **Canonical Source**: `.agents/rules/DisplayStandardsPolicy.md`

# File: DisplayStandardsPolicy.md

Module: DisplayStandardsPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/DisplayStandardsPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.1  
Content-Since: 11.0.1  
Status: Authoritative  
Date: 2027-01-01 13:46:20

---
- Reference standard: `LCM_Inventory/assets/CM_CONTROL_HUB_IMPLEMENTATION_0.html`.
- **RULE-DSP-001** [unchecked: display] Fonts: IBM Plex Mono (technical), IBM Plex Sans (UI). Canonical light tokens: `--canvas #edf1ef`, `--surface #ffffff`, `--surface-soft #f6f8f7`, topbar in the theme's surface colors, gold `#d8a840`, `--ink #172127`, `--muted #5d6b72`, `--line #ccd5d1`, `--line-strong #aab8b2`, blue/green/amber/red/violet with soft variants; no hardcoded colors.
- **RULE-DSP-002** [unchecked: display] Light mode default (canonical LCM light palette, RULE-DSP-001); Light/Dark switch persisted in `localStorage('lcm_theme')`, instant toggle in the topbar.
- **RULE-DSP-003** [unchecked: display] Topbar (theme of the whole tab, gold border, app switcher, live version pill, centered search, sync dot, theme/refresh/help/back); single control row; status rail `suggested -> in_progress -> verified -> in_review -> completed -> pushed` plus filter toggles for `held`, `withdrawn`, `rejected`, `superseded`.
- **RULE-DSP-004** [unchecked: display] Sticky headers; selected rows soft fill + 3px left indicator; optional two-row header (titles+sort / filters).
- **RULE-DSP-005** [unchecked: display] Lucide SVG icons with local bundle/fallback; 32px targets.
- **RULE-DSP-006** [unchecked: display] Tokenized search with `Column:value`, `Column:!value`, `!term` (`LcmTableEngine`); live match counter.
- **RULE-DSP-007** [unchecked: display] Print: `@page` margins, repeating `thead`, `break-inside: avoid`; headless Edge `--print-to-pdf`.
- **RULE-DSP-008** [unchecked: display] GUI dispatch to Session 1 via the DO gateway (`do.exe` / `do.cmd`, RULE-PS-011, RULE-ELEV-006); `Invoke-InteractiveDesktop.ps1` retired; no direct background `Start-Process`; artifacts container-agnostic (browser or IDE canvas); clean up own stale test windows, but never operator-owned Beyond Compare windows (`_LCM` profile, BCR sessions; RULE-REV-012).
- **RULE-DSP-009** [unchecked: display] WPF/WinForms dialogs mirror tokens; secret fields with show/hide; Escape closes; center on active monitor.
- **RULE-DSP-010** [unchecked: display] Tray apps: single-instance mutex, `Dispose()` on exit, STA thread.
- **RULE-DSP-011** [unchecked: display] Execution ledger timeline `suggested -> in_progress -> verified -> in_review -> completed -> pushed`; bulk cohort panel validates the whole selection.
- **RULE-DSP-012** [unchecked: display] Console tags `[INFO] [WARN] [ERROR] [ACTION] [SUMMARY]`; progress via `LCM_Shared/LcmProgressAtom.psm1`.
- **RULE-DSP-013** [unchecked: display] Keys: F5 refresh, Escape close, `/` or Ctrl+F focus search.
- **RULE-DSP-014** [unchecked: display] Per-Monitor DPI V2 for native GUIs; web min-width 1440px.
- **RULE-DSP-015** [unchecked: display] Static templates separate from JSON data; no large embedded blobs.
- **RULE-DSP-016** [unchecked: display] Show dual provenance `(LCM-Show: vX.Y.Z Template: vA.B.C)`; `v<M>.<m>.<p>` without `vv`; no static versions in templates; optional tool/SHA/mode context.
- **RULE-DSP-017** [unchecked: display] Display state invariant: no lifecycle state that differs from the ledger (`proposals.db` is the authority); every standard display shows time and source of its data (retained evidence: creation time); after a writing action reload data only after the write completed, else mark it stale; database data read live through the DO daemon (`/displays/data/<id>`, `/data/<view>`, data service), no render on a data change, only on a format change; file data keeps a renderer until it moves into a database.

---

<a id="documentationstandardspolicymd"></a>
## Rule #19: DocumentationStandardsPolicy.md
> **Category**: 4. Documentation & Subsystem Architecture | **Canonical Source**: `.agents/rules/DocumentationStandardsPolicy.md`

# File: DocumentationStandardsPolicy.md

Module: DocumentationStandardsPolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/DocumentationStandardsPolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 11.0.0  
Status: Authoritative  
Date: 2026-12-31 15:44:06

---
- **RULE-DOC-001** [enforced: Test-RepoReadiness gate 2] Every governed repo has `docs/Architecture.md` (end-user view, topology, Mermaid, entrypoints), `docs/Requirements.md` (normative constraints, prerequisites, MUST/MUST NOT), `docs/Implementation.md` (modules, cmdlets, signatures, schemas, test traceability).
- **RULE-DOC-002** [judgement] No conceptual bleed: code paths and signatures only in Implementation; Requirements = what, Implementation = how; top-level `README.md` is the executive summary and index.
- **RULE-DOC-003** [check: doc-header] General docs begin with the DOX header (`# Title`, Module, Purpose, Path, Authors, Version `M.Y.Z`, Status, Date). Rule files: YAML frontmatter (`name`, `description`, `globs`; path-scoped files also `paths:` with the same patterns, RULE-AUTH-004), then the DOX header. Rule files carry `Content-Since: <M.m.p>` after `Version:` (version since which the rule text is unchanged; set by `lcm_rule_drift.py`: text change -> Version, header-only change -> kept; untraced history `<= <version> (history before the move not traced)`).
- **RULE-DOC-003.1** [judgement] Proposal/specification contracts follow GoalFirstDesignPolicy; docs keep traceability to the accepted Gate 0 target; the binding core invariant "Cause no havoc: ask rather than invent or infer, and avoid unnecessary complexity" applies.
- **RULE-DOC-004** [check: install-readme] Repos that deploy payloads keep `install/Installation.md` (7 phases: prerequisites, layout, preflight, deployment, verification, servicing, rollback/uninstall); complex installs may use numbered sub-documents; no `README.md` in `install/`; foreign repos only as prerequisite assertions.
- **RULE-DOC-005** [enforced: version gate at commit] A new major version (`+1.0.0`) resets minor and patch to 0 for all modules, specs, scripts and manifests (`NewVersion = M.0.0`, e.g. 10.2.5 -> 11.0.0; per RULE-REV-007); release `+0.1.0` moves every LCM core component to `M.m+1.0` (patch reset); review-acceptance commit `+0.0.1` only for changed components (never checkpoint commits), never a change of the method version `M.m` (CRP-405, RULE-REV-007). Global baseline references (`.vscode/settings.json`, `.github/agents/Config.json`, agent profiles, DOX headers) point to the active baseline (outside the LCM core in the form of RULE-DOC-013); common governance lives in `.agents/rules/`, subsystem specifics in repository `docs/`.
- **RULE-DOC-006** [unchecked: history] At major release M flush transient logs, scratch and `Deletions/` older than M-2; never prune permanent evolution history (`{nn}_{Era}-Evolution/`, `{nn}_{Subject}_{MilestoneType}.md`, `Classification: permanent-evolution-history`).
- **RULE-DOC-007** [judgement] Optional `App: #` slicing with consistent sections across all three docs; split layout `docs/App#<N>-<Slug>/` directly under `docs/`; index table in root Architecture; Constituent Manifest Table per App; `App:` header annotation; App catalog = tables `apps` / `app_constituents` of LCM_Inventory `proposals.db`; cross-App only via registered contracts (table `app_contracts`); submodules are an App form; consolidation only by operator decision.
- **RULE-DOC-008** [judgement] No spec/architecture document may be replaced, condensed or lose sections without operator approval; outdated content is updated in place with a status line; removals of more than a few lines are proposed first and named in the commit message; superseded content stays reachable.
- **RULE-DOC-009** [judgement] Zero comment destruction across all file types incl. `*.go`; in-place correction allowed; JSON comment keys preserved; gates (`Test-LCMIncrementalGovernance.ps1`, `LCM_QualityGates.psm1`, `Test-ReviewCommitGate.ps1`) fail on deleted comment lines.
- **RULE-DOC-010** [check: doc-header] Any create/modify of a governed doc (`*.md`, `*.json`) updates its header `Date:` to the exact current `YYYY-MM-DD HH:mm:ss`; one version increment per commit cycle.
- **RULE-DOC-011** [enforced: completion documentation gate] Components changed under a CRP/BUG/FIX record `Implementation Choices (<CRP-ID>):` or `Rationale:` in the header; system/elevation/IPC code documents caveats in `.NOTES`/`Caveats:`; comment-based help stays in sync with signatures; spec decisions are absorbed into the tripartite docs before `COMPLETE`; (5) every review-acceptance commit (`COMPLETE`; not checkpoint commits, RULE-REV-001 (7)) that changes functional code carries the matching main-documentation change (Architecture, Requirements, Implementation, README, Installation, DataDesign; bundle = history; runtime such as `DoT/` and administration data are no documentation subjects; section-level detail); `COMPLETE` refuses otherwise unless a bundle states `Documentation impact: none (<reason>)` (`lcm_doc_check.py gate`); it also refuses while an Implementation Plan or Walkthrough of an item is still the scaffold placeholder, with or without `IMMEDIATELY`; `lcm_doc_check.py audit` locates every documentation-code discrepancy. (6) A change of a file listed in the Constituent Manifest of an App folder (`docs/App#*`) carries a change of that App's documents (or the statement of (5)), and each requirement of a touched App has a row in its "Requirements and tests" table naming existing tests; the same gate refuses otherwise. (7) Every item closes its Walkthrough with `## Closing` / `### Result` (result against each exit criterion, open points); `COMPLETE` refuses without it and adds the completion record (time, acceptor, commits) and the Specification status (`lcm_closing.py`, BUG-513).
- **RULE-DOC-012** [unchecked: runtime state] Repos with structured persistent databases keep `docs/DataDesign-<Domain>.md` (or `DataDesign.md`): full DDL, types, keys, CHECK/unique/referential constraints, dual-state projection (`*.db` git-ignored, `*.sql` committed), indexes, views, tooling inventory.
- **RULE-DOC-013** [unchecked: runtime state] Governed repositories outside the LCM core carry their own version for all components (a new repo `1.0.0`; never the LCM version); only the main docs (README, Architecture, Requirements, Implementation) reference the baseline: `Version: 1.0.0 (LCM Baseline: 10.8.4)`; a new LCM baseline changes only that reference; RULE-DOC-005 arithmetic applies to the LCM core.

---

<a id="subsystemgovernancepolicymd"></a>
## Rule #20: SubsystemGovernancePolicy.md
> **Category**: 4. Documentation & Subsystem Architecture | **Canonical Source**: `.agents/rules/SubsystemGovernancePolicy.md`

# File: SubsystemGovernancePolicy.md

Module: SubsystemGovernancePolicy  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/SubsystemGovernancePolicy.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.0  
Content-Since: 10.8.6  
Status: Authoritative  
Date: 2026-12-29 18:45:17

---
- **RULE-SUB-001** [unchecked: runtime state] A `subsystem` (classified in `data/inventory.json`) implements tripartite docs and `install/Installation.md` (not required where it shares an inventory per RULE-SUB-002 and is never installed as a bundle); root inventory tracks it at Git level only.
- **RULE-SUB-002** [unchecked: runtime state] Subsystems keep `data/subsystem_inventory.json` and `docs/SUBSYSTEM_DASHBOARD.md`, reconciled by `tools/Update-<Subsystem>Inventory.ps1`; telemetry runs are auto-accepted (RULE-EFF-001). Exception: a subsystem MAY share the inventory of `LCM_Inventory`, and of no other repository; it then keeps no own inventory, dashboard or update tool, and nothing of the shared inventory is copied or moved into it. Sharing: `General_Tools`.
- **RULE-SUB-003** [judgement] Physical disk operations target only disks validated by serial and model declared in the subsystem's `docs/Requirements.md`, run `Assert-DiskTargetSafety` (never Boot/System/PageFile), and need elevation plus explicit operator confirmation.
- **RULE-SUB-004** [judgement] Read-only auditor credentials in git-ignored `LCM_Inventory/secrets.json`; write access only via JIT ephemeral sessions held in RAM, never on disk or in logs; mutations via the 5-stage pipeline (snapshot -> BC visual payload gate -> atomic API dispatch -> tiered health polling -> rollback on failure).
- **RULE-SUB-005** [judgement] `cm_activity.log` gets macro milestones only; granular events in `<Subsystem>/logs/subsystem_activity.log` and `api_traffic.log`; regex-redact auth headers, tokens, passwords.
- **RULE-SUB-006** [judgement] Update engine extracts breaking changes and creates risk-ordered CRPs in `data/proposals/`; accepted CRPs form `data/bundles/BUNDLE-YYYYMMDD.json`; mandatory pre-update backup (abort on failure); execute under JIT auth with tiered polling and rollback.
- **RULE-SUB-007** [judgement] Subsystem internal registries (e.g. HA `.storage/`) are never mutated from outside; CM tools are read-only observers; corrections only by the operator in the subsystem UI.
- **RULE-SUB-008** [enforced: publish gate 7] Proposals about governed `LCM_*` repos live only in `LCM_Inventory`; no `Proposals/`, `DoT/`, `scratch/` in other `LCM_*` repos; governed list `LCM_AI`, `LCM_Inventory`, `LCM_Shared`, `LCM_Supervision`, `LCM_Supervision_Inventory`; the subsystem `General_Tools` (formerly `LCM_Tools`, not part of LCM) is governed by these rules and keeps its proposals in the same ledger, with no `Proposals/`, `DoT/`, `scratch/` of its own; disjunct subsystems (e.g. `HaSSD06` with `HaSSD06_Inventory`, `SystemConfiguration`) may keep their own stores.

---

<a id="macro-definitionsmd"></a>
## Rule #21: macro-definitions.md
> **Category**: 4. Documentation & Subsystem Architecture | **Canonical Source**: `.agents/rules/macro-definitions.md`

# File: macro-definitions.md

Module: macro-definitions  
Purpose: Compact canonical rules; rationale in docs/Rules/.  
Path: LCM_AI/.agents/rules/macro-definitions.md  
Authors: Rolf, Claude (Anthropic)  
Version: 11.0.2  
Content-Since: 11.0.2  
Status: Authoritative  
Date: 2027-01-01 10:08:46

---
## Convention

- Bare words are the only syntax; lifecycle actions have one name each (RULE-LCM-038), upper or lower case.
- Precedence: in `technical` mode, ASCII tags `[GOODNIGHT]` / `[GOODMORNING]` replace the protocol emojis of RULE-LCM-030.

## Macros

| Macro (aliases) | Primary target / meaning | Key rules |
|:---|:---|:---|
| `technical` | output mode | no prose, decoration, emojis, unicode; explicit structures |
| `user` | output mode | brief explanations, minimal formatting, concise |
| `S` | system-aligned mode | follow workspace rules, copilot profile, durable memory |
| `profile status` | report | durable memory, test suite, version alignment |
| `SwitchHost <host>` | `LCM_Inventory/tools/lcm_resume_host.py set <claude\|copilot\|antigravity>` | operator, or an AI host on operator instruction (RULE-LCM-030 (7)) |
| `GoodMorning` | `LCM_Inventory/tools/Invoke-LCM_GoodMorning.ps1 -Force [-AiHost <host>]` | operator, or an AI host on operator instruction (RULE-CTX-006); AI's first reply references the GoodNight timestamp; report attention items; changes only per RULE-LCM-030 (5) |
| `GoodNight [-Push]` (`goodnight`, `SaveAll`) | `LCM_Inventory/tools/Invoke-LCM_GoodNight.ps1 [-Push] [-AiHost <host>]` | operator, or an AI host on operator instruction; ends Quiescent (RULE-LCM-030 (6)); `-Push` = Git push with hooks, no publish |
| `learn <text>` (`/learn`) | `Save-AllSessionMemory.ps1 -Learn "<text>" -Author <AI>` | nothing else; review before push |
| `ToolExplorer` (`tools`, `ToolsExplorer`, `ShowTools`) | `LCM_Inventory/tools/Show-ToolsExplorer.ps1` | served only via `http://127.0.0.1:9876`; params `-Audience -Group -Subsystem -HaSSD06 -Role -Tool -Env -Filter -NoBrowser -NoLaunch -h` |
| `AnalyzeFailures` | `LCM_Inventory/tools/Invoke-FailureModeAnalysis.ps1` | missing anchor is an error; viewer via port 9876 |
| `ShowFailureAnalysis` | `LCM_Inventory/tools/Show-FailureAnalysis.ps1` | opens retained report, no rerun; port 9876 only |
| `set-tool-audience` | ToolExplorer / `Update-ToolCatalog.ps1` | metadata maintained interactively |
| `log` (`logs`, `lastlog`) | `tools/Show-LastLog.ps1 [-ToolName]` | |
| `BCR` (`bcr`) | BCR dispatcher for CRP/BUG, repo, `COH-<prime>` | omitted scope (primary form) resolves the one open cohort, else the implied cohort of `verified` / `in_review` items without confirmation, `in_progress` items named (do / WIP / hold); only `verified` -> `in_review` after handoff; dispatcher runs `BCR.cmd` (`Invoke-MacriumBcrReview.ps1`); exempt paths peek-only; BCR at any time, item optional, bare number accepted, no state refusal; `-Drive <X:>` / `-Image <file|date>` pin until `-Unpin`, `-ListBaselines`, never dismounts |
| `cohort <create\|add\|remove\|hold\|resume\|close>` | cohort management | one open cohort; prime member cannot be removed |
| `resume` | restore held CRP/BUG/cohort to active flow | restores `resume_state`, clears `held`; `cohort resume` only when no cohort is open |
| `complete` | review completion + local commit | exact scope or `all`; shows unreviewed live paths; closes BC window; never pushes |
| `FixDocumentation` | `LCM_Inventory/tools/Fix-Documentation.ps1 <scope> [-Apply]` | dry run default; explicit payloads only; BCompare review before commit |
| `publish` | `LCM_Inventory/tools/Invoke-LCM_Push.ps1 [-Repositories <repo>] [-OverwriteRemote]` | every repository ahead (held ones stay local); item pushed only when all its repositories are on the remote, narrower list widens; missing remote created private; `-OverwriteRemote` only for named repositories outside the LCM core |
| Managed `Show*` macros (CRP-280, synced from the tool catalog `data/tools/tools.db`) | e.g. `ShowCM` -> `Show-LcmControl.ps1`, `ShowDaemon`, `ShowLastLog`, `ShowActions`, `ShowRules`, `ShowRepos`, `ShowToolIntents`, `ShowAtoms`, `ShowHome` (home page of all standard displays, CRP-410), `ShowLiveReview` (guided live review page, CRP-419), `ShowStrategies`, `ShowSupervision`, `ShowPathPS`, ... | IDE-hosted display when supported; external browser only on explicit operator action |
| `step <ID>` | chat stepper of an item's review table: `LCM_Inventory/tools/lcm_review_table.py next` / `answer` (App 3) | the AI shows one row and records the operator's answer |
| `ar` (`AR`, `AnalyzeReasoning`) | reasoning/trace analysis | needs a host transcript provider |
| `tsr` | permanently retired workspace-wide | superseded by INV timestamp rules and RULE-DOC-010 |

---

<a id="workspace-agentsmd-directive"></a>
## Rule #22: Root AGENTS.md Directive
> **Canonical Source**: `AGENTS.md` (Root Workspace Controller)

# Lifecycle Model (LCM) Multi-Repository Governance

This root container operates under the **Lifecycle Model (LCM)** architecture. All child repositories inherit governance policies from `.agents/rules/`.

> [!NOTE]
> **Comprehensive Rule Matrix**: For full cross-repository details, rule codes, enforcement scripts, and child repository link mappings, see the authoritative [LCM Rules Cross-Reference Matrix](file:///LCM_AI/docs/LCM-Rules-Cross-Reference.md).

---

## 1. Quick-Reference Rules Index Table (Tri-Tier Governance Architecture)

All 21 canonical governance policies are organized into three functional tiers under `RULE-AUTH-004`: **Process** (lifecycle & gating), **Quality** (universal solution invariants), and **Language** (path-scoped syntax & compiler standards).

### 1.1 Process Governance Rules (`process/` — Always Active at Session Start)

| Rule File | Rule Identifiers | Domain | Scope | Core Invariant |
|:---|:---|:---|:---|:---|
| **[RuleAuthority.md](file:///.agents/rules/RuleAuthority.md)** | `RULE-AUTH-001` - `004` | **Governance Hierarchy** | Core Governance | Single physical source of truth (`LCM_AI\.agents\rules\`), `LCM_AI` dot-folders elsewhere only as links, multi-host adapter standard (Antigravity, Claude, Gemini, VS Code, Cursor), matrix synchronization, and Tri-Tier Rule Architecture (`RULE-AUTH-004`). |
| **[GoalFirstDesignPolicy.md](file:///.agents/rules/GoalFirstDesignPolicy.md)** | `RULE-GOAL-001` - `005` | **Goal-First Design** | Workspace-wide | Gate 0 target-state contracts, default no-havoc Non-Goal for ordinary evident work, explicit contracts for structural scope, traceability, and safeguard preservation. |
| **[ProposalReviewFlowPolicy.md](file:///.agents/rules/ProposalReviewFlowPolicy.md)** | `RULE-LCM-001` - `038` | **Proposal & Review Flow** | Workspace & Child Repos | Proposal-first intent, authoritative Specification acceptance at CDR, supplementary plans/walkthroughs, batch commands (`do`, `delete`, `defer`), Beyond Compare 5 review gate, dual-commit sync, publish is not push (readiness check of every published repository, `RULE-LCM-013` item 4), Dual-State lifecycle, CM plan archive, Unconditional Plan Review Gate & Anti-Auto-Proceed Invariant (`RULE-LCM-014`), intake gates (`BUG:`, `CRP:`), directional `PROCEED ALL`, 2-attempt loop breaker, credit exhaustion guards, Active App Context (`Workon: A#`), multi-App problem gating, automated tripartite synthesis on `COMPLETE`, Proposal Bundle Directory Architecture (`RULE-LCM-020`), Tool & Macro Synchronization Invariant (`RULE-LCM-021`), Atomic Edit Consolidation & Editor Review Safety Invariant (`RULE-LCM-022`), Minimal Tests Single-Cycle Execution Switch & State Reflection Invariant (`RULE-LCM-023`), Mandatory Pre-Handoff Verification & Zero-Assumption Testing Invariant (`RULE-LCM-024`), Temporary Specification Absorption & Semantic-Delta Restart (`RULE-LCM-025`), Explicit Control-Hub Target & Cohort Action Invariant (`RULE-LCM-026`), Strict Proposal Scope Boundary & Anti-Scope-Creep Invariant (`RULE-LCM-027`), Question Response & Anti-Overreaction Invariant (`RULE-LCM-028`), Boundary Ambiguity & Alternatives Invariant (`RULE-LCM-029`), Session Quiescence & GoodNight / GoodMorning Protocol Invariant (`RULE-LCM-030`), Context Absorption, Reverse-Ticket Invariant & Guaranteed Learned-Advice Retirement (`RULE-LCM-031`), Fix Completeness, Defect-Driven Rule Reconciliation & Operator Disclosure Invariant (`RULE-LCM-032`), Diagnostic Triage Protocol (`RULE-LCM-033`), and LCM Inventory Centralization for Governed Proposals Invariant (`RULE-LCM-034`), and live tests offered as choices (`RULE-LCM-036`), item states shown with review tables (`RULE-LCM-037`), one name per action (`RULE-LCM-038`). |
| **[ReviewCommitGovernancePolicy.md](file:///.agents/rules/ReviewCommitGovernancePolicy.md)** | `RULE-REV-001` - `016` | **Commit Gating & Review** | Governed Repos & Root | Disk is the only source of truth, Git is advisory and never a gate, hooks always run and report (`RULE-REV-015`, CRP-445). Mandatory review-gated review-acceptance commits (`ACCEPTED`; checkpoint commits of GoodNight and push bookkeeping record the disk state only, no review statement, no lifecycle or version change, `RULE-REV-001` item 7, CRP-406), AR visual review with 2 authorized bypass exceptions (explicit operator `IMMEDIATELY`/`FORCE` instruction, or critical loop-preventing bug with max 2 attempts), LCM method version `M.m` for every LCM core component with a per-component patch digit (`+0.0.1` on the review-acceptance commit for changed components, tools included; release `+0.1.0` resets the patch digit; major `+1.0.0`) per `RULE-REV-007` (CRP-405); version alignment corrections never need a CRP or BUG, `RULE-REV-007` item 4), reproducible local composite BCompare baselines using time-aligned link-authority rules snapshots, policy-discovery disclosure, readiness quality gate pass, audit receipts in `LCM_Inventory/data/reviews/`, Zero-Assumption Pre-Review Gate Verification Invariant (`RULE-REV-010`), ADMINMODE rule change authorization (`RULE-REV-011`), Review Tool Window Non-Interference, Title Neutrality, Baseline Currency, Operator Pin & Baseline Re-Creation Prohibition Invariant (`RULE-REV-012`, CRP-397), Baseline Modification Detection & Interactive Dismount Choice Guardrail (`RULE-REV-013`), and Prohibition of Ad-Hoc / Git-Based BCompare Invocations & Exclusivity of BCR Invariant (`RULE-REV-014`). |
| **[AnalysisGovernancePolicy.md](file:///.agents/rules/AnalysisGovernancePolicy.md)** | `RULE-ANA-001` - `006` | **Analysis Governance** | Workspace & Gemini Sessions | Intent wake words (`ANALYZE` / `IMPLEMENT`), read-only tool lock, provenance tagging (`[VERIFIED]`, `[GAP]`), search radius fence ($\le 2$), Circuit Breaker protocol (`[ANALYSIS RESUMED]`), and runtime state transparency. |
| **[DecisionCascadeGovernancePolicy.md](file:///.agents/rules/DecisionCascadeGovernancePolicy.md)** | `RULE-DEC-001` - `005` | **Decision Cascade & Docs** | Workspace-wide & Child Repos | System-1/System-2 Decision Cascade architecture, Sub-85% Low-Confidence Operator Triage Invariant (`RULE-DEC-002`), Standalone AR-A Documentation Checkpoint (`RULE-DEC-003`), automated AR-A bypass conditions for low-significance changes and minimal-tests cycles (`RULE-DEC-004`), and Pre-Push Clean State & Relief Switch Reset Invariant (`RULE-DEC-005`). |
| **[RepositoryContextPolicy.md](file:///.agents/rules/RepositoryContextPolicy.md)** | `RULE-CTX-001` - `006` | **Context Scoping** | Child Repositories | Strict repository boundary separation, deterministic relative path resolution, global configuration reading (`LCM_Inventory/config.json`), and the GoodMorning session start, run by the operator or on operator instruction by an AI host (`RULE-CTX-006`, CRP-350). |
| **[ElevationPolicy.md](file:///.agents/rules/ElevationPolicy.md)** | `RULE-ELEV-001` - `007` | **Security & Privileges** | Workspace-wide | Least-privilege execution default, elevated script runner delegation, auto-detection of privileged commands, tool elevation permission (yes/no plus permitted elevated actions, admin user), elevated console non-auto-close invariant, automated privilege-aware execution/elevation interception, caller admin dependency disclosure & anti-staleness invariant, and elevation on request with kept permissions and agent activation (CRP-511). |
| **[SubsystemGovernancePolicy.md](file:///.agents/rules/SubsystemGovernancePolicy.md)** | `RULE-SUB-001` - `008` | **Subsystem Architecture** | Subsystem Repositories | Disjunct domains, own subsystem inventories or the shared `LCM_Inventory` one, JIT ephemeral tokens, host safety hardware interlocks, log segregation, Update-Gate & CRP bundling, central registry non-mutation invariant, and LCM Inventory Exclusivity & Proposal Directory Invariant (`RULE-SUB-008`). |
| **[macro-definitions.md](file:///.agents/rules/macro-definitions.md)** | `MACRO-DEFS` | **Operator Macros** | Interactive Shell | Antigravity IDE bare-word standard (`ToolExplorer`, `ShowTools`, `tools`, `ar`, `bcr`, `COMPLETE`, `PUSH`), persistent `TimestampHeaderRule` (legacy `@tsr` retired), `@RULEAUTH`, `@ml`. |

### 1.2 Solution Quality & Documentation Invariants (`quality/` — Universal Invariants)

| Rule File | Rule Identifiers | Domain | Scope | Core Invariant |
|:---|:---|:---|:---|:---|
| **[InvariantRules.md](file:///.agents/rules/InvariantRules.md)** | `INVARIANT-RULES` | **Core Formatting & Output** | Workspace-wide | Question Response Invariant, Boundary Ambiguity & Alternatives Invariant, determinism, reproducibility, ASCII default, 2-space indentation, LF newlines (CRLF only for cmd/bat/reg/VBA), UTF-8 without BOM, zero-assumption testing, mandatory pre-handoff syntax/AST validation, Comment & Documentation Preservation Invariant, Universal Header Modification Timestamp Invariant, Single-Commit Version Increment Invariant, Language Deference Hierarchy (generic formatting yields to language rules), open matters named in chat (`RULE-INV-023`) and self-contained Next step line (`RULE-INV-024`). |
| **[LanguagePolicy.md](file:///.agents/rules/LanguagePolicy.md)** | `LANGUAGE-POLICY`, `RULE-LANG-001` - `005` | **Localization & Naming** | Global Workspace | English-always invariant for code, comments, documentation, filenames, and commit messages. |
| **[DocumentationStandardsPolicy.md](file:///.agents/rules/DocumentationStandardsPolicy.md)** | `RULE-DOC-001` - `013` | **Documentation Standards** | All `*.md`, `docs/`, `install/` | Tripartite specifications (`Architecture.md`, `Requirements.md`, `Implementation.md`), universal `install/Installation.md` runbook, DOX metadata headers (rule files: `Content-Since`), `M.Y.Z` major parity, $M-2$ retention horizon, App-Centric Modular Architecture (`App: #`) with Constituent Manifests & Contract Governance, Comment & Documentation Preservation Invariant (`RULE-DOC-009`), Mandatory Modification Timestamp Update Invariant (`RULE-DOC-010`), Implementation Choices, Rationale & Caveats Synchronization Invariant, main documentation follows every commit with a COMPLETE gate, App folders for their own files and requirement-to-test table (`RULE-DOC-011`, BUG-403, CRP-506, closing section BUG-513), Data Design Specification Standard (`RULE-DOC-012`), and Repository Version and LCM Baseline Reference (`RULE-DOC-013`: own repository version, e.g. `1.0.0`; main docs reference `(LCM Baseline: x.y.z)`). |
| **[MethodEfficiencyPolicy.md](file:///.agents/rules/MethodEfficiencyPolicy.md)** | `RULE-EFF-001` - `011`, `RULE-ENV-003` | **Method Efficiency** | CM Telemetry & Evidence | References inside the git root relative to it (`RULE-ENV-003`, CRP-371), auto-acceptance of mechanical evidence (incl. SQL ledger projections), zero-test cascade on telemetry, bookkeeping never aborts a commit or push and is committed with every commit (`RULE-EFF-002`), short-circuit on quality gate failures, DOIT autonomous execution velocity, search dispatch routing (`Search-Everything.ps1`/`rg.exe`), tool catalog discovery, zero speculative relative pathing, and Anti-Code-Reading & Direct Goal Execution Invariant (`RULE-EFF-009`), Python as default language (`RULE-EFF-011`). |

### 1.3 Language-Specific Standards & Presentation (`lang/` — Path-Scoped)

| Rule File | Rule Identifiers | Domain | Scope | Core Invariant |
|:---|:---|:---|:---|:---|
| **[PowerShellStandardsPolicy.md](file:///.agents/rules/PowerShellStandardsPolicy.md)** | `RULE-PS-001` - `025` | **PowerShell Standards** | All `*.ps1`, `*.psm1`, `*.psd1` | StrictMode `@(...)` wrapping, Microsoft approved verbs (`Get-Verb`), colon-safe string interpolation, test elevation gating, header metadata & date maintenance, structured logging, `-h` help, interactive desktop dispatch routing, prohibition of bare inline `(if ...)`, `Import-Module -Name`, Smart Inheritance propagation, variable string interpolation & colon boundaries, Mandatory Pre-Handoff AST Syntax Gate (`RULE-PS-021`), Prohibition of POSIX/Bash Backslash Escaping (`RULE-PS-022`), Left-Side Null Equality Comparison Invariant (`RULE-PS-023`), Prohibition of Implicit Confirmation & SupportsShouldProcess (`RULE-PS-024`), and Model-Atom-Controller (MAC) Modular Implementation Invariant (`RULE-PS-025`). |
| **[PowerShellRules.md](file:///.agents/rules/PowerShellRules.md)** | `POWERSHELL-RULES` | **Scripting Standards** | PowerShell code | StrictMode Latest, `$ErrorActionPreference = 'Stop'`, explicit CmdletBinding. |
| **[PythonRules.md](file:///.agents/rules/PythonRules.md)** | `RULE-PY-001` - `010` | **Python Standards** | All `*.py` | No redundant f-strings (`F541`), strict import ordering, zero unused imports/variables (`F401`/`F841`), Windows UTF-8 stdout reconfiguration, template/JS interpolation safety, and 4-space indentation deference. |
| **[GoRules.md](file:///.agents/rules/GoRules.md)** | `LCM-RULE-GO-001` | **Go Standards** | All `*.go` | Mandatory file header block, explicit error handling and control flow, resource discipline, memory/slice/type rules, Windows platform rules, and hard tabs deference (`gofmt`). |
| **[CMDRules.md](file:///.agents/rules/CMDRules.md)** | `CMD-RULES` | **Windows Batch** | `*.cmd`, `*.bat` | Explicit echo control (`@echo off`), errorlevel verification, ASCII character sets. |
| **[JsonRules.md](file:///.agents/rules/JsonRules.md)** | `JSON-RULES` | **Data Serialization** | `*.json` | UTF-8 without BOM, 2-space indentation, `$schema` references, and comment preservation invariant. |
| **[DisplayStandardsPolicy.md](file:///.agents/rules/DisplayStandardsPolicy.md)** | `RULE-DSP-001` - `017` | **UI & Display Standards** | All UI Displays, Dashboards & GUIs | Canonical LCM Light Mode default palette & typography (`IBM Plex Mono/Sans`, `CM_CONTROL_HUB_IMPLEMENTATION_0.html`), Topbar & Status Rail architecture, Lucide vector icons, WPF/WinForms desktop GUIs, print-to-PDF paged media, theme persistence, desktop dispatching, IDE Canvas forward-compatibility, test window hygiene, dynamic tool versioning, and the display state invariant (ledger authority, time and source of the data, read-after-write, live database data). |

---

## 2. Rule Discovery Architecture
- **Canonical Hub**: `LCM_AI\.agents\rules\` (21 authoritative rule files organized into Process, Quality, and Language tiers; physical owner & primary commit gate).
- **Root & Child Discovery**: Root `.agents` links to `LCM_AI\.agents` via a relative directory symlink (`RULE-REV-008` item 7: workspace links are relative symlinks so a mounted baseline resolves them inside the image), eliminating root commit churn. Every governed child repository links `.agents` to this hub the same way (`..\LCM_AI\.agents`), guaranteeing 100% rule discovery whether opening the workspace root or an individual repository folder.
- **One Rule Set For Every Host (CRP-339)**: every AI host reads the same compact canonical rules (Claude Code through the relative symlink `LCM_AI\.claude\rules` -> `..\.agents\rules`); there are no host projections. Host mechanics live in one binding file per host, keyed by rule ID: Antigravity [`LCM_AI/.agents/hosts/Antigravity.md`](file:///LCM_AI/.agents/hosts/Antigravity.md), Claude Code `LCM_AI/.agents/hosts/Claude.md` (imported by `CLAUDE.md`). Rationale, history and examples (non-normative) are in `LCM_AI/docs/Rules/<Policy>.md`.
- **Frontmatter (RULE-AUTH-004)**: always-active files carry `globs: "*"` and no `paths:`; path-scoped language files carry `globs:` and `paths:` with the same workspace-relative patterns (`**/*.ps1`).

---

## 3. Durable Memory & System Troubleshooting Context
- **Active Troubleshooting Thread**: Mouse focus/flicker investigation & background services isolation.
- **Logitech Suppression Status**: Audited against `KillLogitechUpdateFull.ps1` (54/54 items 100% enforced, 0 reversions).
- **Authoritative System Restore Tool**: [`tools/Restore-SystemSettings.ps1`](LCM_Inventory/tools/Restore-SystemSettings.ps1).
- **Active Session State File**: [`.agents/ACTIVE_SESSION.md`](.agents/ACTIVE_SESSION.md).
- **Session continuity (RULE-CTX-005, RULE-CTX-006, RULE-LCM-030)**: at session start read `.agents/ACTIVE_SESSION.md` (all host blocks), `.agents/ACTIVE_CONTEXT.md` and `.agents/LEARNED_ADVICE.md`; Accepted learned advice is binding for every host, an entry that is not followed is named with its reason; `/learn <text>` -> `Save-AllSessionMemory.ps1 -Learn "<text>" -Author <Host>`, accepted by the contributing host (`Invoke-LearnedAdviceReview.ps1 -Accept`); host-native memory holds pointers only; at session end the host updates only its own block of `ACTIVE_SESSION.md`. Host mechanics: [`LCM_AI/.agents/hosts/Antigravity.md`](file:///LCM_AI/.agents/hosts/Antigravity.md).

---

<a id="workspace-geminimd-directive"></a>
## Rule #23: Root GEMINI.md Directive
> **Canonical Source**: `GEMINI.md` (Gemini Directive)

<!-- Governed by root LCM standard: AGENTS.md -->
# GEMINI.md - LCM Governance Directive

This workspace is governed by the Lifecycle Model (LCM) framework.
See authoritative rules in `.agents/rules/`, [`AGENTS.md`](file:///AGENTS.md), and the [`LCM-Rules-Cross-Reference.md`](file:///LCM_AI/docs/LCM-Rules-Cross-Reference.md).

