# src/

Default working/output root for this project. Unless you name a different
location, units, components, and library implementations you ask for get
written here — see `AGENTS.md`'s "Working Directory" and "Structure
(Architecture)" sections.

Library-shaped work (this kit's primary output):

```
src/
├── source/    ← MyLib.Core.*, MyLib.UI.* units (dotted, library-owned namespace)
├── packages/  ← MyLibR.dpk (runtime) + MyLibD.dpk (design-time), per Delphi version
├── tests/     ← DUnitX project + Fakes
├── samples/   ← Simple VCL sample app
└── docs/      ← Public API description, CHANGELOG, migration notes
```

Application-shaped work (sample/consumer apps):

```
src/
├── Domain/         ← Entities, Value Objects, Repository Interfaces
├── Application/    ← Services, Use Cases, DTOs
├── Infrastructure/ ← FireDAC/UniDAC Repositories, external APIs
└── Presentation/   ← VCL Forms, ViewModels
tests/
└── Unit/           ← DUnitX projects with isolated Fakes
```

Not `examples/` (curated reference units, hand-maintained) and not the
project root.
