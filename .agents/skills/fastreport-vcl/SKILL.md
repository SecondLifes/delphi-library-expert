---
name: fastreport-vcl
description: "FastReport VCL reports in Delphi: TfrxReport/TfrxDBDataset wiring and the bridge-before-template order, money (BCD) values, silent and batch runs, exports, report-script security, and rad-library's RadReports service. Use when writing, binding, exporting or reviewing a FastReport (.fr3) report or the code that runs one."
---

# FastReport VCL — Skill

Use this skill when building or reviewing reports with **FastReport VCL** (Fast Reports Inc.) in a Delphi
application. Where the application has a report service (rad-library's RadReports, `references/radreports.md`),
reports go through it; otherwise the rules below apply to the code that drives `TfrxReport` directly.

> **Commercial dependency.** FastReport VCL is a paid product. Never commit its source, binaries or licence files,
> and never paste vendor source into an example. Vendor manual:
> [FastReport VCL documentation](https://www.fast-report.com/public_download/docs/FRVCL/online/en/FastReportVCL/UserManual/en-US/Creating_reports/TfrxDBDataSet_component.html).

## Ground truth first

- **Read the installed version, never assume it:** `frVersion.inc` in the FastCore sources holds it as a string
  (`'2027.1.0'` on 2026-12-19). Every claim in `references/` was read in the 2027.1.0 sources; a claim checked on
  another version counts as unverified until it is read again in the installed one.
- **Where the source is:** the hub's `settings.json` key `delphi.sources.FastReport` (`local-machine-registry.md`),
  or the IDE environment variable `FRL` (`radstudio env`); the IDE library path lists `$(FRL)\Sources\FastReport\VCL\
  Sources`, `$(FRL)\Sources\FastCore\VCL\Sources` and the other Fast* folders. Search the source before the web and
  name the unit you read. Never write the machine path into a committed file.

## Usage

| You say | What happens |
|---|---|
| "Add a report to the X list / print X" | RadReports: a report key, `Data(qry, 'Ad')` per dataset, `Run`/`AddToMenu`; the default `.fr3` in the project's report folder. |
| "Export X to PDF/XLSX without asking" | `Export(rfPdf, folder)` through RadReports, or a filter with `ShowDialog := False` where no service exists. |
| "Generate a report fully from code" | `TfrxReport` built in code (page, bands, memos) — only for a layout that cannot be a designed `.fr3`. |
| "Review this report / report code" | The checklist below, plus `references/pitfalls.md`. |
| No dataset or layout named | Ask which datasets feed it and what the page structure is; never invent columns. |

## Rules

1. **Use the project's service.** Where RadReports exists, never create a `TfrxReport`, a `TfrxDBDataset` or an
   export filter in a form; call the service. It already solves the traps in rules 2–5.
2. **Bridge before template.** With `EngineOptions.UseGlobalDataSetList = False`, every `TfrxDBDataset` is created
   and added to `DataSets` *before* `LoadFromStream`/`LoadFromFile`; `DataSets` is rebuilt (`Clear` + `Add`) on every
   run. Otherwise the bands keep a nil dataset: the report runs without an error and prints no rows.
3. **Money is BCD, and the bridge turns it into `Double`.** `TfrxDBDataset.BCDToCurrency` defaults to False, so a
   `TBCDField`/`TFMTBCDField` reaches the report as `AsFloat`. Totals are computed in SQL and only shown by the report;
   never sum money in report script. `BCDToCurrency := True` only when no BCD field has more than 4 decimals:
   `Currency` keeps 4, so an 8-decimal rate (`numeric(18,8)`) loses digits.
4. **Variables are expressions.** A string goes in quoted (`QuotedStr`); RadReports' `Param` does this for you.
5. **Unattended runs never show a dialog.** `EngineOptions.NewSilentMode := simReThrow` (the default
   `simMessageBoxes` opens a modal box that blocks a test or a batch run), and `ShowDialog := False` on export filters
   and `PrintOptions`.
6. **A `.fr3` is code.** Its PascalScript runs with the rights of the user running the report; the 2027.1.0 sources
   offer no script sandbox (`references/pitfalls.md`). Templates are reviewed and versioned like source.
7. **Shape data in SQL, not in the report.** Filtering, joins, totals and sort order belong in the query; group bands
   need the query ordered by the group expression. Report script is for presentation only.
8. **Main thread.** Preview and design are main-thread only. `EngineOptions.EnableThreadSafe` exists, but a background
   export also needs its own connection and datasets; it is a design decision, not a flag.

## References

| File | Holds |
|---|---|
| `references/api.md` | The members used here, read in the 2027.1.0 sources: signatures, defaults, units |
| `references/pitfalls.md` | Traps found by running the code, each with its cause and fix |
| `references/radreports.md` | rad-library's RadReports: entry point, job object, data, defaults, what it does not do |

## Checklist

- [ ] Report runs through the project's service (RadReports) where one exists?
- [ ] Bridges created and added before the template is loaded; `DataSets` rebuilt per run?
- [ ] Money totals come from SQL; `BCDToCurrency` set only with ≤ 4-decimal BCD fields?
- [ ] String variables quoted; no business rule or money sum in report script?
- [ ] Unattended path: `NewSilentMode = simReThrow`, no export or print dialog?
- [ ] Queries ordered to match the group bands?
- [ ] Test checks the output's content (rows, values), not only that a file was written?
- [ ] `.fr3` committed with the code and reviewed like code?
