# Active Session State & Memory (Lifecycle Model)

Module: .agents/ACTIVE_SESSION.md  
Purpose: Authoritative multi-host session continuity, handoff state, and attention ledger (RULE-LCM-030).  
Path: .agents/ACTIVE_SESSION.md  
Authors: Rolf, Antigravity, Claude  
Version: 10.8.5  
Status: Authoritative Invariant State  
Date: 2026-12-14 18:33:24  

---

## 1. Workspace State

- **Last Updated**: 2026-12-14 19:36:28
- **Status**: Quiescent (GoodNight completed at 2026-12-14 19:36:28)
- **GoodNight Timestamp**: 2026-12-14 19:36:28
- **Resumption Timestamp**: 2026-12-14 12:11:15
- **LCM Version**: 10.7.4 (`.agents/version.json`)
- **Active Cohort**: none open (COH-331 pushed 2026-11-17)
- **Commits** (git, read 2026-11-17 15:29):
  - `LCM_AI`: `47a9613` (pushed)
  - `LCM_Inventory`: `5d18c00` (pushed; 16 post-push bookkeeping paths uncommitted)
  - `LCM_Shared`: `fc18719` (pushed)
  - `LCM_Supervision`: `6c4123c` (pushed)
  - `LCM_Tools`: `15a19a2` (pushed)
  - `Git_Repositories` (Root): `138095d` (committed, NOT pushed, ahead 1)
- **Quality Gates**: `Test-GeneralReadiness.ps1` last recorded 100% PASS on 2026-11-14; not re-run since.
- **Convergence target** (operator 2026-11-17): while one host works, no open item may be executable only by the other host (CRP-350 target item 9).

---

## 2. Multi-Host Session Registry

### Host: Antigravity (Gemini)
- **Status**: Closed (2026-11-14 22:37:21)
- **Conversation ID**: `777d3833-90fc-46ed-abe9-3ede0d9320a1`
- **Last Activity**: 2026-11-20 22:51:21
- **Current Task**: None. Its last task (CRP-331 Batch 1-3) was completed and pushed with COH-331 on 2026-11-17 by Claude.
- **Next Step**: Steps to take (operator instruction 2026-11-20, ticket CRP-339, written by Claude on operator instruction): CHECK whether Antigravity offers hook points (session start, after file write) usable for host-neutral LCM hooks; report which exist and how they are configured, in the CRP-339 bundle. Nothing else (no other next step without operator permission; common Next Step per CRP-385).
- **Open Operator Decisions**: None.
- **Attention Items**: Block refreshed by Claude on operator instruction 2026-11-17 15:29:34 (stale state removed; CRP-350 item 9).

