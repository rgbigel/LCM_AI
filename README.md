# LCM_AI

**Authoritative Governance, Lifecycle Model (LCM), and Baseline Source for Solution Workspace Engineering**

Module: README.md  
Purpose: Executive summary and index of LCM_AI, the authoritative LCM governance baseline.  
Path: LCM_AI/README.md  
Authors: Rolf, LCM_AI Engine, Claude  
Version: 10.8.9  
Status: Authoritative Reference Baseline  
Date: 2026-12-24 14:22:59

- **LCM Governance Baseline**: `10.8` (LCM method version, CRP-405)

---

## 1. System Prerequisites

Before running any LCM tools, quality gates, or AI agent pair-programming workflows, ensure the following foundational prerequisites are present:

1. **PowerShell 7 (`pwsh.exe` 7.0+)**: Mandatory runtime environment for all scripts, tools, and quality gates (`D:\Tools\PowerShell\7\pwsh.exe`).
2. **Git for Windows**: Required for distributed version control, SHA auditing, and branch management.
3. **NTFS Filesystem**: Required for directory symbolic links with relative targets (`New-Item -ItemType SymbolicLink`, Windows Developer Mode; RULE-REV-008 item 7) and Hardlinks (`mklink /H`) to project rules without file duplication.
4. **Python for Google Antigravity**: Python 3.10+ virtual environment (`.venv`) with `google-antigravity` SDK and `agy` CLI installed.
5. **Antigravity IDE / VS Code**: Multi-root parent workspace container (`D:\VSCode-Workspaces\Solution.code-workspace`).
6. **Beyond Compare 5**: Visual differential inspection application (`D:\Tools\Beyond Compare 5\BCompare.exe`) integrated via `Invoke-BeyondCompareReview.ps1` and `Submit-ReviewResult.ps1` (`RR.ps1`) for interactive visual review and formal acceptance recording.

### 1.1 VS Code Insiders on the SYSTEM PATH (`code` shim)

VS Code **Insiders** is the only VS Code on `PATH`; stable VS Code is intentionally not reachable via `code`. This prevents tools and AI agents from opening a second, stable VS Code window with different settings, models, and permissions (incident 2026-12-10: an agent ran `code "<file>"`, which resolved to stable VS Code).

* **SYSTEM PATH** (HKLM) contains:
  * `C:\Users\rgbig\AppData\Local\Programs\Microsoft VS Code Insiders\bin`
  * `C:\Users\rgbig\AppData\Local\Programs\Microsoft VS Code Insiders\bin\copilot-shim`
* **USER PATH** (HKCU) contains no VS Code entries and no duplicates of SYSTEM PATH entries. VS Code installers/updates may re-add entries there; remove them again.
* **`code` shim** in the Insiders `bin` folder forwards to `code-insiders`:
  * `code.cmd` (PowerShell / cmd): `"%~dp0code-insiders.cmd" %*`
  * `code` (Git Bash): `exec "$(dirname "$0")/code-insiders" "$@"`
* An Insiders update may delete the shim files. Then `code` fails with "not found" (it does not fall back to stable); recreate both files as shown above.
* **Claude Code guard**: `~/.claude/settings.json` has `permissions.ask` rules matching `Code.exe`, `code.cmd`, `Microsoft.VisualStudioCode\bin`, and `Microsoft VS Code\bin` (PowerShell and Bash), so any explicit launch of stable VS Code prompts, while `code` / `code-insiders` run without a prompt.
* PATH changes only take effect after a full restart of VS Code Insiders (all windows) and any terminals.

---

## 2. Core Documentation Standards

The authoritative Lifecycle Model documentation is structured into three foundational specifications:

* **[Requirements (`docs/Requirements.md`)](docs/Requirements.md)**: Normative outcomes, system prerequisites, lifecycle states, visual review subsystem, and acceptance criteria.
* **[Architecture (`docs/Architecture.md`)](docs/Architecture.md)**: Dual-repo governance topology, link projection model (relative symlinks), 1-file-per-CR link mirroring, Beyond Compare review integration, and the 4-phase onboarding pipeline.
* **[Implementation (`docs/Implementation.md`)](docs/Implementation.md)**: Complete inventory of PowerShell tools, modules, data schemas, and the requirement traceability matrix.

---

## 3. Configuration Management & Extended Guides

* **[Rule Implementation (`docs/Rule-Implementation/`)](docs/Rule-Implementation/README.md)**: Readable explanation of every rule (interim, not normative).

* **[Configuration Management Architecture (`docs/LCM-Configuration-Management.md`)](docs/LCM-Configuration-Management.md)**: Details `LCM_Inventory` operational CM, link CR mirroring, visual review tooling, and drift detection.
* **[Automated Regression CRP Lifecycle (`CRP-135`)](../LCM_Inventory/docs/Proposals/CRP-135-LCM-10.0.0-Determining-And-Enforcing-Regression-CRPs.md)**: Normative specification for `RegressionNeeded` property detection, active CRP collision checks, `MaxRegressionDepth = 2` bounding, DAG cycle detection, and `Blocked_Cycle` remediation workflows.
* **[Repository Onboarding Architecture (`docs/LCM-Onboarding-Architecture.md`)](docs/LCM-Onboarding-Architecture.md)**: Deep dive into the 4-phase onboarding engine.
* **[Repository Inventory Matrix (`docs/LCM-Repository-Inventory.md`)](docs/LCM-Repository-Inventory.md)**: Classification and state matrix across all 33+ workspace directories.
* **[Standards & Versioning (`docs/Standards.md`)](docs/Standards.md)**: Semantic versioning, formatting, and file encoding standards.
* **[Workspace Conventions (`docs/Workspace Conventions.md`)](docs/Workspace%20Conventions.md)**: Standard directories, rule precedence, and path conventions.
* **[Evolution & Governance Logs (`docs/Logs/`)](docs/Logs/)**: Complete historical evolution lineage and continuous governance ledgers.

---

## 4. Key Verification Commands

* **Run LCM_AI Quality Gates & Self-Readiness**:
  ```powershell
  pwsh -ExecutionPolicy Bypass -File .\tools\Test-WorkspaceReadiness.ps1
  ```

* **Onboard or Update a Target Repository**:
  ```powershell
  pwsh -ExecutionPolicy Bypass -File .\tools\Invoke-LCMOnboardRepo.ps1 -TargetRepositoryPath "..\<RepoName>" -Update
  ```

* **Launch Visual Comparison Review**:
  ```powershell
  pwsh -ExecutionPolicy Bypass -File .\Invoke-BeyondCompareReview.ps1 <RepoName>
  ```
