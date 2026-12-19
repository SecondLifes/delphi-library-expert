# FastReport VCL API — read in the 2027.1.0 sources

Every entry below was read in the installed FastReport VCL **2027.1.0** sources on 2026-12-19 (unit named per
section). Re-read the installed source before relying on it under another version. Only members this skill uses are
listed; the vendor manual covers the rest.

## `TfrxReport` (`frxClass`)

| Member | Signature / default | Note |
|---|---|---|
| `LoadFromFile` | `function LoadFromFile(const FileName: String; ExceptionIfNotFound: Boolean = False): Boolean` | Returns False for a missing file unless asked to raise |
| `LoadFromStream` | `procedure LoadFromStream(Stream: TStream)` | Bridges must exist first (pitfalls 1) |
| `PrepareReport` | `function PrepareReport(ClearLastReport: Boolean = True): Boolean` | Builds the pages; False = not prepared |
| `ShowReport` | `procedure ShowReport(ClearLastReport: Boolean = True)` | Prepare + preview |
| `ShowPreparedReport` | `procedure ShowPreparedReport` | Preview of an already prepared report |
| `Print` | `function Print: Boolean` | Prints the prepared pages; dialog per `PrintOptions.ShowDialog` |
| `Export` | `function Export(Filter: TfrxCustomExportFilter): Boolean` | Exports the prepared pages |
| `DesignReport` | `procedure DesignReport(Modal: Boolean = True; MDIChild: Boolean = False)` | End-user designer |
| `DataSets` | `TfrxReportDataSets` | The report's dataset list; rebuild per run |
| `EnabledDataSets` | `TfrxReportDataSets` | Looked up while loading when `UseGlobalDataSetList` is off |
| `Variables` | `TfrxVariables` (`frxVariables`) | Values are expressions; `AddVariable(ACategory, AName, AValue)` |
| `EngineOptions` | `TfrxEngineOptions` | Below |
| `PrintOptions` | `TfrxPrintOptions` | `ShowDialog` (default True), `Copies` (1), `Printer` |
| `ScriptLanguage` | `String` | PascalScript by default |
| `OnGetValue` | `procedure(const VarName: String; var Value: Variant) of object` | Supply a value the report asks for |
| `OnBeforePrint` | `procedure(Sender: TfrxReportComponent) of object` | Per object, before it is printed |
| `OnUserFunction` | `TfrxUserFunctionEvent` | Functions added for report script |

## `TfrxEngineOptions` (`frxClass`)

| Property | Default | Note |
|---|---|---|
| `NewSilentMode` | `simMessageBoxes` | `TfrxSilentMode = (simMessageBoxes, simSilent, simReThrow)`; use `simReThrow` unattended |
| `SilentMode` | False | Older Boolean form of the above |
| `UseGlobalDataSetList` | True (set in the constructor) | True: any `TfrxDBDataset` in the application may bind; RadReports sets False so two forms' data never mix |
| `EnableThreadSafe` | — | "Disables unsafe routines like ProcessMessages"; does not make your datasets thread-safe |
| `ReportThread` | — | `TThread` the report runs in |
| `DoublePass` | False | Two passes (page `N of M`) |
| `UseFileCache` | False | Prepared pages in a temp file, for very large reports |
| `DestroyForms` | — | Saves the report to a temp stream before a run and restores it after |

## `TfrxDBDataset` (`frxDBSet`, base classes in `frxClass`)

| Property | Default | Note |
|---|---|---|
| `DataSet` / `DataSource` | — | The Delphi dataset the bridge reads |
| `UserName` | — | The name the report uses (`[Kasalar."kod"]`) |
| `BCDToCurrency` | False (no constructor sets it) | False: `TBCDField`/`TFMTBCDField` → `AsFloat`; True → `AsCurrency` (4 decimals) |
| `Enabled` | True | |
| `RangeBegin` | `rbFirst` | `rbFirst` = from the first record (the vendor's XMLDoc on `rbFirst`/`rbCurrent` is swapped; trust the name) |
| `RangeEnd` / `RangeEndCount` | `reLast` / 0 | |
| `OpenDataSource` | True | The bridge opens a closed dataset |
| `CloseDataSource` | — | Closes it after the run |

The bridge walks the dataset and does not restore the cursor: a grid bound to the same dataset moves
(pitfalls 3).

## Export filters (`TfrxCustomExportFilter` in `frxClass`, formats in `frxExport*`)

| Property | Default | Note |
|---|---|---|
| `FileName` | — | Target file |
| `Stream` | — | Export to a stream instead of a file (the caller owns and frees it) |
| `ShowDialog` | True | False for unattended exports |
| `ShowDialogOptions` | `[doShowExportSettings, doShowSaveDialog]` | |
| `OverwritePrompt`, `ShowProgress`, `DefaultPath`, `OpenAfterExport` | — | Switch off prompts and progress in a batch run |

`TfrxPDFExport` (`frxExportPDF`): `Compressed` (True), `EmbeddedFonts` (False), `Author`/`Subject`/`Creator`
(`WideString`), `PDFStandard`. `TfrxXLSXExport` is in `frxExportXLSX`. Both descend from the common filter above.

## Designer (`frxDesgn`)

`TfrxDesigner.Create` sets the global `frxDesignerComp := Self`; `TfrxDesigner.Destroy` sets it to `nil`
unconditionally — whichever designer is destroyed (pitfalls 5).
