---
name: GoRules
description: Automated code generation and refactoring rules for Go source files.
globs: "**/*.go"
paths: ["**/*.go"]
---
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
