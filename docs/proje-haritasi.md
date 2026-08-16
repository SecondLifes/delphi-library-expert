# Proje Haritası — Delphi Library AI Spec-Kit

> Bu dosya, kitin altındaki her dosya/klasörün **ne işe yaradığını, ne olduğunu ve ne olmadığını** açıklar. Amaç: yeni birinin (insan ya da AI) kaynağı tek tek açmadan, sadece bu haritadan yönünü bulabilmesi. 2026-07-22'de `delphi-expert` kitinden (@ `2974e58`) Derivation Mode ile türetilerek oluşturuldu; yapı değiştikçe güncellenmelidir.
>
> **Güncel kalması nasıl sağlanıyor:** `.agents/rules/`, `.agents/commands/` veya `.agents/skills/` altına bir şey eklenip/çıkarılınca bu dosya da aynı turda elle güncellenir (bkz. `.agents/rules/sync-workflow.md`). `tools/generate-ai-configs.ps1`, her çalıştığında `.agents/` altındaki her dosyanın burada adı geçip geçmediğini kontrol edip eksik olanları **uyarı olarak** yazdırır — ama açıklamayı otomatik yazmaz, sadece unutulmadığını garanti eder.

## Bu kit nedir, ne değildir

**Nedir:** Delphi 13.x (Florence) ile **yeniden kullanılabilir kütüphane ve VCL bileşeni** geliştiren AI asistanlarına (Claude Code, Cursor, Codex CLI, GitHub Copilot, Gemini/Antigravity, Kiro) verilen bir **davranış/kural şablonu**dur — VCL bileşen mimarisi, paketleme/SemVer/lisans, SOLID, Clean Code, bellek yönetimi, veritabanı-özel (MSSQL/PostgreSQL, FireDAC/UniDAC), ticari paket (DevExpress/TMS/FastReport) ve threading kuralları içerir.

**Ne değildir:**
- Çalıştırılabilir bir Delphi kütüphanesi/framework'ü değildir — herhangi bir gerçek projeye bağımlılığı yoktur, tamamen bağımsız ve genel amaçlı bir şablondur.
- `examples/` klasörü hariç, derlenebilir/çalışan kod içermez — geri kalan her şey AI'ye yönelik talimat metnidir.
- Web sunucu framework'leri (Horse/DMVC/IntraWeb/Dext) bu kitin kapsamı DIŞINDADIR — onlar temel kit `delphi-expert`'te yaşar; buradaki REST içeriği yalnızca istemci taraflıdır (`delphi-http-client`).

## Mimari — tek cümlede

Kuralların, komutların ve becerilerin (skills) **gerçek içeriği sadece `.agents/` altında yaşar**; `.claude/`, `.cursor/` klasörlerindeki kural dosyaları oradan **otomatik üretilir** (elle düzenlenmez). Nedeni ve mekanizması: [.agents/rules/sync-workflow.md](../.agents/rules/sync-workflow.md).

---

## Kök dosyalar

