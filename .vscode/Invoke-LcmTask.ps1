<#
.SYNOPSIS
  Runs an LCM tool for a VS Code task; the one place where .vscode tasks resolve the git root and LCM_Inventory.
.DESCRIPTION
  Module: .vscode/Invoke-LcmTask.ps1
  Purpose: VS Code task launcher. Finds the git root from the folder the task runs in (the nearest folder upwards that
           holds LCM_Inventory) and runs LCM_Inventory/tools/<Tool>.ps1 there, or a repository's own
           tools/Test-RepoReadiness.ps1. Tasks name tools only; no path into the git root is written in tasks.json.
  Path: LCM_AI/.vscode/Invoke-LcmTask.ps1 (served as .vscode/Invoke-LcmTask.ps1 through the .vscode links, BUG-404; relative symlinks since BUG-407)
  Authors: Rolf, Claude
  Version: 11.0.0
  Date: 2026-12-29 18:45:17
  Implementation Choices (CRP-406, operator 2026-12-13 Q2 A; CRP-371): references inside the git root are resolved at run
           time from the task folder, so a moved or mounted git root (sandbox, CRP-253) needs no text change here.
           PowerShell because the tasks already start pwsh (on PATH); a Python launcher would need an interpreter path.
.PARAMETER Tool
  Name of a tool in LCM_Inventory/tools without extension, or 'Test-RepoReadiness' for a repository readiness check.
.PARAMETER Folder
  The task folder (${workspaceFolder}).
.PARAMETER Repository
  Test-RepoReadiness only: the repository to check when the task runs at the git root.
.PARAMETER ToolArguments
  Further arguments passed to the tool.
.NOTES
  Caveats: when no LCM_Inventory is found upwards from the folder, the launcher reports it and exits 0 (a task must not
  fail a folder open).
#>
[CmdletBinding(PositionalBinding = $false)]
param(
  [string]$Tool = '',
  [string]$Folder = (Get-Location).Path,
  [string]$Repository = '',
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$ToolArguments = @(),
  [Alias('h', '?')]
  [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ($Help -or [string]::IsNullOrWhiteSpace($Tool)) {
  Write-Output 'USAGE: pwsh .vscode/Invoke-LcmTask.ps1 -Tool <LCM_Inventory tool name | Test-RepoReadiness> -Folder <task folder> [-Repository <name>] [args]'
  return
}

$root = (Resolve-Path -LiteralPath $Folder).Path
while ($root -and -not (Test-Path -LiteralPath (Join-Path $root 'LCM_Inventory') -PathType Container)) {
  $parent = Split-Path $root -Parent
  if ([string]::IsNullOrEmpty($parent) -or $parent -eq $root) { $root = ''; break }
  $root = $parent
}
if (-not $root) {
  Write-Output ('{0} skipped: no git root with LCM_Inventory above {1}' -f $Tool, $Folder)
  return
}

if ('Test-RepoReadiness' -eq $Tool) {
  $repoFolder = if (Test-Path -LiteralPath (Join-Path $Folder 'tools\Test-RepoReadiness.ps1')) { $Folder } else { Join-Path $root $Repository }
  $script = Join-Path $repoFolder 'tools\Test-RepoReadiness.ps1'
  if (-not (Test-Path -LiteralPath $script)) {
    Write-Output ('Readiness skipped: no tools/Test-RepoReadiness.ps1 in {0}' -f $repoFolder)
    return
  }
  Set-Location -LiteralPath $repoFolder
} else {
  $script = Join-Path $root ('LCM_Inventory\tools\{0}.ps1' -f $Tool)
  if (-not (Test-Path -LiteralPath $script)) {
    Write-Output ('{0} skipped: tool not found at {1}' -f $Tool, $script)
    return
  }
}
# Array splatting passes '-Name' tokens as plain strings; named arguments and switches are rebuilt for the tool.
$named = @{}
$positional = [System.Collections.Generic.List[string]]::new()
for ($index = 0; $index -lt $ToolArguments.Count; $index++) {
  $token = $ToolArguments[$index]
  if ($token -match '^-(?<name>[A-Za-z][A-Za-z0-9_]*)$') {
    $hasValue = ($index + 1 -lt $ToolArguments.Count) -and ($ToolArguments[$index + 1] -notmatch '^-[A-Za-z]')
    if ($hasValue) { $named[$Matches.name] = $ToolArguments[$index + 1]; $index++ } else { $named[$Matches.name] = $true }
  } else {
    $positional.Add($token)
  }
}
$positionalArguments = $positional.ToArray()
& $script @positionalArguments @named
