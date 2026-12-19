# RadReports — rad-library's FastReport service

The full contract and its lessons are in the **rad-library** kit: `src/share/rad.reports.md` (reach the kit through the
hub, `%ProgramData%\rad\kits\rad-library\`; never write its disk path into another kit). Read that file before
changing RadReports or a report that uses it; this page is the short version a report author needs.

## Entry point and setup

One unit, `rad.reports` (`rad.reports.manage` sits beside it and is found by the compiler). One service per
connection, created by the host:

```pascal
uses rad.reports;

Reports := TRadReports.New(Baglanti, KullaniciAdi);           // bir kez, bağlantı başına
Reports.Shared(qrySirket, 'sirket');                         // her rapora giren sabit veri kümesi
```

In ERPPlus the service is `mdERP.Reports`, recreated when the company database reconnects
(`cnSirketDBAfterConnect`). A form never creates its own.

## A report run is a job object

`Report(key[, design])` returns a new `IRadReport` on every call, each with its own `TfrxReport` engine, so two forms'
jobs never mix:

```pascal
mdERP.Reports.Report('kasa.liste').Data(qryGenel, 'Kasalar').Run;             // Ctrl: yönetim; tek tasarım: önizleme
mdERP.Reports.Report('kasa.liste').Data(qryGenel, 'Kasalar').AddToMenu(miRaporlar);
mdERP.Reports.Report('kasa.liste').Data(qryGenel, 'Kasalar')
  .Param('baslik', 'Kasa').FileName('kasa-{tarih}').Export(rfPdf, ACikisKlasoru);
```

- `Data(qry, 'Ad')`: the report sees the dataset as `Ad`; the bridge lives for the command and leaves the dataset
  where it was. The dataset is opened by the caller. A second `Data` with the same name replaces the first and
  shadows a `Shared` one.
- `Param(name, value)`: quoted for you (pitfalls 7).
- `Run`, `RunDefault`, `Preview`, `Print`, `Design`, `Export`, `Mail`, `Upload`, `Manage`; `Actions`, `AddToMenu`.
  With several designs and no name, `Export`/`Mail`/`Upload` raise `ERadReportDesignRequired`; the others show a menu.
- Designs and versions are stored in the company database (`rapor`, `rapor_surum`); a save is a new version, conflicts
  are detected by SHA-256. Default designs are `.fr3` files (`<key>.fr3`, `<key>@<design>.fr3`); in ERPPlus they live
  in `src/asset/rapor/`. `LoadDefaults(folder)` creates only missing designs and is never called automatically.

## What it deliberately does not do

No permissions, ownership, sharing or report types (owner's contract, 2026-11-01); no threads; no dot-matrix, ZPL,
PostScript, DBF, EMF, BMP, GIF, dialog pages or ADO/FireDAC/JScript script modules. Open ERPPlus items: YAP-61
(binding the other lists, first `.fr3` files), YAP-62 (manual tests), YAP-63 (parameterised data-source SQL,
background export), YAP-64 (script security; see pitfalls 8).

## Known gap

RadReports does not set `TfrxDBDataset.BCDToCurrency`, so its reports receive BCD money as `Double` (pitfalls 6). Until
that is decided, report totals come from the query, not from report script.
