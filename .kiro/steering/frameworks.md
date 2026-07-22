# Frameworks — Delphi Library Spec-Kit

## Supported Frameworks & Suites

This spec-kit targets reusable **library and VCL component development**.
The supported building blocks:

### VCL Component Architecture (Core)

- **When to use:** Any reusable component meant for the IDE palette or package distribution.
- **Discipline:** TComponent ownership, `Notification`/`FreeNotification` pairing, streaming/DFM compatibility, `csDesigning`/`csLoading` guards, runtime vs design-time package split.
- **Skills:** `.agents/skills/vcl-component-architecture/SKILL.md`
- **Rules:** `.agents/rules/library-packaging.md`

### DevExpress Components

- **When to use:** Rich desktop interfaces with advanced grids, dashboards, layouts — only where the project licenses DevExpress.
- **Style:** Component-based (design-time + runtime) VCL
- **Features:** TcxGrid, TdxLayoutControl, skins, export, advanced filters
- **Installation:** DevExpress commercial license
- **Skills:** `.agents/skills/devexpress-components/SKILL.md`

### TMS VCL UI Pack

- **When to use:** Grid/edit/panel-rich UIs in projects that license TMS — distinct from TMS Aurelius (ORM) and TMS FlexCel (Excel), which have their own skills.
- **Features:** TAdvStringGrid family (CSV/XLS/HTML IO, grouping, filtering), Adv* editors, panels, mini-HTML rendering
- **Skills:** `.agents/skills/tms-vcl-ui/SKILL.md`

### FastReport VCL

- **When to use:** Banded reporting (invoices, lists, documents) with print/preview/PDF export — where licensed.
- **Discipline:** One `TfrxDBDataSet` per participating dataset; data shaping in SQL; report script is presentation-only.
- **Skills:** `.agents/skills/fastreport-vcl/SKILL.md`

### Microsoft SQL Server Database

- **When to use:** Corporate Windows-centric backends, existing MSSQL estates.
- **Access:** Via FireDAC (`MSSQL` driver, Microsoft ODBC Driver for SQL Server required on targets).
- **Features:** IDENTITY/SEQUENCE, OUTPUT clause, MERGE upsert, OFFSET/FETCH paging, snapshot isolation, window functions.
- **Critical rules:** `OUTPUT`+`Open` (not `ExecSQL`), `SCOPE_IDENTITY()` never `@@IDENTITY`, `MERGE WITH (HOLDLOCK)`, `datetime2` over `datetime`.
- **Skills:** `.agents/skills/mssql-database/SKILL.md`
- **Rules:** `.cursor/rules/mssql-patterns.md`

### PostgreSQL Database

- **When to use:** Modern projects, cloud-native, when you need JSONB, Full-Text Search, UPSERT, Arrays or advanced partitioning.
- **Access:** Via FireDAC (driver `PG`) — client library `libpq.dll`.
- **Features:** IDENTITY (SQL Standard), UPSERT (`ON CONFLICT`), indexable JSONB, Full-Text Search (`tsvector`), recursive CTEs, Window Functions, ENUM types, Schemas, Partitioning, LISTEN/NOTIFY, extensions (`pgcrypto`, `pg_trgm`).
- **Critical rules:** `IDENTITY` instead of `SERIAL`, CharacterSet UTF8, `RETURNING` with `Open`, metadata via `information_schema`.
- **Skills:** `.agents/skills/postgresql-database/SKILL.md`
- **Rules:** `.cursor/rules/postgresql-patterns.md`

### UniDAC (Devart) — Data Access Alternative

- **When to use:** Projects already licensed on UniDAC, or where direct-mode deployment (no native client libraries) is a hard requirement.
- **Style:** `TUniConnection`/`TUniQuery` + per-provider units + `SpecificOptions`.
- **Skills:** `.agents/skills/unidac-data-access/SKILL.md`

### Threading & Multi-Threading

- **When to use:** Time-consuming operations that block the UI, parallel data processing, async components, thread pools.
- **Approaches:** `TThread.CreateAnonymousThread` (simple), `TTask.Run` (modern PPL), `TParallel.For` (loops), `TFuture<T>` (asynchronous result), `TThread` legacy (permanent workers).
- **Rule of Thumb:** NEVER access VCL from secondary thread → `TThread.Synchronize` (blocking) or `TThread.Queue` (non-blocking).
- **Thread-Safety:** `TCriticalSection`, `TMonitor`, `TInterlocked`, `TThreadList<T>`, `TMultiReadExclusiveWriteSynchronizer`, `TThreadedQueue<T>`.
- **Skills:** `.agents/skills/threading/SKILL.md`
- **Rules:** `.cursor/rules/threading-patterns.md`

## Decision Guides

```
Reusable capability needed?
├── Installable IDE component → vcl-component-architecture (+ library-packaging rules)
├── Non-visual library/API → library layout (source/packages/tests) + SemVer
└── One-off app code → layered structure (Domain/Application/Infrastructure/Presentation)
```
```
Database needed?
├── Corporate Windows/MSSQL estate → Microsoft SQL Server
└── Modern/cloud-native → PostgreSQL
   (component layer: FireDAC default; UniDAC where already licensed)
```
```
UI/Reporting needed?
├── Rich desktop grid/layout → DevExpress (if licensed) or TMS VCL UI (if licensed)
├── Banded reports/PDF → FastReport VCL (if licensed)
└── Excel generation → FlexCel (see flexcel-vcl skill)
```

## Common Combinations

| UI | Data | Scenario |
|----------|---------|-------------------------|
| DevExpress (VCL) | FireDAC + MSSQL | Corporate desktop line-of-business |
| TMS VCL UI | FireDAC + PostgreSQL | Modern desktop tooling |
| Custom components (this kit) | — | Redistributable component package |
| VCL + FastReport | FireDAC + either DB | Document/report-heavy desktop app |

## Transversal Golden Rule (Memory and Exceptions)

Regardless of the chosen framework or ecosystem:
1. **Zero the possibility of Memory Leaks**: Any Class without `Reference Count` and without `Owner` injected must be instantiated next to a `try` and released in the `finally` block.
2. **Transparent and Domain Exceptions**: Do not "silence" generic error processing (`on E: Exception do`). Transform Infrastructure into typed exceptions and ensure correct propagation, letting the application intercept in the global handler for the UI.

## General Rules for All Frameworks

- SOLID applies regardless of the framework
- Clean Code applies regardless of the framework
- Pascal Guide nomenclature always applies
- Unit tests with DUnitX are mandatory
- Public API discipline and SemVer (`.agents/rules/library-packaging.md`) apply to every reusable deliverable
