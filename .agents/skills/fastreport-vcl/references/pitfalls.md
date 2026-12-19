# FastReport VCL — pitfalls found by running the code

Each trap was hit in real code (mostly while building rad-library's RadReports, 2026-11) and its cause read in the
FastReport sources; the source references are to 2027.1.0. A trap that RadReports already solves is marked; code that
uses RadReports does not repeat the fix.

## 1. The report runs, but prints no rows (RadReports solves it)

**Cause.** With `EngineOptions.UseGlobalDataSetList = False`, bands and views resolve their `DataSetName` while the
template is being *loaded* (`TfrxReport.FindObject` looks in `EnabledDataSets` only while `IsLoading`, and only when
that list is not empty). A bridge added after `LoadFromStream` is never found: the band keeps a nil dataset, nothing
raises, the designer shows the band as "not assigned", and the `.fr3` itself is fine.

**Fix.** Create the `TfrxDBDataset` bridges and add them to `DataSets` before loading; then bind. A test checks the
output's *content* (a row value in the exported text), never only that a file was written — this defect produces a
valid, empty file.

## 2. The second run breaks an expression (RadReports solves it)

`DataSets` is rebuilt on every run (`Clear`, then `Add` each bridge). Keeping only `EnabledDataSets` across runs made
`ana."alan"` fail with `Identifier expected` on the second run.

## 3. The grid jumps after a report (RadReports solves it)

The bridge walks the dataset from the first record (`RangeBegin = rbFirst` calls `First`; only `rbCurrent` keeps a
bookmark) and does not restore the cursor, so a grid on the same dataset moves and repaints per row. Take a bookmark
and `DisableControls` before the run, restore and `EnableControls` after it (also on the error path).

## 4. A headless run hangs on a message box (RadReports solves it)

The default `EngineOptions.NewSilentMode = simMessageBoxes` shows report errors in a modal box. In a test, a service
or a batch export nothing closes it. Use `simReThrow` so the error reaches the caller as an exception.

## 5. The designer's Save writes to a file instead of the database (RadReports solves it)

The designer's Save looks only at the global `frxDesignerComp.OnSaveReport`. `TfrxDesigner.Create` points the global
at itself and **any** `TfrxDesigner.Destroy` sets it to `nil`. When a second service is created and the first freed
(changing company), the hook is lost and Save falls back to the file dialog. Point `frxDesignerComp` at the
designer you mean before every `DesignReport`, and re-point it after a designer is freed.

## 6. Money arrives as `Double`

`TfrxDBDataset.BCDToCurrency` defaults to False: a `TBCDField`/`TFMTBCDField` value is passed as `AsFloat`. Display
rounding hides it until the report adds values. Totals come from SQL; the report shows them. `BCDToCurrency := True`
only when every BCD field has at most 4 decimals: `AsCurrency` keeps 4, so a `numeric(18,8)` rate is cut.
(Read in `frxDBSet`, 2026-12-19. RadReports does not set it; its reports therefore receive `Double`.)

## 7. A string variable becomes an expression

`Variables['Baslik'] := 'Kasa Raporu'` is evaluated as an expression and fails or prints the wrong thing. Quote it
(`QuotedStr`), or pass values through RadReports' `Param`, which quotes them.

## 8. Report script has the user's rights

A `.fr3` carries PascalScript, and the RTTI units (`fsClassesRTTI`, `fsGraphicsRTTI`, `fsDBRTTI`, `fsChartRTTI`)
give it classes, graphics and datasets. A search of the 2027.1.0 FastReport, FastScript and FastCore sources for a
script restriction (sandbox, allowed or prohibited classes, safe mode, script security) found none. Treat a template
as code: who may change it is a permission question for the application, not something FastReport enforces.

## 9. Closing the program raises `Runtime error 216` (RadReports solves it)

FastReport's units finalize before `Vcl.Forms`. A FastReport object kept alive by something owned by `Application`
is freed too late. Free report objects in your own `finalization` (RadReports does) or before `Application` ends.

## 10. Delphi traps met on the way

- An `out` parameter is cleared on entry: `FindById(LInfo.Id, LInfo)` sends an empty id. Copy the key first.
- An interface may declare a procedure and a property with the same name without a compile error (Delphi 13,
  Win32): the call then reads the property and discards it. Give them different names.
- A method named `Copy` or `Delete` in a class hides `System.Copy`/`System.Delete` inside it: write `System.Copy`.
- A `{ ... }` comment that contains `{key}` ends early: use `(* *)` for such text.

## 11. A band prints as many rows as the *first* dataset has (hand-written `.fr3`)

**Symptom.** A document with a header dataset (`Evrak`, one row) and a lines dataset (`Satırlar`) printed one line; with
three header rows it printed three. Lists looked right only because their dataset was the first one.

**Cause.** The band carried `DataSet=""` next to `DataSetName`. Loading resolves the empty reference with
`FindDataSet(nil, '')`, and `TfrxReportDatasets.Find` compares the component `Name` as well as `UserName`: bridges
created in code have an empty `Name`, so the first bridge matches. The band then iterates that dataset, while field
expressions (`<Satırlar."ad">`) still read the lines dataset's *current* record (2027.1.0 `frxClass.pas`, `Find`).

**Fix.** A generated or hand-written `.fr3` writes only `DataSetName` on bands, never `DataSet`. The FastReport designer
does not write the empty attribute. Test a design with two datasets where the band's dataset is not the first one.
