---
name: LearnedAdvice
description: Knowledge gained in sessions, kept for subsequent AI sessions, governed by RULE-CTX-005.
globs: "*"
---
# Learned Advice

Knowledge gained in sessions, by the operator or by any AI, kept so the next session starts with it. Part of the hand-over set with [ACTIVE_CONTEXT.md](./ACTIVE_CONTEXT.md) (workspace state). Governed by RULE-CTX-005.

How it works:
- **New advice is always added at the top** of the relevant section (newest first).
- **Non-Removal Invariant**: Unless an advice entry was actively corrected via a formal proposal (`requires crp-nnn`) and properly codified as an enforceable rule, gate, or reliable contract, it `MUST NOT` be removed. Removal can happen in the middle of a section only when accompanied by explicit CRP documentation.
- **AI Observance & Non-Ignorance Invariant**: Every insight in this file `MUST` be actively taken up and followed by the AI. If an entry is ever ignored for a specific action, the AI `MUST` provide an explicit comment stating that it is being ignored and providing the concrete reason.
- `/learn <text>` (operator or AI) adds a **candidate** at the top of the Candidates section; the contributing host accepts it right away (`-Accept`). Learned advice is administrative data: it needs no operator review and never blocks a push; a push is maintenance and backup, not a publication (BUG-383).
- Every accepted change to how learned advice works is reflected here in the same change set. An entry that contradicts an accepted decision or rule is marked `[CONTRADICTS: <source>]` (marking is not removal); GoodMorning reports each marked entry until it is resolved (BUG-383).
- **Accepted** entries are binding for every AI. Entries marked `[->rule]` are to be moved into the rules.
- Tool: `LCM_Inventory\tools\Invoke-LearnedAdviceReview.ps1` (list, accept, reject, promote; `-Check` is informational only).

## Accepted

- **2026-11-09 00:00:00** (Caller Admin Dependency Disclosure & Anti-Staleness): Whenever a caller tool invokes or relies upon an admin-mode tool, it `MUST` declare that dependency in its `-h` / `-Help` usage reference and header block. Conversely, when no longer needed, the caller `MUST` purge that dependency immediately to avoid stale elevation assumptions (`RULE-ELEV-007`, `RULE-PS-010.3`).

