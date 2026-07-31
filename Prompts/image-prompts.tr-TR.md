# AI Görsel Prompt'ları — README Banner'ları

Bu kit'in `README.md` / `README.tr-TR.md`'si için üç banner görseli.
Herhangi bir yetenekli görsel modeliyle (Nano Banana Pro, Midjourney v7,
Flux, GPT-Image vb.) **geniş 16:9 banner oranında** üret, PNG olarak
`docs/images/` altına kaydet (`overview.png`, `core-features.png`,
`design-philosophy.png` — aşırı büyük çıktıyı önce
kit içinde bu işe özel bir script bulunmaz, elindeki herhangi bir görsel aracını kullan). `README.md`/`README.tr-TR.md`'deki
görsel etiketleri zaten açık; dosyalar yerine iner inmez yeni resimler
eskilerinin yerini alır.

Bu dosya **kendi başına yeterlidir** — artık paylaşılan bir temel prompt
yok. Her spec-kit tamamen kendine ait bir görsel dünyaya sahiptir; bu kit
başka bir kitin paletini, merkez nesnesini veya metaforunu asla yeniden
kullanmaz.

> **Revizyon notu:** ilk sanat yönetimi ("Saat Mekanizmalı Kütüphane"),
> yazılımla görünür hiçbir bağı olmayan saf bir fantazi kitap-kütüphanesi
> olarak üretildi — gerçek, gözlenmiş bir başarısızlık. Bu yönetim onun
> yerini alıyor: görseller ilk bakışta **yazılım bileşeni geliştirme**
> hakkında olduğunu belli etmelidir.

> **Not:** Prompt metinlerinin kendisi bilinçli olarak İngilizce
> bırakıldı — görsel üretim modelleri İngilizce'de daha tutarlı sonuç
> veriyor.

## Sanat yönetimi — "Bileşen Dökümhanesi" (The Component Foundry)

Bu kitin felsefesi *"Yapısı Gereği Yeniden Kullanılabilir"*dir: hiç
görmeyeceğiniz binlerce projenin takıp güvenebileceği kadar iyi inşa
edilmiş UI bileşenleri ve kütüphaneler. Görsel dil: **yazılım
arayüzünün kendisinin fiziksel malzeme olduğu şık bir hassas atölye** —
pencere çerçeveleri, veri grid'leri, butonlar ve scrollbar'lar bakır
kenarlı yarı saydam turkuaz cam nesneler olarak var; saatçi
hassasiyetiyle monte ediliyor, sürüm mühürlü kasalara konuyor ve duvar
dolusu canlı uygulama penceresine takılıyor. İlk bakışta yazılım;
modern teknoloji illüstrasyonu olarak.

- **Dünya:** karanlık, temiz bir bileşen dökümhanesi — holografik hiza
  kılavuzlu montaj tezgâhları, fiziksel nesne olarak cam UI parçaları
  (başlık çubukları, grid panelleri, butonlar, checkbox'lar, progress
  bar'lar), bakır geçmeli konnektörler, sürümlü sevkiyat kasaları ve
  bileşenleri tüketen ışıl ışıl uygulama pencereleri duvarı.
- **Palet:** koyu grafit üzerine turkuaz cam ışıması + cilalı bakır.
- **Stil:** şık modern teknoloji illüstrasyonu, keskin kenarlar,
  holografik kılavuzlar, yumuşak hacimsel ışıma — hassas ve çağdaş;
  asla ortaçağ, asla fantazi.
- **Tutarlılık:** üç görsel de aynı dünyayı ve paleti paylaşır; her biri
  farklı çekim tipi ve kamera açısı kullanır.

## Negatif Prompt (her üretime aynen yapıştır)

```
text, letters, readable words, logos, watermark, low quality, blurry,
humans as main subject, faces, robots, mascots, cartoon characters,
books, bookshelves, library, paper, medieval, fantasy, steampunk,
antique wood, candles, oil lamps, different art style between images
```

## Görsel 1 — Overview (`docs/images/overview.png`)

**Yeri:** README'nin en üstü, başlık/rozetlerin altı.
**Çekim:** dökümhane zemininden geniş tanıtım planı.

**Prompt:**
```
A wide cinematic shot of a sleek, dark component foundry: at the central
assembly bench, a translucent teal glass application window — its title
bar, an empty data-grid panel, and a row of buttons all separate
physical glass parts with polished copper edges — hovers mid-assembly
inside thin holographic alignment guides, the pieces drifting precisely
into place with faint teal connection sparks where copper snap-fit
joints meet. To one side, finished components are being lowered into
compact graphite shipping crates, each crate closing with a glowing
copper ring-seal. The back wall is a huge grid of small, living
application windows in many shapes, each one already containing
copper-edged components like the ones being built. Dark graphite
environment, teal glass glow and warm copper accents, sleek modern tech
illustration, wide 16:9 banner composition, highly detailed.
```

## Görsel 2 — Core Features (`docs/images/core-features.png`)

**Yeri:** "Temel İlkeler" bölümünün başı.
**Çekim:** montaj tezgâhının tepeden makro planı.

**Prompt:**
```
A top-down macro shot of a dark graphite assembly bench under a focused
work light: four precision stations in a row, each holding a glowing
object — two translucent glass component edges meeting in a
copper dovetail snap-fit joint, seated flush with zero gap and a small
teal spark at the contact line (components built to connect safely); a
copper stamping tool pressing a ring-seal with a precisely notched
dial-rim onto the lid of a small graphite crate (sealed, versioned
releases); two interlocked copper rings joined by a tiny visible
latch mechanism (ownership and lifetime made explicit); and a small
test rig where one identical glass component sits in two side-by-side
harnesses with twin gauges above them, both needles resting on the same
mark (behavior proven by measurement). Thin holographic guide-lines
connect the four stations across the bench; fine watchmaker tools rest
at the edge. Teal glass glow and polished copper on dark graphite,
sleek modern tech illustration, wide 16:9 banner composition, highly
detailed.
```

## Görsel 3 — Design & Philosophy (`docs/images/design-philosophy.png`)

**Yeri:** "Tasarım & Felsefe" bölümünün başı.
**Çekim:** uygulama duvarı boyunca dramatik alçak diyagonal plan.

**Prompt:**
```
A dramatic low diagonal shot skimming along a vast dark wall made of
dozens of different living application windows — different shapes,
layouts and sizes, all rendered as translucent glass panels on graphite:
in the sharp foreground, a precision gripper arm clicks one final
copper-edged teal glass component into an empty socket of the nearest
application window, and at the exact instant it seats, a chain of teal
light ripples outward across the whole wall as the same component
lights up inside every other application window, one after another into
the far distance — one flawlessly built piece, instantly alive in a
thousand programs its maker will never see. Shallow depth of field on
the click point, teal glow and copper accents on dark graphite, sleek
modern tech illustration, wide 16:9 banner composition, highly detailed.
```
