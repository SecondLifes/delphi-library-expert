# 📦 Delphi Library AI Spec-Kit

<div align="center">

**Favori yapay zekânızı kıdemli bir Delphi 13 kütüphane & VCL bileşen mimarına dönüştüren; kurallar, *skill*'ler ve *steering*'lerden oluşan iddialı bir ekosistem.**

[![🇬🇧 English](https://img.shields.io/badge/English-EN-blue)](README.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Delphi](https://img.shields.io/badge/Delphi-13%20Florence-red?logo=delphi)](https://www.embarcadero.com/products/delphi)
[![GitHub Copilot](https://img.shields.io/badge/GitHub%20Copilot-Ready-blue?logo=github)](https://github.com/features/copilot)
[![Cursor](https://img.shields.io/badge/Cursor-Rules-purple)](https://cursor.sh)
[![Claude](https://img.shields.io/badge/Claude-Code-brown?logo=anthropic)](https://claude.ai)
[![Gemini](https://img.shields.io/badge/Gemini-Skills-orange?logo=google)](https://gemini.google.com)
[![Kiro](https://img.shields.io/badge/Kiro-Steering-teal)](https://kiro.dev)

*[🇬🇧 English](README.md) · [Contributing](CONTRIBUTING.tr-TR.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Security](SECURITY.tr-TR.md) · [Acknowledgments](ACKNOWLEDGMENTS.tr-TR.md)*

![Overview](docs/images/overview.png)

</div>

> **Köken:** bu workspace'in [`delphi-expert`](../delphi-expert/) kitinden türetildi (@ `2974e58`)
> (o da [delphicleancode/delphi-spec-kit](https://github.com/delphicleancode/delphi-spec-kit)'in bir fork'udur);
> **kütüphane ve VCL bileşen geliştirme** için özelleştirildi — web-framework içeriği budandı,
> bileşen mimarisi / paketleme / MSSQL / UniDAC / FastReport / TMS içeriği eklendi.

## 📋 İçindekiler

- [English-](README.md)İngilizce
- [Bu proje nedir?](#-bu-proje-nedir)
- [Neden kullanmalı?](#-neden-kullanmalı)
- [Desteklenen AI Araçları](#-desteklenen-ai-araçları)
- [AI'ye Öğretilen Temel İlkeler](#-aiye-öğretilen-temel-i̇lkeler)
- [Desteklenen Framework'ler](#️-desteklenen-frameworkler-ve-kütüphaneler)
- [Kit Yapısı](#-kit-yapısı)
- [Hızlı Başlangıç](#-hızlı-başlangıç)
- [Kod Örnekleri](#-i̇yi-pratik-örnekleri)
- [Tasarım & Felsefe](#-tasarım--felsefe)
- [Teşekkürler](#-teşekkürler)
- [Katkılar](#-katkılar)

---

## 💡 Bu proje nedir?

**Delphi Library AI Spec-Kit** bir kod framework'ü değildir — favori yapay zekânız için bir **davranış kuralları** setidir. Asistana **yeniden kullanılabilir Delphi kütüphaneleri ve VCL bileşenleri** tasarlamayı ve geliştirmeyi "öğretir":

- ✅ **Bileşen-doğru** — TComponent sahiplik, `Notification` nil temizliği, DFM-güvenli published özellikler, runtime/design-time paket ayrımı
- ✅ **Temiz** — *god class* yok, `OnClick` içinde iş mantığı yok, küçük ve öngörülebilir public API'ler
- ✅ **Güvenli** — `try..finally` ve (ARC) interface'lerle sıfır *memory leak*; yalnızca parametreli SQL
- ✅ **Test edilebilir** — DUnitX ile TDD, interface üzerinden Fake'ler, testlerde gerçek veritabanı yok
- ✅ **Yayınlanabilir** — SemVer disiplini, açık breaking-change kayıtlı CHANGELOG, kod uyarlamadan önce lisans uygunluk kontrolü

> `FreeNotification`'ı unutan, yeniden adlandırılmış bir property ile DFM uyumluluğunu bozan veya IDE üniteleri olmadan derlenmeyen paket üreten AI'ye veda edin.

---

## 🤔 Neden kullanmalı?

| Spec-Kit'siz | Spec-Kit ile |
|---|---|
| Bağlı bileşen silinince alanlar asılı kalır | `FreeNotification` + `Notification` çifti her zaman üretilir |
| `default` direktifi constructor ile çelişir | Streaming sözleşmesi property property denetlenir |
| `DesignIntf` runtime pakete sızar | Katı runtime/design-time paket ayrımı |
| `try..finally`'siz `TStringList.Create` | Bellek altın standardı her zaman uygulanır |
| API kıran değişiklikler sessizce geçer | SemVer + CHANGELOG **Breaking** kayıtları + onay kapısı |
| Gerçek veritabanına bağlı testler | Interface üzerinden Fake'ler, hızlı ve izole testler |

---

## 🤖 Desteklenen AI Araçları

| Araç | Yapılandırma Dosyası | Nasıl Çalışır |
|---|---|---|
| **GitHub Copilot** | `.github/copilot-instructions.md` | Workspace/Chat'e enjekte edilen ön-prompt |
| **Cursor** | `.cursor/rules/*.md` (üretilmiş) | Bağlama göre yüklenen kurallar |
| **Claude Code** | `.claude/` (kurallar üretilmiş, skill'ler paylaşımlı) | Bağlama göre kurallar, terminalde skill'ler |
| **Codex CLI** | `AGENTS.md` | Doğrudan okur, özel klasör gerekmez |
| **Google Gemini / Antigravity** | `.gemini/rules/project-rules.md` | `AGENTS.md` benzeri yoğunlaştırılmış özet kurallar |
| **Kiro AI** | `.kiro/steering/*.md` | Stack ve mimari kısıtlar |
| **Herhangi bir AI** | `AGENTS.md` | Evrensel kurallar (proje kökü) |
| **Yukarıdakilerin tümü** | `.agents/skills/*/SKILL.md` | Paylaşımlı skill'ler — Agent Skills açık standardı, her araç için tek kopya |

> Kurallar ve komutların tek kanonik kaynağı `.agents/rules/` ve
> `.agents/commands/`'tır; `.claude/rules`, `.cursor/rules` ve `.claude/commands`
> oradan `tools/generate-ai-configs.ps1` ile üretilir — bkz.
> `.agents/rules/sync-workflow.md`.

---

## 🌟 AI'ye Öğretilen Temel İlkeler

![Core Features](docs/images/core-features.png)

### 🧩 VCL Bileşen Mimarisi

Kitin çekirdek zanaatı: bileşen tipli her alan `FreeNotification` ile
`Notification` nil temizliğini eşler; published `default`'lar constructor
ile uyuşur; `csDesigning`/`csLoading` korumaları yan etkileri bastırır;
design-time kodu (`DesignIntf`, editörler, `Register`) runtime pakete
asla ulaşmaz.

```pascal
procedure TMyComponent.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (AComponent = FDataSource) then
    FDataSource := nil;   //asılı pointer koruması — her bileşen alanında zorunlu
end;
```

### 🧠 Sıfır-Sızıntı Bellek Yönetimi

AI şu deseni zorunlu kılar: *Owner*'sız her `.Create`, **hemen** sonraki satırda `try..finally` gerektirir. Ayrıca otomatik yaşam süresi yönetimi için **Interface**'lerin (ARC referans sayımı) kullanımını öğretir — elle `Free` olmadan.

```pascal
//✅ Altın Standart — Spec-Kit'li AI HER ZAMAN böyle üretir
var LList: TStringList;
begin
  LList := TStringList.Create;
  try
    LList.Add('item');
  finally
    LList.Free;
  end;
end;
```

### 📦 Paketleme, SemVer & Lisans

Runtime (`MyLibR.dpk`) / design-time (`MyLibD.dpk`) ayrımı, `$(Auto)` LIB
suffix, kütüphaneye ait noktalı unit namespace'leri, açık **Breaking**
CHANGELOG kayıtlarıyla Semantic Versioning ve harici kod uyarlamadan önce
kontrol edilen lisans uygunluk tablosu (MIT/BSD/Apache ✅, MPL dosya
bazlı, LGPL ⚠️ statik bağlama, GPL ❌).

### 🧪 DUnitX ile TDD

Interface başına izole Fake'lerle *Red-Green-Refactor* akışı. Testlerde veritabanına bağlanmak yok.

```pascal
[Test]
procedure ProcessOrder_WithoutStock_RaisesException;
begin
  Assert.WillRaise(
    procedure begin FSut.Process(FEmptyOrder); end,
    EInvalidOrderException
  );
end;
```

### 🏛️ SOLID ve Temiz Mimari

- **S** — Bir sınıf, bir sorumluluk. `TCustomerValidator` veritabanına kayıt yapmaz.
- **O** — Mevcut kodu değiştirmeden, interface'lerle genişletme.
- **L** — Kalıtım yalnızca net bir sözleşmeyle. Interface'ler tercih edilir.
- **I** — Küçük ve odaklı interface'ler. Dev interface'lerden kaçının.
- **D** — Constructor'da bağımlılık enjeksiyonu, asla hardcoded somut örnek yok.

### 📖 Clean Code — Pascal Rehberi

Tutarlı ve zorunlu adlandırmalar:

| Kategori | Kural | Örnek |
|---|---|---|
| Parametreler | `A` öneki | `ACustomerName` |
| Private alanlar | `F` öneki | `FCustomerName` |
| Yerel değişkenler | `L` öneki | `LCustomer` |
| Sınıflar | `T` öneki | `TCustomerService` |
| Interface'ler | `I` öneki | `ICustomerRepository` |
| Exception'lar | `E` öneki | `ECustomerNotFound` |

---

## 🛠️ Desteklenen Framework'ler ve Kütüphaneler

| Framework | Alan | İçerdiği Kurallar |
|---|---|---|
| **VCL Bileşen Mimarisi** | Runtime/design-time bileşenler | Sahiplik, Notification, streaming/DFM, editörler, paket ayrımı |
| **Kütüphane Paketleme** | Dağıtım & sürümleme | Runtime/design-time .dpk, SemVer, CHANGELOG, lisans uygunluğu |
| **Microsoft SQL Server** | Kurumsal Veritabanı | FireDAC bağlantı, OUTPUT/IDENTITY, MERGE, OFFSET/FETCH, izolasyon |
| **PostgreSQL** | Modern Veritabanı | FireDAC bağlantı, UPSERT, JSONB, Full-Text Search, PL/pgSQL |
| **UniDAC (Devart)** | Veri erişim alternatifi | TUniConnection/provider'lar/SpecificOptions — lisanslı projelerde |
| **DevExpress** | İleri Kurumsal UI | `TcxGrid`, `TdxLayoutControl`, skin'ler ve export |
| **TMS VCL UI Pack** | Grid/edit/panel UI | `TAdvStringGrid` ailesi, toplu doldurma, yerleşik IO |
| **FastReport VCL** | Raporlama | `TfrxReport`/`TfrxDBDataSet` bağlantısı, export'lar, script disiplini |
| **TMS Aurelius** | ORM | Entity mapping, `TObjectManager` CRUD/transaction |
| **TMS FlexCel** | Excel | `TXlsFile`, `TFlexCelReport` |
| **HTTP Client** | REST/JSON tüketimi | `THTTPClient`/`TRESTClient`, timeout, async, auth |
| **DUnitX** | Birim Testleri | Red-Green-Refactor, interface üzerinden Fake'ler |
| **Design Patterns GoF** | Tasarım Kalıpları | Interface ve ARC ile Creational, Structural, Behavioral |
| **Threading** | Multi-Threading | TThread, TTask, Synchronize/Queue, TCriticalSection, PPL |
| **Performans** | Ölç-önce optimizasyon | TStopwatch/profiler'lar, veri yapısı seçimi, batching |
| **Kod Refactoring** | Code Smell ve Teknikler | Extract Method/Class, Guard Clauses, Strategy, Parameter Object |

---

## 📂 Kit Yapısı

Yapı İngilizce README ile birebir aynıdır — tam ağaç için
[README.md'nin Kit Structure bölümüne](README.md#-kit-structure) bakın.
Özet: `.agents/` tek kaynak (12 kural, 29 skill — çekirdek:
`vcl-component-architecture`), `.claude/`/`.cursor/` üretilmiş kopyalar,
`examples/` derlenebilir referans örnekler (`vcl-component-example.pas`,
`mssql-repository-example.pas` dahil), `docs/proje-haritasi.md` Türkçe
dosya haritası.

---

## ⚡ Hızlı Başlangıç

### 1. Kiti edinin

Bu kitin klasörünü (veya yayımlandığında deposunu) Delphi projenizin yanına kopyalayın.

### 2. Delphi projenizin köküne kopyalayın

```
Projeniz/
├── MyLib.dpk / MyApp.dpr
├── AGENTS.md          ← kökten kopyalayın
├── .agents/           ← klasörü kopyalayın (tek kaynak: rules, commands, skills)
├── tools/             ← klasörü kopyalayın (generate-ai-configs.ps1)
├── .claude/           ← klasörü kopyalayın (üretilmiş rules/commands dahil)
├── .github/           ← klasörü kopyalayın
├── .cursor/           ← klasörü kopyalayın (üretilmiş rules dahil)
├── .gemini/           ← klasörü kopyalayın
├── .kiro/             ← klasörü kopyalayın
└── .specify/          ← klasörü kopyalayın (opsiyonel — spec şablonları)
```

`.agents/rules/` veya `.agents/commands/` altında sonradan bir dosya
ekler/düzenlerseniz, proje kökünden `pwsh tools/generate-ai-configs.ps1`
komutunu yeniden çalıştırın.

### 3. AI kuralları otomatik devralır

- **Claude Code** — `.claude/CLAUDE.md`'yi uygular, `.claude/rules/*.md` (üretilmiş) ve `.agents/skills/*/SKILL.md`'yi doğrudan okur
- **Cursor** — `.cursor/rules/*.md`'yi (üretilmiş) bağlama göre otomatik okur
- **Codex CLI** — Proje kökündeki `AGENTS.md`'yi ve `.agents/skills/*/SKILL.md`'yi okur
- **GitHub Copilot** — Workspace'te `.github/copilot-instructions.md`'yi ve `.agents/skills/*/SKILL.md`'yi okur
- **Antigravity / Gemini** — `.gemini/rules/project-rules.md`'yi ve `.agents/skills/*/SKILL.md`'yi okur
- **Kiro** — `.kiro/steering/*.md`'yi sabit ürün bağlamı olarak okur

> **Ek yapılandırma gerekmez.** Projeyi açın, tercih ettiğiniz AI'yi kullanın ve farkı görün.

---

## 💡 İyi Pratik Örnekleri

### Bileşen sözleşmesi tek bakışta

```pascal
procedure TDataSourceMonitor.SetDataSource(const AValue: TDataSource);
begin
  if FDataSource = AValue then
    Exit;
  if Assigned(FDataSource) then
    FDataSource.RemoveFreeNotification(Self);
  FDataSource := AValue;
  if Assigned(FDataSource) then
    FDataSource.FreeNotification(Self);   //silinirse Notification haber verir
end;
```

Tam sürüm: [`examples/vcl-component-example.pas`](examples/vcl-component-example.pas).

### Kütüphane yerleşimi

```
src/
├── source/    ← MyLib.Core.*, MyLib.UI.* üniteleri
├── packages/  ← MyLibR.dpk (runtime) + MyLibD.dpk (design-time), Delphi sürümü başına
├── tests/     ← DUnitX projesi + Fake'ler
├── samples/   ← Basit VCL örnek uygulaması
└── docs/      ← Public API açıklaması, CHANGELOG, migration notları
```

### Interface üzerinden Fake ile test

```pascal
type
  TFakeOrderRepository = class(TInterfacedObject, IOrderRepository)
  private
    FOrders: TObjectList<TOrder>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Save(AOrder: TOrder);
    function FindById(AId: Integer): TOrder;
  end;
```

---

## 🎯 Tasarım & Felsefe

![Design & Philosophy](docs/images/design-philosophy.png)

**Yapısı Gereği Yeniden Kullanılabilir.**

Bu kit her şeyden önce tek bir değeri optimize eder: *hiç görmeyeceğiniz
projeler tarafından güvenle tüketilebilen* kod. Bileşen sözleşmesinin
(Notification eşlemesi, streaming default'ları, paket hijyeni) ve yayın
sözleşmesinin (SemVer, açık breaking-change kayıtları, lisans uygunluğu)
stil önerisi değil katı desen olarak dayatılmasının nedeni budur —
yayımlanmış bir kütüphanede tek bir asılı bileşen referansı veya sessizce
yeniden adlandırılmış tek bir published property, başkasının build'ini
bozar ve onların DFM'lerini sizin düzeltme şansınız yoktur. Bilinçli
ödünleşim: bu kit, hızlı bir dahili aracın gerektirdiğinden daha fazla
tören (deprecation shim'leri, `Assign` override'ları, iki-paket ayrımı)
önermeye devam edecektir; çünkü bir kütüphanenin hataları her alt
projede katlanarak birikir, törenin bedeli ise yazım anında bir kez
ödenir.

---

## 🚫 AI Ignore / Bağlam Kontrol Listesi

Bu proje, AI ajanlarının neyi indeksleyip bağlam olarak kullanacağını kontrol eden çok katmanlı bir strateji uygular. PR göndermeden önce:

- [ ] Yeni alt projelerin derleme çıktı klasörleri `.gitignore` kapsamında
- [ ] `.cursorignore` yeni ağır/ikili yolları içeriyor
- [ ] Temel talimat dosyaları (`AGENTS.md`, kurallar, skill'ler, örnekler) **dışlanmamış**
- [ ] `.vscode/settings.json` dışlamaları yeni artifact türleri için güncel
- [ ] Hiçbir gizli bilgi (`*.key`, `*.pfx`, `.env`) commit edilmemiş

> Tam gerekçe ve bakım rehberi: [docs/ai-ignore-strategy.md](docs/ai-ignore-strategy.md).

---

## 🙏 Teşekkürler

Bu kitin üzerine inşa edildiği açık kaynak projeler, ticari araçlar ve
referanslar — türetme soyağacı (`delphi-expert` → bu kit) dahil — için
[ACKNOWLEDGMENTS.tr-TR.md](ACKNOWLEDGMENTS.tr-TR.md)'ye bakın.

---

## 🤝 Katkılar

Pull Request'ler memnuniyetle karşılanır! Favori Delphi kütüphanenizin veya bileşen paketinizin AI rehberine ihtiyacı varsa:

1. **Kural** → `.agents/rules/konunuz.md`, ardından `pwsh tools/generate-ai-configs.ps1` çalıştırın — `.claude/rules/` ve `.cursor/rules/`'ı elle düzenlemeyin, bir sonraki çalıştırmada üzerine yazılır.
2. **Skill** → `.agents/skills/konunuz/SKILL.md` (tek kopya, her araç doğal olarak okur — üretilecek içerik yok, ama Claude Code'un `/konunuz` komut sarmalayıcısı için script'i yine de çalıştırın).
3. **Referans** → `AGENTS.md`'de belirtin (framework/veritabanı-özelse `.gemini/rules/project-rules.md`'de de, mevcut girdilerle uyumlu biçimde).

Tam süreç: [CONTRIBUTING.tr-TR.md](CONTRIBUTING.tr-TR.md).

---

## 🗣️ Kullanabileceğiniz AI Komutları

**Bu kitin kendisini** desteklenen herhangi bir AI CLI'de (Claude Code, Codex, Gemini/Antigravity, Cursor) çalışma klasörü olarak açın — aşağıdaki komutlar, paketli `rad-prompt-studio` skill'i ve kitin kendi `AGENTS.md`'si tarafından yerel olarak yürütülür:

| Siz derseniz | Ne olur |
|---|---|
| `Sistemi analiz et` / `Analyze the system` | Kitin kendi sistem katmanını analiz eder (`.agents/skills/`, `.agents/rules/`, `.agents/commands/`, `AGENTS.md`, `.claude/CLAUDE.md`) — `examples/`, `docs/`, `src/`, `tools/` siz istemedikçe kapsam dışıdır. Rapor kitin kendi `analysis/result/{ai}_v{n}.md` dosyasına yazılır — tasarım gereği gitignore'lu yerel çalışma ürünü; uygulanan düzeltmelerin kalıcı kaydı git geçmişi + issue'lar + CHANGELOG'dur. |
| `Değerlendir` / `Evaluate the findings` | `analysis/result/`'taki mevcut raporları güncel içeriğe göre notlar (`STILL_VALID`/`STALE`/`REFUTED`...), düzeltme listesi sunar ve onayınızı bekler. |
| `Düzelt: <hedef>` / `Fix <target>` | Onay kapılı düzenleme: analiz → önceki analizlerin değerlendirmesi → açık onayınız → düzenleme. Düzenlenen dosya paketli paylaşımlı bir skill (`rad-*`) ise ve kit AI-Spec-Kits-Maker workspace'inin içindeyse, aynı düzeltme üstteki master kopyaya da uygulanır. |
| `<konu> için skill var mı?` / `Is there a skill for <topic>?` | Paketli `rad-skill-finder`, görünür kanıtla (≥3 sorgu ifadesi) yerel → `npx skills` ekosistemi → dizinler → MCP/plugin kayıtları → web sırasıyla arar; bulunanlar karantina + güvenlik taramasından geçer, ardından tek kurulum onayı istenir. |

---

<div align="center">

**Delphi** topluluğu için ❤️ ile yapıldı.

*[🇬🇧 English](README.md) · [Contributing](CONTRIBUTING.tr-TR.md) · [Code of Conduct](CODE_OF_CONDUCT.md) · [Security](SECURITY.tr-TR.md) · [Acknowledgments](ACKNOWLEDGMENTS.tr-TR.md)*

*Bu kit işinize yaradıysa depoya bir ⭐ bırakın!*

</div>
