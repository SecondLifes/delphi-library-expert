# Product — Delphi Library Spec-Kit

## Purpose

This spec-kit provides the rules, conventions and standards for developing **reusable Delphi (Object Pascal) libraries and VCL components** with the help of AI assistants, targeting Delphi 13.x (Florence). It ensures that all generated code follows:

- **VCL Component Architecture** (TComponent ownership, Notification, streaming/DFM compatibility, runtime/design-time package split)
- **Library Packaging Discipline** (SemVer, CHANGELOG with explicit breaking changes, license compliance)
- **Object Pascal Style Guide** (PascalCase, prefixes required)
- **SOLID Principles** (SRP, OCP, LSP, ISP, DIP)
- **Clean Code** (short methods, descriptive names, guard clauses)
- **Layered Architecture** (library layout, or Domain/Application/Infrastructure/Presentation for app-shaped work)

## Target Audience

- Delphi developers building component libraries and reusable packages with AI assistance
- Teams maintaining shared internal libraries who want consistent, DFM-safe, leak-free generated code
- Component vendors and open-source library authors

## References

- `AGENTS.md` in the project root contains the complete reference of all rules
- Code examples in `examples/` demonstrate the applied patterns (`vcl-component-example.pas` is the component-contract reference)
