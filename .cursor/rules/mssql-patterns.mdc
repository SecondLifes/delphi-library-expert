---
description: "Microsoft SQL Server Standards — FireDAC connection, OUTPUT/IDENTITY, MERGE upsert, paging, isolation, error mapping"
globs: ["**/*.pas", "**/*.sql"]
alwaysApply: false
---

# MSSQL Database — Rules

Use these rules when developing with Microsoft SQL Server via FireDAC.
Full patterns: `.agents/skills/mssql-database/`.

## Connection Required

```pascal
{ Temel yapılandırma }
FConnection.DriverName := 'MSSQL';
FConnection.Params.Values['Server'] := 'db-host\INSTANCE';
FConnection.Params.Database := 'mydb';
FConnection.Params.UserName := 'app_user';
FConnection.Params.Password := 'secret';
{ Windows kimlik doğrulaması: OSAuthent=Yes }
FConnection.TxOptions.Isolation := xiReadCommitted;
```

The FireDAC MSSQL driver requires the Microsoft ODBC Driver for SQL
Server on every deployment target.

## New-Key Retrieval

```pascal
//❌ ExecSQL loses the OUTPUT rows!
LQuery.SQL.Text := 'INSERT INTO ... OUTPUT INSERTED.id VALUES (...)';
LQuery.ExecSQL;

//✅ Open to receive OUTPUT
LQuery.SQL.Text := 'INSERT INTO ... OUTPUT INSERTED.id VALUES (...)';
LQuery.Open;
LId := LQuery.FieldByName('id').AsInteger;
```

`SCOPE_IDENTITY()` is the fallback; `@@IDENTITY` is prohibited
(trigger-generated identities leak through it).

## UPSERT — MERGE

```pascal
LQuery.SQL.Text :=
  'MERGE customers WITH (HOLDLOCK) AS t ' +
  'USING (SELECT :cpf AS cpf, :name AS name) AS s ON t.cpf = s.cpf ' +
  'WHEN MATCHED THEN UPDATE SET name = s.name ' +
  'WHEN NOT MATCHED THEN INSERT (cpf, name) VALUES (s.cpf, s.name);';
LQuery.ExecSQL;   //OUTPUT eklenirse Open'a geçilir
```

`WITH (HOLDLOCK)` is mandatory for race-safety.

## Paging

```pascal
LQuery.SQL.Text :=
  'SELECT id, name FROM customers ORDER BY name, id ' +
  'OFFSET :offset ROWS FETCH NEXT :page ROWS ONLY';   //ORDER BY zorunlu
```

## Transactions

| Isolation | FireDAC | Usage |
|-----------|---------|-----|
| Read Committed | `xiReadCommitted` | ✅ default (know the DB's RCSI setting) |
| Snapshot | `xiSnapshot` | row-versioned reads; DB must allow it |
| Serializable | `xiSerializable` | maximum consistency, maximum blocking |

```pascal
FConnection.StartTransaction;
try
  FRepoA.Insert(LObjA);
  FRepoB.Insert(LObjB);
  FConnection.Commit;
except
  FConnection.Rollback;
  raise;
end;
```

## Error Handling

```pascal
except
  on E: EFDDBEngineException do
  begin
    case E.Kind of
      ekUKViolated:   raise EDuplicateException.Create('Kayıt zaten mevcut');
      ekFKViolated:   raise EDependencyException.Create('İlişkili kayıt engeli');
      ekDeadlock:     raise EConflictException.Create('Kilitlenme');
      ekRecordLocked: raise EConflictException.Create('Kayıt kilitli');
      ekServerGone:   raise EConnectionLostException.Create('Bağlantı koptu');
    else
      raise;
    end;
  end;
end;
```

## Type Choices

| Need | Use | Avoid |
|------|-----|-------|
| Date+time | `datetime2` | `datetime` (3.33ms rounding) |
| User text | `nvarchar` | `varchar` for Unicode data |
| Money | `decimal` + `Currency`/BCD in Delphi | `float`/`Double` |
| GUID PK | `uniqueidentifier` + `NEWSEQUENTIALID()` default | `NEWID()` (index fragmentation) |

## Metadata — Check Existence

```sql
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo' AND TABLE_NAME = 'customers';
```

## Prohibitions in MSSQL

- ❌ Concatenate SQL — use parameters
- ❌ `ExecSQL` with `OUTPUT` — use `Open`
- ❌ `@@IDENTITY` — use `SCOPE_IDENTITY()`/`OUTPUT`
- ❌ `MERGE` without `HOLDLOCK`
- ❌ `OFFSET/FETCH` without a stable `ORDER BY`
- ❌ `SELECT *` in large tables — select required columns
- ❌ N+1 queries — use JOIN/set-based statements
- ❌ `NOLOCK` in business queries
- ❌ `TrustServerCertificate=yes` in production
- ❌ Connection strings/passwords in logs or exception messages
