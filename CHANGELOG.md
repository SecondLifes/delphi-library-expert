# Changelog

All notable changes to the **Delphi Library AI Spec-Kit** are documented
here. The format follows [Keep a Changelog](https://keepachangelog.com/),
and the kit itself follows Semantic Versioning.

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
