# AI Image Prompts — README Banners

Three banner images for this kit's `README.md` / `README.tr-TR.md`.
Generate with any capable image model (Nano Banana Pro, Midjourney v7,
Flux, GPT-Image, etc.) at a **wide 16:9 banner aspect ratio**, save as
PNG under `docs/images/` (`overview.png`, `core-features.png`,
`design-philosophy.png` — shrink oversized model output first; no bundled script for this in a
kit, use whatever image tool is at hand). The `README.md`/`README.tr-TR.md` image tags
are already live; new pictures replace the old ones the moment the files
land.

This file is **self-contained** — no shared base prompt exists anymore.
Every spec-kit owns a completely distinct visual world; this kit must
never reuse another kit's palette, central object, or metaphor.

> **Revision note:** the first art direction ("Clockwork Library")
> rendered as a pure fantasy book-library with no visible connection to
> software — a real observed failure. This direction replaces it: the
> imagery must be unmistakably about **software component development**
> at first glance.

## Art direction — "The Component Foundry"

This kit's philosophy is *"Reusable by Construction"*: UI components and
libraries built so well that thousands of projects you'll never see can
snap them in and rely on them. The imagery: **a sleek precision workshop
where the software interface itself is the physical material** — window
frames, data grids, buttons and scrollbars exist as translucent teal
glass objects with copper edges, assembled with watchmaker precision,
sealed into versioned crates, and installed into walls of living
application windows. Unmistakably software, rendered as modern tech
illustration.

- **World:** a dark, clean component foundry — assembly benches with
  holographic alignment guides, translucent glass UI parts (title bars,
  grid panels, buttons, checkboxes, progress bars) as physical objects,
  copper snap-fit connectors, versioned shipping crates, and walls of
  glowing application windows consuming the components.
- **Palette:** teal glass glow + polished copper against dark graphite.
- **Style:** sleek modern tech illustration, crisp edges, holographic
  guides, soft volumetric glow — precise and contemporary, never
  medieval, never fantasy.
- **Consistency:** all three images share this same world and palette;
  each uses a different shot type and camera angle.

## Negative Prompt (paste into every generation)

```
text, letters, readable words, logos, watermark, low quality, blurry,
humans as main subject, faces, robots, mascots, cartoon characters,
books, bookshelves, library, paper, medieval, fantasy, steampunk,
antique wood, candles, oil lamps, different art style between images
```

## Image 1 — Overview (`docs/images/overview.png`)

**Slot:** top of the README, under the title/badges.
**Shot:** wide establishing shot of the foundry floor.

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

## Image 2 — Core Features (`docs/images/core-features.png`)

**Slot:** top of the "Key Guidelines" / core-features section.
**Shot:** top-down macro of the assembly bench.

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

## Image 3 — Design & Philosophy (`docs/images/design-philosophy.png`)

**Slot:** top of the "Design & Philosophy" section.
**Shot:** dramatic low diagonal shot along the application wall.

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
