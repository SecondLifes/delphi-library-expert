# 🙏 Teşekkürler

**Delphi Library AI Spec-Kit**, aşağıdaki projelere, ticari araçlara
ve topluluklara dayanıyor. Bu sayfa onları açıkça takdir etmek için var —
sadece README'nin bir köşesinde tek bir linkle geçiştirmek yerine.

> Not: GitHub'ın `SECURITY.md` için yaptığı gibi ayrı bir "Acknowledgments"
> sekmesi yok — bu dosya görünürlüğünü README'nin rozet satırından ve
> indeksinden link verilerek kazanıyor.

## 🌱 Türetme Soyağacı

| Kaynak | İlişki | Lisans |
|---|---|---|
| `delphi-expert` (bu workspace'in kiti, @ commit `2974e58`) | Bu kitin türetildiği temel kit — kurallar (konvansiyon, bellek/threading/SOLID/test), PostgreSQL/DevExpress/Aurelius/FlexCel/HTTP-client skill'leri ve çok-araçlı senkron mimarisinin tamamı oradan geliyor | MIT |
| [delphicleancode/delphi-spec-kit](https://github.com/delphicleancode/delphi-spec-kit) | `delphi-expert`'in kendisinin fork'landığı üst-kaynak proje — `LICENSE` dosyasının telif sahibi (`Delphi Clean Code`) oradan korunuyor | MIT |

## 📖 Açık Kaynak

| Proje | Burada ne için kullanılıyor | Lisans |
|---|---|---|
| [DUnitX](https://github.com/VSoftTechnologies/DUnitX) | Birim test framework'ü — `.agents/rules/tdd-patterns.md` ve `tdd-dunitx`/`dunitx-testing` skill'leri `[TestFixture]`/`[Test]`, Red-Green-Refactor ve interface-üzerinden-Fake desenlerini öğretir | Apache-2.0 |
| [PostgreSQL](https://www.postgresql.org/) | Modern SQL veritabanı — `.agents/rules/postgresql-patterns.md` ve `postgresql-database` skill'i UPSERT (`ON CONFLICT`), JSONB ve `IDENTITY` kolonlarını öğretir | PostgreSQL Lisansı (permissive, MIT/BSD-tarzı) |
| [RESTRequest4Delphi](https://github.com/viniciussanchez/RESTRequest4Delphi) | `delphi-http-client` skill'inin kapsadığı akıcı HTTP istemci seçeneği | MIT |
| [Spring4D](https://bitbucket.org/sglienke/spring4d) | DI container ve interface-tabanlı koleksiyonlar — koşullu `spring4d-di` skill'i öğretir (yalnız hâlihazırda kullanan projeler için); API iddiaları resmi dokümantasyona karşı doğrulandı | Apache-2.0 |
| [DelphiMVCFramework](https://github.com/danieleteti/delphimvcframework) | Delphi için REST/web framework'ü — yedi `dmvcframework*`/`htmx-skill` skill'inin konusu | Apache-2.0 |
| [danieleteti/delphi-ai-skills](https://github.com/danieleteti/delphi-ai-skills) | Yedi DMVC/htmx skill'i (`dmvcframework`, `-minimal-api`, `-webapp`, `-ui`, `-security`, `-testing`, `htmx-skill`) bu depodan **olduğu gibi** kuruldu (v0.1.0, yazarı tarafından DMVCFramework 3.5.0 kaynaklarına karşı doğrulanmış); içindeki güvenlik skill'i de [VibeSec](https://github.com/BehiSecc/VibeSec-Skill)'ten (Apache-2.0) uyarlamadır | Apache-2.0 |
| [adrianosantostreina/delphi-dev](https://github.com/adrianosantostreina/delphi-dev) | Bilgi tabanı (v3.0.0) üç-AI'lı birleştirme fizibilite analizi sonrasında (`analysis/result/delphi-dev/`) bu kite **seçici olarak uyarlanan** Claude Code eklentisi: `delphi-build` ve `delphi-encoding` skill'leri, `clean-code/references/numeric-locale.md`, `vcl-component-architecture/references/embedded-resources.md`, veritabanı skill'lerindeki FireDAC driver-kayıt notları, threading closure-yakalama bölümü ve `spring4d-di` esinlenmesi — tümü bu kitin sözleşmesine göre yeniden yazıldı | MIT |

## 💼 Ticari

| Ürün/Firma | Burada ne için kullanılıyor | Notlar |
|---|---|---|
| [Microsoft SQL Server](https://www.microsoft.com/en-us/sql-server) (Microsoft) | Kurumsal SQL veritabanı — `.agents/rules/mssql-patterns.md` ve `mssql-database` skill'i FireDAC `MSSQL` sürücüsünü, `OUTPUT`/`SCOPE_IDENTITY()`, `MERGE WITH (HOLDLOCK)` ve izolasyon seviyelerini öğretir | Ticari (Express/Developer sürümleri ücretsiz); dağıtım hedeflerinde Microsoft ODBC Driver for SQL Server gerekir |
| [Devart UniDAC](https://www.devart.com/unidac/) (Devart) | Evrensel veri erişim bileşenleri — `unidac-data-access` skill'i, lisanslı projelerde FireDAC alternatifi olarak `TUniConnection`/`TUniQuery`, provider unit'leri ve `SpecificOptions`'ı öğretir | Ticari lisans gerekir |
| [FastReport VCL](https://www.fast-report.com/) (Fast Reports Inc.) | Bant tabanlı raporlama — `fastreport-vcl` skill'i `TfrxReport`/`TfrxDBDataSet` bağlantısını, bant tasarımını ve export filtrelerini öğretir | Ticari lisans gerekir (bazı RAD Studio SKU'larıyla gömülü sürümler gelmiştir — proje bazında doğrulayın) |
| [TMS VCL UI Pack](https://www.tmssoftware.com/site/tmsvcluipack.asp) (TMS Software) | Grid/edit/panel UI bileşenleri — `tms-vcl-ui` skill'i `TAdvStringGrid` ailesi konvansiyonlarını öğretir | Ticari lisans gerekir |
| [TMS Aurelius](https://www.tmssoftware.com/site/aurelius.asp) (TMS Software) | Delphi için ORM — `aurelius-mapping` ve `aurelius-objects` skill'leri entity-mapping attribute'larını ve `TObjectManager` kalıcılık/yaşam süresi kurallarını öğretir | Ticari lisans gerekir; skill içeriği rehberliktir, kütüphanenin paketlenmiş kopyası değildir |
| [TMS FlexCel](https://www.tmssoftware.com/site/flexcel.asp) (TMS Software) | Excel/PDF/HTML üretim kütüphanesi — `flexcel-vcl` skill'i `TXlsFile` ve `TFlexCelReport` API'lerini öğretir | Ticari lisans gerekir; çalışma zamanında Office/Excel kurulumu gerekmez |
| [DevExpress VCL Subscription](https://www.devexpress.com/products/vcl/) | İleri Delphi UI bileşen paketi — `devexpress-components` skill'i `TcxGrid`, `TdxLayoutControl` ve skin konvansiyonlarını öğretir | Ticari lisans gerekir |
| [Embarcadero RAD Studio / Delphi 13 Florence](https://www.embarcadero.com/products/rad-studio) | Platformun kendisi — VCL, FireDAC, DUnitX entegrasyonu, paket sistemi | Ticari lisans gerekir |

## 📚 Referanslar & İlham Kaynakları

Bu kitin kuralları ve konvansiyonları yazılırken başvurulan stil
rehberleri, resmi dokümantasyon ve önceki çalışmalar (bağımlılık değil —
sadece rehberlik kaynağı):

- [Embarcadero Delphi/Object Pascal dokümantasyonu (DocWiki)](https://docwiki.embarcadero.com/RADStudio/en/Main_Page) — adlandırma, bellek yönetimi ve bileşen mimarisi kurallarının dayandığı dil/RTL/VCL referansı; `mssql-database`'deki FireDAC MSSQL bağlantı parametreleri [Connect to Microsoft SQL Server (FireDAC)](https://docwiki.embarcadero.com/RADStudio/en/Connect_to_Microsoft_SQL_Server_(FireDAC)) sayfasına karşı doğrulandı
- [Devart UniDAC dokümantasyonu](https://docs.devart.com/unidac/basics.htm) — `unidac-data-access`'teki `TUniConnection`/`ProviderName`/`SpecificOptions` bilgileri burada doğrulandı
- [FastReport VCL kılavuzları](https://www.fast-report.com/public_download/docs/FRVCL/online/en/FastReportVCL/UserManual/en-US/Creating_reports/TfrxDBDataSet_component.html) — `fastreport-vcl`'deki `TfrxDBDataSet` bağlantı bilgileri burada doğrulandı
- [TMS Software ürün dokümantasyonu](https://www.tmssoftware.com/site/advgrid.asp) — `tms-vcl-ui`'deki `TAdvStringGrid` yetenek iddiaları burada doğrulandı
- Gang of Four *Design Patterns* — `design-patterns.md` ve `design-patterns` skill'inde kapsanan 23 desenin yapısı ve terminolojisi
- Martin Fowler *Refactoring* — `refactoring.md`'de kullanılan code-smell kataloğu ve teknik adları (Extract Method, Extract Class, Guard Clauses vb.)

## 👥 Proje Katkıcıları

Bu kitin kendisine (kurallarına, skill'lerine ve konvansiyonlarına) katkı
verenler — yukarıda kredilendirilen üst-kaynak projeler değil.

- baspinar99@gmail.com
- emr.pov@gmail.com
- re.baspinar@gmail.com

---

*Bu kit burada kredilendirilmemiş bir şey kullanıyorsa lütfen bir issue
açın — eksikler kasıt değil, gözden kaçmadır.*
