# Changelog

All notable changes to the **Delphi Library AI Spec-Kit** are documented
here. The format follows [Keep a Changelog](https://keepachangelog.com/),
and the kit itself follows Semantic Versioning.

## Mandatory: record every file that was added, removed or renamed

**Any commit that adds, deletes or renames a file under `.agents/rules/`,
`.agents/commands/`, `.agents/skills/`, `tools/`, or any root-level document
must name that file here, in the same commit.** Not "updated the rules" —
the actual path, and one clause saying what it is for.

Three things in this kit read the file inventory and go wrong silently when
it drifts: `docs/proje-haritasi.md` states what exists and how many, and the
count gate in `tools/verify-kit.ps1` compares those claims against disk;
`tools/generate-ai-configs.ps1` produces one copy or link per source file, so
a file nobody recorded is a file nobody notices going stale; and anyone
auditing this kit later reconstructs what happened from this file plus
`git log`.

A change that only edits the *contents* of an existing file needs no
inventory line — describe the behavior that changed instead. The rule is
about files appearing, disappearing or moving, because those are the changes
that break something else in the kit.

## [Unreleased]

### Changed — FastReport VCL skill

- `.agents/skills/fastreport-vcl/references/pitfalls.md` 11. madde: bantta `DataSet=""` bandı adı boş ilk köprüye bağlar, bant ilk veri kümesinin satır sayısınca döner (ERPPlus fişi, 2026-12-19; üç kopya aynı).


- **FastReport VCL skill rewritten from the installed 2027.1.0 sources.** Added `.agents/skills/fastreport-vcl/references/api.md`, `references/pitfalls.md`, `references/radreports.md`; `SKILL.md` is now a short entry with rules and a checklist (same content as the ERPPlus and rad-library copies, own intro paragraph).
- **Removed `tools/register.bat`.** Kits are no longer registered: a folder under the hub's `kits_root` with
  `AGENTS.md` and `settings.json` is a kit. `local-machine-registry.md` updated to match.

- Added Antigravity CLI support: every `.agents/rules/*.md` now declares a `trigger` (replacing `alwaysApply`; `globs` is a comma-separated string).

<!-- 2026-11-21, AGENTS.md under Codex's 32 KiB limit -->

### Changed

- **`AGENTS.md` cut from 33 645 to 27 334 bytes.** Codex reads `AGENTS.md` (plus the user's global
  `~/.codex/AGENTS.md`) only up to `project_doc_max_bytes`, 32 KiB by default, so the end of the file was never
  loaded. No rule was dropped: the SQL Server and PostgreSQL sections became one table of non-negotiables pointing at
  `.agents/rules/{mssql,postgresql}-patterns.md` (points those rules lack, `READ_COMMITTED_SNAPSHOT`, `SAVEPOINT` and
  full-text search, stay in the table); SOLID became a five-row table pointing at `solid-patterns.md` and the
  `delphi-patterns` skill's examples; the VCL, DevExpress and TMS/FastReport component prefix tables moved to
  `.agents/rules/delphi-conventions.md` ("Component Name Prefixes"); naming examples, the bad halves of two Clean
  Code examples and the skills paragraph of "AI Context Policy" were shortened.

<!-- 2026-11-20, Claude Code and Codex only -->

### Removed

Owner decision (2026-11-20): only Claude Code and Codex are supported; every other AI tool's files are gone.

- `.cursor/rules/*.mdc` (15 files: `analysis-output`, `delphi-conventions`, `design-patterns`, `kit-settings`,
  `library-packaging`, `local-machine-registry`, `memory-exceptions`, `mssql-patterns`, `performance-patterns`,
  `postgresql-patterns`, `refactoring`, `solid-patterns`, `sync-workflow`, `tdd-patterns`, `threading-patterns`) —
  generated Cursor rule copies.
- `.cursorignore` — Cursor indexing exclusions; protected nothing for Codex or Claude Code.
- `GEMINI.md`, `.gemini/rules/project-rules.md` — Gemini/Antigravity entry point and summary.
- `.github/copilot-instructions.md` — Copilot pre-prompt.
- `.kiro/steering/frameworks.md`, `product.md`, `structure.md`, `tech.md` — Kiro steering docs.

### Changed

- `tools/generate-ai-configs.ps1` no longer writes `.cursor/rules`; its only targets are `.claude/rules`,
  `.claude/commands` and the `.claude/skills` links. `tools/verify-kit.ps1` lost its Cursor rule-extension check.
- `sync-workflow.md`, `analysis-output.md`, `AGENTS.md` (header and "AI Context Policy" table), `.claude/CLAUDE.md`,
  both READMEs, both `CONTRIBUTING` files, `docs/ai-ignore-strategy.md`, `docs/proje-haritasi.md`, the
  `rad-prompt-studio` analysis prompt and the `rad-repo-scaffold` skill (`SKILL.md` description,
  `references/structure-catalog.md`) now describe exactly two tools. Where Codex reads was checked against the
  official docs (learn.chatgpt.com, openai/codex rust-v0.165.0): `AGENTS.md` from the Git root down to the working
  directory, skills from `.agents/skills/`; there is no repo-level ignore file (`deny_read` lives only in user/admin
  config). `structure-catalog.md` also no longer claims Claude Code reads `.agents/skills/` natively.

### Added

- `.agents/skills/rad-code-fix/` — bundled copy of the workspace's own
  `rad-code-fix` skill: `SKILL.md`, `agents/openai.yaml`,
  `references/finding-taxonomy.md`, `references/probe-patterns.md`,
  `references/toolchain-map.md`. Language- and toolchain-agnostic whole-file
  code auditing — it measures a baseline before changing anything, reports
  findings with evidence, applies approved repairs leaf-first from a dependency
  DAG, implements requested enhancements against acceptance criteria, and
  applies a findings report written elsewhere by re-verifying every entry
  against the code as it stands now rather than trusting it. Now part of the workspace's default skill
  bundle.

### Fixed

- `tools/verify-kit.ps1`: the placeholder check no longer reads `CHANGELOG.md` and `docs/*-analysis.md`.
- **Claude Code could not discover any of this kit's skills.** It looks only
  under `.claude/skills/`; `.agents/skills/` is not one of its discovery
  locations, so every skill here was unreachable by trigger matching and only
  worked if the user typed the generated `/<skill-name>` wrapper by hand.
  `tools/generate-ai-configs.ps1` now creates one junction (Windows, no
  elevation needed) / symlink per skill under `.claude/skills/`, pointing back
  at `.agents/skills/`. The links are gitignored and regenerated after a clone,
  so the "symlink degrades on clone" hazard that keeps rules as copies does not
  apply. Verified against `code.claude.com/docs/en/skills`.
- **Cursor ignored every rule in this kit.** `.cursor/rules/` held `.md` files;
  Cursor recognizes only `.mdc` there and silently skips anything else. The
  frontmatter was already correct — only the extension was wrong. The generator
  now writes `.mdc` and sweeps the old `.md` copies instead of leaving both.
  Verified against `cursor.com/docs/rules`.
- **Gemini CLI read nothing.** The AI-tool table pointed it at
  `.gemini/rules/project-rules.md`, but Gemini CLI builds context from the
  `GEMINI.md` hierarchy. Added a root `GEMINI.md` that imports that file rather
  than duplicating it. Verified against `geminicli.com/docs/cli/gemini-md`.
- **`.claude/settings.json` used invented keys.** `allowCommands`/`denyPaths`
  are not Claude Code settings, so the advertised `.env`/`.key` protection and
  the pre-approved generator command never existed. Rewritten to the real
  `permissions.allow`/`permissions.deny` schema.
- Corrected the false claim, repeated across this kit's rules, `AGENTS.md`,
  `docs/ai-ignore-strategy.md`, the READMEs and the generator itself, that
  `.agents/skills/` "is read as a fallback location natively by every supported
  tool." It is not, and that assumption is what left the skills unreachable.
- Fixed the mutually broken links between `prompt-engineer-analyst.md` and
  `design/prompt-patterns.md` in the bundled `rad-prompt-studio`.

### Added

- `.agents/rules/analysis-output.md` — the input-resolution and output-naming
  rule the three bundled `rad-prompt-studio` master prompts reference but which
  was not present in this kit, leaving them unable to resolve a report path.
- `tools/verify-kit.ps1` and `.github/workflows/verify.yml` — a mechanical
  consistency gate (generator drift, Cursor extension, skill-link presence,
  `SKILL.md` frontmatter, `[FILL IN` residue, README image links, `LICENSE`),
  runnable locally as `pwsh tools/verify-kit.ps1` and in CI from one script.

## [1.0.1] — 2026-08-03

### Fixed

- `CONTRIBUTING.md`/`.tr-TR.md` and `SECURITY.md`/`.tr-TR.md` linked to
  `github.com/SecondLife/delphi-library-expert` — a typo'd owner name
  (missing trailing `s`) that 404s. The real authenticated owner is
  `SecondLifes`; every link now points there. Root cause was a stale
  `github_username_or_org` value in the workspace's `template-vars.json`,
  already fixed upstream — this propagates that fix to files generated
  before the correction.

## [1.0.0] — 2026-07-22

Initial release, derived from this workspace's `delphi-expert` kit @
`2974e58` (Derivation Mode of `rad-template-builder`) and specialized for
Delphi 13.x library/VCL-component development.

### Added
- `vcl-component-architecture` skill (core): TComponent lifecycle,
  `Notification`/`FreeNotification`, streaming/DFM compatibility,
  property/component editors, runtime vs design-time packages —
  with `references/{component-lifecycle,streaming-and-properties,design-time-integration}.md`.
- `mssql-database` skill + `.agents/rules/mssql-patterns.md`: FireDAC
  `MSSQL` driver, OUTPUT/`SCOPE_IDENTITY()`, `MERGE WITH (HOLDLOCK)`,
  OFFSET/FETCH, isolation levels, PostgreSQL↔MSSQL differences table.
- `unidac-data-access`, `fastreport-vcl`, `tms-vcl-ui` skills (commercial
  suites, licensed-projects-only policy).
- `.agents/rules/library-packaging.md`: package split, SemVer,
  open-source license compliance.
- `.agents/rules/performance-patterns.md`: measure-first optimization.
- Examples: `vcl-component-example.pas`, `mssql-repository-example.pas`.
- Library-architect identity across `AGENTS.md`, `.claude/CLAUDE.md`,
  `.gemini/rules/project-rules.md`, `.github/copilot-instructions.md`
  (priority order, Turkish-chat/English-identifiers/Turkish-comments
  convention, approval gates for breaking changes and paid dependencies).

### Removed (relative to the base kit)
- Web-framework content: `dmvc-framework`, `horse-framework`,
  `intraweb-framework`, `dext-framework` skills and their rules/examples.
- `acbr-patterns` rule and example (Brazilian fiscal automation).
- `mysql-database`, `firebird-database` skills, rules and examples —
  this kit's database scope is Microsoft SQL Server + PostgreSQL.

### Changed
- README/ACKNOWLEDGMENTS/steering docs rebranded for the library scope;
  upstream credits (`delphi-expert`, `delphicleancode/delphi-spec-kit`)
  recorded in ACKNOWLEDGMENTS' Derivation Lineage section.
- Comment/XMLDoc language convention set to Turkish (was Portuguese
  residue from the upstream fork).
