---
name: scribe
version: 1.0.0
author: Willem Shepherd
description: "Documentation completeness for a Python monorepo. Adapted artifact models target pyproject.toml, docstrings, Sphinx/MkDocs, and multi-package conventions."
tags: [documentation, audit, python, monorepo]
compatible_with: [kiro, claude-code, cursor, copilot]
---

# Scribe — Python Monorepo Adaptation

This is an example of scribe adapted for a Python monorepo with multiple packages under `packages/`.

## Project Structure Assumptions

```
packages/
  auth/
  billing/
  shared/
docs/
  api/
  guides/
mkdocs.yml
pyproject.toml
```

## Artifact Models (Python Monorepo)

### Module / Library (per package)

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| README | `packages/{pkg}/README.md` | Purpose, install, public API summary |
| Docstrings | Inline | Every public class/function has a Google-style docstring |
| `__init__.py` exports | `packages/{pkg}/src/{pkg}/__init__.py` | `__all__` lists all public symbols |
| Changelog | `packages/{pkg}/CHANGELOG.md` | Entry for latest work |
| Type hints | Inline | All public signatures fully typed, `py.typed` marker present |
| Tests | `packages/{pkg}/tests/` | Corresponding test module exists |
| pyproject.toml | `packages/{pkg}/pyproject.toml` | Version, deps, entry points current |

### API Endpoint (FastAPI/Flask)

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| Route docstring | Inline on handler | Summary, params, responses documented |
| OpenAPI | Auto-generated from types | Pydantic models define request/response |
| Example | `docs/api/{route}.md` | Working httpx/curl example |
| Error responses | In docstring or docs | All `HTTPException` codes documented |

### Script / Tooling

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| Entry point | `pyproject.toml` `[project.scripts]` | Named CLI command registered |
| Docstring | Top of module | Module-level docstring with usage |
| Makefile target | `Makefile` | Convenience target exists |
| Env vars | `.env.example` | All required vars documented |

### Infrastructure

| Artifact | Location | What "complete" means |
|----------|----------|----------------------|
| README | `infra/README.md` | What it provisions, how to deploy |
| Env vars | `infra/.env.example` | All vars with descriptions and defaults |
| Runbook | `docs/runbooks/{service}.md` | Deploy, rollback, debug procedures |

## Registries

- `mkdocs.yml` `nav:` — all doc pages listed
- `packages/` each has its own `pyproject.toml`
- Root `pyproject.toml` workspace members list
- `docs/api/index.md` — links to all API docs
- `Makefile` — all developer commands

## Freshness Signals

- `git log --since="2 weeks ago"` on source vs. docs
- `last_updated` field in MkDocs page metadata
- Package version in `pyproject.toml` matches latest changelog entry
