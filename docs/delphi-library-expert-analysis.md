# Delphi Library AI Spec-Kit — Five-Lens Self-Audit

> Produced at derivation time (2026-07-22) by `rad-template-builder`
> Derivation Mode + `rad-prompt-studio` (all five lenses: Prompt Engineer
> & Analyst, Repo Auditor, DevOps/Config Engineer, Systems Forensics
> Analyst, Context Engineer). Base kit: `delphi-expert` @ `2974e58`.
> Findings are classified Critical / Important / Optional, each with
> location + evidence + suggested fix. Verification method is stated per
> item — static review and command output are labeled as such; nothing
> below claims a compile/run that didn't happen.

## Scope of this audit

The derivation itself is new surface: pruned content (4 web-framework
skills + acbr/mysql/firebird rules/skills/examples), 5 new skills
(`vcl-component-architecture`, `mssql-database`, `unidac-data-access`,
`fastreport-vcl`, `tms-vcl-ui`), 3 new rules (`library-packaging`,
`performance-patterns`, `mssql-patterns`), rewritten identity across all
four primary files, and the full rebrand (README/ACKNOWLEDGMENTS/steering
docs/image-prompts/CHANGELOG/proje-haritasi).

## Verified clean (evidence-backed)

| Check | Method | Result |
|---|---|---|
| `.agents/rules` ↔ `.claude/rules` ↔ `.cursor/rules` sync | `diff -rq` after `generate-ai-configs.ps1` run | ✅ byte-identical, exit 0 |
| Generator coverage | script's own coverage check | ✅ "every rule/command/skill is mentioned" in `proje-haritasi.md` |
| Bundled `rad-*` staleness (5 skills) | `diff -rq` vs workspace `.claude/skills/` masters | ✅ all IDENTICAL |
| `[FILL IN]` residue | `grep -rn "FILL IN" --include="*.md"` | ✅ none |
| Stale references to pruned content | `grep -rIl` for dmvc/horse/intraweb/dext/acbr/mysql-database/firebird-database outside legitimately-mentioning files (README provenance, CHANGELOG Removed, ACKNOWLEDGMENTS lineage, proje-haritasi scope note, rad-python's generic pytest example) | ✅ none |
| `.claude/settings.json` origin residue | content read | ✅ clean (boss/msbuild/generator allowlist fits this kit) |
| Origin-machine absolute paths | grep for `i9/Palestras` | ✅ fixed in `examples/file-copy-app/*.md` (were `file:///c:/i9/Palestras/ACBr/...` links from the upstream author's machine) |
| External claims verification | WebSearch against official sources | ✅ Delphi 13.1 Florence (embarcadero blog, blog.marcocantu.com), FireDAC `DriverID=MSSQL` params (docwiki), UniDAC `TUniConnection`/`SpecificOptions` (docs.devart.com), FastReport `TfrxDBDataSet` enable-per-report (fast-report.com manual), `TAdvStringGrid` capabilities (tmssoftware.com) — links recorded in ACKNOWLEDGMENTS |
| Skill-finder evidence for gap-fill | `npx skills find` × 7+ phrasings ("delphi", "vcl component", "firedac", "fastreport", "unidac", "sql server", "tms", "tmssoftware", "aurelius", "delphi component", "object pascal", "embarcadero") | ✅ no VCL-component/FireDAC/UniDAC/FastReport/TMS-UI skills exist in the ecosystem; `tmssoftware/skills` holds only the already-bundled aurelius/flexcel; SQL Server candidates (`josiahsiegel@sql-server-2025`, `fabriciofs@sqlserver-expert`) rejected as non-Delphi-oriented — authored in-kit instead per the `rad-web-scraping` fallback |

## Findings

### IMPORTANT-01 — 15 inherited skills lack the `## Usage` section

- **Location:** `.agents/skills/{aurelius-mapping, aurelius-objects,
  clean-code, code-review, delphi-memory-exceptions, delphi-patterns,
  design-patterns, devexpress-components, dunitx-testing, flexcel-vcl,
  postgresql-database, rad-repo-scaffold, refactoring, tdd-dunitx,
  threading}/SKILL.md`
- **Evidence:** `grep -qE "^## Usage"` per SKILL.md — 15 of 26 skills
  have no Usage table (the 5 new derivation skills, `delphi-http-client`,
  and the 5 `rad-*` utilities all have one).
- **Impact:** the workspace's template standard requires a `You say` /
  `What happens` table covering each invocation shape including the
  empty/ambiguous-input case; without it, trigger behavior is less
  predictable across tools.
- **Root cause (cross-claim pattern):** inherited wholesale from the base
  kit — `delphi-expert` itself predates the Usage-section mandate. This
  is one structural gap, not 15 independent ones, and it applies to the
  base kit too (flagged for the workspace's Maintenance Mode).
- **Suggested fix:** add a Usage table to each of the 15 skills (and
  propagate to `delphi-expert`). Not auto-applied — awaiting user
  approval per Step 11 discipline.

### IMPORTANT-02 — New examples are statically reviewed, not compiled

- **Location:** `examples/vcl-component-example.pas`,
  `examples/mssql-repository-example.pas`
- **Evidence:** no Delphi compiler exists in the build environment; the
  two new units were never compiled or executed. The mandate "verify
  example scripts by actually running them" could not be satisfied here.
- **Status:** **unverified** — static review only. The MSSQL example
  additionally needs a reachable SQL Server to exercise.
- **Suggested fix:** open both units in Delphi 13.x, compile, and run the
  DUnitX-less smoke path (drop `TDataSourceMonitor` usage in a scratch
  VCL app; run the repository against a dev database). Report back any
  compile errors for correction. Inherited examples were verified in the
  base kit's own history and were not re-verified here.

### OPTIONAL-01 — Portuguese-language residue in inherited content

- **Location:** scattered through inherited files, e.g.
  `.agents/rules/postgresql-patterns.md` (`meubanco`/`senha`/`Registro
  duplicado`), `.kiro/steering/structure.md` (`Entidades`, `MeuApp.*`
  sample names), several inherited examples' comments, CPF-based sample
  domains.
- **Evidence:** grep for `meubanco|senha|NomeProjeto|MeuApp` hits ~10
  inherited files.
- **Impact:** cosmetic — conventions are understandable, and the sample
  identifiers are syntactically valid; but the kit's own convention now
  says Turkish comments/English identifiers, so the residue is
  inconsistent with the declared standard.
- **Suggested fix:** batch-normalize sample values (`meubanco`→`mydb`,
  `senha`→`secret`, `MeuApp` stays as a neutral project name) in a
  follow-up pass; low priority. New content written at derivation time
  already follows the Turkish-comment convention.

### OPTIONAL-02 — Repo URL filled with the predicted publish target

- **Location:** `CONTRIBUTING*.md`, `SECURITY*.md`
  (`https://github.com/SecondLife/delphi-library-expert`)
- **Evidence:** the kit has not been published yet (publishing via
  `tools/publish-spec-kits.ps1` is a separate, explicitly-approved step);
  the URL is derived from `template-vars.json`'s
  `github_username_or_org` + the kit folder name.
- **Impact:** links 404 until publish. Alternative was leaving
  `[FILL IN]`, which reads as a broken template.
- **Suggested fix:** none needed if the publish step uses the same
  naming; re-check at publish time.

### OPTIONAL-03 — LICENSE stays MIT (`Delphi Clean Code`) — deliberate exception

- **Location:** `LICENSE`
- **Evidence:** the derivation chain (`delphicleancode/delphi-spec-kit` →
  `delphi-expert` → this kit) carries substantial MIT-licensed upstream
  content whose license notice must be preserved; documented in
  `ACKNOWLEDGMENTS.md` ("Derivation Lineage") and `proje-haritasi.md`.
- **Impact:** none — this mirrors `delphi-expert`'s own documented
  exception to the workspace's Apache-2.0 default. Recorded here so a
  later audit doesn't flag it as origin residue.

## Notes for the parent workspace (not this kit's defects)

1. `delphi-expert` shares IMPORTANT-01 (no Usage sections on the same 15+
   skills) and carried the `c:/i9/Palestras/...` absolute-path residue in
   `examples/file-copy-app/*.md` — both fixed/absent here, still present
   there. Candidate for Maintenance Mode on the base kit.
2. `skills-lock.json` at the workspace root is unaffected (derivation
   introduced no `npx skills` installs — ecosystem search came up empty
   and everything new was authored in-kit).
