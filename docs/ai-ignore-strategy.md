# AI Ignore Strategy — Delphi Spec Kit

> Defines which files and folders should be **excluded** from AI context/indexing, and which must be **preserved**.

## Layered Approach

The strategy is applied in three complementary layers:

| Layer | File | Scope |
|-------|------|-------|
| **Universal** | `.gitignore` | All tools; prevents tracking of binaries, build artifacts and sensitive files |
| **IDE / Workspace** | `.vscode/settings.json` | `files.exclude` and `search.exclude` reduce noise in VS Code navigation and search |
| **Instruction-based** | `AGENTS.md`, `.claude/CLAUDE.md` | Tells the three supported AI tools (Claude Code, Codex, Antigravity CLI) explicitly what context to use and what to skip |

Neither Codex nor Claude Code has a repo-level ignore file (Antigravity CLI was not checked). Codex can deny reads only through
`[permissions.filesystem] deny_read` in the user's `~/.codex/config.toml` or an admin's
`requirements.toml`, outside the repo, and on native Windows that rule covers Codex's direct
file tools but not reads made by a shell subprocess. `.cursorignore` was deleted on 2026-11-20
together with Cursor support; it protected nothing for Codex or Claude Code.

## What to Exclude (all layers)

### Delphi Build Artifacts
- `*.dcu`, `*.exe`, `*.dll`, `*.bpl`, `*.dcp`, `*.drc`, `*.map`, `*.obj`, `*.o`, `*.a`, `*.res`

### IDE Temporary Files
- `.serena/` — Serena MCP coding-agent toolkit working directory (project memory/config); exclude from AI context and IDE indexing regardless of stack
- `*.local`, `*.identcache`, `*.stat`, `*.~*`, `*.tvsconfig`, `__history/`, `__recovery/`

### Build / Output Directories
- `Win32/`, `Win64/`, `x64/`, `x86/`, `Debug/`, `Release/`, `build/`, `dist/`, `output/`

### Dependencies and Package Caches
- `node_modules/`, `.venv/`, `.pytest_cache/`, `.mypy_cache/`, `modules/`

### Sensitive / Credential Files
- `*.key`, `*.pfx`, `*.p12`, `.env`, `.env.*`

### Large / Noisy Files
- `*.log`, `*.dmp`, `*.bak`, `*.tmp`

## What to Preserve (NEVER exclude)

These files are essential for AI context and must always remain indexed and accessible:

| File / Path | Reason |
|-------------|--------|
| `AGENTS.md` | Codex's project instructions (read from the Git root down to the working directory); also the shared summary Claude Code's `CLAUDE.md` restates |
| `README.md` / `README.tr-TR.md` | Project overview and quick start |
| `src/**/*` | Default AI-generated output location (see `AGENTS.md`'s "Working Directory") |
| `examples/**/*.pas` | Good practice examples |
| `docs/**/*.md` | Documentation |
| `.agents/rules/**/*.md` | **Single source of truth** for per-topic rules — generates `.claude/rules` |
| `.agents/commands/**/*.md` | Single source of truth for slash-commands — generates `.claude/commands` |
| `.agents/skills/**/SKILL.md` | Single source of truth for skills — content is never copied; Codex reads `.agents/skills/` directly, Claude Code reaches it through generated links under `.claude/skills/` |
| `.claude/CLAUDE.md`, `.claude/rules/**/*.md` (generated), `.claude/commands/**/*.md` (generated) | Claude Code master prompt + generated rule/command copies |

> **Note:** `.claude/rules`, `.claude/commands` and the `.claude/skills` links are all **generated** from `.agents/` by `tools/generate-ai-configs.ps1` — never hand-edit them directly, and never exclude `.agents/` itself from indexing. `.claude/skills/` is additionally gitignored: it holds machine-local junctions/symlinks, not content. See `.agents/rules/sync-workflow.md` for the full architecture. A given AI session should only load the rule set matching the tool it runs as — see `AGENTS.md`'s "AI Context Policy" for the per-tool table.

## Tool-Specific Support Matrix

| AI Tool | Dedicated Ignore File | Behavior |
|---------|----------------------|----------|
| **Claude Code** | N/A | Uses rules/instructions; respects `.gitignore` and workspace excludes |
| **Codex** | N/A | No repo-level ignore file. Reads can be denied only with `[permissions.filesystem] deny_read` in `~/.codex/config.toml` or a managed `requirements.toml`; on native Windows that does not cover shell subprocess reads (learn.chatgpt.com, Codex managed configuration and permissions, checked 2026-11-20) |
| **Antigravity CLI** | `AGENTS.md`, `.agents/` | Reads both directly, no generated copy needed |

## Maintenance Checklist

When adding new modules or subprojects:

- [ ] Verify build output folders are covered by `.gitignore`
- [ ] Verify essential instruction files are NOT excluded
- [ ] Verify `.vscode/settings.json` excludes are up to date