### Working agreement
- General preference (operator 2026-12-30): on a timeout do not stop the wait at once; pause and keep waiting until the operator decides to wait no longer (BUG-502 for do.exe). (2026-12-30 15:40:32, Claude)
- Every proposal is registered in the ledger at once, as suggested at least; there is never an unregistered proposal or a CRP draft outside its bundle (scratch copies and drafts included) (operator 2026-12-24 00:00:00). (2026-12-24 00:00:00, Claude)
- DO gateway: LCM_Inventory\DoT\do.exe (do.cmd) posts /execute to the daemon on 127.0.0.1:9876 (Session 1) and works from an AI host shell; check reachability with "do.exe status" and "do.exe whoami -sync"; telemetry with "do log", "do stats" and data/logs/do/last_do.json; admin tools with -elevated per tools.admin in tools.db (RULE-ELEV-006, RULE-EFF-007) (operator 2026-11-13 00:00:00, moved from Claude memory 2026-12-24 00:00:00). (2026-12-24 00:00:00, Claude)
- When proposing an input for the chat inbox (Next step line with lettered options), name the option being proposed, normally the recommendation (e.g. "A (recommended)"), so the operator can answer with that letter (operator 2026-12-24 00:00:00). (2026-12-24 00:00:00, Claude)
- Module headers, comment-based help, -h help blocks and code comments are documentation like docs/: every source code change checks them in each changed file and corrects every statement that no longer applies (help sections, feature lists, stale comments) in the same change; a change is not complete while one of them is stale (operator 2026-12-22 00:00:00). (2026-12-22 00:00:00, Claude)
- Author lines (DOX headers, CRP YAML, learned advice): the operator is always named first; an AI host adds its name only if it changed something, ahead of other AI hosts (operator 2026-11-14 00:00:00). (2026-12-20 00:00:00, Claude)
- A repository "ahead" only because LCM tooling made its own administrative commit (ledger SQL projection, bookkeeping, GoodNight checkpoint) is by design: never report it, never list it as attention item (operator 2026-12-15 00:00:00). (2026-12-20 00:00:00, Claude)
- Problems that block progress and need no critical design change are BUG level: combine them into one BUG and fix in DOIT without an options round (operator 2026-11-15 00:00:00). (2026-12-20 00:00:00, Claude)
- Chat output = actions, short reasoning, results and questions; diffs, full texts, long tables and step evidence belong in logs and files, not in chat (operator 2026-11-15 00:00:00). (2026-12-20 00:00:00, Claude)
- Vocabulary: "commit" = only the Git action (checkpoint, no acceptance); "accept" = the operator accepts the review, which fulfils the precondition of the review-acceptance commit (COMPLETE); "publish" = push with the full rule checks (operator 2026-12-15 00:00:00). (2026-12-20 00:00:00, Claude) [RECOGNIZED: BUG-497 -> RULE-REV-001]
- Line endings are fixed quietly (Repair-LcmLineEndings.py), never reported as a finding or question (operator 2026-11-16 00:00:00). (2026-12-20 00:00:00, Claude)
- Flow and call-graph diagrams (Mermaid) belong in the repository's docs/Implementation.md, use-case diagrams in docs/Requirements.md, not only in proposal bundles (operator 2026-11-17 00:00:00). (2026-12-20 00:00:00, Claude)
- Do mechanical steps yourself (test sessions, dry runs, CLI checks); never give the operator copy-and-paste chores; bring only real decisions (operator 2026-11-13 00:00:00). (2026-12-20 00:00:00, Claude)
- Durable wording: documents and comments name the lasting dependency or target, never a transitional mechanism already decided to go away (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Efficiency: agreed instructions run straight through; no repeated tests without reason; no new tickets unless unavoidable; the number of open items must go down (operator 2026-11-20 00:00:00). (2026-12-20 00:00:00, Claude)
- In chat, never refer to live-test observations or open items by bare codes (O14, Q2); write what they are in plain words, a code may follow in brackets (operator 2026-12-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Git trouble during a completion (index leftovers, staged manifests, link writes) is fixed inside the running item, never registered as a new CRP or BUG (operator 2026-12-13 00:00:00). (2026-12-20 00:00:00, Claude) [RECOGNIZED: BUG-497 -> RULE-LCM-010]
- IMMEDIATELY and FORCE are orders: carry out the change without conditions; when the tool path fails, fix the tool inside the same item; never downgrade to options (operator 2026-12-13 00:00:00). (2026-12-20 00:00:00, Claude)
- JSON files that mirror SQLite tables (proposals.json, tool_catalog.json) are never used again and are deleted physically; the tables win any dispute (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Language direction: Python is the default for new tools; PowerShell tools are rewritten in Python when touched, never big-bang; Go for daemon-class and performance-critical code; PowerShell only where unavoidable (elevation, registry, CIM, launchers, thin trampolines) (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- LCM has four parts by responsibility: LCM_AI (methodology, rules), LCM_Inventory (CM engine, ledger), LCM_Shared (shared atoms), LCM_Tools (governed bucket of simple tools); LCM_Supervision is the home of use cases, with its inventory LCM_Supervision_Inventory (operator 2026-11-15 00:00:00, 2026-12-20 00:00:00). (2026-12-20 00:00:00, Claude)
- Work stepwise; ask at most 1-3 questions per turn, each with lettered alternatives; end every session-closing reply with a "Next step" line (operator 2026-11-13 00:00:00). (2026-12-20 00:00:00, Claude)
- Operator live tests are offered as a confirmable list of choices, each naming action and expected result, with catalog trampoline names (never script paths); mechanical tests are the AI's (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Never remove columns from rows of the ledger or any table, not even to compact archived items; archive by marking the full row (operator 2026-11-18 00:00:00). (2026-12-20 00:00:00, Claude) [RECOGNIZED: BUG-497 -> RULE-LCM-035]
- The closing "Next step" line restates every open question with its lettered choices in short form, so the operator never has to scroll back (operator 2026-11-20 00:00:00). (2026-12-20 00:00:00, Claude)
- Launch BCR once when items reach AR-BC; while the review window is open, corrections show up in Beyond Compare by themselves; never refresh or relaunch per change (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- A failing test without a requirement behind it is no defect: never register a BUG from such a test; bugs come from live scenario tests (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Never ask trivial questions, questions about lifecycle states (hold, reset, leave) or facts already in the data (GoodMorning output, ledger, ACTIVE_SESSION); decide, act, report in one line; take the cheapest route to close an item (operator 2026-11-20 00:00:00). (2026-12-20 00:00:00, Claude)
- Old checks are no authority: never use old readiness gates or tests as the yardstick for new rules; derive checks from the rule IDs, question or rebuild old gates instead of only making them pass (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Operator review practice: BCR (live D: against the mounted Macrium baseline) with priority filtering; Gate 0 reviews the Specification only, AR the implementation; the operator's live tests find the real errors, automatic checks are pre-tests (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- No background agents for LCM work: they cannot be watched or steered and their changes land in the open review; work in the main session or in a separate visible session (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Presentation of work steps: outcome first, details grouped by purpose, evidence as numbers, unchecked items named, own decisions in one line; canonical description LCM_Supervision/docs/LCM-Use-Case-Overview.md section 4 (operator 2026-11-20 00:00:00). (2026-12-20 00:00:00, Claude)
- When an item is pushed or accepted, remove every ACTIVE_CONTEXT / ACTIVE_SESSION remark or attention item that only waited on it, without asking (operator 2026-12-01 00:00:00, RULE-LCM-031 (4)). (2026-12-20 00:00:00, Claude)
- Register pending work in the same turn: every decision or finding goes into the ledger or the bundle open items at once; chat is not durable, the operator forgets pending work, the AI must never (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- Rules are ideals: read a rule by its evident intent; no clarification questions about literal edge cases when the sensible reading is obvious (operator 2026-11-14 00:00:00). (2026-12-20 00:00:00, Claude)
- Search before asking: before any question about existing behaviour, look in the owning module, the tool catalog and the tests for an existing function (operator 2026-11-19 00:00:00). (2026-12-20 00:00:00, Claude)
- The operator's IDE is VS Code Insiders: open files for the operator with code-insiders, never code; document review runs in BC through BCR at any time, not only at AR (operator 2026-12-10 00:00:00). (2026-12-20 00:00:00, Claude)
- Wording: say "column(s)" for the entries of a record or table, never "field(s)"; in table designs the column holding a column's name is column_name (operator 2026-11-20 00:00:00). (2026-12-20 00:00:00, Claude)
- Do not repeat the core invariant ("Cause no havoc: ask rather than invent or infer, and avoid unnecessary complexity") as a "Default Non-Goal" line in new specifications: RULE-GOAL-002 makes it apply without separate prose. Explicit Non-Goals list only item-specific exclusions. Existing bundles stay unchanged (operator 2026-12-15 00:00:00). (2026-12-15 00:00:00, Claude)
- A commit is a checkpoint of the disk state, not a review statement (operator 2026-12-15 00:00:00). GoodNight commits everything so the state is not forgotten; unverified work stays unverified after such a commit. Review dispositions (BCR, AR) and quality gates are separate matters and are never implied or bypassed by a checkpoint commit. (2026-12-15 00:00:00, Claude)
- Never hide the output of a governed lifecycle action (no Out-Null): a completion that ran unintended must be visible at once. (Kept from the -StagedOnly completion entry, which was removed by CRP-406: -StagedOnly retired, completion commits what the disk holds.) (2026-12-09 00:00:00, Claude; revised 2026-12-15 00:00:00, Claude)
- New governed repository checklist (until an onboarding tool exists): root .gitignore entry /<Repo>/; .agents link to LCM_AI/.agents; LCM_Inventory/tools/lcm_junction_guard.py --install-hooks (.githooks link, core.hooksPath) and --apply (link guard; otherwise every pre-push raises the link guard alarm); Invoke-LCM_Audit.ps1 for inventory.json; repository version = active LCM version (PUBLISH refuses non-converged governed repos); first push needs an upstream branch. (BUG-399, 2026-12-09 00:00:00) (2026-12-09 00:00:00, Claude)
- Recursive file walks over a repository (Python Path.rglob, os.walk, Get-ChildItem -Recurse) follow the .agents and .githooks links into LCM_AI; a bulk rewrite then edits the canonical rules and the shared hooks. Exclude link folders explicitly (or skip reparse points) before any scripted multi-file edit. (CRP-396, 2026-12-09: 24 LCM_AI files hit, restored from git) (2026-12-09 00:00:00, Claude)
- New CRP/BUG registration: call New-LCM_Proposal (LCM_Inventory/modules/ProposalManager.psm1; Import-Module, then New-LCM_Proposal -Title -OriginRepo LCM_Inventory -Author -Priority -Details; -CrId 'BUG-' makes a BUG). It assigns the id, scaffolds the bundle and the _blobs folder. Invoke-ProposalAction.ps1 has no create action and the tool catalog has no registration intent, so do not search them; go straight to New-LCM_Proposal. (2026-12-09 00:00:00, Claude)
- Operator 2026-11-20: general acceptance to close ALL open items ASAP. The AI arranges the sequence itself, carries out every already-decided part automatically and interrupts the flow only at a decision point that really makes sense (a choice only the operator can make). Decisions that are not visible or understandable to the operator are explained when they come up, not listed in bulk. (2026-11-20 00:00:00, Claude)
- Display option -Pane (IDE pane, 2026-11-19 00:00:00): the -Pane option of the 8 display tools reaches the daemon (/open body "pane": true, sent by Invoke-InteractiveDesktop.ps1, not via do.exe) but no LCM daemon ever evaluated it; displays open in the default browser. Operator: keep -Pane. Antigravity IDE has a built-in browser pane titled "Jetski Preview" (its customized simple-browser extension); it can only be opened from inside the IDE (or by its own agent), not from an outside shell; a VS Code bridge extension with a URI handler (lcm.lcm-pane) was tested in VS Code Insiders and was a dead end. Idea to try: ask the Antigravity agent directly to open http://127.0.0.1:9876/hub in the Jetski pane; if that works, -Pane can be routed there; otherwise the daemon would have to act on "pane" itself. (2026-11-19 00:00:00, Claude)
- new rule: another safeguard: when restructuring any table, precede it with a dump so we have a .sql backup before you start. Only after completion checks those dumps may be and should be deleted. Apply this for future crps, not the current run. (2026-11-18 00:00:00, AI) [RECOGNIZED: BUG-497 -> RULE-LCM-035]
- Open items must be specified, not "walked through" (Specification or Implementation Plan, never the Walkthrough). The operator live tests are guided in the chat window rather than mentioned in the Walkthrough, and they are not part of the specs. The Walkthrough documents the (guided) live test results. (2026-11-18 00:00:00, AI) [RECOGNIZED: BUG-497 -> RULE-LCM-009]
- B1 - when you have detected a bug in "unfinished business", add that fact not as an individual new BUG, but to the CRP being processed, or if not allowed (see B2). B2 - when a new BUG or CRP is about to be opened by you (not by the operator's instruction) check: B21 if the main goal is contained in an already existing goal, of another recent CRP (Recent=same 0.x.0), reopen or add to that CRPs Specification. else: B22 - find if it can be "convincingly" added as an addition to "open business" by aligning it to the best suited Repo and/or functional frame. This means i require goal-oriented initiative from AI under the Rule governing Efficiency. I will be glad to give it more rigid rule formulation at a later time when we resolve "B" (2026-11-18 00:00:00, AI) [RECOGNIZED: BUG-497 -> RULE-LCM-010]
- i want you to report at the end of (typically long) output i get from processing CRP(s) in chats by a line like "crp xxx <done>, status <state, status>"; the line is prefixed with the timestamp (operator addition 2026-11-18 00:00:00; no author for learn entries) (2026-11-18 00:00:00)
- When a completion or review is blocked because a related item is in the wrong state, first check whether that item's intent actually blocks the target; if it does, ask the operator (e.g. "do <ID>", ride as WIP, hold). Do not escalate into rule analysis. Implied cohorts contain only items whose state allows review acceptance (verified / in_review). (CRP-350 completion stall, 2026-11-18 00:00:00) (2026-11-18 00:00:00, Claude)
- Consider a tool mode that establishes and produces the "calls directly" xref entries (confirmation or creation) for the tool it runs, so the tool-call xref table is built and verified from the tools themselves. (2026-11-17 00:00:00, Rolf, Claude)
- Atomizing: an atom is an external, separately started unit (script or, where practical, a Go executable) registered as an intent with its own elevated flag; only minimal-size helpers stay internal functions. Atomizing also allows shared module use: atoms and tools import the same shared modules instead of duplicating internal functions (CRP-343). (2026-11-17 00:00:00, Rolf, Claude)
- Tool call cross-reference: replace the outdated tool-call xref by an xref table (first "calls directly", later its counterpart "directly called by") and use it consistently when determining design and security issues (e.g. elevation consistency, CRP-343). (2026-11-17 00:00:00, Rolf, Claude)
- Proposal bundle documents each have their own job: Specification = what and why (Gate 0); Implementation_Plan = the concrete planned changes per file/function, only when they go beyond the Specification; Walkthrough = the path actually taken (deviations, decisions made without the operator, issues on the way) plus test evidence. Never repeat the Specification text in the other two. The Specification Executive Summary states briefly whether, and why, the Plan or Walkthrough needs review; without such a mention the operator reviews only the Specification. [->rule RULE-LCM-009] (operator 2026-11-18 00:00:00) (2026-11-18 00:00:00, Claude) [RECOGNIZED: BUG-497 -> RULE-LCM-009]
- A CRP being processed is at least as true as the documentation and rules it changes; the temporary inconsistency is never a deadlock. Lift blocking hooks temporarily to get there. (2026-11-16 00:00:00, Claude)
- AR Pre-Review Live Testability Invariant: At the time of AR review (BCR), the implementation must be fully working and testable by the operator in a live test. A visual review is completely meaningless unless the target state is functioning and verifiable in runtime; never transition to review or assert completion on untestable or incomplete deliverables. (2026-11-13 00:00:00, Operator)
- Mandatory Authority & Lifecycle State Declaration: When addressing any defect, regression, or runtime issue, the AI must immediately establish an authoritative ticket (BUG-xxx / CRP-xxx) and explicitly state the exact lifecycle state reached (suggested -> in_progress -> verified -> AR) rather than delivering unclassified ad-hoc repairs. (2026-11-13 00:00:00, Antigravity)
- Proactive Display Refresh & Foregrounding on UI Fixes: Following any repair to standard display generators, backend parsers, or templates, the AI must actively dispatch an automated refresh signal (POST /displays/refresh/<id>) and foreground the live viewer (POST /open) so the operator immediately sees the resolved UI. (2026-11-13 00:00:00, Antigravity)
- Authoritative Proposal Database Transition: Proposals.db is the authoritative store for proposal lifecycle management; proposals.json is to be completely eliminated once database readers, writers, and git hooks are fully verified. (2026-11-13 00:00:00, Antigravity)
- Learned advice retention invariant: Unless an advice entry was actively (requires crp-nnn) corrected and properly set into function as a rule, gate, or other reliable contract, it must NEVER be removed. New advice is always added at the top; removal can be in the middle only with explicit CRP citation. The insight MUST be taken up by the AI, or there must be a comment in context explicitly stating that it is being ignored and why. (2026-11-09 00:00:00, operator)
- Multi-IDE environment support: Stay inside whichever IDE wants to use the editor (where the request was entered); do not enforce an external static editor hierarchy across IDEs. (2026-11-09 00:00:00, operator)
- Execution loop breaker: Stop working immediately and report to the operator when multiple attempts (max 2) to reach a goal fail. Do not speculatively cascade through alternate execution methods (CIM, cmd start, tasks). (2026-11-09 00:00:00, operator)
- Prohibition of pre-execution code reading: It is totally unproductive to read code before executing it. If you want to run a command or tool, just run it directly. You have NO reason whatever to read or dump tool source code into context before execution. (2026-11-09 00:00:00, operator)
- Structured logging cleanliness: In task and command logs, record only the command name that is executed and essential progress; never echo entire script listings or voluminous debug dumps into logs. (2026-11-09 00:00:00, operator)
- No GoodMorning envelope: GoodMorning runs only on explicit operator instruction (by the operator or an AI host) and is never used by an AI as an envelope to obtain a baseline or perform multi-repo research. (2026-11-09 00:00:00, operator; operator exclusivity removed by CRP-350, RULE-CTX-006, 2026-11-17 00:00:00)
- Direct goal-to-command intent mapping: Avoid linear searching of markdown documents or documentation to find tool commands. Use direct structured intent-to-command mappings (`tool_intents.json`). (2026-11-09 00:00:00, operator)
- When the operator poses a Question, it must not cause the AI to do anything except answer. An inquiry, critical query, or explanation (e.g. "X does not justify Y") is NOT a directive to modify files, rollback, revert, or execute mutations; state changes require explicit instruction. (2026-11-07 00:00:00, operator)
- Wherever the boundary is not explicit or given by the goal, present alternatives and WAIT FOR CONFIRMATION before executing. (2026-11-07 00:00:00, operator)
- For a large or complex query or repair, describe the intended approach and ask the operator first; the operator often knows a faster trick. (2026-10-13 00:00:00, operator)
- Do not take a one-word command (such as ToolExplorer) as licence for restructuring; do only what the command names. (2026-10-13 00:00:00, Copilot)
- Never recreate `.lcm`; its content lives in the new structure (map: `LCM_AI\docs\Proposals\CRP-246-*\reference\lcm-to-new-paths.json`). Run `Test-Guardrail.ps1 -Scan` before and after structural work. (2026-10-13 00:00:00, Copilot)
- Gitignored folders are real content; a migration that skips them loses data. (2026-10-13 00:00:00, Copilot)
- Good Night ends at Committed; publishing needs an explicit `-Push` from the operator. (2026-10-13 00:00:00, Copilot)

### Methodology & Architecture
- Model-Atom-Controller (MAC) architecture: Isolate code sequences into externalized atoms for potential or actual reuse and to limit code segment sizes. Implement atoms preferentially as modules (unless very short and unlikely to be reused in other contexts). (2026-11-09 00:00:00, operator)
- Structured database transition for large JSON: Large unwieldy JSON stores in _Inventory should be mapped to an SQLite database for structured querying to eliminate pretend-DB grep/rip patterns, with DuckDB as a secondary option for logs/history. (2026-11-09 00:00:00, operator)

### Macrium & BCR Baseline
- **2026-11-14 00:00:00** (Macrium Baseline Image Filename Logging & Chat Telemetry): Whenever mounting, checking, reusing, or executing BCR against a Macrium Reflect baseline, the agent `MUST` explicitly state the mounted backup image filename (e.g. `0BFC8B1DF80AFC5F-@B_D4P3+4-WDB850-AD-04-04.mrimgx`) and full path in the chat response. (Operator)
- **2026-11-10 00:00:00** (Prohibition of Baseline Re-Creation / Re-Launch & Sandbox Preservation): You `MUST NEVER` re-launch the BCR review or re-allocate/remount a new baseline unless the underlying baseline image has physically changed. The comparison dynamically updates itself (or on operator reload) and is independent of individual CRPs (window title variance is negligible). The operator uses changes on the Left-Hand Side (baseline side) to mark review progress; re-opening or remounting destroys those markers. Furthermore, in the upcoming sandbox environment (a simulated drive mirroring `D:` with link adjustments), re-allocating the baseline causes total destruction of sandbox state. (operator)
- Decoupled baseline backup generation: Macrium backup creation is a separate atom (`Start-MacriumDailyBackup.ps1`) that must be removed from GoodMorning. It is executed at operator discretion after GoodMorning, and provides an option (`-Mount`) to immediately mount the newly generated baseline partition. (2026-11-09 00:00:00, operator)
- Baseline currency evaluation: Always evaluate today's completed Macrium backup before checking candidate drives. Never silently reuse a stale mount from a prior day when a newer completed backup exists today. (2026-11-09 00:00:00, operator) [Corrected by CRP-397, 2026-12-12: an explicit operator pin (`bcr -Drive/-Image`) is not silent reuse and holds until `-Unpin`; without a pin the newest image is used, mounted on a free drive; tools never dismount; codified in RULE-REV-012 (3).]
- Review tool window non-interference: Do not kill or terminate open Beyond Compare processes. Verify only that the current baseline comparison is open and has the correct scope title. Never enforce single-window assertions (`Count -ne 1`); allow operator multi-window workflows without disruption. (2026-11-09 00:00:00, operator)

### Everything / Search
- Everything search availability: Web extension / HTTP access to everything.exe has been restored, and ES.exe is completely unaffected. Use everything.exe / ES.exe directly rather than slow speculative scans. (2026-11-09 00:00:00, operator)
- `ext:md` is faster than `.md`. (2026-10-13 00:00:00, operator)
- Pass one argument per token: `es -n 5 Git_Repositories ext:json content:Shell`. A single combined string or embedded double quotes finds nothing. (2026-10-13 00:00:00, Copilot)
- Multi-word content terms: `content:<two words>`. (2026-10-13 00:00:00, Copilot)
- A backslash escapes special characters in a query. (2026-10-13 00:00:00, operator)
- `,` works as a list separator in es.exe; `;` should but probably does not (mixed-language settings). (2026-10-13 00:00:00, operator)
- Content changes reach the index with a delay, usually under 1 second. (2026-10-13 00:00:00, operator)

### Files
- **2026-11-10 00:00:00** (Directory Modification Timestamps Exclusively Operator-Controlled): The operator maintains a tool that sets each encompassing folder's LastWriteTime to the maximum timestamp of its constituent files, executed at irregular intervals. Therefore, directory modification timestamps across drive D: are strictly operator-owned. AI and automation MUST NOT use, mutate, or base freshness/ordering decisions on directory modification dates. (operator)

### Versioning
- A reset to 10.0.0 is a major release and WILL set all constituent versions (every LCM component) to 10.0.0 at once. During a major release run the normal versioning rules (parity, version lead by LCM_AI, no hand edits) stay in place; they are not suspended by the reset. (2026-10-13, operator)

## Candidates (pending review)




























