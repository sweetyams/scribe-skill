# scribe-skill

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-green.svg)](CHANGELOG.md)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

A portable AI agent skill for documentation completeness. Drop it into any project, invoke it after completing work, and it ensures every documentation artifact exists, is current, and is discoverable.

## What it does

Scribe runs a 3-phase protocol:

1. **Discover** — detect what was worked on, classify the entity type
2. **Audit** — check each expected artifact: exists? current? complete? registered?
3. **Complete** — fill every gap in place. No reporting without fixing.

## What it doesn't do

- Write session narratives or changelogs
- Verify existing claims are accurate
- Lint or fix code
- Make architectural decisions

## Usage

Tell your AI agent:

```
scribe this
scribe src/modules/payments
scribe --audit-only
```

The agent reads `SKILL.md` and follows the protocol. No CLI binary, no dependencies.

## Installation

### Any AI agent (Kiro, Claude Code, Cursor, Copilot, etc.)

Copy `SKILL.md` into your project's skills/prompts directory:

```bash
# Kiro
cp SKILL.md .kiro/skills/scribe/SKILL.md

# Claude Code
cp SKILL.md .claude/skills/scribe.md

# Or anywhere your agent can read it
cp SKILL.md docs/skills/scribe.md
```

Then reference it naturally: "scribe this module" or "run scribe on src/lib/auth".

### CI (audit-only mode)

Extract Phase 2 into a script that checks for expected artifacts and exits non-zero on gaps. Phase 3 (filling gaps) requires an LLM.

## Customization

Scribe ships with 6 generic artifact models:

| Entity type | Expected artifacts |
|-------------|-------------------|
| Module / Library | README, API docs, changelog, deps, types, tests, registration |
| API Endpoint | Route docs, parent ref, example request, validation schema |
| Script / Tooling | Inline docs, README (if complex), env vars, package registration |
| UI Feature | Component docs, preview, a11y notes, barrel export |
| Infrastructure | README, env vars, runbook |
| Documentation | Index entry, frontmatter, cross-references |

**To customize:** Fork this repo, edit the artifact models in `SKILL.md` to match your project's file structure and conventions. The protocol stays the same — only the "what complete means" definitions change.

## Quick install with Make

```bash
# Clone and install into your project
git clone https://github.com/willemshepherd/scribe-skill.git
cd scribe-skill
make install-kiro PROJECT=/path/to/your/project

# Or for other platforms:
make install-claude PROJECT=/path/to/your/project
make install-cursor PROJECT=/path/to/your/project
make install-generic PROJECT=/path/to/your/project
```

## Examples

See adapted SKILL.md files for specific project types:

- [`examples/node-project/`](examples/node-project/SKILL.md) — Node.js/TypeScript with barrel exports, Vitest, OpenAPI
- [`examples/python-monorepo/`](examples/python-monorepo/SKILL.md) — Python packages with MkDocs, pyproject.toml, FastAPI
- [`examples/ci/`](examples/ci/scribe-audit.yml) — GitHub Actions workflow for audit-only mode in PRs

## Testing

A test fixture lives in [`test/`](test/) with a minimal undocumented module and a checklist of what scribe should produce:

```bash
make test  # validates project structure
```

To test scribe itself: copy `test/fixture/` to a temp dir, run scribe against it, and compare results to [`test/expected-artifacts.md`](test/expected-artifacts.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on submitting artifact models, protocol improvements, and CI integrations.

## Design principles

- **Fix, don't report.** Scribe writes the missing docs, not a list of what's missing.
- **Source-first.** Never generates docs from memory — always reads the actual code.
- **No placeholders.** Every field gets real content or the artifact isn't done.
- **Framework-agnostic.** No runtime deps, no specific agent platform required, no build tools assumed.
- **Composable.** Works as a standalone invocation or as a step in larger workflows (build → test → scribe → ship).

## Author

Willem Shepherd

## License

MIT
