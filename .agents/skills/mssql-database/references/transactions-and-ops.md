# MSSQL Transactions, Errors & PostgreSQL Differences

## Transactions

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

| Isolation | FireDAC | Behavior on MSSQL |
|---|---|---|
| Read Committed | `xiReadCommitted` | default; readers block on writers unless RCSI is on |
| Read Uncommitted | `xiDirtyRead` | dirty reads — reporting escape hatch, avoid in logic |
| Repeatable Read | `xiRepeatableRead` | range locks not included |
| Serializable | `xiSerializable` | range locks, highest blocking |
| Snapshot | `xiSnapshot` | row-versioned reads; DB must enable `ALLOW_SNAPSHOT_ISOLATION` |

Operational note: enabling `READ_COMMITTED_SNAPSHOT` on the database
makes plain read-committed behave in PostgreSQL-like row-versioned
fashion (readers don't block writers) — the single most impactful
concurrency setting when porting PG-shaped workloads; requires DBA
buy-in and tempdb capacity.

## Locking & deadlocks

- Deadlock victim = error 1205, surfaced as `EFDDBEngineException` with
  `ekDeadlock`. Retry policy: only for idempotent/safe transactions,
  bounded attempts, jittered backoff.
- Keep transactions short; acquire locks in a consistent object order
  across code paths — same discipline as the threading rules.
- `NOLOCK` hints in business queries are a smell, not a fix.

## Error handling

```pascal
except
  on E: EFDDBEngineException do
  begin
    case E.Kind of
      ekUKViolated:   raise EDuplicateException.Create('Kayıt zaten mevcut');
      ekFKViolated:   raise EDependencyException.Create('İlişkili kayıt engeli');
      ekDeadlock:     raise EConflictException.Create('Kilitlenme — yeniden dene');
      ekRecordLocked: raise EConflictException.Create('Kayıt kilitli');
      ekServerGone:   raise EConnectionLostException.Create('Bağlantı koptu');
    else
      raise;
    end;
  end;
end;
```

Never put connection strings or passwords in exception messages or logs.

## MSSQL ↔ PostgreSQL differences table

| Concern | MSSQL | PostgreSQL |
|---|---|---|
| New-key return | `OUTPUT INSERTED.id` / `SCOPE_IDENTITY()` | `RETURNING id` |
| Upsert | `MERGE WITH (HOLDLOCK)` | `INSERT ... ON CONFLICT DO UPDATE` |
| Auto-increment | `IDENTITY(1,1)` (or SEQUENCE 2012+) | `GENERATED ... AS IDENTITY` |
| Paging | `OFFSET n ROWS FETCH NEXT m ROWS ONLY` (ORDER BY required) | `LIMIT m OFFSET n` |
| Unicode text | `nvarchar` (distinct from `varchar`) | `text`/`varchar` (always Unicode w/ UTF8) |
| Sub-second time | `datetime2` | `timestamp` |
| Time zone type | `datetimeoffset` | `timestamptz` |
| Booleans | `bit` | `boolean` |
| JSON | `nvarchar` + `JSON_VALUE`/`OPENJSON` (native `json` type only in very recent versions) | `jsonb` first-class + GIN indexes |
| GUID | `uniqueidentifier`, `NEWSEQUENTIALID()` | `uuid`, `gen_random_uuid()` |
| String concat with NULL | `NULL` propagates (`CONCAT` ignores) | `||` propagates NULL, `concat()` ignores |
| Identifier case | case-insensitive by default (collation) | folds to lowercase unless quoted |
| Readers vs writers | blocking by default; RCSI/snapshot opt-in | MVCC always |
| Metadata | `INFORMATION_SCHEMA` + `sys.*` | `information_schema` + `pg_catalog` |

## Pre-flight checklist

- [ ] All statements parameterized?
- [ ] Key retrieval via OUTPUT/SCOPE_IDENTITY (+ `Open`)?
- [ ] Isolation level chosen deliberately (and RCSI status known)?
- [ ] Deadlock retry only where idempotent?
- [ ] Error mapping via `EFDDBEngineException.Kind`, no secrets in messages?
- [ ] Porting from PG: every RETURNING/ON CONFLICT/LIMIT rewritten per the table above?
