---
name: scribe
version: 1.0.0
author: Willem Shepherd
description: "Documentation completeness for a Node.js project. Adapted artifact models target package.json, JSDoc, TypeScript types, and npm conventions."
tags: [documentation, audit, nodejs, typescript]
compatible_with: [kiro, claude-code, cursor, copilot]
---

# Scribe — Node.js Project Adaptation

This is an example of scribe adapted for a typical Node.js/TypeScript project.

## Artifact Models (Node.js)

### Module / Library

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| README | `src/{module}/README.md` | What it does, exports, usage example |
| JSDoc/TSDoc | Inline in source | Every exported function has `@param`, `@returns`, `@example` |
| Changelog entry | `CHANGELOG.md` | Entry under `## [Unreleased]` |
| Type exports | `src/{module}/index.ts` | All public types re-exported from barrel |
| Test file | `src/{module}/__tests__/` | Corresponding `.test.ts` exists and passes |
| package.json exports | `package.json` `exports` field | Module listed if it's a subpath export |

### API Endpoint (Express/Fastify)

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| Route docs | `docs/api/{route}.md` | Method, path, auth, request/response schemas |
| OpenAPI spec | `openapi.yaml` | Path entry with request/response schemas |
| Example request | In route docs | Working curl example |
| Validation | `src/routes/{route}/schema.ts` | Zod/Joi schema exists and is referenced |
| Error codes | In route docs | All thrown errors documented with status codes |

### Script / Tooling

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| package.json script | `package.json` `scripts` | Named script entry exists |
| Inline docs | Top of file | Description, usage, flags in a comment block |
| README | `scripts/README.md` | If >100 lines or multiple modes |
| Env vars | `.env.example` | All required vars listed with descriptions |

### UI Feature (React)

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| Component docs | `src/components/{Name}/README.md` | Props table, usage example |
| Storybook story | `src/components/{Name}/{Name}.stories.tsx` | At least one story per major variant |
| Barrel export | `src/components/index.ts` | Component exported |
| Accessibility | In README or inline | ARIA attributes, keyboard behavior noted |

## Registries

- `src/index.ts` — barrel exports for all public modules
- `package.json` `exports` — subpath exports
- `package.json` `scripts` — all tooling commands
- `docs/README.md` — table of contents linking all doc files
- `openapi.yaml` — all API routes

## Freshness Signals

- `git log --since="2 weeks ago"` on source files vs. their docs
- `last_verified` frontmatter in doc files
- Changelog has an entry for any file touched since last release
