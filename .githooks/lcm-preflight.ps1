<#
.SYNOPSIS
  LCM standard pre-push preflight: PowerShell parse and Pester v5 syntax over the tracked files of one repository.
.DESCRIPTION
  Module: LCM_AI/.githooks/lcm-preflight.ps1
  Purpose: Called by the shared pre-push hook (lcm-hook-lib.sh, lcm_preflight) in every repository.
  Path: LCM_AI/.githooks/lcm-preflight.ps1
  Authors: Rolf, Claude
  Version: 11.0.0
  Date: 2026-12-29 18:45:17
  Implementation Choices (BUG-395): replaces the inline preflight of BootEntryManager, LCM_Shared and VolumeInventory
           and runs in all repositories (operator Q2 B). Differences: only tracked files (git ls-files), so the root
           repository checks its own files and not the 500+ files of its nested child repositories; TypeNotFound is
           not a syntax error (class files whose types live in sibling files, RULE-PS-020); Pester v4 assertions are
           found in the syntax tree (a Should command whose first argument is a bare word such as Be), so comments and
           test titles that contain "should be" are no longer reported.
.PARAMETER RepositoryPath
  Repository root.
.NOTES
  Caveats: exit 1 aborts the push; the report lists every failing file.
#>
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [string]$RepositoryPath,

  [Alias('h', '?')]
  [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ($Help) {
  Write-Host 'USAGE: pwsh -File lcm-preflight.ps1 -RepositoryPath <repository root>'
  return
}

$v4Operators = @('Be', 'BeExactly', 'BeGreaterThan', 'BeLessThan', 'BeNullOrEmpty', 'Throw', 'Match', 'Contain', 'BeOfType', 'BeTrue', 'BeFalse', 'BeIn', 'BeLike', 'Exist', 'Not')
$tracked = @(git -C $RepositoryPath ls-files -- '*.ps1' '*.psm1' | Where-Object { $_ })
$hasError = $false
foreach ($relativePath in $tracked) {
  $fullPath = Join-Path $RepositoryPath $relativePath
  if (-not (Test-Path -LiteralPath $fullPath)) { continue }
  $tokens = $null
  $errors = $null
  $ast = [System.Management.Automation.Language.Parser]::ParseFile($fullPath, [ref]$tokens, [ref]$errors)
  $syntaxErrors = @($errors | Where-Object { $null -ne $_ -and 'TypeNotFound' -ne $_.ErrorId })
  if ($syntaxErrors.Count -gt 0) {
    Write-Host ('[FAIL] Syntax error in {0}: line {1}: {2}' -f $relativePath, $syntaxErrors[0].Extent.StartLineNumber, $syntaxErrors[0].Message) -ForegroundColor Red
    $hasError = $true
    continue
  }
  if ($relativePath -notmatch '\.Tests\.ps1$') { continue }
  $legacy = @($ast.FindAll({
        param($node)
        $isShould = $node -is [System.Management.Automation.Language.CommandAst] -and 'Should' -eq $node.GetCommandName()
        if (-not $isShould -or $node.CommandElements.Count -lt 2) { return $false }
        $first = $node.CommandElements[1]
        return ($first -is [System.Management.Automation.Language.StringConstantExpressionAst]) -and
          ('BareWord' -eq [string]$first.StringConstantType) -and ($v4Operators -contains [string]$first.Value)
      }, $true))
  if ($legacy.Count -gt 0) {
    Write-Host ('[FAIL] Legacy Pester v4 syntax in {0} (use Should -Be): line(s) {1}' -f $relativePath, (@($legacy | ForEach-Object { $_.Extent.StartLineNumber }) -join ', ')) -ForegroundColor Red
    $hasError = $true
  }
}

if ($hasError) {
  exit 1
}
Write-Host ('>>> [LCM Pre-Push Hook] Preflight checks PASSED ({0} tracked PowerShell file(s)).' -f $tracked.Count) -ForegroundColor Green
exit 0