### Host: Claude Code
- **Status**: Closed (2026-12-14 19:35:29)
- **Session ID**: chat of 2026-12-14 (GoodMorning 12:11:15, closed 2026-12-14 19:35:29); previous: chat of 2026-12-13 (closed 2026-12-13 17:47:12)
- **Last Activity**: 2026-12-14 19:35:29
- **Current Task**: Finished and committed (not pushed): CRP-398 (lifecycle/catalog tables, templates, App catalog), BUG-407 (all workspace junctions -> relative symlinks, also on G:; link tools, RULE-REV-008 item 7, ignore entries), CRP-371 final (no absolute git-root path below the root, RULE-ENV-003, readiness gate fails on findings, prose junction -> link), BUG-409 (DO daemon 10.2.12: PATH .exe started directly, raw cmd /c line; daemon restarted). Completion fixes on the way: version gate exempts templates, submodule changes do not mark the parent, Guardrail recognises a link itself, Complete-Review resolves obligations of a completed item right after each commit.
- **Next Step**: Q1: the two completion gaps (repository name with spaces: "MSG file conversion" .gitignore uncommitted; deletion LCM_Inventory/data/catalog/apps.json not committed by the bookkeeping commit) - (a) one BUG for both, or (b) commit the two leftovers by hand. Q2: PUBLISH now, or first CRP-408 (JunctionState -> LinkState) / D-44 order (next CRP-382 -> CRP-363 -> CRP-390 + CRP-381 -> rule set -> CRP-372 -> CRP-373).
- **Open Operator Decisions**: Q1 and Q2 above. Earlier: CRP-390 Gate 0 contract at its CDR; BC5 `_LCM` profile filter for docs/Proposals/_blobs (optional); BUG-391 / CRP-392 stay held (operator 2026-12-01).
- **Charter & Decisions**: `LCM_AI/.claude/translation/WORKPLAN.md` (Claude host workplan); commands `/goodmorning`, `/goodnight`, `/sessionlog`.
- **Attention Items**:
  - (2026-12-14) Not pushed: CRP-398, BUG-407, CRP-371, BUG-409 are completed locally (LCM repositories, root and 17 repositories outside the LCM core).
  - (2026-12-14) Uncommitted leftovers: `MSG file conversion/.gitignore` (completion tool refuses repository names with spaces); `LCM_Inventory/data/catalog/apps.json` deleted on disk but still tracked; administration data in LCM_Inventory and LCM_Supervision (rides with the next commit).
  - (2026-12-14) Documented exceptions of the git-root check: LCM_AI/.claude/settings.json (hook commands) and LCM_AI/.agents/mcp_config.json (Antigravity); root .mcp.json now uses ${Git_Root} - verify the Home Assistant MCP server at the next Claude start.
  - (2026-12-14) DO daemon: commands that are not a PATH .exe (e.g. .cmd trampolines) still run through cmd.exe /c (operator: trampolines stay for now).
  - (2026-12-14) Test-ExternalTools: registered rg.exe path missing (D:\Tools\rg\ripgrep-15.2.0-...), rg works from PATH.
  - (2026-12-14) Tests failing without CRP-398 (found in the full run): ControlHubSafety `{{REPO_NAME}}` in the rendered hub comes from LCM_Shared/docs/Implementation.md (committed 2026-12-13); TrampolineBanner 2 (Cmd/ShowTools.cmd no longer exists); tests/LcmDisplayFreshness.test.cjs 10 of 11 fail; ControlHubLaunchFilters.test.cjs restore-state test fails (`document is not defined`).
  - (2026-12-14) tests/AnalysisGovernance.Tests.ps1 writes the live data/session_state/active_session.json (Set-LcmOperatingMode), not isolated.
  - (2026-12-14) LEARNED_ADVICE "Completion with foreign pending work ... -StagedOnly" contradicts CRP-406 (-StagedOnly retired); to be marked [CONTRADICTS: CRP-406]. ACTIVE_SESSION section 1 still names LCM Version 10.7.4 (now 10.8).
  - (2026-12-13) BCR pin on G: stays until `bcr -Unpin`; the push skipped the BCR scratch cleanup because the review window was open.
  - (2026-12-13) ShowFailureAnalysis test expects template v10.0.1 (failed before at v10.2.1, now v10.8.1): stale expectation like FailureModeAnalysis 2.
  - (2026-12-13) The root repository tracks LCM_Tools/docs/{Architecture,Implementation,Requirements}.md and LCM_Tools/tools/Sync-LCMResearchSnapshot.ps1 (changed in both repositories); Submit-ReviewResult.ps1 declares its version at line 61, outside the 30-line window of the version gate.
  - (2026-12-13) BUG-404 commits in BackgroundModifier, BGMSAMVInv, BootEntryManager, OutlookVBAConversion are local only (non-core repositories held by default, BUG-389).
  - (2026-12-12) ProposalCompletion test "commits only the remaining repositories of a completed item" (CRP-346 R1) fails, identically with the committed Complete-Review.ps1 (pre-existing; no requirement checked yet).
  - (2026-12-12) `LCM_Tools/tools/Test-PowerShellHklmState.ps1` carries the header of `Set-MachineWideExecutionPolicy.ps1` (documented as found in LCM_Tools Implementation, not fixed).
  - (2026-12-12) Every COMPLETE now runs the documentation gate (BUG-403): code without a main-documentation change is refused unless the bundle states "Documentation impact: none (<reason>)".
  - (2026-12-09) Two Claude chats worked in one worktree at the same time (RULE-LCM-030: no concurrent host work). Effects: CRP-358 parts rode in BUG-399 `b83f554` and LCM_AI `d93937e`; CRP-358 `8958d17` / `0e57d0b` carry generated and note files of the parallel chat (recorded in the CRP-358 Walkthrough).
  - (2026-12-09) Deferred deep tests (Testing OFF during BUG-399 / CRP-400) did not show in the PUBLISH output; whether they ran is unconfirmed.
  - (2026-12-09) lcm_rule_drift.py is not yet in tools.db (next Update-ToolCatalog.ps1 scan); same for tools/lcm_doc_check.py (2026-12-12).
  - (2026-12-10) VS Code Insiders still shows the update flag after the restart with update (operator 13:30); operator updates before the next session. Claude opens files with code-insiders, never code.
  - (2026-12-09) Link guard residual gap: a whole-tree restore from an old commit still writes through a link (carried into CRP-253).
  - Use Case Overview (LCM_Supervision/docs, draft 2026-11-20): when finished, rename Gate 1 -> CDR, Gate 2 -> AR in rules, adapters, ledger texts and displays.
  - Efficiency (operator 2026-11-20): agreed instructions run straight through; no repeated tests; no new tickets unless unavoidable; no trivial questions; open items must go down.
  - Known test failures, not caused by CRP-358: FailureModeAnalysis 2 (expects tool version 10.0.1), ControlHubSafety 1 (CRP-382).
  - Push banner still reads the stale HKLM MRPushTimeStamp (registry write denied at push).
  - -Pane flag unevaluated by the daemon (kept on operator decision 2026-11-19).
  - 76 PowerShell tools still write CRLF in the working tree (Git stores LF); carried into CRP-387.
  - Root commit d49cb27 carries the CRP-355 rollup under the CRP-346 message; BUG-360 visual review pending.
  - Fix-Documentation.ps1 -h fails on its mandatory -CrpScope (help unusable), found 2026-12-01.
  - Never write to LCM INBOX (D-15).
---

## 3. Active Proposal & Cohort Status

- **Ledger states** (`proposals.db`, read 2026-11-17 15:29 via `Get-LCM_Proposals`; not live):
  - `suggested`: CRP-337 (7), CRP-339 (8, Gate 0 accepted 2026-11-16), BUG-340 (5), CRP-343 (7), CRP-344 (7), CRP-345 (6), CRP-346 (6), BUG-348 (6), CRP-350 (9).
  - `verified`: CRP-332 (5; Option B delta pending).
  - `held`: CRP-253 (6).
- **Open cohort**: none.

---

## 4. Historical Cohort Lineage
- **`CRP-263`, `CRP-267`, `CRP-280`, `BUG-311`, `CRP-312`, `BUG-313`, `BUG-314`, `CRP-315`, `CRP-316`, `CRP-318`**: Accepted, committed, and published.
- **`CRP-326`..`CRP-331`, `CRP-333`..`CRP-335`, `BUG-336`, `BUG-338`, `BUG-341`, `BUG-342`, `BUG-347`, `BUG-349`**: pushed (COH-331 and follow-ups, 2026-11-15..17).
