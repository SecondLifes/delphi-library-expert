# Technical Stack — Delphi Library Development

## Language and Compiler

- **Language:** Object Pascal (Delphi 13.x Florence)
- **Compiler:** dcc32 (32-bit) / dcc64 (64-bit)
- **Build System:** MSBuild (via `.dproj`)
- **Native IDE:** RAD Studio / Delphi

## Main Frameworks

| Framework | Usage |
|-----------|-----|
| **VCL** | Windows desktop interfaces & component development |
| **FireDAC** | Universal Database Access (default) |
| **UniDAC** | Devart data access — where already licensed |
| **DUnitX** | Unit testing framework |
| **REST Client** | Consumption of REST APIs (`delphi-http-client` skill) |

## Supported Databases

- **Microsoft SQL Server** — corporate Windows-centric estates
- **PostgreSQL** — modern projects, cloud-native

### MSSQL — Critical Rules

- **FireDAC Driver:** `DriverName := 'MSSQL'` (Microsoft ODBC Driver for SQL Server required on deployment targets)
- **New keys:** `OUTPUT INSERTED.id` + `Open` (not `ExecSQL`) or `SCOPE_IDENTITY()` — never `@@IDENTITY`
- **UPSERT:** `MERGE ... WITH (HOLDLOCK)`
- **Paging:** `OFFSET/FETCH` with mandatory stable `ORDER BY`
- **Types:** `datetime2` over `datetime`, `nvarchar` for user text, `decimal`/`Currency` for money
- **Isolation:** know the DB's `READ_COMMITTED_SNAPSHOT` state; snapshot isolation is opt-in
- **Metadata:** `INFORMATION_SCHEMA` / `sys.*`
- **Skills:** `.agents/skills/mssql-database/SKILL.md`
- **Rules:** `.agents/rules/mssql-patterns.md`

### PostgreSQL — Critical Rules

- **FireDAC Driver:** `DriverName := 'PG'`
- **IDENTITY over SERIAL:** Use `GENERATED ALWAYS AS IDENTITY` for new projects (PG 10+)
- **CharacterSet UTF8:** Always set on connection
- **RETURNING with Open:** `INSERT ... RETURNING id` requires `LQuery.Open`, not `ExecSQL`
- **native UPSERT:** `INSERT ... ON CONFLICT (col) DO UPDATE SET ...`
- **JSONB:** Semi-structured data with GIN index (do not save as TEXT)
- **PL/pgSQL:** Functions (`SELECT * FROM fn()`) / Procedures (`CALL sp()`, PG 11+)
- **Metadata:** Use `information_schema`
- **Skills:** `.agents/skills/postgresql-database/SKILL.md`
- **Rules:** `.agents/rules/postgresql-patterns.md`

### Threading & Multi-Threading — Critical Rules

- **Rule of Thumb:** NEVER access VCL from secondary thread
- **Synchronize:** Blocking — waits for the main thread to process
- **Queue:** Non-blocking — queue and continue (PREFER)
- **TTask.Run:** Modern way to run in the background (PPL, managed pool)
- **TParallel.For:** Parallel loops — protect variables with `TInterlocked`/`TCriticalSection`
- **TCriticalSection:** `Enter`/`Leave` ALWAYS in `finally` — never out
- **Anti-patterns:** `Sleep()` in the main thread, `FreeOnTerminate + WaitFor`, variables without lock
- **Skills:** `.agents/skills/threading/SKILL.md`
- **Rules:** `.agents/rules/threading-patterns.md`

## External Dependencies

Preference order (see `.agents/rules/library-packaging.md`):

1. Delphi RTL/VCL and stock components
2. Dependencies the host project already uses
3. Actively maintained, license-compatible open source (check the license BEFORE adapting code)
4. Commercial components (DevExpress, TMS, FastReport, UniDAC) — **explicit user approval required** for new introductions

## Code Standards

### File Types

| Extension | Description |
|----------|-----------|
| `.pas` | Unit (source code) |
| `.dfm` | Form design (VCL) |
| `.dpr` | Project file |
| `.dpk` | Package file (runtime `*R.dpk` / design-time `*D.dpk`) |
| `.dproj` | Project config (MSBuild XML) |
| `.res` | Resource file |

### Inline Variables (Delphi 10.3+)
```pascal
// Prefer when it improves readability
var LCustomer := TCustomer.Create('Ali');
for var I := 0 to List.Count - 1 do
  ProcessItem(List[I]);
```

### Generics
```pascal
// Use generics for typed collections
var LList: TObjectList<TCustomer>;
LList := TObjectList<TCustomer>.Create(True); // OwnsObjects
```

### Anonymous Methods
```pascal
// Use for callbacks and functional expressions
LList.Sort(
  TComparer<TCustomer>.Construct(
    function(const ALeft, ARight: TCustomer): Integer
    begin
      Result := CompareStr(ALeft.Name, ARight.Name);
    end
  )
);
```

## Testing and Quality (TDD)

- **Test-Driven Development (TDD):** Adoption of test-driven development whenever possible in the business rules layer (Domain/App Services) via **Red-Green-Refactor**.
- **Framework:** `DUnitX`
- **Infrastructure Isolation:** External dependencies must be "mocked" through the creation of local Fakes implementing the Interfaces. NEVER run unit tests on the real database.
- **Leak Prevention in Tests:** Every suite must manage memory properly in the `[TearDown]` methods and/or using reference counting in mock interfaces.
- **Performance:** measure-first discipline per `.agents/rules/performance-patterns.md` — benchmark claims need numbers.