| Dosya | Ne işe yarar |
|---|---|
| `AGENTS.md` | Codex CLI, Cursor, GitHub Copilot, Gemini/Antigravity ve Kiro'nun **doğrudan okuduğu** evrensel kural özeti — Identity (kütüphane mimarı, öncelik sırası, Türkçe iletişim kuralı), Skill Check, Working Directory, Proactive Quality Suggestions, VCL Component Architecture, Library Packaging, MSSQL/PostgreSQL bölümleri dahil. **Elle yazılır, script'ten üretilmez.** |
| `GEMINI.md` | Gemini CLI'ın giriş noktası. Gemini CLI bağlamını `GEMINI.md` hiyerarşisinden kurar — `.gemini/rules/project-rules.md`'yi kendiliğinden **okumaz**. Bu dosya içerik çoğaltmaz, `@./.gemini/rules/project-rules.md` ile onu import eder; böylece o dosya düzenlendiği tek yer olarak kalır. |
| `README.md` / `README.tr-TR.md` | İnsan okuyucu için proje tanıtımı, kurulum (Quick Start), kit yapısı — paralel İngilizce/Türkçe çift, aynı "Delphi Library AI Spec-Kit" başlığı; en üstte türetme (provenance) notu. |
| `settings.json` | Bu kitin kendi çalışma-zamanı ayarları — commit'lenir. Şu an sadece `versioning.current_version` (semver) tutuyor; şema `.agents/rules/kit-settings.md`'de. |
| `LICENSE` | MIT lisansı, telif hakkı sahibi `Delphi Clean Code` — **elle değiştirilmez.** Bu kit `delphi-expert`'ten türetildi; `delphi-expert` de [delphicleancode/delphi-spec-kit](https://github.com/delphicleancode/delphi-spec-kit)'in fork'udur ve orijinal lisans/telif hakkı zincir boyunca korunur (bkz. `ACKNOWLEDGMENTS.md` "Derivation Lineage"). Workspace'in diğer kitlerinden farklı olarak Apache-2.0'a çevrilmedi — bu kasıtlı bir istisna. |
| `CHANGELOG.md` | Bu kitin kendi sürüm geçmişi — 1.0.0 türetme sürümüyle başlar; base kitin CHANGELOG'u kopyalanmadı. |
| `CODE_OF_CONDUCT.md` | Contributor Covenant v1.4 — Türkçe çevirisi kasıtlı olarak yok. |
| `CONTRIBUTING.md` / `CONTRIBUTING.tr-TR.md` | Hata bildirimi, PR süreci, teknik standartlar, fork kökeni notu. |
| `SECURITY.md` / `SECURITY.tr-TR.md` | Güvenlik açığı bildirme süreci. |
| `ACKNOWLEDGMENTS.md` / `ACKNOWLEDGMENTS.tr-TR.md` | Türetme soyağacı (`delphi-expert` → bu kit, üstünde `delphicleancode/delphi-spec-kit`) + kitin kurallarının/skill'lerinin öğrettiği açık kaynak (DUnitX, PostgreSQL, RESTRequest4Delphi) ve ticari (MSSQL, UniDAC, FastReport, TMS VCL UI/Aurelius/FlexCel, DevExpress, RAD Studio) ürünler için "credits" sayfası. |
| `.gitignore` / `.cursorignore` | Delphi derleme çıktıları, IDE geçici dosyaları vb. — `.agents/`, `tools/` gibi önemli yollar asla dışlanmaz. |

## `.agents/` — Tek Kaynak (Single Source of Truth)

Bu klasör kitin **kalbi**dir. Yeni bir kural/komut/skill eklerken/düzenlerken HER ZAMAN burada çalışılır.

### `.agents/rules/` — 15 dosya, konu-bazlı kurallar

