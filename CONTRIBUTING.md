# Contributing to Scribe

Thanks for your interest in improving scribe-skill. Here's how to contribute effectively.

## What makes a good contribution

- **New artifact model examples** — Adapted SKILL.md files for different project types (Go, Rust, Rails, mobile, etc.)
- **Protocol improvements** — Better heuristics for entity detection, freshness checking, or gap-filling
- **CI integrations** — Workflows for GitLab CI, CircleCI, Bitbucket Pipelines, etc.
- **Bug fixes** — Ambiguities or gaps in the protocol spec

## How to contribute

1. Fork the repo
2. Create a branch: `git checkout -b my-change`
3. Make your changes
4. Run the validation checklist (see below)
5. Submit a PR with a clear description of what changed and why

## Validation checklist

Before submitting, verify:

- [ ] `SKILL.md` still parses as valid YAML frontmatter + Markdown
- [ ] Any new example in `examples/` follows the same structure (frontmatter, artifact models, registries, freshness signals)
- [ ] The test checklist passes: `make test`
- [ ] `CHANGELOG.md` has an entry under `## [Unreleased]`

## Guidelines

- **Keep the protocol stable.** The 3-phase structure (Discover → Audit → Complete) is the backbone. Don't change it without a compelling reason and discussion.
- **Be concrete.** Artifact models should specify exact file locations, not vague guidance.
- **No placeholders.** Examples should contain realistic, non-trivial content — mirror the principle the skill itself enforces.
- **Test with an actual agent.** Before submitting an artifact model change, invoke scribe on a real project using your modified SKILL.md and verify it produces correct output.

## Style

- Markdown files use ATX headers (`#`, not underlines)
- Tables use pipes with header separators
- YAML frontmatter uses quoted strings for multi-word values
- Line length: wrap prose at ~100 chars, no hard rule for tables

## Questions?

Open an issue. No discussion is too small.
