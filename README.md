# scribe-skill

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
