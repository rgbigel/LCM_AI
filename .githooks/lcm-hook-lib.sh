#!/bin/sh
# Module: LCM_AI/.githooks/lcm-hook-lib.sh
# Purpose: Shared functions of the single LCM git hook set (BUG-395). Every repository reaches this folder through
#          its .githooks junction (core.hooksPath=.githooks); repository-specific parts run only where their
#          precondition exists (presence gates), all other repositories skip them.
# Authors: Rolf, Claude
# Version: 10.8.4
# Date: 2026-12-09
# Implementation Choices (BUG-395): one physical copy replaces 69 per-repository hook files; the former
#          LCM_Inventory hooks (ledger hydration, SQL dump, Guardrail, review gate), the root review gate and the
#          preflight of BootEntryManager / LCM_Shared / VolumeInventory are presence-gated functions here.
# Caveats: LCM_PY is the interpreter registered in tools.db runtimes (RULE-PY-010; trampolines carry the absolute
#          path); change it here when the registry changes.

LCM_PY='D:/Tools/Python314/python.exe'
lcm_top=$(git rev-parse --show-toplevel 2>/dev/null)
lcm_hooks=$(dirname "$0")

# Workspace root = the nearest folder upwards that holds LCM_Inventory.
lcm_root="$lcm_top"
while [ -n "$lcm_root" ] && [ ! -d "$lcm_root/LCM_Inventory" ] && [ "$lcm_root" != "$(dirname "$lcm_root")" ]; do
    lcm_root=$(dirname "$lcm_root")
done

# Alarm only (always continues): junction guard, single branch main, LCM_AI integrity.
lcm_alarm() {
    if [ -f "$lcm_root/LCM_Inventory/tools/lcm_junction_guard.py" ] && [ -x "$LCM_PY" ]; then
        "$LCM_PY" -I "$lcm_root/LCM_Inventory/tools/lcm_junction_guard.py" --hook "$1" < /dev/null || true
    fi
}

# Presence gate: SQLite stores rebuilt from their .sql projection when the projection changed (pull/merge/checkout).
lcm_hydrate() {
    changed=$(git diff-tree -r --name-only --no-commit-id HEAD@{1} HEAD 2>/dev/null)
    if [ -f "$lcm_top/tools/sync_proposals_db.py" ] && echo "$changed" | grep -q 'data/proposals/proposals\.sql'; then
        echo "[LCM] proposals.sql changed. Rebuilding proposals.db..."
        "$LCM_PY" -I "$lcm_top/tools/sync_proposals_db.py" --action hydrate --silent < /dev/null
    fi
    if [ -f "$lcm_top/tools/sync_tool_catalog_db.py" ] && echo "$changed" | grep -q 'data/tools/tools\.sql'; then
        echo "[LCM] tools.sql changed. Rebuilding tools.db..."
        "$LCM_PY" -I "$lcm_top/tools/sync_tool_catalog_db.py" --action restore --silent < /dev/null
    fi
}

# Presence gate: the proposal ledger is exported to its .sql projection before a push; warnings only (RULE-EFF-002,
# CRP-358 closing part: before, an uncommitted projection aborted the push).
lcm_sql_dump() {
    if [ ! -f "$lcm_top/tools/sync_proposals_db.py" ]; then
        return 0
    fi
    if ! "$LCM_PY" -I "$lcm_top/tools/sync_proposals_db.py" --action dump --silent < /dev/null; then
        echo "[WARNING] Pre-push: failed to export proposals.db to its SQL projection (RULE-EFF-002: not blocking)." >&2
        return 0
    fi
    diff=$(git diff --name-only data/proposals/proposals.sql 2>/dev/null)
    if [ -n "$diff" ]; then
        echo "[WARNING] Pre-push: the SQL ledger projection has uncommitted changes after the export:" >&2
        echo "$diff" | sed 's/^/            - /' >&2
        echo "          Commit the projection (Invoke-LCM_Push.ps1 step 2a does it); RULE-EFF-002: bookkeeping never aborts a push." >&2
    fi
    return 0
}

# LCM standard preflight (all repositories): PowerShell parse and Pester v5 syntax over tracked files.
lcm_preflight() {
    if command -v pwsh > /dev/null 2>&1; then
        pwsh -NoProfile -ExecutionPolicy Bypass -File "$lcm_hooks/lcm-preflight.ps1" -RepositoryPath "$lcm_top" < /dev/null
        return $?
    fi
    return 0
}

# Presence gate: Guardrail scan and review commit gate where the LCM_Inventory tools are reachable.
lcm_commit_gate() {
    if [ -f "$lcm_top/tools/Test-Guardrail.ps1" ]; then
        pwsh -NoProfile -ExecutionPolicy Bypass -File "$lcm_top/tools/Test-Guardrail.ps1" -Scan || return 1
    fi
    gate="$lcm_top/tools/Test-ReviewCommitGate.ps1"
    if [ ! -f "$gate" ]; then
        gate="$lcm_top/LCM_Inventory/tools/Test-ReviewCommitGate.ps1"
    fi
    if [ -f "$gate" ]; then
        pwsh -NoProfile -ExecutionPolicy Bypass -File "$gate" -RepositoryPath "$lcm_top" || return 1
    fi
    return 0
}
