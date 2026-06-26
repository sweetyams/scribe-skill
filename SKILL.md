---
name: scribe
version: 1.0.0
author: Willem Shepherd
description: "Documentation completeness audit and fix-in-place. Detects what type of work was done, applies the correct artifact model, finds gaps, and fills them — no reporting without fixing. Framework-agnostic: works on any codebase with any AI agent."
tags: [documentation, audit, completeness, developer-tools, skill]
compatible_with: [kiro, claude-code, cursor, copilot, aider, continue]
---

# Scribe

Ensure every piece of completed work has complete, current, discoverable documentation artifacts. Scribe doesn't write narratives or verify claims — it fills structural gaps. Every artifact that should exist does exist, is current, and is findable.

## When to invoke

- "scribe this" — after completing any significant work
- "scribe {path}" — audit a specific file, folder, or module
- After a feature build, refactor, or new tooling
- As a step in any "ship it" workflow
- When you'd otherwise say "now document this properly"

## What Scribe is NOT

| Other concern | Belongs to | Scribe's boundary |
|---------------|-----------|-------------------|
| Session narrative ("what I did today") | Changelog / commit messages | Scribe does NOT write narratives |
| Claim accuracy ("is this doc still true?") | Doc audit / review | Scribe fills GAPS, not verify claims |
| Code quality / lint | Linters, CI | Scribe covers documentation dimension only |
| Architecture decisions | ADRs | Scribe ensures the ADR EXISTS, not that it's correct |

## Protocol

### Phase 1 — Discover

Determine what was worked on and which artifact model applies.

**Step 1: Gather context.** Use any available signals:
- Git diff (files changed recently)
- Conversation history / task list
- Explicit target from user ("scribe src/modules/payments")

**Step 2: Classify the entity type.** Map the dominant file paths to an entity type:

| Signal (file paths) | Entity type |
|---------------------|-------------|
| Source code with exports, handlers, business logic | **Module / Library** |
| API route files | **API Endpoint** |
| CLI scripts, build tools | **Script / Tooling** |
| UI components, pages | **UI Feature** |
| Config, infrastructure | **Infrastructure** |
| Documentation, guides | **Documentation** |
| Mixed | Infer from the dominant concern |

**Step 3: Research existing artifacts.** For the detected entity type, read what documentation already exists. Note what's present, missing, or stale.

### Phase 2 — Audit

For each artifact in the entity's model (see Artifact Models below), check four things:

1. **Exists?** — file is present
2. **Current?** — reflects actual code (not a prior version)
3. **Complete?** — all required sections populated with real content (no TODOs, no placeholders)
4. **Registered?** — discoverable (linked from an index, README, nav, or registry)

### Phase 3 — Complete

For every gap found in Phase 2, write or update the artifact **in place**.

**Rules:**
1. No placeholder content — every field gets real, accurate content derived from reading the source
2. No skipping — if an artifact is expected and missing, create it
3. No reporting without fixing — Scribe fixes, then reports what it fixed
4. Read source files first — never generate documentation from memory or assumption
5. Freshness stamps — update `last_verified` or equivalent dates when confirming content is accurate

**Output:** After all artifacts are complete, report a summary:
- What was created (new files)
- What was updated (stale content refreshed)
- What was confirmed current (no changes needed)

---

## Artifact Models

These are the documentation artifacts expected per entity type. Adapt the specifics (file names, locations, required sections) to match your project's conventions.

### Module / Library

| Artifact | What "complete" means |
|----------|----------------------|
| **README** | What it does, dependencies, public API summary, how to test |
| **API docs** | Every exported function/class documented (params, return, example) |
| **Changelog** | Entry for the latest work |
| **Dependency declarations** | What it consumes and provides to other modules |
| **Type exports** | Public TypeScript/schema types are exported and documented |
| **Test coverage note** | What's tested and how to run tests |
| **Registration** | Module appears in any relevant index, registry, or nav |

### API Endpoint

| Artifact | What "complete" means |
|----------|----------------------|
| **Route documentation** | Method, path, auth, request/response shape, error codes |
| **Parent module reference** | Endpoint listed in the owning module's API surface |
| **Example request** | Realistic curl/fetch example |
| **Validation schema** | Input schema documented (or auto-generated reference exists) |

### Script / Tooling

| Artifact | What "complete" means |
|----------|----------------------|
| **Inline docs** | JSDoc/docstring with description, usage, flags |
| **README** | If complex (>100 lines, multiple modes), has a standalone README |
| **Environment** | Required env vars documented |
| **Package registration** | If it should be a named command, it's in package.json/Makefile/etc |
| **Catalog entry** | Appears in any tooling index the project maintains |

### UI Feature

| Artifact | What "complete" means |
|----------|----------------------|
| **Component docs** | Props documented, usage example |
| **Storybook/preview** | Visual preview exists (if project uses one) |
| **Accessibility notes** | ARIA, keyboard, screen reader behavior documented |
| **Registration** | Component exported from barrel, appears in any component library |

### Infrastructure

| Artifact | What "complete" means |
|----------|----------------------|
| **README** | What it configures, how to modify, deployment notes |
| **Environment** | All env vars documented with descriptions and defaults |
| **Runbook** | How to operate: deploy, rollback, debug common issues |

### Documentation (meta)

| Artifact | What "complete" means |
|----------|----------------------|
| **Index entry** | Doc appears in the relevant table of contents or nav |
| **Frontmatter** | Status, date, category metadata present |
| **Cross-references** | Links to/from related docs are bidirectional |

---

## Adaptation Guide

Scribe is project-agnostic. To adopt it:

1. **Define your artifact models.** Copy the models above and customize file locations, required sections, and "complete" definitions to match your project's conventions.

2. **Define your registries.** What indexes exist? (README tables, sidebar navs, barrel exports, package.json scripts, etc.) Scribe needs to know where artifacts must be registered to be discoverable.

3. **Define your freshness signals.** How do you know if a doc is stale? Git blame dates, frontmatter timestamps, version numbers — pick what works for your project.

4. **Optionally add automated checks.** If your project has a `docs:health` script or similar, Scribe should run it as a pre-flight and post-completion gate.

---

## Implementation Notes

**For AI agent platforms (Kiro, Claude, Cursor, Copilot, etc.):**
- This skill requires file read/write access and shell access (for git commands)
- No external dependencies — works with whatever tools the agent platform provides
- The skill is invoked by natural language ("scribe this") — no CLI binary needed
- The agent reads this SKILL.md and follows the protocol

**For CI/automation:**
- The audit phase (Phase 2) can be extracted into a script that exits non-zero on gaps
- The completion phase (Phase 3) requires an LLM to generate accurate content from source

**Integration patterns:**
- Post-build hook: "scribe the module I just built"
- PR checklist: "scribe --audit-only" to flag gaps without fixing
- Session end: "scribe this session's work" before context handoff

---

## Don't

- Write placeholder TODOs — every field gets real content or the artifact isn't done
- Skip artifacts because they seem minor — registration and discoverability matter
- Generate documentation from memory — always read the actual source files first
- Run on uncommitted or unstable code — scribe documents the settled state
- Expand scope beyond documentation — don't refactor code, fix bugs, or add features
- Duplicate what changelogs do — Scribe ensures structural artifacts, not session narratives
