# 📦 Delphi Library AI Spec-Kit

<div align="center">

**An opinionated ecosystem of rules, *skills* and *steerings* that turns your favorite AI into a senior Delphi 13 library & VCL component architect.**

[![🇹🇷 Türkçe ](https://img.shields.io/badge/Turkish-Türkiye-red)](README.tr-TR.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Delphi](https://img.shields.io/badge/Delphi-13%20Florence-red?logo=delphi)](https://www.embarcadero.com/products/delphi)
[![GitHub Copilot](https://img.shields.io/badge/GitHub%20Copilot-Ready-blue?logo=github)](https://github.com/features/copilot)
[![Cursor](https://img.shields.io/badge/Cursor-Rules-purple)](https://cursor.sh)
[![Claude](https://img.shields.io/badge/Claude-Code-brown?logo=anthropic)](https://claude.ai)
[![Gemini](https://img.shields.io/badge/Gemini-Skills-orange?logo=google)](https://gemini.google.com)
[![Kiro](https://img.shields.io/badge/Kiro-Steering-teal)](https://kiro.dev)

*[🇹🇷 Türkçe](README.tr-TR.md) · [Contributing](CONTRIBUTING.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Security](SECURITY.md) · [Acknowledgments](ACKNOWLEDGMENTS.md)*

![Overview](docs/images/overview.png)

</div>

> **Provenance:** derived from this workspace's [`delphi-expert`](../delphi-expert/) kit @ `2974e58`
> (itself a fork of [delphicleancode/delphi-spec-kit](https://github.com/delphicleancode/delphi-spec-kit)),
> specialized for **library and VCL component development** — web-framework content pruned,
> component-architecture / packaging / MSSQL / UniDAC / FastReport / TMS content added.

## 📋 Index

- [Turkish-](README.tr-TR.md)Türkçe
- [What is this project?](#-what-is-this-project)
- [Why use?](#-why-use-it)
- [Supported AI-Tools](#-supported-ai-tools)
- [Main Guidelines](#-key-guidelines-taught-to-ai)
- [Supported Frameworks](#️-supported-frameworks-and-libraries)
- [Kit Structure](#-kit-structure)
- [Quick Start](#-quick-start)
- [Code Examples](#-examples-of-good-practices)
- [Design & Philosophy](#-design--philosophy)
- [Acknowledgments](#-acknowledgments)
- [Contributions](#-contributions)

---

## 💡 What is this project?

The **Delphi Library AI Spec-Kit** is not a code framework — it's a set of **behavior guidelines** for your favorite AI. It "teaches" the assistant to design and build **reusable Delphi libraries and VCL components**:

- ✅ **Component-correct** — TComponent ownership, `Notification` nil-outs, DFM-safe published properties, runtime/design-time package split
- ✅ **Clean** — no *god classes*, no business logic in `OnClick`, small predictable public APIs
- ✅ **Secure** — zero *memory leaks* with `try..finally` and (ARC) interfaces; parameterized SQL only
- ✅ **Testable** — TDD with DUnitX, Fakes via interface, no real database in tests
- ✅ **Shippable** — SemVer discipline, CHANGELOG with explicit breaking changes, license-compliance checks before adapting any code

> Say goodbye to AI that forgets `FreeNotification`, breaks DFM compatibility with a renamed property, or ships a package that won't build without IDE units.

---

## 🤔 Why use it?

| Without Spec-Kit | With the Spec-Kit |
|---|---|
| Component fields dangle after a linked component is freed | `FreeNotification` + `Notification` pair always generated |
| `default` directive disagrees with the constructor | Streaming contract checked property by property |
| `DesignIntf` leaks into the runtime package | Strict runtime/design-time package split |
| `TStringList.Create` without `try..finally` | Memory gold standard always applied |
| Breaking API changes slipped silently | SemVer + CHANGELOG **Breaking** entries + approval gate |
| Tests coupled to the real database | Fakes via interface, quick and isolated tests |

---

## 🤖 Supported AI Tools

| Tool | Configuration File | How It Works |
|---|---|---|
| **GitHub Copilot** | `.github/copilot-instructions.md` | Pre-prompt injected into Workspace/Chat |
| **Cursor** | `.cursor/rules/*.md` (generated) | Rules loaded by context |
| **Claude Code** | `.claude/` (rules generated, skills shared) | Rules by context and skills in the terminal |
| **Codex CLI** | `AGENTS.md` | Reads it directly, no dedicated folder needed |
| **Google Gemini / Antigravity** | `.gemini/rules/project-rules.md` | Summary rules, condensed like `AGENTS.md` |
| **Kiro AI** | `.kiro/steering/*.md` | Stack and architectural constraints |
| **Any AI** | `AGENTS.md` | Universal rules (project root) |
| **All of the above** | `.agents/skills/*/SKILL.md` | Shared skills — Agent Skills open standard, one copy for every tool |

> Rules and commands have a single canonical source at `.agents/rules/` and
> `.agents/commands/`; `.claude/rules`, `.cursor/rules` and `.claude/commands`
> are generated from it by `tools/generate-ai-configs.ps1` — see
> `.agents/rules/sync-workflow.md`.

---

## 🌟 Key Guidelines Taught to AI

![Core Features](docs/images/core-features.png)

### 🧩 VCL Component Architecture

The kit's core craft: every component-typed field pairs `FreeNotification`
with a `Notification` nil-out; published `default`s agree with the
constructor; `csDesigning`/`csLoading` guards suppress side effects;
design-time code (`DesignIntf`, editors, `Register`) never reaches the
runtime package.

```pascal
procedure TMyComponent.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = FDataSource) then
    FDataSource := nil;   //asılı pointer koruması — her bileşen alanında zorunlu
end;
```

### 🧠 Memory Management Zero-Leak

The AI enforces the pattern: every `.Create` without *Owner* requires `try..finally` on the **immediately** subsequent line. Also teaches the use of **Interfaces** (ARC reference counting) for automatic lifetime management — without manual `Free`.

```pascal
//✅ Gold Standard — ALWAYS generated by AI with Spec-Kit
var LList: TStringList;
begin
  LList := TStringList.Create;
  try
    LList.Add('item');
  finally
    LList.Free;
  end;
end;
```

### 📦 Packaging, SemVer & Licensing

Runtime (`MyLibR.dpk`) / design-time (`MyLibD.dpk`) split, `$(Auto)` LIB
suffix, dotted library-owned unit namespaces, Semantic Versioning with
explicit **Breaking** CHANGELOG entries, and a license-compliance table
(MIT/BSD/Apache ✅, MPL file-level, LGPL ⚠️ static linking, GPL ❌)
checked before adapting any external code.

### 🧪 TDD with DUnitX

*Red-Green-Refactor* flow with Fakes isolated per interface. No coupling to the database in tests.

```pascal
[Test]
procedure ProcessOrder_WithoutStock_RaisesException;
begin
  Assert.WillRaise(
    procedure begin FSut.Process(FEmptyOrder); end,
    EInvalidOrderException
  );
end;
```

### 🏛️ SOLID and Clean Architecture

- **S** — One class, one responsibility. `TCustomerValidator` does not save to the database.
- **O** — Extension via interfaces, without modifying existing code.
- **L** — Inheritance only with a clear contract. Preferred interfaces.
- **I** — Small and specific interfaces. Avoid giant interfaces.
- **D** — Dependency injection in the constructor, never hardcoded concrete instances.

### 📖 Clean Code — Pascal Guide

Consistent and mandatory nomenclatures:

| Category | Convention | Example |
|---|---|---|
| Parameters | Prefix `A` | `ACustomerName` |
| Private fields | Prefix `F` | `FCustomerName` |
| Local variables | Prefix `L` | `LCustomer` |
| Classes | Prefix `T` | `TCustomerService` |
| Interfaces | Prefix `I` | `ICustomerRepository` |
| Exceptions | Prefix `E` | `ECustomerNotFound` |

---

## 🛠️ Supported Frameworks and Libraries

| Framework | Domain | Rules Included |
|---|---|---|
| **VCL Component Architecture** | Runtime/design-time components | Ownership, Notification, streaming/DFM, editors, package split |
| **Library Packaging** | Distribution & versioning | Runtime/design-time .dpk, SemVer, CHANGELOG, license compliance |
| **Microsoft SQL Server** | Corporate Database | FireDAC connection, OUTPUT/IDENTITY, MERGE, OFFSET/FETCH, isolation |
| **PostgreSQL Database** | Modern Database | FireDAC Connection, UPSERT, JSONB, Full-Text Search, PL/pgSQL |
| **UniDAC (Devart)** | Data-access alternative | TUniConnection/providers/SpecificOptions — where licensed |
| **DevExpress** | Advanced Enterprise UI | `TcxGrid`, `TdxLayoutControl`, skins and export |
| **TMS VCL UI Pack** | Grid/edit/panel UI | `TAdvStringGrid` family, batch fills, built-in IO |
| **FastReport VCL** | Reporting | `TfrxReport`/`TfrxDBDataSet` wiring, exports, script discipline |
| **TMS Aurelius** | ORM | Entity mapping, `TObjectManager` CRUD/transactions |
| **TMS FlexCel** | Excel | `TXlsFile`, `TFlexCelReport` |
| **HTTP Client** | REST/JSON consumption | `THTTPClient`/`TRESTClient`, timeouts, async, auth |
| **DUnitX** | Unit Tests | Red-Green-Refactor, Fakes via interface |
| **Design Patterns GoF** | Design Patterns | Creational, Structural and Behavioral with interfaces and ARC |
| **Threading** | Multi-Threading | TThread, TTask, Synchronize/Queue, TCriticalSection, PPL |
| **Performance** | Measure-first optimization | TStopwatch/profilers, data-structure selection, batching |
| **Code Refactoring** | Code Smells and Techniques | Extract Method/Class, Guard Clauses, Strategy, Parameter Object |

---

## 📂 Kit Structure

```
delphi-library-expert/
│
├── AGENTS.md                        # 🌐 Universal rules (Codex, Copilot, Kiro, Antigravity, Gemini)
├── README.md / README.tr-TR.md      # This file, English/Turkish pair
├── LICENSE                          # MIT (inherited from the upstream fork — see Provenance)
├── CHANGELOG.md                     # This kit's own release history
├── CODE_OF_CONDUCT.md               # Contributor Covenant v1.4
├── CONTRIBUTING.md / CONTRIBUTING.tr-TR.md
├── SECURITY.md / SECURITY.tr-TR.md
├── ACKNOWLEDGMENTS.md / ACKNOWLEDGMENTS.tr-TR.md
│
├── .agents/                         # 📦 SINGLE SOURCE OF TRUTH — edit here, nowhere else
│   ├── rules/                       # Context-specific rules (12 files)
│   │   ├── sync-workflow.md         # How this whole multi-tool setup is kept in sync — read first
│   │   ├── delphi-conventions.md    # Naming conventions and code style
│   │   ├── memory-exceptions.md     # Memory management and exception patterns
│   │   ├── library-packaging.md     # Packages, SemVer, license compliance
│   │   ├── performance-patterns.md  # Measure-first optimization discipline
│   │   ├── tdd-patterns.md          # TDD and DUnitX
│   │   ├── solid-patterns.md        # SOLID and DDD
│   │   ├── design-patterns.md       # Design Patterns GoF
│   │   ├── refactoring.md           # Code refactoring
│   │   ├── mssql-patterns.md        # Microsoft SQL Server (OUTPUT, MERGE, isolation)
│   │   ├── postgresql-patterns.md   # PostgreSQL (UPSERT, JSONB, FTS)
│   │   └── threading-patterns.md    # Threading (TThread, TTask, Synchronize/Queue)
│   ├── commands/
│   │   └── review.md                # Slash-command source: /review
│   └── skills/                      # On-demand skills (SKILL.md per folder) — read natively by
│       │                            # Claude Code, Cursor, Codex CLI, Copilot and Gemini/Antigravity
│       ├── vcl-component-architecture/ # ⭐ Core: TComponent lifecycle, streaming, editors, packages
│       ├── mssql-database/          # SQL Server via FireDAC
│       ├── postgresql-database/     # PostgreSQL via FireDAC
│       ├── unidac-data-access/      # Devart UniDAC (where licensed)
│       ├── fastreport-vcl/          # FastReport VCL reporting
│       ├── tms-vcl-ui/              # TMS VCL UI Pack components
│       ├── devexpress-components/   # DevExpress UI
│       ├── aurelius-mapping/        # TMS Aurelius ORM — entity mapping attributes
│       ├── aurelius-objects/        # TMS Aurelius ORM — TObjectManager CRUD/transactions
│       ├── flexcel-vcl/             # TMS FlexCel — Excel from Delphi/VCL
│       ├── delphi-http-client/      # Consuming HTTP/REST APIs (THTTPClient, TRESTClient)
│       ├── clean-code/              # Clean Code and Pascal Guide
│       ├── delphi-memory-exceptions/# Memory management and try..finally
│       ├── delphi-patterns/         # Repository, Service, Factory
│       ├── design-patterns/         # Design Patterns GoF (23 patterns)
│       ├── refactoring/             # Refactoring (10 techniques, before/after)
│       ├── tdd-dunitx/              # TDD with DUnitX
│       ├── dunitx-testing/          # Unit testing
│       ├── threading/               # Threading (TThread, TTask, PPL, thread-safety)
│       ├── code-review/             # Code review
│       ├── delphi-build/            # Command-line builds — rsvars+MSBuild+log capture, dcc error catalog
│       ├── delphi-encoding/         # UTF-8 BOM discipline for Delphi sources (Turkish comments!)
│       ├── spring4d-di/             # Spring4D DI container & collections (conditional — where already used)
│       ├── dmvcframework/           # DelphiMVCFramework core — controllers, ActiveRecord, DI, JWT, SSE
│       ├── dmvcframework-minimal-api/ # DMVC lambda routes (Prefix/MapGet), filters, uploads
│       ├── dmvcframework-webapp/    # Server-side views — TemplatePro + HTMX, ViewData ownership
│       ├── dmvcframework-ui/        # DMVC wizard UI layer — Bootstrap 5.3, style.css, dark mode
│       ├── dmvcframework-security/  # Secure coding for DMVC endpoints (IDOR, SQLi, XSS, CSRF, JWT)
│       ├── dmvcframework-testing/   # In-process IMVCServer + IMVCRESTClient + DUnitX integration tests
│       ├── htmx-skill/              # Index of the official htmx.org documentation
│       ├── rad-repo-scaffold/       # Bootstrap a purpose-fit AI-ready repo structure
│       ├── rad-prompt-studio/       # Design/Analyze/Edit AI prompts, rules and skills — five-lens methodology
│       ├── rad-skill-finder/        # Checks for an existing skill before writing a capability from scratch
│       ├── rad-python/              # Helper/one-off scripting when a task needs it
│       ├── rad-web-scraping/        # Structured data extraction from the web
│       └── rad-powershell-master/   # PowerShell 7+ expertise — scripts, modules, CI/CD, cross-platform
│
├── tools/
│   ├── generate-ai-configs.ps1      # Regenerates .claude/rules, .cursor/rules, .claude/commands
│   └── resize-images.bat            # Shrinks oversized generated banner PNGs
│
├── .claude/                         # CLAUDE.md (hand-authored) + generated rules/commands
├── .github/copilot-instructions.md  # 🤖 Pre-prompt for GitHub Copilot
├── .cursor/rules/                   # ⚙️ GENERATED from .agents/rules — do not hand-edit
├── .gemini/rules/project-rules.md   # Hand-authored Gemini/Antigravity summary
├── .kiro/steering/                  # product.md, tech.md, structure.md, frameworks.md
├── .specify/                        # AI-assisted spec templates
│
├── docs/
│   ├── proje-haritasi.md            # File-by-file map of this kit (Turkish)
│   ├── ai-ignore-strategy.md        # What AI agents should/shouldn't index
│   └── delphi-library-expert-analysis.md  # Five-lens self-audit
│
├── Prompts/
│   └── image-prompts.md / .tr-TR.md # README banner prompts — self-contained, kit-unique art direction
│
├── src/                              # 📝 Default AI-generated output location (see AGENTS.md "Working Directory")
│   └── README.md
│
└── examples/
    ├── vcl-component-example.pas     # ⭐ Full component contract (Notification, defaults, Loaded)
    ├── mssql-repository-example.pas  # Repository with FireDAC + SQL Server (OUTPUT, MERGE, paging)
    ├── postgresql-repository-example.pas # Repository with FireDAC + PostgreSQL
    ├── clean-unit-example.pas        # Well-organized unit (Golden Path)
    ├── memory-exception-example.pas  # Correct memory and exception patterns
    ├── repository-pattern.pas        # Complete Repository Pattern
    ├── service-pattern.pas           # Complete Service Pattern
    ├── design-patterns-example.pas   # Design Patterns GoF in practice
    ├── refactoring-example.pas       # Refactoring before/after (6 techniques)
    ├── tdd-dunitx-example.pas        # TDD and DUnitX in practice
    ├── threading-example.pas         # Threading patterns (TTask, BackgroundWorker, Producer-Consumer)
    ├── file-copy-app/                # 📦 Complete app example: file copy with service layer
    └── i18n-app/                     # 📦 Complete app example: internationalization (i18n)
```

---

## ⚡ Quick Start

### 1. Get the kit

Copy this kit's folder (or clone its repository once published) next to your Delphi project.

### 2. Copy to the root of your Delphi project

```
YourProject/
├── MyLib.dpk / MyApp.dpr
├── AGENTS.md          ← copy from the root
├── .agents/           ← copy the folder (single source of truth: rules, commands, skills)
├── tools/             ← copy the folder (generate-ai-configs.ps1)
├── .claude/           ← copy the folder (generated rules/commands already included)
├── .github/           ← copy the folder
├── .cursor/           ← copy the folder (generated rules already included)
├── .gemini/           ← copy the folder
├── .kiro/             ← copy the folder
└── .specify/          ← copy the folder (optional — spec templates)
```

If you later add or edit a file under `.agents/rules/` or `.agents/commands/`,
re-run `pwsh tools/generate-ai-configs.ps1` from the project root to refresh
`.claude/rules`, `.cursor/rules` and `.claude/commands`.

### 3. AI automatically takes over the rules

- **Claude Code** — Applies `.claude/CLAUDE.md`, reads `.claude/rules/*.md` (generated) and `.agents/skills/*/SKILL.md` directly
- **Cursor** — Reads `.cursor/rules/*.md` (generated) automatically by context
- **Codex CLI** — Reads `AGENTS.md` at the project root, plus `.agents/skills/*/SKILL.md`
- **GitHub Copilot** — Reads `.github/copilot-instructions.md` in workspace, plus `.agents/skills/*/SKILL.md`
- **Antigravity / Gemini** — Reads `.gemini/rules/project-rules.md`, plus `.agents/skills/*/SKILL.md`
- **Kiro** — Reads `.kiro/steering/*.md` as fixed product context

> **No additional configuration required.** Open the project, use your preferred AI and notice the difference.

---

## 💡 Examples of Good Practices

### The component contract in one glance

```pascal
procedure TDataSourceMonitor.SetDataSource(const AValue: TDataSource);
begin
  if FDataSource = AValue then
    Exit;
  if Assigned(FDataSource) then
    FDataSource.RemoveFreeNotification(Self);
  FDataSource := AValue;
  if Assigned(FDataSource) then
    FDataSource.FreeNotification(Self);   //silinirse Notification haber verir
end;
```

Full version: [`examples/vcl-component-example.pas`](examples/vcl-component-example.pas).

### Library layout

```
src/
├── source/    ← MyLib.Core.*, MyLib.UI.* units
├── packages/  ← MyLibR.dpk (runtime) + MyLibD.dpk (design-time), per Delphi version
├── tests/     ← DUnitX project + Fakes
├── samples/   ← Simple VCL sample app
└── docs/      ← Public API description, CHANGELOG, migration notes
```

### Test with Fake via Interface

```pascal
type
  TFakeOrderRepository = class(TInterfacedObject, IOrderRepository)
  private
    FOrders: TObjectList<TOrder>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Save(AOrder: TOrder);
    function FindById(AId: Integer): TOrder;
  end;
```

---

## 🎯 Design & Philosophy

![Design & Philosophy](docs/images/design-philosophy.png)

**Reusable by Construction.**

This kit optimizes for one value above all others: code that can be
*safely consumed by projects you'll never see*. That's why the component
contract (Notification pairing, streaming defaults, package hygiene) and
the release contract (SemVer, explicit breaking changes, license
compliance) are enforced as hard patterns rather than style suggestions —
in a published library, one dangling component reference or one silently
renamed published property breaks somebody else's build, and you can't
fix their DFMs for them. The deliberate tradeoff: this kit will keep
nudging toward more ceremony (deprecation shims, `Assign` overrides,
two-package splits) than a quick internal tool strictly needs, because a
library's mistakes compound in every downstream project, while the
ceremony is paid once, at write time.

---

## 🚫 AI Ignore / Context Checklist

This project enforces a multi-layer strategy to control what AI agents index and use as context. Before submitting a PR:

- [ ] Build output folders of any new subproject are covered by `.gitignore`
- [ ] `.cursorignore` includes any new heavy or binary paths
- [ ] Essential instruction files (`AGENTS.md`, rules, skills, examples) are **NOT** excluded
- [ ] `.vscode/settings.json` excludes are up to date for new artifact types
- [ ] No secrets (`*.key`, `*.pfx`, `.env`) are committed or referenced

> See [docs/ai-ignore-strategy.md](docs/ai-ignore-strategy.md) for the full rationale and maintenance guide.

---

## 🙏 Acknowledgments

See [ACKNOWLEDGMENTS.md](ACKNOWLEDGMENTS.md) for the open-source projects,
commercial tools, and references this kit was built on — including its
derivation lineage (`delphi-expert` → this kit).

---

## 🤝 Contributions

Pull Requests are welcome! If your favorite Delphi library or component suite needs a guide for AI, add:

1. **Rule** → `.agents/rules/your-topic.md`, then run `pwsh tools/generate-ai-configs.ps1` to regenerate `.claude/rules/` and `.cursor/rules/` — do **not** hand-edit those two folders directly, your change will be overwritten on the next run.
2. **Skill** → `.agents/skills/your-topic/SKILL.md` (one copy, read natively by every supported tool — no content to regenerate, but run `pwsh tools/generate-ai-configs.ps1` afterward so Claude Code also gets the matching `/your-topic` command wrapper).
3. **Reference** → mention it in `AGENTS.md` (and `.gemini/rules/project-rules.md` if it's framework/database-specific, matching the existing entries).

See [CONTRIBUTING.md](CONTRIBUTING.md) for the full process.

---

## 🗣️ AI Commands You Can Use

Open **this kit itself** as the working folder in any supported AI CLI (Claude Code, Codex, Gemini/Antigravity, Cursor) — the commands below run locally, driven by the bundled `rad-prompt-studio` skill and this kit's own `AGENTS.md`:

| You say | What happens |
|---|---|
| `Sistemi analiz et` / `Analyze the system` | Analyzes this kit's own system layer (`.agents/skills/`, `.agents/rules/`, `.agents/commands/`, `AGENTS.md`, `.claude/CLAUDE.md`) — `examples/`, `docs/`, `src/`, `tools/` stay out unless you ask. The report lands in this kit's own `analysis/result/{ai}_v{n}.md` — a local working artifact, gitignored by design; the permanent record of applied fixes is git history + issues + CHANGELOG. |
| `Değerlendir` / `Evaluate the findings` | Grades the existing reports in `analysis/result/` against current content (`STILL_VALID`/`STALE`/`REFUTED`...), presents a correction list, and waits for your approval. |
| `Düzelt: <hedef>` / `Fix <target>` | Approval-gated edit: analysis → evaluation of priors → your explicit approval → the edit. If the edited file is a bundled shared skill (`rad-*`) and this kit sits inside its parent AI-Spec-Kits-Maker workspace, the same fix is applied to the parent's master copy too — both sides stay current. |
| `<konu> için skill var mı?` / `Is there a skill for <topic>?` | The bundled `rad-skill-finder` searches local → `npx skills` ecosystem → directories → MCP/plugin registries → web with visible evidence (≥3 query phrasings); finds go through quarantine + a security scan, then a single install approval. |

---

<div align="center">

Made with ❤️ for the **Delphi** community.

*[🇹🇷 Türkçe](README.tr-TR.md) · [Contributing](CONTRIBUTING.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Security](SECURITY.md) · [Acknowledgments](ACKNOWLEDGMENTS.md)*

*If this kit helped you, leave a ⭐ in the repository!*

</div>
