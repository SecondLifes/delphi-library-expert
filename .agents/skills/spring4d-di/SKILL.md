---
name: "Spring4D DI Container & Collections"
description: "Spring4D dependency injection container (registration, lifetimes, decorators, composition root) and interface-based collections (IList<T>, TCollections) — for projects that already use Spring4D"
---

# Spring4D DI Container & Collections — Skill

**Conditional skill:** use only in projects that already depend on
[Spring4D](https://bitbucket.org/sglienke/spring4d) (Apache-2.0) or where
the user has explicitly approved adding it. Spring4D is not part of this
kit's default stack — the kit's dependency policy (see
`library-packaging.md`) applies: manual constructor injection with plain
RTL is the default; the container earns its place when the dependency
graph grows past comfortable manual wiring.

This skill complements `solid-patterns.md` — the container *automates*
the constructor-injection discipline that rule already mandates; it never
replaces it.

## Container — registration, build, resolve

```pascal
uses
  Spring.Container;

var
  LContainer: TContainer;
  LService: IOrderService;
begin
  LContainer := TContainer.Create;
  try
    { Kayıt: arayüz -> uygulama, akıcı (fluent) sözdizimi }
    LContainer.RegisterType<TConsoleLogger>.Implements<ILogger>.AsSingleton;
    LContainer.RegisterType<TOrderRepository>.Implements<IOrderRepository>;
    LContainer.RegisterType<TOrderService>.Implements<IOrderService>;

    LContainer.Build;   { kayıtları doğrular ve hazırlar — Resolve'dan önce zorunlu }

    { Bağımlılık zinciri otomatik kurulur: IOrderService ->
      IOrderRepository + ILogger constructor'dan enjekte edilir }
    LService := LContainer.Resolve<IOrderService>;
    LService.ProcessOrder(12345);
  finally
    LContainer.Free;
  end;
end;
```

A `GlobalContainer` singleton also exists in `Spring.Container`; prefer an
explicitly owned container instance wired in one place (see composition
root below) — globals hide the dependency graph.

## Lifetimes

| Registration | Lifetime |
|---|---|
| (default) | **Transient** — new instance per `Resolve` |
| `.AsSingleton` | One instance for the container's lifetime |
| per-thread / pooled | Also supported for special cases (thread-bound state, expensive-to-create instances) |

Rule of thumb: **stateless services and repositories → `AsSingleton`**;
anything holding per-operation state → transient (default).

## Rules

- Register **interfaces → implementations** — never resolve concrete
  classes; keeps `solid-patterns.md`'s DIP intact.
- Every interface needs a **real GUID** (IDE: `Ctrl+Shift+G`) — the
  container and Delphi's interface casts depend on it; never reuse or
  placeholder a GUID (same rule as `design-patterns.md`).
- **Composition root only:** `Resolve` is called at the application/
  library entry point to build the object graph once. Passing the
  container around and calling `Resolve` inside business classes is the
  service-locator anti-pattern — those classes take their dependencies
  via constructor, as always.
- Decorators: `RegisterDecorator<IOrderEntry, TLoggingDecorator>` wraps
  the base registration automatically — the LAST registered decorator is
  the outermost at resolve time. Useful for logging/transaction
  cross-cutting without touching the core class.

## Collections — interface-based, ARC-managed

```pascal
uses
  Spring.Collections;

var
  LCustomers: IList<TCustomer>;
begin
  { True = listede kalan nesnelerin sahibi listedir; ARC listeyi ve
    nesneleri birlikte serbest bırakır — manuel try..finally gerekmez }
  LCustomers := TCollections.CreateObjectList<TCustomer>(True);
  LCustomers.Add(TCustomer.Create(1, 'Alice'));

  { LINQ-tarzı zincirleme sorgular }
  for var LCustomer in LCustomers.Where(
    function(const ACustomer: TCustomer): Boolean
    begin
      Result := ACustomer.IsActive;
    end) do
    Process(LCustomer);
end;
```

- `IList<T>` / `IDictionary<K,V>` (via `TCollections.CreateDictionary<K,V>`)
  replace `TObjectList<T>`/`TDictionary<K,V>` when interface reference
  counting should own the lifetime — this is the documented exception to
  the kit's "try..finally after every .Create" rule, same as any
  interface-typed instance (`memory-exceptions.md`).
- ⚠️ Ownership still matters: with `CreateObjectList<T>(True)` the list
  frees its objects — don't also free them manually, and don't keep raw
  object references beyond the list's lifetime.
- `IEnumerable<T>` chains (`Where`/`Select`/`OrderByDescending`/`Take`/
  `Sum`/`Any`/`First`) are lazy queries over the source collection.

## Verification note

API shapes above (fluent `RegisterType<TImpl>.Implements<IIntf>`,
`.AsSingleton`, `Build`/`Resolve`, `RegisterDecorator`, documented
lifetime set singleton/transient/per-thread/pooled,
`TCollections.CreateObjectList<T>(ownsObjects)`) were verified against
Spring4D's current documentation via Context7 (2026-07). Claims not found
in the docs (e.g. a "PerResolve" lifetime) were deliberately left out.

> Kaynak esinlenme: `adrianosantostreina/delphi-dev` (MIT) içindeki
> `delphi-spring4d` skill'i — içerik bu kit için yeniden yazıldı ve
> resmi dokümantasyona karşı doğrulandı; bkz. ACKNOWLEDGMENTS.