| Dosya | Konu |
|---|---|
| `sync-workflow.md` | **Önce bunu oku.** Bu mimarinin nasıl çalıştığı, `.agents` değişince ne yapılması gerektiği. |
| `kit-settings.md` | Kit kökündeki `settings.json`'ın şeması ve kullanım kuralları (versiyon bilgisi, Golden Rule 7'nin etiketleme adımı buradan okur/yazar). |
| `analysis-output.md` | Bundle'lanmış `rad-prompt-studio`'nun üç master prompt'unun ortak girdi-çözümleme ve çıktı-adlandırma kuralı: hedef nasıl belirlenir, rapor nereye hangi adla yazılır (`%ProgramData%\rad\analysis\{repo}\{hedef}\{ai}_v{n}.md`), ve düzeltilen bulguların raporu ne zaman silinir. Bu dosya olmadan üç prompt da çıktı yolunu çözemez. |
| `local-machine-registry.md` | Tek, makine geneli `.rad` hub'ı (`%ProgramData%\rad`): tek bir `settings.json` (root + kits + kisisel ayarlar birlikte), ortak kurallar/skiller/analiz hepsi workspace'in kendi `share\` klasorune canli link. Baska bir kite kendi `settings.json`'daki `references` ile ad uzerinden referans verme (yol asla hardcode edilmez), ortak kurallari canli okuma, ve kurulu kutuphane kaynagini tahmin yerine dogrudan okuma kurallari burada. |
| `delphi-conventions.md` | PascalCase, T/I/E/F/A/L prefix'leri, unit bölümleri, formatlama. |
| `memory-exceptions.md` | try/finally zorunluluğu, Interface/ARC, exception yakalama disiplini. |
| `library-packaging.md` | **Yeni (türetmede eklendi).** Runtime/design-time paket ayrımı, `$(Auto)` LIBSUFFIX, SemVer, CHANGELOG disiplini, açık kaynak lisans uygunluk tablosu. |
| `performance-patterns.md` | **Yeni (türetmede eklendi).** Ölç-önce-optimize disiplini, TStopwatch/profiler, veri yapısı seçimi, batching, yasaklar. |
| `solid-patterns.md` | SOLID prensipleri + Repository/Service kurulum şablonu. |
| `design-patterns.md` | GoF tasarım kalıpları (Factory, Singleton, Strategy, Observer vb.) Pascal örnekleriyle. |
| `refactoring.md` | Code smell kataloğu + Extract Method/Class, Guard Clause teknikleri. |
| `tdd-patterns.md` | DUnitX ile TDD (Red-Green-Refactor), test isimlendirme. |
| `mssql-patterns.md` | **Yeni (türetmede eklendi).** MSSQL/FireDAC — OUTPUT+Open, SCOPE_IDENTITY, MERGE WITH (HOLDLOCK), OFFSET/FETCH, izolasyon. |
| `postgresql-patterns.md` | PostgreSQL/FireDAC — IDENTITY, JSONB, UPSERT. |
| `threading-patterns.md` | TThread/TTask/PPL, Synchronize/Queue, thread-safety. |

### `.agents/commands/` — 1 dosya

| Dosya | Ne işe yarar |
|---|---|
| `review.md` | `/review` slash-komutunun kaynağı — git diff'i proje kurallarına göre incelet. |

### `.agents/skills/` — 30 klasör, isteğe bağlı yüklenen derin bilgi

Skill'ler, rules'tan farklı olarak **otomatik yüklenmez** — AI, konuyla ilgili bir istek geldiğinde ilgili `SKILL.md`'yi kendisi seçip okur (progressive disclosure). Her skill'in kendi klasöründe `SKILL.md` (giriş noktası) ve bazılarında `references/` (derin referans) bulunur.

**Bu kitin çekirdeği (türetmede eklendi, 5 adet):**

| Skill | Ne işe yarar |
|---|---|
| `vcl-component-architecture` | ⭐ Kitin ana konusu: TComponent sahiplik/yaşam döngüsü, `Notification`/`FreeNotification`, streaming/DFM uyumluluğu, published property tasarımı, property/component editörleri, Register, runtime/design-time paket ayrımı. `references/` üç dosyalı: `component-lifecycle.md`, `streaming-and-properties.md`, `design-time-integration.md`. |
| `mssql-database` | Microsoft SQL Server'ın FireDAC ile derinlemesine kullanımı — `references/` üç dosyalı (bağlantı/tipler, sorgu/şema, transaction/farklar); PostgreSQL↔MSSQL fark tablosu burada. |
| `unidac-data-access` | Devart UniDAC (TUniConnection, provider unit'leri, SpecificOptions) — FireDAC alternatifi, yalnızca lisanslı projelerde; yeni bağımlılık olarak eklemek kullanıcı onayı gerektirir. |
| `fastreport-vcl` | FastReport VCL raporlama — TfrxReport/TfrxDBDataSet bağlantısı, bant tasarımı, export'lar; veri şekillendirme SQL'de kalır, rapor script'i sunum-amaçlıdır. |
| `tms-vcl-ui` | TMS VCL UI Pack (TAdvStringGrid ailesi) — Aurelius (ORM) ve FlexCel (Excel) skill'lerinden ayrıdır, karıştırılmaz. |

**`delphi-dev` eklentisinden seçici emilimle eklenenler (2026-07, 3 adet — kaynak: `adrianosantostreina/delphi-dev` MIT, bkz. ACKNOWLEDGMENTS ve `analysis/result/delphi-dev/synthesis_claude_v1.md`):**

| Skill | Ne işe yarar |
|---|---|
| `delphi-build` | Komut satırından derleme — rsvars+MSBuild+log yakalama, ilk-hata teşhisi, dcc32 hata kataloğu (E2003/E2065), MSB6003 response-file çözümü. `references/` iki dosyalı: `msbuild-with-log.md`, `msb6003-response-files.md`. Kitin "derleyip doğrula" zorunluluğunun pratik ayağı. |
| `delphi-encoding` | Delphi kaynak dosyası encoding disiplini — `.pas`/`.dpr`/`.dpk`/`.inc` için UTF-8 BOM şartı, mojibake teşhisi/onarımı, Türkçe karakter tablosu (`references/utf8-bom.md`). Kit Türkçe yorum yazdığı için kritik. |
| `spring4d-di` | Spring4D DI container (kayıt, lifetime, decorator, composition root) + interface-tabanlı Collections — **koşullu**: yalnız Spring4D kullanan/onaylayan projelerde; `solid-patterns.md`'nin constructor-injection disiplinini otomatikleştirir. API iddiaları Context7 üzerinden resmi dokümana karşı doğrulandı. |

**`danieleteti/delphi-ai-skills`'ten kurulanlar (2026-07, 7 adet — DMVC'nin yazarından, Apache-2.0, v0.1.0 / DMVC 3.5.0 hedefli; içerik otoriter olduğu için OLDUĞU GİBİ kuruldu, yeniden yazılmadı — bkz. ACKNOWLEDGMENTS):**

| Skill | Ne işe yarar |
|---|---|

**Temel kitten devralınan Delphi/mimari skill'leri (16 adet):**

| Skill | Ne işe yarar |
|---|---|
| `clean-code` | Kısa metod, anlamlı isim, guard clause disiplini. |
| `delphi-memory-exceptions` | try/finally, exception hiyerarşisi — `memory-exceptions.md` kuralının genişletilmiş hali. |
| `delphi-patterns` | Repository/Service/Factory/Strategy şablonları (kod üretimi için). |
| `design-patterns` | 23 GoF deseninin tam Pascal implementasyonu. |
| `refactoring` | 10 refactoring tekniği, önce/sonra örnekli. |
| `tdd-dunitx` | TDD akışı + Fake/Mock yazma disiplini. |
| `dunitx-testing` | DUnitX proje yapısı, fixture, assertion referansı. |
| `code-review` | Kod inceleme kontrol listesi (güvenlik, performans, SOLID, bellek). |
| `delphi-http-client` | HTTP/REST API tüketimi — THTTPClient/TNetHTTPClient/TRESTClient seçimi, timeout/bellek/status disiplini, JSON, async, retry desenleri. |
| `devexpress-components` | DevExpress VCL (TcxGrid, TdxLayoutControl, skin'ler) kullanım rehberi. |
| `postgresql-database` | PostgreSQL'in FireDAC ile derinlemesine kullanımı (bağlantı, migration, hata kodları). |
| `threading` | Threading'in derinlemesine hali (Producer-Consumer, custom thread pool, cancellation token). |
| `aurelius-mapping` | TMS Aurelius ORM ile Delphi sınıflarını veritabanına mapleme (attribute'lar, automapping, inheritance). |
| `aurelius-objects` | Aurelius `TObjectManager` ile CRUD, transaction, concurrency. |
| `flexcel-vcl` | TMS FlexCel ile Delphi/VCL'den Excel okuma/yazma/PDF export. |
| `rad-repo-scaffold` | Bir proje tanımından minimal, amaca uygun bir AI-repository iskeleti üretir (genel amaçlı). |

**Genel-amaçlı workspace araçları (5 adet, temel kitten devralındı):**

| Skill | Ne işe yarar | Önemli not |
|---|---|---|
| `rad-prompt-studio` | AI promptu/kural dosyası/skill'i tasarlar (Design), beş-mercek kimliğiyle analiz eder (Analysis), önceki analizleri değerlendirir (Evaluation) ve onay kapılı düzenler (Edit). | `AGENTS.md`'nin başındaki not, bu skill'e herhangi bir referansı beş merceği birden yükleme talimatı sayar. |
| `rad-skill-finder` | Sıfırdan yazmadan önce ilgili bir skill olup olmadığını kontrol eder — `AGENTS.md`'nin "Skill Check (Mandatory)" bölümünün dayandığı araç. | Delphi'ye özgü değil, genel amaçlı. |
| `python` | AI'nin yardımcı script yazması gerektiğinde kullanılır. | Delphi'ye özgü değil, genel amaçlı. |
| `rad-web-scraping` | Web'den yapılandırılmış veri çıkarma. | Genel amaçlı; Skill Check'in "hiçbir şey bulunamadı" fallback'i. |
| `rad-code-fix` | Dilden ve araç zincirinden bağımsız bütün-dosya kod denetimi: ölçülebilir bir başlangıç durumu alır, bulguları kanıtla raporlar, onaylanan düzeltmeleri bağımlılık DAG'ında yapraktan köke uygular, mevcut koda özellik ekler ve başkasının yazdığı bir bulgu raporunu her maddeyi yeniden doğrulayarak uygular. | Delphi'ye özgü değil, genel amaçlı — ama bu kitin `code-review`/`refactoring` skill'leriyle birlikte çalışır: onlar neye bakılacağını, bu skill değişikliğin nasıl ölçülüp doğrulanacağını söyler. |
| `powershell-master` | PowerShell 7+ betik/modül/cmdlet uzmanlığı, CI/CD, cross-platform. | Bu kitte doğrudan kullanım alanı var: `tools/generate-ai-configs.ps1` PowerShell'dir. |

---

## Araç-özel adaptörler

Bu klasörlerin çoğu **üretilmiş** (generated) içerik barındırır — kaynağı `.agents/`'tır, elle düzenlenmez.

| Klasör/Dosya | Durum | Ne işe yarar |
|---|---|---|
| `.claude/CLAUDE.md` | Elle yazılır | Claude Code'un otomatik okuduğu kök talimat — kütüphane-mimarı kimlik + `.agents/` mimarisine yönlendirme. |
| `.claude/settings.json` | Elle yazılır | İzin ayarları. |
| `.claude/rules/*.md` (15 dosya) | ⚙️ **Üretilmiş** | `.agents/rules/`'ın birebir kopyası. |
| `.claude/skills/<skill-adı>` | ⚙️ **Üretilmiş link** | `.agents/skills/<skill-adı>`'a işaret eden junction (Windows) / symlink. Claude Code skill'leri **sadece** `.claude/skills/` altında keşfeder; `.agents/skills/` onun keşif konumlarından biri değil. İçerik değil, link — `.gitignore`'da, commit'lenmez, klonlandıktan sonra generator yeniden üretir. |
| `.claude/commands/review.md` | ⚙️ **Üretilmiş** | `.agents/commands/review.md`'nin kopyası — `/review` komutu. |
| `.claude/commands/<skill-adı>.md` (30 dosya) | ⚙️ **Üretilmiş** | Her `.agents/skills/*` klasörü için otomatik üretilen ince komut sarmalayıcısı (ör. `/vcl-component-architecture`). |
| `.cursor/rules/*.md` (15 dosya) | ⚙️ **Üretilmiş** | `.agents/rules/`'ın Cursor formatındaki kopyası. |
| `.gemini/rules/project-rules.md` | Elle yazılır | Gemini/Antigravity için `AGENTS.md` benzeri kısa özet — kütüphane-mimarı kimlik dahil. |
| `.github/copilot-instructions.md` | Elle yazılır | GitHub Copilot ön-prompt'u; `AGENTS.md`'ye referans verir, tekrar etmez. |
| `.kiro/steering/*.md` (4 dosya) | Elle yazılır | Kiro steering dokümanları — `product.md` (kütüphane odaklı vizyon), `tech.md` (Delphi 13.x/MSSQL/PostgreSQL stack), `structure.md` (kütüphane yerleşimi + katmanlı mimari), `frameworks.md` (bileşen mimarisi/ticari paketler/DB rehberi). |
| `.specify/*.md` (4 şablon) | Elle yazılır | Spec-driven geliştirme şablonları — opsiyonel. |
| `.vscode/settings.json` | Elle yazılır | VS Code exclude ayarları. |

## `tools/`

| Dosya | Ne işe yarar |
|---|---|
| `register.bat` | Bu kiti makine-geneli `.rad` registry'sine kaydeder — kendi kayıt mantığını taşımaz, sadece hub kökündeki symlink üzerinden workspace'in kendi `rad.ps1`'ini `-Action Register` ile çağırır. Hub kurulu değilse sadece "Hub kurulu değil." der, durur. `-Name` ile farklı ad, `-Unregister` ile kayıt silme. Kit taşınınca/yeniden klonlanınca tekrar çalıştırılmalı. |
| `verify-kit.ps1` | Mekanik tutarlılık kapısı; CI'ın çalıştırdığı script'in aynısı, yerelde de `pwsh tools/verify-kit.ps1` ile çalışır. Kontroller: generator drift, `.cursor/rules` altındaki her dosya `.mdc` mi, `.claude/skills/` her skill için giriş taşıyor mu, her `SKILL.md`'nin frontmatter'ı geçerli mi, kalan `[FILL IN` var mı, README'nin gömdüğü görseller diskte var mı, `LICENSE` duruyor mu. |
| `.github/workflows/verify.yml` | CI: her push ve PR'da kit doğrulama script'ini çalıştırır (ubuntu-latest, ön-yüklü PowerShell 7). Kontrollerin kendisi script'te, burada değil — tek uygulama, iki çağıran. |
| `generate-ai-configs.ps1` | `.agents/rules` ve `.agents/commands`'ı `.claude/rules`, `.cursor/rules`, `.claude/commands`'a kopyalar; her skill için `/<skill-adı>` komut sarmalayıcısı üretir. `.agents/` altında değişiklik sonrası çalıştırılması **zorunludur** (bkz. `sync-workflow.md`). |

## `Prompts/`

| Dosya | Ne işe yarar |
|---|---|
| `image-prompts.md` / `image-prompts.tr-TR.md` | README banner'ları için 3 AI görsel üretim prompt'u — kendi başına yeterli, kite özgü sanat yönetimi: **"Bileşen Dökümhanesi" (The Component Foundry)** — yazılım arayüzünün kendisi fiziksel malzeme: bakır kenarlı turkuaz cam UI parçaları (pencere/grid/buton) hassas montajla üretilip sürüm mühürlü kasalara konur ve duvar dolusu uygulama penceresine takılır (Image 3: tek bileşenin yerine oturduğu anda tüm uygulamaların zincirleme aydınlanması = "Yapısı Gereği Yeniden Kullanılabilir"). İlk yönetim ("Saat Mekanizmalı Kütüphane") yazılımla görsel bağı olmayan fantazi kitap-kütüphanesi üretince değiştirildi; ortaçağ/fantazi/kitap negatif prompt'ta yasak. README'lerdeki (EN+TR) görsel etiketleri açık; yeni PNG'ler üretilip `docs/images/`e inince eskilerinin yerini alır. |

## `docs/`

| Dosya | Ne işe yarar |
|---|---|
| `proje-haritasi.md` | Bu dosya. |
| `ai-ignore-strategy.md` | Hangi dosyaların AI bağlamından hariç tutulacağı stratejisi. |
| `delphi-library-expert-analysis.md` | Beş-mercek öz-denetimi — türetme (2026-07-22) sonrası kitin durumunu değerlendirir. |
| `images/` | README banner PNG'lerinin hedef klasörü (üretilene kadar boş, `README.md` placeholder'ı ile). |

## `src/`

AI'nin ürettiği her şey için varsayılan çalışma/çıktı dizini — `AGENTS.md`'nin "Working Directory" bölümüne bkz. Kütüphane işleri için `source/packages/tests/samples/docs` yerleşimi, uygulama işleri için `Domain/Application/Infrastructure/Presentation` katmanlaması kullanılır. `examples/`'dan farkı: `examples/` küratörlü, kalıcı referans örnekler; `src/` çalışma alanıdır.

## `examples/`

Derlenebilir/örnek Pascal kaynak kodu — kural dosyalarındaki kısa parçacıkların aksine **tam örnekler**.

- **Düz dosyalar (11 adet):** `vcl-component-example.pas` (⭐ türetmede eklendi — Notification/default/Loaded sözleşmesinin tam hali), `mssql-repository-example.pas` (türetmede eklendi — OUTPUT/MERGE/paging), `postgresql-repository-example.pas`, `clean-unit-example.pas`, `memory-exception-example.pas`, `repository-pattern.pas`, `service-pattern.pas`, `design-patterns-example.pas`, `refactoring-example.pas`, `tdd-dunitx-example.pas`, `threading-example.pas`.
- **`file-copy-app/`:** Servis katmanlı, testli, uçtan uca küçük örnek uygulama.
- **`i18n-app/`:** Çok dilli (i18n) örnek uygulama — tam proje iskeleti.
