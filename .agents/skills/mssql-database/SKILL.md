---
name: "MSSQL Database"
description: "Development patterns with Microsoft SQL Server via FireDAC — connection, IDENTITY/OUTPUT, MERGE, paging, isolation levels, MSSQL↔PostgreSQL differences"
---

# MSSQL Database — Skill

Use this skill when working with Microsoft SQL Server in Delphi projects via
FireDAC (`DriverID=MSSQL`). For UniDAC-based access, combine with the
`unidac-data-access` skill — the SQL patterns here still apply, only the
component layer differs.

## Usage

| You say | What happens |
|---|---|
| "Connect this project to SQL Server" | FireDAC connection setup per `connection-and-types.md` (driver link, auth mode, encryption, pooling). |
| "Write a repository for table X on MSSQL" | Parameterized FireDAC repository following the kit's SOLID/repository rules + the T-SQL patterns in `querying-and-schema.md`. |
| "Port this PostgreSQL code to MSSQL" (or the reverse) | Applies the differences table in `transactions-and-ops.md` — RETURNING→OUTPUT, ON CONFLICT→MERGE, type mapping. |
| No table/schema/task named | Asks which database objects and which operation are in scope — never invents a schema. |

## When to Use

- Configuring a FireDAC connection to SQL Server (auth, TLS, MARS, pooling)
- Implementing repositories with FireDAC + T-SQL
- IDENTITY / sequence / OUTPUT-clause key retrieval
- UPSERT via MERGE, paging via OFFSET/FETCH, window functions
- Transactions and isolation (including READ_COMMITTED_SNAPSHOT)
- Migrating code between MSSQL and PostgreSQL

## Quick Reference

Minimum connection ([docwiki](https://docwiki.embarcadero.com/RADStudio/en/Connect_to_Microsoft_SQL_Server_(FireDAC))):

```pascal
FConnection.DriverName := 'MSSQL';
FConnection.Params.Values['Server'] := 'localhost';
FConnection.Params.Database := 'mydb';
FConnection.Params.UserName := 'app_user';
FConnection.Params.Password := 'secret';
//Windows kimlik doğrulaması için bunun yerine: OSAuthent=Yes
FConnection.TxOptions.Isolation := xiReadCommitted;
```

Golden rules: parameterized queries only (never concatenate), retrieve new
keys with the `OUTPUT` clause or `SCOPE_IDENTITY()` (never `@@IDENTITY`),
`datetime2` over `datetime` for new columns, `OFFSET/FETCH` for paging,
`MERGE` needs `HOLDLOCK` to be race-safe. Details in the reference files.

## references/

Read only the file(s) relevant to the current task.

- `connection-and-types.md` — driver setup (`TFDPhysMSSQLDriverLink`), ODBC
  driver requirement, authentication modes, encryption, MARS, pooling,
  SQL Server ↔ Delphi type mapping.
- `querying-and-schema.md` — IDENTITY vs SEQUENCE, OUTPUT clause from Delphi,
  MERGE upsert, OFFSET/FETCH paging, window functions, stored procedures,
  metadata queries.
- `transactions-and-ops.md` — transactions/isolation (snapshot modes), lock
  hints, error handling (`EFDDBEngineException`), anti-patterns, and the
  MSSQL ↔ PostgreSQL differences table.
