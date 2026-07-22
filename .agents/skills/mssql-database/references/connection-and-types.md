# MSSQL Connection & Types (FireDAC)

## Driver setup

- `DriverID=MSSQL`. Link the driver by dropping a `TFDPhysMSSQLDriverLink`
  on a form/datamodule OR adding `FireDAC.Phys.MSSQL` to a uses clause.
- The FireDAC MSSQL driver rides on the Microsoft ODBC Driver for SQL
  Server — on deployment targets, "ODBC Driver 17/18 for SQL Server"
  must be installed (ships with recent Windows Server/SSMS installs, but
  verify on clean machines; installer redistributable from Microsoft).
- Source: [Connect to Microsoft SQL Server (FireDAC)](https://docwiki.embarcadero.com/RADStudio/en/Connect_to_Microsoft_SQL_Server_(FireDAC)).

### "Object factory for class {GUID} is missing" at first connect

FireDAC registers drivers and wait-cursor UI via `initialization` sections
of separate units — if none of them is in any used unit's `uses`, the
linker drops them and the first connection raises the object-factory
error naming a class like `TFDGUIxWaitCursor`. Checklist for code-only
(no DataModule) setups:

- Driver: `FireDAC.Phys.MSSQL`, `FireDAC.Phys.MSSQLDef` in a live unit's `uses`.
- `FireDAC.DApt` — required for any `Open`/`Fetch`.
- Wait UI, pick ONE: `FireDAC.VCLUI.Wait` (VCL app) or
  `FireDAC.ConsoleUI.Wait` (console/service/test runner).
- **Registration ≠ instance:** the wait unit only registers the class; a
  designer-dropped `TFDGUIxWaitCursor` gets instantiated by the DFM, but a
  pure-code setup must create one instance itself (a small setup unit
  creating `TFDGUIxWaitCursor` in `initialization`, `Provider := 'Console'`
  for non-VCL hosts, freed in `finalization`).
- Another GUID/class in the message → grep the class name under
  `$(BDS)\source\data\firedac\` — the unit implementing it is the missing
  `uses` entry.

## Connection parameters

```pascal
FConnection.DriverName := 'MSSQL';
FConnection.Params.Values['Server'] := 'db-host\INSTANCE';  //instance opsiyonel
FConnection.Params.Database := 'mydb';

//SQL Server authentication:
FConnection.Params.UserName := 'app_user';
FConnection.Params.Password := 'secret';
//VEYA Windows authentication:
FConnection.Params.Values['OSAuthent'] := 'Yes';

//Şifreli bağlantı (ODBC 18 varsayılanı Encrypt=Yes):
FConnection.Params.Values['Encrypt'] := 'Yes';
//Sertifika doğrulaması gerekmiyorsa (test ortamı!):
FConnection.Params.Values['ODBCAdvanced'] := 'TrustServerCertificate=yes';

//Çoklu aktif result set (aynı bağlantıda iç içe açık query'ler):
FConnection.Params.Values['MARS'] := 'yes';

FConnection.TxOptions.Isolation := xiReadCommitted;
```

Notes:

- `MetaDefSchema=dbo` avoids schema-qualified metadata surprises when the
  app user's default schema differs.
- ODBC Driver 18 defaults to encrypted connections; a sudden
  "certificate chain not trusted" error after a driver upgrade is this,
  not a code bug — fix the server certificate, or consciously (test
  only) trust it via `ODBCAdvanced`.

## Connection pooling

```pascal
//FDManager üzerinden havuzlu tanım (uygulama başlangıcında bir kez)
FDManager.AddConnectionDef('MainDB', 'MSSQL', TStringList.Create); //params doldur
FDManager.ConnectionDefs.ConnectionDefByName('MainDB')
  .Params.Pooled := True;
```

- Pooling is per connection-definition; components then use
  `ConnectionDefName := 'MainDB'`.
- Pool + explicit transactions: return connections in a clean state —
  always commit/rollback before releasing.

## SQL Server ↔ Delphi type mapping

| SQL Server | Delphi / FireDAC access | Note |
|---|---|---|
| `int` | `AsInteger` | |
| `bigint` | `AsLargeInt` | |
| `decimal(p,s)` / `numeric` | `AsBCD` / `AsCurrency` | money math: `Currency` (4 decimals) or BCD — never `Double` |
| `money` | `AsCurrency` | legacy; prefer `decimal` in new schemas |
| `nvarchar(n)` | `AsString` | Unicode-native; prefer over `varchar` for user text |
| `varchar(n)` | `AsAnsiString`/`AsString` | collation-dependent |
| `datetime2` | `AsDateTime` | ✅ new columns — 100ns precision, wider range |
| `datetime` | `AsDateTime` | legacy 3.33ms rounding — don't compare for exact equality |
| `datetimeoffset` | `AsDateTime` + offset handling | timezone-aware; FireDAC maps offset via `SQLTimeStampOffset` fields |
| `date` / `time` | `AsDateTime` | |
| `uniqueidentifier` | `AsGUID` / `AsString` | GUID PKs: prefer `NEWSEQUENTIALID()` server-side default to reduce index fragmentation |
| `bit` | `AsBoolean` | |
| `varbinary(max)` | `AsBytes` / blob streams | |
| `xml` | `AsString`/`AsXML` | |

## Prohibitions

- ❌ String concatenation into SQL — parameters only
- ❌ `Double` for money — `Currency`/BCD
- ❌ New `datetime` columns — use `datetime2`
- ❌ Relying on the OS having an ODBC driver without checking on deployment
- ❌ `TrustServerCertificate=yes` in production
