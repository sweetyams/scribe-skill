# Expected Artifacts — test/fixture

This checklist defines what scribe should produce when run against the test fixture project. Use this to validate that scribe is working correctly.

## Target: `src/auth` (Entity type: Module / Library)

### Artifacts scribe MUST create

| # | Artifact | Expected path | Key content |
|---|----------|---------------|-------------|
| 1 | README | `src/auth/README.md` | Description of auth module, lists `hashPassword`, `verifyPassword`, `generateToken` |
| 2 | API docs | Inline JSDoc or `src/auth/README.md` | Params, returns, and examples for each export |
| 3 | Changelog entry | `CHANGELOG.md` | Entry mentioning auth module |
| 4 | Type exports | Already present in `index.ts` | `AuthConfig` exported — should note as ✓ |
| 5 | Test file | `src/auth/__tests__/auth.test.ts` | At least stubs for each exported function |
| 6 | Registration | `src/index.ts` barrel or `package.json` exports | Auth module re-exported |

### Artifacts scribe must NOT create

- No session narratives
- No code refactoring
- No architectural decisions
- No files outside the documentation dimension

## How to validate

1. Copy `test/fixture` to a temp directory
2. Run scribe against it (manually invoke your agent with "scribe src/auth")
3. Check each row above — artifact exists with the expected content
4. Confirm no prohibited artifacts were created

## Pass criteria

- All 6 rows in the "MUST create" table are satisfied
- README contains real content (no TODOs, no placeholder text)
- JSDoc/docs reference actual parameter names from the source
- No artifacts from the "must NOT create" list exist
