# 🙏 Acknowledgments

**Delphi Library AI Spec-Kit** stands on the shoulders of the projects,
commercial tools, and communities below. This page exists to credit them
explicitly — not just link to them once in a README aside.

> Note: GitHub doesn't have a dedicated "Acknowledgments" tab the way it
> does for Security (via `SECURITY.md`) — this file earns its visibility
> by being linked from the README's badge row and index instead.

## 🌱 Derivation Lineage

| Source | Relationship | License |
|---|---|---|
| `delphi-expert` (this workspace's kit, @ commit `2974e58`) | The base kit this one was derived from — its conventions, memory/threading/SOLID/testing rules, PostgreSQL/DevExpress/Aurelius/FlexCel/HTTP-client skills and the whole multi-tool sync architecture carry over | MIT |
| [delphicleancode/delphi-spec-kit](https://github.com/delphicleancode/delphi-spec-kit) | The upstream project `delphi-expert` itself was forked from — the `LICENSE` file's copyright holder (`Delphi Clean Code`) is preserved from there | MIT |

## 📖 Open Source

| Project | What it's used for here | License |
|---|---|---|
| [DUnitX](https://github.com/VSoftTechnologies/DUnitX) | Unit-testing framework — `.agents/rules/tdd-patterns.md` and the `tdd-dunitx`/`dunitx-testing` skills teach `[TestFixture]`/`[Test]`, Red-Green-Refactor and Fakes-via-interface | Apache-2.0 |
| [PostgreSQL](https://www.postgresql.org/) | Modern SQL database — `.agents/rules/postgresql-patterns.md` and the `postgresql-database` skill teach UPSERT (`ON CONFLICT`), JSONB, and `IDENTITY` columns | PostgreSQL License (permissive, MIT/BSD-style) |
| [RESTRequest4Delphi](https://github.com/viniciussanchez/RESTRequest4Delphi) | Fluent HTTP client option covered by the `delphi-http-client` skill | MIT |
| [Spring4D](https://bitbucket.org/sglienke/spring4d) | DI container and interface-based collections — taught by the conditional `spring4d-di` skill (for projects that already use it); API claims verified against its official documentation | Apache-2.0 |
| [DelphiMVCFramework](https://github.com/danieleteti/delphimvcframework) | REST/web framework for Delphi — covered by the seven `dmvcframework*`/`htmx-skill` skills | Apache-2.0 |
| [danieleteti/delphi-ai-skills](https://github.com/danieleteti/delphi-ai-skills) | The seven DMVC/htmx skills (`dmvcframework`, `-minimal-api`, `-webapp`, `-ui`, `-security`, `-testing`, `htmx-skill`) were installed **verbatim** from this repo (v0.1.0, verified by its author against DMVCFramework 3.5.0 sources); its security skill in turn adapts [VibeSec](https://github.com/BehiSecc/VibeSec-Skill) (Apache-2.0) | Apache-2.0 |
| [adrianosantostreina/delphi-dev](https://github.com/adrianosantostreina/delphi-dev) | Claude Code plugin whose knowledge base (v3.0.0) was **selectively adapted** into this kit after a three-AI merge-feasibility analysis (`analysis/result/delphi-dev/`): the `delphi-build` and `delphi-encoding` skills, `clean-code/references/numeric-locale.md`, `vcl-component-architecture/references/embedded-resources.md`, the FireDAC driver-registration notes in the database skills, the threading closure-capture section, and the inspiration for `spring4d-di` — all rewritten to this kit's conventions | MIT |

## 💼 Commercial

| Product/Vendor | What it's used for here | Notes |
|---|---|---|
| [Microsoft SQL Server](https://www.microsoft.com/en-us/sql-server) (Microsoft) | Corporate SQL database — `.agents/rules/mssql-patterns.md` and the `mssql-database` skill teach the FireDAC `MSSQL` driver, `OUTPUT`/`SCOPE_IDENTITY()`, `MERGE WITH (HOLDLOCK)` and isolation levels | Commercial (Express/Developer editions free); requires the Microsoft ODBC Driver for SQL Server on deployment targets |
| [Devart UniDAC](https://www.devart.com/unidac/) (Devart) | Universal data access components — the `unidac-data-access` skill teaches `TUniConnection`/`TUniQuery`, per-provider units and `SpecificOptions` as a FireDAC alternative for already-licensed projects | Commercial license required |
| [FastReport VCL](https://www.fast-report.com/) (Fast Reports Inc.) | Banded reporting — the `fastreport-vcl` skill teaches `TfrxReport`/`TfrxDBDataSet` wiring, band design and export filters | Commercial license required (embedded editions have shipped with some RAD Studio SKUs — verify per project) |
| [TMS VCL UI Pack](https://www.tmssoftware.com/site/tmsvcluipack.asp) (TMS Software) | Grid/edit/panel UI components — the `tms-vcl-ui` skill teaches the `TAdvStringGrid` family conventions | Commercial license required |
| [TMS Aurelius](https://www.tmssoftware.com/site/aurelius.asp) (TMS Software) | ORM for Delphi — the `aurelius-mapping` and `aurelius-objects` skills teach entity-mapping attributes and `TObjectManager` persistence/lifetime rules | Commercial license required; skill content is guidance, not a bundled copy of the library |
| [TMS FlexCel](https://www.tmssoftware.com/site/flexcel.asp) (TMS Software) | Excel/PDF/HTML generation library — the `flexcel-vcl` skill teaches the `TXlsFile` and `TFlexCelReport` APIs for Delphi | Commercial license required; no Office/Excel installation needed at runtime |
| [DevExpress VCL Subscription](https://www.devexpress.com/products/vcl/) | Advanced Delphi UI component suite — the `devexpress-components` skill teaches `TcxGrid`, `TdxLayoutControl` and skin conventions | Commercial license required |
| [Embarcadero RAD Studio / Delphi 13 Florence](https://www.embarcadero.com/products/rad-studio) | The platform itself — VCL, FireDAC, DUnitX integration, package system | Commercial license required |

## 📚 References & Inspiration

Style guides, official documentation, and prior art consulted while
building this kit's rules and conventions (not dependencies — just
sources of guidance):

- [Embarcadero Delphi/Object Pascal documentation (DocWiki)](https://docwiki.embarcadero.com/RADStudio/en/Main_Page) — language/RTL/VCL reference underlying the naming, memory-management and component-architecture rules; the FireDAC MSSQL connection parameters in `mssql-database` were verified against [Connect to Microsoft SQL Server (FireDAC)](https://docwiki.embarcadero.com/RADStudio/en/Connect_to_Microsoft_SQL_Server_(FireDAC))
- [Devart UniDAC documentation](https://docs.devart.com/unidac/basics.htm) — `TUniConnection`/`ProviderName`/`SpecificOptions` facts in `unidac-data-access` were verified here
- [FastReport VCL manuals](https://www.fast-report.com/public_download/docs/FRVCL/online/en/FastReportVCL/UserManual/en-US/Creating_reports/TfrxDBDataSet_component.html) — `TfrxDBDataSet` wiring facts in `fastreport-vcl` were verified here
- [TMS Software product documentation](https://www.tmssoftware.com/site/advgrid.asp) — `TAdvStringGrid` capability claims in `tms-vcl-ui` were verified here
- Gang of Four *Design Patterns* — structure and terminology for the 23 patterns covered in `design-patterns.md` and the `design-patterns` skill
- Martin Fowler's *Refactoring* — code-smell catalogue and technique names used in `refactoring.md` (Extract Method, Extract Class, Guard Clauses, etc.)

## 👥 Project Contributors

People who have contributed to this kit itself (its rules, skills, and
conventions — not the upstream projects credited above).

- baspinar99@gmail.com
- emr.pov@gmail.com
- re.baspinar@gmail.com

---

*If this kit uses something not credited here, please open an issue —
omissions are oversights, not deliberate.*
