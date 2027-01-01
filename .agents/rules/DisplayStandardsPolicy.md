---
name: DisplayStandardsPolicy
description: Authoritative governance policy for LCM HTML Displays, Interactive Table Dashboards, CSS Tokens, Sticky Filter Headers, Theme Synchronization, and Desktop Dispatching.
globs: "**/*.html, **/*.css, **/*.js"
paths: ["**/*.html", "**/*.css", "**/*.js"]
---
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
